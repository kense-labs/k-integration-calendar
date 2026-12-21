namespace integration_calendar;
import std;
import .internal.integration_calendar_core;

struct CalendarEventsPage {
    ok:                bool = false,
    rc:                i64  = 0,
    events:            i64  = 0,
    has_more:          bool = false,
    needs_full_resync: bool = false,
    retry_after_sec:   i64  = 0,
}

inline fn calendar_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_time_window_or_limit"; }
    if rc == 2 { return "sync_token_expired_410_full_resync"; }
    if rc == 3 { return "calendar_rate_limited_429"; }
    return "unknown_calendar_error";
}

inline fn list_events(
    time_min:     i64,
    time_max:     i64,
    avail_events: i64,
    max_results:  i64,
    http_status:  i64,
    retry_after:  i64,
) -> CalendarEventsPage {
    if time_min < 0 || time_min >= time_max || avail_events < 0 || max_results < 1 {
        return CalendarEventsPage { ok: false, rc: 1, .. };
    }
    if http_status == 410 {
        return CalendarEventsPage { ok: false, rc: 2, needs_full_resync: true, .. };
    }
    if http_status == 429 {
        let w = if retry_after > 0 { retry_after } else { 1 };
        return CalendarEventsPage { ok: false, rc: 3, retry_after_sec: w, .. };
    }
    let take = integration_calendar_core::min_i64(avail_events, max_results);
    return CalendarEventsPage {
        ok:                true,
        rc:                0,
        events:            take,
        has_more:          take < avail_events,
        needs_full_resync: false,
        retry_after_sec:   0,
    };
}

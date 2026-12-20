import std;
import integration_calendar from "..";

fn main() {
    // 01: valid window listing & empty page
    let r1 = integration_calendar::list_events(100, 200, 15, 10, 200, 0);
    assert(r1.ok && r1.events == 10 && r1.has_more && !r1.needs_full_resync);
    let r0 = integration_calendar::list_events(100, 200, 0, 10, 200, 0);
    assert(r0.ok && r0.events == 0 && !r0.has_more);

    // 02: diagnostics for 410 Gone resync, 429 rate limit, zero-width window
    let e1 = integration_calendar::list_events(100, 200, 5, 10, 410, 0);
    assert(!e1.ok && e1.rc == 2 && e1.needs_full_resync && integration_calendar::calendar_diagnostic(e1.rc) == "sync_token_expired_410_full_resync");
    let e2 = integration_calendar::list_events(100, 200, 5, 10, 429, 12);
    assert(!e2.ok && e2.rc == 3 && e2.retry_after_sec == 12 && integration_calendar::calendar_diagnostic(e2.rc) == "calendar_rate_limited_429");
    let e3 = integration_calendar::list_events(200, 200, 5, 10, 200, 0);
    assert(!e3.ok && e3.rc == 1 && integration_calendar::calendar_diagnostic(e3.rc) == "invalid_time_window_or_limit");

    // 03: terminal page
    let r2 = integration_calendar::list_events(100, 101, 5, 10, 200, 0);
    assert(r2.ok && r2.events == 5 && !r2.has_more);
    // diagnostic coverage
    assert(integration_calendar::calendar_diagnostic(0) == "ok");
    assert(integration_calendar::calendar_diagnostic(1) == "invalid_time_window_or_limit");
    assert(integration_calendar::calendar_diagnostic(2) == "sync_token_expired_410_full_resync");
    assert(integration_calendar::calendar_diagnostic(3) == "calendar_rate_limited_429");
    assert(integration_calendar::calendar_diagnostic(99) == "unknown_calendar_error");
    assert(integration_calendar::calendar_diagnostic(-1) == "unknown_calendar_error");
    print("E2E OK");
}

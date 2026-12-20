# k-integration-calendar

K0596 · 日历服务接口 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

日历服务 events.list 时间窗与 syncToken 增量同步：校验 timeMin < timeMax、识别 410 Gone 全量重置与 429 退避。

## 架构与安装

根门面 [`integration_calendar.k`](integration_calendar.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import integration_calendar;`：

```sh
k add kense-labs/k-integration-calendar --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](integration_calendar.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：起止时间窗、HTTP 状态 200/410/429、事件分页与重试时间组合。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。

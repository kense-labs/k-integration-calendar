# 有限域契约验证

- 实现提交 `206fce47ae9338bf739a7f7b9cdf6ea340b6dbad`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为日历服务 events.list 时间窗与 syncToken 增量同步：校验 timeMin < timeMax、识别 410 Gone 全量重置与 429 退避。
- [独立判据及枚举](model.k) 生成 9 个观察值，期望为真的有 1 个，为假的有 8 个。
- 输入边界为起止时间窗、HTTP 状态 200/410/429、事件分页与重试时间组合。
- 契约文件 SHA-256 为 `e5bccbdccc9e2c1dd8e99a07be388c4dd3ec726f21853dbfb011d8654a377147`。

## 结果

```text
states: 17 generated, 9 distinct, 0 left on queue, depth 2
actions (times enabled): Done=8 Evaluate=8
VERDICT: PASS
states: 19 generated, 10 distinct, 0 left on queue, depth 2
actions (times enabled): Done=9 Evaluate=9
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `time_min >= time_max` 改为 `time_min > time_max` 后，第 3 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。

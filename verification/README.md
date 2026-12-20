# 有限域契约验证

- 实现提交 `c35678a4825919ff508bfe8d29534488799e5410`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为中英文句界识别器，识别 ASCII 句末符（. ! ?）与中文全角句号（。），输出句数与首句起止字节偏移。
- [独立判据及枚举](model.k) 生成 15 个观察值，期望为真的有 9 个，为假的有 6 个。
- 输入边界为最大句数限制与中英混合标点文本共 24 组状态。
- 契约文件 SHA-256 为 `527190d10dde41427bb6dcff84dd416cea0384577263f669dbaaaf7a8c75a875`。

## 结果

```text
states: 29 generated, 15 distinct, 0 left on queue, depth 2
actions (times enabled): Done=14 Evaluate=14
VERDICT: PASS
states: 31 generated, 16 distinct, 0 left on queue, depth 2
actions (times enabled): Done=15 Evaluate=15
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if max_sentences < 1 || max_sentences > 64 {` 改为 `    if max_sentences < 1 || max_sentences >= 64 {` 后，第 9 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。

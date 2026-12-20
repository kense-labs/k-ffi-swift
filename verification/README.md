# 有限域契约验证

- 实现提交 `2190459de7732ef623be52a7b8b71f51e7ce95c7`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为Swift ARC 对象引用适配器，拒绝保留处于析构中（deiniting）或已释放对象，并追踪强引用计数。
- [独立判据及枚举](model.k) 生成 20 个观察值，期望为真的有 4 个，为假的有 16 个。
- 输入边界为对象强计数 0..4 与 deiniting 状态共 30 组 ARC 保留与释放校验。
- 契约文件 SHA-256 为 `067dff95fab81a7c8f8000f066f98777ef97c00c070567ff54df61abeea530c5`。

## 结果

```text
states: 39 generated, 20 distinct, 0 left on queue, depth 2
actions (times enabled): Done=19 Evaluate=19
VERDICT: PASS
states: 41 generated, 21 distinct, 0 left on queue, depth 2
actions (times enabled): Done=20 Evaluate=20
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if obj.deiniting || obj.strong <= 0 {` 改为 `    if obj.strong <= 0 {` 后，第 6 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。

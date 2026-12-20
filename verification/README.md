# 有限域契约验证

- 实现提交 `91caf3986343ff90458c817e3a5b886207945d94`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为可执行文件内嵌资源目录读取器，按 (type_id, res_id) 定位资源切片并严格校验偏移+长度不越出资源段。
- [独立判据及枚举](model.k) 生成 18 个观察值，期望为真的有 2 个，为假的有 16 个。
- 输入边界为类型 ID、资源 ID 与切片越界共 24 组资源打开校验。
- 契约文件 SHA-256 为 `8c5bc6e137f893f028e144182fd3ba7d65a07d1aebe3ec1e94359f36cb606493`。

## 结果

```text
states: 35 generated, 18 distinct, 0 left on queue, depth 2
actions (times enabled): Done=17 Evaluate=17
VERDICT: PASS
states: 37 generated, 19 distinct, 0 left on queue, depth 2
actions (times enabled): Done=18 Evaluate=18
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `        if t.types[i] == type_id && t.ids[i] == res_id {` 改为 `        if t.types[i] == type_id {` 后，第 1 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。

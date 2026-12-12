# 有限域契约验证

- 实现提交 `889e40f86046399d8b38b10750f3aeb633a90692`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为启动 CBMC 并解析 KPM 风格的英文属性输出。要求结束码 10、cover 断言全部到达、普通属性全部通过。测试使用 KPM 的真实正常与变异日志片段，不运行 C 代码。
- [独立判据及枚举](model.k) 生成 64 个观察值，期望为真的有 3 个，为假的有 61 个。
- 输入边界为0 至 3 个覆盖点与预期数、普通断言失败和超时组合。不支持一般 JSON 输出或多轮合并。
- 契约文件 SHA-256 为 `b85230e8b8cf6789f4e68617502bf8aff8dc84ab81c24802469d6a2d351c30e3`。

## 结果

```text
states: 127 generated, 64 distinct, 0 left on queue, depth 2
actions (times enabled): Done=63 Evaluate=63
VERDICT: PASS
states: 129 generated, 65 distinct, 0 left on queue, depth 2
actions (times enabled): Done=64 Evaluate=64
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    return reached == required && checked > 0;` 改为 `    return reached >= required && checked > 0;` 后，第 6 号观察值出现反例。预期 0，实际 1，后置条件 1。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。

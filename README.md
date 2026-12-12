# k-verify-cbmc

K 语言的有界检查接口库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

启动 CBMC 并解析 KPM 风格的英文属性输出。要求结束码 10、cover 断言全部到达、普通属性全部通过。测试使用 KPM 的真实正常与变异日志片段，不运行 C 代码。

## 使用

```k
import verify_cbmc from "kense-labs/k-verify-cbmc@main";
```

[实际接口](verify_cbmc.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为0 至 3 个覆盖点与预期数、普通断言失败和超时组合。不支持一般 JSON 输出或多轮合并。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。

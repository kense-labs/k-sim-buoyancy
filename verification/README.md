# 有限域契约验证

- 实现提交 `71882225cee81ba710ac3688a711c0d6b6ca1b2c`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为纯 K 阿基米德浮力与排开体积计算器，按物体底部高度与液面高计算浸没高度与排开流体体积，拒绝负尺寸与非正密度。
- [独立判据及枚举](model.k) 生成 6 个观察值，期望为真的有 3 个，为假的有 3 个。
- 输入边界为底面高度、物体高、液面高度与流体密度共 24 组浮力验证。
- 契约文件 SHA-256 为 `f2b393730494b4b16d96f77bf08850787773f6c478d48b7d3cd57c80f3cbbefd`。

## 结果

```text
states: 11 generated, 6 distinct, 0 left on queue, depth 2
actions (times enabled): Done=5 Evaluate=5
VERDICT: PASS
states: 13 generated, 7 distinct, 0 left on queue, depth 2
actions (times enabled): Done=6 Evaluate=6
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    let sub_h = sim_buoyancy_core::clamp_submerged(req.water_y - req.bottom_y, req.height);` 改为 `    let sub_h = req.height;` 后，第 1 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。

# 有限域契约验证

- 实现提交 `d8f474d93a86b85b2b662c8aa817e19fa7cb6ec6`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为代码缩略图采样与滑块比例计算器，按文档总行、可视行数与缩略图槽位高度映射滚动窗口坐标。
- [独立判据及枚举](model.k) 生成 24 个观察值，期望为真的有 5 个，为假的有 19 个。
- 输入边界为总行数、可见行数、顶行与缩略图高度共 48 组缩略图采样验证。
- 契约文件 SHA-256 为 `4563d325d80a30962ca0851e1d7f3358491aa2fac715745f7b6266876ac911be`。

## 结果

```text
states: 47 generated, 24 distinct, 0 left on queue, depth 2
actions (times enabled): Done=23 Evaluate=23
VERDICT: PASS
states: 49 generated, 25 distinct, 0 left on queue, depth 2
actions (times enabled): Done=24 Evaluate=24
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    let slider_y = (top_line * map_h) / total_lines;` 改为 `    let slider_y = 0;` 后，第 13 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。

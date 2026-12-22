# 有限域契约验证

- 实现提交 `65a651db053ea2deb4a439bd63072e8e53351e83`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为支持 2–94 个互异可打印 ASCII 字符、长度 1–65536。random_id 使用 K 系统随机字节并调用同一拒绝采样器，sample 接受确定性输入。给定字节不足或参数无效不追加。未估计熵源质量、碰撞概率或多字节字母表。
- [独立判据及枚举](model.k) 生成 1025 个观察值，期望为真的有 1017 个，为假的有 8 个。
- 输入边界为四种字母表分别遍历全部 256 个字节，按独立预列接收范围核对拒绝边界、映射值和失败保留。端到端另测短输入、重复字符、无效长度、系统随机输出范围和重放。
- 契约文件 SHA-256 为 `255dc51f5050e722e2e27793a5cdcff184e766e76a46f55966e1468c6800f87e`。

## 结果

```text
states: 2049 generated, 1025 distinct, 0 left on queue, depth 2
actions (times enabled): Done=1024 Evaluate=1024
VERDICT: PASS
states: 2051 generated, 1026 distinct, 0 left on queue, depth 2
actions (times enabled): Done=1025 Evaluate=1025
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `            if bv >= ceiling { continue; }` 改为 `            if bv > ceiling { continue; }` 后，第 511 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。

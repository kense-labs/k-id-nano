# k-id-nano

K0185 · 短随机标识 · **实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

支持 2–94 个互异可打印 ASCII 字符、长度 1–65536。random_id 使用 K 系统随机字节并调用同一拒绝采样器，sample 接受确定性输入。给定字节不足或参数无效不追加。未估计熵源质量、碰撞概率或多字节字母表。

## 使用与验证

在消费项目运行 `k add kense-labs/k-id-nano` 和 `k lock`，然后在源码中使用 `import id_nano;`。

[实现](id_nano.k) · [端到端示例](tests/e2e.k) · [验证记录与反例](verification/README.md)

~~~sh
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
~~~

四种字母表分别遍历全部 256 个字节，按独立预列接收范围核对拒绝边界、映射值和失败保留。端到端另测短输入、重复字符、无效长度、系统随机输出范围和重放。

[设计](DESIGN.md)、[接口草案](API.md)和[验收规划](ACCEPTANCE.md)保留立项时的约定。已验证边界以当前证据为准。

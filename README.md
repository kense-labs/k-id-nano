# k-id-nano

K0185 · 短随机标识 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

支持 2–94 个互异可打印 ASCII 字符、长度 1–65536。random_id 使用 K 系统随机字节并调用同一拒绝采样器，sample 接受确定性输入。给定字节不足或参数无效不追加。未估计熵源质量、碰撞概率或多字节字母表。

## 架构与安装

公开接口与实现位于 [`id_nano.k`](id_nano.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import id_nano;`：

```sh
k add kense-labs/k-id-nano --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](id_nano.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：四种字母表分别遍历全部 256 个字节，按独立预列接收范围核对拒绝边界、映射值和失败保留。端到端另测短输入、重复字符、无效长度、系统随机输出范围和重放。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。

# 短随机标识接口草案

建议导入名为 `id_nano`。以下为讨论用伪签名，未承诺 K ABI。

```text
random_id(input, options) -> Result
nano_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 标识参数与数据源，首个夹具使用「为短随机标识构造最小有效标识参数与数据源，调用 random_id。对照组覆盖固定输入和两种数据长度」 |
| 成功 | 返回标识或采样结果，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。熵源或输入不足时不返回伪造结果 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |

## v0.3.0 新增接口

- `hex_alphabet`: 小写十六进制字符表常量。
- `bitmask(alphabet_len: i64) -> i64`: 计算字符表长度对应的最小 `2^k - 1` 掩码。
- `is_valid_id(id: const u8[:], alphabet: const u8[:], size: i64) -> bool`: 校验标识长度及字符集归属。
- `sample_default(bytes: const u8[:], out: u8[>..]&) -> i64`: 从至少 21 字节随机输入直接生成标准 21 字符 URL-safe 标识。
- `default_id(out: u8[>..]&) -> i64`: 使用系统熵源生成标准 21 字符 URL-safe 标识。

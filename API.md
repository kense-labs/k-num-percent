# 百分比运算接口草案

建议导入名为 `num_percent`。以下为讨论用伪签名，未承诺 K ABI。

```text
percent_of(total: i64, bps: i64, out: i64&) -> i64
split_share(total: i64, bps: i64, out: PercentShare&) -> i64
apply_markup(total: i64, bps: i64, out: i64&) -> i64
apply_discount(total: i64, bps: i64, out: i64&) -> i64
ratio_to_bps(part: i64, total: i64, out_bps: i64&) -> i64
percent_change_bps(old_val: i64, new_val: i64, out_bps: i64&) -> i64
bps_to_f64(bps: i64) -> f64
percent_diagnostic(rc: i64) -> const u8[:]
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 带精度的数值，首个夹具使用「为百分比运算构造最小有效带精度的数值，调用 percent_of。对照组覆盖零、最小正数和边界值」 |
| 成功 | 返回数值与精度信息，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。溢出或精度不足时显式报告 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |

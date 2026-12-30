# LabFit — 本科实验数据处理工具箱

用 MoonBit 编写的本科实验数据处理工具箱，面向物理化学、化工原理、电化学等实验课程中反复出现的数据处理环节。

## 功能

- 基础统计：均值、样本标准差、极差
- 最小二乘线性拟合：斜率、截距、决定系数 R²、残差
- 有效数字修约：四舍六入五成双
- 不确定度：A 类不确定度、合成不确定度、相对误差
- CSV/TSV 数据导入
- Markdown 实验报告片段生成（数据表 + 拟合结果）

## 快速开始

```bash
moon test        # 运行单元测试
moon run cmd/main  # 运行示例程序
```

## License

MIT

## API 一览

| 函数 | 说明 |
| --- | --- |
| `mean(xs)` / `sample_std(xs)` / `range(xs)` | 均值、样本标准差、极差 |
| `linear_fit(xs, ys)` | 最小二乘拟合，返回斜率/截距/R²/残差 |
| `predict(fit, x)` | 用拟合结果预测 |
| `round_sig(x, n)` / `round_places(x, p)` | 有效数字/小数位修约（四舍六入五成双） |
| `type_a_uncertainty(xs)` | A 类标准不确定度 |
| `combined_uncertainty(us)` / `expanded_uncertainty(u)` | 合成/扩展不确定度 |
| `relative_error_percent(m, r)` | 相对误差（%） |
| `format_result(value, u)` | 测量结果表述修约 |
| `parse_xy_csv(text)` | CSV/TSV 两列数据导入，无法解析的行计入 `skipped_rows`，原始数值文本保留在 `x_raw`/`y_raw` |
| `markdown_report(data)` | Markdown 数据表 + 拟合结果 |

## 使用场景

1. 物理化学实验：蒸气压、反应速率等数据的线性拟合与 R² 表述
2. 电化学实验：电位-电流数据整理与有效数字修约
3. 通用重复测量：均值、A 类不确定度与结果表述（value ± U）

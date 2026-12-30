///|
/// Markdown 实验报告片段生成：数据表与拟合结果表述，
/// 可直接粘贴进实验报告。

///|
/// 生成两列数据的 Markdown 表格。
pub fn markdown_table(data : XYData) -> String {
  let sb = StringBuilder()
  sb.write_string("| \{data.x_name} | \{data.y_name} |\n")
  sb.write_string("| --- | --- |\n")
  let n = if data.xs.length() < data.ys.length() {
    data.xs.length()
  } else {
    data.ys.length()
  }
  for i = 0; i < n; i = i + 1 {
    // 优先输出原始文本，保留 2.340 这类有效数字写法。
    let x_text = if i < data.x_raw.length() {
      data.x_raw[i]
    } else {
      "\{data.xs[i]}"
    }
    let y_text = if i < data.y_raw.length() {
      data.y_raw[i]
    } else {
      "\{data.ys[i]}"
    }
    sb.write_string("| \{x_text} | \{y_text} |\n")
  }
  sb.to_string()
}

///|
/// 生成拟合结果表述段落：方程、R² 与数据点数。
pub fn fit_summary(fit : LinearFit, x_name : String, y_name : String) -> String {
  let slope = round_sig(fit.slope, 4)
  let intercept = round_sig(fit.intercept, 4)
  let r2 = round_places(fit.r_squared, 4)
  let sign = if intercept < 0.0 { "-" } else { "+" }
  "线性拟合结果：\{y_name} = \{slope} * \{x_name} \{sign} \{intercept.abs()}，决定系数 R² = \{r2}。"
}

///|
/// 生成完整报告片段：数据表 + 拟合结果。
/// 拟合失败（数据不足）时只输出数据表。
pub fn markdown_report(data : XYData) -> String {
  let sb = StringBuilder()
  sb.write_string(markdown_table(data))
  sb.write_string("\n")
  match linear_fit(data.xs, data.ys) {
    Some(fit) => sb.write_string(fit_summary(fit, data.x_name, data.y_name))
    None => sb.write_string("数据点不足，无法进行线性拟合。")
  }
  sb.write_string("\n")
  sb.to_string()
}

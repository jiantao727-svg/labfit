///|
/// CSV/TSV 数据导入：把实验仪器导出的文本解析为两列数值。

///|
/// 两列数值数据。
pub struct XYData {
  xs : Array[Double]
  ys : Array[Double]
  x_name : String
  y_name : String
  /// 原始数值文本，用于在报告表格中保留有效数字写法（如 2.340）。
  x_raw : Array[String]
  y_raw : Array[String]
  /// 无法解析而跳过的数据行数（不含表头与空行）。
  skipped_rows : Int
}

///|
/// 解析两列 CSV/TSV 文本。
/// - 分隔符自动识别：逗号、制表符或分号
/// - 首行若含非数值内容则视为表头，取作列名
/// - 空行跳过；无法解析的数据行跳过并计入 skipped_rows
pub fn parse_xy_csv(text : String) -> XYData {
  let xs : Array[Double] = []
  let ys : Array[Double] = []
  let x_raw : Array[String] = []
  let y_raw : Array[String] = []
  let mut skipped_rows = 0
  let mut x_name = "x"
  let mut y_name = "y"
  let mut first = true
  // 去掉文件头 BOM，避免污染首列名或首个数字。
  let body = if text.has_prefix("\u{feff}") {
    text[1:].to_owned()
  } else {
    text
  }
  for line in body.split("\n") {
    let trimmed = line.trim()
    if trimmed.length() == 0 {
      continue
    }
    let sep : String = if trimmed.contains("\t") {
      "\t"
    } else if trimmed.contains(";") {
      ";"
    } else {
      ","
    }
    let parts : Array[String] = []
    for p in trimmed.split(sep) {
      parts.push(p.trim().to_owned())
    }
    if parts.length() < 2 {
      if !first {
        skipped_rows = skipped_rows + 1
      }
      first = false
      continue
    }
    match (parse_opt(parts[0]), parse_opt(parts[1])) {
      (Some(x), Some(y)) => {
        xs.push(x)
        ys.push(y)
        x_raw.push(parts[0])
        y_raw.push(parts[1])
      }
      _ =>
        if first {
          x_name = parts[0]
          y_name = parts[1]
        } else {
          skipped_rows = skipped_rows + 1
        }
    }
    first = false
  }
  { xs, ys, x_name, y_name, x_raw, y_raw, skipped_rows }
}

///|
/// 解析浮点数，失败返回 None。
fn parse_opt(s : String) -> Double? {
  try Some(@string.parse_double(s)) catch {
    _ => None
  }
}

///|
/// CSV/TSV 数据导入：把实验仪器导出的文本解析为两列数值。

///|
/// 两列数值数据。
pub struct XYData {
  xs : Array[Double]
  ys : Array[Double]
  x_name : String
  y_name : String
}

///|
/// 解析两列 CSV/TSV 文本。
/// - 分隔符自动识别：逗号、制表符或分号
/// - 首行若含非数值内容则视为表头，取作列名
/// - 空行与无法解析的行跳过
pub fn parse_xy_csv(text : String) -> XYData {
  let xs : Array[Double] = []
  let ys : Array[Double] = []
  let mut x_name = "x"
  let mut y_name = "y"
  let mut first = true
  for line in text.split("\n") {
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
      continue
    }
    match (parse_opt(parts[0]), parse_opt(parts[1])) {
      (Some(x), Some(y)) => {
        xs.push(x)
        ys.push(y)
      }
      _ =>
        if first {
          x_name = parts[0]
          y_name = parts[1]
        }
    }
    first = false
  }
  { xs, ys, x_name, y_name }
}

///|
/// 解析浮点数，失败返回 None。
fn parse_opt(s : String) -> Double? {
  try Some(@string.parse_double(s)) catch {
    _ => None
  }
}

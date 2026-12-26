///|
/// 基础统计：均值、样本标准差、极差。
/// 面向实验报告中的重复测量数据处理。

///|
/// 算术平均值。空数组返回 0.0。
pub fn mean(xs : Array[Double]) -> Double {
  if xs.length() == 0 {
    return 0.0
  }
  let mut sum = 0.0
  for x in xs {
    sum += x
  }
  sum / xs.length().to_double()
}

///|
/// 样本标准差（贝塞尔校正，分母 n-1）。
/// 数据少于 2 个时返回 0.0。
pub fn sample_std(xs : Array[Double]) -> Double {
  let n = xs.length()
  if n < 2 {
    return 0.0
  }
  let m = mean(xs)
  let mut ss = 0.0
  for x in xs {
    let d = x - m
    ss += d * d
  }
  (ss / (n - 1).to_double()).sqrt()
}

///|
/// 极差：最大值减最小值。空数组返回 0.0。
pub fn range(xs : Array[Double]) -> Double {
  if xs.length() == 0 {
    return 0.0
  }
  let mut lo = xs[0]
  let mut hi = xs[0]
  for x in xs {
    if x < lo {
      lo = x
    }
    if x > hi {
      hi = x
    }
  }
  hi - lo
}

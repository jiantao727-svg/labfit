///|
/// 不确定度与误差：A 类不确定度、合成不确定度、相对误差。

///|
/// A 类标准不确定度：重复测量列的标准偏差除以 sqrt(n)。
/// 数据少于 2 个时返回 0.0。
pub fn type_a_uncertainty(xs : Array[Double]) -> Double {
  let n = xs.length()
  if n < 2 {
    return 0.0
  }
  sample_std(xs) / n.to_double().sqrt()
}

///|
/// 合成标准不确定度：各分量平方和的平方根。
pub fn combined_uncertainty(components : Array[Double]) -> Double {
  let mut ss = 0.0
  for u in components {
    ss += u * u
  }
  ss.sqrt()
}

///|
/// 扩展不确定度：U = k * u_c，k 为包含因子（常用 k=2）。
pub fn expanded_uncertainty(u_c : Double, k~ : Double = 2.0) -> Double {
  k * u_c
}

///|
/// 相对误差（百分数）：|measured - reference| / |reference| * 100。
/// 参考值为 0 时返回 0.0。
pub fn relative_error_percent(measured : Double, reference : Double) -> Double {
  if reference == 0.0 {
    return 0.0
  }
  (measured - reference).abs() / reference.abs() * 100.0
}

///|
/// 测量结果表述：value ± U（U 修约到 1 位有效数字，
/// value 修约到与 U 相同的小数位）。返回 (value, U)。
pub fn format_result(value : Double, u : Double) -> (Double, Double) {
  let u_rounded = round_sig(u, 1)
  if u_rounded == 0.0 {
    return (value, 0.0)
  }
  let exp = @math.log10(u_rounded.abs()).floor()
  let places = (-exp).to_int()
  (round_places(value, places), u_rounded)
}

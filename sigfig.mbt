///|
/// 有效数字修约：四舍六入五成双（银行家舍入），
/// 符合 GB/T 8170 数值修约规则。

///|
/// 将 x 修约到 n 位有效数字（n >= 1）。
/// 例：round_sig(2.5, 1) = 2，round_sig(3.5, 1) = 4，
/// round_sig(0.125, 2) = 0.12。
pub fn round_sig(x : Double, n : Int) -> Double {
  if x == 0.0 || n < 1 {
    return x
  }
  let sign = if x < 0.0 { -1.0 } else { 1.0 }
  let ax = x.abs()
  // 数量级：ax = m * 10^exp，其中 1 <= m < 10
  let exp = @math.log10(ax).floor()
  let scale = @math.pow(10.0, exp - (n - 1).to_double())
  let scaled = ax / scale
  let floored = scaled.floor()
  let frac = scaled - floored
  let rounded = if frac < 0.5 {
    floored
  } else if frac > 0.5 {
    floored + 1.0
  } else if floored % 2.0 == 0.0 {
    floored // 五成双：保留位为偶数则舍去
  } else {
    floored + 1.0 // 保留位为奇数则进位
  }
  // 清除浮点尾巴：清理精度随数量级走，
  // 避免极小量级（如 1.2e-12）被固定小数位清成 0。
  let cleanup_places = (2.0 - (exp - (n - 1).to_double())).to_int()
  round_places(sign * rounded * scale, cleanup_places)
}

///|
/// 将 x 修约到小数点后 places 位（四舍六入五成双）。
pub fn round_places(x : Double, places : Int) -> Double {
  let scale = @math.pow(10.0, places.to_double())
  let scaled = x * scale
  let sign = if scaled < 0.0 { -1.0 } else { 1.0 }
  let a = scaled.abs()
  let floored = a.floor()
  let frac = a - floored
  let rounded = if frac < 0.5 {
    floored
  } else if frac > 0.5 {
    floored + 1.0
  } else if floored % 2.0 == 0.0 {
    floored
  } else {
    floored + 1.0
  }
  sign * rounded / scale
}

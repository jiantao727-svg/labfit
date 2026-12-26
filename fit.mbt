///|
/// 最小二乘线性拟合：y = slope * x + intercept。

///|
/// 线性拟合结果。
#derive(Debug)
pub struct LinearFit {
  slope : Double
  intercept : Double
  r_squared : Double
  residuals : Array[Double]
}

///|
/// 对等长数据 (xs, ys) 做最小二乘线性拟合。
/// 数据不足 2 点或 x 无变化时返回 None。
pub fn linear_fit(xs : Array[Double], ys : Array[Double]) -> LinearFit? {
  let n = xs.length()
  if n < 2 || ys.length() != n {
    return None
  }
  let mx = mean(xs)
  let my = mean(ys)
  let mut sxx = 0.0
  let mut sxy = 0.0
  for i = 0; i < n; i = i + 1 {
    let dx = xs[i] - mx
    sxx += dx * dx
    sxy += dx * (ys[i] - my)
  }
  if sxx == 0.0 {
    return None
  }
  let slope = sxy / sxx
  let intercept = my - slope * mx
  let mut ss_res = 0.0
  let mut ss_tot = 0.0
  let residuals : Array[Double] = []
  for i = 0; i < n; i = i + 1 {
    let r = ys[i] - (slope * xs[i] + intercept)
    residuals.push(r)
    ss_res += r * r
    let dy = ys[i] - my
    ss_tot += dy * dy
  }
  let r_squared = if ss_tot == 0.0 { 1.0 } else { 1.0 - ss_res / ss_tot }
  Some({ slope, intercept, r_squared, residuals })
}

///|
/// 用拟合结果预测 x 处的 y 值。
pub fn predict(fit : LinearFit, x : Double) -> Double {
  fit.slope * x + fit.intercept
}

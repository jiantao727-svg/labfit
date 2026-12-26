///|
/// LabFit 示例：物理化学实验中蒸气压随温度变化的数据处理。
/// 运行：moon run cmd/main
fn main {
  let csv =
    #|T/K,p/kPa
    #|293.15,2.34
    #|303.15,4.24
    #|313.15,7.38
    #|323.15,12.35
    #|333.15,19.94
    #|
  let data = @labfit.parse_xy_csv(csv)
  println(@labfit.markdown_report(data))
  // 重复测量结果表述示例
  let readings = [9.81, 9.79, 9.83, 9.80, 9.82]
  let u = @labfit.type_a_uncertainty(readings)
  let (value, uncertainty) = @labfit.format_result(@labfit.mean(readings), u)
  println("g = \{value} ± \{uncertainty} m/s²（A 类不确定度）")
}

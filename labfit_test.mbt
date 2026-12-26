///|
fn approx(a : Double, b : Double) -> Bool {
  (a - b).abs() < 1.0e-9
}

///|
test "mean and sample_std" {
  assert_true(approx(mean([1.0, 2.0, 3.0, 4.0]), 2.5))
  assert_true(approx(sample_std([2.0, 4.0, 4.0, 4.0, 5.0, 5.0, 7.0, 9.0]), 2.138089935299395))
  assert_true(approx(range([3.0, 1.0, 7.0]), 6.0))
  assert_true(approx(mean([]), 0.0))
}

///|
test "linear_fit recovers exact line" {
  let fit = linear_fit([0.0, 1.0, 2.0, 3.0], [1.0, 3.0, 5.0, 7.0]).unwrap()
  assert_true(approx(fit.slope, 2.0))
  assert_true(approx(fit.intercept, 1.0))
  assert_true(approx(fit.r_squared, 1.0))
  assert_true(approx(predict(fit, 10.0), 21.0))
}

///|
test "linear_fit rejects degenerate input" {
  assert_true(linear_fit([1.0], [2.0]) is None)
  assert_true(linear_fit([1.0, 1.0], [2.0, 3.0]) is None)
}

///|
test "round_sig half to even" {
  assert_true(approx(round_sig(2.5, 1), 2.0))
  assert_true(approx(round_sig(3.5, 1), 4.0))
  assert_true(approx(round_sig(0.125, 2), 0.12))
  assert_true(approx(round_sig(0.135, 2), 0.14))
  assert_true(approx(round_sig(12345.0, 3), 12300.0))
}

///|
test "uncertainty" {
  assert_true(approx(combined_uncertainty([3.0, 4.0]), 5.0))
  assert_true(approx(expanded_uncertainty(0.5), 1.0))
  assert_true(approx(relative_error_percent(10.2, 10.0), 2.0))
  let (v, u) = format_result(9.8123, 0.034)
  assert_true(approx(u, 0.03))
  assert_true(approx(v, 9.81))
}

///|
test "parse_xy_csv with header" {
  let data = parse_xy_csv("T/K,p/kPa\n300,101.3\n310,104.7\n")
  assert_eq(data.x_name, "T/K")
  assert_eq(data.y_name, "p/kPa")
  assert_eq(data.xs.length(), 2)
  assert_true(approx(data.ys[1], 104.7))
}

///|
test "markdown_report contains table and fit" {
  let data = parse_xy_csv("x,y\n0,1\n1,3\n2,5\n")
  let report = markdown_report(data)
  assert_true(report.contains("| x | y |"))
  assert_true(report.contains("R² = 1"))
}

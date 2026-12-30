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

///|
test "round_sig tiny and large magnitudes" {
  // 极小量级不能被清理成 0
  assert_true(approx(round_sig(1.234e-12, 2), 1.2e-12))
  assert_true(approx(round_sig(9.876e-9, 3), 9.88e-9))
  // 大量级与负数
  assert_true(approx(round_sig(123456.0, 3), 123000.0))
  assert_true(approx(round_sig(-2.5, 1), -2.0))
  assert_true(approx(round_sig(-3.5, 1), -4.0))
  assert_true(approx(round_sig(0.0, 3), 0.0))
}

///|
test "fit_summary negative intercept sign" {
  let data = parse_xy_csv("T/K,p/kPa\n293.15,2.34\n303.15,4.24\n313.15,7.38\n323.15,12.35\n333.15,19.94\n")
  let report = markdown_report(data)
  assert_true(report.contains("- 126.4"))
  assert_true(!report.contains("+ -"))
}

///|
test "parse_xy_csv counts skipped rows" {
  let data = parse_xy_csv("x,y\n0,1\nbad,row\n1,3\n2\n3,7\n")
  assert_eq(data.xs.length(), 3)
  assert_eq(data.skipped_rows, 2)
}

///|
test "parse_xy_csv separators and no header" {
  let tsv = parse_xy_csv("0\t1.5\n1\t2.5\n")
  assert_eq(tsv.xs.length(), 2)
  assert_eq(tsv.skipped_rows, 0)
  let semi = parse_xy_csv("x;y\n0;1\n1;3\n")
  assert_eq(semi.x_name, "x")
  assert_eq(semi.ys.length(), 2)
  let empty = parse_xy_csv("")
  assert_eq(empty.xs.length(), 0)
  assert_eq(empty.skipped_rows, 0)
}

///|
test "markdown_table preserves significant figures" {
  let data = parse_xy_csv("T/K,p/kPa\n293.15,2.340\n303.15,4.240\n")
  let table = markdown_table(data)
  assert_true(table.contains("| 293.15 | 2.340 |"))
  assert_true(table.contains("| 303.15 | 4.240 |"))
}

///|
test "stats and uncertainty edge cases" {
  assert_true(approx(sample_std([5.0]), 0.0))
  assert_true(approx(range([]), 0.0))
  assert_true(approx(type_a_uncertainty([5.0]), 0.0))
  assert_true(approx(relative_error_percent(1.0, 0.0), 0.0))
  assert_true(approx(combined_uncertainty([]), 0.0))
  let (v, u) = format_result(9.8123, 0.0)
  assert_true(approx(v, 9.8123))
  assert_true(approx(u, 0.0))
}

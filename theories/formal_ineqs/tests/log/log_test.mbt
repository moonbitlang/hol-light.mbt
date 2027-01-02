///|
test "in-memory arithmetic logs retain readable contents" {
  @log.load_alone()
  assert_eq(@log.log_contents("mul_lo"), None)
  @log.open_log("mul_lo")
  @log.append_to_log("mul_lo")("10:1,0;2,0")
  @log.append_to_log("mul_lo")("10:3,1;4,1")
  assert_eq(@log.log_contents("mul_lo"), Some("10:1,0;2,0\n10:3,1;4,1\n"))
  // Formatting directly through log_fmt writes into the same buffer, and
  // reading log_contents mid-box does not disrupt formatter indentation.
  match @log.log_fmt("mul_lo") {
    Some(fmt) => {
      fmt.open_vbox(2)
      fmt.print_string("a")
      ignore(@log.log_contents("mul_lo"))
      fmt.print_space()
      fmt.print_string("b")
      fmt.close_box()
    }
    None => fail("expected open formatter")
  }
  @log.close_log("mul_lo")
  assert_eq(@log.log_fmt("mul_lo") is None, true)
  // Appending to a closed log is a no-op; prior contents remain readable.
  @log.append_to_log("mul_lo")("ignored")
  assert_eq(@log.log_contents("mul_lo"), Some("10:1,0;2,0\n10:3,1;4,1\na\n  b"))
  // Re-opening starts a fresh buffer.
  @log.open_log("mul_lo")
  assert_eq(@log.log_contents("mul_lo"), Some(""))
  @log.open_log("add_lo")
  @log.append_to_log("add_lo")("line")
  @log.close_all_logs(())
  assert_eq(@log.log_fmt("mul_lo") is None, true)
  assert_eq(@log.log_fmt("add_lo") is None, true)
  assert_eq(@log.log_contents("add_lo"), Some("line\n"))
}

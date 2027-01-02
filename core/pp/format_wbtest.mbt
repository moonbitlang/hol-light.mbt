///|
test "the queue does not retain consumed entries" {
  let buf = StringBuilder()
  let fmt = formatter_of_buffer(buf)
  for _ in 0..<10000 {
    fmt.open_vbox(0)
    fmt.print_string(".")
    fmt.print_space()
    fmt.close_box()
  }
  assert_true(fmt.queue.length() < 4096)
  fmt.print_flush()
  assert_true(buf.to_string().length() > 10000)
}

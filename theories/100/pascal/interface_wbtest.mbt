///|
test "100/pascal fast_load restores quotient-type witnesses" {
  @theory.fast_load.val = true
  load()
  assert_true(@kernel.trusted_theories().any(n => n == "100/pascal"))
  let (th1, th2) = line_tybij()
  assert_true(@kernel.hyp(th1).is_empty())
  assert_true(@kernel.hyp(th2).is_empty())
  assert_true(@kernel.hyp(thm("PASCAL_DIRECT")).is_empty())
}

///|
test "Tutorial/Defining_new_types fast-load restores the quotient lifting rule" {
  @theory.fast_load.val = true
  load()
  assert_true(
    @kernel.trusted_theories().any(n => n == "Tutorial/Defining_new_types"),
  )
  let lifted = line_lift_thm(thm("DIRECTION_AXIOM_1"))
  assert_true(@kernel.hyp(lifted).is_empty())
  assert_eq(
    @kernel.alphaorder(
      @kernel.concl(lifted),
      @kernel.concl(thm("LINE_AXIOM_1")),
    ),
    0,
  )
}

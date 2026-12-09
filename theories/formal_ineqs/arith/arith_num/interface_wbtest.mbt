///|
test "Formal_ineqs/arith/arith_num falls back to proving for non-default base" {
  @theory.fast_load.val = true
  @arith_options.load()
  @arith_options.base().val = 10L
  load()
  assert_eq(arith_base(), 10L)
  assert_eq(num_name(), "NUM10")
  assert_true(
    !@kernel.trusted_theories().any(n => n == "Formal_ineqs/arith/arith_num"),
  )
}

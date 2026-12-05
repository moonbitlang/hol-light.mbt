///|
test "Library/prime fast_load restores theorems and conversions" {
  @theory.fast_load.val = true
  load()
  assert_true(@kernel.trusted_theories().any(n => n == "Library/prime"))
  // Verify materialized theorems are well-formed and have empty hypotheses.
  assert_true(@kernel.hyp(prime_2()).is_empty())
  assert_true(@kernel.hyp(euclid()).is_empty())
  // Verify live conversions built on top of fast-loaded theorems prove fresh goals.
  let g_th = gcd_conv(@term_syntax.parse_term("gcd((12, 18))"))
  assert_eq(
    @equal.rhs(@kernel.concl(g_th)),
    @term_syntax.parse_term("6"),
  )
  let d_th = divides_conv(@term_syntax.parse_term("divides(7, 42)"))
  assert_eq(
    @equal.rhs(@kernel.concl(d_th)),
    @term_syntax.parse_term("true"),
  )
}

///|
test "Library/prime fast_load restores theorems and conversions" {
  let has_prime = (@theory.lookup_artifact("Library/prime") catch { _ => None })
    is Some(_)
  @theory.fast_load.val = true
  load()
  assert_eq(
    @kernel.trusted_theories().any(n => n == "Library/prime"),
    has_prime,
  )
  // Verify materialized theorems are well-formed and have empty hypotheses.
  assert_true(@kernel.hyp(thm("PRIME_2")).is_empty())
  assert_true(@kernel.hyp(thm("EUCLID")).is_empty())
  // Verify live conversions built on top of fast-loaded theorems prove fresh goals.
  let g_th = gcd_conv(@term_syntax.parse_term("gcd((12, 18))"))
  assert_eq(@equal.rhs(@kernel.concl(g_th)), @term_syntax.parse_term("6"))
  let d_th = divides_conv(@term_syntax.parse_term("divides(7, 42)"))
  assert_eq(@equal.rhs(@kernel.concl(d_th)), @term_syntax.parse_term("true"))
}

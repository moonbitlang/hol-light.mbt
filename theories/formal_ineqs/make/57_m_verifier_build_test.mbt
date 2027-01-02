// Load-safety test for Formal_ineqs/verifier/m_verifier_build.

///|
test "Formal_ineqs/verifier/m_verifier_build loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Formal_ineqs/verifier/m_verifier_build",
    () => @m_verifier_build.load(),
    deps=() => {
      @informal_verifier.load()
      @eval_interval.load()
      @more_float.load()
      @m_taylor.load()
      @verifier_options.load()
      @misc_vars.load()
    },
  )
}

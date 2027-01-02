// Load-safety test for Formal_ineqs/informal/informal_eval_interval.

///|
test "Formal_ineqs/informal/informal_eval_interval loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Formal_ineqs/informal/informal_eval_interval",
    () => @informal_eval_interval.load(),
    deps=() => {
      @informal_matan.load()
      @informal_exp.load()
      @informal_log.load()
      @informal_atn.load()
      @informal_asn_acs.load()
      @informal_sin_cos.load()
    },
  )
}

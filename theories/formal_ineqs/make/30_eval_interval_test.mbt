// Load-safety test for Formal_ineqs/arith/eval_interval.

///|
test "Formal_ineqs/arith/eval_interval loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Formal_ineqs/arith/eval_interval",
    () => @eval_interval.load(),
    deps=() => {
      @matan_eval.load()
      @float_pow.load()
      @more_float.load()
      @exp_eval.load()
      @log_eval.load()
      @atn_eval.load()
      @asn_acs_eval.load()
      @cos_eval.load()
      @sin_eval.load()
      @misc_functions.load()
      @misc_vars.load()
    },
  )
}

// Load-safety test for Formal_ineqs/trig/poly_eval.

///|
test "Formal_ineqs/trig/poly_eval loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Formal_ineqs/trig/poly_eval",
    () => @poly_eval.load(),
    deps=() => {
      @poly.load()
      @misc_functions.load()
      @misc_vars.load()
      @more_float.load()
    },
  )
}

// Load-safety test for Formal_ineqs/arith/arith_nat.

///|
test "Formal_ineqs/arith/arith_nat loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Formal_ineqs/arith/arith_nat",
    () => @arith_nat.load(),
    deps=() => {
      @arith_cache.load()
      @arith_options.load()
    },
  )
}

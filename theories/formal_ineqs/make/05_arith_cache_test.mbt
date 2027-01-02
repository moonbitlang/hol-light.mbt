// Load-safety test for Formal_ineqs/arith/arith_cache.

///|
test "Formal_ineqs/arith/arith_cache loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Formal_ineqs/arith/arith_cache",
    () => @arith_cache.load(),
    deps=() => {
      @arith_num.load()
      @arith_options.load()
    },
  )
}

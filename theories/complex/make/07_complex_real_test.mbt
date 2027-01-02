// Load-safety test for Complex/complex_real.

///|
test "Complex/complex_real loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Complex/complex_real",
    () => @complex_real.load(),
    deps=() => @complex_grobner.load(),
  )
}

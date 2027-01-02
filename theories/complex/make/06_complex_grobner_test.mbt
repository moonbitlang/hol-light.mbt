// Load-safety test for Complex/complex_grobner.

///|
test "Complex/complex_grobner loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Complex/complex_grobner",
    () => @complex_grobner.load(),
    deps=() => {
      @quelim.load()
      @complexnumbers.load()
    },
  )
}

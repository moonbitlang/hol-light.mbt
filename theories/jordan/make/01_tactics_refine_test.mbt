// Load-safety test for Jordan/tactics_refine.

///|
test "Jordan/tactics_refine loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Jordan/tactics_refine",
    () => @tactics_refine.load(),
    deps=() => {
      @analysis.load()
      @transc.load()
      @polylog.load()
    },
  )
}

// Load-safety test for EC/computegroup.

///|
test "EC/computegroup loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "EC/computegroup",
    () => @computegroup.load(),
    deps=() => {
      @grouptheory.load()
      @ringtheory.load()
    },
  )
}

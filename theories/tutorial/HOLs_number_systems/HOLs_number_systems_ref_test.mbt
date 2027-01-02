// Load-safety test for Tutorial/HOLs_number_systems.

///|
test "Tutorial/HOLs_number_systems loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Tutorial/HOLs_number_systems",
    () => @HOLs_number_systems.load(),
    deps=() => {
      @cooper.load()
      @rqe_make.load()
    },
  )
}

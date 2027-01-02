// Load-safety test for Rqe/timers.

///|
test "Rqe/timers loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Rqe/timers",
    () => @timers.load(),
    deps=() => @rqe_list.load(),
  )
}

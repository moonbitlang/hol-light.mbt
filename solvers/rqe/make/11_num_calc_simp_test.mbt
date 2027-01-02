// Load-safety test for Rqe/num_calc_simp.

///|
test "Rqe/num_calc_simp loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Rqe/num_calc_simp",
    () => @num_calc_simp.load(),
    deps=() => @timers.load(),
  )
}

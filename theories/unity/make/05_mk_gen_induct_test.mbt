// Kernel-safety and interface-verification test for Unity/mk_gen_induct.

///|
test "Unity/mk_gen_induct verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Unity/mk_gen_induct")
  @mk_gen_induct.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Unity/mk_gen_induct"),
    @mk_gen_induct.theory_interface,
  )
}

// Kernel-safety and interface-verification test for Unity/mk_ensures.

///|
test "Unity/mk_ensures verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Unity/mk_ensures")
  @mk_ensures.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Unity/mk_ensures"),
    @mk_ensures.theory_interface,
  )
}

// Kernel-safety and interface-verification test for Unity/mk_unless.

///|
test "Unity/mk_unless verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Unity/mk_unless")
  @mk_unless.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Unity/mk_unless"),
    @mk_unless.theory_interface,
  )
}

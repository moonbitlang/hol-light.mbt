// Kernel-safety and interface-verification test for 100/pick.

///|
test "100/pick verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/pick")
  @pick.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/pick"),
    @pick.theory_interface,
  )
}

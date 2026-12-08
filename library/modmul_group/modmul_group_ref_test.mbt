// Kernel-safety and interface-verification test for Library/modmul_group.

///|
test "Library/modmul_group verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Library/modmul_group")
  @modmul_group.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Library/modmul_group"),
    @modmul_group.theory_interface,
  )
}

// Kernel-safety and interface-verification test for Tutorial/Linking_external_tools.

///|
test "Tutorial/Linking_external_tools verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Tutorial/Linking_external_tools")
  @Linking_external_tools.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Tutorial/Linking_external_tools"),
    @Linking_external_tools.theory_interface,
  )
}

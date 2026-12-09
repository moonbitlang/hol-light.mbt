// Kernel-safety and interface-verification test for Tutorial/Abstractions_and_quantifiers.

///|
test "Tutorial/Abstractions_and_quantifiers verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Tutorial/Abstractions_and_quantifiers")
  @Abstractions_and_quantifiers.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Tutorial/Abstractions_and_quantifiers"),
    @Abstractions_and_quantifiers.theory_interface,
  )
}

// Kernel-safety and interface-verification test for Tutorial/Custom_tactics.

///|
test "Tutorial/Custom_tactics verifies checked-in interface" {
  @testkit.force_prove("Tutorial/Custom_tactics")
  @Custom_tactics.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Tutorial/Custom_tactics"),
    @Custom_tactics.theory_interface,
  )
}

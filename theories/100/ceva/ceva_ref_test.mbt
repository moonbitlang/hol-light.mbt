// Kernel-safety and interface-verification test for 100/ceva.

///|
test "100/ceva verifies checked-in interface" {
  @testkit.force_prove("100/ceva")
  @ceva.load()
  @testkit.check_axioms()
  assert_eq(@theory.export_theory_interface("100/ceva"), @ceva.theory_interface)
}

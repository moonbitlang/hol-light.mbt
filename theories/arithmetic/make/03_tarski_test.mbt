// Kernel-safety and interface-verification test for Arithmetic/tarski.

///|
test "Arithmetic/tarski verifies checked-in interface" {
  @testkit.force_prove("Arithmetic/tarski")
  @tarski.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Arithmetic/tarski"),
    @tarski.theory_interface,
  )
}

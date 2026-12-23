// Kernel-safety and interface-verification test for Arithmetic/definability.

///|
test "Arithmetic/definability verifies checked-in interface" {
  @testkit.force_prove("Arithmetic/definability")
  @definability.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Arithmetic/definability"),
    @definability.theory_interface,
  )
}

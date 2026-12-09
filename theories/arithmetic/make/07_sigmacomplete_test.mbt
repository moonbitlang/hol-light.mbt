// Kernel-safety and interface-verification test for Arithmetic/sigmacomplete.

///|
test "Arithmetic/sigmacomplete verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Arithmetic/sigmacomplete")
  @sigmacomplete.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Arithmetic/sigmacomplete"),
    @sigmacomplete.theory_interface,
  )
}

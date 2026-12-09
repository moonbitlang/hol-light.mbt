// Kernel-safety and interface-verification test for Arithmetic/fol.

///|
test "Arithmetic/fol verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Arithmetic/fol")
  @fol.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Arithmetic/fol"),
    @fol.theory_interface,
  )
}

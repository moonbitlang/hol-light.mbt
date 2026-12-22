// Kernel-safety and interface-verification test for Tutorial/Vectors.

///|
test "Tutorial/Vectors verifies checked-in interface" {
  @testkit.force_prove("Tutorial/Vectors")
  @Vectors.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Tutorial/Vectors"),
    @Vectors.theory_interface,
  )
}

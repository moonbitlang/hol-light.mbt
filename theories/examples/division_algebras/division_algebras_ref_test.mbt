// Kernel-safety and interface-verification test for Examples/division_algebras.

///|
test "Examples/division_algebras verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Examples/division_algebras")
  @division_algebras.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Examples/division_algebras"),
    @division_algebras.theory_interface,
  )
}

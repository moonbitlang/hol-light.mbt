// Kernel-safety and interface-verification test for 100/dirichlet.

///|
test "100/dirichlet verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/dirichlet")
  @dirichlet.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/dirichlet"),
    @dirichlet.theory_interface,
  )
}

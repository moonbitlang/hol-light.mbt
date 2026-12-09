// Kernel-safety and interface-verification test for Rqe/asym.

///|
test "Rqe/asym verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Rqe/asym")
  @asym.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Rqe/asym"),
    @asym.theory_interface,
  )
}

// Kernel-safety and interface-verification test for Rqe/rol.

///|
test "Rqe/rol verifies checked-in interface" {
  @testkit.force_prove("Rqe/rol")
  @rol.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Rqe/rol"),
    @rol.theory_interface,
  )
}

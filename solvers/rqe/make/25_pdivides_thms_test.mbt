// Kernel-safety and interface-verification test for Rqe/pdivides_thms.

///|
test "Rqe/pdivides_thms verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Rqe/pdivides_thms")
  @pdivides_thms.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Rqe/pdivides_thms"),
    @pdivides_thms.theory_interface,
  )
}

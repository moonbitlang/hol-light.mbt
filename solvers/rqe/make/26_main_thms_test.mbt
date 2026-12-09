// Kernel-safety and interface-verification test for Rqe/main_thms.

///|
test "Rqe/main_thms verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Rqe/main_thms")
  @main_thms.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Rqe/main_thms"),
    @main_thms.theory_interface,
  )
}

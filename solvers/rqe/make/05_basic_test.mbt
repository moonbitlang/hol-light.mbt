// Kernel-safety and interface-verification test for Rqe/basic.

///|
test "Rqe/basic verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Rqe/basic")
  @basic.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Rqe/basic"),
    @basic.theory_interface,
  )
}

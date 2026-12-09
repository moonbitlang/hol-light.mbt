// Kernel-safety and interface-verification test for Rqe/defs.

///|
test "Rqe/defs verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Rqe/defs")
  @defs.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Rqe/defs"),
    @defs.theory_interface,
  )
}

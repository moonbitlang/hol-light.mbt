// Kernel-safety and interface-verification test for Rqe/list_rewrites.

///|
test "Rqe/list_rewrites verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Rqe/list_rewrites")
  @list_rewrites.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Rqe/list_rewrites"),
    @list_rewrites.theory_interface,
  )
}

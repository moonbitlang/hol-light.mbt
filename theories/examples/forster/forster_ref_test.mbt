// Kernel-safety and interface-verification test for Examples/forster.

///|
test "Examples/forster verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Examples/forster")
  @forster.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Examples/forster"),
    @forster.theory_interface,
  )
}

// Kernel-safety and interface-verification test for 100/desargues.

///|
test "100/desargues verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/desargues")
  @desargues.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/desargues"),
    @desargues.theory_interface,
  )
}

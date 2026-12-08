// Kernel-safety and interface-verification test for Examples/dlo.

///|
test "Examples/dlo verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Examples/dlo")
  @dlo.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Examples/dlo"),
    @dlo.theory_interface,
  )
}

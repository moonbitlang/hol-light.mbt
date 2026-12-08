// Kernel-safety and interface-verification test for Examples/lucas_lehmer.

///|
test "Examples/lucas_lehmer verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Examples/lucas_lehmer")
  @lucas_lehmer.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Examples/lucas_lehmer"),
    @lucas_lehmer.theory_interface,
  )
}

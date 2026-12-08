// Kernel-safety and interface-verification test for Examples/polylog.

///|
test "Examples/polylog verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Examples/polylog")
  @polylog.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Examples/polylog"),
    @polylog.theory_interface,
  )
}

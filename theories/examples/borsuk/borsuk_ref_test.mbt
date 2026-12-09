// Kernel-safety and interface-verification test for Examples/borsuk.

///|
test "Examples/borsuk verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Examples/borsuk")
  @borsuk.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Examples/borsuk"),
    @borsuk.theory_interface,
  )
}

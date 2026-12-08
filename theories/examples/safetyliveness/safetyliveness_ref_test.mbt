// Kernel-safety and interface-verification test for Examples/safetyliveness.

///|
test "Examples/safetyliveness verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Examples/safetyliveness")
  @safetyliveness.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Examples/safetyliveness"),
    @safetyliveness.theory_interface,
  )
}

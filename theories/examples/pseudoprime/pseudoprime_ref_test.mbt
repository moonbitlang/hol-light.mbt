// Kernel-safety and interface-verification test for Examples/pseudoprime.

///|
test "Examples/pseudoprime verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Examples/pseudoprime")
  @pseudoprime.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Examples/pseudoprime"),
    @pseudoprime.theory_interface,
  )
}

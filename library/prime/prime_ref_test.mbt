// Kernel-safety and interface-verification test for Library/prime.

///|
test "Library/prime verifies checked-in interface" {
  @testkit.force_prove("Library/prime")
  @prime.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Library/prime"),
    @prime.theory_interface,
  )
}

// Kernel-safety and interface-verification test for 100/independence.

///|
test "100/independence verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/independence")
  @independence.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/independence"),
    @independence.theory_interface,
  )
}

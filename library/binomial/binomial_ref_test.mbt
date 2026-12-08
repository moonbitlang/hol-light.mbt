// Kernel-safety and interface-verification test for Library/binomial.

///|
test "Library/binomial verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Library/binomial")
  @binomial.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Library/binomial"),
    @binomial.theory_interface,
  )
}

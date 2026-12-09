// Kernel-safety and interface-verification test for 100/ratcountable.

///|
test "100/ratcountable verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/ratcountable")
  @ratcountable.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/ratcountable"),
    @ratcountable.theory_interface,
  )
}

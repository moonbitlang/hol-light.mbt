// Kernel-safety and interface-verification test for 100/realsuncountable.

///|
test "100/realsuncountable verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/realsuncountable")
  @realsuncountable.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/realsuncountable"),
    @realsuncountable.theory_interface,
  )
}

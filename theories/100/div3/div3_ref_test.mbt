// Kernel-safety and interface-verification test for 100/div3.

///|
test "100/div3 verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/div3")
  @div3.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/div3"),
    @div3.theory_interface,
  )
}

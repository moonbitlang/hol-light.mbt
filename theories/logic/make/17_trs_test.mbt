// Kernel-safety and interface-verification test for Logic/trs.

///|
test "Logic/trs verifies checked-in interface" {
  @testkit.force_prove("Logic/trs")
  @trs.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Logic/trs"),
    @trs.theory_interface,
  )
}

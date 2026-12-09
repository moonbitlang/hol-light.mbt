// Kernel-safety and interface-verification test for Logic/prenex.

///|
test "Logic/prenex verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Logic/prenex")
  @prenex.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Logic/prenex"),
    @prenex.theory_interface,
  )
}

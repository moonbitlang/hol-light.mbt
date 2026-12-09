// Kernel-safety and interface-verification test for Logic/birkhoff.

///|
test "Logic/birkhoff verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Logic/birkhoff")
  @birkhoff.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Logic/birkhoff"),
    @birkhoff.theory_interface,
  )
}

// Kernel-safety and interface-verification test for Tutorial/Tactics_and_tacticals.

///|
test "Tutorial/Tactics_and_tacticals verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Tutorial/Tactics_and_tacticals")
  @Tactics_and_tacticals.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Tutorial/Tactics_and_tacticals"),
    @Tactics_and_tacticals.theory_interface,
  )
}

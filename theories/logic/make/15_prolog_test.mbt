// Kernel-safety and interface-verification test for Logic/prolog.

///|
test "Logic/prolog verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Logic/prolog")
  @prolog.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Logic/prolog"),
    @prolog.theory_interface,
  )
}

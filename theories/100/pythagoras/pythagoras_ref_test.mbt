// Kernel-safety and interface-verification test for 100/pythagoras.

///|
test "100/pythagoras verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/pythagoras")
  @pythagoras.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/pythagoras"),
    @pythagoras.theory_interface,
  )
}

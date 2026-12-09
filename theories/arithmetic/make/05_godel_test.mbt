// Kernel-safety and interface-verification test for Arithmetic/godel.

///|
test "Arithmetic/godel verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Arithmetic/godel")
  @godel.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Arithmetic/godel"),
    @godel.theory_interface,
  )
}

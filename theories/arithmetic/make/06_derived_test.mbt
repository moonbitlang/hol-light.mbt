// Kernel-safety and interface-verification test for Arithmetic/derived.

///|
test "Arithmetic/derived verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Arithmetic/derived")
  @derived.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Arithmetic/derived"),
    @derived.theory_interface,
  )
}

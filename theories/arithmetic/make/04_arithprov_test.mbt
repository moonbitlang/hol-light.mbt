// Kernel-safety and interface-verification test for Arithmetic/arithprov.

///|
test "Arithmetic/arithprov verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Arithmetic/arithprov")
  @arithprov.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Arithmetic/arithprov"),
    @arithprov.theory_interface,
  )
}

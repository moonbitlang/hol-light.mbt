// Kernel-safety and interface-verification test for Boyer_Moore/equalities.

///|
test "Boyer_Moore/equalities verifies checked-in interface" {
  @testkit.force_prove("Boyer_Moore/equalities")
  @equalities.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Boyer_Moore/equalities"),
    @equalities.theory_interface,
  )
}

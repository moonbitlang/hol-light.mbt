// Kernel-safety and interface-verification test for Boyer_Moore/terms_and_clauses.

///|
test "Boyer_Moore/terms_and_clauses verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Boyer_Moore/terms_and_clauses")
  @terms_and_clauses.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Boyer_Moore/terms_and_clauses"),
    @terms_and_clauses.theory_interface,
  )
}

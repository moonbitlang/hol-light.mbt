// Kernel-safety and interface-verification test for 100/polyhedron.

///|
test "100/polyhedron verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/polyhedron")
  @polyhedron.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/polyhedron"),
    @polyhedron.theory_interface,
  )
}

// Kernel-safety and interface-verification test for Ntrie/ntrie.

///|
test "Ntrie/ntrie verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Ntrie/ntrie")
  @ntrie.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Ntrie/ntrie"),
    @ntrie.theory_interface,
  )
  check_ntrie_term_construction()
  check_ntrie_disjointness_without_sugar()
}

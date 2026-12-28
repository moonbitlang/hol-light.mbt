///|
test "EC/edwards448 fast-loads its interface" {
  @theory.fast_load.val = true
  @edwards.load()
  @excluderoots.load()
  @computegroup.load()
  // Capture only this theory's declarations when re-exporting the import.
  thm_store.mark_proof_start()
  load()
  assert_true(@kernel.trusted_theories().any(n => n == "EC/edwards448"))
  assert_true(@kernel.hyp(thm("EDWARDS448_GROUP")).is_empty())
  assert_true(@kernel.hyp(thm("CYCLIC_EDWARDS448_GROUP")).is_empty())
  assert_eq(thm_store.export_interface(), theory_interface)
}

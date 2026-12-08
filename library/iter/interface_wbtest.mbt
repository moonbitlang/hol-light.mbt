///|
test "Library/iter fast-loads from checked-in theory_interface" {
  @theory.fast_load.val = true
  thm_store.mark_proof_start()
  load()
  assert_true(@kernel.trusted_theories().any(n => n == "Library/iter"))
  assert_true(@kernel.hyp(thm("ITER")).is_empty())
  assert_true(@kernel.hyp(thm("ITER_ADD")).is_empty())
  assert_true(@kernel.hyp(thm("ORDER_EXISTENCE_FINITE")).is_empty())
  assert_eq(thm_store.export_interface(), theory_interface)
}

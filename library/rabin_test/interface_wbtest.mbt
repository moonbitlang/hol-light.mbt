///|
test "Library/rabin_test fast-loads all theorems from its interface" {
  @theory.fast_load.val = true
  @fieldtheory.load()
  thm_store.mark_proof_start()
  load()
  assert_true(@kernel.trusted_theories().any(n => n == "Library/rabin_test"))
  assert_true(@kernel.hyp(thm("RABIN_IRREDUCIBILITY_TEST")).is_empty())
  assert_eq(thm_store.export_interface(), theory_interface)
}

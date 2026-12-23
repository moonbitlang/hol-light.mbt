///|
test "Autoformalization/fifteen_theorem fast-loads its interface and tactics" {
  @theory.fast_load.val = true
  @isum.load()
  @three_squares.load()
  // Capture only this theory's declarations when re-exporting the import.
  thm_store.mark_proof_start()
  load()
  assert_true(
    @kernel.trusted_theories().any(n => n == "Autoformalization/fifteen_theorem"),
  )
  assert_true(cross124_finite_shift_tac_c.is_set())
  assert_true(cross124_bounded_finite_shift_selector_tac_c.is_set())
  assert_true(cross124_90_finite_shift_tac_c.is_set())
  assert_true(@kernel.hyp(thm("FIFTEEN_THEOREM")).is_empty())
  assert_eq(thm_store.export_interface(), theory_interface)
}

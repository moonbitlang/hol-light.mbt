///|
test "RichterHilbertAxiomGeometry/TarskiAxiomGeometry_read fast_load succeeds" {
  @theory.fast_load.val = true
  load()
  assert_true(
    @kernel.trusted_theories().any(n => {
      n == "RichterHilbertAxiomGeometry/TarskiAxiomGeometry_read"
    }),
  )
}

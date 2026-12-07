// Load-fidelity test for Library/matroids.ml: replays tools/ocaml_ref/Library_matroids_ref.ml
// (keep in sync; refresh with tools/ocaml_ref/refresh_ref.py).

///|
using @testkit {stm, sthm}

///|
test "Library/matroids matches Library/matroids.ml" {
  @matroids.load()
  let log = @testkit.Log::new()
  log.capture_reports()
  for
    th in [
      "simp", "theorems", "ind_defs", "class", "trivia", "canon", "meson", "firstorder",
      "metis", "thecops", "quot", "impconv", "pair", "compute", "nums", "recursion",
      "arith", "wf", "calc_num", "normalizer", "grobner", "ind_types", "lists", "realax",
      "calc_int", "realarith", "real", "calc_rat", "int", "sets", "iterate", "cart",
      "define", "Library/wo", "Library/card", "Library/matroids",
    ] {
    log.show_theory_output(th)
  }
  log.show_theory_trace("Library/matroids")
  log.capture_stdout()
  // BEGIN generated theorem list
  log.attempt("matroid_tybij", () => sthm(@matroids.thm("matroid_tybij")))
  log.attempt("matroid_set", () => sthm(@matroids.thm("matroid_set")))
  log.attempt("matroid_span", () => sthm(@matroids.thm("matroid_span")))
  log.attempt("MATROID_SPAN_SUBSET", () => sthm(@matroids.thm("MATROID_SPAN_SUBSET")))
  log.attempt("MATROID_SPAN_SUPERSET", () => {
    sthm(@matroids.thm("MATROID_SPAN_SUPERSET"))
  })
  log.attempt("MATROID_SPAN_MONO", () => sthm(@matroids.thm("MATROID_SPAN_MONO")))
  log.attempt("MATROID_SPAN_SPAN", () => sthm(@matroids.thm("MATROID_SPAN_SPAN")))
  log.attempt("MATROID_SPAN_FINITARY", () => {
    sthm(@matroids.thm("MATROID_SPAN_FINITARY"))
  })
  log.attempt("MATROID_SPAN_EXCHANGE", () => {
    sthm(@matroids.thm("MATROID_SPAN_EXCHANGE"))
  })
  log.attempt("MATROID_SPAN_INC", () => sthm(@matroids.thm("MATROID_SPAN_INC")))
  log.attempt("SUBSET_MATROID_SPAN", () => sthm(@matroids.thm("SUBSET_MATROID_SPAN")))
  log.attempt("MATROID_SPAN_MINIMAL", () => {
    sthm(@matroids.thm("MATROID_SPAN_MINIMAL"))
  })
  log.attempt("MATROID_SPAN_SET", () => sthm(@matroids.thm("MATROID_SPAN_SET")))
  log.attempt("MATROID_SPAN_EQ", () => sthm(@matroids.thm("MATROID_SPAN_EQ")))
  log.attempt("MATROID_SPAN_EQ_SET", () => sthm(@matroids.thm("MATROID_SPAN_EQ_SET")))
  log.attempt("MATROID_SPAN_SUBSET_EQ", () => {
    sthm(@matroids.thm("MATROID_SPAN_SUBSET_EQ"))
  })
  log.attempt("MATROID_SPAN_INTER_SUBSET", () => {
    sthm(@matroids.thm("MATROID_SPAN_INTER_SUBSET"))
  })
  log.attempt("MATROID_SPAN_UNION", () => sthm(@matroids.thm("MATROID_SPAN_UNION")))
  log.attempt("MATROID_SPAN_UNION_LEFT", () => {
    sthm(@matroids.thm("MATROID_SPAN_UNION_LEFT"))
  })
  log.attempt("MATROID_SPAN_UNION_RIGHT", () => {
    sthm(@matroids.thm("MATROID_SPAN_UNION_RIGHT"))
  })
  log.attempt("MATROID_SPAN_UNION_SUBSET", () => {
    sthm(@matroids.thm("MATROID_SPAN_UNION_SUBSET"))
  })
  log.attempt("MATROID_SPAN_EXCHANGE_DELETE", () => {
    sthm(@matroids.thm("MATROID_SPAN_EXCHANGE_DELETE"))
  })
  log.attempt("MATROID_SPAN_UNION_EQ", () => {
    sthm(@matroids.thm("MATROID_SPAN_UNION_EQ"))
  })
  log.attempt("MATROID_SPAN_INSERT_EQ", () => {
    sthm(@matroids.thm("MATROID_SPAN_INSERT_EQ"))
  })
  log.attempt("MATROID_SPAN_DELETE_EQ", () => {
    sthm(@matroids.thm("MATROID_SPAN_DELETE_EQ"))
  })
  log.attempt("MATROID_SPAN_TRANS", () => sthm(@matroids.thm("MATROID_SPAN_TRANS")))
  log.attempt("MATROID_SPAN_FINITARY_GEN", () => {
    sthm(@matroids.thm("MATROID_SPAN_FINITARY_GEN"))
  })
  log.attempt("MATROID_SPAN_FINITARY_MINIMAL", () => {
    sthm(@matroids.thm("MATROID_SPAN_FINITARY_MINIMAL"))
  })
  log.attempt("matroid_spanning", () => sthm(@matroids.thm("matroid_spanning")))
  log.attempt("matroid_independent", () => sthm(@matroids.thm("matroid_independent")))
  log.attempt("matroid_basis", () => sthm(@matroids.thm("matroid_basis")))
  log.attempt("matroid_dependent", () => sthm(@matroids.thm("matroid_dependent")))
  log.attempt("MATROID_SPANNING_IMP_SUBSET", () => {
    sthm(@matroids.thm("MATROID_SPANNING_IMP_SUBSET"))
  })
  log.attempt("MATROID_INDEPENDENT_IMP_SUBSET", () => {
    sthm(@matroids.thm("MATROID_INDEPENDENT_IMP_SUBSET"))
  })
  log.attempt("MATROID_DEPENDENT_IMP_SUBSET", () => {
    sthm(@matroids.thm("MATROID_DEPENDENT_IMP_SUBSET"))
  })
  log.attempt("MATROID_BASIS_IMP_SUBSET", () => {
    sthm(@matroids.thm("MATROID_BASIS_IMP_SUBSET"))
  })
  log.attempt("MATROID_SPANNING_ALT", () => {
    sthm(@matroids.thm("MATROID_SPANNING_ALT"))
  })
  log.attempt("MATROID_SPANNING_SET", () => {
    sthm(@matroids.thm("MATROID_SPANNING_SET"))
  })
  log.attempt("MATROID_INDEPENDENT", () => {
    sthm(@matroids.thm("MATROID_INDEPENDENT"))
  })
  log.attempt("MATROID_DEPENDENT", () => sthm(@matroids.thm("MATROID_DEPENDENT")))
  log.attempt("MATROID_INDEPENDENT_EMPTY", () => {
    sthm(@matroids.thm("MATROID_INDEPENDENT_EMPTY"))
  })
  log.attempt("MATROID_INDEPENDENT_MONO", () => {
    sthm(@matroids.thm("MATROID_INDEPENDENT_MONO"))
  })
  log.attempt("MATROID_INDEPENDENT_FINITARY", () => {
    sthm(@matroids.thm("MATROID_INDEPENDENT_FINITARY"))
  })
  log.attempt("MATROID_DEPENDENT_FINITARY", () => {
    sthm(@matroids.thm("MATROID_DEPENDENT_FINITARY"))
  })
  log.attempt("MATROID_INDEPENDENT_INSERT", () => {
    sthm(@matroids.thm("MATROID_INDEPENDENT_INSERT"))
  })
  log.attempt("MATROID_SPAN_PSUBSET_INDEPENDENT", () => {
    sthm(@matroids.thm("MATROID_SPAN_PSUBSET_INDEPENDENT"))
  })
  log.attempt("MATROID_SPAN_PSUBSET_EXPLICIT", () => {
    sthm(@matroids.thm("MATROID_SPAN_PSUBSET_EXPLICIT"))
  })
  log.attempt("MATROID_SPANNING_SUBSET_INDEPENDENT", () => {
    sthm(@matroids.thm("MATROID_SPANNING_SUBSET_INDEPENDENT"))
  })
  log.attempt("MATROID_SPANNING_PSUBSET_INDEPENDENT", () => {
    sthm(@matroids.thm("MATROID_SPANNING_PSUBSET_INDEPENDENT"))
  })
  log.attempt("MATROID_MAXIMAL_INDEPENDENT_SUBSET_SPAN", () => {
    sthm(@matroids.thm("MATROID_MAXIMAL_INDEPENDENT_SUBSET_SPAN"))
  })
  log.attempt("MATROID_BASIS_EQ_MAXIMAL_INDEPENDENT", () => {
    sthm(@matroids.thm("MATROID_BASIS_EQ_MAXIMAL_INDEPENDENT"))
  })
  log.attempt("MATROID_BASIS_EQ_MINIMAL_SPANNING", () => {
    sthm(@matroids.thm("MATROID_BASIS_EQ_MINIMAL_SPANNING"))
  })
  log.attempt("MATROID_INDEPENDENT_CHAIN", () => {
    sthm(@matroids.thm("MATROID_INDEPENDENT_CHAIN"))
  })
  log.attempt("MATROID_SPAN_CHAIN", () => sthm(@matroids.thm("MATROID_SPAN_CHAIN")))
  log.attempt("MATROID_INTERMEDIATE_SPAN", () => {
    sthm(@matroids.thm("MATROID_INTERMEDIATE_SPAN"))
  })
  log.attempt("MATROID_INTERMEDIATE_BASIS", () => {
    sthm(@matroids.thm("MATROID_INTERMEDIATE_BASIS"))
  })
  log.attempt("MATROID_INDEPENDENT_EXTENDS_TO_BASIS", () => {
    sthm(@matroids.thm("MATROID_INDEPENDENT_EXTENDS_TO_BASIS"))
  })
  log.attempt("MATROID_BASIS_EXISTS", () => {
    sthm(@matroids.thm("MATROID_BASIS_EXISTS"))
  })
  log.attempt("MATROID_SPANNING_CONTAINS_BASIS", () => {
    sthm(@matroids.thm("MATROID_SPANNING_CONTAINS_BASIS"))
  })
  log.attempt("MATROID_SPAN_DEPENDENCE", () => {
    sthm(@matroids.thm("MATROID_SPAN_DEPENDENCE"))
  })
  log.attempt("MATROID_STEINITZ_EXCHANGE", () => {
    sthm(@matroids.thm("MATROID_STEINITZ_EXCHANGE"))
  })
  log.attempt("MATROID_INDEPENDENT_CARD_LE_SPAN_FINITE", () => {
    sthm(@matroids.thm("MATROID_INDEPENDENT_CARD_LE_SPAN_FINITE"))
  })
  log.attempt("MATROID_EQ_SPANS_FINITE", () => {
    sthm(@matroids.thm("MATROID_EQ_SPANS_FINITE"))
  })
  log.attempt("MATROID_EQ_SPANS_SIZE", () => {
    sthm(@matroids.thm("MATROID_EQ_SPANS_SIZE"))
  })
  log.attempt("MATROID_BASES_FINITE", () => {
    sthm(@matroids.thm("MATROID_BASES_FINITE"))
  })
  log.attempt("MATROID_BASES_SIZE", () => sthm(@matroids.thm("MATROID_BASES_SIZE")))
  log.attempt("MATROID_INDEPENDENT_CARD_LE_SPAN", () => {
    sthm(@matroids.thm("MATROID_INDEPENDENT_CARD_LE_SPAN"))
  })
  log.attempt("MATROID_INDEPENDENT_CARD_LE_SPANNING", () => {
    sthm(@matroids.thm("MATROID_INDEPENDENT_CARD_LE_SPANNING"))
  })
  log.attempt("MATROID_EQ_SPANS_CARD_EQ", () => {
    sthm(@matroids.thm("MATROID_EQ_SPANS_CARD_EQ"))
  })
  log.attempt("MATROID_BASES_CARD_EQ", () => {
    sthm(@matroids.thm("MATROID_BASES_CARD_EQ"))
  })
  log.attempt("MATROID_INDEPENDENT_SPANNING_FINITE", () => {
    sthm(@matroids.thm("MATROID_INDEPENDENT_SPANNING_FINITE"))
  })
  log.attempt("MATROID_DEPENDENT_FINITARY_MINIMAL", () => {
    sthm(@matroids.thm("MATROID_DEPENDENT_FINITARY_MINIMAL"))
  })
  log.attempt("MATROID_MINIMALLY_DEPENDENT", () => {
    sthm(@matroids.thm("MATROID_MINIMALLY_DEPENDENT"))
  })
  log.attempt("MATROID_MINIMALLY_DEPENDENT_SUBSET", () => {
    sthm(@matroids.thm("MATROID_MINIMALLY_DEPENDENT_SUBSET"))
  })
  log.attempt("matroid_subspace", () => sthm(@matroids.thm("matroid_subspace")))
  log.attempt("MATROID_SUBSPACE_IMP_SUBSET", () => {
    sthm(@matroids.thm("MATROID_SUBSPACE_IMP_SUBSET"))
  })
  log.attempt("MATROID_SUBSPACE_SET", () => {
    sthm(@matroids.thm("MATROID_SUBSPACE_SET"))
  })
  log.attempt("MATROID_SUBSPACE_SPAN", () => {
    sthm(@matroids.thm("MATROID_SUBSPACE_SPAN"))
  })
  log.attempt("MATROID_SUBSPACE", () => sthm(@matroids.thm("MATROID_SUBSPACE")))
  log.attempt("MATROID_SUBSPACE_INTERS", () => {
    sthm(@matroids.thm("MATROID_SUBSPACE_INTERS"))
  })
  log.attempt("MATROID_SUBSPACE_INTER", () => {
    sthm(@matroids.thm("MATROID_SUBSPACE_INTER"))
  })
  log.attempt("MATROID_SPAN_INTER_SPANS", () => {
    sthm(@matroids.thm("MATROID_SPAN_INTER_SPANS"))
  })
  log.attempt("MATROID_SUBSPACE_CHAIN", () => {
    sthm(@matroids.thm("MATROID_SUBSPACE_CHAIN"))
  })
  log.attempt("MATROID_SPAN_SUBSPACE", () => {
    sthm(@matroids.thm("MATROID_SPAN_SUBSPACE"))
  })
  log.attempt("MATROID_SPAN_EQ_SELF", () => {
    sthm(@matroids.thm("MATROID_SPAN_EQ_SELF"))
  })
  log.attempt("MATROID_SPAN_OF_SUBSPACE", () => {
    sthm(@matroids.thm("MATROID_SPAN_OF_SUBSPACE"))
  })
  log.attempt("MATROID_SPAN_SUBSET_SUBSPACE", () => {
    sthm(@matroids.thm("MATROID_SPAN_SUBSET_SUBSPACE"))
  })
  log.attempt("submatroid", () => sthm(@matroids.thm("submatroid")))
  log.attempt("SUBMATROID_GEN", () => sthm(@matroids.thm("SUBMATROID_GEN")))
  log.attempt("SUBMATROID", () => sthm(@matroids.thm("SUBMATROID")))
  log.attempt("SUBMATROID_SPAN", () => sthm(@matroids.thm("SUBMATROID_SPAN")))
  log.attempt("SUBMATROID_SUBSET", () => sthm(@matroids.thm("SUBMATROID_SUBSET")))
  log.attempt("SUBMATROID_SET", () => sthm(@matroids.thm("SUBMATROID_SET")))
  log.attempt("MATROID_INDEPENDENT_SUBMATROID", () => {
    sthm(@matroids.thm("MATROID_INDEPENDENT_SUBMATROID"))
  })
  log.attempt("MATROID_SPANNING_SUBMATROID", () => {
    sthm(@matroids.thm("MATROID_SPANNING_SUBMATROID"))
  })
  log.attempt("MATROID_SPANNING_SUBMATROID_SELF", () => {
    sthm(@matroids.thm("MATROID_SPANNING_SUBMATROID_SELF"))
  })
  log.attempt("MATROID_BASIS_SUBMATROID", () => {
    sthm(@matroids.thm("MATROID_BASIS_SUBMATROID"))
  })
  log.attempt("MATROID_SUBSET_CONTAINS_BASIS", () => {
    sthm(@matroids.thm("MATROID_SUBSET_CONTAINS_BASIS"))
  })
  log.attempt("MATROID_STEINITZ_EXCHANGE_FINITE", () => {
    sthm(@matroids.thm("MATROID_STEINITZ_EXCHANGE_FINITE"))
  })
  log.attempt("MATROID_STEINITZ_EXCHANGE_ALT", () => {
    sthm(@matroids.thm("MATROID_STEINITZ_EXCHANGE_ALT"))
  })
  log.attempt("matroid_finite_dimensional", () => {
    sthm(@matroids.thm("matroid_finite_dimensional"))
  })
  log.attempt("matroid_dimension", () => sthm(@matroids.thm("matroid_dimension")))
  log.attempt("matroid_finite_dim", () => sthm(@matroids.thm("matroid_finite_dim")))
  log.attempt("matroid_dim", () => sthm(@matroids.thm("matroid_dim")))
  log.attempt("MATROID_FINITE_DIM_IMP_SUBSET", () => {
    sthm(@matroids.thm("MATROID_FINITE_DIM_IMP_SUBSET"))
  })
  log.attempt("MATROID_FINITE_DIM_SET", () => {
    sthm(@matroids.thm("MATROID_FINITE_DIM_SET"))
  })
  log.attempt("MATROID_DIM_SET", () => sthm(@matroids.thm("MATROID_DIM_SET")))
  log.attempt("MATROID_FINITE_DIM_SPAN_EQ", () => {
    sthm(@matroids.thm("MATROID_FINITE_DIM_SPAN_EQ"))
  })
  log.attempt("MATROID_FINITE_DIM_SPAN", () => {
    sthm(@matroids.thm("MATROID_FINITE_DIM_SPAN"))
  })
  log.attempt("MATROID_DIM_SPAN", () => sthm(@matroids.thm("MATROID_DIM_SPAN")))
  log.attempt("MATROID_FINITE_DIMENSIONAL", () => {
    sthm(@matroids.thm("MATROID_FINITE_DIMENSIONAL"))
  })
  log.attempt("MATROID_FINITE_DIMENSIONAL_BASIS", () => {
    sthm(@matroids.thm("MATROID_FINITE_DIMENSIONAL_BASIS"))
  })
  log.attempt("MATROID_FINITE_DIMENSIONAL_CONTAINS_BASIS", () => {
    sthm(@matroids.thm("MATROID_FINITE_DIMENSIONAL_CONTAINS_BASIS"))
  })
  log.attempt("MATROID_FINITE_DIMENSIONAL_ANY", () => {
    sthm(@matroids.thm("MATROID_FINITE_DIMENSIONAL_ANY"))
  })
  log.attempt("MATROID_FINITE_DIM", () => {
    sthm(@matroids.thm("MATROID_FINITE_DIM"))
  })
  log.attempt("MATROID_FINITE_DIM_SUBSET", () => {
    sthm(@matroids.thm("MATROID_FINITE_DIM_SUBSET"))
  })
  log.attempt("MATROID_FINITE_DIM_BASIS", () => {
    sthm(@matroids.thm("MATROID_FINITE_DIM_BASIS"))
  })
  log.attempt("MATROID_FINITE_DIMENSIONAL_DIM", () => {
    sthm(@matroids.thm("MATROID_FINITE_DIMENSIONAL_DIM"))
  })
  log.attempt("FINITE_IMP_MATROID_FINITE_DIM", () => {
    sthm(@matroids.thm("FINITE_IMP_MATROID_FINITE_DIM"))
  })
  log.attempt("MATROID_FINITE_DIM_FINITE", () => {
    sthm(@matroids.thm("MATROID_FINITE_DIM_FINITE"))
  })
  log.attempt("MATROID_FINITE_DIM_EMPTY", () => {
    sthm(@matroids.thm("MATROID_FINITE_DIM_EMPTY"))
  })
  log.attempt("MATROID_FINITE_DIM_MONO", () => {
    sthm(@matroids.thm("MATROID_FINITE_DIM_MONO"))
  })
  log.attempt("MATROID_FINITE_DIM_UNION", () => {
    sthm(@matroids.thm("MATROID_FINITE_DIM_UNION"))
  })
  log.attempt("MATROID_FINITE_DIM_INSERT", () => {
    sthm(@matroids.thm("MATROID_FINITE_DIM_INSERT"))
  })
  log.attempt("MATROID_DIMENSION_ALT", () => {
    sthm(@matroids.thm("MATROID_DIMENSION_ALT"))
  })
  log.attempt("MATROID_DIM_BASIS", () => sthm(@matroids.thm("MATROID_DIM_BASIS")))
  log.attempt("MATROID_DIM_ALT", () => sthm(@matroids.thm("MATROID_DIM_ALT")))
  log.attempt("MATROID_DIMENSION_UNIQUE", () => {
    sthm(@matroids.thm("MATROID_DIMENSION_UNIQUE"))
  })
  log.attempt("MATROID_DIMENSION_EQ_CARD", () => {
    sthm(@matroids.thm("MATROID_DIMENSION_EQ_CARD"))
  })
  log.attempt("MATROID_DIM_UNIQUE_ALT", () => {
    sthm(@matroids.thm("MATROID_DIM_UNIQUE_ALT"))
  })
  log.attempt("MATROID_DIM_UNIQUE", () => sthm(@matroids.thm("MATROID_DIM_UNIQUE")))
  log.attempt("MATROID_SPAN_DIM_EQ", () => sthm(@matroids.thm("MATROID_SPAN_DIM_EQ")))
  log.attempt("MATROID_SPAN_INSERT_REFL", () => {
    sthm(@matroids.thm("MATROID_SPAN_INSERT_REFL"))
  })
  log.attempt("MATROID_BASIS_EXISTS_DIMENSION", () => {
    sthm(@matroids.thm("MATROID_BASIS_EXISTS_DIMENSION"))
  })
  log.attempt("MATROID_BASIS_EXISTS_DIM", () => {
    sthm(@matroids.thm("MATROID_BASIS_EXISTS_DIM"))
  })
  log.attempt("MATROID_CONTAINS_BASIS_DIM", () => {
    sthm(@matroids.thm("MATROID_CONTAINS_BASIS_DIM"))
  })
  log.attempt("MATROID_DIM_EQ_CARD_GEN", () => {
    sthm(@matroids.thm("MATROID_DIM_EQ_CARD_GEN"))
  })
  log.attempt("MATROID_DIM_EQ_CARD", () => sthm(@matroids.thm("MATROID_DIM_EQ_CARD")))
  log.attempt("MATROID_DIMENSION_LE", () => {
    sthm(@matroids.thm("MATROID_DIMENSION_LE"))
  })
  log.attempt("MATROID_DIMENSION_FINITE_LE", () => {
    sthm(@matroids.thm("MATROID_DIMENSION_FINITE_LE"))
  })
  log.attempt("MATROID_DIM_LE", () => sthm(@matroids.thm("MATROID_DIM_LE")))
  log.attempt("MATROID_DIM_FINITE_LE", () => {
    sthm(@matroids.thm("MATROID_DIM_FINITE_LE"))
  })
  log.attempt("MATROID_DIM_LE_CARD_GEN", () => {
    sthm(@matroids.thm("MATROID_DIM_LE_CARD_GEN"))
  })
  log.attempt("MATROID_DIM_LE_CARD", () => sthm(@matroids.thm("MATROID_DIM_LE_CARD")))
  log.attempt("MATROID_DIMENSION_GE_FINITE_CARD", () => {
    sthm(@matroids.thm("MATROID_DIMENSION_GE_FINITE_CARD"))
  })
  log.attempt("MATROID_DIMENSION_GE", () => {
    sthm(@matroids.thm("MATROID_DIMENSION_GE"))
  })
  log.attempt("MATROID_DIMENSION_GE_CARD", () => {
    sthm(@matroids.thm("MATROID_DIMENSION_GE_CARD"))
  })
  log.attempt("MATROID_DIM_GE_FINITE_CARD", () => {
    sthm(@matroids.thm("MATROID_DIM_GE_FINITE_CARD"))
  })
  log.attempt("MATROID_DIM_GE", () => sthm(@matroids.thm("MATROID_DIM_GE")))
  log.attempt("MATROID_DIM_GE_CARD_GEN", () => {
    sthm(@matroids.thm("MATROID_DIM_GE_CARD_GEN"))
  })
  log.attempt("MATROID_DIM_GE_CARD", () => sthm(@matroids.thm("MATROID_DIM_GE_CARD")))
  log.attempt("FINITE_IMP_MATROID_FINITE_DIM_SPAN", () => {
    sthm(@matroids.thm("FINITE_IMP_MATROID_FINITE_DIM_SPAN"))
  })
  log.attempt("MATROID_INDEPENDENT_IMP_FINITE", () => {
    sthm(@matroids.thm("MATROID_INDEPENDENT_IMP_FINITE"))
  })
  log.attempt("MATROID_DIM_EQ_FINITE_CARD_EQ", () => {
    sthm(@matroids.thm("MATROID_DIM_EQ_FINITE_CARD_EQ"))
  })
  log.attempt("MATROID_DIM_GE_FINITE_CARD_EQ", () => {
    sthm(@matroids.thm("MATROID_DIM_GE_FINITE_CARD_EQ"))
  })
  log.attempt("MATROID_DIM_EMPTY", () => sthm(@matroids.thm("MATROID_DIM_EMPTY")))
  log.attempt("MATROID_DIM_INSERT", () => sthm(@matroids.thm("MATROID_DIM_INSERT")))
  log.attempt("MATROID_DIM_SUBSET", () => sthm(@matroids.thm("MATROID_DIM_SUBSET")))
  log.attempt("MATROID_DIM_SUBSET_ALT", () => {
    sthm(@matroids.thm("MATROID_DIM_SUBSET_ALT"))
  })
  log.attempt("MATROID_DIM_SPAN_SUBSET", () => {
    sthm(@matroids.thm("MATROID_DIM_SPAN_SUBSET"))
  })
  log.attempt("MATROID_DIM_SPAN_PSUBSET", () => {
    sthm(@matroids.thm("MATROID_DIM_SPAN_PSUBSET"))
  })
  log.attempt("MATROID_DIM_SPAN_EQ_GEN", () => {
    sthm(@matroids.thm("MATROID_DIM_SPAN_EQ_GEN"))
  })
  log.attempt("MATROID_DIM_SPAN_EQ", () => sthm(@matroids.thm("MATROID_DIM_SPAN_EQ")))
  log.attempt("MATROID_DIM_EQ_SPAN", () => sthm(@matroids.thm("MATROID_DIM_EQ_SPAN")))
  log.attempt("MATROID_CHOOSE_SUBSET", () => {
    sthm(@matroids.thm("MATROID_CHOOSE_SUBSET"))
  })
  log.attempt("MATROID_CHOOSE_SUBSPACE", () => {
    sthm(@matroids.thm("MATROID_CHOOSE_SUBSPACE"))
  })
  log.attempt("MATROID_LOWDIM_EXPAND_BASIS", () => {
    sthm(@matroids.thm("MATROID_LOWDIM_EXPAND_BASIS"))
  })
  log.attempt("MATROID_LOWDIM_EXPAND_DIMENSION", () => {
    sthm(@matroids.thm("MATROID_LOWDIM_EXPAND_DIMENSION"))
  })
  // END generated theorem list
  let tm = @term_syntax.parse_term
  log.attempt("types", () => {
    @kernel.types().map(p => p.0 + "/" + p.1.to_string()).to_array().join(" ")
  })
  log.attempt("constants", () => {
    @kernel.constants().map(c => c.0).to_array().join(" ")
  })
  log.attempt("definitions", () => @kernel.definitions().length().to_string())
  // BEGIN EXTRA
  // END EXTRA
  log.attempt("counter_tyvar", () => stm(tm("(zz_counter : _)")))
  log.attempt("counter_genvar", () => stm(@basics.genvar(@kernel.bool_ty)))
  @testkit.check_axioms()
  inspect(
    @testkit.normalize_times(log.contents()),
    content=(
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Warning: inventing type variables
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 4
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Warning: inventing type variables
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 4
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 4
      #|Searching with limit 5
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 4
      #|Searching with limit 5
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 4
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 4
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 4
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 4
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 4
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 4
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..3..7..15..26..54..86..136..solved at 208
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..4..solved at 10
      #|0..0..1..4..9..solved at 21
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..2..6..11..22..38..70..solved at 116
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..6..11..22..41..76..solved at 108
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..6..11..solved at 22
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..5..13..solved at 26
      #|0..0..1..5..13..solved at 26
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..1..3..solved at 9
      #|0..0..1..2..5..9..15..29..44..68..142..260..solved at 420
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..7..14..35..62..solved at 73
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..7..14..35..62..solved at 73
      #|0..0..solved at 2
      #|0..0..2..12..solved at 18
      #|0..0..1..5..13..27..solved at 33
      #|0..0..1..5..11..22..49..95..171..305..solved at 319
      #|0..0..1..4..10..20..34..56..88..130..180..238..304..378..468..574..696..850..1032..1258..1520..1834..2228..2782..3536..4510..5728..7250..8852..10582..12504..14450..16716..19194..22436..26450..31796..solved at 33408
      #|0..0..3..13..37..solved at 48
      #|0..0..3..solved at 8
      #|0..0..2..8..solved at 23
      #|0..0..solved at 2
      #|0..0..0..1..3..5..solved at 10
      #|0..0..1..3..solved at 7
      #|0..0..1..2..3..7..13..21..solved at 31
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..6..solved at 11
      #|0..0..2..7..19..39..74..156..solved at 223
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 4
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 0
      #|Searching with limit 1
      #|0..0..1..4..solved at 10
      #|0..0..2..8..31..79..254..629..1685..solved at 3183
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..1..4..13..29..74..solved at 99
      #|0..0..1..4..19..49..130..solved at 165
      #|0..0..3..10..29..63..170..solved at 283
      #|0..0..solved at 2
      #|0..0..solved at 5
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 7
      #|0..0..2..4..solved at 10
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..4..8..solved at 17
      #|0..0..2..4..solved at 11
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..6..12..solved at 24
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..2..7..16..32..solved at 45
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..2..6..15..solved at 21
      #|0..0..2..6..15..57..160..883..4135..solved at 8792
      #|0..0..1..2..7..15..43..86..233..456..solved at 886
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..solved at 6
      #|0..0..2..11..38..157..solved at 291
      #|0..0..2..11..solved at 16
      #|0..0..2..10..39..151..solved at 158
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..2..5..solved at 11
      #|0..0..1..3..6..13..28..55..102..solved at 169
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..2..6..14..solved at 19
      #|0..0..2..solved at 5
      #|0..0..2..6..13..45..solved at 52
      #|0..0..2..solved at 5
      #|0..0..2..6..18..42..solved at 52
      #|0..0..1..solved at 4
      #|0..0..2..4..solved at 8
      #|0..0..1..3..5..10..19..31..52..solved at 74
      #|0..0..2..4..10..24..solved at 34
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..7..solved at 11
      #|0..0..1..2..solved at 7
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..2..8..solved at 12
      #|0..0..2..6..17..solved at 25
      #|0..0..2..solved at 5
      #|0..0..2..4..11..34..77..165..solved at 194
      #|0..0..1..2..solved at 7
      #|0..0..1..2..7..solved at 13
      #|0..0..2..solved at 6
      #|0..0..2..5..11..22..40..solved at 53
      #|0..0..1..solved at 4
      #|0..0..3..6..14..32..57..102..188..solved at 204
      #|0..0..3..6..22..41..72..122..175..248..386..solved at 407
      #|0..0..1..2..6..11..19..32..45..60..solved at 73
      #|0..0..1..2..6..11..19..32..45..60..solved at 73
      #|0..0..1..3..6..15..34..67..132..266..solved at 510
      #|0..0..1..3..6..13..29..59..110..solved at 162
      #|0..0..1..3..6..15..34..68..130..solved at 182
      #|0..0..1..3..6..15..34..67..132..266..solved at 510
      #|0..0..1..solved at 4
      #|0..0..2..solved at 6
      #|0..0..3..10..solved at 15
      #|0..0..3..10..solved at 14
      #|0..0..solved at 3
      #|0..0..2..6..21..solved at 27
      #|0..0..solved at 2
      #|0..0..2..6..21..69..246..solved at 261
      #|0..0..2..8..solved at 14
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..2..solved at 7
      #|0..0..2..5..solved at 17
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..1..solved at 9
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..1..5..16..32..solved at 40
      #|0..0..1..5..18..37..solved at 48
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..2..solved at 7
      #|0..0..2..5..solved at 17
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..1..solved at 9
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..5..14..66..287..1310..solved at 1325
      #|0..0..solved at 3
      #|0..0..2..5..16..72..302..solved at 311
      #|0..0..1..2..3..7..12..17..23..29..35..solved at 84
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..2..4..7..solved at 21
      #|0..0..2..4..solved at 10
      #|0..0..0..0..1..solved at 7
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..4..14..37..solved at 59
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..1..6..18..31..solved at 38
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..4..10..solved at 18
      #|0..0..1..5..solved at 9
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..10..19..32..55..112..263..solved at 489
      #|0..0..0..1..2..3..solved at 8
      #|0..0..0..1..2..3..7..14..22..33..57..84..141..221..305..441..638..849..solved at 1042
      #|0..0..0..1..2..3..4..5..6..11..16..21..40..59..78..103..128..153..192..231..270..358..446..534..650..766..882..1036..1190..1344..solved at 3172
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..2..5..8..25..57..89..solved at 97
      #|0..0..0..1..5..10..solved at 15
      #|0..0..0..0..2..5..8..25..57..89..solved at 97
      #|0..0..solved at 2
      #|0..0..2..10..25..solved at 35
      #|0..0..0..1..4..7..solved at 12
      #|0..0..solved at 2
      #|0..0..0..3..6..9..solved at 16
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..3..solved at 7
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..2..4..8..solved at 13
      #|0..0..solved at 3
      #|0..0..2..4..8..solved at 13
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..10..25..solved at 35
      #|0..0..solved at 2
      #|0..0..1..3..11..solved at 20
      #|0..0..1..2..4..12..24..45..78..125..solved at 140
      #|0..0..0..2..7..solved at 12
      #|0..0..1..3..13..29..63..128..226..388..642..977..1459..2097..3319..solved at 3649
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..4..15..41..98..211..420..solved at 656
      #|0..0..1..2..5..9..17..33..55..97..162..262..411..solved at 543
      #|0..0..1..6..23..68..172..410..880..solved at 911
      #|0..0..0..1..4..7..solved at 16
      #|0..0..2..8..24..54..solved at 69
      #|0..0..1..solved at 6
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..2..8..solved at 12
      #|0..0..2..8..solved at 13
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..0..solved at 5
      #|0..0..0..0..solved at 4
      #|Warning: inventing type variables
      #|0..0..0..1..2..3..4..5..6..solved at 13
      #|0..0..0..1..2..3..4..5..6..9..12..15..solved at 28
      #|0..0..1..2..9..27..54..solved at 63
      #|0..0..0..0..4..11..21..solved at 31
      #|0..0..0..2..5..18..49..94..177..301..448..682..998..1426..2070..3047..4168..6085..8572..solved at 9229
      #|0..0..solved at 2
      #|0..0..3..7..20..54..150..solved at 180
      #|0..0..solved at 2
      #|0..0..2..6..solved at 13
      #|0..0..1..3..solved at 7
      #|0..0..1..3..solved at 8
      #|0..0..2..6..solved at 14
      #|0..0..1..3..solved at 8
      #|0..0..2..4..solved at 11
      #|0..0..5..12..39..solved at 71
      #|0..0..4..10..30..solved at 55
      #|0..0..5..13..38..solved at 66
      #|0..0..4..10..31..solved at 57
      #|0..0..3..6..19..35..60..118..solved at 270
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..5..15..51..120..259..solved at 434
      #|0..0..1..5..15..51..120..259..solved at 394
      #|0..0..1..4..13..31..solved at 37
      #|0..0..1..2..solved at 6
      #|0..0..1..5..15..51..120..259..solved at 394
      #|0..0..1..5..15..51..120..259..solved at 434
      #|0..0..1..4..12..28..58..118..solved at 128
      #|0..0..2..9..28..85..206..492..solved at 618
      #|0..0..2..9..28..94..222..491..1165..solved at 1499
      #|0..0..2..9..28..94..223..491..1149..solved at 1472
      #|0..0..2..10..28..82..204..solved at 236
      #|0..0..1..4..11..43..116..246..648..1354..solved at 1611
      #|0..0..solved at 2
      #|0..0..1..5..15..51..120..259..solved at 434
      #|0..0..1..5..15..51..120..259..solved at 394
      #|0..0..1..4..13..31..solved at 37
      #|0..0..2..7..24..55..104..223..440..827..1504..solved at 1616
      #|0..0..2..7..24..65..133..290..574..solved at 904
      #|0..0..2..7..24..65..134..294..583..solved at 913
      #|0..0..2..8..25..52..110..solved at 145
      #|0..0..1..2..7..13..26..50..83..132..216..308..447..705..1020..1530..2268..3184..4455..6310..solved at 8365
      #|0..0..1..3..9..17..43..86..154..300..472..714..1138..1664..2466..4129..6181..solved at 6305
      #|0..0..2..7..20..49..89..185..solved at 215
      #|0..0..1..2..7..17..34..70..132..223..396..solved at 427
      #|0..0..1..2..6..12..23..46..74..119..197..285..418..630..886..solved at 1210
      #|0..0..2..8..24..solved at 32
      #|0..0..2..7..24..61..134..280..548..1144..solved at 1169
      #|0..0..3..solved at 7
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..2..8..18..solved at 48
      #|0..0..1..2..8..18..solved at 55
      #|0..0..1..2..10..24..118..279..1321..3190..solved at 4661
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..6..12..28..51..solved at 84
      #|0..0..1..2..6..12..28..57..solved at 90
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..8..18..68..147..solved at 443
      #|0..0..1..2..8..18..67..146..solved at 427
      #|0..0..1..2..8..18..solved at 55
      #|0..0..1..2..8..18..solved at 48
      #|0..0..1..2..7..14..solved at 23
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..3..12..31..100..solved at 139
      #|0..0..1..2..solved at 8
      #|0..0..1..2..6..13..29..solved at 39
      #|0..0..1..2..6..12..28..51..solved at 80
      #|0..0..1..2..6..13..29..solved at 39
      #|0..0..1..2..6..12..28..51..solved at 80
      #|0..0..1..2..7..15..35..77..161..solved at 177
      #|0..0..1..2..6..12..28..51..104..192..solved at 349
      #|0..0..1..solved at 4
      #|0..0..1..2..3..solved at 8
      #|0..0..solved at 2
      #|0..0..1..2..3..solved at 8
      #|0..0..1..solved at 4
      #|0..0..2..solved at 5
      #|0..0..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..solved at 9
      #|0..0..1..2..9..20..73..154..solved at 284
      #|0..0..1..2..solved at 8
      #|0..0..solved at 2
      #|0..0..1..2..solved at 8
      #|0..0..1..2..9..20..73..154..solved at 229
      #|0..0..1..2..8..18..65..140..472..992..solved at 2047
      #|0..0..0..1..2..3..4..5..6..solved at 20
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..10..20..52..96..204..356..638..1042..1916..3036..solved at 4498
      #|0..0..1..2..7..16..42..78..161..285..685..solved at 954
      #|0..0..1..2..7..16..42..78..160..281..solved at 672
      #|0..0..2..4..11..21..59..116..239..426..800..1336..solved at 1840
      #|0..0..1..2..7..16..45..86..174..312..724..solved at 772
      #|0..0..1..2..7..16..44..84..168..solved at 185
      #|0..0..2..4..11..21..59..116..239..426..solved at 540
      #|0..0..1..2..7..18..46..solved at 77
      #|0..0..1..2..7..18..47..92..185..solved at 281
      #|0..0..2..4..12..22..solved at 41
      #|0..0..1..2..7..solved at 21
      #|0..0..1..2..7..solved at 18
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..2..6..13..30..solved at 70
      #|0..0..1..2..6..13..30..solved at 70
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..6..11..solved at 22
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 5
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..10..19..32..55..112..263..solved at 489
      #|0..0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..6..12..solved at 26
      #|0..0..2..4..solved at 9
      #|0..0..2..4..solved at 9
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..1..2..solved at 7
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..6..solved at 10
      #|0..0..3..6..solved at 13
      #|0..0..solved at 2
      #|0..0..3..6..solved at 10
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..3..solved at 7
      #|0..0..3..solved at 7
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 5
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..3..solved at 9
      #|0..0..1..solved at 7
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..10..20..40..solved at 67
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..1..2..solved at 7
      #|0..0..1..5..9..19..44..73..solved at 80
      #|0..0..1..solved at 4
      #|0..0..1..2..3..solved at 8
      #|0..0..1..2..3..7..solved at 17
      #|0..0..1..2..solved at 6
      #|0..0..1..2..3..5..7..9..13..solved at 22
      #|0..0..1..2..3..5..7..9..13..solved at 22
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..2..6..12..27..solved at 44
      #|0..0..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..9..15..22..29..36..solved at 56
      #|0..0..solved at 2
      #|0..0..2..6..17..43..98..solved at 116
      #|0..0..3..8..16..solved at 33
      #|0..0..3..8..16..solved at 35
      #|0..0..solved at 2
      #|0..0..3..8..16..solved at 35
      #|0..0..solved at 5
      #|0..0..solved at 5
      #|0..0..solved at 2
      #|0..0..4..10..22..75..155..solved at 209
      #|0..0..solved at 3
      #|0..0..1..solved at 5
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..3..solved at 8
      #|0..0..1..solved at 4
      #|0..0..1..3..solved at 9
      #|0..0..1..3..6..22..49..93..169..273..405..601..837..1131..1577..2127..solved at 2538
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..2..4..6..solved at 25
      #|0..0..2..4..6..solved at 18
      #|0..0..1..2..3..14..solved at 25
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..6..13..29..solved at 50
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|0..0..1..2..3..10..solved at 16
      #|0..0..1..3..6..12..solved at 21
      #|0..0..1..3..6..16..solved at 33
      #|0..0..1..4..10..23..48..94..solved at 172
      #|0..0..1..4..8..solved at 13
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..3..solved at 8
      #|0..0..1..2..5..19..42..solved at 59
      #|0..0..1..3..6..16..37..70..121..205..325..solved at 432
      #|0..0..1..2..solved at 6
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|0..0..1..4..8..solved at 17
      #|0..0..1..4..solved at 10
      #|0..0..3..6..solved at 10
      #|0..0..3..8..15..solved at 20
      #|0..0..3..12..23..40..63..solved at 72
      #|0..0..3..6..18..34..61..94..145..206..solved at 249
      #|0..0..3..14..36..111..307..901..solved at 935
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..7..14..35..62..solved at 73
      #|0..0..1..2..solved at 6
      #|0..0..1..3..8..19..44..solved at 81
      #|0..0..solved at 2
      #|0..0..1..3..9..25..64..166..437..1159..3190..solved at 4411
      #|0..0..1..2..solved at 6
      #|0..0..1..3..8..19..44..112..275..694..solved at 932
      #|0..0..1..3..8..19..40..85..174..348..696..1556..3482..solved at 6840
      #|0..0..1..2..6..12..28..solved at 55
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..6..11..19..36..53..76..121..solved at 164
      #|0..0..3..solved at 9
      #|0..0..1..7..solved at 12
      #|0..0..1..5..12..24..solved at 30
      #|0..0..1..5..12..23..solved at 30
      #|0..0..1..2..5..solved at 10
      #|0..0..1..2..6..17..34..81..solved at 102
      #|0..0..0..solved at 3
      #|0..0..1..2..solved at 6
      #|0..0..2..solved at 7
      #|0..0..1..solved at 4
      #|0..0..1..9..solved at 16
      #|0..0..0..2..solved at 6
      #|0..0..2..6..16..solved at 22
      #|0..0..1..2..5..15..28..59..solved at 68
      #|0..0..1..2..4..10..19..solved at 27
      #|0..0..1..2..5..solved at 10
      #|0..0..1..2..solved at 7
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..2..4..solved at 13
      #|0..0..2..4..11..32..75..solved at 142
      #|0..0..2..4..12..33..75..solved at 143
      #|0..0..2..4..solved at 8
      #|0..0..1..2..solved at 6
      #|0..0..1..2..4..17..34..solved at 61
      #|0..0..1..2..solved at 6
      #|0..0..1..2..5..18..35..solved at 63
      #|0..0..1..2..solved at 6
      #|0..0..2..4..10..18..34..76..138..336..872..2366..solved at 5076
      #|CPU time (user): <t>
      #|0..0..1..2..7..14..37..72..174..325..solved at 392
      #|0..0..2..solved at 5
      #|0..0..1..2..6..11..21..34..52..73..solved at 103
      #|0..0..1..2..3..11..21..solved at 28
      #|0..0..1..2..3..11..21..solved at 28
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..1..2..6..12..27..solved at 44
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..2..4..8..17..30..solved at 47
      #|0..0..solved at 3
      #|0..0..2..4..8..solved at 15
      #|0..0..1..2..6..14..39..solved at 73
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..solved at 8
      #|0..0..1..3..solved at 8
      #|0..0..1..3..9..solved at 15
      #|0..0..1..2..5..11..20..solved at 29
      #|0..0..1..2..5..15..29..solved at 49
      #|0..0..1..2..7..19..41..79..146..solved at 200
      #|0..0..1..2..7..19..41..solved at 77
      #|0..0..1..2..7..19..41..79..146..solved at 175
      #|0..0..1..2..7..19..41..solved at 68
      #|0..0..1..2..9..23..64..133..315..solved at 511
      #|0..0..1..2..9..23..64..solved at 116
      #|0..0..1..2..9..23..64..133..315..solved at 415
      #|0..0..1..2..9..23..64..solved at 116
      #|0..0..2..9..solved at 14
      #|0..0..2..9..20..40..87..solved at 94
      #|0..0..2..8..18..34..73..solved at 91
      #|0..0..1..5..12..23..solved at 29
      #|0..0..2..4..8..solved at 13
      #|0..0..2..4..8..solved at 13
      #|0..0..2..4..solved at 8
      #|0..0..3..6..solved at 13
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..1..4..9..17..solved at 23
      #|0..0..1..4..solved at 9
      #|0..0..1..5..10..18..solved at 24
      #|0..0..1..5..solved at 10
      #|0..0..1..2..solved at 6
      #|0..0..2..5..solved at 10
      #|0..0..1..2..solved at 8
      #|0..0..1..2..7..14..33..62..solved at 116
      #|0..0..1..2..3..7..14..25..47..81..143..solved at 159
      #|0..0..1..2..7..14..33..62..solved at 116
      #|0..0..1..2..3..7..14..25..49..85..149..solved at 165
      #|0..0..1..2..7..14..33..62..solved at 116
      #|0..0..1..2..3..7..14..25..45..77..137..solved at 218
      #|0..0..1..2..7..14..33..62..solved at 116
      #|0..0..1..2..3..7..14..25..47..81..143..solved at 224
      #|0..0..1..2..7..14..33..62..solved at 116
      #|0..0..1..2..3..7..14..25..49..85..149..solved at 230
      #|0..0..1..2..3..7..14..25..51..89..155..solved at 171
      #|0..0..1..2..7..14..33..62..solved at 116
      #|0..0..1..2..3..7..14..25..47..81..143..solved at 224
      #|0..0..1..2..3..7..14..25..49..85..149..solved at 165
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..solved at 7
      #|0..0..2..11..34..84..193..424..970..solved at 1151
      #|0..0..1..2..3..8..solved at 14
      #|0..0..1..2..solved at 6
      #|0..0..2..4..solved at 11
      #|0..0..0..3..solved at 8
      #|0..0..1..7..18..45..solved at 68
      #|0..0..1..5..12..31..92..191..solved at 234
      #|0..0..1..2..3..11..21..31..63..101..139..solved at 265
      #|0..0..2..9..20..50..124..264..solved at 287
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..6..12..27..48..solved at 81
      #|0..0..1..5..13..27..solved at 33
      #|0..0..1..5..11..22..49..95..171..305..solved at 319
      #|0..0..1..4..10..20..34..56..88..130..180..238..304..378..468..574..696..850..1032..1258..1520..1834..2228..2782..3536..4510..5728..7250..8852..10582..12504..14450..16716..19194..22436..26450..31796..solved at 33408
      #|0..0..1..2..solved at 6
      #|0..0..1..2..7..14..29..solved at 43
      #|0..0..1..2..8..16..37..solved at 58
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..3..8..16..solved at 25
      #|0..0..1..solved at 4
      #|0..0..1..4..9..19..41..75..solved at 84
      #|0..0..1..5..12..solved at 17
      #|0..0..1..solved at 5
      #|0..0..1..4..11..solved at 16
      #|0..0..1..solved at 5
      #|0..0..1..3..8..22..54..118..267..565..1172..solved at 1415
      #|0..0..solved at 2
      #|0..0..1..4..9..21..50..101..195..398..788..1469..solved at 1634
      #|0..0..1..2..3..7..13..21..solved at 29
      #|0..0..1..4..10..25..53..111..256..493..871..1565..2714..4572..7748..12991..solved at 20439
      #|0..0..1..2..3..7..12..17..solved at 25
      #|0..0..1..2..6..11..18..37..59..96..158..229..326..solved at 350
      #|0..0..1..2..5..9..15..30..47..76..solved at 158
      #|0..0..1..2..3..7..13..21..solved at 30
      #|0..0..1..2..4..9..15..21..35..solved at 48
      #|0..0..3..solved at 6
      #|0..0..1..4..12..53..156..809..solved at 3536
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..0..2..solved at 6
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|4 basis elements and 4 critical pairs
      #|5 basis elements and 5 critical pairs
      #|5 basis elements and 4 critical pairs
      #|6 basis elements and 5 critical pairs
      #|6 basis elements and 4 critical pairs
      #|7 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|2 basis elements and 0 critical pairs
      #|2 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 1 critical pairs
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|2 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..3..solved at 7
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..10..19..32..53..96..175..solved at 250
      #|0..0..2..4..10..20..38..solved at 58
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..5..13..27..solved at 33
      #|0..0..1..5..11..22..49..95..171..305..solved at 319
      #|0..0..1..4..10..20..34..56..88..130..180..238..304..378..468..574..696..850..1032..1258..1520..1834..2228..2782..3536..4510..5728..7250..8852..10582..12504..14450..16716..19194..22436..26450..31796..solved at 33408
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..1..2..5..solved at 11
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..5..solved at 9
      #|0..0..1..2..5..8..solved at 14
      #|0..0..2..5..11..23..42..71..111..171..262..solved at 304
      #|0..0..2..solved at 6
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..2..4..6..14..30..53..152..368..solved at 435
      #|Warning: inventing type variables
      #|4 basis elements and 1 critical pairs
      #|5 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|3 basis elements and 2 critical pairs
      #|4 basis elements and 3 critical pairs
      #|5 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|0..0..1..2..5..solved at 13
      #|0..0..1..2..5..solved at 13
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|3 basis elements and 1 critical pairs
      #|4 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|3 basis elements and 1 critical pairs
      #|4 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|1 basis elements and 0 critical pairs
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|0..0..1..5..14..48..solved at 54
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|3 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|3 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|3 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..5..12..37..73..solved at 91
      #|0..0..1..2..5..10..solved at 19
      #|0..0..1..2..5..11..27..50..solved at 62
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|0..0..3..solved at 6
      #|0..0..solved at 2
      #|0..0..2..5..11..solved at 16
      #|0..0..1..2..4..solved at 10
      #|0..0..1..2..4..solved at 9
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|0..0..1..solved at 4
      #|0..0..2..solved at 5
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|0..0..1..5..9..22..solved at 37
      #|3 basis elements and 2 critical pairs
      #|4 basis elements and 3 critical pairs
      #|5 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|0..0..2..4..10..23..42..83..solved at 141
      #|4 basis elements and 1 critical pairs
      #|4 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|4 basis elements and 1 critical pairs
      #|4 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|3 basis elements and 1 critical pairs
      #|4 basis elements and 2 critical pairs
      #|4 basis elements and 1 critical pairs
      #|5 basis elements and 3 critical pairs
      #|5 basis elements and 2 critical pairs
      #|6 basis elements and 4 critical pairs
      #|6 basis elements and 3 critical pairs
      #|6 basis elements and 2 critical pairs
      #|6 basis elements and 1 critical pairs
      #|6 basis elements and 0 critical pairs
      #|3 basis elements and 2 critical pairs
      #|4 basis elements and 3 critical pairs
      #|4 basis elements and 2 critical pairs
      #|5 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|3 basis elements and 2 critical pairs
      #|4 basis elements and 3 critical pairs
      #|5 basis elements and 6 critical pairs
      #|5 basis elements and 5 critical pairs
      #|6 basis elements and 8 critical pairs
      #|6 basis elements and 7 critical pairs
      #|6 basis elements and 6 critical pairs
      #|7 basis elements and 10 critical pairs
      #|7 basis elements and 9 critical pairs
      #|7 basis elements and 8 critical pairs
      #|7 basis elements and 7 critical pairs
      #|7 basis elements and 6 critical pairs
      #|7 basis elements and 5 critical pairs
      #|7 basis elements and 4 critical pairs
      #|7 basis elements and 3 critical pairs
      #|7 basis elements and 2 critical pairs
      #|7 basis elements and 1 critical pairs
      #|7 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|3 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|3 basis elements and 2 critical pairs
      #|4 basis elements and 3 critical pairs
      #|5 basis elements and 3 critical pairs
      #|5 basis elements and 2 critical pairs
      #|5 basis elements and 1 critical pairs
      #|5 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|3 basis elements and 1 critical pairs
      #|3 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|0..0..1..2..5..solved at 13
      #|0..0..1..2..5..solved at 13
      #|0..0..1..4..11..25..54..solved at 82
      #|0..0..1..4..solved at 12
      #|1 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|0..0..0..2..6..solved at 11
      #|0..0..0..2..6..solved at 11
      #|4 basis elements and 1 critical pairs
      #|4 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|4 basis elements and 1 critical pairs
      #|4 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|3 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|4 basis elements and 1 critical pairs
      #|4 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|4 basis elements and 1 critical pairs
      #|4 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|3 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|4 basis elements and 1 critical pairs
      #|4 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|4 basis elements and 1 critical pairs
      #|4 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|3 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|4 basis elements and 1 critical pairs
      #|4 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|4 basis elements and 1 critical pairs
      #|4 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|3 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|0..0..0..0..0..solved at 5
      #|0..0..0..0..0..2..7..12..27..solved at 38
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|0..0..2..solved at 5
      #|0..0..3..solved at 6
      #|0..0..1..2..solved at 6
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|3 basis elements and 1 critical pairs
      #|3 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|2 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|0..0..1..solved at 4
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|4 basis elements and 2 critical pairs
      #|5 basis elements and 4 critical pairs
      #|6 basis elements and 6 critical pairs
      #|6 basis elements and 5 critical pairs
      #|6 basis elements and 4 critical pairs
      #|7 basis elements and 5 critical pairs
      #|8 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|0..0..1..solved at 4
      #|5 basis elements and 4 critical pairs
      #|6 basis elements and 7 critical pairs
      #|7 basis elements and 10 critical pairs
      #|7 basis elements and 9 critical pairs
      #|8 basis elements and 12 critical pairs
      #|9 basis elements and 17 critical pairs
      #|10 basis elements and 21 critical pairs
      #|10 basis elements and 20 critical pairs
      #|10 basis elements and 19 critical pairs
      #|11 basis elements and 26 critical pairs
      #|11 basis elements and 25 critical pairs
      #|11 basis elements and 24 critical pairs
      #|11 basis elements and 23 critical pairs
      #|12 basis elements and 27 critical pairs
      #|12 basis elements and 26 critical pairs
      #|13 basis elements and 33 critical pairs
      #|13 basis elements and 32 critical pairs
      #|13 basis elements and 31 critical pairs
      #|13 basis elements and 30 critical pairs
      #|13 basis elements and 29 critical pairs
      #|14 basis elements and 37 critical pairs
      #|14 basis elements and 36 critical pairs
      #|14 basis elements and 35 critical pairs
      #|14 basis elements and 34 critical pairs
      #|14 basis elements and 33 critical pairs
      #|14 basis elements and 32 critical pairs
      #|14 basis elements and 31 critical pairs
      #|14 basis elements and 30 critical pairs
      #|15 basis elements and 37 critical pairs
      #|16 basis elements and 46 critical pairs
      #|16 basis elements and 45 critical pairs
      #|17 basis elements and 54 critical pairs
      #|17 basis elements and 53 critical pairs
      #|17 basis elements and 52 critical pairs
      #|17 basis elements and 51 critical pairs
      #|17 basis elements and 50 critical pairs
      #|17 basis elements and 49 critical pairs
      #|17 basis elements and 48 critical pairs
      #|17 basis elements and 47 critical pairs
      #|17 basis elements and 46 critical pairs
      #|17 basis elements and 45 critical pairs
      #|17 basis elements and 44 critical pairs
      #|17 basis elements and 43 critical pairs
      #|17 basis elements and 42 critical pairs
      #|17 basis elements and 41 critical pairs
      #|17 basis elements and 40 critical pairs
      #|17 basis elements and 39 critical pairs
      #|17 basis elements and 38 critical pairs
      #|17 basis elements and 37 critical pairs
      #|17 basis elements and 36 critical pairs
      #|17 basis elements and 35 critical pairs
      #|17 basis elements and 34 critical pairs
      #|17 basis elements and 33 critical pairs
      #|17 basis elements and 32 critical pairs
      #|17 basis elements and 31 critical pairs
      #|17 basis elements and 30 critical pairs
      #|17 basis elements and 29 critical pairs
      #|17 basis elements and 28 critical pairs
      #|17 basis elements and 27 critical pairs
      #|17 basis elements and 26 critical pairs
      #|17 basis elements and 25 critical pairs
      #|17 basis elements and 24 critical pairs
      #|17 basis elements and 23 critical pairs
      #|17 basis elements and 22 critical pairs
      #|17 basis elements and 21 critical pairs
      #|17 basis elements and 20 critical pairs
      #|17 basis elements and 19 critical pairs
      #|17 basis elements and 18 critical pairs
      #|17 basis elements and 17 critical pairs
      #|17 basis elements and 16 critical pairs
      #|17 basis elements and 15 critical pairs
      #|17 basis elements and 14 critical pairs
      #|17 basis elements and 13 critical pairs
      #|17 basis elements and 12 critical pairs
      #|17 basis elements and 11 critical pairs
      #|17 basis elements and 10 critical pairs
      #|17 basis elements and 9 critical pairs
      #|17 basis elements and 8 critical pairs
      #|17 basis elements and 7 critical pairs
      #|17 basis elements and 6 critical pairs
      #|17 basis elements and 5 critical pairs
      #|17 basis elements and 4 critical pairs
      #|17 basis elements and 3 critical pairs
      #|17 basis elements and 2 critical pairs
      #|17 basis elements and 1 critical pairs
      #|17 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|5 basis elements and 4 critical pairs
      #|6 basis elements and 7 critical pairs
      #|7 basis elements and 10 critical pairs
      #|7 basis elements and 9 critical pairs
      #|8 basis elements and 14 critical pairs
      #|9 basis elements and 20 critical pairs
      #|10 basis elements and 26 critical pairs
      #|10 basis elements and 25 critical pairs
      #|11 basis elements and 31 critical pairs
      #|12 basis elements and 35 critical pairs
      #|12 basis elements and 34 critical pairs
      #|13 basis elements and 41 critical pairs
      #|13 basis elements and 40 critical pairs
      #|13 basis elements and 39 critical pairs
      #|14 basis elements and 48 critical pairs
      #|14 basis elements and 47 critical pairs
      #|14 basis elements and 46 critical pairs
      #|14 basis elements and 45 critical pairs
      #|14 basis elements and 44 critical pairs
      #|14 basis elements and 43 critical pairs
      #|14 basis elements and 42 critical pairs
      #|15 basis elements and 51 critical pairs
      #|15 basis elements and 50 critical pairs
      #|15 basis elements and 49 critical pairs
      #|16 basis elements and 60 critical pairs
      #|16 basis elements and 59 critical pairs
      #|16 basis elements and 58 critical pairs
      #|16 basis elements and 57 critical pairs
      #|16 basis elements and 56 critical pairs
      #|16 basis elements and 55 critical pairs
      #|16 basis elements and 54 critical pairs
      #|17 basis elements and 67 critical pairs
      #|18 basis elements and 80 critical pairs
      #|19 basis elements and 90 critical pairs
      #|19 basis elements and 89 critical pairs
      #|20 basis elements and 99 critical pairs
      #|20 basis elements and 98 critical pairs
      #|20 basis elements and 97 critical pairs
      #|20 basis elements and 96 critical pairs
      #|20 basis elements and 95 critical pairs
      #|20 basis elements and 94 critical pairs
      #|20 basis elements and 93 critical pairs
      #|20 basis elements and 92 critical pairs
      #|20 basis elements and 91 critical pairs
      #|20 basis elements and 90 critical pairs
      #|20 basis elements and 89 critical pairs
      #|20 basis elements and 88 critical pairs
      #|20 basis elements and 87 critical pairs
      #|20 basis elements and 86 critical pairs
      #|20 basis elements and 85 critical pairs
      #|20 basis elements and 84 critical pairs
      #|20 basis elements and 83 critical pairs
      #|20 basis elements and 82 critical pairs
      #|20 basis elements and 81 critical pairs
      #|20 basis elements and 80 critical pairs
      #|20 basis elements and 79 critical pairs
      #|20 basis elements and 78 critical pairs
      #|20 basis elements and 77 critical pairs
      #|20 basis elements and 76 critical pairs
      #|20 basis elements and 75 critical pairs
      #|20 basis elements and 74 critical pairs
      #|20 basis elements and 73 critical pairs
      #|20 basis elements and 72 critical pairs
      #|20 basis elements and 71 critical pairs
      #|20 basis elements and 70 critical pairs
      #|20 basis elements and 69 critical pairs
      #|20 basis elements and 68 critical pairs
      #|20 basis elements and 67 critical pairs
      #|20 basis elements and 66 critical pairs
      #|20 basis elements and 65 critical pairs
      #|20 basis elements and 64 critical pairs
      #|20 basis elements and 63 critical pairs
      #|21 basis elements and 75 critical pairs
      #|22 basis elements and 88 critical pairs
      #|22 basis elements and 87 critical pairs
      #|22 basis elements and 86 critical pairs
      #|22 basis elements and 85 critical pairs
      #|22 basis elements and 84 critical pairs
      #|22 basis elements and 83 critical pairs
      #|22 basis elements and 82 critical pairs
      #|22 basis elements and 81 critical pairs
      #|22 basis elements and 80 critical pairs
      #|22 basis elements and 79 critical pairs
      #|22 basis elements and 78 critical pairs
      #|23 basis elements and 91 critical pairs
      #|23 basis elements and 90 critical pairs
      #|23 basis elements and 89 critical pairs
      #|23 basis elements and 88 critical pairs
      #|23 basis elements and 87 critical pairs
      #|23 basis elements and 86 critical pairs
      #|23 basis elements and 85 critical pairs
      #|23 basis elements and 84 critical pairs
      #|23 basis elements and 83 critical pairs
      #|23 basis elements and 82 critical pairs
      #|23 basis elements and 81 critical pairs
      #|23 basis elements and 80 critical pairs
      #|23 basis elements and 79 critical pairs
      #|23 basis elements and 78 critical pairs
      #|23 basis elements and 77 critical pairs
      #|23 basis elements and 76 critical pairs
      #|23 basis elements and 75 critical pairs
      #|23 basis elements and 74 critical pairs
      #|23 basis elements and 73 critical pairs
      #|23 basis elements and 72 critical pairs
      #|23 basis elements and 71 critical pairs
      #|23 basis elements and 70 critical pairs
      #|23 basis elements and 69 critical pairs
      #|23 basis elements and 68 critical pairs
      #|23 basis elements and 67 critical pairs
      #|23 basis elements and 66 critical pairs
      #|23 basis elements and 65 critical pairs
      #|23 basis elements and 64 critical pairs
      #|23 basis elements and 63 critical pairs
      #|23 basis elements and 62 critical pairs
      #|23 basis elements and 61 critical pairs
      #|23 basis elements and 60 critical pairs
      #|23 basis elements and 59 critical pairs
      #|23 basis elements and 58 critical pairs
      #|23 basis elements and 57 critical pairs
      #|23 basis elements and 56 critical pairs
      #|23 basis elements and 55 critical pairs
      #|23 basis elements and 54 critical pairs
      #|23 basis elements and 53 critical pairs
      #|23 basis elements and 52 critical pairs
      #|23 basis elements and 51 critical pairs
      #|23 basis elements and 50 critical pairs
      #|23 basis elements and 49 critical pairs
      #|23 basis elements and 48 critical pairs
      #|23 basis elements and 47 critical pairs
      #|23 basis elements and 46 critical pairs
      #|23 basis elements and 45 critical pairs
      #|23 basis elements and 44 critical pairs
      #|23 basis elements and 43 critical pairs
      #|23 basis elements and 42 critical pairs
      #|23 basis elements and 41 critical pairs
      #|23 basis elements and 40 critical pairs
      #|23 basis elements and 39 critical pairs
      #|23 basis elements and 38 critical pairs
      #|23 basis elements and 37 critical pairs
      #|23 basis elements and 36 critical pairs
      #|23 basis elements and 35 critical pairs
      #|23 basis elements and 34 critical pairs
      #|23 basis elements and 33 critical pairs
      #|23 basis elements and 32 critical pairs
      #|23 basis elements and 31 critical pairs
      #|23 basis elements and 30 critical pairs
      #|23 basis elements and 29 critical pairs
      #|23 basis elements and 28 critical pairs
      #|23 basis elements and 27 critical pairs
      #|23 basis elements and 26 critical pairs
      #|23 basis elements and 25 critical pairs
      #|23 basis elements and 24 critical pairs
      #|23 basis elements and 23 critical pairs
      #|23 basis elements and 22 critical pairs
      #|23 basis elements and 21 critical pairs
      #|23 basis elements and 20 critical pairs
      #|23 basis elements and 19 critical pairs
      #|23 basis elements and 18 critical pairs
      #|23 basis elements and 17 critical pairs
      #|23 basis elements and 16 critical pairs
      #|23 basis elements and 15 critical pairs
      #|23 basis elements and 14 critical pairs
      #|23 basis elements and 13 critical pairs
      #|23 basis elements and 12 critical pairs
      #|23 basis elements and 11 critical pairs
      #|23 basis elements and 10 critical pairs
      #|23 basis elements and 9 critical pairs
      #|23 basis elements and 8 critical pairs
      #|23 basis elements and 7 critical pairs
      #|23 basis elements and 6 critical pairs
      #|23 basis elements and 5 critical pairs
      #|23 basis elements and 4 critical pairs
      #|23 basis elements and 3 critical pairs
      #|23 basis elements and 2 critical pairs
      #|23 basis elements and 1 critical pairs
      #|23 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|6 basis elements and 5 critical pairs
      #|7 basis elements and 7 critical pairs
      #|8 basis elements and 10 critical pairs
      #|9 basis elements and 14 critical pairs
      #|10 basis elements and 19 critical pairs
      #|10 basis elements and 18 critical pairs
      #|10 basis elements and 17 critical pairs
      #|10 basis elements and 16 critical pairs
      #|10 basis elements and 15 critical pairs
      #|11 basis elements and 18 critical pairs
      #|11 basis elements and 17 critical pairs
      #|11 basis elements and 16 critical pairs
      #|11 basis elements and 15 critical pairs
      #|12 basis elements and 20 critical pairs
      #|12 basis elements and 19 critical pairs
      #|12 basis elements and 18 critical pairs
      #|13 basis elements and 24 critical pairs
      #|13 basis elements and 23 critical pairs
      #|13 basis elements and 22 critical pairs
      #|13 basis elements and 21 critical pairs
      #|13 basis elements and 20 critical pairs
      #|13 basis elements and 19 critical pairs
      #|14 basis elements and 26 critical pairs
      #|14 basis elements and 25 critical pairs
      #|14 basis elements and 24 critical pairs
      #|14 basis elements and 23 critical pairs
      #|14 basis elements and 22 critical pairs
      #|14 basis elements and 21 critical pairs
      #|14 basis elements and 20 critical pairs
      #|14 basis elements and 19 critical pairs
      #|14 basis elements and 18 critical pairs
      #|14 basis elements and 17 critical pairs
      #|14 basis elements and 16 critical pairs
      #|14 basis elements and 15 critical pairs
      #|14 basis elements and 14 critical pairs
      #|14 basis elements and 13 critical pairs
      #|15 basis elements and 23 critical pairs
      #|16 basis elements and 34 critical pairs
      #|16 basis elements and 33 critical pairs
      #|17 basis elements and 46 critical pairs
      #|18 basis elements and 55 critical pairs
      #|18 basis elements and 54 critical pairs
      #|19 basis elements and 69 critical pairs
      #|20 basis elements and 80 critical pairs
      #|20 basis elements and 79 critical pairs
      #|21 basis elements and 93 critical pairs
      #|22 basis elements and 101 critical pairs
      #|22 basis elements and 100 critical pairs
      #|23 basis elements and 115 critical pairs
      #|24 basis elements and 134 critical pairs
      #|25 basis elements and 154 critical pairs
      #|25 basis elements and 153 critical pairs
      #|25 basis elements and 152 critical pairs
      #|25 basis elements and 151 critical pairs
      #|26 basis elements and 170 critical pairs
      #|26 basis elements and 169 critical pairs
      #|27 basis elements and 190 critical pairs
      #|27 basis elements and 189 critical pairs
      #|27 basis elements and 188 critical pairs
      #|28 basis elements and 208 critical pairs
      #|28 basis elements and 207 critical pairs
      #|28 basis elements and 206 critical pairs
      #|28 basis elements and 205 critical pairs
      #|28 basis elements and 204 critical pairs
      #|29 basis elements and 222 critical pairs
      #|29 basis elements and 221 critical pairs
      #|29 basis elements and 220 critical pairs
      #|29 basis elements and 219 critical pairs
      #|29 basis elements and 218 critical pairs
      #|29 basis elements and 217 critical pairs
      #|29 basis elements and 216 critical pairs
      #|29 basis elements and 215 critical pairs
      #|30 basis elements and 237 critical pairs
      #|30 basis elements and 236 critical pairs
      #|30 basis elements and 235 critical pairs
      #|30 basis elements and 234 critical pairs
      #|30 basis elements and 233 critical pairs
      #|30 basis elements and 232 critical pairs
      #|30 basis elements and 231 critical pairs
      #|31 basis elements and 257 critical pairs
      #|32 basis elements and 284 critical pairs
      #|33 basis elements and 312 critical pairs
      #|33 basis elements and 311 critical pairs
      #|33 basis elements and 310 critical pairs
      #|33 basis elements and 309 critical pairs
      #|34 basis elements and 336 critical pairs
      #|34 basis elements and 335 critical pairs
      #|35 basis elements and 368 critical pairs
      #|35 basis elements and 367 critical pairs
      #|35 basis elements and 366 critical pairs
      #|35 basis elements and 365 critical pairs
      #|36 basis elements and 393 critical pairs
      #|36 basis elements and 392 critical pairs
      #|36 basis elements and 391 critical pairs
      #|36 basis elements and 390 critical pairs
      #|36 basis elements and 389 critical pairs
      #|37 basis elements and 421 critical pairs
      #|37 basis elements and 420 critical pairs
      #|37 basis elements and 419 critical pairs
      #|37 basis elements and 418 critical pairs
      #|37 basis elements and 417 critical pairs
      #|37 basis elements and 416 critical pairs
      #|37 basis elements and 415 critical pairs
      #|37 basis elements and 414 critical pairs
      #|37 basis elements and 413 critical pairs
      #|37 basis elements and 412 critical pairs
      #|38 basis elements and 439 critical pairs
      #|38 basis elements and 438 critical pairs
      #|38 basis elements and 437 critical pairs
      #|38 basis elements and 436 critical pairs
      #|38 basis elements and 435 critical pairs
      #|38 basis elements and 434 critical pairs
      #|38 basis elements and 433 critical pairs
      #|39 basis elements and 464 critical pairs
      #|39 basis elements and 463 critical pairs
      #|39 basis elements and 462 critical pairs
      #|39 basis elements and 461 critical pairs
      #|39 basis elements and 460 critical pairs
      #|39 basis elements and 459 critical pairs
      #|39 basis elements and 458 critical pairs
      #|39 basis elements and 457 critical pairs
      #|40 basis elements and 492 critical pairs
      #|41 basis elements and 522 critical pairs
      #|41 basis elements and 521 critical pairs
      #|41 basis elements and 520 critical pairs
      #|41 basis elements and 519 critical pairs
      #|41 basis elements and 518 critical pairs
      #|41 basis elements and 517 critical pairs
      #|41 basis elements and 516 critical pairs
      #|41 basis elements and 515 critical pairs
      #|41 basis elements and 514 critical pairs
      #|41 basis elements and 513 critical pairs
      #|41 basis elements and 512 critical pairs
      #|41 basis elements and 511 critical pairs
      #|41 basis elements and 510 critical pairs
      #|41 basis elements and 509 critical pairs
      #|41 basis elements and 508 critical pairs
      #|41 basis elements and 507 critical pairs
      #|41 basis elements and 506 critical pairs
      #|41 basis elements and 505 critical pairs
      #|41 basis elements and 504 critical pairs
      #|41 basis elements and 503 critical pairs
      #|41 basis elements and 502 critical pairs
      #|41 basis elements and 501 critical pairs
      #|41 basis elements and 500 critical pairs
      #|41 basis elements and 499 critical pairs
      #|41 basis elements and 498 critical pairs
      #|41 basis elements and 497 critical pairs
      #|41 basis elements and 496 critical pairs
      #|41 basis elements and 495 critical pairs
      #|41 basis elements and 494 critical pairs
      #|41 basis elements and 493 critical pairs
      #|41 basis elements and 492 critical pairs
      #|41 basis elements and 491 critical pairs
      #|41 basis elements and 490 critical pairs
      #|41 basis elements and 489 critical pairs
      #|41 basis elements and 488 critical pairs
      #|41 basis elements and 487 critical pairs
      #|41 basis elements and 486 critical pairs
      #|41 basis elements and 485 critical pairs
      #|41 basis elements and 484 critical pairs
      #|41 basis elements and 483 critical pairs
      #|41 basis elements and 482 critical pairs
      #|41 basis elements and 481 critical pairs
      #|41 basis elements and 480 critical pairs
      #|41 basis elements and 479 critical pairs
      #|41 basis elements and 478 critical pairs
      #|41 basis elements and 477 critical pairs
      #|41 basis elements and 476 critical pairs
      #|41 basis elements and 475 critical pairs
      #|41 basis elements and 474 critical pairs
      #|41 basis elements and 473 critical pairs
      #|41 basis elements and 472 critical pairs
      #|41 basis elements and 471 critical pairs
      #|41 basis elements and 470 critical pairs
      #|41 basis elements and 469 critical pairs
      #|41 basis elements and 468 critical pairs
      #|41 basis elements and 467 critical pairs
      #|41 basis elements and 466 critical pairs
      #|41 basis elements and 465 critical pairs
      #|41 basis elements and 464 critical pairs
      #|41 basis elements and 463 critical pairs
      #|41 basis elements and 462 critical pairs
      #|41 basis elements and 461 critical pairs
      #|41 basis elements and 460 critical pairs
      #|41 basis elements and 459 critical pairs
      #|41 basis elements and 458 critical pairs
      #|41 basis elements and 457 critical pairs
      #|41 basis elements and 456 critical pairs
      #|41 basis elements and 455 critical pairs
      #|41 basis elements and 454 critical pairs
      #|41 basis elements and 453 critical pairs
      #|41 basis elements and 452 critical pairs
      #|41 basis elements and 451 critical pairs
      #|41 basis elements and 450 critical pairs
      #|41 basis elements and 449 critical pairs
      #|41 basis elements and 448 critical pairs
      #|41 basis elements and 447 critical pairs
      #|41 basis elements and 446 critical pairs
      #|41 basis elements and 445 critical pairs
      #|41 basis elements and 444 critical pairs
      #|41 basis elements and 443 critical pairs
      #|41 basis elements and 442 critical pairs
      #|41 basis elements and 441 critical pairs
      #|41 basis elements and 440 critical pairs
      #|41 basis elements and 439 critical pairs
      #|41 basis elements and 438 critical pairs
      #|41 basis elements and 437 critical pairs
      #|41 basis elements and 436 critical pairs
      #|41 basis elements and 435 critical pairs
      #|41 basis elements and 434 critical pairs
      #|41 basis elements and 433 critical pairs
      #|41 basis elements and 432 critical pairs
      #|41 basis elements and 431 critical pairs
      #|41 basis elements and 430 critical pairs
      #|41 basis elements and 429 critical pairs
      #|41 basis elements and 428 critical pairs
      #|41 basis elements and 427 critical pairs
      #|41 basis elements and 426 critical pairs
      #|41 basis elements and 425 critical pairs
      #|41 basis elements and 424 critical pairs
      #|41 basis elements and 423 critical pairs
      #|41 basis elements and 422 critical pairs
      #|41 basis elements and 421 critical pairs
      #|41 basis elements and 420 critical pairs
      #|41 basis elements and 419 critical pairs
      #|41 basis elements and 418 critical pairs
      #|41 basis elements and 417 critical pairs
      #|41 basis elements and 416 critical pairs
      #|41 basis elements and 415 critical pairs
      #|41 basis elements and 414 critical pairs
      #|41 basis elements and 413 critical pairs
      #|41 basis elements and 412 critical pairs
      #|41 basis elements and 411 critical pairs
      #|41 basis elements and 410 critical pairs
      #|41 basis elements and 409 critical pairs
      #|41 basis elements and 408 critical pairs
      #|41 basis elements and 407 critical pairs
      #|41 basis elements and 406 critical pairs
      #|41 basis elements and 405 critical pairs
      #|41 basis elements and 404 critical pairs
      #|41 basis elements and 403 critical pairs
      #|41 basis elements and 402 critical pairs
      #|41 basis elements and 401 critical pairs
      #|41 basis elements and 400 critical pairs
      #|41 basis elements and 399 critical pairs
      #|41 basis elements and 398 critical pairs
      #|41 basis elements and 397 critical pairs
      #|41 basis elements and 396 critical pairs
      #|41 basis elements and 395 critical pairs
      #|41 basis elements and 394 critical pairs
      #|41 basis elements and 393 critical pairs
      #|41 basis elements and 392 critical pairs
      #|41 basis elements and 391 critical pairs
      #|41 basis elements and 390 critical pairs
      #|41 basis elements and 389 critical pairs
      #|41 basis elements and 388 critical pairs
      #|41 basis elements and 387 critical pairs
      #|41 basis elements and 386 critical pairs
      #|41 basis elements and 385 critical pairs
      #|41 basis elements and 384 critical pairs
      #|41 basis elements and 383 critical pairs
      #|41 basis elements and 382 critical pairs
      #|41 basis elements and 381 critical pairs
      #|41 basis elements and 380 critical pairs
      #|41 basis elements and 379 critical pairs
      #|41 basis elements and 378 critical pairs
      #|41 basis elements and 377 critical pairs
      #|41 basis elements and 376 critical pairs
      #|41 basis elements and 375 critical pairs
      #|41 basis elements and 374 critical pairs
      #|41 basis elements and 373 critical pairs
      #|41 basis elements and 372 critical pairs
      #|41 basis elements and 371 critical pairs
      #|41 basis elements and 370 critical pairs
      #|41 basis elements and 369 critical pairs
      #|41 basis elements and 368 critical pairs
      #|41 basis elements and 367 critical pairs
      #|41 basis elements and 366 critical pairs
      #|41 basis elements and 365 critical pairs
      #|41 basis elements and 364 critical pairs
      #|41 basis elements and 363 critical pairs
      #|41 basis elements and 362 critical pairs
      #|41 basis elements and 361 critical pairs
      #|41 basis elements and 360 critical pairs
      #|41 basis elements and 359 critical pairs
      #|41 basis elements and 358 critical pairs
      #|41 basis elements and 357 critical pairs
      #|41 basis elements and 356 critical pairs
      #|41 basis elements and 355 critical pairs
      #|41 basis elements and 354 critical pairs
      #|41 basis elements and 353 critical pairs
      #|41 basis elements and 352 critical pairs
      #|41 basis elements and 351 critical pairs
      #|41 basis elements and 350 critical pairs
      #|41 basis elements and 349 critical pairs
      #|41 basis elements and 348 critical pairs
      #|41 basis elements and 347 critical pairs
      #|41 basis elements and 346 critical pairs
      #|41 basis elements and 345 critical pairs
      #|41 basis elements and 344 critical pairs
      #|41 basis elements and 343 critical pairs
      #|41 basis elements and 342 critical pairs
      #|41 basis elements and 341 critical pairs
      #|41 basis elements and 340 critical pairs
      #|41 basis elements and 339 critical pairs
      #|41 basis elements and 338 critical pairs
      #|41 basis elements and 337 critical pairs
      #|41 basis elements and 336 critical pairs
      #|41 basis elements and 335 critical pairs
      #|41 basis elements and 334 critical pairs
      #|41 basis elements and 333 critical pairs
      #|41 basis elements and 332 critical pairs
      #|41 basis elements and 331 critical pairs
      #|41 basis elements and 330 critical pairs
      #|41 basis elements and 329 critical pairs
      #|41 basis elements and 328 critical pairs
      #|41 basis elements and 327 critical pairs
      #|41 basis elements and 326 critical pairs
      #|41 basis elements and 325 critical pairs
      #|41 basis elements and 324 critical pairs
      #|41 basis elements and 323 critical pairs
      #|41 basis elements and 322 critical pairs
      #|41 basis elements and 321 critical pairs
      #|41 basis elements and 320 critical pairs
      #|41 basis elements and 319 critical pairs
      #|41 basis elements and 318 critical pairs
      #|41 basis elements and 317 critical pairs
      #|41 basis elements and 316 critical pairs
      #|41 basis elements and 315 critical pairs
      #|41 basis elements and 314 critical pairs
      #|41 basis elements and 313 critical pairs
      #|41 basis elements and 312 critical pairs
      #|41 basis elements and 311 critical pairs
      #|41 basis elements and 310 critical pairs
      #|41 basis elements and 309 critical pairs
      #|41 basis elements and 308 critical pairs
      #|41 basis elements and 307 critical pairs
      #|41 basis elements and 306 critical pairs
      #|41 basis elements and 305 critical pairs
      #|41 basis elements and 304 critical pairs
      #|41 basis elements and 303 critical pairs
      #|41 basis elements and 302 critical pairs
      #|41 basis elements and 301 critical pairs
      #|41 basis elements and 300 critical pairs
      #|41 basis elements and 299 critical pairs
      #|41 basis elements and 298 critical pairs
      #|41 basis elements and 297 critical pairs
      #|41 basis elements and 296 critical pairs
      #|41 basis elements and 295 critical pairs
      #|41 basis elements and 294 critical pairs
      #|41 basis elements and 293 critical pairs
      #|41 basis elements and 292 critical pairs
      #|41 basis elements and 291 critical pairs
      #|41 basis elements and 290 critical pairs
      #|41 basis elements and 289 critical pairs
      #|41 basis elements and 288 critical pairs
      #|41 basis elements and 287 critical pairs
      #|41 basis elements and 286 critical pairs
      #|41 basis elements and 285 critical pairs
      #|41 basis elements and 284 critical pairs
      #|41 basis elements and 283 critical pairs
      #|41 basis elements and 282 critical pairs
      #|41 basis elements and 281 critical pairs
      #|41 basis elements and 280 critical pairs
      #|41 basis elements and 279 critical pairs
      #|41 basis elements and 278 critical pairs
      #|41 basis elements and 277 critical pairs
      #|41 basis elements and 276 critical pairs
      #|41 basis elements and 275 critical pairs
      #|41 basis elements and 274 critical pairs
      #|41 basis elements and 273 critical pairs
      #|41 basis elements and 272 critical pairs
      #|41 basis elements and 271 critical pairs
      #|41 basis elements and 270 critical pairs
      #|41 basis elements and 269 critical pairs
      #|41 basis elements and 268 critical pairs
      #|41 basis elements and 267 critical pairs
      #|41 basis elements and 266 critical pairs
      #|42 basis elements and 294 critical pairs
      #|43 basis elements and 323 critical pairs
      #|43 basis elements and 322 critical pairs
      #|43 basis elements and 321 critical pairs
      #|43 basis elements and 320 critical pairs
      #|43 basis elements and 319 critical pairs
      #|43 basis elements and 318 critical pairs
      #|43 basis elements and 317 critical pairs
      #|43 basis elements and 316 critical pairs
      #|43 basis elements and 315 critical pairs
      #|43 basis elements and 314 critical pairs
      #|43 basis elements and 313 critical pairs
      #|44 basis elements and 340 critical pairs
      #|44 basis elements and 339 critical pairs
      #|44 basis elements and 338 critical pairs
      #|44 basis elements and 337 critical pairs
      #|44 basis elements and 336 critical pairs
      #|44 basis elements and 335 critical pairs
      #|44 basis elements and 334 critical pairs
      #|44 basis elements and 333 critical pairs
      #|44 basis elements and 332 critical pairs
      #|44 basis elements and 331 critical pairs
      #|44 basis elements and 330 critical pairs
      #|44 basis elements and 329 critical pairs
      #|44 basis elements and 328 critical pairs
      #|44 basis elements and 327 critical pairs
      #|44 basis elements and 326 critical pairs
      #|44 basis elements and 325 critical pairs
      #|44 basis elements and 324 critical pairs
      #|44 basis elements and 323 critical pairs
      #|44 basis elements and 322 critical pairs
      #|44 basis elements and 321 critical pairs
      #|44 basis elements and 320 critical pairs
      #|44 basis elements and 319 critical pairs
      #|44 basis elements and 318 critical pairs
      #|44 basis elements and 317 critical pairs
      #|44 basis elements and 316 critical pairs
      #|44 basis elements and 315 critical pairs
      #|44 basis elements and 314 critical pairs
      #|44 basis elements and 313 critical pairs
      #|44 basis elements and 312 critical pairs
      #|44 basis elements and 311 critical pairs
      #|44 basis elements and 310 critical pairs
      #|44 basis elements and 309 critical pairs
      #|44 basis elements and 308 critical pairs
      #|44 basis elements and 307 critical pairs
      #|44 basis elements and 306 critical pairs
      #|44 basis elements and 305 critical pairs
      #|44 basis elements and 304 critical pairs
      #|44 basis elements and 303 critical pairs
      #|44 basis elements and 302 critical pairs
      #|44 basis elements and 301 critical pairs
      #|44 basis elements and 300 critical pairs
      #|44 basis elements and 299 critical pairs
      #|44 basis elements and 298 critical pairs
      #|44 basis elements and 297 critical pairs
      #|44 basis elements and 296 critical pairs
      #|44 basis elements and 295 critical pairs
      #|44 basis elements and 294 critical pairs
      #|44 basis elements and 293 critical pairs
      #|44 basis elements and 292 critical pairs
      #|44 basis elements and 291 critical pairs
      #|44 basis elements and 290 critical pairs
      #|44 basis elements and 289 critical pairs
      #|44 basis elements and 288 critical pairs
      #|44 basis elements and 287 critical pairs
      #|44 basis elements and 286 critical pairs
      #|44 basis elements and 285 critical pairs
      #|44 basis elements and 284 critical pairs
      #|44 basis elements and 283 critical pairs
      #|44 basis elements and 282 critical pairs
      #|44 basis elements and 281 critical pairs
      #|44 basis elements and 280 critical pairs
      #|44 basis elements and 279 critical pairs
      #|44 basis elements and 278 critical pairs
      #|44 basis elements and 277 critical pairs
      #|44 basis elements and 276 critical pairs
      #|44 basis elements and 275 critical pairs
      #|44 basis elements and 274 critical pairs
      #|44 basis elements and 273 critical pairs
      #|44 basis elements and 272 critical pairs
      #|44 basis elements and 271 critical pairs
      #|44 basis elements and 270 critical pairs
      #|44 basis elements and 269 critical pairs
      #|44 basis elements and 268 critical pairs
      #|44 basis elements and 267 critical pairs
      #|44 basis elements and 266 critical pairs
      #|44 basis elements and 265 critical pairs
      #|44 basis elements and 264 critical pairs
      #|44 basis elements and 263 critical pairs
      #|44 basis elements and 262 critical pairs
      #|44 basis elements and 261 critical pairs
      #|44 basis elements and 260 critical pairs
      #|44 basis elements and 259 critical pairs
      #|44 basis elements and 258 critical pairs
      #|44 basis elements and 257 critical pairs
      #|44 basis elements and 256 critical pairs
      #|44 basis elements and 255 critical pairs
      #|44 basis elements and 254 critical pairs
      #|44 basis elements and 253 critical pairs
      #|44 basis elements and 252 critical pairs
      #|44 basis elements and 251 critical pairs
      #|44 basis elements and 250 critical pairs
      #|44 basis elements and 249 critical pairs
      #|44 basis elements and 248 critical pairs
      #|44 basis elements and 247 critical pairs
      #|44 basis elements and 246 critical pairs
      #|44 basis elements and 245 critical pairs
      #|44 basis elements and 244 critical pairs
      #|44 basis elements and 243 critical pairs
      #|44 basis elements and 242 critical pairs
      #|44 basis elements and 241 critical pairs
      #|44 basis elements and 240 critical pairs
      #|44 basis elements and 239 critical pairs
      #|44 basis elements and 238 critical pairs
      #|44 basis elements and 237 critical pairs
      #|44 basis elements and 236 critical pairs
      #|44 basis elements and 235 critical pairs
      #|44 basis elements and 234 critical pairs
      #|44 basis elements and 233 critical pairs
      #|44 basis elements and 232 critical pairs
      #|44 basis elements and 231 critical pairs
      #|44 basis elements and 230 critical pairs
      #|44 basis elements and 229 critical pairs
      #|44 basis elements and 228 critical pairs
      #|44 basis elements and 227 critical pairs
      #|44 basis elements and 226 critical pairs
      #|44 basis elements and 225 critical pairs
      #|44 basis elements and 224 critical pairs
      #|44 basis elements and 223 critical pairs
      #|44 basis elements and 222 critical pairs
      #|44 basis elements and 221 critical pairs
      #|44 basis elements and 220 critical pairs
      #|44 basis elements and 219 critical pairs
      #|44 basis elements and 218 critical pairs
      #|44 basis elements and 217 critical pairs
      #|44 basis elements and 216 critical pairs
      #|44 basis elements and 215 critical pairs
      #|44 basis elements and 214 critical pairs
      #|44 basis elements and 213 critical pairs
      #|44 basis elements and 212 critical pairs
      #|44 basis elements and 211 critical pairs
      #|44 basis elements and 210 critical pairs
      #|44 basis elements and 209 critical pairs
      #|44 basis elements and 208 critical pairs
      #|44 basis elements and 207 critical pairs
      #|44 basis elements and 206 critical pairs
      #|44 basis elements and 205 critical pairs
      #|44 basis elements and 204 critical pairs
      #|44 basis elements and 203 critical pairs
      #|44 basis elements and 202 critical pairs
      #|44 basis elements and 201 critical pairs
      #|44 basis elements and 200 critical pairs
      #|44 basis elements and 199 critical pairs
      #|44 basis elements and 198 critical pairs
      #|44 basis elements and 197 critical pairs
      #|44 basis elements and 196 critical pairs
      #|44 basis elements and 195 critical pairs
      #|44 basis elements and 194 critical pairs
      #|44 basis elements and 193 critical pairs
      #|44 basis elements and 192 critical pairs
      #|44 basis elements and 191 critical pairs
      #|44 basis elements and 190 critical pairs
      #|44 basis elements and 189 critical pairs
      #|44 basis elements and 188 critical pairs
      #|44 basis elements and 187 critical pairs
      #|44 basis elements and 186 critical pairs
      #|44 basis elements and 185 critical pairs
      #|44 basis elements and 184 critical pairs
      #|44 basis elements and 183 critical pairs
      #|44 basis elements and 182 critical pairs
      #|44 basis elements and 181 critical pairs
      #|44 basis elements and 180 critical pairs
      #|44 basis elements and 179 critical pairs
      #|44 basis elements and 178 critical pairs
      #|44 basis elements and 177 critical pairs
      #|44 basis elements and 176 critical pairs
      #|44 basis elements and 175 critical pairs
      #|44 basis elements and 174 critical pairs
      #|44 basis elements and 173 critical pairs
      #|44 basis elements and 172 critical pairs
      #|44 basis elements and 171 critical pairs
      #|44 basis elements and 170 critical pairs
      #|44 basis elements and 169 critical pairs
      #|44 basis elements and 168 critical pairs
      #|44 basis elements and 167 critical pairs
      #|44 basis elements and 166 critical pairs
      #|44 basis elements and 165 critical pairs
      #|44 basis elements and 164 critical pairs
      #|44 basis elements and 163 critical pairs
      #|44 basis elements and 162 critical pairs
      #|44 basis elements and 161 critical pairs
      #|44 basis elements and 160 critical pairs
      #|44 basis elements and 159 critical pairs
      #|44 basis elements and 158 critical pairs
      #|44 basis elements and 157 critical pairs
      #|44 basis elements and 156 critical pairs
      #|44 basis elements and 155 critical pairs
      #|44 basis elements and 154 critical pairs
      #|44 basis elements and 153 critical pairs
      #|44 basis elements and 152 critical pairs
      #|44 basis elements and 151 critical pairs
      #|44 basis elements and 150 critical pairs
      #|44 basis elements and 149 critical pairs
      #|44 basis elements and 148 critical pairs
      #|44 basis elements and 147 critical pairs
      #|44 basis elements and 146 critical pairs
      #|44 basis elements and 145 critical pairs
      #|44 basis elements and 144 critical pairs
      #|44 basis elements and 143 critical pairs
      #|44 basis elements and 142 critical pairs
      #|44 basis elements and 141 critical pairs
      #|44 basis elements and 140 critical pairs
      #|44 basis elements and 139 critical pairs
      #|44 basis elements and 138 critical pairs
      #|44 basis elements and 137 critical pairs
      #|44 basis elements and 136 critical pairs
      #|44 basis elements and 135 critical pairs
      #|44 basis elements and 134 critical pairs
      #|44 basis elements and 133 critical pairs
      #|44 basis elements and 132 critical pairs
      #|44 basis elements and 131 critical pairs
      #|44 basis elements and 130 critical pairs
      #|44 basis elements and 129 critical pairs
      #|44 basis elements and 128 critical pairs
      #|44 basis elements and 127 critical pairs
      #|44 basis elements and 126 critical pairs
      #|44 basis elements and 125 critical pairs
      #|44 basis elements and 124 critical pairs
      #|44 basis elements and 123 critical pairs
      #|44 basis elements and 122 critical pairs
      #|44 basis elements and 121 critical pairs
      #|44 basis elements and 120 critical pairs
      #|44 basis elements and 119 critical pairs
      #|44 basis elements and 118 critical pairs
      #|44 basis elements and 117 critical pairs
      #|44 basis elements and 116 critical pairs
      #|44 basis elements and 115 critical pairs
      #|44 basis elements and 114 critical pairs
      #|44 basis elements and 113 critical pairs
      #|44 basis elements and 112 critical pairs
      #|44 basis elements and 111 critical pairs
      #|44 basis elements and 110 critical pairs
      #|44 basis elements and 109 critical pairs
      #|44 basis elements and 108 critical pairs
      #|44 basis elements and 107 critical pairs
      #|44 basis elements and 106 critical pairs
      #|44 basis elements and 105 critical pairs
      #|44 basis elements and 104 critical pairs
      #|44 basis elements and 103 critical pairs
      #|44 basis elements and 102 critical pairs
      #|44 basis elements and 101 critical pairs
      #|44 basis elements and 100 critical pairs
      #|44 basis elements and 99 critical pairs
      #|44 basis elements and 98 critical pairs
      #|44 basis elements and 97 critical pairs
      #|44 basis elements and 96 critical pairs
      #|44 basis elements and 95 critical pairs
      #|44 basis elements and 94 critical pairs
      #|44 basis elements and 93 critical pairs
      #|44 basis elements and 92 critical pairs
      #|44 basis elements and 91 critical pairs
      #|44 basis elements and 90 critical pairs
      #|44 basis elements and 89 critical pairs
      #|44 basis elements and 88 critical pairs
      #|44 basis elements and 87 critical pairs
      #|44 basis elements and 86 critical pairs
      #|44 basis elements and 85 critical pairs
      #|44 basis elements and 84 critical pairs
      #|44 basis elements and 83 critical pairs
      #|44 basis elements and 82 critical pairs
      #|44 basis elements and 81 critical pairs
      #|44 basis elements and 80 critical pairs
      #|44 basis elements and 79 critical pairs
      #|44 basis elements and 78 critical pairs
      #|44 basis elements and 77 critical pairs
      #|44 basis elements and 76 critical pairs
      #|44 basis elements and 75 critical pairs
      #|44 basis elements and 74 critical pairs
      #|44 basis elements and 73 critical pairs
      #|44 basis elements and 72 critical pairs
      #|44 basis elements and 71 critical pairs
      #|44 basis elements and 70 critical pairs
      #|44 basis elements and 69 critical pairs
      #|44 basis elements and 68 critical pairs
      #|44 basis elements and 67 critical pairs
      #|44 basis elements and 66 critical pairs
      #|44 basis elements and 65 critical pairs
      #|44 basis elements and 64 critical pairs
      #|44 basis elements and 63 critical pairs
      #|44 basis elements and 62 critical pairs
      #|44 basis elements and 61 critical pairs
      #|44 basis elements and 60 critical pairs
      #|44 basis elements and 59 critical pairs
      #|44 basis elements and 58 critical pairs
      #|44 basis elements and 57 critical pairs
      #|44 basis elements and 56 critical pairs
      #|44 basis elements and 55 critical pairs
      #|44 basis elements and 54 critical pairs
      #|44 basis elements and 53 critical pairs
      #|44 basis elements and 52 critical pairs
      #|44 basis elements and 51 critical pairs
      #|44 basis elements and 50 critical pairs
      #|44 basis elements and 49 critical pairs
      #|44 basis elements and 48 critical pairs
      #|44 basis elements and 47 critical pairs
      #|44 basis elements and 46 critical pairs
      #|44 basis elements and 45 critical pairs
      #|44 basis elements and 44 critical pairs
      #|44 basis elements and 43 critical pairs
      #|44 basis elements and 42 critical pairs
      #|44 basis elements and 41 critical pairs
      #|44 basis elements and 40 critical pairs
      #|44 basis elements and 39 critical pairs
      #|44 basis elements and 38 critical pairs
      #|44 basis elements and 37 critical pairs
      #|44 basis elements and 36 critical pairs
      #|44 basis elements and 35 critical pairs
      #|44 basis elements and 34 critical pairs
      #|44 basis elements and 33 critical pairs
      #|44 basis elements and 32 critical pairs
      #|44 basis elements and 31 critical pairs
      #|44 basis elements and 30 critical pairs
      #|44 basis elements and 29 critical pairs
      #|44 basis elements and 28 critical pairs
      #|44 basis elements and 27 critical pairs
      #|44 basis elements and 26 critical pairs
      #|44 basis elements and 25 critical pairs
      #|44 basis elements and 24 critical pairs
      #|44 basis elements and 23 critical pairs
      #|44 basis elements and 22 critical pairs
      #|44 basis elements and 21 critical pairs
      #|44 basis elements and 20 critical pairs
      #|44 basis elements and 19 critical pairs
      #|44 basis elements and 18 critical pairs
      #|44 basis elements and 17 critical pairs
      #|44 basis elements and 16 critical pairs
      #|44 basis elements and 15 critical pairs
      #|44 basis elements and 14 critical pairs
      #|44 basis elements and 13 critical pairs
      #|44 basis elements and 12 critical pairs
      #|44 basis elements and 11 critical pairs
      #|44 basis elements and 10 critical pairs
      #|44 basis elements and 9 critical pairs
      #|44 basis elements and 8 critical pairs
      #|44 basis elements and 7 critical pairs
      #|44 basis elements and 6 critical pairs
      #|44 basis elements and 5 critical pairs
      #|44 basis elements and 4 critical pairs
      #|44 basis elements and 3 critical pairs
      #|44 basis elements and 2 critical pairs
      #|44 basis elements and 1 critical pairs
      #|44 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|4 basis elements and 3 critical pairs
      #|5 basis elements and 3 critical pairs
      #|5 basis elements and 2 critical pairs
      #|6 basis elements and 4 critical pairs
      #|6 basis elements and 3 critical pairs
      #|6 basis elements and 2 critical pairs
      #|6 basis elements and 1 critical pairs
      #|7 basis elements and 3 critical pairs
      #|7 basis elements and 2 critical pairs
      #|8 basis elements and 6 critical pairs
      #|8 basis elements and 5 critical pairs
      #|8 basis elements and 4 critical pairs
      #|8 basis elements and 3 critical pairs
      #|8 basis elements and 2 critical pairs
      #|8 basis elements and 1 critical pairs
      #|8 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|4 basis elements and 4 critical pairs
      #|5 basis elements and 5 critical pairs
      #|6 basis elements and 5 critical pairs
      #|6 basis elements and 4 critical pairs
      #|7 basis elements and 6 critical pairs
      #|7 basis elements and 5 critical pairs
      #|7 basis elements and 4 critical pairs
      #|7 basis elements and 3 critical pairs
      #|8 basis elements and 7 critical pairs
      #|9 basis elements and 11 critical pairs
      #|10 basis elements and 14 critical pairs
      #|10 basis elements and 13 critical pairs
      #|11 basis elements and 18 critical pairs
      #|11 basis elements and 17 critical pairs
      #|11 basis elements and 16 critical pairs
      #|11 basis elements and 15 critical pairs
      #|11 basis elements and 14 critical pairs
      #|11 basis elements and 13 critical pairs
      #|11 basis elements and 12 critical pairs
      #|11 basis elements and 11 critical pairs
      #|11 basis elements and 10 critical pairs
      #|11 basis elements and 9 critical pairs
      #|11 basis elements and 8 critical pairs
      #|11 basis elements and 7 critical pairs
      #|11 basis elements and 6 critical pairs
      #|11 basis elements and 5 critical pairs
      #|11 basis elements and 4 critical pairs
      #|11 basis elements and 3 critical pairs
      #|11 basis elements and 2 critical pairs
      #|11 basis elements and 1 critical pairs
      #|11 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|5 basis elements and 1 critical pairs
      #|5 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|5 basis elements and 1 critical pairs
      #|5 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|4 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..2..3..solved at 8
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..3..7..12..22..47..79..123..solved at 145
      #|0..0..1..3..7..12..22..47..79..123..solved at 145
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..10..19..32..55..132..411..solved at 832
      #|0..0..1..solved at 4
      #|0..0..2..5..15..30..69..187..solved at 492
      #|0..0..1..2..solved at 6
      #|0..0..2..4..8..16..27..42..58..77..100..128..160..222..solved at 242
      #|0..0..solved at 2
      #|0..0..2..4..solved at 8
      #|0..0..1..2..5..12..27..solved at 52
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..4..15..solved at 37
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..2..5..10..21..34..55..solved at 73
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|4 basis elements and 1 critical pairs
      #|5 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|1 basis elements and 0 critical pairs
      #|0..0..1..2..5..solved at 12
      #|0..0..1..2..5..solved at 11
      #|3 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|3 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|1 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|4 basis elements and 1 critical pairs
      #|4 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|4 basis elements and 1 critical pairs
      #|4 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|4 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|4 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|1 basis elements and 0 critical pairs
      #|0..0..2..9..19..47..102..172..273..486..879..solved at 1333
      #|3 basis elements and 1 critical pairs
      #|3 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|3 basis elements and 1 critical pairs
      #|4 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|1 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|3 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|3 basis elements and 1 critical pairs
      #|4 basis elements and 1 critical pairs
      #|4 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|1 basis elements and 0 critical pairs
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|0..0..2..6..14..41..82..151..270..441..654..1139..1949..solved at 2548
      #|1 basis elements and 0 critical pairs
      #|0..0..2..4..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..3..solved at 7
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..3..solved at 8
      #|0..0..2..solved at 6
      #|0..0..3..solved at 10
      #|0..0..2..solved at 7
      #|0..0..3..solved at 8
      #|0..0..2..solved at 6
      #|0..0..3..8..solved at 12
      #|0..0..2..6..solved at 10
      #|0..0..2..solved at 7
      #|0..0..1..solved at 4
      #|0..0..2..5..solved at 9
      #|0..0..1..3..solved at 7
      #|0..0..2..solved at 7
      #|0..0..1..solved at 5
      #|0..0..2..6..solved at 10
      #|0..0..1..3..solved at 7
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 7
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..4..solved at 8
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..0..0..solved at 4
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..2..5..solved at 11
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..2..7..12..solved at 26
      #|0..0..1..2..solved at 6
      #|0..0..1..3..9..17..46..solved at 96
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 5
      #|0..0..0..solved at 3
      #|0..0..0..solved at 5
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..1..5..16..36..114..solved at 121
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..2..4..12..21..solved at 31
      #|0..0..3..solved at 6
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..2..4..solved at 8
      #|0..0..2..4..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..3..9..18..34..59..100..167..solved at 240
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..1..3..solved at 7
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..solved at 5
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..0..0..solved at 4
      #|0..0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..0..3..11..solved at 23
      #|0..0..0..2..solved at 7
      #|0..0..1..solved at 4
      #|0..0..0..0..3..11..solved at 23
      #|0..0..1..solved at 5
      #|0..0..0..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..0..1..solved at 5
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..0..1..3..5..solved at 11
      #|0..0..0..2..4..solved at 9
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..2..solved at 7
      #|0..0..2..solved at 7
      #|0..0..3..solved at 9
      #|0..0..2..4..6..14..26..solved at 42
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..3..7..solved at 13
      #|0..0..1..4..solved at 8
      #|0..0..1..3..solved at 7
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..3..7..12..solved at 19
      #|0..0..solved at 2
      #|0..0..1..solved at 6
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..solved at 5
      #|0..0..0..solved at 3
      #|0..0..0..solved at 5
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..2..solved at 6
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..0..4..10..16..31..solved at 42
      #|0..0..1..solved at 5
      #|0..0..1..2..5..9..15..22..31..44..62..solved at 80
      #|0..0..0..2..4..solved at 9
      #|0..0..1..solved at 5
      #|0..0..1..2..5..9..15..23..solved at 37
      #|0..0..0..2..4..solved at 9
      #|0..0..1..solved at 5
      #|0..0..1..2..7..13..solved at 19
      #|0..0..1..3..7..solved at 12
      #|0..0..1..solved at 5
      #|0..0..1..2..5..12..22..solved at 33
      #|0..0..1..3..7..solved at 12
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..2..3..7..solved at 17
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..0..1..2..3..5..7..9..15..21..27..solved at 44
      #|0..0..0..1..solved at 5
      #|0..0..0..1..3..7..solved at 14
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..2..5..9..15..22..29..36..47..58..73..solved at 88
      #|0..0..0..1..2..3..7..11..15..28..41..54..solved at 140
      #|0..0..1..2..3..7..12..17..33..49..65..97..129..161..solved at 201
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..0..0..solved at 5
      #|0..0..solved at 2
      #|0..0..0..0..0..solved at 5
      #|0..0..solved at 2
      #|0..0..0..0..0..0..solved at 6
      #|0..0..solved at 2
      #|0..0..0..0..0..0..solved at 6
      #|0..0..solved at 2
      #|0..0..0..0..0..0..solved at 6
      #|0..0..1..2..5..9..15..25..40..66..123..229..496..solved at 530
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..0..2..solved at 6
      #|0..0..0..1..2..3..6..12..19..29..44..60..90..132..174..237..347..461..671..924..1242..1638..2121..2674..3528..4540..5883..7460..9417..solved at 9827
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..1..2..3..6..9..12..solved at 20
      #|0..0..0..1..2..3..solved at 8
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..0..1..2..3..16..solved at 25
      #|0..0..0..2..5..solved at 10
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..2..5..9..15..22..29..36..47..58..73..solved at 87
      #|0..0..0..1..2..3..7..11..15..27..39..51..solved at 139
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..1..2..3..solved at 8
      #|0..0..1..2..3..solved at 9
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..0..2..solved at 6
      #|0..0..1..2..3..solved at 8
      #|0..0..1..solved at 4
      #|0..0..0..1..2..3..7..11..15..28..41..54..solved at 140
      #|0..0..1..solved at 4
      #|0..0..1..2..5..9..15..22..29..36..47..58..73..solved at 88
      #|0..0..0..2..solved at 6
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..0..4..10..20..36..57..80..solved at 102
      #|0..0..0..0..4..10..20..36..solved at 56
      #|Warning: inventing type variables
      #|0..0..0..2..solved at 6
      #|0..0..0..1..2..3..6..12..20..32..49..67..101..149..197..269..393..521..756..1037..1386..1819..2341..2939..3838..4894..solved at 5394
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..1..2..solved at 6
      #|0..0..0..0..3..7..13..23..37..56..84..121..167..232..306..397..505..632..811..1028..1316..1696..2170..2748..3498..4387..5428..6873..8564..10748..13749..solved at 17244
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..14..35..60..99..166..245..378..solved at 392
      #|0..0..4..8..20..44..77..154..265..solved at 316
      #|0..0..4..9..27..63..114..solved at 128
      #|0..0..3..solved at 7
      #|0..0..3..solved at 8
      #|0..0..1..solved at 4
      #|0..0..3..7..15..solved at 21
      #|0..0..3..6..13..30..55..solved at 72
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..0..4..10..22..41..solved at 51
      #|0..0..0..0..4..10..solved at 20
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..solved at 13
      #|0..0..solved at 2
      #|0..0..1..2..5..solved at 13
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..3..8..21..46..solved at 96
      #|0..0..1..2..5..9..15..22..29..36..solved at 45
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..5..9..15..29..44..68..108..150..213..348..523..solved at 570
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..3..8..18..40..86..solved at 175
      #|0..0..1..3..7..15..26..46..68..96..129..166..207..268..333..414..solved at 465
      #|Warning: inventing type variables
      #|0..0..1..2..5..solved at 11
      #|0..0..1..2..5..solved at 11
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..6..11..solved at 22
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..1..2..3..4..5..6..solved at 20
      #|0..0..1..2..solved at 6
      #|0..0..0..solved at 3
      #|0..0..1..2..solved at 6
      #|0..0..0..0..0..2..9..20..46..solved at 72
      #|0..0..0..2..6..solved at 11
      #|0..0..1..3..8..17..33..59..98..146..217..solved at 276
      #|0..0..1..2..5..9..15..solved at 24
      #|0..0..2..4..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..12..21..solved at 31
      #|0..0..1..2..solved at 6
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..1..3..solved at 7
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..0..4..solved at 10
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..3..solved at 7
      #|0..0..3..solved at 9
      #|0..0..solved at 2
      #|0..0..1..solved at 6
      #|0..0..0..solved at 3
      #|0..0..0..solved at 4
      #|0..0..0..1..3..7..solved at 14
      #|0..0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..0..0..1..solved at 6
      #|0..0..0..1..3..7..solved at 14
      #|0..0..1..3..9..solved at 15
      #|0..0..0..0..1..4..9..solved at 17
      #|0..0..1..2..3..7..13..21..solved at 34
      #|0..0..1..2..11..25..52..solved at 59
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..0..1..2..3..8..solved at 16
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..3..7..15..26..46..77..solved at 96
      #|0..0..solved at 2
      #|0..0..0..0..1..4..9..solved at 22
      #|0..0..1..2..5..9..15..solved at 26
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..0..1..2..3..solved at 8
      #|0..0..1..2..solved at 6
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..0..0..0..2..4..6..9..12..15..23..31..39..56..73..90..116..142..168..276..solved at 403
      #|0..0..0..0..0..0..2..4..6..10..14..18..27..36..45..61..77..93..120..147..174..213..252..291..465..651..890..solved at 1040
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..11..27..56..102..187..282..507..789..1249..2185..3446..solved at 4008
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..solved at 13
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..solved at 13
      #|0..0..solved at 2
      #|0..0..1..2..11..27..57..106..191..284..468..692..1090..1990..3213..solved at 3826
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..solved at 4
      #|0..0..0..0..1..2..3..solved at 10
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..0..0..solved at 4
      #|0..0..0..0..1..4..9..17..26..35..50..65..105..solved at 128
      #|0..0..0..0..1..4..9..18..28..39..58..77..solved at 90
      #|0..0..1..3..7..solved at 17
      #|0..0..1..3..7..13..20..solved at 35
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..6..solved at 10
      #|0..0..3..6..solved at 10
      #|0..0..2..6..11..23..47..91..186..333..537..880..1386..2121..3496..5629..8957..14874..24097..37962..solved at 40441
      #|0..0..2..7..13..27..57..114..242..439..707..1140..1754..2620..4198..6611..10369..17055..27259..42383..solved at 45658
      #|0..0..3..6..13..31..58..118..solved at 181
      #|0..0..solved at 2
      #|0..0..3..solved at 8
      #|0..0..2..solved at 6
      #|0..0..3..solved at 11
      #|0..0..2..solved at 8
      #|0..0..3..solved at 8
      #|0..0..2..solved at 6
      #|0..0..3..10..solved at 14
      #|0..0..2..8..solved at 12
      #|0..0..0..2..solved at 6
      #|0..0..0..1..7..18..40..73..113..191..298..467..830..solved at 1350
      #|0..0..1..solved at 4
      #|0..0..0..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..solved at 3
      #|0..0..2..4..8..16..28..solved at 37
      #|0..0..solved at 2
      #|0..0..1..5..10..15..30..solved at 37
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 8
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 3
      #|0..0..2..4..8..16..28..solved at 37
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..5..8..11..28..solved at 36
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..2..9..17..25..38..51..64..98..132..166..243..320..669..1192..2483..3902..5643..7672..solved at 7764
      #|0..0..1..solved at 5
      #|0..0..1..6..13..solved at 19
      #|0..0..1..10..solved at 21
      #|0..0..1..solved at 8
      #|0..0..1..11..solved at 24
      #|0..0..solved at 2
      #|0..0..1..2..9..19..31..63..105..solved at 121
      #|0..0..solved at 2
      #|CPU time (user): <t>
      #|0..0..1..3..8..14..33..66..99..154..219..284..365..450..535..843..1220..1621..2226..2892..3660..5020..6510..8326..10667..13397..16922..20942..25267..30727..solved at 35152
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..0..0..1..5..11..solved at 19
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..1..2..7..13..23..34..45..56..80..104..141..237..solved at 327
      #|0..0..1..3..7..17..solved at 23
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..2..solved at 5
      #|0..0..3..solved at 6
      #|0..0..3..solved at 6
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..9..15..25..35..47..67..87..114..solved at 152
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..10..18..30..48..66..88..solved at 99
      #|Warning: inventing type variables
      #|0..0..0..0..solved at 4
      #|0..0..0..0..solved at 4
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..2..4..7..17..31..66..117..228..383..696..1122..1957..solved at 2075
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..0..2..8..20..49..103..solved at 184
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..1..2..solved at 6
      #|0..0..1..2..3..solved at 8
      #|0..0..1..2..solved at 6
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..2..5..12..22..37..56..solved at 74
      #|0..0..1..2..5..solved at 13
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..4..7..solved at 13
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..2..7..15..25..40..62..93..159..253..solved at 294
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..4..10..solved at 20
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..solved at 8
      #|0..0..2..4..9..21..44..solved at 58
      #|Warning: inventing type variables
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..4..solved at 14
      #|0..0..1..2..4..6..8..10..12..14..solved at 22
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..3..6..16..33..60..123..solved at 148
      #|0..0..2..4..10..20..35..77..136..243..470..842..1459..solved at 2793
      #|0..0..3..9..24..59..112..228..solved at 259
      #|0..0..2..solved at 5
      #|0..0..1..2..9..21..47..87..161..241..405..578..951..1711..2759..solved at 3322
      #|0..0..1..solved at 4
      #|0..0..1..2..4..solved at 9
      #|0..0..0..1..2..3..8..solved at 16
      #|0..0..1..solved at 4
      #|0..0..1..2..5..9..15..23..solved at 37
      #|0..0..solved at 2
      #|0..0..1..2..4..6..8..18..solved at 27
      #|0..0..1..2..9..21..47..87..161..241..405..578..951..1711..2759..solved at 3322
      #|0..0..1..2..6..13..24..41..61..90..135..187..273..solved at 328
      #|0..0..2..solved at 7
      #|0..0..solved at 2
      #|0..0..1..2..15..35..68..118..207..306..581..923..1443..2563..4010..solved at 4635
      #|0..0..1..2..11..27..57..106..191..284..468..696..1098..2178..3581..solved at 4197
      #|0..0..1..2..3..7..13..23..36..59..88..140..211..338..488..746..1043..1621..2861..4543..solved at 5474
      #|0..0..1..2..3..7..13..23..36..55..76..116..166..254..389..630..892..1347..1849..2763..4990..7936..solved at 8664
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..0..solved at 5
      #|0..0..0..0..0..1..2..3..7..14..solved at 24
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..1..solved at 6
      #|0..0..0..1..3..7..solved at 14
      #|0..0..1..3..8..solved at 21
      #|0..0..1..4..12..30..solved at 48
      #|0..0..1..3..7..15..26..51..82..126..188..259..358..solved at 471
      #|0..0..1..solved at 5
      #|0..0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..4..solved at 8
      #|0..0..3..solved at 6
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..3..solved at 8
      #|0..0..2..solved at 6
      #|0..0..3..solved at 8
      #|0..0..2..solved at 6
      #|0..0..1..2..3..7..solved at 16
      #|0..0..1..2..solved at 6
      #|0..0..0..1..2..3..solved at 8
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..4..14..41..solved at 109
      #|0..0..1..4..14..41..solved at 109
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..2..solved at 7
      #|0..0..1..solved at 5
      #|0..0..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|0..0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..0..1..2..3..8..13..18..57..118..228..519..solved at 739
      #|0..0..7..17..41..84..159..304..solved at 320
      #|0..0..6..15..37..75..146..284..507..916..1621..2866..solved at 3447
      #|0..0..6..solved at 15
      #|0..0..7..solved at 10
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..1..2..6..solved at 11
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..1..solved at 6
      #|0..0..0..0..solved at 4
      #|0..0..0..0..solved at 5
      #|0..0..1..2..3..7..14..26..47..77..solved at 94
      #|0..0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..1..solved at 6
      #|0..0..0..0..solved at 5
      #|0..0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..0..0..solved at 4
      #|0..0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..2..solved at 5
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..2..solved at 5
      #|0..0..solved at 3
      #|0..0..2..solved at 6
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..2..solved at 5
      #|0..0..solved at 3
      #|0..0..2..solved at 6
      #|0..0..solved at 3
      #|0..0..2..solved at 5
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..2..solved at 5
      #|0..0..solved at 3
      #|0..0..2..solved at 6
      #|0..0..solved at 3
      #|0..0..2..solved at 5
      #|0..0..solved at 3
      #|0..0..2..solved at 6
      #|0..0..solved at 3
      #|0..0..2..solved at 5
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..0..0..solved at 5
      #|0..0..0..0..0..solved at 5
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..2..5..15..32..67..114..173..245..344..468..solved at 605
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..2..5..10..solved at 16
      #|0..0..2..5..10..solved at 16
      #|0..0..2..solved at 6
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..0..0..1..solved at 6
      #|0..0..2..5..10..solved at 16
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..2..5..10..solved at 16
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..2..6..solved at 10
      #|0..0..2..6..solved at 10
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..2..solved at 5
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..5..15..31..56..96..solved at 122
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..5..solved at 10
      #|0..0..solved at 2
      #|0..0..3..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..3..9..16..36..63..98..178..268..solved at 293
      #|0..0..2..5..10..23..40..solved at 54
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 3
      #|0..0..3..solved at 6
      #|0..0..solved at 3
      #|0..0..3..solved at 6
      #|0..0..solved at 2
      #|0..0..4..solved at 7
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..5..solved at 10
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..4..solved at 7
      #|0..0..solved at 2
      #|0..0..0..1..2..3..solved at 8
      #|0..0..0..1..2..3..6..9..12..solved at 20
      #|0..0..0..0..1..2..3..4..5..6..9..12..15..23..31..39..solved at 63
      #|0..0..0..1..2..3..6..9..12..solved at 22
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..4..9..solved at 14
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..0..0..0..4..12..20..39..62..89..solved at 132
      #|0..0..0..0..solved at 4
      #|0..0..0..0..solved at 4
      #|0..0..0..0..solved at 6
      #|0..0..0..0..solved at 4
      #|0..0..0..0..solved at 6
      #|0..0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..4..8..solved at 12
      #|0..0..2..solved at 6
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..3..solved at 6
      #|0..0..4..solved at 7
      #|0..0..2..6..14..46..85..182..345..630..solved at 708
      #|0..0..1..3..7..13..24..51..78..126..184..solved at 193
      #|0..0..1..3..5..11..21..32..45..63..81..solved at 90
      #|0..0..1..3..7..13..24..53..82..134..193..solved at 202
      #|0..0..1..3..7..12..20..30..40..71..106..solved at 115
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..3..8..14..solved at 20
      #|0..0..1..3..8..13..solved at 19
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..2..4..10..22..42..solved at 53
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..2..4..solved at 8
      #|0..0..0..0..0..solved at 5
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..2..5..12..solved at 17
      #|0..0..2..7..14..32..82..191..466..1144..2508..5758..13277..28479..solved at 31328
      #|0..0..1..4..8..15..solved at 34
      #|0..0..1..6..18..solved at 25
      #|0..0..0..2..6..14..solved at 32
      #|0..0..0..solved at 3
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|5 basis elements and 1 critical pairs
      #|5 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|5 basis elements and 3 critical pairs
      #|6 basis elements and 4 critical pairs
      #|6 basis elements and 3 critical pairs
      #|7 basis elements and 4 critical pairs
      #|7 basis elements and 3 critical pairs
      #|8 basis elements and 3 critical pairs
      #|8 basis elements and 2 critical pairs
      #|8 basis elements and 1 critical pairs
      #|8 basis elements and 0 critical pairs
      #|5 basis elements and 2 critical pairs
      #|6 basis elements and 2 critical pairs
      #|6 basis elements and 1 critical pairs
      #|7 basis elements and 1 critical pairs
      #|7 basis elements and 0 critical pairs
      #|5 basis elements and 3 critical pairs
      #|6 basis elements and 4 critical pairs
      #|6 basis elements and 3 critical pairs
      #|7 basis elements and 5 critical pairs
      #|7 basis elements and 4 critical pairs
      #|8 basis elements and 5 critical pairs
      #|9 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|4 basis elements and 1 critical pairs
      #|5 basis elements and 1 critical pairs
      #|5 basis elements and 0 critical pairs
      #|2 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|5 basis elements and 2 critical pairs
      #|6 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|5 basis elements and 3 critical pairs
      #|6 basis elements and 4 critical pairs
      #|6 basis elements and 3 critical pairs
      #|7 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|0..0..1..5..solved at 10
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..6..solved at 19
      #|0..0..3..8..solved at 22
      #|0..0..2..6..solved at 19
      #|0..0..solved at 2
      #|0..0..3..8..solved at 22
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..6..solved at 22
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..solved at 9
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..7..22..54..solved at 65
      #|0..0..0..4..11..21..46..76..solved at 89
      #|0..0..2..4..14..solved at 32
      #|0..0..1..2..8..solved at 17
      #|0..0..solved at 2
      #|0..0..1..2..8..solved at 18
      #|0..0..1..2..5..12..21..solved at 30
      #|0..0..1..2..5..12..23..solved at 35
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..0..2..14..38..solved at 134
      #|0..0..0..2..14..solved at 42
      #|0..0..0..solved at 3
      #|0..0..0..1..solved at 8
      #|0..0..solved at 2
      #|0..0..3..7..solved at 11
      #|0..0..solved at 2
      #|0..0..3..7..solved at 11
      #|0..0..solved at 2
      #|0..0..2..5..11..26..solved at 51
      #|0..0..0..1..2..3..8..solved at 16
      #|0..0..2..6..solved at 11
      #|0..0..solved at 2
      #|0..0..2..6..solved at 11
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..1..2..5..15..41..solved at 49
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..8..19..40..67..101..solved at 127
      #|0..0..2..4..8..18..31..46..solved at 60
      #|0..0..2..4..8..solved at 13
      #|0..0..2..4..8..solved at 13
      #|0..0..2..4..8..solved at 19
      #|0..0..2..4..8..solved at 16
      #|0..0..2..4..8..28..54..solved at 68
      #|0..0..2..4..8..solved at 13
      #|0..0..2..4..8..solved at 19
      #|0..0..solved at 2
      #|0..0..2..4..solved at 8
      #|0..0..2..4..10..22..solved at 31
      #|0..0..2..4..8..solved at 16
      #|0..0..2..4..solved at 10
      #|0..0..solved at 2
      #|0..0..2..4..solved at 10
      #|0..0..2..4..12..24..solved at 30
      #|0..0..solved at 2
      #|0..0..3..7..15..31..53..solved at 71
      #|0..0..2..5..10..22..44..solved at 56
      #|0..0..2..4..8..solved at 17
      #|0..0..2..4..8..solved at 19
      #|0..0..3..6..13..32..58..solved at 74
      #|0..0..3..6..13..32..58..solved at 70
      #|0..0..2..4..8..solved at 17
      #|0..0..2..4..8..22..48..87..137..213..310..439..solved at 478
      #|0..0..2..4..8..22..48..87..137..213..310..439..solved at 486
      #|0..0..2..4..8..solved at 16
      #|0..0..2..4..8..16..36..71..114..180..267..433..653..908..1270..solved at 1348
      #|Warning: inventing type variables
      #|0..0..2..5..solved at 9
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..0..solved at 5
      #|0..0..0..0..solved at 4
      #|0..0..1..solved at 6
      #|0..0..1..solved at 5
      #|Warning: inventing type variables
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..2..8..solved at 20
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..3..solved at 6
      #|0..0..2..4..solved at 8
      #|0..0..0..0..2..6..13..25..solved at 34
      #|0..0..0..0..2..6..13..25..solved at 34
      #|0..0..1..2..5..12..23..38..64..solved at 78
      #|0..0..1..2..7..14..21..solved at 28
      #|0..0..1..2..5..12..23..38..64..solved at 78
      #|0..0..1..2..7..14..21..solved at 28
      #|0..0..0..0..0..1..3..5..12..solved at 21
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..0..0..1..2..3..7..15..23..35..49..63..solved at 77
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..0..2..5..8..solved at 14
      #|0..0..0..0..2..5..8..12..16..20..solved at 28
      #|0..0..1..3..6..9..12..solved at 19
      #|0..0..1..3..5..solved at 10
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..3..5..solved at 10
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..0..2..5..8..solved at 14
      #|0..0..0..0..2..5..8..12..16..20..solved at 28
      #|0..0..1..3..6..9..12..solved at 19
      #|0..0..1..3..5..solved at 10
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..3..5..solved at 10
      #|0..0..1..3..7..solved at 13
      #|0..0..3..7..15..solved at 28
      #|0..0..solved at 2
      #|0..0..4..9..18..solved at 35
      #|0..0..2..solved at 7
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..6..12..22..34..48..69..99..140..211..307..435..642..905..1303..1847..solved at 2499
      #|0..0..1..6..19..47..109..225..399..solved at 564
      #|0..0..0..1..2..3..12..solved at 21
      #|0..0..1..2..5..12..22..36..52..74..106..152..212..321..452..711..1026..1572..2205..3406..5353..8956..solved at 11113
      #|0..0..1..2..5..solved at 13
      #|0..0..2..9..20..43..82..solved at 135
      #|0..0..1..2..5..9..15..22..solved at 40
      #|0..0..0..0..1..2..3..4..5..6..9..12..15..32..solved at 51
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..2..5..solved at 13
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..5..10..24..51..solved at 66
      #|0..0..solved at 2
      #|0..0..4..8..19..41..solved at 64
      #|0..0..4..8..19..42..solved at 65
      #|0..0..5..10..24..solved at 32
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..2..5..8..11..14..17..20..36..56..78..109..148..191..248..317..solved at 371
      #|0..0..1..2..5..8..11..14..17..20..36..56..78..109..148..191..248..317..solved at 375
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..0..1..2..3..5..7..9..solved at 17
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..1..2..3..4..5..6..9..12..15..21..27..33..solved at 55
      #|0..0..1..2..5..8..11..14..17..20..28..36..44..55..66..77..solved at 97
      #|0..0..1..2..5..8..11..14..17..20..28..36..44..55..66..77..solved at 97
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..3..solved at 7
      #|0..0..solved at 2
      #|0..0..1..2..5..9..17..26..38..solved at 48
      #|0..0..1..2..7..solved at 12
      #|0..0..1..2..5..9..15..23..34..48..solved at 65
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..2..5..11..solved at 18
      #|0..0..1..2..5..solved at 13
      #|0..0..1..solved at 4
      #|0..0..1..2..5..10..18..31..46..63..88..solved at 117
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..solved at 11
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..6..solved at 10
      #|0..0..3..6..solved at 10
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..solved at 11
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..6..solved at 10
      #|0..0..3..6..solved at 10
      #|0..0..solved at 2
      #|0..0..0..1..2..3..8..solved at 16
      #|0..0..1..solved at 4
      #|0..0..1..2..5..9..15..30..47..76..solved at 120
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..3..8..15..29..58..solved at 87
      #|0..0..1..3..8..15..solved at 21
      #|0..0..2..4..solved at 8
      #|0..0..solved at 2
      #|0..0..2..5..13..34..70..160..300..605..1071..2263..3998..8099..solved at 12555
      #|0..0..3..solved at 6
      #|0..0..3..solved at 6
      #|0..0..3..solved at 8
      #|0..0..2..solved at 6
      #|0..0..3..solved at 10
      #|0..0..2..solved at 7
      #|0..0..3..solved at 8
      #|0..0..2..solved at 6
      #|0..0..3..8..solved at 12
      #|0..0..2..6..solved at 10
      #|0..0..2..solved at 5
      #|0..0..2..5..solved at 10
      #|0..0..0..1..2..3..solved at 8
      #|0..0..0..1..2..3..6..9..12..21..30..39..58..77..96..solved at 107
      #|0..0..0..1..2..3..8..solved at 16
      #|0..0..0..1..2..3..8..solved at 16
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..2..7..17..36..76..145..262..solved at 474
      #|0..0..1..6..16..31..71..132..229..443..713..1082..1694..2623..4077..6756..11110..18048..29639..47994..76336..solved at 115499
      #|0..0..2..4..8..22..42..66..112..161..223..297..381..481..707..949..1227..1650..2105..2606..3270..3978..4770..5888..7090..8445..10095..11890..14206..solved at 14609
      #|0..0..2..8..16..42..99..163..346..solved at 408
      #|0..0..1..3..10..solved at 15
      #|0..0..2..4..12..30..56..solved at 64
      #|0..0..2..4..11..26..47..solved at 55
      #|0..0..2..5..13..solved at 18
      #|0..0..1..3..10..solved at 15
      #|0..0..2..4..12..27..47..solved at 54
      #|0..0..2..4..11..26..46..solved at 53
      #|0..0..2..5..13..solved at 18
      #|0..0..1..3..8..14..36..77..126..246..516..1204..3264..solved at 3298
      #|0..0..1..solved at 7
      #|0..0..1..7..15..33..83..171..solved at 204
      #|0..0..2..5..10..33..62..93..150..209..272..339..414..499..747..1045..1349..solved at 1473
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..solved at 3
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..1..3..solved at 7
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..1..4..8..12..16..solved at 25
      #|0..0..1..5..14..solved at 20
      #|0..0..2..4..8..16..28..44..solved at 54
      #|0..0..2..solved at 7
      #|0..0..2..solved at 7
      #|0..0..1..solved at 5
      #|0..0..3..10..23..57..122..234..solved at 262
      #|0..0..1..4..12..31..76..162..294..558..959..1533..2548..solved at 2588
      #|0..0..2..4..9..25..48..84..142..210..337..solved at 387
      #|0..0..2..5..11..35..65..100..176..254..338..437..544..687..1040..1443..1912..solved at 2135
      #|0..0..1..5..11..solved at 16
      #|0..0..1..3..7..solved at 17
      #|0..0..3..8..18..53..99..155..287..423..569..733..913..1145..1693..2329..3064..solved at 3378
      #|0..0..3..8..18..53..99..155..287..423..569..733..913..1145..1693..2329..3064..solved at 3370
      #|0..0..3..6..14..41..79..141..244..366..591..solved at 701
      #|0..0..3..6..14..41..79..141..244..366..591..solved at 662
      #|0..0..1..2..3..10..21..32..55..solved at 64
      #|0..0..2..solved at 5
      #|0..0..0..4..solved at 12
      #|0..0..0..4..solved at 8
      #|0..0..2..solved at 8
      #|0..0..2..solved at 5
      #|0..0..2..solved at 9
      #|0..0..3..12..30..77..192..408..957..2317..5293..solved at 9312
      #|0..0..2..8..solved at 14
      #|0..0..2..10..solved at 17
      #|0..0..3..11..28..74..192..410..solved at 619
      #|0..0..2..10..31..89..255..622..1544..3861..9467..solved at 9606
      #|0..0..2..7..17..36..76..145..262..solved at 483
      #|0..0..1..6..16..31..71..132..229..443..713..1082..1694..2617..4067..6744..11120..18071..29739..48196..76749..solved at 117331
      #|0..0..2..4..8..22..42..66..112..161..223..297..381..481..707..949..1227..1650..2105..2606..3270..3978..4770..5891..7096..8454..10131..11953..14289..solved at 14763
      #|0..0..2..8..16..42..99..163..346..solved at 408
      #|0..0..2..4..12..27..48..solved at 56
      #|0..0..2..5..13..solved at 18
      #|0..0..1..3..10..solved at 15
      #|0..0..2..4..11..29..55..solved at 63
      #|0..0..2..4..12..27..47..solved at 54
      #|0..0..2..5..13..solved at 18
      #|0..0..1..3..10..solved at 15
      #|0..0..2..4..11..26..46..solved at 53
      #|0..0..1..3..8..14..36..77..126..246..516..1202..3262..solved at 3309
      #|0..0..1..solved at 7
      #|0..0..1..7..15..33..83..171..solved at 204
      #|0..0..2..5..10..33..62..93..150..209..272..339..414..499..749..1049..1355..solved at 1479
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..solved at 3
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..1..3..solved at 7
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..1..5..14..solved at 20
      #|0..0..1..4..8..12..16..solved at 27
      #|0..0..2..4..8..16..28..45..solved at 55
      #|0..0..2..solved at 7
      #|0..0..1..solved at 5
      #|0..0..2..solved at 7
      #|0..0..2..6..16..41..78..solved at 112
      #|0..0..3..solved at 6
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..2..5..solved at 11
      #|0..0..2..5..11..43..97..169..307..507..781..1260..1924..solved at 2571
      #|0..0..2..5..11..40..91..161..351..626..solved at 723
      #|0..0..1..4..11..30..75..161..294..559..961..1532..2548..solved at 2599
      #|0..0..2..4..10..26..49..86..143..211..338..solved at 362
      #|0..0..2..5..11..35..65..100..176..254..338..437..544..687..1042..1447..1918..solved at 2141
      #|0..0..1..5..11..solved at 16
      #|0..0..1..3..7..solved at 17
      #|0..0..3..8..18..53..99..155..287..423..569..733..913..1145..1695..2333..3070..solved at 3384
      #|0..0..3..8..18..53..99..155..287..423..569..733..913..1145..1695..2333..3070..solved at 3376
      #|0..0..3..6..16..43..81..145..246..368..593..solved at 658
      #|0..0..3..6..16..43..81..145..246..368..593..solved at 619
      #|0..0..1..2..3..10..21..32..55..solved at 64
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..2..solved at 8
      #|0..0..0..0..4..8..12..32..70..solved at 82
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..0..solved at 3
      #|0..0..1..4..solved at 8
      #|0..0..2..5..11..29..63..103..180..solved at 196
      #|0..0..0..solved at 3
      #|0..0..1..4..solved at 8
      #|0..0..2..5..11..29..63..103..180..solved at 196
      #|0..0..1..3..8..18..37..58..91..126..165..204..271..346..451..613..783..1037..1319..1611..1959..2388..2833..3328..solved at 3724
      #|0..0..1..3..8..18..37..58..91..126..165..204..271..346..451..613..783..1037..1319..1611..1959..2387..2831..3323..solved at 3718
      #|0..0..1..2..solved at 6
      #|0..0..0..1..3..5..7..9..11..solved at 18
      #|0..0..1..2..solved at 6
      #|0..0..0..1..3..5..7..9..11..solved at 18
      #|0..0..0..1..2..3..solved at 8
      #|0..0..0..1..2..3..solved at 8
      #|0..0..1..7..solved at 11
      #|0..0..0..4..13..solved at 25
      #|0..0..2..7..15..39..100..234..587..1410..3140..7378..16891..solved at 18714
      #|0..0..1..2..solved at 6
      #|0..0..1..2..5..9..15..24..33..44..67..90..125..solved at 185
      #|0..0..1..2..5..8..11..solved at 19
      #|0..0..1..2..5..9..15..30..47..76..solved at 121
      #|0..0..0..1..2..3..8..solved at 16
      #|0..0..1..solved at 4
      #|0..0..0..0..1..3..5..12..21..41..70..112..159..242..330..451..600..781..1008..1316..1670..solved at 2062
      #|0..0..1..solved at 4
      #|0..0..2..8..19..solved at 25
      #|0..0..2..8..18..solved at 24
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..5..9..15..27..41..66..107..solved at 125
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..6..19..42..78..127..186..270..412..638..solved at 773
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..4..8..23..51..93..156..solved at 190
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..1..2..solved at 9
      #|0..0..2..4..solved at 8
      #|0..0..1..2..solved at 9
      #|0..0..solved at 2
      #|0..0..1..2..solved at 7
      #|0..0..solved at 2
      #|0..0..1..2..solved at 7
      #|0..0..1..2..8..17..53..104..solved at 158
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..2..4..11..20..34..72..114..190..381..solved at 438
      #|0..0..solved at 2
      #|0..0..2..4..10..solved at 16
      #|Warning: inventing type variables
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..0..solved at 5
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..1..2..5..9..15..solved at 22
      #|0..0..solved at 2
      #|0..0..3..6..12..25..46..94..155..254..479..solved at 599
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..5..9..15..22..29..36..53..70..97..132..167..210..282..354..455..576..697..838..1034..1230..1481..solved at 1835
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..8..29..83..252..796..2457..solved at 6383
      #|0..0..1..2..6..solved at 11
      #|0..0..1..2..5..9..15..solved at 26
      #|0..0..1..5..18..39..95..203..357..828..1513..2671..4683..8315..solved at 12845
      #|Warning: inventing type variables
      #|0..0..3..6..13..solved at 24
      #|0..0..2..4..8..16..28..43..67..95..155..236..348..490..727..solved at 823
      #|0..0..4..8..19..solved at 30
      #|0..0..3..6..solved at 13
      #|0..0..1..7..15..31..64..111..solved at 125
      #|0..0..solved at 2
      #|0..0..1..7..15..31..64..111..solved at 125
      #|0..0..0..1..3..7..20..solved at 34
      #|0..0..1..solved at 4
      #|0..0..1..2..5..9..15..35..solved at 65
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..1..solved at 6
      #|0..0..0..0..solved at 5
      #|0..0..0..0..solved at 4
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..solved at 11
      #|0..0..solved at 2
      #|0..0..1..2..5..10..20..solved at 31
      #|0..0..solved at 2
      #|0..0..1..5..solved at 9
      #|0..0..3..7..solved at 11
      #|0..0..2..4..12..24..44..84..solved at 142
      #|Warning: inventing type variables
      #|0..0..0..1..2..3..8..solved at 16
      #|0..0..1..solved at 4
      #|0..0..1..2..10..22..49..93..171..282..522..811..solved at 842
      #|0..0..1..2..5..9..15..23..solved at 37
      #|0..0..0..1..2..3..solved at 8
      #|0..0..1..2..5..9..15..30..47..76..solved at 121
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..2..solved at 6
      #|0..0..0..2..4..8..solved at 18
      #|0..0..1..2..5..solved at 13
      #|0..0..3..11..31..solved at 42
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..4..solved at 9
      #|0..0..solved at 2
      #|0..0..2..4..solved at 8
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..4..8..18..34..solved at 48
      #|0..0..2..4..solved at 8
      #|0..0..4..8..18..34..solved at 48
      #|0..0..2..4..8..16..39..83..147..248..472..749..1436..solved at 2196
      #|0..0..4..8..18..solved at 32
      #|0..0..2..4..8..solved at 14
      #|0..0..1..3..solved at 8
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..11..25..55..100..209..399..solved at 697
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..2..5..9..15..solved at 26
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..6..solved at 12
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..1..2..3..27..62..115..232..373..528..901..1355..1992..3226..4642..6943..11993..17782..25228..solved at 26787
      #|0..0..1..2..3..27..62..115..232..375..534..921..1398..2034..3299..4800..7116..12226..18239..26036..solved at 27625
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..4..solved at 9
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..5..11..30..94..solved at 127
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..4..8..18..34..solved at 45
      #|0..0..4..8..18..34..65..114..169..250..357..480..719..986..1285..solved at 1469
      #|0..0..solved at 2
      #|0..0..3..solved at 7
      #|0..0..1..solved at 5
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..8..solved at 13
      #|0..0..2..4..8..solved at 13
      #|0..0..1..2..6..36..79..solved at 105
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 6
      #|0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..2..4..8..16..solved at 24
      #|0..0..solved at 2
      #|0..0..2..4..8..16..28..45..solved at 56
      #|0..0..1..2..3..27..62..115..232..373..528..901..1355..1992..3226..4642..6943..11993..17782..25228..solved at 26787
      #|0..0..1..2..solved at 6
      #|0..0..3..solved at 7
      #|0..0..3..solved at 7
      #|0..0..solved at 4
      #|0..0..2..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..1..solved at 6
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..solved at 11
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..2..4..solved at 11
      #|0..0..2..6..13..25..56..95..152..224..327..455..690..976..solved at 1019
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..2..6..15..30..73..134..229..368..553..800..1208..1747..2508..3645..5152..7046..solved at 7159
      #|0..0..3..6..9..solved at 14
      #|0..0..3..6..9..solved at 14
      #|0..0..2..5..8..solved at 18
      #|0..0..2..solved at 6
      #|0..0..1..3..7..13..30..solved at 37
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..5..15..30..solved at 36
      #|Warning: inventing type variables
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..1..5..15..solved at 22
      #|0..0..2..6..22..76..261..solved at 597
      #|0..0..1..2..7..13..26..42..67..97..161..234..375..537..790..1087..1727..2450..solved at 2485
      #|0..0..0..solved at 3
      #|0..0..2..6..15..30..77..142..259..422..679..1002..1619..2374..3785..5636..9224..13422..solved at 13525
      #|0..0..1..2..5..9..15..23..31..39..57..75..103..solved at 139
      #|0..0..1..2..6..11..19..34..49..70..117..164..237..386..553..836..1215..1685..2287..solved at 2745
      #|0..0..1..solved at 5
      #|0..0..1..2..4..9..15..solved at 21
      #|0..0..solved at 2
      #|0..0..1..2..5..9..15..26..38..52..75..98..130..solved at 171
      #|0..0..solved at 2
      #|0..0..1..2..5..11..19..solved at 26
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..3..solved at 7
      #|0..0..solved at 2
      #|0..0..1..4..12..30..solved at 51
      #|0..0..solved at 2
      #|0..0..1..3..7..14..32..solved at 40
      #|0..0..solved at 2
      #|0..0..1..3..7..14..30..solved at 38
      #|0..0..2..4..10..18..30..solved at 46
      #|0..0..2..4..8..16..28..59..103..173..solved at 212
      #|0..0..2..4..solved at 8
      #|0..0..1..2..7..14..21..solved at 28
      #|0..0..3..6..solved at 10
      #|0..0..2..4..8..26..55..85..141..solved at 150
      #|0..0..1..4..13..29..64..122..204..solved at 247
      #|0..0..1..7..18..38..78..147..solved at 161
      #|0..0..1..solved at 4
      #|1 basis elements and 0 critical pairs
      #|3 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|Warning: inventing type variables
      #|0..0..2..solved at 5
      #|0..0..1..2..3..7..13..21..32..solved at 48
      #|0..0..1..2..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..2..6..15..30..73..134..229..368..553..800..1208..1747..2508..3645..5152..7046..solved at 7159
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..8..solved at 12
      #|0..0..1..5..15..31..solved at 37
      #|0..0..3..solved at 6
      #|0..0..3..solved at 6
      #|0..0..3..6..9..25..47..79..153..solved at 167
      #|0..0..3..6..9..25..48..84..158..solved at 175
      #|0..0..2..5..8..19..37..63..117..solved at 165
      #|0..0..2..solved at 6
      #|0..0..1..2..3..4..9..22..35..56..81..solved at 94
      #|0..0..1..solved at 4
      #|0..0..2..9..16..26..59..solved at 68
      #|Warning: inventing type variables
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..1..5..15..solved at 22
      #|0..0..2..6..22..76..261..solved at 597
      #|0..0..1..2..7..13..26..42..67..97..161..234..375..537..790..1087..1727..2450..solved at 2485
      #|0..0..2..5..10..21..39..63..93..148..228..393..701..1290..2397..solved at 3736
      #|0..0..0..solved at 3
      #|0..0..2..6..15..30..77..142..253..408..639..934..1487..2172..3341..4925..7743..11077..solved at 11180
      #|0..0..2..5..10..25..47..75..111..172..258..425..731..1326..2461..4773..8965..solved at 14712
      #|0..0..1..2..5..9..15..23..31..39..57..75..103..solved at 139
      #|0..0..1..2..6..11..19..34..49..70..117..164..237..386..553..836..1213..1681..2277..solved at 2731
      #|0..0..1..solved at 5
      #|0..0..1..2..4..9..15..solved at 21
      #|0..0..solved at 2
      #|0..0..1..2..5..9..15..26..38..52..75..98..130..solved at 171
      #|0..0..solved at 2
      #|0..0..1..2..5..11..19..solved at 26
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..3..solved at 7
      #|0..0..solved at 2
      #|0..0..1..4..10..25..solved at 41
      #|0..0..1..solved at 4
      #|0..0..2..4..10..18..30..solved at 46
      #|0..0..2..4..8..16..28..59..103..173..solved at 214
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..0..1..2..3..8..solved at 16
      #|0..0..0..0..solved at 4
      #|0..0..2..4..solved at 8
      #|0..0..1..2..7..14..21..solved at 28
      #|0..0..3..6..solved at 10
      #|0..0..2..4..8..26..55..85..141..solved at 150
      #|0..0..1..4..13..29..64..122..204..solved at 247
      #|0..0..1..7..18..38..78..147..solved at 161
      #|0..0..1..2..6..12..28..48..72..100..147..195..316..458..652..894..1207..1592..2128..2732..3491..4404..5471..6812..8440..10222..12256..14610..17294..solved at 19757
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..solved at 5
      #|0..0..1..3..5..10..19..31..60..103..157..249..361..504..748..1123..1718..2921..solved at 3656
      #|Warning: inventing type variables
      #|0..0..1..3..7..16..35..68..116..212..392..759..solved at 1033
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..3..8..19..39..solved at 69
      #|0..0..solved at 2
      #|0..0..1..5..20..solved at 25
      #|0..0..solved at 2
      #|0..0..2..8..27..solved at 33
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..9..15..solved at 31
      #|0..0..2..solved at 6
      #|0..0..1..2..5..11..solved at 17
      #|0..0..2..4..10..19..solved at 25
      #|0..0..1..solved at 4
      #|0..0..2..solved at 6
      #|0..0..0..1..2..3..5..7..9..solved at 16
      #|0..0..1..2..5..9..15..30..47..76..solved at 127
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..0..1..4..solved at 9
      #|0..0..1..2..5..9..15..30..47..76..solved at 124
      #|0..0..1..2..5..9..15..22..solved at 36
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..6..10..solved at 16
      #|0..0..solved at 2
      #|0..0..1..2..6..12..27..solved at 44
      #|0..0..1..2..5..9..15..solved at 30
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..9..solved at 16
      #|0..0..1..2..5..9..solved at 16
      #|0..0..0..0..4..9..18..30..solved at 42
      #|0..0..0..0..0..4..10..16..26..36..46..64..82..100..131..162..193..solved at 219
      #|0..0..0..1..2..3..5..7..9..solved at 16
      #|0..0..1..2..5..9..15..40..67..116..solved at 201
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..6..12..27..48..solved at 81
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..8..15..solved at 40
      #|0..0..solved at 2
      #|0..0..0..1..2..3..5..7..9..solved at 16
      #|0..0..1..3..5..10..19..32..60..solved at 97
      #|0..0..1..3..5..10..18..28..52..solved at 83
      #|0..0..2..5..8..17..31..47..86..solved at 135
      #|0..0..1..3..5..10..18..28..51..solved at 81
      #|0..0..2..5..8..17..31..47..87..solved at 133
      #|0..0..2..5..8..17..31..49..92..solved at 144
      #|0..0..3..7..11..24..43..62..111..solved at 167
      #|0..0..1..2..5..9..15..40..67..116..solved at 198
      #|0..0..2..4..8..16..29..65..127..215..solved at 297
      #|0..0..2..4..8..16..31..73..144..245..solved at 327
      #|0..0..3..6..11..23..45..104..216..372..solved at 528
      #|0..0..2..4..8..16..29..65..128..217..solved at 299
      #|0..0..3..6..11..23..43..96..200..344..solved at 500
      #|0..0..3..6..11..23..43..90..185..310..solved at 396
      #|0..0..4..8..14..30..57..127..269..465..solved at 707
      #|0..0..2..4..8..16..30..69..136..231..solved at 313
      #|0..0..3..6..11..23..42..92..192..330..solved at 486
      #|0..0..3..6..11..23..44..94..193..324..solved at 410
      #|0..0..4..8..14..30..56..123..261..451..solved at 693
      #|0..0..3..6..11..23..42..86..177..296..solved at 382
      #|0..0..4..8..14..30..54..115..245..423..solved at 665
      #|0..0..4..8..14..30..54..103..214..353..solved at 447
      #|0..0..5..10..17..37..66..138..294..508..solved at 848
      #|0..0..2..4..8..16..30..69..135..229..solved at 311
      #|0..0..3..6..11..23..42..92..189..324..solved at 480
      #|0..0..3..6..11..23..44..94..194..326..solved at 412
      #|0..0..4..8..14..30..56..123..260..449..solved at 691
      #|0..0..3..6..11..23..44..94..194..326..solved at 412
      #|0..0..4..8..14..30..56..123..260..449..solved at 691
      #|0..0..4..8..14..30..56..111..233..387..solved at 481
      #|0..0..5..10..17..37..68..146..311..538..solved at 878
      #|0..0..3..6..11..23..45..98..202..340..solved at 426
      #|0..0..4..8..14..30..55..119..252..435..solved at 677
      #|0..0..4..8..14..30..57..115..241..401..solved at 495
      #|0..0..5..10..17..37..67..142..303..524..solved at 864
      #|0..0..4..8..14..30..57..115..241..401..solved at 495
      #|0..0..5..10..17..37..67..142..303..524..solved at 864
      #|0..0..5..10..17..37..67..124..260..426..solved at 532
      #|0..0..6..12..20..44..77..157..334..577..solved at 1027
      #|0..0..2..4..8..16..29..65..126..213..solved at 295
      #|0..0..3..6..11..23..43..96..198..340..solved at 465
      #|0..0..3..6..11..23..43..90..185..310..solved at 395
      #|0..0..4..8..14..30..57..127..269..465..solved at 673
      #|0..0..3..6..11..23..43..90..185..310..solved at 395
      #|0..0..4..8..14..30..57..127..269..465..solved at 673
      #|0..0..4..8..14..30..55..107..224..371..solved at 463
      #|0..0..5..10..17..37..69..150..320..554..solved at 857
      #|0..0..3..6..11..23..44..94..193..324..solved at 409
      #|0..0..4..8..14..30..56..123..261..451..solved at 659
      #|0..0..4..8..14..30..56..111..232..385..solved at 477
      #|0..0..5..10..17..37..68..146..312..540..solved at 843
      #|0..0..4..8..14..30..56..111..232..385..solved at 477
      #|0..0..5..10..17..37..68..146..312..540..solved at 843
      #|0..0..5..10..17..37..66..120..251..410..solved at 513
      #|0..0..6..12..20..44..78..161..343..593..solved at 1003
      #|0..0..3..6..11..23..42..86..176..294..solved at 379
      #|0..0..4..8..14..30..54..115..242..417..solved at 625
      #|0..0..4..8..14..30..54..103..217..359..solved at 451
      #|0..0..5..10..17..37..66..138..295..510..solved at 813
      #|0..0..4..8..14..30..56..111..233..387..solved at 479
      #|0..0..5..10..17..37..68..146..311..538..solved at 841
      #|0..0..5..10..17..37..66..120..254..416..solved at 519
      #|0..0..6..12..20..44..78..161..344..595..solved at 1005
      #|0..0..4..8..14..30..57..115..241..401..solved at 493
      #|0..0..5..10..17..37..67..142..303..524..solved at 827
      #|0..0..5..10..17..37..67..124..262..430..solved at 533
      #|0..0..6..12..20..44..77..157..336..581..solved at 991
      #|0..0..5..10..17..37..69..132..278..458..solved at 561
      #|0..0..6..12..20..44..79..165..352..609..solved at 1019
      #|0..0..6..12..20..44..77..133..279..451..solved at 569
      #|0..0..7..14..23..51..87..172..365..630..solved at 1159
      #|0..0..1..8..31..110..474..1716..solved at 3337
      #|0..0..0..1..2..3..5..7..9..solved at 16
      #|0..0..1..2..5..9..15..40..67..116..solved at 201
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..5..9..15..solved at 22
      #|0..0..solved at 2
      #|0..0..3..solved at 6
      #|0..0..3..solved at 7
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..4..7..19..solved at 33
      #|0..0..1..2..3..10..solved at 17
      #|0..0..2..4..7..19..solved at 33
      #|0..0..1..2..3..10..solved at 16
      #|0..0..3..6..17..36..64..solved at 95
      #|0..0..2..4..13..27..47..solved at 60
      #|0..0..1..2..6..12..27..solved at 44
      #|0..0..solved at 2
      #|0..0..1..3..8..14..solved at 20
      #|0..0..1..3..8..13..solved at 19
      #|0..0..solved at 2
      #|0..0..0..0..solved at 4
      #|0..0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..2..solved at 5
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..2..solved at 5
      #|0..0..solved at 3
      #|0..0..2..solved at 6
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..2..solved at 5
      #|0..0..solved at 3
      #|0..0..2..solved at 6
      #|0..0..solved at 3
      #|0..0..2..solved at 5
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..2..solved at 5
      #|0..0..solved at 3
      #|0..0..2..solved at 6
      #|0..0..solved at 3
      #|0..0..2..solved at 5
      #|0..0..solved at 3
      #|0..0..2..solved at 6
      #|0..0..solved at 3
      #|0..0..2..solved at 5
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..5..8..solved at 16
      #|0..0..0..0..solved at 4
      #|0..0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..0..0..0..solved at 5
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..0..0..1..9..solved at 20
      #|0..0..0..0..3..12..solved at 27
      #|0..0..1..2..6..16..solved at 31
      #|0..0..solved at 2
      #|0..0..1..2..10..23..45..73..109..150..237..341..solved at 482
      #|0..0..2..7..17..57..111..252..solved at 259
      #|0..0..1..2..5..9..15..24..33..44..67..90..125..186..247..334..524..solved at 604
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 5
      #|Warning: inventing type variables
      #|0..0..1..3..solved at 7
      #|0..0..1..2..6..11..19..28..37..46..73..100..145..212..279..368..509..650..841..1124..1407..1782..2305..2828..3499..solved at 4403
      #|0..0..1..2..6..12..25..47..84..141..245..solved at 353
      #|0..0..1..2..3..7..35..80..139..252..387..solved at 519
      #|0..0..1..2..3..7..35..80..139..252..387..solved at 463
      #|0..0..1..2..6..11..19..29..39..50..91..141..235..375..577..845..1399..solved at 1533
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..2..6..12..24..45..76..125..208..solved at 288
      #|0..0..2..4..8..16..28..44..69..101..151..223..solved at 286
      #|0..0..2..4..8..16..28..44..69..100..149..220..309..441..solved at 521
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..2..6..11..19..38..65..106..192..292..436..solved at 553
      #|0..0..2..4..9..18..52..121..210..359..620..solved at 701
      #|0..0..2..4..9..18..52..121..210..359..620..solved at 878
      #|0..0..3..6..12..25..83..212..381..638..1118..1786..2598..solved at 2715
      #|Warning: inventing type variables
      #|0..0..1..2..7..13..27..43..69..98..153..212..305..432..589..787..1065..1365..1753..2218..2731..3327..4085..4879..5831..solved at 6125
      #|0..0..1..2..7..13..27..43..69..98..153..212..305..432..589..787..1063..1361..1745..2206..2715..3307..4060..4849..5795..6839..7919..9094..10526..11984..13723..solved at 14089
      #|0..0..1..2..7..13..27..43..69..98..153..212..305..410..545..699..915..1153..1461..1852..2291..2819..3481..4179..5007..5941..6911..7984..9353..10748..12463..14302..16229..18272..20734..23204..26101..solved at 26928
      #|0..0..1..2..7..13..27..43..69..98..153..212..305..410..545..699..915..1153..1461..1852..2291..2819..3479..4175..4999..5929..6895..7964..9326..10714..12419..14242..16153..18174..20613..23060..25933..29025..32229..35676..39609..43606..48073..solved at 49267
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..2..7..19..42..78..137..solved at 187
      #|0..0..1..2..7..19..42..78..137..solved at 187
      #|0..0..1..2..3..7..15..33..92..182..286..491..717..1000..1344..solved at 1660
      #|0..0..1..2..3..7..15..33..92..182..286..491..717..1000..1344..solved at 1547
      #|0..0..1..2..7..13..26..42..66..109..184..282..450..645..906..1214..1585..solved at 1922
      #|0..0..1..2..7..13..26..42..66..109..184..282..450..645..906..1214..1585..solved at 1922
      #|0..0..1..2..6..12..25..41..68..113..197..307..500..726..1041..1410..1881..solved at 2329
      #|0..0..1..2..6..12..25..41..68..113..197..307..500..726..1041..1410..1881..solved at 2329
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..2..7..19..42..78..137..solved at 187
      #|0..0..1..2..3..7..13..23..41..70..112..191..solved at 250
      #|Warning: inventing type variables
      #|0..0..1..2..7..19..42..78..137..solved at 187
      #|0..0..2..4..14..35..68..solved at 84
      #|0..0..2..4..14..35..68..solved at 104
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 6
      #|0..0..1..2..7..19..42..78..140..solved at 193
      #|0..0..2..4..16..39..78..solved at 101
      #|0..0..2..4..16..39..78..solved at 121
      #|0..0..2..4..12..33..80..solved at 109
      #|0..0..1..2..3..7..28..58..93..156..224..320..452..612..798..1098..1416..1822..2337..2900..3583..solved at 4191
      #|0..0..2..4..12..33..80..solved at 89
      #|0..0..1..2..3..7..28..58..93..156..224..320..452..612..798..1098..1416..1822..2337..2900..3583..solved at 4521
      #|0..0..1..2..9..26..54..solved at 83
      #|0..0..1..2..3..7..20..41..67..110..157..227..331..463..620..867..1133..1468..1887..2352..2941..solved at 3821
      #|0..0..1..2..9..26..54..solved at 63
      #|0..0..1..2..3..7..20..41..67..110..157..227..331..463..620..867..1133..1468..1887..2352..2941..solved at 3463
      #|0..0..1..2..solved at 6
      #|0..0..2..4..solved at 9
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 6
      #|0..0..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..1..2..6..12..25..solved at 45
      #|0..0..1..2..3..10..solved at 17
      #|0..0..1..2..9..26..53..solved at 82
      #|0..0..solved at 2
      #|0..0..1..2..9..26..53..solved at 62
      #|0..0..solved at 2
      #|0..0..1..2..5..9..15..22..29..36..67..104..175..273..solved at 350
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..1..2..6..12..25..41..67..solved at 102
      #|0..0..1..2..3..7..17..30..46..70..97..140..solved at 190
      #|0..0..1..2..9..26..53..solved at 82
      #|0..0..0..solved at 3
      #|0..0..1..2..9..26..53..solved at 62
      #|0..0..0..solved at 3
      #|0..0..1..2..5..9..15..22..29..36..53..70..97..161..232..370..554..815..1134..1579..2071..2741..3531..4571..5783..7374..solved at 8357
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..3..11..33..69..solved at 111
      #|0..0..1..3..11..33..69..solved at 89
      #|0..0..1..4..13..solved at 18
      #|0..0..1..4..13..solved at 19
      #|0..0..1..4..13..solved at 19
      #|0..0..1..2..solved at 6
      #|0..0..1..3..11..31..61..114..201..302..473..solved at 633
      #|0..0..1..3..11..31..61..114..201..302..473..solved at 562
      #|0..0..1..4..12..27..55..116..196..solved at 236
      #|0..0..1..4..12..27..55..108..178..solved at 219
      #|0..0..2..6..19..50..101..solved at 143
      #|0..0..2..6..19..50..101..solved at 121
      #|0..0..2..7..21..solved at 26
      #|0..0..2..7..21..solved at 27
      #|0..0..1..2..5..11..19..32..solved at 51
      #|0..0..2..5..solved at 9
      #|Warning: inventing type variables
      #|0..0..1..6..11..28..59..115..212..391..solved at 471
      #|Warning: inventing type variables
      #|0..0..1..3..solved at 9
      #|0..0..1..solved at 4
      #|0..0..1..3..solved at 12
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..1..3..solved at 7
      #|0..0..1..solved at 4
      #|0..0..1..3..solved at 8
      #|0..0..3..7..solved at 12
      #|0..0..3..7..solved at 14
      #|0..0..3..8..solved at 17
      #|0..0..3..7..solved at 15
      #|0..0..3..solved at 7
      #|0..0..3..solved at 8
      #|0..0..3..solved at 6
      #|0..0..3..solved at 8
      #|0..0..3..7..solved at 12
      #|0..0..3..7..solved at 14
      #|0..0..3..8..solved at 17
      #|0..0..2..5..solved at 14
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..2..5..10..17..solved at 26
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..2..solved at 7
      #|0..0..2..solved at 5
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..0..0..solved at 5
      #|0..0..0..0..0..solved at 8
      #|0..0..2..4..6..solved at 11
      #|0..0..2..4..6..solved at 11
      #|0..0..2..4..6..solved at 11
      #|0..0..2..4..6..12..18..24..solved at 31
      #|0..0..1..3..solved at 7
      #|0..0..1..2..5..10..17..26..solved at 40
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..3..7..solved at 13
      #|0..0..1..3..5..solved at 10
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..2..4..8..solved at 14
      #|0..0..1..2..4..solved at 10
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..2..4..8..solved at 14
      #|0..0..solved at 2
      #|0..0..1..2..4..9..15..24..42..64..solved at 92
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..2..solved at 6
      #|0..0..1..2..3..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..2..solved at 6
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..2..3..7..14..28..solved at 46
      #|0..0..1..2..3..7..14..28..solved at 37
      #|0..0..1..2..5..14..27..solved at 38
      #|0..0..solved at 2
      #|0..0..0..3..6..9..25..53..83..140..207..282..422..606..839..1236..1813..2634..4009..5831..8453..12482..18006..solved at 20305
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..4..solved at 10
      #|0..0..0..3..6..15..38..77..136..290..499..solved at 511
      #|0..0..0..3..6..15..38..77..136..290..498..solved at 510
      #|0..0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..0..2..solved at 6
      #|0..0..1..3..solved at 7
      #|0..0..0..0..0..2..4..6..9..12..15..20..25..30..54..78..102..142..182..222..solved at 241
      #|Warning: inventing type variables
      #|0..0..0..0..solved at 4
      #|0..0..0..0..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..0..1..4..solved at 9
      #|0..0..0..0..2..solved at 7
      #|0..0..1..solved at 4
      #|0..0..4..8..solved at 12
      #|0..0..3..6..solved at 10
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..5..13..26..solved at 52
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..0..2..4..6..11..18..27..solved at 41
      #|0..0..1..4..7..17..33..50..89..149..241..406..737..1228..2200..3777..6719..11712..solved at 11860
      #|0..0..solved at 2
      #|0..0..0..2..4..6..11..solved at 20
      #|0..0..1..4..7..17..33..50..89..149..241..405..735..1226..2201..3783..6732..11733..solved at 11889
      #|0..0..solved at 2
      #|0..0..0..solved at 4
      #|0..0..1..7..19..42..103..221..454..solved at 518
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..2..5..solved at 9
      #|0..0..3..7..19..41..83..136..224..343..519..solved at 565
      #|0..0..solved at 2
      #|0..0..2..5..solved at 9
      #|0..0..3..7..19..41..83..136..224..343..519..solved at 565
      #|0..0..2..solved at 7
      #|0..0..2..6..solved at 10
      #|0..0..solved at 2
      #|0..0..2..6..solved at 10
      #|0..0..solved at 2
      #|0..0..1..5..12..23..54..97..solved at 148
      #|0..0..1..3..5..7..9..19..33..47..69..91..solved at 103
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..1..2..3..7..18..31..47..70..93..127..161..195..247..361..477..solved at 572
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..1..3..solved at 7
      #|0..0..1..4..12..27..solved at 62
      #|0..0..1..4..11..25..solved at 61
      #|0..0..1..5..15..36..88..188..387..797..1479..2551..4305..6977..10874..17244..solved at 24286
      #|0..0..1..4..10..17..26..solved at 43
      #|0..0..0..2..6..15..solved at 25
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..2..solved at 7
      #|0..0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..4..9..33..solved at 48
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..4..9..33..solved at 47
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..4..8..31..solved at 41
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..4..8..31..solved at 48
      #|0..0..0..0..0..2..4..6..10..15..20..25..32..39..57..75..93..113..133..153..173..193..213..307..401..507..solved at 565
      #|0..0..0..0..0..1..3..5..8..11..14..21..28..35..45..55..65..75..85..95..117..139..161..solved at 196
      #|0..0..solved at 2
      #|0..0..1..2..4..11..20..33..56..93..143..246..373..555..811..1230..solved at 1316
      #|0..0..solved at 2
      #|0..0..1..2..4..11..20..33..56..93..143..248..377..561..818..1238..solved at 1324
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..4..solved at 13
      #|0..0..1..4..solved at 10
      #|0..0..1..2..4..6..8..solved at 16
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..2..4..7..19..36..62..103..160..solved at 176
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..3..solved at 7
      #|0..0..solved at 2
      #|0..0..1..2..5..9..17..solved at 28
      #|0..0..1..2..5..9..17..solved at 24
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..2..4..solved at 9
      #|0..0..1..2..4..solved at 9
      #|0..0..2..4..solved at 8
      #|0..0..1..2..solved at 6
      #|0..0..2..4..8..solved at 13
      #|0..0..1..2..5..solved at 13
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..0..1..4..9..20..41..91..233..513..1026..2105..3950..7339..13641..24453..solved at 36589
      #|0..0..2..4..6..8..solved at 14
      #|0..0..1..2..solved at 6
      #|0..0..3..6..11..23..solved at 34
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..3..6..solved at 10
      #|0..0..2..4..solved at 8
      #|0..0..solved at 4
      #|0..0..0..solved at 5
      #|0..0..0..solved at 3
      #|0..0..0..solved at 5
      #|0..0..0..solved at 3
      #|0..0..1..2..solved at 6
      #|0..0..0..2..4..solved at 9
      #|0..0..0..2..5..8..solved at 14
      #|0..0..1..solved at 4
      #|0..0..2..4..solved at 11
      #|0..0..2..4..solved at 8
      #|0..0..1..2..5..11..21..34..solved at 51
      #|0..0..2..9..18..41..solved at 51
      #|0..0..solved at 2
      #|0..0..0..3..6..11..21..31..48..77..112..156..211..solved at 224
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..3..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..4..solved at 9
      #|0..0..2..4..8..solved at 20
      #|0..0..solved at 3
      #|0..0..1..2..5..solved at 13
      #|0..0..solved at 2
      #|0..0..2..4..12..solved at 19
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..2..9..19..38..72..118..181..281..393..566..solved at 613
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 3
      #|0..0..1..2..7..13..25..40..55..solved at 67
      #|0..0..3..11..solved at 17
      #|0..0..3..11..37..95..224..480..945..1999..3847..7001..12852..23137..solved at 27218
      #|0..0..3..11..37..101..251..578..solved at 724
      #|0..0..1..2..3..solved at 8
      #|0..0..solved at 2
      #|0..0..1..4..11..solved at 18
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..solved at 8
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..3..6..solved at 10
      #|0..0..3..10..32..71..165..342..648..1371..2697..5235..10393..19765..36596..73312..solved at 78775
      #|0..0..3..10..32..71..165..342..648..1371..2697..5235..10394..19766..36597..73313..solved at 78776
      #|0..0..2..4..6..16..32..solved at 42
      #|0..0..2..4..6..16..32..solved at 56
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..14..25..48..solved at 69
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..2..5..14..25..47..90..148..solved at 196
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..3..solved at 8
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..7..13..solved at 26
      #|0..0..2..9..26..53..108..206..347..570..963..solved at 1279
      #|0..0..3..12..30..62..130..254..475..910..1778..solved at 2235
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..2..9..23..41..82..139..254..421..755..solved at 793
      #|0..0..1..solved at 4
      #|0..0..1..5..11..solved at 16
      #|0..0..0..solved at 5
      #|0..0..1..5..10..23..58..116..208..437..solved at 458
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..6..solved at 11
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..6..solved at 11
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..6..solved at 11
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..6..solved at 11
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 6
      #|0..0..1..2..7..14..33..59..112..solved at 131
      #|0..0..1..2..7..14..33..solved at 48
      #|0..0..1..2..7..16..30..63..113..202..459..869..1617..solved at 2852
      #|0..0..1..2..7..18..40..solved at 54
      #|0..0..1..2..7..13..23..44..71..128..323..solved at 347
      #|0..0..1..2..7..18..34..93..197..423..870..1742..3230..solved at 3316
      #|0..0..0..0..2..4..6..14..29..50..140..280..576..1228..solved at 1310
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..4..8..22..solved at 28
      #|0..0..3..6..18..43..85..solved at 182
      #|0..0..4..8..22..solved at 28
      #|0..0..3..6..18..43..85..solved at 183
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..4..8..22..solved at 28
      #|0..0..3..6..18..solved at 48
      #|0..0..3..6..18..solved at 48
      #|0..0..2..4..14..solved at 31
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..5..10..29..solved at 35
      #|0..0..4..8..25..57..113..solved at 241
      #|0..0..4..8..25..61..123..265..548..1075..2115..4125..7742..14469..solved at 22647
      #|0..0..3..6..21..42..83..solved at 177
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..11..29..57..solved at 123
      #|0..0..solved at 2
      #|0..0..2..4..11..29..57..solved at 124
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..11..solved at 34
      #|0..0..solved at 2
      #|0..0..1..2..7..solved at 17
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..6..18..43..85..solved at 182
      #|0..0..solved at 2
      #|0..0..2..4..14..28..55..solved at 118
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..2..6..12..solved at 32
      #|0..0..1..solved at 5
      #|0..0..3..6..16..solved at 22
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..1..solved at 5
      #|0..0..0..1..2..3..solved at 15
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..3..6..solved at 14
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..3..6..solved at 12
      #|0..0..solved at 2
      #|0..0..0..1..3..9..35..74..solved at 95
      #|0..0..solved at 2
      #|0..0..3..6..11..23..39..56..86..121..164..229..310..398..solved at 422
      #|0..0..solved at 2
      #|0..0..3..6..11..23..39..56..81..107..140..192..248..308..466..632..822..1084..solved at 1250
      #|0..0..1..3..6..13..25..52..114..solved at 145
      #|0..0..0..2..4..8..16..26..39..solved at 56
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..3..solved at 7
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..1..2..3..solved at 11
      #|0..0..2..4..6..solved at 17
      #|0..0..0..0..0..2..5..8..12..16..20..39..58..solved at 74
      #|0..0..0..2..4..8..21..40..67..solved at 83
      #|0..0..1..3..13..24..35..66..100..134..192..259..326..602..884..1207..1798..2408..3137..4248..5384..6644..8402..10213..12222..solved at 14285
      #|0..0..1..4..7..18..solved at 25
      #|0..0..1..4..7..15..solved at 22
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..7..18..38..solved at 73
      #|0..0..1..5..13..29..58..100..180..288..468..solved at 673
      #|0..0..solved at 2
      #|0..0..1..5..15..28..solved at 39
      #|0..0..1..2..9..17..26..43..61..94..145..196..267..357..447..578..720..862..1164..1602..2158..2807..3632..4659..5945..solved at 6182
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..1..2..10..19..35..58..81..110..177..244..349..solved at 425
      #|0..0..solved at 2
      #|0..0..4..8..25..54..106..206..solved at 219
      #|0..0..4..8..25..54..108..216..solved at 229
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..4..8..25..54..108..216..solved at 229
      #|0..0..4..8..25..54..106..206..solved at 219
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 7
      #|0..0..1..solved at 6
      #|0..0..solved at 2
      #|0..0..2..solved at 8
      #|0..0..2..solved at 7
      #|0..0..solved at 2
      #|0..0..4..8..solved at 12
      #|0..0..4..8..solved at 22
      #|0..0..2..4..solved at 8
      #|0..0..3..6..solved at 10
      #|0..0..solved at 2
      #|0..0..4..8..solved at 12
      #|0..0..4..8..29..solved at 36
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..solved at 5
      #|0..0..0..solved at 3
      #|0..0..6..16..51..114..246..solved at 298
      #|0..0..6..16..51..114..246..solved at 298
      #|0..0..solved at 2
      #|0..0..7..14..56..133..287..563..1133..2084..3676..6411..10106..16198..27579..44675..70981..solved at 74473
      #|0..0..7..14..56..133..281..537..1065..1907..3299..5759..9029..14161..24318..39082..61433..solved at 63182
      #|0..0..solved at 3
      #|0..0..6..12..45..106..228..467..964..1845..solved at 2111
      #|0..0..solved at 2
      #|0..0..7..14..56..135..291..569..1144..2103..3722..6572..10440..16580..28075..solved at 29853
      #|0..0..7..14..56..131..277..531..1056..1892..3251..5636..8749..13793..23707..38190..60497..solved at 61633
      #|0..0..5..10..41..96..211..437..890..1733..solved at 2100
      #|0..0..solved at 2
      #|0..0..4..10..27..63..137..solved at 167
      #|0..0..4..10..27..63..137..solved at 167
      #|0..0..3..6..20..51..111..252..536..1074..solved at 1250
      #|0..0..3..6..20..51..111..252..536..1074..solved at 1332
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..5..10..19..solved at 24
      #|0..0..5..10..19..solved at 24
      #|0..0..3..6..11..solved at 16
      #|0..0..4..8..14..solved at 24
      #|0..0..solved at 2
      #|0..0..5..10..19..solved at 24
      #|0..0..5..10..19..solved at 24
      #|0..0..3..6..11..solved at 16
      #|0..0..4..8..14..solved at 24
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..5..10..19..solved at 24
      #|0..0..5..10..19..solved at 24
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..5..10..19..solved at 24
      #|0..0..5..10..19..solved at 24
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..6..11..solved at 16
      #|0..0..3..6..11..solved at 16
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..4..8..14..solved at 19
      #|0..0..4..8..14..solved at 19
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..2..5..8..11..14..17..20..28..36..44..solved at 61
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..4..10..20..solved at 26
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..4..9..19..32..50..85..144..250..458..878..1720..3515..solved at 3581
      #|0..0..1..4..9..19..32..50..85..144..250..458..882..solved at 926
      #|0..0..solved at 2
      #|0..0..2..4..14..26..48..83..133..solved at 144
      #|0..0..solved at 2
      #|0..0..2..4..14..26..48..83..132..217..358..solved at 374
      #|0..0..2..4..14..29..59..116..213..335..515..743..solved at 753
      #|0..0..solved at 2
      #|0..0..2..5..solved at 10
      #|0..0..solved at 2
      #|0..0..2..4..15..28..47..solved at 65
      #|0..0..0..2..4..6..solved at 26
      #|0..0..3..6..12..solved at 21
      #|0..0..3..6..12..solved at 21
      #|0..0..3..10..27..59..127..238..433..804..1474..2643..4755..8128..13459..solved at 14546
      #|0..0..3..8..solved at 12
      #|0..0..3..8..solved at 16
      #|0..0..2..6..solved at 10
      #|0..0..2..6..14..36..88..163..solved at 189
      #|0..0..0..0..7..14..21..40..60..80..144..211..278..479..689..899..1349..1819..2289..3418..4602..5826..8450..11164..13988..solved at 14463
      #|0..0..1..2..9..solved at 14
      #|0..0..2..solved at 6
      #|0..0..1..2..9..solved at 14
      #|0..0..2..solved at 6
      #|0..0..4..8..18..40..150..370..753..solved at 929
      #|0..0..5..11..solved at 17
      #|0..0..4..8..18..40..143..362..744..solved at 872
      #|0..0..5..11..solved at 17
      #|0..0..4..8..18..40..143..362..744..solved at 929
      #|0..0..5..11..solved at 17
      #|0..0..4..8..18..40..134..344..713..solved at 841
      #|0..0..5..11..solved at 17
      #|0..0..4..8..18..40..143..362..744..solved at 929
      #|0..0..5..11..solved at 17
      #|0..0..4..8..18..40..134..344..713..solved at 841
      #|0..0..5..11..solved at 17
      #|0..0..4..8..18..40..134..344..713..solved at 907
      #|0..0..5..11..solved at 17
      #|0..0..4..8..18..40..123..316..660..solved at 788
      #|0..0..5..11..solved at 17
      #|0..0..4..8..18..40..143..362..744..solved at 935
      #|0..0..5..11..solved at 17
      #|0..0..4..8..18..40..134..344..713..solved at 844
      #|0..0..5..11..solved at 17
      #|0..0..4..8..18..40..134..344..713..solved at 913
      #|0..0..5..11..solved at 17
      #|0..0..4..8..18..40..123..316..660..solved at 791
      #|0..0..5..11..solved at 17
      #|0..0..4..8..18..40..134..344..713..solved at 913
      #|0..0..5..11..solved at 17
      #|0..0..4..8..18..40..123..316..660..solved at 791
      #|0..0..5..11..solved at 17
      #|0..0..4..8..18..40..123..316..660..solved at 869
      #|0..0..5..11..solved at 17
      #|0..0..4..8..18..40..110..278..585..solved at 716
      #|0..0..5..11..solved at 17
      #|0..0..5..10..solved at 18
      #|0..0..5..10..solved at 18
      #|0..0..5..10..solved at 18
      #|0..0..5..10..solved at 18
      #|0..0..5..10..solved at 18
      #|0..0..5..10..solved at 18
      #|0..0..5..10..solved at 18
      #|0..0..5..10..solved at 18
      #|0..0..5..10..solved at 18
      #|0..0..5..10..solved at 18
      #|0..0..5..10..solved at 18
      #|0..0..5..10..solved at 18
      #|0..0..5..10..solved at 18
      #|0..0..5..10..solved at 18
      #|0..0..5..10..solved at 18
      #|0..0..5..10..solved at 18
      #|0..0..2..4..12..solved at 17
      #|0..0..2..4..12..solved at 17
      #|0..0..3..7..19..solved at 39
      #|0..0..2..4..12..solved at 27
      #|0..0..2..4..12..solved at 20
      #|0..0..3..7..19..solved at 46
      #|0..0..3..7..19..solved at 46
      #|0..0..3..7..19..solved at 39
      #|0..0..4..10..26..solved at 35
      #|0..0..2..4..12..solved at 17
      #|0..0..2..4..12..solved at 17
      #|0..0..3..7..19..solved at 39
      #|0..0..2..4..12..solved at 23
      #|0..0..2..4..12..solved at 18
      #|0..0..3..7..19..solved at 44
      #|0..0..3..7..19..solved at 44
      #|0..0..3..7..19..solved at 39
      #|0..0..4..10..26..solved at 35
      #|0..0..2..4..12..solved at 17
      #|0..0..2..4..12..solved at 17
      #|0..0..3..7..19..solved at 39
      #|0..0..2..4..12..solved at 27
      #|0..0..2..4..12..solved at 20
      #|0..0..3..7..19..solved at 46
      #|0..0..3..7..19..solved at 46
      #|0..0..3..7..19..solved at 39
      #|0..0..4..10..26..solved at 35
      #|0..0..2..4..12..solved at 17
      #|0..0..2..4..12..solved at 17
      #|0..0..3..7..19..solved at 39
      #|0..0..2..4..12..solved at 23
      #|0..0..2..4..12..solved at 18
      #|0..0..3..7..19..solved at 44
      #|0..0..3..7..19..solved at 44
      #|0..0..3..7..19..solved at 39
      #|0..0..4..10..26..solved at 35
      #|0..0..solved at 2
      #|0..0..1..2..11..23..solved at 32
      #|0..0..solved at 2
      #|0..0..2..5..20..48..107..solved at 122
      #|0..0..2..5..20..48..106..solved at 120
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..10..19..32..53..94..167..solved at 227
      #|Warning: inventing type variables
      #|0..0..2..4..10..20..38..solved at 57
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..4..8..15..25..52..110..178..solved at 278
      #|0..0..1..2..8..16..33..67..120..solved at 137
      #|0..0..1..6..13..29..51..78..143..solved at 166
      #|Warning: inventing type variables
      #|0..0..0..2..4..8..22..43..73..142..237..376..632..979..1471..solved at 1751
      #|0..0..1..2..5..9..15..22..29..36..solved at 45
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..2..5..9..15..23..solved at 37
      #|0..0..0..1..2..3..solved at 8
      #|0..0..1..solved at 4
      #|0..0..0..1..2..3..solved at 8
      #|0..0..1..2..5..solved at 13
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..5..9..15..29..44..68..108..150..213..348..523..solved at 570
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..0..1..2..3..solved at 8
      #|0..0..1..2..5..9..15..30..47..76..solved at 121
      #|0..0..1..solved at 4
      #|0..0..1..2..5..9..15..23..32..42..65..88..120..160..solved at 204
      #|0..0..1..2..4..9..15..solved at 21
      #|0..0..1..2..6..11..18..solved at 24
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..0..1..2..3..solved at 10
      #|0..0..solved at 2
      #|0..0..0..0..0..1..3..5..7..9..11..15..19..23..solved at 34
      #|0..0..1..2..5..9..15..28..solved at 48
      #|0..0..1..3..solved at 8
      #|0..0..0..1..2..3..9..17..28..54..solved at 85
      #|0..0..1..2..5..9..15..25..36..50..73..96..127..solved at 164
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..0..1..3..5..9..solved at 17
      #|0..0..1..2..5..9..15..solved at 28
      #|0..0..0..0..0..1..2..3..7..solved at 15
      #|0..0..1..2..5..9..15..solved at 28
      #|0..0..1..3..solved at 7
      #|0..0..1..2..5..12..22..38..58..82..120..solved at 165
      #|0..0..0..solved at 3
      #|0..0..1..7..18..solved at 25
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..0..1..2..3..5..7..9..33..60..92..132..187..243..339..444..557..692..880..1076..1383..1735..solved at 1974
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 6
      #|0..0..1..2..5..13..25..42..68..100..151..228..327..481..731..1042..1522..2111..solved at 2813
      #|0..0..1..2..4..9..15..solved at 21
      #|0..0..1..2..5..9..15..23..32..42..63..88..129..181..239..320..422..565..752..992..1271..1654..2104..2683..3373..4228..solved at 5161
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..3..solved at 7
      #|0..0..0..0..3..8..15..29..43..60..85..110..139..solved at 150
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..0..0..1..2..3..8..15..22..32..44..60..94..128..169..233..297..365..474..589..712..893..1078..1290..1624..1975..2547..3364..4258..5273..6994..8906..11053..14171..17709..21656..27502..33878..solved at 38215
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..solved at 13
      #|0..0..1..2..5..12..solved at 28
      #|0..0..4..8..20..solved at 42
      #|0..0..3..6..15..38..84..150..239..359..534..802..solved at 889
      #|0..0..3..6..15..38..84..150..240..360..533..800..solved at 887
      #|0..0..solved at 2
      #|0..0..0..0..0..0..1..3..5..8..11..14..20..26..32..235..593..1371..2952..6816..16079..39492..solved at 39691
      #|0..0..3..6..solved at 10
      #|0..0..2..4..solved at 8
      #|0..0..2..4..solved at 8
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..5..13..25..42..68..100..178..287..461..solved at 618
      #|0..0..1..2..5..13..25..42..68..100..181..292..478..solved at 640
      #|0..0..0..2..4..6..11..16..21..58..99..144..232..355..510..743..1032..1352..1775..2318..3004..solved at 3519
      #|0..0..0..2..4..6..11..16..21..58..99..144..232..355..510..743..1032..1352..1772..2309..2980..3910..5103..solved at 6030
      #|0..0..solved at 2
      #|0..0..3..solved at 6
      #|0..0..solved at 2
      #|0..0..3..solved at 6
      #|0..0..solved at 2
      #|0..0..3..10..solved at 22
      #|0..0..3..10..solved at 21
      #|0..0..3..10..solved at 14
      #|0..0..solved at 2
      #|0..0..3..10..solved at 24
      #|0..0..3..10..solved at 23
      #|0..0..3..10..solved at 14
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..2..8..14..solved at 27
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 7
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..1..2..5..solved at 13
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..7..13..19..32..solved at 47
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 7
      #|0..0..1..2..solved at 6
      #|0..0..1..6..12..21..solved at 27
      #|0..0..1..2..solved at 7
      #|0..0..1..2..solved at 6
      #|0..0..1..4..9..21..60..121..287..579..1152..2198..4380..8116..15563..solved at 15679
      #|0..0..1..2..6..11..19..34..49..68..96..124..161..solved at 184
      #|0..0..1..solved at 4
      #|0..0..1..2..5..12..22..38..59..87..133..204..solved at 260
      #|0..0..1..2..6..11..19..34..49..68..93..118..149..208..267..350..solved at 374
      #|0..0..1..2..4..9..15..21..27..33..39..51..63..87..121..155..solved at 168
      #|0..0..1..2..solved at 6
      #|0..0..1..2..5..9..15..28..42..solved at 61
      #|0..0..1..2..solved at 8
      #|0..0..1..2..5..10..19..solved at 38
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..1..2..5..solved at 13
      #|0..0..0..0..1..2..3..6..9..12..17..26..35..46..solved at 59
      #|0..0..solved at 2
      #|0..0..1..2..5..9..15..solved at 28
      #|0..0..1..2..5..9..15..solved at 28
      #|0..0..0..0..1..solved at 6
      #|0..0..0..1..3..7..solved at 14
      #|0..0..1..3..7..solved at 19
      #|0..0..1..3..7..solved at 19
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..0..0..1..2..3..4..5..6..10..14..18..31..44..57..solved at 109
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..solved at 11
      #|0..0..2..4..solved at 9
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..0..1..3..9..16..27..50..98..173..311..solved at 325
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..2..6..11..19..28..37..46..65..84..113..170..227..312..421..530..663..872..1081..1366..1826..2286..2918..solved at 4922
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..2..3..solved at 8
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..0..2..solved at 7
      #|0..0..0..2..solved at 6
      #|0..0..1..2..5..solved at 13
      #|0..0..1..2..5..solved at 13
      #|0..0..0..0..0..1..4..7..solved at 14
      #|0..0..1..2..5..solved at 13
      #|0..0..1..2..5..solved at 13
      #|0..0..1..3..7..15..27..60..110..188..solved at 301
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..0..solved at 5
      #|0..0..solved at 2
      #|0..0..1..2..6..11..19..solved at 33
      #|0..0..0..solved at 5
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..0..0..0..solved at 5
      #|0..0..0..0..solved at 4
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..0..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..0..0..0..solved at 7
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..0..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..0..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..6..15..solved at 20
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..0..2..solved at 10
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..1..3..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..1..2..5..solved at 13
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..0..1..2..3..8..solved at 16
      #|0..0..1..2..5..solved at 13
      #|0..0..2..7..14..solved at 22
      #|0..0..1..solved at 5
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 10
      #|0..0..1..3..solved at 8
      #|0..0..1..3..solved at 7
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..2..5..9..15..22..40..85..157..solved at 396
      #|0..0..1..2..5..9..15..22..36..60..96..164..293..480..799..1402..2301..6261..solved at 13795
      #|0..0..1..2..5..9..15..22..36..60..98..168..301..492..815..1422..2325..6289..solved at 12822
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..0..3..6..13..38..85..196..solved at 540
      #|0..0..1..2..solved at 8
      #|0..0..0..0..3..7..13..solved at 40
      #|0..0..1..2..solved at 7
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 10
      #|0..0..1..2..solved at 8
      #|0..0..1..2..solved at 6
      #|0..0..0..3..6..9..23..43..101..180..281..464..837..1354..2275..solved at 2537
      #|0..0..0..2..4..solved at 11
      #|0..0..0..2..4..solved at 9
      #|0..0..1..2..5..19..37..66..104..148..238..375..601..solved at 816
      #|0..0..1..2..5..19..37..66..104..148..241..392..673..solved at 906
      #|0..0..1..2..5..19..37..66..104..148..241..392..673..solved at 897
      #|0..0..0..2..solved at 7
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..2..solved at 6
      #|0..0..0..solved at 3
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..2..solved at 8
      #|0..0..2..9..16..solved at 29
      #|0..0..2..solved at 7
      #|0..0..2..9..16..solved at 44
      #|0..0..2..solved at 9
      #|0..0..2..solved at 5
      #|0..0..0..9..22..43..156..385..724..solved at 2097
      #|0..0..1..3..15..28..155..515..solved at 553
      #|0..0..1..4..solved at 13
      #|0..0..1..3..solved at 10
      #|0..0..1..4..18..33..170..solved at 264
      #|0..0..1..4..solved at 13
      #|0..0..1..5..solved at 14
      #|0..0..1..4..solved at 13
      #|0..0..1..5..solved at 18
      #|0..0..1..3..solved at 12
      #|0..0..1..4..solved at 13
      #|0..0..1..3..solved at 10
      #|0..0..1..4..solved at 15
      #|0..0..1..4..18..33..170..solved at 264
      #|0..0..1..5..solved at 14
      #|0..0..1..4..solved at 15
      #|0..0..1..5..21..38..185..solved at 265
      #|0..0..0..10..25..48..143..304..539..solved at 1405
      #|0..0..1..4..solved at 12
      #|0..0..1..5..solved at 14
      #|0..0..1..4..solved at 12
      #|0..0..1..5..solved at 17
      #|0..0..1..5..solved at 14
      #|0..0..1..6..solved at 15
      #|0..0..1..5..solved at 14
      #|0..0..1..6..solved at 19
      #|0..0..1..4..solved at 12
      #|0..0..1..5..solved at 14
      #|0..0..1..4..solved at 15
      #|0..0..1..5..solved at 20
      #|0..0..1..5..solved at 17
      #|0..0..1..6..solved at 15
      #|0..0..1..5..solved at 20
      #|0..0..1..6..24..43..176..426..solved at 471
      #|0..0..0..10..25..48..143..304..539..solved at 1413
      #|0..0..1..4..solved at 11
      #|0..0..1..5..solved at 14
      #|0..0..1..4..solved at 11
      #|0..0..1..5..solved at 16
      #|0..0..1..5..solved at 14
      #|0..0..1..6..solved at 15
      #|0..0..1..5..solved at 14
      #|0..0..1..6..solved at 19
      #|0..0..1..4..solved at 11
      #|0..0..1..5..solved at 14
      #|0..0..1..4..solved at 15
      #|0..0..1..5..solved at 20
      #|0..0..1..5..solved at 16
      #|0..0..1..6..solved at 15
      #|0..0..1..5..solved at 20
      #|0..0..1..6..24..43..172..422..solved at 475
      #|0..0..0..11..28..53..130..219..334..solved at 688
      #|0..0..1..5..solved at 13
      #|0..0..1..6..solved at 15
      #|0..0..1..5..solved at 13
      #|0..0..1..6..solved at 18
      #|0..0..1..6..solved at 15
      #|0..0..1..7..solved at 16
      #|0..0..1..6..solved at 15
      #|0..0..1..7..solved at 20
      #|0..0..1..5..solved at 13
      #|0..0..1..6..solved at 15
      #|0..0..1..5..solved at 20
      #|0..0..1..6..solved at 25
      #|0..0..1..6..solved at 18
      #|0..0..1..7..solved at 16
      #|0..0..1..6..solved at 25
      #|0..0..1..7..27..48..163..303..solved at 342
      #|0..0..0..1..18..39..95..277..solved at 463
      #|0..0..1..3..17..32..186..631..1360..solved at 1552
      #|0..0..1..3..17..32..186..631..1360..solved at 1512
      #|0..0..1..3..solved at 18
      #|0..0..1..3..solved at 18
      #|0..0..1..4..solved at 12
      #|0..0..1..4..solved at 12
      #|0..0..1..4..solved at 21
      #|0..0..1..4..solved at 21
      #|0..0..1..4..solved at 11
      #|0..0..1..4..solved at 11
      #|0..0..1..4..solved at 21
      #|0..0..1..4..solved at 21
      #|0..0..1..5..solved at 13
      #|0..0..1..5..solved at 13
      #|0..0..1..5..solved at 24
      #|0..0..1..5..solved at 24
      #|0..0..1..3..solved at 18
      #|0..0..1..3..solved at 18
      #|0..0..1..3..solved at 18
      #|0..0..1..3..solved at 18
      #|0..0..1..4..solved at 12
      #|0..0..1..4..solved at 12
      #|0..0..1..4..solved at 21
      #|0..0..1..4..solved at 21
      #|0..0..1..4..solved at 11
      #|0..0..1..4..solved at 11
      #|0..0..1..4..solved at 21
      #|0..0..1..4..solved at 21
      #|0..0..1..5..solved at 13
      #|0..0..1..5..solved at 13
      #|0..0..1..5..solved at 24
      #|0..0..1..5..solved at 24
      #|0..0..1..4..solved at 12
      #|0..0..1..4..solved at 12
      #|0..0..1..4..solved at 12
      #|0..0..1..4..solved at 12
      #|0..0..1..5..solved at 13
      #|0..0..1..5..solved at 13
      #|0..0..1..5..solved at 17
      #|0..0..1..5..solved at 17
      #|0..0..1..5..solved at 12
      #|0..0..1..5..solved at 12
      #|0..0..1..5..solved at 17
      #|0..0..1..5..solved at 17
      #|0..0..1..6..solved at 14
      #|0..0..1..6..solved at 14
      #|0..0..1..6..solved at 22
      #|0..0..1..6..solved at 22
      #|0..0..1..4..solved at 21
      #|0..0..1..4..solved at 21
      #|0..0..1..4..solved at 21
      #|0..0..1..4..solved at 21
      #|0..0..1..5..solved at 13
      #|0..0..1..5..solved at 13
      #|0..0..1..5..solved at 24
      #|0..0..1..5..solved at 24
      #|0..0..1..5..solved at 12
      #|0..0..1..5..solved at 12
      #|0..0..1..5..solved at 24
      #|0..0..1..5..solved at 24
      #|0..0..1..6..solved at 14
      #|0..0..1..6..solved at 14
      #|0..0..1..6..solved at 27
      #|0..0..1..6..solved at 27
      #|0..0..1..4..solved at 11
      #|0..0..1..4..solved at 11
      #|0..0..1..4..solved at 11
      #|0..0..1..4..solved at 11
      #|0..0..1..5..solved at 13
      #|0..0..1..5..solved at 13
      #|0..0..1..5..solved at 16
      #|0..0..1..5..solved at 16
      #|0..0..1..5..solved at 12
      #|0..0..1..5..solved at 12
      #|0..0..1..5..solved at 16
      #|0..0..1..5..solved at 16
      #|0..0..1..6..solved at 14
      #|0..0..1..6..solved at 14
      #|0..0..1..6..solved at 21
      #|0..0..1..6..solved at 21
      #|0..0..1..4..solved at 21
      #|0..0..1..4..solved at 21
      #|0..0..1..4..solved at 21
      #|0..0..1..4..solved at 21
      #|0..0..1..5..solved at 13
      #|0..0..1..5..solved at 13
      #|0..0..1..5..solved at 24
      #|0..0..1..5..solved at 24
      #|0..0..1..5..solved at 12
      #|0..0..1..5..solved at 12
      #|0..0..1..5..solved at 24
      #|0..0..1..5..solved at 24
      #|0..0..1..6..solved at 14
      #|0..0..1..6..solved at 14
      #|0..0..1..6..solved at 27
      #|0..0..1..6..solved at 27
      #|0..0..1..5..solved at 13
      #|0..0..1..5..solved at 13
      #|0..0..1..5..solved at 13
      #|0..0..1..5..solved at 13
      #|0..0..1..6..solved at 14
      #|0..0..1..6..solved at 14
      #|0..0..1..6..solved at 18
      #|0..0..1..6..solved at 18
      #|0..0..1..6..solved at 13
      #|0..0..1..6..solved at 13
      #|0..0..1..6..solved at 18
      #|0..0..1..6..solved at 18
      #|0..0..1..7..solved at 15
      #|0..0..1..7..solved at 15
      #|0..0..1..7..solved at 23
      #|0..0..1..7..solved at 23
      #|0..0..1..5..solved at 24
      #|0..0..1..5..solved at 24
      #|0..0..1..5..solved at 24
      #|0..0..1..5..solved at 24
      #|0..0..1..6..solved at 14
      #|0..0..1..6..solved at 14
      #|0..0..1..6..solved at 27
      #|0..0..1..6..solved at 27
      #|0..0..1..6..solved at 13
      #|0..0..1..6..solved at 13
      #|0..0..1..6..solved at 27
      #|0..0..1..6..solved at 27
      #|0..0..1..7..solved at 15
      #|0..0..1..7..solved at 15
      #|0..0..1..7..solved at 30
      #|0..0..1..7..solved at 30
      #|0..0..1..4..solved at 13
      #|0..0..1..4..solved at 13
      #|0..0..1..4..solved at 13
      #|0..0..1..4..solved at 13
      #|0..0..1..5..solved at 13
      #|0..0..1..5..solved at 13
      #|0..0..1..5..solved at 18
      #|0..0..1..5..solved at 18
      #|0..0..1..5..solved at 12
      #|0..0..1..5..solved at 12
      #|0..0..1..5..solved at 18
      #|0..0..1..5..solved at 18
      #|0..0..1..6..solved at 14
      #|0..0..1..6..solved at 14
      #|0..0..1..6..solved at 23
      #|0..0..1..6..solved at 23
      #|0..0..1..4..solved at 13
      #|0..0..1..4..solved at 13
      #|0..0..1..4..20..37..217..solved at 270
      #|0..0..1..4..20..37..217..solved at 270
      #|0..0..1..5..solved at 13
      #|0..0..1..5..solved at 13
      #|0..0..1..5..23..42..212..solved at 367
      #|0..0..1..5..23..42..212..solved at 367
      #|0..0..1..5..solved at 12
      #|0..0..1..5..solved at 12
      #|0..0..1..5..23..42..210..solved at 365
      #|0..0..1..5..23..42..210..solved at 365
      #|0..0..1..6..solved at 14
      #|0..0..1..6..solved at 14
      #|0..0..1..6..26..47..205..solved at 322
      #|0..0..1..6..26..47..205..solved at 322
      #|0..0..1..5..solved at 13
      #|0..0..1..5..solved at 13
      #|0..0..1..5..solved at 13
      #|0..0..1..5..solved at 13
      #|0..0..1..6..solved at 14
      #|0..0..1..6..solved at 14
      #|0..0..1..6..solved at 18
      #|0..0..1..6..solved at 18
      #|0..0..1..6..solved at 13
      #|0..0..1..6..solved at 13
      #|0..0..1..6..solved at 18
      #|0..0..1..6..solved at 18
      #|0..0..1..7..solved at 15
      #|0..0..1..7..solved at 15
      #|0..0..1..7..solved at 23
      #|0..0..1..7..solved at 23
      #|0..0..1..5..solved at 18
      #|0..0..1..5..solved at 18
      #|0..0..1..5..23..42..212..solved at 298
      #|0..0..1..5..23..42..212..solved at 298
      #|0..0..1..6..solved at 14
      #|0..0..1..6..solved at 14
      #|0..0..1..6..26..47..207..550..1387..solved at 1552
      #|0..0..1..6..26..47..207..550..1370..solved at 1601
      #|0..0..1..6..solved at 13
      #|0..0..1..6..solved at 13
      #|0..0..1..6..26..47..205..548..1385..solved at 1495
      #|0..0..1..6..26..47..205..548..1368..solved at 1547
      #|0..0..1..7..solved at 15
      #|0..0..1..7..solved at 15
      #|0..0..1..7..29..52..200..457..1005..solved at 1237
      #|0..0..1..7..29..52..200..457..982..solved at 1344
      #|0..0..1..5..solved at 12
      #|0..0..1..5..solved at 12
      #|0..0..1..5..solved at 12
      #|0..0..1..5..solved at 12
      #|0..0..1..6..solved at 14
      #|0..0..1..6..solved at 14
      #|0..0..1..6..solved at 17
      #|0..0..1..6..solved at 17
      #|0..0..1..6..solved at 13
      #|0..0..1..6..solved at 13
      #|0..0..1..6..solved at 17
      #|0..0..1..6..solved at 17
      #|0..0..1..7..solved at 15
      #|0..0..1..7..solved at 15
      #|0..0..1..7..solved at 22
      #|0..0..1..7..solved at 22
      #|0..0..1..5..solved at 18
      #|0..0..1..5..solved at 18
      #|0..0..1..5..23..42..210..solved at 296
      #|0..0..1..5..23..42..210..solved at 296
      #|0..0..1..6..solved at 14
      #|0..0..1..6..solved at 14
      #|0..0..1..6..26..47..205..548..1368..solved at 1490
      #|0..0..1..6..26..47..205..548..1385..solved at 1670
      #|0..0..1..6..solved at 13
      #|0..0..1..6..solved at 13
      #|0..0..1..6..26..47..203..546..1366..solved at 1467
      #|0..0..1..6..26..47..203..546..1383..solved at 1635
      #|0..0..1..7..solved at 15
      #|0..0..1..7..solved at 15
      #|0..0..1..7..29..52..198..455..980..solved at 1148
      #|0..0..1..7..29..52..198..455..1003..solved at 1456
      #|0..0..1..6..solved at 14
      #|0..0..1..6..solved at 14
      #|0..0..1..6..solved at 14
      #|0..0..1..6..solved at 14
      #|0..0..1..7..solved at 15
      #|0..0..1..7..solved at 15
      #|0..0..1..7..solved at 19
      #|0..0..1..7..solved at 19
      #|0..0..1..7..solved at 14
      #|0..0..1..7..solved at 14
      #|0..0..1..7..solved at 19
      #|0..0..1..7..solved at 19
      #|0..0..1..8..solved at 16
      #|0..0..1..8..solved at 16
      #|0..0..1..8..solved at 24
      #|0..0..1..8..solved at 24
      #|0..0..1..6..solved at 23
      #|0..0..1..6..solved at 23
      #|0..0..1..6..26..47..205..solved at 322
      #|0..0..1..6..26..47..205..solved at 322
      #|0..0..1..7..solved at 15
      #|0..0..1..7..solved at 15
      #|0..0..1..7..29..52..200..457..1005..solved at 1176
      #|0..0..1..7..29..52..200..457..1005..solved at 1319
      #|0..0..1..7..solved at 14
      #|0..0..1..7..solved at 14
      #|0..0..1..7..29..52..198..455..1003..solved at 1106
      #|0..0..1..7..29..52..198..455..1003..solved at 1268
      #|0..0..1..8..solved at 16
      #|0..0..1..8..solved at 16
      #|0..0..1..8..32..57..193..360..601..solved at 848
      #|0..0..1..8..32..57..193..360..601..solved at 1107
      #|0..0..0..0..solved at 25
      #|0..0..0..0..solved at 16
      #|0..0..0..0..solved at 23
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..2..3..5..9..solved at 18
      #|0..0..1..2..3..5..9..solved at 17
      #|0..0..2..4..9..15..solved at 25
      #|0..0..2..4..9..14..solved at 22
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..2..4..solved at 9
      #|0..0..2..10..24..solved at 29
      #|0..0..2..10..22..solved at 27
      #|0..0..4..15..31..solved at 38
      #|0..0..solved at 3
      #|0..0..4..18..43..71..solved at 80
      #|Warning: inventing type variables
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..0..1..2..3..4..5..6..10..14..18..34..50..73..103..140..solved at 184
      #|Warning: inventing type variables
      #|0..0..0..2..4..solved at 9
      #|0..0..1..2..5..9..18..28..41..56..75..96..147..solved at 200
      #|0..0..1..2..5..9..22..37..63..96..149..212..307..415..606..821..1211..1654..2338..3131..4216..solved at 5211
      #|0..0..0..solved at 3
      #|0..0..0..0..2..4..6..10..14..18..28..40..54..92..145..220..340..498..710..1038..1477..2067..3174..4809..7105..solved at 7940
      #|0..0..1..3..7..15..26..56..96..158..312..555..939..1625..2723..4404..7487..12300..19950..solved at 22248
      #|0..0..1..2..5..9..15..22..29..55..91..146..239..336..457..617..781..978..1399..1822..2477..3473..4521..6002..7920..10215..13177..20774..29957..44857..70387..105288..162273..251151..386153..solved at 497526
      #|0..0..1..2..solved at 6
      #|0..0..1..2..3..solved at 8
      #|0..0..1..2..solved at 6
      #|0..0..1..2..6..11..19..28..37..46..69..92..129..201..277..375..solved at 495
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 8
      #|0..0..1..solved at 4
      #|0..0..2..solved at 5
      #|0..0..2..8..solved at 19
      #|0..0..2..solved at 6
      #|0..0..2..solved at 6
      #|0..0..3..solved at 6
      #|0..0..3..10..solved at 24
      #|0..0..2..solved at 9
      #|0..0..2..solved at 5
      #|0..0..3..solved at 6
      #|0..0..3..solved at 6
      #|0..0..3..solved at 7
      #|0..0..3..solved at 7
      #|0..0..4..solved at 7
      #|0..0..4..solved at 7
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..2..solved at 5
      #|0..0..2..8..solved at 21
      #|0..0..2..solved at 6
      #|0..0..2..solved at 6
      #|0..0..3..solved at 6
      #|0..0..3..10..solved at 26
      #|0..0..2..solved at 7
      #|0..0..2..solved at 5
      #|0..0..3..solved at 6
      #|0..0..3..solved at 6
      #|0..0..3..solved at 7
      #|0..0..3..solved at 7
      #|0..0..4..solved at 7
      #|0..0..4..solved at 7
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..3..10..22..solved at 28
      #|0..0..1..3..9..solved at 18
      #|0..0..1..3..10..22..solved at 28
      #|0..0..1..3..9..solved at 18
      #|0..0..0..solved at 3
      #|0..0..0..1..2..3..8..solved at 16
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..0..1..2..3..8..solved at 16
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..3..solved at 7
      #|0..0..1..2..solved at 6
      #|0..0..1..3..solved at 7
      #|0..0..2..solved at 5
      #|0..0..1..2..6..11..18..solved at 26
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..1..2..6..11..18..solved at 26
      #|0..0..2..solved at 5
      #|0..0..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..2..4..solved at 11
      #|0..0..1..2..solved at 6
      #|0..0..2..5..solved at 12
      #|0..0..1..3..solved at 7
      #|0..0..2..4..solved at 11
      #|0..0..1..2..solved at 6
      #|0..0..2..5..solved at 12
      #|0..0..1..3..solved at 7
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..2..solved at 5
      #|0..0..2..4..solved at 11
      #|0..0..2..solved at 7
      #|0..0..2..solved at 6
      #|0..0..3..solved at 6
      #|0..0..3..7..solved at 14
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..3..7..solved at 12
      #|0..0..3..6..solved at 10
      #|0..0..3..solved at 8
      #|0..0..3..solved at 7
      #|0..0..4..10..solved at 15
      #|0..0..4..9..solved at 13
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..2..solved at 5
      #|0..0..2..4..solved at 11
      #|0..0..2..solved at 7
      #|0..0..2..solved at 6
      #|0..0..3..solved at 6
      #|0..0..3..7..solved at 14
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..3..7..solved at 12
      #|0..0..3..6..solved at 10
      #|0..0..3..solved at 8
      #|0..0..3..solved at 7
      #|0..0..4..10..solved at 15
      #|0..0..4..9..solved at 13
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..2..6..11..17..24..solved at 32
      #|0..0..2..8..16..28..48..solved at 55
      #|Warning: inventing type variables
      #|0..0..1..2..3..solved at 8
      #|0..0..1..solved at 4
      #|0..0..1..2..3..solved at 8
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..0..1..2..3..4..5..6..solved at 13
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 7
      #|0..0..1..2..solved at 7
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..0..1..3..7..solved at 14
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 3
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..0..1..2..3..8..solved at 16
      #|0..0..0..1..2..3..8..solved at 16
      #|0..0..0..1..2..3..8..solved at 16
      #|0..0..0..2..solved at 6
      #|0..0..1..3..7..12..23..solved at 38
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..3..solved at 7
      #|0..0..1..2..5..10..19..30..49..72..113..174..solved at 213
      #|Warning: inventing type variables
      #|0..0..1..2..5..solved at 13
      #|0..0..1..2..5..solved at 11
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..1..2..3..9..17..35..62..101..146..216..292..403..539..solved at 690
      #|0..0..1..8..15..27..61..112..212..374..631..1016..1672..2572..solved at 2632
      #|0..0..0..0..solved at 4
      #|0..0..0..0..solved at 4
      #|0..0..1..2..6..11..19..33..48..65..98..131..178..268..360..516..solved at 698
      #|Warning: inventing type variables
      #|0..0..0..0..solved at 4
      #|0..0..0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..4..7..19..solved at 33
      #|0..0..1..2..3..10..solved at 17
      #|0..0..2..4..7..19..solved at 33
      #|0..0..1..2..3..10..solved at 16
      #|0..0..3..6..17..36..64..solved at 95
      #|0..0..2..4..13..27..47..solved at 60
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..2..11..27..56..102..183..274..437..655..987..1746..2662..solved at 2980
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..solved at 13
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..solved at 13
      #|0..0..solved at 2
      #|0..0..1..2..11..27..57..106..187..276..416..594..882..1624..2521..solved at 2830
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..0..0..solved at 4
      #|0..0..0..0..1..2..3..solved at 10
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..0..0..solved at 4
      #|0..0..0..0..1..4..9..18..28..39..58..77..solved at 90
      #|0..0..1..3..7..solved at 17
      #|0..0..1..3..7..13..20..solved at 35
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..0..0..solved at 5
      #|0..0..0..0..0..solved at 8
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..1..3..solved at 7
      #|0..0..1..2..5..solved at 11
      #|0..0..1..2..3..7..14..24..solved at 41
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..1..2..solved at 6
      #|0..0..0..2..5..8..solved at 14
      #|0..0..0..0..2..5..8..12..16..20..solved at 28
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..3..6..9..12..solved at 19
      #|0..0..1..3..5..solved at 10
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..3..5..solved at 10
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 6
      #|0..0..0..2..5..8..solved at 14
      #|0..0..0..0..2..5..8..12..16..20..solved at 28
      #|0..0..2..4..8..18..solved at 29
      #|0..0..2..4..6..12..20..44..102..184..301..484..680..893..1157..1421..solved at 1657
      #|0..0..2..4..6..12..20..44..102..184..301..483..673..876..1118..1360..solved at 1604
      #|0..0..2..4..6..12..20..44..102..184..301..483..673..876..1118..1360..solved at 1606
      #|0..0..2..4..6..12..20..44..102..184..301..484..680..893..1157..1421..solved at 1659
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..2..3..7..14..solved at 26
      #|0..0..1..2..3..7..14..solved at 23
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..4..8..15..31..62..114..188..297..solved at 359
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..2..3..7..14..solved at 26
      #|0..0..1..2..3..7..14..solved at 23
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..2..5..8..17..33..65..120..187..309..solved at 374
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..6..19..47..solved at 70
      #|0..0..2..solved at 5
      #|0..0..1..4..8..solved at 18
      #|0..0..0..0..3..11..23..solved at 40
      #|0..0..2..solved at 5
      #|0..0..2..8..16..32..60..102..170..251..364..539..777..1073..1572..2193..3540..5446..8771..solved at 14020
      #|0..0..2..4..10..18..30..54..80..118..196..310..498..779..1165..1692..2966..4706..7892..solved at 13080
      #|0..0..2..4..10..21..37..66..99..142..227..343..528..786..1121..1561..2846..4551..7699..solved at 13131
      #|0..0..1..2..5..9..15..25..36..50..83..141..247..393..614..906..1838..3167..5801..solved at 10237
      #|0..0..2..solved at 5
      #|0..0..2..solved at 7
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..2..solved at 5
      #|0..0..2..solved at 7
      #|0..0..solved at 2
      #|0..0..2..8..16..35..67..118..197..293..421..592..799..1054..1439..1905..2681..3641..4909..solved at 5707
      #|0..0..2..solved at 5
      #|0..0..2..solved at 7
      #|0..0..solved at 2
      #|0..0..2..4..10..21..37..70..107..160..257..371..532..776..1052..1428..2135..2933..4086..solved at 4882
      #|0..0..2..solved at 5
      #|0..0..2..solved at 7
      #|0..0..solved at 2
      #|0..0..2..4..10..24..44..82..126..184..288..404..562..783..1008..1297..2015..2778..3893..solved at 4689
      #|0..0..1..solved at 4
      #|0..0..1..solved at 6
      #|0..0..solved at 2
      #|0..0..1..2..5..12..22..41..63..92..144..202..281..393..507..657..1033..1434..2053..solved at 2878
      #|Warning: inventing type variables
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..2..7..12..solved at 18
      #|0..0..2..7..12..20..34..solved at 46
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..7..solved at 13
      #|0..0..2..5..11..solved at 17
      #|0..0..1..3..6..solved at 11
      #|0..0..1..3..solved at 7
      #|0..0..1..2..5..12..solved at 23
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..3..6..solved at 12
      #|0..0..1..solved at 5
      #|0..0..1..3..6..solved at 12
      #|0..0..1..solved at 5
      #|0..0..1..solved at 8
      #|0..0..1..solved at 6
      #|0..0..1..solved at 7
      #|0..0..1..3..7..solved at 12
      #|0..0..solved at 3
      #|0..0..1..solved at 5
      #|0..0..2..6..14..solved at 20
      #|0..0..1..3..7..solved at 12
      #|0..0..solved at 3
      #|0..0..1..solved at 5
      #|0..0..2..6..14..solved at 20
      #|0..0..7..21..55..125..246..589..solved at 980
      #|0..0..8..22..solved at 59
      #|0..0..5..14..40..83..solved at 149
      #|0..0..solved at 3
      #|0..0..8..24..62..136..266..637..solved at 1080
      #|0..0..9..25..solved at 66
      #|0..0..5..13..solved at 25
      #|0..0..5..14..37..78..solved at 139
      #|0..0..2..5..10..solved at 17
      #|0..0..2..5..10..solved at 17
      #|0..0..1..3..10..20..47..92..168..295..564..996..solved at 1100
      #|0..0..2..5..12..solved at 18
      #|0..0..1..2..3..7..12..17..46..95..165..341..solved at 530
      #|0..0..1..2..3..7..12..17..46..95..165..349..solved at 576
      #|0..0..solved at 2
      #|0..0..2..7..17..solved at 37
      #|0..0..0..0..1..2..3..solved at 9
      #|0..0..1..solved at 5
      #|0..0..2..10..22..solved at 47
      #|0..0..1..solved at 7
      #|0..0..2..10..22..solved at 47
      #|0..0..solved at 2
      #|0..0..2..5..12..solved at 18
      #|0..0..1..3..solved at 7
      #|0..0..1..2..5..10..17..30..44..62..85..110..139..186..240..310..400..502..618..778..953..1160..1410..1683..1984..2354..2793..3280..3898..4564..5290..6122..7111..8154..9412..10881..12438..14253..16302..18445..20920..solved at 23327
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..5..9..15..26..37..52..solved at 84
      #|0..0..2..solved at 6
      #|0..0..2..6..12..30..56..97..solved at 181
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..1..2..solved at 6
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..0..1..2..3..9..15..21..solved at 31
      #|0..0..1..4..solved at 8
      #|0..0..0..1..4..solved at 9
      #|0..0..1..4..12..36..75..185..357..692..solved at 1001
      #|0..0..1..2..3..7..13..21..32..45..59..86..117..154..208..274..346..439..546..solved at 603
      #|0..0..1..2..3..7..13..21..32..45..59..86..117..154..208..274..346..439..546..solved at 599
      #|0..0..1..3..solved at 7
      #|0..0..1..2..5..10..17..26..solved at 40
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..3..solved at 7
      #|0..0..2..solved at 6
      #|0..0..2..solved at 6
      #|0..0..2..8..16..33..61..99..solved at 117
      #|0..0..2..8..16..36..67..107..191..285..391..517..669..837..1115..1441..1803..2313..2907..3545..solved at 4006
      #|0..0..2..4..10..19..32..48..solved at 66
      #|0..0..2..4..10..22..38..56..98..140..224..317..452..613..944..1313..1980..2812..4002..5379..solved at 5798
      #|0..0..1..2..5..10..17..26..solved at 44
      #|0..0..1..2..5..13..23..34..69..104..146..192..245..308..421..544..678..892..1117..1363..solved at 1821
      #|0..0..1..3..solved at 7
      #|0..0..1..2..3..7..13..21..31..43..56..84..116..154..210..278..354..453..568..solved at 669
      #|0..0..1..2..3..7..13..21..31..43..56..84..116..154..210..278..354..453..568..solved at 665
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..2..solved at 5
      #|0..0..2..5..14..solved at 19
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..1..3..8..solved at 19
      #|0..0..3..7..20..46..91..215..418..840..solved at 1224
      #|0..0..2..10..29..72..solved at 90
      #|0..0..2..4..11..21..39..83..149..283..solved at 616
      #|0..0..solved at 3
      #|0..0..4..9..solved at 18
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..3..7..solved at 16
      #|0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..2..5..10..solved at 16
      #|0..0..1..solved at 4
      #|0..0..2..5..10..solved at 16
      #|0..0..1..solved at 4
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..2..5..solved at 10
      #|0..0..1..2..7..14..27..43..solved at 68
      #|0..0..2..solved at 5
      #|0..0..2..solved at 8
      #|0..0..3..solved at 6
      #|0..0..1..solved at 4
      #|0..0..2..solved at 5
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..0..2..4..6..13..20..27..74..148..314..795..1665..3413..7549..15713..solved at 21919
      #|0..0..1..4..solved at 8
      #|0..0..0..3..8..solved at 18
      #|0..0..2..5..10..28..solved at 34
      #|0..0..3..solved at 7
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..0..2..4..6..13..20..27..74..148..314..795..1665..3413..7549..15713..solved at 21919
      #|0..0..1..4..solved at 8
      #|0..0..0..3..8..solved at 18
      #|0..0..2..5..10..28..solved at 34
      #|0..0..3..solved at 7
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..3..6..solved at 10
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..7..21..36..solved at 43
      #|0..0..3..solved at 6
      #|0..0..1..solved at 4
      #|0..0..2..solved at 5
      #|0..0..1..solved at 5
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..1..2..4..solved at 11
      #|0..0..1..2..5..solved at 11
      #|0..0..1..2..5..13..27..56..122..solved at 187
      #|0..0..1..2..4..9..18..30..solved at 45
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..3..solved at 14
      #|0..0..1..2..5..10..21..37..66..103..169..255..407..solved at 531
      #|0..0..1..2..5..14..28..solved at 47
      #|0..0..1..2..6..12..24..39..60..86..126..167..solved at 231
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..2..solved at 7
      #|0..0..2..solved at 5
      #|0..0..1..2..6..12..24..42..68..101..156..220..316..439..600..818..1180..1650..2319..3403..4721..6695..9162..solved at 11234
      #|0..0..1..2..6..12..25..43..71..104..161..226..324..448..610..828..1190..1661..2330..3418..4738..6717..9187..solved at 11263
      #|0..0..solved at 3
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..3..solved at 7
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..solved at 7
      #|0..0..solved at 2
      #|0..0..3..6..solved at 11
      #|0..0..3..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..3..solved at 6
      #|Warning: inventing type variables
      #|0..0..1..3..5..11..26..solved at 33
      #|0..0..1..2..6..13..26..42..solved at 66
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..2..solved at 6
      #|0..0..1..2..7..13..26..41..solved at 55
      #|0..0..1..2..solved at 6
      #|0..0..1..2..3..7..13..19..solved at 27
      #|0..0..1..2..4..14..27..52..96..151..235..solved at 346
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..5..solved at 10
      #|0..0..2..5..solved at 9
      #|0..0..solved at 3
      #|0..0..2..5..solved at 10
      #|0..0..2..5..solved at 9
      #|0..0..0..solved at 3
      #|0..0..1..2..solved at 6
      #|0..0..1..3..solved at 7
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..2..3..4..5..14..23..32..57..82..107..136..165..194..259..324..389..458..527..596..721..846..971..1414..1857..2300..3007..3714..4421..5362..6303..7244..solved at 8623
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..4..solved at 8
      #|0..0..3..solved at 6
      #|0..0..3..solved at 7
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..3..solved at 6
      #|0..0..3..solved at 8
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..2..solved at 5
      #|0..0..1..2..3..12..21..30..47..64..81..104..127..150..181..212..243..solved at 305
      #|0..0..2..solved at 6
      #|0..0..1..2..7..15..25..solved at 32
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..0..2..4..solved at 9
      #|0..0..0..2..4..solved at 9
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..4..solved at 8
      #|0..0..6..solved at 10
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..4..solved at 8
      #|0..0..3..solved at 6
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..5..solved at 10
      #|0..0..4..solved at 8
      #|0..0..3..7..15..29..46..solved at 55
      #|0..0..2..solved at 5
      #|0..0..3..solved at 6
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..3..solved at 6
      #|0..0..3..solved at 8
      #|0..0..3..solved at 6
      #|0..0..2..solved at 7
      #|0..0..solved at 2
      #|0..0..3..solved at 6
      #|0..0..3..solved at 10
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..2..solved at 6
      #|0..0..4..solved at 7
      #|0..0..3..solved at 8
      #|0..0..solved at 2
      #|0..0..4..solved at 7
      #|0..0..4..solved at 11
      #|0..0..3..solved at 6
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..3..solved at 6
      #|0..0..3..solved at 8
      #|0..0..3..solved at 6
      #|0..0..2..solved at 7
      #|0..0..solved at 2
      #|0..0..3..solved at 6
      #|0..0..3..8..solved at 15
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..2..solved at 6
      #|0..0..4..solved at 7
      #|0..0..3..solved at 8
      #|0..0..solved at 2
      #|0..0..4..solved at 7
      #|0..0..4..solved at 11
      #|0..0..solved at 2
      #|0..0..3..solved at 7
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..4..solved at 9
      #|0..0..solved at 2
      #|0..0..2..5..solved at 9
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..5..11..18..25..35..45..59..solved at 78
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..3..9..solved at 25
      #|0..0..3..11..solved at 22
      #|0..0..3..9..solved at 18
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..0..0..2..solved at 7
      #|0..0..1..solved at 4
      #|0..0..0..0..3..solved at 8
      #|0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..2..solved at 6
      #|0..0..1..3..7..12..22..42..66..105..solved at 153
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..4..9..17..solved at 22
      #|0..0..2..5..11..solved at 17
      #|0..0..0..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..0..4..10..16..solved at 22
      #|0..0..solved at 2
      #|0..0..2..8..15..22..42..solved at 51
      #|0..0..0..3..7..11..24..37..58..103..148..199..290..381..472..647..822..1013..solved at 1152
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..2..5..solved at 10
      #|0..0..2..4..7..solved at 13
      #|0..0..1..solved at 5
      #|0..0..2..4..solved at 9
      #|0..0..2..4..solved at 9
      #|0..0..2..4..solved at 9
      #|0..0..1..2..solved at 6
      #|0..0..4..solved at 7
      #|0..0..solved at 2
      #|0..0..4..9..solved at 13
      #|0..0..3..solved at 7
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..11..19..29..solved at 38
      #|0..0..0..0..3..6..12..20..28..45..72..solved at 95
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..2..solved at 7
      #|0..0..2..4..10..28..solved at 44
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..2..6..solved at 10
      #|0..0..1..solved at 4
      #|0..0..2..solved at 5
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..4..9..solved at 14
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..2..4..solved at 8
      #|0..0..solved at 2
      #|0..0..3..solved at 7
      #|0..0..2..5..11..17..23..48..77..solved at 97
      #|0..0..2..6..17..52..solved at 63
      #|0..0..3..solved at 6
      #|0..0..5..12..25..67..137..solved at 184
      #|0..0..solved at 2
      #|0..0..3..solved at 7
      #|0..0..5..solved at 10
      #|0..0..3..7..16..48..105..solved at 144
      #|0..0..3..7..16..41..82..163..316..solved at 379
      #|0..0..5..solved at 10
      #|0..0..3..7..16..48..105..solved at 144
      #|0..0..3..7..16..41..82..163..316..solved at 379
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..5..solved at 10
      #|0..0..3..7..16..48..105..solved at 144
      #|0..0..3..7..16..41..82..163..316..solved at 379
      #|0..0..solved at 4
      #|0..0..6..13..solved at 21
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..5..10..solved at 17
      #|0..0..5..solved at 10
      #|0..0..3..7..16..48..105..solved at 144
      #|0..0..3..7..16..41..82..163..316..solved at 379
      #|0..0..4..9..21..51..101..189..338..545..827..1258..1831..2609..solved at 2812
      #|0..0..3..solved at 6
      #|0..0..solved at 3
      #|0..0..2..solved at 7
      #|0..0..2..4..solved at 11
      #|0..0..1..2..solved at 6
      #|0..0..2..5..solved at 12
      #|0..0..1..3..solved at 7
      #|0..0..1..3..12..25..60..113..solved at 185
      #|0..0..0..2..5..11..31..68..solved at 106
      #|0..0..1..2..8..15..26..39..54..74..112..153..206..290..387..solved at 438
      #|0..0..1..2..8..15..26..39..54..74..113..157..216..313..434..solved at 485
      #|0..0..1..2..8..15..26..39..54..74..112..153..206..290..387..solved at 438
      #|0..0..1..3..11..23..39..66..95..130..182..240..304..421..542..689..880..1079..1297..1611..1935..2309..2818..3335..3922..4671..5428..6250..7232..8284..9426..11096..12776..14697..16861..19111..21449..24849..28303..32377..37259..42237..47624..55400..63714..solved at 66560
      #|0..0..1..2..8..15..26..39..54..74..113..157..216..313..434..solved at 485
      #|0..0..1..3..11..23..39..66..95..130..182..240..304..421..542..689..880..1079..1297..1611..1935..2309..2818..3335..3922..4671..5428..6250..7233..8286..9430..11104..12788..14715..16888..19147..21497..24918..28393..32497..37424..42447..47894..55722..64089..solved at 66936
      #|0..0..1..2..5..9..26..48..78..122..184..252..348..452..solved at 506
      #|0..0..1..2..5..9..26..48..78..122..184..252..348..452..solved at 509
      #|0..0..1..2..3..7..24..47..79..126..184..254..344..446..solved at 504
      #|0..0..1..2..3..7..24..47..79..126..184..254..344..446..solved at 507
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..2..solved at 5
      #|0..0..2..solved at 6
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..1..solved at 6
      #|0..0..1..2..6..18..33..63..solved at 89
      #|0..0..1..solved at 4
      #|0..0..1..3..9..18..solved at 25
      #|0..0..0..solved at 3
      #|0..0..1..5..10..solved at 16
      #|0..0..1..2..3..5..8..11..14..17..20..23..26..29..32..35..38..solved at 51
      #|0..0..0..0..0..4..9..solved at 16
      #|0..0..0..0..5..11..17..27..38..49..solved at 68
      #|0..0..1..2..6..14..24..34..47..64..90..solved at 101
      #|0..0..1..2..6..14..24..34..47..63..86..115..150..203..279..solved at 293
      #|0..0..1..2..3..10..19..31..45..64..86..126..168..solved at 181
      #|0..0..1..2..6..10..solved at 17
      #|0..0..0..solved at 3
      #|0..0..1..2..solved at 6
      #|0..0..1..4..7..15..26..41..solved at 49
      #|0..0..solved at 2
      #|0..0..3..solved at 6
      #|0..0..2..solved at 5
      #|0..0..3..solved at 6
      #|0..0..3..solved at 8
      #|0..0..3..solved at 8
      #|0..0..solved at 3
      #|0..0..3..solved at 6
      #|0..0..2..solved at 5
      #|0..0..3..solved at 6
      #|0..0..3..7..solved at 11
      #|0..0..3..7..12..18..solved at 24
      #|0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..6..solved at 11
      #|0..0..4..solved at 7
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..0..1..3..5..9..13..17..23..29..35..52..69..86..129..172..215..268..321..374..438..502..566..679..792..905..1034..1163..1292..1443..1594..1745..1954..2163..2372..2604..2836..3068..3370..3672..3974..4391..4808..5225..solved at 5636
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..3..8..solved at 15
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..3..7..13..24..40..56..76..107..140..197..289..393..597..844..1145..1595..2282..solved at 2295
      #|0..0..1..2..solved at 7
      #|0..0..0..3..7..solved at 12
      #|0..0..0..3..6..solved at 12
      #|0..0..1..2..3..7..13..21..39..62..89..131..185..250..343..solved at 362
      #|0..0..1..2..3..7..13..21..39..solved at 49
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..3..solved at 7
      #|0..0..1..solved at 4
      #|0..0..1..3..solved at 7
      #|0..0..1..3..solved at 7
      #|0..0..1..3..solved at 7
      #|0..0..solved at 2
      #|0..0..2..5..solved at 9
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..5..9..15..26..37..52..solved at 63
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..3..7..solved at 12
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..solved at 4
      #|0..0..1..2..5..9..solved at 20
      #|0..0..1..2..3..7..solved at 17
      #|0..0..1..3..solved at 7
      #|0..0..2..4..solved at 8
      #|0..0..1..3..7..13..19..47..91..solved at 128
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..3..7..14..23..44..72..106..159..224..306..436..solved at 508
      #|0..0..solved at 2
      #|0..0..1..2..3..4..solved at 10
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..4..12..21..solved at 33
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..2..5..9..16..solved at 26
      #|0..0..solved at 2
      #|0..0..1..2..5..solved at 11
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..0..0..3..7..solved at 13
      #|0..0..0..0..3..7..solved at 13
      #|0..0..0..2..4..8..16..solved at 26
      #|0..0..0..2..solved at 6
      #|0..0..0..0..2..7..12..solved at 23
      #|0..0..1..2..3..13..26..39..solved at 59
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..0..0..2..4..6..10..14..18..26..34..42..73..104..143..194..245..300..solved at 324
      #|0..0..0..0..0..2..4..6..8..10..12..16..20..24..38..52..66..85..104..123..solved at 145
      #|0..0..0..0..2..5..8..17..26..35..47..59..71..119..167..215..308..401..494..649..808..973..1304..1643..1986..solved at 2148
      #|0..0..1..3..7..11..15..30..47..solved at 60
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..2..5..solved at 9
      #|0..0..solved at 2
      #|0..0..0..0..2..4..6..12..18..24..32..40..48..66..84..102..solved at 116
      #|0..0..0..0..3..solved at 8
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 8
      #|0..0..0..0..2..4..6..10..14..18..23..28..33..44..55..66..83..100..117..138..159..180..206..232..258..solved at 276
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..4..15..46..136..430..solved at 1180
      #|0..0..1..4..15..46..136..430..solved at 1180
      #|Warning: inventing type variables
      #|0..0..0..2..solved at 6
      #|0..0..1..2..3..solved at 10
      #|0..0..0..0..0..4..13..24..47..89..156..249..389..577..848..1198..1694..solved at 1755
      #|0..0..0..0..0..1..7..15..solved at 25
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..14..28..solved at 43
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..6..12..24..39..60..86..126..167..242..solved at 320
      #|0..0..solved at 2
      #|0..0..1..2..5..9..15..30..48..87..149..245..386..solved at 485
      #|0..0..1..2..7..14..solved at 20
      #|0..0..solved at 2
      #|0..0..1..2..3..8..solved at 14
      #|0..0..1..2..5..solved at 10
      #|0..0..solved at 2
      #|0..0..1..2..6..12..25..41..62..87..126..167..229..300..384..532..718..990..1347..1799..2382..3136..4116..solved at 4934
      #|0..0..1..2..6..12..23..47..79..134..solved at 206
      #|0..0..1..2..6..14..28..47..solved at 75
      #|0..0..0..0..2..6..12..23..41..67..solved at 89
      #|0..0..0..solved at 3
      #|0..0..0..0..0..1..5..9..20..33..solved at 45
      #|0..0..0..0..0..1..5..9..solved at 18
      #|0..0..0..0..0..0..2..9..18..35..57..85..117..157..204..260..343..438..543..708..907..solved at 1046
      #|0..0..0..0..0..solved at 5
      #|0..0..1..2..5..10..19..36..solved at 59
      #|0..0..1..2..5..9..19..34..solved at 50
      #|0..0..1..2..4..10..solved at 16
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..3..solved at 8
      #|0..0..1..2..3..4..solved at 10
      #|0..0..1..2..5..solved at 10
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..1..3..solved at 7
      #|0..0..1..2..3..solved at 8
      #|0..0..1..2..3..4..solved at 10
      #|0..0..1..2..3..7..solved at 20
      #|0..0..1..2..3..7..solved at 13
      #|0..0..1..2..5..8..12..21..31..43..62..81..102..132..162..209..269..329..420..solved at 530
      #|0..0..1..2..3..7..12..17..26..35..44..58..72..86..120..154..188..234..280..326..395..464..533..629..725..821..1016..1234..solved at 1352
      #|0..0..1..2..5..8..solved at 14
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..2..4..7..10..14..24..35..solved at 50
      #|0..0..1..2..5..8..12..solved at 20
      #|0..0..1..2..4..solved at 10
      #|0..0..1..2..3..solved at 8
      #|0..0..1..2..7..12..solved at 19
      #|0..0..1..2..3..solved at 8
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..2..6..12..solved at 18
      #|0..0..1..5..17..solved at 24
      #|0..0..1..8..19..42..99..185..339..solved at 380
      #|0..0..1..8..19..41..96..174..solved at 228
      #|0..0..0..3..12..26..69..134..231..solved at 386
      #|0..0..1..2..6..13..26..44..69..96..140..solved at 195
      #|0..0..solved at 3
      #|0..0..3..solved at 6
      #|0..0..2..4..10..27..52..solved at 73
      #|0..0..2..4..8..31..61..solved at 102
      #|0..0..2..6..11..32..65..solved at 96
      #|0..0..solved at 2
      #|0..0..3..8..solved at 12
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..8..solved at 12
      #|0..0..2..5..solved at 9
      #|0..0..2..5..10..24..45..72..131..214..solved at 229
      #|0..0..1..2..3..8..16..28..48..80..127..221..353..solved at 410
      #|0..0..1..2..4..10..17..27..41..57..76..121..solved at 150
      #|0..0..1..2..4..10..17..27..solved at 46
      #|0..0..2..4..10..17..30..44..solved at 55
      #|0..0..3..6..13..solved at 23
      #|0..0..2..4..6..14..solved at 21
      #|0..0..2..4..8..solved at 14
      #|0..0..1..4..14..29..64..118..solved at 131
      #|0..0..2..5..13..35..72..123..205..334..solved at 350
      #|0..0..1..5..9..16..23..31..52..solved at 63
      #|0..0..solved at 2
      #|0..0..1..4..9..solved at 20
      #|0..0..solved at 2
      #|0..0..1..2..6..14..23..38..55..74..121..185..solved at 231
      #|0..0..0..0..3..7..11..21..33..47..89..143..solved at 179
      #|0..0..2..4..6..14..24..solved at 35
      #|0..0..1..2..3..7..13..22..36..55..78..123..170..243..374..545..solved at 613
      #|0..0..2..5..solved at 10
      #|0..0..1..3..solved at 7
      #|0..0..2..4..8..15..24..35..51..69..94..132..175..253..358..508..716..984..solved at 1262
      #|0..0..1..2..3..7..13..21..35..51..70..104..143..216..317..463..667..935..solved at 1206
      #|0..0..1..2..8..solved at 13
      #|0..0..1..2..3..7..13..23..41..solved at 54
      #|0..0..2..5..12..solved at 22
      #|0..0..1..3..7..solved at 14
      #|0..0..2..6..13..27..50..82..144..228..333..613..1006..1537..solved at 1949
      #|0..0..1..4..8..19..39..68..127..208..306..579..965..1487..solved at 1890
      #|Library/matroids quotations (416):
      #|  (({} : (A) -> Bool), (x : (A) -> Bool) => x)
      #|  \226\136\131 m : ((A) -> Bool, ((A) -> Bool, A) -> Bool), (\226\136\128 s : (A) -> Bool, SUBSET(s, FST(m)) \226\134\146 SUBSET(SND(m, s), FST(m))) && (\226\136\128 s : (A) -> Bool, SUBSET(s, FST(m)) \226\134\146 SUBSET(s, SND(m, s))) && (\226\136\128 s : (A) -> Bool, \226\136\128 t : (A) -> Bool, SUBSET(s, t) && SUBSET(t, FST(m)) \226\134\146 SUBSET(SND(m, s), SND(m, t))) && (\226\136\128 s : (A) -> Bool, SUBSET(s, FST(m)) \226\134\146 SND(m, SND(m, s)) == SND(m, s)) && (\226\136\128 s : (A) -> Bool, \226\136\128 x : A, SUBSET(s, FST(m)) && IN(x, SND(m, s)) \226\134\146 (\226\136\131 s' : (A) -> Bool, FINITE(s') && SUBSET(s', s) && IN(x, SND(m, s')))) && (\226\136\128 s : (A) -> Bool, \226\136\128 x : A, \226\136\128 y : A, SUBSET(s, FST(m)) && IN(x, FST(m)) && IN(y, SND(m, INSERT(x, s))) && !IN(y, SND(m, s)) \226\134\146 IN(x, SND(m, INSERT(y, s))))
      #|  (matroid_set : (Matroid[A], A) -> Bool) == ((m : Matroid[A]) => FST(dest_matroid(m)))
      #|  (matroid_span : (Matroid[A], (A) -> Bool, A) -> Bool) == ((m : Matroid[A]) => SND(dest_matroid(m)))
      #|  dest_matroid((m : Matroid[A]))
      #|  (m : Matroid[A])
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 x : A, SUBSET(s, matroid_set(m)) && IN(x, s) \226\134\146 IN(x, matroid_span(m, s))
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 t : (A) -> Bool, SUBSET(s, matroid_set(m)) && SUBSET(t, matroid_set(m)) \226\134\146 SUBSET(matroid_span(m, s), matroid_span(m, t)) == SUBSET(s, matroid_span(m, t))
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 t : (A) -> Bool, SUBSET(t, matroid_set(m)) && SUBSET(s, matroid_span(m, t)) \226\134\146 SUBSET(matroid_span(m, s), matroid_span(m, t))
      #|  \226\136\128 m : Matroid[A], matroid_span(m, matroid_set(m)) == matroid_set(m)
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 t : (A) -> Bool, SUBSET(s, matroid_set(m)) && SUBSET(t, matroid_set(m)) \226\134\146 (matroid_span(m, s) == matroid_span(m, t)) == (SUBSET(s, matroid_span(m, t)) && SUBSET(t, matroid_span(m, s)))
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, SUBSET(s, matroid_set(m)) \226\134\146 (matroid_span(m, s) == matroid_set(m)) == SUBSET(matroid_set(m), matroid_span(m, s))
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 t : (A) -> Bool, SUBSET(s, t) && SUBSET(t, matroid_set(m)) \226\134\146 (matroid_span(m, s) == matroid_span(m, t)) == SUBSET(t, matroid_span(m, s))
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 t : (A) -> Bool, SUBSET(s, matroid_set(m)) && SUBSET(t, matroid_set(m)) \226\134\146 SUBSET(matroid_span(m, INTER(s, t)), INTER(matroid_span(m, s), matroid_span(m, t)))
      #|  SUBSET((s : (_) -> Bool), (s' : (_) -> Bool)) && SUBSET((t : (_) -> Bool), (t' : (_) -> Bool)) \226\134\146 SUBSET(UNION(s, t), UNION(s', t'))
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 t : (A) -> Bool, SUBSET(s, matroid_set(m)) && SUBSET(t, matroid_set(m)) \226\134\146 matroid_span(m, UNION(s, t)) == matroid_span(m, UNION(matroid_span(m, s), matroid_span(m, t)))
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 t : (A) -> Bool, SUBSET(s, matroid_set(m)) && SUBSET(t, matroid_set(m)) \226\134\146 matroid_span(m, UNION(s, t)) == matroid_span(m, UNION(matroid_span(m, s), t))
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 t : (A) -> Bool, SUBSET(s, matroid_set(m)) && SUBSET(t, matroid_set(m)) \226\134\146 matroid_span(m, UNION(s, t)) == matroid_span(m, UNION(s, matroid_span(m, t)))
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 t : (A) -> Bool, SUBSET(s, matroid_set(m)) && SUBSET(t, matroid_set(m)) \226\134\146 SUBSET(UNION(matroid_span(m, s), matroid_span(m, t)), matroid_span(m, UNION(s, t)))
      #|  IN((x : _), (s : (_) -> Bool)) \226\134\146 SUBSET(s, (t : (_) -> Bool)) \226\134\146 IN(x, t)
      #|  \226\136\128 m : Matroid[A], \226\136\128 a : A, \226\136\128 b : A, \226\136\128 s : (A) -> Bool, SUBSET(s, matroid_set(m)) && IN(b, matroid_set(m)) && IN(a, matroid_span(m, s)) && !IN(a, matroid_span(m, DELETE(s, b))) \226\134\146 IN(b, matroid_span(m, INSERT(a, DELETE(s, b))))
      #|  UNION((s : (A) -> Bool), (t : (A) -> Bool))
      #|  (t : (A) -> Bool)
      #|  (m : Matroid[A])
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 t : (A) -> Bool, SUBSET(s, matroid_set(m)) && SUBSET(t, matroid_set(m)) \226\134\146 (matroid_span(m, UNION(s, t)) == matroid_span(m, t)) == SUBSET(s, matroid_span(m, t))
      #|  INSERT((x : _), (s : (_) -> Bool)) == UNION({x}, s)
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 x : A, SUBSET(s, matroid_set(m)) && IN(x, matroid_set(m)) \226\134\146 (matroid_span(m, INSERT(x, s)) == matroid_span(m, s)) == IN(x, matroid_span(m, s))
      #|  IN((x : _), (s : (_) -> Bool)) \226\134\146 SUBSET(s, (t : (_) -> Bool)) == (IN(x, t) && SUBSET(DELETE(s, x), t))
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 x : A, IN(x, s) && SUBSET(s, matroid_set(m)) \226\134\146 (matroid_span(m, DELETE(s, x)) == matroid_span(m, s)) == IN(x, matroid_span(m, DELETE(s, x)))
      #|  \226\136\128 m : Matroid[A], \226\136\128 x : A, \226\136\128 y : A, \226\136\128 s : (A) -> Bool, SUBSET(s, matroid_set(m)) && IN(x, matroid_span(m, s)) && IN(y, matroid_span(m, INSERT(x, s))) \226\134\146 IN(y, matroid_span(m, s))
      #|  IN((x : _), (s : (_) -> Bool)) \226\134\146 SUBSET(s, (t : (_) -> Bool)) \226\134\146 IN(x, t)
      #|  UNION((t : (A) -> Bool), (u : (A) -> Bool))
      #|  (u : (A) -> Bool)
      #|  (x : A)
      #|  (s : (A) -> Bool)
      #|  (m : Matroid[A])
      #|  (t : (A) -> Bool)
      #|  (k : (A) -> Bool)
      #|  (x : A)
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 k : (A) -> Bool, SUBSET(s, matroid_set(m)) && FINITE(k) && SUBSET(k, matroid_span(m, s)) \226\134\146 (\226\136\131 s' : (A) -> Bool, FINITE(s') && SUBSET(s', s) && SUBSET(k, matroid_span(m, s')))
      #|  (s : (A) -> Bool) => SUBSET(s, (u : (A) -> Bool)) && IN((x : A), matroid_span((m : Matroid[A]), s))
      #|  (u : (A) -> Bool)
      #|  (x : A)
      #|  (s : (A) -> Bool)
      #|  (m : Matroid[A])
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 x : A, SUBSET(s, matroid_set(m)) && IN(x, matroid_span(m, s)) \226\134\146 (\226\136\131 t : (A) -> Bool, FINITE(t) && SUBSET(t, s) && IN(x, matroid_span(m, t)) && (\226\136\128 t' : (A) -> Bool, PSUBSET(t', t) \226\134\146 !IN(x, matroid_span(m, t'))))
      #|  (matroid_spanning : (Matroid[A], (A) -> Bool) -> Bool)((m : Matroid[A]), (s : (A) -> Bool)) == (SUBSET(s, matroid_set(m)) && matroid_span(m, s) == matroid_set(m))
      #|  (matroid_independent : (Matroid[A], (A) -> Bool) -> Bool)((m : Matroid[A]), (s : (A) -> Bool)) == (SUBSET(s, matroid_set(m)) && (\226\136\128 x : A, IN(x, s) \226\134\146 !IN(x, matroid_span(m, DELETE(s, x)))))
      #|  (matroid_basis : (Matroid[A], (A) -> Bool) -> Bool)((m : Matroid[A]), (s : (A) -> Bool)) == (matroid_spanning(m, s) && matroid_independent(m, s))
      #|  (matroid_dependent : (Matroid[A], (A) -> Bool) -> Bool)((m : Matroid[A]), (s : (A) -> Bool)) == (SUBSET(s, matroid_set(m)) && !matroid_independent(m, s))
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, matroid_spanning(m, s) \226\134\146 SUBSET(s, matroid_set(m))
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, matroid_independent(m, s) \226\134\146 SUBSET(s, matroid_set(m))
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, matroid_dependent(m, s) \226\134\146 SUBSET(s, matroid_set(m))
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, matroid_basis(m, s) \226\134\146 SUBSET(s, matroid_set(m))
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, matroid_spanning(m, s) == (SUBSET(s, matroid_set(m)) && SUBSET(matroid_set(m), matroid_span(m, s)))
      #|  \226\136\128 m : Matroid[A], matroid_spanning(m, matroid_set(m))
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, matroid_independent(m, s) == (SUBSET(s, matroid_set(m)) && !matroid_dependent(m, s))
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, matroid_dependent(m, s) == (SUBSET(s, matroid_set(m)) && (\226\136\131 x : A, IN(x, s) && IN(x, matroid_span(m, DELETE(s, x)))))
      #|  \226\136\128 m : Matroid[A], matroid_independent(m, {})
      #|  DELETE((t : (A) -> Bool), (x : A))
      #|  DELETE((s : (A) -> Bool), (x : A))
      #|  (m : Matroid[A])
      #|  (x : A)
      #|  (x : A)
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 t : (A) -> Bool, matroid_independent(m, t) && SUBSET(s, t) \226\134\146 matroid_independent(m, s)
      #|  (x : A)
      #|  INSERT((x : A), (t : (A) -> Bool))
      #|  (t : (A) -> Bool)
      #|  (x : A)
      #|  DELETE((s : (A) -> Bool), (x : A))
      #|  (m : Matroid[A])
      #|  (x : A)
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, matroid_independent(m, s) == (SUBSET(s, matroid_set(m)) && (\226\136\128 t : (A) -> Bool, FINITE(t) && SUBSET(t, s) \226\134\146 matroid_independent(m, t)))
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, matroid_dependent(m, s) == (SUBSET(s, matroid_set(m)) && (\226\136\131 t : (A) -> Bool, FINITE(t) && SUBSET(t, s) && matroid_dependent(m, t)))
      #|  IN((b : _), (s : (_) -> Bool)) \226\134\146 INSERT(b, DELETE(s, b)) == s
      #|  (b : A)
      #|  (a : A)
      #|  DELETE((s : (A) -> Bool), (b : A))
      #|  (m : Matroid[A])
      #|  !IN((a : _), (s : (_) -> Bool)) && !((b : _) == a) \226\134\146 DELETE(INSERT(a, s), b) == INSERT(a, DELETE(s, b))
      #|  !IN((a : _), (s : (_) -> Bool)) \226\134\146 DELETE(INSERT(a, s), a) == s
      #|  (b : A) == (a : A)
      #|  SUBSET((s : (_) -> Bool), (t : (_) -> Bool)) \226\134\146 IN((a : _), s) \226\134\146 IN(a, t)
      #|  (b : A)
      #|  (\226\136\128 x : _, (p : (_) -> Bool)(x) \226\134\146 (q : (_) -> Bool)(x) == (r : (_) -> Bool)(x)) \226\134\146 (\226\136\128 x : _, p(x) \226\134\146 !q(x)) == (\226\136\128 x : _, p(x) \226\134\146 !r(x))
      #|  ((!(p : Bool) && (q : Bool)) == ((q' : Bool) && !p)) == (!p \226\134\146 q == q')
      #|  !IN((a : _), (s : (_) -> Bool)) \226\134\146 DELETE(INSERT(a, s), a) == s
      #|  SUBSET((s : (A) -> Bool), matroid_set((m : Matroid[A])))
      #|  IN((a : A), matroid_set((m : Matroid[A])))
      #|  IN((a : _), (s : (_) -> Bool)) \226\134\146 INSERT(a, s) == s
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 a : A, matroid_independent(m, INSERT(a, s)) == (if IN(a, s) { matroid_independent(m, s) } else { IN(a, matroid_set(m)) && matroid_independent(m, s) && !IN(a, matroid_span(m, s)) })
      #|  DELETE((t : (A) -> Bool), (x : A))
      #|  (s : (A) -> Bool)
      #|  (m : Matroid[A])
      #|  (x : A)
      #|  (x : A)
      #|  (x : A)
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 t : (A) -> Bool, PSUBSET(s, t) && matroid_independent(m, t) \226\134\146 PSUBSET(matroid_span(m, s), matroid_span(m, t))
      #|  (s : (A) -> Bool)
      #|  (t : (A) -> Bool)
      #|  (m : Matroid[A])
      #|  (t : (A) -> Bool)
      #|  (s : (A) -> Bool)
      #|  (m : Matroid[A])
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 t : (A) -> Bool, PSUBSET(s, t) && matroid_independent(m, t) \226\134\146 (\226\136\131 a : A, IN(a, t) && !IN(a, matroid_span(m, s)))
      #|  DELETE((s : (A) -> Bool), (a : A))
      #|  (t : (A) -> Bool)
      #|  (m : Matroid[A])
      #|  (a : A)
      #|  (a : A)
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 t : (A) -> Bool, SUBSET(t, s) && matroid_independent(m, s) && SUBSET(s, matroid_span(m, t)) \226\134\146 s == t
      #|  SUBSET((s : (_) -> Bool), (t : (_) -> Bool)) \226\134\146 !PSUBSET(t, s)
      #|  (t : (A) -> Bool)
      #|  (s : (A) -> Bool)
      #|  (m : Matroid[A])
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 t : (A) -> Bool, !(PSUBSET(s, t) && matroid_spanning(m, s) && matroid_independent(m, t))
      #|  PSUBSET((s : (_) -> Bool), INSERT((x : _), s)) == !IN(x, s)
      #|  INSERT((x : A), (s : (A) -> Bool))
      #|  (x : A)
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 t : (A) -> Bool, SUBSET(s, t) && SUBSET(t, matroid_set(m)) && matroid_independent(m, s) && (\226\136\128 s' : (A) -> Bool, PSUBSET(s, s') && SUBSET(s', t) \226\134\146 !matroid_independent(m, s')) \226\134\146 matroid_span(m, s) == matroid_span(m, t)
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, matroid_basis(m, s) == (matroid_independent(m, s) && (\226\136\128 s' : (A) -> Bool, PSUBSET(s, s') \226\134\146 !matroid_independent(m, s')))
      #|  DELETE((s : (A) -> Bool), (x : A))
      #|  (x : A)
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, matroid_basis(m, s) == (matroid_spanning(m, s) && (\226\136\128 s' : (A) -> Bool, PSUBSET(s', s) \226\134\146 !matroid_spanning(m, s')))
      #|  (s : (A) -> Bool)
      #|  (c : ((A) -> Bool) -> Bool)
      #|  (s : (A) -> Bool)
      #|  (c : ((A) -> Bool) -> Bool) == {}
      #|  \226\136\128 m : Matroid[A], \226\136\128 c : ((A) -> Bool) -> Bool, (\226\136\128 s : (A) -> Bool, IN(s, c) \226\134\146 matroid_independent(m, s)) && (\226\136\128 s : (A) -> Bool, \226\136\128 t : (A) -> Bool, IN(s, c) && IN(t, c) \226\134\146 SUBSET(s, t) || SUBSET(t, s)) \226\134\146 matroid_independent(m, UNIONS(c))
      #|  (t : (A) -> Bool)
      #|  (c : ((A) -> Bool) -> Bool)
      #|  (t : (A) -> Bool)
      #|  (a : A)
      #|  \226\136\128 m : Matroid[A], \226\136\128 c : ((A) -> Bool) -> Bool, !(c == {}) && (\226\136\128 s : (A) -> Bool, IN(s, c) \226\134\146 SUBSET(s, matroid_set(m))) && (\226\136\128 s : (A) -> Bool, \226\136\128 t : (A) -> Bool, IN(s, c) && IN(t, c) \226\134\146 SUBSET(s, t) || SUBSET(t, s)) \226\134\146 matroid_span(m, UNIONS(c)) == UNIONS({matroid_span(m, (s : (A) -> Bool)) | IN(s, c)})
      #|  INSERT((x : A), (b : (A) -> Bool))
      #|  (x : A)
      #|  UNION((s : (A) -> Bool), (t : (A) -> Bool))
      #|  (b : (A) -> Bool)
      #|  (c : ((A) -> Bool) -> Bool)
      #|  (s : (A) -> Bool)
      #|  (u : (A) -> Bool) => SUBSET((s : (A) -> Bool), u) && SUBSET(u, UNION(s, (t : (A) -> Bool))) && matroid_independent((m : Matroid[A]), u)
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 t : (A) -> Bool, matroid_independent(m, s) && SUBSET(t, matroid_set(m)) && SUBSET(s, matroid_span(m, t)) \226\134\146 (\226\136\131 b : (A) -> Bool, SUBSET(s, b) && SUBSET(b, UNION(s, t)) && matroid_independent(m, b) && matroid_span(m, b) == matroid_span(m, t))
      #|  (t : (A) -> Bool)
      #|  (s : (A) -> Bool)
      #|  (m : Matroid[A])
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 t : (A) -> Bool, matroid_independent(m, s) && matroid_spanning(m, t) \226\134\146 (\226\136\131 b : (A) -> Bool, SUBSET(s, b) && SUBSET(b, UNION(s, t)) && matroid_basis(m, b))
      #|  matroid_set((m : Matroid[A]))
      #|  (s : (A) -> Bool)
      #|  (m : Matroid[A])
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, matroid_independent(m, s) \226\134\146 (\226\136\131 b : (A) -> Bool, SUBSET(s, b) && matroid_basis(m, b))
      #|  \226\136\128 m : Matroid[A], \226\136\131 b : (A) -> Bool, matroid_basis(m, b)
      #|  (s : (A) -> Bool)
      #|  ({} : (A) -> Bool)
      #|  (m : Matroid[A])
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, matroid_spanning(m, s) \226\134\146 (\226\136\131 b : (A) -> Bool, SUBSET(b, s) && matroid_basis(m, b))
      #|  (s : (A) -> Bool)
      #|  ({} : (A) -> Bool)
      #|  (m : Matroid[A])
      #|  IN((x : A), (s : (A) -> Bool))
      #|  !(if (p : Bool) { true } else { !(x : Bool) }) == (!p && x)
      #|  ((p : Bool) && (q : Bool) && (r : Bool)) == !(q \226\134\146 !(p && r))
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 x : A, IN(x, matroid_set(m)) && SUBSET(s, matroid_set(m)) \226\134\146 IN(x, matroid_span(m, s)) == (IN(x, s) || (\226\136\131 t : (A) -> Bool, SUBSET(t, s) && matroid_independent(m, t) && matroid_dependent(m, INSERT(x, t))))
      #|  IN((y : _), (v : (_) -> Bool)) \226\134\146 INSERT(y, DELETE(v, y)) == v
      #|  matroid_span((m : Matroid[A]), INSERT((x : A), DELETE((v : (A) -> Bool), (y : A))))
      #|  UNION({(y : A)}, UNION(DIFF((t : (A) -> Bool), INSERT(y, (u : (A) -> Bool))), INSERT((x : A), (s : (A) -> Bool))))
      #|  matroid_span((m : Matroid[A]), UNION(DIFF((t : (A) -> Bool), (u : (A) -> Bool)), (s : (A) -> Bool)))
      #|  (n : Num) == CARD((s : (A) -> Bool))
      #|  INSERT((y : A), (u : (A) -> Bool))
      #|  (y : A)
      #|  !IN((x : _), (s : (_) -> Bool)) \226\134\146 DELETE(INSERT(x, s), x) == s
      #|  SUBSET((v : (_) -> Bool), UNION((t : (_) -> Bool), (s : (_) -> Bool))) \226\134\146 SUBSET(v, s) || (\226\136\131 a : _, IN(a, v) && IN(a, t))
      #|  (v : (A) -> Bool)
      #|  (x : A)
      #|  UNION(DIFF((t : (A) -> Bool), (u : (A) -> Bool)), (s : (A) -> Bool))
      #|  (m : Matroid[A])
      #|  (u : (A) -> Bool)
      #|  SUBSET((s : (_) -> Bool), INSERT((x : _), s))
      #|  (s : (A) -> Bool)
      #|  (x : A)
      #|  ({} : (A) -> Bool)
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 t : (A) -> Bool, SUBSET(t, matroid_set(m)) && FINITE(s) && matroid_independent(m, s) && SUBSET(s, matroid_span(m, t)) \226\134\146 (\226\136\131 t' : (A) -> Bool, SUBSET(t', t) && HAS_SIZE(t', CARD(s)) && matroid_span(m, UNION(DIFF(t, t'), s)) == matroid_span(m, t))
      #|  (m : Num) <= (n : Num) \226\134\146 !(n + 1 == m)
      #|  (t : (A) -> Bool)
      #|  (u : (A) -> Bool)
      #|  (m : Matroid[A])
      #|  (u : (A) -> Bool)
      #|  !((a : Num) <= (b : Num)) == (b + 1 <= a)
      #|  ((p : Bool) && (q : Bool)) == !(p \226\134\146 !q)
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 t : (A) -> Bool, FINITE(t) && SUBSET(t, matroid_set(m)) && matroid_independent(m, s) && SUBSET(s, matroid_span(m, t)) \226\134\146 FINITE(s) && CARD(s) <= CARD(t)
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 t : (A) -> Bool, matroid_independent(m, s) && matroid_independent(m, t) && matroid_span(m, s) == matroid_span(m, t) \226\134\146 FINITE(s) == FINITE(t)
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 t : (A) -> Bool, \226\136\128 n : Num, matroid_independent(m, s) && matroid_independent(m, t) && matroid_span(m, s) == matroid_span(m, t) \226\134\146 HAS_SIZE(s, n) == HAS_SIZE(t, n)
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 t : (A) -> Bool, matroid_basis(m, s) && matroid_basis(m, t) \226\134\146 FINITE(s) == FINITE(t)
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 t : (A) -> Bool, \226\136\128 n : Num, matroid_basis(m, s) && matroid_basis(m, t) \226\134\146 HAS_SIZE(s, n) == HAS_SIZE(t, n)
      #|  IN((x : _), (t : (_) -> Bool)) \226\134\146 SUBSET(t, (s : (_) -> Bool)) \226\134\146 IN(x, s)
      #|  (x : A)
      #|  (x : A)
      #|  SUBSET((t : (_) -> Bool), (s : (_) -> Bool)) && (SUBSET(t, s) \226\134\146 SUBSET((s' : (_) -> Bool), (t' : (_) -> Bool)) && (SUBSET(s, t) \226\134\146 (P : Bool))) \226\134\146 (PSUBSET(t, s) \226\134\146 PSUBSET(t', s')) \226\134\146 P
      #|  (s : (A) -> Bool)
      #|  UNIONS({(k : (A, A) -> Bool)((x : A)) | IN(x, (t : (A) -> Bool))})
      #|  (m : Matroid[A])
      #|  (k : (A, A) -> Bool)
      #|  \226\136\128 x : A, IN(x, (t : (A) -> Bool)) \226\134\146 (\226\136\131 k : (A) -> Bool, FINITE(k) && SUBSET(k, (s : (A) -> Bool)) && IN(x, matroid_span((m : Matroid[A]), k)))
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 t : (A) -> Bool, matroid_independent(m, s) && INFINITE(t) && SUBSET(t, matroid_set(m)) && matroid_span(m, t) == matroid_span(m, s) \226\134\146 op_lt_eq_us_c(s, t)
      #|  (b : (A) -> Bool)
      #|  (b : (A) -> Bool)
      #|  (t : (A) -> Bool)
      #|  (s : (A) -> Bool)
      #|  (m : Matroid[A])
      #|  FINITE((t : (A) -> Bool))
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 t : (A) -> Bool, SUBSET(t, matroid_set(m)) && matroid_independent(m, s) && SUBSET(s, matroid_span(m, t)) \226\134\146 op_lt_eq_us_c(s, t)
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 t : (A) -> Bool, matroid_independent(m, s) && matroid_spanning(m, t) \226\134\146 op_lt_eq_us_c(s, t)
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 t : (A) -> Bool, matroid_independent(m, s) && matroid_independent(m, t) && matroid_span(m, s) == matroid_span(m, t) \226\134\146 op_eq_us_c(s, t)
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 t : (A) -> Bool, matroid_basis(m, s) && matroid_basis(m, t) \226\134\146 op_eq_us_c(s, t)
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 t : (A) -> Bool, matroid_independent(m, s) && matroid_spanning(m, t) && FINITE(t) \226\134\146 FINITE(s)
      #|  (v : (A) -> Bool)
      #|  (v : (A) -> Bool)
      #|  (s : (A) -> Bool) => SUBSET(s, (u : (A) -> Bool)) && matroid_dependent((m : Matroid[A]), s)
      #|  (u : (A) -> Bool)
      #|  (s : (A) -> Bool)
      #|  (m : Matroid[A])
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, matroid_dependent(m, s) \226\134\146 (\226\136\131 t : (A) -> Bool, FINITE(t) && SUBSET(t, s) && matroid_dependent(m, t) && (\226\136\128 t' : (A) -> Bool, PSUBSET(t', t) \226\134\146 matroid_independent(m, t')))
      #|  DELETE(DELETE((s : (_) -> Bool), (a : _)), (b : _)) == DIFF(s, {a, b})
      #|  IN((a : _), (s : (_) -> Bool)) && IN((b : _), s) && !(a == b) \226\134\146 INSERT(a, DIFF(s, {a, b})) == DELETE(s, b) && INSERT(b, DIFF(s, {a, b})) == DELETE(s, a)
      #|  (b : A)
      #|  PSUBSET(DELETE((s : (_) -> Bool), (a : _)), s) == IN(a, s)
      #|  DELETE((s : (A) -> Bool), (a : A))
      #|  (b : A)
      #|  (a : A)
      #|  DIFF((s : (A) -> Bool), {(a : A), (b : A)})
      #|  (m : Matroid[A])
      #|  (a : A) == (b : A)
      #|  (a : A)
      #|  (b : A)
      #|  (s : (A) -> Bool) == {}
      #|  SUBSET((s : (A) -> Bool), matroid_set((m : Matroid[A])))
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, (\226\136\128 t : (A) -> Bool, PSUBSET(t, s) \226\134\146 matroid_independent(m, t)) \226\134\146 matroid_dependent(m, s) == (!(s == {}) && SUBSET(s, matroid_set(m)) && (\226\136\128 a : A, IN(a, s) \226\134\146 IN(a, matroid_span(m, DELETE(s, a)))))
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, matroid_dependent(m, s) \226\134\146 (\226\136\131 t : (A) -> Bool, FINITE(t) && SUBSET(t, s) && matroid_dependent(m, t) && !(t == {}) && (\226\136\128 a : A, IN(a, t) \226\134\146 IN(a, matroid_span(m, DELETE(t, a)))))
      #|  (matroid_subspace : (Matroid[A], (A) -> Bool) -> Bool)((m : Matroid[A]), (s : (A) -> Bool)) == (SUBSET(s, matroid_set(m)) && matroid_span(m, s) == s)
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, matroid_subspace(m, s) \226\134\146 SUBSET(s, matroid_set(m))
      #|  \226\136\128 m : Matroid[A], matroid_subspace(m, matroid_set(m))
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, SUBSET(s, matroid_set(m)) \226\134\146 matroid_subspace(m, matroid_span(m, s))
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, matroid_subspace(m, s) == (SUBSET(s, matroid_set(m)) && SUBSET(matroid_span(m, s), s))
      #|  (s : (A) -> Bool)
      #|  (s : (A) -> Bool)
      #|  \226\136\128 m : Matroid[A], \226\136\128 f : ((A) -> Bool) -> Bool, !(f == {}) && (\226\136\128 s : (A) -> Bool, IN(s, f) \226\134\146 matroid_subspace(m, s)) \226\134\146 matroid_subspace(m, INTERS(f))
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 t : (A) -> Bool, matroid_subspace(m, s) && matroid_subspace(m, t) \226\134\146 matroid_subspace(m, INTER(s, t))
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 t : (A) -> Bool, SUBSET(s, matroid_set(m)) && SUBSET(t, matroid_set(m)) \226\134\146 matroid_span(m, INTER(matroid_span(m, s), matroid_span(m, t))) == INTER(matroid_span(m, s), matroid_span(m, t))
      #|  \226\136\128 m : Matroid[A], \226\136\128 c : ((A) -> Bool) -> Bool, !(c == {}) && (\226\136\128 s : (A) -> Bool, IN(s, c) \226\134\146 matroid_subspace(m, s)) && (\226\136\128 s : (A) -> Bool, \226\136\128 t : (A) -> Bool, IN(s, c) && IN(t, c) \226\134\146 SUBSET(s, t) || SUBSET(t, s)) \226\134\146 matroid_subspace(m, UNIONS(c))
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 b : (A) -> Bool, SUBSET(b, s) && SUBSET(s, matroid_span(m, b)) && matroid_subspace(m, s) \226\134\146 matroid_span(m, b) == s
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, SUBSET(s, matroid_set(m)) \226\134\146 (matroid_span(m, s) == s) == matroid_subspace(m, s)
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, matroid_subspace(m, s) \226\134\146 matroid_span(m, s) == s
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 t : (A) -> Bool, SUBSET(s, t) && matroid_subspace(m, t) \226\134\146 SUBSET(matroid_span(m, s), t)
      #|  (submatroid : (Matroid[A], (A) -> Bool) -> Matroid[A])((m : Matroid[A]), (s : (A) -> Bool)) == matroid((matroid_span(m, INTER(matroid_set(m), s)), matroid_span(m)))
      #|  INTER(matroid_set((m : Matroid[A])), (s : (A) -> Bool))
      #|  (m : Matroid[A])
      #|  (\226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, matroid_set(submatroid(m, s)) == matroid_span(m, INTER(matroid_set(m), s))) && (\226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, matroid_span(submatroid(m, s)) == matroid_span(m))
      #|  SUBSET((s : (_) -> Bool), (u : (_) -> Bool)) \226\134\146 INTER(u, s) == s
      #|  (\226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, matroid_subspace(m, s) \226\134\146 matroid_set(submatroid(m, s)) == s) && (\226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, matroid_span(submatroid(m, s)) == matroid_span(m))
      #|  SUBSET((t : (_) -> Bool), (s : (_) -> Bool)) \226\134\146 INTER(s, t) == t
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, SUBSET(s, matroid_set(m)) \226\134\146 submatroid(m, matroid_span(m, s)) == submatroid(m, s)
      #|  (\226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, SUBSET(s, matroid_set(m)) \226\134\146 matroid_set(submatroid(m, s)) == matroid_span(m, s)) && (\226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, matroid_span(submatroid(m, s)) == matroid_span(m))
      #|  \226\136\128 m : Matroid[A], submatroid(m, matroid_set(m)) == m
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 b : (A) -> Bool, SUBSET(s, matroid_set(m)) \226\134\146 matroid_independent(submatroid(m, s), b) == (SUBSET(b, matroid_span(m, s)) && matroid_independent(m, b))
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 b : (A) -> Bool, SUBSET(s, matroid_set(m)) \226\134\146 matroid_spanning(submatroid(m, s), b) == (SUBSET(b, matroid_span(m, s)) && matroid_span(m, b) == matroid_span(m, s))
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, SUBSET(s, matroid_set(m)) \226\134\146 matroid_spanning(submatroid(m, s), s)
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 b : (A) -> Bool, SUBSET(s, matroid_set(m)) \226\134\146 matroid_basis(submatroid(m, s), b) == (SUBSET(b, matroid_span(m, s)) && matroid_independent(m, b) && matroid_span(m, b) == matroid_span(m, s))
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, SUBSET(s, matroid_set(m)) \226\134\146 (\226\136\131 b : (A) -> Bool, SUBSET(b, s) && matroid_independent(m, b) && matroid_span(m, b) == matroid_span(m, s))
      #|  (t : (A) -> Bool)
      #|  (s : (A) -> Bool)
      #|  (m : Matroid[A])
      #|  (u : (A) -> Bool)
      #|  UNION((s : (A) -> Bool), (t : (A) -> Bool))
      #|  (b : (A) -> Bool)
      #|  CARD((t : (A) -> Bool))
      #|  (b : (A) -> Bool)
      #|  (t : (A) -> Bool)
      #|  (s : (A) -> Bool)
      #|  submatroid((m : Matroid[A]), (t : (A) -> Bool))
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 t : (A) -> Bool, FINITE(t) && SUBSET(t, matroid_set(m)) && matroid_independent(m, s) && SUBSET(s, matroid_span(m, t)) \226\134\146 (\226\136\131 t' : (A) -> Bool, HAS_SIZE(t', CARD(t)) && SUBSET(s, t') && SUBSET(t', UNION(s, t)) && matroid_span(m, t') == matroid_span(m, t))
      #|  DIFF((t : (A) -> Bool), (u : (A) -> Bool))
      #|  (u : (A) -> Bool)
      #|  (t : (A) -> Bool)
      #|  (s : (A) -> Bool)
      #|  (m : Matroid[A])
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 t : (A) -> Bool, FINITE(t) && SUBSET(t, matroid_set(m)) && matroid_independent(m, s) && SUBSET(s, matroid_span(m, t)) \226\134\146 (\226\136\131 t' : (A) -> Bool, SUBSET(t', t) && CARD(t') + CARD(s) == CARD(t) && matroid_span(m, UNION(s, t')) == matroid_span(m, t))
      #|  (matroid_finite_dimensional : (Matroid[A]) -> Bool)((m : Matroid[A])) == (\226\136\131 b : (A) -> Bool, FINITE(b) && matroid_spanning(m, b))
      #|  (matroid_dimension : (Matroid[A]) -> Num)((m : Matroid[A])) == select((n : Num) => \226\136\128 b : (A) -> Bool, matroid_basis(m, b) \226\134\146 HAS_SIZE(b, n))
      #|  (matroid_finite_dim : (Matroid[A], (A) -> Bool) -> Bool)((m : Matroid[A]), (s : (A) -> Bool)) == (SUBSET(s, matroid_set(m)) && matroid_finite_dimensional(submatroid(m, s)))
      #|  (matroid_dim : (Matroid[A], (A) -> Bool) -> Num)((m : Matroid[A]), (s : (A) -> Bool)) == matroid_dimension(submatroid(m, s))
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, matroid_finite_dim(m, s) \226\134\146 SUBSET(s, matroid_set(m))
      #|  \226\136\128 m : Matroid[A], matroid_finite_dim(m, matroid_set(m)) == matroid_finite_dimensional(m)
      #|  \226\136\128 m : Matroid[A], matroid_dim(m, matroid_set(m)) == matroid_dimension(m)
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, matroid_finite_dim(m, s) == (SUBSET(s, matroid_set(m)) && matroid_finite_dim(m, matroid_span(m, s)))
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, SUBSET(s, matroid_set(m)) \226\134\146 matroid_finite_dim(m, matroid_span(m, s)) == matroid_finite_dim(m, s)
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, SUBSET(s, matroid_set(m)) \226\134\146 matroid_dim(m, matroid_span(m, s)) == matroid_dim(m, s)
      #|  \226\136\128 m : Matroid[A], matroid_finite_dimensional(m) == (\226\136\131 b : (A) -> Bool, FINITE(b) && SUBSET(b, matroid_set(m)) && SUBSET(matroid_set(m), matroid_span(m, b)))
      #|  \226\136\128 m : Matroid[A], matroid_finite_dimensional(m) == (\226\136\131 b : (A) -> Bool, FINITE(b) && matroid_basis(m, b))
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, matroid_finite_dimensional(m) && matroid_spanning(m, s) \226\134\146 (\226\136\131 b : (A) -> Bool, FINITE(b) && SUBSET(b, s) && matroid_basis(m, b))
      #|  \226\136\128 m : Matroid[A], \226\136\128 b : (A) -> Bool, matroid_basis(m, b) \226\134\146 matroid_finite_dimensional(m) == FINITE(b)
      #|  (c : (A) -> Bool)
      #|  (b : (A) -> Bool)
      #|  (m : Matroid[A])
      #|  (p : Bool) && (p \226\134\146 (q : Bool)) \226\134\146 p && q
      #|  (c : (A) -> Bool)
      #|  ((p : Bool) && (q : Bool)) == !(p \226\134\146 !q)
      #|  ((s : Bool) \226\134\146 (r : Bool)) && (r \226\134\146 (p : Bool)) && (p \226\134\146 (q : Bool)) && (q \226\134\146 s) \226\134\146 p == q && p == r && p == s
      #|  (\226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, matroid_finite_dim(m, s) == (\226\136\131 b : (A) -> Bool, FINITE(b) && SUBSET(b, matroid_set(m)) && SUBSET(s, matroid_span(m, b)))) && (\226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, matroid_finite_dim(m, s) == (SUBSET(s, matroid_set(m)) && (\226\136\131 b : (A) -> Bool, FINITE(b) && SUBSET(b, s) && SUBSET(s, matroid_span(m, b))))) && (\226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, matroid_finite_dim(m, s) == (SUBSET(s, matroid_set(m)) && (\226\136\131 b : (A) -> Bool, FINITE(b) && SUBSET(b, s) && matroid_independent(m, b) && matroid_span(m, b) == matroid_span(m, s))))
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, matroid_finite_dimensional(m) && SUBSET(s, matroid_set(m)) \226\134\146 matroid_finite_dim(m, s)
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, FINITE(s) && SUBSET(s, matroid_set(m)) \226\134\146 matroid_finite_dim(m, s)
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, FINITE(s) \226\134\146 matroid_finite_dim(m, s) == SUBSET(s, matroid_set(m))
      #|  \226\136\128 m : Matroid[A], matroid_finite_dim(m, {})
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 t : (A) -> Bool, matroid_finite_dim(m, t) && SUBSET(s, t) \226\134\146 matroid_finite_dim(m, s)
      #|  UNION((b : (A) -> Bool), (c : (A) -> Bool))
      #|  (c : (A) -> Bool)
      #|  (b : (A) -> Bool)
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 t : (A) -> Bool, matroid_finite_dim(m, UNION(s, t)) == (matroid_finite_dim(m, s) && matroid_finite_dim(m, t))
      #|  INSERT((a : _), (s : (_) -> Bool)) == UNION({a}, s)
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 x : A, matroid_finite_dim(m, INSERT(x, s)) == (IN(x, matroid_set(m)) && matroid_finite_dim(m, s))
      #|  \226\136\128 m : Matroid[A], matroid_dimension(m) == select((n : Num) => \226\136\131 b : (A) -> Bool, matroid_basis(m, b) && HAS_SIZE(b, n))
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, SUBSET(s, matroid_set(m)) \226\134\146 matroid_dim(m, s) == select((n : Num) => \226\136\131 b : (A) -> Bool, SUBSET(b, s) && matroid_independent(m, b) && matroid_span(m, b) == matroid_span(m, s) && HAS_SIZE(b, n))
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, SUBSET(s, matroid_set(m)) \226\134\146 matroid_dim(m, s) == select((n : Num) => \226\136\131 b : (A) -> Bool, SUBSET(b, s) && matroid_independent(m, b) && SUBSET(s, matroid_span(m, b)) && HAS_SIZE(b, n))
      #|  \226\136\128 m : Matroid[A], \226\136\128 b : (A) -> Bool, \226\136\128 n : Num, matroid_basis(m, b) && HAS_SIZE(b, n) \226\134\146 matroid_dimension(m) == n
      #|  \226\136\128 m : Matroid[A], \226\136\128 b : (A) -> Bool, matroid_basis(m, b) && FINITE(b) \226\134\146 matroid_dimension(m) == CARD(b)
      #|  SUBSET((s : (A) -> Bool), matroid_set((m : Matroid[A])))
      #|  (b : (A) -> Bool)
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 b : (A) -> Bool, \226\136\128 n : Num, SUBSET(s, matroid_set(m)) && SUBSET(b, matroid_set(m)) && HAS_SIZE(b, n) && matroid_independent(m, b) && matroid_span(m, b) == matroid_span(m, s) \226\134\146 matroid_dim(m, s) == n
      #|  (b : (A) -> Bool)
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 b : (A) -> Bool, \226\136\128 n : Num, SUBSET(b, s) && HAS_SIZE(b, n) && matroid_independent(m, b) && SUBSET(s, matroid_span(m, b)) \226\134\146 matroid_dim(m, s) == n
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 t : (A) -> Bool, SUBSET(s, matroid_set(m)) && SUBSET(t, matroid_set(m)) && matroid_span(m, s) == matroid_span(m, t) \226\134\146 matroid_dim(m, s) == matroid_dim(m, t)
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 x : A, SUBSET(s, matroid_set(m)) && IN(x, matroid_span(m, s)) \226\134\146 matroid_span(m, INSERT(x, s)) == matroid_span(m, s)
      #|  \226\136\128 m : Matroid[A], matroid_finite_dimensional(m) == (\226\136\131 b : (A) -> Bool, HAS_SIZE(b, matroid_dimension(m)) && matroid_basis(m, b))
      #|  SUBSET((s : (A) -> Bool), matroid_set((m : Matroid[A])))
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, matroid_finite_dim(m, s) == (SUBSET(s, matroid_set(m)) && (\226\136\131 b : (A) -> Bool, HAS_SIZE(b, matroid_dim(m, s)) && SUBSET(b, matroid_span(m, s)) && matroid_independent(m, b) && matroid_span(m, b) == matroid_span(m, s)))
      #|  SUBSET((s : (A) -> Bool), matroid_set((m : Matroid[A])))
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, matroid_finite_dim(m, s) == (SUBSET(s, matroid_set(m)) && (\226\136\131 b : (A) -> Bool, HAS_SIZE(b, matroid_dim(m, s)) && SUBSET(b, s) && matroid_independent(m, b) && matroid_span(m, b) == matroid_span(m, s)))
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 b : (A) -> Bool, SUBSET(b, s) && FINITE(b) && matroid_independent(m, b) && SUBSET(s, matroid_span(m, b)) \226\134\146 matroid_dim(m, s) == CARD(b)
      #|  \226\136\128 m : Matroid[A], \226\136\128 b : (A) -> Bool, FINITE(b) && matroid_independent(m, b) \226\134\146 matroid_dim(m, b) == CARD(b)
      #|  (c : (A) -> Bool)
      #|  CARD((c : (A) -> Bool))
      #|  (c : (A) -> Bool)
      #|  \226\136\128 m : Matroid[A], \226\136\128 b : (A) -> Bool, \226\136\128 n : Num, SUBSET(b, matroid_set(m)) && SUBSET(matroid_set(m), matroid_span(m, b)) && FINITE(b) && CARD(b) <= n \226\134\146 matroid_dimension(m) <= n
      #|  \226\136\128 m : Matroid[A], \226\136\128 b : (A) -> Bool, \226\136\128 n : Num, SUBSET(b, matroid_set(m)) && SUBSET(matroid_set(m), matroid_span(m, b)) && FINITE(b) && CARD(b) <= n \226\134\146 matroid_finite_dimensional(m) && matroid_dimension(m) <= n
      #|  (c : (A) -> Bool)
      #|  (s : (A) -> Bool)
      #|  (m : Matroid[A])
      #|  (b : (A) -> Bool)
      #|  (c : (A) -> Bool)
      #|  (m : Matroid[A])
      #|  (c : (A) -> Bool)
      #|  SUBSET((s : (A) -> Bool), matroid_set((m : Matroid[A])))
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 b : (A) -> Bool, \226\136\128 n : Num, FINITE(b) && CARD(b) <= n && SUBSET(b, matroid_set(m)) && SUBSET(s, matroid_span(m, b)) \226\134\146 matroid_dim(m, s) <= n
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 b : (A) -> Bool, \226\136\128 n : Num, FINITE(b) && CARD(b) <= n && SUBSET(b, matroid_set(m)) && SUBSET(s, matroid_span(m, b)) \226\134\146 matroid_finite_dim(m, s) && matroid_dim(m, s) <= n
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 b : (A) -> Bool, FINITE(b) && SUBSET(b, matroid_set(m)) && SUBSET(s, matroid_span(m, b)) \226\134\146 matroid_dim(m, s) <= CARD(b)
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, FINITE(s) && SUBSET(s, matroid_set(m)) \226\134\146 matroid_dim(m, s) <= CARD(s)
      #|  \226\136\128 m : Matroid[A], \226\136\128 b : (A) -> Bool, matroid_finite_dimensional(m) && matroid_independent(m, b) \226\134\146 FINITE(b) && CARD(b) <= matroid_dimension(m)
      #|  \226\136\128 m : Matroid[A], \226\136\128 b : (A) -> Bool, \226\136\128 n : Num, matroid_finite_dimensional(m) && matroid_independent(m, b) && n <= CARD(b) \226\134\146 n <= matroid_dimension(m)
      #|  \226\136\128 m : Matroid[A], \226\136\128 b : (A) -> Bool, matroid_finite_dimensional(m) && matroid_independent(m, b) \226\134\146 CARD(b) <= matroid_dimension(m)
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 b : (A) -> Bool, matroid_finite_dim(m, s) && matroid_independent(m, b) && SUBSET(b, s) \226\134\146 FINITE(b) && CARD(b) <= matroid_dim(m, s)
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 b : (A) -> Bool, \226\136\128 n : Num, matroid_finite_dim(m, s) && matroid_independent(m, b) && SUBSET(b, s) && n <= CARD(b) \226\134\146 n <= matroid_dim(m, s)
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 b : (A) -> Bool, matroid_finite_dim(m, s) && matroid_independent(m, b) && SUBSET(b, s) \226\134\146 CARD(b) <= matroid_dim(m, s)
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, matroid_finite_dim(m, s) && matroid_independent(m, s) \226\134\146 CARD(s) <= matroid_dim(m, s)
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, FINITE(s) && SUBSET(s, matroid_set(m)) \226\134\146 matroid_finite_dim(m, matroid_span(m, s))
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, matroid_finite_dim(m, s) && matroid_independent(m, s) \226\134\146 FINITE(s)
      #|  (t : (A) -> Bool)
      #|  (s : (A) -> Bool)
      #|  (m : Matroid[A])
      #|  (t : (A) -> Bool)
      #|  (s : (A) -> Bool)
      #|  submatroid((m : Matroid[A]), (s : (A) -> Bool))
      #|  ((p : Bool) \226\134\146 (q : Bool)) && ((r : Bool) \226\134\146 p) && (q \226\134\146 r) \226\134\146 p == r && q == r
      #|  (\226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, (SUBSET(s, matroid_set(m)) && FINITE(s) && matroid_dim(m, s) == CARD(s)) == (matroid_finite_dim(m, s) && matroid_independent(m, s))) && (\226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, (SUBSET(s, matroid_set(m)) && FINITE(s) && CARD(s) <= matroid_dim(m, s)) == (matroid_finite_dim(m, s) && matroid_independent(m, s)))
      #|  ({} : (A) -> Bool)
      #|  \226\136\128 m : Matroid[A], matroid_dim(m, {}) == 0
      #|  matroid_span((m : Matroid[A]), (b : (A) -> Bool))
      #|  INSERT((x : A), (b : (A) -> Bool))
      #|  (b : (A) -> Bool)
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 x : A, matroid_finite_dim(m, s) && IN(x, matroid_set(m)) \226\134\146 matroid_dim(m, INSERT(x, s)) == (if IN(x, matroid_span(m, s)) { matroid_dim(m, s) } else { matroid_dim(m, s) + 1 })
      #|  (t : (A) -> Bool)
      #|  (m : Matroid[A])
      #|  (b : (A) -> Bool)
      #|  (m : Matroid[A])
      #|  CARD((b : (A) -> Bool))
      #|  (b : (A) -> Bool)
      #|  (s : (A) -> Bool)
      #|  (m : Matroid[A])
      #|  (b : (A) -> Bool)
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 t : (A) -> Bool, SUBSET(s, t) && matroid_finite_dim(m, t) \226\134\146 matroid_dim(m, s) <= matroid_dim(m, t)
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 t : (A) -> Bool, SUBSET(s, matroid_span(m, t)) && matroid_finite_dim(m, t) \226\134\146 matroid_dim(m, s) <= matroid_dim(m, t)
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 t : (A) -> Bool, SUBSET(s, matroid_set(m)) && SUBSET(matroid_span(m, s), matroid_span(m, t)) && matroid_finite_dim(m, t) \226\134\146 matroid_dim(m, s) <= matroid_dim(m, t)
      #|  matroid_dim((m : Matroid[A]), matroid_span(m, (t : (A) -> Bool)))
      #|  (n : Num) < n + 1
      #|  matroid_dim((m : Matroid[A]), INSERT((a : A), (s : (A) -> Bool)))
      #|  IN((a : A), matroid_set((m : Matroid[A])))
      #|  matroid_finite_dim((m : Matroid[A]), (s : (A) -> Bool))
      #|  (a : A)
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 t : (A) -> Bool, SUBSET(s, matroid_set(m)) && PSUBSET(matroid_span(m, s), matroid_span(m, t)) && matroid_finite_dim(m, t) \226\134\146 matroid_dim(m, s) < matroid_dim(m, t)
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 t : (A) -> Bool, SUBSET(s, matroid_set(m)) && matroid_finite_dim(m, t) && SUBSET(matroid_span(m, s), matroid_span(m, t)) && matroid_dim(m, t) <= matroid_dim(m, s) \226\134\146 matroid_span(m, s) == matroid_span(m, t)
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 t : (A) -> Bool, SUBSET(s, matroid_set(m)) && matroid_finite_dim(m, t) && SUBSET(matroid_span(m, s), matroid_span(m, t)) && matroid_dim(m, s) == matroid_dim(m, t) \226\134\146 matroid_span(m, s) == matroid_span(m, t)
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 t : (A) -> Bool, matroid_finite_dim(m, t) && SUBSET(s, t) && matroid_dim(m, t) <= matroid_dim(m, s) \226\134\146 matroid_span(m, s) == matroid_span(m, t)
      #|  (b : (A) -> Bool)
      #|  (n : Num)
      #|  (b : (A) -> Bool)
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 n : Num, SUBSET(s, matroid_set(m)) && (matroid_finite_dim(m, s) \226\134\146 n <= matroid_dim(m, s)) \226\134\146 (\226\136\131 t : (A) -> Bool, SUBSET(t, s) && matroid_independent(m, t) && HAS_SIZE(t, n))
      #|  SUBSET((b : (A) -> Bool), matroid_set((m : Matroid[A])))
      #|  matroid_span((m : Matroid[A]), (b : (A) -> Bool))
      #|  (b : (A) -> Bool)
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 n : Num, SUBSET(s, matroid_set(m)) && (matroid_finite_dim(m, s) \226\134\146 n <= matroid_dim(m, s)) \226\134\146 (\226\136\131 t : (A) -> Bool, matroid_subspace(m, t) && SUBSET(t, matroid_span(m, s)) && matroid_finite_dim(m, t) && matroid_dim(m, t) == n)
      #|  (c : (A) -> Bool)
      #|  (d : (A) -> Bool)
      #|  (b : (A) -> Bool)
      #|  (n : Num)
      #|  (d : (A) -> Bool)
      #|  (b : (A) -> Bool)
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 n : Num, matroid_finite_dim(m, s) && matroid_dim(m, s) <= n && (matroid_finite_dimensional(m) \226\134\146 n <= matroid_dimension(m)) \226\134\146 (\226\136\131 b : (A) -> Bool, HAS_SIZE(b, n) && matroid_independent(m, b) && SUBSET(matroid_span(m, s), matroid_span(m, b)))
      #|  (t : (A) -> Bool)
      #|  \226\136\128 m : Matroid[A], \226\136\128 s : (A) -> Bool, \226\136\128 n : Num, matroid_finite_dim(m, s) && matroid_dim(m, s) <= n && (matroid_finite_dimensional(m) \226\134\146 n <= matroid_dimension(m)) \226\134\146 (\226\136\131 t : (A) -> Bool, matroid_finite_dim(m, t) && matroid_dim(m, t) == n && SUBSET(matroid_span(m, s), matroid_span(m, t)))
      #|matroid_tybij =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(matroid('A),bool),bool) (\a:matroid('A). ((#=:fun(matroid('A),fun(matroid('A),bool)) (#matroid:fun(prod(fun('A,bool),fun(fun('A,bool),fun('A,bool))),matroid('A)) (#dest_matroid:fun(matroid('A),prod(fun('A,bool),fun(fun('A,bool),fun('A,bool)))) a:matroid('A)))) a:matroid('A))))) (#forall:fun(fun(prod(fun('A,bool),fun(fun('A,bool),fun('A,bool))),bool),bool) (\r:prod(fun('A,bool),fun(fun('A,bool),fun('A,bool))). ((#=:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#FST:fun(prod(fun('A,bool),fun(fun('A,bool),fun('A,bool))),fun('A,bool)) r:prod(fun('A,bool),fun(fun('A,bool),fun('A,bool)))))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#SND:fun(prod(fun('A,bool),fun(fun('A,bool),fun('A,bool))),fun(fun('A,bool),fun('A,bool))) r:prod(fun('A,bool),fun(fun('A,bool),fun('A,bool)))) s:fun('A,bool))) (#FST:fun(prod(fun('A,bool),fun(fun('A,bool),fun('A,bool))),fun('A,bool)) r:prod(fun('A,bool),fun(fun('A,bool),fun('A,bool))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#FST:fun(prod(fun('A,bool),fun(fun('A,bool),fun('A,bool))),fun('A,bool)) r:prod(fun('A,bool),fun(fun('A,bool),fun('A,bool)))))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) ((#SND:fun(prod(fun('A,bool),fun(fun('A,bool),fun('A,bool))),fun(fun('A,bool),fun('A,bool))) r:prod(fun('A,bool),fun(fun('A,bool),fun('A,bool)))) s:fun('A,bool))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) t:fun('A,bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) t:fun('A,bool)) (#FST:fun(prod(fun('A,bool),fun(fun('A,bool),fun('A,bool))),fun('A,bool)) r:prod(fun('A,bool),fun(fun('A,bool),fun('A,bool))))))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#SND:fun(prod(fun('A,bool),fun(fun('A,bool),fun('A,bool))),fun(fun('A,bool),fun('A,bool))) r:prod(fun('A,bool),fun(fun('A,bool),fun('A,bool)))) s:fun('A,bool))) ((#SND:fun(prod(fun('A,bool),fun(fun('A,bool),fun('A,bool))),fun(fun('A,bool),fun('A,bool))) r:prod(fun('A,bool),fun(fun('A,bool),fun('A,bool)))) t:fun('A,bool))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#FST:fun(prod(fun('A,bool),fun(fun('A,bool),fun('A,bool))),fun('A,bool)) r:prod(fun('A,bool),fun(fun('A,bool),fun('A,bool)))))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#SND:fun(prod(fun('A,bool),fun(fun('A,bool),fun('A,bool))),fun(fun('A,bool),fun('A,bool))) r:prod(fun('A,bool),fun(fun('A,bool),fun('A,bool)))) ((#SND:fun(prod(fun('A,bool),fun(fun('A,bool),fun('A,bool))),fun(fun('A,bool),fun('A,bool))) r:prod(fun('A,bool),fun(fun('A,bool),fun('A,bool)))) s:fun('A,bool)))) ((#SND:fun(prod(fun('A,bool),fun(fun('A,bool),fun('A,bool))),fun(fun('A,bool),fun('A,bool))) r:prod(fun('A,bool),fun(fun('A,bool),fun('A,bool)))) s:fun('A,bool))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#FST:fun(prod(fun('A,bool),fun(fun('A,bool),fun('A,bool))),fun('A,bool)) r:prod(fun('A,bool),fun(fun('A,bool),fun('A,bool)))))) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) ((#SND:fun(prod(fun('A,bool),fun(fun('A,bool),fun('A,bool))),fun(fun('A,bool),fun('A,bool))) r:prod(fun('A,bool),fun(fun('A,bool),fun('A,bool)))) s:fun('A,bool))))) (#?:fun(fun(fun('A,bool),bool),bool) (\s':fun('A,bool). ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) s':fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s':fun('A,bool)) s:fun('A,bool))) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) ((#SND:fun(prod(fun('A,bool),fun(fun('A,bool),fun('A,bool))),fun(fun('A,bool),fun('A,bool))) r:prod(fun('A,bool),fun(fun('A,bool),fun('A,bool)))) s':fun('A,bool))))))))))))) (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('A,bool),bool) (\y:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#FST:fun(prod(fun('A,bool),fun(fun('A,bool),fun('A,bool))),fun('A,bool)) r:prod(fun('A,bool),fun(fun('A,bool),fun('A,bool)))))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) (#FST:fun(prod(fun('A,bool),fun(fun('A,bool),fun('A,bool))),fun('A,bool)) r:prod(fun('A,bool),fun(fun('A,bool),fun('A,bool)))))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) y:'A) ((#SND:fun(prod(fun('A,bool),fun(fun('A,bool),fun('A,bool))),fun(fun('A,bool),fun('A,bool))) r:prod(fun('A,bool),fun(fun('A,bool),fun('A,bool)))) ((#INSERT:fun('A,fun(fun('A,bool),fun('A,bool))) x:'A) s:fun('A,bool))))) (#~:fun(bool,bool) ((#IN:fun('A,fun(fun('A,bool),bool)) y:'A) ((#SND:fun(prod(fun('A,bool),fun(fun('A,bool),fun('A,bool))),fun(fun('A,bool),fun('A,bool))) r:prod(fun('A,bool),fun(fun('A,bool),fun('A,bool)))) s:fun('A,bool)))))))) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) ((#SND:fun(prod(fun('A,bool),fun(fun('A,bool),fun('A,bool))),fun(fun('A,bool),fun('A,bool))) r:prod(fun('A,bool),fun(fun('A,bool),fun('A,bool)))) ((#INSERT:fun('A,fun(fun('A,bool),fun('A,bool))) y:'A) s:fun('A,bool))))))))))))))))) ((#=:fun(prod(fun('A,bool),fun(fun('A,bool),fun('A,bool))),fun(prod(fun('A,bool),fun(fun('A,bool),fun('A,bool))),bool)) (#dest_matroid:fun(matroid('A),prod(fun('A,bool),fun(fun('A,bool),fun('A,bool)))) (#matroid:fun(prod(fun('A,bool),fun(fun('A,bool),fun('A,bool))),matroid('A)) r:prod(fun('A,bool),fun(fun('A,bool),fun('A,bool)))))) r:prod(fun('A,bool),fun(fun('A,bool),fun('A,bool))))))))
      #|matroid_set =  |- ((#=:fun(fun(matroid('A),fun('A,bool)),fun(fun(matroid('A),fun('A,bool)),bool)) #matroid_set:fun(matroid('A),fun('A,bool))) (\m:matroid('A). (#FST:fun(prod(fun('A,bool),fun(fun('A,bool),fun('A,bool))),fun('A,bool)) (#dest_matroid:fun(matroid('A),prod(fun('A,bool),fun(fun('A,bool),fun('A,bool)))) m:matroid('A)))))
      #|matroid_span =  |- ((#=:fun(fun(matroid('A),fun(fun('A,bool),fun('A,bool))),fun(fun(matroid('A),fun(fun('A,bool),fun('A,bool))),bool)) #matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool)))) (\m:matroid('A). (#SND:fun(prod(fun('A,bool),fun(fun('A,bool),fun('A,bool))),fun(fun('A,bool),fun('A,bool))) (#dest_matroid:fun(matroid('A),prod(fun('A,bool),fun(fun('A,bool),fun('A,bool)))) m:matroid('A)))))
      #|MATROID_SPAN_SUBSET =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool))) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A))))))))
      #|MATROID_SPAN_SUPERSET =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool))))))))
      #|MATROID_SPAN_MONO =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) t:fun('A,bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) t:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A))))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) t:fun('A,bool))))))))))
      #|MATROID_SPAN_SPAN =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool)))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool))))))))
      #|MATROID_SPAN_FINITARY =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool))))) (#?:fun(fun(fun('A,bool),bool),bool) (\s':fun('A,bool). ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) s':fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s':fun('A,bool)) s:fun('A,bool))) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s':fun('A,bool))))))))))))))
      #|MATROID_SPAN_EXCHANGE =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('A,bool),bool) (\y:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) y:'A) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) ((#INSERT:fun('A,fun(fun('A,bool),fun('A,bool))) x:'A) s:fun('A,bool))))) (#~:fun(bool,bool) ((#IN:fun('A,fun(fun('A,bool),bool)) y:'A) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool)))))))) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) ((#INSERT:fun('A,fun(fun('A,bool),fun('A,bool))) y:'A) s:fun('A,bool)))))))))))))
      #|MATROID_SPAN_INC =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) s:fun('A,bool)))) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool))))))))))
      #|SUBSET_MATROID_SPAN =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) t:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A))))) ((#=:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) t:fun('A,bool)))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) t:fun('A,bool)))))))))))
      #|MATROID_SPAN_MINIMAL =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) t:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) t:fun('A,bool))))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) t:fun('A,bool))))))))))
      #|MATROID_SPAN_SET =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))))
      #|MATROID_SPAN_EQ =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) t:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A))))) ((#=:fun(bool,fun(bool,bool)) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) t:fun('A,bool)))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) t:fun('A,bool)))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) t:fun('A,bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool))))))))))))
      #|MATROID_SPAN_EQ_SET =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#=:fun(bool,fun(bool,bool)) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool))) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool)))))))))
      #|MATROID_SPAN_SUBSET_EQ =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) t:fun('A,bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) t:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A))))) ((#=:fun(bool,fun(bool,bool)) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) t:fun('A,bool)))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) t:fun('A,bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool)))))))))))
      #|MATROID_SPAN_INTER_SUBSET =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) t:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A))))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) ((#INTER:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) s:fun('A,bool)) t:fun('A,bool)))) ((#INTER:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) t:fun('A,bool)))))))))))
      #|MATROID_SPAN_UNION =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) t:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A))))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) ((#UNION:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) s:fun('A,bool)) t:fun('A,bool)))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) ((#UNION:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) t:fun('A,bool))))))))))))
      #|MATROID_SPAN_UNION_LEFT =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) t:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A))))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) ((#UNION:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) s:fun('A,bool)) t:fun('A,bool)))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) ((#UNION:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool))) t:fun('A,bool)))))))))))
      #|MATROID_SPAN_UNION_RIGHT =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) t:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A))))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) ((#UNION:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) s:fun('A,bool)) t:fun('A,bool)))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) ((#UNION:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) s:fun('A,bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) t:fun('A,bool))))))))))))
      #|MATROID_SPAN_UNION_SUBSET =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) t:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A))))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#UNION:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) t:fun('A,bool)))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) ((#UNION:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) s:fun('A,bool)) t:fun('A,bool)))))))))))
      #|MATROID_SPAN_EXCHANGE_DELETE =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun('A,bool),bool) (\a:'A. (#forall:fun(fun('A,bool),bool) (\b:'A. (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) b:'A) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) a:'A) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool)))) (#~:fun(bool,bool) ((#IN:fun('A,fun(fun('A,bool),bool)) a:'A) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) ((#DELETE:fun(fun('A,bool),fun('A,fun('A,bool))) s:fun('A,bool)) b:'A)))))))) ((#IN:fun('A,fun(fun('A,bool),bool)) b:'A) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) ((#INSERT:fun('A,fun(fun('A,bool),fun('A,bool))) a:'A) ((#DELETE:fun(fun('A,bool),fun('A,fun('A,bool))) s:fun('A,bool)) b:'A)))))))))))))
      #|MATROID_SPAN_UNION_EQ =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) t:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A))))) ((#=:fun(bool,fun(bool,bool)) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) ((#UNION:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) s:fun('A,bool)) t:fun('A,bool)))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) t:fun('A,bool)))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) t:fun('A,bool)))))))))))
      #|MATROID_SPAN_INSERT_EQ =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A))))) ((#=:fun(bool,fun(bool,bool)) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) ((#INSERT:fun('A,fun(fun('A,bool),fun('A,bool))) x:'A) s:fun('A,bool)))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool)))) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool)))))))))))
      #|MATROID_SPAN_DELETE_EQ =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) s:fun('A,bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A))))) ((#=:fun(bool,fun(bool,bool)) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) ((#DELETE:fun(fun('A,bool),fun('A,fun('A,bool))) s:fun('A,bool)) x:'A))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool)))) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) ((#DELETE:fun(fun('A,bool),fun('A,fun('A,bool))) s:fun('A,bool)) x:'A)))))))))))
      #|MATROID_SPAN_TRANS =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('A,bool),bool) (\y:'A. (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool)))) ((#IN:fun('A,fun(fun('A,bool),bool)) y:'A) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) ((#INSERT:fun('A,fun(fun('A,bool),fun('A,bool))) x:'A) s:fun('A,bool))))))) ((#IN:fun('A,fun(fun('A,bool),bool)) y:'A) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool))))))))))))
      #|MATROID_SPAN_FINITARY_GEN =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\k:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) k:fun('A,bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) k:fun('A,bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool)))))) (#?:fun(fun(fun('A,bool),bool),bool) (\s':fun('A,bool). ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) s':fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s':fun('A,bool)) s:fun('A,bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) k:fun('A,bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s':fun('A,bool))))))))))))))
      #|MATROID_SPAN_FINITARY_MINIMAL =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool))))) (#?:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) t:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) t:fun('A,bool)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) t:fun('A,bool)))) (#forall:fun(fun(fun('A,bool),bool),bool) (\t':fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#PSUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) t':fun('A,bool)) t:fun('A,bool))) (#~:fun(bool,bool) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) t':fun('A,bool)))))))))))))))))))
      #|matroid_spanning =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). ((#=:fun(bool,fun(bool,bool)) ((#matroid_spanning:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool))) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))))))))
      #|matroid_independent =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#=:fun(bool,fun(bool,bool)) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) s:fun('A,bool))) (#~:fun(bool,bool) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) ((#DELETE:fun(fun('A,bool),fun('A,fun('A,bool))) s:fun('A,bool)) x:'A)))))))))))))
      #|matroid_basis =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#=:fun(bool,fun(bool,bool)) ((#matroid_basis:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_spanning:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))))))))
      #|matroid_dependent =  |- ((#=:fun(bool,fun(bool,bool)) ((#matroid_dependent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) (#~:fun(bool,bool) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool)))))
      #|MATROID_SPANNING_IMP_SUBSET =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#matroid_spanning:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A))))))))
      #|MATROID_INDEPENDENT_IMP_SUBSET =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A))))))))
      #|MATROID_DEPENDENT_IMP_SUBSET =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#matroid_dependent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A))))))))
      #|MATROID_BASIS_IMP_SUBSET =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#matroid_basis:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A))))))))
      #|MATROID_SPANNING_ALT =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#=:fun(bool,fun(bool,bool)) ((#matroid_spanning:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool)))))))))
      #|MATROID_SPANNING_SET =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). ((#matroid_spanning:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))))
      #|MATROID_INDEPENDENT =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#=:fun(bool,fun(bool,bool)) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) (#~:fun(bool,bool) ((#matroid_dependent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool)))))))))
      #|MATROID_DEPENDENT =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#=:fun(bool,fun(bool,bool)) ((#matroid_dependent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) (#?:fun(fun('A,bool),bool) (\x:'A. ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) s:fun('A,bool))) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) ((#DELETE:fun(fun('A,bool),fun('A,fun('A,bool))) s:fun('A,bool)) x:'A))))))))))))
      #|MATROID_INDEPENDENT_EMPTY =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) #EMPTY:fun('A,bool))))
      #|MATROID_INDEPENDENT_MONO =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) t:fun('A,bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) t:fun('A,bool)))) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool)))))))))
      #|MATROID_INDEPENDENT_FINITARY =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#=:fun(bool,fun(bool,bool)) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) t:fun('A,bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) t:fun('A,bool)) s:fun('A,bool)))) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) t:fun('A,bool)))))))))))
      #|MATROID_DEPENDENT_FINITARY =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#=:fun(bool,fun(bool,bool)) ((#matroid_dependent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) (#?:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) t:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) t:fun('A,bool)) s:fun('A,bool))) ((#matroid_dependent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) t:fun('A,bool))))))))))))
      #|MATROID_INDEPENDENT_INSERT =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\a:'A. ((#=:fun(bool,fun(bool,bool)) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) ((#INSERT:fun('A,fun(fun('A,bool),fun('A,bool))) a:'A) s:fun('A,bool)))) (((#COND:fun(bool,fun(bool,fun(bool,bool))) ((#IN:fun('A,fun(fun('A,bool),bool)) a:'A) s:fun('A,bool))) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) a:'A) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) (#~:fun(bool,bool) ((#IN:fun('A,fun(fun('A,bool),bool)) a:'A) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool))))))))))))))
      #|MATROID_SPAN_PSUBSET_INDEPENDENT =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#PSUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) t:fun('A,bool))) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) t:fun('A,bool)))) ((#PSUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) t:fun('A,bool))))))))))
      #|MATROID_SPAN_PSUBSET_EXPLICIT =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#PSUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) t:fun('A,bool))) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) t:fun('A,bool)))) (#?:fun(fun('A,bool),bool) (\a:'A. ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) a:'A) t:fun('A,bool))) (#~:fun(bool,bool) ((#IN:fun('A,fun(fun('A,bool),bool)) a:'A) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool))))))))))))))
      #|MATROID_SPANNING_SUBSET_INDEPENDENT =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) t:fun('A,bool)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) t:fun('A,bool)))))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) t:fun('A,bool)))))))))
      #|MATROID_SPANNING_PSUBSET_INDEPENDENT =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). (#~:fun(bool,bool) ((#/\:fun(bool,fun(bool,bool)) ((#PSUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) t:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_spanning:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) t:fun('A,bool)))))))))))
      #|MATROID_MAXIMAL_INDEPENDENT_SUBSET_SPAN =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) t:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) t:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) (#forall:fun(fun(fun('A,bool),bool),bool) (\s':fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#PSUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) s':fun('A,bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s':fun('A,bool)) t:fun('A,bool)))) (#~:fun(bool,bool) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s':fun('A,bool)))))))))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) t:fun('A,bool))))))))))
      #|MATROID_BASIS_EQ_MAXIMAL_INDEPENDENT =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#=:fun(bool,fun(bool,bool)) ((#matroid_basis:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) (#forall:fun(fun(fun('A,bool),bool),bool) (\s':fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#PSUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) s':fun('A,bool))) (#~:fun(bool,bool) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s':fun('A,bool))))))))))))
      #|MATROID_BASIS_EQ_MINIMAL_SPANNING =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#=:fun(bool,fun(bool,bool)) ((#matroid_basis:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_spanning:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) (#forall:fun(fun(fun('A,bool),bool),bool) (\s':fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#PSUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s':fun('A,bool)) s:fun('A,bool))) (#~:fun(bool,bool) ((#matroid_spanning:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s':fun('A,bool))))))))))))
      #|MATROID_INDEPENDENT_CHAIN =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun(fun('A,bool),bool),bool),bool) (\c:fun(fun('A,bool),bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) s:fun('A,bool)) c:fun(fun('A,bool),bool))) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool)))))) (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) s:fun('A,bool)) c:fun(fun('A,bool),bool))) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) t:fun('A,bool)) c:fun(fun('A,bool),bool)))) ((#\/:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) t:fun('A,bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) t:fun('A,bool)) s:fun('A,bool)))))))))) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) (#UNIONS:fun(fun(fun('A,bool),bool),fun('A,bool)) c:fun(fun('A,bool),bool))))))))
      #|MATROID_SPAN_CHAIN =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun(fun('A,bool),bool),bool),bool) (\c:fun(fun('A,bool),bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(fun(fun('A,bool),bool),fun(fun(fun('A,bool),bool),bool)) c:fun(fun('A,bool),bool)) #EMPTY:fun(fun('A,bool),bool)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) s:fun('A,bool)) c:fun(fun('A,bool),bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A))))))) (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) s:fun('A,bool)) c:fun(fun('A,bool),bool))) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) t:fun('A,bool)) c:fun(fun('A,bool),bool)))) ((#\/:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) t:fun('A,bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) t:fun('A,bool)) s:fun('A,bool))))))))))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) (#UNIONS:fun(fun(fun('A,bool),bool),fun('A,bool)) c:fun(fun('A,bool),bool)))) (#UNIONS:fun(fun(fun('A,bool),bool),fun('A,bool)) (#GSPEC:fun(fun(fun('A,bool),bool),fun(fun('A,bool),bool)) (\GEN%PVAR%1:fun('A,bool). (#?:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (((#SETSPEC:fun(fun('A,bool),fun(bool,fun(fun('A,bool),bool))) GEN%PVAR%1:fun('A,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) s:fun('A,bool)) c:fun(fun('A,bool),bool))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool))))))))))))))
      #|MATROID_INTERMEDIATE_SPAN =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) t:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) t:fun('A,bool)))))) (#?:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) b:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) b:fun('A,bool)) ((#UNION:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) s:fun('A,bool)) t:fun('A,bool)))) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) b:fun('A,bool))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) b:fun('A,bool))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) t:fun('A,bool)))))))))))))))
      #|MATROID_INTERMEDIATE_BASIS =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#matroid_spanning:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) t:fun('A,bool)))) (#?:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) b:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) b:fun('A,bool)) ((#UNION:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) s:fun('A,bool)) t:fun('A,bool)))) ((#matroid_basis:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) b:fun('A,bool)))))))))))))
      #|MATROID_INDEPENDENT_EXTENDS_TO_BASIS =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) (#?:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) b:fun('A,bool))) ((#matroid_basis:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) b:fun('A,bool))))))))))
      #|MATROID_BASIS_EXISTS =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#?:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). ((#matroid_basis:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) b:fun('A,bool))))))
      #|MATROID_SPANNING_CONTAINS_BASIS =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#matroid_spanning:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) (#?:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) b:fun('A,bool)) s:fun('A,bool))) ((#matroid_basis:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) b:fun('A,bool))))))))))
      #|MATROID_SPAN_DEPENDENCE =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A))))) ((#=:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool)))) ((#\/:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) s:fun('A,bool))) (#?:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) t:fun('A,bool)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) t:fun('A,bool))) ((#matroid_dependent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) ((#INSERT:fun('A,fun(fun('A,bool),fun('A,bool))) x:'A) t:fun('A,bool))))))))))))))))
      #|MATROID_STEINITZ_EXCHANGE =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) t:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) t:fun('A,bool))))))) (#?:fun(fun(fun('A,bool),bool),bool) (\t':fun('A,bool). ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) t':fun('A,bool)) t:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#HAS_SIZE:fun(fun('A,bool),fun(num,bool)) t':fun('A,bool)) (#CARD:fun(fun('A,bool),num) s:fun('A,bool)))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) ((#UNION:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) ((#DIFF:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) t:fun('A,bool)) t':fun('A,bool))) s:fun('A,bool)))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) t:fun('A,bool))))))))))))))
      #|MATROID_INDEPENDENT_CARD_LE_SPAN_FINITE =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) t:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) t:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) t:fun('A,bool))))))) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) s:fun('A,bool))) ((#<=:fun(num,fun(num,bool)) (#CARD:fun(fun('A,bool),num) s:fun('A,bool))) (#CARD:fun(fun('A,bool),num) t:fun('A,bool)))))))))))
      #|MATROID_EQ_SPANS_FINITE =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) t:fun('A,bool))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) t:fun('A,bool)))))) ((#=:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) s:fun('A,bool))) (#FINITE:fun(fun('A,bool),bool) t:fun('A,bool))))))))))
      #|MATROID_EQ_SPANS_SIZE =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) t:fun('A,bool))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) t:fun('A,bool)))))) ((#=:fun(bool,fun(bool,bool)) ((#HAS_SIZE:fun(fun('A,bool),fun(num,bool)) s:fun('A,bool)) n:num)) ((#HAS_SIZE:fun(fun('A,bool),fun(num,bool)) t:fun('A,bool)) n:num)))))))))))
      #|MATROID_BASES_FINITE =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_basis:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#matroid_basis:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) t:fun('A,bool)))) ((#=:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) s:fun('A,bool))) (#FINITE:fun(fun('A,bool),bool) t:fun('A,bool))))))))))
      #|MATROID_BASES_SIZE =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_basis:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#matroid_basis:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) t:fun('A,bool)))) ((#=:fun(bool,fun(bool,bool)) ((#HAS_SIZE:fun(fun('A,bool),fun(num,bool)) s:fun('A,bool)) n:num)) ((#HAS_SIZE:fun(fun('A,bool),fun(num,bool)) t:fun('A,bool)) n:num)))))))))))
      #|MATROID_INDEPENDENT_CARD_LE_SPAN =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) t:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) t:fun('A,bool)))))) ((#<=_c:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) t:fun('A,bool)))))))))
      #|MATROID_INDEPENDENT_CARD_LE_SPANNING =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#matroid_spanning:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) t:fun('A,bool)))) ((#<=_c:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) t:fun('A,bool)))))))))
      #|MATROID_EQ_SPANS_CARD_EQ =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) t:fun('A,bool))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) t:fun('A,bool)))))) ((#=_c:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) t:fun('A,bool)))))))))
      #|MATROID_BASES_CARD_EQ =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_basis:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#matroid_basis:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) t:fun('A,bool)))) ((#=_c:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) t:fun('A,bool)))))))))
      #|MATROID_INDEPENDENT_SPANNING_FINITE =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_spanning:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) t:fun('A,bool))) (#FINITE:fun(fun('A,bool),bool) t:fun('A,bool))))) (#FINITE:fun(fun('A,bool),bool) s:fun('A,bool)))))))))
      #|MATROID_DEPENDENT_FINITARY_MINIMAL =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#matroid_dependent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) (#?:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) t:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) t:fun('A,bool)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_dependent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) t:fun('A,bool))) (#forall:fun(fun(fun('A,bool),bool),bool) (\t':fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#PSUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) t':fun('A,bool)) t:fun('A,bool))) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) t':fun('A,bool)))))))))))))))
      #|MATROID_MINIMALLY_DEPENDENT =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#PSUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) t:fun('A,bool)) s:fun('A,bool))) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) t:fun('A,bool)))))) ((#=:fun(bool,fun(bool,bool)) ((#matroid_dependent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) #EMPTY:fun('A,bool)))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) (#forall:fun(fun('A,bool),bool) (\a:'A. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) a:'A) s:fun('A,bool))) ((#IN:fun('A,fun(fun('A,bool),bool)) a:'A) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) ((#DELETE:fun(fun('A,bool),fun('A,fun('A,bool))) s:fun('A,bool)) a:'A))))))))))))))
      #|MATROID_MINIMALLY_DEPENDENT_SUBSET =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#matroid_dependent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) (#?:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) t:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) t:fun('A,bool)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_dependent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) t:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) t:fun('A,bool)) #EMPTY:fun('A,bool)))) (#forall:fun(fun('A,bool),bool) (\a:'A. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) a:'A) t:fun('A,bool))) ((#IN:fun('A,fun(fun('A,bool),bool)) a:'A) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) ((#DELETE:fun(fun('A,bool),fun('A,fun('A,bool))) t:fun('A,bool)) a:'A)))))))))))))))))
      #|matroid_subspace =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#=:fun(bool,fun(bool,bool)) ((#matroid_subspace:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool))) s:fun('A,bool))))))))
      #|MATROID_SUBSPACE_IMP_SUBSET =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#matroid_subspace:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A))))))))
      #|MATROID_SUBSPACE_SET =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). ((#matroid_subspace:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))))
      #|MATROID_SUBSPACE_SPAN =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#matroid_subspace:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool))))))))
      #|MATROID_SUBSPACE =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#=:fun(bool,fun(bool,bool)) ((#matroid_subspace:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool))) s:fun('A,bool))))))))
      #|MATROID_SUBSPACE_INTERS =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun(fun('A,bool),bool),bool),bool) (\f:fun(fun('A,bool),bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(fun(fun('A,bool),bool),fun(fun(fun('A,bool),bool),bool)) f:fun(fun('A,bool),bool)) #EMPTY:fun(fun('A,bool),bool)))) (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) s:fun('A,bool)) f:fun(fun('A,bool),bool))) ((#matroid_subspace:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))))))) ((#matroid_subspace:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) (#INTERS:fun(fun(fun('A,bool),bool),fun('A,bool)) f:fun(fun('A,bool),bool))))))))
      #|MATROID_SUBSPACE_INTER =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_subspace:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#matroid_subspace:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) t:fun('A,bool)))) ((#matroid_subspace:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) ((#INTER:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) s:fun('A,bool)) t:fun('A,bool))))))))))
      #|MATROID_SPAN_INTER_SPANS =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) t:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A))))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) ((#INTER:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) t:fun('A,bool))))) ((#INTER:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) t:fun('A,bool)))))))))))
      #|MATROID_SUBSPACE_CHAIN =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun(fun('A,bool),bool),bool),bool) (\c:fun(fun('A,bool),bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(fun(fun('A,bool),bool),fun(fun(fun('A,bool),bool),bool)) c:fun(fun('A,bool),bool)) #EMPTY:fun(fun('A,bool),bool)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) s:fun('A,bool)) c:fun(fun('A,bool),bool))) ((#matroid_subspace:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool)))))) (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) s:fun('A,bool)) c:fun(fun('A,bool),bool))) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) t:fun('A,bool)) c:fun(fun('A,bool),bool)))) ((#\/:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) t:fun('A,bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) t:fun('A,bool)) s:fun('A,bool))))))))))) ((#matroid_subspace:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) (#UNIONS:fun(fun(fun('A,bool),bool),fun('A,bool)) c:fun(fun('A,bool),bool))))))))
      #|MATROID_SPAN_SUBSPACE =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) b:fun('A,bool)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) b:fun('A,bool)))) ((#matroid_subspace:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) b:fun('A,bool))) s:fun('A,bool)))))))))
      #|MATROID_SPAN_EQ_SELF =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#=:fun(bool,fun(bool,bool)) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool))) s:fun('A,bool))) ((#matroid_subspace:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))))))))
      #|MATROID_SPAN_OF_SUBSPACE =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#matroid_subspace:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool))) s:fun('A,bool)))))))
      #|MATROID_SPAN_SUBSET_SUBSPACE =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) t:fun('A,bool))) ((#matroid_subspace:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) t:fun('A,bool)))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool))) t:fun('A,bool)))))))))
      #|submatroid =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). ((#=:fun(matroid('A),fun(matroid('A),bool)) ((#submatroid:fun(matroid('A),fun(fun('A,bool),matroid('A))) m:matroid('A)) s:fun('A,bool))) (#matroid:fun(prod(fun('A,bool),fun(fun('A,bool),fun('A,bool))),matroid('A)) ((#,:fun(fun('A,bool),fun(fun(fun('A,bool),fun('A,bool)),prod(fun('A,bool),fun(fun('A,bool),fun('A,bool))))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) ((#INTER:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A))) s:fun('A,bool)))) (#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)))))))))
      #|SUBMATROID_GEN =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) ((#submatroid:fun(matroid('A),fun(fun('A,bool),matroid('A))) m:matroid('A)) s:fun('A,bool)))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) ((#INTER:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A))) s:fun('A,bool))))))))) (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#=:fun(fun(fun('A,bool),fun('A,bool)),fun(fun(fun('A,bool),fun('A,bool)),bool)) (#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) ((#submatroid:fun(matroid('A),fun(fun('A,bool),matroid('A))) m:matroid('A)) s:fun('A,bool)))) (#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A))))))))
      #|SUBMATROID =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#matroid_subspace:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) ((#submatroid:fun(matroid('A),fun(fun('A,bool),matroid('A))) m:matroid('A)) s:fun('A,bool)))) s:fun('A,bool)))))))) (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#=:fun(fun(fun('A,bool),fun('A,bool)),fun(fun(fun('A,bool),fun('A,bool)),bool)) (#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) ((#submatroid:fun(matroid('A),fun(fun('A,bool),matroid('A))) m:matroid('A)) s:fun('A,bool)))) (#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A))))))))
      #|SUBMATROID_SPAN =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#=:fun(matroid('A),fun(matroid('A),bool)) ((#submatroid:fun(matroid('A),fun(fun('A,bool),matroid('A))) m:matroid('A)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool)))) ((#submatroid:fun(matroid('A),fun(fun('A,bool),matroid('A))) m:matroid('A)) s:fun('A,bool))))))))
      #|SUBMATROID_SUBSET =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) ((#submatroid:fun(matroid('A),fun(fun('A,bool),matroid('A))) m:matroid('A)) s:fun('A,bool)))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool))))))))) (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#=:fun(fun(fun('A,bool),fun('A,bool)),fun(fun(fun('A,bool),fun('A,bool)),bool)) (#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) ((#submatroid:fun(matroid('A),fun(fun('A,bool),matroid('A))) m:matroid('A)) s:fun('A,bool)))) (#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A))))))))
      #|SUBMATROID_SET =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). ((#=:fun(matroid('A),fun(matroid('A),bool)) ((#submatroid:fun(matroid('A),fun(fun('A,bool),matroid('A))) m:matroid('A)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) m:matroid('A))))
      #|MATROID_INDEPENDENT_SUBMATROID =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#=:fun(bool,fun(bool,bool)) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) ((#submatroid:fun(matroid('A),fun(fun('A,bool),matroid('A))) m:matroid('A)) s:fun('A,bool))) b:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) b:fun('A,bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool)))) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) b:fun('A,bool)))))))))))
      #|MATROID_SPANNING_SUBMATROID =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#=:fun(bool,fun(bool,bool)) ((#matroid_spanning:fun(matroid('A),fun(fun('A,bool),bool)) ((#submatroid:fun(matroid('A),fun(fun('A,bool),matroid('A))) m:matroid('A)) s:fun('A,bool))) b:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) b:fun('A,bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool)))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) b:fun('A,bool))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool))))))))))))
      #|MATROID_SPANNING_SUBMATROID_SELF =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#matroid_spanning:fun(matroid('A),fun(fun('A,bool),bool)) ((#submatroid:fun(matroid('A),fun(fun('A,bool),matroid('A))) m:matroid('A)) s:fun('A,bool))) s:fun('A,bool)))))))
      #|MATROID_BASIS_SUBMATROID =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#=:fun(bool,fun(bool,bool)) ((#matroid_basis:fun(matroid('A),fun(fun('A,bool),bool)) ((#submatroid:fun(matroid('A),fun(fun('A,bool),matroid('A))) m:matroid('A)) s:fun('A,bool))) b:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) b:fun('A,bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool)))) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) b:fun('A,bool))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) b:fun('A,bool))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool)))))))))))))
      #|MATROID_SUBSET_CONTAINS_BASIS =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) (#?:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) b:fun('A,bool)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) b:fun('A,bool))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) b:fun('A,bool))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool))))))))))))
      #|MATROID_STEINITZ_EXCHANGE_FINITE =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) t:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) t:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) t:fun('A,bool))))))) (#?:fun(fun(fun('A,bool),bool),bool) (\t':fun('A,bool). ((#/\:fun(bool,fun(bool,bool)) ((#HAS_SIZE:fun(fun('A,bool),fun(num,bool)) t':fun('A,bool)) (#CARD:fun(fun('A,bool),num) t:fun('A,bool)))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) t':fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) t':fun('A,bool)) ((#UNION:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) s:fun('A,bool)) t:fun('A,bool)))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) t':fun('A,bool))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) t:fun('A,bool)))))))))))))))
      #|MATROID_STEINITZ_EXCHANGE_ALT =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) t:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) t:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) t:fun('A,bool))))))) (#?:fun(fun(fun('A,bool),bool),bool) (\t':fun('A,bool). ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) t':fun('A,bool)) t:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) ((#+:fun(num,fun(num,num)) (#CARD:fun(fun('A,bool),num) t':fun('A,bool))) (#CARD:fun(fun('A,bool),num) s:fun('A,bool)))) (#CARD:fun(fun('A,bool),num) t:fun('A,bool)))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) ((#UNION:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) s:fun('A,bool)) t':fun('A,bool)))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) t:fun('A,bool))))))))))))))
      #|matroid_finite_dimensional =  |- ((#=:fun(bool,fun(bool,bool)) (#matroid_finite_dimensional:fun(matroid('A),bool) m:matroid('A))) (#?:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) b:fun('A,bool))) ((#matroid_spanning:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) b:fun('A,bool))))))
      #|matroid_dimension =  |- ((#=:fun(num,fun(num,bool)) (#matroid_dimension:fun(matroid('A),num) m:matroid('A))) (#@:fun(fun(num,bool),num) (\n:num. (#forall:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#matroid_basis:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) b:fun('A,bool))) ((#HAS_SIZE:fun(fun('A,bool),fun(num,bool)) b:fun('A,bool)) n:num)))))))
      #|matroid_finite_dim =  |- ((#=:fun(bool,fun(bool,bool)) ((#matroid_finite_dim:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) (#matroid_finite_dimensional:fun(matroid('A),bool) ((#submatroid:fun(matroid('A),fun(fun('A,bool),matroid('A))) m:matroid('A)) s:fun('A,bool)))))
      #|matroid_dim =  |- ((#=:fun(num,fun(num,bool)) ((#matroid_dim:fun(matroid('A),fun(fun('A,bool),num)) m:matroid('A)) s:fun('A,bool))) (#matroid_dimension:fun(matroid('A),num) ((#submatroid:fun(matroid('A),fun(fun('A,bool),matroid('A))) m:matroid('A)) s:fun('A,bool))))
      #|MATROID_FINITE_DIM_IMP_SUBSET =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#matroid_finite_dim:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A))))))))
      #|MATROID_FINITE_DIM_SET =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). ((#=:fun(bool,fun(bool,bool)) ((#matroid_finite_dim:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) (#matroid_finite_dimensional:fun(matroid('A),bool) m:matroid('A)))))
      #|MATROID_DIM_SET =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). ((#=:fun(num,fun(num,bool)) ((#matroid_dim:fun(matroid('A),fun(fun('A,bool),num)) m:matroid('A)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) (#matroid_dimension:fun(matroid('A),num) m:matroid('A)))))
      #|MATROID_FINITE_DIM_SPAN_EQ =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#=:fun(bool,fun(bool,bool)) ((#matroid_finite_dim:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#matroid_finite_dim:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool)))))))))
      #|MATROID_FINITE_DIM_SPAN =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#=:fun(bool,fun(bool,bool)) ((#matroid_finite_dim:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool)))) ((#matroid_finite_dim:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))))))))
      #|MATROID_DIM_SPAN =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#=:fun(num,fun(num,bool)) ((#matroid_dim:fun(matroid('A),fun(fun('A,bool),num)) m:matroid('A)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool)))) ((#matroid_dim:fun(matroid('A),fun(fun('A,bool),num)) m:matroid('A)) s:fun('A,bool))))))))
      #|MATROID_FINITE_DIMENSIONAL =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). ((#=:fun(bool,fun(bool,bool)) (#matroid_finite_dimensional:fun(matroid('A),bool) m:matroid('A))) (#?:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) b:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) b:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) b:fun('A,bool))))))))))
      #|MATROID_FINITE_DIMENSIONAL_BASIS =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). ((#=:fun(bool,fun(bool,bool)) (#matroid_finite_dimensional:fun(matroid('A),bool) m:matroid('A))) (#?:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) b:fun('A,bool))) ((#matroid_basis:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) b:fun('A,bool))))))))
      #|MATROID_FINITE_DIMENSIONAL_CONTAINS_BASIS =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#matroid_finite_dimensional:fun(matroid('A),bool) m:matroid('A))) ((#matroid_spanning:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool)))) (#?:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) b:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) b:fun('A,bool)) s:fun('A,bool))) ((#matroid_basis:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) b:fun('A,bool)))))))))))
      #|MATROID_FINITE_DIMENSIONAL_ANY =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#matroid_basis:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) b:fun('A,bool))) ((#=:fun(bool,fun(bool,bool)) (#matroid_finite_dimensional:fun(matroid('A),bool) m:matroid('A))) (#FINITE:fun(fun('A,bool),bool) b:fun('A,bool))))))))
      #|MATROID_FINITE_DIM =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#=:fun(bool,fun(bool,bool)) ((#matroid_finite_dim:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) (#?:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) b:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) b:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) b:fun('A,bool))))))))))))
      #|MATROID_FINITE_DIM_SUBSET =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#=:fun(bool,fun(bool,bool)) ((#matroid_finite_dim:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) (#?:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) b:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) b:fun('A,bool)) s:fun('A,bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) b:fun('A,bool)))))))))))))
      #|MATROID_FINITE_DIM_BASIS =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#=:fun(bool,fun(bool,bool)) ((#matroid_finite_dim:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) (#?:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) b:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) b:fun('A,bool)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) b:fun('A,bool))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) b:fun('A,bool))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool))))))))))))))
      #|MATROID_FINITE_DIMENSIONAL_DIM =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#matroid_finite_dimensional:fun(matroid('A),bool) m:matroid('A))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A))))) ((#matroid_finite_dim:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool)))))))
      #|FINITE_IMP_MATROID_FINITE_DIM =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) s:fun('A,bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A))))) ((#matroid_finite_dim:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool)))))))
      #|MATROID_FINITE_DIM_FINITE =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) s:fun('A,bool))) ((#=:fun(bool,fun(bool,bool)) ((#matroid_finite_dim:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))))))))
      #|MATROID_FINITE_DIM_EMPTY =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). ((#matroid_finite_dim:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) #EMPTY:fun('A,bool))))
      #|MATROID_FINITE_DIM_MONO =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_finite_dim:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) t:fun('A,bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) t:fun('A,bool)))) ((#matroid_finite_dim:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool)))))))))
      #|MATROID_FINITE_DIM_UNION =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#=:fun(bool,fun(bool,bool)) ((#matroid_finite_dim:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) ((#UNION:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) s:fun('A,bool)) t:fun('A,bool)))) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_finite_dim:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#matroid_finite_dim:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) t:fun('A,bool))))))))))
      #|MATROID_FINITE_DIM_INSERT =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\x:'A. ((#=:fun(bool,fun(bool,bool)) ((#matroid_finite_dim:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) ((#INSERT:fun('A,fun(fun('A,bool),fun('A,bool))) x:'A) s:fun('A,bool)))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#matroid_finite_dim:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))))))))))
      #|MATROID_DIMENSION_ALT =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). ((#=:fun(num,fun(num,bool)) (#matroid_dimension:fun(matroid('A),num) m:matroid('A))) (#@:fun(fun(num,bool),num) (\n:num. (#?:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). ((#/\:fun(bool,fun(bool,bool)) ((#matroid_basis:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) b:fun('A,bool))) ((#HAS_SIZE:fun(fun('A,bool),fun(num,bool)) b:fun('A,bool)) n:num)))))))))
      #|MATROID_DIM_BASIS =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#=:fun(num,fun(num,bool)) ((#matroid_dim:fun(matroid('A),fun(fun('A,bool),num)) m:matroid('A)) s:fun('A,bool))) (#@:fun(fun(num,bool),num) (\n:num. (#?:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) b:fun('A,bool)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) b:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) b:fun('A,bool))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool)))) ((#HAS_SIZE:fun(fun('A,bool),fun(num,bool)) b:fun('A,bool)) n:num))))))))))))))
      #|MATROID_DIM_ALT =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#=:fun(num,fun(num,bool)) ((#matroid_dim:fun(matroid('A),fun(fun('A,bool),num)) m:matroid('A)) s:fun('A,bool))) (#@:fun(fun(num,bool),num) (\n:num. (#?:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) b:fun('A,bool)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) b:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) b:fun('A,bool)))) ((#HAS_SIZE:fun(fun('A,bool),fun(num,bool)) b:fun('A,bool)) n:num))))))))))))))
      #|MATROID_DIMENSION_UNIQUE =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_basis:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) b:fun('A,bool))) ((#HAS_SIZE:fun(fun('A,bool),fun(num,bool)) b:fun('A,bool)) n:num))) ((#=:fun(num,fun(num,bool)) (#matroid_dimension:fun(matroid('A),num) m:matroid('A))) n:num))))))))
      #|MATROID_DIMENSION_EQ_CARD =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_basis:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) b:fun('A,bool))) (#FINITE:fun(fun('A,bool),bool) b:fun('A,bool)))) ((#=:fun(num,fun(num,bool)) (#matroid_dimension:fun(matroid('A),num) m:matroid('A))) (#CARD:fun(fun('A,bool),num) b:fun('A,bool))))))))
      #|MATROID_DIM_UNIQUE_ALT =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) b:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#/\:fun(bool,fun(bool,bool)) ((#HAS_SIZE:fun(fun('A,bool),fun(num,bool)) b:fun('A,bool)) n:num)) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) b:fun('A,bool))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) b:fun('A,bool))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool)))))))) ((#=:fun(num,fun(num,bool)) ((#matroid_dim:fun(matroid('A),fun(fun('A,bool),num)) m:matroid('A)) s:fun('A,bool))) n:num))))))))))
      #|MATROID_DIM_UNIQUE =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) b:fun('A,bool)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#HAS_SIZE:fun(fun('A,bool),fun(num,bool)) b:fun('A,bool)) n:num)) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) b:fun('A,bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) b:fun('A,bool))))))) ((#=:fun(num,fun(num,bool)) ((#matroid_dim:fun(matroid('A),fun(fun('A,bool),num)) m:matroid('A)) s:fun('A,bool))) n:num))))))))))
      #|MATROID_SPAN_DIM_EQ =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) t:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) t:fun('A,bool)))))) ((#=:fun(num,fun(num,bool)) ((#matroid_dim:fun(matroid('A),fun(fun('A,bool),num)) m:matroid('A)) s:fun('A,bool))) ((#matroid_dim:fun(matroid('A),fun(fun('A,bool),num)) m:matroid('A)) t:fun('A,bool))))))))))
      #|MATROID_SPAN_INSERT_REFL =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool))))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) ((#INSERT:fun('A,fun(fun('A,bool),fun('A,bool))) x:'A) s:fun('A,bool)))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool))))))))))
      #|MATROID_BASIS_EXISTS_DIMENSION =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). ((#=:fun(bool,fun(bool,bool)) (#matroid_finite_dimensional:fun(matroid('A),bool) m:matroid('A))) (#?:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). ((#/\:fun(bool,fun(bool,bool)) ((#HAS_SIZE:fun(fun('A,bool),fun(num,bool)) b:fun('A,bool)) (#matroid_dimension:fun(matroid('A),num) m:matroid('A)))) ((#matroid_basis:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) b:fun('A,bool))))))))
      #|MATROID_BASIS_EXISTS_DIM =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#=:fun(bool,fun(bool,bool)) ((#matroid_finite_dim:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) (#?:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). ((#/\:fun(bool,fun(bool,bool)) ((#HAS_SIZE:fun(fun('A,bool),fun(num,bool)) b:fun('A,bool)) ((#matroid_dim:fun(matroid('A),fun(fun('A,bool),num)) m:matroid('A)) s:fun('A,bool)))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) b:fun('A,bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool)))) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) b:fun('A,bool))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) b:fun('A,bool))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool))))))))))))))
      #|MATROID_CONTAINS_BASIS_DIM =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#=:fun(bool,fun(bool,bool)) ((#matroid_finite_dim:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) (#?:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). ((#/\:fun(bool,fun(bool,bool)) ((#HAS_SIZE:fun(fun('A,bool),fun(num,bool)) b:fun('A,bool)) ((#matroid_dim:fun(matroid('A),fun(fun('A,bool),num)) m:matroid('A)) s:fun('A,bool)))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) b:fun('A,bool)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) b:fun('A,bool))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) b:fun('A,bool))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool))))))))))))))
      #|MATROID_DIM_EQ_CARD_GEN =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) b:fun('A,bool)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) b:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) b:fun('A,bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) b:fun('A,bool))))))) ((#=:fun(num,fun(num,bool)) ((#matroid_dim:fun(matroid('A),fun(fun('A,bool),num)) m:matroid('A)) s:fun('A,bool))) (#CARD:fun(fun('A,bool),num) b:fun('A,bool))))))))))
      #|MATROID_DIM_EQ_CARD =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) b:fun('A,bool))) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) b:fun('A,bool)))) ((#=:fun(num,fun(num,bool)) ((#matroid_dim:fun(matroid('A),fun(fun('A,bool),num)) m:matroid('A)) b:fun('A,bool))) (#CARD:fun(fun('A,bool),num) b:fun('A,bool))))))))
      #|MATROID_DIMENSION_LE =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) b:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) b:fun('A,bool)))) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) b:fun('A,bool))) ((#<=:fun(num,fun(num,bool)) (#CARD:fun(fun('A,bool),num) b:fun('A,bool))) n:num))))) ((#<=:fun(num,fun(num,bool)) (#matroid_dimension:fun(matroid('A),num) m:matroid('A))) n:num))))))))
      #|MATROID_DIMENSION_FINITE_LE =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) b:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) b:fun('A,bool)))) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) b:fun('A,bool))) ((#<=:fun(num,fun(num,bool)) (#CARD:fun(fun('A,bool),num) b:fun('A,bool))) n:num))))) ((#/\:fun(bool,fun(bool,bool)) (#matroid_finite_dimensional:fun(matroid('A),bool) m:matroid('A))) ((#<=:fun(num,fun(num,bool)) (#matroid_dimension:fun(matroid('A),num) m:matroid('A))) n:num)))))))))
      #|MATROID_DIM_LE =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) b:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#CARD:fun(fun('A,bool),num) b:fun('A,bool))) n:num)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) b:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) b:fun('A,bool))))))) ((#<=:fun(num,fun(num,bool)) ((#matroid_dim:fun(matroid('A),fun(fun('A,bool),num)) m:matroid('A)) s:fun('A,bool))) n:num))))))))))
      #|MATROID_DIM_FINITE_LE =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) b:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#CARD:fun(fun('A,bool),num) b:fun('A,bool))) n:num)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) b:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) b:fun('A,bool))))))) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_finite_dim:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#<=:fun(num,fun(num,bool)) ((#matroid_dim:fun(matroid('A),fun(fun('A,bool),num)) m:matroid('A)) s:fun('A,bool))) n:num)))))))))))
      #|MATROID_DIM_LE_CARD_GEN =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) b:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) b:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) b:fun('A,bool)))))) ((#<=:fun(num,fun(num,bool)) ((#matroid_dim:fun(matroid('A),fun(fun('A,bool),num)) m:matroid('A)) s:fun('A,bool))) (#CARD:fun(fun('A,bool),num) b:fun('A,bool))))))))))
      #|MATROID_DIM_LE_CARD =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) s:fun('A,bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A))))) ((#<=:fun(num,fun(num,bool)) ((#matroid_dim:fun(matroid('A),fun(fun('A,bool),num)) m:matroid('A)) s:fun('A,bool))) (#CARD:fun(fun('A,bool),num) s:fun('A,bool))))))))
      #|MATROID_DIMENSION_GE_FINITE_CARD =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#matroid_finite_dimensional:fun(matroid('A),bool) m:matroid('A))) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) b:fun('A,bool)))) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) b:fun('A,bool))) ((#<=:fun(num,fun(num,bool)) (#CARD:fun(fun('A,bool),num) b:fun('A,bool))) (#matroid_dimension:fun(matroid('A),num) m:matroid('A)))))))))
      #|MATROID_DIMENSION_GE =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#matroid_finite_dimensional:fun(matroid('A),bool) m:matroid('A))) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) b:fun('A,bool))) ((#<=:fun(num,fun(num,bool)) n:num) (#CARD:fun(fun('A,bool),num) b:fun('A,bool)))))) ((#<=:fun(num,fun(num,bool)) n:num) (#matroid_dimension:fun(matroid('A),num) m:matroid('A))))))))))
      #|MATROID_DIMENSION_GE_CARD =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#matroid_finite_dimensional:fun(matroid('A),bool) m:matroid('A))) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) b:fun('A,bool)))) ((#<=:fun(num,fun(num,bool)) (#CARD:fun(fun('A,bool),num) b:fun('A,bool))) (#matroid_dimension:fun(matroid('A),num) m:matroid('A))))))))
      #|MATROID_DIM_GE_FINITE_CARD =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_finite_dim:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) b:fun('A,bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) b:fun('A,bool)) s:fun('A,bool))))) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) b:fun('A,bool))) ((#<=:fun(num,fun(num,bool)) (#CARD:fun(fun('A,bool),num) b:fun('A,bool))) ((#matroid_dim:fun(matroid('A),fun(fun('A,bool),num)) m:matroid('A)) s:fun('A,bool)))))))))))
      #|MATROID_DIM_GE =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_finite_dim:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) b:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) b:fun('A,bool)) s:fun('A,bool))) ((#<=:fun(num,fun(num,bool)) n:num) (#CARD:fun(fun('A,bool),num) b:fun('A,bool))))))) ((#<=:fun(num,fun(num,bool)) n:num) ((#matroid_dim:fun(matroid('A),fun(fun('A,bool),num)) m:matroid('A)) s:fun('A,bool))))))))))))
      #|MATROID_DIM_GE_CARD_GEN =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_finite_dim:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) b:fun('A,bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) b:fun('A,bool)) s:fun('A,bool))))) ((#<=:fun(num,fun(num,bool)) (#CARD:fun(fun('A,bool),num) b:fun('A,bool))) ((#matroid_dim:fun(matroid('A),fun(fun('A,bool),num)) m:matroid('A)) s:fun('A,bool))))))))))
      #|MATROID_DIM_GE_CARD =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_finite_dim:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool)))) ((#<=:fun(num,fun(num,bool)) (#CARD:fun(fun('A,bool),num) s:fun('A,bool))) ((#matroid_dim:fun(matroid('A),fun(fun('A,bool),num)) m:matroid('A)) s:fun('A,bool))))))))
      #|FINITE_IMP_MATROID_FINITE_DIM_SPAN =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) s:fun('A,bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A))))) ((#matroid_finite_dim:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool))))))))
      #|MATROID_INDEPENDENT_IMP_FINITE =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_finite_dim:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool)))) (#FINITE:fun(fun('A,bool),bool) s:fun('A,bool)))))))
      #|MATROID_DIM_EQ_FINITE_CARD_EQ =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#=:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) s:fun('A,bool))) ((#=:fun(num,fun(num,bool)) ((#matroid_dim:fun(matroid('A),fun(fun('A,bool),num)) m:matroid('A)) s:fun('A,bool))) (#CARD:fun(fun('A,bool),num) s:fun('A,bool)))))) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_finite_dim:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))))))))
      #|MATROID_DIM_GE_FINITE_CARD_EQ =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#=:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) s:fun('A,bool))) ((#<=:fun(num,fun(num,bool)) (#CARD:fun(fun('A,bool),num) s:fun('A,bool))) ((#matroid_dim:fun(matroid('A),fun(fun('A,bool),num)) m:matroid('A)) s:fun('A,bool)))))) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_finite_dim:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))))))))
      #|MATROID_DIM_EMPTY =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). ((#=:fun(num,fun(num,bool)) ((#matroid_dim:fun(matroid('A),fun(fun('A,bool),num)) m:matroid('A)) #EMPTY:fun('A,bool))) (#NUMERAL:fun(num,num) #_0:num))))
      #|MATROID_DIM_INSERT =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_finite_dim:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A))))) ((#=:fun(num,fun(num,bool)) ((#matroid_dim:fun(matroid('A),fun(fun('A,bool),num)) m:matroid('A)) ((#INSERT:fun('A,fun(fun('A,bool),fun('A,bool))) x:'A) s:fun('A,bool)))) (((#COND:fun(bool,fun(num,fun(num,num))) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool)))) ((#matroid_dim:fun(matroid('A),fun(fun('A,bool),num)) m:matroid('A)) s:fun('A,bool))) ((#+:fun(num,fun(num,num)) ((#matroid_dim:fun(matroid('A),fun(fun('A,bool),num)) m:matroid('A)) s:fun('A,bool))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))))
      #|MATROID_DIM_SUBSET =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) t:fun('A,bool))) ((#matroid_finite_dim:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) t:fun('A,bool)))) ((#<=:fun(num,fun(num,bool)) ((#matroid_dim:fun(matroid('A),fun(fun('A,bool),num)) m:matroid('A)) s:fun('A,bool))) ((#matroid_dim:fun(matroid('A),fun(fun('A,bool),num)) m:matroid('A)) t:fun('A,bool))))))))))
      #|MATROID_DIM_SUBSET_ALT =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) t:fun('A,bool)))) ((#matroid_finite_dim:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) t:fun('A,bool)))) ((#<=:fun(num,fun(num,bool)) ((#matroid_dim:fun(matroid('A),fun(fun('A,bool),num)) m:matroid('A)) s:fun('A,bool))) ((#matroid_dim:fun(matroid('A),fun(fun('A,bool),num)) m:matroid('A)) t:fun('A,bool))))))))))
      #|MATROID_DIM_SPAN_SUBSET =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) t:fun('A,bool)))) ((#matroid_finite_dim:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) t:fun('A,bool))))) ((#<=:fun(num,fun(num,bool)) ((#matroid_dim:fun(matroid('A),fun(fun('A,bool),num)) m:matroid('A)) s:fun('A,bool))) ((#matroid_dim:fun(matroid('A),fun(fun('A,bool),num)) m:matroid('A)) t:fun('A,bool))))))))))
      #|MATROID_DIM_SPAN_PSUBSET =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#/\:fun(bool,fun(bool,bool)) ((#PSUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) t:fun('A,bool)))) ((#matroid_finite_dim:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) t:fun('A,bool))))) ((#<:fun(num,fun(num,bool)) ((#matroid_dim:fun(matroid('A),fun(fun('A,bool),num)) m:matroid('A)) s:fun('A,bool))) ((#matroid_dim:fun(matroid('A),fun(fun('A,bool),num)) m:matroid('A)) t:fun('A,bool))))))))))
      #|MATROID_DIM_SPAN_EQ_GEN =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_finite_dim:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) t:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) t:fun('A,bool)))) ((#<=:fun(num,fun(num,bool)) ((#matroid_dim:fun(matroid('A),fun(fun('A,bool),num)) m:matroid('A)) t:fun('A,bool))) ((#matroid_dim:fun(matroid('A),fun(fun('A,bool),num)) m:matroid('A)) s:fun('A,bool))))))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) t:fun('A,bool))))))))))
      #|MATROID_DIM_SPAN_EQ =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_finite_dim:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) t:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) t:fun('A,bool)))) ((#=:fun(num,fun(num,bool)) ((#matroid_dim:fun(matroid('A),fun(fun('A,bool),num)) m:matroid('A)) s:fun('A,bool))) ((#matroid_dim:fun(matroid('A),fun(fun('A,bool),num)) m:matroid('A)) t:fun('A,bool))))))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) t:fun('A,bool))))))))))
      #|MATROID_DIM_EQ_SPAN =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_finite_dim:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) t:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) t:fun('A,bool))) ((#<=:fun(num,fun(num,bool)) ((#matroid_dim:fun(matroid('A),fun(fun('A,bool),num)) m:matroid('A)) t:fun('A,bool))) ((#matroid_dim:fun(matroid('A),fun(fun('A,bool),num)) m:matroid('A)) s:fun('A,bool)))))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) t:fun('A,bool))))))))))
      #|MATROID_CHOOSE_SUBSET =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#==>:fun(bool,fun(bool,bool)) ((#matroid_finite_dim:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#<=:fun(num,fun(num,bool)) n:num) ((#matroid_dim:fun(matroid('A),fun(fun('A,bool),num)) m:matroid('A)) s:fun('A,bool)))))) (#?:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) t:fun('A,bool)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) t:fun('A,bool))) ((#HAS_SIZE:fun(fun('A,bool),fun(num,bool)) t:fun('A,bool)) n:num))))))))))))
      #|MATROID_CHOOSE_SUBSPACE =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (#matroid_set:fun(matroid('A),fun('A,bool)) m:matroid('A)))) ((#==>:fun(bool,fun(bool,bool)) ((#matroid_finite_dim:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#<=:fun(num,fun(num,bool)) n:num) ((#matroid_dim:fun(matroid('A),fun(fun('A,bool),num)) m:matroid('A)) s:fun('A,bool)))))) (#?:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#/\:fun(bool,fun(bool,bool)) ((#matroid_subspace:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) t:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) t:fun('A,bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool)))) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_finite_dim:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) t:fun('A,bool))) ((#=:fun(num,fun(num,bool)) ((#matroid_dim:fun(matroid('A),fun(fun('A,bool),num)) m:matroid('A)) t:fun('A,bool))) n:num)))))))))))))
      #|MATROID_LOWDIM_EXPAND_BASIS =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_finite_dim:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) ((#matroid_dim:fun(matroid('A),fun(fun('A,bool),num)) m:matroid('A)) s:fun('A,bool))) n:num)) ((#==>:fun(bool,fun(bool,bool)) (#matroid_finite_dimensional:fun(matroid('A),bool) m:matroid('A))) ((#<=:fun(num,fun(num,bool)) n:num) (#matroid_dimension:fun(matroid('A),num) m:matroid('A))))))) (#?:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). ((#/\:fun(bool,fun(bool,bool)) ((#HAS_SIZE:fun(fun('A,bool),fun(num,bool)) b:fun('A,bool)) n:num)) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_independent:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) b:fun('A,bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) b:fun('A,bool))))))))))))))
      #|MATROID_LOWDIM_EXPAND_DIMENSION =  |- (#forall:fun(fun(matroid('A),bool),bool) (\m:matroid('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#matroid_finite_dim:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) ((#matroid_dim:fun(matroid('A),fun(fun('A,bool),num)) m:matroid('A)) s:fun('A,bool))) n:num)) ((#==>:fun(bool,fun(bool,bool)) (#matroid_finite_dimensional:fun(matroid('A),bool) m:matroid('A))) ((#<=:fun(num,fun(num,bool)) n:num) (#matroid_dimension:fun(matroid('A),num) m:matroid('A))))))) (#?:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#/\:fun(bool,fun(bool,bool)) ((#matroid_finite_dim:fun(matroid('A),fun(fun('A,bool),bool)) m:matroid('A)) t:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) ((#matroid_dim:fun(matroid('A),fun(fun('A,bool),num)) m:matroid('A)) t:fun('A,bool))) n:num)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) s:fun('A,bool))) ((#matroid_span:fun(matroid('A),fun(fun('A,bool),fun('A,bool))) m:matroid('A)) t:fun('A,bool))))))))))))))
      #|types = matroid/1 tybit1/1 tybit0/1 finite_prod/2 finite_diff/2 finite_sum/2 cart/2 finite_image/1 int/0 real/0 hreal/0 nadd/0 char/0 list/1 option/1 sum/2 recspace/1 num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = matroid_dim matroid_finite_dim matroid_dimension matroid_finite_dimensional submatroid matroid_subspace matroid_dependent matroid_basis matroid_independent matroid_spanning matroid_span matroid_set dest_matroid matroid ^_c *_c +_c ordinal linseg inseg properly strictly antichain chain wqoset woset toset poset qoset fld superadmissible tailadmissible admissible CASEWISE PCROSS vector mktybit1 _100531 _dest_tybit1 _mk_tybit1 mktybit0 _100512 _dest_tybit0 _mk_tybit0 dest_finite_prod mk_finite_prod dest_finite_diff mk_finite_diff sndcart fstcart pastecart dest_finite_sum mk_finite_sum lambda $ dest_cart mk_cart dest_finite_image finite_index dimindex polynomial_function sum nsum isum product iproduct nproduct iterato iterate support monoidal neutral .. has_sup has_inf inf sup COUNTABLE >_c >=_c =_c <_c <=_c ARBITRARY INTERSECTION_OF UNION_OF pairwise list_of_set set_of_list disjoint_union product_map cartesian_product RESTRICTION EXTENSIONAL ARB CROSS HAS_SIZE CARD ITSET FINREC REST CHOICE BIJ SURJ INJ IMAGE INFINITE FINITE SING DISJOINT PSUBSET SUBSET DELETE DIFF INTERS INTER UNIONS UNION UNIV INSERT EMPTY SETSPEC GSPEC IN real_zpow prime num_lcm num_gcd num_coprime num_mod num_divides num_of_int int_lcm int_gcd int_coprime int_mod int_divides real_mod == rem div int_pow int_min int_max int_sgn int_abs int_mul int_sub int_add int_neg int_of_num int_gt int_ge int_lt int_le real_of_int int_of_real integer DECIMAL sqrt real_sgn real_min real_max real_div real_pow real_abs real_gt real_ge real_lt real_sub real_inv real_le real_mul real_add real_neg real_of_num dest_real mk_real treal_eq treal_inv treal_le treal_mul treal_add treal_neg treal_of_num hreal_inv hreal_le hreal_mul hreal_add hreal_of_num dest_hreal mk_hreal nadd_inv nadd_rinv nadd_mul nadd_add nadd_le nadd_of_num nadd_eq dest_nadd mk_nadd is_nadd dist ASCII _22943 _dest_char _mk_char list_of_seq PAIRWISE ALLPAIRS ZIP ITLIST2 ASSOC FILTER EL MAP2 ALL2 MEM ITLIST EX ALL NULL REPLICATE BUTLAST LAST MAP LENGTH REVERSE APPEND TL HD ISO CONS NIL _dest_list _mk_list SOME NONE _dest_option _mk_option OUTR OUTL INR INL _dest_sum _mk_sum FNIL FCONS CONSTR BOTTOM _dest_rec _mk_rec ZRECSPACE ZBOT ZCONSTR INJP INJF INJA INJN NUMRIGHT NUMLEFT NUMSUM NUMSND NUMFST NUMPAIR MEASURE WF minimal MOD DIV FACT - ODD EVEN MIN MAX > >= < <= EXP * + PRE BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 291
      #|Warning: inventing type variables
      #|counter_tyvar = zz_counter:'?1
      #|counter_genvar = _257662:bool
      #|
    ),
  )
}

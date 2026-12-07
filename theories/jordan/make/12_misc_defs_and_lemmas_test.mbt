// Jordan/misc_defs_and_lemmas.ml in its directory's load order: the test block of
// jordan/misc_defs_and_lemmas/misc_defs_and_lemmas_ref_test.mbt (tools/ocaml_ref/chain_test.py), with the same golden
// (tools/ocaml_ref/Jordan_misc_defs_and_lemmas_ref.expected).

///|
test "Jordan/misc_defs_and_lemmas matches Jordan/misc_defs_and_lemmas.ml" {
  @testkit.release_output()
  @misc_defs_and_lemmas.load()
  let log = @testkit.Log::new()
  log.capture_reports()
  for
    th in [
      "simp", "theorems", "ind_defs", "class", "trivia", "canon", "meson", "firstorder",
      "metis", "thecops", "quot", "impconv", "pair", "compute", "nums", "recursion",
      "arith", "wf", "calc_num", "normalizer", "grobner", "ind_types", "lists", "realax",
      "calc_int", "realarith", "real", "calc_rat", "int", "sets", "iterate", "cart",
      "define", "Library/analysis", "Library/transc", "Examples/polylog", "Jordan/tactics_refine",
      "Jordan/lib_ext", "Jordan/tactics_fix", "Jordan/parse_ext_override_interface",
      "Jordan/tactics_ext", "Jordan/num_ext_gcd", "Jordan/num_ext_nabs", "Jordan/real_ext_geom_series",
      "Rqe/num_calc_simp", "Jordan/real_ext", "Jordan/float", "Jordan/tactics_ext2",
      "Jordan/misc_defs_and_lemmas",
    ] {
    log.show_theory_output(th)
  }
  log.show_theory_trace("Jordan/misc_defs_and_lemmas")
  log.capture_stdout()
  // BEGIN generated theorem list
  log.attempt("dirac_delta", () => sthm(@misc_defs_and_lemmas.thm("dirac_delta")))
  log.attempt("min_num", () => sthm(@misc_defs_and_lemmas.thm("min_num")))
  log.attempt("min_least", () => sthm(@misc_defs_and_lemmas.thm("min_least")))
  log.attempt("max_real", () => sthm(@misc_defs_and_lemmas.thm("max_real")))
  log.attempt("min_real", () => sthm(@misc_defs_and_lemmas.thm("min_real")))
  log.attempt("deriv", () => sthm(@misc_defs_and_lemmas.thm("deriv")))
  log.attempt("deriv2", () => sthm(@misc_defs_and_lemmas.thm("deriv2")))
  log.attempt("square_le", () => sthm(@misc_defs_and_lemmas.thm("square_le")))
  log.attempt("max_num_sequence", () => {
    sthm(@misc_defs_and_lemmas.thm("max_num_sequence"))
  })
  log.attempt("REAL_INV_LT", () => sthm(@misc_defs_and_lemmas.thm("REAL_INV_LT")))
  log.attempt("REAL_MUL_NN", () => sthm(@misc_defs_and_lemmas.thm("REAL_MUL_NN")))
  log.attempt("ABS_SQUARE", () => sthm(@misc_defs_and_lemmas.thm("ABS_SQUARE")))
  log.attempt("ABS_SQUARE_LE", () => sthm(@misc_defs_and_lemmas.thm("ABS_SQUARE_LE")))
  log.attempt("twopow_eps", () => sthm(@misc_defs_and_lemmas.thm("twopow_eps")))
  log.attempt("prod_EXISTS", () => sthm(@misc_defs_and_lemmas.thm("prod_EXISTS")))
  log.attempt("prod_DEF", () => sthm(@misc_defs_and_lemmas.thm("prod_DEF")))
  log.attempt("prod", () => sthm(@misc_defs_and_lemmas.thm("prod")))
  log.attempt("PROD_TWO", () => sthm(@misc_defs_and_lemmas.thm("PROD_TWO")))
  log.attempt("ABS_PROD", () => sthm(@misc_defs_and_lemmas.thm("ABS_PROD")))
  log.attempt("PROD_EQ", () => sthm(@misc_defs_and_lemmas.thm("PROD_EQ")))
  log.attempt("PROD_POS", () => sthm(@misc_defs_and_lemmas.thm("PROD_POS")))
  log.attempt("PROD_POS_GEN", () => sthm(@misc_defs_and_lemmas.thm("PROD_POS_GEN")))
  log.attempt("PROD_ABS", () => sthm(@misc_defs_and_lemmas.thm("PROD_ABS")))
  log.attempt("PROD_ZERO", () => sthm(@misc_defs_and_lemmas.thm("PROD_ZERO")))
  log.attempt("PROD_MUL", () => sthm(@misc_defs_and_lemmas.thm("PROD_MUL")))
  log.attempt("PROD_CMUL", () => sthm(@misc_defs_and_lemmas.thm("PROD_CMUL")))
  log.attempt("IN_ELIM_THM'", () => sthm(@misc_defs_and_lemmas.thm("IN_ELIM_THM'")))
  log.attempt("SURJ_IMAGE", () => sthm(@misc_defs_and_lemmas.thm("SURJ_IMAGE")))
  log.attempt("SURJ_FINITE", () => sthm(@misc_defs_and_lemmas.thm("SURJ_FINITE")))
  log.attempt("BIJ_INVERSE", () => sthm(@misc_defs_and_lemmas.thm("BIJ_INVERSE")))
  log.attempt("UNIONS_INTERS", () => sthm(@misc_defs_and_lemmas.thm("UNIONS_INTERS")))
  log.attempt("INTERS_SUBSET", () => sthm(@misc_defs_and_lemmas.thm("INTERS_SUBSET")))
  log.attempt("sub_union", () => sthm(@misc_defs_and_lemmas.thm("sub_union")))
  log.attempt("IMAGE_SURJ", () => sthm(@misc_defs_and_lemmas.thm("IMAGE_SURJ")))
  log.attempt("SUBSET_PREIMAGE", () => {
    sthm(@misc_defs_and_lemmas.thm("SUBSET_PREIMAGE"))
  })
  log.attempt("UNIONS_INTER", () => sthm(@misc_defs_and_lemmas.thm("UNIONS_INTER")))
  log.attempt("UNIONS_SUBSET", () => sthm(@misc_defs_and_lemmas.thm("UNIONS_SUBSET")))
  log.attempt("SUBSET_INTER", () => sthm(@misc_defs_and_lemmas.thm("SUBSET_INTER")))
  log.attempt("EMPTY_EXISTS", () => sthm(@misc_defs_and_lemmas.thm("EMPTY_EXISTS")))
  log.attempt("UNIONS_UNIONS", () => sthm(@misc_defs_and_lemmas.thm("UNIONS_UNIONS")))
  log.attempt("UNIONS_IMAGE_UNIONS", () => {
    sthm(@misc_defs_and_lemmas.thm("UNIONS_IMAGE_UNIONS"))
  })
  log.attempt("INTERS_SUBSET2", () => {
    sthm(@misc_defs_and_lemmas.thm("INTERS_SUBSET2"))
  })
  log.attempt("INTERS_EMPTY", () => sthm(@misc_defs_and_lemmas.thm("INTERS_EMPTY")))
  log.attempt("preimage", () => sthm(@misc_defs_and_lemmas.thm("preimage")))
  log.attempt("in_preimage", () => sthm(@misc_defs_and_lemmas.thm("in_preimage")))
  log.attempt("supp", () => sthm(@misc_defs_and_lemmas.thm("supp")))
  log.attempt("func", () => sthm(@misc_defs_and_lemmas.thm("func")))
  log.attempt("reflexive", () => sthm(@misc_defs_and_lemmas.thm("reflexive")))
  log.attempt("symmetric", () => sthm(@misc_defs_and_lemmas.thm("symmetric")))
  log.attempt("transitive", () => sthm(@misc_defs_and_lemmas.thm("transitive")))
  log.attempt("equivalence_relation", () => {
    sthm(@misc_defs_and_lemmas.thm("equivalence_relation"))
  })
  log.attempt("partition_DEF", () => sthm(@misc_defs_and_lemmas.thm("partition_DEF")))
  log.attempt("DIFF_DIFF2", () => sthm(@misc_defs_and_lemmas.thm("DIFF_DIFF2")))
  log.attempt("GSPEC_THM", () => sthm(@misc_defs_and_lemmas.thm("GSPEC_THM")))
  log.attempt("CARD_GE_REFL", () => sthm(@misc_defs_and_lemmas.thm("CARD_GE_REFL")))
  log.attempt("FINITE_HAS_SIZE_LEMMA", () => {
    sthm(@misc_defs_and_lemmas.thm("FINITE_HAS_SIZE_LEMMA"))
  })
  log.attempt("NUM_COUNTABLE", () => sthm(@misc_defs_and_lemmas.thm("NUM_COUNTABLE")))
  log.attempt("NUM2_COUNTABLE", () => {
    sthm(@misc_defs_and_lemmas.thm("NUM2_COUNTABLE"))
  })
  log.attempt("COUNTABLE_UNIONS", () => {
    sthm(@misc_defs_and_lemmas.thm("COUNTABLE_UNIONS"))
  })
  log.attempt("COUNTABLE_IMAGE", () => {
    sthm(@misc_defs_and_lemmas.thm("COUNTABLE_IMAGE"))
  })
  log.attempt("COUNTABLE_CARD", () => {
    sthm(@misc_defs_and_lemmas.thm("COUNTABLE_CARD"))
  })
  log.attempt("COUNTABLE_NUMSEG", () => {
    sthm(@misc_defs_and_lemmas.thm("COUNTABLE_NUMSEG"))
  })
  log.attempt("FINITE_COUNTABLE", () => {
    sthm(@misc_defs_and_lemmas.thm("FINITE_COUNTABLE"))
  })
  log.attempt("num_infinite", () => sthm(@misc_defs_and_lemmas.thm("num_infinite")))
  log.attempt("num_SEG_UNION", () => sthm(@misc_defs_and_lemmas.thm("num_SEG_UNION")))
  log.attempt("num_above_infinite", () => {
    sthm(@misc_defs_and_lemmas.thm("num_above_infinite"))
  })
  log.attempt("INTER_FINITE", () => sthm(@misc_defs_and_lemmas.thm("INTER_FINITE")))
  log.attempt("num_above_finite", () => {
    sthm(@misc_defs_and_lemmas.thm("num_above_finite"))
  })
  log.attempt("SUBSET_SUC", () => sthm(@misc_defs_and_lemmas.thm("SUBSET_SUC")))
  log.attempt("SUBSET_SUC2", () => sthm(@misc_defs_and_lemmas.thm("SUBSET_SUC2")))
  log.attempt("INFINITE_PIGEONHOLE", () => {
    sthm(@misc_defs_and_lemmas.thm("INFINITE_PIGEONHOLE"))
  })
  log.attempt("real_FINITE", () => sthm(@misc_defs_and_lemmas.thm("real_FINITE")))
  log.attempt("UNIONS_DELETE", () => sthm(@misc_defs_and_lemmas.thm("UNIONS_DELETE")))
  log.attempt("SUPP", () => sthm(@misc_defs_and_lemmas.thm("SUPP")))
  log.attempt("FUN", () => sthm(@misc_defs_and_lemmas.thm("FUN")))
  log.attempt("compose", () => sthm(@misc_defs_and_lemmas.thm("compose")))
  log.attempt("COMP_ASSOC", () => sthm(@misc_defs_and_lemmas.thm("COMP_ASSOC")))
  log.attempt("COMP_INJ", () => sthm(@misc_defs_and_lemmas.thm("COMP_INJ")))
  log.attempt("COMP_SURJ", () => sthm(@misc_defs_and_lemmas.thm("COMP_SURJ")))
  log.attempt("COMP_BIJ", () => sthm(@misc_defs_and_lemmas.thm("COMP_BIJ")))
  log.attempt("INVERSE_FN", () => sthm(@misc_defs_and_lemmas.thm("INVERSE_FN")))
  log.attempt("INVERSE_DEF", () => sthm(@misc_defs_and_lemmas.thm("INVERSE_DEF")))
  log.attempt("INVERSE_BIJ", () => sthm(@misc_defs_and_lemmas.thm("INVERSE_BIJ")))
  log.attempt("INVERSE_XY", () => sthm(@misc_defs_and_lemmas.thm("INVERSE_XY")))
  log.attempt("FINITE_BIJ", () => sthm(@misc_defs_and_lemmas.thm("FINITE_BIJ")))
  log.attempt("FINITE_INJ", () => sthm(@misc_defs_and_lemmas.thm("FINITE_INJ")))
  log.attempt("FINITE_BIJ2", () => sthm(@misc_defs_and_lemmas.thm("FINITE_BIJ2")))
  log.attempt("BIJ_CARD", () => sthm(@misc_defs_and_lemmas.thm("BIJ_CARD")))
  log.attempt("PAIR_LEMMA", () => sthm(@misc_defs_and_lemmas.thm("PAIR_LEMMA")))
  log.attempt("CARD_SING", () => sthm(@misc_defs_and_lemmas.thm("CARD_SING")))
  log.attempt("FINITE_SING", () => sthm(@misc_defs_and_lemmas.thm("FINITE_SING")))
  log.attempt("NUM_INTRO", () => sthm(@misc_defs_and_lemmas.thm("NUM_INTRO")))
  log.attempt("DOMAIN_EMPTY", () => sthm(@misc_defs_and_lemmas.thm("DOMAIN_EMPTY")))
  log.attempt("DOMAIN_INSERT", () => sthm(@misc_defs_and_lemmas.thm("DOMAIN_INSERT")))
  log.attempt("CARD_DELETE_CHOICE", () => {
    sthm(@misc_defs_and_lemmas.thm("CARD_DELETE_CHOICE"))
  })
  log.attempt("FUN_SIZE", () => sthm(@misc_defs_and_lemmas.thm("FUN_SIZE")))
  log.attempt("drop0", () => sthm(@misc_defs_and_lemmas.thm("drop0")))
  log.attempt("drop1", () => sthm(@misc_defs_and_lemmas.thm("drop1")))
  log.attempt("drop2", () => sthm(@misc_defs_and_lemmas.thm("drop2")))
  log.attempt("drop3", () => sthm(@misc_defs_and_lemmas.thm("drop3")))
  log.attempt("part0", () => sthm(@misc_defs_and_lemmas.thm("part0")))
  log.attempt("part1", () => sthm(@misc_defs_and_lemmas.thm("part1")))
  log.attempt("part2", () => sthm(@misc_defs_and_lemmas.thm("part2")))
  log.attempt("part3", () => sthm(@misc_defs_and_lemmas.thm("part3")))
  log.attempt("part4", () => sthm(@misc_defs_and_lemmas.thm("part4")))
  log.attempt("part5", () => sthm(@misc_defs_and_lemmas.thm("part5")))
  log.attempt("part6", () => sthm(@misc_defs_and_lemmas.thm("part6")))
  log.attempt("part7", () => sthm(@misc_defs_and_lemmas.thm("part7")))
  log.attempt("euclid_scale", () => sthm(@misc_defs_and_lemmas.thm("euclid_scale")))
  log.attempt("euclid_neg", () => sthm(@misc_defs_and_lemmas.thm("euclid_neg")))
  log.attempt("euclid_plus", () => sthm(@misc_defs_and_lemmas.thm("euclid_plus")))
  log.attempt("euclid", () => sthm(@misc_defs_and_lemmas.thm("euclid")))
  log.attempt("euclidean", () => sthm(@misc_defs_and_lemmas.thm("euclidean")))
  log.attempt("euclid_minus", () => sthm(@misc_defs_and_lemmas.thm("euclid_minus")))
  log.attempt("euclid0", () => sthm(@misc_defs_and_lemmas.thm("euclid0")))
  log.attempt("coord", () => sthm(@misc_defs_and_lemmas.thm("coord")))
  log.attempt("dot", () => sthm(@misc_defs_and_lemmas.thm("dot")))
  log.attempt("norm", () => sthm(@misc_defs_and_lemmas.thm("norm")))
  log.attempt("d_euclid", () => sthm(@misc_defs_and_lemmas.thm("d_euclid")))
  log.attempt("sum_vector_EXISTS", () => {
    sthm(@misc_defs_and_lemmas.thm("sum_vector_EXISTS"))
  })
  log.attempt("sum_vector", () => sthm(@misc_defs_and_lemmas.thm("sum_vector")))
  log.attempt("mk_segment", () => sthm(@misc_defs_and_lemmas.thm("mk_segment")))
  log.attempt("mk_open_segment", () => {
    sthm(@misc_defs_and_lemmas.thm("mk_open_segment"))
  })
  log.attempt("convex", () => sthm(@misc_defs_and_lemmas.thm("convex")))
  log.attempt("convex_hull", () => sthm(@misc_defs_and_lemmas.thm("convex_hull")))
  log.attempt("affine_hull", () => sthm(@misc_defs_and_lemmas.thm("affine_hull")))
  log.attempt("mk_line", () => sthm(@misc_defs_and_lemmas.thm("mk_line")))
  log.attempt("affine", () => sthm(@misc_defs_and_lemmas.thm("affine")))
  log.attempt("affine_dim", () => sthm(@misc_defs_and_lemmas.thm("affine_dim")))
  log.attempt("collinear", () => sthm(@misc_defs_and_lemmas.thm("collinear")))
  log.attempt("coplanar", () => sthm(@misc_defs_and_lemmas.thm("coplanar")))
  log.attempt("line", () => sthm(@misc_defs_and_lemmas.thm("line")))
  log.attempt("plane", () => sthm(@misc_defs_and_lemmas.thm("plane")))
  log.attempt("space", () => sthm(@misc_defs_and_lemmas.thm("space")))
  log.attempt("mk_open_half_set", () => {
    sthm(@misc_defs_and_lemmas.thm("mk_open_half_set"))
  })
  log.attempt("mk_half_set", () => sthm(@misc_defs_and_lemmas.thm("mk_half_set")))
  log.attempt("mk_angle", () => sthm(@misc_defs_and_lemmas.thm("mk_angle")))
  log.attempt("mk_signed_angle", () => {
    sthm(@misc_defs_and_lemmas.thm("mk_signed_angle"))
  })
  log.attempt("mk_convex_cone", () => {
    sthm(@misc_defs_and_lemmas.thm("mk_convex_cone"))
  })
  log.attempt("packing", () => sthm(@misc_defs_and_lemmas.thm("packing")))
  log.attempt("saturated_packing", () => {
    sthm(@misc_defs_and_lemmas.thm("saturated_packing"))
  })
  log.attempt("cross_product3", () => {
    sthm(@misc_defs_and_lemmas.thm("cross_product3"))
  })
  log.attempt("triple_product", () => {
    sthm(@misc_defs_and_lemmas.thm("triple_product"))
  })
  log.attempt("mk_triangle", () => sthm(@misc_defs_and_lemmas.thm("mk_triangle")))
  log.attempt("mk_interior_triangle", () => {
    sthm(@misc_defs_and_lemmas.thm("mk_interior_triangle"))
  })
  log.attempt("mk_triangular_region", () => {
    sthm(@misc_defs_and_lemmas.thm("mk_triangular_region"))
  })
  log.attempt("metric_space", () => sthm(@misc_defs_and_lemmas.thm("metric_space")))
  log.attempt("set_translate", () => sthm(@misc_defs_and_lemmas.thm("set_translate")))
  log.attempt("set_scale", () => sthm(@misc_defs_and_lemmas.thm("set_scale")))
  log.attempt("mk_rectangle", () => sthm(@misc_defs_and_lemmas.thm("mk_rectangle")))
  log.attempt("one_vec", () => sthm(@misc_defs_and_lemmas.thm("one_vec")))
  log.attempt("mk_cube", () => sthm(@misc_defs_and_lemmas.thm("mk_cube")))
  log.attempt("inner_cube", () => sthm(@misc_defs_and_lemmas.thm("inner_cube")))
  log.attempt("outer_cube", () => sthm(@misc_defs_and_lemmas.thm("outer_cube")))
  log.attempt("inner_vol", () => sthm(@misc_defs_and_lemmas.thm("inner_vol")))
  log.attempt("outer_vol", () => sthm(@misc_defs_and_lemmas.thm("outer_vol")))
  log.attempt("euclid_bounded", () => {
    sthm(@misc_defs_and_lemmas.thm("euclid_bounded"))
  })
  log.attempt("vol", () => sthm(@misc_defs_and_lemmas.thm("vol")))
  log.attempt("SER_APPROX1", () => sthm(@misc_defs_and_lemmas.thm("SER_APPROX1")))
  log.attempt("SER_APPROX", () => sthm(@misc_defs_and_lemmas.thm("SER_APPROX")))
  log.attempt("PI_EST", () => sthm(@misc_defs_and_lemmas.thm("PI_EST")))
  log.attempt("pi_fun", () => sthm(@misc_defs_and_lemmas.thm("pi_fun")))
  log.attempt("pi_bound_fun", () => sthm(@misc_defs_and_lemmas.thm("pi_bound_fun")))
  log.attempt("PI_EST2", () => sthm(@misc_defs_and_lemmas.thm("PI_EST2")))
  log.attempt("GP16", () => sthm(@misc_defs_and_lemmas.thm("GP16")))
  log.attempt("GP16a", () => sthm(@misc_defs_and_lemmas.thm("GP16a")))
  log.attempt("PI_SER", () => sthm(@misc_defs_and_lemmas.thm("PI_SER")))
  log.attempt("inv_twopow", () => sthm(@misc_defs_and_lemmas.thm("inv_twopow")))
  // END generated theorem list
  let _ = @term_syntax.parse_term
  log.attempt("types", () => {
    @kernel.types().map(p => p.0 + "/" + p.1.to_string()).to_array().join(" ")
  })
  log.attempt("constants", () => {
    @kernel.constants().map(c => c.0).to_array().join(" ")
  })
  log.attempt("definitions", () => @kernel.definitions().length().to_string())
  // BEGIN EXTRA
  // END EXTRA
  log.probe_counters()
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
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..5..solved at 12
      #|0..0..0..1..4..7..28..62..98..175..306..469..729..1116..1619..2577..3946..5710..solved at 5758
      #|Warning: Benign redefinition
      #|0..0..0..solved at 3
      #|0..0..0..3..12..27..60..solved at 71
      #|0..0..1..5..14..solved at 21
      #|0..0..solved at 2
      #|0..0..1..4..9..21..solved at 29
      #|0..0..1..5..13..27..57..95..solved at 104
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..solved at 7
      #|0..0..2..11..34..84..193..424..970..solved at 1151
      #|0..0..1..2..3..11..21..31..63..101..139..solved at 265
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..2..3..7..13..21..34..49..69..109..168..243..solved at 373
      #|0..0..1..2..4..7..10..18..29..42..94..158..316..581..1094..1913..3693..solved at 3718
      #|0..0..2..5..12..29..55..solved at 62
      #|0..0..1..2..5..9..15..22..29..36..47..58..73..solved at 87
      #|0..0..0..2..5..8..18..30..46..82..120..161..246..339..solved at 357
      #|0..0..solved at 2
      #|0..0..1..3..5..solved at 10
      #|0..0..1..2..4..6..8..solved at 14
      #|0..0..0..0..4..10..19..29..42..56..82..108..167..240..353..486..683..solved at 745
      #|0..0..solved at 2
      #|0..0..1..3..5..solved at 10
      #|0..0..1..2..4..6..8..solved at 14
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..1..3..5..solved at 10
      #|0..0..1..2..5..12..solved at 19
      #|0..0..1..2..5..12..21..35..64..109..193..349..solved at 498
      #|0..0..1..2..6..13..solved at 20
      #|0..0..1..3..6..11..18..29..42..solved at 52
      #|0..0..solved at 2
      #|0..0..1..3..5..8..solved at 14
      #|0..0..0..3..6..9..16..23..30..solved at 43
      #|0..0..1..2..3..7..13..solved at 22
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..1..2..5..8..12..solved at 19
      #|0..0..0..0..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..10..28..59..143..267..501..896..1553..2724..5081..solved at 7620
      #|0..0..1..10..32..71..178..solved at 203
      #|0..0..0..5..24..64..176..352..665..1173..2045..3449..solved at 4190
      #|0..0..1..11..42..96..solved at 122
      #|0..0..1..2..3..7..13..23..40..63..102..160..256..376..592..854..1310..1869..2906..4294..solved at 4901
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..2..6..15..solved at 20
      #|0..0..1..2..5..9..14..25..40..solved at 55
      #|0..0..0..3..6..9..14..19..26..36..46..56..66..76..86..96..106..126..189..252..solved at 270
      #|0..0..1..3..8..solved at 14
      #|0..0..1..solved at 4
      #|0..0..0..3..6..9..12..15..20..25..30..35..40..45..50..55..60..solved at 73
      #|0..0..solved at 2
      #|0..0..1..5..10..15..20..25..30..35..66..97..128..159..190..221..300..379..458..577..696..815..solved at 833
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..2..4..6..solved at 11
      #|0..0..1..2..3..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..6..solved at 11
      #|0..0..1..2..3..solved at 8
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..2..4..6..solved at 11
      #|0..0..1..2..3..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..6..solved at 11
      #|0..0..1..2..3..solved at 8
      #|0..0..1..2..4..7..11..18..26..34..58..82..119..solved at 171
      #|0..0..2..5..9..14..35..90..162..solved at 179
      #|0..0..2..5..9..14..35..90..164..solved at 178
      #|0..0..1..2..4..7..11..17..25..33..55..77..112..solved at 164
      #|0..0..2..5..9..14..35..90..164..solved at 180
      #|0..0..2..5..9..14..35..88..158..solved at 172
      #|0..0..1..2..6..13..23..38..solved at 48
      #|0..0..1..2..6..13..23..38..solved at 48
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..3..solved at 7
      #|0..0..1..3..7..solved at 13
      #|0..0..1..4..7..19..36..65..118..188..solved at 214
      #|0..0..1..5..14..27..solved at 33
      #|0..0..1..5..solved at 10
      #|0..0..1..4..13..26..solved at 32
      #|0..0..1..4..solved at 9
      #|0..0..1..3..solved at 7
      #|0..0..2..4..solved at 13
      #|0..0..2..4..solved at 9
      #|0..0..2..4..solved at 8
      #|0..0..2..4..solved at 8
      #|0..0..1..4..12..29..88..202..405..882..solved at 1334
      #|0..0..1..solved at 5
      #|0..0..1..3..6..15..31..56..solved at 78
      #|0..0..1..3..6..15..solved at 29
      #|0..0..1..3..6..15..31..56..solved at 78
      #|0..0..1..3..6..15..solved at 29
      #|0..0..1..2..solved at 7
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..3..9..16..29..51..76..118..203..313..478..733..1034..1488..solved at 1787
      #|0..0..0..0..0..solved at 5
      #|0..0..0..1..4..7..16..29..49..76..114..157..248..343..466..solved at 507
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..3..6..solved at 12
      #|0..0..1..3..7..solved at 13
      #|0..0..1..3..solved at 7
      #|0..0..1..4..solved at 14
      #|0..0..1..2..5..solved at 13
      #|0..0..solved at 2
      #|0..0..1..2..5..solved at 11
      #|0..0..1..2..5..solved at 10
      #|Warning: inventing type variables
      #|0..0..1..5..11..20..63..solved at 114
      #|0..0..1..10..19..32..solved at 71
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..2..4..solved at 8
      #|0..0..1..2..3..7..12..17..24..31..38..solved at 67
      #|0..0..1..2..3..4..17..33..54..81..120..159..208..269..330..391..460..529..622..715..solved at 765
      #|0..0..1..2..3..4..17..33..54..81..120..159..208..269..330..391..460..529..622..715..solved at 741
      #|0..0..2..7..solved at 11
      #|0..0..1..5..12..25..55..solved at 99
      #|0..0..1..5..11..24..58..solved at 95
      #|0..0..1..3..6..13..28..57..102..180..290..473..750..1141..1743..2638..solved at 3072
      #|0..0..1..2..solved at 6
      #|0..0..1..2..5..solved at 10
      #|0..0..0..2..4..6..11..18..29..45..67..solved at 85
      #|0..0..solved at 2
      #|0..0..2..6..11..26..53..solved at 60
      #|0..0..2..6..12..27..72..161..326..686..solved at 784
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..3..7..solved at 12
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..3..6..solved at 10
      #|0..0..3..6..17..36..solved at 43
      #|0..0..3..7..solved at 11
      #|0..0..3..7..solved at 14
      #|0..0..2..4..solved at 8
      #|0..0..2..4..9..21..solved at 28
      #|0..0..1..2..3..4..10..19..31..54..93..151..328..solved at 441
      #|0..0..2..4..9..19..43..85..155..277..499..864..1698..solved at 1810
      #|0..0..3..11..48..120..262..615..1117..2593..4807..solved at 5684
      #|0..0..4..solved at 7
      #|0..0..solved at 6
      #|0..0..solved at 2
      #|0..0..1..3..solved at 7
      #|0..0..6..17..51..solved at 56
      #|0..0..5..14..solved at 22
      #|0..0..5..12..solved at 18
      #|0..0..5..12..32..62..solved at 82
      #|0..0..solved at 3
      #|0..0..6..13..solved at 17
      #|0..0..4..solved at 7
      #|0..0..1..3..solved at 7
      #|0..0..5..solved at 8
      #|0..0..4..10..32..61..115..185..291..410..solved at 547
      #|0..0..4..10..30..55..105..170..256..353..solved at 389
      #|0..0..4..solved at 7
      #|0..0..4..9..25..46..90..157..255..413..668..1013..1557..solved at 1574
      #|0..0..5..solved at 8
      #|0..0..1..3..7..15..27..60..107..183..352..618..1081..1877..3199..5523..9477..16174..27871..solved at 46833
      #|0..0..2..6..15..30..74..141..267..463..solved at 505
      #|0..0..2..7..solved at 11
      #|0..0..2..5..10..21..40..70..117..188..solved at 199
      #|0..0..2..5..10..19..35..58..solved at 67
      #|0..0..2..7..solved at 11
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..7..solved at 11
      #|0..0..1..2..9..20..39..70..111..161..250..366..solved at 376
      #|0..0..solved at 2
      #|0..0..4..8..16..32..solved at 43
      #|0..0..0..1..2..3..6..12..19..29..43..57..89..145..solved at 175
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..3..solved at 8
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..3..7..11..15..solved at 25
      #|0..0..1..3..7..11..15..solved at 24
      #|0..0..solved at 2
      #|0..0..2..6..solved at 10
      #|0..0..1..3..solved at 10
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..2..7..14..solved at 19
      #|0..0..solved at 2
      #|0..0..1..2..3..4..solved at 10
      #|0..0..1..2..8..21..42..81..139..213..340..520..762..1126..1617..solved at 1830
      #|0..0..1..3..solved at 7
      #|0..0..1..2..3..4..5..8..12..16..21..26..31..solved at 42
      #|0..0..1..2..3..4..5..7..9..11..16..21..26..solved at 37
      #|0..0..1..4..solved at 10
      #|0..0..2..8..15..solved at 22
      #|0..0..2..4..11..solved at 19
      #|0..0..solved at 2
      #|0..0..1..2..3..7..13..21..34..49..69..94..123..158..212..272..347..439..546..669..833..1013..1230..1496..1799..2134..solved at 2276
      #|0..0..1..2..5..8..solved at 14
      #|0..0..1..2..4..7..solved at 13
      #|0..0..1..2..4..7..solved at 13
      #|0..0..1..2..5..8..solved at 14
      #|0..0..1..2..3..10..19..28..42..59..solved at 70
      #|0..0..1..solved at 6
      #|0..0..2..8..24..58..169..462..solved at 794
      #|0..0..2..8..24..58..169..460..solved at 794
      #|0..0..1..2..3..7..14..25..46..71..108..155..212..283..solved at 310
      #|0..0..solved at 3
      #|0..0..1..5..22..114..solved at 609
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..4..10..20..solved at 26
      #|0..0..1..2..4..9..17..solved at 23
      #|0..0..1..2..8..17..51..106..269..solved at 320
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..4..10..20..solved at 26
      #|0..0..1..2..4..9..17..solved at 23
      #|0..0..1..2..8..17..51..106..269..solved at 320
      #|priority is now real
      #|num_ext_gcd loaded
      #|0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..1..2..5..9..15..22..29..36..49..62..81..solved at 104
      #|0..0..1..3..7..solved at 12
      #|0..0..solved at 2
      #|0..0..1..2..5..9..15..22..29..36..49..62..81..solved at 104
      #|0..0..1..3..7..solved at 12
      #|0..0..solved at 2
      #|0..0..2..4..solved at 8
      #|priority is now real
      #|0..0..2..4..solved at 8
      #|0..0..2..4..solved at 8
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..2..4..12..23..41..70..solved at 88
      #|0..0..1..2..4..12..23..41..70..solved at 88
      #|priority is now real
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..1..2..solved at 11
      #|0..0..1..2..solved at 11
      #|0..0..1..2..6..12..27..46..solved at 85
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|0..0..1..3..9..solved at 19
      #|0..0..1..3..7..solved at 17
      #|0..0..1..2..solved at 6
      #|0..0..1..2..4..solved at 9
      #|0..0..2..4..solved at 8
      #|0..0..2..6..17..38..84..solved at 103
      #|0..0..1..2..solved at 6
      #|0..0..solved at 3
      #|0..0..1..solved at 5
      #|0..0..1..2..3..solved at 8
      #|0..0..1..2..3..7..13..21..solved at 36
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..3..solved at 7
      #|0..0..1..2..3..7..13..21..solved at 36
      #|0..0..1..3..7..16..31..54..95..158..249..382..565..818..solved at 1233
      #|0..0..1..2..5..9..15..33..53..90..167..269..451..solved at 776
      #|0..0..1..2..6..11..20..37..60..104..solved at 160
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..1..3..5..10..19..30..solved at 40
      #|0..0..1..5..12..27..61..114..202..378..707..1267..solved at 1292
      #|0..0..1..5..12..27..61..113..197..363..639..1077..solved at 1107
      #|0..0..1..2..7..13..solved at 22
      #|0..0..1..4..solved at 10
      #|0..0..1..3..solved at 7
      #|0..0..1..2..solved at 6
      #|0..0..1..2..3..11..22..solved at 34
      #|0..0..1..2..3..solved at 11
      #|0..0..1..2..3..11..22..solved at 36
      #|0..0..1..2..3..solved at 9
      #|priority is now real
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..3..9..21..36..solved at 43
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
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
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 4
      #|Searching with limit 5
      #|Warning: inventing type variables
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Warning: inventing type variables
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Warning: inventing type variables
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
      #|Searching with limit 5
      #|Warning: inventing type variables
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Warning: inventing type variables
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Warning: inventing type variables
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
      #|Searching with limit 5
      #|Warning: inventing type variables
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Warning: inventing type variables
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Warning: inventing type variables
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
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..4..13..solved at 33
      #|0..0..1..4..13..solved at 24
      #|0..0..1..2..5..11..solved at 24
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..2..6..solved at 19
      #|0..0..2..7..solved at 13
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..3..12..37..124..344..980..solved at 2136
      #|0..0..solved at 2
      #|0..0..2..8..24..83..226..636..solved at 1215
      #|0..0..3..10..27..90..237..636..solved at 1186
      #|0..0..2..6..14..49..119..302..solved at 318
      #|0..0..1..2..solved at 6
      #|0..0..1..3..6..solved at 12
      #|0..0..2..4..6..solved at 13
      #|0..0..2..4..6..solved at 11
      #|0..0..2..4..6..solved at 18
      #|0..0..2..4..6..solved at 15
      #|0..0..1..2..3..solved at 10
      #|0..0..1..2..3..solved at 8
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..2..5..solved at 10
      #|0..0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..1..2..3..8..solved at 16
      #|0..0..1..solved at 4
      #|0..0..1..2..5..8..11..19..solved at 30
      #|0..0..0..1..2..3..4..5..6..solved at 19
      #|0..0..1..solved at 4
      #|0..0..1..2..5..9..15..38..65..116..solved at 202
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..0..solved at 4
      #|0..0..1..solved at 6
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..0..2..solved at 6
      #|0..0..1..solved at 5
      #|0..0..0..0..0..0..1..2..3..4..5..6..7..8..9..11..13..15..17..19..21..23..25..27..solved at 48
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..1..solved at 6
      #|0..0..0..solved at 3
      #|0..0..1..4..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..3..8..solved at 16
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..2..3..7..13..solved at 21
      #|0..0..2..solved at 7
      #|Warning: inventing type variables
      #|0..0..1..3..solved at 7
      #|0..0..1..2..5..12..22..38..58..82..120..solved at 165
      #|0..0..1..3..solved at 7
      #|0..0..0..1..2..3..5..7..9..21..42..67..111..solved at 151
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..0..1..2..3..solved at 8
      #|0..0..1..solved at 4
      #|0..0..1..2..5..9..15..39..solved at 62
      #|0..0..1..solved at 4
      #|0..0..1..2..4..solved at 9
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..2..4..8..solved at 13
      #|0..0..1..2..4..solved at 9
      #|0..0..1..solved at 4
      #|0..0..1..2..4..solved at 9
      #|0..0..1..solved at 4
      #|Warning: No useful-looking instantiations of lemma
      #|0..0..1..2..3..7..13..21..44..73..solved at 108
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..5..9..solved at 21
      #|0..0..1..2..6..solved at 11
      #|Warning: No useful-looking instantiations of lemma
      #|0..0..1..2..5..9..16..24..33..42..81..120..189..282..375..492..717..942..1275..1654..2033..2458..6920..11785..30392..solved at 49891
      #|0..0..1..2..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 7
      #|0..0..3..9..21..solved at 28
      #|0..0..4..9..solved at 13
      #|0..0..2..solved at 5
      #|0..0..1..2..12..28..127..297..solved at 1025
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 3
      #|0..0..2..5..11..22..solved at 29
      #|0..0..1..3..7..solved at 12
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..3..solved at 8
      #|0..0..solved at 2
      #|0..0..3..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..solved at 8
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..2..3..8..17..32..65..solved at 94
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 8
      #|0..0..1..solved at 4
      #|0..0..2..4..solved at 8
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..1..2..3..solved at 8
      #|0..0..1..2..5..solved at 11
      #|priority is now real
      #|Jordan/misc_defs_and_lemmas quotations (605):
      #|  (dirac_delta : (Num, Num) -> Real)((i : Num)) == ((j : Num) => if i == j { real_of_num(1) } else { real_of_num(0) })
      #|  (min_num : ((Num) -> Bool) -> Num)((X : (Num) -> Bool)) == select((m : Num) => IN(m, X) && (\226\136\128 n : Num, IN(n, X) \226\134\146 m <= n))
      #|  !((n' : Num) < (n : Num)) \226\134\146 n <= n'
      #|  (r : Num) == select((m : Num) => (X : (Num) -> Bool)(m) && (\226\136\128 n : Num, X(n) \226\134\146 m <= n))
      #|  (n : Num)
      #|  (m : Num) => (X : (Num) -> Bool)(m) && (\226\136\128 n : Num, X(n) \226\134\146 m <= n)
      #|  (X : (Num) -> Bool)
      #|  \226\136\131 n : Num, (X : (Num) -> Bool)(n) && (\226\136\128 m : Num, m < n \226\134\146 !X(m))
      #|  \226\136\128 X : (Num) -> Bool, \226\136\128 c : Num, X(c) \226\134\146 X(min_num(X)) && min_num(X) <= c
      #|  (max_real : (Real, Real) -> Real)((x : Real), (y : Real)) == (if y < x { x } else { y })
      #|  (min_real : (Real, Real) -> Real)((x : Real), (y : Real)) == (if x < y { x } else { y })
      #|  (deriv : ((Real) -> Real, Real) -> Real)((f : (Real) -> Real), (x : Real)) == select((d : Real) => diffl(f, d, x))
      #|  (deriv2 : ((Real) -> Real, Real) -> Real)((f : (Real) -> Real)) == deriv(deriv(f))
      #|  real_of_num(0) <= real_of_num(0) - real_of_num(0)
      #|  real_of_num(0) <= (y : Real) && real_of_num(0) <= (x : Real) && y + x <= real_of_num(0) \226\134\146 x == real_of_num(0) && y == real_of_num(0)
      #|  (x : Real) * real_of_num(0) == real_of_num(0)
      #|  (y : Real) + (x : Real)
      #|  real_of_num(0) < (y : Real) + (x : Real) || y + x <= real_of_num(0)
      #|  ((a : Real) <= (b : Real)) == (real_of_num(0) <= b - a)
      #|  real_mul
      #|  \226\136\128 x : Real, \226\136\128 y : Real, real_of_num(0) <= x && real_of_num(0) <= y && x * x <= y * y \226\134\146 x <= y
      #|  (x : Num) <= (M : Num) \226\134\146 x <= M + (u : Num)
      #|  (i : Num) == (n : Num)
      #|  (M : Num) + (t : (Num) -> Num)((n : Num))
      #|  (n : Num) <= (m : Num) && !(m == n) \226\134\146 SUC(n) <= m
      #|  (m : Num) == (n : Num)
      #|  \226\136\128 m : Num, (n : Num) <= m \226\134\146 (b : (Num) -> Num)(m) == 0
      #|  (b : (Num) -> Num)((n : Num)) == 0 && (\226\136\128 m : Num, !(m == n) \226\134\146 b(m) == (t : (Num) -> Num)(m))
      #|  (b : (Num) -> Num) == ((m : Num) => if m == (n : Num) { 0 } else { (t : (Num) -> Num)(m) })
      #|  (a : Num) == 0 \226\134\146 a <= 0
      #|  0
      #|  0 <= (m : Num)
      #|  (n : Num)
      #|  (n : Num)
      #|  (t : (Num) -> Num)
      #|  (t : (Num) -> Num)
      #|  \226\136\128 t : (Num) -> Num, (\226\136\131 n : Num, \226\136\128 m : Num, n <= m \226\134\146 t(m) == 0) \226\134\146 (\226\136\131 M : Num, \226\136\128 i : Num, t(i) <= M)
      #|  (b : (Num) -> Num)
      #|  (b : (Num) -> Num)
      #|  (b : (Num) -> Num)
      #|  (b : (Num) -> Num)
      #|  (b : (Num) -> Num)
      #|  (b : (Num) -> Num)
      #|  (b : (Num) -> Num)
      #|  (b : (Num) -> Num)
      #|  (b : (Num) -> Num)
      #|  inv((x : Real)) * (y : Real) == y * inv(x)
      #|  \226\136\128 x : Real, \226\136\128 y : Real, \226\136\128 z : Real, real_of_num(0) < x \226\134\146 (inv(x) * y < z) == (y < x * z)
      #|  (x : Real) < real_of_num(0) \226\134\146 x <= real_of_num(0)
      #|  (x : Real) < real_of_num(0) \226\134\146 !(real_of_num(0) <= x)
      #|  -(y : Real)
      #|  -(x : Real)
      #|  (x : Real) < real_of_num(0) \226\134\146 x <= real_of_num(0)
      #|  (x : Real) < real_of_num(0) \226\134\146 !(real_of_num(0) <= x)
      #|  real_of_num(0) < (x : Real) || x == real_of_num(0) || x < real_of_num(0)
      #|  real_of_num(0) < (x : Real) \226\134\146 !(x <= real_of_num(0))
      #|  real_of_num(0) < (x : Real) \226\134\146 real_of_num(0) <= x
      #|  \226\136\128 x : Real, \226\136\128 y : Real, real_of_num(0) < x \226\134\146 (real_of_num(0) <= x * y) == (real_of_num(0) <= x && real_of_num(0) <= y || x <= real_of_num(0) && y <= real_of_num(0))
      #|  \226\136\128 x : Real, \226\136\128 y : Real, (real_of_num(0) <= x * y) == (real_of_num(0) <= x && real_of_num(0) <= y || x <= real_of_num(0) && y <= real_of_num(0))
      #|  (b : Real) == abs((t : Real))
      #|  (t : Real)
      #|  (t : Real)
      #|  \226\136\128 t : Real, \226\136\128 u : Real, abs(t) < u \226\134\146 t * t < u * u
      #|  (b : Real) == abs((t : Real))
      #|  (t : Real)
      #|  (t : Real)
      #|  \226\136\128 t : Real, \226\136\128 u : Real, abs(t) <= u \226\134\146 t * t <= u * u
      #|  (n : Num)
      #|  (R : Real) / (e : Real)
      #|  \226\136\128 n : Num, real_of_num(0) < pow(real_of_num(2), n)
      #|  \226\136\128 R : Real, \226\136\128 e : Real, \226\136\131 n : Num, real_of_num(0) < R && real_of_num(0) < e \226\134\146 R * twopow(-int_of_num(n)) < e
      #|  TAGB
      #|  GABS((f : ((Num, Num), (Num) -> Real) -> Real) => \226\136\128 n : Num, \226\136\128 m : Num, GEQ(f((n, m)), (f : (Num) -> Real) => (sm : (Num, Num, (Num) -> Real) -> Real)(n, m, f)))
      #|  (\226\136\128 f : (Num) -> Real, \226\136\128 n : Num, (sm : (Num, Num, (Num) -> Real) -> Real)(n, 0, f) == real_of_num(1)) && (\226\136\128 f : (Num) -> Real, \226\136\128 m : Num, \226\136\128 n : Num, sm(n, SUC(m), f) == sm(n, m, f) * f(n + m))
      #|  \226\136\131 prod : ((Num, Num), (Num) -> Real) -> Real, (\226\136\128 f : (Num) -> Real, \226\136\128 n : Num, prod((n, 0), f) == real_of_num(1)) && (\226\136\128 f : (Num) -> Real, \226\136\128 m : Num, \226\136\128 n : Num, prod((n, SUC(m)), f) == prod((n, m), f) * f(n + m))
      #|  \226\136\128 n : Num, \226\136\128 m : Num, prod((n, 0), (f : (Num) -> Real)) == real_of_num(1) && prod((n, SUC(m)), f) == prod((n, m), f) * f(n + m)
      #|  0 + (n : Num) == n
      #|  (n : Num) + SUC((p : Num)) == SUC(n + p)
      #|  \226\136\128 f : (Num) -> Real, \226\136\128 n : Num, \226\136\128 p : Num, prod((0, n), f) * prod((n, p), f) == prod((0, n + p), f)
      #|  \226\136\128 f : (Num) -> Real, \226\136\128 m : Num, \226\136\128 n : Num, abs(prod((m, n), f)) == prod((m, n), (n : Num) => abs(f(n)))
      #|  (r : Num) < (n : Num) + (m : Num) \226\134\146 r < SUC(n) + m
      #|  (m : Num) <= m + (n : Num) && m + n < SUC(n) + m
      #|  \226\136\128 f : (Num) -> Real, \226\136\128 g : (Num) -> Real, \226\136\128 m : Num, \226\136\128 n : Num, (\226\136\128 r : Num, m <= r && r < n + m \226\134\146 f(r) == g(r)) \226\134\146 prod((m, n), f) == prod((m, n), g)
      #|  (m : Num) + (n : Num)
      #|  \226\136\128 f : (Num) -> Real, (\226\136\128 n : Num, real_of_num(0) <= f(n)) \226\134\146 (\226\136\128 m : Num, \226\136\128 n : Num, real_of_num(0) <= prod((m, n), f))
      #|  (m : Num) <= m + (n : Num)
      #|  (n : Num)
      #|  (n : Num)
      #|  \226\136\128 f : (Num) -> Real, \226\136\128 m : Num, \226\136\128 n : Num, (\226\136\128 n : Num, m <= n \226\134\146 real_of_num(0) <= f(n)) \226\134\146 real_of_num(0) <= prod((m, n), f)
      #|  abs(abs((x : Real))) == abs(x)
      #|  \226\136\128 f : (Num) -> Real, \226\136\128 m : Num, \226\136\128 n : Num, abs(prod((m, n), (m : Num) => abs(f(m)))) == prod((m, n), (m : Num) => abs(f(m)))
      #|  (x : Real) == real_of_num(0) \226\134\146 (y : Real) * x == real_of_num(0)
      #|  (x : Real) == real_of_num(0) \226\134\146 x * (y : Real) == real_of_num(0)
      #|  (p : Num) < (n : Num) + (m : Num)
      #|  \226\136\128 f : (Num) -> Real, \226\136\128 m : Num, \226\136\128 n : Num, (\226\136\131 p : Num, m <= p && p < n + m && f(p) == real_of_num(0)) \226\134\146 prod((m, n), f) == real_of_num(0)
      #|  !((p : Num) < (n : Num) + (m : Num)) \226\134\146 p < SUC(n) + m \226\134\146 p == m + n
      #|  \226\136\128 f : (Num) -> Real, \226\136\128 g : (Num) -> Real, \226\136\128 m : Num, \226\136\128 n : Num, prod((m, n), (n : Num) => f(n) * g(n)) == prod((m, n), f) * prod((m, n), g)
      #|  \226\136\128 f : (Num) -> Real, \226\136\128 c : Real, \226\136\128 m : Num, \226\136\128 n : Num, prod((m, n), (n : Num) => c * f(n)) == pow(c, n) * prod((m, n), f)
      #|  \226\136\128 f : (A) -> B, \226\136\128 a : (A) -> Bool, \226\136\128 b : (B) -> Bool, SURJ(f, a, b) \226\134\146 b == IMAGE(f, a)
      #|  \226\136\128 a : (A) -> Bool, \226\136\128 b : (B) -> Bool, \226\136\128 f : (A) -> B, FINITE(a) && SURJ(f, a, b) \226\134\146 FINITE(b)
      #|  (u : (B) -> A)
      #|  \226\136\128 y : B, \226\136\131 u : A, IN(y, (b : (B) -> Bool)) \226\134\146 IN(u, (a : (A) -> Bool)) && (f : (A) -> B)(u) == y
      #|  \226\136\128 a : (A) -> Bool, \226\136\128 b : (B) -> Bool, \226\136\128 f : (A) -> B, SURJ(f, a, b) \226\134\146 (\226\136\131 g : (B) -> A, INJ(g, b, a))
      #|  (x : (A) -> Bool)
      #|  (op_q : ((_) -> Bool) -> Bool)
      #|  (IN : (_, (_) -> Bool) -> Bool)
      #|  (c : A)
      #|  (t : (A) -> Bool)
      #|  DIFF((X : (A) -> Bool), (t : (A) -> Bool))
      #|  (op_q : ((_) -> Bool) -> Bool)
      #|  (c : A)
      #|  \226\136\128 X : (A) -> Bool, \226\136\128 V : ((A) -> Bool) -> Bool, DIFF(X, INTERS(V)) == UNIONS(IMAGE(DIFF(X), V))
      #|  \226\136\128 X : ((A) -> Bool) -> Bool, \226\136\128 A : (A) -> Bool, IN(A, X) \226\134\146 SUBSET(INTERS(X), A)
      #|  (X : (A) -> Bool)
      #|  \226\136\128 X : (A) -> Bool, \226\136\128 U : ((A) -> Bool) -> Bool, U(X) \226\134\146 SUBSET(X, UNIONS(U))
      #|  \226\136\128 f : (A) -> B, \226\136\128 a : (A) -> Bool, SURJ(f, a, IMAGE(f, a))
      #|  (SUBSET : ((_) -> Bool, (_) -> Bool) -> Bool)
      #|  (y : B)
      #|  {(x : A) | IN(x, (X : (A) -> Bool)) && IN((f : (A) -> B)(x), (Y : (B) -> Bool))}
      #|  \226\136\128 f : (A) -> B, \226\136\128 X : (A) -> Bool, \226\136\128 Y : (B) -> Bool, SUBSET(Y, IMAGE(f, X)) \226\134\146 (\226\136\131 Z : (A) -> Bool, SUBSET(Z, X) && Y == IMAGE(f, Z))
      #|  (y : B)
      #|  INTER((A : (A) -> Bool), (u : (A) -> Bool))
      #|  (op_q : ((_) -> Bool) -> Bool)
      #|  (y : A)
      #|  (y : A)
      #|  SUBSET((C : (A) -> Bool), (B : (A) -> Bool)) && SUBSET(C, (A : (A) -> Bool)) && SUBSET(INTER(A, B), C) \226\134\146 INTER(B, A) == C
      #|  \226\136\128 U : ((A) -> Bool) -> Bool, \226\136\128 A : (A) -> Bool, INTER(UNIONS(U), A) == UNIONS(IMAGE(INTER(A), U))
      #|  \226\136\128 U : ((A) -> Bool) -> Bool, \226\136\128 X : (A) -> Bool, (\226\136\128 A : (A) -> Bool, IN(A, U) \226\134\146 SUBSET(A, X)) \226\134\146 SUBSET(UNIONS(U), X)
      #|  \226\136\128 X : (A) -> Bool, \226\136\128 A : (A) -> Bool, \226\136\128 B : (A) -> Bool, SUBSET(X, INTER(A, B)) == (SUBSET(X, A) && SUBSET(X, B))
      #|  \226\136\128 X : (A) -> Bool, !(X == {}) == (\226\136\131 u : A, IN(u, X))
      #|  \226\136\128 A : ((A) -> Bool) -> Bool, \226\136\128 B : ((A) -> Bool) -> Bool, SUBSET(A, B) \226\134\146 SUBSET(UNIONS(A), UNIONS(B))
      #|  (x' : ((A) -> Bool) -> Bool)
      #|  (t' : (A) -> Bool)
      #|  IN((x : A), (t : (A) -> Bool))
      #|  (t' : ((A) -> Bool) -> Bool)
      #|  UNIONS((t' : ((A) -> Bool) -> Bool))
      #|  \226\136\128 X : (((A) -> Bool) -> Bool) -> Bool, UNIONS(UNIONS(X)) == UNIONS(IMAGE(UNIONS, X))
      #|  \226\136\128 X : (A) -> Bool, \226\136\128 A : ((A) -> Bool) -> Bool, (\226\136\131 x : (A) -> Bool, A(x) && SUBSET(x, X)) \226\134\146 SUBSET(INTERS(A), X)
      #|  (INTERS : (((A) -> Bool) -> Bool, A) -> Bool)(({} : ((A) -> Bool) -> Bool)) == (UNIV : (A) -> Bool)
      #|  (preimage : ((A) -> Bool, (A) -> B, (B) -> Bool, A) -> Bool)((dom : (A) -> Bool), (f : (A) -> B), (Z : (B) -> Bool)) == {(x : A) | IN(x, dom) && IN(f(x), Z)}
      #|  \226\136\128 f : (A) -> B, \226\136\128 x : A, \226\136\128 Z : (B) -> Bool, \226\136\128 dom : (A) -> Bool, IN(x, preimage(dom, f, Z)) == (IN(x, dom) && IN(f(x), Z))
      #|  (supp : ((A) -> B, A) -> Bool)((f : (A) -> B)) == ((x : A) => !(f(x) == CHOICE(UNIV)))
      #|  (func : ((A) -> Bool, (B) -> Bool, (A) -> B) -> Bool)((a : (A) -> Bool), (b : (B) -> Bool)) == ((f : (A) -> B) => (\226\136\128 x : A, IN(x, a) \226\134\146 IN(f(x), b)) && SUBSET(supp(f), a))
      #|  (reflexive : ((A, A) -> Bool) -> Bool)((f : (A, A) -> Bool)) == (\226\136\128 x : A, f(x, x))
      #|  (symmetric : ((A, A) -> Bool) -> Bool)((f : (A, A) -> Bool)) == (\226\136\128 x : A, \226\136\128 y : A, f(x, y) \226\134\146 f(y, x))
      #|  (transitive : ((A, A) -> Bool) -> Bool)((f : (A, A) -> Bool)) == (\226\136\128 x : A, \226\136\128 y : A, \226\136\128 z : A, f(x, y) && f(y, z) \226\134\146 f(x, z))
      #|  (equivalence_relation : ((A, A) -> Bool) -> Bool)((f : (A, A) -> Bool)) == (reflexive(f) && symmetric(f) && transitive(f))
      #|  (partition : ((A) -> Bool, ((A) -> Bool) -> Bool) -> Bool)((A : (A) -> Bool), (SA : ((A) -> Bool) -> Bool)) == (UNIONS(SA) == A && (\226\136\128 a : (A) -> Bool, \226\136\128 b : (A) -> Bool, IN(a, SA) && IN(b, SA) && !(a == b) \226\134\146 {} == INTER(a, b)))
      #|  \226\136\128 X : (A) -> Bool, \226\136\128 A : (A) -> Bool, SUBSET(A, X) \226\134\146 DIFF(X, DIFF(X, A)) == A
      #|  \226\136\128 P : (A) -> Bool, \226\136\128 x : A, (\226\136\131 y : A, P(y) && x == y) == P(x)
      #|  (x : A) => x
      #|  \226\136\128 s : (A) -> Bool, op_gt_eq_us_c(s, s)
      #|  (n : Num) < (N : Num)
      #|  (n : Num)
      #|  (n : Num)
      #|  (N : Num)
      #|  (y : A)
      #|  (n : Num) => if n == (N : Num) { (x : A) } else { (f : (Num) -> A)(n) }
      #|  (f : (Num) -> A)
      #|  SUC((N : Num))
      #|  (N : Num)
      #|  0
      #|  \226\136\128 s : (A) -> Bool, FINITE(s) \226\134\146 (\226\136\131 n : Num, op_gt_eq_us_c({(x : Num) | x < n}, s))
      #|  (COUNTABLE : ((Num) -> Bool) -> Bool)((UNIV : (Num) -> Bool))
      #|  SUC((a : Num)) == a + 1
      #|  (n : Num)
      #|  SUC((n : Num))
      #|  (n : Num)
      #|  SUC((a : Num)) + (b : Num) == a + SUC(b)
      #|  SUC((b : Num))
      #|  (t' : Num) == SUC((t : Num))
      #|  SUC((t : Num)) == t + 1
      #|  SUC((n : Num))
      #|  (n : Num)
      #|  (n : Num)
      #|  (t : Num)
      #|  0
      #|  0
      #|  (b : Num)
      #|  (y' : Num)
      #|  (a : Num)
      #|  (x : Num)
      #|  \226\136\131 t : Num, t == (x : Num) + (y' : Num)
      #|  (p : (Num, Num))
      #|  (fn_ : (Num) -> (Num, Num))
      #|  GABS((f : ((Num, Num), Num) -> (Num, Num)) => \226\136\128 a : Num, \226\136\128 b : Num, GEQ(f((a, b)), (n : Num) => if b == 0 { (0, a + (b + 1)) } else { (a + 1, b - 1) }))
      #|  (0, 0)
      #|  COUNTABLE({((x : Num), (y : Num)) | true})
      #|  TAGB
      #|  TAGB
      #|  TAGB
      #|  TAGB
      #|  (x' : Num)
      #|  \226\136\131 x' : Num, \226\136\131 y' : Num, ((u : Num), (v : Num)) == (x', y')
      #|  ((u : Num), (v : Num))
      #|  (y : A)
      #|  (t : (A) -> Bool)
      #|  (p : Num) => (g : ((A) -> Bool, Num) -> A)((f : (Num, A) -> Bool)(FST((h : (Num) -> (Num, Num))(p))), SND(h(p)))
      #|  (h : (Num) -> (Num, Num))
      #|  (x : ((A) -> Bool) -> Num)((a : (A) -> Bool))
      #|  (a : (A) -> Bool)
      #|  (a : (A) -> Bool)
      #|  \226\136\128 a : (A) -> Bool, \226\136\128 y : A, IN(a, (A : ((A) -> Bool) -> Bool)) && IN(y, a) \226\134\146 (\226\136\131 u : Num, \226\136\131 v : Num, a == (f : (Num, A) -> Bool)(u) && y == (g : ((A) -> Bool, Num) -> A)(a, v))
      #|  (g : ((A) -> Bool, Num) -> A)
      #|  \226\136\128 A : ((A) -> Bool) -> Bool, COUNTABLE(A) && (\226\136\128 a : (A) -> Bool, IN(a, A) \226\134\146 COUNTABLE(a)) \226\134\146 COUNTABLE(UNIONS(A))
      #|  TAGB
      #|  TAGB
      #|  TAGB
      #|  TAGB
      #|  (x' : A)
      #|  (y : B)
      #|  o((f' : (A) -> B), (f : (Num) -> A))
      #|  \226\136\128 A : (A) -> Bool, \226\136\128 B : (B) -> Bool, COUNTABLE(A) && (\226\136\131 f : (A) -> B, SUBSET(B, IMAGE(f, A))) \226\134\146 COUNTABLE(B)
      #|  (f : (A) -> B)
      #|  (A : (A) -> Bool)
      #|  \226\136\128 A : (A) -> Bool, \226\136\128 B : (B) -> Bool, COUNTABLE(A) && op_gt_eq_us_c(A, B) \226\134\146 COUNTABLE(B)
      #|  (I : (Num) -> Num)
      #|  \226\136\128 n : Num, COUNTABLE({(x : Num) | x < n})
      #|  (n : Num)
      #|  \226\136\128 A : (A) -> Bool, FINITE(A) \226\134\146 COUNTABLE(A)
      #|  !(FINITE : ((Num) -> Bool) -> Bool)((UNIV : (Num) -> Bool))
      #|  UNION({(u : Num) | (i : Num) < u}, {(m : Num) | m <= i}) == UNIV
      #|  \226\136\128 i : Num, UNION({(u : Num) | i < u}, {(m : Num) | m <= i}) == UNIV
      #|  UNION({(u : Num) | (i : Num) < u}, {(m : Num) | m <= i}) == UNIV
      #|  (i : Num)
      #|  \226\136\128 i : Num, !FINITE({(u : Num) | i < u})
      #|  SUBSET(INTER((s : (A) -> Bool), (t : (A) -> Bool)), s)
      #|  \226\136\128 s : (A) -> Bool, \226\136\128 t : (A) -> Bool, (FINITE(s) \226\134\146 FINITE(INTER(s, t))) && (FINITE(t) \226\134\146 FINITE(INTER(s, t)))
      #|  TAGB
      #|  TAGB
      #|  (i : Num)
      #|  (J : (Num) -> Bool) == UNION(INTER(J, {(u : Num) | (i : Num) < u}), INTER(J, {(m : Num) | m <= i}))
      #|  \226\136\128 i : Num, \226\136\128 J : (Num) -> Bool, FINITE(INTER(J, {(u : Num) | i < u})) \226\134\146 FINITE(J)
      #|  SUC((n : Num)) == (j : Num) - (i : Num) \226\134\146 0 < j - i
      #|  (i : Num) <= (j' : Num)
      #|  (n : Num) == (j' : Num) - (i : Num)
      #|  (i : Num)
      #|  (j' : Num)
      #|  (j' : Num)
      #|  (j : Num)
      #|  \226\136\131 j' : Num, (j : Num) == SUC(j')
      #|  (j : Num)
      #|  (j : Num)
      #|  (i : Num)
      #|  (i : Num)
      #|  \226\136\131 n : Num, n == (j : Num) - (i : Num)
      #|  \226\136\128 f : (Num, A) -> Bool, (\226\136\128 i : Num, SUBSET(f(i), f(SUC(i)))) \226\134\146 (\226\136\128 i : Num, \226\136\128 j : Num, i <= j \226\134\146 SUBSET(f(i), f(j)))
      #|  TAGB
      #|  TAGB
      #|  TAGB
      #|  SUC((n : Num)) == (j : Num) - (i : Num) \226\134\146 0 < j - i
      #|  (i : Num) <= (j' : Num)
      #|  (n : Num) == (j' : Num) - (i : Num)
      #|  (i : Num)
      #|  (j' : Num)
      #|  (j' : Num)
      #|  (j : Num)
      #|  \226\136\131 j' : Num, (j : Num) == SUC(j')
      #|  (j : Num)
      #|  (j : Num)
      #|  (i : Num)
      #|  (i : Num)
      #|  \226\136\131 n : Num, n == (j : Num) - (i : Num)
      #|  \226\136\128 f : (Num, A) -> Bool, (\226\136\128 i : Num, SUBSET(f(SUC(i)), f(i))) \226\134\146 (\226\136\128 i : Num, \226\136\128 j : Num, i <= j \226\134\146 SUBSET(f(j), f(i)))
      #|  TAGB
      #|  TAGB
      #|  TAGB
      #|  (r : (A) -> Bool) == {(i : A) | (I' : (A) -> Bool)(i) && INTER((C : (B) -> Bool), (b : (B) -> Bool), (f : (A) -> B)(i))}
      #|  (b : (B) -> Bool)
      #|  (b : (B) -> Bool)
      #|  FINITE(IMAGE((b : (B) -> Bool) => {(i : A) | (I' : (A) -> Bool)(i) && INTER((C : (B) -> Bool), b, (f : (A) -> B)(i))}, (B : ((B) -> Bool) -> Bool)))
      #|  {(i' : A) | (I' : (A) -> Bool)(i') && INTER((C : (B) -> Bool), (u : (B) -> Bool), (f : (A) -> B)(i'))}
      #|  (u : (B) -> Bool)
      #|  (f : (A) -> B)((j : A))
      #|  (j : A) == (x : A)
      #|  {(i : A) | (I' : (A) -> Bool)(i) && (C : (B) -> Bool)((f : (A) -> B)(i))} == UNIONS(IMAGE((b : (B) -> Bool) => {(i : A) | I'(i) && INTER(C, b, f(i))}, (B : ((B) -> Bool) -> Bool)))
      #|  (P : Bool) \226\134\146 !P \226\134\146 false
      #|  \226\136\128 I : (A) -> Bool, \226\136\128 f : (A) -> B, \226\136\128 B : ((B) -> Bool) -> Bool, \226\136\128 C : (B) -> Bool, !FINITE({(i : A) | I(i) && C(f(i))}) && FINITE(B) && SUBSET(C, UNIONS(B)) \226\134\146 (\226\136\131 b : (B) -> Bool, B(b) && !FINITE({(i : A) | I(i) && INTER(C, b, f(i))}))
      #|  TAGB
      #|  TAGB
      #|  TAGB
      #|  (a : Real) <= (b : Real) \226\134\146 (x : Real) <= a \226\134\146 x <= b
      #|  (x : Real)
      #|  (n : (Real) -> Num)((x : Real))
      #|  (x : Real)
      #|  real_of_num((a : Num))
      #|  IMAGE((n : (Real) -> Num), (s : (Real) -> Bool))
      #|  FINITE(IMAGE((n : (Real) -> Num), (s : (Real) -> Bool)))
      #|  \226\136\128 s : (Real) -> Bool, FINITE(s) \226\134\146 (\226\136\131 a : Real, \226\136\128 x : Real, IN(x, s) \226\134\146 x <= a)
      #|  TAGB
      #|  TAGB
      #|  TAGB
      #|  \226\136\128 s : ((A) -> Bool) -> Bool, UNIONS(s) == UNIONS(DELETE(s, {}))
      #|  (SUPP : ((A) -> B, A) -> Bool)((f : (A) -> B)) == ((x : A) => !(f(x) == CHOICE(UNIV)))
      #|  (FUN : ((A) -> Bool, (B) -> Bool, (A) -> B) -> Bool)((a : (A) -> Bool), (b : (B) -> Bool)) == ((f : (A) -> B) => (\226\136\128 x : A, IN(x, a) \226\134\146 IN(f(x), b)) && SUBSET(SUPP(f), a))
      #|  (compose : ((_) -> _, (_) -> _, _) -> _)((f : (_) -> _), (g : (_) -> _)) == ((x : _) => f(g(x)))
      #|  \226\136\128 f : (Num) -> Num, \226\136\128 g : (Num) -> Num, \226\136\128 h : (Num) -> Num, compose(f, compose(g, h)) == compose(compose(f, g), h)
      #|  \226\136\128 f : (A) -> B, \226\136\128 g : (B) -> C, \226\136\128 s : (A) -> Bool, \226\136\128 t : (B) -> Bool, \226\136\128 u : (C) -> Bool, INJ(f, s, t) && INJ(g, t, u) \226\134\146 INJ(compose(g, f), s, u)
      #|  \226\136\128 f : (A) -> B, \226\136\128 g : (B) -> C, \226\136\128 s : (A) -> Bool, \226\136\128 t : (B) -> Bool, \226\136\128 u : (C) -> Bool, SURJ(f, s, t) && SURJ(g, t, u) \226\134\146 SURJ(compose(g, f), s, u)
      #|  \226\136\128 f : (A) -> B, \226\136\128 s : (A) -> Bool, \226\136\128 t : (B) -> Bool, \226\136\128 g : (B) -> C, \226\136\128 u : (C) -> Bool, BIJ(f, s, t) && BIJ(g, t, u) \226\134\146 BIJ(compose(g, f), s, u)
      #|  (u : (B) -> A)
      #|  \226\136\131 u : (B) -> A, \226\136\128 y : B, IN(y, (b : (B) -> Bool)) \226\134\146 IN(u(y), (a : (A) -> Bool)) && (f : (A) -> B)(u(y)) == y
      #|  \226\136\128 A : Bool, \226\136\128 B : ((B) -> A) -> Bool, (A \226\134\146 (\226\136\131 x : (B) -> A, B(x))) \226\134\146 (\226\136\131 x : (B) -> A, A \226\134\146 B(x))
      #|  \226\136\131 INV : ((A) -> B, (A) -> Bool, (B) -> Bool, B) -> A, \226\136\128 f : (A) -> B, \226\136\128 a : (A) -> Bool, \226\136\128 b : (B) -> Bool, SURJ(f, a, b) \226\134\146 INJ(INV(f, a, b), b, a) && (\226\136\128 x : B, IN(x, b) \226\134\146 f(INV(f, a, b, x)) == x)
      #|  (f : (A) -> B)
      #|  (f : (A) -> B)
      #|  (f : (A) -> B)
      #|  IN(INV((f : (A) -> B), (a : (A) -> Bool), (b : (B) -> Bool), f((x : A))), a)
      #|  (f : (A) -> B)(INV(f, (a : (A) -> Bool), (b : (B) -> Bool), f((x : A)))) == f(x)
      #|  IN((f : (A) -> B)((x : A)), (b : (B) -> Bool))
      #|  (f : (A) -> B)((x : A))
      #|  \226\136\128 f : (A) -> B, \226\136\128 a : (A) -> Bool, \226\136\128 b : (B) -> Bool, BIJ(f, a, b) \226\134\146 BIJ(INV(f, a, b), b, a)
      #|  (x : A)
      #|  INV((f : (A) -> B), (a : (A) -> Bool), (b : (B) -> Bool), f((x : A)))
      #|  (x : A)
      #|  INV((f : (A) -> B), (a : (A) -> Bool), (b : (B) -> Bool), f((x : A)))
      #|  \226\136\128 f : (A) -> B, \226\136\128 a : (A) -> Bool, \226\136\128 b : (B) -> Bool, \226\136\128 x : A, \226\136\128 y : B, BIJ(f, a, b) && IN(x, a) && IN(y, b) \226\134\146 (INV(f, a, b, y) == x) == (f(x) == y)
      #|  \226\136\128 a : (A) -> Bool, \226\136\128 b : (B) -> Bool, \226\136\128 f : (A) -> B, FINITE(a) && BIJ(f, a, b) \226\134\146 FINITE(b)
      #|  {(x : A) | IN(x, (a : (A) -> Bool)) && IN((f : (A) -> B)(x), (b : (B) -> Bool))}
      #|  (B : Bool) \226\134\146 (A : Bool) \226\134\146 B
      #|  (B : Bool) \226\134\146 (A : Bool) \226\134\146 B
      #|  SUBSET((a : (A) -> Bool), {(x : A) | IN(x, a) && IN((f : (A) -> B)(x), (b : (B) -> Bool))})
      #|  (a : (A) -> Bool)
      #|  (b : (B) -> Bool)
      #|  (f : (A) -> B)
      #|  \226\136\128 a : (A) -> Bool, \226\136\128 b : (B) -> Bool, \226\136\128 f : (A) -> B, FINITE(b) && INJ(f, a, b) \226\134\146 FINITE(a)
      #|  \226\136\128 a : (A) -> Bool, \226\136\128 b : (B) -> Bool, \226\136\128 f : (A) -> B, FINITE(b) && BIJ(f, a, b) \226\134\146 FINITE(a)
      #|  \226\136\128 a : (A) -> Bool, \226\136\128 b : (B) -> Bool, \226\136\128 f : (A) -> B, FINITE(a) && BIJ(f, a, b) \226\134\146 CARD(a) == CARD(b)
      #|  \226\136\128 x : (Num, Num), \226\136\128 i : Num, \226\136\128 j : Num, (FST(x) == i && SND(x) == j) == (x == (i, j))
      #|  SUC(0)
      #|  \226\136\128 u : (A) -> Bool, SING(u) \226\134\146 CARD(u) == 1
      #|  \226\136\128 x : A, FINITE({x})
      #|  (g : A)
      #|  (f : (A) -> Num)((g : A))
      #|  \226\136\128 f : (A) -> Num, \226\136\128 P : (A) -> Bool, (\226\136\128 n : Num, \226\136\128 g : A, f(g) == n \226\134\146 P(g)) \226\134\146 (\226\136\128 g : A, P(g))
      #|  (f : (A) -> B)
      #|  \226\136\128 b : (B) -> Bool, FUN({}, b) == {(u : A) => CHOICE(UNIV)}
      #|  ((t : A) == (s : A)) == true || (t == s) == false
      #|  (t : A)
      #|  (B : Bool) \226\134\146 (A : Bool) \226\134\146 B
      #|  (B : Bool) \226\134\146 (A : Bool) \226\134\146 B
      #|  (B : Bool) \226\134\146 (A : Bool) \226\134\146 B
      #|  (B : Bool) \226\134\146 (A : Bool) \226\134\146 B
      #|  !((t : A) == (s : A)) \226\134\146 (t == s) == false
      #|  (B : Bool) \226\134\146 (A : Bool) \226\134\146 B
      #|  (B : Bool) \226\134\146 (A : Bool) \226\134\146 B
      #|  (B : Bool) \226\134\146 (A : Bool) \226\134\146 B
      #|  (B : Bool) \226\134\146 (A : Bool) \226\134\146 B
      #|  (B : Bool) \226\134\146 (A : Bool) \226\134\146 B
      #|  (B : Bool) \226\134\146 (A : Bool) \226\134\146 B
      #|  (B : Bool) \226\134\146 (A : Bool) \226\134\146 B
      #|  (B : Bool) \226\134\146 (A : Bool) \226\134\146 B
      #|  (B : Bool) \226\134\146 (A : Bool) \226\134\146 B
      #|  (B : Bool) \226\134\146 (A : Bool) \226\134\146 B
      #|  (t : A) == (s : A)
      #|  (t : A)
      #|  (B : Bool) \226\134\146 (A : Bool) \226\134\146 B
      #|  (B : Bool) \226\134\146 (A : Bool) \226\134\146 B
      #|  (B : Bool) \226\134\146 (A : Bool) \226\134\146 B
      #|  (B : Bool) \226\134\146 (A : Bool) \226\134\146 B
      #|  (t : A)
      #|  (x : A) => if x == (s : A) { (v : B) } else { (u : (A) -> B)(x) }
      #|  (p : ((A) -> B, B))
      #|  (B : Bool) \226\134\146 (A : Bool) \226\134\146 B
      #|  (B : Bool) \226\134\146 (A : Bool) \226\134\146 B
      #|  (B : Bool) \226\134\146 (A : Bool) \226\134\146 B
      #|  (B : Bool) \226\134\146 (A : Bool) \226\134\146 B
      #|  (B : Bool) \226\134\146 (A : Bool) \226\134\146 B
      #|  (B : Bool) \226\134\146 (A : Bool) \226\134\146 B
      #|  (B : Bool) \226\134\146 (A : Bool) \226\134\146 B
      #|  (B : Bool) \226\134\146 (A : Bool) \226\134\146 B
      #|  (B : Bool) \226\134\146 (A : Bool) \226\134\146 B
      #|  (B : Bool) \226\134\146 (A : Bool) \226\134\146 B
      #|  (B : Bool) \226\134\146 (A : Bool) \226\134\146 B
      #|  (B : Bool) \226\134\146 (A : Bool) \226\134\146 B
      #|  (x : A) == (s : A)
      #|  (f2 : (A) -> B)
      #|  (f1 : (A) -> B)
      #|  (x : A) == (s : A)
      #|  (f : (A) -> B)((s : A))
      #|  (g : (A) -> B)
      #|  (g : (A) -> B) == ((x : A) => if x == (s : A) { CHOICE(UNIV) } else { (f : (A) -> B)(x) })
      #|  (f : (A) -> B)
      #|  (A : Bool) && (A \226\134\146 (B : Bool)) && (A \226\134\146 (C : Bool)) \226\134\146 (A && B) && A && C
      #|  (f : (A) -> B) => ((x : A) => if x == (s : A) { CHOICE(UNIV) } else { f(x) }, f(s))
      #|  \226\136\128 a : (A) -> Bool, \226\136\128 b : (B) -> Bool, \226\136\128 s : A, !IN(s, a) \226\134\146 (\226\136\131 F : ((A) -> B) -> ((A) -> B, B), BIJ(F, FUN(INSERT(s, a), b), {((u : (A) -> B), (v : B)) | IN(u, FUN(a, b)) && IN(v, b)}))
      #|  (FST : (((A) -> B, B), A) -> B)
      #|  (FST : (((A) -> B, B), A) -> B)
      #|  (x : A)
      #|  (t : A)
      #|  (t : A)
      #|  !((x : Num) == 0) \226\134\146 SUC(x - 1) == x
      #|  \226\136\128 a : (A) -> Bool, FINITE(a) && !(a == {}) \226\134\146 SUC(CARD(DELETE(a, CHOICE(a)))) == CARD(a)
      #|  (B : Bool) \226\134\146 (A : Bool) \226\134\146 B
      #|  (B : Bool) \226\134\146 (A : Bool) \226\134\146 B
      #|  (B : Bool) \226\134\146 (A : Bool) \226\134\146 B
      #|  (B : Bool) \226\134\146 (A : Bool) \226\134\146 B
      #|  (B : Bool) \226\134\146 (A : Bool) \226\134\146 B
      #|  (B : Bool) \226\134\146 (A : Bool) \226\134\146 B
      #|  (B : Bool) \226\134\146 (A : Bool) \226\134\146 B
      #|  HAS_SIZE(FUN(DELETE((a : (A) -> Bool), CHOICE(a)), (b : (B) -> Bool)), EXP(CARD(b), CARD(DELETE(a, CHOICE(a)))))
      #|  FINITE(DELETE((a : (A) -> Bool), CHOICE(a)))
      #|  (F' : ((A) -> B) -> ((A) -> B, B))
      #|  CARD(FUN((a : (A) -> Bool), (b : (B) -> Bool))) == CARD({((u : (A) -> B), (v : B)) | IN(u, FUN(DELETE(a, CHOICE(a)), b)) && IN(v, b)})
      #|  (F' : ((A) -> B) -> ((A) -> B, B))
      #|  {((u : (A) -> B), (v : B)) | IN(u, FUN(DELETE((a : (A) -> Bool), CHOICE(a)), (b : (B) -> Bool))) && IN(v, b)}
      #|  :B
      #|  :((A) -> B, B)
      #|  :A
      #|  :(A) -> B
      #|  FUN((a : (A) -> Bool), (b : (B) -> Bool))
      #|  FINITE(FUN((a : (A) -> Bool), (b : (B) -> Bool)))
      #|  \226\136\128 x : Num, x == SUC((n : Num)) \226\134\146 !(x == 0)
      #|  !((a : (A) -> Bool) == {})
      #|  CHOICE((a : (A) -> Bool))
      #|  (b : (B) -> Bool)
      #|  DELETE((a : (A) -> Bool), CHOICE(a))
      #|  HAS_SIZE(FUN(DELETE((a : (A) -> Bool), CHOICE(a)), (b : (B) -> Bool)), EXP(CARD(b), CARD(DELETE(a, CHOICE(a)))))
      #|  \226\136\128 n : Num, SUC(n) - 1 == n
      #|  \226\136\128 x : Num, x == SUC((n : Num)) \226\134\146 !(x == 0)
      #|  IN(CHOICE((a : (A) -> Bool)), a)
      #|  CARD(DELETE((a : (A) -> Bool), CHOICE(a))) == (n : Num)
      #|  (a : (A) -> Bool) == {}
      #|  :A
      #|  :(A) -> Bool
      #|  (CARD : ((A) -> Bool) -> Num)
      #|  \226\136\128 b : (B) -> Bool, \226\136\128 a : (A) -> Bool, FINITE(a) && FINITE(b) \226\134\146 HAS_SIZE(FUN(a, b), EXP(CARD(b), CARD(a)))
      #|  DELETE((a : (A) -> Bool), CHOICE(a))
      #|  (drop0 : ((A, B)) -> B)((u : (A, B))) == SND(u)
      #|  (drop1 : ((A, B, C)) -> C)((u : (A, B, C))) == SND(SND(u))
      #|  (drop2 : ((A, B, C, D)) -> D)((u : (A, B, C, D))) == SND(SND(SND(u)))
      #|  (drop3 : ((A, B, C, D, E)) -> E)((u : (A, B, C, D, E))) == SND(SND(SND(SND(u))))
      #|  (part0 : ((A, B)) -> A)((u : (A, B))) == FST(u)
      #|  (part1 : ((A, B, C)) -> B)((u : (A, B, C))) == FST(drop0(u))
      #|  (part2 : ((A, B, C, D)) -> C)((u : (A, B, C, D))) == FST(drop1(u))
      #|  (part3 : ((A, B, C, D, E)) -> D)((u : (A, B, C, D, E))) == FST(drop2(u))
      #|  (part4 : ((A, B, C, D, E, F)) -> E)((u : (A, B, C, D, E, F))) == FST(drop3(u))
      #|  (part5 : ((A, B, C, D, E, F, G)) -> F)((u : (A, B, C, D, E, F, G))) == FST(SND(SND(SND(SND(SND(u))))))
      #|  (part6 : ((A, B, C, D, E, F, G, H)) -> G)((u : (A, B, C, D, E, F, G, H))) == FST(SND(SND(SND(SND(SND(SND(u)))))))
      #|  (part7 : ((A, B, C, D, E, F, G, H, I)) -> H)((u : (A, B, C, D, E, F, G, H, I))) == FST(SND(SND(SND(SND(SND(SND(SND(u))))))))
      #|  (euclid_euclid_plus : ((Num) -> Real, (Num) -> Real, Num) -> Real)
      #|  :(A, B) -> B
      #|  (euclid_scale : (Real, (Num) -> Real, Num) -> Real)((t : Real), (f : (Num) -> Real)) == ((i : Num) => t * f(i))
      #|  euclid_euclid_scale
      #|  (euclid_neg : ((Num) -> Real, Num) -> Real)((f : (Num) -> Real)) == ((i : Num) => -f(i))
      #|  euclid_euclid_neg
      #|  (euclid_euclid_minus : ((Num) -> Real, (Num) -> Real, Num) -> Real)
      #|  (euclid_plus : ((Num) -> Real, (Num) -> Real, Num) -> Real)((f : (Num) -> Real), (g : (Num) -> Real)) == ((i : Num) => f(i) + g(i))
      #|  (euclid : (Num, (Num) -> Real) -> Bool)((n : Num), (v : (Num) -> Real)) == (\226\136\128 m : Num, n <= m \226\134\146 v(m) == real_of_num(0))
      #|  (euclidean : ((Num) -> Real) -> Bool)((v : (Num) -> Real)) == (\226\136\131 n : Num, euclid_euclid(n, v))
      #|  (euclid_minus : ((Num) -> Real, (Num) -> Real, Num) -> Real)((f : (Num) -> Real), (g : (Num) -> Real)) == ((i : Num) => f(i) - g(i))
      #|  (euclid0 : (Num) -> Real) == ((i : Num) => real_of_num(0))
      #|  (coord : (Num, (Num) -> Real) -> Real)((i : Num), (f : (Num) -> Real)) == f(i)
      #|  (dot : ((Num) -> Real, (Num) -> Real) -> Real)((f : (Num) -> Real), (g : (Num) -> Real)) == LET((n : Num) => LET_END(sum((0, n), (i : Num) => f(i) * g(i))), min_num((m : Num) => euclid_euclid(m, f) && euclid_euclid(m, g)))
      #|  (norm : ((Num) -> Real) -> Real)((f : (Num) -> Real)) == sqrt(euclid_dot(f, f))
      #|  (d_euclid : ((Num) -> Real, (Num) -> Real) -> Real)((f : (Num) -> Real), (g : (Num) -> Real)) == euclid_norm(f - g)
      #|  GABS((f : ((Num, Num), (Num, Num) -> Real, Num) -> Real) => \226\136\128 n : Num, \226\136\128 m : Num, GEQ(f((n, m)), (f : (Num, Num) -> Real) => (sm : (Num, Num, (Num, Num) -> Real, Num) -> Real)(n, m, f)))
      #|  (\226\136\128 f : (Num, Num) -> Real, \226\136\128 n : Num, (sm : (Num, Num, (Num, Num) -> Real, Num) -> Real)(n, 0, f) == ((n : Num) => real_of_num(0))) && (\226\136\128 f : (Num, Num) -> Real, \226\136\128 m : Num, \226\136\128 n : Num, sm(n, SUC(m), f) == sm(n, m, f) + f(n + m))
      #|  \226\136\131 sum_vector : ((Num, Num), (Num, Num) -> Real, Num) -> Real, (\226\136\128 f : (Num, Num) -> Real, \226\136\128 n : Num, sum_vector((n, 0), f) == ((n : Num) => real_of_num(0))) && (\226\136\128 f : (Num, Num) -> Real, \226\136\128 m : Num, \226\136\128 n : Num, sum_vector((n, SUC(m)), f) == sum_vector((n, m), f) + f(n + m))
      #|  (mk_segment : ((Num) -> Real, (Num) -> Real, (Num) -> Real) -> Bool)((x : (Num) -> Real), (y : (Num) -> Real)) == {(u : (Num) -> Real) | \226\136\131 a : Real, real_of_num(0) <= a && a <= real_of_num(1) && u == euclid_euclid_scale(a, x) + euclid_euclid_scale(real_of_num(1) - a, y)}
      #|  (mk_open_segment : ((Num) -> Real, (Num) -> Real, (Num) -> Real) -> Bool)((x : (Num) -> Real), (y : (Num) -> Real)) == {(u : (Num) -> Real) | \226\136\131 a : Real, real_of_num(0) < a && a < real_of_num(1) && u == euclid_euclid_scale(a, x) + euclid_euclid_scale(real_of_num(1) - a, y)}
      #|  (convex : (((Num) -> Real) -> Bool) -> Bool)((S : ((Num) -> Real) -> Bool)) == (\226\136\128 x : (Num) -> Real, \226\136\128 y : (Num) -> Real, S(x) && S(y) \226\134\146 SUBSET(euclid_mk_segment(x, y), S))
      #|  (convex_hull : (((Num) -> Real) -> Bool, (Num) -> Real) -> Bool)((S : ((Num) -> Real) -> Bool)) == {(u : (Num) -> Real) | \226\136\131 f : (Num, Num) -> Real, \226\136\131 alpha : (Num) -> Real, \226\136\131 m : Num, (\226\136\128 n : Num, n < m \226\134\146 S(f(n))) && sum((0, m), alpha) == real_of_num(1) && (\226\136\128 n : Num, n < m \226\134\146 real_of_num(0) <= alpha(n)) && u == sum_vector((0, m), (n : Num) => euclid_euclid_scale(alpha(n), f(n)))}
      #|  (affine_hull : (((Num) -> Real) -> Bool, (Num) -> Real) -> Bool)((S : ((Num) -> Real) -> Bool)) == {(u : (Num) -> Real) | \226\136\131 f : (Num, Num) -> Real, \226\136\131 alpha : (Num) -> Real, \226\136\131 m : Num, (\226\136\128 n : Num, n < m \226\134\146 S(f(n))) && sum((0, m), alpha) == real_of_num(1) && u == sum_vector((0, m), (n : Num) => euclid_euclid_scale(alpha(n), f(n)))}
      #|  (mk_line : ((Num) -> Real, (Num) -> Real, (Num) -> Real) -> Bool)((x : (Num) -> Real), (y : (Num) -> Real)) == {(z : (Num) -> Real) | \226\136\131 t : Real, z == euclid_euclid_scale(t, x) + euclid_euclid_scale(real_of_num(1) - t, y)}
      #|  (affine : (((Num) -> Real) -> Bool) -> Bool)((S : ((Num) -> Real) -> Bool)) == (\226\136\128 x : (Num) -> Real, \226\136\128 y : (Num) -> Real, S(x) && S(y) \226\134\146 SUBSET(euclid_mk_line(x, y), S))
      #|  (affine_dim : (Num, ((Num) -> Real) -> Bool) -> Bool)((n : Num), (S : ((Num) -> Real) -> Bool)) == ((\226\136\131 T : ((Num) -> Real) -> Bool, HAS_SIZE(T, SUC(n)) && euclid_affine_hull(T) == euclid_affine_hull(S)) && (\226\136\128 T : ((Num) -> Real) -> Bool, \226\136\128 m : Num, HAS_SIZE(T, SUC(m)) && m < n \226\134\146 !(euclid_affine_hull(T) == euclid_affine_hull(S))))
      #|  (collinear : (((Num) -> Real) -> Bool) -> Bool)((S : ((Num) -> Real) -> Bool)) == (\226\136\131 n : Num, euclid_affine_dim(n, S) && n < 2)
      #|  (coplanar : (((Num) -> Real) -> Bool) -> Bool)((S : ((Num) -> Real) -> Bool)) == (\226\136\131 n : Num, euclid_affine_dim(n, S) && n < 3)
      #|  (line : (((Num) -> Real) -> Bool) -> Bool)((L : ((Num) -> Real) -> Bool)) == (euclid_affine(L) && euclid_affine_dim(1, L))
      #|  (plane : (((Num) -> Real) -> Bool) -> Bool)((P : ((Num) -> Real) -> Bool)) == (euclid_affine(P) && euclid_affine_dim(2, P))
      #|  (space : (((Num) -> Real) -> Bool) -> Bool)((R : ((Num) -> Real) -> Bool)) == (euclid_affine(R) && euclid_affine_dim(3, R))
      #|  (mk_open_half_set : (((Num) -> Real) -> Bool, ((Num) -> Real) -> Bool, (Num) -> Real) -> Bool)((L : ((Num) -> Real) -> Bool), (S : ((Num) -> Real) -> Bool)) == {(u : (Num) -> Real) | \226\136\131 t : Real, \226\136\131 v : (Num) -> Real, \226\136\131 c : (Num) -> Real, L(v) && S(c) && real_of_num(0) < t && u == euclid_euclid_scale(t, c - v) + euclid_euclid_scale(real_of_num(1) - t, v)}
      #|  (mk_half_set : (((Num) -> Real) -> Bool, ((Num) -> Real) -> Bool, (Num) -> Real) -> Bool)((L : ((Num) -> Real) -> Bool), (S : ((Num) -> Real) -> Bool)) == {(u : (Num) -> Real) | \226\136\131 t : Real, \226\136\131 v : (Num) -> Real, \226\136\131 c : (Num) -> Real, L(v) && S(c) && real_of_num(0) <= t && u == euclid_euclid_scale(t, c - v) + euclid_euclid_scale(real_of_num(1) - t, v)}
      #|  (mk_angle : ((Num) -> Real, (Num) -> Real, (Num) -> Real, (Num) -> Real) -> Bool)((x : (Num) -> Real), (y : (Num) -> Real), (z : (Num) -> Real)) == UNION(euclid_mk_half_set({x}, {y}), euclid_mk_half_set({x}, {z}))
      #|  (mk_signed_angle : ((Num) -> Real, (Num) -> Real, (Num) -> Real) -> (((Num) -> Real) -> Bool, ((Num) -> Real) -> Bool))((x : (Num) -> Real), (y : (Num) -> Real), (z : (Num) -> Real)) == (euclid_mk_half_set({x}, {y}), euclid_mk_half_set({x}, {z}))
      #|  (mk_convex_cone : ((Num) -> Real, ((Num) -> Real) -> Bool, (Num) -> Real) -> Bool)((v : (Num) -> Real), (S : ((Num) -> Real) -> Bool)) == euclid_mk_half_set({v}, euclid_convex_hull(S))
      #|  (packing : (((Num) -> Real) -> Bool) -> Bool)((S : ((Num) -> Real) -> Bool)) == (\226\136\128 x : (Num) -> Real, \226\136\128 y : (Num) -> Real, S(x) && S(y) && euclid_d_euclid(x, y) < real_of_num(2) \226\134\146 x == y)
      #|  (saturated_packing : (((Num) -> Real) -> Bool) -> Bool)((S : ((Num) -> Real) -> Bool)) == (euclid_packing(S) && (\226\136\128 z : (Num) -> Real, euclid_affine_hull(S, z) \226\134\146 (\226\136\131 x : (Num) -> Real, S(x) && euclid_d_euclid(x, z) < real_of_num(2))))
      #|  (cross_product3 : ((Num) -> Real, (Num) -> Real, Num) -> Real)((v1 : (Num) -> Real), (v2 : (Num) -> Real)) == LET((x1 : Real) => (x2 : Real) => (x3 : Real) => LET_END(LET((y1 : Real) => (y2 : Real) => (y3 : Real) => LET_END((k : Num) => if k == 0 { x2 * y3 - x3 * y2 } else { if k == 1 { x3 * y1 - x1 * y3 } else { if k == 2 { x1 * y2 - x2 * y1 } else { real_of_num(0) } } }), v2(0), v2(1), v2(2))), v1(0), v1(1), v1(2))
      #|  (triple_product : ((Num) -> Real, (Num) -> Real, (Num) -> Real) -> Real)((v1 : (Num) -> Real), (v2 : (Num) -> Real), (v3 : (Num) -> Real)) == euclid_dot(v1, euclid_cross_product3(v2, v3))
      #|  (mk_triangle : ((Num) -> Real, (Num) -> Real, (Num) -> Real, (Num) -> Real) -> Bool)((v1 : (Num) -> Real), (v2 : (Num) -> Real), (v3 : (Num) -> Real)) == UNION(euclid_mk_segment(v1, v2), UNION(euclid_mk_segment(v2, v3), euclid_mk_segment(v3, v1)))
      #|  (mk_interior_triangle : ((Num) -> Real, (Num) -> Real, (Num) -> Real, (Num) -> Real) -> Bool)((v1 : (Num) -> Real), (v2 : (Num) -> Real), (v3 : (Num) -> Real)) == INTER(euclid_mk_open_half_set(euclid_mk_line(v1, v2), {v3}), INTER(euclid_mk_open_half_set(euclid_mk_line(v2, v3), {v1}), euclid_mk_open_half_set(euclid_mk_line(v3, v1), {v2})))
      #|  (mk_triangular_region : ((Num) -> Real, (Num) -> Real, (Num) -> Real, (Num) -> Real) -> Bool)((v1 : (Num) -> Real), (v2 : (Num) -> Real), (v3 : (Num) -> Real)) == UNION(euclid_mk_triangle(v1, v2, v3), euclid_mk_interior_triangle(v1, v2, v3))
      #|  \226\136\128 L : ((Num) -> Real) -> Bool, \226\136\128 S : ((Num) -> Real) -> Bool, euclid_convex(euclid_mk_half_set(L, S))
      #|  \226\136\128 L : ((Num) -> Real) -> Bool, \226\136\128 S : ((Num) -> Real) -> Bool, euclid_convex(euclid_mk_open_half_set(L, S))
      #|  \226\136\128 S : ((Num) -> Real) -> Bool, euclid_affine_dim(0, S) == SING(S)
      #|  \226\136\128 S : ((Num) -> Real) -> Bool, euclid_convex(euclid_convex_hull(S))
      #|  \226\136\128 S : ((Num) -> Real) -> Bool, \226\136\128 T : ((Num) -> Real) -> Bool, euclid_convex(T) && SUBSET(S, T) \226\134\146 SUBSET(euclid_convex_hull(S), T)
      #|  \226\136\128 S : ((Num) -> Real) -> Bool, euclid_affine(euclid_affine_hull(S))
      #|  \226\136\128 S : ((Num) -> Real) -> Bool, \226\136\128 T : ((Num) -> Real) -> Bool, euclid_affine(T) && SUBSET(S, T) \226\134\146 SUBSET(euclid_affine_hull(S), T)
      #|  \226\136\128 x : (Num) -> Real, \226\136\128 y : (Num) -> Real, !(x == y) \226\134\146 euclid_affine_dim(1, euclid_mk_line(x, y))
      #|  \226\136\128 S : ((Num) -> Real) -> Bool, euclid_affine_hull(S) == euclid_affine_hull(euclid_convex_hull(S))
      #|  \226\136\128 S : ((Num) -> Real) -> Bool, euclid_convex_hull(S) == euclid_convex_hull(euclid_convex_hull(S))
      #|  \226\136\128 n : Num, euclid_affine_dim(n, euclid_euclid(n))
      #|  \226\136\128 m : Num, \226\136\128 n : Num, \226\136\128 T : ((Num) -> Real) -> Bool, \226\136\128 S : ((Num) -> Real) -> Bool, euclid_affine_dim(m, T) && euclid_affine_dim(n, S) && SUBSET(T, S) \226\134\146 m <= n
      #|  \226\136\128 x : (Num) -> Real, \226\136\128 y : (Num) -> Real, !(x == y) \226\134\146 existsunique((L : ((Num) -> Real) -> Bool) => L(x) && L(y) && euclid_line(L))
      #|  \226\136\128 L : ((Num) -> Real) -> Bool, euclid_line(L) \226\134\146 (\226\136\131 f : ((Num) -> Real) -> Real, BIJ(f, L, UNIV) && (\226\136\128 x : (Num) -> Real, \226\136\128 y : (Num) -> Real, L(x) && L(y) \226\134\146 euclid_d_euclid(x, y) == abs(f(x) - f(y))))
      #|  \226\136\128 n : Num, euclid_affine_dim(n, (P : ((Num) -> Real) -> Bool)) \226\134\146 (\226\136\131 S : ((Num) -> Real) -> Bool, SUBSET(S, P) && HAS_SIZE(S, n) && euclid_affine_dim(n, S))
      #|  \226\136\128 P : ((Num) -> Real) -> Bool, \226\136\128 x : (Num) -> Real, \226\136\128 y : (Num) -> Real, euclid_plane(P) && P(x) && P(y) \226\134\146 SUBSET(euclid_mk_line(x, y), P)
      #|  \226\136\128 S : ((Num) -> Real) -> Bool, HAS_SIZE(S, 3) \226\134\146 (\226\136\131 P : ((Num) -> Real) -> Bool, euclid_plane(P) && SUBSET(S, P))
      #|  \226\136\128 S : ((Num) -> Real) -> Bool, HAS_SIZE(S, 3) \226\134\146 euclid_collinear(S) || existsunique((P : ((Num) -> Real) -> Bool) => euclid_plane(P) && SUBSET(S, P))
      #|  \226\136\128 P : ((Num) -> Real) -> Bool, \226\136\128 Q : ((Num) -> Real) -> Bool, euclid_plane(P) && euclid_plane(Q) \226\134\146 INTER(P, Q) == {} || euclid_line(INTER(P, Q)) || P == Q
      #|  \226\136\128 P : ((Num) -> Real) -> Bool, \226\136\128 L : ((Num) -> Real) -> Bool, euclid_plane(P) && euclid_line(L) && SUBSET(L, P) \226\134\146 (\226\136\131 A : ((Num) -> Real) -> Bool, \226\136\131 B : ((Num) -> Real) -> Bool, INTER(A, B) == {} && INTER(A, L) == {} && INTER(B, L) == {} && UNION(L, UNION(A, B)) == P && (\226\136\128 c : (Num) -> Real, \226\136\128 u : ((Num) -> Real) -> Bool, P(c) && u == euclid_mk_open_half_set(L, {c}) \226\134\146 u == A || u == B || u == L) && (\226\136\128 a : (Num) -> Real, \226\136\128 b : (Num) -> Real, A(a) && B(b) \226\134\146 !(INTER((segment : ((Num) -> Real, (Num) -> Real, (Num) -> Real) -> Bool)(a, b), L) == {})))
      #|  \226\136\128 R : ((Num) -> Real) -> Bool, \226\136\128 P : ((Num) -> Real) -> Bool, euclid_space(R) && euclid_plane(P) && SUBSET(P, R) \226\134\146 (\226\136\131 A : ((Num) -> Real) -> Bool, \226\136\131 B : ((Num) -> Real) -> Bool, INTER(A, B) == (EMRTY : ((Num) -> Real) -> Bool) && INTER(A, P) == EMRTY && INTER(B, P) == EMRTY && UNION(P, UNION(A, B)) == R && (\226\136\128 c : (Num) -> Real, \226\136\128 u : ((Num) -> Real) -> Bool, R(c) && u == euclid_mk_open_half_set(P, {c}) \226\134\146 u == A || u == B || u == P) && (\226\136\128 a : (Num) -> Real, \226\136\128 b : (Num) -> Real, A(a) && B(b) \226\134\146 !(INTER((segment : ((Num) -> Real, (Num) -> Real, _) -> Bool)(a, b), (L : (_) -> Bool)) == {})))
      #|  (metric_space : (((A) -> Bool, (A, A) -> Real)) -> Bool)(((X : (A) -> Bool), (d : (A, A) -> Real))) == (\226\136\128 x : A, \226\136\128 y : A, \226\136\128 z : A, X(x) && X(y) && X(z) \226\134\146 real_of_num(0) <= d(x, y) && (real_of_num(0) == d(x, y)) == (x == y) && d(x, y) == d(y, x) && d(x, z) <= d(x, y) + d(y, z))
      #|  (set_translate : ((Num) -> Real, ((Num) -> Real) -> Bool, (Num) -> Real) -> Bool)((v : (Num) -> Real), (X : ((Num) -> Real) -> Bool)) == {(z : (Num) -> Real) | \226\136\131 x : (Num) -> Real, X(x) && z == v + x}
      #|  (set_scale : (Real, ((Num) -> Real) -> Bool, (Num) -> Real) -> Bool)((r : Real), (X : ((Num) -> Real) -> Bool)) == {(z : (Num) -> Real) | \226\136\131 x : (Num) -> Real, X(x) && z == euclid_euclid_scale(r, x)}
      #|  (mk_rectangle : ((Num) -> Real, (Num) -> Real, (Num) -> Real) -> Bool)((a : (Num) -> Real), (b : (Num) -> Real)) == {(z : (Num) -> Real) | \226\136\128 i : Num, a(i) <= z(i) && z(i) < b(i)}
      #|  (one_vec : (Num, Num) -> Real)((n : Num)) == ((i : Num) => if i < n { real_of_num(1) } else { real_of_num(0) })
      #|  (mk_cube : (Num, Num, (Num) -> Int, (Num) -> Real) -> Bool)((n : Num), (k : Num), (v : (Num) -> Int)) == LET((r : Real) => LET_END(LET((vv : (Num) -> Real) => LET_END(euclid_mk_rectangle(euclid_euclid_scale(r, vv), euclid_euclid_scale(r, vv + euclid_one_vec(n)))), (i : Num) => real_of_int(v(i)))), twopow(-int_of_num(k)))
      #|  (inner_cube : (Num, Num, ((Num) -> Real) -> Bool, (Num) -> Int) -> Bool)((n : Num), (k : Num), (A : ((Num) -> Real) -> Bool)) == {(v : (Num) -> Int) | SUBSET(euclid_mk_cube(n, k, v), A) && (\226\136\128 i : Num, n < i \226\134\146 int_of_num(0) == v(i))}
      #|  (outer_cube : (Num, Num, ((Num) -> Real) -> Bool, (Num) -> Int) -> Bool)((n : Num), (k : Num), (A : ((Num) -> Real) -> Bool)) == {(v : (Num) -> Int) | !(INTER(euclid_mk_cube(n, k, v), A) == {}) && (\226\136\128 i : Num, n < i \226\134\146 int_of_num(0) == v(i))}
      #|  (inner_vol : (Num, Num, ((Num) -> Real) -> Bool) -> Real)((n : Num), (k : Num), (A : ((Num) -> Real) -> Bool)) == real_of_num(CARD(euclid_inner_cube(n, k, A))) * twopow(-int_of_num(n * k))
      #|  (outer_vol : (Num, Num, ((Num) -> Real) -> Bool) -> Real)((n : Num), (k : Num), (A : ((Num) -> Real) -> Bool)) == real_of_num(CARD(euclid_outer_cube(n, k, A))) * twopow(-int_of_num(n * k))
      #|  (euclid_bounded : (((Num) -> Real) -> Bool) -> Bool)((A : ((Num) -> Real) -> Bool)) == (\226\136\131 R : Real, \226\136\128 x : (Num) -> Real, \226\136\128 i : Num, A(x) \226\134\146 x(i) < R)
      #|  (vol : (Num, ((Num) -> Real) -> Bool) -> Real)((n : Num), (A : ((Num) -> Real) -> Bool)) == lim((k : Num) => euclid_outer_vol(n, k, A))
      #|  (op_plus : (Num, Num) -> Num)
      #|  (op_minus : (Num, Num) -> Num)
      #|  (op_star : (Num, Num) -> Num)
      #|  EXP
      #|  DIV
      #|  MOD
      #|  (op_lt : (Num, Num) -> Bool)
      #|  (op_lt_eq : (Num, Num) -> Bool)
      #|  (op_gt : (Num, Num) -> Bool)
      #|  (op_gt_eq : (Num, Num) -> Bool)
      #|  int_add
      #|  int_sub
      #|  int_mul
      #|  int_pow
      #|  int_lt
      #|  int_le
      #|  int_gt
      #|  int_ge
      #|  int_neg
      #|  int_of_num
      #|  int_abs
      #|  real_add
      #|  real_sub
      #|  real_mul
      #|  real_pow
      #|  real_lt
      #|  real_le
      #|  real_gt
      #|  real_ge
      #|  real_neg
      #|  real_of_num
      #|  real_abs
      #|  real_add
      #|  real_sub
      #|  real_mul
      #|  op_slash
      #|  real_lt
      #|  real_le
      #|  real_gt
      #|  real_ge
      #|  real_neg
      #|  real_pow
      #|  inv
      #|  real_abs
      #|  real_of_num
      #|  summable((n : Num) => (f : (Num) -> Real)(n + (k : Num))) && suminf((n : Num) => f(n + k)) <= suminf((n : Num) => (g : (Num) -> Real)(n + k))
      #|  sums((n : Num) => (f : (Num) -> Real)(n + (k : Num)), (s : Real) - sum((0, k), f))
      #|  \226\136\128 s : Real, \226\136\128 f : (Num) -> Real, \226\136\128 g : (Num) -> Real, sums(f, s) && summable(g) \226\134\146 (\226\136\128 k : Num, (\226\136\128 n : Num, abs(f(n + k)) <= g(n + k)) \226\134\146 s - sum((0, k), f) <= suminf((n : Num) => g(n + k)))
      #|  (k : Num)
      #|  (k : Num)
      #|  (k : Num)
      #|  -(s : Real) - -(u : Real) <= (x : Real) \226\134\146 -x <= s - u
      #|  \226\136\128 k : Num, (\226\136\128 n : Num, abs(((p : Num) => -(f : (Num) -> Real)(p))(n + k)) <= (g : (Num) -> Real)(n + k)) \226\134\146 -(s : Real) - sum((0, k), (p : Num) => -f(p)) <= suminf((n : Num) => g(n + k))
      #|  \226\136\128 s : Real, \226\136\128 f : (Num) -> Real, \226\136\128 g : (Num) -> Real, sums(f, s) && (\226\136\128 n : Num, abs(f(n)) <= g(n)) && summable(g) \226\134\146 (\226\136\128 k : Num, abs(s - sum((0, k), f)) <= suminf((n : Num) => g(n + k)))
      #|  real_of_num(0) < real_of_num((n : Num)) && real_of_num(n) <= (a : Real) \226\134\146 inv(a) <= inv(real_of_num(n))
      #|  abs(real_of_num((n : Num))) == real_of_num(n)
      #|  (a : Real) <= (b : Real) \226\134\146 real_of_num((n : Num)) * a <= real_of_num(n) * b
      #|  1 <= (n : Num) \226\134\146 0 < n
      #|  abs(real_of_num(4) * (u : Real)) <= real_of_num(4) / real_of_num(9) && abs(real_of_num(2) * (v : Real)) <= real_of_num(2) / real_of_num(12) && abs(real_of_num(1) * (w : Real)) <= real_of_num(1) / real_of_num(13) && abs(real_of_num(1) * (x : Real)) <= real_of_num(1) / real_of_num(14) \226\134\146 abs(real_of_num(4) * u - real_of_num(2) * v - real_of_num(1) * w - real_of_num(1) * x) <= real_of_num(4) / real_of_num(9) + (real_of_num(2) / real_of_num(12) + (real_of_num(1) / real_of_num(13) + real_of_num(1) / real_of_num(14)))
      #|  real_of_num(4) / real_of_num(9) + (real_of_num(2) / real_of_num(12) + (real_of_num(1) / real_of_num(13) + real_of_num(1) / real_of_num(14)))
      #|  \226\136\128 n : Num, 1 <= n \226\134\146 abs(real_of_num(4) / real_of_num(8 * n + 1) - real_of_num(2) / real_of_num(8 * n + 4) - real_of_num(1) / real_of_num(8 * n + 5) - real_of_num(1) / real_of_num(8 * n + 6)) <= real_of_num(622) / real_of_num(819)
      #|  (pi_fun : (Num) -> Real)((n : Num)) == inv(pow(real_of_num(16), n)) * (real_of_num(4) / real_of_num(8 * n + 1) - real_of_num(2) / real_of_num(8 * n + 4) - real_of_num(1) / real_of_num(8 * n + 5) - real_of_num(1) / real_of_num(8 * n + 6))
      #|  (pi_bound_fun : (Num) -> Real)((n : Num)) == (if n == 0 { real_of_num(8) } else { real_of_num(15) / real_of_num(16) * inv(pow(real_of_num(16), n)) })
      #|  real_of_num(0) < real_of_num(16)
      #|  !((k : Num) == 0) \226\134\146 1 <= k
      #|  real_of_num(622) / real_of_num(819) <= real_of_num(15) / real_of_num(16)
      #|  \226\136\128 x : Real, \226\136\128 y : Real, \226\136\128 z : Real, real_of_num(0) < z && y <= x \226\134\146 z * y <= z * x
      #|  abs(real_of_num((n : Num))) == real_of_num(n)
      #|  (a : Real) * (b : Real) == b * a
      #|  \226\136\128 k : Num, abs(trig_pi_fun(k)) <= trig_pi_bound_fun(k)
      #|  abs(real_of_num(1) / real_of_num(16)) < real_of_num(1)
      #|  \226\136\128 k : Num, sums((n : Num) => inv(pow(real_of_num(16), k)) * inv(pow(real_of_num(16), n)), inv(pow(real_of_num(16), k)) * (real_of_num(16) / real_of_num(15)))
      #|  (b : Real) * ((a : Real) * (c : Real)) == b * real_of_num(1) \226\134\146 a * b * c == b
      #|  (x : Real) == (y : Real) \226\134\146 sums((a : (Num) -> Real), x) \226\134\146 sums(a, y)
      #|  (k : Num)
      #|  sums((n : Num) => real_of_num(15) / real_of_num(16) * (pow(inv(real_of_num(16)), (k : Num)) * inv(pow(real_of_num(16), n))), real_of_num(15) / real_of_num(16) * (inv(pow(real_of_num(16), k)) * (real_of_num(16) / real_of_num(15))))
      #|  0 < (k : Num) \226\134\146 !((n : Num) + k == 0)
      #|  (n : Num)
      #|  ((n : Num) => trig_pi_bound_fun(n + (k : Num))) == ((n : Num) => real_of_num(15) / real_of_num(16) * (pow(inv(real_of_num(16)), k) * inv(pow(real_of_num(16), n))))
      #|  \226\136\128 k : Num, 0 < k \226\134\146 sums((n : Num) => trig_pi_bound_fun(n + k), inv(pow(real_of_num(16), k)))
      #|  suminf((n : Num) => trig_pi_bound_fun(n + (k : Num))) == inv(pow(real_of_num(16), k))
      #|  trig_pi_bound_fun
      #|  trig_pi_fun
      #|  pi
      #|  \226\136\128 k : Num, 0 < k \226\134\146 abs(pi - sum((0, k), trig_pi_fun)) <= inv(pow(real_of_num(16), k))
      #|  (k : Num)
      #|  EXP(2, 4)
      #|  \226\136\128 n : Num, inv(pow(real_of_num(16), n)) == twopow(-int_of_num(4 * n))
      #|dirac_delta =  |- (#forall:fun(fun(num,bool),bool) (\i:num. ((#=:fun(fun(num,real),fun(fun(num,real),bool)) (#dirac_delta:fun(num,fun(num,real)) i:num)) (\j:num. (((#COND:fun(bool,fun(real,fun(real,real))) ((#=:fun(num,fun(num,bool)) i:num) j:num)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))))))
      #|min_num =  |- (#forall:fun(fun(fun(num,bool),bool),bool) (\X:fun(num,bool). ((#=:fun(num,fun(num,bool)) (#min_num:fun(fun(num,bool),num) X:fun(num,bool))) (#@:fun(fun(num,bool),num) (\m:num. ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(num,fun(fun(num,bool),bool)) m:num) X:fun(num,bool))) (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(num,fun(fun(num,bool),bool)) n:num) X:fun(num,bool))) ((#<=:fun(num,fun(num,bool)) m:num) n:num))))))))))
      #|min_least =  |- (#forall:fun(fun(fun(num,bool),bool),bool) (\X:fun(num,bool). (#forall:fun(fun(num,bool),bool) (\c:num. ((#==>:fun(bool,fun(bool,bool)) (X:fun(num,bool) c:num)) ((#/\:fun(bool,fun(bool,bool)) (X:fun(num,bool) (#min_num:fun(fun(num,bool),num) X:fun(num,bool)))) ((#<=:fun(num,fun(num,bool)) (#min_num:fun(fun(num,bool),num) X:fun(num,bool))) c:num)))))))
      #|max_real =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(real,bool),bool) (\y:real. ((#=:fun(real,fun(real,bool)) ((#max_real:fun(real,fun(real,real)) x:real) y:real)) (((#COND:fun(bool,fun(real,fun(real,real))) ((#real_lt:fun(real,fun(real,bool)) y:real) x:real)) x:real) y:real))))))
      #|min_real =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(real,bool),bool) (\y:real. ((#=:fun(real,fun(real,bool)) ((#min_real:fun(real,fun(real,real)) x:real) y:real)) (((#COND:fun(bool,fun(real,fun(real,real))) ((#real_lt:fun(real,fun(real,bool)) x:real) y:real)) x:real) y:real))))))
      #|deriv =  |- (#forall:fun(fun(fun(real,real),bool),bool) (\f:fun(real,real). (#forall:fun(fun(real,bool),bool) (\x:real. ((#=:fun(real,fun(real,bool)) ((#deriv:fun(fun(real,real),fun(real,real)) f:fun(real,real)) x:real)) (#@:fun(fun(real,bool),real) (\d:real. (((#diffl:fun(fun(real,real),fun(real,fun(real,bool))) f:fun(real,real)) d:real) x:real))))))))
      #|deriv2 =  |- (#forall:fun(fun(fun(real,real),bool),bool) (\f:fun(real,real). ((#=:fun(fun(real,real),fun(fun(real,real),bool)) (#deriv2:fun(fun(real,real),fun(real,real)) f:fun(real,real))) (#deriv:fun(fun(real,real),fun(real,real)) (#deriv:fun(fun(real,real),fun(real,real)) f:fun(real,real))))))
      #|square_le =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(real,bool),bool) (\y:real. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#real_le:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) x:real)) ((#/\:fun(bool,fun(bool,bool)) ((#real_le:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) y:real)) ((#real_le:fun(real,fun(real,bool)) ((#real_mul:fun(real,fun(real,real)) x:real) x:real)) ((#real_mul:fun(real,fun(real,real)) y:real) y:real))))) ((#real_le:fun(real,fun(real,bool)) x:real) y:real))))))
      #|max_num_sequence =  |- (#forall:fun(fun(fun(num,num),bool),bool) (\t:fun(num,num). ((#==>:fun(bool,fun(bool,bool)) (#?:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(num,bool),bool) (\m:num. ((#==>:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) n:num) m:num)) ((#=:fun(num,fun(num,bool)) (t:fun(num,num) m:num)) (#NUMERAL:fun(num,num) #_0:num)))))))) (#?:fun(fun(num,bool),bool) (\M:num. (#forall:fun(fun(num,bool),bool) (\i:num. ((#<=:fun(num,fun(num,bool)) (t:fun(num,num) i:num)) M:num))))))))
      #|REAL_INV_LT =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(real,bool),bool) (\y:real. (#forall:fun(fun(real,bool),bool) (\z:real. ((#==>:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) x:real)) ((#=:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) ((#real_mul:fun(real,fun(real,real)) (#real_inv:fun(real,real) x:real)) y:real)) z:real)) ((#real_lt:fun(real,fun(real,bool)) y:real) ((#real_mul:fun(real,fun(real,real)) x:real) z:real))))))))))
      #|REAL_MUL_NN =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(real,bool),bool) (\y:real. ((#=:fun(bool,fun(bool,bool)) ((#real_le:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) ((#real_mul:fun(real,fun(real,real)) x:real) y:real))) ((#\/:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#real_le:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) x:real)) ((#real_le:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) y:real))) ((#/\:fun(bool,fun(bool,bool)) ((#real_le:fun(real,fun(real,bool)) x:real) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))) ((#real_le:fun(real,fun(real,bool)) y:real) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))))))))
      #|ABS_SQUARE =  |- (#forall:fun(fun(real,bool),bool) (\t:real. (#forall:fun(fun(real,bool),bool) (\u:real. ((#==>:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) (#real_abs:fun(real,real) t:real)) u:real)) ((#real_lt:fun(real,fun(real,bool)) ((#real_mul:fun(real,fun(real,real)) t:real) t:real)) ((#real_mul:fun(real,fun(real,real)) u:real) u:real)))))))
      #|ABS_SQUARE_LE =  |- (#forall:fun(fun(real,bool),bool) (\t:real. (#forall:fun(fun(real,bool),bool) (\u:real. ((#==>:fun(bool,fun(bool,bool)) ((#real_le:fun(real,fun(real,bool)) (#real_abs:fun(real,real) t:real)) u:real)) ((#real_le:fun(real,fun(real,bool)) ((#real_mul:fun(real,fun(real,real)) t:real) t:real)) ((#real_mul:fun(real,fun(real,real)) u:real) u:real)))))))
      #|twopow_eps =  |- (#forall:fun(fun(real,bool),bool) (\R:real. (#forall:fun(fun(real,bool),bool) (\e:real. (#?:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) R:real)) ((#real_lt:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) e:real))) ((#real_lt:fun(real,fun(real,bool)) ((#real_mul:fun(real,fun(real,real)) R:real) (#twopow:fun(int,real) (#int_neg:fun(int,int) (#int_of_num:fun(num,int) n:num))))) e:real))))))))
      #|prod_EXISTS =  |- (#?:fun(fun(fun(prod(num,num),fun(fun(num,real),real)),bool),bool) (\prod:fun(prod(num,num),fun(fun(num,real),real)). ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(real,fun(real,bool)) ((prod:fun(prod(num,num),fun(fun(num,real),real)) ((#,:fun(num,fun(num,prod(num,num))) n:num) (#NUMERAL:fun(num,num) #_0:num))) f:fun(num,real))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))) (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(real,fun(real,bool)) ((prod:fun(prod(num,num),fun(fun(num,real),real)) ((#,:fun(num,fun(num,prod(num,num))) n:num) (#SUC:fun(num,num) m:num))) f:fun(num,real))) ((#real_mul:fun(real,fun(real,real)) ((prod:fun(prod(num,num),fun(fun(num,real),real)) ((#,:fun(num,fun(num,prod(num,num))) n:num) m:num)) f:fun(num,real))) (f:fun(num,real) ((#+:fun(num,fun(num,num)) n:num) m:num)))))))))))))
      #|prod_DEF =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(real,fun(real,bool)) ((#prod:fun(prod(num,num),fun(fun(num,real),real)) ((#,:fun(num,fun(num,prod(num,num))) n:num) (#NUMERAL:fun(num,num) #_0:num))) f:fun(num,real))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))) (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(real,fun(real,bool)) ((#prod:fun(prod(num,num),fun(fun(num,real),real)) ((#,:fun(num,fun(num,prod(num,num))) n:num) (#SUC:fun(num,num) m:num))) f:fun(num,real))) ((#real_mul:fun(real,fun(real,real)) ((#prod:fun(prod(num,num),fun(fun(num,real),real)) ((#,:fun(num,fun(num,prod(num,num))) n:num) m:num)) f:fun(num,real))) (f:fun(num,real) ((#+:fun(num,fun(num,num)) n:num) m:num)))))))))))
      #|prod =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(num,bool),bool) (\m:num. ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(real,fun(real,bool)) ((#prod:fun(prod(num,num),fun(fun(num,real),real)) ((#,:fun(num,fun(num,prod(num,num))) n:num) (#NUMERAL:fun(num,num) #_0:num))) f:fun(num,real))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#=:fun(real,fun(real,bool)) ((#prod:fun(prod(num,num),fun(fun(num,real),real)) ((#,:fun(num,fun(num,prod(num,num))) n:num) (#SUC:fun(num,num) m:num))) f:fun(num,real))) ((#real_mul:fun(real,fun(real,real)) ((#prod:fun(prod(num,num),fun(fun(num,real),real)) ((#,:fun(num,fun(num,prod(num,num))) n:num) m:num)) f:fun(num,real))) (f:fun(num,real) ((#+:fun(num,fun(num,num)) n:num) m:num)))))))))
      #|PROD_TWO =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(num,bool),bool) (\p:num. ((#=:fun(real,fun(real,bool)) ((#real_mul:fun(real,fun(real,real)) ((#prod:fun(prod(num,num),fun(fun(num,real),real)) ((#,:fun(num,fun(num,prod(num,num))) (#NUMERAL:fun(num,num) #_0:num)) n:num)) f:fun(num,real))) ((#prod:fun(prod(num,num),fun(fun(num,real),real)) ((#,:fun(num,fun(num,prod(num,num))) n:num) p:num)) f:fun(num,real)))) ((#prod:fun(prod(num,num),fun(fun(num,real),real)) ((#,:fun(num,fun(num,prod(num,num))) (#NUMERAL:fun(num,num) #_0:num)) ((#+:fun(num,fun(num,num)) n:num) p:num))) f:fun(num,real)))))))))
      #|ABS_PROD =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(real,fun(real,bool)) (#real_abs:fun(real,real) ((#prod:fun(prod(num,num),fun(fun(num,real),real)) ((#,:fun(num,fun(num,prod(num,num))) m:num) n:num)) f:fun(num,real)))) ((#prod:fun(prod(num,num),fun(fun(num,real),real)) ((#,:fun(num,fun(num,prod(num,num))) m:num) n:num)) (\n:num. (#real_abs:fun(real,real) (f:fun(num,real) n:num)))))))))))
      #|PROD_EQ =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). (#forall:fun(fun(fun(num,real),bool),bool) (\g:fun(num,real). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\r:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) m:num) r:num)) ((#<:fun(num,fun(num,bool)) r:num) ((#+:fun(num,fun(num,num)) n:num) m:num)))) ((#=:fun(real,fun(real,bool)) (f:fun(num,real) r:num)) (g:fun(num,real) r:num)))))) ((#=:fun(real,fun(real,bool)) ((#prod:fun(prod(num,num),fun(fun(num,real),real)) ((#,:fun(num,fun(num,prod(num,num))) m:num) n:num)) f:fun(num,real))) ((#prod:fun(prod(num,num),fun(fun(num,real),real)) ((#,:fun(num,fun(num,prod(num,num))) m:num) n:num)) g:fun(num,real))))))))))))
      #|PROD_POS =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#real_le:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) (f:fun(num,real) n:num))))) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#real_le:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) ((#prod:fun(prod(num,num),fun(fun(num,real),real)) ((#,:fun(num,fun(num,prod(num,num))) m:num) n:num)) f:fun(num,real))))))))))
      #|PROD_POS_GEN =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) m:num) n:num)) ((#real_le:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) (f:fun(num,real) n:num)))))) ((#real_le:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) ((#prod:fun(prod(num,num),fun(fun(num,real),real)) ((#,:fun(num,fun(num,prod(num,num))) m:num) n:num)) f:fun(num,real))))))))))
      #|PROD_ABS =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(real,fun(real,bool)) (#real_abs:fun(real,real) ((#prod:fun(prod(num,num),fun(fun(num,real),real)) ((#,:fun(num,fun(num,prod(num,num))) m:num) n:num)) (\m:num. (#real_abs:fun(real,real) (f:fun(num,real) m:num)))))) ((#prod:fun(prod(num,num),fun(fun(num,real),real)) ((#,:fun(num,fun(num,prod(num,num))) m:num) n:num)) (\m:num. (#real_abs:fun(real,real) (f:fun(num,real) m:num)))))))))))
      #|PROD_ZERO =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) (#?:fun(fun(num,bool),bool) (\p:num. ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) m:num) p:num)) ((#/\:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) p:num) ((#+:fun(num,fun(num,num)) n:num) m:num))) ((#=:fun(real,fun(real,bool)) (f:fun(num,real) p:num)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))))))) ((#=:fun(real,fun(real,bool)) ((#prod:fun(prod(num,num),fun(fun(num,real),real)) ((#,:fun(num,fun(num,prod(num,num))) m:num) n:num)) f:fun(num,real))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))))))))
      #|PROD_MUL =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). (#forall:fun(fun(fun(num,real),bool),bool) (\g:fun(num,real). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(real,fun(real,bool)) ((#prod:fun(prod(num,num),fun(fun(num,real),real)) ((#,:fun(num,fun(num,prod(num,num))) m:num) n:num)) (\n:num. ((#real_mul:fun(real,fun(real,real)) (f:fun(num,real) n:num)) (g:fun(num,real) n:num))))) ((#real_mul:fun(real,fun(real,real)) ((#prod:fun(prod(num,num),fun(fun(num,real),real)) ((#,:fun(num,fun(num,prod(num,num))) m:num) n:num)) f:fun(num,real))) ((#prod:fun(prod(num,num),fun(fun(num,real),real)) ((#,:fun(num,fun(num,prod(num,num))) m:num) n:num)) g:fun(num,real))))))))))))
      #|PROD_CMUL =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). (#forall:fun(fun(real,bool),bool) (\c:real. (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(real,fun(real,bool)) ((#prod:fun(prod(num,num),fun(fun(num,real),real)) ((#,:fun(num,fun(num,prod(num,num))) m:num) n:num)) (\n:num. ((#real_mul:fun(real,fun(real,real)) c:real) (f:fun(num,real) n:num))))) ((#real_mul:fun(real,fun(real,real)) ((#real_pow:fun(real,fun(num,real)) c:real) n:num)) ((#prod:fun(prod(num,num),fun(fun(num,real),real)) ((#,:fun(num,fun(num,prod(num,num))) m:num) n:num)) f:fun(num,real))))))))))))
      #|IN_ELIM_THM' =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(fun(bool,fun('A,bool)),bool),bool),bool) (\P:fun(fun(bool,fun('A,bool)),bool). (#forall:fun(fun('A,bool),bool) (\x:'A. ((#=:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) (#GSPEC:fun(fun('A,bool),fun('A,bool)) (\v:'A. (P:fun(fun(bool,fun('A,bool)),bool) (#SETSPEC:fun('A,fun(bool,fun('A,bool))) v:'A)))))) (P:fun(fun(bool,fun('A,bool)),bool) (\p:bool. (\t:'A. ((#/\:fun(bool,fun(bool,bool)) p:bool) ((#=:fun('A,fun('A,bool)) x:'A) t:'A))))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\x:'A. ((#=:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) (#GSPEC:fun(fun('A,bool),fun('A,bool)) (\v:'A. (#?:fun(fun('A,bool),bool) (\y:'A. (((#SETSPEC:fun('A,fun(bool,fun('A,bool))) v:'A) (p:fun('A,bool) y:'A)) y:'A))))))) (p:fun('A,bool) x:'A))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(fun(bool,fun('A,bool)),bool),bool),bool) (\P:fun(fun(bool,fun('A,bool)),bool). (#forall:fun(fun('A,bool),bool) (\x:'A. ((#=:fun(bool,fun(bool,bool)) ((#GSPEC:fun(fun('A,bool),fun('A,bool)) (\v:'A. (P:fun(fun(bool,fun('A,bool)),bool) (#SETSPEC:fun('A,fun(bool,fun('A,bool))) v:'A)))) x:'A)) (P:fun(fun(bool,fun('A,bool)),bool) (\p:bool. (\t:'A. ((#/\:fun(bool,fun(bool,bool)) p:bool) ((#=:fun('A,fun('A,bool)) x:'A) t:'A))))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\x:'A. ((#=:fun(bool,fun(bool,bool)) ((#GSPEC:fun(fun('A,bool),fun('A,bool)) (\v:'A. (#?:fun(fun('A,bool),bool) (\y:'A. (((#SETSPEC:fun('A,fun(bool,fun('A,bool))) v:'A) (p:fun('A,bool) y:'A)) y:'A))))) x:'A)) (p:fun('A,bool) x:'A))))))) (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\x:'A. ((#=:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) (\y:'A. (p:fun('A,bool) y:'A)))) (p:fun('A,bool) x:'A))))))))))
      #|SURJ_IMAGE =  |- (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun(fun('A,bool),bool),bool) (\a:fun('A,bool). (#forall:fun(fun(fun('B,bool),bool),bool) (\b:fun('B,bool). ((#==>:fun(bool,fun(bool,bool)) (((#SURJ:fun(fun('A,'B),fun(fun('A,bool),fun(fun('B,bool),bool))) f:fun('A,'B)) a:fun('A,bool)) b:fun('B,bool))) ((#=:fun(fun('B,bool),fun(fun('B,bool),bool)) b:fun('B,bool)) ((#IMAGE:fun(fun('A,'B),fun(fun('A,bool),fun('B,bool))) f:fun('A,'B)) a:fun('A,bool))))))))))
      #|SURJ_FINITE =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\a:fun('A,bool). (#forall:fun(fun(fun('B,bool),bool),bool) (\b:fun('B,bool). (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) a:fun('A,bool))) (((#SURJ:fun(fun('A,'B),fun(fun('A,bool),fun(fun('B,bool),bool))) f:fun('A,'B)) a:fun('A,bool)) b:fun('B,bool)))) (#FINITE:fun(fun('B,bool),bool) b:fun('B,bool)))))))))
      #|BIJ_INVERSE =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\a:fun('A,bool). (#forall:fun(fun(fun('B,bool),bool),bool) (\b:fun('B,bool). (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). ((#==>:fun(bool,fun(bool,bool)) (((#SURJ:fun(fun('A,'B),fun(fun('A,bool),fun(fun('B,bool),bool))) f:fun('A,'B)) a:fun('A,bool)) b:fun('B,bool))) (#?:fun(fun(fun('B,'A),bool),bool) (\g:fun('B,'A). (((#INJ:fun(fun('B,'A),fun(fun('B,bool),fun(fun('A,bool),bool))) g:fun('B,'A)) b:fun('B,bool)) a:fun('A,bool)))))))))))
      #|UNIONS_INTERS =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\X:fun('A,bool). (#forall:fun(fun(fun(fun('A,bool),bool),bool),bool) (\V:fun(fun('A,bool),bool). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#DIFF:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) X:fun('A,bool)) (#INTERS:fun(fun(fun('A,bool),bool),fun('A,bool)) V:fun(fun('A,bool),bool)))) (#UNIONS:fun(fun(fun('A,bool),bool),fun('A,bool)) ((#IMAGE:fun(fun(fun('A,bool),fun('A,bool)),fun(fun(fun('A,bool),bool),fun(fun('A,bool),bool))) (#DIFF:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) X:fun('A,bool))) V:fun(fun('A,bool),bool))))))))
      #|INTERS_SUBSET =  |- (#forall:fun(fun(fun(fun('A,bool),bool),bool),bool) (\X:fun(fun('A,bool),bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\A:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) A:fun('A,bool)) X:fun(fun('A,bool),bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) (#INTERS:fun(fun(fun('A,bool),bool),fun('A,bool)) X:fun(fun('A,bool),bool))) A:fun('A,bool)))))))
      #|sub_union =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\X:fun('A,bool). (#forall:fun(fun(fun(fun('A,bool),bool),bool),bool) (\U:fun(fun('A,bool),bool). ((#==>:fun(bool,fun(bool,bool)) (U:fun(fun('A,bool),bool) X:fun('A,bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) X:fun('A,bool)) (#UNIONS:fun(fun(fun('A,bool),bool),fun('A,bool)) U:fun(fun('A,bool),bool))))))))
      #|IMAGE_SURJ =  |- (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun(fun('A,bool),bool),bool) (\a:fun('A,bool). (((#SURJ:fun(fun('A,'B),fun(fun('A,bool),fun(fun('B,bool),bool))) f:fun('A,'B)) a:fun('A,bool)) ((#IMAGE:fun(fun('A,'B),fun(fun('A,bool),fun('B,bool))) f:fun('A,'B)) a:fun('A,bool)))))))
      #|SUBSET_PREIMAGE =  |- (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun(fun('A,bool),bool),bool) (\X:fun('A,bool). (#forall:fun(fun(fun('B,bool),bool),bool) (\Y:fun('B,bool). ((#==>:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('B,bool),fun(fun('B,bool),bool)) Y:fun('B,bool)) ((#IMAGE:fun(fun('A,'B),fun(fun('A,bool),fun('B,bool))) f:fun('A,'B)) X:fun('A,bool)))) (#?:fun(fun(fun('A,bool),bool),bool) (\Z:fun('A,bool). ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) Z:fun('A,bool)) X:fun('A,bool))) ((#=:fun(fun('B,bool),fun(fun('B,bool),bool)) Y:fun('B,bool)) ((#IMAGE:fun(fun('A,'B),fun(fun('A,bool),fun('B,bool))) f:fun('A,'B)) Z:fun('A,bool)))))))))))))
      #|UNIONS_INTER =  |- (#forall:fun(fun(fun(fun('A,bool),bool),bool),bool) (\U:fun(fun('A,bool),bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\A:fun('A,bool). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#INTER:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) (#UNIONS:fun(fun(fun('A,bool),bool),fun('A,bool)) U:fun(fun('A,bool),bool))) A:fun('A,bool))) (#UNIONS:fun(fun(fun('A,bool),bool),fun('A,bool)) ((#IMAGE:fun(fun(fun('A,bool),fun('A,bool)),fun(fun(fun('A,bool),bool),fun(fun('A,bool),bool))) (#INTER:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) A:fun('A,bool))) U:fun(fun('A,bool),bool))))))))
      #|UNIONS_SUBSET =  |- (#forall:fun(fun(fun(fun('A,bool),bool),bool),bool) (\U:fun(fun('A,bool),bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\X:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,bool),bool),bool) (\A:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) A:fun('A,bool)) U:fun(fun('A,bool),bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) A:fun('A,bool)) X:fun('A,bool)))))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) (#UNIONS:fun(fun(fun('A,bool),bool),fun('A,bool)) U:fun(fun('A,bool),bool))) X:fun('A,bool)))))))
      #|SUBSET_INTER =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\X:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\A:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\B:fun('A,bool). ((#=:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) X:fun('A,bool)) ((#INTER:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) A:fun('A,bool)) B:fun('A,bool)))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) X:fun('A,bool)) A:fun('A,bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) X:fun('A,bool)) B:fun('A,bool))))))))))
      #|EMPTY_EXISTS =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\X:fun('A,bool). ((#=:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) X:fun('A,bool)) #EMPTY:fun('A,bool)))) (#?:fun(fun('A,bool),bool) (\u:'A. ((#IN:fun('A,fun(fun('A,bool),bool)) u:'A) X:fun('A,bool)))))))
      #|UNIONS_UNIONS =  |- (#forall:fun(fun(fun(fun('A,bool),bool),bool),bool) (\A:fun(fun('A,bool),bool). (#forall:fun(fun(fun(fun('A,bool),bool),bool),bool) (\B:fun(fun('A,bool),bool). ((#==>:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun(fun('A,bool),bool),fun(fun(fun('A,bool),bool),bool)) A:fun(fun('A,bool),bool)) B:fun(fun('A,bool),bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) (#UNIONS:fun(fun(fun('A,bool),bool),fun('A,bool)) A:fun(fun('A,bool),bool))) (#UNIONS:fun(fun(fun('A,bool),bool),fun('A,bool)) B:fun(fun('A,bool),bool))))))))
      #|UNIONS_IMAGE_UNIONS =  |- (#forall:fun(fun(fun(fun(fun('A,bool),bool),bool),bool),bool) (\X:fun(fun(fun('A,bool),bool),bool). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (#UNIONS:fun(fun(fun('A,bool),bool),fun('A,bool)) (#UNIONS:fun(fun(fun(fun('A,bool),bool),bool),fun(fun('A,bool),bool)) X:fun(fun(fun('A,bool),bool),bool)))) (#UNIONS:fun(fun(fun('A,bool),bool),fun('A,bool)) ((#IMAGE:fun(fun(fun(fun('A,bool),bool),fun('A,bool)),fun(fun(fun(fun('A,bool),bool),bool),fun(fun('A,bool),bool))) #UNIONS:fun(fun(fun('A,bool),bool),fun('A,bool))) X:fun(fun(fun('A,bool),bool),bool))))))
      #|INTERS_SUBSET2 =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\X:fun('A,bool). (#forall:fun(fun(fun(fun('A,bool),bool),bool),bool) (\A:fun(fun('A,bool),bool). ((#==>:fun(bool,fun(bool,bool)) (#?:fun(fun(fun('A,bool),bool),bool) (\x:fun('A,bool). ((#/\:fun(bool,fun(bool,bool)) (A:fun(fun('A,bool),bool) x:fun('A,bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) x:fun('A,bool)) X:fun('A,bool)))))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) (#INTERS:fun(fun(fun('A,bool),bool),fun('A,bool)) A:fun(fun('A,bool),bool))) X:fun('A,bool)))))))
      #|INTERS_EMPTY =  |- ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (#INTERS:fun(fun(fun('A,bool),bool),fun('A,bool)) #EMPTY:fun(fun('A,bool),bool))) #UNIV:fun('A,bool))
      #|preimage =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\dom:fun('A,bool). (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun(fun('B,bool),bool),bool) (\Z:fun('B,bool). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (((#preimage:fun(fun('A,bool),fun(fun('A,'B),fun(fun('B,bool),fun('A,bool)))) dom:fun('A,bool)) f:fun('A,'B)) Z:fun('B,bool))) (#GSPEC:fun(fun('A,bool),fun('A,bool)) (\GEN%PVAR%1:'A. (#?:fun(fun('A,bool),bool) (\x:'A. (((#SETSPEC:fun('A,fun(bool,fun('A,bool))) GEN%PVAR%1:'A) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) dom:fun('A,bool))) ((#IN:fun('B,fun(fun('B,bool),bool)) (f:fun('A,'B) x:'A)) Z:fun('B,bool)))) x:'A))))))))))))
      #|in_preimage =  |- (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun(fun('B,bool),bool),bool) (\Z:fun('B,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\dom:fun('A,bool). ((#=:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) (((#preimage:fun(fun('A,bool),fun(fun('A,'B),fun(fun('B,bool),fun('A,bool)))) dom:fun('A,bool)) f:fun('A,'B)) Z:fun('B,bool)))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) dom:fun('A,bool))) ((#IN:fun('B,fun(fun('B,bool),bool)) (f:fun('A,'B) x:'A)) Z:fun('B,bool))))))))))))
      #|supp =  |- (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (#supp:fun(fun('A,'B),fun('A,bool)) f:fun('A,'B))) (\x:'A. (#~:fun(bool,bool) ((#=:fun('B,fun('B,bool)) (f:fun('A,'B) x:'A)) (#CHOICE:fun(fun('B,bool),'B) #UNIV:fun('B,bool))))))))
      #|func =  |- (#forall:fun(fun(fun('B,bool),bool),bool) (\b:fun('B,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\a:fun('A,bool). ((#=:fun(fun(fun('A,'B),bool),fun(fun(fun('A,'B),bool),bool)) ((#func:fun(fun('A,bool),fun(fun('B,bool),fun(fun('A,'B),bool))) a:fun('A,bool)) b:fun('B,bool))) (\f:fun('A,'B). ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) a:fun('A,bool))) ((#IN:fun('B,fun(fun('B,bool),bool)) (f:fun('A,'B) x:'A)) b:fun('B,bool)))))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) (#supp:fun(fun('A,'B),fun('A,bool)) f:fun('A,'B))) a:fun('A,bool)))))))))
      #|reflexive =  |- (#forall:fun(fun(fun('A,fun('A,bool)),bool),bool) (\f:fun('A,fun('A,bool)). ((#=:fun(bool,fun(bool,bool)) (#reflexive:fun(fun('A,fun('A,bool)),bool) f:fun('A,fun('A,bool)))) (#forall:fun(fun('A,bool),bool) (\x:'A. ((f:fun('A,fun('A,bool)) x:'A) x:'A))))))
      #|symmetric =  |- (#forall:fun(fun(fun('A,fun('A,bool)),bool),bool) (\f:fun('A,fun('A,bool)). ((#=:fun(bool,fun(bool,bool)) (#symmetric:fun(fun('A,fun('A,bool)),bool) f:fun('A,fun('A,bool)))) (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('A,bool),bool) (\y:'A. ((#==>:fun(bool,fun(bool,bool)) ((f:fun('A,fun('A,bool)) x:'A) y:'A)) ((f:fun('A,fun('A,bool)) y:'A) x:'A)))))))))
      #|transitive =  |- (#forall:fun(fun(fun('A,fun('A,bool)),bool),bool) (\f:fun('A,fun('A,bool)). ((#=:fun(bool,fun(bool,bool)) (#transitive:fun(fun('A,fun('A,bool)),bool) f:fun('A,fun('A,bool)))) (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('A,bool),bool) (\y:'A. (#forall:fun(fun('A,bool),bool) (\z:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((f:fun('A,fun('A,bool)) x:'A) y:'A)) ((f:fun('A,fun('A,bool)) y:'A) z:'A))) ((f:fun('A,fun('A,bool)) x:'A) z:'A)))))))))))
      #|equivalence_relation =  |- (#forall:fun(fun(fun('A,fun('A,bool)),bool),bool) (\f:fun('A,fun('A,bool)). ((#=:fun(bool,fun(bool,bool)) (#equivalence_relation:fun(fun('A,fun('A,bool)),bool) f:fun('A,fun('A,bool)))) ((#/\:fun(bool,fun(bool,bool)) (#reflexive:fun(fun('A,fun('A,bool)),bool) f:fun('A,fun('A,bool)))) ((#/\:fun(bool,fun(bool,bool)) (#symmetric:fun(fun('A,fun('A,bool)),bool) f:fun('A,fun('A,bool)))) (#transitive:fun(fun('A,fun('A,bool)),bool) f:fun('A,fun('A,bool))))))))
      #|partition_DEF =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\A:fun('A,bool). (#forall:fun(fun(fun(fun('A,bool),bool),bool),bool) (\SA:fun(fun('A,bool),bool). ((#=:fun(bool,fun(bool,bool)) ((#partition:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) A:fun('A,bool)) SA:fun(fun('A,bool),bool))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (#UNIONS:fun(fun(fun('A,bool),bool),fun('A,bool)) SA:fun(fun('A,bool),bool))) A:fun('A,bool))) (#forall:fun(fun(fun('A,bool),bool),bool) (\a:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) a:fun('A,bool)) SA:fun(fun('A,bool),bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) b:fun('A,bool)) SA:fun(fun('A,bool),bool))) (#~:fun(bool,bool) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) a:fun('A,bool)) b:fun('A,bool)))))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) #EMPTY:fun('A,bool)) ((#INTER:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) a:fun('A,bool)) b:fun('A,bool))))))))))))))
      #|DIFF_DIFF2 =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\X:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\A:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) A:fun('A,bool)) X:fun('A,bool))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#DIFF:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) X:fun('A,bool)) ((#DIFF:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) X:fun('A,bool)) A:fun('A,bool)))) A:fun('A,bool)))))))
      #|GSPEC_THM =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\P:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\x:'A. ((#=:fun(bool,fun(bool,bool)) (#?:fun(fun('A,bool),bool) (\y:'A. ((#/\:fun(bool,fun(bool,bool)) (P:fun('A,bool) y:'A)) ((#=:fun('A,fun('A,bool)) x:'A) y:'A))))) (P:fun('A,bool) x:'A))))))
      #|CARD_GE_REFL =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#>=_c:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) s:fun('A,bool))))
      #|FINITE_HAS_SIZE_LEMMA =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) s:fun('A,bool))) (#?:fun(fun(num,bool),bool) (\n:num. ((#>=_c:fun(fun(num,bool),fun(fun('A,bool),bool)) (#GSPEC:fun(fun(num,bool),fun(num,bool)) (\GEN%PVAR%2:num. (#?:fun(fun(num,bool),bool) (\x:num. (((#SETSPEC:fun(num,fun(bool,fun(num,bool))) GEN%PVAR%2:num) ((#<:fun(num,fun(num,bool)) x:num) n:num)) x:num)))))) s:fun('A,bool)))))))
      #|NUM_COUNTABLE =  |- (#COUNTABLE:fun(fun(num,bool),bool) #UNIV:fun(num,bool))
      #|NUM2_COUNTABLE =  |- (#COUNTABLE:fun(fun(prod(num,num),bool),bool) (#GSPEC:fun(fun(prod(num,num),bool),fun(prod(num,num),bool)) (\GEN%PVAR%3:prod(num,num). (#?:fun(fun(num,bool),bool) (\x:num. (#?:fun(fun(num,bool),bool) (\y:num. (((#SETSPEC:fun(prod(num,num),fun(bool,fun(prod(num,num),bool))) GEN%PVAR%3:prod(num,num)) #T:bool) ((#,:fun(num,fun(num,prod(num,num))) x:num) y:num)))))))))
      #|COUNTABLE_UNIONS =  |- (#forall:fun(fun(fun(fun('A,bool),bool),bool),bool) (\A:fun(fun('A,bool),bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#COUNTABLE:fun(fun(fun('A,bool),bool),bool) A:fun(fun('A,bool),bool))) (#forall:fun(fun(fun('A,bool),bool),bool) (\a:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) a:fun('A,bool)) A:fun(fun('A,bool),bool))) (#COUNTABLE:fun(fun('A,bool),bool) a:fun('A,bool))))))) (#COUNTABLE:fun(fun('A,bool),bool) (#UNIONS:fun(fun(fun('A,bool),bool),fun('A,bool)) A:fun(fun('A,bool),bool))))))
      #|COUNTABLE_IMAGE =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\A:fun('A,bool). (#forall:fun(fun(fun('B,bool),bool),bool) (\B:fun('B,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#COUNTABLE:fun(fun('A,bool),bool) A:fun('A,bool))) (#?:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). ((#SUBSET:fun(fun('B,bool),fun(fun('B,bool),bool)) B:fun('B,bool)) ((#IMAGE:fun(fun('A,'B),fun(fun('A,bool),fun('B,bool))) f:fun('A,'B)) A:fun('A,bool))))))) (#COUNTABLE:fun(fun('B,bool),bool) B:fun('B,bool)))))))
      #|COUNTABLE_CARD =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\A:fun('A,bool). (#forall:fun(fun(fun('B,bool),bool),bool) (\B:fun('B,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#COUNTABLE:fun(fun('A,bool),bool) A:fun('A,bool))) ((#>=_c:fun(fun('A,bool),fun(fun('B,bool),bool)) A:fun('A,bool)) B:fun('B,bool)))) (#COUNTABLE:fun(fun('B,bool),bool) B:fun('B,bool)))))))
      #|COUNTABLE_NUMSEG =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#COUNTABLE:fun(fun(num,bool),bool) (#GSPEC:fun(fun(num,bool),fun(num,bool)) (\GEN%PVAR%4:num. (#?:fun(fun(num,bool),bool) (\x:num. (((#SETSPEC:fun(num,fun(bool,fun(num,bool))) GEN%PVAR%4:num) ((#<:fun(num,fun(num,bool)) x:num) n:num)) x:num))))))))
      #|FINITE_COUNTABLE =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\A:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) A:fun('A,bool))) (#COUNTABLE:fun(fun('A,bool),bool) A:fun('A,bool)))))
      #|num_infinite =  |- (#~:fun(bool,bool) (#FINITE:fun(fun(num,bool),bool) #UNIV:fun(num,bool)))
      #|num_SEG_UNION =  |- (#forall:fun(fun(num,bool),bool) (\i:num. ((#=:fun(fun(num,bool),fun(fun(num,bool),bool)) ((#UNION:fun(fun(num,bool),fun(fun(num,bool),fun(num,bool))) (#GSPEC:fun(fun(num,bool),fun(num,bool)) (\GEN%PVAR%5:num. (#?:fun(fun(num,bool),bool) (\u:num. (((#SETSPEC:fun(num,fun(bool,fun(num,bool))) GEN%PVAR%5:num) ((#<:fun(num,fun(num,bool)) i:num) u:num)) u:num)))))) (#GSPEC:fun(fun(num,bool),fun(num,bool)) (\GEN%PVAR%6:num. (#?:fun(fun(num,bool),bool) (\m:num. (((#SETSPEC:fun(num,fun(bool,fun(num,bool))) GEN%PVAR%6:num) ((#<=:fun(num,fun(num,bool)) m:num) i:num)) m:num))))))) #UNIV:fun(num,bool))))
      #|num_above_infinite =  |- (#forall:fun(fun(num,bool),bool) (\i:num. (#~:fun(bool,bool) (#FINITE:fun(fun(num,bool),bool) (#GSPEC:fun(fun(num,bool),fun(num,bool)) (\GEN%PVAR%7:num. (#?:fun(fun(num,bool),bool) (\u:num. (((#SETSPEC:fun(num,fun(bool,fun(num,bool))) GEN%PVAR%7:num) ((#<:fun(num,fun(num,bool)) i:num) u:num)) u:num)))))))))
      #|INTER_FINITE =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#/\:fun(bool,fun(bool,bool)) ((#==>:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) s:fun('A,bool))) (#FINITE:fun(fun('A,bool),bool) ((#INTER:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) s:fun('A,bool)) t:fun('A,bool))))) ((#==>:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) t:fun('A,bool))) (#FINITE:fun(fun('A,bool),bool) ((#INTER:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) s:fun('A,bool)) t:fun('A,bool)))))))))
      #|num_above_finite =  |- (#forall:fun(fun(num,bool),bool) (\i:num. (#forall:fun(fun(fun(num,bool),bool),bool) (\J:fun(num,bool). ((#==>:fun(bool,fun(bool,bool)) (#FINITE:fun(fun(num,bool),bool) ((#INTER:fun(fun(num,bool),fun(fun(num,bool),fun(num,bool))) J:fun(num,bool)) (#GSPEC:fun(fun(num,bool),fun(num,bool)) (\GEN%PVAR%8:num. (#?:fun(fun(num,bool),bool) (\u:num. (((#SETSPEC:fun(num,fun(bool,fun(num,bool))) GEN%PVAR%8:num) ((#<:fun(num,fun(num,bool)) i:num) u:num)) u:num)))))))) (#FINITE:fun(fun(num,bool),bool) J:fun(num,bool)))))))
      #|SUBSET_SUC =  |- (#forall:fun(fun(fun(num,fun('A,bool)),bool),bool) (\f:fun(num,fun('A,bool)). ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\i:num. ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) (f:fun(num,fun('A,bool)) i:num)) (f:fun(num,fun('A,bool)) (#SUC:fun(num,num) i:num)))))) (#forall:fun(fun(num,bool),bool) (\i:num. (#forall:fun(fun(num,bool),bool) (\j:num. ((#==>:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) i:num) j:num)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) (f:fun(num,fun('A,bool)) i:num)) (f:fun(num,fun('A,bool)) j:num))))))))))
      #|SUBSET_SUC2 =  |- (#forall:fun(fun(fun(num,fun('A,bool)),bool),bool) (\f:fun(num,fun('A,bool)). ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\i:num. ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) (f:fun(num,fun('A,bool)) (#SUC:fun(num,num) i:num))) (f:fun(num,fun('A,bool)) i:num))))) (#forall:fun(fun(num,bool),bool) (\i:num. (#forall:fun(fun(num,bool),bool) (\j:num. ((#==>:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) i:num) j:num)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) (f:fun(num,fun('A,bool)) j:num)) (f:fun(num,fun('A,bool)) i:num))))))))))
      #|INFINITE_PIGEONHOLE =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\I:fun('A,bool). (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun(fun(fun('B,bool),bool),bool),bool) (\B:fun(fun('B,bool),bool). (#forall:fun(fun(fun('B,bool),bool),bool) (\C:fun('B,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (#FINITE:fun(fun('A,bool),bool) (#GSPEC:fun(fun('A,bool),fun('A,bool)) (\GEN%PVAR%9:'A. (#?:fun(fun('A,bool),bool) (\i:'A. (((#SETSPEC:fun('A,fun(bool,fun('A,bool))) GEN%PVAR%9:'A) ((#/\:fun(bool,fun(bool,bool)) (I:fun('A,bool) i:'A)) (C:fun('B,bool) (f:fun('A,'B) i:'A)))) i:'A)))))))) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun(fun('B,bool),bool),bool) B:fun(fun('B,bool),bool))) ((#SUBSET:fun(fun('B,bool),fun(fun('B,bool),bool)) C:fun('B,bool)) (#UNIONS:fun(fun(fun('B,bool),bool),fun('B,bool)) B:fun(fun('B,bool),bool)))))) (#?:fun(fun(fun('B,bool),bool),bool) (\b:fun('B,bool). ((#/\:fun(bool,fun(bool,bool)) (B:fun(fun('B,bool),bool) b:fun('B,bool))) (#~:fun(bool,bool) (#FINITE:fun(fun('A,bool),bool) (#GSPEC:fun(fun('A,bool),fun('A,bool)) (\GEN%PVAR%10:'A. (#?:fun(fun('A,bool),bool) (\i:'A. (((#SETSPEC:fun('A,fun(bool,fun('A,bool))) GEN%PVAR%10:'A) ((#/\:fun(bool,fun(bool,bool)) (I:fun('A,bool) i:'A)) (((#INTER:fun(fun('B,bool),fun(fun('B,bool),fun('B,bool))) C:fun('B,bool)) b:fun('B,bool)) (f:fun('A,'B) i:'A)))) i:'A)))))))))))))))))))
      #|real_FINITE =  |- (#forall:fun(fun(fun(real,bool),bool),bool) (\s:fun(real,bool). ((#==>:fun(bool,fun(bool,bool)) (#FINITE:fun(fun(real,bool),bool) s:fun(real,bool))) (#?:fun(fun(real,bool),bool) (\a:real. (#forall:fun(fun(real,bool),bool) (\x:real. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(real,fun(fun(real,bool),bool)) x:real) s:fun(real,bool))) ((#real_le:fun(real,fun(real,bool)) x:real) a:real)))))))))
      #|UNIONS_DELETE =  |- (#forall:fun(fun(fun(fun('A,bool),bool),bool),bool) (\s:fun(fun('A,bool),bool). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (#UNIONS:fun(fun(fun('A,bool),bool),fun('A,bool)) s:fun(fun('A,bool),bool))) (#UNIONS:fun(fun(fun('A,bool),bool),fun('A,bool)) ((#DELETE:fun(fun(fun('A,bool),bool),fun(fun('A,bool),fun(fun('A,bool),bool))) s:fun(fun('A,bool),bool)) #EMPTY:fun('A,bool))))))
      #|SUPP =  |- (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (#SUPP:fun(fun('A,'B),fun('A,bool)) f:fun('A,'B))) (\x:'A. (#~:fun(bool,bool) ((#=:fun('B,fun('B,bool)) (f:fun('A,'B) x:'A)) (#CHOICE:fun(fun('B,bool),'B) #UNIV:fun('B,bool))))))))
      #|FUN =  |- (#forall:fun(fun(fun('B,bool),bool),bool) (\b:fun('B,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\a:fun('A,bool). ((#=:fun(fun(fun('A,'B),bool),fun(fun(fun('A,'B),bool),bool)) ((#FUN:fun(fun('A,bool),fun(fun('B,bool),fun(fun('A,'B),bool))) a:fun('A,bool)) b:fun('B,bool))) (\f:fun('A,'B). ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) a:fun('A,bool))) ((#IN:fun('B,fun(fun('B,bool),bool)) (f:fun('A,'B) x:'A)) b:fun('B,bool)))))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) (#SUPP:fun(fun('A,'B),fun('A,bool)) f:fun('A,'B))) a:fun('A,bool)))))))))
      #|compose =  |- (#forall:fun(fun(fun('?1,'?2),bool),bool) (\f:fun('?1,'?2). (#forall:fun(fun(fun('?3,'?1),bool),bool) (\g:fun('?3,'?1). ((#=:fun(fun('?3,'?2),fun(fun('?3,'?2),bool)) ((#compose:fun(fun('?1,'?2),fun(fun('?3,'?1),fun('?3,'?2))) f:fun('?1,'?2)) g:fun('?3,'?1))) (\x:'?3. (f:fun('?1,'?2) (g:fun('?3,'?1) x:'?3))))))))
      #|COMP_ASSOC =  |- (#forall:fun(fun(fun(num,num),bool),bool) (\f:fun(num,num). (#forall:fun(fun(fun(num,num),bool),bool) (\g:fun(num,num). (#forall:fun(fun(fun(num,num),bool),bool) (\h:fun(num,num). ((#=:fun(fun(num,num),fun(fun(num,num),bool)) ((#compose:fun(fun(num,num),fun(fun(num,num),fun(num,num))) f:fun(num,num)) ((#compose:fun(fun(num,num),fun(fun(num,num),fun(num,num))) g:fun(num,num)) h:fun(num,num)))) ((#compose:fun(fun(num,num),fun(fun(num,num),fun(num,num))) ((#compose:fun(fun(num,num),fun(fun(num,num),fun(num,num))) f:fun(num,num)) g:fun(num,num))) h:fun(num,num)))))))))
      #|COMP_INJ =  |- (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun(fun('B,'C),bool),bool) (\g:fun('B,'C). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('B,bool),bool),bool) (\t:fun('B,bool). (#forall:fun(fun(fun('C,bool),bool),bool) (\u:fun('C,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (((#INJ:fun(fun('A,'B),fun(fun('A,bool),fun(fun('B,bool),bool))) f:fun('A,'B)) s:fun('A,bool)) t:fun('B,bool))) (((#INJ:fun(fun('B,'C),fun(fun('B,bool),fun(fun('C,bool),bool))) g:fun('B,'C)) t:fun('B,bool)) u:fun('C,bool)))) (((#INJ:fun(fun('A,'C),fun(fun('A,bool),fun(fun('C,bool),bool))) ((#compose:fun(fun('B,'C),fun(fun('A,'B),fun('A,'C))) g:fun('B,'C)) f:fun('A,'B))) s:fun('A,bool)) u:fun('C,bool)))))))))))))
      #|COMP_SURJ =  |- (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun(fun('B,'C),bool),bool) (\g:fun('B,'C). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('B,bool),bool),bool) (\t:fun('B,bool). (#forall:fun(fun(fun('C,bool),bool),bool) (\u:fun('C,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (((#SURJ:fun(fun('A,'B),fun(fun('A,bool),fun(fun('B,bool),bool))) f:fun('A,'B)) s:fun('A,bool)) t:fun('B,bool))) (((#SURJ:fun(fun('B,'C),fun(fun('B,bool),fun(fun('C,bool),bool))) g:fun('B,'C)) t:fun('B,bool)) u:fun('C,bool)))) (((#SURJ:fun(fun('A,'C),fun(fun('A,bool),fun(fun('C,bool),bool))) ((#compose:fun(fun('B,'C),fun(fun('A,'B),fun('A,'C))) g:fun('B,'C)) f:fun('A,'B))) s:fun('A,bool)) u:fun('C,bool)))))))))))))
      #|COMP_BIJ =  |- (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('B,bool),bool),bool) (\t:fun('B,bool). (#forall:fun(fun(fun('B,'C),bool),bool) (\g:fun('B,'C). (#forall:fun(fun(fun('C,bool),bool),bool) (\u:fun('C,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (((#BIJ:fun(fun('A,'B),fun(fun('A,bool),fun(fun('B,bool),bool))) f:fun('A,'B)) s:fun('A,bool)) t:fun('B,bool))) (((#BIJ:fun(fun('B,'C),fun(fun('B,bool),fun(fun('C,bool),bool))) g:fun('B,'C)) t:fun('B,bool)) u:fun('C,bool)))) (((#BIJ:fun(fun('A,'C),fun(fun('A,bool),fun(fun('C,bool),bool))) ((#compose:fun(fun('B,'C),fun(fun('A,'B),fun('A,'C))) g:fun('B,'C)) f:fun('A,'B))) s:fun('A,bool)) u:fun('C,bool)))))))))))))
      #|INVERSE_FN =  |- (#?:fun(fun(fun(fun('A,'B),fun(fun('A,bool),fun(fun('B,bool),fun('B,'A)))),bool),bool) (\INV:fun(fun('A,'B),fun(fun('A,bool),fun(fun('B,bool),fun('B,'A)))). (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun(fun('A,bool),bool),bool) (\a:fun('A,bool). (#forall:fun(fun(fun('B,bool),bool),bool) (\b:fun('B,bool). ((#==>:fun(bool,fun(bool,bool)) (((#SURJ:fun(fun('A,'B),fun(fun('A,bool),fun(fun('B,bool),bool))) f:fun('A,'B)) a:fun('A,bool)) b:fun('B,bool))) ((#/\:fun(bool,fun(bool,bool)) (((#INJ:fun(fun('B,'A),fun(fun('B,bool),fun(fun('A,bool),bool))) (((INV:fun(fun('A,'B),fun(fun('A,bool),fun(fun('B,bool),fun('B,'A)))) f:fun('A,'B)) a:fun('A,bool)) b:fun('B,bool))) b:fun('B,bool)) a:fun('A,bool))) (#forall:fun(fun('B,bool),bool) (\x:'B. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('B,fun(fun('B,bool),bool)) x:'B) b:fun('B,bool))) ((#=:fun('B,fun('B,bool)) (f:fun('A,'B) ((((INV:fun(fun('A,'B),fun(fun('A,bool),fun(fun('B,bool),fun('B,'A)))) f:fun('A,'B)) a:fun('A,bool)) b:fun('B,bool)) x:'B))) x:'B))))))))))))))
      #|INVERSE_DEF =  |- (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun(fun('A,bool),bool),bool) (\a:fun('A,bool). (#forall:fun(fun(fun('B,bool),bool),bool) (\b:fun('B,bool). ((#==>:fun(bool,fun(bool,bool)) (((#SURJ:fun(fun('A,'B),fun(fun('A,bool),fun(fun('B,bool),bool))) f:fun('A,'B)) a:fun('A,bool)) b:fun('B,bool))) ((#/\:fun(bool,fun(bool,bool)) (((#INJ:fun(fun('B,'A),fun(fun('B,bool),fun(fun('A,bool),bool))) (((#INV:fun(fun('A,'B),fun(fun('A,bool),fun(fun('B,bool),fun('B,'A)))) f:fun('A,'B)) a:fun('A,bool)) b:fun('B,bool))) b:fun('B,bool)) a:fun('A,bool))) (#forall:fun(fun('B,bool),bool) (\x:'B. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('B,fun(fun('B,bool),bool)) x:'B) b:fun('B,bool))) ((#=:fun('B,fun('B,bool)) (f:fun('A,'B) ((((#INV:fun(fun('A,'B),fun(fun('A,bool),fun(fun('B,bool),fun('B,'A)))) f:fun('A,'B)) a:fun('A,bool)) b:fun('B,bool)) x:'B))) x:'B))))))))))))
      #|INVERSE_BIJ =  |- (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun(fun('A,bool),bool),bool) (\a:fun('A,bool). (#forall:fun(fun(fun('B,bool),bool),bool) (\b:fun('B,bool). ((#==>:fun(bool,fun(bool,bool)) (((#BIJ:fun(fun('A,'B),fun(fun('A,bool),fun(fun('B,bool),bool))) f:fun('A,'B)) a:fun('A,bool)) b:fun('B,bool))) (((#BIJ:fun(fun('B,'A),fun(fun('B,bool),fun(fun('A,bool),bool))) (((#INV:fun(fun('A,'B),fun(fun('A,bool),fun(fun('B,bool),fun('B,'A)))) f:fun('A,'B)) a:fun('A,bool)) b:fun('B,bool))) b:fun('B,bool)) a:fun('A,bool)))))))))
      #|INVERSE_XY =  |- (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun(fun('A,bool),bool),bool) (\a:fun('A,bool). (#forall:fun(fun(fun('B,bool),bool),bool) (\b:fun('B,bool). (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('B,bool),bool) (\y:'B. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (((#BIJ:fun(fun('A,'B),fun(fun('A,bool),fun(fun('B,bool),bool))) f:fun('A,'B)) a:fun('A,bool)) b:fun('B,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) a:fun('A,bool))) ((#IN:fun('B,fun(fun('B,bool),bool)) y:'B) b:fun('B,bool))))) ((#=:fun(bool,fun(bool,bool)) ((#=:fun('A,fun('A,bool)) ((((#INV:fun(fun('A,'B),fun(fun('A,bool),fun(fun('B,bool),fun('B,'A)))) f:fun('A,'B)) a:fun('A,bool)) b:fun('B,bool)) y:'B)) x:'A)) ((#=:fun('B,fun('B,bool)) (f:fun('A,'B) x:'A)) y:'B)))))))))))))
      #|FINITE_BIJ =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\a:fun('A,bool). (#forall:fun(fun(fun('B,bool),bool),bool) (\b:fun('B,bool). (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) a:fun('A,bool))) (((#BIJ:fun(fun('A,'B),fun(fun('A,bool),fun(fun('B,bool),bool))) f:fun('A,'B)) a:fun('A,bool)) b:fun('B,bool)))) (#FINITE:fun(fun('B,bool),bool) b:fun('B,bool)))))))))
      #|FINITE_INJ =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\a:fun('A,bool). (#forall:fun(fun(fun('B,bool),bool),bool) (\b:fun('B,bool). (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('B,bool),bool) b:fun('B,bool))) (((#INJ:fun(fun('A,'B),fun(fun('A,bool),fun(fun('B,bool),bool))) f:fun('A,'B)) a:fun('A,bool)) b:fun('B,bool)))) (#FINITE:fun(fun('A,bool),bool) a:fun('A,bool)))))))))
      #|FINITE_BIJ2 =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\a:fun('A,bool). (#forall:fun(fun(fun('B,bool),bool),bool) (\b:fun('B,bool). (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('B,bool),bool) b:fun('B,bool))) (((#BIJ:fun(fun('A,'B),fun(fun('A,bool),fun(fun('B,bool),bool))) f:fun('A,'B)) a:fun('A,bool)) b:fun('B,bool)))) (#FINITE:fun(fun('A,bool),bool) a:fun('A,bool)))))))))
      #|BIJ_CARD =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\a:fun('A,bool). (#forall:fun(fun(fun('B,bool),bool),bool) (\b:fun('B,bool). (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) a:fun('A,bool))) (((#BIJ:fun(fun('A,'B),fun(fun('A,bool),fun(fun('B,bool),bool))) f:fun('A,'B)) a:fun('A,bool)) b:fun('B,bool)))) ((#=:fun(num,fun(num,bool)) (#CARD:fun(fun('A,bool),num) a:fun('A,bool))) (#CARD:fun(fun('B,bool),num) b:fun('B,bool))))))))))
      #|PAIR_LEMMA =  |- (#forall:fun(fun(prod(num,num),bool),bool) (\x:prod(num,num). (#forall:fun(fun(num,bool),bool) (\i:num. (#forall:fun(fun(num,bool),bool) (\j:num. ((#=:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) (#FST:fun(prod(num,num),num) x:prod(num,num))) i:num)) ((#=:fun(num,fun(num,bool)) (#SND:fun(prod(num,num),num) x:prod(num,num))) j:num))) ((#=:fun(prod(num,num),fun(prod(num,num),bool)) x:prod(num,num)) ((#,:fun(num,fun(num,prod(num,num))) i:num) j:num)))))))))
      #|CARD_SING =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) (#SING:fun(fun('A,bool),bool) u:fun('A,bool))) ((#=:fun(num,fun(num,bool)) (#CARD:fun(fun('A,bool),num) u:fun('A,bool))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))
      #|FINITE_SING =  |- (#forall:fun(fun('A,bool),bool) (\x:'A. (#FINITE:fun(fun('A,bool),bool) ((#INSERT:fun('A,fun(fun('A,bool),fun('A,bool))) x:'A) #EMPTY:fun('A,bool)))))
      #|NUM_INTRO =  |- (#forall:fun(fun(fun('A,num),bool),bool) (\f:fun('A,num). (#forall:fun(fun(fun('A,bool),bool),bool) (\P:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun('A,bool),bool) (\g:'A. ((#==>:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) (f:fun('A,num) g:'A)) n:num)) (P:fun('A,bool) g:'A))))))) (#forall:fun(fun('A,bool),bool) (\g:'A. (P:fun('A,bool) g:'A))))))))
      #|DOMAIN_EMPTY =  |- (#forall:fun(fun(fun('B,bool),bool),bool) (\b:fun('B,bool). ((#=:fun(fun(fun('A,'B),bool),fun(fun(fun('A,'B),bool),bool)) ((#FUN:fun(fun('A,bool),fun(fun('B,bool),fun(fun('A,'B),bool))) #EMPTY:fun('A,bool)) b:fun('B,bool))) ((#INSERT:fun(fun('A,'B),fun(fun(fun('A,'B),bool),fun(fun('A,'B),bool))) (\u:'A. (#CHOICE:fun(fun('B,bool),'B) #UNIV:fun('B,bool)))) #EMPTY:fun(fun('A,'B),bool)))))
      #|DOMAIN_INSERT =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\a:fun('A,bool). (#forall:fun(fun(fun('B,bool),bool),bool) (\b:fun('B,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#IN:fun('A,fun(fun('A,bool),bool)) s:'A) a:fun('A,bool)))) (#?:fun(fun(fun(fun('A,'B),prod(fun('A,'B),'B)),bool),bool) (\F:fun(fun('A,'B),prod(fun('A,'B),'B)). (((#BIJ:fun(fun(fun('A,'B),prod(fun('A,'B),'B)),fun(fun(fun('A,'B),bool),fun(fun(prod(fun('A,'B),'B),bool),bool))) F:fun(fun('A,'B),prod(fun('A,'B),'B))) ((#FUN:fun(fun('A,bool),fun(fun('B,bool),fun(fun('A,'B),bool))) ((#INSERT:fun('A,fun(fun('A,bool),fun('A,bool))) s:'A) a:fun('A,bool))) b:fun('B,bool))) (#GSPEC:fun(fun(prod(fun('A,'B),'B),bool),fun(prod(fun('A,'B),'B),bool)) (\GEN%PVAR%11:prod(fun('A,'B),'B). (#?:fun(fun(fun('A,'B),bool),bool) (\u:fun('A,'B). (#?:fun(fun('B,bool),bool) (\v:'B. (((#SETSPEC:fun(prod(fun('A,'B),'B),fun(bool,fun(prod(fun('A,'B),'B),bool))) GEN%PVAR%11:prod(fun('A,'B),'B)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,'B),fun(fun(fun('A,'B),bool),bool)) u:fun('A,'B)) ((#FUN:fun(fun('A,bool),fun(fun('B,bool),fun(fun('A,'B),bool))) a:fun('A,bool)) b:fun('B,bool)))) ((#IN:fun('B,fun(fun('B,bool),bool)) v:'B) b:fun('B,bool)))) ((#,:fun(fun('A,'B),fun('B,prod(fun('A,'B),'B))) u:fun('A,'B)) v:'B))))))))))))))))))
      #|CARD_DELETE_CHOICE =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\a:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) a:fun('A,bool))) (#~:fun(bool,bool) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) a:fun('A,bool)) #EMPTY:fun('A,bool))))) ((#=:fun(num,fun(num,bool)) (#SUC:fun(num,num) (#CARD:fun(fun('A,bool),num) ((#DELETE:fun(fun('A,bool),fun('A,fun('A,bool))) a:fun('A,bool)) (#CHOICE:fun(fun('A,bool),'A) a:fun('A,bool)))))) (#CARD:fun(fun('A,bool),num) a:fun('A,bool))))))
      #|FUN_SIZE =  |- (#forall:fun(fun(fun('B,bool),bool),bool) (\b:fun('B,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\a:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) a:fun('A,bool))) (#FINITE:fun(fun('B,bool),bool) b:fun('B,bool)))) ((#HAS_SIZE:fun(fun(fun('A,'B),bool),fun(num,bool)) ((#FUN:fun(fun('A,bool),fun(fun('B,bool),fun(fun('A,'B),bool))) a:fun('A,bool)) b:fun('B,bool))) ((#EXP:fun(num,fun(num,num)) (#CARD:fun(fun('B,bool),num) b:fun('B,bool))) (#CARD:fun(fun('A,bool),num) a:fun('A,bool)))))))))
      #|drop0 =  |- (#forall:fun(fun(prod('A,'B),bool),bool) (\u:prod('A,'B). ((#=:fun('B,fun('B,bool)) (#drop0:fun(prod('A,'B),'B) u:prod('A,'B))) (#SND:fun(prod('A,'B),'B) u:prod('A,'B)))))
      #|drop1 =  |- (#forall:fun(fun(prod('A,prod('B,'C)),bool),bool) (\u:prod('A,prod('B,'C)). ((#=:fun('C,fun('C,bool)) (#drop1:fun(prod('A,prod('B,'C)),'C) u:prod('A,prod('B,'C)))) (#SND:fun(prod('B,'C),'C) (#SND:fun(prod('A,prod('B,'C)),prod('B,'C)) u:prod('A,prod('B,'C)))))))
      #|drop2 =  |- (#forall:fun(fun(prod('A,prod('B,prod('C,'D))),bool),bool) (\u:prod('A,prod('B,prod('C,'D))). ((#=:fun('D,fun('D,bool)) (#drop2:fun(prod('A,prod('B,prod('C,'D))),'D) u:prod('A,prod('B,prod('C,'D))))) (#SND:fun(prod('C,'D),'D) (#SND:fun(prod('B,prod('C,'D)),prod('C,'D)) (#SND:fun(prod('A,prod('B,prod('C,'D))),prod('B,prod('C,'D))) u:prod('A,prod('B,prod('C,'D)))))))))
      #|drop3 =  |- (#forall:fun(fun(prod('A,prod('B,prod('C,prod('D,'E)))),bool),bool) (\u:prod('A,prod('B,prod('C,prod('D,'E)))). ((#=:fun('E,fun('E,bool)) (#drop3:fun(prod('A,prod('B,prod('C,prod('D,'E)))),'E) u:prod('A,prod('B,prod('C,prod('D,'E)))))) (#SND:fun(prod('D,'E),'E) (#SND:fun(prod('C,prod('D,'E)),prod('D,'E)) (#SND:fun(prod('B,prod('C,prod('D,'E))),prod('C,prod('D,'E))) (#SND:fun(prod('A,prod('B,prod('C,prod('D,'E)))),prod('B,prod('C,prod('D,'E)))) u:prod('A,prod('B,prod('C,prod('D,'E)))))))))))
      #|part0 =  |- (#forall:fun(fun(prod('A,'B),bool),bool) (\u:prod('A,'B). ((#=:fun('A,fun('A,bool)) (#part0:fun(prod('A,'B),'A) u:prod('A,'B))) (#FST:fun(prod('A,'B),'A) u:prod('A,'B)))))
      #|part1 =  |- (#forall:fun(fun(prod('A,prod('B,'C)),bool),bool) (\u:prod('A,prod('B,'C)). ((#=:fun('B,fun('B,bool)) (#part1:fun(prod('A,prod('B,'C)),'B) u:prod('A,prod('B,'C)))) (#FST:fun(prod('B,'C),'B) (#drop0:fun(prod('A,prod('B,'C)),prod('B,'C)) u:prod('A,prod('B,'C)))))))
      #|part2 =  |- (#forall:fun(fun(prod('A,prod('B,prod('C,'D))),bool),bool) (\u:prod('A,prod('B,prod('C,'D))). ((#=:fun('C,fun('C,bool)) (#part2:fun(prod('A,prod('B,prod('C,'D))),'C) u:prod('A,prod('B,prod('C,'D))))) (#FST:fun(prod('C,'D),'C) (#drop1:fun(prod('A,prod('B,prod('C,'D))),prod('C,'D)) u:prod('A,prod('B,prod('C,'D))))))))
      #|part3 =  |- (#forall:fun(fun(prod('A,prod('B,prod('C,prod('D,'E)))),bool),bool) (\u:prod('A,prod('B,prod('C,prod('D,'E)))). ((#=:fun('D,fun('D,bool)) (#part3:fun(prod('A,prod('B,prod('C,prod('D,'E)))),'D) u:prod('A,prod('B,prod('C,prod('D,'E)))))) (#FST:fun(prod('D,'E),'D) (#drop2:fun(prod('A,prod('B,prod('C,prod('D,'E)))),prod('D,'E)) u:prod('A,prod('B,prod('C,prod('D,'E)))))))))
      #|part4 =  |- (#forall:fun(fun(prod('A,prod('B,prod('C,prod('D,prod('E,'F))))),bool),bool) (\u:prod('A,prod('B,prod('C,prod('D,prod('E,'F))))). ((#=:fun('E,fun('E,bool)) (#part4:fun(prod('A,prod('B,prod('C,prod('D,prod('E,'F))))),'E) u:prod('A,prod('B,prod('C,prod('D,prod('E,'F))))))) (#FST:fun(prod('E,'F),'E) (#drop3:fun(prod('A,prod('B,prod('C,prod('D,prod('E,'F))))),prod('E,'F)) u:prod('A,prod('B,prod('C,prod('D,prod('E,'F))))))))))
      #|part5 =  |- (#forall:fun(fun(prod('A,prod('B,prod('C,prod('D,prod('E,prod('F,'G)))))),bool),bool) (\u:prod('A,prod('B,prod('C,prod('D,prod('E,prod('F,'G)))))). ((#=:fun('F,fun('F,bool)) (#part5:fun(prod('A,prod('B,prod('C,prod('D,prod('E,prod('F,'G)))))),'F) u:prod('A,prod('B,prod('C,prod('D,prod('E,prod('F,'G)))))))) (#FST:fun(prod('F,'G),'F) (#SND:fun(prod('E,prod('F,'G)),prod('F,'G)) (#SND:fun(prod('D,prod('E,prod('F,'G))),prod('E,prod('F,'G))) (#SND:fun(prod('C,prod('D,prod('E,prod('F,'G)))),prod('D,prod('E,prod('F,'G)))) (#SND:fun(prod('B,prod('C,prod('D,prod('E,prod('F,'G))))),prod('C,prod('D,prod('E,prod('F,'G))))) (#SND:fun(prod('A,prod('B,prod('C,prod('D,prod('E,prod('F,'G)))))),prod('B,prod('C,prod('D,prod('E,prod('F,'G)))))) u:prod('A,prod('B,prod('C,prod('D,prod('E,prod('F,'G)))))))))))))))
      #|part6 =  |- (#forall:fun(fun(prod('A,prod('B,prod('C,prod('D,prod('E,prod('F,prod('G,'H))))))),bool),bool) (\u:prod('A,prod('B,prod('C,prod('D,prod('E,prod('F,prod('G,'H))))))). ((#=:fun('G,fun('G,bool)) (#part6:fun(prod('A,prod('B,prod('C,prod('D,prod('E,prod('F,prod('G,'H))))))),'G) u:prod('A,prod('B,prod('C,prod('D,prod('E,prod('F,prod('G,'H))))))))) (#FST:fun(prod('G,'H),'G) (#SND:fun(prod('F,prod('G,'H)),prod('G,'H)) (#SND:fun(prod('E,prod('F,prod('G,'H))),prod('F,prod('G,'H))) (#SND:fun(prod('D,prod('E,prod('F,prod('G,'H)))),prod('E,prod('F,prod('G,'H)))) (#SND:fun(prod('C,prod('D,prod('E,prod('F,prod('G,'H))))),prod('D,prod('E,prod('F,prod('G,'H))))) (#SND:fun(prod('B,prod('C,prod('D,prod('E,prod('F,prod('G,'H)))))),prod('C,prod('D,prod('E,prod('F,prod('G,'H)))))) (#SND:fun(prod('A,prod('B,prod('C,prod('D,prod('E,prod('F,prod('G,'H))))))),prod('B,prod('C,prod('D,prod('E,prod('F,prod('G,'H))))))) u:prod('A,prod('B,prod('C,prod('D,prod('E,prod('F,prod('G,'H)))))))))))))))))
      #|part7 =  |- (#forall:fun(fun(prod('A,prod('B,prod('C,prod('D,prod('E,prod('F,prod('G,prod('H,'I)))))))),bool),bool) (\u:prod('A,prod('B,prod('C,prod('D,prod('E,prod('F,prod('G,prod('H,'I)))))))). ((#=:fun('H,fun('H,bool)) (#part7:fun(prod('A,prod('B,prod('C,prod('D,prod('E,prod('F,prod('G,prod('H,'I)))))))),'H) u:prod('A,prod('B,prod('C,prod('D,prod('E,prod('F,prod('G,prod('H,'I)))))))))) (#FST:fun(prod('H,'I),'H) (#SND:fun(prod('G,prod('H,'I)),prod('H,'I)) (#SND:fun(prod('F,prod('G,prod('H,'I))),prod('G,prod('H,'I))) (#SND:fun(prod('E,prod('F,prod('G,prod('H,'I)))),prod('F,prod('G,prod('H,'I)))) (#SND:fun(prod('D,prod('E,prod('F,prod('G,prod('H,'I))))),prod('E,prod('F,prod('G,prod('H,'I))))) (#SND:fun(prod('C,prod('D,prod('E,prod('F,prod('G,prod('H,'I)))))),prod('D,prod('E,prod('F,prod('G,prod('H,'I)))))) (#SND:fun(prod('B,prod('C,prod('D,prod('E,prod('F,prod('G,prod('H,'I))))))),prod('C,prod('D,prod('E,prod('F,prod('G,prod('H,'I))))))) (#SND:fun(prod('A,prod('B,prod('C,prod('D,prod('E,prod('F,prod('G,prod('H,'I)))))))),prod('B,prod('C,prod('D,prod('E,prod('F,prod('G,prod('H,'I)))))))) u:prod('A,prod('B,prod('C,prod('D,prod('E,prod('F,prod('G,prod('H,'I)))))))))))))))))))
      #|euclid_scale =  |- (#forall:fun(fun(real,bool),bool) (\t:real. (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). ((#=:fun(fun(num,real),fun(fun(num,real),bool)) ((#euclid_euclid_scale:fun(real,fun(fun(num,real),fun(num,real))) t:real) f:fun(num,real))) (\i:num. ((#real_mul:fun(real,fun(real,real)) t:real) (f:fun(num,real) i:num))))))))
      #|euclid_neg =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). ((#=:fun(fun(num,real),fun(fun(num,real),bool)) (#euclid_euclid_neg:fun(fun(num,real),fun(num,real)) f:fun(num,real))) (\i:num. (#real_neg:fun(real,real) (f:fun(num,real) i:num))))))
      #|euclid_plus =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). (#forall:fun(fun(fun(num,real),bool),bool) (\g:fun(num,real). ((#=:fun(fun(num,real),fun(fun(num,real),bool)) ((#euclid_euclid_plus:fun(fun(num,real),fun(fun(num,real),fun(num,real))) f:fun(num,real)) g:fun(num,real))) (\i:num. ((#real_add:fun(real,fun(real,real)) (f:fun(num,real) i:num)) (g:fun(num,real) i:num))))))))
      #|euclid =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(fun(num,real),bool),bool) (\v:fun(num,real). ((#=:fun(bool,fun(bool,bool)) ((#euclid_euclid:fun(num,fun(fun(num,real),bool)) n:num) v:fun(num,real))) (#forall:fun(fun(num,bool),bool) (\m:num. ((#==>:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) n:num) m:num)) ((#=:fun(real,fun(real,bool)) (v:fun(num,real) m:num)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))))))))))
      #|euclidean =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\v:fun(num,real). ((#=:fun(bool,fun(bool,bool)) (#euclid_euclidean:fun(fun(num,real),bool) v:fun(num,real))) (#?:fun(fun(num,bool),bool) (\n:num. ((#euclid_euclid:fun(num,fun(fun(num,real),bool)) n:num) v:fun(num,real)))))))
      #|euclid_minus =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). (#forall:fun(fun(fun(num,real),bool),bool) (\g:fun(num,real). ((#=:fun(fun(num,real),fun(fun(num,real),bool)) ((#euclid_euclid_minus:fun(fun(num,real),fun(fun(num,real),fun(num,real))) f:fun(num,real)) g:fun(num,real))) (\i:num. ((#real_sub:fun(real,fun(real,real)) (f:fun(num,real) i:num)) (g:fun(num,real) i:num))))))))
      #|euclid0 =  |- ((#=:fun(fun(num,real),fun(fun(num,real),bool)) #euclid_euclid0:fun(num,real)) (\i:num. (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))
      #|coord =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). (#forall:fun(fun(num,bool),bool) (\i:num. ((#=:fun(real,fun(real,bool)) ((#euclid_coord:fun(num,fun(fun(num,real),real)) i:num) f:fun(num,real))) (f:fun(num,real) i:num))))))
      #|dot =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). (#forall:fun(fun(fun(num,real),bool),bool) (\g:fun(num,real). ((#=:fun(real,fun(real,bool)) ((#euclid_dot:fun(fun(num,real),fun(fun(num,real),real)) f:fun(num,real)) g:fun(num,real))) ((#LET:fun(fun(num,real),fun(num,real)) (\n:num. (#LET_END:fun(real,real) ((#psum:fun(prod(num,num),fun(fun(num,real),real)) ((#,:fun(num,fun(num,prod(num,num))) (#NUMERAL:fun(num,num) #_0:num)) n:num)) (\i:num. ((#real_mul:fun(real,fun(real,real)) (f:fun(num,real) i:num)) (g:fun(num,real) i:num))))))) (#min_num:fun(fun(num,bool),num) (\m:num. ((#/\:fun(bool,fun(bool,bool)) ((#euclid_euclid:fun(num,fun(fun(num,real),bool)) m:num) f:fun(num,real))) ((#euclid_euclid:fun(num,fun(fun(num,real),bool)) m:num) g:fun(num,real)))))))))))
      #|norm =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). ((#=:fun(real,fun(real,bool)) (#euclid_norm:fun(fun(num,real),real) f:fun(num,real))) (#sqrt:fun(real,real) ((#euclid_dot:fun(fun(num,real),fun(fun(num,real),real)) f:fun(num,real)) f:fun(num,real))))))
      #|d_euclid =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). (#forall:fun(fun(fun(num,real),bool),bool) (\g:fun(num,real). ((#=:fun(real,fun(real,bool)) ((#euclid_d_euclid:fun(fun(num,real),fun(fun(num,real),real)) f:fun(num,real)) g:fun(num,real))) (#euclid_norm:fun(fun(num,real),real) ((#euclid_euclid_minus:fun(fun(num,real),fun(fun(num,real),fun(num,real))) f:fun(num,real)) g:fun(num,real))))))))
      #|sum_vector_EXISTS =  |- (#?:fun(fun(fun(prod(num,num),fun(fun(num,fun(num,real)),fun(num,real))),bool),bool) (\sum_vector:fun(prod(num,num),fun(fun(num,fun(num,real)),fun(num,real))). ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(num,fun(num,real)),bool),bool) (\f:fun(num,fun(num,real)). (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(fun(num,real),fun(fun(num,real),bool)) ((sum_vector:fun(prod(num,num),fun(fun(num,fun(num,real)),fun(num,real))) ((#,:fun(num,fun(num,prod(num,num))) n:num) (#NUMERAL:fun(num,num) #_0:num))) f:fun(num,fun(num,real)))) (\n:num. (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))))))) (#forall:fun(fun(fun(num,fun(num,real)),bool),bool) (\f:fun(num,fun(num,real)). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(fun(num,real),fun(fun(num,real),bool)) ((sum_vector:fun(prod(num,num),fun(fun(num,fun(num,real)),fun(num,real))) ((#,:fun(num,fun(num,prod(num,num))) n:num) (#SUC:fun(num,num) m:num))) f:fun(num,fun(num,real)))) ((#euclid_euclid_plus:fun(fun(num,real),fun(fun(num,real),fun(num,real))) ((sum_vector:fun(prod(num,num),fun(fun(num,fun(num,real)),fun(num,real))) ((#,:fun(num,fun(num,prod(num,num))) n:num) m:num)) f:fun(num,fun(num,real)))) (f:fun(num,fun(num,real)) ((#+:fun(num,fun(num,num)) n:num) m:num)))))))))))))
      #|sum_vector =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(num,fun(num,real)),bool),bool) (\f:fun(num,fun(num,real)). (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(fun(num,real),fun(fun(num,real),bool)) ((#sum_vector:fun(prod(num,num),fun(fun(num,fun(num,real)),fun(num,real))) ((#,:fun(num,fun(num,prod(num,num))) n:num) (#NUMERAL:fun(num,num) #_0:num))) f:fun(num,fun(num,real)))) (\n:num. (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))))))) (#forall:fun(fun(fun(num,fun(num,real)),bool),bool) (\f:fun(num,fun(num,real)). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(fun(num,real),fun(fun(num,real),bool)) ((#sum_vector:fun(prod(num,num),fun(fun(num,fun(num,real)),fun(num,real))) ((#,:fun(num,fun(num,prod(num,num))) n:num) (#SUC:fun(num,num) m:num))) f:fun(num,fun(num,real)))) ((#euclid_euclid_plus:fun(fun(num,real),fun(fun(num,real),fun(num,real))) ((#sum_vector:fun(prod(num,num),fun(fun(num,fun(num,real)),fun(num,real))) ((#,:fun(num,fun(num,prod(num,num))) n:num) m:num)) f:fun(num,fun(num,real)))) (f:fun(num,fun(num,real)) ((#+:fun(num,fun(num,num)) n:num) m:num)))))))))))
      #|mk_segment =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\x:fun(num,real). (#forall:fun(fun(fun(num,real),bool),bool) (\y:fun(num,real). ((#=:fun(fun(fun(num,real),bool),fun(fun(fun(num,real),bool),bool)) ((#euclid_mk_segment:fun(fun(num,real),fun(fun(num,real),fun(fun(num,real),bool))) x:fun(num,real)) y:fun(num,real))) (#GSPEC:fun(fun(fun(num,real),bool),fun(fun(num,real),bool)) (\GEN%PVAR%12:fun(num,real). (#?:fun(fun(fun(num,real),bool),bool) (\u:fun(num,real). (((#SETSPEC:fun(fun(num,real),fun(bool,fun(fun(num,real),bool))) GEN%PVAR%12:fun(num,real)) (#?:fun(fun(real,bool),bool) (\a:real. ((#/\:fun(bool,fun(bool,bool)) ((#real_le:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) a:real)) ((#/\:fun(bool,fun(bool,bool)) ((#real_le:fun(real,fun(real,bool)) a:real) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#=:fun(fun(num,real),fun(fun(num,real),bool)) u:fun(num,real)) ((#euclid_euclid_plus:fun(fun(num,real),fun(fun(num,real),fun(num,real))) ((#euclid_euclid_scale:fun(real,fun(fun(num,real),fun(num,real))) a:real) x:fun(num,real))) ((#euclid_euclid_scale:fun(real,fun(fun(num,real),fun(num,real))) ((#real_sub:fun(real,fun(real,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) a:real)) y:fun(num,real))))))))) u:fun(num,real)))))))))))
      #|mk_open_segment =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\x:fun(num,real). (#forall:fun(fun(fun(num,real),bool),bool) (\y:fun(num,real). ((#=:fun(fun(fun(num,real),bool),fun(fun(fun(num,real),bool),bool)) ((#euclid_mk_open_segment:fun(fun(num,real),fun(fun(num,real),fun(fun(num,real),bool))) x:fun(num,real)) y:fun(num,real))) (#GSPEC:fun(fun(fun(num,real),bool),fun(fun(num,real),bool)) (\GEN%PVAR%13:fun(num,real). (#?:fun(fun(fun(num,real),bool),bool) (\u:fun(num,real). (((#SETSPEC:fun(fun(num,real),fun(bool,fun(fun(num,real),bool))) GEN%PVAR%13:fun(num,real)) (#?:fun(fun(real,bool),bool) (\a:real. ((#/\:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) a:real)) ((#/\:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) a:real) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#=:fun(fun(num,real),fun(fun(num,real),bool)) u:fun(num,real)) ((#euclid_euclid_plus:fun(fun(num,real),fun(fun(num,real),fun(num,real))) ((#euclid_euclid_scale:fun(real,fun(fun(num,real),fun(num,real))) a:real) x:fun(num,real))) ((#euclid_euclid_scale:fun(real,fun(fun(num,real),fun(num,real))) ((#real_sub:fun(real,fun(real,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) a:real)) y:fun(num,real))))))))) u:fun(num,real)))))))))))
      #|convex =  |- (#forall:fun(fun(fun(fun(num,real),bool),bool),bool) (\S:fun(fun(num,real),bool). ((#=:fun(bool,fun(bool,bool)) (#euclid_convex:fun(fun(fun(num,real),bool),bool) S:fun(fun(num,real),bool))) (#forall:fun(fun(fun(num,real),bool),bool) (\x:fun(num,real). (#forall:fun(fun(fun(num,real),bool),bool) (\y:fun(num,real). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (S:fun(fun(num,real),bool) x:fun(num,real))) (S:fun(fun(num,real),bool) y:fun(num,real)))) ((#SUBSET:fun(fun(fun(num,real),bool),fun(fun(fun(num,real),bool),bool)) ((#euclid_mk_segment:fun(fun(num,real),fun(fun(num,real),fun(fun(num,real),bool))) x:fun(num,real)) y:fun(num,real))) S:fun(fun(num,real),bool))))))))))
      #|convex_hull =  |- (#forall:fun(fun(fun(fun(num,real),bool),bool),bool) (\S:fun(fun(num,real),bool). ((#=:fun(fun(fun(num,real),bool),fun(fun(fun(num,real),bool),bool)) (#euclid_convex_hull:fun(fun(fun(num,real),bool),fun(fun(num,real),bool)) S:fun(fun(num,real),bool))) (#GSPEC:fun(fun(fun(num,real),bool),fun(fun(num,real),bool)) (\GEN%PVAR%14:fun(num,real). (#?:fun(fun(fun(num,real),bool),bool) (\u:fun(num,real). (((#SETSPEC:fun(fun(num,real),fun(bool,fun(fun(num,real),bool))) GEN%PVAR%14:fun(num,real)) (#?:fun(fun(fun(num,fun(num,real)),bool),bool) (\f:fun(num,fun(num,real)). (#?:fun(fun(fun(num,real),bool),bool) (\alpha:fun(num,real). (#?:fun(fun(num,bool),bool) (\m:num. ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) n:num) m:num)) (S:fun(fun(num,real),bool) (f:fun(num,fun(num,real)) n:num)))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(real,fun(real,bool)) ((#psum:fun(prod(num,num),fun(fun(num,real),real)) ((#,:fun(num,fun(num,prod(num,num))) (#NUMERAL:fun(num,num) #_0:num)) m:num)) alpha:fun(num,real))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) n:num) m:num)) ((#real_le:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) (alpha:fun(num,real) n:num)))))) ((#=:fun(fun(num,real),fun(fun(num,real),bool)) u:fun(num,real)) ((#sum_vector:fun(prod(num,num),fun(fun(num,fun(num,real)),fun(num,real))) ((#,:fun(num,fun(num,prod(num,num))) (#NUMERAL:fun(num,num) #_0:num)) m:num)) (\n:num. ((#euclid_euclid_scale:fun(real,fun(fun(num,real),fun(num,real))) (alpha:fun(num,real) n:num)) (f:fun(num,fun(num,real)) n:num))))))))))))))) u:fun(num,real)))))))))
      #|affine_hull =  |- (#forall:fun(fun(fun(fun(num,real),bool),bool),bool) (\S:fun(fun(num,real),bool). ((#=:fun(fun(fun(num,real),bool),fun(fun(fun(num,real),bool),bool)) (#euclid_affine_hull:fun(fun(fun(num,real),bool),fun(fun(num,real),bool)) S:fun(fun(num,real),bool))) (#GSPEC:fun(fun(fun(num,real),bool),fun(fun(num,real),bool)) (\GEN%PVAR%15:fun(num,real). (#?:fun(fun(fun(num,real),bool),bool) (\u:fun(num,real). (((#SETSPEC:fun(fun(num,real),fun(bool,fun(fun(num,real),bool))) GEN%PVAR%15:fun(num,real)) (#?:fun(fun(fun(num,fun(num,real)),bool),bool) (\f:fun(num,fun(num,real)). (#?:fun(fun(fun(num,real),bool),bool) (\alpha:fun(num,real). (#?:fun(fun(num,bool),bool) (\m:num. ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) n:num) m:num)) (S:fun(fun(num,real),bool) (f:fun(num,fun(num,real)) n:num)))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(real,fun(real,bool)) ((#psum:fun(prod(num,num),fun(fun(num,real),real)) ((#,:fun(num,fun(num,prod(num,num))) (#NUMERAL:fun(num,num) #_0:num)) m:num)) alpha:fun(num,real))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#=:fun(fun(num,real),fun(fun(num,real),bool)) u:fun(num,real)) ((#sum_vector:fun(prod(num,num),fun(fun(num,fun(num,real)),fun(num,real))) ((#,:fun(num,fun(num,prod(num,num))) (#NUMERAL:fun(num,num) #_0:num)) m:num)) (\n:num. ((#euclid_euclid_scale:fun(real,fun(fun(num,real),fun(num,real))) (alpha:fun(num,real) n:num)) (f:fun(num,fun(num,real)) n:num)))))))))))))) u:fun(num,real)))))))))
      #|mk_line =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\x:fun(num,real). (#forall:fun(fun(fun(num,real),bool),bool) (\y:fun(num,real). ((#=:fun(fun(fun(num,real),bool),fun(fun(fun(num,real),bool),bool)) ((#euclid_mk_line:fun(fun(num,real),fun(fun(num,real),fun(fun(num,real),bool))) x:fun(num,real)) y:fun(num,real))) (#GSPEC:fun(fun(fun(num,real),bool),fun(fun(num,real),bool)) (\GEN%PVAR%16:fun(num,real). (#?:fun(fun(fun(num,real),bool),bool) (\z:fun(num,real). (((#SETSPEC:fun(fun(num,real),fun(bool,fun(fun(num,real),bool))) GEN%PVAR%16:fun(num,real)) (#?:fun(fun(real,bool),bool) (\t:real. ((#=:fun(fun(num,real),fun(fun(num,real),bool)) z:fun(num,real)) ((#euclid_euclid_plus:fun(fun(num,real),fun(fun(num,real),fun(num,real))) ((#euclid_euclid_scale:fun(real,fun(fun(num,real),fun(num,real))) t:real) x:fun(num,real))) ((#euclid_euclid_scale:fun(real,fun(fun(num,real),fun(num,real))) ((#real_sub:fun(real,fun(real,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) t:real)) y:fun(num,real))))))) z:fun(num,real)))))))))))
      #|affine =  |- (#forall:fun(fun(fun(fun(num,real),bool),bool),bool) (\S:fun(fun(num,real),bool). ((#=:fun(bool,fun(bool,bool)) (#euclid_affine:fun(fun(fun(num,real),bool),bool) S:fun(fun(num,real),bool))) (#forall:fun(fun(fun(num,real),bool),bool) (\x:fun(num,real). (#forall:fun(fun(fun(num,real),bool),bool) (\y:fun(num,real). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (S:fun(fun(num,real),bool) x:fun(num,real))) (S:fun(fun(num,real),bool) y:fun(num,real)))) ((#SUBSET:fun(fun(fun(num,real),bool),fun(fun(fun(num,real),bool),bool)) ((#euclid_mk_line:fun(fun(num,real),fun(fun(num,real),fun(fun(num,real),bool))) x:fun(num,real)) y:fun(num,real))) S:fun(fun(num,real),bool))))))))))
      #|affine_dim =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(fun(fun(num,real),bool),bool),bool) (\S:fun(fun(num,real),bool). ((#=:fun(bool,fun(bool,bool)) ((#euclid_affine_dim:fun(num,fun(fun(fun(num,real),bool),bool)) n:num) S:fun(fun(num,real),bool))) ((#/\:fun(bool,fun(bool,bool)) (#?:fun(fun(fun(fun(num,real),bool),bool),bool) (\T:fun(fun(num,real),bool). ((#/\:fun(bool,fun(bool,bool)) ((#HAS_SIZE:fun(fun(fun(num,real),bool),fun(num,bool)) T:fun(fun(num,real),bool)) (#SUC:fun(num,num) n:num))) ((#=:fun(fun(fun(num,real),bool),fun(fun(fun(num,real),bool),bool)) (#euclid_affine_hull:fun(fun(fun(num,real),bool),fun(fun(num,real),bool)) T:fun(fun(num,real),bool))) (#euclid_affine_hull:fun(fun(fun(num,real),bool),fun(fun(num,real),bool)) S:fun(fun(num,real),bool))))))) (#forall:fun(fun(fun(fun(num,real),bool),bool),bool) (\T:fun(fun(num,real),bool). (#forall:fun(fun(num,bool),bool) (\m:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#HAS_SIZE:fun(fun(fun(num,real),bool),fun(num,bool)) T:fun(fun(num,real),bool)) (#SUC:fun(num,num) m:num))) ((#<:fun(num,fun(num,bool)) m:num) n:num))) (#~:fun(bool,bool) ((#=:fun(fun(fun(num,real),bool),fun(fun(fun(num,real),bool),bool)) (#euclid_affine_hull:fun(fun(fun(num,real),bool),fun(fun(num,real),bool)) T:fun(fun(num,real),bool))) (#euclid_affine_hull:fun(fun(fun(num,real),bool),fun(fun(num,real),bool)) S:fun(fun(num,real),bool)))))))))))))))
      #|collinear =  |- (#forall:fun(fun(fun(fun(num,real),bool),bool),bool) (\S:fun(fun(num,real),bool). ((#=:fun(bool,fun(bool,bool)) (#euclid_collinear:fun(fun(fun(num,real),bool),bool) S:fun(fun(num,real),bool))) (#?:fun(fun(num,bool),bool) (\n:num. ((#/\:fun(bool,fun(bool,bool)) ((#euclid_affine_dim:fun(num,fun(fun(fun(num,real),bool),bool)) n:num) S:fun(fun(num,real),bool))) ((#<:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))
      #|coplanar =  |- (#forall:fun(fun(fun(fun(num,real),bool),bool),bool) (\S:fun(fun(num,real),bool). ((#=:fun(bool,fun(bool,bool)) (#euclid_coplanar:fun(fun(fun(num,real),bool),bool) S:fun(fun(num,real),bool))) (#?:fun(fun(num,bool),bool) (\n:num. ((#/\:fun(bool,fun(bool,bool)) ((#euclid_affine_dim:fun(num,fun(fun(fun(num,real),bool),bool)) n:num) S:fun(fun(num,real),bool))) ((#<:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))
      #|line =  |- (#forall:fun(fun(fun(fun(num,real),bool),bool),bool) (\L:fun(fun(num,real),bool). ((#=:fun(bool,fun(bool,bool)) (#euclid_line:fun(fun(fun(num,real),bool),bool) L:fun(fun(num,real),bool))) ((#/\:fun(bool,fun(bool,bool)) (#euclid_affine:fun(fun(fun(num,real),bool),bool) L:fun(fun(num,real),bool))) ((#euclid_affine_dim:fun(num,fun(fun(fun(num,real),bool),bool)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) L:fun(fun(num,real),bool))))))
      #|plane =  |- (#forall:fun(fun(fun(fun(num,real),bool),bool),bool) (\P:fun(fun(num,real),bool). ((#=:fun(bool,fun(bool,bool)) (#euclid_plane:fun(fun(fun(num,real),bool),bool) P:fun(fun(num,real),bool))) ((#/\:fun(bool,fun(bool,bool)) (#euclid_affine:fun(fun(fun(num,real),bool),bool) P:fun(fun(num,real),bool))) ((#euclid_affine_dim:fun(num,fun(fun(fun(num,real),bool),bool)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) P:fun(fun(num,real),bool))))))
      #|space =  |- (#forall:fun(fun(fun(fun(num,real),bool),bool),bool) (\R:fun(fun(num,real),bool). ((#=:fun(bool,fun(bool,bool)) (#euclid_space:fun(fun(fun(num,real),bool),bool) R:fun(fun(num,real),bool))) ((#/\:fun(bool,fun(bool,bool)) (#euclid_affine:fun(fun(fun(num,real),bool),bool) R:fun(fun(num,real),bool))) ((#euclid_affine_dim:fun(num,fun(fun(fun(num,real),bool),bool)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) R:fun(fun(num,real),bool))))))
      #|mk_open_half_set =  |- (#forall:fun(fun(fun(fun(num,real),bool),bool),bool) (\L:fun(fun(num,real),bool). (#forall:fun(fun(fun(fun(num,real),bool),bool),bool) (\S:fun(fun(num,real),bool). ((#=:fun(fun(fun(num,real),bool),fun(fun(fun(num,real),bool),bool)) ((#euclid_mk_open_half_set:fun(fun(fun(num,real),bool),fun(fun(fun(num,real),bool),fun(fun(num,real),bool))) L:fun(fun(num,real),bool)) S:fun(fun(num,real),bool))) (#GSPEC:fun(fun(fun(num,real),bool),fun(fun(num,real),bool)) (\GEN%PVAR%17:fun(num,real). (#?:fun(fun(fun(num,real),bool),bool) (\u:fun(num,real). (((#SETSPEC:fun(fun(num,real),fun(bool,fun(fun(num,real),bool))) GEN%PVAR%17:fun(num,real)) (#?:fun(fun(real,bool),bool) (\t:real. (#?:fun(fun(fun(num,real),bool),bool) (\v:fun(num,real). (#?:fun(fun(fun(num,real),bool),bool) (\c:fun(num,real). ((#/\:fun(bool,fun(bool,bool)) (L:fun(fun(num,real),bool) v:fun(num,real))) ((#/\:fun(bool,fun(bool,bool)) (S:fun(fun(num,real),bool) c:fun(num,real))) ((#/\:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) t:real)) ((#=:fun(fun(num,real),fun(fun(num,real),bool)) u:fun(num,real)) ((#euclid_euclid_plus:fun(fun(num,real),fun(fun(num,real),fun(num,real))) ((#euclid_euclid_scale:fun(real,fun(fun(num,real),fun(num,real))) t:real) ((#euclid_euclid_minus:fun(fun(num,real),fun(fun(num,real),fun(num,real))) c:fun(num,real)) v:fun(num,real)))) ((#euclid_euclid_scale:fun(real,fun(fun(num,real),fun(num,real))) ((#real_sub:fun(real,fun(real,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) t:real)) v:fun(num,real)))))))))))))) u:fun(num,real)))))))))))
      #|mk_half_set =  |- (#forall:fun(fun(fun(fun(num,real),bool),bool),bool) (\L:fun(fun(num,real),bool). (#forall:fun(fun(fun(fun(num,real),bool),bool),bool) (\S:fun(fun(num,real),bool). ((#=:fun(fun(fun(num,real),bool),fun(fun(fun(num,real),bool),bool)) ((#euclid_mk_half_set:fun(fun(fun(num,real),bool),fun(fun(fun(num,real),bool),fun(fun(num,real),bool))) L:fun(fun(num,real),bool)) S:fun(fun(num,real),bool))) (#GSPEC:fun(fun(fun(num,real),bool),fun(fun(num,real),bool)) (\GEN%PVAR%18:fun(num,real). (#?:fun(fun(fun(num,real),bool),bool) (\u:fun(num,real). (((#SETSPEC:fun(fun(num,real),fun(bool,fun(fun(num,real),bool))) GEN%PVAR%18:fun(num,real)) (#?:fun(fun(real,bool),bool) (\t:real. (#?:fun(fun(fun(num,real),bool),bool) (\v:fun(num,real). (#?:fun(fun(fun(num,real),bool),bool) (\c:fun(num,real). ((#/\:fun(bool,fun(bool,bool)) (L:fun(fun(num,real),bool) v:fun(num,real))) ((#/\:fun(bool,fun(bool,bool)) (S:fun(fun(num,real),bool) c:fun(num,real))) ((#/\:fun(bool,fun(bool,bool)) ((#real_le:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) t:real)) ((#=:fun(fun(num,real),fun(fun(num,real),bool)) u:fun(num,real)) ((#euclid_euclid_plus:fun(fun(num,real),fun(fun(num,real),fun(num,real))) ((#euclid_euclid_scale:fun(real,fun(fun(num,real),fun(num,real))) t:real) ((#euclid_euclid_minus:fun(fun(num,real),fun(fun(num,real),fun(num,real))) c:fun(num,real)) v:fun(num,real)))) ((#euclid_euclid_scale:fun(real,fun(fun(num,real),fun(num,real))) ((#real_sub:fun(real,fun(real,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) t:real)) v:fun(num,real)))))))))))))) u:fun(num,real)))))))))))
      #|mk_angle =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\y:fun(num,real). (#forall:fun(fun(fun(num,real),bool),bool) (\x:fun(num,real). (#forall:fun(fun(fun(num,real),bool),bool) (\z:fun(num,real). ((#=:fun(fun(fun(num,real),bool),fun(fun(fun(num,real),bool),bool)) (((#euclid_mk_angle:fun(fun(num,real),fun(fun(num,real),fun(fun(num,real),fun(fun(num,real),bool)))) x:fun(num,real)) y:fun(num,real)) z:fun(num,real))) ((#UNION:fun(fun(fun(num,real),bool),fun(fun(fun(num,real),bool),fun(fun(num,real),bool))) ((#euclid_mk_half_set:fun(fun(fun(num,real),bool),fun(fun(fun(num,real),bool),fun(fun(num,real),bool))) ((#INSERT:fun(fun(num,real),fun(fun(fun(num,real),bool),fun(fun(num,real),bool))) x:fun(num,real)) #EMPTY:fun(fun(num,real),bool))) ((#INSERT:fun(fun(num,real),fun(fun(fun(num,real),bool),fun(fun(num,real),bool))) y:fun(num,real)) #EMPTY:fun(fun(num,real),bool)))) ((#euclid_mk_half_set:fun(fun(fun(num,real),bool),fun(fun(fun(num,real),bool),fun(fun(num,real),bool))) ((#INSERT:fun(fun(num,real),fun(fun(fun(num,real),bool),fun(fun(num,real),bool))) x:fun(num,real)) #EMPTY:fun(fun(num,real),bool))) ((#INSERT:fun(fun(num,real),fun(fun(fun(num,real),bool),fun(fun(num,real),bool))) z:fun(num,real)) #EMPTY:fun(fun(num,real),bool)))))))))))
      #|mk_signed_angle =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\y:fun(num,real). (#forall:fun(fun(fun(num,real),bool),bool) (\x:fun(num,real). (#forall:fun(fun(fun(num,real),bool),bool) (\z:fun(num,real). ((#=:fun(prod(fun(fun(num,real),bool),fun(fun(num,real),bool)),fun(prod(fun(fun(num,real),bool),fun(fun(num,real),bool)),bool)) (((#euclid_mk_signed_angle:fun(fun(num,real),fun(fun(num,real),fun(fun(num,real),prod(fun(fun(num,real),bool),fun(fun(num,real),bool))))) x:fun(num,real)) y:fun(num,real)) z:fun(num,real))) ((#,:fun(fun(fun(num,real),bool),fun(fun(fun(num,real),bool),prod(fun(fun(num,real),bool),fun(fun(num,real),bool)))) ((#euclid_mk_half_set:fun(fun(fun(num,real),bool),fun(fun(fun(num,real),bool),fun(fun(num,real),bool))) ((#INSERT:fun(fun(num,real),fun(fun(fun(num,real),bool),fun(fun(num,real),bool))) x:fun(num,real)) #EMPTY:fun(fun(num,real),bool))) ((#INSERT:fun(fun(num,real),fun(fun(fun(num,real),bool),fun(fun(num,real),bool))) y:fun(num,real)) #EMPTY:fun(fun(num,real),bool)))) ((#euclid_mk_half_set:fun(fun(fun(num,real),bool),fun(fun(fun(num,real),bool),fun(fun(num,real),bool))) ((#INSERT:fun(fun(num,real),fun(fun(fun(num,real),bool),fun(fun(num,real),bool))) x:fun(num,real)) #EMPTY:fun(fun(num,real),bool))) ((#INSERT:fun(fun(num,real),fun(fun(fun(num,real),bool),fun(fun(num,real),bool))) z:fun(num,real)) #EMPTY:fun(fun(num,real),bool)))))))))))
      #|mk_convex_cone =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\v:fun(num,real). (#forall:fun(fun(fun(fun(num,real),bool),bool),bool) (\S:fun(fun(num,real),bool). ((#=:fun(fun(fun(num,real),bool),fun(fun(fun(num,real),bool),bool)) ((#euclid_mk_convex_cone:fun(fun(num,real),fun(fun(fun(num,real),bool),fun(fun(num,real),bool))) v:fun(num,real)) S:fun(fun(num,real),bool))) ((#euclid_mk_half_set:fun(fun(fun(num,real),bool),fun(fun(fun(num,real),bool),fun(fun(num,real),bool))) ((#INSERT:fun(fun(num,real),fun(fun(fun(num,real),bool),fun(fun(num,real),bool))) v:fun(num,real)) #EMPTY:fun(fun(num,real),bool))) (#euclid_convex_hull:fun(fun(fun(num,real),bool),fun(fun(num,real),bool)) S:fun(fun(num,real),bool))))))))
      #|packing =  |- (#forall:fun(fun(fun(fun(num,real),bool),bool),bool) (\S:fun(fun(num,real),bool). ((#=:fun(bool,fun(bool,bool)) (#euclid_packing:fun(fun(fun(num,real),bool),bool) S:fun(fun(num,real),bool))) (#forall:fun(fun(fun(num,real),bool),bool) (\x:fun(num,real). (#forall:fun(fun(fun(num,real),bool),bool) (\y:fun(num,real). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (S:fun(fun(num,real),bool) x:fun(num,real))) ((#/\:fun(bool,fun(bool,bool)) (S:fun(fun(num,real),bool) y:fun(num,real))) ((#real_lt:fun(real,fun(real,bool)) ((#euclid_d_euclid:fun(fun(num,real),fun(fun(num,real),real)) x:fun(num,real)) y:fun(num,real))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))) ((#=:fun(fun(num,real),fun(fun(num,real),bool)) x:fun(num,real)) y:fun(num,real))))))))))
      #|saturated_packing =  |- (#forall:fun(fun(fun(fun(num,real),bool),bool),bool) (\S:fun(fun(num,real),bool). ((#=:fun(bool,fun(bool,bool)) (#euclid_saturated_packing:fun(fun(fun(num,real),bool),bool) S:fun(fun(num,real),bool))) ((#/\:fun(bool,fun(bool,bool)) (#euclid_packing:fun(fun(fun(num,real),bool),bool) S:fun(fun(num,real),bool))) (#forall:fun(fun(fun(num,real),bool),bool) (\z:fun(num,real). ((#==>:fun(bool,fun(bool,bool)) ((#euclid_affine_hull:fun(fun(fun(num,real),bool),fun(fun(num,real),bool)) S:fun(fun(num,real),bool)) z:fun(num,real))) (#?:fun(fun(fun(num,real),bool),bool) (\x:fun(num,real). ((#/\:fun(bool,fun(bool,bool)) (S:fun(fun(num,real),bool) x:fun(num,real))) ((#real_lt:fun(real,fun(real,bool)) ((#euclid_d_euclid:fun(fun(num,real),fun(fun(num,real),real)) x:fun(num,real)) z:fun(num,real))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))))))))
      #|cross_product3 =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\v2:fun(num,real). (#forall:fun(fun(fun(num,real),bool),bool) (\v1:fun(num,real). ((#=:fun(fun(num,real),fun(fun(num,real),bool)) ((#euclid_cross_product3:fun(fun(num,real),fun(fun(num,real),fun(num,real))) v1:fun(num,real)) v2:fun(num,real))) ((((#LET:fun(fun(real,fun(real,fun(real,fun(num,real)))),fun(real,fun(real,fun(real,fun(num,real))))) (\x1:real. (\x2:real. (\x3:real. (#LET_END:fun(fun(num,real),fun(num,real)) ((((#LET:fun(fun(real,fun(real,fun(real,fun(num,real)))),fun(real,fun(real,fun(real,fun(num,real))))) (\y1:real. (\y2:real. (\y3:real. (#LET_END:fun(fun(num,real),fun(num,real)) (\k:num. (((#COND:fun(bool,fun(real,fun(real,real))) ((#=:fun(num,fun(num,bool)) k:num) (#NUMERAL:fun(num,num) #_0:num))) ((#real_sub:fun(real,fun(real,real)) ((#real_mul:fun(real,fun(real,real)) x2:real) y3:real)) ((#real_mul:fun(real,fun(real,real)) x3:real) y2:real))) (((#COND:fun(bool,fun(real,fun(real,real))) ((#=:fun(num,fun(num,bool)) k:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) ((#real_sub:fun(real,fun(real,real)) ((#real_mul:fun(real,fun(real,real)) x3:real) y1:real)) ((#real_mul:fun(real,fun(real,real)) x1:real) y3:real))) (((#COND:fun(bool,fun(real,fun(real,real))) ((#=:fun(num,fun(num,bool)) k:num) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#real_sub:fun(real,fun(real,real)) ((#real_mul:fun(real,fun(real,real)) x1:real) y2:real)) ((#real_mul:fun(real,fun(real,real)) x2:real) y1:real))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))))))))) (v2:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) (v2:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (v2:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))) (v1:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) (v1:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (v1:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))
      #|triple_product =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\v1:fun(num,real). (#forall:fun(fun(fun(num,real),bool),bool) (\v2:fun(num,real). (#forall:fun(fun(fun(num,real),bool),bool) (\v3:fun(num,real). ((#=:fun(real,fun(real,bool)) (((#euclid_triple_product:fun(fun(num,real),fun(fun(num,real),fun(fun(num,real),real))) v1:fun(num,real)) v2:fun(num,real)) v3:fun(num,real))) ((#euclid_dot:fun(fun(num,real),fun(fun(num,real),real)) v1:fun(num,real)) ((#euclid_cross_product3:fun(fun(num,real),fun(fun(num,real),fun(num,real))) v2:fun(num,real)) v3:fun(num,real))))))))))
      #|mk_triangle =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\v2:fun(num,real). (#forall:fun(fun(fun(num,real),bool),bool) (\v3:fun(num,real). (#forall:fun(fun(fun(num,real),bool),bool) (\v1:fun(num,real). ((#=:fun(fun(fun(num,real),bool),fun(fun(fun(num,real),bool),bool)) (((#euclid_mk_triangle:fun(fun(num,real),fun(fun(num,real),fun(fun(num,real),fun(fun(num,real),bool)))) v1:fun(num,real)) v2:fun(num,real)) v3:fun(num,real))) ((#UNION:fun(fun(fun(num,real),bool),fun(fun(fun(num,real),bool),fun(fun(num,real),bool))) ((#euclid_mk_segment:fun(fun(num,real),fun(fun(num,real),fun(fun(num,real),bool))) v1:fun(num,real)) v2:fun(num,real))) ((#UNION:fun(fun(fun(num,real),bool),fun(fun(fun(num,real),bool),fun(fun(num,real),bool))) ((#euclid_mk_segment:fun(fun(num,real),fun(fun(num,real),fun(fun(num,real),bool))) v2:fun(num,real)) v3:fun(num,real))) ((#euclid_mk_segment:fun(fun(num,real),fun(fun(num,real),fun(fun(num,real),bool))) v3:fun(num,real)) v1:fun(num,real)))))))))))
      #|mk_interior_triangle =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\v3:fun(num,real). (#forall:fun(fun(fun(num,real),bool),bool) (\v1:fun(num,real). (#forall:fun(fun(fun(num,real),bool),bool) (\v2:fun(num,real). ((#=:fun(fun(fun(num,real),bool),fun(fun(fun(num,real),bool),bool)) (((#euclid_mk_interior_triangle:fun(fun(num,real),fun(fun(num,real),fun(fun(num,real),fun(fun(num,real),bool)))) v1:fun(num,real)) v2:fun(num,real)) v3:fun(num,real))) ((#INTER:fun(fun(fun(num,real),bool),fun(fun(fun(num,real),bool),fun(fun(num,real),bool))) ((#euclid_mk_open_half_set:fun(fun(fun(num,real),bool),fun(fun(fun(num,real),bool),fun(fun(num,real),bool))) ((#euclid_mk_line:fun(fun(num,real),fun(fun(num,real),fun(fun(num,real),bool))) v1:fun(num,real)) v2:fun(num,real))) ((#INSERT:fun(fun(num,real),fun(fun(fun(num,real),bool),fun(fun(num,real),bool))) v3:fun(num,real)) #EMPTY:fun(fun(num,real),bool)))) ((#INTER:fun(fun(fun(num,real),bool),fun(fun(fun(num,real),bool),fun(fun(num,real),bool))) ((#euclid_mk_open_half_set:fun(fun(fun(num,real),bool),fun(fun(fun(num,real),bool),fun(fun(num,real),bool))) ((#euclid_mk_line:fun(fun(num,real),fun(fun(num,real),fun(fun(num,real),bool))) v2:fun(num,real)) v3:fun(num,real))) ((#INSERT:fun(fun(num,real),fun(fun(fun(num,real),bool),fun(fun(num,real),bool))) v1:fun(num,real)) #EMPTY:fun(fun(num,real),bool)))) ((#euclid_mk_open_half_set:fun(fun(fun(num,real),bool),fun(fun(fun(num,real),bool),fun(fun(num,real),bool))) ((#euclid_mk_line:fun(fun(num,real),fun(fun(num,real),fun(fun(num,real),bool))) v3:fun(num,real)) v1:fun(num,real))) ((#INSERT:fun(fun(num,real),fun(fun(fun(num,real),bool),fun(fun(num,real),bool))) v2:fun(num,real)) #EMPTY:fun(fun(num,real),bool))))))))))))
      #|mk_triangular_region =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\v1:fun(num,real). (#forall:fun(fun(fun(num,real),bool),bool) (\v2:fun(num,real). (#forall:fun(fun(fun(num,real),bool),bool) (\v3:fun(num,real). ((#=:fun(fun(fun(num,real),bool),fun(fun(fun(num,real),bool),bool)) (((#euclid_mk_triangular_region:fun(fun(num,real),fun(fun(num,real),fun(fun(num,real),fun(fun(num,real),bool)))) v1:fun(num,real)) v2:fun(num,real)) v3:fun(num,real))) ((#UNION:fun(fun(fun(num,real),bool),fun(fun(fun(num,real),bool),fun(fun(num,real),bool))) (((#euclid_mk_triangle:fun(fun(num,real),fun(fun(num,real),fun(fun(num,real),fun(fun(num,real),bool)))) v1:fun(num,real)) v2:fun(num,real)) v3:fun(num,real))) (((#euclid_mk_interior_triangle:fun(fun(num,real),fun(fun(num,real),fun(fun(num,real),fun(fun(num,real),bool)))) v1:fun(num,real)) v2:fun(num,real)) v3:fun(num,real))))))))))
      #|metric_space =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\X:fun('A,bool). (#forall:fun(fun(fun('A,fun('A,real)),bool),bool) (\d:fun('A,fun('A,real)). ((#=:fun(bool,fun(bool,bool)) (#euclid_metric_space:fun(prod(fun('A,bool),fun('A,fun('A,real))),bool) ((#,:fun(fun('A,bool),fun(fun('A,fun('A,real)),prod(fun('A,bool),fun('A,fun('A,real))))) X:fun('A,bool)) d:fun('A,fun('A,real))))) (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('A,bool),bool) (\y:'A. (#forall:fun(fun('A,bool),bool) (\z:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (X:fun('A,bool) x:'A)) ((#/\:fun(bool,fun(bool,bool)) (X:fun('A,bool) y:'A)) (X:fun('A,bool) z:'A)))) ((#/\:fun(bool,fun(bool,bool)) ((#real_le:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) ((d:fun('A,fun('A,real)) x:'A) y:'A))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(bool,fun(bool,bool)) ((#=:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) ((d:fun('A,fun('A,real)) x:'A) y:'A))) ((#=:fun('A,fun('A,bool)) x:'A) y:'A))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(real,fun(real,bool)) ((d:fun('A,fun('A,real)) x:'A) y:'A)) ((d:fun('A,fun('A,real)) y:'A) x:'A))) ((#real_le:fun(real,fun(real,bool)) ((d:fun('A,fun('A,real)) x:'A) z:'A)) ((#real_add:fun(real,fun(real,real)) ((d:fun('A,fun('A,real)) x:'A) y:'A)) ((d:fun('A,fun('A,real)) y:'A) z:'A))))))))))))))))))
      #|set_translate =  |- (#forall:fun(fun(fun(fun(num,real),bool),bool),bool) (\X:fun(fun(num,real),bool). (#forall:fun(fun(fun(num,real),bool),bool) (\v:fun(num,real). ((#=:fun(fun(fun(num,real),bool),fun(fun(fun(num,real),bool),bool)) ((#euclid_set_translate:fun(fun(num,real),fun(fun(fun(num,real),bool),fun(fun(num,real),bool))) v:fun(num,real)) X:fun(fun(num,real),bool))) (#GSPEC:fun(fun(fun(num,real),bool),fun(fun(num,real),bool)) (\GEN%PVAR%19:fun(num,real). (#?:fun(fun(fun(num,real),bool),bool) (\z:fun(num,real). (((#SETSPEC:fun(fun(num,real),fun(bool,fun(fun(num,real),bool))) GEN%PVAR%19:fun(num,real)) (#?:fun(fun(fun(num,real),bool),bool) (\x:fun(num,real). ((#/\:fun(bool,fun(bool,bool)) (X:fun(fun(num,real),bool) x:fun(num,real))) ((#=:fun(fun(num,real),fun(fun(num,real),bool)) z:fun(num,real)) ((#euclid_euclid_plus:fun(fun(num,real),fun(fun(num,real),fun(num,real))) v:fun(num,real)) x:fun(num,real))))))) z:fun(num,real)))))))))))
      #|set_scale =  |- (#forall:fun(fun(fun(fun(num,real),bool),bool),bool) (\X:fun(fun(num,real),bool). (#forall:fun(fun(real,bool),bool) (\r:real. ((#=:fun(fun(fun(num,real),bool),fun(fun(fun(num,real),bool),bool)) ((#euclid_set_scale:fun(real,fun(fun(fun(num,real),bool),fun(fun(num,real),bool))) r:real) X:fun(fun(num,real),bool))) (#GSPEC:fun(fun(fun(num,real),bool),fun(fun(num,real),bool)) (\GEN%PVAR%20:fun(num,real). (#?:fun(fun(fun(num,real),bool),bool) (\z:fun(num,real). (((#SETSPEC:fun(fun(num,real),fun(bool,fun(fun(num,real),bool))) GEN%PVAR%20:fun(num,real)) (#?:fun(fun(fun(num,real),bool),bool) (\x:fun(num,real). ((#/\:fun(bool,fun(bool,bool)) (X:fun(fun(num,real),bool) x:fun(num,real))) ((#=:fun(fun(num,real),fun(fun(num,real),bool)) z:fun(num,real)) ((#euclid_euclid_scale:fun(real,fun(fun(num,real),fun(num,real))) r:real) x:fun(num,real))))))) z:fun(num,real)))))))))))
      #|mk_rectangle =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\a:fun(num,real). (#forall:fun(fun(fun(num,real),bool),bool) (\b:fun(num,real). ((#=:fun(fun(fun(num,real),bool),fun(fun(fun(num,real),bool),bool)) ((#euclid_mk_rectangle:fun(fun(num,real),fun(fun(num,real),fun(fun(num,real),bool))) a:fun(num,real)) b:fun(num,real))) (#GSPEC:fun(fun(fun(num,real),bool),fun(fun(num,real),bool)) (\GEN%PVAR%21:fun(num,real). (#?:fun(fun(fun(num,real),bool),bool) (\z:fun(num,real). (((#SETSPEC:fun(fun(num,real),fun(bool,fun(fun(num,real),bool))) GEN%PVAR%21:fun(num,real)) (#forall:fun(fun(num,bool),bool) (\i:num. ((#/\:fun(bool,fun(bool,bool)) ((#real_le:fun(real,fun(real,bool)) (a:fun(num,real) i:num)) (z:fun(num,real) i:num))) ((#real_lt:fun(real,fun(real,bool)) (z:fun(num,real) i:num)) (b:fun(num,real) i:num)))))) z:fun(num,real)))))))))))
      #|one_vec =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(fun(num,real),fun(fun(num,real),bool)) (#euclid_one_vec:fun(num,fun(num,real)) n:num)) (\i:num. (((#COND:fun(bool,fun(real,fun(real,real))) ((#<:fun(num,fun(num,bool)) i:num) n:num)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))))))
      #|mk_cube =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(fun(num,int),bool),bool) (\v:fun(num,int). (#forall:fun(fun(num,bool),bool) (\k:num. ((#=:fun(fun(fun(num,real),bool),fun(fun(fun(num,real),bool),bool)) (((#euclid_mk_cube:fun(num,fun(num,fun(fun(num,int),fun(fun(num,real),bool)))) n:num) k:num) v:fun(num,int))) ((#LET:fun(fun(real,fun(fun(num,real),bool)),fun(real,fun(fun(num,real),bool))) (\r:real. (#LET_END:fun(fun(fun(num,real),bool),fun(fun(num,real),bool)) ((#LET:fun(fun(fun(num,real),fun(fun(num,real),bool)),fun(fun(num,real),fun(fun(num,real),bool))) (\vv:fun(num,real). (#LET_END:fun(fun(fun(num,real),bool),fun(fun(num,real),bool)) ((#euclid_mk_rectangle:fun(fun(num,real),fun(fun(num,real),fun(fun(num,real),bool))) ((#euclid_euclid_scale:fun(real,fun(fun(num,real),fun(num,real))) r:real) vv:fun(num,real))) ((#euclid_euclid_scale:fun(real,fun(fun(num,real),fun(num,real))) r:real) ((#euclid_euclid_plus:fun(fun(num,real),fun(fun(num,real),fun(num,real))) vv:fun(num,real)) (#euclid_one_vec:fun(num,fun(num,real)) n:num))))))) (\i:num. (#real_of_int:fun(int,real) (v:fun(num,int) i:num))))))) (#twopow:fun(int,real) (#int_neg:fun(int,int) (#int_of_num:fun(num,int) k:num)))))))))))
      #|inner_cube =  |- (#forall:fun(fun(num,bool),bool) (\k:num. (#forall:fun(fun(fun(fun(num,real),bool),bool),bool) (\A:fun(fun(num,real),bool). (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(fun(fun(num,int),bool),fun(fun(fun(num,int),bool),bool)) (((#euclid_inner_cube:fun(num,fun(num,fun(fun(fun(num,real),bool),fun(fun(num,int),bool)))) n:num) k:num) A:fun(fun(num,real),bool))) (#GSPEC:fun(fun(fun(num,int),bool),fun(fun(num,int),bool)) (\GEN%PVAR%22:fun(num,int). (#?:fun(fun(fun(num,int),bool),bool) (\v:fun(num,int). (((#SETSPEC:fun(fun(num,int),fun(bool,fun(fun(num,int),bool))) GEN%PVAR%22:fun(num,int)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun(fun(num,real),bool),fun(fun(fun(num,real),bool),bool)) (((#euclid_mk_cube:fun(num,fun(num,fun(fun(num,int),fun(fun(num,real),bool)))) n:num) k:num) v:fun(num,int))) A:fun(fun(num,real),bool))) (#forall:fun(fun(num,bool),bool) (\i:num. ((#==>:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) n:num) i:num)) ((#=:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) (v:fun(num,int) i:num))))))) v:fun(num,int)))))))))))))
      #|outer_cube =  |- (#forall:fun(fun(num,bool),bool) (\k:num. (#forall:fun(fun(fun(fun(num,real),bool),bool),bool) (\A:fun(fun(num,real),bool). (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(fun(fun(num,int),bool),fun(fun(fun(num,int),bool),bool)) (((#euclid_outer_cube:fun(num,fun(num,fun(fun(fun(num,real),bool),fun(fun(num,int),bool)))) n:num) k:num) A:fun(fun(num,real),bool))) (#GSPEC:fun(fun(fun(num,int),bool),fun(fun(num,int),bool)) (\GEN%PVAR%23:fun(num,int). (#?:fun(fun(fun(num,int),bool),bool) (\v:fun(num,int). (((#SETSPEC:fun(fun(num,int),fun(bool,fun(fun(num,int),bool))) GEN%PVAR%23:fun(num,int)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(fun(fun(num,real),bool),fun(fun(fun(num,real),bool),bool)) ((#INTER:fun(fun(fun(num,real),bool),fun(fun(fun(num,real),bool),fun(fun(num,real),bool))) (((#euclid_mk_cube:fun(num,fun(num,fun(fun(num,int),fun(fun(num,real),bool)))) n:num) k:num) v:fun(num,int))) A:fun(fun(num,real),bool))) #EMPTY:fun(fun(num,real),bool)))) (#forall:fun(fun(num,bool),bool) (\i:num. ((#==>:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) n:num) i:num)) ((#=:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) (v:fun(num,int) i:num))))))) v:fun(num,int)))))))))))))
      #|inner_vol =  |- (#forall:fun(fun(fun(fun(num,real),bool),bool),bool) (\A:fun(fun(num,real),bool). (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(num,bool),bool) (\k:num. ((#=:fun(real,fun(real,bool)) (((#euclid_inner_vol:fun(num,fun(num,fun(fun(fun(num,real),bool),real))) n:num) k:num) A:fun(fun(num,real),bool))) ((#real_mul:fun(real,fun(real,real)) (#real_of_num:fun(num,real) (#CARD:fun(fun(fun(num,int),bool),num) (((#euclid_inner_cube:fun(num,fun(num,fun(fun(fun(num,real),bool),fun(fun(num,int),bool)))) n:num) k:num) A:fun(fun(num,real),bool))))) (#twopow:fun(int,real) (#int_neg:fun(int,int) (#int_of_num:fun(num,int) ((#*:fun(num,fun(num,num)) n:num) k:num))))))))))))
      #|outer_vol =  |- (#forall:fun(fun(fun(fun(num,real),bool),bool),bool) (\A:fun(fun(num,real),bool). (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(num,bool),bool) (\k:num. ((#=:fun(real,fun(real,bool)) (((#euclid_outer_vol:fun(num,fun(num,fun(fun(fun(num,real),bool),real))) n:num) k:num) A:fun(fun(num,real),bool))) ((#real_mul:fun(real,fun(real,real)) (#real_of_num:fun(num,real) (#CARD:fun(fun(fun(num,int),bool),num) (((#euclid_outer_cube:fun(num,fun(num,fun(fun(fun(num,real),bool),fun(fun(num,int),bool)))) n:num) k:num) A:fun(fun(num,real),bool))))) (#twopow:fun(int,real) (#int_neg:fun(int,int) (#int_of_num:fun(num,int) ((#*:fun(num,fun(num,num)) n:num) k:num))))))))))))
      #|euclid_bounded =  |- (#forall:fun(fun(fun(fun(num,real),bool),bool),bool) (\A:fun(fun(num,real),bool). ((#=:fun(bool,fun(bool,bool)) (#euclid_euclid_bounded:fun(fun(fun(num,real),bool),bool) A:fun(fun(num,real),bool))) (#?:fun(fun(real,bool),bool) (\R:real. (#forall:fun(fun(fun(num,real),bool),bool) (\x:fun(num,real). (#forall:fun(fun(num,bool),bool) (\i:num. ((#==>:fun(bool,fun(bool,bool)) (A:fun(fun(num,real),bool) x:fun(num,real))) ((#real_lt:fun(real,fun(real,bool)) (x:fun(num,real) i:num)) R:real)))))))))))
      #|vol =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(fun(fun(num,real),bool),bool),bool) (\A:fun(fun(num,real),bool). ((#=:fun(real,fun(real,bool)) ((#euclid_vol:fun(num,fun(fun(fun(num,real),bool),real)) n:num) A:fun(fun(num,real),bool))) (#lim:fun(fun(num,real),real) (\k:num. (((#euclid_outer_vol:fun(num,fun(num,fun(fun(fun(num,real),bool),real))) n:num) k:num) A:fun(fun(num,real),bool)))))))))
      #|SER_APPROX1 =  |- (#forall:fun(fun(real,bool),bool) (\s:real. (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). (#forall:fun(fun(fun(num,real),bool),bool) (\g:fun(num,real). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#sums:fun(fun(num,real),fun(real,bool)) f:fun(num,real)) s:real)) (#summable:fun(fun(num,real),bool) g:fun(num,real)))) (#forall:fun(fun(num,bool),bool) (\k:num. ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#real_le:fun(real,fun(real,bool)) (#real_abs:fun(real,real) (f:fun(num,real) ((#+:fun(num,fun(num,num)) n:num) k:num)))) (g:fun(num,real) ((#+:fun(num,fun(num,num)) n:num) k:num)))))) ((#real_le:fun(real,fun(real,bool)) ((#real_sub:fun(real,fun(real,real)) s:real) ((#psum:fun(prod(num,num),fun(fun(num,real),real)) ((#,:fun(num,fun(num,prod(num,num))) (#NUMERAL:fun(num,num) #_0:num)) k:num)) f:fun(num,real)))) (#suminf:fun(fun(num,real),real) (\n:num. (g:fun(num,real) ((#+:fun(num,fun(num,num)) n:num) k:num)))))))))))))))
      #|SER_APPROX =  |- (#forall:fun(fun(real,bool),bool) (\s:real. (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). (#forall:fun(fun(fun(num,real),bool),bool) (\g:fun(num,real). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#sums:fun(fun(num,real),fun(real,bool)) f:fun(num,real)) s:real)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#real_le:fun(real,fun(real,bool)) (#real_abs:fun(real,real) (f:fun(num,real) n:num))) (g:fun(num,real) n:num))))) (#summable:fun(fun(num,real),bool) g:fun(num,real))))) (#forall:fun(fun(num,bool),bool) (\k:num. ((#real_le:fun(real,fun(real,bool)) (#real_abs:fun(real,real) ((#real_sub:fun(real,fun(real,real)) s:real) ((#psum:fun(prod(num,num),fun(fun(num,real),real)) ((#,:fun(num,fun(num,prod(num,num))) (#NUMERAL:fun(num,num) #_0:num)) k:num)) f:fun(num,real))))) (#suminf:fun(fun(num,real),real) (\n:num. (g:fun(num,real) ((#+:fun(num,fun(num,num)) n:num) k:num))))))))))))))
      #|PI_EST =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) n:num)) ((#real_le:fun(real,fun(real,bool)) (#real_abs:fun(real,real) ((#real_sub:fun(real,fun(real,real)) ((#real_sub:fun(real,fun(real,real)) ((#real_sub:fun(real,fun(real,real)) ((#real_div:fun(real,fun(real,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) (#real_of_num:fun(num,real) ((#+:fun(num,fun(num,num)) ((#*:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) n:num)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#real_div:fun(real,fun(real,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) (#real_of_num:fun(num,real) ((#+:fun(num,fun(num,num)) ((#*:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) n:num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))) ((#real_div:fun(real,fun(real,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#real_of_num:fun(num,real) ((#+:fun(num,fun(num,num)) ((#*:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) n:num)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))) ((#real_div:fun(real,fun(real,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#real_of_num:fun(num,real) ((#+:fun(num,fun(num,num)) ((#*:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) n:num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))) ((#real_div:fun(real,fun(real,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))))))))))
      #|pi_fun =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(real,fun(real,bool)) (#trig_pi_fun:fun(num,real) n:num)) ((#real_mul:fun(real,fun(real,real)) (#real_inv:fun(real,real) ((#real_pow:fun(real,fun(num,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))) n:num))) ((#real_sub:fun(real,fun(real,real)) ((#real_sub:fun(real,fun(real,real)) ((#real_sub:fun(real,fun(real,real)) ((#real_div:fun(real,fun(real,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) (#real_of_num:fun(num,real) ((#+:fun(num,fun(num,num)) ((#*:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) n:num)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#real_div:fun(real,fun(real,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) (#real_of_num:fun(num,real) ((#+:fun(num,fun(num,num)) ((#*:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) n:num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))) ((#real_div:fun(real,fun(real,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#real_of_num:fun(num,real) ((#+:fun(num,fun(num,num)) ((#*:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) n:num)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))) ((#real_div:fun(real,fun(real,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#real_of_num:fun(num,real) ((#+:fun(num,fun(num,num)) ((#*:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) n:num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))))
      #|pi_bound_fun =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(real,fun(real,bool)) (#trig_pi_bound_fun:fun(num,real) n:num)) (((#COND:fun(bool,fun(real,fun(real,real))) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) #_0:num))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#real_mul:fun(real,fun(real,real)) ((#real_div:fun(real,fun(real,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))) (#real_inv:fun(real,real) ((#real_pow:fun(real,fun(num,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))) n:num)))))))
      #|PI_EST2 =  |- (#forall:fun(fun(num,bool),bool) (\k:num. ((#real_le:fun(real,fun(real,bool)) (#real_abs:fun(real,real) (#trig_pi_fun:fun(num,real) k:num))) (#trig_pi_bound_fun:fun(num,real) k:num))))
      #|GP16 =  |- (#forall:fun(fun(num,bool),bool) (\k:num. ((#sums:fun(fun(num,real),fun(real,bool)) (\n:num. ((#real_mul:fun(real,fun(real,real)) (#real_inv:fun(real,real) ((#real_pow:fun(real,fun(num,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))) k:num))) (#real_inv:fun(real,real) ((#real_pow:fun(real,fun(num,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))) n:num))))) ((#real_mul:fun(real,fun(real,real)) (#real_inv:fun(real,real) ((#real_pow:fun(real,fun(num,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))) k:num))) ((#real_div:fun(real,fun(real,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))))
      #|GP16a =  |- (#forall:fun(fun(num,bool),bool) (\k:num. ((#==>:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) #_0:num)) k:num)) ((#sums:fun(fun(num,real),fun(real,bool)) (\n:num. (#trig_pi_bound_fun:fun(num,real) ((#+:fun(num,fun(num,num)) n:num) k:num)))) (#real_inv:fun(real,real) ((#real_pow:fun(real,fun(num,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))) k:num))))))
      #|PI_SER =  |- (#forall:fun(fun(num,bool),bool) (\k:num. ((#==>:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) #_0:num)) k:num)) ((#real_le:fun(real,fun(real,bool)) (#real_abs:fun(real,real) ((#real_sub:fun(real,fun(real,real)) #pi:real) ((#psum:fun(prod(num,num),fun(fun(num,real),real)) ((#,:fun(num,fun(num,prod(num,num))) (#NUMERAL:fun(num,num) #_0:num)) k:num)) #trig_pi_fun:fun(num,real))))) (#real_inv:fun(real,real) ((#real_pow:fun(real,fun(num,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))) k:num))))))
      #|inv_twopow =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(real,fun(real,bool)) (#real_inv:fun(real,real) ((#real_pow:fun(real,fun(num,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))) n:num))) (#twopow:fun(int,real) (#int_neg:fun(int,int) (#int_of_num:fun(num,int) ((#*:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) n:num)))))))
      #|types = metric/1 topology/1 tybit1/1 tybit0/1 finite_prod/2 finite_diff/2 finite_sum/2 cart/2 finite_image/1 int/0 real/0 hreal/0 nadd/0 char/0 list/1 option/1 sum/2 recspace/1 num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = trig_pi_bound_fun trig_pi_fun euclid_vol euclid_euclid_bounded euclid_outer_vol euclid_inner_vol euclid_outer_cube euclid_inner_cube euclid_mk_cube euclid_one_vec euclid_mk_rectangle euclid_set_scale euclid_set_translate euclid_metric_space euclid_mk_triangular_region euclid_mk_interior_triangle euclid_mk_triangle euclid_triple_product euclid_cross_product3 euclid_saturated_packing euclid_packing euclid_mk_convex_cone euclid_mk_signed_angle euclid_mk_angle euclid_mk_half_set euclid_mk_open_half_set euclid_space euclid_plane euclid_line euclid_coplanar euclid_collinear euclid_affine_dim euclid_affine euclid_mk_line euclid_affine_hull euclid_convex_hull euclid_convex euclid_mk_open_segment euclid_mk_segment sum_vector euclid_d_euclid euclid_norm euclid_dot euclid_coord euclid_euclid0 euclid_euclid_minus euclid_euclidean euclid_euclid euclid_euclid_plus euclid_euclid_neg euclid_euclid_scale part7 part6 part5 part4 part3 part2 part1 part0 drop3 drop2 drop1 drop0 INV compose FUN SUPP partition equivalence_relation transitive symmetric reflexive func supp preimage prod deriv2 deriv min_real max_real min_num dirac_delta mark_term TAGB ssqrt interval float twopow nabs GCD DIVIDE integral integrable defint rsum fine gauge tdiv dsize division atn acs asn tan pi root ln cos sin exp diffs differentiable contl diffl tends_real_real suminf summable sums mono subseq lim cauchy convergent tends_num_real tendsto bounded tends dorder mr1 ball mtop mdist metric ismet limpt closed neigh open topology istopology re_compl re_subset re_universe re_null re_intersect re_union re_Union psum superadmissible tailadmissible admissible CASEWISE PCROSS vector mktybit1 _100531 _dest_tybit1 _mk_tybit1 mktybit0 _100512 _dest_tybit0 _mk_tybit0 dest_finite_prod mk_finite_prod dest_finite_diff mk_finite_diff sndcart fstcart pastecart dest_finite_sum mk_finite_sum lambda $ dest_cart mk_cart dest_finite_image finite_index dimindex polynomial_function sum nsum isum product iproduct nproduct iterato iterate support monoidal neutral .. has_sup has_inf inf sup COUNTABLE >_c >=_c =_c <_c <=_c ARBITRARY INTERSECTION_OF UNION_OF pairwise list_of_set set_of_list disjoint_union product_map cartesian_product RESTRICTION EXTENSIONAL ARB CROSS HAS_SIZE CARD ITSET FINREC REST CHOICE BIJ SURJ INJ IMAGE INFINITE FINITE SING DISJOINT PSUBSET SUBSET DELETE DIFF INTERS INTER UNIONS UNION UNIV INSERT EMPTY SETSPEC GSPEC IN real_zpow prime num_lcm num_gcd num_coprime num_mod num_divides num_of_int int_lcm int_gcd int_coprime int_mod int_divides real_mod == rem div int_pow int_min int_max int_sgn int_abs int_mul int_sub int_add int_neg int_of_num int_gt int_ge int_lt int_le real_of_int int_of_real integer DECIMAL sqrt real_sgn real_min real_max real_div real_pow real_abs real_gt real_ge real_lt real_sub real_inv real_le real_mul real_add real_neg real_of_num dest_real mk_real treal_eq treal_inv treal_le treal_mul treal_add treal_neg treal_of_num hreal_inv hreal_le hreal_mul hreal_add hreal_of_num dest_hreal mk_hreal nadd_inv nadd_rinv nadd_mul nadd_add nadd_le nadd_of_num nadd_eq dest_nadd mk_nadd is_nadd dist ASCII _22943 _dest_char _mk_char list_of_seq PAIRWISE ALLPAIRS ZIP ITLIST2 ASSOC FILTER EL MAP2 ALL2 MEM ITLIST EX ALL NULL REPLICATE BUTLAST LAST MAP LENGTH REVERSE APPEND TL HD ISO CONS NIL _dest_list _mk_list SOME NONE _dest_option _mk_option OUTR OUTL INR INL _dest_sum _mk_sum FNIL FCONS CONSTR BOTTOM _dest_rec _mk_rec ZRECSPACE ZBOT ZCONSTR INJP INJF INJA INJN NUMRIGHT NUMLEFT NUMSUM NUMSND NUMFST NUMPAIR MEASURE WF minimal MOD DIV FACT - ODD EVEN MIN MAX > >= < <= EXP * + PRE BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 407
      #|Warning: inventing type variables
      #|counter_tyvar = zz_counter:'?4
      #|counter_genvar = _144446:bool
      #|
    ),
  )
}

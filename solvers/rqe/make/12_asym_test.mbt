// Rqe/asym.ml in its directory's load order: the test block of
// rqe/asym/asym_ref_test.mbt (tools/ocaml_ref/chain_test.py), with the same golden
// (tools/ocaml_ref/Rqe_asym_ref.expected).

///|
test "Rqe/asym matches Rqe/asym.ml" {
  @testkit.release_output()
  @asym.load()
  let log = @testkit.Log::new()
  log.capture_reports()
  for
    th in [
      "simp", "theorems", "ind_defs", "class", "trivia", "canon", "meson", "firstorder",
      "metis", "thecops", "quot", "impconv", "pair", "compute", "nums", "recursion",
      "arith", "wf", "calc_num", "normalizer", "grobner", "ind_types", "lists", "realax",
      "calc_int", "realarith", "real", "calc_rat", "int", "sets", "iterate", "cart",
      "define", "Library/analysis", "Library/poly", "Rqe/rqe_lib", "Rqe/rqe_tactics_ext",
      "Rqe/util", "Rqe/rewrites", "Rqe/basic", "Rqe/rqe_num", "Rqe/rqe_real", "Rqe/list_rewrites",
      "Rqe/rqe_list", "Rqe/timers", "Rqe/num_calc_simp", "Rqe/asym",
    ] {
    log.show_theory_output(th)
  }
  log.show_theory_trace("Rqe/asym")
  log.capture_stdout()
  // BEGIN generated theorem list
  log.attempt("LIM_INV_1N", () => sthm(@asym.thm("LIM_INV_1N")))
  log.attempt("LIM_INV_CONST", () => sthm(@asym.thm("LIM_INV_CONST")))
  log.attempt("LIM_INV_1NP", () => sthm(@asym.thm("LIM_INV_1NP")))
  log.attempt("LIM_INV_CON", () => sthm(@asym.thm("LIM_INV_CON")))
  log.attempt("LIM_NN", () => sthm(@asym.thm("LIM_NN")))
  log.attempt("LIM_NNC", () => sthm(@asym.thm("LIM_NNC")))
  log.attempt("LIM_MONO", () => sthm(@asym.thm("LIM_MONO")))
  log.attempt("LIM_POLY_LT", () => sthm(@asym.thm("LIM_POLY_LT")))
  log.attempt("LIM_POLY", () => sthm(@asym.thm("LIM_POLY")))
  log.attempt("mono_inc", () => sthm(@asym.thm("mono_inc")))
  log.attempt("mono_dec", () => sthm(@asym.thm("mono_dec")))
  log.attempt("mono_inc_dec", () => sthm(@asym.thm("mono_inc_dec")))
  log.attempt("mono_inc_pow", () => sthm(@asym.thm("mono_inc_pow")))
  log.attempt("mono_inc_pow_const", () => sthm(@asym.thm("mono_inc_pow_const")))
  log.attempt("mono_unbounded_above", () => sthm(@asym.thm("mono_unbounded_above")))
  log.attempt("mono_unbounded_below", () => sthm(@asym.thm("mono_unbounded_below")))
  log.attempt("mono_unbounded_above_pos", () => {
    sthm(@asym.thm("mono_unbounded_above_pos"))
  })
  log.attempt("mono_unbounded_below_neg", () => {
    sthm(@asym.thm("mono_unbounded_below_neg"))
  })
  log.attempt("mua_quotient_limit", () => sthm(@asym.thm("mua_quotient_limit")))
  log.attempt("mua_neg", () => sthm(@asym.thm("mua_neg")))
  log.attempt("mua_neg2", () => sthm(@asym.thm("mua_neg2")))
  log.attempt("mua_quotient_limit_neg", () => {
    sthm(@asym.thm("mua_quotient_limit_neg"))
  })
  log.attempt("normal", () => sthm(@asym.thm("normal")))
  log.attempt("nonconstant", () => sthm(@asym.thm("nonconstant")))
  log.attempt("NORMALIZE_SING", () => sthm(@asym.thm("NORMALIZE_SING")))
  log.attempt("NORMALIZE_PAIR", () => sthm(@asym.thm("NORMALIZE_PAIR")))
  log.attempt("POLY_NORMALIZE", () => sthm(@asym.thm("POLY_NORMALIZE")))
  log.attempt("NORMAL_CONS", () => sthm(@asym.thm("NORMAL_CONS")))
  log.attempt("NORMAL_TAIL", () => sthm(@asym.thm("NORMAL_TAIL")))
  log.attempt("NORMAL_LAST_NONZERO", () => sthm(@asym.thm("NORMAL_LAST_NONZERO")))
  log.attempt("NORMAL_LENGTH", () => sthm(@asym.thm("NORMAL_LENGTH")))
  log.attempt("NORMAL_LAST_LENGTH", () => sthm(@asym.thm("NORMAL_LAST_LENGTH")))
  log.attempt("NORMAL_ID", () => sthm(@asym.thm("NORMAL_ID")))
  log.attempt("LIM_POLY2", () => sthm(@asym.thm("LIM_POLY2")))
  log.attempt("POW_UNB", () => sthm(@asym.thm("POW_UNB")))
  log.attempt("POW_UNB_CON", () => sthm(@asym.thm("POW_UNB_CON")))
  log.attempt("POW_UNBB_CON", () => sthm(@asym.thm("POW_UNBB_CON")))
  log.attempt("POLY_SING", () => sthm(@asym.thm("POLY_SING")))
  log.attempt("POLY_LAST_GT", () => sthm(@asym.thm("POLY_LAST_GT")))
  log.attempt("POLY_LAST_LT", () => sthm(@asym.thm("POLY_LAST_LT")))
  log.attempt("NORMALIZE_LENGTH_MONO", () => sthm(@asym.thm("NORMALIZE_LENGTH_MONO")))
  log.attempt("DEGREE_SING", () => sthm(@asym.thm("DEGREE_SING")))
  log.attempt("DEGREE_CONS", () => sthm(@asym.thm("DEGREE_CONS")))
  log.attempt("PDA_LENGTH", () => sthm(@asym.thm("PDA_LENGTH")))
  log.attempt("POLY_DIFF_LENGTH", () => sthm(@asym.thm("POLY_DIFF_LENGTH")))
  log.attempt("POLY_DIFF_SING", () => sthm(@asym.thm("POLY_DIFF_SING")))
  log.attempt("NONCONSTANT_LENGTH", () => sthm(@asym.thm("NONCONSTANT_LENGTH")))
  log.attempt("NONCONSTANT_DIFF_NIL", () => sthm(@asym.thm("NONCONSTANT_DIFF_NIL")))
  log.attempt("NONCONSTANT_DEGREE", () => sthm(@asym.thm("NONCONSTANT_DEGREE")))
  log.attempt("POLY_DIFF_LAST_LEM", () => sthm(@asym.thm("POLY_DIFF_LAST_LEM")))
  log.attempt("NONCONSTANT_DIFF_0", () => sthm(@asym.thm("NONCONSTANT_DIFF_0")))
  log.attempt("POLY_DIFF_LAST_LT", () => sthm(@asym.thm("POLY_DIFF_LAST_LT")))
  log.attempt("POLY_DIFF_LAST_GT", () => sthm(@asym.thm("POLY_DIFF_LAST_GT")))
  log.attempt("NONCONSTANT_DIFF_NORMAL", () => {
    sthm(@asym.thm("NONCONSTANT_DIFF_NORMAL"))
  })
  log.attempt("PDIFF_POS_LAST", () => sthm(@asym.thm("PDIFF_POS_LAST")))
  log.attempt("LAST_UNB", () => sthm(@asym.thm("LAST_UNB")))
  log.attempt("POLY_DIFF_UP_RIGHT", () => sthm(@asym.thm("POLY_DIFF_UP_RIGHT")))
  log.attempt("PDIFF_NEG_LAST", () => sthm(@asym.thm("PDIFF_NEG_LAST")))
  log.attempt("LAST_UNB_NEG", () => sthm(@asym.thm("LAST_UNB_NEG")))
  log.attempt("POLY_DIFF_DOWN_RIGHT", () => sthm(@asym.thm("POLY_DIFF_DOWN_RIGHT")))
  log.attempt("UNB_LEFT_EVEN", () => sthm(@asym.thm("UNB_LEFT_EVEN")))
  log.attempt("UNB_LEFT_ODD", () => sthm(@asym.thm("UNB_LEFT_ODD")))
  log.attempt("EVEN_CONS", () => sthm(@asym.thm("EVEN_CONS")))
  log.attempt("ODD_CONS", () => sthm(@asym.thm("ODD_CONS")))
  log.attempt("MUA_DIV_CONST", () => sthm(@asym.thm("MUA_DIV_CONST")))
  log.attempt("SEQ_0_NEG", () => sthm(@asym.thm("SEQ_0_NEG")))
  log.attempt("lem", () => sthm(@asym.thm("lem")))
  log.attempt("MUB_DIV_CONST", () => sthm(@asym.thm("MUB_DIV_CONST")))
  log.attempt("mono_unbounded", () => sthm(@asym.thm("mono_unbounded")))
  log.attempt("MU_DIV_CONST", () => sthm(@asym.thm("MU_DIV_CONST")))
  log.attempt("MUA_MUA", () => sthm(@asym.thm("MUA_MUA")))
  log.attempt("MUA_MUB", () => sthm(@asym.thm("MUA_MUB")))
  log.attempt("MUB_MUA", () => sthm(@asym.thm("MUB_MUA")))
  log.attempt("MUB_MUB", () => sthm(@asym.thm("MUB_MUB")))
  log.attempt("MU_PROD", () => sthm(@asym.thm("MU_PROD")))
  log.attempt("mub_quotient_limit", () => sthm(@asym.thm("mub_quotient_limit")))
  log.attempt("POLY_UB", () => sthm(@asym.thm("POLY_UB")))
  log.attempt("pneg_aux", () => sthm(@asym.thm("pneg_aux")))
  log.attempt("pneg", () => sthm(@asym.thm("pneg")))
  log.attempt("POLY_PNEG_AUX_SUC", () => sthm(@asym.thm("POLY_PNEG_AUX_SUC")))
  log.attempt("POLY_NEG_NEG", () => sthm(@asym.thm("POLY_NEG_NEG")))
  log.attempt("POLY_PNEG_NEG", () => sthm(@asym.thm("POLY_PNEG_NEG")))
  log.attempt("POLY_PNEG_AUX", () => sthm(@asym.thm("POLY_PNEG_AUX")))
  log.attempt("POLY_PNEG", () => sthm(@asym.thm("POLY_PNEG")))
  log.attempt("DEGREE_0", () => sthm(@asym.thm("DEGREE_0")))
  log.attempt("EVEN_ODD", () => sthm(@asym.thm("EVEN_ODD")))
  log.attempt("ODD_EVEN", () => sthm(@asym.thm("ODD_EVEN")))
  log.attempt("PNEG_CONS", () => sthm(@asym.thm("PNEG_CONS")))
  log.attempt("PNEG_NIL", () => sthm(@asym.thm("PNEG_NIL")))
  log.attempt("PNEG_AUX_NIL", () => sthm(@asym.thm("PNEG_AUX_NIL")))
  log.attempt("POLY_CMUL_NIL", () => sthm(@asym.thm("POLY_CMUL_NIL")))
  log.attempt("POLY_NEG_NIL", () => sthm(@asym.thm("POLY_NEG_NIL")))
  log.attempt("NEG_LAST", () => sthm(@asym.thm("NEG_LAST")))
  log.attempt("POLY_PNEG_LAST", () => sthm(@asym.thm("POLY_PNEG_LAST")))
  log.attempt("PNEG_AUX_LENGTH", () => sthm(@asym.thm("PNEG_AUX_LENGTH")))
  log.attempt("PNEG_LENGTH", () => sthm(@asym.thm("PNEG_LENGTH")))
  log.attempt("LAST_PNEG_AUX_0", () => sthm(@asym.thm("LAST_PNEG_AUX_0")))
  log.attempt("LAST_PNEG_0", () => sthm(@asym.thm("LAST_PNEG_0")))
  log.attempt("PNEG_LAST", () => sthm(@asym.thm("PNEG_LAST")))
  log.attempt("NORMAL_PNEG", () => sthm(@asym.thm("NORMAL_PNEG")))
  log.attempt("PNEG_AUX_NORMALIZE_LENGTH", () => {
    sthm(@asym.thm("PNEG_AUX_NORMALIZE_LENGTH"))
  })
  log.attempt("DEGREE_PNEG", () => sthm(@asym.thm("DEGREE_PNEG")))
  log.attempt("PNEG_SING", () => sthm(@asym.thm("PNEG_SING")))
  log.attempt("PNEG_NONCONSTANT", () => sthm(@asym.thm("PNEG_NONCONSTANT")))
  log.attempt("LAST_UNBB_EVEN_NEG", () => sthm(@asym.thm("LAST_UNBB_EVEN_NEG")))
  log.attempt("POLY_PNEG_LAST2", () => sthm(@asym.thm("POLY_PNEG_LAST2")))
  log.attempt("LAST_UNB_ODD_NEG", () => sthm(@asym.thm("LAST_UNB_ODD_NEG")))
  log.attempt("LAST_UNB_EVEN_POS", () => sthm(@asym.thm("LAST_UNB_EVEN_POS")))
  log.attempt("LAST_UNB_ODD_POS", () => sthm(@asym.thm("LAST_UNB_ODD_POS")))
  log.attempt("PNEG_NORMALIZE_LENGTH", () => sthm(@asym.thm("PNEG_NORMALIZE_LENGTH")))
  log.attempt("POLY_DIFF_AUX_NORMAL", () => sthm(@asym.thm("POLY_DIFF_AUX_NORMAL")))
  log.attempt("POLY_DIFF_NORMAL", () => sthm(@asym.thm("POLY_DIFF_NORMAL")))
  log.attempt("POLY_DIFF_AUX_NORMAL2", () => sthm(@asym.thm("POLY_DIFF_AUX_NORMAL2")))
  log.attempt("POLY_DIFF_AUX_DEGREE", () => sthm(@asym.thm("POLY_DIFF_AUX_DEGREE")))
  log.attempt("poly_diff_aux_odd", () => sthm(@asym.thm("poly_diff_aux_odd")))
  log.attempt("poly_diff_parity", () => sthm(@asym.thm("poly_diff_parity")))
  log.attempt("poly_diff_parity2", () => sthm(@asym.thm("poly_diff_parity2")))
  log.attempt("normal_nonconstant", () => sthm(@asym.thm("normal_nonconstant")))
  log.attempt("nmax_le", () => sthm(@asym.thm("nmax_le")))
  log.attempt("POLY_DIFF_UP_LEFT", () => sthm(@asym.thm("POLY_DIFF_UP_LEFT")))
  log.attempt("POLY_DIFF_DOWN_LEFT", () => sthm(@asym.thm("POLY_DIFF_DOWN_LEFT")))
  log.attempt("POLY_DIFF_DOWN_LEFT2", () => sthm(@asym.thm("POLY_DIFF_DOWN_LEFT2")))
  log.attempt("POLY_DIFF_UP_LEFT2", () => sthm(@asym.thm("POLY_DIFF_UP_LEFT2")))
  log.attempt("POLY_DIFF_DOWN_LEFT3", () => sthm(@asym.thm("POLY_DIFF_DOWN_LEFT3")))
  log.attempt("POLY_DIFF_UP_LEFT3", () => sthm(@asym.thm("POLY_DIFF_UP_LEFT3")))
  log.attempt("POLY_DIFF_DOWN_LEFT4", () => sthm(@asym.thm("POLY_DIFF_DOWN_LEFT4")))
  log.attempt("POLY_DIFF_UP_LEFT4", () => sthm(@asym.thm("POLY_DIFF_UP_LEFT4")))
  log.attempt("POLY_DIFF_DOWN_LEFT5", () => sthm(@asym.thm("POLY_DIFF_DOWN_LEFT5")))
  log.attempt("POLY_DIFF_UP_LEFT5", () => sthm(@asym.thm("POLY_DIFF_UP_LEFT5")))
  log.attempt("NORMAL_PDIFF_LEM", () => sthm(@asym.thm("NORMAL_PDIFF_LEM")))
  log.attempt("NORMAL_PDIFF", () => sthm(@asym.thm("NORMAL_PDIFF")))
  log.attempt("POLY_DIFF_UP_RIGHT2", () => sthm(@asym.thm("POLY_DIFF_UP_RIGHT2")))
  log.attempt("POLY_DIFF_DOWN_RIGHT2", () => sthm(@asym.thm("POLY_DIFF_DOWN_RIGHT2")))
  log.attempt("POLY_DIFF_UP_RIGHT3", () => sthm(@asym.thm("POLY_DIFF_UP_RIGHT3")))
  log.attempt("POLY_DIFF_DOWN_RIGHT3", () => sthm(@asym.thm("POLY_DIFF_DOWN_RIGHT3")))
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
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..3..9..22..45..78..124..solved at 152
      #|0..0..1..3..13..26..56..93..solved at 101
      #|0..0..solved at 3
      #|0..0..2..6..12..22..44..84..153..322..754..2108..solved at 2864
      #|0..0..1..3..5..12..27..65..160..439..solved at 1073
      #|0..0..1..3..5..12..solved at 26
      #|0..0..1..solved at 4
      #|0..0..2..6..solved at 13
      #|0..0..1..solved at 4
      #|0..0..1..2..4..solved at 9
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..3..11..25..45..solved at 58
      #|0..0..4..9..29..64..115..236..413..744..solved at 989
      #|0..0..4..11..22..44..83..solved at 107
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..1..5..13..solved at 18
      #|0..0..2..5..solved at 9
      #|0..0..1..3..solved at 8
      #|0..0..3..7..solved at 14
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..2..9..19..40..86..solved at 96
      #|0..0..2..9..21..solved at 26
      #|0..0..2..5..solved at 13
      #|0..0..2..6..solved at 11
      #|0..0..2..8..solved at 17
      #|0..0..1..solved at 4
      #|0..0..2..6..solved at 11
      #|0..0..1..solved at 4
      #|0..0..3..solved at 6
      #|0..0..3..8..19..40..70..solved at 79
      #|0..0..2..solved at 6
      #|0..0..4..10..30..89..213..668..1674..solved at 1766
      #|0..0..4..13..40..104..262..717..solved at 775
      #|0..0..4..13..39..102..262..733..2098..6295..solved at 6569
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 6
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..2..5..14..solved at 19
      #|0..0..1..2..5..solved at 10
      #|0..0..1..2..5..9..solved at 15
      #|0..0..1..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 13
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..6..16..34..solved at 42
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..3..solved at 9
      #|0..0..3..solved at 9
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..solved at 7
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..solved at 7
      #|0..0..solved at 2
      #|0..0..2..4..solved at 8
      #|0..0..2..4..solved at 8
      #|0..0..2..5..11..solved at 16
      #|0..0..2..5..11..solved at 16
      #|0..0..2..5..11..solved at 16
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..2..4..solved at 10
      #|0..0..solved at 2
      #|0..0..3..6..solved at 12
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..3..solved at 7
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 4
      #|0..0..4..8..solved at 14
      #|0..0..solved at 4
      #|0..0..4..8..solved at 14
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..2..solved at 5
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..2..6..13..29..solved at 50
      #|Warning: inventing type variables
      #|0..0..4..8..solved at 22
      #|0..0..6..12..solved at 31
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..2..5..solved at 13
      #|0..0..2..4..solved at 11
      #|0..0..1..solved at 4
      #|0..0..3..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..1..2..5..11..22..44..71..118..222..solved at 338
      #|0..0..3..6..15..28..50..84..122..170..295..459..718..1142..solved at 1655
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..2..5..13..solved at 21
      #|0..0..2..5..14..solved at 23
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..10..solved at 24
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..2..5..13..solved at 21
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..3..6..13..solved at 41
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 9
      #|0..0..1..2..solved at 6
      #|0..0..1..2..7..solved at 12
      #|0..0..0..solved at 3
      #|0..0..2..5..12..27..47..solved at 59
      #|0..0..2..solved at 5
      #|0..0..2..solved at 6
      #|0..0..2..5..12..27..solved at 33
      #|0..0..1..2..6..solved at 11
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..3..solved at 7
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..4..8..18..36..solved at 62
      #|0..0..3..6..15..29..solved at 49
      #|0..0..3..6..15..29..solved at 49
      #|0..0..1..solved at 4
      #|0..0..1..2..3..8..15..22..33..45..57..solved at 84
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..2..19..101..906..solved at 1074
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..5..14..42..146..solved at 398
      #|0..0..1..2..3..solved at 8
      #|0..0..2..23..solved at 62
      #|0..0..1..solved at 4
      #|0..0..1..5..15..45..153..505..2211..solved at 4949
      #|0..0..1..solved at 4
      #|0..0..1..6..solved at 10
      #|0..0..1..2..3..17..35..59..198..solved at 382
      #|0..0..1..solved at 4
      #|0..0..1..5..solved at 9
      #|0..0..1..4..7..16..34..56..97..149..211..302..486..713..solved at 919
      #|0..0..1..4..7..16..34..56..99..156..223..336..541..806..1365..2359..3968..solved at 4097
      #|0..0..1..4..7..16..34..56..99..156..223..339..556..833..solved at 930
      #|0..0..1..4..7..16..34..56..98..153..219..316..512..760..1281..solved at 1454
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..2..3..7..13..21..40..solved at 61
      #|0..0..1..2..6..12..solved at 20
      #|0..0..3..6..solved at 11
      #|0..0..solved at 2
      #|0..0..1..solved at 23
      #|0..0..solved at 2
      #|0..0..2..25..solved at 138
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..5..solved at 11
      #|0..0..5..solved at 11
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..1..2..solved at 6
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..1..7..18..solved at 23
      #|Warning: inventing type variables
      #|0..0..3..6..13..solved at 42
      #|0..0..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..3..10..solved at 14
      #|0..0..3..10..solved at 14
      #|0..0..3..10..solved at 14
      #|0..0..3..7..15..36..69..solved at 90
      #|0..0..2..5..12..29..55..solved at 67
      #|0..0..2..5..12..29..55..solved at 67
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..2..5..solved at 9
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..2..6..12..solved at 27
      #|0..0..2..solved at 5
      #|0..0..1..4..solved at 11
      #|0..0..1..5..11..20..43..76..solved at 103
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..2..6..12..solved at 28
      #|0..0..2..solved at 5
      #|0..0..1..4..solved at 11
      #|0..0..1..5..11..20..43..76..solved at 103
      #|0..0..1..2..3..7..solved at 14
      #|0..0..2..solved at 5
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..2..solved at 5
      #|Warning: inventing type variables
      #|0..0..solved at 3
      #|0..0..2..solved at 5
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..3..9..25..68..solved at 169
      #|0..0..3..solved at 7
      #|0..0..1..20..solved at 69
      #|0..0..1..4..solved at 13
      #|0..0..1..solved at 4
      #|0..0..1..2..6..12..solved at 22
      #|0..0..2..4..8..solved at 26
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 3
      #|0..0..2..6..19..68..solved at 84
      #|0..0..solved at 3
      #|0..0..2..solved at 7
      #|0..0..3..8..21..47..solved at 53
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..2..solved at 7
      #|0..0..3..8..solved at 29
      #|0..0..4..9..solved at 14
      #|0..0..4..solved at 7
      #|0..0..3..solved at 8
      #|0..0..3..solved at 8
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..solved at 5
      #|0..0..5..11..solved at 16
      #|0..0..solved at 2
      #|0..0..4..solved at 7
      #|0..0..4..8..23..50..solved at 71
      #|0..0..4..solved at 7
      #|0..0..2..18..106..solved at 171
      #|0..0..1..solved at 4
      #|0..0..1..3..solved at 7
      #|Warning: inventing type variables
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..2..4..solved at 9
      #|0..0..2..4..solved at 9
      #|0..0..1..4..10..solved at 20
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..7..14..21..solved at 28
      #|0..0..solved at 2
      #|0..0..2..19..101..913..solved at 1070
      #|0..0..2..19..101..912..solved at 1067
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..2..8..19..solved at 33
      #|0..0..1..32..366..solved at 1792
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..7..14..21..solved at 28
      #|0..0..solved at 2
      #|0..0..2..19..101..917..solved at 1074
      #|0..0..2..19..101..916..solved at 1071
      #|0..0..2..24..solved at 64
      #|0..0..1..solved at 4
      #|0..0..2..33..349..2433..solved at 7599
      #|0..0..1..2..solved at 6
      #|0..0..1..32..366..2498..solved at 20166
      #|Warning: inventing type variables
      #|0..0..2..8..28..66..solved at 83
      #|0..0..2..8..28..64..169..373..766..solved at 1012
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..4..14..44..101..273..solved at 317
      #|0..0..4..14..44..99..267..solved at 307
      #|0..0..2..8..34..solved at 74
      #|0..0..2..8..34..solved at 80
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..2..8..28..64..169..374..solved at 727
      #|0..0..2..8..solved at 19
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..4..14..44..99..267..solved at 307
      #|0..0..4..14..44..101..273..solved at 317
      #|0..0..2..8..34..solved at 80
      #|0..0..2..8..34..solved at 74
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..1..10..29..71..solved at 77
      #|0..0..3..23..solved at 54
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..12..39..179..solved at 316
      #|0..0..1..solved at 4
      #|0..0..1..solved at 10
      #|0..0..3..6..13..27..47..75..solved at 83
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..2..3..9..19..solved at 31
      #|0..0..1..2..3..solved at 8
      #|0..0..2..21..solved at 66
      #|0..0..solved at 3
      #|0..0..2..21..solved at 66
      #|0..0..2..21..solved at 66
      #|0..0..2..4..solved at 12
      #|0..0..2..4..solved at 9
      #|0..0..2..4..solved at 8
      #|0..0..2..4..solved at 13
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..2..6..14..solved at 26
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..3..11..solved at 17
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..11..24..solved at 44
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..solved at 11
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..solved at 12
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..solved at 11
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..2..7..24..solved at 39
      #|0..0..3..solved at 6
      #|0..0..2..8..27..solved at 49
      #|0..0..2..9..30..solved at 55
      #|0..0..1..5..19..solved at 30
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..4..8..20..36..58..92..131..184..280..solved at 353
      #|0..0..3..6..15..26..41..62..85..113..174..solved at 206
      #|0..0..3..6..15..28..47..76..110..158..241..solved at 301
      #|0..0..2..4..10..18..30..46..64..87..135..solved at 154
      #|0..0..2..6..solved at 14
      #|0..0..1..4..solved at 9
      #|0..0..4..12..35..89..solved at 107
      #|0..0..3..10..30..79..solved at 90
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..4..8..20..36..58..92..131..184..280..solved at 353
      #|0..0..3..6..15..28..47..76..110..158..241..solved at 301
      #|0..0..3..6..15..26..41..62..85..113..174..solved at 206
      #|0..0..2..4..10..18..30..46..64..87..135..solved at 154
      #|0..0..2..6..solved at 14
      #|0..0..1..4..solved at 9
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..2..4..solved at 8
      #|0..0..solved at 2
      #|0..0..4..8..solved at 22
      #|0..0..2..4..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..solved at 8
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..2..4..14..29..65..123..245..solved at 328
      #|0..0..2..4..15..31..65..solved at 74
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..4..9..solved at 21
      #|0..0..solved at 2
      #|0..0..3..7..solved at 16
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..5..20..90..706..5786..solved at 5959
      #|0..0..4..18..solved at 35
      #|0..0..4..solved at 11
      #|0..0..2..4..solved at 8
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..2..4..8..17..32..solved at 42
      #|0..0..1..solved at 6
      #|0..0..1..5..16..36..solved at 87
      #|0..0..3..6..solved at 14
      #|0..0..2..6..14..30..solved at 42
      #|0..0..3..solved at 8
      #|0..0..3..9..21..45..solved at 52
      #|0..0..2..6..14..29..50..97..solved at 140
      #|Warning: inventing type variables
      #|0..0..1..3..9..22..51..107..solved at 167
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..3..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..1..2..5..11..27..47..solved at 59
      #|0..0..solved at 4
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..4..8..21..39..65..solved at 82
      #|0..0..1..3..7..15..solved at 27
      #|0..0..1..3..7..15..27..solved at 36
      #|0..0..1..4..11..solved at 16
      #|0..0..1..4..8..21..39..64..113..184..solved at 209
      #|0..0..1..4..11..solved at 16
      #|Warning: inventing type variables
      #|0..0..1..3..9..22..51..107..solved at 167
      #|Warning: inventing type variables
      #|0..0..2..5..18..46..solved at 61
      #|0..0..4..9..28..solved at 39
      #|0..0..solved at 2
      #|0..0..2..4..13..25..solved at 34
      #|0..0..3..solved at 6
      #|0..0..3..6..solved at 12
      #|0..0..4..8..solved at 12
      #|0..0..3..8..27..76..212..557..1782..solved at 3540
      #|0..0..5..12..41..103..263..658..1988..solved at 3953
      #|0..0..2..9..solved at 32
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..4..12..solved at 20
      #|0..0..3..11..solved at 17
      #|0..0..2..4..solved at 8
      #|0..0..2..4..solved at 8
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 7
      #|0..0..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 5
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 7
      #|0..0..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 5
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 7
      #|0..0..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 5
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 7
      #|0..0..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 5
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..4..8..solved at 15
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..7..14..solved at 30
      #|0..0..5..10..solved at 20
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..5..10..solved at 20
      #|0..0..3..6..solved at 10
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..5..16..solved at 25
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..8..22..solved at 38
      #|0..0..6..18..solved at 28
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..6..18..solved at 28
      #|0..0..4..14..solved at 18
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..10..27..66..133..solved at 163
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..6..16..42..89..162..solved at 201
      #|0..0..4..12..32..73..140..solved at 169
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..4..12..32..73..140..solved at 169
      #|0..0..2..8..22..57..118..solved at 137
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..5..solved at 9
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..8..solved at 15
      #|0..0..6..solved at 11
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..6..solved at 11
      #|0..0..4..solved at 7
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..5..solved at 9
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..8..solved at 15
      #|0..0..6..solved at 11
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..6..solved at 11
      #|0..0..4..solved at 7
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 6
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..5..15..45..solved at 58
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..8..21..60..solved at 81
      #|0..0..6..17..50..solved at 65
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..6..17..50..solved at 65
      #|0..0..4..13..40..solved at 49
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..4..10..solved at 14
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..8..18..solved at 34
      #|0..0..6..14..solved at 24
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..6..14..solved at 24
      #|0..0..4..10..solved at 14
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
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
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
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
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 5
      #|0..0..solved at 5
      #|0..0..solved at 7
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 6
      #|0..0..3..10..26..63..122..239..solved at 333
      #|0..0..2..8..21..54..108..223..solved at 303
      #|0..0..4..12..31..74..142..283..solved at 395
      #|0..0..4..12..31..74..142..283..solved at 395
      #|0..0..6..16..41..86..152..287..solved at 387
      #|0..0..5..12..solved at 22
      #|0..0..4..10..solved at 17
      #|0..0..6..14..solved at 27
      #|0..0..6..14..solved at 27
      #|0..0..8..18..solved at 37
      #|0..0..7..28..solved at 35
      #|0..0..6..solved at 22
      #|0..0..8..38..solved at 64
      #|0..0..8..38..solved at 64
      #|0..0..10..solved at 13
      #|0..0..7..28..solved at 36
      #|0..0..6..solved at 23
      #|0..0..8..38..solved at 65
      #|0..0..8..38..solved at 65
      #|0..0..10..solved at 13
      #|0..0..7..28..solved at 35
      #|0..0..6..solved at 22
      #|0..0..8..38..solved at 64
      #|0..0..8..38..solved at 64
      #|0..0..10..solved at 13
      #|0..0..7..28..solved at 36
      #|0..0..6..solved at 23
      #|0..0..8..38..solved at 65
      #|0..0..8..38..solved at 65
      #|0..0..10..solved at 13
      #|0..0..4..11..solved at 15
      #|0..0..4..11..solved at 15
      #|0..0..6..15..solved at 25
      #|0..0..6..15..solved at 25
      #|0..0..8..19..solved at 35
      #|0..0..4..16..solved at 20
      #|0..0..6..20..solved at 30
      #|0..0..6..20..solved at 30
      #|0..0..8..24..solved at 40
      #|0..0..4..16..45..120..solved at 147
      #|0..0..6..20..55..140..solved at 181
      #|0..0..6..20..55..140..solved at 181
      #|0..0..8..24..65..152..solved at 191
      #|0..0..5..11..solved at 16
      #|0..0..7..15..solved at 26
      #|0..0..7..15..solved at 26
      #|0..0..9..19..solved at 36
      #|0..0..5..11..solved at 25
      #|0..0..7..15..solved at 35
      #|0..0..7..15..solved at 35
      #|0..0..9..19..solved at 45
      #|0..0..solved at 2
      #|0..0..5..11..30..130..421..solved at 440
      #|0..0..solved at 2
      #|0..0..5..11..30..130..421..solved at 440
      #|0..0..7..15..40..151..459..solved at 478
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..7..15..40..149..451..solved at 470
      #|0..0..solved at 2
      #|0..0..7..15..40..149..451..solved at 470
      #|0..0..7..15..40..151..459..solved at 478
      #|0..0..solved at 3
      #|0..0..9..19..50..163..469..solved at 488
      #|0..0..solved at 3
      #|0..0..9..19..50..163..469..solved at 488
      #|0..0..solved at 5
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 7
      #|0..0..solved at 2
      #|0..0..1..2..3..solved at 11
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..6..solved at 10
      #|0..0..0..5..17..47..solved at 64
      #|0..0..1..7..solved at 14
      #|0..0..1..5..13..solved at 21
      #|0..0..0..3..7..17..solved at 35
      #|0..0..1..2..solved at 8
      #|0..0..0..2..solved at 7
      #|0..0..solved at 2
      #|0..0..2..4..solved at 10
      #|0..0..1..3..solved at 10
      #|0..0..1..6..15..34..solved at 65
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..6..solved at 10
      #|0..0..0..5..17..47..solved at 64
      #|0..0..1..7..solved at 14
      #|0..0..1..5..13..solved at 21
      #|0..0..0..3..solved at 10
      #|0..0..1..2..solved at 8
      #|0..0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..2..4..solved at 10
      #|0..0..1..5..solved at 12
      #|0..0..1..6..solved at 18
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..3..7..solved at 20
      #|0..0..2..5..solved at 12
      #|0..0..3..solved at 13
      #|0..0..2..solved at 11
      #|0..0..1..solved at 5
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|Rqe/asym quotations (603):
      #|  tends_num_real
      #|  real_of_num(1) < real_of_num(2)
      #|  (e : Real) * real_of_num((n : Num)) <= e * real_of_num((n' : Num))
      #|  real_of_num(2) <= (e : Real) * real_of_num((n : Num))
      #|  !(real_of_num((n' : Num)) == real_of_num(0))
      #|  real_of_num(0) < real_of_num((n' : Num))
      #|  real_of_num(0) < real_of_num((n : Num))
      #|  real_of_num(0) < real_of_num(2)
      #|  real_of_num(0) < real_of_num(2) / (e : Real)
      #|  (n : _)
      #|  real_of_num(2) / (e : Real)
      #|  tends_num_real((n : Num) => real_of_num(1) / real_of_num(n), real_of_num(0))
      #|  real_of_num(0) == (c : Real) * real_of_num(0)
      #|  (c : Real) / real_of_num((n : Num)) == c * (real_of_num(1) / real_of_num(n))
      #|  \226\136\128 c : Real, tends_num_real((n : Num) => c / real_of_num(n), real_of_num(0))
      #|  real_of_num(0) == real_of_num(0) * real_of_num(0)
      #|  tends_num_real((n : Num) => (c : Real) / pow(real_of_num(n), (k : Num)), real_of_num(0))
      #|  (k : Num) == 0
      #|  !(0 < 0)
      #|  \226\136\128 c : Real, \226\136\128 k : Num, 0 < k \226\134\146 tends_num_real((n : Num) => c / pow(real_of_num(n), k), real_of_num(0))
      #|  real_of_num(0) == real_of_num(1) / (d : Real) * real_of_num(0)
      #|  \226\136\128 c : Real, \226\136\128 d : Real, \226\136\128 k : Num, 0 < k \226\134\146 tends_num_real((n : Num) => c / (d * pow(real_of_num(n), k)), real_of_num(0))
      #|  real_of_num(0) < real_of_num(1)
      #|  !(real_of_num((n : Num)) == real_of_num(0))
      #|  1
      #|  tends_num_real((n : Num) => real_of_num(n) / real_of_num(n), real_of_num(1))
      #|  real_of_num(1) == real_of_num(1) * real_of_num(1)
      #|  !((k : Real) == real_of_num(0)) \226\134\146 tends_num_real((n : Num) => k * real_of_num(n) / (k * real_of_num(n)), real_of_num(1))
      #|  real_of_num(0) == real_of_num(1) * real_of_num(0)
      #|  (a : Real) * ((b : Real) * (c : Real)) == b * (a * c)
      #|  (b : Num) == SUC(PRE(b))
      #|  \226\136\128 c : Real, \226\136\128 d : Real, \226\136\128 a : Num, \226\136\128 b : Num, !(d == real_of_num(0)) && a < b \226\134\146 tends_num_real((n : Num) => c * pow(real_of_num(n), a) / (d * pow(real_of_num(n), b)), real_of_num(0))
      #|  real_of_num(0) == real_of_num(1) * real_of_num(0)
      #|  (k : Num) == SUC(PRE(k))
      #|  pow((n : Real), (k : Num)) == real_of_num(1) * pow(n, k)
      #|  real_of_num(0) == real_of_num(0) + real_of_num(0)
      #|  LENGTH((t : List[_])) <= PRE((k : Num))
      #|  !((k : Num) == 0)
      #|  \226\136\128 p : List[Real], \226\136\128 k : Num, LENGTH(p) <= k \226\134\146 tends_num_real((n : Num) => poly(p, real_of_num(n)) / pow(real_of_num(n), k), real_of_num(0))
      #|  real_of_num(1) == real_of_num(1) * real_of_num(1)
      #|  (a : Real) * ((b : Real) * (c : Real)) == b * (a * c)
      #|  LENGTH((t : List[_])) == SUC(PRE(LENGTH(t)))
      #|  !(LENGTH((t : List[_])) == 0)
      #|  real_of_num(1) == real_of_num(0) + real_of_num(1)
      #|  LAST(CONS((h : _), (t : List[_]))) == LAST(t)
      #|  real_of_num(1) == real_of_num(1) * real_of_num(1)
      #|  !((h : Real) == real_of_num(0))
      #|  (t : List[_]) == NIL
      #|  \226\136\128 p : List[Real], 0 < LENGTH(p) && !(LAST(p) == real_of_num(0)) \226\134\146 tends_num_real((n : Num) => poly(p, real_of_num(n)) / (LAST(p) * pow(real_of_num(n), PRE(LENGTH(p)))), real_of_num(1))
      #|  (mono_inc : ((Num) -> Real) -> Bool)((f : (Num) -> Real)) == (\226\136\128 m : Num, \226\136\128 n : Num, m <= n \226\134\146 f(m) <= f(n))
      #|  (mono_dec : ((Num) -> Real) -> Bool)((f : (Num) -> Real)) == (\226\136\128 m : Num, \226\136\128 n : Num, m <= n \226\134\146 f(n) <= f(m))
      #|  \226\136\128 f : (Num) -> Real, mono(f) == (mono_inc(f) || mono_dec(f))
      #|  \226\136\128 k : Num, mono_inc((n : Num) => pow(real_of_num(n), k))
      #|  \226\136\128 k : Num, \226\136\128 c : Real, real_of_num(0) < c \226\134\146 mono_inc((n : Num) => c * pow(real_of_num(n), k))
      #|  (mono_unbounded_above : ((Num) -> Real) -> Bool)((f : (Num) -> Real)) == (\226\136\128 c : Real, \226\136\131 N : Num, \226\136\128 n : Num, N <= n \226\134\146 c < f(n))
      #|  (mono_unbounded_below : ((Num) -> Real) -> Bool)((f : (Num) -> Real)) == (\226\136\128 c : Real, \226\136\131 N : Num, \226\136\128 n : Num, N <= n \226\134\146 f(n) < c)
      #|  (N : _)
      #|  (c : Real)
      #|  abs((c : Real))
      #|  mono_unbounded_above((f : (Num) -> Real)) == (\226\136\128 c : Real, real_of_num(0) <= c \226\134\146 (\226\136\131 N : Num, \226\136\128 n : Num, N <= n \226\134\146 c < f(n)))
      #|  (N : _)
      #|  (c : Real)
      #|  -abs((c : Real))
      #|  mono_unbounded_below((f : (Num) -> Real)) == (\226\136\128 c : Real, c <= real_of_num(0) \226\134\146 (\226\136\131 N : Num, \226\136\128 n : Num, N <= n \226\134\146 f(n) < c))
      #|  real_of_num(2) * (d : Real) < real_of_num(2) * (f : (_) -> Real)((n : _))
      #|  (k : Real) * inv(k) == real_of_num(1)
      #|  (a : Real) * (b : Real) * (c : Real) == b * (a * c)
      #|  (g : (_) -> _)((n : _))
      #|  inv((k : Real))
      #|  real_of_num(2) * (d : Real) < (k : Real) * (g : (_) -> Real)((n : _))
      #|  (g : (_) -> Real)((n : _)) * inv(g(n)) == real_of_num(1)
      #|  (a : Real) * ((b : Real) * (c : Real) * (d : Real)) == c * (b * (d * a))
      #|  inv((g : (_) -> Real)((n : _)))
      #|  inv(real_of_num(2)) * real_of_num(2) == real_of_num(1)
      #|  inv(real_of_num(2))
      #|  real_of_num(2) * ((d : Real) * inv((k : Real)))
      #|  real_of_num(0) < (g : (_) -> Real)((n : _))
      #|  (k : Real) * (g : (_) -> Real)((n : _)) < real_of_num(2) * (f : (_) -> Real)(n)
      #|  (k : Real) * inv(real_of_num(2)) < (f : (_) -> Real)((n : _)) * inv((g : (_) -> Real)(n))
      #|  abs((f : (_) -> Real)((n : _)) * inv((g : (_) -> Real)(n)) - (k : Real)) == k - f(n) * inv(g(n))
      #|  (f : (_) -> Real)((n : _)) * inv((g : (_) -> Real)(n)) - (k : Real) < real_of_num(0)
      #|  (g : (_) -> Real)((n : _)) * inv(g(n)) == real_of_num(1)
      #|  real_of_num(0) < (g : (_) -> Real)((n : _))
      #|  real_of_num(0) < inv((k : Real))
      #|  real_of_num(0) < inv((g : (_) -> Real)((n : _)))
      #|  inv((g : (_) -> Real)((n : _)))
      #|  (k : Real) * inv(k) == real_of_num(1)
      #|  (k : Real) * (real_of_num(2) * ((d : Real) * inv(k))) == k * inv(k) * (real_of_num(2) * d)
      #|  (d : Real) <= real_of_num(2) * d && real_of_num(2) * d < (k : Real) * (g : (_) -> Real)((n : _)) && k * g(n) <= (f : (_) -> Real)(n) \226\134\146 d < f(n)
      #|  (k : Real) <= (f : (_) -> Real)((n : _)) * inv((g : (_) -> Real)(n))
      #|  (M : Num) <= (n : Num) && (K : Num) <= n
      #|  nmax((M : Num), (K : Num))
      #|  (K : Num)
      #|  real_of_num(0) <= real_of_num(2) * ((d : Real) / (k : Real))
      #|  (d : Real)
      #|  (M : Num)
      #|  real_of_num(0) < (k : Real) / real_of_num(2)
      #|  \226\136\128 k : Real, \226\136\128 f : (Num) -> Real, \226\136\128 g : (Num) -> Real, real_of_num(0) < k && tends_num_real((n : Num) => f(n) / g(n), k) && mono_unbounded_above(g) \226\134\146 mono_unbounded_above(f)
      #|  (k : Real) / real_of_num(2)
      #|  --(x : Real) == x
      #|  (x : Real) < (y : Real) \226\134\146 -y < -x
      #|  \226\136\128 f : (Num) -> Real, mono_unbounded_above(f) == mono_unbounded_below((n : Num) => -f(n))
      #|  --(x : Real) == x
      #|  (x : Real) < (y : Real) \226\134\146 -y < -x
      #|  \226\136\128 f : (Num) -> Real, mono_unbounded_below(f) == mono_unbounded_above((n : Num) => -f(n))
      #|  (N : _)
      #|  (e : Real)
      #|  (n : _) => -(g : (_) -> Real)(n)
      #|  (k : _)
      #|  \226\136\128 k : Real, \226\136\128 f : (Num) -> Real, \226\136\128 g : (Num) -> Real, real_of_num(0) < k && tends_num_real((n : Num) => f(n) / g(n), k) && mono_unbounded_below(g) \226\134\146 mono_unbounded_below(f)
      #|  (normal : (List[Real]) -> Bool)((p : List[Real])) == (normalize(p) == p && !(p == NIL))
      #|  (nonconstant : (List[Real]) -> Bool)((p : List[Real])) == (normal(p) && (\226\136\128 x : Real, !(p == [x])))
      #|  \226\136\128 x : Real, (normalize([x]) == [x]) == !(x == real_of_num(0))
      #|  (y : Real) == real_of_num(0)
      #|  \226\136\128 x : Real, \226\136\128 y : Real, !(y == real_of_num(0)) == (normalize([x, y]) == [x, y])
      #|  poly(normalize((t : List[Real]))) == poly(t)
      #|  (h : Real) == real_of_num(0)
      #|  \226\136\128 p : List[Real], poly(normalize(p)) == poly(p)
      #|  \226\136\128 h : Real, \226\136\128 t : List[Real], normal(t) \226\134\146 normal(CONS(h, t))
      #|  normalize((t : List[Real])) == NIL
      #|  \226\136\128 h : Real, \226\136\128 t : List[Real], !(t == NIL) && normal(CONS(h, t)) \226\134\146 normal(t)
      #|  (t : List[_]) == NIL
      #|  \226\136\128 p : List[Real], normal(p) \226\134\146 !(LAST(p) == real_of_num(0))
      #|  !((n : Num) == 0) == (0 < n)
      #|  \226\136\128 p : List[Real], normal(p) \226\134\146 0 < LENGTH(p)
      #|  !((n : Num) == 0) == (0 < n)
      #|  (t : List[_]) == NIL
      #|  \226\136\128 p : List[Real], 0 < LENGTH(p) && !(LAST(p) == real_of_num(0)) \226\134\146 normal(p)
      #|  \226\136\128 p : List[Real], normal(p) == (0 < LENGTH(p) && !(LAST(p) == real_of_num(0)))
      #|  normalize((p : List[Real])) == p
      #|  \226\136\128 p : List[Real], normal(p) \226\134\146 tends_num_real((n : Num) => poly(p, real_of_num(n)) / (LAST(p) * pow(real_of_num(n), degree(p))), real_of_num(1))
      #|  real_of_num((n : Num))
      #|  max(real_of_num(1), (c : Real))
      #|  (x : Real) == pow(x, 1)
      #|  real_of_num((n' : Num))
      #|  max(real_of_num(1), (c : Real))
      #|  real_of_num((n : Num))
      #|  (n : _)
      #|  max(real_of_num(1), (c : Real))
      #|  \226\136\128 k : Num, 0 < k \226\134\146 mono_unbounded_above((n : Num) => pow(real_of_num(n), k))
      #|  inv((a : Real))
      #|  inv((a : Real)) * a == real_of_num(1)
      #|  (N : _)
      #|  inv((a : Real)) * (c : Real)
      #|  \226\136\128 k : Num, \226\136\128 a : Real, 0 < k && real_of_num(0) < a \226\134\146 mono_unbounded_above((n : Num) => a * pow(real_of_num(n), k))
      #|  -((x : Real) * (y : Real)) == -x * y
      #|  \226\136\128 k : Num, \226\136\128 a : Real, 0 < k && a < real_of_num(0) \226\134\146 mono_unbounded_below((n : Num) => a * pow(real_of_num(n), k))
      #|  \226\136\128 x : Real, \226\136\128 y : Real, poly([x], y) == x
      #|  !((x : Real) < (y : Real) && y < x)
      #|  real_of_num(1) + real_of_num(nmax((N : Num), (n : Num)))
      #|  1 + nmax((N : Num), (n : Num))
      #|  (X : Real)
      #|  real_of_num(0)
      #|  (n : Num) => LAST((p : List[Real])) * pow(real_of_num(n), degree(p))
      #|  real_of_num(1)
      #|  mono_unbounded_below((n : Num) => poly((p : List[Real]), real_of_num(n)))
      #|  !(LENGTH((p : List[_])) == 0)
      #|  normalize((p : List[Real])) == p
      #|  mono_unbounded_below((n : Num) => LAST((p : List[Real])) * pow(real_of_num(n), degree(p)))
      #|  LAST((p : List[Real]))
      #|  real_of_num(0)
      #|  (X : Real) + real_of_num(1)
      #|  LENGTH((p : List[_])) == 1
      #|  \226\136\128 p : List[Real], normal(p) && (\226\136\131 X : Real, \226\136\128 x : Real, X < x \226\134\146 real_of_num(0) < poly(p, x)) \226\134\146 real_of_num(0) < LAST(p)
      #|  !((x : Real) < (y : Real) && y < x)
      #|  real_of_num(1) + real_of_num(nmax((N : Num), (n : Num)))
      #|  1 + nmax((N : Num), (n : Num))
      #|  (X : Real)
      #|  real_of_num(0)
      #|  (n : Num) => LAST((p : List[Real])) * pow(real_of_num(n), degree(p))
      #|  real_of_num(1)
      #|  mono_unbounded_above((n : Num) => poly((p : List[Real]), real_of_num(n)))
      #|  !(LENGTH((p : List[_])) == 0)
      #|  normalize((p : List[Real])) == p
      #|  mono_unbounded_above((n : Num) => LAST((p : List[Real])) * pow(real_of_num(n), degree(p)))
      #|  LAST((p : List[Real]))
      #|  real_of_num(0)
      #|  (X : Real) + real_of_num(1)
      #|  LENGTH((p : List[_])) == 1
      #|  \226\136\128 p : List[Real], normal(p) && (\226\136\131 X : Real, \226\136\128 x : Real, X < x \226\134\146 poly(p, x) < real_of_num(0)) \226\134\146 LAST(p) < real_of_num(0)
      #|  \226\136\128 l : List[Real], LENGTH(normalize(l)) <= LENGTH(l)
      #|  normalize([(x : Real)]) == [x]
      #|  (x : Real) == real_of_num(0)
      #|  \226\136\128 x : Real, degree([x]) == 0
      #|  !(LENGTH((t : List[_])) == 0)
      #|  normal(CONS((h : Real), (t : List[Real])))
      #|  \226\136\128 h : Real, \226\136\128 t : List[Real], normal(t) \226\134\146 degree(CONS(h, t)) == 1 + degree(t)
      #|  (t : List[_]) == NIL
      #|  \226\136\128 p : List[Real], \226\136\128 n : Num, !(p == NIL) \226\134\146 LENGTH(poly_diff_aux(n, p)) == LENGTH(p)
      #|  (t : List[_]) == NIL
      #|  \226\136\128 p : List[Real], LENGTH(poly_diff(p)) == PRE(LENGTH(p))
      #|  LENGTH((p : List[_])) == 2
      #|  SUC(0) == 1
      #|  PRE(LENGTH((p : List[_]))) == 1
      #|  (LENGTH : (List[Real]) -> Num)
      #|  \226\136\128 n : Num, n == 0 || n == 1 || n == 2 || 2 < n
      #|  LENGTH((p : List[Real]))
      #|  \226\136\128 p : List[Real], \226\136\128 h : Real, (poly_diff(p) == [h]) == (\226\136\131 x : Real, p == [x, h])
      #|  !(LENGTH((t : List[_])) == 0)
      #|  SUC(0) - 1 + (n : Num) == n
      #|  (t : List[_]) == NIL
      #|  \226\136\128 p : List[Real], \226\136\128 n : Num, !(p == NIL) \226\134\146 LAST(poly_diff_aux(n, p)) == LAST(p) * real_of_num(PRE(LENGTH(p)) + n)
      #|  (x : Num) == 0 || x == 1 || 1 < x
      #|  \226\136\128 p : List[Real], nonconstant(p) \226\134\146 1 < LENGTH(p)
      #|  0 < LENGTH(poly_diff((p : List[Real])))
      #|  1 < LENGTH((p : List[_]))
      #|  \226\136\128 p : List[Real], nonconstant(p) \226\134\146 !(poly_diff(p) == NIL)
      #|  1 < LENGTH((p : List[_]))
      #|  normalize((p : List[Real])) == p
      #|  \226\136\128 p : List[Real], nonconstant(p) \226\134\146 0 < degree(p)
      #|  !(LENGTH((p : List[_])) == 1)
      #|  !(LENGTH((p : List[_])) == 0)
      #|  normalize((p : List[Real])) == p
      #|  LAST(TL((p : List[_]))) == LAST(p)
      #|  1
      #|  !(TL((p : List[_])) == NIL)
      #|  \226\136\128 p : List[Real], nonconstant(p) \226\134\146 LAST(poly_diff(p)) == LAST(p) * real_of_num(degree(p))
      #|  degree((p : List[Real])) == 0
      #|  (t : List[Real])
      #|  (h : Real)
      #|  normal((t : List[Real]))
      #|  \226\136\131 h : _, \226\136\131 t : List[_], (p : List[_]) == CONS(h, t)
      #|  LAST((p : List[Real])) == real_of_num(0) || real_of_num(degree(p)) == real_of_num(0)
      #|  LAST((p : List[Real])) * real_of_num(degree(p)) == real_of_num(0)
      #|  !(LAST((p : List[Real])) == real_of_num(0))
      #|  !((p : List[_]) == NIL)
      #|  \226\136\128 p : List[Real], nonconstant(p) \226\134\146 !(poly_diff(p) == [real_of_num(0)])
      #|  real_of_num(0) < real_of_num(degree((p : List[Real])))
      #|  0 < degree((p : List[Real]))
      #|  real_of_num(0) <= real_of_num(degree((p : List[Real])))
      #|  \226\136\128 p : List[Real], nonconstant(p) \226\134\146 (LAST(poly_diff(p)) < real_of_num(0)) == (LAST(p) < real_of_num(0))
      #|  real_of_num(0) == real_of_num(0) * real_of_num(0)
      #|  real_of_num(0) < real_of_num(degree((p : List[Real])))
      #|  \226\136\128 p : List[Real], nonconstant(p) \226\134\146 (real_of_num(0) < LAST(poly_diff(p))) == (real_of_num(0) < LAST(p))
      #|  real_of_num(0) < LAST(poly_diff((p : List[Real])))
      #|  LAST(poly_diff((p : List[Real]))) < real_of_num(0)
      #|  LAST((p : List[Real])) < real_of_num(0)
      #|  LENGTH(poly_diff((p : List[Real]))) == PRE(LENGTH(p))
      #|  1 < LENGTH((p : List[_]))
      #|  \226\136\128 p : List[Real], nonconstant(p) \226\134\146 normal(poly_diff(p))
      #|  real_of_num(0) < LAST(poly_diff((p : List[Real])))
      #|  \226\136\128 p : List[Real], nonconstant(p) && (\226\136\131 X : Real, \226\136\128 x : Real, X < x \226\134\146 real_of_num(0) < poly(poly_diff(p), x)) \226\134\146 real_of_num(0) < LAST(p)
      #|  (n : Num) => LAST((p : List[Real])) * pow(real_of_num(n), degree(p))
      #|  real_of_num(1)
      #|  \226\136\128 p : List[Real], nonconstant(p) && real_of_num(0) < LAST(p) \226\134\146 mono_unbounded_above((n : Num) => poly(p, real_of_num(n)))
      #|  real_of_num(0) == real_of_num(0) * real_of_num(0)
      #|  real_of_num(0) < ((y : Real) - real_of_num((K : Num))) * poly(poly_diff((p : List[Real])), (x : Real))
      #|  real_of_num(0) < poly(poly_diff((p : List[Real])), (x : Real))
      #|  real_of_num(0) < (y : Real) - real_of_num((K : Num))
      #|  (N : Num) < (K : Num)
      #|  real_of_num((N : Num)) < real_of_num((K : Num))
      #|  (x : Real) <= real_of_num(0) && real_of_num(0) < (y : Real) \226\134\146 x - y <= real_of_num(0)
      #|  poly((p : List[Real]), (y : Real)) - poly(p, real_of_num((K : Num))) <= real_of_num(0)
      #|  (y : Real)
      #|  real_of_num((K : Num))
      #|  (p : List[Real])
      #|  real_of_num((N : Num)) < (y : Real) && (X : Real) < y
      #|  real_of_num((K : Num))
      #|  \226\136\131 K : Num, max((X : Real), real_of_num((N : Num))) < real_of_num(K)
      #|  real_of_num(0)
      #|  mono_unbounded_above((n : Num) => poly((p : List[Real]), real_of_num(n)))
      #|  nonconstant((p : List[Real])) && (\226\136\131 X : Real, \226\136\128 x : Real, X < x \226\134\146 real_of_num(0) < poly(poly_diff(p), x)) \226\134\146 (\226\136\131 Y : Real, \226\136\128 y : Real, Y < y \226\134\146 real_of_num(0) < poly(p, y))
      #|  LAST(poly_diff((p : List[Real]))) < real_of_num(0)
      #|  \226\136\128 p : List[Real], nonconstant(p) && (\226\136\131 X : Real, \226\136\128 x : Real, X < x \226\134\146 poly(poly_diff(p), x) < real_of_num(0)) \226\134\146 LAST(p) < real_of_num(0)
      #|  (n : Num) => LAST((p : List[Real])) * pow(real_of_num(n), degree(p))
      #|  real_of_num(1)
      #|  \226\136\128 p : List[Real], nonconstant(p) && LAST(p) < real_of_num(0) \226\134\146 mono_unbounded_below((n : Num) => poly(p, real_of_num(n)))
      #|  ((y : Real) - real_of_num((K : Num))) * poly(poly_diff((p : List[Real])), (x : Real)) < real_of_num(0)
      #|  poly(poly_diff((p : List[Real])), (x : Real)) < real_of_num(0)
      #|  real_of_num(0) < (y : Real) - real_of_num((K : Num))
      #|  (N : Num) < (K : Num)
      #|  real_of_num((N : Num)) < real_of_num((K : Num))
      #|  real_of_num(0) <= (x : Real) && (y : Real) < real_of_num(0) \226\134\146 real_of_num(0) <= x - y
      #|  real_of_num(0) <= poly((p : List[Real]), (y : Real)) - poly(p, real_of_num((K : Num)))
      #|  (y : Real)
      #|  real_of_num((K : Num))
      #|  (p : List[Real])
      #|  real_of_num((N : Num)) < (y : Real) && (X : Real) < y
      #|  real_of_num((K : Num))
      #|  \226\136\131 K : Num, max((X : Real), real_of_num((N : Num))) < real_of_num(K)
      #|  real_of_num(0)
      #|  mono_unbounded_below((n : Num) => poly((p : List[Real]), real_of_num(n)))
      #|  nonconstant((p : List[Real])) && (\226\136\131 X : Real, \226\136\128 x : Real, X < x \226\134\146 poly(poly_diff(p), x) < real_of_num(0)) \226\134\146 (\226\136\131 Y : Real, \226\136\128 y : Real, Y < y \226\134\146 poly(p, y) < real_of_num(0))
      #|  \226\136\128 k : Num, 0 < k && EVEN(k) \226\134\146 mono_unbounded_above((n : Num) => pow(-real_of_num(n), k))
      #|  \226\136\128 k : Num, 0 < k && ODD(k) \226\134\146 mono_unbounded_below((n : Num) => pow(-real_of_num(n), k))
      #|  \226\136\128 t : List[_], \226\136\128 h : _, ODD(LENGTH(CONS(h, t))) == EVEN(LENGTH(t))
      #|  \226\136\128 t : List[_], \226\136\128 h : _, EVEN(LENGTH(CONS(h, t))) == ODD(LENGTH(t))
      #|  !((e : Real) == real_of_num(0))
      #|  inv((e : Real))
      #|  inv((b : Real) + real_of_num(1)) * (b + real_of_num(1)) == real_of_num(1)
      #|  (b : Real) + (k : Real)
      #|  abs((a : Real)) / (e : Real)
      #|  real_of_num(0) < (b : Real) + (k : Real)
      #|  (k : Real) == real_of_num(1)
      #|  !(abs((a : Real)) == real_of_num(0))
      #|  (b : Real) + ((a : Real) - b) == a
      #|  (k : Real) == abs((a : Real)) / (e : Real) - (b : Real)
      #|  real_of_num(1) <= abs((a : Real)) / (e : Real) - (b : Real)
      #|  abs((a : Real)) / (e : Real) <= (b : Real) + (k : Real)
      #|  real_of_num(0) < abs((a : Real)) / (e : Real)
      #|  abs((a : Real)) / (e : Real) - (b : Real) <= (k : Real)
      #|  abs((b : Real) + (p : (_) -> Real)((n : _))) == b + p(n)
      #|  real_of_num(0) < abs((a : Real)) / (e : Real)
      #|  abs((a : Real)) / (e : Real) - (b : Real) <= (k : Real)
      #|  (k : _)
      #|  -(b : Real) < (p : (_) -> Real)((n : _))
      #|  real_of_num(0) < abs((a : Real)) / (e : Real)
      #|  abs((a : Real)) / (e : Real) - (b : Real) <= (k : Real)
      #|  abs((a : Real)) / ((b : Real) + (k : Real))
      #|  (N : _)
      #|  (k : Real)
      #|  (k : Real) == max(real_of_num(1), abs((a : Real)) / (e : Real) - (b : Real))
      #|  (a : Real) == real_of_num(0)
      #|  \226\136\128 a : Real, \226\136\128 b : Real, \226\136\128 p : (Num) -> Real, mono_unbounded_above((n : Num) => p(n)) \226\134\146 tends_num_real((n : Num) => a / (b + p(n)), real_of_num(0))
      #|  (N : _)
      #|  (N : _)
      #|  \226\136\128 p : (Num) -> Real, tends_num_real((n : Num) => p(n), real_of_num(0)) == tends_num_real((n : Num) => -p(n), real_of_num(0))
      #|  -(y : Real) + -(z : Real) == -(y + z)
      #|  -((x : Real) * (y : Real)) == x * -y
      #|  \226\136\128 x : Real, \226\136\128 y : Real, \226\136\128 z : Real, -(x / (y + z)) == x / (-y + -z)
      #|  \226\136\128 a : Real, \226\136\128 b : Real, \226\136\128 p : (Num) -> Real, mono_unbounded_below((n : Num) => p(n)) \226\134\146 tends_num_real((n : Num) => a / (b + p(n)), real_of_num(0))
      #|  (mono_unbounded : ((Num) -> Real) -> Bool)((p : (Num) -> Real)) == (mono_unbounded_above(p) || mono_unbounded_below(p))
      #|  \226\136\128 a : Real, \226\136\128 b : Real, \226\136\128 p : (Num) -> Real, mono_unbounded(p) \226\134\146 tends_num_real((n : Num) => a / (b + p(n)), real_of_num(0))
      #|  (N : Num) <= (n : Num) && (N' : Num) <= n
      #|  max((c : Real), real_of_num(1)) * max(c, real_of_num(1))
      #|  max((c : Real), real_of_num(1))
      #|  nmax((N : Num), (N' : Num))
      #|  real_of_num(0) <= max((c : Real), real_of_num(1))
      #|  \226\136\128 p : (Num) -> Real, \226\136\128 q : (Num) -> Real, mono_unbounded_above((n : Num) => p(n)) && mono_unbounded_above((n : Num) => q(n)) \226\134\146 mono_unbounded_above((n : Num) => p(n) * q(n))
      #|  -((x : Real) * (y : Real)) == x * -y
      #|  \226\136\128 p : (Num) -> Real, \226\136\128 q : (Num) -> Real, mono_unbounded_above((n : Num) => p(n)) && mono_unbounded_below((n : Num) => q(n)) \226\134\146 mono_unbounded_below((n : Num) => p(n) * q(n))
      #|  -((x : Real) * (y : Real)) == -x * y
      #|  \226\136\128 p : (Num) -> Real, \226\136\128 q : (Num) -> Real, mono_unbounded_below((n : Num) => p(n)) && mono_unbounded_above((n : Num) => q(n)) \226\134\146 mono_unbounded_below((n : Num) => p(n) * q(n))
      #|  (x : Real) * (y : Real) == -x * -y
      #|  \226\136\128 p : (Num) -> Real, \226\136\128 q : (Num) -> Real, mono_unbounded_below((n : Num) => p(n)) && mono_unbounded_below((n : Num) => q(n)) \226\134\146 mono_unbounded_above((n : Num) => p(n) * q(n))
      #|  \226\136\128 p : (Num) -> Real, \226\136\128 q : (Num) -> Real, mono_unbounded((n : Num) => p(n)) && mono_unbounded((n : Num) => q(n)) \226\134\146 mono_unbounded((n : Num) => p(n) * q(n))
      #|  (n : _) => -(g : (_) -> Real)(n)
      #|  (k : _)
      #|  \226\136\128 k : Real, \226\136\128 f : (Num) -> Real, \226\136\128 g : (Num) -> Real, real_of_num(0) < k && tends_num_real((n : Num) => f(n) / g(n), k) && mono_unbounded_below(g) \226\134\146 mono_unbounded_below(f)
      #|  (n : Num) => LAST((p : List[Real])) * pow(real_of_num(n), degree(p))
      #|  real_of_num(1)
      #|  (n : Num) => LAST((p : List[Real])) * pow(real_of_num(n), degree(p))
      #|  real_of_num(1)
      #|  LAST((p : List[Real])) < real_of_num(0)
      #|  \226\136\128 p : List[Real], nonconstant(p) \226\134\146 mono_unbounded((n : Num) => poly(p, real_of_num(n)))
      #|  (pneg_aux : (Num, List[Real]) -> List[Real])((n : Num), NIL) == NIL && pneg_aux(n, CONS((h : Real), (t : List[Real]))) == CONS(pow(-real_of_num(1), n) * h, pneg_aux(SUC(n), t))
      #|  (pneg : (List[Real]) -> List[Real])(NIL) == NIL && pneg(CONS((h : Real), (t : List[Real]))) == pneg_aux(0, CONS(h, t))
      #|  \226\136\128 t : List[Real], \226\136\128 n : Num, pneg_aux(SUC(SUC(n)), t) == pneg_aux(n, t)
      #|  \226\136\128 p : List[Real], poly_neg(poly_neg(p)) == p
      #|  \226\136\128 p : List[Real], \226\136\128 n : Num, poly_neg(pneg_aux(SUC(n), p)) == pneg_aux(n, p)
      #|  pow(-real_of_num(1), (n : Num)) == real_of_num(1)
      #|  \226\136\128 k : Real, \226\136\128 p : List[Real], \226\136\128 n : Num, EVEN(n) \226\134\146 poly(p, -k) == poly(pneg_aux(n, p), k)
      #|  poly(pneg_aux(0, CONS((h : Real), (t : List[Real]))), (x : Real)) == poly(CONS(h, t), -x)
      #|  \226\136\128 p : List[Real], \226\136\128 x : Real, poly(p, -x) == poly(pneg(p), x)
      #|  degree(NIL) == 0
      #|  \226\136\128 x : Num, EVEN(SUC(x)) == ODD(x)
      #|  \226\136\128 x : Num, ODD(SUC(x)) == EVEN(x)
      #|  (t : List[_]) == NIL
      #|  \226\136\128 p : _, pneg(CONS((h : Real), (t : List[Real]))) == CONS(h, poly_neg(pneg(t)))
      #|  \226\136\128 p : List[Real], (pneg(p) == NIL) == (p == NIL)
      #|  \226\136\128 p : List[Real], \226\136\128 n : Num, (pneg_aux(n, p) == NIL) == (p == NIL)
      #|  \226\136\128 p : List[Real], (poly_cmul((c : Real), p) == NIL) == (p == NIL)
      #|  \226\136\128 p : List[Real], (poly_neg(p) == NIL) == (p == NIL)
      #|  !(poly_cmul(-real_of_num(1), (t : List[Real])) == NIL)
      #|  (t : List[_]) == NIL
      #|  \226\136\128 p : List[Real], !(p == NIL) \226\134\146 LAST(poly_neg(p)) == -LAST(p)
      #|  !(poly_neg(pneg((t : List[Real]))) == NIL)
      #|  EVEN(degree((t : List[Real])))
      #|  normal((t : List[Real]))
      #|  !(poly_neg(pneg((t : List[Real]))) == NIL)
      #|  ODD(degree((t : List[Real])))
      #|  normal((t : List[Real]))
      #|  (t : List[_]) == NIL
      #|  \226\136\128 p : List[Real], normal(p) \226\134\146 (EVEN(degree(p)) \226\134\146 LAST(p) == LAST(pneg(p))) && (ODD(degree(p)) \226\134\146 LAST(p) == -LAST(pneg(p)))
      #|  \226\136\128 p : List[Real], \226\136\128 n : Num, LENGTH(pneg_aux(n, p)) == LENGTH(p)
      #|  \226\136\128 p : List[Real], LENGTH(pneg(p)) == LENGTH(p)
      #|  !(pneg_aux(SUC((n : Num)), (t : List[Real])) == NIL)
      #|  !(-real_of_num(1) == real_of_num(0))
      #|  (n : Num)
      #|  -real_of_num(1)
      #|  (t : List[_]) == NIL
      #|  \226\136\128 p : List[Real], \226\136\128 n : Num, !(p == NIL) \226\134\146 (LAST(p) == real_of_num(0)) == (LAST(pneg_aux(n, p)) == real_of_num(0))
      #|  \226\136\128 p : List[Real], \226\136\128 n : _, !(p == NIL) \226\134\146 (LAST(p) == real_of_num(0)) == (LAST(pneg(p)) == real_of_num(0))
      #|  LENGTH((p : List[_])) == 0
      #|  degree((p : List[Real]))
      #|  (p : List[Real])
      #|  normal((p : List[Real]))
      #|  \226\136\128 p : List[Real], !(p == NIL) \226\134\146 LAST(pneg(p)) == LAST(p) || LAST(pneg(p)) == -LAST(p)
      #|  !((p : List[_]) == NIL)
      #|  (p : List[Real])
      #|  !((p : List[_]) == NIL)
      #|  (p : List[Real])
      #|  \226\136\128 p : List[Real], normal(p) == normal(pneg(p))
      #|  !(pow(-real_of_num(1), (n : Num)) == real_of_num(0))
      #|  !(pow(-real_of_num(1), (n : Num)) == real_of_num(0))
      #|  \226\136\128 p : List[Real], \226\136\128 n : Num, LENGTH(normalize(pneg_aux(n, p))) == LENGTH(normalize(p))
      #|  \226\136\128 p : List[Real], \226\136\128 n : _, LENGTH(normalize(pneg(p))) == LENGTH(normalize(p))
      #|  \226\136\128 p : List[Real], degree(pneg(p)) == degree(p)
      #|  \226\136\128 p : List[Real], (pneg(p) == [(x : Real)]) == (p == [x])
      #|  \226\136\128 p : List[Real], nonconstant(pneg(p)) == nonconstant(p)
      #|  \226\136\128 p : List[Real], nonconstant(p) && EVEN(degree(p)) && LAST(p) < real_of_num(0) \226\134\146 mono_unbounded_below((n : Num) => poly(p, -real_of_num(n)))
      #|  (-(x : Real) == (y : Real)) == (x == -y)
      #|  \226\136\128 p : List[Real], normal(p) \226\134\146 (EVEN(degree(p)) \226\134\146 LAST(pneg(p)) == LAST(p)) && (ODD(degree(p)) \226\134\146 LAST(pneg(p)) == -LAST(p))
      #|  LAST(pneg((p : List[Real]))) == -LAST(p)
      #|  \226\136\128 p : List[Real], nonconstant(p) && ODD(degree(p)) && LAST(p) < real_of_num(0) \226\134\146 mono_unbounded_above((n : Num) => poly(p, -real_of_num(n)))
      #|  \226\136\128 p : List[Real], nonconstant(p) && EVEN(degree(p)) && real_of_num(0) < LAST(p) \226\134\146 mono_unbounded_above((n : Num) => poly(p, -real_of_num(n)))
      #|  LAST(pneg((p : List[Real]))) == -LAST(p)
      #|  \226\136\128 p : List[Real], nonconstant(p) && ODD(degree(p)) && real_of_num(0) < LAST(p) \226\134\146 mono_unbounded_below((n : Num) => poly(p, -real_of_num(n)))
      #|  \226\136\128 p : List[Real], \226\136\128 n : _, LENGTH(normalize(pneg(p))) == LENGTH(normalize(p))
      #|  real_of_num((n : Num)) * (h : Real)
      #|  !(SUC((n : Num)) == 0)
      #|  !(SUC((x : Num)) == 0)
      #|  normal((t : List[Real]))
      #|  !(real_of_num((n : Num)) * (h : Real) == real_of_num(0))
      #|  !((h : Real) == real_of_num(0))
      #|  (t : List[_]) == NIL
      #|  \226\136\128 p : List[Real], \226\136\128 n : Num, !(n == 0) \226\134\146 normal(p) == normal(poly_diff_aux(n, p))
      #|  !(1 == 0)
      #|  (h : Real)
      #|  normal((t : List[Real]))
      #|  !(1 == 0)
      #|  \226\136\128 p : List[Real], nonconstant(p) \226\134\146 normal(poly_diff(p))
      #|  \226\136\128 p : List[Real], \226\136\128 n : Num, !(n == 0) \226\134\146 normal(poly_diff_aux(n, p)) == normal(p)
      #|  (h : Real)
      #|  normal(poly_diff_aux(SUC((m : Num)), (t : List[Real])))
      #|  (h : Real)
      #|  normal(poly_diff_aux(SUC((n : Num)), (t : List[Real])))
      #|  (t : List[_]) == NIL
      #|  \226\136\128 p : List[Real], \226\136\128 m : Num, \226\136\128 n : Num, !(n == 0) && !(m == 0) && normal(p) \226\134\146 degree(poly_diff_aux(n, p)) == degree(poly_diff_aux(m, p))
      #|  nonconstant((t : List[Real]))
      #|  degree([real_of_num((n : Num)) * (h : Real), real_of_num(SUC(n)) * (x : Real)]) == 1
      #|  !(SUC((n : Num)) == 0)
      #|  !(real_of_num(SUC((n : Num))) * (x : Real) == real_of_num(0))
      #|  normal([(h : Real), (x : Real)])
      #|  LENGTH([(h : _), (x : _)]) == 2
      #|  normalize([(h : Real), (x : Real)]) == [h, x]
      #|  degree([(h : Real), (x : Real)]) == 1
      #|  !((x : Real) == real_of_num(0))
      #|  \226\136\131 x : _, (t : List[_]) == [x]
      #|  normal(poly_diff_aux(SUC((n : Num)), (t : List[Real])))
      #|  normal((t : List[Real]))
      #|  (t : List[_]) == NIL
      #|  \226\136\128 p : List[Real], \226\136\128 n : Num, nonconstant(p) \226\134\146 EVEN(degree(p)) == EVEN(degree(poly_diff_aux(n, p))) && ODD(degree(p)) == ODD(degree(poly_diff_aux(n, p)))
      #|  normal(poly_diff_aux(1, (t' : List[Real])))
      #|  normal(poly_diff_aux(SUC(1), (t' : List[Real])))
      #|  normal((t' : List[Real]))
      #|  \226\136\131 h' : _, \226\136\131 t' : List[_], (t : List[_]) == CONS(h', t')
      #|  nonconstant((t : List[Real]))
      #|  1 + (x : Num) == SUC(x)
      #|  !(real_of_num(1) == real_of_num(0))
      #|  !(real_of_num(1) * (x : Real) == real_of_num(0))
      #|  !((x : Real) == real_of_num(0))
      #|  \226\136\131 x : _, (t : List[_]) == [x]
      #|  normal((t : List[Real]))
      #|  !(1 == 0)
      #|  \226\136\128 p : List[Real], \226\136\128 n : _, nonconstant(p) \226\134\146 EVEN(degree(p)) == ODD(degree(poly_diff(p))) && ODD(degree(p)) == EVEN(degree(poly_diff(p)))
      #|  \226\136\128 p : List[Real], \226\136\128 n : _, nonconstant(p) \226\134\146 ODD(degree(poly_diff(p))) == EVEN(degree(p)) && EVEN(degree(poly_diff(p))) == ODD(degree(p))
      #|  \226\136\128 p : List[Real], normal(p) && 0 < degree(p) \226\134\146 nonconstant(p)
      #|  \226\136\128 n : Num, \226\136\128 m : Num, n <= nmax(n, m) && m <= nmax(n, m)
      #|  (-real_of_num((k : Num)) - (y : Real)) * poly(poly_diff((p : List[Real])), (x : Real)) < real_of_num(0)
      #|  real_of_num(0) < poly((p : List[Real]), -real_of_num((k : Num))) - poly(p, (y : Real))
      #|  real_of_num(0) < poly((p : List[Real]), -real_of_num((k : Num)))
      #|  (N : Num) <= (k : Num)
      #|  -real_of_num((M : Num))
      #|  -real_of_num((k : Num))
      #|  poly(poly_diff((p : List[Real])), (x : Real)) < real_of_num(0)
      #|  real_of_num(0) < -real_of_num((k : Num)) - (y : Real)
      #|  -real_of_num((k : Num))
      #|  (y : Real)
      #|  (p : List[Real])
      #|  ((x : Real) < (y : Real)) == !(y <= x)
      #|  -real_of_num((k : Num))
      #|  (k : Num) == nmax((N : Num), (M : Num))
      #|  (M : Num)
      #|  -((X : Real) - real_of_num(1))
      #|  real_of_num(0)
      #|  !((x : Real) < real_of_num(0) && real_of_num(0) < x)
      #|  -real_of_num((M : Num))
      #|  -real_of_num(nmax((M : Num), (N : Num))) < (X : Real)
      #|  (N : Num) <= nmax((M : Num), N)
      #|  nmax((M : Num), (N : Num))
      #|  -real_of_num((M : Num)) <= (X : Real) - real_of_num(1)
      #|  (M : Num)
      #|  -((X : Real) - real_of_num(1))
      #|  real_of_num(0)
      #|  mono_unbounded_above((n : Num) => poly(poly_diff((p : List[Real])), -real_of_num(n)))
      #|  ((x : Real) < (y : Real)) == (!(y < x) && !(y == x))
      #|  EVEN(degree(poly_diff((p : List[Real]))))
      #|  nonconstant(poly_diff((p : List[Real])))
      #|  (X : Real) - real_of_num(1)
      #|  \226\136\131 x : Real, poly_diff((p : List[Real])) == [x]
      #|  !((x : Real) < real_of_num(0) && real_of_num(0) < x)
      #|  -real_of_num((M : Num))
      #|  -real_of_num(nmax((M : Num), (N : Num))) < (X : Real)
      #|  (N : Num) <= nmax((M : Num), N)
      #|  nmax((M : Num), (N : Num))
      #|  -real_of_num((M : Num)) <= (X : Real) - real_of_num(1)
      #|  (M : Num)
      #|  -((X : Real) - real_of_num(1))
      #|  real_of_num(0)
      #|  mono_unbounded_above((n : Num) => poly(poly_diff((p : List[Real])), -real_of_num(n)))
      #|  nonconstant(poly_diff((p : List[Real])))
      #|  ODD(degree(poly_diff((p : List[Real]))))
      #|  ((x : Real) < (y : Real)) == (!(x == y) && !(y < x))
      #|  LAST(pneg((p : List[Real]))) == LAST(p)
      #|  !(LENGTH((p : List[_])) == 1)
      #|  !(LENGTH((p : List[_])) == 0)
      #|  normalize((p : List[Real])) == p
      #|  (n : Num) => LAST(pneg((p : List[Real]))) * pow(real_of_num(n), degree(pneg(p)))
      #|  real_of_num(1)
      #|  degree((p : List[Real]))
      #|  mono_unbounded_above((n : Num) => poly((p : List[Real]), -real_of_num(n)))
      #|  \226\136\128 p : List[Real], nonconstant(p) && (\226\136\131 X : Real, \226\136\128 x : Real, x < X \226\134\146 poly(poly_diff(p), x) < real_of_num(0)) \226\134\146 (\226\136\131 Y : Real, \226\136\128 y : Real, y < Y \226\134\146 real_of_num(0) < poly(p, y))
      #|  real_of_num(0) < (-real_of_num((k : Num)) - (y : Real)) * poly(poly_diff((p : List[Real])), (x : Real))
      #|  poly((p : List[Real]), -real_of_num((k : Num))) - poly(p, (y : Real)) < real_of_num(0)
      #|  poly((p : List[Real]), -real_of_num((k : Num))) < real_of_num(0)
      #|  (N : Num) <= (k : Num)
      #|  -real_of_num((M : Num))
      #|  -real_of_num((k : Num))
      #|  real_of_num(0) < poly(poly_diff((p : List[Real])), (x : Real))
      #|  real_of_num(0) < -real_of_num((k : Num)) - (y : Real)
      #|  -real_of_num((k : Num))
      #|  (y : Real)
      #|  (p : List[Real])
      #|  ((x : Real) < (y : Real)) == !(y <= x)
      #|  -real_of_num((k : Num))
      #|  (k : Num) == nmax((N : Num), (M : Num))
      #|  (M : Num)
      #|  -((X : Real) - real_of_num(1))
      #|  real_of_num(0)
      #|  !((x : Real) < real_of_num(0) && real_of_num(0) < x)
      #|  -real_of_num((M : Num))
      #|  -real_of_num(nmax((M : Num), (N : Num))) < (X : Real)
      #|  (N : Num) <= nmax((M : Num), N)
      #|  nmax((M : Num), (N : Num))
      #|  -real_of_num((M : Num)) <= (X : Real) - real_of_num(1)
      #|  (M : Num)
      #|  -((X : Real) - real_of_num(1))
      #|  real_of_num(0)
      #|  mono_unbounded_below((n : Num) => poly(poly_diff((p : List[Real])), -real_of_num(n)))
      #|  ((x : Real) < (y : Real)) == (!(y < x) && !(y == x))
      #|  EVEN(degree(poly_diff((p : List[Real]))))
      #|  nonconstant(poly_diff((p : List[Real])))
      #|  (X : Real) - real_of_num(1)
      #|  \226\136\131 x : Real, poly_diff((p : List[Real])) == [x]
      #|  !((x : Real) < real_of_num(0) && real_of_num(0) < x)
      #|  -real_of_num((M : Num))
      #|  -real_of_num(nmax((M : Num), (N : Num))) < (X : Real)
      #|  (N : Num) <= nmax((M : Num), N)
      #|  nmax((M : Num), (N : Num))
      #|  -real_of_num((M : Num)) <= (X : Real) - real_of_num(1)
      #|  (M : Num)
      #|  -((X : Real) - real_of_num(1))
      #|  real_of_num(0)
      #|  mono_unbounded_below((n : Num) => poly(poly_diff((p : List[Real])), -real_of_num(n)))
      #|  nonconstant(poly_diff((p : List[Real])))
      #|  ODD(degree(poly_diff((p : List[Real]))))
      #|  ((x : Real) < (y : Real)) == (!(x == y) && !(y < x))
      #|  LAST(pneg((p : List[Real]))) == LAST(p)
      #|  !(LENGTH((p : List[_])) == 1)
      #|  !(LENGTH((p : List[_])) == 0)
      #|  normalize((p : List[Real])) == p
      #|  (n : Num) => LAST(pneg((p : List[Real]))) * pow(real_of_num(n), degree(pneg(p)))
      #|  real_of_num(1)
      #|  degree((p : List[Real]))
      #|  mono_unbounded_below((n : Num) => poly((p : List[Real]), -real_of_num(n)))
      #|  \226\136\128 p : List[Real], nonconstant(p) && (\226\136\131 X : Real, \226\136\128 x : Real, x < X \226\134\146 real_of_num(0) < poly(poly_diff(p), x)) \226\134\146 (\226\136\131 Y : Real, \226\136\128 y : Real, y < Y \226\134\146 poly(p, y) < real_of_num(0))
      #|  min((X : Real), (Y : Real)) - real_of_num(1)
      #|  (p : List[Real])
      #|  \226\136\128 p : List[Real], \226\136\128 X : Real, nonconstant(p) && (\226\136\128 x : Real, x < X \226\134\146 real_of_num(0) < poly(poly_diff(p), x)) \226\134\146 (\226\136\131 Y : Real, Y < X && (\226\136\128 y : Real, y < Y \226\134\146 poly(p, y) < real_of_num(0)))
      #|  min((X : Real), (Y : Real)) - real_of_num(1)
      #|  (p : List[Real])
      #|  \226\136\128 p : List[Real], \226\136\128 X : Real, nonconstant(p) && (\226\136\128 x : Real, x < X \226\134\146 poly(poly_diff(p), x) < real_of_num(0)) \226\134\146 (\226\136\131 Y : Real, Y < X && (\226\136\128 y : Real, y < Y \226\134\146 real_of_num(0) < poly(p, y)))
      #|  min((X : Real), (Y : Real)) - real_of_num(1)
      #|  (p : List[Real])
      #|  \226\136\128 p : List[Real], \226\136\128 p' : List[Real], \226\136\128 X : Real, nonconstant(p) \226\134\146 poly_diff(p) == p' \226\134\146 (\226\136\128 x : Real, x < X \226\134\146 real_of_num(0) < poly(p', x)) \226\134\146 (\226\136\131 Y : Real, Y < X && (\226\136\128 y : Real, y < Y \226\134\146 poly(p, y) < real_of_num(0)))
      #|  min((X : Real), (Y : Real)) - real_of_num(1)
      #|  (p : List[Real])
      #|  \226\136\128 p : List[Real], \226\136\128 p' : List[Real], \226\136\128 X : Real, nonconstant(p) \226\134\146 poly_diff(p) == p' \226\134\146 (\226\136\128 x : Real, x < X \226\134\146 poly(p', x) < real_of_num(0)) \226\134\146 (\226\136\131 Y : Real, Y < X && (\226\136\128 y : Real, y < Y \226\134\146 real_of_num(0) < poly(p, y)))
      #|  (Y : Real) - real_of_num(1)
      #|  (X : Real)
      #|  (p' : List[Real])
      #|  (p : List[Real])
      #|  \226\136\128 p : List[Real], \226\136\128 p' : List[Real], \226\136\128 X : Real, nonconstant(p) \226\134\146 poly_diff(p) == p' \226\134\146 (\226\136\128 x : Real, x < X \226\134\146 real_of_num(0) < poly(p', x)) \226\134\146 (\226\136\131 Y : Real, Y < X && (\226\136\128 y : Real, y <= Y \226\134\146 poly(p, y) < real_of_num(0)))
      #|  (Y : Real) - real_of_num(1)
      #|  (X : Real)
      #|  (p' : List[Real])
      #|  (p : List[Real])
      #|  \226\136\128 p : List[Real], \226\136\128 p' : List[Real], \226\136\128 X : Real, nonconstant(p) \226\134\146 poly_diff(p) == p' \226\134\146 (\226\136\128 x : Real, x < X \226\134\146 poly(p', x) < real_of_num(0)) \226\134\146 (\226\136\131 Y : Real, Y < X && (\226\136\128 y : Real, y <= Y \226\134\146 real_of_num(0) < poly(p, y)))
      #|  \226\136\128 p : List[Real], \226\136\128 p' : List[Real], \226\136\128 X : Real, nonconstant(p) \226\134\146 poly_diff(p) == p' \226\134\146 (\226\136\128 x : Real, x < X \226\134\146 poly(p', x) > real_of_num(0)) \226\134\146 (\226\136\131 Y : Real, Y < X && (\226\136\128 y : Real, y <= Y \226\134\146 poly(p, y) < real_of_num(0)))
      #|  \226\136\128 p : List[Real], \226\136\128 p' : List[Real], \226\136\128 X : Real, nonconstant(p) \226\134\146 poly_diff(p) == p' \226\134\146 (\226\136\128 x : Real, x < X \226\134\146 poly(p', x) < real_of_num(0)) \226\134\146 (\226\136\131 Y : Real, Y < X && (\226\136\128 y : Real, y <= Y \226\134\146 poly(p, y) > real_of_num(0)))
      #|  (t : List[_]) == NIL
      #|  !(1 == 0)
      #|  \226\136\128 p : List[Real], normal(poly_diff(p)) \226\134\146 nonconstant(p)
      #|  \226\136\128 p : List[Real], nonconstant(p) == normal(poly_diff(p))
      #|  max((X : Real), (Y : Real)) + real_of_num(1)
      #|  (p : List[Real])
      #|  \226\136\128 p : List[Real], \226\136\128 p' : List[Real], \226\136\128 X : Real, nonconstant(p) \226\134\146 poly_diff(p) == p' \226\134\146 (\226\136\128 x : Real, X < x \226\134\146 real_of_num(0) < poly(p', x)) \226\134\146 (\226\136\131 Y : Real, X < Y && (\226\136\128 y : Real, Y <= y \226\134\146 real_of_num(0) < poly(p, y)))
      #|  max((X : Real), (Y : Real)) + real_of_num(1)
      #|  (p : List[Real])
      #|  \226\136\128 p : List[Real], \226\136\128 p' : List[Real], \226\136\128 X : Real, nonconstant(p) \226\134\146 poly_diff(p) == p' \226\134\146 (\226\136\128 x : Real, X < x \226\134\146 poly(p', x) < real_of_num(0)) \226\134\146 (\226\136\131 Y : Real, X < Y && (\226\136\128 y : Real, Y <= y \226\134\146 poly(p, y) < real_of_num(0)))
      #|  \226\136\128 p : List[Real], \226\136\128 p' : List[Real], \226\136\128 X : Real, nonconstant(p) \226\134\146 poly_diff(p) == p' \226\134\146 (\226\136\128 x : Real, X < x \226\134\146 poly(p', x) > real_of_num(0)) \226\134\146 (\226\136\131 Y : Real, X < Y && (\226\136\128 y : Real, Y <= y \226\134\146 poly(p, y) > real_of_num(0)))
      #|  \226\136\128 p : List[Real], \226\136\128 p' : List[Real], \226\136\128 X : Real, nonconstant(p) \226\134\146 poly_diff(p) == p' \226\134\146 (\226\136\128 x : Real, X < x \226\134\146 poly(p', x) < real_of_num(0)) \226\134\146 (\226\136\131 Y : Real, X < Y && (\226\136\128 y : Real, Y <= y \226\134\146 poly(p, y) < real_of_num(0)))
      #|LIM_INV_1N =  |- ((#tends_num_real:fun(fun(num,real),fun(real,bool)) (\n:num. ((#real_div:fun(real,fun(real,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#real_of_num:fun(num,real) n:num)))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))
      #|LIM_INV_CONST =  |- (#forall:fun(fun(real,bool),bool) (\c:real. ((#tends_num_real:fun(fun(num,real),fun(real,bool)) (\n:num. ((#real_div:fun(real,fun(real,real)) c:real) (#real_of_num:fun(num,real) n:num)))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))))
      #|LIM_INV_1NP =  |- (#forall:fun(fun(real,bool),bool) (\c:real. (#forall:fun(fun(num,bool),bool) (\k:num. ((#==>:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) #_0:num)) k:num)) ((#tends_num_real:fun(fun(num,real),fun(real,bool)) (\n:num. ((#real_div:fun(real,fun(real,real)) c:real) ((#real_pow:fun(real,fun(num,real)) (#real_of_num:fun(num,real) n:num)) k:num)))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))))))
      #|LIM_INV_CON =  |- (#forall:fun(fun(real,bool),bool) (\c:real. (#forall:fun(fun(real,bool),bool) (\d:real. (#forall:fun(fun(num,bool),bool) (\k:num. ((#==>:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) #_0:num)) k:num)) ((#tends_num_real:fun(fun(num,real),fun(real,bool)) (\n:num. ((#real_div:fun(real,fun(real,real)) c:real) ((#real_mul:fun(real,fun(real,real)) d:real) ((#real_pow:fun(real,fun(num,real)) (#real_of_num:fun(num,real) n:num)) k:num))))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))))))))
      #|LIM_NN =  |- ((#tends_num_real:fun(fun(num,real),fun(real,bool)) (\n:num. ((#real_div:fun(real,fun(real,real)) (#real_of_num:fun(num,real) n:num)) (#real_of_num:fun(num,real) n:num)))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))
      #|LIM_NNC =  |- ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(real,fun(real,bool)) k:real) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))) ((#tends_num_real:fun(fun(num,real),fun(real,bool)) (\n:num. ((#real_div:fun(real,fun(real,real)) ((#real_mul:fun(real,fun(real,real)) k:real) (#real_of_num:fun(num,real) n:num))) ((#real_mul:fun(real,fun(real,real)) k:real) (#real_of_num:fun(num,real) n:num))))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))
      #|LIM_MONO =  |- (#forall:fun(fun(real,bool),bool) (\c:real. (#forall:fun(fun(real,bool),bool) (\d:real. (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\b:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(real,fun(real,bool)) d:real) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))) ((#<:fun(num,fun(num,bool)) a:num) b:num))) ((#tends_num_real:fun(fun(num,real),fun(real,bool)) (\n:num. ((#real_div:fun(real,fun(real,real)) ((#real_mul:fun(real,fun(real,real)) c:real) ((#real_pow:fun(real,fun(num,real)) (#real_of_num:fun(num,real) n:num)) a:num))) ((#real_mul:fun(real,fun(real,real)) d:real) ((#real_pow:fun(real,fun(num,real)) (#real_of_num:fun(num,real) n:num)) b:num))))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))))))))))
      #|LIM_POLY_LT =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). (#forall:fun(fun(num,bool),bool) (\k:num. ((#==>:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#LENGTH:fun(list(real),num) p:list(real))) k:num)) ((#tends_num_real:fun(fun(num,real),fun(real,bool)) (\n:num. ((#real_div:fun(real,fun(real,real)) ((#poly:fun(list(real),fun(real,real)) p:list(real)) (#real_of_num:fun(num,real) n:num))) ((#real_pow:fun(real,fun(num,real)) (#real_of_num:fun(num,real) n:num)) k:num)))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))))))
      #|LIM_POLY =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) #_0:num)) (#LENGTH:fun(list(real),num) p:list(real)))) (#~:fun(bool,bool) ((#=:fun(real,fun(real,bool)) (#LAST:fun(list(real),real) p:list(real))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))))) ((#tends_num_real:fun(fun(num,real),fun(real,bool)) (\n:num. ((#real_div:fun(real,fun(real,real)) ((#poly:fun(list(real),fun(real,real)) p:list(real)) (#real_of_num:fun(num,real) n:num))) ((#real_mul:fun(real,fun(real,real)) (#LAST:fun(list(real),real) p:list(real))) ((#real_pow:fun(real,fun(num,real)) (#real_of_num:fun(num,real) n:num)) (#PRE:fun(num,num) (#LENGTH:fun(list(real),num) p:list(real)))))))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))
      #|mono_inc =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). ((#=:fun(bool,fun(bool,bool)) (#mono_inc:fun(fun(num,real),bool) f:fun(num,real))) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) m:num) n:num)) ((#real_le:fun(real,fun(real,bool)) (f:fun(num,real) m:num)) (f:fun(num,real) n:num))))))))))
      #|mono_dec =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). ((#=:fun(bool,fun(bool,bool)) (#mono_dec:fun(fun(num,real),bool) f:fun(num,real))) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) m:num) n:num)) ((#real_le:fun(real,fun(real,bool)) (f:fun(num,real) n:num)) (f:fun(num,real) m:num))))))))))
      #|mono_inc_dec =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). ((#=:fun(bool,fun(bool,bool)) (#mono:fun(fun(num,real),bool) f:fun(num,real))) ((#\/:fun(bool,fun(bool,bool)) (#mono_inc:fun(fun(num,real),bool) f:fun(num,real))) (#mono_dec:fun(fun(num,real),bool) f:fun(num,real))))))
      #|mono_inc_pow =  |- (#forall:fun(fun(num,bool),bool) (\k:num. (#mono_inc:fun(fun(num,real),bool) (\n:num. ((#real_pow:fun(real,fun(num,real)) (#real_of_num:fun(num,real) n:num)) k:num)))))
      #|mono_inc_pow_const =  |- (#forall:fun(fun(num,bool),bool) (\k:num. (#forall:fun(fun(real,bool),bool) (\c:real. ((#==>:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) c:real)) (#mono_inc:fun(fun(num,real),bool) (\n:num. ((#real_mul:fun(real,fun(real,real)) c:real) ((#real_pow:fun(real,fun(num,real)) (#real_of_num:fun(num,real) n:num)) k:num)))))))))
      #|mono_unbounded_above =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). ((#=:fun(bool,fun(bool,bool)) (#mono_unbounded_above:fun(fun(num,real),bool) f:fun(num,real))) (#forall:fun(fun(real,bool),bool) (\c:real. (#?:fun(fun(num,bool),bool) (\N:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) N:num) n:num)) ((#real_lt:fun(real,fun(real,bool)) c:real) (f:fun(num,real) n:num))))))))))))
      #|mono_unbounded_below =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). ((#=:fun(bool,fun(bool,bool)) (#mono_unbounded_below:fun(fun(num,real),bool) f:fun(num,real))) (#forall:fun(fun(real,bool),bool) (\c:real. (#?:fun(fun(num,bool),bool) (\N:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) N:num) n:num)) ((#real_lt:fun(real,fun(real,bool)) (f:fun(num,real) n:num)) c:real)))))))))))
      #|mono_unbounded_above_pos =  |- ((#=:fun(bool,fun(bool,bool)) (#mono_unbounded_above:fun(fun(num,real),bool) f:fun(num,real))) (#forall:fun(fun(real,bool),bool) (\c:real. ((#==>:fun(bool,fun(bool,bool)) ((#real_le:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) c:real)) (#?:fun(fun(num,bool),bool) (\N:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) N:num) n:num)) ((#real_lt:fun(real,fun(real,bool)) c:real) (f:fun(num,real) n:num)))))))))))
      #|mono_unbounded_below_neg =  |- ((#=:fun(bool,fun(bool,bool)) (#mono_unbounded_below:fun(fun(num,real),bool) f:fun(num,real))) (#forall:fun(fun(real,bool),bool) (\c:real. ((#==>:fun(bool,fun(bool,bool)) ((#real_le:fun(real,fun(real,bool)) c:real) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))) (#?:fun(fun(num,bool),bool) (\N:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) N:num) n:num)) ((#real_lt:fun(real,fun(real,bool)) (f:fun(num,real) n:num)) c:real))))))))))
      #|mua_quotient_limit =  |- (#forall:fun(fun(real,bool),bool) (\k:real. (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). (#forall:fun(fun(fun(num,real),bool),bool) (\g:fun(num,real). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) k:real)) ((#/\:fun(bool,fun(bool,bool)) ((#tends_num_real:fun(fun(num,real),fun(real,bool)) (\n:num. ((#real_div:fun(real,fun(real,real)) (f:fun(num,real) n:num)) (g:fun(num,real) n:num)))) k:real)) (#mono_unbounded_above:fun(fun(num,real),bool) g:fun(num,real))))) (#mono_unbounded_above:fun(fun(num,real),bool) f:fun(num,real)))))))))
      #|mua_neg =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). ((#=:fun(bool,fun(bool,bool)) (#mono_unbounded_above:fun(fun(num,real),bool) f:fun(num,real))) (#mono_unbounded_below:fun(fun(num,real),bool) (\n:num. (#real_neg:fun(real,real) (f:fun(num,real) n:num)))))))
      #|mua_neg2 =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). ((#=:fun(bool,fun(bool,bool)) (#mono_unbounded_below:fun(fun(num,real),bool) f:fun(num,real))) (#mono_unbounded_above:fun(fun(num,real),bool) (\n:num. (#real_neg:fun(real,real) (f:fun(num,real) n:num)))))))
      #|mua_quotient_limit_neg =  |- (#forall:fun(fun(real,bool),bool) (\k:real. (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). (#forall:fun(fun(fun(num,real),bool),bool) (\g:fun(num,real). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) k:real)) ((#/\:fun(bool,fun(bool,bool)) ((#tends_num_real:fun(fun(num,real),fun(real,bool)) (\n:num. ((#real_div:fun(real,fun(real,real)) (f:fun(num,real) n:num)) (g:fun(num,real) n:num)))) k:real)) (#mono_unbounded_below:fun(fun(num,real),bool) g:fun(num,real))))) (#mono_unbounded_below:fun(fun(num,real),bool) f:fun(num,real)))))))))
      #|normal =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). ((#=:fun(bool,fun(bool,bool)) (#normal:fun(list(real),bool) p:list(real))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(list(real),fun(list(real),bool)) (#normalize:fun(list(real),list(real)) p:list(real))) p:list(real))) (#~:fun(bool,bool) ((#=:fun(list(real),fun(list(real),bool)) p:list(real)) #NIL:list(real)))))))
      #|nonconstant =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). ((#=:fun(bool,fun(bool,bool)) (#nonconstant:fun(list(real),bool) p:list(real))) ((#/\:fun(bool,fun(bool,bool)) (#normal:fun(list(real),bool) p:list(real))) (#forall:fun(fun(real,bool),bool) (\x:real. (#~:fun(bool,bool) ((#=:fun(list(real),fun(list(real),bool)) p:list(real)) ((#CONS:fun(real,fun(list(real),list(real))) x:real) #NIL:list(real))))))))))
      #|NORMALIZE_SING =  |- (#forall:fun(fun(real,bool),bool) (\x:real. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(list(real),fun(list(real),bool)) (#normalize:fun(list(real),list(real)) ((#CONS:fun(real,fun(list(real),list(real))) x:real) #NIL:list(real)))) ((#CONS:fun(real,fun(list(real),list(real))) x:real) #NIL:list(real)))) (#~:fun(bool,bool) ((#=:fun(real,fun(real,bool)) x:real) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))))))
      #|NORMALIZE_PAIR =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(real,bool),bool) (\y:real. ((#=:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(real,fun(real,bool)) y:real) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))) ((#=:fun(list(real),fun(list(real),bool)) (#normalize:fun(list(real),list(real)) ((#CONS:fun(real,fun(list(real),list(real))) x:real) ((#CONS:fun(real,fun(list(real),list(real))) y:real) #NIL:list(real))))) ((#CONS:fun(real,fun(list(real),list(real))) x:real) ((#CONS:fun(real,fun(list(real),list(real))) y:real) #NIL:list(real)))))))))
      #|POLY_NORMALIZE =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). ((#=:fun(fun(real,real),fun(fun(real,real),bool)) (#poly:fun(list(real),fun(real,real)) (#normalize:fun(list(real),list(real)) p:list(real)))) (#poly:fun(list(real),fun(real,real)) p:list(real)))))
      #|NORMAL_CONS =  |- (#forall:fun(fun(real,bool),bool) (\h:real. (#forall:fun(fun(list(real),bool),bool) (\t:list(real). ((#==>:fun(bool,fun(bool,bool)) (#normal:fun(list(real),bool) t:list(real))) (#normal:fun(list(real),bool) ((#CONS:fun(real,fun(list(real),list(real))) h:real) t:list(real))))))))
      #|NORMAL_TAIL =  |- (#forall:fun(fun(real,bool),bool) (\h:real. (#forall:fun(fun(list(real),bool),bool) (\t:list(real). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(list(real),fun(list(real),bool)) t:list(real)) #NIL:list(real)))) (#normal:fun(list(real),bool) ((#CONS:fun(real,fun(list(real),list(real))) h:real) t:list(real))))) (#normal:fun(list(real),bool) t:list(real)))))))
      #|NORMAL_LAST_NONZERO =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). ((#==>:fun(bool,fun(bool,bool)) (#normal:fun(list(real),bool) p:list(real))) (#~:fun(bool,bool) ((#=:fun(real,fun(real,bool)) (#LAST:fun(list(real),real) p:list(real))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))))))
      #|NORMAL_LENGTH =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). ((#==>:fun(bool,fun(bool,bool)) (#normal:fun(list(real),bool) p:list(real))) ((#<:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) #_0:num)) (#LENGTH:fun(list(real),num) p:list(real))))))
      #|NORMAL_LAST_LENGTH =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) #_0:num)) (#LENGTH:fun(list(real),num) p:list(real)))) (#~:fun(bool,bool) ((#=:fun(real,fun(real,bool)) (#LAST:fun(list(real),real) p:list(real))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))))) (#normal:fun(list(real),bool) p:list(real)))))
      #|NORMAL_ID =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). ((#=:fun(bool,fun(bool,bool)) (#normal:fun(list(real),bool) p:list(real))) ((#/\:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) #_0:num)) (#LENGTH:fun(list(real),num) p:list(real)))) (#~:fun(bool,bool) ((#=:fun(real,fun(real,bool)) (#LAST:fun(list(real),real) p:list(real))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))))))
      #|LIM_POLY2 =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). ((#==>:fun(bool,fun(bool,bool)) (#normal:fun(list(real),bool) p:list(real))) ((#tends_num_real:fun(fun(num,real),fun(real,bool)) (\n:num. ((#real_div:fun(real,fun(real,real)) ((#poly:fun(list(real),fun(real,real)) p:list(real)) (#real_of_num:fun(num,real) n:num))) ((#real_mul:fun(real,fun(real,real)) (#LAST:fun(list(real),real) p:list(real))) ((#real_pow:fun(real,fun(num,real)) (#real_of_num:fun(num,real) n:num)) (#degree:fun(list(real),num) p:list(real))))))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))
      #|POW_UNB =  |- (#forall:fun(fun(num,bool),bool) (\k:num. ((#==>:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) #_0:num)) k:num)) (#mono_unbounded_above:fun(fun(num,real),bool) (\n:num. ((#real_pow:fun(real,fun(num,real)) (#real_of_num:fun(num,real) n:num)) k:num))))))
      #|POW_UNB_CON =  |- (#forall:fun(fun(num,bool),bool) (\k:num. (#forall:fun(fun(real,bool),bool) (\a:real. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) #_0:num)) k:num)) ((#real_lt:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) a:real))) (#mono_unbounded_above:fun(fun(num,real),bool) (\n:num. ((#real_mul:fun(real,fun(real,real)) a:real) ((#real_pow:fun(real,fun(num,real)) (#real_of_num:fun(num,real) n:num)) k:num)))))))))
      #|POW_UNBB_CON =  |- (#forall:fun(fun(num,bool),bool) (\k:num. (#forall:fun(fun(real,bool),bool) (\a:real. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) #_0:num)) k:num)) ((#real_lt:fun(real,fun(real,bool)) a:real) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))) (#mono_unbounded_below:fun(fun(num,real),bool) (\n:num. ((#real_mul:fun(real,fun(real,real)) a:real) ((#real_pow:fun(real,fun(num,real)) (#real_of_num:fun(num,real) n:num)) k:num)))))))))
      #|POLY_SING =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(real,bool),bool) (\y:real. ((#=:fun(real,fun(real,bool)) ((#poly:fun(list(real),fun(real,real)) ((#CONS:fun(real,fun(list(real),list(real))) x:real) #NIL:list(real))) y:real)) x:real)))))
      #|POLY_LAST_GT =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#normal:fun(list(real),bool) p:list(real))) (#?:fun(fun(real,bool),bool) (\X:real. (#forall:fun(fun(real,bool),bool) (\x:real. ((#==>:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) X:real) x:real)) ((#real_lt:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) ((#poly:fun(list(real),fun(real,real)) p:list(real)) x:real))))))))) ((#real_lt:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) (#LAST:fun(list(real),real) p:list(real))))))
      #|POLY_LAST_LT =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#normal:fun(list(real),bool) p:list(real))) (#?:fun(fun(real,bool),bool) (\X:real. (#forall:fun(fun(real,bool),bool) (\x:real. ((#==>:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) X:real) x:real)) ((#real_lt:fun(real,fun(real,bool)) ((#poly:fun(list(real),fun(real,real)) p:list(real)) x:real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))))))))) ((#real_lt:fun(real,fun(real,bool)) (#LAST:fun(list(real),real) p:list(real))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))))
      #|NORMALIZE_LENGTH_MONO =  |- (#forall:fun(fun(list(real),bool),bool) (\l:list(real). ((#<=:fun(num,fun(num,bool)) (#LENGTH:fun(list(real),num) (#normalize:fun(list(real),list(real)) l:list(real)))) (#LENGTH:fun(list(real),num) l:list(real)))))
      #|DEGREE_SING =  |- (#forall:fun(fun(real,bool),bool) (\x:real. ((#=:fun(num,fun(num,bool)) (#degree:fun(list(real),num) ((#CONS:fun(real,fun(list(real),list(real))) x:real) #NIL:list(real)))) (#NUMERAL:fun(num,num) #_0:num))))
      #|DEGREE_CONS =  |- (#forall:fun(fun(real,bool),bool) (\h:real. (#forall:fun(fun(list(real),bool),bool) (\t:list(real). ((#==>:fun(bool,fun(bool,bool)) (#normal:fun(list(real),bool) t:list(real))) ((#=:fun(num,fun(num,bool)) (#degree:fun(list(real),num) ((#CONS:fun(real,fun(list(real),list(real))) h:real) t:list(real)))) ((#+:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) (#degree:fun(list(real),num) t:list(real)))))))))
      #|PDA_LENGTH =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(list(real),fun(list(real),bool)) p:list(real)) #NIL:list(real)))) ((#=:fun(num,fun(num,bool)) (#LENGTH:fun(list(real),num) ((#poly_diff_aux:fun(num,fun(list(real),list(real))) n:num) p:list(real)))) (#LENGTH:fun(list(real),num) p:list(real))))))))
      #|POLY_DIFF_LENGTH =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). ((#=:fun(num,fun(num,bool)) (#LENGTH:fun(list(real),num) (#poly_diff:fun(list(real),list(real)) p:list(real)))) (#PRE:fun(num,num) (#LENGTH:fun(list(real),num) p:list(real))))))
      #|POLY_DIFF_SING =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). (#forall:fun(fun(real,bool),bool) (\h:real. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(list(real),fun(list(real),bool)) (#poly_diff:fun(list(real),list(real)) p:list(real))) ((#CONS:fun(real,fun(list(real),list(real))) h:real) #NIL:list(real)))) (#?:fun(fun(real,bool),bool) (\x:real. ((#=:fun(list(real),fun(list(real),bool)) p:list(real)) ((#CONS:fun(real,fun(list(real),list(real))) x:real) ((#CONS:fun(real,fun(list(real),list(real))) h:real) #NIL:list(real)))))))))))
      #|NONCONSTANT_LENGTH =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). ((#==>:fun(bool,fun(bool,bool)) (#nonconstant:fun(list(real),bool) p:list(real))) ((#<:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) (#LENGTH:fun(list(real),num) p:list(real))))))
      #|NONCONSTANT_DIFF_NIL =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). ((#==>:fun(bool,fun(bool,bool)) (#nonconstant:fun(list(real),bool) p:list(real))) (#~:fun(bool,bool) ((#=:fun(list(real),fun(list(real),bool)) (#poly_diff:fun(list(real),list(real)) p:list(real))) #NIL:list(real))))))
      #|NONCONSTANT_DEGREE =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). ((#==>:fun(bool,fun(bool,bool)) (#nonconstant:fun(list(real),bool) p:list(real))) ((#<:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) #_0:num)) (#degree:fun(list(real),num) p:list(real))))))
      #|POLY_DIFF_LAST_LEM =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). ((#==>:fun(bool,fun(bool,bool)) (#nonconstant:fun(list(real),bool) p:list(real))) ((#=:fun(real,fun(real,bool)) (#LAST:fun(list(real),real) (#poly_diff:fun(list(real),list(real)) p:list(real)))) ((#real_mul:fun(real,fun(real,real)) (#LAST:fun(list(real),real) p:list(real))) (#real_of_num:fun(num,real) (#degree:fun(list(real),num) p:list(real))))))))
      #|NONCONSTANT_DIFF_0 =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). ((#==>:fun(bool,fun(bool,bool)) (#nonconstant:fun(list(real),bool) p:list(real))) (#~:fun(bool,bool) ((#=:fun(list(real),fun(list(real),bool)) (#poly_diff:fun(list(real),list(real)) p:list(real))) ((#CONS:fun(real,fun(list(real),list(real))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) #NIL:list(real)))))))
      #|POLY_DIFF_LAST_LT =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). ((#==>:fun(bool,fun(bool,bool)) (#nonconstant:fun(list(real),bool) p:list(real))) ((#=:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) (#LAST:fun(list(real),real) (#poly_diff:fun(list(real),list(real)) p:list(real)))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))) ((#real_lt:fun(real,fun(real,bool)) (#LAST:fun(list(real),real) p:list(real))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))))))
      #|POLY_DIFF_LAST_GT =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). ((#==>:fun(bool,fun(bool,bool)) (#nonconstant:fun(list(real),bool) p:list(real))) ((#=:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) (#LAST:fun(list(real),real) (#poly_diff:fun(list(real),list(real)) p:list(real))))) ((#real_lt:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) (#LAST:fun(list(real),real) p:list(real)))))))
      #|NONCONSTANT_DIFF_NORMAL =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). ((#==>:fun(bool,fun(bool,bool)) (#nonconstant:fun(list(real),bool) p:list(real))) (#normal:fun(list(real),bool) (#poly_diff:fun(list(real),list(real)) p:list(real))))))
      #|PDIFF_POS_LAST =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#nonconstant:fun(list(real),bool) p:list(real))) (#?:fun(fun(real,bool),bool) (\X:real. (#forall:fun(fun(real,bool),bool) (\x:real. ((#==>:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) X:real) x:real)) ((#real_lt:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) ((#poly:fun(list(real),fun(real,real)) (#poly_diff:fun(list(real),list(real)) p:list(real))) x:real))))))))) ((#real_lt:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) (#LAST:fun(list(real),real) p:list(real))))))
      #|LAST_UNB =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#nonconstant:fun(list(real),bool) p:list(real))) ((#real_lt:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) (#LAST:fun(list(real),real) p:list(real))))) (#mono_unbounded_above:fun(fun(num,real),bool) (\n:num. ((#poly:fun(list(real),fun(real,real)) p:list(real)) (#real_of_num:fun(num,real) n:num)))))))
      #|POLY_DIFF_UP_RIGHT =  |- ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#nonconstant:fun(list(real),bool) p:list(real))) (#?:fun(fun(real,bool),bool) (\X:real. (#forall:fun(fun(real,bool),bool) (\x:real. ((#==>:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) X:real) x:real)) ((#real_lt:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) ((#poly:fun(list(real),fun(real,real)) (#poly_diff:fun(list(real),list(real)) p:list(real))) x:real))))))))) (#?:fun(fun(real,bool),bool) (\Y:real. (#forall:fun(fun(real,bool),bool) (\y:real. ((#==>:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) Y:real) y:real)) ((#real_lt:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) ((#poly:fun(list(real),fun(real,real)) p:list(real)) y:real))))))))
      #|PDIFF_NEG_LAST =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#nonconstant:fun(list(real),bool) p:list(real))) (#?:fun(fun(real,bool),bool) (\X:real. (#forall:fun(fun(real,bool),bool) (\x:real. ((#==>:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) X:real) x:real)) ((#real_lt:fun(real,fun(real,bool)) ((#poly:fun(list(real),fun(real,real)) (#poly_diff:fun(list(real),list(real)) p:list(real))) x:real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))))))))) ((#real_lt:fun(real,fun(real,bool)) (#LAST:fun(list(real),real) p:list(real))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))))
      #|LAST_UNB_NEG =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#nonconstant:fun(list(real),bool) p:list(real))) ((#real_lt:fun(real,fun(real,bool)) (#LAST:fun(list(real),real) p:list(real))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))) (#mono_unbounded_below:fun(fun(num,real),bool) (\n:num. ((#poly:fun(list(real),fun(real,real)) p:list(real)) (#real_of_num:fun(num,real) n:num)))))))
      #|POLY_DIFF_DOWN_RIGHT =  |- ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#nonconstant:fun(list(real),bool) p:list(real))) (#?:fun(fun(real,bool),bool) (\X:real. (#forall:fun(fun(real,bool),bool) (\x:real. ((#==>:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) X:real) x:real)) ((#real_lt:fun(real,fun(real,bool)) ((#poly:fun(list(real),fun(real,real)) (#poly_diff:fun(list(real),list(real)) p:list(real))) x:real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))))))))) (#?:fun(fun(real,bool),bool) (\Y:real. (#forall:fun(fun(real,bool),bool) (\y:real. ((#==>:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) Y:real) y:real)) ((#real_lt:fun(real,fun(real,bool)) ((#poly:fun(list(real),fun(real,real)) p:list(real)) y:real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))))))))
      #|UNB_LEFT_EVEN =  |- (#forall:fun(fun(num,bool),bool) (\k:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) #_0:num)) k:num)) (#EVEN:fun(num,bool) k:num))) (#mono_unbounded_above:fun(fun(num,real),bool) (\n:num. ((#real_pow:fun(real,fun(num,real)) (#real_neg:fun(real,real) (#real_of_num:fun(num,real) n:num))) k:num))))))
      #|UNB_LEFT_ODD =  |- (#forall:fun(fun(num,bool),bool) (\k:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) #_0:num)) k:num)) (#ODD:fun(num,bool) k:num))) (#mono_unbounded_below:fun(fun(num,real),bool) (\n:num. ((#real_pow:fun(real,fun(num,real)) (#real_neg:fun(real,real) (#real_of_num:fun(num,real) n:num))) k:num))))))
      #|EVEN_CONS =  |- (#forall:fun(fun(list('?1),bool),bool) (\t:list('?1). (#forall:fun(fun('?1,bool),bool) (\h:'?1. ((#=:fun(bool,fun(bool,bool)) (#ODD:fun(num,bool) (#LENGTH:fun(list('?1),num) ((#CONS:fun('?1,fun(list('?1),list('?1))) h:'?1) t:list('?1))))) (#EVEN:fun(num,bool) (#LENGTH:fun(list('?1),num) t:list('?1))))))))
      #|ODD_CONS =  |- (#forall:fun(fun(list('?2),bool),bool) (\t:list('?2). (#forall:fun(fun('?2,bool),bool) (\h:'?2. ((#=:fun(bool,fun(bool,bool)) (#EVEN:fun(num,bool) (#LENGTH:fun(list('?2),num) ((#CONS:fun('?2,fun(list('?2),list('?2))) h:'?2) t:list('?2))))) (#ODD:fun(num,bool) (#LENGTH:fun(list('?2),num) t:list('?2))))))))
      #|MUA_DIV_CONST =  |- (#forall:fun(fun(real,bool),bool) (\a:real. (#forall:fun(fun(real,bool),bool) (\b:real. (#forall:fun(fun(fun(num,real),bool),bool) (\p:fun(num,real). ((#==>:fun(bool,fun(bool,bool)) (#mono_unbounded_above:fun(fun(num,real),bool) (\n:num. (p:fun(num,real) n:num)))) ((#tends_num_real:fun(fun(num,real),fun(real,bool)) (\n:num. ((#real_div:fun(real,fun(real,real)) a:real) ((#real_add:fun(real,fun(real,real)) b:real) (p:fun(num,real) n:num))))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))))))))
      #|SEQ_0_NEG =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\p:fun(num,real). ((#=:fun(bool,fun(bool,bool)) ((#tends_num_real:fun(fun(num,real),fun(real,bool)) (\n:num. (p:fun(num,real) n:num))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))) ((#tends_num_real:fun(fun(num,real),fun(real,bool)) (\n:num. (#real_neg:fun(real,real) (p:fun(num,real) n:num)))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))))
      #|lem =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(real,bool),bool) (\y:real. (#forall:fun(fun(real,bool),bool) (\z:real. ((#=:fun(real,fun(real,bool)) (#real_neg:fun(real,real) ((#real_div:fun(real,fun(real,real)) x:real) ((#real_add:fun(real,fun(real,real)) y:real) z:real)))) ((#real_div:fun(real,fun(real,real)) x:real) ((#real_add:fun(real,fun(real,real)) (#real_neg:fun(real,real) y:real)) (#real_neg:fun(real,real) z:real))))))))))
      #|MUB_DIV_CONST =  |- (#forall:fun(fun(real,bool),bool) (\a:real. (#forall:fun(fun(real,bool),bool) (\b:real. (#forall:fun(fun(fun(num,real),bool),bool) (\p:fun(num,real). ((#==>:fun(bool,fun(bool,bool)) (#mono_unbounded_below:fun(fun(num,real),bool) (\n:num. (p:fun(num,real) n:num)))) ((#tends_num_real:fun(fun(num,real),fun(real,bool)) (\n:num. ((#real_div:fun(real,fun(real,real)) a:real) ((#real_add:fun(real,fun(real,real)) b:real) (p:fun(num,real) n:num))))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))))))))
      #|mono_unbounded =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\p:fun(num,real). ((#=:fun(bool,fun(bool,bool)) (#mono_unbounded:fun(fun(num,real),bool) p:fun(num,real))) ((#\/:fun(bool,fun(bool,bool)) (#mono_unbounded_above:fun(fun(num,real),bool) p:fun(num,real))) (#mono_unbounded_below:fun(fun(num,real),bool) p:fun(num,real))))))
      #|MU_DIV_CONST =  |- (#forall:fun(fun(real,bool),bool) (\a:real. (#forall:fun(fun(real,bool),bool) (\b:real. (#forall:fun(fun(fun(num,real),bool),bool) (\p:fun(num,real). ((#==>:fun(bool,fun(bool,bool)) (#mono_unbounded:fun(fun(num,real),bool) p:fun(num,real))) ((#tends_num_real:fun(fun(num,real),fun(real,bool)) (\n:num. ((#real_div:fun(real,fun(real,real)) a:real) ((#real_add:fun(real,fun(real,real)) b:real) (p:fun(num,real) n:num))))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))))))))
      #|MUA_MUA =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\p:fun(num,real). (#forall:fun(fun(fun(num,real),bool),bool) (\q:fun(num,real). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#mono_unbounded_above:fun(fun(num,real),bool) (\n:num. (p:fun(num,real) n:num)))) (#mono_unbounded_above:fun(fun(num,real),bool) (\n:num. (q:fun(num,real) n:num))))) (#mono_unbounded_above:fun(fun(num,real),bool) (\n:num. ((#real_mul:fun(real,fun(real,real)) (p:fun(num,real) n:num)) (q:fun(num,real) n:num)))))))))
      #|MUA_MUB =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\p:fun(num,real). (#forall:fun(fun(fun(num,real),bool),bool) (\q:fun(num,real). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#mono_unbounded_above:fun(fun(num,real),bool) (\n:num. (p:fun(num,real) n:num)))) (#mono_unbounded_below:fun(fun(num,real),bool) (\n:num. (q:fun(num,real) n:num))))) (#mono_unbounded_below:fun(fun(num,real),bool) (\n:num. ((#real_mul:fun(real,fun(real,real)) (p:fun(num,real) n:num)) (q:fun(num,real) n:num)))))))))
      #|MUB_MUA =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\p:fun(num,real). (#forall:fun(fun(fun(num,real),bool),bool) (\q:fun(num,real). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#mono_unbounded_below:fun(fun(num,real),bool) (\n:num. (p:fun(num,real) n:num)))) (#mono_unbounded_above:fun(fun(num,real),bool) (\n:num. (q:fun(num,real) n:num))))) (#mono_unbounded_below:fun(fun(num,real),bool) (\n:num. ((#real_mul:fun(real,fun(real,real)) (p:fun(num,real) n:num)) (q:fun(num,real) n:num)))))))))
      #|MUB_MUB =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\p:fun(num,real). (#forall:fun(fun(fun(num,real),bool),bool) (\q:fun(num,real). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#mono_unbounded_below:fun(fun(num,real),bool) (\n:num. (p:fun(num,real) n:num)))) (#mono_unbounded_below:fun(fun(num,real),bool) (\n:num. (q:fun(num,real) n:num))))) (#mono_unbounded_above:fun(fun(num,real),bool) (\n:num. ((#real_mul:fun(real,fun(real,real)) (p:fun(num,real) n:num)) (q:fun(num,real) n:num)))))))))
      #|MU_PROD =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\p:fun(num,real). (#forall:fun(fun(fun(num,real),bool),bool) (\q:fun(num,real). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#mono_unbounded:fun(fun(num,real),bool) (\n:num. (p:fun(num,real) n:num)))) (#mono_unbounded:fun(fun(num,real),bool) (\n:num. (q:fun(num,real) n:num))))) (#mono_unbounded:fun(fun(num,real),bool) (\n:num. ((#real_mul:fun(real,fun(real,real)) (p:fun(num,real) n:num)) (q:fun(num,real) n:num)))))))))
      #|mub_quotient_limit =  |- (#forall:fun(fun(real,bool),bool) (\k:real. (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). (#forall:fun(fun(fun(num,real),bool),bool) (\g:fun(num,real). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) k:real)) ((#/\:fun(bool,fun(bool,bool)) ((#tends_num_real:fun(fun(num,real),fun(real,bool)) (\n:num. ((#real_div:fun(real,fun(real,real)) (f:fun(num,real) n:num)) (g:fun(num,real) n:num)))) k:real)) (#mono_unbounded_below:fun(fun(num,real),bool) g:fun(num,real))))) (#mono_unbounded_below:fun(fun(num,real),bool) f:fun(num,real)))))))))
      #|POLY_UB =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). ((#==>:fun(bool,fun(bool,bool)) (#nonconstant:fun(list(real),bool) p:list(real))) (#mono_unbounded:fun(fun(num,real),bool) (\n:num. ((#poly:fun(list(real),fun(real,real)) p:list(real)) (#real_of_num:fun(num,real) n:num)))))))
      #|pneg_aux =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(list(real),fun(list(real),bool)) ((#pneg_aux:fun(num,fun(list(real),list(real))) n:num) #NIL:list(real))) #NIL:list(real))) ((#=:fun(list(real),fun(list(real),bool)) ((#pneg_aux:fun(num,fun(list(real),list(real))) n:num) ((#CONS:fun(real,fun(list(real),list(real))) h:real) t:list(real)))) ((#CONS:fun(real,fun(list(real),list(real))) ((#real_mul:fun(real,fun(real,real)) ((#real_pow:fun(real,fun(num,real)) (#real_neg:fun(real,real) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) n:num)) h:real)) ((#pneg_aux:fun(num,fun(list(real),list(real))) (#SUC:fun(num,num) n:num)) t:list(real)))))
      #|pneg =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(list(real),fun(list(real),bool)) (#pneg:fun(list(real),list(real)) #NIL:list(real))) #NIL:list(real))) ((#=:fun(list(real),fun(list(real),bool)) (#pneg:fun(list(real),list(real)) ((#CONS:fun(real,fun(list(real),list(real))) h:real) t:list(real)))) ((#pneg_aux:fun(num,fun(list(real),list(real))) (#NUMERAL:fun(num,num) #_0:num)) ((#CONS:fun(real,fun(list(real),list(real))) h:real) t:list(real)))))
      #|POLY_PNEG_AUX_SUC =  |- (#forall:fun(fun(list(real),bool),bool) (\t:list(real). (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(list(real),fun(list(real),bool)) ((#pneg_aux:fun(num,fun(list(real),list(real))) (#SUC:fun(num,num) (#SUC:fun(num,num) n:num))) t:list(real))) ((#pneg_aux:fun(num,fun(list(real),list(real))) n:num) t:list(real)))))))
      #|POLY_NEG_NEG =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). ((#=:fun(list(real),fun(list(real),bool)) (#poly_neg:fun(list(real),list(real)) (#poly_neg:fun(list(real),list(real)) p:list(real)))) p:list(real))))
      #|POLY_PNEG_NEG =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(list(real),fun(list(real),bool)) (#poly_neg:fun(list(real),list(real)) ((#pneg_aux:fun(num,fun(list(real),list(real))) (#SUC:fun(num,num) n:num)) p:list(real)))) ((#pneg_aux:fun(num,fun(list(real),list(real))) n:num) p:list(real)))))))
      #|POLY_PNEG_AUX =  |- (#forall:fun(fun(real,bool),bool) (\k:real. (#forall:fun(fun(list(real),bool),bool) (\p:list(real). (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) (#EVEN:fun(num,bool) n:num)) ((#=:fun(real,fun(real,bool)) ((#poly:fun(list(real),fun(real,real)) p:list(real)) (#real_neg:fun(real,real) k:real))) ((#poly:fun(list(real),fun(real,real)) ((#pneg_aux:fun(num,fun(list(real),list(real))) n:num) p:list(real))) k:real)))))))))
      #|POLY_PNEG =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). (#forall:fun(fun(real,bool),bool) (\x:real. ((#=:fun(real,fun(real,bool)) ((#poly:fun(list(real),fun(real,real)) p:list(real)) (#real_neg:fun(real,real) x:real))) ((#poly:fun(list(real),fun(real,real)) (#pneg:fun(list(real),list(real)) p:list(real))) x:real))))))
      #|DEGREE_0 =  |- ((#=:fun(num,fun(num,bool)) (#degree:fun(list(real),num) #NIL:list(real))) (#NUMERAL:fun(num,num) #_0:num))
      #|EVEN_ODD =  |- (#forall:fun(fun(num,bool),bool) (\x:num. ((#=:fun(bool,fun(bool,bool)) (#EVEN:fun(num,bool) (#SUC:fun(num,num) x:num))) (#ODD:fun(num,bool) x:num))))
      #|ODD_EVEN =  |- (#forall:fun(fun(num,bool),bool) (\x:num. ((#=:fun(bool,fun(bool,bool)) (#ODD:fun(num,bool) (#SUC:fun(num,num) x:num))) (#EVEN:fun(num,bool) x:num))))
      #|PNEG_CONS =  |- (#forall:fun(fun('?3,bool),bool) (\p:'?3. ((#=:fun(list(real),fun(list(real),bool)) (#pneg:fun(list(real),list(real)) ((#CONS:fun(real,fun(list(real),list(real))) h:real) t:list(real)))) ((#CONS:fun(real,fun(list(real),list(real))) h:real) (#poly_neg:fun(list(real),list(real)) (#pneg:fun(list(real),list(real)) t:list(real)))))))
      #|PNEG_NIL =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). ((#=:fun(bool,fun(bool,bool)) ((#=:fun(list(real),fun(list(real),bool)) (#pneg:fun(list(real),list(real)) p:list(real))) #NIL:list(real))) ((#=:fun(list(real),fun(list(real),bool)) p:list(real)) #NIL:list(real)))))
      #|PNEG_AUX_NIL =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(list(real),fun(list(real),bool)) ((#pneg_aux:fun(num,fun(list(real),list(real))) n:num) p:list(real))) #NIL:list(real))) ((#=:fun(list(real),fun(list(real),bool)) p:list(real)) #NIL:list(real)))))))
      #|POLY_CMUL_NIL =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). ((#=:fun(bool,fun(bool,bool)) ((#=:fun(list(real),fun(list(real),bool)) ((#poly_cmul:fun(real,fun(list(real),list(real))) c:real) p:list(real))) #NIL:list(real))) ((#=:fun(list(real),fun(list(real),bool)) p:list(real)) #NIL:list(real)))))
      #|POLY_NEG_NIL =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). ((#=:fun(bool,fun(bool,bool)) ((#=:fun(list(real),fun(list(real),bool)) (#poly_neg:fun(list(real),list(real)) p:list(real))) #NIL:list(real))) ((#=:fun(list(real),fun(list(real),bool)) p:list(real)) #NIL:list(real)))))
      #|NEG_LAST =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(list(real),fun(list(real),bool)) p:list(real)) #NIL:list(real)))) ((#=:fun(real,fun(real,bool)) (#LAST:fun(list(real),real) (#poly_neg:fun(list(real),list(real)) p:list(real)))) (#real_neg:fun(real,real) (#LAST:fun(list(real),real) p:list(real)))))))
      #|POLY_PNEG_LAST =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). ((#==>:fun(bool,fun(bool,bool)) (#normal:fun(list(real),bool) p:list(real))) ((#/\:fun(bool,fun(bool,bool)) ((#==>:fun(bool,fun(bool,bool)) (#EVEN:fun(num,bool) (#degree:fun(list(real),num) p:list(real)))) ((#=:fun(real,fun(real,bool)) (#LAST:fun(list(real),real) p:list(real))) (#LAST:fun(list(real),real) (#pneg:fun(list(real),list(real)) p:list(real)))))) ((#==>:fun(bool,fun(bool,bool)) (#ODD:fun(num,bool) (#degree:fun(list(real),num) p:list(real)))) ((#=:fun(real,fun(real,bool)) (#LAST:fun(list(real),real) p:list(real))) (#real_neg:fun(real,real) (#LAST:fun(list(real),real) (#pneg:fun(list(real),list(real)) p:list(real))))))))))
      #|PNEG_AUX_LENGTH =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) (#LENGTH:fun(list(real),num) ((#pneg_aux:fun(num,fun(list(real),list(real))) n:num) p:list(real)))) (#LENGTH:fun(list(real),num) p:list(real)))))))
      #|PNEG_LENGTH =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). ((#=:fun(num,fun(num,bool)) (#LENGTH:fun(list(real),num) (#pneg:fun(list(real),list(real)) p:list(real)))) (#LENGTH:fun(list(real),num) p:list(real)))))
      #|LAST_PNEG_AUX_0 =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(list(real),fun(list(real),bool)) p:list(real)) #NIL:list(real)))) ((#=:fun(bool,fun(bool,bool)) ((#=:fun(real,fun(real,bool)) (#LAST:fun(list(real),real) p:list(real))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))) ((#=:fun(real,fun(real,bool)) (#LAST:fun(list(real),real) ((#pneg_aux:fun(num,fun(list(real),list(real))) n:num) p:list(real)))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))))))))
      #|LAST_PNEG_0 =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). (#forall:fun(fun('?4,bool),bool) (\n:'?4. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(list(real),fun(list(real),bool)) p:list(real)) #NIL:list(real)))) ((#=:fun(bool,fun(bool,bool)) ((#=:fun(real,fun(real,bool)) (#LAST:fun(list(real),real) p:list(real))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))) ((#=:fun(real,fun(real,bool)) (#LAST:fun(list(real),real) (#pneg:fun(list(real),list(real)) p:list(real)))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))))))))
      #|PNEG_LAST =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(list(real),fun(list(real),bool)) p:list(real)) #NIL:list(real)))) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(real,fun(real,bool)) (#LAST:fun(list(real),real) (#pneg:fun(list(real),list(real)) p:list(real)))) (#LAST:fun(list(real),real) p:list(real)))) ((#=:fun(real,fun(real,bool)) (#LAST:fun(list(real),real) (#pneg:fun(list(real),list(real)) p:list(real)))) (#real_neg:fun(real,real) (#LAST:fun(list(real),real) p:list(real))))))))
      #|NORMAL_PNEG =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). ((#=:fun(bool,fun(bool,bool)) (#normal:fun(list(real),bool) p:list(real))) (#normal:fun(list(real),bool) (#pneg:fun(list(real),list(real)) p:list(real))))))
      #|PNEG_AUX_NORMALIZE_LENGTH =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) (#LENGTH:fun(list(real),num) (#normalize:fun(list(real),list(real)) ((#pneg_aux:fun(num,fun(list(real),list(real))) n:num) p:list(real))))) (#LENGTH:fun(list(real),num) (#normalize:fun(list(real),list(real)) p:list(real))))))))
      #|DEGREE_PNEG =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). ((#=:fun(num,fun(num,bool)) (#degree:fun(list(real),num) (#pneg:fun(list(real),list(real)) p:list(real)))) (#degree:fun(list(real),num) p:list(real)))))
      #|PNEG_SING =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). ((#=:fun(bool,fun(bool,bool)) ((#=:fun(list(real),fun(list(real),bool)) (#pneg:fun(list(real),list(real)) p:list(real))) ((#CONS:fun(real,fun(list(real),list(real))) x:real) #NIL:list(real)))) ((#=:fun(list(real),fun(list(real),bool)) p:list(real)) ((#CONS:fun(real,fun(list(real),list(real))) x:real) #NIL:list(real))))))
      #|PNEG_NONCONSTANT =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). ((#=:fun(bool,fun(bool,bool)) (#nonconstant:fun(list(real),bool) (#pneg:fun(list(real),list(real)) p:list(real)))) (#nonconstant:fun(list(real),bool) p:list(real)))))
      #|LAST_UNBB_EVEN_NEG =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#nonconstant:fun(list(real),bool) p:list(real))) ((#/\:fun(bool,fun(bool,bool)) (#EVEN:fun(num,bool) (#degree:fun(list(real),num) p:list(real)))) ((#real_lt:fun(real,fun(real,bool)) (#LAST:fun(list(real),real) p:list(real))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))))) (#mono_unbounded_below:fun(fun(num,real),bool) (\n:num. ((#poly:fun(list(real),fun(real,real)) p:list(real)) (#real_neg:fun(real,real) (#real_of_num:fun(num,real) n:num))))))))
      #|POLY_PNEG_LAST2 =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). ((#==>:fun(bool,fun(bool,bool)) (#normal:fun(list(real),bool) p:list(real))) ((#/\:fun(bool,fun(bool,bool)) ((#==>:fun(bool,fun(bool,bool)) (#EVEN:fun(num,bool) (#degree:fun(list(real),num) p:list(real)))) ((#=:fun(real,fun(real,bool)) (#LAST:fun(list(real),real) (#pneg:fun(list(real),list(real)) p:list(real)))) (#LAST:fun(list(real),real) p:list(real))))) ((#==>:fun(bool,fun(bool,bool)) (#ODD:fun(num,bool) (#degree:fun(list(real),num) p:list(real)))) ((#=:fun(real,fun(real,bool)) (#LAST:fun(list(real),real) (#pneg:fun(list(real),list(real)) p:list(real)))) (#real_neg:fun(real,real) (#LAST:fun(list(real),real) p:list(real)))))))))
      #|LAST_UNB_ODD_NEG =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#nonconstant:fun(list(real),bool) p:list(real))) ((#/\:fun(bool,fun(bool,bool)) (#ODD:fun(num,bool) (#degree:fun(list(real),num) p:list(real)))) ((#real_lt:fun(real,fun(real,bool)) (#LAST:fun(list(real),real) p:list(real))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))))) (#mono_unbounded_above:fun(fun(num,real),bool) (\n:num. ((#poly:fun(list(real),fun(real,real)) p:list(real)) (#real_neg:fun(real,real) (#real_of_num:fun(num,real) n:num))))))))
      #|LAST_UNB_EVEN_POS =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#nonconstant:fun(list(real),bool) p:list(real))) ((#/\:fun(bool,fun(bool,bool)) (#EVEN:fun(num,bool) (#degree:fun(list(real),num) p:list(real)))) ((#real_lt:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) (#LAST:fun(list(real),real) p:list(real)))))) (#mono_unbounded_above:fun(fun(num,real),bool) (\n:num. ((#poly:fun(list(real),fun(real,real)) p:list(real)) (#real_neg:fun(real,real) (#real_of_num:fun(num,real) n:num))))))))
      #|LAST_UNB_ODD_POS =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#nonconstant:fun(list(real),bool) p:list(real))) ((#/\:fun(bool,fun(bool,bool)) (#ODD:fun(num,bool) (#degree:fun(list(real),num) p:list(real)))) ((#real_lt:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) (#LAST:fun(list(real),real) p:list(real)))))) (#mono_unbounded_below:fun(fun(num,real),bool) (\n:num. ((#poly:fun(list(real),fun(real,real)) p:list(real)) (#real_neg:fun(real,real) (#real_of_num:fun(num,real) n:num))))))))
      #|PNEG_NORMALIZE_LENGTH =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). (#forall:fun(fun('?5,bool),bool) (\n:'?5. ((#=:fun(num,fun(num,bool)) (#LENGTH:fun(list(real),num) (#normalize:fun(list(real),list(real)) (#pneg:fun(list(real),list(real)) p:list(real))))) (#LENGTH:fun(list(real),num) (#normalize:fun(list(real),list(real)) p:list(real))))))))
      #|POLY_DIFF_AUX_NORMAL =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) #_0:num)))) ((#=:fun(bool,fun(bool,bool)) (#normal:fun(list(real),bool) p:list(real))) (#normal:fun(list(real),bool) ((#poly_diff_aux:fun(num,fun(list(real),list(real))) n:num) p:list(real)))))))))
      #|POLY_DIFF_NORMAL =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). ((#==>:fun(bool,fun(bool,bool)) (#nonconstant:fun(list(real),bool) p:list(real))) (#normal:fun(list(real),bool) (#poly_diff:fun(list(real),list(real)) p:list(real))))))
      #|POLY_DIFF_AUX_NORMAL2 =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) #_0:num)))) ((#=:fun(bool,fun(bool,bool)) (#normal:fun(list(real),bool) ((#poly_diff_aux:fun(num,fun(list(real),list(real))) n:num) p:list(real)))) (#normal:fun(list(real),bool) p:list(real))))))))
      #|POLY_DIFF_AUX_DEGREE =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) #_0:num)))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) m:num) (#NUMERAL:fun(num,num) #_0:num)))) (#normal:fun(list(real),bool) p:list(real))))) ((#=:fun(num,fun(num,bool)) (#degree:fun(list(real),num) ((#poly_diff_aux:fun(num,fun(list(real),list(real))) n:num) p:list(real)))) (#degree:fun(list(real),num) ((#poly_diff_aux:fun(num,fun(list(real),list(real))) m:num) p:list(real)))))))))))
      #|poly_diff_aux_odd =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) (#nonconstant:fun(list(real),bool) p:list(real))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(bool,fun(bool,bool)) (#EVEN:fun(num,bool) (#degree:fun(list(real),num) p:list(real)))) (#EVEN:fun(num,bool) (#degree:fun(list(real),num) ((#poly_diff_aux:fun(num,fun(list(real),list(real))) n:num) p:list(real)))))) ((#=:fun(bool,fun(bool,bool)) (#ODD:fun(num,bool) (#degree:fun(list(real),num) p:list(real)))) (#ODD:fun(num,bool) (#degree:fun(list(real),num) ((#poly_diff_aux:fun(num,fun(list(real),list(real))) n:num) p:list(real)))))))))))
      #|poly_diff_parity =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). (#forall:fun(fun('?6,bool),bool) (\n:'?6. ((#==>:fun(bool,fun(bool,bool)) (#nonconstant:fun(list(real),bool) p:list(real))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(bool,fun(bool,bool)) (#EVEN:fun(num,bool) (#degree:fun(list(real),num) p:list(real)))) (#ODD:fun(num,bool) (#degree:fun(list(real),num) (#poly_diff:fun(list(real),list(real)) p:list(real)))))) ((#=:fun(bool,fun(bool,bool)) (#ODD:fun(num,bool) (#degree:fun(list(real),num) p:list(real)))) (#EVEN:fun(num,bool) (#degree:fun(list(real),num) (#poly_diff:fun(list(real),list(real)) p:list(real)))))))))))
      #|poly_diff_parity2 =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). (#forall:fun(fun('?7,bool),bool) (\n:'?7. ((#==>:fun(bool,fun(bool,bool)) (#nonconstant:fun(list(real),bool) p:list(real))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(bool,fun(bool,bool)) (#ODD:fun(num,bool) (#degree:fun(list(real),num) (#poly_diff:fun(list(real),list(real)) p:list(real))))) (#EVEN:fun(num,bool) (#degree:fun(list(real),num) p:list(real))))) ((#=:fun(bool,fun(bool,bool)) (#EVEN:fun(num,bool) (#degree:fun(list(real),num) (#poly_diff:fun(list(real),list(real)) p:list(real))))) (#ODD:fun(num,bool) (#degree:fun(list(real),num) p:list(real))))))))))
      #|normal_nonconstant =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#normal:fun(list(real),bool) p:list(real))) ((#<:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) #_0:num)) (#degree:fun(list(real),num) p:list(real))))) (#nonconstant:fun(list(real),bool) p:list(real)))))
      #|nmax_le =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(num,bool),bool) (\m:num. ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) n:num) ((#nmax:fun(num,fun(num,num)) n:num) m:num))) ((#<=:fun(num,fun(num,bool)) m:num) ((#nmax:fun(num,fun(num,num)) n:num) m:num)))))))
      #|POLY_DIFF_UP_LEFT =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#nonconstant:fun(list(real),bool) p:list(real))) (#?:fun(fun(real,bool),bool) (\X:real. (#forall:fun(fun(real,bool),bool) (\x:real. ((#==>:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) x:real) X:real)) ((#real_lt:fun(real,fun(real,bool)) ((#poly:fun(list(real),fun(real,real)) (#poly_diff:fun(list(real),list(real)) p:list(real))) x:real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))))))))) (#?:fun(fun(real,bool),bool) (\Y:real. (#forall:fun(fun(real,bool),bool) (\y:real. ((#==>:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) y:real) Y:real)) ((#real_lt:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) ((#poly:fun(list(real),fun(real,real)) p:list(real)) y:real))))))))))
      #|POLY_DIFF_DOWN_LEFT =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#nonconstant:fun(list(real),bool) p:list(real))) (#?:fun(fun(real,bool),bool) (\X:real. (#forall:fun(fun(real,bool),bool) (\x:real. ((#==>:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) x:real) X:real)) ((#real_lt:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) ((#poly:fun(list(real),fun(real,real)) (#poly_diff:fun(list(real),list(real)) p:list(real))) x:real))))))))) (#?:fun(fun(real,bool),bool) (\Y:real. (#forall:fun(fun(real,bool),bool) (\y:real. ((#==>:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) y:real) Y:real)) ((#real_lt:fun(real,fun(real,bool)) ((#poly:fun(list(real),fun(real,real)) p:list(real)) y:real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))))))))))
      #|POLY_DIFF_DOWN_LEFT2 =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). (#forall:fun(fun(real,bool),bool) (\X:real. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#nonconstant:fun(list(real),bool) p:list(real))) (#forall:fun(fun(real,bool),bool) (\x:real. ((#==>:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) x:real) X:real)) ((#real_lt:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) ((#poly:fun(list(real),fun(real,real)) (#poly_diff:fun(list(real),list(real)) p:list(real))) x:real))))))) (#?:fun(fun(real,bool),bool) (\Y:real. ((#/\:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) Y:real) X:real)) (#forall:fun(fun(real,bool),bool) (\y:real. ((#==>:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) y:real) Y:real)) ((#real_lt:fun(real,fun(real,bool)) ((#poly:fun(list(real),fun(real,real)) p:list(real)) y:real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))))))))))))
      #|POLY_DIFF_UP_LEFT2 =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). (#forall:fun(fun(real,bool),bool) (\X:real. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#nonconstant:fun(list(real),bool) p:list(real))) (#forall:fun(fun(real,bool),bool) (\x:real. ((#==>:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) x:real) X:real)) ((#real_lt:fun(real,fun(real,bool)) ((#poly:fun(list(real),fun(real,real)) (#poly_diff:fun(list(real),list(real)) p:list(real))) x:real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))))))) (#?:fun(fun(real,bool),bool) (\Y:real. ((#/\:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) Y:real) X:real)) (#forall:fun(fun(real,bool),bool) (\y:real. ((#==>:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) y:real) Y:real)) ((#real_lt:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) ((#poly:fun(list(real),fun(real,real)) p:list(real)) y:real)))))))))))))
      #|POLY_DIFF_DOWN_LEFT3 =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). (#forall:fun(fun(list(real),bool),bool) (\p':list(real). (#forall:fun(fun(real,bool),bool) (\X:real. ((#==>:fun(bool,fun(bool,bool)) (#nonconstant:fun(list(real),bool) p:list(real))) ((#==>:fun(bool,fun(bool,bool)) ((#=:fun(list(real),fun(list(real),bool)) (#poly_diff:fun(list(real),list(real)) p:list(real))) p':list(real))) ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(real,bool),bool) (\x:real. ((#==>:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) x:real) X:real)) ((#real_lt:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) ((#poly:fun(list(real),fun(real,real)) p':list(real)) x:real)))))) (#?:fun(fun(real,bool),bool) (\Y:real. ((#/\:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) Y:real) X:real)) (#forall:fun(fun(real,bool),bool) (\y:real. ((#==>:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) y:real) Y:real)) ((#real_lt:fun(real,fun(real,bool)) ((#poly:fun(list(real),fun(real,real)) p:list(real)) y:real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))))))))))))))))
      #|POLY_DIFF_UP_LEFT3 =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). (#forall:fun(fun(list(real),bool),bool) (\p':list(real). (#forall:fun(fun(real,bool),bool) (\X:real. ((#==>:fun(bool,fun(bool,bool)) (#nonconstant:fun(list(real),bool) p:list(real))) ((#==>:fun(bool,fun(bool,bool)) ((#=:fun(list(real),fun(list(real),bool)) (#poly_diff:fun(list(real),list(real)) p:list(real))) p':list(real))) ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(real,bool),bool) (\x:real. ((#==>:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) x:real) X:real)) ((#real_lt:fun(real,fun(real,bool)) ((#poly:fun(list(real),fun(real,real)) p':list(real)) x:real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))))) (#?:fun(fun(real,bool),bool) (\Y:real. ((#/\:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) Y:real) X:real)) (#forall:fun(fun(real,bool),bool) (\y:real. ((#==>:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) y:real) Y:real)) ((#real_lt:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) ((#poly:fun(list(real),fun(real,real)) p:list(real)) y:real)))))))))))))))))
      #|POLY_DIFF_DOWN_LEFT4 =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). (#forall:fun(fun(list(real),bool),bool) (\p':list(real). (#forall:fun(fun(real,bool),bool) (\X:real. ((#==>:fun(bool,fun(bool,bool)) (#nonconstant:fun(list(real),bool) p:list(real))) ((#==>:fun(bool,fun(bool,bool)) ((#=:fun(list(real),fun(list(real),bool)) (#poly_diff:fun(list(real),list(real)) p:list(real))) p':list(real))) ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(real,bool),bool) (\x:real. ((#==>:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) x:real) X:real)) ((#real_lt:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) ((#poly:fun(list(real),fun(real,real)) p':list(real)) x:real)))))) (#?:fun(fun(real,bool),bool) (\Y:real. ((#/\:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) Y:real) X:real)) (#forall:fun(fun(real,bool),bool) (\y:real. ((#==>:fun(bool,fun(bool,bool)) ((#real_le:fun(real,fun(real,bool)) y:real) Y:real)) ((#real_lt:fun(real,fun(real,bool)) ((#poly:fun(list(real),fun(real,real)) p:list(real)) y:real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))))))))))))))))
      #|POLY_DIFF_UP_LEFT4 =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). (#forall:fun(fun(list(real),bool),bool) (\p':list(real). (#forall:fun(fun(real,bool),bool) (\X:real. ((#==>:fun(bool,fun(bool,bool)) (#nonconstant:fun(list(real),bool) p:list(real))) ((#==>:fun(bool,fun(bool,bool)) ((#=:fun(list(real),fun(list(real),bool)) (#poly_diff:fun(list(real),list(real)) p:list(real))) p':list(real))) ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(real,bool),bool) (\x:real. ((#==>:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) x:real) X:real)) ((#real_lt:fun(real,fun(real,bool)) ((#poly:fun(list(real),fun(real,real)) p':list(real)) x:real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))))) (#?:fun(fun(real,bool),bool) (\Y:real. ((#/\:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) Y:real) X:real)) (#forall:fun(fun(real,bool),bool) (\y:real. ((#==>:fun(bool,fun(bool,bool)) ((#real_le:fun(real,fun(real,bool)) y:real) Y:real)) ((#real_lt:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) ((#poly:fun(list(real),fun(real,real)) p:list(real)) y:real)))))))))))))))))
      #|POLY_DIFF_DOWN_LEFT5 =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). (#forall:fun(fun(list(real),bool),bool) (\p':list(real). (#forall:fun(fun(real,bool),bool) (\X:real. ((#==>:fun(bool,fun(bool,bool)) (#nonconstant:fun(list(real),bool) p:list(real))) ((#==>:fun(bool,fun(bool,bool)) ((#=:fun(list(real),fun(list(real),bool)) (#poly_diff:fun(list(real),list(real)) p:list(real))) p':list(real))) ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(real,bool),bool) (\x:real. ((#==>:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) x:real) X:real)) ((#real_gt:fun(real,fun(real,bool)) ((#poly:fun(list(real),fun(real,real)) p':list(real)) x:real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))))) (#?:fun(fun(real,bool),bool) (\Y:real. ((#/\:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) Y:real) X:real)) (#forall:fun(fun(real,bool),bool) (\y:real. ((#==>:fun(bool,fun(bool,bool)) ((#real_le:fun(real,fun(real,bool)) y:real) Y:real)) ((#real_lt:fun(real,fun(real,bool)) ((#poly:fun(list(real),fun(real,real)) p:list(real)) y:real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))))))))))))))))
      #|POLY_DIFF_UP_LEFT5 =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). (#forall:fun(fun(list(real),bool),bool) (\p':list(real). (#forall:fun(fun(real,bool),bool) (\X:real. ((#==>:fun(bool,fun(bool,bool)) (#nonconstant:fun(list(real),bool) p:list(real))) ((#==>:fun(bool,fun(bool,bool)) ((#=:fun(list(real),fun(list(real),bool)) (#poly_diff:fun(list(real),list(real)) p:list(real))) p':list(real))) ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(real,bool),bool) (\x:real. ((#==>:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) x:real) X:real)) ((#real_lt:fun(real,fun(real,bool)) ((#poly:fun(list(real),fun(real,real)) p':list(real)) x:real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))))) (#?:fun(fun(real,bool),bool) (\Y:real. ((#/\:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) Y:real) X:real)) (#forall:fun(fun(real,bool),bool) (\y:real. ((#==>:fun(bool,fun(bool,bool)) ((#real_le:fun(real,fun(real,bool)) y:real) Y:real)) ((#real_gt:fun(real,fun(real,bool)) ((#poly:fun(list(real),fun(real,real)) p:list(real)) y:real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))))))))))))))))
      #|NORMAL_PDIFF_LEM =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). ((#==>:fun(bool,fun(bool,bool)) (#normal:fun(list(real),bool) (#poly_diff:fun(list(real),list(real)) p:list(real)))) (#nonconstant:fun(list(real),bool) p:list(real)))))
      #|NORMAL_PDIFF =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). ((#=:fun(bool,fun(bool,bool)) (#nonconstant:fun(list(real),bool) p:list(real))) (#normal:fun(list(real),bool) (#poly_diff:fun(list(real),list(real)) p:list(real))))))
      #|POLY_DIFF_UP_RIGHT2 =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). (#forall:fun(fun(list(real),bool),bool) (\p':list(real). (#forall:fun(fun(real,bool),bool) (\X:real. ((#==>:fun(bool,fun(bool,bool)) (#nonconstant:fun(list(real),bool) p:list(real))) ((#==>:fun(bool,fun(bool,bool)) ((#=:fun(list(real),fun(list(real),bool)) (#poly_diff:fun(list(real),list(real)) p:list(real))) p':list(real))) ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(real,bool),bool) (\x:real. ((#==>:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) X:real) x:real)) ((#real_lt:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) ((#poly:fun(list(real),fun(real,real)) p':list(real)) x:real)))))) (#?:fun(fun(real,bool),bool) (\Y:real. ((#/\:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) X:real) Y:real)) (#forall:fun(fun(real,bool),bool) (\y:real. ((#==>:fun(bool,fun(bool,bool)) ((#real_le:fun(real,fun(real,bool)) Y:real) y:real)) ((#real_lt:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) ((#poly:fun(list(real),fun(real,real)) p:list(real)) y:real)))))))))))))))))
      #|POLY_DIFF_DOWN_RIGHT2 =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). (#forall:fun(fun(list(real),bool),bool) (\p':list(real). (#forall:fun(fun(real,bool),bool) (\X:real. ((#==>:fun(bool,fun(bool,bool)) (#nonconstant:fun(list(real),bool) p:list(real))) ((#==>:fun(bool,fun(bool,bool)) ((#=:fun(list(real),fun(list(real),bool)) (#poly_diff:fun(list(real),list(real)) p:list(real))) p':list(real))) ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(real,bool),bool) (\x:real. ((#==>:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) X:real) x:real)) ((#real_lt:fun(real,fun(real,bool)) ((#poly:fun(list(real),fun(real,real)) p':list(real)) x:real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))))) (#?:fun(fun(real,bool),bool) (\Y:real. ((#/\:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) X:real) Y:real)) (#forall:fun(fun(real,bool),bool) (\y:real. ((#==>:fun(bool,fun(bool,bool)) ((#real_le:fun(real,fun(real,bool)) Y:real) y:real)) ((#real_lt:fun(real,fun(real,bool)) ((#poly:fun(list(real),fun(real,real)) p:list(real)) y:real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))))))))))))))))
      #|POLY_DIFF_UP_RIGHT3 =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). (#forall:fun(fun(list(real),bool),bool) (\p':list(real). (#forall:fun(fun(real,bool),bool) (\X:real. ((#==>:fun(bool,fun(bool,bool)) (#nonconstant:fun(list(real),bool) p:list(real))) ((#==>:fun(bool,fun(bool,bool)) ((#=:fun(list(real),fun(list(real),bool)) (#poly_diff:fun(list(real),list(real)) p:list(real))) p':list(real))) ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(real,bool),bool) (\x:real. ((#==>:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) X:real) x:real)) ((#real_gt:fun(real,fun(real,bool)) ((#poly:fun(list(real),fun(real,real)) p':list(real)) x:real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))))) (#?:fun(fun(real,bool),bool) (\Y:real. ((#/\:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) X:real) Y:real)) (#forall:fun(fun(real,bool),bool) (\y:real. ((#==>:fun(bool,fun(bool,bool)) ((#real_le:fun(real,fun(real,bool)) Y:real) y:real)) ((#real_gt:fun(real,fun(real,bool)) ((#poly:fun(list(real),fun(real,real)) p:list(real)) y:real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))))))))))))))))
      #|POLY_DIFF_DOWN_RIGHT3 =  |- (#forall:fun(fun(list(real),bool),bool) (\p:list(real). (#forall:fun(fun(list(real),bool),bool) (\p':list(real). (#forall:fun(fun(real,bool),bool) (\X:real. ((#==>:fun(bool,fun(bool,bool)) (#nonconstant:fun(list(real),bool) p:list(real))) ((#==>:fun(bool,fun(bool,bool)) ((#=:fun(list(real),fun(list(real),bool)) (#poly_diff:fun(list(real),list(real)) p:list(real))) p':list(real))) ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(real,bool),bool) (\x:real. ((#==>:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) X:real) x:real)) ((#real_lt:fun(real,fun(real,bool)) ((#poly:fun(list(real),fun(real,real)) p':list(real)) x:real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))))) (#?:fun(fun(real,bool),bool) (\Y:real. ((#/\:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) X:real) Y:real)) (#forall:fun(fun(real,bool),bool) (\y:real. ((#==>:fun(bool,fun(bool,bool)) ((#real_le:fun(real,fun(real,bool)) Y:real) y:real)) ((#real_lt:fun(real,fun(real,bool)) ((#poly:fun(list(real),fun(real,real)) p:list(real)) y:real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))))))))))))))))
      #|types = metric/1 topology/1 tybit1/1 tybit0/1 finite_prod/2 finite_diff/2 finite_sum/2 cart/2 finite_image/1 int/0 real/0 hreal/0 nadd/0 char/0 list/1 option/1 sum/2 recspace/1 num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = pneg pneg_aux mono_unbounded nonconstant normal mono_unbounded_below mono_unbounded_above mono_dec mono_inc CHOP_LIST REMOVE nmax <> degree normalize rsquarefree order poly_divides poly_diff poly_diff_aux poly_exp poly_mul poly_neg poly_cmul poly_add poly differentiable contl diffl tends_real_real suminf summable sums mono subseq lim cauchy convergent tends_num_real tendsto bounded tends dorder mr1 ball mtop mdist metric ismet limpt closed neigh open topology istopology re_compl re_subset re_universe re_null re_intersect re_union re_Union psum superadmissible tailadmissible admissible CASEWISE PCROSS vector mktybit1 _100531 _dest_tybit1 _mk_tybit1 mktybit0 _100512 _dest_tybit0 _mk_tybit0 dest_finite_prod mk_finite_prod dest_finite_diff mk_finite_diff sndcart fstcart pastecart dest_finite_sum mk_finite_sum lambda $ dest_cart mk_cart dest_finite_image finite_index dimindex polynomial_function sum nsum isum product iproduct nproduct iterato iterate support monoidal neutral .. has_sup has_inf inf sup COUNTABLE >_c >=_c =_c <_c <=_c ARBITRARY INTERSECTION_OF UNION_OF pairwise list_of_set set_of_list disjoint_union product_map cartesian_product RESTRICTION EXTENSIONAL ARB CROSS HAS_SIZE CARD ITSET FINREC REST CHOICE BIJ SURJ INJ IMAGE INFINITE FINITE SING DISJOINT PSUBSET SUBSET DELETE DIFF INTERS INTER UNIONS UNION UNIV INSERT EMPTY SETSPEC GSPEC IN real_zpow prime num_lcm num_gcd num_coprime num_mod num_divides num_of_int int_lcm int_gcd int_coprime int_mod int_divides real_mod == rem div int_pow int_min int_max int_sgn int_abs int_mul int_sub int_add int_neg int_of_num int_gt int_ge int_lt int_le real_of_int int_of_real integer DECIMAL sqrt real_sgn real_min real_max real_div real_pow real_abs real_gt real_ge real_lt real_sub real_inv real_le real_mul real_add real_neg real_of_num dest_real mk_real treal_eq treal_inv treal_le treal_mul treal_add treal_neg treal_of_num hreal_inv hreal_le hreal_mul hreal_add hreal_of_num dest_hreal mk_hreal nadd_inv nadd_rinv nadd_mul nadd_add nadd_le nadd_of_num nadd_eq dest_nadd mk_nadd is_nadd dist ASCII _22943 _dest_char _mk_char list_of_seq PAIRWISE ALLPAIRS ZIP ITLIST2 ASSOC FILTER EL MAP2 ALL2 MEM ITLIST EX ALL NULL REPLICATE BUTLAST LAST MAP LENGTH REVERSE APPEND TL HD ISO CONS NIL _dest_list _mk_list SOME NONE _dest_option _mk_option OUTR OUTL INR INL _dest_sum _mk_sum FNIL FCONS CONSTR BOTTOM _dest_rec _mk_rec ZRECSPACE ZBOT ZCONSTR INJP INJF INJA INJN NUMRIGHT NUMLEFT NUMSUM NUMSND NUMFST NUMPAIR MEASURE WF minimal MOD DIV FACT - ODD EVEN MIN MAX > >= < <= EXP * + PRE BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 322
      #|Warning: inventing type variables
      #|counter_tyvar = zz_counter:'?8
      #|counter_genvar = _160364:bool
      #|
    ),
  )
}

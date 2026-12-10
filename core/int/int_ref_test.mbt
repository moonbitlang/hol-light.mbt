// Load-fidelity test for int.ml: replays tools/ocaml_ref/int_ref.ml
// (keep in sync; refresh with tools/ocaml_ref/refresh_ref.py).

///|
using @testkit {stm, sthm}

///|
test "int matches int.ml" {
  let log = @testkit.Log::new()
  log.capture_reports()
  for
    th in [
      "simp", "theorems", "ind_defs", "class", "trivia", "canon", "meson", "firstorder",
      "metis", "thecops", "quot", "impconv", "pair", "compute", "nums", "recursion",
      "arith", "wf", "calc_num", "normalizer", "grobner", "ind_types", "lists", "realax",
      "calc_int", "realarith", "real", "calc_rat", "int",
    ] {
    log.show_theory_output(th)
  }
  log.show_theory_trace("int")
  log.capture_stdout()
  // BEGIN generated theorem list
  log.attempt("integer", () => sthm(@int.thm("integer")))
  log.attempt("is_int", () => sthm(@int.thm("is_int")))
  log.attempt("int_tybij", () => sthm(@int.thm("int_tybij")))
  log.attempt("int_abstr", () => sthm(@int.thm("int_abstr")))
  log.attempt("int_rep", () => sthm(@int.thm("int_rep")))
  log.attempt("dest_int_rep", () => sthm(@int.thm("dest_int_rep")))
  log.attempt("INTEGER_REAL_OF_INT", () => sthm(@int.thm("INTEGER_REAL_OF_INT")))
  log.attempt("int_eq", () => sthm(@int.thm("int_eq")))
  log.attempt("int_le", () => sthm(@int.thm("int_le")))
  log.attempt("int_lt", () => sthm(@int.thm("int_lt")))
  log.attempt("int_ge", () => sthm(@int.thm("int_ge")))
  log.attempt("int_gt", () => sthm(@int.thm("int_gt")))
  log.attempt("int_of_num", () => sthm(@int.thm("int_of_num")))
  log.attempt("int_of_num_th", () => sthm(@int.thm("int_of_num_th")))
  log.attempt("int_neg", () => sthm(@int.thm("int_neg")))
  log.attempt("int_neg_th", () => sthm(@int.thm("int_neg_th")))
  log.attempt("int_add", () => sthm(@int.thm("int_add")))
  log.attempt("int_add_th", () => sthm(@int.thm("int_add_th")))
  log.attempt("int_sub", () => sthm(@int.thm("int_sub")))
  log.attempt("int_sub_th", () => sthm(@int.thm("int_sub_th")))
  log.attempt("int_mul", () => sthm(@int.thm("int_mul")))
  log.attempt("int_mul_th", () => sthm(@int.thm("int_mul_th")))
  log.attempt("int_abs", () => sthm(@int.thm("int_abs")))
  log.attempt("int_abs_th", () => sthm(@int.thm("int_abs_th")))
  log.attempt("int_sgn", () => sthm(@int.thm("int_sgn")))
  log.attempt("int_sgn_th", () => sthm(@int.thm("int_sgn_th")))
  log.attempt("int_max", () => sthm(@int.thm("int_max")))
  log.attempt("int_max_th", () => sthm(@int.thm("int_max_th")))
  log.attempt("int_min", () => sthm(@int.thm("int_min")))
  log.attempt("int_min_th", () => sthm(@int.thm("int_min_th")))
  log.attempt("int_pow", () => sthm(@int.thm("int_pow")))
  log.attempt("int_pow_th", () => sthm(@int.thm("int_pow_th")))
  log.attempt("REAL_OF_INT_CLAUSES", () => sthm(@int.thm("REAL_OF_INT_CLAUSES")))
  log.attempt("INT_IMAGE", () => sthm(@int.thm("INT_IMAGE")))
  log.attempt("FORALL_INT_CASES", () => sthm(@int.thm("FORALL_INT_CASES")))
  log.attempt("EXISTS_INT_CASES", () => sthm(@int.thm("EXISTS_INT_CASES")))
  log.attempt("INT_LT_DISCRETE", () => sthm(@int.thm("INT_LT_DISCRETE")))
  log.attempt("INT_GT_DISCRETE", () => sthm(@int.thm("INT_GT_DISCRETE")))
  log.attempt("INT_ABS_0", () => sthm(@int.thm("INT_ABS_0")))
  log.attempt("INT_ABS_1", () => sthm(@int.thm("INT_ABS_1")))
  log.attempt("INT_ABS_ABS", () => sthm(@int.thm("INT_ABS_ABS")))
  log.attempt("INT_ABS_BETWEEN", () => sthm(@int.thm("INT_ABS_BETWEEN")))
  log.attempt("INT_ABS_BETWEEN1", () => sthm(@int.thm("INT_ABS_BETWEEN1")))
  log.attempt("INT_ABS_BETWEEN2", () => sthm(@int.thm("INT_ABS_BETWEEN2")))
  log.attempt("INT_ABS_BOUND", () => sthm(@int.thm("INT_ABS_BOUND")))
  log.attempt("INT_ABS_BOUNDS", () => sthm(@int.thm("INT_ABS_BOUNDS")))
  log.attempt("INT_ABS_CASES", () => sthm(@int.thm("INT_ABS_CASES")))
  log.attempt("INT_ABS_CIRCLE", () => sthm(@int.thm("INT_ABS_CIRCLE")))
  log.attempt("INT_ABS_LE", () => sthm(@int.thm("INT_ABS_LE")))
  log.attempt("INT_ABS_MUL", () => sthm(@int.thm("INT_ABS_MUL")))
  log.attempt("INT_ABS_NEG", () => sthm(@int.thm("INT_ABS_NEG")))
  log.attempt("INT_ABS_NUM", () => sthm(@int.thm("INT_ABS_NUM")))
  log.attempt("INT_ABS_NZ", () => sthm(@int.thm("INT_ABS_NZ")))
  log.attempt("INT_ABS_POS", () => sthm(@int.thm("INT_ABS_POS")))
  log.attempt("INT_ABS_POW", () => sthm(@int.thm("INT_ABS_POW")))
  log.attempt("INT_ABS_REFL", () => sthm(@int.thm("INT_ABS_REFL")))
  log.attempt("INT_ABS_SGN", () => sthm(@int.thm("INT_ABS_SGN")))
  log.attempt("INT_ABS_SIGN", () => sthm(@int.thm("INT_ABS_SIGN")))
  log.attempt("INT_ABS_SIGN2", () => sthm(@int.thm("INT_ABS_SIGN2")))
  log.attempt("INT_ABS_STILLNZ", () => sthm(@int.thm("INT_ABS_STILLNZ")))
  log.attempt("INT_ABS_SUB", () => sthm(@int.thm("INT_ABS_SUB")))
  log.attempt("INT_ABS_SUB_ABS", () => sthm(@int.thm("INT_ABS_SUB_ABS")))
  log.attempt("INT_ABS_TRIANGLE", () => sthm(@int.thm("INT_ABS_TRIANGLE")))
  log.attempt("INT_ABS_ZERO", () => sthm(@int.thm("INT_ABS_ZERO")))
  log.attempt("INT_ADD2_SUB2", () => sthm(@int.thm("INT_ADD2_SUB2")))
  log.attempt("INT_ADD_AC", () => sthm(@int.thm("INT_ADD_AC")))
  log.attempt("INT_ADD_ASSOC", () => sthm(@int.thm("INT_ADD_ASSOC")))
  log.attempt("INT_ADD_LDISTRIB", () => sthm(@int.thm("INT_ADD_LDISTRIB")))
  log.attempt("INT_ADD_LID", () => sthm(@int.thm("INT_ADD_LID")))
  log.attempt("INT_ADD_LINV", () => sthm(@int.thm("INT_ADD_LINV")))
  log.attempt("INT_ADD_RDISTRIB", () => sthm(@int.thm("INT_ADD_RDISTRIB")))
  log.attempt("INT_ADD_RID", () => sthm(@int.thm("INT_ADD_RID")))
  log.attempt("INT_ADD_RINV", () => sthm(@int.thm("INT_ADD_RINV")))
  log.attempt("INT_ADD_SUB", () => sthm(@int.thm("INT_ADD_SUB")))
  log.attempt("INT_ADD_SUB2", () => sthm(@int.thm("INT_ADD_SUB2")))
  log.attempt("INT_ADD_SYM", () => sthm(@int.thm("INT_ADD_SYM")))
  log.attempt("INT_BOUNDS_LE", () => sthm(@int.thm("INT_BOUNDS_LE")))
  log.attempt("INT_BOUNDS_LT", () => sthm(@int.thm("INT_BOUNDS_LT")))
  log.attempt("INT_DIFFSQ", () => sthm(@int.thm("INT_DIFFSQ")))
  log.attempt("INT_ENTIRE", () => sthm(@int.thm("INT_ENTIRE")))
  log.attempt("INT_EQ_ADD_LCANCEL", () => sthm(@int.thm("INT_EQ_ADD_LCANCEL")))
  log.attempt("INT_EQ_ADD_LCANCEL_0", () => {
    sthm(@int.thm("INT_EQ_ADD_LCANCEL_0"))
  })
  log.attempt("INT_EQ_ADD_RCANCEL", () => sthm(@int.thm("INT_EQ_ADD_RCANCEL")))
  log.attempt("INT_EQ_ADD_RCANCEL_0", () => {
    sthm(@int.thm("INT_EQ_ADD_RCANCEL_0"))
  })
  log.attempt("INT_EQ_IMP_LE", () => sthm(@int.thm("INT_EQ_IMP_LE")))
  log.attempt("INT_EQ_LCANCEL_IMP", () => sthm(@int.thm("INT_EQ_LCANCEL_IMP")))
  log.attempt("INT_EQ_MUL_LCANCEL", () => sthm(@int.thm("INT_EQ_MUL_LCANCEL")))
  log.attempt("INT_EQ_MUL_RCANCEL", () => sthm(@int.thm("INT_EQ_MUL_RCANCEL")))
  log.attempt("INT_EQ_NEG2", () => sthm(@int.thm("INT_EQ_NEG2")))
  log.attempt("INT_EQ_RCANCEL_IMP", () => sthm(@int.thm("INT_EQ_RCANCEL_IMP")))
  log.attempt("INT_EQ_SGN_ABS", () => sthm(@int.thm("INT_EQ_SGN_ABS")))
  log.attempt("INT_EQ_SQUARE_ABS", () => sthm(@int.thm("INT_EQ_SQUARE_ABS")))
  log.attempt("INT_EQ_SUB_LADD", () => sthm(@int.thm("INT_EQ_SUB_LADD")))
  log.attempt("INT_EQ_SUB_RADD", () => sthm(@int.thm("INT_EQ_SUB_RADD")))
  log.attempt("INT_EVENPOW_ABS", () => sthm(@int.thm("INT_EVENPOW_ABS")))
  log.attempt("INT_LET_ADD", () => sthm(@int.thm("INT_LET_ADD")))
  log.attempt("INT_LET_ADD2", () => sthm(@int.thm("INT_LET_ADD2")))
  log.attempt("INT_LET_ANTISYM", () => sthm(@int.thm("INT_LET_ANTISYM")))
  log.attempt("INT_LET_TOTAL", () => sthm(@int.thm("INT_LET_TOTAL")))
  log.attempt("INT_LET_TRANS", () => sthm(@int.thm("INT_LET_TRANS")))
  log.attempt("INT_LE_01", () => sthm(@int.thm("INT_LE_01")))
  log.attempt("INT_LE_ADD", () => sthm(@int.thm("INT_LE_ADD")))
  log.attempt("INT_LE_ADD2", () => sthm(@int.thm("INT_LE_ADD2")))
  log.attempt("INT_LE_ADDL", () => sthm(@int.thm("INT_LE_ADDL")))
  log.attempt("INT_LE_ADDR", () => sthm(@int.thm("INT_LE_ADDR")))
  log.attempt("INT_LE_ANTISYM", () => sthm(@int.thm("INT_LE_ANTISYM")))
  log.attempt("INT_LE_DOUBLE", () => sthm(@int.thm("INT_LE_DOUBLE")))
  log.attempt("INT_LE_LADD", () => sthm(@int.thm("INT_LE_LADD")))
  log.attempt("INT_LE_LADD_IMP", () => sthm(@int.thm("INT_LE_LADD_IMP")))
  log.attempt("INT_LE_LCANCEL_IMP", () => sthm(@int.thm("INT_LE_LCANCEL_IMP")))
  log.attempt("INT_LE_LMUL", () => sthm(@int.thm("INT_LE_LMUL")))
  log.attempt("INT_LE_LMUL_EQ", () => sthm(@int.thm("INT_LE_LMUL_EQ")))
  log.attempt("INT_LE_LNEG", () => sthm(@int.thm("INT_LE_LNEG")))
  log.attempt("INT_LE_LT", () => sthm(@int.thm("INT_LE_LT")))
  log.attempt("INT_LE_MAX", () => sthm(@int.thm("INT_LE_MAX")))
  log.attempt("INT_LE_MIN", () => sthm(@int.thm("INT_LE_MIN")))
  log.attempt("INT_LE_MUL", () => sthm(@int.thm("INT_LE_MUL")))
  log.attempt("INT_LE_MUL2", () => sthm(@int.thm("INT_LE_MUL2")))
  log.attempt("INT_LE_MUL_EQ", () => sthm(@int.thm("INT_LE_MUL_EQ")))
  log.attempt("INT_LE_NEG2", () => sthm(@int.thm("INT_LE_NEG2")))
  log.attempt("INT_LE_NEGL", () => sthm(@int.thm("INT_LE_NEGL")))
  log.attempt("INT_LE_NEGR", () => sthm(@int.thm("INT_LE_NEGR")))
  log.attempt("INT_LE_NEGTOTAL", () => sthm(@int.thm("INT_LE_NEGTOTAL")))
  log.attempt("INT_LE_POW2", () => sthm(@int.thm("INT_LE_POW2")))
  log.attempt("INT_LE_POW_2", () => sthm(@int.thm("INT_LE_POW_2")))
  log.attempt("INT_LE_RADD", () => sthm(@int.thm("INT_LE_RADD")))
  log.attempt("INT_LE_RCANCEL_IMP", () => sthm(@int.thm("INT_LE_RCANCEL_IMP")))
  log.attempt("INT_LE_REFL", () => sthm(@int.thm("INT_LE_REFL")))
  log.attempt("INT_LE_RMUL", () => sthm(@int.thm("INT_LE_RMUL")))
  log.attempt("INT_LE_RMUL_EQ", () => sthm(@int.thm("INT_LE_RMUL_EQ")))
  log.attempt("INT_LE_RNEG", () => sthm(@int.thm("INT_LE_RNEG")))
  log.attempt("INT_LE_SQUARE", () => sthm(@int.thm("INT_LE_SQUARE")))
  log.attempt("INT_LE_SQUARE_ABS", () => sthm(@int.thm("INT_LE_SQUARE_ABS")))
  log.attempt("INT_LE_SUB_LADD", () => sthm(@int.thm("INT_LE_SUB_LADD")))
  log.attempt("INT_LE_SUB_RADD", () => sthm(@int.thm("INT_LE_SUB_RADD")))
  log.attempt("INT_LE_TOTAL", () => sthm(@int.thm("INT_LE_TOTAL")))
  log.attempt("INT_LE_TRANS", () => sthm(@int.thm("INT_LE_TRANS")))
  log.attempt("INT_LNEG_UNIQ", () => sthm(@int.thm("INT_LNEG_UNIQ")))
  log.attempt("INT_LTE_ADD", () => sthm(@int.thm("INT_LTE_ADD")))
  log.attempt("INT_LTE_ADD2", () => sthm(@int.thm("INT_LTE_ADD2")))
  log.attempt("INT_LTE_ANTISYM", () => sthm(@int.thm("INT_LTE_ANTISYM")))
  log.attempt("INT_LTE_TOTAL", () => sthm(@int.thm("INT_LTE_TOTAL")))
  log.attempt("INT_LTE_TRANS", () => sthm(@int.thm("INT_LTE_TRANS")))
  log.attempt("INT_LT_01", () => sthm(@int.thm("INT_LT_01")))
  log.attempt("INT_LT_ADD", () => sthm(@int.thm("INT_LT_ADD")))
  log.attempt("INT_LT_ADD1", () => sthm(@int.thm("INT_LT_ADD1")))
  log.attempt("INT_LT_ADD2", () => sthm(@int.thm("INT_LT_ADD2")))
  log.attempt("INT_LT_ADDL", () => sthm(@int.thm("INT_LT_ADDL")))
  log.attempt("INT_LT_ADDNEG", () => sthm(@int.thm("INT_LT_ADDNEG")))
  log.attempt("INT_LT_ADDNEG2", () => sthm(@int.thm("INT_LT_ADDNEG2")))
  log.attempt("INT_LT_ADDR", () => sthm(@int.thm("INT_LT_ADDR")))
  log.attempt("INT_LT_ADD_SUB", () => sthm(@int.thm("INT_LT_ADD_SUB")))
  log.attempt("INT_LT_ANTISYM", () => sthm(@int.thm("INT_LT_ANTISYM")))
  log.attempt("INT_LT_GT", () => sthm(@int.thm("INT_LT_GT")))
  log.attempt("INT_LT_IMP_LE", () => sthm(@int.thm("INT_LT_IMP_LE")))
  log.attempt("INT_LT_IMP_NE", () => sthm(@int.thm("INT_LT_IMP_NE")))
  log.attempt("INT_LT_LADD", () => sthm(@int.thm("INT_LT_LADD")))
  log.attempt("INT_LT_LADD_IMP", () => sthm(@int.thm("INT_LT_LADD_IMP")))
  log.attempt("INT_LT_LCANCEL_IMP", () => sthm(@int.thm("INT_LT_LCANCEL_IMP")))
  log.attempt("INT_LT_LE", () => sthm(@int.thm("INT_LT_LE")))
  log.attempt("INT_LT_LMUL", () => sthm(@int.thm("INT_LT_LMUL")))
  log.attempt("INT_LT_LMUL_EQ", () => sthm(@int.thm("INT_LT_LMUL_EQ")))
  log.attempt("INT_LT_LNEG", () => sthm(@int.thm("INT_LT_LNEG")))
  log.attempt("INT_LT_MAX", () => sthm(@int.thm("INT_LT_MAX")))
  log.attempt("INT_LT_MIN", () => sthm(@int.thm("INT_LT_MIN")))
  log.attempt("INT_LT_MUL", () => sthm(@int.thm("INT_LT_MUL")))
  log.attempt("INT_LT_MUL2", () => sthm(@int.thm("INT_LT_MUL2")))
  log.attempt("INT_LT_MUL_EQ", () => sthm(@int.thm("INT_LT_MUL_EQ")))
  log.attempt("INT_LT_NEG2", () => sthm(@int.thm("INT_LT_NEG2")))
  log.attempt("INT_LT_NEGTOTAL", () => sthm(@int.thm("INT_LT_NEGTOTAL")))
  log.attempt("INT_LT_POW2", () => sthm(@int.thm("INT_LT_POW2")))
  log.attempt("INT_LT_POW_2", () => sthm(@int.thm("INT_LT_POW_2")))
  log.attempt("INT_LT_RADD", () => sthm(@int.thm("INT_LT_RADD")))
  log.attempt("INT_LT_RCANCEL_IMP", () => sthm(@int.thm("INT_LT_RCANCEL_IMP")))
  log.attempt("INT_LT_REFL", () => sthm(@int.thm("INT_LT_REFL")))
  log.attempt("INT_LT_RMUL", () => sthm(@int.thm("INT_LT_RMUL")))
  log.attempt("INT_LT_RMUL_EQ", () => sthm(@int.thm("INT_LT_RMUL_EQ")))
  log.attempt("INT_LT_RNEG", () => sthm(@int.thm("INT_LT_RNEG")))
  log.attempt("INT_LT_SQUARE", () => sthm(@int.thm("INT_LT_SQUARE")))
  log.attempt("INT_LT_SQUARE_ABS", () => sthm(@int.thm("INT_LT_SQUARE_ABS")))
  log.attempt("INT_LT_SUB_LADD", () => sthm(@int.thm("INT_LT_SUB_LADD")))
  log.attempt("INT_LT_SUB_RADD", () => sthm(@int.thm("INT_LT_SUB_RADD")))
  log.attempt("INT_LT_TOTAL", () => sthm(@int.thm("INT_LT_TOTAL")))
  log.attempt("INT_LT_TRANS", () => sthm(@int.thm("INT_LT_TRANS")))
  log.attempt("INT_MAX_ACI", () => sthm(@int.thm("INT_MAX_ACI")))
  log.attempt("INT_MAX_ASSOC", () => sthm(@int.thm("INT_MAX_ASSOC")))
  log.attempt("INT_MAX_LE", () => sthm(@int.thm("INT_MAX_LE")))
  log.attempt("INT_MAX_LT", () => sthm(@int.thm("INT_MAX_LT")))
  log.attempt("INT_MAX_MAX", () => sthm(@int.thm("INT_MAX_MAX")))
  log.attempt("INT_MAX_MIN", () => sthm(@int.thm("INT_MAX_MIN")))
  log.attempt("INT_MAX_SYM", () => sthm(@int.thm("INT_MAX_SYM")))
  log.attempt("INT_MIN_ACI", () => sthm(@int.thm("INT_MIN_ACI")))
  log.attempt("INT_MIN_ASSOC", () => sthm(@int.thm("INT_MIN_ASSOC")))
  log.attempt("INT_MIN_LE", () => sthm(@int.thm("INT_MIN_LE")))
  log.attempt("INT_MIN_LT", () => sthm(@int.thm("INT_MIN_LT")))
  log.attempt("INT_MIN_MAX", () => sthm(@int.thm("INT_MIN_MAX")))
  log.attempt("INT_MIN_MIN", () => sthm(@int.thm("INT_MIN_MIN")))
  log.attempt("INT_MIN_SYM", () => sthm(@int.thm("INT_MIN_SYM")))
  log.attempt("INT_MUL_2", () => sthm(@int.thm("INT_MUL_2")))
  log.attempt("INT_MUL_AC", () => sthm(@int.thm("INT_MUL_AC")))
  log.attempt("INT_MUL_ASSOC", () => sthm(@int.thm("INT_MUL_ASSOC")))
  log.attempt("INT_MUL_LID", () => sthm(@int.thm("INT_MUL_LID")))
  log.attempt("INT_MUL_LNEG", () => sthm(@int.thm("INT_MUL_LNEG")))
  log.attempt("INT_MUL_LZERO", () => sthm(@int.thm("INT_MUL_LZERO")))
  log.attempt("INT_MUL_POS_LE", () => sthm(@int.thm("INT_MUL_POS_LE")))
  log.attempt("INT_MUL_POS_LT", () => sthm(@int.thm("INT_MUL_POS_LT")))
  log.attempt("INT_MUL_RID", () => sthm(@int.thm("INT_MUL_RID")))
  log.attempt("INT_MUL_RNEG", () => sthm(@int.thm("INT_MUL_RNEG")))
  log.attempt("INT_MUL_RZERO", () => sthm(@int.thm("INT_MUL_RZERO")))
  log.attempt("INT_MUL_SYM", () => sthm(@int.thm("INT_MUL_SYM")))
  log.attempt("INT_NEG_0", () => sthm(@int.thm("INT_NEG_0")))
  log.attempt("INT_NEG_ADD", () => sthm(@int.thm("INT_NEG_ADD")))
  log.attempt("INT_NEG_EQ", () => sthm(@int.thm("INT_NEG_EQ")))
  log.attempt("INT_NEG_EQ_0", () => sthm(@int.thm("INT_NEG_EQ_0")))
  log.attempt("INT_NEG_GE0", () => sthm(@int.thm("INT_NEG_GE0")))
  log.attempt("INT_NEG_GT0", () => sthm(@int.thm("INT_NEG_GT0")))
  log.attempt("INT_NEG_LE0", () => sthm(@int.thm("INT_NEG_LE0")))
  log.attempt("INT_NEG_LMUL", () => sthm(@int.thm("INT_NEG_LMUL")))
  log.attempt("INT_NEG_LT0", () => sthm(@int.thm("INT_NEG_LT0")))
  log.attempt("INT_NEG_MINUS1", () => sthm(@int.thm("INT_NEG_MINUS1")))
  log.attempt("INT_NEG_MUL2", () => sthm(@int.thm("INT_NEG_MUL2")))
  log.attempt("INT_NEG_NEG", () => sthm(@int.thm("INT_NEG_NEG")))
  log.attempt("INT_NEG_RMUL", () => sthm(@int.thm("INT_NEG_RMUL")))
  log.attempt("INT_NEG_SUB", () => sthm(@int.thm("INT_NEG_SUB")))
  log.attempt("INT_NOT_EQ", () => sthm(@int.thm("INT_NOT_EQ")))
  log.attempt("INT_NOT_LE", () => sthm(@int.thm("INT_NOT_LE")))
  log.attempt("INT_NOT_LT", () => sthm(@int.thm("INT_NOT_LT")))
  log.attempt("INT_OF_NUM_ADD", () => sthm(@int.thm("INT_OF_NUM_ADD")))
  log.attempt("INT_OF_NUM_CLAUSES", () => sthm(@int.thm("INT_OF_NUM_CLAUSES")))
  log.attempt("INT_OF_NUM_EQ", () => sthm(@int.thm("INT_OF_NUM_EQ")))
  log.attempt("INT_OF_NUM_GE", () => sthm(@int.thm("INT_OF_NUM_GE")))
  log.attempt("INT_OF_NUM_GT", () => sthm(@int.thm("INT_OF_NUM_GT")))
  log.attempt("INT_OF_NUM_LE", () => sthm(@int.thm("INT_OF_NUM_LE")))
  log.attempt("INT_OF_NUM_LT", () => sthm(@int.thm("INT_OF_NUM_LT")))
  log.attempt("INT_OF_NUM_MAX", () => sthm(@int.thm("INT_OF_NUM_MAX")))
  log.attempt("INT_OF_NUM_MIN", () => sthm(@int.thm("INT_OF_NUM_MIN")))
  log.attempt("INT_OF_NUM_MOD", () => sthm(@int.thm("INT_OF_NUM_MOD")))
  log.attempt("INT_OF_NUM_MUL", () => sthm(@int.thm("INT_OF_NUM_MUL")))
  log.attempt("INT_OF_NUM_POW", () => sthm(@int.thm("INT_OF_NUM_POW")))
  log.attempt("INT_OF_NUM_SUB", () => sthm(@int.thm("INT_OF_NUM_SUB")))
  log.attempt("INT_OF_NUM_SUB_CASES", () => {
    sthm(@int.thm("INT_OF_NUM_SUB_CASES"))
  })
  log.attempt("INT_OF_NUM_SUC", () => sthm(@int.thm("INT_OF_NUM_SUC")))
  log.attempt("INT_POS", () => sthm(@int.thm("INT_POS")))
  log.attempt("INT_POS_EQ_SQUARE", () => sthm(@int.thm("INT_POS_EQ_SQUARE")))
  log.attempt("INT_POS_NZ", () => sthm(@int.thm("INT_POS_NZ")))
  log.attempt("INT_POW2_ABS", () => sthm(@int.thm("INT_POW2_ABS")))
  log.attempt("INT_POW_1", () => sthm(@int.thm("INT_POW_1")))
  log.attempt("INT_POW_1_LE", () => sthm(@int.thm("INT_POW_1_LE")))
  log.attempt("INT_POW_1_LT", () => sthm(@int.thm("INT_POW_1_LT")))
  log.attempt("INT_POW_2", () => sthm(@int.thm("INT_POW_2")))
  log.attempt("INT_POW_ADD", () => sthm(@int.thm("INT_POW_ADD")))
  log.attempt("INT_POW_EQ", () => sthm(@int.thm("INT_POW_EQ")))
  log.attempt("INT_POW_EQ_0", () => sthm(@int.thm("INT_POW_EQ_0")))
  log.attempt("INT_POW_EQ_1", () => sthm(@int.thm("INT_POW_EQ_1")))
  log.attempt("INT_POW_EQ_1_IMP", () => sthm(@int.thm("INT_POW_EQ_1_IMP")))
  log.attempt("INT_POW_EQ_ABS", () => sthm(@int.thm("INT_POW_EQ_ABS")))
  log.attempt("INT_POW_EQ_EQ", () => sthm(@int.thm("INT_POW_EQ_EQ")))
  log.attempt("INT_POW_EQ_ODD", () => sthm(@int.thm("INT_POW_EQ_ODD")))
  log.attempt("INT_POW_EQ_ODD_EQ", () => sthm(@int.thm("INT_POW_EQ_ODD_EQ")))
  log.attempt("INT_POW_LBOUND", () => sthm(@int.thm("INT_POW_LBOUND")))
  log.attempt("INT_POW_LE", () => sthm(@int.thm("INT_POW_LE")))
  log.attempt("INT_POW_LE2", () => sthm(@int.thm("INT_POW_LE2")))
  log.attempt("INT_POW_LE2_ODD", () => sthm(@int.thm("INT_POW_LE2_ODD")))
  log.attempt("INT_POW_LE2_ODD_EQ", () => sthm(@int.thm("INT_POW_LE2_ODD_EQ")))
  log.attempt("INT_POW_LE2_REV", () => sthm(@int.thm("INT_POW_LE2_REV")))
  log.attempt("INT_POW_LE_1", () => sthm(@int.thm("INT_POW_LE_1")))
  log.attempt("INT_POW_LT", () => sthm(@int.thm("INT_POW_LT")))
  log.attempt("INT_POW_LT2", () => sthm(@int.thm("INT_POW_LT2")))
  log.attempt("INT_POW_LT2_ODD", () => sthm(@int.thm("INT_POW_LT2_ODD")))
  log.attempt("INT_POW_LT2_ODD_EQ", () => sthm(@int.thm("INT_POW_LT2_ODD_EQ")))
  log.attempt("INT_POW_LT2_REV", () => sthm(@int.thm("INT_POW_LT2_REV")))
  log.attempt("INT_POW_LT_1", () => sthm(@int.thm("INT_POW_LT_1")))
  log.attempt("INT_POW_MONO", () => sthm(@int.thm("INT_POW_MONO")))
  log.attempt("INT_POW_MONO_LT", () => sthm(@int.thm("INT_POW_MONO_LT")))
  log.attempt("INT_POW_MUL", () => sthm(@int.thm("INT_POW_MUL")))
  log.attempt("INT_POW_NEG", () => sthm(@int.thm("INT_POW_NEG")))
  log.attempt("INT_POW_NZ", () => sthm(@int.thm("INT_POW_NZ")))
  log.attempt("INT_POW_ONE", () => sthm(@int.thm("INT_POW_ONE")))
  log.attempt("INT_POW_POW", () => sthm(@int.thm("INT_POW_POW")))
  log.attempt("INT_POW_ZERO", () => sthm(@int.thm("INT_POW_ZERO")))
  log.attempt("INT_RNEG_UNIQ", () => sthm(@int.thm("INT_RNEG_UNIQ")))
  log.attempt("INT_SGN", () => sthm(@int.thm("INT_SGN")))
  log.attempt("INT_SGNS_EQ", () => sthm(@int.thm("INT_SGNS_EQ")))
  log.attempt("INT_SGNS_EQ_ALT", () => sthm(@int.thm("INT_SGNS_EQ_ALT")))
  log.attempt("INT_SGN_0", () => sthm(@int.thm("INT_SGN_0")))
  log.attempt("INT_SGN_ABS", () => sthm(@int.thm("INT_SGN_ABS")))
  log.attempt("INT_SGN_ABS_ALT", () => sthm(@int.thm("INT_SGN_ABS_ALT")))
  log.attempt("INT_SGN_CASES", () => sthm(@int.thm("INT_SGN_CASES")))
  log.attempt("INT_SGN_EQ", () => sthm(@int.thm("INT_SGN_EQ")))
  log.attempt("INT_SGN_EQ_INEQ", () => sthm(@int.thm("INT_SGN_EQ_INEQ")))
  log.attempt("INT_SGN_INEQS", () => sthm(@int.thm("INT_SGN_INEQS")))
  log.attempt("INT_SGN_INT_SGN", () => sthm(@int.thm("INT_SGN_INT_SGN")))
  log.attempt("INT_SGN_MUL", () => sthm(@int.thm("INT_SGN_MUL")))
  log.attempt("INT_SGN_NEG", () => sthm(@int.thm("INT_SGN_NEG")))
  log.attempt("INT_SGN_POW", () => sthm(@int.thm("INT_SGN_POW")))
  log.attempt("INT_SGN_POW_2", () => sthm(@int.thm("INT_SGN_POW_2")))
  log.attempt("INT_SOS_EQ_0", () => sthm(@int.thm("INT_SOS_EQ_0")))
  log.attempt("INT_SUB_0", () => sthm(@int.thm("INT_SUB_0")))
  log.attempt("INT_SUB_ABS", () => sthm(@int.thm("INT_SUB_ABS")))
  log.attempt("INT_SUB_ADD", () => sthm(@int.thm("INT_SUB_ADD")))
  log.attempt("INT_SUB_ADD2", () => sthm(@int.thm("INT_SUB_ADD2")))
  log.attempt("INT_SUB_LDISTRIB", () => sthm(@int.thm("INT_SUB_LDISTRIB")))
  log.attempt("INT_SUB_LE", () => sthm(@int.thm("INT_SUB_LE")))
  log.attempt("INT_SUB_LNEG", () => sthm(@int.thm("INT_SUB_LNEG")))
  log.attempt("INT_SUB_LT", () => sthm(@int.thm("INT_SUB_LT")))
  log.attempt("INT_SUB_LZERO", () => sthm(@int.thm("INT_SUB_LZERO")))
  log.attempt("INT_SUB_NEG2", () => sthm(@int.thm("INT_SUB_NEG2")))
  log.attempt("INT_SUB_RDISTRIB", () => sthm(@int.thm("INT_SUB_RDISTRIB")))
  log.attempt("INT_SUB_REFL", () => sthm(@int.thm("INT_SUB_REFL")))
  log.attempt("INT_SUB_RNEG", () => sthm(@int.thm("INT_SUB_RNEG")))
  log.attempt("INT_SUB_RZERO", () => sthm(@int.thm("INT_SUB_RZERO")))
  log.attempt("INT_SUB_SUB", () => sthm(@int.thm("INT_SUB_SUB")))
  log.attempt("INT_SUB_SUB2", () => sthm(@int.thm("INT_SUB_SUB2")))
  log.attempt("INT_SUB_TRIANGLE", () => sthm(@int.thm("INT_SUB_TRIANGLE")))
  log.attempt("INT_WLOG_LE", () => sthm(@int.thm("INT_WLOG_LE")))
  log.attempt("INT_WLOG_LT", () => sthm(@int.thm("INT_WLOG_LT")))
  log.attempt("INT_WLOG_LE_3", () => sthm(@int.thm("INT_WLOG_LE_3")))
  log.attempt("INT_FORALL_POS", () => sthm(@int.thm("INT_FORALL_POS")))
  log.attempt("INT_EXISTS_POS", () => sthm(@int.thm("INT_EXISTS_POS")))
  log.attempt("INT_FORALL_ABS", () => sthm(@int.thm("INT_FORALL_ABS")))
  log.attempt("INT_EXISTS_ABS", () => sthm(@int.thm("INT_EXISTS_ABS")))
  log.attempt("INT_POW", () => sthm(@int.thm("INT_POW")))
  log.attempt("INT_ABS", () => sthm(@int.thm("INT_ABS")))
  log.attempt("INT_GE", () => sthm(@int.thm("INT_GE")))
  log.attempt("INT_GT", () => sthm(@int.thm("INT_GT")))
  log.attempt("INT_LT", () => sthm(@int.thm("INT_LT")))
  log.attempt("INT_SUB", () => sthm(@int.thm("INT_SUB")))
  log.attempt("INT_MAX", () => sthm(@int.thm("INT_MAX")))
  log.attempt("INT_MIN", () => sthm(@int.thm("INT_MIN")))
  log.attempt("INT_OF_NUM_EXISTS", () => sthm(@int.thm("INT_OF_NUM_EXISTS")))
  log.attempt("INT_LE_DISCRETE", () => sthm(@int.thm("INT_LE_DISCRETE")))
  log.attempt("INT_LE_TRANS_LE", () => sthm(@int.thm("INT_LE_TRANS_LE")))
  log.attempt("INT_LE_TRANS_LT", () => sthm(@int.thm("INT_LE_TRANS_LT")))
  log.attempt("INT_MUL_EQ_1", () => sthm(@int.thm("INT_MUL_EQ_1")))
  log.attempt("INT_ABS_MUL_1", () => sthm(@int.thm("INT_ABS_MUL_1")))
  log.attempt("INT_WOP", () => sthm(@int.thm("INT_WOP")))
  log.attempt("INT_ARCH", () => sthm(@int.thm("INT_ARCH")))
  log.attempt("INT_DIVMOD_EXIST_0", () => sthm(@int.thm("INT_DIVMOD_EXIST_0")))
  log.attempt("INT_DIVISION_0", () => sthm(@int.thm("INT_DIVISION_0")))
  log.attempt("INT_DIVISION", () => sthm(@int.thm("INT_DIVISION")))
  log.attempt("INT_DIVISION_SIMP", () => sthm(@int.thm("INT_DIVISION_SIMP")))
  log.attempt("INT_REM_POS", () => sthm(@int.thm("INT_REM_POS")))
  log.attempt("INT_DIV_0", () => sthm(@int.thm("INT_DIV_0")))
  log.attempt("INT_REM_0", () => sthm(@int.thm("INT_REM_0")))
  log.attempt("INT_REM_POS_EQ", () => sthm(@int.thm("INT_REM_POS_EQ")))
  log.attempt("INT_REM_DIV", () => sthm(@int.thm("INT_REM_DIV")))
  log.attempt("INT_LT_REM", () => sthm(@int.thm("INT_LT_REM")))
  log.attempt("INT_LT_REM_EQ", () => sthm(@int.thm("INT_LT_REM_EQ")))
  log.attempt("cong", () => sthm(@int.thm("cong")))
  log.attempt("real_mod", () => sthm(@int.thm("real_mod")))
  log.attempt("int_divides", () => sthm(@int.thm("int_divides")))
  log.attempt("INT_DIVIDES_LE", () => sthm(@int.thm("INT_DIVIDES_LE")))
  log.attempt("int_mod", () => sthm(@int.thm("int_mod")))
  log.attempt("int_congruent", () => sthm(@int.thm("int_congruent")))
  log.attempt("INT_CONG_IMP_EQ", () => sthm(@int.thm("INT_CONG_IMP_EQ")))
  log.attempt("int_coprime", () => sthm(@int.thm("int_coprime")))
  log.attempt("INT_DIVMOD_UNIQ", () => sthm(@int.thm("INT_DIVMOD_UNIQ")))
  log.attempt("INT_DIV_UNIQ", () => sthm(@int.thm("INT_DIV_UNIQ")))
  log.attempt("INT_REM_UNIQ", () => sthm(@int.thm("INT_REM_UNIQ")))
  log.attempt("INT_DIV_LT", () => sthm(@int.thm("INT_DIV_LT")))
  log.attempt("INT_REM_LT", () => sthm(@int.thm("INT_REM_LT")))
  log.attempt("INT_DIV_RNEG", () => sthm(@int.thm("INT_DIV_RNEG")))
  log.attempt("INT_REM_RNEG", () => sthm(@int.thm("INT_REM_RNEG")))
  log.attempt("INT_REM_RABS", () => sthm(@int.thm("INT_REM_RABS")))
  log.attempt("INT_REM_REM", () => sthm(@int.thm("INT_REM_REM")))
  log.attempt("INT_REM_EQ", () => sthm(@int.thm("INT_REM_EQ")))
  log.attempt("INT_DIV_ZERO", () => sthm(@int.thm("INT_DIV_ZERO")))
  log.attempt("INT_REM_ZERO", () => sthm(@int.thm("INT_REM_ZERO")))
  log.attempt("INT_REM_EQ_0", () => sthm(@int.thm("INT_REM_EQ_0")))
  log.attempt("INT_MUL_DIV_EQ", () => sthm(@int.thm("INT_MUL_DIV_EQ")))
  log.attempt("INT_CONG_LREM", () => sthm(@int.thm("INT_CONG_LREM")))
  log.attempt("INT_CONG_RREM", () => sthm(@int.thm("INT_CONG_RREM")))
  log.attempt("INT_REM_MOD_SELF", () => sthm(@int.thm("INT_REM_MOD_SELF")))
  log.attempt("INT_REM_REM_MUL", () => sthm(@int.thm("INT_REM_REM_MUL")))
  log.attempt("INT_CONG_SOLVE_BOUNDS", () => {
    sthm(@int.thm("INT_CONG_SOLVE_BOUNDS"))
  })
  log.attempt("INT_NEG_REM", () => sthm(@int.thm("INT_NEG_REM")))
  log.attempt("INT_ADD_REM", () => sthm(@int.thm("INT_ADD_REM")))
  log.attempt("INT_SUB_REM", () => sthm(@int.thm("INT_SUB_REM")))
  log.attempt("INT_MUL_REM", () => sthm(@int.thm("INT_MUL_REM")))
  log.attempt("INT_POW_REM", () => sthm(@int.thm("INT_POW_REM")))
  log.attempt("INT_OF_NUM_DIV", () => sthm(@int.thm("INT_OF_NUM_DIV")))
  log.attempt("INT_OF_NUM_REM", () => sthm(@int.thm("INT_OF_NUM_REM")))
  log.attempt("INT_DIV_REFL", () => sthm(@int.thm("INT_DIV_REFL")))
  log.attempt("INT_REM_REFL", () => sthm(@int.thm("INT_REM_REFL")))
  log.attempt("INT_DIV_LNEG", () => sthm(@int.thm("INT_DIV_LNEG")))
  log.attempt("INT_REM_LNEG", () => sthm(@int.thm("INT_REM_LNEG")))
  log.attempt("INT_DIV_NEG2", () => sthm(@int.thm("INT_DIV_NEG2")))
  log.attempt("INT_REM_NEG2", () => sthm(@int.thm("INT_REM_NEG2")))
  log.attempt("INT_DIV_1", () => sthm(@int.thm("INT_DIV_1")))
  log.attempt("INT_REM_1", () => sthm(@int.thm("INT_REM_1")))
  log.attempt("INT_DIV_MUL", () => sthm(@int.thm("INT_DIV_MUL")))
  log.attempt("INT_REM_MUL", () => sthm(@int.thm("INT_REM_MUL")))
  log.attempt("INT_DIV_LT_EQ", () => sthm(@int.thm("INT_DIV_LT_EQ")))
  log.attempt("INT_LE_DIV_EQ", () => sthm(@int.thm("INT_LE_DIV_EQ")))
  log.attempt("INT_DIV_LE_EQ", () => sthm(@int.thm("INT_DIV_LE_EQ")))
  log.attempt("INT_LT_DIV_EQ", () => sthm(@int.thm("INT_LT_DIV_EQ")))
  log.attempt("INT_DIV_LE", () => sthm(@int.thm("INT_DIV_LE")))
  log.attempt("INT_DIV_DIV", () => sthm(@int.thm("INT_DIV_DIV")))
  log.attempt("INT_REM_MUL_REM", () => sthm(@int.thm("INT_REM_MUL_REM")))
  log.attempt("INT_DIV_EQ_0", () => sthm(@int.thm("INT_DIV_EQ_0")))
  log.attempt("INT_REM_EQ_SELF", () => sthm(@int.thm("INT_REM_EQ_SELF")))
  log.attempt("INT_REM_UNIQUE", () => sthm(@int.thm("INT_REM_UNIQUE")))
  log.attempt("INT_DIV_REM", () => sthm(@int.thm("INT_DIV_REM")))
  log.attempt("INT_REM_REM_LE", () => sthm(@int.thm("INT_REM_REM_LE")))
  log.attempt("INT_LE_DIV", () => sthm(@int.thm("INT_LE_DIV")))
  log.attempt("INT_LT_DIV", () => sthm(@int.thm("INT_LT_DIV")))
  log.attempt("INT_REM_LE_EQ", () => sthm(@int.thm("INT_REM_LE_EQ")))
  log.attempt("INT_REM_LE", () => sthm(@int.thm("INT_REM_LE")))
  log.attempt("INT_REM_MUL_ADD", () => sthm(@int.thm("INT_REM_MUL_ADD")))
  log.attempt("INT_DIV_MUL_ADD", () => sthm(@int.thm("INT_DIV_MUL_ADD")))
  log.attempt("INT_CONG_DIV2", () => sthm(@int.thm("INT_CONG_DIV2")))
  log.attempt("INT_REM_2_CASES", () => sthm(@int.thm("INT_REM_2_CASES")))
  log.attempt("NOT_INT_REM_2", () => sthm(@int.thm("NOT_INT_REM_2")))
  log.attempt("INT_REM_2_DIVIDES", () => sthm(@int.thm("INT_REM_2_DIVIDES")))
  log.attempt("INT_REM_2_EXPAND", () => sthm(@int.thm("INT_REM_2_EXPAND")))
  log.attempt("INT_REM_2_NEG", () => sthm(@int.thm("INT_REM_2_NEG")))
  log.attempt("INT_DIVIDES_DIV_SELF", () => {
    sthm(@int.thm("INT_DIVIDES_DIV_SELF"))
  })
  log.attempt("INT_DIV_BY_DIV", () => sthm(@int.thm("INT_DIV_BY_DIV")))
  log.attempt("INT_DIVIDES_DIV_DIVIDES", () => {
    sthm(@int.thm("INT_DIVIDES_DIV_DIVIDES"))
  })
  log.attempt("INT_DIVIDES_DIVIDES_DIV", () => {
    sthm(@int.thm("INT_DIVIDES_DIVIDES_DIV"))
  })
  log.attempt("INT_DIVIDES_DIVIDES_DIV_EQ", () => {
    sthm(@int.thm("INT_DIVIDES_DIVIDES_DIV_EQ"))
  })
  log.attempt("INT_2_DIVIDES_ADD", () => sthm(@int.thm("INT_2_DIVIDES_ADD")))
  log.attempt("INT_2_DIVIDES_SUB", () => sthm(@int.thm("INT_2_DIVIDES_SUB")))
  log.attempt("INT_2_DIVIDES_MUL", () => sthm(@int.thm("INT_2_DIVIDES_MUL")))
  log.attempt("INT_2_DIVIDES_POW", () => sthm(@int.thm("INT_2_DIVIDES_POW")))
  log.attempt("WF_INT_MEASURE", () => sthm(@int.thm("WF_INT_MEASURE")))
  log.attempt("WF_INT_MEASURE_2", () => sthm(@int.thm("WF_INT_MEASURE_2")))
  log.attempt("INT_GCD_EXISTS", () => sthm(@int.thm("INT_GCD_EXISTS")))
  log.attempt("INT_GCD_EXISTS_POS", () => sthm(@int.thm("INT_GCD_EXISTS_POS")))
  log.attempt("int_gcd", () => sthm(@int.thm("int_gcd")))
  log.attempt("int_lcm", () => sthm(@int.thm("int_lcm")))
  log.attempt("INT_DIVIDES_LABS", () => sthm(@int.thm("INT_DIVIDES_LABS")))
  log.attempt("INT_DIVIDES_RABS", () => sthm(@int.thm("INT_DIVIDES_RABS")))
  log.attempt("INT_DIVIDES_ABS", () => sthm(@int.thm("INT_DIVIDES_ABS")))
  log.attempt("INT_LCM_POS", () => sthm(@int.thm("INT_LCM_POS")))
  log.attempt("INT_MUL_GCD_LCM", () => sthm(@int.thm("INT_MUL_GCD_LCM")))
  log.attempt("INT_MUL_LCM_GCD", () => sthm(@int.thm("INT_MUL_LCM_GCD")))
  log.attempt("INT_DIVIDES_LCM_GCD", () => sthm(@int.thm("INT_DIVIDES_LCM_GCD")))
  log.attempt("INT_LCM_DIVIDES", () => sthm(@int.thm("INT_LCM_DIVIDES")))
  log.attempt("INT_LCM", () => sthm(@int.thm("INT_LCM")))
  log.attempt("num_of_int", () => sthm(@int.thm("num_of_int")))
  log.attempt("NUM_OF_INT_OF_NUM", () => sthm(@int.thm("NUM_OF_INT_OF_NUM")))
  log.attempt("INT_OF_NUM_OF_INT", () => sthm(@int.thm("INT_OF_NUM_OF_INT")))
  log.attempt("NUM_OF_INT", () => sthm(@int.thm("NUM_OF_INT")))
  log.attempt("NUM_OF_INT_ADD", () => sthm(@int.thm("NUM_OF_INT_ADD")))
  log.attempt("NUM_OF_INT_MUL", () => sthm(@int.thm("NUM_OF_INT_MUL")))
  log.attempt("NUM_OF_INT_POW", () => sthm(@int.thm("NUM_OF_INT_POW")))
  log.attempt("num_divides", () => sthm(@int.thm("num_divides")))
  log.attempt("num_mod", () => sthm(@int.thm("num_mod")))
  log.attempt("num_congruent", () => sthm(@int.thm("num_congruent")))
  log.attempt("num_coprime", () => sthm(@int.thm("num_coprime")))
  log.attempt("num_gcd", () => sthm(@int.thm("num_gcd")))
  log.attempt("num_lcm", () => sthm(@int.thm("num_lcm")))
  log.attempt("BINARY_INDUCT", () => sthm(@int.thm("BINARY_INDUCT")))
  log.attempt("NUM_CASES_BINARY", () => sthm(@int.thm("NUM_CASES_BINARY")))
  log.attempt("num_WF_DOWN", () => sthm(@int.thm("num_WF_DOWN")))
  log.attempt("INT_REM_REM_POW_MIN", () => sthm(@int.thm("INT_REM_REM_POW_MIN")))
  log.attempt("NUM_GCD", () => sthm(@int.thm("NUM_GCD")))
  log.attempt("NUM_LCM", () => sthm(@int.thm("NUM_LCM")))
  log.attempt("CONG", () => sthm(@int.thm("CONG")))
  log.attempt("CONG_LMOD", () => sthm(@int.thm("CONG_LMOD")))
  log.attempt("CONG_RMOD", () => sthm(@int.thm("CONG_RMOD")))
  log.attempt("CONG_DIV2", () => sthm(@int.thm("CONG_DIV2")))
  log.attempt("divides", () => sthm(@int.thm("divides")))
  log.attempt("DIVIDES_LE", () => sthm(@int.thm("DIVIDES_LE")))
  log.attempt("DIVIDES_LE_STRONG", () => sthm(@int.thm("DIVIDES_LE_STRONG")))
  log.attempt("DIVIDES_LE_IMP", () => sthm(@int.thm("DIVIDES_LE_IMP")))
  log.attempt("PROPERLY_DIVIDES_LE_IMP", () => {
    sthm(@int.thm("PROPERLY_DIVIDES_LE_IMP"))
  })
  log.attempt("DIVIDES_ANTISYM", () => sthm(@int.thm("DIVIDES_ANTISYM")))
  log.attempt("DIVIDES_ONE", () => sthm(@int.thm("DIVIDES_ONE")))
  log.attempt("DIV_ADD", () => sthm(@int.thm("DIV_ADD")))
  log.attempt("DIVIDES_MOD", () => sthm(@int.thm("DIVIDES_MOD")))
  log.attempt("DIVIDES_DIV_MULT", () => sthm(@int.thm("DIVIDES_DIV_MULT")))
  log.attempt("DIV_BY_DIV", () => sthm(@int.thm("DIV_BY_DIV")))
  log.attempt("DIVIDES_DIV_DIVIDES", () => sthm(@int.thm("DIVIDES_DIV_DIVIDES")))
  log.attempt("DIVIDES_DIV_SELF", () => sthm(@int.thm("DIVIDES_DIV_SELF")))
  log.attempt("DIVIDES_DIVIDES_DIV", () => sthm(@int.thm("DIVIDES_DIVIDES_DIV")))
  log.attempt("DIVIDES_DIVIDES_DIV_EQ", () => {
    sthm(@int.thm("DIVIDES_DIVIDES_DIV_EQ"))
  })
  log.attempt("DIVIDES_DIVIDES_DIV_IMP", () => {
    sthm(@int.thm("DIVIDES_DIVIDES_DIV_IMP"))
  })
  log.attempt("MULT_DIV", () => sthm(@int.thm("MULT_DIV")))
  log.attempt("COPRIME_LMOD", () => sthm(@int.thm("COPRIME_LMOD")))
  log.attempt("COPRIME_RMOD", () => sthm(@int.thm("COPRIME_RMOD")))
  log.attempt("INT_CONG_NUM_EXISTS", () => sthm(@int.thm("INT_CONG_NUM_EXISTS")))
  log.attempt("GCD", () => sthm(@int.thm("GCD")))
  log.attempt("coprime", () => sthm(@int.thm("coprime")))
  log.attempt("prime", () => sthm(@int.thm("prime")))
  log.attempt("ONE_OR_PRIME", () => sthm(@int.thm("ONE_OR_PRIME")))
  log.attempt("ONE_OR_PRIME_DIVIDES_OR_COPRIME", () => {
    sthm(@int.thm("ONE_OR_PRIME_DIVIDES_OR_COPRIME"))
  })
  log.attempt("PRIME_COPRIME_EQ_NONDIVISIBLE", () => {
    sthm(@int.thm("PRIME_COPRIME_EQ_NONDIVISIBLE"))
  })
  log.attempt("ZERO_ONE_OR_PRIME_DIVPROD", () => {
    sthm(@int.thm("ZERO_ONE_OR_PRIME_DIVPROD"))
  })
  log.attempt("ZERO_ONE_OR_PRIME", () => sthm(@int.thm("ZERO_ONE_OR_PRIME")))
  log.attempt("real_zpow", () => sthm(@int.thm("real_zpow")))
  log.attempt("REAL_POW_ZPOW", () => sthm(@int.thm("REAL_POW_ZPOW")))
  log.attempt("REAL_ZPOW_NUM", () => sthm(@int.thm("REAL_ZPOW_NUM")))
  log.attempt("REAL_ZPOW_0", () => sthm(@int.thm("REAL_ZPOW_0")))
  log.attempt("REAL_ZPOW_1", () => sthm(@int.thm("REAL_ZPOW_1")))
  log.attempt("REAL_ZPOW_2", () => sthm(@int.thm("REAL_ZPOW_2")))
  log.attempt("REAL_ZPOW_ONE", () => sthm(@int.thm("REAL_ZPOW_ONE")))
  log.attempt("REAL_ZPOW_NEG", () => sthm(@int.thm("REAL_ZPOW_NEG")))
  log.attempt("REAL_ZPOW_MINUS1", () => sthm(@int.thm("REAL_ZPOW_MINUS1")))
  log.attempt("REAL_ZPOW_ZERO", () => sthm(@int.thm("REAL_ZPOW_ZERO")))
  log.attempt("REAL_ZPOW_POW", () => sthm(@int.thm("REAL_ZPOW_POW")))
  log.attempt("REAL_INV_ZPOW", () => sthm(@int.thm("REAL_INV_ZPOW")))
  log.attempt("REAL_ZPOW_INV", () => sthm(@int.thm("REAL_ZPOW_INV")))
  log.attempt("REAL_ZPOW_ZPOW", () => sthm(@int.thm("REAL_ZPOW_ZPOW")))
  log.attempt("REAL_ZPOW_MUL", () => sthm(@int.thm("REAL_ZPOW_MUL")))
  log.attempt("REAL_ZPOW_DIV", () => sthm(@int.thm("REAL_ZPOW_DIV")))
  log.attempt("REAL_ZPOW_ADD", () => sthm(@int.thm("REAL_ZPOW_ADD")))
  log.attempt("REAL_ZPOW_SUB", () => sthm(@int.thm("REAL_ZPOW_SUB")))
  log.attempt("REAL_ZPOW_LE", () => sthm(@int.thm("REAL_ZPOW_LE")))
  log.attempt("REAL_ZPOW_LT", () => sthm(@int.thm("REAL_ZPOW_LT")))
  log.attempt("REAL_ZPOW_EQ_0", () => sthm(@int.thm("REAL_ZPOW_EQ_0")))
  log.attempt("REAL_ABS_ZPOW", () => sthm(@int.thm("REAL_ABS_ZPOW")))
  log.attempt("REAL_SGN_ZPOW", () => sthm(@int.thm("REAL_SGN_ZPOW")))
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
  log.attempt("int_arith", () => {
    sthm(@int.int_arith(tm("(x : Int) < (y : Int) → x + int_of_num(1) <= y")))
  })
  log.attempt("int_reduce", () => {
    sthm(
      @int.int_reduce_conv(
        tm(
          "div(-int_of_num(7), int_of_num(2)) + rem(int_of_num(17), int_of_num(5))",
        ),
      ),
    )
  })
  log.attempt("int_ring", () => {
    sthm(
      @int.int_ring(
        tm(
          "pow((x : Int) + (y : Int), 2) == pow(x, 2) + (int_of_num(2) * (x * y) + pow(y, 2))",
        ),
      ),
    )
  })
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
      #|int quotations (625):
      #|  (integer : (Real) -> Bool)((x : Real)) == (\226\136\131 n : Num, abs(x) == real_of_num(n))
      #|  integer((x : Real)) == (\226\136\131 n : Num, x == real_of_num(n) || x == -real_of_num(n))
      #|  real_of_num(0)
      #|  \226\136\131 x : Real, integer(x)
      #|  \226\136\128 i : Int, \226\136\131 n : Num, real_of_int(i) == real_of_num(n) || real_of_int(i) == -real_of_num(n)
      #|  \226\136\128 x : Int, integer(real_of_int(x))
      #|  int_of_real
      #|  \226\136\128 x : Int, \226\136\128 y : Int, (x == y) == (real_of_int(x) == real_of_int(y))
      #|  (int_of_num : (Num) -> Int)
      #|  (int_min : (Int, Int) -> Int)
      #|  (int_max : (Int, Int) -> Int)
      #|  (int_abs : (Int) -> Int)
      #|  (int_pow : (Int, Num) -> Int)
      #|  (int_neg : (Int) -> Int)
      #|  (int_ge : (Int, Int) -> Bool)
      #|  (int_gt : (Int, Int) -> Bool)
      #|  (int_le : (Int, Int) -> Bool)
      #|  (int_lt : (Int, Int) -> Bool)
      #|  (int_mul : (Int, Int) -> Int)
      #|  (int_sub : (Int, Int) -> Int)
      #|  (int_add : (Int, Int) -> Int)
      #|  (int_le : (Int, Int) -> Bool)((x : Int), (y : Int)) == (real_of_int(x) <= real_of_int(y))
      #|  (int_lt : (Int, Int) -> Bool)((x : Int), (y : Int)) == (real_of_int(x) < real_of_int(y))
      #|  (int_ge : (Int, Int) -> Bool)((x : Int), (y : Int)) == (real_of_int(x) >= real_of_int(y))
      #|  (int_gt : (Int, Int) -> Bool)((x : Int), (y : Int)) == (real_of_int(x) > real_of_int(y))
      #|  (int_of_num : (Num) -> Int)((n : Num)) == int_of_real(real_of_num(n))
      #|  \226\136\128 n : Num, real_of_int(int_of_num(n)) == real_of_num(n)
      #|  (int_neg : (Int) -> Int)((i : Int)) == int_of_real(-real_of_int(i))
      #|  (x : Int)
      #|  \226\136\128 x : Int, real_of_int(int_neg(x)) == -real_of_int(x)
      #|  (int_add : (Int, Int) -> Int)((x : Int), (y : Int)) == int_of_real(real_of_int(x) + real_of_int(y))
      #|  (d : Num)
      #|  (d : Num)
      #|  (n : Num)
      #|  (m : Num)
      #|  (y : Int)
      #|  (n : Num)
      #|  (x : Int)
      #|  (m : Num)
      #|  \226\136\128 x : Int, \226\136\128 y : Int, real_of_int(x + y) == real_of_int(x) + real_of_int(y)
      #|  (int_sub : (Int, Int) -> Int)((x : Int), (y : Int)) == int_of_real(real_of_int(x) - real_of_int(y))
      #|  \226\136\128 x : Int, \226\136\128 y : Int, real_of_int(x - y) == real_of_int(x) - real_of_int(y)
      #|  (int_mul : (Int, Int) -> Int)((x : Int), (y : Int)) == int_of_real(real_of_int(x) * real_of_int(y))
      #|  (y : Int)
      #|  (n : Num)
      #|  (x : Int)
      #|  (m : Num)
      #|  \226\136\128 x : Int, \226\136\128 y : Int, real_of_int(x * y) == real_of_int(x) * real_of_int(y)
      #|  (int_abs : (Int) -> Int)((x : Int)) == int_of_real(abs(real_of_int(x)))
      #|  \226\136\128 x : Int, real_of_int(int_abs(x)) == abs(real_of_int(x))
      #|  (int_sgn : (Int) -> Int)((x : Int)) == int_of_real(real_sgn(real_of_int(x)))
      #|  \226\136\128 x : Int, real_of_int(int_sgn(x)) == real_sgn(real_of_int(x))
      #|  (int_max : (Int, Int) -> Int)((x : Int), (y : Int)) == int_of_real(max(real_of_int(x), real_of_int(y)))
      #|  \226\136\128 x : Int, \226\136\128 y : Int, real_of_int(max(x, y)) == max(real_of_int(x), real_of_int(y))
      #|  (int_min : (Int, Int) -> Int)((x : Int), (y : Int)) == int_of_real(min(real_of_int(x), real_of_int(y)))
      #|  \226\136\128 x : Int, \226\136\128 y : Int, real_of_int(min(x, y)) == min(real_of_int(x), real_of_int(y))
      #|  (int_pow : (Int, Num) -> Int)((x : Int), (n : Num)) == int_of_real(pow(real_of_int(x), n))
      #|  \226\136\128 x : Int, \226\136\128 n : Num, real_of_int(int_pow(x, n)) == pow(real_of_int(x), n)
      #|  (\226\136\128 x : Int, \226\136\128 y : Int, (real_of_int(x) == real_of_int(y)) == (x == y)) && (\226\136\128 x : Int, \226\136\128 y : Int, (real_of_int(x) >= real_of_int(y)) == (x >= y)) && (\226\136\128 x : Int, \226\136\128 y : Int, (real_of_int(x) > real_of_int(y)) == (x > y)) && (\226\136\128 x : Int, \226\136\128 y : Int, (real_of_int(x) <= real_of_int(y)) == (x <= y)) && (\226\136\128 x : Int, \226\136\128 y : Int, (real_of_int(x) < real_of_int(y)) == (x < y)) && (\226\136\128 x : Int, \226\136\128 y : Int, max(real_of_int(x), real_of_int(y)) == real_of_int(max(x, y))) && (\226\136\128 x : Int, \226\136\128 y : Int, min(real_of_int(x), real_of_int(y)) == real_of_int(min(x, y))) && (\226\136\128 n : Num, real_of_num(n) == real_of_int(int_of_num(n))) && (\226\136\128 x : Int, -real_of_int(x) == real_of_int(-x)) && (\226\136\128 x : Int, abs(real_of_int(x)) == real_of_int(abs(x))) && (\226\136\128 x : Int, \226\136\128 y : Int, max(real_of_int(x), real_of_int(y)) == real_of_int(max(x, y))) && (\226\136\128 x : Int, \226\136\128 y : Int, min(real_of_int(x), real_of_int(y)) == real_of_int(min(x, y))) && (\226\136\128 x : Int, real_sgn(real_of_int(x)) == real_of_int(int_sgn(x))) && (\226\136\128 x : Int, \226\136\128 y : Int, real_of_int(x) + real_of_int(y) == real_of_int(x + y)) && (\226\136\128 x : Int, \226\136\128 y : Int, real_of_int(x) - real_of_int(y) == real_of_int(x - y)) && (\226\136\128 x : Int, \226\136\128 y : Int, real_of_int(x) * real_of_int(y) == real_of_int(x * y)) && (\226\136\128 x : Int, \226\136\128 n : Num, pow(real_of_int(x), n) == real_of_int(pow(x, n)))
      #|  (n : Num)
      #|  int_of_real
      #|  (x : Int)
      #|  (n : Num)
      #|  \226\136\128 x : Int, (\226\136\131 n : Num, x == int_of_num(n)) || (\226\136\131 n : Num, x == int_neg(int_of_num(n)))
      #|  \226\136\128 P : (Int) -> Bool, (\226\136\128 x : Int, P(x)) == ((\226\136\128 n : Num, P(int_of_num(n))) && (\226\136\128 n : Num, P(-int_of_num(n))))
      #|  \226\136\128 P : (Int) -> Bool, (\226\136\131 x : Int, P(x)) == ((\226\136\131 n : Num, P(int_of_num(n))) || (\226\136\131 n : Num, P(-int_of_num(n))))
      #|  SUC(0)
      #|  (y : Int)
      #|  (n : Num)
      #|  (x : Int)
      #|  (m : Num)
      #|  \226\136\128 x : Int, \226\136\128 y : Int, int_lt(x, y) == int_le(int_add(x, int_of_num(1)), y)
      #|  \226\136\128 x : Int, \226\136\128 y : Int, int_gt(x, y) == int_ge(x, int_add(y, int_of_num(1)))
      #|  int_of_num
      #|  int_neg
      #|  real_of_int
      #|  :Real
      #|  :Int
      #|  real_of_int(if (b : Bool) { (x : Int) } else { (y : Int) }) == (if b { real_of_int(x) } else { real_of_int(y) })
      #|  (\226\136\128 x : Int, \226\136\128 y : Int, (P : (Int, Int) -> Bool)(x, y) == P(y, x)) && (\226\136\128 x : Int, \226\136\128 y : Int, x <= y \226\134\146 P(x, y)) \226\134\146 (\226\136\128 x : Int, \226\136\128 y : Int, P(x, y))
      #|  (\226\136\128 x : Int, (P : (Int, Int) -> Bool)(x, x)) && (\226\136\128 x : Int, \226\136\128 y : Int, P(x, y) == P(y, x)) && (\226\136\128 x : Int, \226\136\128 y : Int, x < y \226\134\146 P(x, y)) \226\134\146 (\226\136\128 x : Int, \226\136\128 y : Int, P(x, y))
      #|  \226\136\128 P : (Int, Int, Int) -> Bool, (\226\136\128 x : Int, \226\136\128 y : Int, \226\136\128 z : Int, P(x, y, z) \226\134\146 P(y, x, z) && P(x, z, y)) && (\226\136\128 x : Int, \226\136\128 y : Int, \226\136\128 z : Int, x <= y && y <= z \226\134\146 P(x, y, z)) \226\134\146 (\226\136\128 x : Int, \226\136\128 y : Int, \226\136\128 z : Int, P(x, y, z))
      #|  (i : Int)
      #|  \226\136\128 P : (Int) -> Bool, (\226\136\128 n : Num, P(int_of_num(n))) == (\226\136\128 i : Int, int_le(int_of_num(0), i) \226\134\146 P(i))
      #|  ((p : Bool) == (q : Bool)) == (!p == !q)
      #|  \226\136\128 P : (Int) -> Bool, (\226\136\131 n : Num, P(int_of_num(n))) == (\226\136\131 i : Int, int_le(int_of_num(0), i) && P(i))
      #|  \226\136\128 P : (Int) -> Bool, (\226\136\128 n : Num, P(int_of_num(n))) == (\226\136\128 x : Int, P(int_abs(x)))
      #|  ((p : Bool) == (q : Bool)) == (!p == !q)
      #|  \226\136\128 P : (Int) -> Bool, (\226\136\131 n : Num, P(int_of_num(n))) == (\226\136\131 x : Int, P(int_abs(x)))
      #|  pow((x : Int), 0) == int_of_num(1) && (\226\136\128 n : Num, pow(x, SUC(n)) == x * pow(x, n))
      #|  (x : Real)
      #|  \226\136\128 x : Int, int_abs(x) == (if int_le(int_of_num(0), x) { x } else { int_neg(x) })
      #|  \226\136\128 x : Int, \226\136\128 y : Int, int_ge(x, y) == int_le(y, x)
      #|  \226\136\128 x : Int, \226\136\128 y : Int, int_gt(x, y) == int_lt(y, x)
      #|  \226\136\128 x : Int, \226\136\128 y : Int, int_lt(x, y) == !int_le(y, x)
      #|  !((x : Int) <= (y : Int)) == (y + int_of_num(1) <= x) && !(x < y) == (y <= x) && !(x == y) == (x + int_of_num(1) <= y || y + int_of_num(1) <= x) && (x < y) == (x + int_of_num(1) <= y)
      #|  op_bslash_slash
      #|  (p : Bool)
      #|  op_tilde
      #|  \226\136\128 x : Int, \226\136\128 y : Int, int_sub(x, y) == int_add(x, int_neg(y))
      #|  \226\136\128 x : Int, \226\136\128 y : Int, int_max(x, y) == (if int_le(x, y) { y } else { x })
      #|  \226\136\128 x : Int, \226\136\128 y : Int, int_min(x, y) == (if int_le(x, y) { x } else { y })
      #|  (x : Int)
      #|  \226\136\128 x : Int, (\226\136\131 n : Num, x == int_of_num(n)) == int_le(int_of_num(0), x)
      #|  \226\136\128 x : Int, \226\136\128 y : Int, int_le(x, y) == int_lt(x, int_add(y, int_of_num(1)))
      #|  \226\136\128 x : Int, \226\136\128 y : Int, int_le(x, y) == (\226\136\128 z : Int, int_le(y, z) \226\134\146 int_le(x, z))
      #|  int_add((y : Int), int_of_num(1))
      #|  \226\136\128 x : Int, \226\136\128 y : Int, int_le(x, y) == (\226\136\128 z : Int, int_lt(y, z) \226\134\146 int_lt(x, z))
      #|  !(int_of_num((n : Num)) == int_neg(int_of_num(1)))
      #|  !(int_neg(int_of_num((n : Num))) == int_of_num(1))
      #|  (y : Int)
      #|  (x : Int)
      #|  \226\136\128 x : Int, \226\136\128 y : Int, (x * y == int_of_num(1)) == (x == int_of_num(1) && y == int_of_num(1) || x == -int_of_num(1) && y == -int_of_num(1))
      #|  (a : Int)
      #|  int_abs((x : Int))
      #|  (x : Int)
      #|  (b : Int)
      #|  int_abs((y : Int))
      #|  (y : Int)
      #|  \226\136\128 x : Int, \226\136\128 y : Int, (abs(x * y) == int_of_num(1)) == (abs(x) == int_of_num(1) && abs(y) == int_of_num(1))
      #|  (\226\136\131 x : _, (P : (_) -> Bool)(x) && (Q : (_) -> Bool)(x)) == !(\226\136\128 x : _, P(x) \226\134\146 !Q(x))
      #|  (\226\136\131 x : Int, int_of_num(0) <= x && (P : (Int) -> Bool)(x)) == (\226\136\131 x : Int, int_of_num(0) <= x && P(x) && (\226\136\128 y : Int, int_of_num(0) <= y && P(y) \226\134\146 x <= y))
      #|  !((d : Int) == int_of_num(0)) \226\134\146 int_lt(int_of_num(0), d) || int_lt(int_of_num(0), int_neg(d))
      #|  int_mul(int_neg((x : Int)), (y : Int)) == int_mul(x, int_neg(y))
      #|  !((d : Int) == int_of_num(0)) \226\134\146 int_lt(int_of_num(0), d) || int_lt(int_of_num(0), int_neg(d))
      #|  int_mul(int_neg((x : Int)), (y : Int)) == int_mul(x, int_neg(y))
      #|  \226\136\128 x : Int, \226\136\128 d : Int, !(d == int_of_num(0)) \226\134\146 (\226\136\131 c : Int, int_lt(x, int_mul(c, d)))
      #|  (x : Int) + int_of_num(1) <= int_of_num((n : Num)) && int_of_num(n) * int_of_num(1) <= int_of_num(n) * (d : Int) \226\134\146 x + int_of_num(1) <= int_of_num(n) * d
      #|  \226\136\128 x : Int, \226\136\128 d : Int, int_lt(int_of_num(0), d) \226\134\146 (\226\136\131 c : Int, int_lt(x, int_mul(c, d)))
      #|  \226\136\128 x : Int, \226\136\131 n : Num, int_le(x, int_of_num(n))
      #|  \226\136\128 x : Int, int_le(int_of_num(0), x) \226\134\146 (\226\136\131 n : Num, int_le(x, int_of_num(n)))
      #|  \226\136\128 x : Int, \226\136\128 d : Int, !(d == int_of_num(0)) \226\134\146 (\226\136\131 c : Int, int_lt(x, int_mul(c, d)))
      #|  if int_le(int_of_num(0), (n : Int)) { int_add((q : Int), int_of_num(1)) } else { int_sub(q, int_of_num(1)) }
      #|  int_sub((r : Int), int_abs((n : Int)))
      #|  (q : Int)
      #|  (r : Int)
      #|  int_neg((s : Int))
      #|  int_add((m : Int), int_mul((s : Int), (n : Int)))
      #|  (s : Int)
      #|  int_neg((m : Int))
      #|  \226\136\131 r : Int, int_le(int_of_num(0), r) && (\226\136\131 q : Int, (m : Int) == int_add(int_mul((n : Int), q), r))
      #|  (n : Int) == int_of_num(0)
      #|  \226\136\128 m : Int, \226\136\128 n : Int, \226\136\131 q : Int, \226\136\131 r : Int, (if n == int_of_num(0) { q == int_of_num(0) && r == m } else { int_of_num(0) <= r && r < abs(n) && m == q * n + r })
      #|  \226\136\128 m : Int, \226\136\128 n : Int, !(n == int_of_num(0)) \226\134\146 m == div(m, n) * n + rem(m, n) && int_of_num(0) <= rem(m, n) && rem(m, n) < abs(n)
      #|  \226\136\128 m : Int, \226\136\128 n : Int, int_add(int_mul(div(m, n), n), rem(m, n)) == m
      #|  \226\136\128 a : Int, \226\136\128 b : Int, !(b == int_of_num(0)) \226\134\146 int_le(int_of_num(0), rem(a, b))
      #|  \226\136\128 m : Int, div(m, int_of_num(0)) == int_of_num(0)
      #|  \226\136\128 m : Int, rem(m, int_of_num(0)) == m
      #|  (n : Int) == int_of_num(0)
      #|  \226\136\128 m : Int, \226\136\128 n : Int, int_le(int_of_num(0), rem(m, n)) == (n == int_of_num(0) \226\134\146 int_le(int_of_num(0), m))
      #|  ((a : Int) == int_sub((b : Int), (c : Int))) == (int_add(c, a) == b)
      #|  \226\136\128 m : Int, \226\136\128 n : Int, rem(m, n) == int_sub(m, int_mul(div(m, n), n))
      #|  int_lt(int_of_num(0), (n : Int)) \226\134\146 int_abs(n) == n
      #|  \226\136\128 x : Int, \226\136\128 n : Int, int_lt(int_of_num(0), n) \226\134\146 int_lt(rem(x, n), n)
      #|  (n : Int) == int_of_num(0)
      #|  \226\136\128 m : Int, \226\136\128 n : Int, int_lt(rem(m, n), n) == (int_lt(int_of_num(0), n) || n == int_of_num(0) && int_lt(m, int_of_num(0)))
      #|  (false && false) == false && (false && true) == false && (true && false) == false && (true && true) == true
      #|  !true == false && !false == true
      #|  (-int_of_num((m : Num)) <= int_of_num((n : Num))) == true && (int_of_num(m) <= int_of_num(n)) == (m <= n) && (-int_of_num(m) <= -int_of_num(n)) == (n <= m) && (int_of_num(m) <= -int_of_num(n)) == (m == 0 && n == 0)
      #|  (int_of_num((m : Num)) < -int_of_num((n : Num))) == false && (int_of_num(m) < int_of_num(n)) == (m < n) && (-int_of_num(m) < -int_of_num(n)) == (n < m) && (-int_of_num(m) < int_of_num(n)) == !(m == 0 && n == 0)
      #|  (int_of_num((m : Num)) >= -int_of_num((n : Num))) == true && (int_of_num(m) >= int_of_num(n)) == (n <= m) && (-int_of_num(m) >= -int_of_num(n)) == (m <= n) && (-int_of_num(m) >= int_of_num(n)) == (m == 0 && n == 0)
      #|  (-int_of_num((m : Num)) > int_of_num((n : Num))) == false && (int_of_num(m) > int_of_num(n)) == (n < m) && (-int_of_num(m) > -int_of_num(n)) == (m < n) && (int_of_num(m) > -int_of_num(n)) == !(m == 0 && n == 0)
      #|  (int_of_num((m : Num)) == int_of_num((n : Num))) == (m == n) && (-int_of_num(m) == -int_of_num(n)) == (m == n) && (-int_of_num(m) == int_of_num(n)) == (m == 0 && n == 0) && (int_of_num(m) == -int_of_num(n)) == (m == 0 && n == 0)
      #|  int_neg(int_of_num(0)) == int_of_num(0) && int_neg(int_neg(int_of_num((x : Num)))) == int_of_num(x)
      #|  int_of_num(0) * int_of_num((x : Num)) == int_of_num(0) && int_of_num(0) * -int_of_num(x) == int_of_num(0) && int_of_num(x) * int_of_num(0) == int_of_num(0) && -int_of_num(x) * int_of_num(0) == int_of_num(0)
      #|  (int_of_num((m : Num)) * int_of_num((n : Num)) == int_of_num(m * n) && -int_of_num(m) * -int_of_num(n) == int_of_num(m * n)) && -int_of_num(m) * int_of_num(n) == -int_of_num(m * n) && int_of_num(m) * -int_of_num(n) == -int_of_num(m * n)
      #|  int_neg
      #|  int_of_num
      #|  int_add
      #|  int_add
      #|  (m : Num)
      #|  (n : Num)
      #|  int_add(int_neg(int_of_num((m : Num))), int_of_num(m)) == int_of_num(0) && int_add(int_of_num(m), int_neg(int_of_num(m))) == int_of_num(0)
      #|  -int_of_num((m : Num)) + -int_of_num((n : Num)) == -int_of_num(m + n) && -int_of_num(m) + int_of_num(m + n) == int_of_num(n) && -int_of_num(m + n) + int_of_num(m) == -int_of_num(n) && int_of_num(m + n) + -int_of_num(m) == int_of_num(n) && int_of_num(m) + -int_of_num(m + n) == -int_of_num(n) && int_of_num(m) + int_of_num(n) == int_of_num(m + n)
      #|  pow(int_of_num((x : Num)), (n : Num)) == int_of_num(EXP(x, n)) && pow(-int_of_num(x), n) == (if EVEN(n) { int_of_num(EXP(x, n)) } else { -int_of_num(EXP(x, n)) })
      #|  (if true { (x : Int) } else { (y : Int) }) == x && (if false { x } else { y }) == y
      #|  int_neg
      #|  int_abs(int_neg(int_of_num((x : Num)))) == int_of_num(x) && int_abs(int_of_num(x)) == int_of_num(x)
      #|  (\226\136\128 x : Int, \226\136\128 y : Int, \226\136\128 z : Int, x + (y + z) == x + y + z) && (\226\136\128 x : Int, \226\136\128 y : Int, x + y == y + x) && (\226\136\128 x : Int, int_of_num(0) + x == x) && (\226\136\128 x : Int, \226\136\128 y : Int, \226\136\128 z : Int, x * (y * z) == x * y * z) && (\226\136\128 x : Int, \226\136\128 y : Int, x * y == y * x) && (\226\136\128 x : Int, int_of_num(1) * x == x) && (\226\136\128 x : Int, int_of_num(0) * x == int_of_num(0)) && (\226\136\128 x : Int, \226\136\128 y : Int, \226\136\128 z : Int, x * (y + z) == x * y + x * z) && (\226\136\128 x : Int, pow(x, 0) == int_of_num(1)) && (\226\136\128 x : Int, \226\136\128 n : Num, pow(x, SUC(n)) == x * pow(x, n))
      #|  (\226\136\128 x : Int, -x == -int_of_num(1) * x) && (\226\136\128 x : Int, \226\136\128 y : Int, x - y == x + -int_of_num(1) * y)
      #|  (p : Num)
      #|  (q : Num)
      #|  0
      #|  1
      #|  (\226\136\128 x : Int, int_of_num(0) * x == int_of_num(0)) && (\226\136\128 x : Int, \226\136\128 y : Int, \226\136\128 z : Int, (x + y == x + z) == (y == z)) && (\226\136\128 w : Int, \226\136\128 x : Int, \226\136\128 y : Int, \226\136\128 z : Int, (w * y + x * z == w * z + x * y) == (w == x || y == z))
      #|  :Int
      #|  int_pow
      #|  int_mul
      #|  int_sub
      #|  int_add
      #|  int_neg
      #|  :(A, A) -> Bool
      #|  :(A, A, A) -> Bool
      #|  :((A, A)) -> Bool
      #|  :((A, A)) -> A
      #|  :((A, A)) -> A
      #|  (op_eq_eq : (A, A, (A, A) -> Bool) -> Bool)((x : A), (y : A), (rel : (A, A) -> Bool)) == rel(x, y)
      #|  (real_mod : (Real, Real, Real) -> Bool)((n : Real), (x : Real), (y : Real)) == (\226\136\131 q : Real, integer(q) && x - y == q * n)
      #|  real_mod
      #|  (int_divides : (Int, Int) -> Bool)
      #|  (int_divides : (Int, Int) -> Bool)((a : Int), (b : Int)) == (\226\136\131 x : Int, b == a * x)
      #|  ((x : Int) <= x * (y : Int)) == (int_of_num(0) <= x * (y - int_of_num(1)))
      #|  ((p : Bool) || (q : Bool) || (r : Bool)) == (!q && !r \226\134\146 p)
      #|  \226\136\128 x : Int, \226\136\128 y : Int, divides(x, y) \226\134\146 abs(x) <= abs(y) || y == int_of_num(0)
      #|  (int_mod : (Int, Int, Int) -> Bool)
      #|  (int_mod : (Int, Int, Int) -> Bool)((n : Int), (x : Int), (y : Int)) == divides(n, x - y)
      #|  \226\136\128 x : Int, \226\136\128 y : Int, \226\136\128 n : Int, op_eq_eq(x, y, int_mod(n)) == (\226\136\131 d : Int, x - y == n * d)
      #|  \226\136\128 x : Int, \226\136\128 y : Int, \226\136\128 n : Int, abs(x - y) < n && op_eq_eq(x, y, mod(n)) \226\134\146 x == y
      #|  (int_coprime : ((Int, Int)) -> Bool)
      #|  \226\136\128 a : Int, \226\136\128 b : Int, (int_coprime : ((Int, Int)) -> Bool)((a, b)) == (\226\136\131 x : Int, \226\136\131 y : Int, a * x + b * y == int_of_num(1))
      #|  :Int
      #|  \226\136\128 a : Int, \226\136\128 x : Int, (a == int_of_num(0)) == (x == x + a)
      #|  int_of_num(0)
      #|  int_of_num(1)
      #|  int_mul
      #|  int_add
      #|  op_minus_minus
      #|  !((x : _) == (y : _)) \226\134\146 x == y || (p : Bool) \226\134\146 p
      #|  ((a : Bool) || (b : Bool) && (c : Bool)) == ((a || b) && (a || c))
      #|  int_of_num(1) * abs((n : Int)) <= abs((q : Int) - div((m : Int), n)) * abs(n) && abs(rem(m, n) - (r : Int)) == abs((q - div(m, n)) * n) \226\134\146 !(abs(rem(m, n) - r) < abs(n))
      #|  !(p : Bool) \226\134\146 p \226\134\146 (q : Bool)
      #|  abs(rem((m : Int), (n : Int)) - (r : Int)) < abs(n)
      #|  div((m : Int), (n : Int)) == (q : Int)
      #|  (m : Int)
      #|  !((n : Int) == int_of_num(0))
      #|  \226\136\128 m : Int, \226\136\128 n : Int, \226\136\128 q : Int, \226\136\128 r : Int, m == q * n + r && int_of_num(0) <= r && r < abs(n) \226\134\146 div(m, n) == q && rem(m, n) == r
      #|  \226\136\128 m : Int, \226\136\128 n : Int, \226\136\128 q : Int, \226\136\128 r : Int, m == q * n + r && int_of_num(0) <= r && r < abs(n) \226\134\146 div(m, n) == q
      #|  \226\136\128 m : Int, \226\136\128 n : Int, \226\136\128 q : Int, \226\136\128 r : Int, m == q * n + r && int_of_num(0) <= r && r < abs(n) \226\134\146 rem(m, n) == r
      #|  (((p : Bool) \226\134\146 (q : Bool)) && (p \226\134\146 (r : Bool))) == (p \226\134\146 q && r)
      #|  (n : Int) == int_of_num(0)
      #|  (\226\136\128 m : Int, \226\136\128 n : Int, (!(n == int_of_num(0)) \226\134\146 int_of_num(0) <= m) && m < n \226\134\146 div(m, n) == int_of_num(0)) && (\226\136\128 m : Int, \226\136\128 n : Int, (!(n == int_of_num(0)) \226\134\146 int_of_num(0) <= m) && m < n \226\134\146 rem(m, n) == m)
      #|  (n : Int)
      #|  (m : Int)
      #|  (n : Int) == int_of_num(0)
      #|  (\226\136\128 m : Int, \226\136\128 n : Int, div(m, -n) == -div(m, n)) && (\226\136\128 m : Int, \226\136\128 n : Int, rem(m, -n) == rem(m, n))
      #|  \226\136\128 x : Int, \226\136\128 y : Int, rem(x, abs(y)) == rem(x, y)
      #|  int_of_num(0)
      #|  (n : Int) == int_of_num(0)
      #|  \226\136\128 m : Int, \226\136\128 n : Int, rem(rem(m, n), n) == rem(m, n)
      #|  (p : Int)
      #|  (n : Int)
      #|  div((n : Int), (p : Int)) + (d : Int)
      #|  (p : Int) == int_of_num(0)
      #|  (d : Int)
      #|  (p : Int)
      #|  (n : Int)
      #|  (p : Int)
      #|  (m : Int)
      #|  div((m : Int), (p : Int)) - div((n : Int), p)
      #|  \226\136\128 m : Int, \226\136\128 n : Int, \226\136\128 p : Int, (rem(m, p) == rem(n, p)) == op_eq_eq(m, n, mod(p))
      #|  (n : Int) == int_of_num(0)
      #|  (\226\136\128 n : Int, div(int_of_num(0), n) == int_of_num(0)) && (\226\136\128 n : Int, rem(int_of_num(0), n) == int_of_num(0))
      #|  (n : Int)
      #|  \226\136\128 m : Int, \226\136\128 n : Int, (rem(m, n) == int_of_num(0)) == divides(n, m)
      #|  (n : Int)
      #|  (m : Int)
      #|  (\226\136\128 m : Int, \226\136\128 n : Int, (n * div(m, n) == m) == divides(n, m)) && (\226\136\128 m : Int, \226\136\128 n : Int, (div(m, n) * n == m) == divides(n, m))
      #|  \226\136\128 x : Int, \226\136\128 y : Int, \226\136\128 n : Int, op_eq_eq(rem(x, n), y, mod(n)) == op_eq_eq(x, y, mod(n))
      #|  \226\136\128 x : Int, \226\136\128 y : Int, \226\136\128 n : Int, op_eq_eq(x, rem(y, n), mod(n)) == op_eq_eq(x, y, mod(n))
      #|  \226\136\128 m : Int, \226\136\128 n : Int, op_eq_eq(rem(m, n), m, mod(n))
      #|  (n : Int) * (p : Int)
      #|  (m : Int)
      #|  (n : Int) * (p : Int)
      #|  (m : Int)
      #|  (\226\136\128 m : Int, \226\136\128 n : Int, \226\136\128 p : Int, rem(rem(m, n * p), n) == rem(m, n)) && (\226\136\128 m : Int, \226\136\128 n : Int, \226\136\128 p : Int, rem(rem(m, n * p), p) == rem(m, p))
      #|  \226\136\128 a : Int, \226\136\128 n : Int, !(n == int_of_num(0)) \226\134\146 (\226\136\131 x : Int, int_of_num(0) <= x && x < abs(n) && op_eq_eq(x, a, mod(n)))
      #|  op_eq_eq((a : Int), (b : Int), mod((n : Int))) \226\134\146 op_eq_eq(-a, -b, mod(n))
      #|  \226\136\128 n : Int, \226\136\128 p : Int, rem(-rem(n, p), p) == rem(-n, p)
      #|  op_eq_eq((x : Int), (x' : Int), mod((n : Int))) && op_eq_eq((y : Int), (y' : Int), mod(n)) \226\134\146 op_eq_eq(x + y, x' + y', mod(n))
      #|  \226\136\128 m : Int, \226\136\128 n : Int, \226\136\128 p : Int, rem(rem(m, p) + rem(n, p), p) == rem(m + n, p)
      #|  op_eq_eq((x : Int), (x' : Int), mod((n : Int))) && op_eq_eq((y : Int), (y' : Int), mod(n)) \226\134\146 op_eq_eq(x - y, x' - y', mod(n))
      #|  \226\136\128 m : Int, \226\136\128 n : Int, \226\136\128 p : Int, rem(rem(m, p) - rem(n, p), p) == rem(m - n, p)
      #|  op_eq_eq((x : Int), (x' : Int), mod((n : Int))) && op_eq_eq((y : Int), (y' : Int), mod(n)) \226\134\146 op_eq_eq(x * y, x' * y', mod(n))
      #|  \226\136\128 m : Int, \226\136\128 n : Int, \226\136\128 p : Int, rem(rem(m, p) * rem(n, p), p) == rem(m * n, p)
      #|  \226\136\128 m : Int, \226\136\128 n : Num, \226\136\128 p : Int, rem(pow(rem(m, p), n), p) == rem(pow(m, n), p)
      #|  (n : Num) == 0
      #|  (\226\136\128 m : Num, \226\136\128 n : Num, div(int_of_num(m), int_of_num(n)) == int_of_num(DIV(m, n))) && (\226\136\128 m : Num, \226\136\128 n : Num, rem(int_of_num(m), int_of_num(n)) == int_of_num(MOD(m, n)))
      #|  (n : Int)
      #|  (\226\136\128 n : Int, div(n, n) == (if n == int_of_num(0) { int_of_num(0) } else { int_of_num(1) })) && (\226\136\128 n : Int, rem(n, n) == int_of_num(0))
      #|  (-(m : Int) == (-(x : Int) - (y : Int)) * (z : Int) + (w : Int)) == (m == x * z + (y * z - w))
      #|  (m : Int)
      #|  (n : Int) == int_of_num(0)
      #|  (n : Int)
      #|  (m : Int)
      #|  (\226\136\128 m : Int, \226\136\128 n : Int, div(-m, n) == (if rem(m, n) == int_of_num(0) { -div(m, n) } else { -div(m, n) - int_sgn(n) })) && (\226\136\128 m : Int, \226\136\128 n : Int, rem(-m, n) == (if rem(m, n) == int_of_num(0) { int_of_num(0) } else { abs(n) - rem(m, n) }))
      #|  \226\136\128 m : Int, \226\136\128 n : Int, div(-m, -n) == (if rem(m, n) == int_of_num(0) { div(m, n) } else { div(m, n) + int_sgn(n) })
      #|  \226\136\128 m : Int, \226\136\128 n : Int, rem(-m, -n) == (if rem(m, n) == int_of_num(0) { int_of_num(0) } else { abs(n) - rem(m, n) })
      #|  (\226\136\128 n : Int, div(n, int_of_num(1)) == n) && (\226\136\128 n : Int, rem(n, int_of_num(1)) == int_of_num(0))
      #|  (n : Int) == int_of_num(0)
      #|  (((p : Bool) \226\134\146 (p' : Bool)) && ((q : Bool) \226\134\146 (q' : Bool))) && p && q \226\134\146 (p && p') && q && q'
      #|  ((\226\136\128 m : Int, \226\136\128 n : Int, !(n == int_of_num(0)) \226\134\146 div(m * n, n) == m) && (\226\136\128 m : Int, \226\136\128 n : Int, !(m == int_of_num(0)) \226\134\146 div(m * n, m) == n)) && (\226\136\128 m : Int, \226\136\128 n : Int, rem(m * n, n) == int_of_num(0)) && (\226\136\128 m : Int, \226\136\128 n : Int, rem(m * n, m) == int_of_num(0))
      #|  (!((m : Int) < (n : Int) * -(c : Int)) == (-m < n * c)) == !(m == n * -c)
      #|  (-(a : Int) <= (b : Int)) == !(a < -b)
      #|  -((q : Int) * int_of_num((n : Num)) + int_of_num(0)) == int_of_num(n) * -q
      #|  (r : Int) == rem(int_of_num((m : Num)), int_of_num((n : Num)))
      #|  (q : Int) == div(int_of_num((m : Num)), int_of_num((n : Num)))
      #|  int_of_num((n : Num))
      #|  int_of_num((m : Num))
      #|  (m : Num)
      #|  !(int_of_num((m : Num)) < -int_of_num((n : Num)))
      #|  (p : Bool) && (p \226\134\146 (q : Bool)) \226\134\146 p && q
      #|  (n : Num)
      #|  !(int_of_num(0) < -int_of_num((n : Num)))
      #|  \226\136\128 a : Int, \226\136\128 b : Int, \226\136\128 c : Int, int_of_num(0) < a \226\134\146 (div(b, a) < c) == (b < a * c)
      #|  \226\136\128 a : Int, \226\136\128 b : Int, \226\136\128 c : Int, int_of_num(0) < a \226\134\146 (c <= div(b, a)) == (a * c <= b)
      #|  \226\136\128 a : Int, \226\136\128 b : Int, \226\136\128 c : Int, int_of_num(0) < a \226\134\146 (div(b, a) <= c) == (b < a * (c + int_of_num(1)))
      #|  \226\136\128 a : Int, \226\136\128 b : Int, \226\136\128 c : Int, int_of_num(0) < a \226\134\146 (c < div(b, a)) == (a * (c + int_of_num(1)) <= b)
      #|  int_of_num(0) < (n : Int) && abs((m : Int)) * int_of_num(1) <= abs(m) * n \226\134\146 n * -abs(m) <= m && m < n * (abs(m) + int_of_num(1))
      #|  (m : Int)
      #|  (abs((x : Int)) <= (a : Int)) == (-a <= x && x <= a)
      #|  (n : Num) == 0
      #|  (n : Num)
      #|  \226\136\128 m : Int, \226\136\128 n : Int, abs(div(m, n)) <= abs(m)
      #|  (n : Int) * ((p : Int) - int_of_num(1)) + n == n * p
      #|  (n : Int) * (abs((p : Int)) - int_of_num(1)) + n
      #|  (p : Int) == int_of_num(0)
      #|  int_of_num(0) < (n : Int)
      #|  (n : Int) == int_of_num(0)
      #|  (\226\136\128 m : Int, \226\136\128 n : Int, \226\136\128 p : Int, int_of_num(0) <= n \226\134\146 div(div(m, n), p) == div(m, n * p)) && (\226\136\128 m : Int, \226\136\128 n : Int, \226\136\128 p : Int, int_of_num(0) <= n \226\134\146 rem(m, n * p) == n * rem(div(m, n), p) + rem(m, n))
      #|  (n : Num) == 0
      #|  (n : Num)
      #|  (m : Int)
      #|  \226\136\128 m : Int, \226\136\128 n : Int, (div(m, n) == int_of_num(0)) == (n == int_of_num(0) || int_of_num(0) <= m && m < abs(n))
      #|  ((m : Int) - (x : Int) == m) == (x == int_of_num(0))
      #|  \226\136\128 m : Int, \226\136\128 n : Int, (rem(m, n) == m) == (n == int_of_num(0) || int_of_num(0) <= m && m < abs(n))
      #|  (n : Int) == int_of_num(0)
      #|  \226\136\128 m : Int, \226\136\128 n : Int, \226\136\128 p : Int, (rem(m, n) == p) == ((n == int_of_num(0) && m == p || int_of_num(0) <= p && p < abs(n)) && op_eq_eq(m, p, mod(n)))
      #|  rem((m : Int), (n : Int))
      #|  (n : Int) == int_of_num(0)
      #|  \226\136\128 m : Int, \226\136\128 n : Int, \226\136\128 p : Int, int_of_num(0) <= n \226\134\146 rem(div(m, n), p) == div(rem(m, n * p), n)
      #|  abs((n : Int))
      #|  (p : Int) == int_of_num(0)
      #|  \226\136\128 m : Int, \226\136\128 n : Int, \226\136\128 p : Int, !(n == int_of_num(0)) && abs(n) <= abs(p) \226\134\146 rem(rem(m, n), p) == rem(m, n)
      #|  \226\136\128 m : Int, \226\136\128 n : Int, int_of_num(0) <= m && int_of_num(0) <= n \226\134\146 int_of_num(0) <= div(m, n)
      #|  (int_of_num(0) < (x : Int)) == (int_of_num(0) <= x && !(x == int_of_num(0)))
      #|  \226\136\128 m : Int, \226\136\128 n : Int, int_of_num(0) < n && n <= m \226\134\146 int_of_num(0) < div(m, n)
      #|  (n : Int)
      #|  (m : Int)
      #|  (n : Int) == int_of_num(0)
      #|  \226\136\128 m : Int, \226\136\128 n : Int, (rem(m, n) <= m) == (n == int_of_num(0) || int_of_num(0) <= m)
      #|  \226\136\128 m : Int, \226\136\128 n : Int, \226\136\128 p : Int, (n == int_of_num(0) || int_of_num(0) <= m) && m <= p \226\134\146 rem(m, n) <= p
      #|  (\226\136\128 m : Int, \226\136\128 n : Int, \226\136\128 p : Int, rem(m * n + p, n) == rem(p, n)) && (\226\136\128 m : Int, \226\136\128 n : Int, \226\136\128 p : Int, rem(n * m + p, n) == rem(p, n)) && (\226\136\128 m : Int, \226\136\128 n : Int, \226\136\128 p : Int, rem(p + m * n, n) == rem(p, n)) && (\226\136\128 m : Int, \226\136\128 n : Int, \226\136\128 p : Int, rem(p + n * m, n) == rem(p, n))
      #|  (n : Int)
      #|  (p : Int)
      #|  rem((p : Int), (n : Int))
      #|  (\226\136\128 m : Int, \226\136\128 n : Int, \226\136\128 p : Int, !(n == int_of_num(0)) \226\134\146 div(m * n + p, n) == m + div(p, n)) && (\226\136\128 m : Int, \226\136\128 n : Int, \226\136\128 p : Int, !(n == int_of_num(0)) \226\134\146 div(n * m + p, n) == m + div(p, n)) && (\226\136\128 m : Int, \226\136\128 n : Int, \226\136\128 p : Int, !(n == int_of_num(0)) \226\134\146 div(p + m * n, n) == div(p, n) + m) && (\226\136\128 m : Int, \226\136\128 n : Int, \226\136\128 p : Int, !(n == int_of_num(0)) \226\134\146 div(p + n * m, n) == div(p, n) + m)
      #|  op_eq_eq((a : Int), (b : Int), mod(-(n : Int))) == op_eq_eq(a, b, mod(n))
      #|  op_eq_eq(-(a : Int), -(b : Int), mod((n : Int))) == op_eq_eq(a, b, mod(n))
      #|  \226\136\128 a : Int, \226\136\128 b : Int, \226\136\128 m : Int, \226\136\128 n : Int, op_eq_eq(a, b, mod(m * n)) \226\134\146 op_eq_eq(div(a, m), div(b, m), mod(n))
      #|  int_of_num(2)
      #|  (n : Int)
      #|  \226\136\128 n : Int, rem(n, int_of_num(2)) == int_of_num(0) || rem(n, int_of_num(2)) == int_of_num(1)
      #|  (\226\136\128 n : Int, !(rem(n, int_of_num(2)) == int_of_num(0)) == (rem(n, int_of_num(2)) == int_of_num(1))) && (\226\136\128 n : Int, !(rem(n, int_of_num(2)) == int_of_num(1)) == (rem(n, int_of_num(2)) == int_of_num(0)))
      #|  (\226\136\128 n : Int, (rem(n, int_of_num(2)) == int_of_num(0)) == divides(int_of_num(2), n)) && (\226\136\128 n : Int, (rem(n, int_of_num(2)) == int_of_num(1)) == !divides(int_of_num(2), n))
      #|  \226\136\128 x : Int, rem(x, int_of_num(2)) == (if divides(int_of_num(2), x) { int_of_num(0) } else { int_of_num(1) })
      #|  divides((a : Int), -(x : Int)) == divides(a, x)
      #|  \226\136\128 x : Int, rem(-x, int_of_num(2)) == rem(x, int_of_num(2))
      #|  \226\136\128 n : Int, \226\136\128 d : Int, divides(d, n) \226\134\146 divides(div(n, d), n)
      #|  (a : Int) * (x : Int) == (n : Int) && a * (y : Int) == n && !(n == int_of_num(0)) \226\134\146 x == y
      #|  \226\136\128 m : Int, \226\136\128 n : Int, !(n == int_of_num(0)) && divides(m, n) \226\134\146 div(n, div(n, m)) == m
      #|  (e : Int) == int_of_num(0)
      #|  \226\136\128 n : Int, \226\136\128 d : Int, \226\136\128 e : Int, divides(d, n) && (n == int_of_num(0) \226\134\146 e == int_of_num(0)) \226\134\146 divides(div(n, d), e) == divides(n, d * e)
      #|  (d : Int) == int_of_num(0)
      #|  \226\136\128 n : Int, \226\136\128 d : Int, \226\136\128 e : Int, divides(d, n) \226\134\146 divides(e, div(n, d)) == divides(d * e, n)
      #|  ((r : Bool) \226\134\146 (p : Bool)) && (p \226\134\146 (q : Bool) == r) \226\134\146 (p && q) == r
      #|  \226\136\128 n : Int, \226\136\128 d : Int, \226\136\128 e : Int, (divides(d, n) && divides(e, div(n, d))) == divides(d * e, n)
      #|  (q : Int) * (n : Int) + (r : Int) == (m : Int) \226\134\146 int_of_num(0) <= r \226\134\146 r < abs(n) \226\134\146 div(m, n) == q && rem(m, n) == r
      #|  (m : Int)
      #|  (n : Int)
      #|  (q : Int)
      #|  (r : Int)
      #|  div
      #|  rem
      #|  min((x : Int), (y : Int))
      #|  max((x : Int), (y : Int))
      #|  pow((x : Int), (n : Num))
      #|  rem((x : Int), (y : Int))
      #|  div((x : Int), (y : Int))
      #|  (x : Int) * (y : Int)
      #|  (x : Int) - (y : Int)
      #|  (x : Int) + (y : Int)
      #|  abs((x : Int))
      #|  int_sgn((x : Int))
      #|  -(x : Int)
      #|  (x : Int) == (y : Int)
      #|  (x : Int) > (y : Int)
      #|  (x : Int) >= (y : Int)
      #|  (x : Int) < (y : Int)
      #|  (x : Int) <= (y : Int)
      #|  (COND : (Bool, A, A) -> A)
      #|  (COND : (Bool, A, A) -> A)
      #|  (n : Int)
      #|  (m : Int)
      #|  \226\136\128 m : Int, \226\136\128 n : Int, divides(int_of_num(2), m + n) == (divides(int_of_num(2), m) == divides(int_of_num(2), n))
      #|  (n : Int)
      #|  (m : Int)
      #|  \226\136\128 m : Int, \226\136\128 n : Int, divides(int_of_num(2), m - n) == (divides(int_of_num(2), m) == divides(int_of_num(2), n))
      #|  (n : Int)
      #|  (m : Int)
      #|  \226\136\128 m : Int, \226\136\128 n : Int, divides(int_of_num(2), m * n) == (divides(int_of_num(2), m) || divides(int_of_num(2), n))
      #|  \226\136\128 n : Int, \226\136\128 k : Num, divides(int_of_num(2), pow(n, k)) == (divides(int_of_num(2), n) && !(k == 0))
      #|  (rem(pow(int_of_num((m : Num)), (k : Num)), int_of_num((n : Num))) == int_of_num(MOD(EXP(m, k), n)) && rem(pow(int_of_num(m), k), -int_of_num(n)) == int_of_num(MOD(EXP(m, k), n))) && rem(pow(-int_of_num(m), k), int_of_num(n)) == (if EVEN(k) { int_of_num(MOD(EXP(m, k), n)) } else { rem(-int_of_num(MOD(EXP(m, k), n)), int_of_num(n)) }) && rem(pow(-int_of_num(m), k), -int_of_num(n)) == (if EVEN(k) { int_of_num(MOD(EXP(m, k), n)) } else { rem(-int_of_num(MOD(EXP(m, k), n)), int_of_num(n)) })
      #|  \226\136\128 n : Num, \226\136\128 x : A, (m : (A) -> Int)(x) == int_of_num(n) \226\134\146 (P : (A) -> Bool)(x)
      #|  \226\136\128 P : (A) -> Bool, \226\136\128 m : (A) -> Int, (\226\136\128 x : A, int_of_num(0) <= m(x)) && (\226\136\128 x : A, (\226\136\128 y : A, m(y) < m(x) \226\134\146 P(y)) \226\134\146 P(x)) \226\134\146 (\226\136\128 x : A, P(x))
      #|  \226\136\128 P : (A, B) -> Bool, \226\136\128 m : (A, B) -> Int, (\226\136\128 x : A, \226\136\128 y : B, int_of_num(0) <= m(x, y)) && (\226\136\128 x : A, \226\136\128 y : B, (\226\136\128 x' : A, \226\136\128 y' : B, m(x', y') < m(x, y) \226\134\146 P(x', y')) \226\134\146 P(x, y)) \226\134\146 (\226\136\128 x : A, \226\136\128 y : B, P(x, y))
      #|  ((a : Int) == int_of_num(0) || (b : Int) == int_of_num(0)) || abs(a - b) + abs(b) < abs(a) + abs(b) || abs(a + b) + abs(b) < abs(a) + abs(b) || abs(a) + abs(b - a) < abs(a) + abs(b) || abs(a) + abs(b + a) < abs(a) + abs(b)
      #|  divides((d : Int), d)
      #|  divides((d : Int), int_of_num(0))
      #|  (x : Int) => (y : Int) => abs(x) + abs(y)
      #|  \226\136\128 a : Int, \226\136\128 b : Int, \226\136\131 d : Int, divides(d, a) && divides(d, b) && (\226\136\131 x : Int, \226\136\131 y : Int, d == a * x + b * y)
      #|  (a : Int) * -(x : Int) + (b : Int) * -(y : Int) == -(a * x + b * y)
      #|  divides(-(d : Int), (x : Int)) == divides(d, x)
      #|  (d : Int)
      #|  (b : Int)
      #|  (a : Int)
      #|  (d : Int)
      #|  \226\136\128 a : Int, \226\136\128 b : Int, \226\136\131 d : Int, int_of_num(0) <= d && divides(d, a) && divides(d, b) && (\226\136\131 x : Int, \226\136\131 y : Int, d == a * x + b * y)
      #|  (int_gcd : ((Int, Int)) -> Int)
      #|  (int_lcm : ((Int, Int)) -> Int)
      #|  (int_lcm : ((Int, Int)) -> Int)(((m : Int), (n : Int))) == (if m * n == int_of_num(0) { int_of_num(0) } else { div(abs(m * n), gcd((m, n))) })
      #|  \226\136\128 d : Int, \226\136\128 n : Int, divides(abs(d), n) == divides(d, n)
      #|  \226\136\128 d : Int, \226\136\128 n : Int, divides(d, abs(n)) == divides(d, n)
      #|  (\226\136\128 d : Int, \226\136\128 n : Int, divides(abs(d), n) == divides(d, n)) && (\226\136\128 d : Int, \226\136\128 n : Int, divides(d, abs(n)) == divides(d, n))
      #|  \226\136\128 m : Int, \226\136\128 n : Int, int_of_num(0) <= lcm((m, n))
      #|  divides((d : Int), (m : Int)) \226\134\146 divides(d, m * (n : Int)) && divides(d, -(m * n))
      #|  \226\136\128 m : Int, \226\136\128 n : Int, gcd((m, n)) * lcm((m, n)) == abs(m * n)
      #|  \226\136\128 m : Int, \226\136\128 n : Int, lcm((m, n)) * gcd((m, n)) == abs(m * n)
      #|  divides((d : Int), (m : Int)) \226\134\146 divides(d, m * (n : Int))
      #|  \226\136\128 m : Int, \226\136\128 n : Int, \226\136\128 d : Int, divides(d, lcm((m, n))) == divides(d * gcd((m, n)), m * n)
      #|  (n : Int)
      #|  (m : Int)
      #|  divides((d : Int), (m : Int)) \226\134\146 divides(d, m * (n : Int))
      #|  \226\136\128 m : Int, \226\136\128 n : Int, \226\136\128 d : Int, divides(lcm((m, n)), d) == (divides(m, d) && divides(n, d))
      #|  (n : Int)
      #|  (m : Int)
      #|  \226\136\128 m : Int, \226\136\128 n : Int, divides(m, lcm((m, n))) && divides(n, lcm((m, n))) && (\226\136\128 d : Int, divides(m, d) && divides(n, d) \226\134\146 divides(lcm((m, n)), d))
      #|  gcd
      #|  \226\136\128 d : Int, \226\136\128 a : Int, \226\136\128 b : Int, divides(d, gcd((a, b))) == (divides(d, a) && divides(d, b))
      #|  (num_of_int : (Int) -> Num)((x : Int)) == select((n : Num) => int_of_num(n) == x)
      #|  \226\136\128 n : Num, num_of_int(int_of_num(n)) == n
      #|  \226\136\128 x : Int, int_of_num(0) <= x \226\134\146 int_of_num(num_of_int(x)) == x
      #|  \226\136\128 x : Int, (int_of_num(0) <= x) == (int_of_num(num_of_int(x)) == x)
      #|  \226\136\128 x : Int, \226\136\128 y : Int, int_of_num(0) <= x && int_of_num(0) <= y \226\134\146 num_of_int(x + y) == num_of_int(x) + num_of_int(y)
      #|  \226\136\128 x : Int, \226\136\128 y : Int, int_of_num(0) <= x && int_of_num(0) <= y \226\134\146 num_of_int(x * y) == num_of_int(x) * num_of_int(y)
      #|  \226\136\128 x : Int, \226\136\128 n : Num, int_of_num(0) <= x \226\134\146 num_of_int(pow(x, n)) == EXP(num_of_int(x), n)
      #|  (num_divides : (Num, Num) -> Bool)
      #|  (num_mod : (Num, Num, Num) -> Bool)
      #|  (num_coprime : ((Num, Num)) -> Bool)
      #|  (num_gcd : ((Num, Num)) -> Num)
      #|  (num_lcm : ((Num, Num)) -> Num)
      #|  (num_divides : (Num, Num) -> Bool)((a : Num), (b : Num)) == divides(int_of_num(a), int_of_num(b))
      #|  (num_mod : (Num, Num, Num) -> Bool)((n : Num), (x : Num), (y : Num)) == mod(int_of_num(n), int_of_num(x), int_of_num(y))
      #|  \226\136\128 x : Num, \226\136\128 y : Num, \226\136\128 n : Num, op_eq_eq(x, y, num_mod(n)) == op_eq_eq(int_of_num(x), int_of_num(y), mod(int_of_num(n)))
      #|  (num_coprime : ((Num, Num)) -> Bool)(((a : Num), (b : Num))) == coprime((int_of_num(a), int_of_num(b)))
      #|  (num_gcd : ((Num, Num)) -> Num)(((a : Num), (b : Num))) == num_of_int(gcd((int_of_num(a), int_of_num(b))))
      #|  (num_lcm : ((Num, Num)) -> Num)(((a : Num), (b : Num))) == num_of_int(lcm((int_of_num(a), int_of_num(b))))
      #|  (\226\136\128 n : Num, (P : (Int) -> Bool)(int_of_num(n))) == (\226\136\128 i : Int, !(int_of_num(0) <= i) || P(i)) && (\226\136\131 n : Num, P(int_of_num(n))) == (\226\136\131 i : Int, int_of_num(0) <= i && P(i))
      #|  NUMERAL((k : Num))
      #|  !((x : Int) <= (y : Int)) == (y + int_of_num(1) <= x) && !(x < y) == (y <= x) && !(x == y) == (x + int_of_num(1) <= y || y + int_of_num(1) <= x) && (x < y) == (x + int_of_num(1) <= y)
      #|  (x : Int)
      #|  (y : Int)
      #|  (n : Num)
      #|  rem((m : Int), (n : Int))
      #|  div((m : Int), (n : Int))
      #|  (n : Int) == int_of_num(0)
      #|  (P : (Int, Int) -> Bool)(div((m : Int), (n : Int)), rem(m, n)) == (\226\136\131 q : Int, \226\136\131 r : Int, (n == int_of_num(0) && q == int_of_num(0) && r == m || m == q * n + r && int_of_num(0) <= r && r + int_of_num(1) <= abs(n)) && P(q, r))
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  false
      #|  (P : (Int, Int) -> Bool)(div((m : Int), (n : Int)), rem(m, n)) == (\226\136\131 q : Int, \226\136\131 r : Int, (n == int_of_num(0) && q == int_of_num(0) && r == m || m == q * n + r && (int_of_num(0) <= m && int_of_num(0) <= n \226\134\146 int_of_num(0) <= q) && int_of_num(0) <= r && r + int_of_num(1) <= abs(n)) && P(q, r))
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  false
      #|  int_of_num(0) <= (m : Int) && int_of_num(0) <= (n : Int) \226\134\146 (P : (Int, Int) -> Bool)(div(m, n), rem(m, n)) == (\226\136\131 q : Int, \226\136\131 r : Int, (n == int_of_num(0) && q == int_of_num(0) && r == m || m == q * n + r && int_of_num(0) <= q && int_of_num(0) <= r && r + int_of_num(1) <= n) && P(q, r))
      #|  div
      #|  rem
      #|  (P : (Int, Int) -> Bool)
      #|  (m : Int)
      #|  (n : Int)
      #|  op_bslash_slash
      #|  (p : Bool)
      #|  op_tilde
      #|  (n : Num) == 0 || DIV(n, 2) < n && (n == 2 * DIV(n, 2) || n == 2 * DIV(n, 2) + 1)
      #|  \226\136\128 P : (Num) -> Bool, P(0) && (\226\136\128 n : Num, P(n) \226\134\146 P(2 * n) && P(2 * n + 1)) \226\134\146 (\226\136\128 n : Num, P(n))
      #|  (n : Num) == 2 * DIV(n, 2) || n == 2 * DIV(n, 2) + 1
      #|  \226\136\128 P : (Num) -> Bool, (\226\136\128 n : Num, P(n)) == ((\226\136\128 n : Num, P(2 * n)) && (\226\136\128 n : Num, P(2 * n + 1)))
      #|  !((m : Num) <= (n : Num)) \226\134\146 n == m - 1 - (m - 1 - n)
      #|  !((m : Num) <= (p : Num)) \226\134\146 m - 1 - (m - 1 - p) == p
      #|  (m : Num) - 1 - (p : Num)
      #|  (m : Num) <= (p : Num)
      #|  (p : Num)
      #|  \226\136\128 i : Num, (P : (Num) -> Bool)((m : Num) - 1 - i)
      #|  (m : Num) == 0
      #|  \226\136\128 P : (Num) -> Bool, \226\136\128 m : Num, (\226\136\128 n : Num, m <= n \226\134\146 P(n)) && (\226\136\128 n : Num, n < m && (\226\136\128 p : Num, n < p \226\134\146 P(p)) \226\134\146 P(n)) \226\134\146 (\226\136\128 n : Num, P(n))
      #|  MIN((m : Num), (n : Num)) == (if n <= m { n } else { m })
      #|  (n : Num) == 0
      #|  (m : Num) == 0
      #|  (MIN((a : Num), (b : Num)) == 0) == (a == 0 || b == 0)
      #|  (p : Int) == int_of_num(0)
      #|  (x : Int) == int_of_num(0)
      #|  \226\136\128 x : Int, \226\136\128 p : Int, \226\136\128 m : Num, \226\136\128 n : Num, rem(rem(x, pow(p, m)), pow(p, n)) == rem(x, pow(p, MIN(m, n)))
      #|  \226\136\128 a : Num, \226\136\128 b : Num, int_of_num(num_gcd((a, b))) == gcd((int_of_num(a), int_of_num(b)))
      #|  \226\136\128 a : Num, \226\136\128 b : Num, int_of_num(num_lcm((a, b))) == lcm((int_of_num(a), int_of_num(b)))
      #|  \226\136\128 x : Num, \226\136\128 y : Num, \226\136\128 n : Num, op_eq_eq(x, y, num_mod(n)) == (MOD(x, n) == MOD(y, n))
      #|  \226\136\128 x : Num, \226\136\128 y : Num, \226\136\128 n : Num, op_eq_eq(MOD(x, n), y, num_mod(n)) == op_eq_eq(x, y, num_mod(n))
      #|  \226\136\128 x : Num, \226\136\128 y : Num, \226\136\128 n : Num, op_eq_eq(x, MOD(y, n), num_mod(n)) == op_eq_eq(x, y, num_mod(n))
      #|  \226\136\128 a : Num, \226\136\128 b : Num, \226\136\128 m : Num, \226\136\128 n : Num, op_eq_eq(a, b, mod(m * n)) \226\134\146 op_eq_eq(DIV(a, m), DIV(b, m), mod(n))
      #|  (int_of_num((m : Num)) == int_of_num((n : Num))) == (abs(int_of_num(m)) == abs(int_of_num(n)))
      #|  num_of_int(abs((x : Int)))
      #|  (x : Int)
      #|  num_divides((a : Num), (b : Num)) == (\226\136\131 x : Num, b == a * x)
      #|  ((m : Num) <= m * (n : Num)) == (m * 1 <= m * n)
      #|  \226\136\128 m : Num, \226\136\128 n : Num, m <= m * n || m * n == 0
      #|  \226\136\128 m : Num, \226\136\128 n : Num, num_divides(m, n) \226\134\146 m <= n || n == 0
      #|  (m : Num) == 0
      #|  \226\136\128 m : Num, \226\136\128 n : Num, num_divides(m, n) \226\134\146 1 <= m && m <= n || n == 0
      #|  \226\136\128 m : Num, \226\136\128 n : Num, num_divides(m, n) && (n == 0 \226\134\146 m == 0) \226\134\146 m <= n
      #|  !((m : Num) == m * (d : Num)) == (!(m == 0) && !(d == 1))
      #|  \226\136\128 m : Num, \226\136\128 n : Num, divides(m, n) && !(n == 0) && !(m == n) \226\134\146 2 * m <= n
      #|  \226\136\128 m : Num, \226\136\128 n : Num, (num_divides(m, n) && num_divides(n, m)) == (m == n)
      #|  \226\136\128 n : Num, num_divides(n, 1) == (n == 1)
      #|  (d : Num) == 0
      #|  \226\136\128 d : Num, \226\136\128 a : Num, \226\136\128 b : Num, divides(d, a) || divides(d, b) \226\134\146 DIV(a + b, d) == DIV(a, d) + DIV(b, d)
      #|  \226\136\128 m : Num, \226\136\128 n : Num, num_divides(m, n) == (MOD(n, m) == 0)
      #|  \226\136\128 m : Num, \226\136\128 n : Num, num_divides(m, n) == (DIV(n, m) * m == n)
      #|  \226\136\128 m : Num, \226\136\128 n : Num, !(n == 0) && divides(m, n) \226\134\146 DIV(n, DIV(n, m)) == m
      #|  \226\136\128 n : Num, \226\136\128 d : Num, \226\136\128 e : Num, divides(d, n) && (n == 0 \226\134\146 e == 0) \226\134\146 divides(DIV(n, d), e) == divides(n, d * e)
      #|  \226\136\128 n : Num, \226\136\128 d : Num, num_divides(d, n) \226\134\146 num_divides(DIV(n, d), n)
      #|  \226\136\128 n : Num, \226\136\128 d : Num, \226\136\128 e : Num, divides(d, n) \226\134\146 divides(e, DIV(n, d)) == divides(d * e, n)
      #|  \226\136\128 n : Num, \226\136\128 d : Num, \226\136\128 e : Num, (divides(d, n) && divides(e, DIV(n, d))) == divides(d * e, n)
      #|  \226\136\128 n : Num, \226\136\128 d : Num, \226\136\128 e : Num, num_divides(d * e, n) \226\134\146 num_divides(e, DIV(n, d))
      #|  (p : Num) == 0
      #|  ((a : Bool) \226\134\146 (b : Bool)) && a \226\134\146 a && b
      #|  (\226\136\128 m : Num, \226\136\128 n : Num, \226\136\128 p : Num, divides(p, m) \226\134\146 DIV(m * n, p) == DIV(m, p) * n) && (\226\136\128 m : Num, \226\136\128 n : Num, \226\136\128 p : Num, divides(p, n) \226\134\146 DIV(m * n, p) == m * DIV(n, p))
      #|  ((a : Bool) == (b : Bool)) == (!a == !b)
      #|  (\226\136\128 n : Num, (P : (Int) -> Bool)(int_of_num(n))) == (\226\136\128 i : Int, int_of_num(0) <= i \226\134\146 P(i)) && (\226\136\131 n : Num, P(int_of_num(n))) == (\226\136\131 i : Int, int_of_num(0) <= i && P(i))
      #|  op_eq_eq((a : Num), (b : Num), num_mod((n : Num))) && num_coprime((a, n)) \226\134\146 num_coprime((b, n))
      #|  op_eq_eq((x : Num), x, num_mod((n : Num)))
      #|  \226\136\128 a : Num, \226\136\128 n : Num, num_coprime((MOD(a, n), n)) == num_coprime((a, n))
      #|  num_coprime(((a : Num), (b : Num))) == num_coprime((b, a))
      #|  \226\136\128 a : Num, \226\136\128 n : Num, num_coprime((n, MOD(a, n))) == num_coprime((n, a))
      #|  op_eq_eq((x : Int) + (a : Int), x, mod((n : Int))) == divides(n, a)
      #|  abs((x : Int)) * int_of_num(1) <= (y : Int) \226\134\146 int_of_num(0) <= x + y
      #|  (y : Int) == int_of_num(0)
      #|  num_of_int((x : Int) + abs(x * (y : Int)))
      #|  \226\136\128 x : Int, \226\136\128 y : Int, (y == int_of_num(0) \226\134\146 int_of_num(0) <= x) \226\134\146 (\226\136\131 n : Num, op_eq_eq(int_of_num(n), x, mod(y)))
      #|  \226\136\128 a : Num, \226\136\128 b : Num, (divides(gcd((a, b)), a) && divides(gcd((a, b)), b)) && (\226\136\128 e : Num, divides(e, a) && divides(e, b) \226\134\146 divides(e, gcd((a, b))))
      #|  num_gcd(((a : Num), (b : Num)))
      #|  coprime(((a : Num), (b : Num))) == (\226\136\128 d : Num, divides(d, a) && divides(d, b) \226\134\146 d == 1)
      #|  (prime : (Num) -> Bool)((p : Num)) == (!(p == 1) && (\226\136\128 x : Num, divides(x, p) \226\134\146 x == 1 || x == p))
      #|  (p : Num) == 1
      #|  \226\136\128 p : Num, (p == 1 || prime(p)) == (\226\136\128 n : Num, divides(n, p) \226\134\146 n == 1 || n == p)
      #|  (n : Num)
      #|  (n : Num)
      #|  \226\136\128 p : Num, (p == 1 || prime(p)) == (\226\136\128 n : Num, divides(p, n) || coprime((p, n)))
      #|  !((p : Bool) && (q : Bool)) \226\134\146 q || p \226\134\146 p == !q
      #|  (p : Bool) || !p
      #|  (p : Num)
      #|  (p : Bool) && (q : Bool) \226\134\146 p == !q \226\134\146 false
      #|  1
      #|  (p : Num) == 1
      #|  (p : Num)
      #|  \226\136\128 p : Num, prime(p) == (\226\136\128 n : Num, num_coprime((p, n)) == !num_divides(p, n))
      #|  \226\136\128 d : Num, \226\136\128 a : Num, \226\136\128 b : Num, divides(d, a * b) && coprime((d, a)) \226\134\146 divides(d, b)
      #|  num_divides(0, (n : Num)) == (n == 0)
      #|  num_divides(1, (n : Num))
      #|  \226\136\128 p : Num, \226\136\128 a : Num, \226\136\128 b : Num, p == 0 || p == 1 || prime(p) \226\134\146 divides(p, a * b) == (divides(p, a) || divides(p, b))
      #|  ((n : Num) <= 1) == (n == 0 || n == 1)
      #|  ((a : Num) * (b : Num) <= b) == (a * b <= 1 * b)
      #|  ((a : Num) * (b : Num) <= a) == (a * b <= a * 1)
      #|  num_divides((n : Num), n)
      #|  (b : Num)
      #|  (a : Num)
      #|  (b : Num)
      #|  (a : Num)
      #|  ((p : Bool) || (q : Bool)) == (!p \226\134\146 q)
      #|  \226\136\128 p : Num, (p == 0 || p == 1 || prime(p)) == (\226\136\128 a : Num, \226\136\128 b : Num, divides(p, a * b) \226\134\146 divides(p, a) || divides(p, b))
      #|  :(A, Int) -> A
      #|  (real_zpow : (Real, Int) -> Real)
      #|  (real_zpow : (Real, Int) -> Real)((z : Real), (i : Int)) == (if int_of_num(0) <= i { pow(z, num_of_int(i)) } else { inv(pow(z, num_of_int(-i))) })
      #|  \226\136\128 x : Real, \226\136\128 n : Num, pow(x, n) == zpow(x, int_of_num(n))
      #|  \226\136\128 x : Real, \226\136\128 n : Num, zpow(x, int_of_num(n)) == pow(x, n)
      #|  \226\136\128 x : Real, zpow(x, int_of_num(0)) == real_of_num(1)
      #|  \226\136\128 x : Real, zpow(x, int_of_num(1)) == x
      #|  \226\136\128 x : Real, zpow(x, int_of_num(2)) == x * x
      #|  \226\136\128 n : Int, zpow(real_of_num(1), n) == real_of_num(1)
      #|  !((n : Int) == int_of_num(0)) \226\134\146 (int_of_num(0) <= -n) == !(int_of_num(0) <= n)
      #|  (n : Int) == int_of_num(0)
      #|  \226\136\128 x : Real, \226\136\128 n : Int, zpow(x, -n) == inv(zpow(x, n))
      #|  \226\136\128 x : Real, zpow(x, -int_of_num(1)) == inv(x)
      #|  \226\136\128 n : Int, zpow(real_of_num(0), n) == (if n == int_of_num(0) { real_of_num(1) } else { real_of_num(0) })
      #|  (\226\136\128 x : Real, \226\136\128 n : Num, zpow(x, int_of_num(n)) == pow(x, n)) && (\226\136\128 x : Real, \226\136\128 n : Num, zpow(x, -int_of_num(n)) == inv(pow(x, n)))
      #|  \226\136\128 x : Real, \226\136\128 n : Int, inv(zpow(x, n)) == zpow(inv(x), n)
      #|  \226\136\128 x : Real, \226\136\128 n : Int, zpow(inv(x), n) == inv(zpow(x, n))
      #|  \226\136\128 x : Real, \226\136\128 m : Int, \226\136\128 n : Int, zpow(zpow(x, m), n) == zpow(x, m * n)
      #|  \226\136\128 x : Real, \226\136\128 y : Real, \226\136\128 n : Int, zpow(x * y, n) == zpow(x, n) * zpow(y, n)
      #|  \226\136\128 x : Real, \226\136\128 y : Real, \226\136\128 n : Int, zpow(x / y, n) == zpow(x, n) / zpow(y, n)
      #|  -(n : Int) + (n + (m : Int)) == m
      #|  (p : Num)
      #|  (n : Num)
      #|  -(-(x : Int) + (y : Int)) == -y + x
      #|  (x : Real)
      #|  \226\136\128 x : Real, \226\136\128 m : Int, \226\136\128 n : Int, !(x == real_of_num(0)) \226\134\146 zpow(x, m + n) == zpow(x, m) * zpow(x, n)
      #|  \226\136\128 x : Real, \226\136\128 m : Int, \226\136\128 n : Int, !(x == real_of_num(0)) \226\134\146 zpow(x, m - n) == zpow(x, m) / zpow(x, n)
      #|  \226\136\128 x : Real, \226\136\128 n : Int, real_of_num(0) <= x \226\134\146 real_of_num(0) <= zpow(x, n)
      #|  \226\136\128 x : Real, \226\136\128 n : Int, real_of_num(0) < x \226\134\146 real_of_num(0) < zpow(x, n)
      #|  \226\136\128 x : Real, \226\136\128 n : Int, (zpow(x, n) == real_of_num(0)) == (x == real_of_num(0) && !(n == int_of_num(0)))
      #|  \226\136\128 x : Real, \226\136\128 n : Int, abs(zpow(x, n)) == zpow(abs(x), n)
      #|  \226\136\128 x : Real, \226\136\128 n : Int, real_sgn(zpow(x, n)) == zpow(real_sgn(x), n)
      #|integer =  |- (#forall:fun(fun(real,bool),bool) (\x:real. ((#=:fun(bool,fun(bool,bool)) (#integer:fun(real,bool) x:real)) (#?:fun(fun(num,bool),bool) (\n:num. ((#=:fun(real,fun(real,bool)) (#real_abs:fun(real,real) x:real)) (#real_of_num:fun(num,real) n:num)))))))
      #|is_int =  |- ((#=:fun(bool,fun(bool,bool)) (#integer:fun(real,bool) x:real)) (#?:fun(fun(num,bool),bool) (\n:num. ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(real,fun(real,bool)) x:real) (#real_of_num:fun(num,real) n:num))) ((#=:fun(real,fun(real,bool)) x:real) (#real_neg:fun(real,real) (#real_of_num:fun(num,real) n:num)))))))
      #|int_tybij =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\a:int. ((#=:fun(int,fun(int,bool)) (#int_of_real:fun(real,int) (#real_of_int:fun(int,real) a:int))) a:int)))) (#forall:fun(fun(real,bool),bool) (\r:real. ((#=:fun(bool,fun(bool,bool)) (#integer:fun(real,bool) r:real)) ((#=:fun(real,fun(real,bool)) (#real_of_int:fun(int,real) (#int_of_real:fun(real,int) r:real))) r:real)))))
      #|int_abstr =  |- ((#=:fun(int,fun(int,bool)) (#int_of_real:fun(real,int) (#real_of_int:fun(int,real) a:int))) a:int)
      #|int_rep =  |- ((#=:fun(bool,fun(bool,bool)) (#integer:fun(real,bool) r:real)) ((#=:fun(real,fun(real,bool)) (#real_of_int:fun(int,real) (#int_of_real:fun(real,int) r:real))) r:real))
      #|dest_int_rep =  |- (#forall:fun(fun(int,bool),bool) (\i:int. (#?:fun(fun(num,bool),bool) (\n:num. ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(real,fun(real,bool)) (#real_of_int:fun(int,real) i:int)) (#real_of_num:fun(num,real) n:num))) ((#=:fun(real,fun(real,bool)) (#real_of_int:fun(int,real) i:int)) (#real_neg:fun(real,real) (#real_of_num:fun(num,real) n:num))))))))
      #|INTEGER_REAL_OF_INT =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#integer:fun(real,bool) (#real_of_int:fun(int,real) x:int))))
      #|int_eq =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) x:int) y:int)) ((#=:fun(real,fun(real,bool)) (#real_of_int:fun(int,real) x:int)) (#real_of_int:fun(int,real) y:int)))))))
      #|int_le =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) x:int) y:int)) ((#real_le:fun(real,fun(real,bool)) (#real_of_int:fun(int,real) x:int)) (#real_of_int:fun(int,real) y:int)))))))
      #|int_lt =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) x:int) y:int)) ((#real_lt:fun(real,fun(real,bool)) (#real_of_int:fun(int,real) x:int)) (#real_of_int:fun(int,real) y:int)))))))
      #|int_ge =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((#int_ge:fun(int,fun(int,bool)) x:int) y:int)) ((#real_ge:fun(real,fun(real,bool)) (#real_of_int:fun(int,real) x:int)) (#real_of_int:fun(int,real) y:int)))))))
      #|int_gt =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((#int_gt:fun(int,fun(int,bool)) x:int) y:int)) ((#real_gt:fun(real,fun(real,bool)) (#real_of_int:fun(int,real) x:int)) (#real_of_int:fun(int,real) y:int)))))))
      #|int_of_num =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) n:num)) (#int_of_real:fun(real,int) (#real_of_num:fun(num,real) n:num)))))
      #|int_of_num_th =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(real,fun(real,bool)) (#real_of_int:fun(int,real) (#int_of_num:fun(num,int) n:num))) (#real_of_num:fun(num,real) n:num))))
      #|int_neg =  |- (#forall:fun(fun(int,bool),bool) (\i:int. ((#=:fun(int,fun(int,bool)) (#int_neg:fun(int,int) i:int)) (#int_of_real:fun(real,int) (#real_neg:fun(real,real) (#real_of_int:fun(int,real) i:int))))))
      #|int_neg_th =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(real,fun(real,bool)) (#real_of_int:fun(int,real) (#int_neg:fun(int,int) x:int))) (#real_neg:fun(real,real) (#real_of_int:fun(int,real) x:int)))))
      #|int_add =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(int,fun(int,bool)) ((#int_add:fun(int,fun(int,int)) x:int) y:int)) (#int_of_real:fun(real,int) ((#real_add:fun(real,fun(real,real)) (#real_of_int:fun(int,real) x:int)) (#real_of_int:fun(int,real) y:int))))))))
      #|int_add_th =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(real,fun(real,bool)) (#real_of_int:fun(int,real) ((#int_add:fun(int,fun(int,int)) x:int) y:int))) ((#real_add:fun(real,fun(real,real)) (#real_of_int:fun(int,real) x:int)) (#real_of_int:fun(int,real) y:int)))))))
      #|int_sub =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(int,fun(int,bool)) ((#int_sub:fun(int,fun(int,int)) x:int) y:int)) (#int_of_real:fun(real,int) ((#real_sub:fun(real,fun(real,real)) (#real_of_int:fun(int,real) x:int)) (#real_of_int:fun(int,real) y:int))))))))
      #|int_sub_th =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(real,fun(real,bool)) (#real_of_int:fun(int,real) ((#int_sub:fun(int,fun(int,int)) x:int) y:int))) ((#real_sub:fun(real,fun(real,real)) (#real_of_int:fun(int,real) x:int)) (#real_of_int:fun(int,real) y:int)))))))
      #|int_mul =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) x:int) y:int)) (#int_of_real:fun(real,int) ((#real_mul:fun(real,fun(real,real)) (#real_of_int:fun(int,real) x:int)) (#real_of_int:fun(int,real) y:int))))))))
      #|int_mul_th =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(real,fun(real,bool)) (#real_of_int:fun(int,real) ((#int_mul:fun(int,fun(int,int)) x:int) y:int))) ((#real_mul:fun(real,fun(real,real)) (#real_of_int:fun(int,real) x:int)) (#real_of_int:fun(int,real) y:int)))))))
      #|int_abs =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(int,fun(int,bool)) (#int_abs:fun(int,int) x:int)) (#int_of_real:fun(real,int) (#real_abs:fun(real,real) (#real_of_int:fun(int,real) x:int))))))
      #|int_abs_th =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(real,fun(real,bool)) (#real_of_int:fun(int,real) (#int_abs:fun(int,int) x:int))) (#real_abs:fun(real,real) (#real_of_int:fun(int,real) x:int)))))
      #|int_sgn =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(int,fun(int,bool)) (#int_sgn:fun(int,int) x:int)) (#int_of_real:fun(real,int) (#real_sgn:fun(real,real) (#real_of_int:fun(int,real) x:int))))))
      #|int_sgn_th =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(real,fun(real,bool)) (#real_of_int:fun(int,real) (#int_sgn:fun(int,int) x:int))) (#real_sgn:fun(real,real) (#real_of_int:fun(int,real) x:int)))))
      #|int_max =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(int,fun(int,bool)) ((#int_max:fun(int,fun(int,int)) x:int) y:int)) (#int_of_real:fun(real,int) ((#real_max:fun(real,fun(real,real)) (#real_of_int:fun(int,real) x:int)) (#real_of_int:fun(int,real) y:int))))))))
      #|int_max_th =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(real,fun(real,bool)) (#real_of_int:fun(int,real) ((#int_max:fun(int,fun(int,int)) x:int) y:int))) ((#real_max:fun(real,fun(real,real)) (#real_of_int:fun(int,real) x:int)) (#real_of_int:fun(int,real) y:int)))))))
      #|int_min =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(int,fun(int,bool)) ((#int_min:fun(int,fun(int,int)) x:int) y:int)) (#int_of_real:fun(real,int) ((#real_min:fun(real,fun(real,real)) (#real_of_int:fun(int,real) x:int)) (#real_of_int:fun(int,real) y:int))))))))
      #|int_min_th =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(real,fun(real,bool)) (#real_of_int:fun(int,real) ((#int_min:fun(int,fun(int,int)) x:int) y:int))) ((#real_min:fun(real,fun(real,real)) (#real_of_int:fun(int,real) x:int)) (#real_of_int:fun(int,real) y:int)))))))
      #|int_pow =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(int,fun(int,bool)) ((#int_pow:fun(int,fun(num,int)) x:int) n:num)) (#int_of_real:fun(real,int) ((#real_pow:fun(real,fun(num,real)) (#real_of_int:fun(int,real) x:int)) n:num)))))))
      #|int_pow_th =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(real,fun(real,bool)) (#real_of_int:fun(int,real) ((#int_pow:fun(int,fun(num,int)) x:int) n:num))) ((#real_pow:fun(real,fun(num,real)) (#real_of_int:fun(int,real) x:int)) n:num))))))
      #|REAL_OF_INT_CLAUSES =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(real,fun(real,bool)) (#real_of_int:fun(int,real) x:int)) (#real_of_int:fun(int,real) y:int))) ((#=:fun(int,fun(int,bool)) x:int) y:int))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((#real_ge:fun(real,fun(real,bool)) (#real_of_int:fun(int,real) x:int)) (#real_of_int:fun(int,real) y:int))) ((#int_ge:fun(int,fun(int,bool)) x:int) y:int))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((#real_gt:fun(real,fun(real,bool)) (#real_of_int:fun(int,real) x:int)) (#real_of_int:fun(int,real) y:int))) ((#int_gt:fun(int,fun(int,bool)) x:int) y:int))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((#real_le:fun(real,fun(real,bool)) (#real_of_int:fun(int,real) x:int)) (#real_of_int:fun(int,real) y:int))) ((#int_le:fun(int,fun(int,bool)) x:int) y:int))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) (#real_of_int:fun(int,real) x:int)) (#real_of_int:fun(int,real) y:int))) ((#int_lt:fun(int,fun(int,bool)) x:int) y:int))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(real,fun(real,bool)) ((#real_max:fun(real,fun(real,real)) (#real_of_int:fun(int,real) x:int)) (#real_of_int:fun(int,real) y:int))) (#real_of_int:fun(int,real) ((#int_max:fun(int,fun(int,int)) x:int) y:int)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(real,fun(real,bool)) ((#real_min:fun(real,fun(real,real)) (#real_of_int:fun(int,real) x:int)) (#real_of_int:fun(int,real) y:int))) (#real_of_int:fun(int,real) ((#int_min:fun(int,fun(int,int)) x:int) y:int)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) n:num)) (#real_of_int:fun(int,real) (#int_of_num:fun(num,int) n:num)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(real,fun(real,bool)) (#real_neg:fun(real,real) (#real_of_int:fun(int,real) x:int))) (#real_of_int:fun(int,real) (#int_neg:fun(int,int) x:int)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(real,fun(real,bool)) (#real_abs:fun(real,real) (#real_of_int:fun(int,real) x:int))) (#real_of_int:fun(int,real) (#int_abs:fun(int,int) x:int)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(real,fun(real,bool)) ((#real_max:fun(real,fun(real,real)) (#real_of_int:fun(int,real) x:int)) (#real_of_int:fun(int,real) y:int))) (#real_of_int:fun(int,real) ((#int_max:fun(int,fun(int,int)) x:int) y:int)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(real,fun(real,bool)) ((#real_min:fun(real,fun(real,real)) (#real_of_int:fun(int,real) x:int)) (#real_of_int:fun(int,real) y:int))) (#real_of_int:fun(int,real) ((#int_min:fun(int,fun(int,int)) x:int) y:int)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(real,fun(real,bool)) (#real_sgn:fun(real,real) (#real_of_int:fun(int,real) x:int))) (#real_of_int:fun(int,real) (#int_sgn:fun(int,int) x:int)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(real,fun(real,bool)) ((#real_add:fun(real,fun(real,real)) (#real_of_int:fun(int,real) x:int)) (#real_of_int:fun(int,real) y:int))) (#real_of_int:fun(int,real) ((#int_add:fun(int,fun(int,int)) x:int) y:int)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(real,fun(real,bool)) ((#real_sub:fun(real,fun(real,real)) (#real_of_int:fun(int,real) x:int)) (#real_of_int:fun(int,real) y:int))) (#real_of_int:fun(int,real) ((#int_sub:fun(int,fun(int,int)) x:int) y:int)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(real,fun(real,bool)) ((#real_mul:fun(real,fun(real,real)) (#real_of_int:fun(int,real) x:int)) (#real_of_int:fun(int,real) y:int))) (#real_of_int:fun(int,real) ((#int_mul:fun(int,fun(int,int)) x:int) y:int)))))))) (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(real,fun(real,bool)) ((#real_pow:fun(real,fun(num,real)) (#real_of_int:fun(int,real) x:int)) n:num)) (#real_of_int:fun(int,real) ((#int_pow:fun(int,fun(num,int)) x:int) n:num)))))))))))))))))))))))
      #|INT_IMAGE =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#\/:fun(bool,fun(bool,bool)) (#?:fun(fun(num,bool),bool) (\n:num. ((#=:fun(int,fun(int,bool)) x:int) (#int_of_num:fun(num,int) n:num))))) (#?:fun(fun(num,bool),bool) (\n:num. ((#=:fun(int,fun(int,bool)) x:int) (#int_neg:fun(int,int) (#int_of_num:fun(num,int) n:num))))))))
      #|FORALL_INT_CASES =  |- (#forall:fun(fun(fun(int,bool),bool),bool) (\P:fun(int,bool). ((#=:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\x:int. (P:fun(int,bool) x:int)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. (P:fun(int,bool) (#int_of_num:fun(num,int) n:num))))) (#forall:fun(fun(num,bool),bool) (\n:num. (P:fun(int,bool) (#int_neg:fun(int,int) (#int_of_num:fun(num,int) n:num)))))))))
      #|EXISTS_INT_CASES =  |- (#forall:fun(fun(fun(int,bool),bool),bool) (\P:fun(int,bool). ((#=:fun(bool,fun(bool,bool)) (#?:fun(fun(int,bool),bool) (\x:int. (P:fun(int,bool) x:int)))) ((#\/:fun(bool,fun(bool,bool)) (#?:fun(fun(num,bool),bool) (\n:num. (P:fun(int,bool) (#int_of_num:fun(num,int) n:num))))) (#?:fun(fun(num,bool),bool) (\n:num. (P:fun(int,bool) (#int_neg:fun(int,int) (#int_of_num:fun(num,int) n:num)))))))))
      #|INT_LT_DISCRETE =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) x:int) y:int)) ((#int_le:fun(int,fun(int,bool)) ((#int_add:fun(int,fun(int,int)) x:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) y:int))))))
      #|INT_GT_DISCRETE =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((#int_gt:fun(int,fun(int,bool)) x:int) y:int)) ((#int_ge:fun(int,fun(int,bool)) x:int) ((#int_add:fun(int,fun(int,int)) y:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))
      #|INT_ABS_0 =  |- ((#=:fun(int,fun(int,bool)) (#int_abs:fun(int,int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))
      #|INT_ABS_1 =  |- ((#=:fun(int,fun(int,bool)) (#int_abs:fun(int,int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))
      #|INT_ABS_ABS =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(int,fun(int,bool)) (#int_abs:fun(int,int) (#int_abs:fun(int,int) x:int))) (#int_abs:fun(int,int) x:int))))
      #|INT_ABS_BETWEEN =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\d:int. ((#=:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) d:int)) ((#/\:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) ((#int_sub:fun(int,fun(int,int)) x:int) d:int)) y:int)) ((#int_lt:fun(int,fun(int,bool)) y:int) ((#int_add:fun(int,fun(int,int)) x:int) d:int))))) ((#int_lt:fun(int,fun(int,bool)) (#int_abs:fun(int,int) ((#int_sub:fun(int,fun(int,int)) y:int) x:int))) d:int))))))))
      #|INT_ABS_BETWEEN1 =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) x:int) z:int)) ((#int_lt:fun(int,fun(int,bool)) (#int_abs:fun(int,int) ((#int_sub:fun(int,fun(int,int)) y:int) x:int))) ((#int_sub:fun(int,fun(int,int)) z:int) x:int)))) ((#int_lt:fun(int,fun(int,bool)) y:int) z:int))))))))
      #|INT_ABS_BETWEEN2 =  |- (#forall:fun(fun(int,bool),bool) (\x0:int. (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y0:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) x0:int) y0:int)) ((#/\:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) (#int_abs:fun(int,int) ((#int_sub:fun(int,fun(int,int)) x:int) x0:int)))) ((#int_sub:fun(int,fun(int,int)) y0:int) x0:int))) ((#int_lt:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) (#int_abs:fun(int,int) ((#int_sub:fun(int,fun(int,int)) y:int) y0:int)))) ((#int_sub:fun(int,fun(int,int)) y0:int) x0:int))))) ((#int_lt:fun(int,fun(int,bool)) x:int) y:int))))))))))
      #|INT_ABS_BOUND =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\d:int. ((#==>:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) (#int_abs:fun(int,int) ((#int_sub:fun(int,fun(int,int)) x:int) y:int))) d:int)) ((#int_lt:fun(int,fun(int,bool)) y:int) ((#int_add:fun(int,fun(int,int)) x:int) d:int)))))))))
      #|INT_ABS_BOUNDS =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\k:int. ((#=:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_abs:fun(int,int) x:int)) k:int)) ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_neg:fun(int,int) k:int)) x:int)) ((#int_le:fun(int,fun(int,bool)) x:int) k:int)))))))
      #|INT_ABS_CASES =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) x:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) (#int_abs:fun(int,int) x:int)))))
      #|INT_ABS_CIRCLE =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\h:int. ((#==>:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) (#int_abs:fun(int,int) h:int)) ((#int_sub:fun(int,fun(int,int)) (#int_abs:fun(int,int) y:int)) (#int_abs:fun(int,int) x:int)))) ((#int_lt:fun(int,fun(int,bool)) (#int_abs:fun(int,int) ((#int_add:fun(int,fun(int,int)) x:int) h:int))) (#int_abs:fun(int,int) y:int)))))))))
      #|INT_ABS_LE =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#int_le:fun(int,fun(int,bool)) x:int) (#int_abs:fun(int,int) x:int))))
      #|INT_ABS_MUL =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(int,fun(int,bool)) (#int_abs:fun(int,int) ((#int_mul:fun(int,fun(int,int)) x:int) y:int))) ((#int_mul:fun(int,fun(int,int)) (#int_abs:fun(int,int) x:int)) (#int_abs:fun(int,int) y:int)))))))
      #|INT_ABS_NEG =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(int,fun(int,bool)) (#int_abs:fun(int,int) (#int_neg:fun(int,int) x:int))) (#int_abs:fun(int,int) x:int))))
      #|INT_ABS_NUM =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(int,fun(int,bool)) (#int_abs:fun(int,int) (#int_of_num:fun(num,int) n:num))) (#int_of_num:fun(num,int) n:num))))
      #|INT_ABS_NZ =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(int,fun(int,bool)) x:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))))) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) (#int_abs:fun(int,int) x:int)))))
      #|INT_ABS_POS =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) (#int_abs:fun(int,int) x:int))))
      #|INT_ABS_POW =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(int,fun(int,bool)) (#int_abs:fun(int,int) ((#int_pow:fun(int,fun(num,int)) x:int) n:num))) ((#int_pow:fun(int,fun(num,int)) (#int_abs:fun(int,int) x:int)) n:num))))))
      #|INT_ABS_REFL =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) (#int_abs:fun(int,int) x:int)) x:int)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int))))
      #|INT_ABS_SGN =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(int,fun(int,bool)) (#int_abs:fun(int,int) (#int_sgn:fun(int,int) x:int))) (#int_sgn:fun(int,int) (#int_abs:fun(int,int) x:int)))))
      #|INT_ABS_SIGN =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#==>:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) (#int_abs:fun(int,int) ((#int_sub:fun(int,fun(int,int)) x:int) y:int))) y:int)) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int))))))
      #|INT_ABS_SIGN2 =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#==>:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) (#int_abs:fun(int,int) ((#int_sub:fun(int,fun(int,int)) x:int) y:int))) (#int_neg:fun(int,int) y:int))) ((#int_lt:fun(int,fun(int,bool)) x:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))))))))
      #|INT_ABS_STILLNZ =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#==>:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) (#int_abs:fun(int,int) ((#int_sub:fun(int,fun(int,int)) x:int) y:int))) (#int_abs:fun(int,int) y:int))) (#~:fun(bool,bool) ((#=:fun(int,fun(int,bool)) x:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))))))))
      #|INT_ABS_SUB =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(int,fun(int,bool)) (#int_abs:fun(int,int) ((#int_sub:fun(int,fun(int,int)) x:int) y:int))) (#int_abs:fun(int,int) ((#int_sub:fun(int,fun(int,int)) y:int) x:int)))))))
      #|INT_ABS_SUB_ABS =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#int_le:fun(int,fun(int,bool)) (#int_abs:fun(int,int) ((#int_sub:fun(int,fun(int,int)) (#int_abs:fun(int,int) x:int)) (#int_abs:fun(int,int) y:int)))) (#int_abs:fun(int,int) ((#int_sub:fun(int,fun(int,int)) x:int) y:int)))))))
      #|INT_ABS_TRIANGLE =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#int_le:fun(int,fun(int,bool)) (#int_abs:fun(int,int) ((#int_add:fun(int,fun(int,int)) x:int) y:int))) ((#int_add:fun(int,fun(int,int)) (#int_abs:fun(int,int) x:int)) (#int_abs:fun(int,int) y:int)))))))
      #|INT_ABS_ZERO =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) (#int_abs:fun(int,int) x:int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) ((#=:fun(int,fun(int,bool)) x:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))))))
      #|INT_ADD2_SUB2 =  |- (#forall:fun(fun(int,bool),bool) (\a:int. (#forall:fun(fun(int,bool),bool) (\b:int. (#forall:fun(fun(int,bool),bool) (\c:int. (#forall:fun(fun(int,bool),bool) (\d:int. ((#=:fun(int,fun(int,bool)) ((#int_sub:fun(int,fun(int,int)) ((#int_add:fun(int,fun(int,int)) a:int) b:int)) ((#int_add:fun(int,fun(int,int)) c:int) d:int))) ((#int_add:fun(int,fun(int,int)) ((#int_sub:fun(int,fun(int,int)) a:int) c:int)) ((#int_sub:fun(int,fun(int,int)) b:int) d:int)))))))))))
      #|INT_ADD_AC =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) ((#int_add:fun(int,fun(int,int)) m:int) n:int)) ((#int_add:fun(int,fun(int,int)) n:int) m:int))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) ((#int_add:fun(int,fun(int,int)) ((#int_add:fun(int,fun(int,int)) m:int) n:int)) p:int)) ((#int_add:fun(int,fun(int,int)) m:int) ((#int_add:fun(int,fun(int,int)) n:int) p:int)))) ((#=:fun(int,fun(int,bool)) ((#int_add:fun(int,fun(int,int)) m:int) ((#int_add:fun(int,fun(int,int)) n:int) p:int))) ((#int_add:fun(int,fun(int,int)) n:int) ((#int_add:fun(int,fun(int,int)) m:int) p:int)))))
      #|INT_ADD_ASSOC =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#=:fun(int,fun(int,bool)) ((#int_add:fun(int,fun(int,int)) x:int) ((#int_add:fun(int,fun(int,int)) y:int) z:int))) ((#int_add:fun(int,fun(int,int)) ((#int_add:fun(int,fun(int,int)) x:int) y:int)) z:int))))))))
      #|INT_ADD_LDISTRIB =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#=:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) x:int) ((#int_add:fun(int,fun(int,int)) y:int) z:int))) ((#int_add:fun(int,fun(int,int)) ((#int_mul:fun(int,fun(int,int)) x:int) y:int)) ((#int_mul:fun(int,fun(int,int)) x:int) z:int)))))))))
      #|INT_ADD_LID =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(int,fun(int,bool)) ((#int_add:fun(int,fun(int,int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int)) x:int)))
      #|INT_ADD_LINV =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(int,fun(int,bool)) ((#int_add:fun(int,fun(int,int)) (#int_neg:fun(int,int) x:int)) x:int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))))
      #|INT_ADD_RDISTRIB =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#=:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) ((#int_add:fun(int,fun(int,int)) x:int) y:int)) z:int)) ((#int_add:fun(int,fun(int,int)) ((#int_mul:fun(int,fun(int,int)) x:int) z:int)) ((#int_mul:fun(int,fun(int,int)) y:int) z:int)))))))))
      #|INT_ADD_RID =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(int,fun(int,bool)) ((#int_add:fun(int,fun(int,int)) x:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) x:int)))
      #|INT_ADD_RINV =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(int,fun(int,bool)) ((#int_add:fun(int,fun(int,int)) x:int) (#int_neg:fun(int,int) x:int))) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))))
      #|INT_ADD_SUB =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(int,fun(int,bool)) ((#int_sub:fun(int,fun(int,int)) ((#int_add:fun(int,fun(int,int)) x:int) y:int)) x:int)) y:int)))))
      #|INT_ADD_SUB2 =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(int,fun(int,bool)) ((#int_sub:fun(int,fun(int,int)) x:int) ((#int_add:fun(int,fun(int,int)) x:int) y:int))) (#int_neg:fun(int,int) y:int))))))
      #|INT_ADD_SYM =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(int,fun(int,bool)) ((#int_add:fun(int,fun(int,int)) x:int) y:int)) ((#int_add:fun(int,fun(int,int)) y:int) x:int))))))
      #|INT_BOUNDS_LE =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\k:int. ((#=:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_neg:fun(int,int) k:int)) x:int)) ((#int_le:fun(int,fun(int,bool)) x:int) k:int))) ((#int_le:fun(int,fun(int,bool)) (#int_abs:fun(int,int) x:int)) k:int))))))
      #|INT_BOUNDS_LT =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\k:int. ((#=:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) (#int_neg:fun(int,int) k:int)) x:int)) ((#int_lt:fun(int,fun(int,bool)) x:int) k:int))) ((#int_lt:fun(int,fun(int,bool)) (#int_abs:fun(int,int) x:int)) k:int))))))
      #|INT_DIFFSQ =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) ((#int_add:fun(int,fun(int,int)) x:int) y:int)) ((#int_sub:fun(int,fun(int,int)) x:int) y:int))) ((#int_sub:fun(int,fun(int,int)) ((#int_mul:fun(int,fun(int,int)) x:int) x:int)) ((#int_mul:fun(int,fun(int,int)) y:int) y:int)))))))
      #|INT_ENTIRE =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) x:int) y:int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) x:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) ((#=:fun(int,fun(int,bool)) y:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))))))))
      #|INT_EQ_ADD_LCANCEL =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) ((#int_add:fun(int,fun(int,int)) x:int) y:int)) ((#int_add:fun(int,fun(int,int)) x:int) z:int))) ((#=:fun(int,fun(int,bool)) y:int) z:int))))))))
      #|INT_EQ_ADD_LCANCEL_0 =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) ((#int_add:fun(int,fun(int,int)) x:int) y:int)) x:int)) ((#=:fun(int,fun(int,bool)) y:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))))))))
      #|INT_EQ_ADD_RCANCEL =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) ((#int_add:fun(int,fun(int,int)) x:int) z:int)) ((#int_add:fun(int,fun(int,int)) y:int) z:int))) ((#=:fun(int,fun(int,bool)) x:int) y:int))))))))
      #|INT_EQ_ADD_RCANCEL_0 =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) ((#int_add:fun(int,fun(int,int)) x:int) y:int)) y:int)) ((#=:fun(int,fun(int,bool)) x:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))))))))
      #|INT_EQ_IMP_LE =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#==>:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) x:int) y:int)) ((#int_le:fun(int,fun(int,bool)) x:int) y:int))))))
      #|INT_EQ_LCANCEL_IMP =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(int,fun(int,bool)) z:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))))) ((#=:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) z:int) x:int)) ((#int_mul:fun(int,fun(int,int)) z:int) y:int)))) ((#=:fun(int,fun(int,bool)) x:int) y:int))))))))
      #|INT_EQ_MUL_LCANCEL =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) x:int) y:int)) ((#int_mul:fun(int,fun(int,int)) x:int) z:int))) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) x:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) ((#=:fun(int,fun(int,bool)) y:int) z:int)))))))))
      #|INT_EQ_MUL_RCANCEL =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) x:int) z:int)) ((#int_mul:fun(int,fun(int,int)) y:int) z:int))) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) x:int) y:int)) ((#=:fun(int,fun(int,bool)) z:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))))))))))
      #|INT_EQ_NEG2 =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) (#int_neg:fun(int,int) x:int)) (#int_neg:fun(int,int) y:int))) ((#=:fun(int,fun(int,bool)) x:int) y:int))))))
      #|INT_EQ_RCANCEL_IMP =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(int,fun(int,bool)) z:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))))) ((#=:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) x:int) z:int)) ((#int_mul:fun(int,fun(int,int)) y:int) z:int)))) ((#=:fun(int,fun(int,bool)) x:int) y:int))))))))
      #|INT_EQ_SGN_ABS =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) x:int) y:int)) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) (#int_sgn:fun(int,int) x:int)) (#int_sgn:fun(int,int) y:int))) ((#=:fun(int,fun(int,bool)) (#int_abs:fun(int,int) x:int)) (#int_abs:fun(int,int) y:int))))))))
      #|INT_EQ_SQUARE_ABS =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) (#int_abs:fun(int,int) x:int)) (#int_abs:fun(int,int) y:int))) ((#=:fun(int,fun(int,bool)) ((#int_pow:fun(int,fun(num,int)) x:int) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#int_pow:fun(int,fun(num,int)) y:int) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))
      #|INT_EQ_SUB_LADD =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) x:int) ((#int_sub:fun(int,fun(int,int)) y:int) z:int))) ((#=:fun(int,fun(int,bool)) ((#int_add:fun(int,fun(int,int)) x:int) z:int)) y:int))))))))
      #|INT_EQ_SUB_RADD =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) ((#int_sub:fun(int,fun(int,int)) x:int) y:int)) z:int)) ((#=:fun(int,fun(int,bool)) x:int) ((#int_add:fun(int,fun(int,int)) z:int) y:int)))))))))
      #|INT_EVENPOW_ABS =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) (#EVEN:fun(num,bool) n:num)) ((#=:fun(int,fun(int,bool)) ((#int_pow:fun(int,fun(num,int)) (#int_abs:fun(int,int) x:int)) n:num)) ((#int_pow:fun(int,fun(num,int)) x:int) n:num)))))))
      #|INT_LET_ADD =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int)) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) y:int))) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) ((#int_add:fun(int,fun(int,int)) x:int) y:int)))))))
      #|INT_LET_ADD2 =  |- (#forall:fun(fun(int,bool),bool) (\w:int. (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) w:int) x:int)) ((#int_lt:fun(int,fun(int,bool)) y:int) z:int))) ((#int_lt:fun(int,fun(int,bool)) ((#int_add:fun(int,fun(int,int)) w:int) y:int)) ((#int_add:fun(int,fun(int,int)) x:int) z:int)))))))))))
      #|INT_LET_ANTISYM =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#~:fun(bool,bool) ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) x:int) y:int)) ((#int_lt:fun(int,fun(int,bool)) y:int) x:int)))))))
      #|INT_LET_TOTAL =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#\/:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) x:int) y:int)) ((#int_lt:fun(int,fun(int,bool)) y:int) x:int))))))
      #|INT_LET_TRANS =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) x:int) y:int)) ((#int_lt:fun(int,fun(int,bool)) y:int) z:int))) ((#int_lt:fun(int,fun(int,bool)) x:int) z:int))))))))
      #|INT_LE_01 =  |- ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))
      #|INT_LE_ADD =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) y:int))) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) ((#int_add:fun(int,fun(int,int)) x:int) y:int)))))))
      #|INT_LE_ADD2 =  |- (#forall:fun(fun(int,bool),bool) (\w:int. (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) w:int) x:int)) ((#int_le:fun(int,fun(int,bool)) y:int) z:int))) ((#int_le:fun(int,fun(int,bool)) ((#int_add:fun(int,fun(int,int)) w:int) y:int)) ((#int_add:fun(int,fun(int,int)) x:int) z:int)))))))))))
      #|INT_LE_ADDL =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) y:int) ((#int_add:fun(int,fun(int,int)) x:int) y:int))) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int))))))
      #|INT_LE_ADDR =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) x:int) ((#int_add:fun(int,fun(int,int)) x:int) y:int))) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) y:int))))))
      #|INT_LE_ANTISYM =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) x:int) y:int)) ((#int_le:fun(int,fun(int,bool)) y:int) x:int))) ((#=:fun(int,fun(int,bool)) x:int) y:int))))))
      #|INT_LE_DOUBLE =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) ((#int_add:fun(int,fun(int,int)) x:int) x:int))) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int))))
      #|INT_LE_LADD =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#=:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) ((#int_add:fun(int,fun(int,int)) x:int) y:int)) ((#int_add:fun(int,fun(int,int)) x:int) z:int))) ((#int_le:fun(int,fun(int,bool)) y:int) z:int))))))))
      #|INT_LE_LADD_IMP =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#==>:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) y:int) z:int)) ((#int_le:fun(int,fun(int,bool)) ((#int_add:fun(int,fun(int,int)) x:int) y:int)) ((#int_add:fun(int,fun(int,int)) x:int) z:int)))))))))
      #|INT_LE_LCANCEL_IMP =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int)) ((#int_le:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) x:int) y:int)) ((#int_mul:fun(int,fun(int,int)) x:int) z:int)))) ((#int_le:fun(int,fun(int,bool)) y:int) z:int))))))))
      #|INT_LE_LMUL =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int)) ((#int_le:fun(int,fun(int,bool)) y:int) z:int))) ((#int_le:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) x:int) y:int)) ((#int_mul:fun(int,fun(int,int)) x:int) z:int)))))))))
      #|INT_LE_LMUL_EQ =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#==>:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) z:int)) ((#=:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) z:int) x:int)) ((#int_mul:fun(int,fun(int,int)) z:int) y:int))) ((#int_le:fun(int,fun(int,bool)) x:int) y:int)))))))))
      #|INT_LE_LNEG =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_neg:fun(int,int) x:int)) y:int)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) ((#int_add:fun(int,fun(int,int)) x:int) y:int)))))))
      #|INT_LE_LT =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) x:int) y:int)) ((#\/:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) x:int) y:int)) ((#=:fun(int,fun(int,bool)) x:int) y:int)))))))
      #|INT_LE_MAX =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#=:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) z:int) ((#int_max:fun(int,fun(int,int)) x:int) y:int))) ((#\/:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) z:int) x:int)) ((#int_le:fun(int,fun(int,bool)) z:int) y:int)))))))))
      #|INT_LE_MIN =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#=:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) z:int) ((#int_min:fun(int,fun(int,int)) x:int) y:int))) ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) z:int) x:int)) ((#int_le:fun(int,fun(int,bool)) z:int) y:int)))))))))
      #|INT_LE_MUL =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) y:int))) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) ((#int_mul:fun(int,fun(int,int)) x:int) y:int)))))))
      #|INT_LE_MUL2 =  |- (#forall:fun(fun(int,bool),bool) (\w:int. (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) w:int)) ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) w:int) x:int)) ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) y:int)) ((#int_le:fun(int,fun(int,bool)) y:int) z:int))))) ((#int_le:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) w:int) y:int)) ((#int_mul:fun(int,fun(int,int)) x:int) z:int)))))))))))
      #|INT_LE_MUL_EQ =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#==>:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int)) ((#=:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) ((#int_mul:fun(int,fun(int,int)) x:int) y:int))) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) y:int)))))))) (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#==>:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) y:int)) ((#=:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) ((#int_mul:fun(int,fun(int,int)) x:int) y:int))) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int))))))))
      #|INT_LE_NEG2 =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_neg:fun(int,int) x:int)) (#int_neg:fun(int,int) y:int))) ((#int_le:fun(int,fun(int,bool)) y:int) x:int))))))
      #|INT_LE_NEGL =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_neg:fun(int,int) x:int)) x:int)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int))))
      #|INT_LE_NEGR =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) x:int) (#int_neg:fun(int,int) x:int))) ((#int_le:fun(int,fun(int,bool)) x:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))))))
      #|INT_LE_NEGTOTAL =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#\/:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) (#int_neg:fun(int,int) x:int)))))
      #|INT_LE_POW2 =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) ((#int_pow:fun(int,fun(num,int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) n:num))))
      #|INT_LE_POW_2 =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) ((#int_pow:fun(int,fun(num,int)) x:int) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))
      #|INT_LE_RADD =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#=:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) ((#int_add:fun(int,fun(int,int)) x:int) z:int)) ((#int_add:fun(int,fun(int,int)) y:int) z:int))) ((#int_le:fun(int,fun(int,bool)) x:int) y:int))))))))
      #|INT_LE_RCANCEL_IMP =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) z:int)) ((#int_le:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) x:int) z:int)) ((#int_mul:fun(int,fun(int,int)) y:int) z:int)))) ((#int_le:fun(int,fun(int,bool)) x:int) y:int))))))))
      #|INT_LE_REFL =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#int_le:fun(int,fun(int,bool)) x:int) x:int)))
      #|INT_LE_RMUL =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) x:int) y:int)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) z:int))) ((#int_le:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) x:int) z:int)) ((#int_mul:fun(int,fun(int,int)) y:int) z:int)))))))))
      #|INT_LE_RMUL_EQ =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#==>:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) z:int)) ((#=:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) x:int) z:int)) ((#int_mul:fun(int,fun(int,int)) y:int) z:int))) ((#int_le:fun(int,fun(int,bool)) x:int) y:int)))))))))
      #|INT_LE_RNEG =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) x:int) (#int_neg:fun(int,int) y:int))) ((#int_le:fun(int,fun(int,bool)) ((#int_add:fun(int,fun(int,int)) x:int) y:int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))))))))
      #|INT_LE_SQUARE =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) ((#int_mul:fun(int,fun(int,int)) x:int) x:int))))
      #|INT_LE_SQUARE_ABS =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_abs:fun(int,int) x:int)) (#int_abs:fun(int,int) y:int))) ((#int_le:fun(int,fun(int,bool)) ((#int_pow:fun(int,fun(num,int)) x:int) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#int_pow:fun(int,fun(num,int)) y:int) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))
      #|INT_LE_SUB_LADD =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#=:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) x:int) ((#int_sub:fun(int,fun(int,int)) y:int) z:int))) ((#int_le:fun(int,fun(int,bool)) ((#int_add:fun(int,fun(int,int)) x:int) z:int)) y:int))))))))
      #|INT_LE_SUB_RADD =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#=:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) ((#int_sub:fun(int,fun(int,int)) x:int) y:int)) z:int)) ((#int_le:fun(int,fun(int,bool)) x:int) ((#int_add:fun(int,fun(int,int)) z:int) y:int)))))))))
      #|INT_LE_TOTAL =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#\/:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) x:int) y:int)) ((#int_le:fun(int,fun(int,bool)) y:int) x:int))))))
      #|INT_LE_TRANS =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) x:int) y:int)) ((#int_le:fun(int,fun(int,bool)) y:int) z:int))) ((#int_le:fun(int,fun(int,bool)) x:int) z:int))))))))
      #|INT_LNEG_UNIQ =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) ((#int_add:fun(int,fun(int,int)) x:int) y:int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) ((#=:fun(int,fun(int,bool)) x:int) (#int_neg:fun(int,int) y:int)))))))
      #|INT_LTE_ADD =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) y:int))) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) ((#int_add:fun(int,fun(int,int)) x:int) y:int)))))))
      #|INT_LTE_ADD2 =  |- (#forall:fun(fun(int,bool),bool) (\w:int. (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) w:int) x:int)) ((#int_le:fun(int,fun(int,bool)) y:int) z:int))) ((#int_lt:fun(int,fun(int,bool)) ((#int_add:fun(int,fun(int,int)) w:int) y:int)) ((#int_add:fun(int,fun(int,int)) x:int) z:int)))))))))))
      #|INT_LTE_ANTISYM =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#~:fun(bool,bool) ((#/\:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) x:int) y:int)) ((#int_le:fun(int,fun(int,bool)) y:int) x:int)))))))
      #|INT_LTE_TOTAL =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#\/:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) x:int) y:int)) ((#int_le:fun(int,fun(int,bool)) y:int) x:int))))))
      #|INT_LTE_TRANS =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) x:int) y:int)) ((#int_le:fun(int,fun(int,bool)) y:int) z:int))) ((#int_lt:fun(int,fun(int,bool)) x:int) z:int))))))))
      #|INT_LT_01 =  |- ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))
      #|INT_LT_ADD =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int)) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) y:int))) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) ((#int_add:fun(int,fun(int,int)) x:int) y:int)))))))
      #|INT_LT_ADD1 =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#==>:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) x:int) y:int)) ((#int_lt:fun(int,fun(int,bool)) x:int) ((#int_add:fun(int,fun(int,int)) y:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))
      #|INT_LT_ADD2 =  |- (#forall:fun(fun(int,bool),bool) (\w:int. (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) w:int) x:int)) ((#int_lt:fun(int,fun(int,bool)) y:int) z:int))) ((#int_lt:fun(int,fun(int,bool)) ((#int_add:fun(int,fun(int,int)) w:int) y:int)) ((#int_add:fun(int,fun(int,int)) x:int) z:int)))))))))))
      #|INT_LT_ADDL =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) y:int) ((#int_add:fun(int,fun(int,int)) x:int) y:int))) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int))))))
      #|INT_LT_ADDNEG =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#=:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) y:int) ((#int_add:fun(int,fun(int,int)) x:int) (#int_neg:fun(int,int) z:int)))) ((#int_lt:fun(int,fun(int,bool)) ((#int_add:fun(int,fun(int,int)) y:int) z:int)) x:int))))))))
      #|INT_LT_ADDNEG2 =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#=:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) ((#int_add:fun(int,fun(int,int)) x:int) (#int_neg:fun(int,int) y:int))) z:int)) ((#int_lt:fun(int,fun(int,bool)) x:int) ((#int_add:fun(int,fun(int,int)) z:int) y:int)))))))))
      #|INT_LT_ADDR =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) x:int) ((#int_add:fun(int,fun(int,int)) x:int) y:int))) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) y:int))))))
      #|INT_LT_ADD_SUB =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#=:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) ((#int_add:fun(int,fun(int,int)) x:int) y:int)) z:int)) ((#int_lt:fun(int,fun(int,bool)) x:int) ((#int_sub:fun(int,fun(int,int)) z:int) y:int)))))))))
      #|INT_LT_ANTISYM =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#~:fun(bool,bool) ((#/\:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) x:int) y:int)) ((#int_lt:fun(int,fun(int,bool)) y:int) x:int)))))))
      #|INT_LT_GT =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#==>:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) x:int) y:int)) (#~:fun(bool,bool) ((#int_lt:fun(int,fun(int,bool)) y:int) x:int)))))))
      #|INT_LT_IMP_LE =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#==>:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) x:int) y:int)) ((#int_le:fun(int,fun(int,bool)) x:int) y:int))))))
      #|INT_LT_IMP_NE =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#==>:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) x:int) y:int)) (#~:fun(bool,bool) ((#=:fun(int,fun(int,bool)) x:int) y:int)))))))
      #|INT_LT_LADD =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#=:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) ((#int_add:fun(int,fun(int,int)) x:int) y:int)) ((#int_add:fun(int,fun(int,int)) x:int) z:int))) ((#int_lt:fun(int,fun(int,bool)) y:int) z:int))))))))
      #|INT_LT_LADD_IMP =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#==>:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) y:int) z:int)) ((#int_lt:fun(int,fun(int,bool)) ((#int_add:fun(int,fun(int,int)) x:int) y:int)) ((#int_add:fun(int,fun(int,int)) x:int) z:int)))))))))
      #|INT_LT_LCANCEL_IMP =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int)) ((#int_lt:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) x:int) y:int)) ((#int_mul:fun(int,fun(int,int)) x:int) z:int)))) ((#int_lt:fun(int,fun(int,bool)) y:int) z:int))))))))
      #|INT_LT_LE =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) x:int) y:int)) ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) x:int) y:int)) (#~:fun(bool,bool) ((#=:fun(int,fun(int,bool)) x:int) y:int))))))))
      #|INT_LT_LMUL =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int)) ((#int_lt:fun(int,fun(int,bool)) y:int) z:int))) ((#int_lt:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) x:int) y:int)) ((#int_mul:fun(int,fun(int,int)) x:int) z:int)))))))))
      #|INT_LT_LMUL_EQ =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#==>:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) z:int)) ((#=:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) z:int) x:int)) ((#int_mul:fun(int,fun(int,int)) z:int) y:int))) ((#int_lt:fun(int,fun(int,bool)) x:int) y:int)))))))))
      #|INT_LT_LNEG =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) (#int_neg:fun(int,int) x:int)) y:int)) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) ((#int_add:fun(int,fun(int,int)) x:int) y:int)))))))
      #|INT_LT_MAX =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#=:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) z:int) ((#int_max:fun(int,fun(int,int)) x:int) y:int))) ((#\/:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) z:int) x:int)) ((#int_lt:fun(int,fun(int,bool)) z:int) y:int)))))))))
      #|INT_LT_MIN =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#=:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) z:int) ((#int_min:fun(int,fun(int,int)) x:int) y:int))) ((#/\:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) z:int) x:int)) ((#int_lt:fun(int,fun(int,bool)) z:int) y:int)))))))))
      #|INT_LT_MUL =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int)) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) y:int))) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) ((#int_mul:fun(int,fun(int,int)) x:int) y:int)))))))
      #|INT_LT_MUL2 =  |- (#forall:fun(fun(int,bool),bool) (\w:int. (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) w:int)) ((#/\:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) w:int) x:int)) ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) y:int)) ((#int_lt:fun(int,fun(int,bool)) y:int) z:int))))) ((#int_lt:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) w:int) y:int)) ((#int_mul:fun(int,fun(int,int)) x:int) z:int)))))))))))
      #|INT_LT_MUL_EQ =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#==>:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int)) ((#=:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) ((#int_mul:fun(int,fun(int,int)) x:int) y:int))) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) y:int)))))))) (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#==>:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) y:int)) ((#=:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) ((#int_mul:fun(int,fun(int,int)) x:int) y:int))) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int))))))))
      #|INT_LT_NEG2 =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) (#int_neg:fun(int,int) x:int)) (#int_neg:fun(int,int) y:int))) ((#int_lt:fun(int,fun(int,bool)) y:int) x:int))))))
      #|INT_LT_NEGTOTAL =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) x:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) ((#\/:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int)) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) (#int_neg:fun(int,int) x:int))))))
      #|INT_LT_POW2 =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) ((#int_pow:fun(int,fun(num,int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) n:num))))
      #|INT_LT_POW_2 =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) ((#int_pow:fun(int,fun(num,int)) x:int) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) (#~:fun(bool,bool) ((#=:fun(int,fun(int,bool)) x:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))))))
      #|INT_LT_RADD =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#=:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) ((#int_add:fun(int,fun(int,int)) x:int) z:int)) ((#int_add:fun(int,fun(int,int)) y:int) z:int))) ((#int_lt:fun(int,fun(int,bool)) x:int) y:int))))))))
      #|INT_LT_RCANCEL_IMP =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) z:int)) ((#int_lt:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) x:int) z:int)) ((#int_mul:fun(int,fun(int,int)) y:int) z:int)))) ((#int_lt:fun(int,fun(int,bool)) x:int) y:int))))))))
      #|INT_LT_REFL =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#~:fun(bool,bool) ((#int_lt:fun(int,fun(int,bool)) x:int) x:int))))
      #|INT_LT_RMUL =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) x:int) y:int)) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) z:int))) ((#int_lt:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) x:int) z:int)) ((#int_mul:fun(int,fun(int,int)) y:int) z:int)))))))))
      #|INT_LT_RMUL_EQ =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#==>:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) z:int)) ((#=:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) x:int) z:int)) ((#int_mul:fun(int,fun(int,int)) y:int) z:int))) ((#int_lt:fun(int,fun(int,bool)) x:int) y:int)))))))))
      #|INT_LT_RNEG =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) x:int) (#int_neg:fun(int,int) y:int))) ((#int_lt:fun(int,fun(int,bool)) ((#int_add:fun(int,fun(int,int)) x:int) y:int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))))))))
      #|INT_LT_SQUARE =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) ((#int_mul:fun(int,fun(int,int)) x:int) x:int))) (#~:fun(bool,bool) ((#=:fun(int,fun(int,bool)) x:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))))))
      #|INT_LT_SQUARE_ABS =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) (#int_abs:fun(int,int) x:int)) (#int_abs:fun(int,int) y:int))) ((#int_lt:fun(int,fun(int,bool)) ((#int_pow:fun(int,fun(num,int)) x:int) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#int_pow:fun(int,fun(num,int)) y:int) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))
      #|INT_LT_SUB_LADD =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#=:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) x:int) ((#int_sub:fun(int,fun(int,int)) y:int) z:int))) ((#int_lt:fun(int,fun(int,bool)) ((#int_add:fun(int,fun(int,int)) x:int) z:int)) y:int))))))))
      #|INT_LT_SUB_RADD =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#=:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) ((#int_sub:fun(int,fun(int,int)) x:int) y:int)) z:int)) ((#int_lt:fun(int,fun(int,bool)) x:int) ((#int_add:fun(int,fun(int,int)) z:int) y:int)))))))))
      #|INT_LT_TOTAL =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) x:int) y:int)) ((#\/:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) x:int) y:int)) ((#int_lt:fun(int,fun(int,bool)) y:int) x:int)))))))
      #|INT_LT_TRANS =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) x:int) y:int)) ((#int_lt:fun(int,fun(int,bool)) y:int) z:int))) ((#int_lt:fun(int,fun(int,bool)) x:int) z:int))))))))
      #|INT_MAX_ACI =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) ((#int_max:fun(int,fun(int,int)) x:int) y:int)) ((#int_max:fun(int,fun(int,int)) y:int) x:int))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) ((#int_max:fun(int,fun(int,int)) ((#int_max:fun(int,fun(int,int)) x:int) y:int)) z:int)) ((#int_max:fun(int,fun(int,int)) x:int) ((#int_max:fun(int,fun(int,int)) y:int) z:int)))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) ((#int_max:fun(int,fun(int,int)) x:int) ((#int_max:fun(int,fun(int,int)) y:int) z:int))) ((#int_max:fun(int,fun(int,int)) y:int) ((#int_max:fun(int,fun(int,int)) x:int) z:int)))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) ((#int_max:fun(int,fun(int,int)) x:int) x:int)) x:int)) ((#=:fun(int,fun(int,bool)) ((#int_max:fun(int,fun(int,int)) x:int) ((#int_max:fun(int,fun(int,int)) x:int) y:int))) ((#int_max:fun(int,fun(int,int)) x:int) y:int))))))
      #|INT_MAX_ASSOC =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#=:fun(int,fun(int,bool)) ((#int_max:fun(int,fun(int,int)) x:int) ((#int_max:fun(int,fun(int,int)) y:int) z:int))) ((#int_max:fun(int,fun(int,int)) ((#int_max:fun(int,fun(int,int)) x:int) y:int)) z:int))))))))
      #|INT_MAX_LE =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#=:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) ((#int_max:fun(int,fun(int,int)) x:int) y:int)) z:int)) ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) x:int) z:int)) ((#int_le:fun(int,fun(int,bool)) y:int) z:int)))))))))
      #|INT_MAX_LT =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#=:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) ((#int_max:fun(int,fun(int,int)) x:int) y:int)) z:int)) ((#/\:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) x:int) z:int)) ((#int_lt:fun(int,fun(int,bool)) y:int) z:int)))))))))
      #|INT_MAX_MAX =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) x:int) ((#int_max:fun(int,fun(int,int)) x:int) y:int))) ((#int_le:fun(int,fun(int,bool)) y:int) ((#int_max:fun(int,fun(int,int)) x:int) y:int)))))))
      #|INT_MAX_MIN =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(int,fun(int,bool)) ((#int_max:fun(int,fun(int,int)) x:int) y:int)) (#int_neg:fun(int,int) ((#int_min:fun(int,fun(int,int)) (#int_neg:fun(int,int) x:int)) (#int_neg:fun(int,int) y:int))))))))
      #|INT_MAX_SYM =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(int,fun(int,bool)) ((#int_max:fun(int,fun(int,int)) x:int) y:int)) ((#int_max:fun(int,fun(int,int)) y:int) x:int))))))
      #|INT_MIN_ACI =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) ((#int_min:fun(int,fun(int,int)) x:int) y:int)) ((#int_min:fun(int,fun(int,int)) y:int) x:int))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) ((#int_min:fun(int,fun(int,int)) ((#int_min:fun(int,fun(int,int)) x:int) y:int)) z:int)) ((#int_min:fun(int,fun(int,int)) x:int) ((#int_min:fun(int,fun(int,int)) y:int) z:int)))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) ((#int_min:fun(int,fun(int,int)) x:int) ((#int_min:fun(int,fun(int,int)) y:int) z:int))) ((#int_min:fun(int,fun(int,int)) y:int) ((#int_min:fun(int,fun(int,int)) x:int) z:int)))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) ((#int_min:fun(int,fun(int,int)) x:int) x:int)) x:int)) ((#=:fun(int,fun(int,bool)) ((#int_min:fun(int,fun(int,int)) x:int) ((#int_min:fun(int,fun(int,int)) x:int) y:int))) ((#int_min:fun(int,fun(int,int)) x:int) y:int))))))
      #|INT_MIN_ASSOC =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#=:fun(int,fun(int,bool)) ((#int_min:fun(int,fun(int,int)) x:int) ((#int_min:fun(int,fun(int,int)) y:int) z:int))) ((#int_min:fun(int,fun(int,int)) ((#int_min:fun(int,fun(int,int)) x:int) y:int)) z:int))))))))
      #|INT_MIN_LE =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#=:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) ((#int_min:fun(int,fun(int,int)) x:int) y:int)) z:int)) ((#\/:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) x:int) z:int)) ((#int_le:fun(int,fun(int,bool)) y:int) z:int)))))))))
      #|INT_MIN_LT =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#=:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) ((#int_min:fun(int,fun(int,int)) x:int) y:int)) z:int)) ((#\/:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) x:int) z:int)) ((#int_lt:fun(int,fun(int,bool)) y:int) z:int)))))))))
      #|INT_MIN_MAX =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(int,fun(int,bool)) ((#int_min:fun(int,fun(int,int)) x:int) y:int)) (#int_neg:fun(int,int) ((#int_max:fun(int,fun(int,int)) (#int_neg:fun(int,int) x:int)) (#int_neg:fun(int,int) y:int))))))))
      #|INT_MIN_MIN =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) ((#int_min:fun(int,fun(int,int)) x:int) y:int)) x:int)) ((#int_le:fun(int,fun(int,bool)) ((#int_min:fun(int,fun(int,int)) x:int) y:int)) y:int))))))
      #|INT_MIN_SYM =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(int,fun(int,bool)) ((#int_min:fun(int,fun(int,int)) x:int) y:int)) ((#int_min:fun(int,fun(int,int)) y:int) x:int))))))
      #|INT_MUL_2 =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) x:int)) ((#int_add:fun(int,fun(int,int)) x:int) x:int))))
      #|INT_MUL_AC =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) m:int) n:int)) ((#int_mul:fun(int,fun(int,int)) n:int) m:int))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) ((#int_mul:fun(int,fun(int,int)) m:int) n:int)) p:int)) ((#int_mul:fun(int,fun(int,int)) m:int) ((#int_mul:fun(int,fun(int,int)) n:int) p:int)))) ((#=:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) m:int) ((#int_mul:fun(int,fun(int,int)) n:int) p:int))) ((#int_mul:fun(int,fun(int,int)) n:int) ((#int_mul:fun(int,fun(int,int)) m:int) p:int)))))
      #|INT_MUL_ASSOC =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#=:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) x:int) ((#int_mul:fun(int,fun(int,int)) y:int) z:int))) ((#int_mul:fun(int,fun(int,int)) ((#int_mul:fun(int,fun(int,int)) x:int) y:int)) z:int))))))))
      #|INT_MUL_LID =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) x:int)) x:int)))
      #|INT_MUL_LNEG =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) (#int_neg:fun(int,int) x:int)) y:int)) (#int_neg:fun(int,int) ((#int_mul:fun(int,fun(int,int)) x:int) y:int)))))))
      #|INT_MUL_LZERO =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))))
      #|INT_MUL_POS_LE =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) ((#int_mul:fun(int,fun(int,int)) x:int) y:int))) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) x:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) y:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) ((#\/:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int)) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) y:int))) ((#/\:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) x:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) ((#int_lt:fun(int,fun(int,bool)) y:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))))))))))))
      #|INT_MUL_POS_LT =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) ((#int_mul:fun(int,fun(int,int)) x:int) y:int))) ((#\/:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int)) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) y:int))) ((#/\:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) x:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) ((#int_lt:fun(int,fun(int,bool)) y:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))))))))))
      #|INT_MUL_RID =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) x:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) x:int)))
      #|INT_MUL_RNEG =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) x:int) (#int_neg:fun(int,int) y:int))) (#int_neg:fun(int,int) ((#int_mul:fun(int,fun(int,int)) x:int) y:int)))))))
      #|INT_MUL_RZERO =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) x:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))))
      #|INT_MUL_SYM =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) x:int) y:int)) ((#int_mul:fun(int,fun(int,int)) y:int) x:int))))))
      #|INT_NEG_0 =  |- ((#=:fun(int,fun(int,bool)) (#int_neg:fun(int,int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))
      #|INT_NEG_ADD =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(int,fun(int,bool)) (#int_neg:fun(int,int) ((#int_add:fun(int,fun(int,int)) x:int) y:int))) ((#int_add:fun(int,fun(int,int)) (#int_neg:fun(int,int) x:int)) (#int_neg:fun(int,int) y:int)))))))
      #|INT_NEG_EQ =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) (#int_neg:fun(int,int) x:int)) y:int)) ((#=:fun(int,fun(int,bool)) x:int) (#int_neg:fun(int,int) y:int)))))))
      #|INT_NEG_EQ_0 =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) (#int_neg:fun(int,int) x:int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) ((#=:fun(int,fun(int,bool)) x:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))))))
      #|INT_NEG_GE0 =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) (#int_neg:fun(int,int) x:int))) ((#int_le:fun(int,fun(int,bool)) x:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))))))
      #|INT_NEG_GT0 =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) (#int_neg:fun(int,int) x:int))) ((#int_lt:fun(int,fun(int,bool)) x:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))))))
      #|INT_NEG_LE0 =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_neg:fun(int,int) x:int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int))))
      #|INT_NEG_LMUL =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(int,fun(int,bool)) (#int_neg:fun(int,int) ((#int_mul:fun(int,fun(int,int)) x:int) y:int))) ((#int_mul:fun(int,fun(int,int)) (#int_neg:fun(int,int) x:int)) y:int))))))
      #|INT_NEG_LT0 =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) (#int_neg:fun(int,int) x:int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int))))
      #|INT_NEG_MINUS1 =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(int,fun(int,bool)) (#int_neg:fun(int,int) x:int)) ((#int_mul:fun(int,fun(int,int)) (#int_neg:fun(int,int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) x:int))))
      #|INT_NEG_MUL2 =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) (#int_neg:fun(int,int) x:int)) (#int_neg:fun(int,int) y:int))) ((#int_mul:fun(int,fun(int,int)) x:int) y:int))))))
      #|INT_NEG_NEG =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(int,fun(int,bool)) (#int_neg:fun(int,int) (#int_neg:fun(int,int) x:int))) x:int)))
      #|INT_NEG_RMUL =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(int,fun(int,bool)) (#int_neg:fun(int,int) ((#int_mul:fun(int,fun(int,int)) x:int) y:int))) ((#int_mul:fun(int,fun(int,int)) x:int) (#int_neg:fun(int,int) y:int)))))))
      #|INT_NEG_SUB =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(int,fun(int,bool)) (#int_neg:fun(int,int) ((#int_sub:fun(int,fun(int,int)) x:int) y:int))) ((#int_sub:fun(int,fun(int,int)) y:int) x:int))))))
      #|INT_NOT_EQ =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(int,fun(int,bool)) x:int) y:int))) ((#\/:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) x:int) y:int)) ((#int_lt:fun(int,fun(int,bool)) y:int) x:int)))))))
      #|INT_NOT_LE =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#int_le:fun(int,fun(int,bool)) x:int) y:int))) ((#int_lt:fun(int,fun(int,bool)) y:int) x:int))))))
      #|INT_NOT_LT =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#int_lt:fun(int,fun(int,bool)) x:int) y:int))) ((#int_le:fun(int,fun(int,bool)) y:int) x:int))))))
      #|INT_OF_NUM_ADD =  |- (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(int,fun(int,bool)) ((#int_add:fun(int,fun(int,int)) (#int_of_num:fun(num,int) m:num)) (#int_of_num:fun(num,int) n:num))) (#int_of_num:fun(num,int) ((#+:fun(num,fun(num,num)) m:num) n:num)))))))
      #|INT_OF_NUM_CLAUSES =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) m:num)) (#int_of_num:fun(num,int) n:num))) ((#=:fun(num,fun(num,bool)) m:num) n:num))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#int_ge:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) m:num)) (#int_of_num:fun(num,int) n:num))) ((#>=:fun(num,fun(num,bool)) m:num) n:num))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#int_gt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) m:num)) (#int_of_num:fun(num,int) n:num))) ((#>:fun(num,fun(num,bool)) m:num) n:num))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) m:num)) (#int_of_num:fun(num,int) n:num))) ((#<=:fun(num,fun(num,bool)) m:num) n:num))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) m:num)) (#int_of_num:fun(num,int) n:num))) ((#<:fun(num,fun(num,bool)) m:num) n:num))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(int,fun(int,bool)) ((#int_max:fun(int,fun(int,int)) (#int_of_num:fun(num,int) m:num)) (#int_of_num:fun(num,int) n:num))) (#int_of_num:fun(num,int) ((#MAX:fun(num,fun(num,num)) m:num) n:num)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(int,fun(int,bool)) ((#int_min:fun(int,fun(int,int)) (#int_of_num:fun(num,int) m:num)) (#int_of_num:fun(num,int) n:num))) (#int_of_num:fun(num,int) ((#MIN:fun(num,fun(num,num)) m:num) n:num)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(int,fun(int,bool)) ((#int_add:fun(int,fun(int,int)) (#int_of_num:fun(num,int) m:num)) (#int_of_num:fun(num,int) n:num))) (#int_of_num:fun(num,int) ((#+:fun(num,fun(num,num)) m:num) n:num)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) (#int_of_num:fun(num,int) m:num)) (#int_of_num:fun(num,int) n:num))) (#int_of_num:fun(num,int) ((#*:fun(num,fun(num,num)) m:num) n:num)))))))) (#forall:fun(fun(num,bool),bool) (\x:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(int,fun(int,bool)) ((#int_pow:fun(int,fun(num,int)) (#int_of_num:fun(num,int) x:num)) n:num)) (#int_of_num:fun(num,int) ((#EXP:fun(num,fun(num,num)) x:num) n:num))))))))))))))))
      #|INT_OF_NUM_EQ =  |- (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) m:num)) (#int_of_num:fun(num,int) n:num))) ((#=:fun(num,fun(num,bool)) m:num) n:num))))))
      #|INT_OF_NUM_GE =  |- (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#int_ge:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) m:num)) (#int_of_num:fun(num,int) n:num))) ((#>=:fun(num,fun(num,bool)) m:num) n:num))))))
      #|INT_OF_NUM_GT =  |- (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#int_gt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) m:num)) (#int_of_num:fun(num,int) n:num))) ((#>:fun(num,fun(num,bool)) m:num) n:num))))))
      #|INT_OF_NUM_LE =  |- (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) m:num)) (#int_of_num:fun(num,int) n:num))) ((#<=:fun(num,fun(num,bool)) m:num) n:num))))))
      #|INT_OF_NUM_LT =  |- (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) m:num)) (#int_of_num:fun(num,int) n:num))) ((#<:fun(num,fun(num,bool)) m:num) n:num))))))
      #|INT_OF_NUM_MAX =  |- (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(int,fun(int,bool)) ((#int_max:fun(int,fun(int,int)) (#int_of_num:fun(num,int) m:num)) (#int_of_num:fun(num,int) n:num))) (#int_of_num:fun(num,int) ((#MAX:fun(num,fun(num,num)) m:num) n:num)))))))
      #|INT_OF_NUM_MIN =  |- (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(int,fun(int,bool)) ((#int_min:fun(int,fun(int,int)) (#int_of_num:fun(num,int) m:num)) (#int_of_num:fun(num,int) n:num))) (#int_of_num:fun(num,int) ((#MIN:fun(num,fun(num,num)) m:num) n:num)))))))
      #|INT_OF_NUM_MOD =  |- (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) ((#MOD:fun(num,fun(num,num)) m:num) n:num))) ((#int_sub:fun(int,fun(int,int)) (#int_of_num:fun(num,int) m:num)) ((#int_mul:fun(int,fun(int,int)) (#int_of_num:fun(num,int) ((#DIV:fun(num,fun(num,num)) m:num) n:num))) (#int_of_num:fun(num,int) n:num))))))))
      #|INT_OF_NUM_MUL =  |- (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) (#int_of_num:fun(num,int) m:num)) (#int_of_num:fun(num,int) n:num))) (#int_of_num:fun(num,int) ((#*:fun(num,fun(num,num)) m:num) n:num)))))))
      #|INT_OF_NUM_POW =  |- (#forall:fun(fun(num,bool),bool) (\x:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(int,fun(int,bool)) ((#int_pow:fun(int,fun(num,int)) (#int_of_num:fun(num,int) x:num)) n:num)) (#int_of_num:fun(num,int) ((#EXP:fun(num,fun(num,num)) x:num) n:num)))))))
      #|INT_OF_NUM_SUB =  |- (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) m:num) n:num)) ((#=:fun(int,fun(int,bool)) ((#int_sub:fun(int,fun(int,int)) (#int_of_num:fun(num,int) n:num)) (#int_of_num:fun(num,int) m:num))) (#int_of_num:fun(num,int) ((#-:fun(num,fun(num,num)) n:num) m:num))))))))
      #|INT_OF_NUM_SUB_CASES =  |- (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(int,fun(int,bool)) ((#int_sub:fun(int,fun(int,int)) (#int_of_num:fun(num,int) m:num)) (#int_of_num:fun(num,int) n:num))) (((#COND:fun(bool,fun(int,fun(int,int))) ((#<=:fun(num,fun(num,bool)) n:num) m:num)) (#int_of_num:fun(num,int) ((#-:fun(num,fun(num,num)) m:num) n:num))) (#int_neg:fun(int,int) (#int_of_num:fun(num,int) ((#-:fun(num,fun(num,num)) n:num) m:num)))))))))
      #|INT_OF_NUM_SUC =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(int,fun(int,bool)) ((#int_add:fun(int,fun(int,int)) (#int_of_num:fun(num,int) n:num)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) (#int_of_num:fun(num,int) (#SUC:fun(num,num) n:num)))))
      #|INT_POS =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) (#int_of_num:fun(num,int) n:num))))
      #|INT_POS_EQ_SQUARE =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int)) (#?:fun(fun(real,bool),bool) (\y:real. ((#=:fun(real,fun(real,bool)) ((#real_pow:fun(real,fun(num,real)) y:real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) (#real_of_int:fun(int,real) x:int)))))))
      #|INT_POS_NZ =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#==>:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int)) (#~:fun(bool,bool) ((#=:fun(int,fun(int,bool)) x:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))))))
      #|INT_POW2_ABS =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(int,fun(int,bool)) ((#int_pow:fun(int,fun(num,int)) (#int_abs:fun(int,int) x:int)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#int_pow:fun(int,fun(num,int)) x:int) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))
      #|INT_POW_1 =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(int,fun(int,bool)) ((#int_pow:fun(int,fun(num,int)) x:int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) x:int)))
      #|INT_POW_1_LE =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(int,bool),bool) (\x:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int)) ((#int_le:fun(int,fun(int,bool)) x:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#int_le:fun(int,fun(int,bool)) ((#int_pow:fun(int,fun(num,int)) x:int) n:num)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))
      #|INT_POW_1_LT =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(int,bool),bool) (\x:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) #_0:num)))) ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int)) ((#int_lt:fun(int,fun(int,bool)) x:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#int_lt:fun(int,fun(int,bool)) ((#int_pow:fun(int,fun(num,int)) x:int) n:num)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))
      #|INT_POW_2 =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(int,fun(int,bool)) ((#int_pow:fun(int,fun(num,int)) x:int) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#int_mul:fun(int,fun(int,int)) x:int) x:int))))
      #|INT_POW_ADD =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(int,fun(int,bool)) ((#int_pow:fun(int,fun(num,int)) x:int) ((#+:fun(num,fun(num,num)) m:num) n:num))) ((#int_mul:fun(int,fun(int,int)) ((#int_pow:fun(int,fun(num,int)) x:int) m:num)) ((#int_pow:fun(int,fun(num,int)) x:int) n:num)))))))))
      #|INT_POW_EQ =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) #_0:num)))) ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int)) ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) y:int)) ((#=:fun(int,fun(int,bool)) ((#int_pow:fun(int,fun(num,int)) x:int) n:num)) ((#int_pow:fun(int,fun(num,int)) y:int) n:num)))))) ((#=:fun(int,fun(int,bool)) x:int) y:int))))))))
      #|INT_POW_EQ_0 =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) ((#int_pow:fun(int,fun(num,int)) x:int) n:num)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) x:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) #_0:num)))))))))
      #|INT_POW_EQ_1 =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) ((#int_pow:fun(int,fun(num,int)) x:int) n:num)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#\/:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) (#int_abs:fun(int,int) x:int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#==>:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) x:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) (#EVEN:fun(num,bool) n:num)))) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) #_0:num))))))))
      #|INT_POW_EQ_1_IMP =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) #_0:num)))) ((#=:fun(int,fun(int,bool)) ((#int_pow:fun(int,fun(num,int)) x:int) n:num)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#=:fun(int,fun(int,bool)) (#int_abs:fun(int,int) x:int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))
      #|INT_POW_EQ_ABS =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) #_0:num)))) ((#=:fun(int,fun(int,bool)) ((#int_pow:fun(int,fun(num,int)) x:int) n:num)) ((#int_pow:fun(int,fun(num,int)) y:int) n:num)))) ((#=:fun(int,fun(int,bool)) (#int_abs:fun(int,int) x:int)) (#int_abs:fun(int,int) y:int)))))))))
      #|INT_POW_EQ_EQ =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) ((#int_pow:fun(int,fun(num,int)) x:int) n:num)) ((#int_pow:fun(int,fun(num,int)) y:int) n:num))) (((#COND:fun(bool,fun(bool,fun(bool,bool))) (#EVEN:fun(num,bool) n:num)) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) #_0:num))) ((#=:fun(int,fun(int,bool)) (#int_abs:fun(int,int) x:int)) (#int_abs:fun(int,int) y:int)))) ((#=:fun(int,fun(int,bool)) x:int) y:int)))))))))
      #|INT_POW_EQ_ODD =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#ODD:fun(num,bool) n:num)) ((#=:fun(int,fun(int,bool)) ((#int_pow:fun(int,fun(num,int)) x:int) n:num)) ((#int_pow:fun(int,fun(num,int)) y:int) n:num)))) ((#=:fun(int,fun(int,bool)) x:int) y:int))))))))
      #|INT_POW_EQ_ODD_EQ =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#==>:fun(bool,fun(bool,bool)) (#ODD:fun(num,bool) n:num)) ((#=:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) ((#int_pow:fun(int,fun(num,int)) x:int) n:num)) ((#int_pow:fun(int,fun(num,int)) y:int) n:num))) ((#=:fun(int,fun(int,bool)) x:int) y:int)))))))))
      #|INT_POW_LBOUND =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int)) ((#int_le:fun(int,fun(int,bool)) ((#int_add:fun(int,fun(int,int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) ((#int_mul:fun(int,fun(int,int)) (#int_of_num:fun(num,int) n:num)) x:int))) ((#int_pow:fun(int,fun(num,int)) ((#int_add:fun(int,fun(int,int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) x:int)) n:num)))))))
      #|INT_POW_LE =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) ((#int_pow:fun(int,fun(num,int)) x:int) n:num)))))))
      #|INT_POW_LE2 =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int)) ((#int_le:fun(int,fun(int,bool)) x:int) y:int))) ((#int_le:fun(int,fun(int,bool)) ((#int_pow:fun(int,fun(num,int)) x:int) n:num)) ((#int_pow:fun(int,fun(num,int)) y:int) n:num)))))))))
      #|INT_POW_LE2_ODD =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) x:int) y:int)) (#ODD:fun(num,bool) n:num))) ((#int_le:fun(int,fun(int,bool)) ((#int_pow:fun(int,fun(num,int)) x:int) n:num)) ((#int_pow:fun(int,fun(num,int)) y:int) n:num)))))))))
      #|INT_POW_LE2_ODD_EQ =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#==>:fun(bool,fun(bool,bool)) (#ODD:fun(num,bool) n:num)) ((#=:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) ((#int_pow:fun(int,fun(num,int)) x:int) n:num)) ((#int_pow:fun(int,fun(num,int)) y:int) n:num))) ((#int_le:fun(int,fun(int,bool)) x:int) y:int)))))))))
      #|INT_POW_LE2_REV =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) #_0:num)))) ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) y:int)) ((#int_le:fun(int,fun(int,bool)) ((#int_pow:fun(int,fun(num,int)) x:int) n:num)) ((#int_pow:fun(int,fun(num,int)) y:int) n:num))))) ((#int_le:fun(int,fun(int,bool)) x:int) y:int))))))))
      #|INT_POW_LE_1 =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(int,bool),bool) (\x:int. ((#==>:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) x:int)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) ((#int_pow:fun(int,fun(num,int)) x:int) n:num)))))))
      #|INT_POW_LT =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int)) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) ((#int_pow:fun(int,fun(num,int)) x:int) n:num)))))))
      #|INT_POW_LT2 =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) #_0:num)))) ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int)) ((#int_lt:fun(int,fun(int,bool)) x:int) y:int)))) ((#int_lt:fun(int,fun(int,bool)) ((#int_pow:fun(int,fun(num,int)) x:int) n:num)) ((#int_pow:fun(int,fun(num,int)) y:int) n:num)))))))))
      #|INT_POW_LT2_ODD =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) x:int) y:int)) (#ODD:fun(num,bool) n:num))) ((#int_lt:fun(int,fun(int,bool)) ((#int_pow:fun(int,fun(num,int)) x:int) n:num)) ((#int_pow:fun(int,fun(num,int)) y:int) n:num)))))))))
      #|INT_POW_LT2_ODD_EQ =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#==>:fun(bool,fun(bool,bool)) (#ODD:fun(num,bool) n:num)) ((#=:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) ((#int_pow:fun(int,fun(num,int)) x:int) n:num)) ((#int_pow:fun(int,fun(num,int)) y:int) n:num))) ((#int_lt:fun(int,fun(int,bool)) x:int) y:int)))))))))
      #|INT_POW_LT2_REV =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) y:int)) ((#int_lt:fun(int,fun(int,bool)) ((#int_pow:fun(int,fun(num,int)) x:int) n:num)) ((#int_pow:fun(int,fun(num,int)) y:int) n:num)))) ((#int_lt:fun(int,fun(int,bool)) x:int) y:int))))))))
      #|INT_POW_LT_1 =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(int,bool),bool) (\x:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) #_0:num)))) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) x:int))) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) ((#int_pow:fun(int,fun(num,int)) x:int) n:num)))))))
      #|INT_POW_MONO =  |- (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(int,bool),bool) (\x:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) x:int)) ((#<=:fun(num,fun(num,bool)) m:num) n:num))) ((#int_le:fun(int,fun(int,bool)) ((#int_pow:fun(int,fun(num,int)) x:int) m:num)) ((#int_pow:fun(int,fun(num,int)) x:int) n:num)))))))))
      #|INT_POW_MONO_LT =  |- (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(int,bool),bool) (\x:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) x:int)) ((#<:fun(num,fun(num,bool)) m:num) n:num))) ((#int_lt:fun(int,fun(int,bool)) ((#int_pow:fun(int,fun(num,int)) x:int) m:num)) ((#int_pow:fun(int,fun(num,int)) x:int) n:num)))))))))
      #|INT_POW_MUL =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(int,fun(int,bool)) ((#int_pow:fun(int,fun(num,int)) ((#int_mul:fun(int,fun(int,int)) x:int) y:int)) n:num)) ((#int_mul:fun(int,fun(int,int)) ((#int_pow:fun(int,fun(num,int)) x:int) n:num)) ((#int_pow:fun(int,fun(num,int)) y:int) n:num)))))))))
      #|INT_POW_NEG =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(int,fun(int,bool)) ((#int_pow:fun(int,fun(num,int)) (#int_neg:fun(int,int) x:int)) n:num)) (((#COND:fun(bool,fun(int,fun(int,int))) (#EVEN:fun(num,bool) n:num)) ((#int_pow:fun(int,fun(num,int)) x:int) n:num)) (#int_neg:fun(int,int) ((#int_pow:fun(int,fun(num,int)) x:int) n:num))))))))
      #|INT_POW_NZ =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(int,fun(int,bool)) x:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))))) (#~:fun(bool,bool) ((#=:fun(int,fun(int,bool)) ((#int_pow:fun(int,fun(num,int)) x:int) n:num)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))))))))
      #|INT_POW_ONE =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(int,fun(int,bool)) ((#int_pow:fun(int,fun(num,int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) n:num)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))
      #|INT_POW_POW =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(int,fun(int,bool)) ((#int_pow:fun(int,fun(num,int)) ((#int_pow:fun(int,fun(num,int)) x:int) m:num)) n:num)) ((#int_pow:fun(int,fun(num,int)) x:int) ((#*:fun(num,fun(num,num)) m:num) n:num)))))))))
      #|INT_POW_ZERO =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(int,fun(int,bool)) ((#int_pow:fun(int,fun(num,int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) n:num)) (((#COND:fun(bool,fun(int,fun(int,int))) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) #_0:num))) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))))))
      #|INT_RNEG_UNIQ =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) ((#int_add:fun(int,fun(int,int)) x:int) y:int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) ((#=:fun(int,fun(int,bool)) y:int) (#int_neg:fun(int,int) x:int)))))))
      #|INT_SGN =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(int,fun(int,bool)) (#int_sgn:fun(int,int) x:int)) (((#COND:fun(bool,fun(int,fun(int,int))) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (((#COND:fun(bool,fun(int,fun(int,int))) ((#int_lt:fun(int,fun(int,bool)) x:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) (#int_neg:fun(int,int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))))))
      #|INT_SGNS_EQ =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) (#int_sgn:fun(int,int) x:int)) (#int_sgn:fun(int,int) y:int))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) x:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) ((#=:fun(int,fun(int,bool)) y:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(bool,fun(bool,bool)) ((#int_gt:fun(int,fun(int,bool)) x:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) ((#int_gt:fun(int,fun(int,bool)) y:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))))) ((#=:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) x:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) ((#int_lt:fun(int,fun(int,bool)) y:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))))))))))
      #|INT_SGNS_EQ_ALT =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) (#int_sgn:fun(int,int) x:int)) (#int_sgn:fun(int,int) y:int))) ((#/\:fun(bool,fun(bool,bool)) ((#==>:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) x:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) ((#=:fun(int,fun(int,bool)) y:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))))) ((#/\:fun(bool,fun(bool,bool)) ((#==>:fun(bool,fun(bool,bool)) ((#int_gt:fun(int,fun(int,bool)) x:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) ((#int_gt:fun(int,fun(int,bool)) y:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))))) ((#==>:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) x:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) ((#int_lt:fun(int,fun(int,bool)) y:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))))))))))
      #|INT_SGN_0 =  |- ((#=:fun(int,fun(int,bool)) (#int_sgn:fun(int,int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))
      #|INT_SGN_ABS =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) (#int_sgn:fun(int,int) x:int)) (#int_abs:fun(int,int) x:int))) x:int)))
      #|INT_SGN_ABS_ALT =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) (#int_sgn:fun(int,int) x:int)) x:int)) (#int_abs:fun(int,int) x:int))))
      #|INT_SGN_CASES =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) (#int_sgn:fun(int,int) x:int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) (#int_sgn:fun(int,int) x:int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#=:fun(int,fun(int,bool)) (#int_sgn:fun(int,int) x:int)) (#int_neg:fun(int,int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))
      #|INT_SGN_EQ =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) (#int_sgn:fun(int,int) x:int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) ((#=:fun(int,fun(int,bool)) x:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) (#int_sgn:fun(int,int) x:int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#int_gt:fun(int,fun(int,bool)) x:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))))))) (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) (#int_sgn:fun(int,int) x:int)) (#int_neg:fun(int,int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#int_lt:fun(int,fun(int,bool)) x:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))))))))
      #|INT_SGN_EQ_INEQ =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) (#int_sgn:fun(int,int) x:int)) (#int_sgn:fun(int,int) y:int))) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) x:int) y:int)) ((#int_lt:fun(int,fun(int,bool)) (#int_abs:fun(int,int) ((#int_sub:fun(int,fun(int,int)) x:int) y:int))) ((#int_max:fun(int,fun(int,int)) (#int_abs:fun(int,int) x:int)) (#int_abs:fun(int,int) y:int)))))))))
      #|INT_SGN_INEQS =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) (#int_sgn:fun(int,int) x:int))) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) (#int_sgn:fun(int,int) x:int))) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(bool,fun(bool,bool)) ((#int_ge:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) (#int_sgn:fun(int,int) x:int))) ((#int_ge:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(bool,fun(bool,bool)) ((#int_gt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) (#int_sgn:fun(int,int) x:int))) ((#int_gt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) (#int_sgn:fun(int,int) x:int))) ((#=:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_sgn:fun(int,int) x:int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) ((#int_le:fun(int,fun(int,bool)) x:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) (#int_sgn:fun(int,int) x:int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) ((#int_lt:fun(int,fun(int,bool)) x:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(bool,fun(bool,bool)) ((#int_ge:fun(int,fun(int,bool)) (#int_sgn:fun(int,int) x:int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) ((#int_ge:fun(int,fun(int,bool)) x:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(bool,fun(bool,bool)) ((#int_gt:fun(int,fun(int,bool)) (#int_sgn:fun(int,int) x:int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) ((#int_gt:fun(int,fun(int,bool)) x:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))))))) (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) (#int_sgn:fun(int,int) x:int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) ((#=:fun(int,fun(int,bool)) x:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))))))))))))))
      #|INT_SGN_INT_SGN =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(int,fun(int,bool)) (#int_sgn:fun(int,int) (#int_sgn:fun(int,int) x:int))) (#int_sgn:fun(int,int) x:int))))
      #|INT_SGN_MUL =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(int,fun(int,bool)) (#int_sgn:fun(int,int) ((#int_mul:fun(int,fun(int,int)) x:int) y:int))) ((#int_mul:fun(int,fun(int,int)) (#int_sgn:fun(int,int) x:int)) (#int_sgn:fun(int,int) y:int)))))))
      #|INT_SGN_NEG =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(int,fun(int,bool)) (#int_sgn:fun(int,int) (#int_neg:fun(int,int) x:int))) (#int_neg:fun(int,int) (#int_sgn:fun(int,int) x:int)))))
      #|INT_SGN_POW =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(int,fun(int,bool)) (#int_sgn:fun(int,int) ((#int_pow:fun(int,fun(num,int)) x:int) n:num))) ((#int_pow:fun(int,fun(num,int)) (#int_sgn:fun(int,int) x:int)) n:num))))))
      #|INT_SGN_POW_2 =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(int,fun(int,bool)) (#int_sgn:fun(int,int) ((#int_pow:fun(int,fun(num,int)) x:int) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) (#int_sgn:fun(int,int) (#int_abs:fun(int,int) x:int)))))
      #|INT_SOS_EQ_0 =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) ((#int_add:fun(int,fun(int,int)) ((#int_pow:fun(int,fun(num,int)) x:int) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#int_pow:fun(int,fun(num,int)) y:int) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) x:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) ((#=:fun(int,fun(int,bool)) y:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))))))))
      #|INT_SUB_0 =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) ((#int_sub:fun(int,fun(int,int)) x:int) y:int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) ((#=:fun(int,fun(int,bool)) x:int) y:int))))))
      #|INT_SUB_ABS =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#int_le:fun(int,fun(int,bool)) ((#int_sub:fun(int,fun(int,int)) (#int_abs:fun(int,int) x:int)) (#int_abs:fun(int,int) y:int))) (#int_abs:fun(int,int) ((#int_sub:fun(int,fun(int,int)) x:int) y:int)))))))
      #|INT_SUB_ADD =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(int,fun(int,bool)) ((#int_add:fun(int,fun(int,int)) ((#int_sub:fun(int,fun(int,int)) x:int) y:int)) y:int)) x:int)))))
      #|INT_SUB_ADD2 =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(int,fun(int,bool)) ((#int_add:fun(int,fun(int,int)) y:int) ((#int_sub:fun(int,fun(int,int)) x:int) y:int))) x:int)))))
      #|INT_SUB_LDISTRIB =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#=:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) x:int) ((#int_sub:fun(int,fun(int,int)) y:int) z:int))) ((#int_sub:fun(int,fun(int,int)) ((#int_mul:fun(int,fun(int,int)) x:int) y:int)) ((#int_mul:fun(int,fun(int,int)) x:int) z:int)))))))))
      #|INT_SUB_LE =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) ((#int_sub:fun(int,fun(int,int)) x:int) y:int))) ((#int_le:fun(int,fun(int,bool)) y:int) x:int))))))
      #|INT_SUB_LNEG =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(int,fun(int,bool)) ((#int_sub:fun(int,fun(int,int)) (#int_neg:fun(int,int) x:int)) y:int)) (#int_neg:fun(int,int) ((#int_add:fun(int,fun(int,int)) x:int) y:int)))))))
      #|INT_SUB_LT =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) ((#int_sub:fun(int,fun(int,int)) x:int) y:int))) ((#int_lt:fun(int,fun(int,bool)) y:int) x:int))))))
      #|INT_SUB_LZERO =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(int,fun(int,bool)) ((#int_sub:fun(int,fun(int,int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int)) (#int_neg:fun(int,int) x:int))))
      #|INT_SUB_NEG2 =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(int,fun(int,bool)) ((#int_sub:fun(int,fun(int,int)) (#int_neg:fun(int,int) x:int)) (#int_neg:fun(int,int) y:int))) ((#int_sub:fun(int,fun(int,int)) y:int) x:int))))))
      #|INT_SUB_RDISTRIB =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#=:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) ((#int_sub:fun(int,fun(int,int)) x:int) y:int)) z:int)) ((#int_sub:fun(int,fun(int,int)) ((#int_mul:fun(int,fun(int,int)) x:int) z:int)) ((#int_mul:fun(int,fun(int,int)) y:int) z:int)))))))))
      #|INT_SUB_REFL =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(int,fun(int,bool)) ((#int_sub:fun(int,fun(int,int)) x:int) x:int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))))
      #|INT_SUB_RNEG =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(int,fun(int,bool)) ((#int_sub:fun(int,fun(int,int)) x:int) (#int_neg:fun(int,int) y:int))) ((#int_add:fun(int,fun(int,int)) x:int) y:int))))))
      #|INT_SUB_RZERO =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(int,fun(int,bool)) ((#int_sub:fun(int,fun(int,int)) x:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) x:int)))
      #|INT_SUB_SUB =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(int,fun(int,bool)) ((#int_sub:fun(int,fun(int,int)) ((#int_sub:fun(int,fun(int,int)) x:int) y:int)) x:int)) (#int_neg:fun(int,int) y:int))))))
      #|INT_SUB_SUB2 =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(int,fun(int,bool)) ((#int_sub:fun(int,fun(int,int)) x:int) ((#int_sub:fun(int,fun(int,int)) x:int) y:int))) y:int)))))
      #|INT_SUB_TRIANGLE =  |- (#forall:fun(fun(int,bool),bool) (\a:int. (#forall:fun(fun(int,bool),bool) (\b:int. (#forall:fun(fun(int,bool),bool) (\c:int. ((#=:fun(int,fun(int,bool)) ((#int_add:fun(int,fun(int,int)) ((#int_sub:fun(int,fun(int,int)) a:int) b:int)) ((#int_sub:fun(int,fun(int,int)) b:int) c:int))) ((#int_sub:fun(int,fun(int,int)) a:int) c:int))))))))
      #|INT_WLOG_LE =  |- ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((P:fun(int,fun(int,bool)) x:int) y:int)) ((P:fun(int,fun(int,bool)) y:int) x:int))))))) (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#==>:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) x:int) y:int)) ((P:fun(int,fun(int,bool)) x:int) y:int)))))))) (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((P:fun(int,fun(int,bool)) x:int) y:int))))))
      #|INT_WLOG_LT =  |- ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\x:int. ((P:fun(int,fun(int,bool)) x:int) x:int)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((P:fun(int,fun(int,bool)) x:int) y:int)) ((P:fun(int,fun(int,bool)) y:int) x:int))))))) (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#==>:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) x:int) y:int)) ((P:fun(int,fun(int,bool)) x:int) y:int))))))))) (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((P:fun(int,fun(int,bool)) x:int) y:int))))))
      #|INT_WLOG_LE_3 =  |- (#forall:fun(fun(fun(int,fun(int,fun(int,bool))),bool),bool) (\P:fun(int,fun(int,fun(int,bool))). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#==>:fun(bool,fun(bool,bool)) (((P:fun(int,fun(int,fun(int,bool))) x:int) y:int) z:int)) ((#/\:fun(bool,fun(bool,bool)) (((P:fun(int,fun(int,fun(int,bool))) y:int) x:int) z:int)) (((P:fun(int,fun(int,fun(int,bool))) x:int) z:int) y:int)))))))))) (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) x:int) y:int)) ((#int_le:fun(int,fun(int,bool)) y:int) z:int))) (((P:fun(int,fun(int,fun(int,bool))) x:int) y:int) z:int)))))))))) (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. (((P:fun(int,fun(int,fun(int,bool))) x:int) y:int) z:int))))))))))
      #|INT_FORALL_POS =  |- (#forall:fun(fun(fun(int,bool),bool),bool) (\P:fun(int,bool). ((#=:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. (P:fun(int,bool) (#int_of_num:fun(num,int) n:num))))) (#forall:fun(fun(int,bool),bool) (\i:int. ((#==>:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) i:int)) (P:fun(int,bool) i:int)))))))
      #|INT_EXISTS_POS =  |- (#forall:fun(fun(fun(int,bool),bool),bool) (\P:fun(int,bool). ((#=:fun(bool,fun(bool,bool)) (#?:fun(fun(num,bool),bool) (\n:num. (P:fun(int,bool) (#int_of_num:fun(num,int) n:num))))) (#?:fun(fun(int,bool),bool) (\i:int. ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) i:int)) (P:fun(int,bool) i:int)))))))
      #|INT_FORALL_ABS =  |- (#forall:fun(fun(fun(int,bool),bool),bool) (\P:fun(int,bool). ((#=:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. (P:fun(int,bool) (#int_of_num:fun(num,int) n:num))))) (#forall:fun(fun(int,bool),bool) (\x:int. (P:fun(int,bool) (#int_abs:fun(int,int) x:int)))))))
      #|INT_EXISTS_ABS =  |- (#forall:fun(fun(fun(int,bool),bool),bool) (\P:fun(int,bool). ((#=:fun(bool,fun(bool,bool)) (#?:fun(fun(num,bool),bool) (\n:num. (P:fun(int,bool) (#int_of_num:fun(num,int) n:num))))) (#?:fun(fun(int,bool),bool) (\x:int. (P:fun(int,bool) (#int_abs:fun(int,int) x:int)))))))
      #|INT_POW =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) ((#int_pow:fun(int,fun(num,int)) x:int) (#NUMERAL:fun(num,num) #_0:num))) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(int,fun(int,bool)) ((#int_pow:fun(int,fun(num,int)) x:int) (#SUC:fun(num,num) n:num))) ((#int_mul:fun(int,fun(int,int)) x:int) ((#int_pow:fun(int,fun(num,int)) x:int) n:num))))))
      #|INT_ABS =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(int,fun(int,bool)) (#int_abs:fun(int,int) x:int)) (((#COND:fun(bool,fun(int,fun(int,int))) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int)) x:int) (#int_neg:fun(int,int) x:int)))))
      #|INT_GE =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((#int_ge:fun(int,fun(int,bool)) x:int) y:int)) ((#int_le:fun(int,fun(int,bool)) y:int) x:int))))))
      #|INT_GT =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((#int_gt:fun(int,fun(int,bool)) x:int) y:int)) ((#int_lt:fun(int,fun(int,bool)) y:int) x:int))))))
      #|INT_LT =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) x:int) y:int)) (#~:fun(bool,bool) ((#int_le:fun(int,fun(int,bool)) y:int) x:int)))))))
      #|INT_SUB =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(int,fun(int,bool)) ((#int_sub:fun(int,fun(int,int)) x:int) y:int)) ((#int_add:fun(int,fun(int,int)) x:int) (#int_neg:fun(int,int) y:int)))))))
      #|INT_MAX =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(int,fun(int,bool)) ((#int_max:fun(int,fun(int,int)) x:int) y:int)) (((#COND:fun(bool,fun(int,fun(int,int))) ((#int_le:fun(int,fun(int,bool)) x:int) y:int)) y:int) x:int))))))
      #|INT_MIN =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(int,fun(int,bool)) ((#int_min:fun(int,fun(int,int)) x:int) y:int)) (((#COND:fun(bool,fun(int,fun(int,int))) ((#int_le:fun(int,fun(int,bool)) x:int) y:int)) x:int) y:int))))))
      #|INT_OF_NUM_EXISTS =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(bool,fun(bool,bool)) (#?:fun(fun(num,bool),bool) (\n:num. ((#=:fun(int,fun(int,bool)) x:int) (#int_of_num:fun(num,int) n:num))))) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int))))
      #|INT_LE_DISCRETE =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) x:int) y:int)) ((#int_lt:fun(int,fun(int,bool)) x:int) ((#int_add:fun(int,fun(int,int)) y:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))
      #|INT_LE_TRANS_LE =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) x:int) y:int)) (#forall:fun(fun(int,bool),bool) (\z:int. ((#==>:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) y:int) z:int)) ((#int_le:fun(int,fun(int,bool)) x:int) z:int)))))))))
      #|INT_LE_TRANS_LT =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) x:int) y:int)) (#forall:fun(fun(int,bool),bool) (\z:int. ((#==>:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) y:int) z:int)) ((#int_lt:fun(int,fun(int,bool)) x:int) z:int)))))))))
      #|INT_MUL_EQ_1 =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) x:int) y:int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#\/:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) x:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#=:fun(int,fun(int,bool)) y:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) x:int) (#int_neg:fun(int,int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#=:fun(int,fun(int,bool)) y:int) (#int_neg:fun(int,int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))))
      #|INT_ABS_MUL_1 =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) (#int_abs:fun(int,int) ((#int_mul:fun(int,fun(int,int)) x:int) y:int))) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) (#int_abs:fun(int,int) x:int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#=:fun(int,fun(int,bool)) (#int_abs:fun(int,int) y:int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))
      #|INT_WOP =  |- ((#=:fun(bool,fun(bool,bool)) (#?:fun(fun(int,bool),bool) (\x:int. ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int)) (P:fun(int,bool) x:int))))) (#?:fun(fun(int,bool),bool) (\x:int. ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int)) ((#/\:fun(bool,fun(bool,bool)) (P:fun(int,bool) x:int)) (#forall:fun(fun(int,bool),bool) (\y:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) y:int)) (P:fun(int,bool) y:int))) ((#int_le:fun(int,fun(int,bool)) x:int) y:int)))))))))
      #|INT_ARCH =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\d:int. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(int,fun(int,bool)) d:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))))) (#?:fun(fun(int,bool),bool) (\c:int. ((#int_lt:fun(int,fun(int,bool)) x:int) ((#int_mul:fun(int,fun(int,int)) c:int) d:int)))))))))
      #|INT_DIVMOD_EXIST_0 =  |- (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. (#?:fun(fun(int,bool),bool) (\q:int. (#?:fun(fun(int,bool),bool) (\r:int. (((#COND:fun(bool,fun(bool,fun(bool,bool))) ((#=:fun(int,fun(int,bool)) n:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) q:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) ((#=:fun(int,fun(int,bool)) r:int) m:int))) ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) r:int)) ((#/\:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) r:int) (#int_abs:fun(int,int) n:int))) ((#=:fun(int,fun(int,bool)) m:int) ((#int_add:fun(int,fun(int,int)) ((#int_mul:fun(int,fun(int,int)) q:int) n:int)) r:int)))))))))))))
      #|INT_DIVISION_0 =  |- (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. (((#COND:fun(bool,fun(bool,fun(bool,bool))) ((#=:fun(int,fun(int,bool)) n:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) ((#div:fun(int,fun(int,int)) m:int) n:int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) ((#=:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) m:int) n:int)) m:int))) ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) ((#rem:fun(int,fun(int,int)) m:int) n:int))) ((#/\:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) m:int) n:int)) (#int_abs:fun(int,int) n:int))) ((#=:fun(int,fun(int,bool)) m:int) ((#int_add:fun(int,fun(int,int)) ((#int_mul:fun(int,fun(int,int)) ((#div:fun(int,fun(int,int)) m:int) n:int)) n:int)) ((#rem:fun(int,fun(int,int)) m:int) n:int))))))))))
      #|INT_DIVISION =  |- (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(int,fun(int,bool)) n:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) m:int) ((#int_add:fun(int,fun(int,int)) ((#int_mul:fun(int,fun(int,int)) ((#div:fun(int,fun(int,int)) m:int) n:int)) n:int)) ((#rem:fun(int,fun(int,int)) m:int) n:int)))) ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) ((#rem:fun(int,fun(int,int)) m:int) n:int))) ((#int_lt:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) m:int) n:int)) (#int_abs:fun(int,int) n:int)))))))))
      #|INT_DIVISION_SIMP =  |- (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(int,fun(int,bool)) ((#int_add:fun(int,fun(int,int)) ((#int_mul:fun(int,fun(int,int)) ((#div:fun(int,fun(int,int)) m:int) n:int)) n:int)) ((#rem:fun(int,fun(int,int)) m:int) n:int))) m:int)))))
      #|INT_REM_POS =  |- (#forall:fun(fun(int,bool),bool) (\a:int. (#forall:fun(fun(int,bool),bool) (\b:int. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(int,fun(int,bool)) b:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))))) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) ((#rem:fun(int,fun(int,int)) a:int) b:int)))))))
      #|INT_DIV_0 =  |- (#forall:fun(fun(int,bool),bool) (\m:int. ((#=:fun(int,fun(int,bool)) ((#div:fun(int,fun(int,int)) m:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))))
      #|INT_REM_0 =  |- (#forall:fun(fun(int,bool),bool) (\m:int. ((#=:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) m:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) m:int)))
      #|INT_REM_POS_EQ =  |- (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) ((#rem:fun(int,fun(int,int)) m:int) n:int))) ((#==>:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) n:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) m:int)))))))
      #|INT_REM_DIV =  |- (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) m:int) n:int)) ((#int_sub:fun(int,fun(int,int)) m:int) ((#int_mul:fun(int,fun(int,int)) ((#div:fun(int,fun(int,int)) m:int) n:int)) n:int)))))))
      #|INT_LT_REM =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\n:int. ((#==>:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) n:int)) ((#int_lt:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) x:int) n:int)) n:int))))))
      #|INT_LT_REM_EQ =  |- (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) m:int) n:int)) n:int)) ((#\/:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) n:int)) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) n:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) ((#int_lt:fun(int,fun(int,bool)) m:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))))))))))
      #|cong =  |- (#forall:fun(fun(fun('A,fun('A,bool)),bool),bool) (\rel:fun('A,fun('A,bool)). (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('A,bool),bool) (\y:'A. ((#=:fun(bool,fun(bool,bool)) (((#==:fun('A,fun('A,fun(fun('A,fun('A,bool)),bool))) x:'A) y:'A) rel:fun('A,fun('A,bool)))) ((rel:fun('A,fun('A,bool)) x:'A) y:'A))))))))
      #|real_mod =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(real,bool),bool) (\y:real. (#forall:fun(fun(real,bool),bool) (\n:real. ((#=:fun(bool,fun(bool,bool)) (((#real_mod:fun(real,fun(real,fun(real,bool))) n:real) x:real) y:real)) (#?:fun(fun(real,bool),bool) (\q:real. ((#/\:fun(bool,fun(bool,bool)) (#integer:fun(real,bool) q:real)) ((#=:fun(real,fun(real,bool)) ((#real_sub:fun(real,fun(real,real)) x:real) y:real)) ((#real_mul:fun(real,fun(real,real)) q:real) n:real))))))))))))
      #|int_divides =  |- (#forall:fun(fun(int,bool),bool) (\b:int. (#forall:fun(fun(int,bool),bool) (\a:int. ((#=:fun(bool,fun(bool,bool)) ((#int_divides:fun(int,fun(int,bool)) a:int) b:int)) (#?:fun(fun(int,bool),bool) (\x:int. ((#=:fun(int,fun(int,bool)) b:int) ((#int_mul:fun(int,fun(int,int)) a:int) x:int)))))))))
      #|INT_DIVIDES_LE =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#==>:fun(bool,fun(bool,bool)) ((#int_divides:fun(int,fun(int,bool)) x:int) y:int)) ((#\/:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_abs:fun(int,int) x:int)) (#int_abs:fun(int,int) y:int))) ((#=:fun(int,fun(int,bool)) y:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))))))))
      #|int_mod =  |- (#forall:fun(fun(int,bool),bool) (\n:int. (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(bool,fun(bool,bool)) (((#int_mod:fun(int,fun(int,fun(int,bool))) n:int) x:int) y:int)) ((#int_divides:fun(int,fun(int,bool)) n:int) ((#int_sub:fun(int,fun(int,int)) x:int) y:int)))))))))
      #|int_congruent =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(bool,fun(bool,bool)) (((#==:fun(int,fun(int,fun(fun(int,fun(int,bool)),bool))) x:int) y:int) (#int_mod:fun(int,fun(int,fun(int,bool))) n:int))) (#?:fun(fun(int,bool),bool) (\d:int. ((#=:fun(int,fun(int,bool)) ((#int_sub:fun(int,fun(int,int)) x:int) y:int)) ((#int_mul:fun(int,fun(int,int)) n:int) d:int)))))))))))
      #|INT_CONG_IMP_EQ =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\n:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) (#int_abs:fun(int,int) ((#int_sub:fun(int,fun(int,int)) x:int) y:int))) n:int)) (((#==:fun(int,fun(int,fun(fun(int,fun(int,bool)),bool))) x:int) y:int) (#int_mod:fun(int,fun(int,fun(int,bool))) n:int)))) ((#=:fun(int,fun(int,bool)) x:int) y:int))))))))
      #|int_coprime =  |- (#forall:fun(fun(int,bool),bool) (\a:int. (#forall:fun(fun(int,bool),bool) (\b:int. ((#=:fun(bool,fun(bool,bool)) (#int_coprime:fun(prod(int,int),bool) ((#,:fun(int,fun(int,prod(int,int))) a:int) b:int))) (#?:fun(fun(int,bool),bool) (\x:int. (#?:fun(fun(int,bool),bool) (\y:int. ((#=:fun(int,fun(int,bool)) ((#int_add:fun(int,fun(int,int)) ((#int_mul:fun(int,fun(int,int)) a:int) x:int)) ((#int_mul:fun(int,fun(int,int)) b:int) y:int))) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))))))
      #|INT_DIVMOD_UNIQ =  |- (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. (#forall:fun(fun(int,bool),bool) (\q:int. (#forall:fun(fun(int,bool),bool) (\r:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) m:int) ((#int_add:fun(int,fun(int,int)) ((#int_mul:fun(int,fun(int,int)) q:int) n:int)) r:int))) ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) r:int)) ((#int_lt:fun(int,fun(int,bool)) r:int) (#int_abs:fun(int,int) n:int))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) ((#div:fun(int,fun(int,int)) m:int) n:int)) q:int)) ((#=:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) m:int) n:int)) r:int)))))))))))
      #|INT_DIV_UNIQ =  |- (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. (#forall:fun(fun(int,bool),bool) (\q:int. (#forall:fun(fun(int,bool),bool) (\r:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) m:int) ((#int_add:fun(int,fun(int,int)) ((#int_mul:fun(int,fun(int,int)) q:int) n:int)) r:int))) ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) r:int)) ((#int_lt:fun(int,fun(int,bool)) r:int) (#int_abs:fun(int,int) n:int))))) ((#=:fun(int,fun(int,bool)) ((#div:fun(int,fun(int,int)) m:int) n:int)) q:int))))))))))
      #|INT_REM_UNIQ =  |- (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. (#forall:fun(fun(int,bool),bool) (\q:int. (#forall:fun(fun(int,bool),bool) (\r:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) m:int) ((#int_add:fun(int,fun(int,int)) ((#int_mul:fun(int,fun(int,int)) q:int) n:int)) r:int))) ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) r:int)) ((#int_lt:fun(int,fun(int,bool)) r:int) (#int_abs:fun(int,int) n:int))))) ((#=:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) m:int) n:int)) r:int))))))))))
      #|INT_DIV_LT =  |- (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(int,fun(int,bool)) n:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))))) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) m:int))) ((#int_lt:fun(int,fun(int,bool)) m:int) n:int))) ((#=:fun(int,fun(int,bool)) ((#div:fun(int,fun(int,int)) m:int) n:int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))))))))
      #|INT_REM_LT =  |- (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(int,fun(int,bool)) n:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))))) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) m:int))) ((#int_lt:fun(int,fun(int,bool)) m:int) n:int))) ((#=:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) m:int) n:int)) m:int))))))
      #|INT_DIV_RNEG =  |- (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(int,fun(int,bool)) ((#div:fun(int,fun(int,int)) m:int) (#int_neg:fun(int,int) n:int))) (#int_neg:fun(int,int) ((#div:fun(int,fun(int,int)) m:int) n:int)))))))
      #|INT_REM_RNEG =  |- (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) m:int) (#int_neg:fun(int,int) n:int))) ((#rem:fun(int,fun(int,int)) m:int) n:int))))))
      #|INT_REM_RABS =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#=:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) x:int) (#int_abs:fun(int,int) y:int))) ((#rem:fun(int,fun(int,int)) x:int) y:int))))))
      #|INT_REM_REM =  |- (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) ((#rem:fun(int,fun(int,int)) m:int) n:int)) n:int)) ((#rem:fun(int,fun(int,int)) m:int) n:int))))))
      #|INT_REM_EQ =  |- (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. (#forall:fun(fun(int,bool),bool) (\p:int. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) m:int) p:int)) ((#rem:fun(int,fun(int,int)) n:int) p:int))) (((#==:fun(int,fun(int,fun(fun(int,fun(int,bool)),bool))) m:int) n:int) (#int_mod:fun(int,fun(int,fun(int,bool))) p:int)))))))))
      #|INT_DIV_ZERO =  |- (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(int,fun(int,bool)) ((#div:fun(int,fun(int,int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) n:int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))))
      #|INT_REM_ZERO =  |- (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) n:int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))))
      #|INT_REM_EQ_0 =  |- (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) m:int) n:int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) ((#int_divides:fun(int,fun(int,bool)) n:int) m:int))))))
      #|INT_MUL_DIV_EQ =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) n:int) ((#div:fun(int,fun(int,int)) m:int) n:int))) m:int)) ((#int_divides:fun(int,fun(int,bool)) n:int) m:int))))))) (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) ((#div:fun(int,fun(int,int)) m:int) n:int)) n:int)) m:int)) ((#int_divides:fun(int,fun(int,bool)) n:int) m:int)))))))
      #|INT_CONG_LREM =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(bool,fun(bool,bool)) (((#==:fun(int,fun(int,fun(fun(int,fun(int,bool)),bool))) ((#rem:fun(int,fun(int,int)) x:int) n:int)) y:int) (#int_mod:fun(int,fun(int,fun(int,bool))) n:int))) (((#==:fun(int,fun(int,fun(fun(int,fun(int,bool)),bool))) x:int) y:int) (#int_mod:fun(int,fun(int,fun(int,bool))) n:int)))))))))
      #|INT_CONG_RREM =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(bool,fun(bool,bool)) (((#==:fun(int,fun(int,fun(fun(int,fun(int,bool)),bool))) x:int) ((#rem:fun(int,fun(int,int)) y:int) n:int)) (#int_mod:fun(int,fun(int,fun(int,bool))) n:int))) (((#==:fun(int,fun(int,fun(fun(int,fun(int,bool)),bool))) x:int) y:int) (#int_mod:fun(int,fun(int,fun(int,bool))) n:int)))))))))
      #|INT_REM_MOD_SELF =  |- (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. (((#==:fun(int,fun(int,fun(fun(int,fun(int,bool)),bool))) ((#rem:fun(int,fun(int,int)) m:int) n:int)) m:int) (#int_mod:fun(int,fun(int,fun(int,bool))) n:int))))))
      #|INT_REM_REM_MUL =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. (#forall:fun(fun(int,bool),bool) (\p:int. ((#=:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) ((#rem:fun(int,fun(int,int)) m:int) ((#int_mul:fun(int,fun(int,int)) n:int) p:int))) n:int)) ((#rem:fun(int,fun(int,int)) m:int) n:int))))))))) (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. (#forall:fun(fun(int,bool),bool) (\p:int. ((#=:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) ((#rem:fun(int,fun(int,int)) m:int) ((#int_mul:fun(int,fun(int,int)) n:int) p:int))) p:int)) ((#rem:fun(int,fun(int,int)) m:int) p:int)))))))))
      #|INT_CONG_SOLVE_BOUNDS =  |- (#forall:fun(fun(int,bool),bool) (\a:int. (#forall:fun(fun(int,bool),bool) (\n:int. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(int,fun(int,bool)) n:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))))) (#?:fun(fun(int,bool),bool) (\x:int. ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int)) ((#/\:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) x:int) (#int_abs:fun(int,int) n:int))) (((#==:fun(int,fun(int,fun(fun(int,fun(int,bool)),bool))) x:int) a:int) (#int_mod:fun(int,fun(int,fun(int,bool))) n:int)))))))))))
      #|INT_NEG_REM =  |- (#forall:fun(fun(int,bool),bool) (\n:int. (#forall:fun(fun(int,bool),bool) (\p:int. ((#=:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) (#int_neg:fun(int,int) ((#rem:fun(int,fun(int,int)) n:int) p:int))) p:int)) ((#rem:fun(int,fun(int,int)) (#int_neg:fun(int,int) n:int)) p:int))))))
      #|INT_ADD_REM =  |- (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. (#forall:fun(fun(int,bool),bool) (\p:int. ((#=:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) ((#int_add:fun(int,fun(int,int)) ((#rem:fun(int,fun(int,int)) m:int) p:int)) ((#rem:fun(int,fun(int,int)) n:int) p:int))) p:int)) ((#rem:fun(int,fun(int,int)) ((#int_add:fun(int,fun(int,int)) m:int) n:int)) p:int))))))))
      #|INT_SUB_REM =  |- (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. (#forall:fun(fun(int,bool),bool) (\p:int. ((#=:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) ((#int_sub:fun(int,fun(int,int)) ((#rem:fun(int,fun(int,int)) m:int) p:int)) ((#rem:fun(int,fun(int,int)) n:int) p:int))) p:int)) ((#rem:fun(int,fun(int,int)) ((#int_sub:fun(int,fun(int,int)) m:int) n:int)) p:int))))))))
      #|INT_MUL_REM =  |- (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. (#forall:fun(fun(int,bool),bool) (\p:int. ((#=:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) ((#int_mul:fun(int,fun(int,int)) ((#rem:fun(int,fun(int,int)) m:int) p:int)) ((#rem:fun(int,fun(int,int)) n:int) p:int))) p:int)) ((#rem:fun(int,fun(int,int)) ((#int_mul:fun(int,fun(int,int)) m:int) n:int)) p:int))))))))
      #|INT_POW_REM =  |- (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(int,bool),bool) (\p:int. ((#=:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) ((#int_pow:fun(int,fun(num,int)) ((#rem:fun(int,fun(int,int)) m:int) p:int)) n:num)) p:int)) ((#rem:fun(int,fun(int,int)) ((#int_pow:fun(int,fun(num,int)) m:int) n:num)) p:int))))))))
      #|INT_OF_NUM_DIV =  |- (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(int,fun(int,bool)) ((#div:fun(int,fun(int,int)) (#int_of_num:fun(num,int) m:num)) (#int_of_num:fun(num,int) n:num))) (#int_of_num:fun(num,int) ((#DIV:fun(num,fun(num,num)) m:num) n:num)))))))
      #|INT_OF_NUM_REM =  |- (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) (#int_of_num:fun(num,int) m:num)) (#int_of_num:fun(num,int) n:num))) (#int_of_num:fun(num,int) ((#MOD:fun(num,fun(num,num)) m:num) n:num)))))))
      #|INT_DIV_REFL =  |- (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(int,fun(int,bool)) ((#div:fun(int,fun(int,int)) n:int) n:int)) (((#COND:fun(bool,fun(int,fun(int,int))) ((#=:fun(int,fun(int,bool)) n:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))
      #|INT_REM_REFL =  |- (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) n:int) n:int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))))
      #|INT_DIV_LNEG =  |- (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(int,fun(int,bool)) ((#div:fun(int,fun(int,int)) (#int_neg:fun(int,int) m:int)) n:int)) (((#COND:fun(bool,fun(int,fun(int,int))) ((#=:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) m:int) n:int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) (#int_neg:fun(int,int) ((#div:fun(int,fun(int,int)) m:int) n:int))) ((#int_sub:fun(int,fun(int,int)) (#int_neg:fun(int,int) ((#div:fun(int,fun(int,int)) m:int) n:int))) (#int_sgn:fun(int,int) n:int))))))))
      #|INT_REM_LNEG =  |- (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) (#int_neg:fun(int,int) m:int)) n:int)) (((#COND:fun(bool,fun(int,fun(int,int))) ((#=:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) m:int) n:int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) ((#int_sub:fun(int,fun(int,int)) (#int_abs:fun(int,int) n:int)) ((#rem:fun(int,fun(int,int)) m:int) n:int))))))))
      #|INT_DIV_NEG2 =  |- (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(int,fun(int,bool)) ((#div:fun(int,fun(int,int)) (#int_neg:fun(int,int) m:int)) (#int_neg:fun(int,int) n:int))) (((#COND:fun(bool,fun(int,fun(int,int))) ((#=:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) m:int) n:int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) ((#div:fun(int,fun(int,int)) m:int) n:int)) ((#int_add:fun(int,fun(int,int)) ((#div:fun(int,fun(int,int)) m:int) n:int)) (#int_sgn:fun(int,int) n:int))))))))
      #|INT_REM_NEG2 =  |- (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) (#int_neg:fun(int,int) m:int)) (#int_neg:fun(int,int) n:int))) (((#COND:fun(bool,fun(int,fun(int,int))) ((#=:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) m:int) n:int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) ((#int_sub:fun(int,fun(int,int)) (#int_abs:fun(int,int) n:int)) ((#rem:fun(int,fun(int,int)) m:int) n:int))))))))
      #|INT_DIV_1 =  |- (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(int,fun(int,bool)) ((#div:fun(int,fun(int,int)) n:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) n:int)))
      #|INT_REM_1 =  |- (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) n:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))))
      #|INT_DIV_MUL =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(int,fun(int,bool)) n:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))))) ((#=:fun(int,fun(int,bool)) ((#div:fun(int,fun(int,int)) ((#int_mul:fun(int,fun(int,int)) m:int) n:int)) n:int)) m:int))))))) (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(int,fun(int,bool)) m:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))))) ((#=:fun(int,fun(int,bool)) ((#div:fun(int,fun(int,int)) ((#int_mul:fun(int,fun(int,int)) m:int) n:int)) m:int)) n:int)))))))
      #|INT_REM_MUL =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) ((#int_mul:fun(int,fun(int,int)) m:int) n:int)) n:int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))))))) (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) ((#int_mul:fun(int,fun(int,int)) m:int) n:int)) m:int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))))))))
      #|INT_DIV_LT_EQ =  |- (#forall:fun(fun(int,bool),bool) (\a:int. (#forall:fun(fun(int,bool),bool) (\b:int. (#forall:fun(fun(int,bool),bool) (\c:int. ((#==>:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) a:int)) ((#=:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) ((#div:fun(int,fun(int,int)) b:int) a:int)) c:int)) ((#int_lt:fun(int,fun(int,bool)) b:int) ((#int_mul:fun(int,fun(int,int)) a:int) c:int))))))))))
      #|INT_LE_DIV_EQ =  |- (#forall:fun(fun(int,bool),bool) (\a:int. (#forall:fun(fun(int,bool),bool) (\b:int. (#forall:fun(fun(int,bool),bool) (\c:int. ((#==>:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) a:int)) ((#=:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) c:int) ((#div:fun(int,fun(int,int)) b:int) a:int))) ((#int_le:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) a:int) c:int)) b:int)))))))))
      #|INT_DIV_LE_EQ =  |- (#forall:fun(fun(int,bool),bool) (\a:int. (#forall:fun(fun(int,bool),bool) (\b:int. (#forall:fun(fun(int,bool),bool) (\c:int. ((#==>:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) a:int)) ((#=:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) ((#div:fun(int,fun(int,int)) b:int) a:int)) c:int)) ((#int_lt:fun(int,fun(int,bool)) b:int) ((#int_mul:fun(int,fun(int,int)) a:int) ((#int_add:fun(int,fun(int,int)) c:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))))))
      #|INT_LT_DIV_EQ =  |- (#forall:fun(fun(int,bool),bool) (\a:int. (#forall:fun(fun(int,bool),bool) (\b:int. (#forall:fun(fun(int,bool),bool) (\c:int. ((#==>:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) a:int)) ((#=:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) c:int) ((#div:fun(int,fun(int,int)) b:int) a:int))) ((#int_le:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) a:int) ((#int_add:fun(int,fun(int,int)) c:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) b:int)))))))))
      #|INT_DIV_LE =  |- (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. ((#int_le:fun(int,fun(int,bool)) (#int_abs:fun(int,int) ((#div:fun(int,fun(int,int)) m:int) n:int))) (#int_abs:fun(int,int) m:int))))))
      #|INT_DIV_DIV =  |- (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. (#forall:fun(fun(int,bool),bool) (\p:int. ((#==>:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) n:int)) ((#=:fun(int,fun(int,bool)) ((#div:fun(int,fun(int,int)) ((#div:fun(int,fun(int,int)) m:int) n:int)) p:int)) ((#div:fun(int,fun(int,int)) m:int) ((#int_mul:fun(int,fun(int,int)) n:int) p:int))))))))))
      #|INT_REM_MUL_REM =  |- (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. (#forall:fun(fun(int,bool),bool) (\p:int. ((#==>:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) n:int)) ((#=:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) m:int) ((#int_mul:fun(int,fun(int,int)) n:int) p:int))) ((#int_add:fun(int,fun(int,int)) ((#int_mul:fun(int,fun(int,int)) n:int) ((#rem:fun(int,fun(int,int)) ((#div:fun(int,fun(int,int)) m:int) n:int)) p:int))) ((#rem:fun(int,fun(int,int)) m:int) n:int))))))))))
      #|INT_DIV_EQ_0 =  |- (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) ((#div:fun(int,fun(int,int)) m:int) n:int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) n:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) m:int)) ((#int_lt:fun(int,fun(int,bool)) m:int) (#int_abs:fun(int,int) n:int)))))))))
      #|INT_REM_EQ_SELF =  |- (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) m:int) n:int)) m:int)) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) n:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) m:int)) ((#int_lt:fun(int,fun(int,bool)) m:int) (#int_abs:fun(int,int) n:int)))))))))
      #|INT_REM_UNIQUE =  |- (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. (#forall:fun(fun(int,bool),bool) (\p:int. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) m:int) n:int)) p:int)) ((#/\:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) n:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) ((#=:fun(int,fun(int,bool)) m:int) p:int))) ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) p:int)) ((#int_lt:fun(int,fun(int,bool)) p:int) (#int_abs:fun(int,int) n:int))))) (((#==:fun(int,fun(int,fun(fun(int,fun(int,bool)),bool))) m:int) p:int) (#int_mod:fun(int,fun(int,fun(int,bool))) n:int))))))))))
      #|INT_DIV_REM =  |- (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. (#forall:fun(fun(int,bool),bool) (\p:int. ((#==>:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) n:int)) ((#=:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) ((#div:fun(int,fun(int,int)) m:int) n:int)) p:int)) ((#div:fun(int,fun(int,int)) ((#rem:fun(int,fun(int,int)) m:int) ((#int_mul:fun(int,fun(int,int)) n:int) p:int))) n:int)))))))))
      #|INT_REM_REM_LE =  |- (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. (#forall:fun(fun(int,bool),bool) (\p:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(int,fun(int,bool)) n:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))))) ((#int_le:fun(int,fun(int,bool)) (#int_abs:fun(int,int) n:int)) (#int_abs:fun(int,int) p:int)))) ((#=:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) ((#rem:fun(int,fun(int,int)) m:int) n:int)) p:int)) ((#rem:fun(int,fun(int,int)) m:int) n:int)))))))))
      #|INT_LE_DIV =  |- (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) m:int)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) n:int))) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) ((#div:fun(int,fun(int,int)) m:int) n:int)))))))
      #|INT_LT_DIV =  |- (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) n:int)) ((#int_le:fun(int,fun(int,bool)) n:int) m:int))) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) ((#div:fun(int,fun(int,int)) m:int) n:int)))))))
      #|INT_REM_LE_EQ =  |- (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) m:int) n:int)) m:int)) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) n:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) m:int)))))))
      #|INT_REM_LE =  |- (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. (#forall:fun(fun(int,bool),bool) (\p:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) n:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) m:int))) ((#int_le:fun(int,fun(int,bool)) m:int) p:int))) ((#int_le:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) m:int) n:int)) p:int))))))))
      #|INT_REM_MUL_ADD =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. (#forall:fun(fun(int,bool),bool) (\p:int. ((#=:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) ((#int_add:fun(int,fun(int,int)) ((#int_mul:fun(int,fun(int,int)) m:int) n:int)) p:int)) n:int)) ((#rem:fun(int,fun(int,int)) p:int) n:int))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. (#forall:fun(fun(int,bool),bool) (\p:int. ((#=:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) ((#int_add:fun(int,fun(int,int)) ((#int_mul:fun(int,fun(int,int)) n:int) m:int)) p:int)) n:int)) ((#rem:fun(int,fun(int,int)) p:int) n:int))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. (#forall:fun(fun(int,bool),bool) (\p:int. ((#=:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) ((#int_add:fun(int,fun(int,int)) p:int) ((#int_mul:fun(int,fun(int,int)) m:int) n:int))) n:int)) ((#rem:fun(int,fun(int,int)) p:int) n:int))))))))) (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. (#forall:fun(fun(int,bool),bool) (\p:int. ((#=:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) ((#int_add:fun(int,fun(int,int)) p:int) ((#int_mul:fun(int,fun(int,int)) n:int) m:int))) n:int)) ((#rem:fun(int,fun(int,int)) p:int) n:int)))))))))))
      #|INT_DIV_MUL_ADD =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. (#forall:fun(fun(int,bool),bool) (\p:int. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(int,fun(int,bool)) n:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))))) ((#=:fun(int,fun(int,bool)) ((#div:fun(int,fun(int,int)) ((#int_add:fun(int,fun(int,int)) ((#int_mul:fun(int,fun(int,int)) m:int) n:int)) p:int)) n:int)) ((#int_add:fun(int,fun(int,int)) m:int) ((#div:fun(int,fun(int,int)) p:int) n:int))))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. (#forall:fun(fun(int,bool),bool) (\p:int. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(int,fun(int,bool)) n:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))))) ((#=:fun(int,fun(int,bool)) ((#div:fun(int,fun(int,int)) ((#int_add:fun(int,fun(int,int)) ((#int_mul:fun(int,fun(int,int)) n:int) m:int)) p:int)) n:int)) ((#int_add:fun(int,fun(int,int)) m:int) ((#div:fun(int,fun(int,int)) p:int) n:int))))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. (#forall:fun(fun(int,bool),bool) (\p:int. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(int,fun(int,bool)) n:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))))) ((#=:fun(int,fun(int,bool)) ((#div:fun(int,fun(int,int)) ((#int_add:fun(int,fun(int,int)) p:int) ((#int_mul:fun(int,fun(int,int)) m:int) n:int))) n:int)) ((#int_add:fun(int,fun(int,int)) ((#div:fun(int,fun(int,int)) p:int) n:int)) m:int)))))))))) (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. (#forall:fun(fun(int,bool),bool) (\p:int. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(int,fun(int,bool)) n:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))))) ((#=:fun(int,fun(int,bool)) ((#div:fun(int,fun(int,int)) ((#int_add:fun(int,fun(int,int)) p:int) ((#int_mul:fun(int,fun(int,int)) n:int) m:int))) n:int)) ((#int_add:fun(int,fun(int,int)) ((#div:fun(int,fun(int,int)) p:int) n:int)) m:int))))))))))))
      #|INT_CONG_DIV2 =  |- (#forall:fun(fun(int,bool),bool) (\a:int. (#forall:fun(fun(int,bool),bool) (\b:int. (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. ((#==>:fun(bool,fun(bool,bool)) (((#==:fun(int,fun(int,fun(fun(int,fun(int,bool)),bool))) a:int) b:int) (#int_mod:fun(int,fun(int,fun(int,bool))) ((#int_mul:fun(int,fun(int,int)) m:int) n:int)))) (((#==:fun(int,fun(int,fun(fun(int,fun(int,bool)),bool))) ((#div:fun(int,fun(int,int)) a:int) m:int)) ((#div:fun(int,fun(int,int)) b:int) m:int)) (#int_mod:fun(int,fun(int,fun(int,bool))) n:int)))))))))))
      #|INT_REM_2_CASES =  |- (#forall:fun(fun(int,bool),bool) (\n:int. ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) n:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) ((#=:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) n:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))
      #|NOT_INT_REM_2 =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) n:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))))) ((#=:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) n:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))) (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) n:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#=:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) n:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))))))
      #|INT_REM_2_DIVIDES =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) n:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) ((#int_divides:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) n:int))))) (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) n:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) (#~:fun(bool,bool) ((#int_divides:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) n:int))))))
      #|INT_REM_2_EXPAND =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) x:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) (((#COND:fun(bool,fun(int,fun(int,int))) ((#int_divides:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) x:int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))
      #|INT_REM_2_NEG =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) (#int_neg:fun(int,int) x:int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#rem:fun(int,fun(int,int)) x:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))
      #|INT_DIVIDES_DIV_SELF =  |- (#forall:fun(fun(int,bool),bool) (\n:int. (#forall:fun(fun(int,bool),bool) (\d:int. ((#==>:fun(bool,fun(bool,bool)) ((#int_divides:fun(int,fun(int,bool)) d:int) n:int)) ((#int_divides:fun(int,fun(int,bool)) ((#div:fun(int,fun(int,int)) n:int) d:int)) n:int))))))
      #|INT_DIV_BY_DIV =  |- (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(int,fun(int,bool)) n:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))))) ((#int_divides:fun(int,fun(int,bool)) m:int) n:int))) ((#=:fun(int,fun(int,bool)) ((#div:fun(int,fun(int,int)) n:int) ((#div:fun(int,fun(int,int)) n:int) m:int))) m:int))))))
      #|INT_DIVIDES_DIV_DIVIDES =  |- (#forall:fun(fun(int,bool),bool) (\n:int. (#forall:fun(fun(int,bool),bool) (\d:int. (#forall:fun(fun(int,bool),bool) (\e:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#int_divides:fun(int,fun(int,bool)) d:int) n:int)) ((#==>:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) n:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) ((#=:fun(int,fun(int,bool)) e:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))))) ((#=:fun(bool,fun(bool,bool)) ((#int_divides:fun(int,fun(int,bool)) ((#div:fun(int,fun(int,int)) n:int) d:int)) e:int)) ((#int_divides:fun(int,fun(int,bool)) n:int) ((#int_mul:fun(int,fun(int,int)) d:int) e:int))))))))))
      #|INT_DIVIDES_DIVIDES_DIV =  |- (#forall:fun(fun(int,bool),bool) (\n:int. (#forall:fun(fun(int,bool),bool) (\d:int. (#forall:fun(fun(int,bool),bool) (\e:int. ((#==>:fun(bool,fun(bool,bool)) ((#int_divides:fun(int,fun(int,bool)) d:int) n:int)) ((#=:fun(bool,fun(bool,bool)) ((#int_divides:fun(int,fun(int,bool)) e:int) ((#div:fun(int,fun(int,int)) n:int) d:int))) ((#int_divides:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) d:int) e:int)) n:int)))))))))
      #|INT_DIVIDES_DIVIDES_DIV_EQ =  |- (#forall:fun(fun(int,bool),bool) (\n:int. (#forall:fun(fun(int,bool),bool) (\d:int. (#forall:fun(fun(int,bool),bool) (\e:int. ((#=:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#int_divides:fun(int,fun(int,bool)) d:int) n:int)) ((#int_divides:fun(int,fun(int,bool)) e:int) ((#div:fun(int,fun(int,int)) n:int) d:int)))) ((#int_divides:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) d:int) e:int)) n:int))))))))
      #|INT_2_DIVIDES_ADD =  |- (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(bool,fun(bool,bool)) ((#int_divides:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#int_add:fun(int,fun(int,int)) m:int) n:int))) ((#=:fun(bool,fun(bool,bool)) ((#int_divides:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) m:int)) ((#int_divides:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) n:int)))))))
      #|INT_2_DIVIDES_SUB =  |- (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(bool,fun(bool,bool)) ((#int_divides:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#int_sub:fun(int,fun(int,int)) m:int) n:int))) ((#=:fun(bool,fun(bool,bool)) ((#int_divides:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) m:int)) ((#int_divides:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) n:int)))))))
      #|INT_2_DIVIDES_MUL =  |- (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(bool,fun(bool,bool)) ((#int_divides:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#int_mul:fun(int,fun(int,int)) m:int) n:int))) ((#\/:fun(bool,fun(bool,bool)) ((#int_divides:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) m:int)) ((#int_divides:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) n:int)))))))
      #|INT_2_DIVIDES_POW =  |- (#forall:fun(fun(int,bool),bool) (\n:int. (#forall:fun(fun(num,bool),bool) (\k:num. ((#=:fun(bool,fun(bool,bool)) ((#int_divides:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#int_pow:fun(int,fun(num,int)) n:int) k:num))) ((#/\:fun(bool,fun(bool,bool)) ((#int_divides:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) n:int)) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) k:num) (#NUMERAL:fun(num,num) #_0:num)))))))))
      #|WF_INT_MEASURE =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\P:fun('A,bool). (#forall:fun(fun(fun('A,int),bool),bool) (\m:fun('A,int). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) (m:fun('A,int) x:'A))))) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\y:'A. ((#==>:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) (m:fun('A,int) y:'A)) (m:fun('A,int) x:'A))) (P:fun('A,bool) y:'A))))) (P:fun('A,bool) x:'A)))))) (#forall:fun(fun('A,bool),bool) (\x:'A. (P:fun('A,bool) x:'A))))))))
      #|WF_INT_MEASURE_2 =  |- (#forall:fun(fun(fun('A,fun('B,bool)),bool),bool) (\P:fun('A,fun('B,bool)). (#forall:fun(fun(fun('A,fun('B,int)),bool),bool) (\m:fun('A,fun('B,int)). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('B,bool),bool) (\y:'B. ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) ((m:fun('A,fun('B,int)) x:'A) y:'B))))))) (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('B,bool),bool) (\y:'B. ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x':'A. (#forall:fun(fun('B,bool),bool) (\y':'B. ((#==>:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) ((m:fun('A,fun('B,int)) x':'A) y':'B)) ((m:fun('A,fun('B,int)) x:'A) y:'B))) ((P:fun('A,fun('B,bool)) x':'A) y':'B))))))) ((P:fun('A,fun('B,bool)) x:'A) y:'B)))))))) (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('B,bool),bool) (\y:'B. ((P:fun('A,fun('B,bool)) x:'A) y:'B))))))))))
      #|INT_GCD_EXISTS =  |- (#forall:fun(fun(int,bool),bool) (\a:int. (#forall:fun(fun(int,bool),bool) (\b:int. (#?:fun(fun(int,bool),bool) (\d:int. ((#/\:fun(bool,fun(bool,bool)) ((#int_divides:fun(int,fun(int,bool)) d:int) a:int)) ((#/\:fun(bool,fun(bool,bool)) ((#int_divides:fun(int,fun(int,bool)) d:int) b:int)) (#?:fun(fun(int,bool),bool) (\x:int. (#?:fun(fun(int,bool),bool) (\y:int. ((#=:fun(int,fun(int,bool)) d:int) ((#int_add:fun(int,fun(int,int)) ((#int_mul:fun(int,fun(int,int)) a:int) x:int)) ((#int_mul:fun(int,fun(int,int)) b:int) y:int)))))))))))))))
      #|INT_GCD_EXISTS_POS =  |- (#forall:fun(fun(int,bool),bool) (\a:int. (#forall:fun(fun(int,bool),bool) (\b:int. (#?:fun(fun(int,bool),bool) (\d:int. ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) d:int)) ((#/\:fun(bool,fun(bool,bool)) ((#int_divides:fun(int,fun(int,bool)) d:int) a:int)) ((#/\:fun(bool,fun(bool,bool)) ((#int_divides:fun(int,fun(int,bool)) d:int) b:int)) (#?:fun(fun(int,bool),bool) (\x:int. (#?:fun(fun(int,bool),bool) (\y:int. ((#=:fun(int,fun(int,bool)) d:int) ((#int_add:fun(int,fun(int,int)) ((#int_mul:fun(int,fun(int,int)) a:int) x:int)) ((#int_mul:fun(int,fun(int,int)) b:int) y:int))))))))))))))))
      #|int_gcd =  |- (#forall:fun(fun(int,bool),bool) (\a:int. (#forall:fun(fun(int,bool),bool) (\b:int. ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) (#int_gcd:fun(prod(int,int),int) ((#,:fun(int,fun(int,prod(int,int))) a:int) b:int)))) ((#/\:fun(bool,fun(bool,bool)) ((#int_divides:fun(int,fun(int,bool)) (#int_gcd:fun(prod(int,int),int) ((#,:fun(int,fun(int,prod(int,int))) a:int) b:int))) a:int)) ((#/\:fun(bool,fun(bool,bool)) ((#int_divides:fun(int,fun(int,bool)) (#int_gcd:fun(prod(int,int),int) ((#,:fun(int,fun(int,prod(int,int))) a:int) b:int))) b:int)) (#?:fun(fun(int,bool),bool) (\x:int. (#?:fun(fun(int,bool),bool) (\y:int. ((#=:fun(int,fun(int,bool)) (#int_gcd:fun(prod(int,int),int) ((#,:fun(int,fun(int,prod(int,int))) a:int) b:int))) ((#int_add:fun(int,fun(int,int)) ((#int_mul:fun(int,fun(int,int)) a:int) x:int)) ((#int_mul:fun(int,fun(int,int)) b:int) y:int))))))))))))))
      #|int_lcm =  |- (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(int,fun(int,bool)) (#int_lcm:fun(prod(int,int),int) ((#,:fun(int,fun(int,prod(int,int))) m:int) n:int))) (((#COND:fun(bool,fun(int,fun(int,int))) ((#=:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) m:int) n:int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) ((#div:fun(int,fun(int,int)) (#int_abs:fun(int,int) ((#int_mul:fun(int,fun(int,int)) m:int) n:int))) (#int_gcd:fun(prod(int,int),int) ((#,:fun(int,fun(int,prod(int,int))) m:int) n:int)))))))))
      #|INT_DIVIDES_LABS =  |- (#forall:fun(fun(int,bool),bool) (\d:int. (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(bool,fun(bool,bool)) ((#int_divides:fun(int,fun(int,bool)) (#int_abs:fun(int,int) d:int)) n:int)) ((#int_divides:fun(int,fun(int,bool)) d:int) n:int))))))
      #|INT_DIVIDES_RABS =  |- (#forall:fun(fun(int,bool),bool) (\d:int. (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(bool,fun(bool,bool)) ((#int_divides:fun(int,fun(int,bool)) d:int) (#int_abs:fun(int,int) n:int))) ((#int_divides:fun(int,fun(int,bool)) d:int) n:int))))))
      #|INT_DIVIDES_ABS =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\d:int. (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(bool,fun(bool,bool)) ((#int_divides:fun(int,fun(int,bool)) (#int_abs:fun(int,int) d:int)) n:int)) ((#int_divides:fun(int,fun(int,bool)) d:int) n:int))))))) (#forall:fun(fun(int,bool),bool) (\d:int. (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(bool,fun(bool,bool)) ((#int_divides:fun(int,fun(int,bool)) d:int) (#int_abs:fun(int,int) n:int))) ((#int_divides:fun(int,fun(int,bool)) d:int) n:int)))))))
      #|INT_LCM_POS =  |- (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) (#int_lcm:fun(prod(int,int),int) ((#,:fun(int,fun(int,prod(int,int))) m:int) n:int)))))))
      #|INT_MUL_GCD_LCM =  |- (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) (#int_gcd:fun(prod(int,int),int) ((#,:fun(int,fun(int,prod(int,int))) m:int) n:int))) (#int_lcm:fun(prod(int,int),int) ((#,:fun(int,fun(int,prod(int,int))) m:int) n:int)))) (#int_abs:fun(int,int) ((#int_mul:fun(int,fun(int,int)) m:int) n:int)))))))
      #|INT_MUL_LCM_GCD =  |- (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) (#int_lcm:fun(prod(int,int),int) ((#,:fun(int,fun(int,prod(int,int))) m:int) n:int))) (#int_gcd:fun(prod(int,int),int) ((#,:fun(int,fun(int,prod(int,int))) m:int) n:int)))) (#int_abs:fun(int,int) ((#int_mul:fun(int,fun(int,int)) m:int) n:int)))))))
      #|INT_DIVIDES_LCM_GCD =  |- (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. (#forall:fun(fun(int,bool),bool) (\d:int. ((#=:fun(bool,fun(bool,bool)) ((#int_divides:fun(int,fun(int,bool)) d:int) (#int_lcm:fun(prod(int,int),int) ((#,:fun(int,fun(int,prod(int,int))) m:int) n:int)))) ((#int_divides:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) d:int) (#int_gcd:fun(prod(int,int),int) ((#,:fun(int,fun(int,prod(int,int))) m:int) n:int)))) ((#int_mul:fun(int,fun(int,int)) m:int) n:int)))))))))
      #|INT_LCM_DIVIDES =  |- (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. (#forall:fun(fun(int,bool),bool) (\d:int. ((#=:fun(bool,fun(bool,bool)) ((#int_divides:fun(int,fun(int,bool)) (#int_lcm:fun(prod(int,int),int) ((#,:fun(int,fun(int,prod(int,int))) m:int) n:int))) d:int)) ((#/\:fun(bool,fun(bool,bool)) ((#int_divides:fun(int,fun(int,bool)) m:int) d:int)) ((#int_divides:fun(int,fun(int,bool)) n:int) d:int)))))))))
      #|INT_LCM =  |- (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. ((#/\:fun(bool,fun(bool,bool)) ((#int_divides:fun(int,fun(int,bool)) m:int) (#int_lcm:fun(prod(int,int),int) ((#,:fun(int,fun(int,prod(int,int))) m:int) n:int)))) ((#/\:fun(bool,fun(bool,bool)) ((#int_divides:fun(int,fun(int,bool)) n:int) (#int_lcm:fun(prod(int,int),int) ((#,:fun(int,fun(int,prod(int,int))) m:int) n:int)))) (#forall:fun(fun(int,bool),bool) (\d:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#int_divides:fun(int,fun(int,bool)) m:int) d:int)) ((#int_divides:fun(int,fun(int,bool)) n:int) d:int))) ((#int_divides:fun(int,fun(int,bool)) (#int_lcm:fun(prod(int,int),int) ((#,:fun(int,fun(int,prod(int,int))) m:int) n:int))) d:int))))))))))
      #|num_of_int =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(num,fun(num,bool)) (#num_of_int:fun(int,num) x:int)) (#@:fun(fun(num,bool),num) (\n:num. ((#=:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) n:num)) x:int))))))
      #|NUM_OF_INT_OF_NUM =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) (#num_of_int:fun(int,num) (#int_of_num:fun(num,int) n:num))) n:num)))
      #|INT_OF_NUM_OF_INT =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#==>:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int)) ((#=:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#num_of_int:fun(int,num) x:int))) x:int))))
      #|NUM_OF_INT =  |- (#forall:fun(fun(int,bool),bool) (\x:int. ((#=:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int)) ((#=:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#num_of_int:fun(int,num) x:int))) x:int))))
      #|NUM_OF_INT_ADD =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) y:int))) ((#=:fun(num,fun(num,bool)) (#num_of_int:fun(int,num) ((#int_add:fun(int,fun(int,int)) x:int) y:int))) ((#+:fun(num,fun(num,num)) (#num_of_int:fun(int,num) x:int)) (#num_of_int:fun(int,num) y:int))))))))
      #|NUM_OF_INT_MUL =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) y:int))) ((#=:fun(num,fun(num,bool)) (#num_of_int:fun(int,num) ((#int_mul:fun(int,fun(int,int)) x:int) y:int))) ((#*:fun(num,fun(num,num)) (#num_of_int:fun(int,num) x:int)) (#num_of_int:fun(int,num) y:int))))))))
      #|NUM_OF_INT_POW =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int)) ((#=:fun(num,fun(num,bool)) (#num_of_int:fun(int,num) ((#int_pow:fun(int,fun(num,int)) x:int) n:num))) ((#EXP:fun(num,fun(num,num)) (#num_of_int:fun(int,num) x:int)) n:num)))))))
      #|num_divides =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\b:num. ((#=:fun(bool,fun(bool,bool)) ((#num_divides:fun(num,fun(num,bool)) a:num) b:num)) ((#int_divides:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) a:num)) (#int_of_num:fun(num,int) b:num)))))))
      #|num_mod =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(num,bool),bool) (\x:num. (#forall:fun(fun(num,bool),bool) (\y:num. ((#=:fun(bool,fun(bool,bool)) (((#num_mod:fun(num,fun(num,fun(num,bool))) n:num) x:num) y:num)) (((#int_mod:fun(int,fun(int,fun(int,bool))) (#int_of_num:fun(num,int) n:num)) (#int_of_num:fun(num,int) x:num)) (#int_of_num:fun(num,int) y:num)))))))))
      #|num_congruent =  |- (#forall:fun(fun(num,bool),bool) (\x:num. (#forall:fun(fun(num,bool),bool) (\y:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) (((#==:fun(num,fun(num,fun(fun(num,fun(num,bool)),bool))) x:num) y:num) (#num_mod:fun(num,fun(num,fun(num,bool))) n:num))) (((#==:fun(int,fun(int,fun(fun(int,fun(int,bool)),bool))) (#int_of_num:fun(num,int) x:num)) (#int_of_num:fun(num,int) y:num)) (#int_mod:fun(int,fun(int,fun(int,bool))) (#int_of_num:fun(num,int) n:num))))))))))
      #|num_coprime =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\b:num. ((#=:fun(bool,fun(bool,bool)) (#num_coprime:fun(prod(num,num),bool) ((#,:fun(num,fun(num,prod(num,num))) a:num) b:num))) (#int_coprime:fun(prod(int,int),bool) ((#,:fun(int,fun(int,prod(int,int))) (#int_of_num:fun(num,int) a:num)) (#int_of_num:fun(num,int) b:num))))))))
      #|num_gcd =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\b:num. ((#=:fun(num,fun(num,bool)) (#num_gcd:fun(prod(num,num),num) ((#,:fun(num,fun(num,prod(num,num))) a:num) b:num))) (#num_of_int:fun(int,num) (#int_gcd:fun(prod(int,int),int) ((#,:fun(int,fun(int,prod(int,int))) (#int_of_num:fun(num,int) a:num)) (#int_of_num:fun(num,int) b:num)))))))))
      #|num_lcm =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\b:num. ((#=:fun(num,fun(num,bool)) (#num_lcm:fun(prod(num,num),num) ((#,:fun(num,fun(num,prod(num,num))) a:num) b:num))) (#num_of_int:fun(int,num) (#int_lcm:fun(prod(int,int),int) ((#,:fun(int,fun(int,prod(int,int))) (#int_of_num:fun(num,int) a:num)) (#int_of_num:fun(num,int) b:num)))))))))
      #|BINARY_INDUCT =  |- (#forall:fun(fun(fun(num,bool),bool),bool) (\P:fun(num,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P:fun(num,bool) (#NUMERAL:fun(num,num) #_0:num))) (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) (P:fun(num,bool) n:num)) ((#/\:fun(bool,fun(bool,bool)) (P:fun(num,bool) ((#*:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) n:num))) (P:fun(num,bool) ((#+:fun(num,fun(num,num)) ((#*:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) n:num)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))) (#forall:fun(fun(num,bool),bool) (\n:num. (P:fun(num,bool) n:num))))))
      #|NUM_CASES_BINARY =  |- (#forall:fun(fun(fun(num,bool),bool),bool) (\P:fun(num,bool). ((#=:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. (P:fun(num,bool) n:num)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. (P:fun(num,bool) ((#*:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) n:num))))) (#forall:fun(fun(num,bool),bool) (\n:num. (P:fun(num,bool) ((#+:fun(num,fun(num,num)) ((#*:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) n:num)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))
      #|num_WF_DOWN =  |- (#forall:fun(fun(fun(num,bool),bool),bool) (\P:fun(num,bool). (#forall:fun(fun(num,bool),bool) (\m:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) m:num) n:num)) (P:fun(num,bool) n:num))))) (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) n:num) m:num)) (#forall:fun(fun(num,bool),bool) (\p:num. ((#==>:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) n:num) p:num)) (P:fun(num,bool) p:num)))))) (P:fun(num,bool) n:num)))))) (#forall:fun(fun(num,bool),bool) (\n:num. (P:fun(num,bool) n:num))))))))
      #|INT_REM_REM_POW_MIN =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\p:int. (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(int,fun(int,bool)) ((#rem:fun(int,fun(int,int)) ((#rem:fun(int,fun(int,int)) x:int) ((#int_pow:fun(int,fun(num,int)) p:int) m:num))) ((#int_pow:fun(int,fun(num,int)) p:int) n:num))) ((#rem:fun(int,fun(int,int)) x:int) ((#int_pow:fun(int,fun(num,int)) p:int) ((#MIN:fun(num,fun(num,num)) m:num) n:num))))))))))))
      #|NUM_GCD =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\b:num. ((#=:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#num_gcd:fun(prod(num,num),num) ((#,:fun(num,fun(num,prod(num,num))) a:num) b:num)))) (#int_gcd:fun(prod(int,int),int) ((#,:fun(int,fun(int,prod(int,int))) (#int_of_num:fun(num,int) a:num)) (#int_of_num:fun(num,int) b:num))))))))
      #|NUM_LCM =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\b:num. ((#=:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#num_lcm:fun(prod(num,num),num) ((#,:fun(num,fun(num,prod(num,num))) a:num) b:num)))) (#int_lcm:fun(prod(int,int),int) ((#,:fun(int,fun(int,prod(int,int))) (#int_of_num:fun(num,int) a:num)) (#int_of_num:fun(num,int) b:num))))))))
      #|CONG =  |- (#forall:fun(fun(num,bool),bool) (\x:num. (#forall:fun(fun(num,bool),bool) (\y:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) (((#==:fun(num,fun(num,fun(fun(num,fun(num,bool)),bool))) x:num) y:num) (#num_mod:fun(num,fun(num,fun(num,bool))) n:num))) ((#=:fun(num,fun(num,bool)) ((#MOD:fun(num,fun(num,num)) x:num) n:num)) ((#MOD:fun(num,fun(num,num)) y:num) n:num)))))))))
      #|CONG_LMOD =  |- (#forall:fun(fun(num,bool),bool) (\x:num. (#forall:fun(fun(num,bool),bool) (\y:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) (((#==:fun(num,fun(num,fun(fun(num,fun(num,bool)),bool))) ((#MOD:fun(num,fun(num,num)) x:num) n:num)) y:num) (#num_mod:fun(num,fun(num,fun(num,bool))) n:num))) (((#==:fun(num,fun(num,fun(fun(num,fun(num,bool)),bool))) x:num) y:num) (#num_mod:fun(num,fun(num,fun(num,bool))) n:num)))))))))
      #|CONG_RMOD =  |- (#forall:fun(fun(num,bool),bool) (\x:num. (#forall:fun(fun(num,bool),bool) (\y:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) (((#==:fun(num,fun(num,fun(fun(num,fun(num,bool)),bool))) x:num) ((#MOD:fun(num,fun(num,num)) y:num) n:num)) (#num_mod:fun(num,fun(num,fun(num,bool))) n:num))) (((#==:fun(num,fun(num,fun(fun(num,fun(num,bool)),bool))) x:num) y:num) (#num_mod:fun(num,fun(num,fun(num,bool))) n:num)))))))))
      #|CONG_DIV2 =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\b:num. (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) (((#==:fun(num,fun(num,fun(fun(num,fun(num,bool)),bool))) a:num) b:num) (#num_mod:fun(num,fun(num,fun(num,bool))) ((#*:fun(num,fun(num,num)) m:num) n:num)))) (((#==:fun(num,fun(num,fun(fun(num,fun(num,bool)),bool))) ((#DIV:fun(num,fun(num,num)) a:num) m:num)) ((#DIV:fun(num,fun(num,num)) b:num) m:num)) (#num_mod:fun(num,fun(num,fun(num,bool))) n:num)))))))))))
      #|divides =  |- ((#=:fun(bool,fun(bool,bool)) ((#num_divides:fun(num,fun(num,bool)) a:num) b:num)) (#?:fun(fun(num,bool),bool) (\x:num. ((#=:fun(num,fun(num,bool)) b:num) ((#*:fun(num,fun(num,num)) a:num) x:num)))))
      #|DIVIDES_LE =  |- (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#num_divides:fun(num,fun(num,bool)) m:num) n:num)) ((#\/:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) m:num) n:num)) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) #_0:num))))))))
      #|DIVIDES_LE_STRONG =  |- (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#num_divides:fun(num,fun(num,bool)) m:num) n:num)) ((#\/:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) m:num)) ((#<=:fun(num,fun(num,bool)) m:num) n:num))) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) #_0:num))))))))
      #|DIVIDES_LE_IMP =  |- (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#num_divides:fun(num,fun(num,bool)) m:num) n:num)) ((#==>:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) #_0:num))) ((#=:fun(num,fun(num,bool)) m:num) (#NUMERAL:fun(num,num) #_0:num))))) ((#<=:fun(num,fun(num,bool)) m:num) n:num))))))
      #|PROPERLY_DIVIDES_LE_IMP =  |- (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#num_divides:fun(num,fun(num,bool)) m:num) n:num)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) #_0:num)))) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) m:num) n:num))))) ((#<=:fun(num,fun(num,bool)) ((#*:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) m:num)) n:num))))))
      #|DIVIDES_ANTISYM =  |- (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#num_divides:fun(num,fun(num,bool)) m:num) n:num)) ((#num_divides:fun(num,fun(num,bool)) n:num) m:num))) ((#=:fun(num,fun(num,bool)) m:num) n:num))))))
      #|DIVIDES_ONE =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#num_divides:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))
      #|DIV_ADD =  |- (#forall:fun(fun(num,bool),bool) (\d:num. (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\b:num. ((#==>:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) ((#num_divides:fun(num,fun(num,bool)) d:num) a:num)) ((#num_divides:fun(num,fun(num,bool)) d:num) b:num))) ((#=:fun(num,fun(num,bool)) ((#DIV:fun(num,fun(num,num)) ((#+:fun(num,fun(num,num)) a:num) b:num)) d:num)) ((#+:fun(num,fun(num,num)) ((#DIV:fun(num,fun(num,num)) a:num) d:num)) ((#DIV:fun(num,fun(num,num)) b:num) d:num))))))))))
      #|DIVIDES_MOD =  |- (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#num_divides:fun(num,fun(num,bool)) m:num) n:num)) ((#=:fun(num,fun(num,bool)) ((#MOD:fun(num,fun(num,num)) n:num) m:num)) (#NUMERAL:fun(num,num) #_0:num)))))))
      #|DIVIDES_DIV_MULT =  |- (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#num_divides:fun(num,fun(num,bool)) m:num) n:num)) ((#=:fun(num,fun(num,bool)) ((#*:fun(num,fun(num,num)) ((#DIV:fun(num,fun(num,num)) n:num) m:num)) m:num)) n:num))))))
      #|DIV_BY_DIV =  |- (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) #_0:num)))) ((#num_divides:fun(num,fun(num,bool)) m:num) n:num))) ((#=:fun(num,fun(num,bool)) ((#DIV:fun(num,fun(num,num)) n:num) ((#DIV:fun(num,fun(num,num)) n:num) m:num))) m:num))))))
      #|DIVIDES_DIV_DIVIDES =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(num,bool),bool) (\d:num. (#forall:fun(fun(num,bool),bool) (\e:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#num_divides:fun(num,fun(num,bool)) d:num) n:num)) ((#==>:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) #_0:num))) ((#=:fun(num,fun(num,bool)) e:num) (#NUMERAL:fun(num,num) #_0:num))))) ((#=:fun(bool,fun(bool,bool)) ((#num_divides:fun(num,fun(num,bool)) ((#DIV:fun(num,fun(num,num)) n:num) d:num)) e:num)) ((#num_divides:fun(num,fun(num,bool)) n:num) ((#*:fun(num,fun(num,num)) d:num) e:num))))))))))
      #|DIVIDES_DIV_SELF =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(num,bool),bool) (\d:num. ((#==>:fun(bool,fun(bool,bool)) ((#num_divides:fun(num,fun(num,bool)) d:num) n:num)) ((#num_divides:fun(num,fun(num,bool)) ((#DIV:fun(num,fun(num,num)) n:num) d:num)) n:num))))))
      #|DIVIDES_DIVIDES_DIV =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(num,bool),bool) (\d:num. (#forall:fun(fun(num,bool),bool) (\e:num. ((#==>:fun(bool,fun(bool,bool)) ((#num_divides:fun(num,fun(num,bool)) d:num) n:num)) ((#=:fun(bool,fun(bool,bool)) ((#num_divides:fun(num,fun(num,bool)) e:num) ((#DIV:fun(num,fun(num,num)) n:num) d:num))) ((#num_divides:fun(num,fun(num,bool)) ((#*:fun(num,fun(num,num)) d:num) e:num)) n:num)))))))))
      #|DIVIDES_DIVIDES_DIV_EQ =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(num,bool),bool) (\d:num. (#forall:fun(fun(num,bool),bool) (\e:num. ((#=:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#num_divides:fun(num,fun(num,bool)) d:num) n:num)) ((#num_divides:fun(num,fun(num,bool)) e:num) ((#DIV:fun(num,fun(num,num)) n:num) d:num)))) ((#num_divides:fun(num,fun(num,bool)) ((#*:fun(num,fun(num,num)) d:num) e:num)) n:num))))))))
      #|DIVIDES_DIVIDES_DIV_IMP =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(num,bool),bool) (\d:num. (#forall:fun(fun(num,bool),bool) (\e:num. ((#==>:fun(bool,fun(bool,bool)) ((#num_divides:fun(num,fun(num,bool)) ((#*:fun(num,fun(num,num)) d:num) e:num)) n:num)) ((#num_divides:fun(num,fun(num,bool)) e:num) ((#DIV:fun(num,fun(num,num)) n:num) d:num)))))))))
      #|MULT_DIV =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(num,bool),bool) (\p:num. ((#==>:fun(bool,fun(bool,bool)) ((#num_divides:fun(num,fun(num,bool)) p:num) m:num)) ((#=:fun(num,fun(num,bool)) ((#DIV:fun(num,fun(num,num)) ((#*:fun(num,fun(num,num)) m:num) n:num)) p:num)) ((#*:fun(num,fun(num,num)) ((#DIV:fun(num,fun(num,num)) m:num) p:num)) n:num)))))))))) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(num,bool),bool) (\p:num. ((#==>:fun(bool,fun(bool,bool)) ((#num_divides:fun(num,fun(num,bool)) p:num) n:num)) ((#=:fun(num,fun(num,bool)) ((#DIV:fun(num,fun(num,num)) ((#*:fun(num,fun(num,num)) m:num) n:num)) p:num)) ((#*:fun(num,fun(num,num)) m:num) ((#DIV:fun(num,fun(num,num)) n:num) p:num)))))))))))
      #|COPRIME_LMOD =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) (#num_coprime:fun(prod(num,num),bool) ((#,:fun(num,fun(num,prod(num,num))) ((#MOD:fun(num,fun(num,num)) a:num) n:num)) n:num))) (#num_coprime:fun(prod(num,num),bool) ((#,:fun(num,fun(num,prod(num,num))) a:num) n:num)))))))
      #|COPRIME_RMOD =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) (#num_coprime:fun(prod(num,num),bool) ((#,:fun(num,fun(num,prod(num,num))) n:num) ((#MOD:fun(num,fun(num,num)) a:num) n:num)))) (#num_coprime:fun(prod(num,num),bool) ((#,:fun(num,fun(num,prod(num,num))) n:num) a:num)))))))
      #|INT_CONG_NUM_EXISTS =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#==>:fun(bool,fun(bool,bool)) ((#==>:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) y:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int))) (#?:fun(fun(num,bool),bool) (\n:num. (((#==:fun(int,fun(int,fun(fun(int,fun(int,bool)),bool))) (#int_of_num:fun(num,int) n:num)) x:int) (#int_mod:fun(int,fun(int,fun(int,bool))) y:int)))))))))
      #|GCD =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\b:num. ((#/\:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#num_divides:fun(num,fun(num,bool)) (#num_gcd:fun(prod(num,num),num) ((#,:fun(num,fun(num,prod(num,num))) a:num) b:num))) a:num)) ((#num_divides:fun(num,fun(num,bool)) (#num_gcd:fun(prod(num,num),num) ((#,:fun(num,fun(num,prod(num,num))) a:num) b:num))) b:num))) (#forall:fun(fun(num,bool),bool) (\e:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#num_divides:fun(num,fun(num,bool)) e:num) a:num)) ((#num_divides:fun(num,fun(num,bool)) e:num) b:num))) ((#num_divides:fun(num,fun(num,bool)) e:num) (#num_gcd:fun(prod(num,num),num) ((#,:fun(num,fun(num,prod(num,num))) a:num) b:num)))))))))))
      #|coprime =  |- ((#=:fun(bool,fun(bool,bool)) (#num_coprime:fun(prod(num,num),bool) ((#,:fun(num,fun(num,prod(num,num))) a:num) b:num))) (#forall:fun(fun(num,bool),bool) (\d:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#num_divides:fun(num,fun(num,bool)) d:num) a:num)) ((#num_divides:fun(num,fun(num,bool)) d:num) b:num))) ((#=:fun(num,fun(num,bool)) d:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))
      #|prime =  |- (#forall:fun(fun(num,bool),bool) (\p:num. ((#=:fun(bool,fun(bool,bool)) (#prime:fun(num,bool) p:num)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) p:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) (#forall:fun(fun(num,bool),bool) (\x:num. ((#==>:fun(bool,fun(bool,bool)) ((#num_divides:fun(num,fun(num,bool)) x:num) p:num)) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) x:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) ((#=:fun(num,fun(num,bool)) x:num) p:num)))))))))
      #|ONE_OR_PRIME =  |- (#forall:fun(fun(num,bool),bool) (\p:num. ((#=:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) p:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#prime:fun(num,bool) p:num))) (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#num_divides:fun(num,fun(num,bool)) n:num) p:num)) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) ((#=:fun(num,fun(num,bool)) n:num) p:num))))))))
      #|ONE_OR_PRIME_DIVIDES_OR_COPRIME =  |- (#forall:fun(fun(num,bool),bool) (\p:num. ((#=:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) p:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#prime:fun(num,bool) p:num))) (#forall:fun(fun(num,bool),bool) (\n:num. ((#\/:fun(bool,fun(bool,bool)) ((#num_divides:fun(num,fun(num,bool)) p:num) n:num)) (#num_coprime:fun(prod(num,num),bool) ((#,:fun(num,fun(num,prod(num,num))) p:num) n:num))))))))
      #|PRIME_COPRIME_EQ_NONDIVISIBLE =  |- (#forall:fun(fun(num,bool),bool) (\p:num. ((#=:fun(bool,fun(bool,bool)) (#prime:fun(num,bool) p:num)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) (#num_coprime:fun(prod(num,num),bool) ((#,:fun(num,fun(num,prod(num,num))) p:num) n:num))) (#~:fun(bool,bool) ((#num_divides:fun(num,fun(num,bool)) p:num) n:num))))))))
      #|ZERO_ONE_OR_PRIME_DIVPROD =  |- (#forall:fun(fun(num,bool),bool) (\p:num. (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\b:num. ((#==>:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) p:num) (#NUMERAL:fun(num,num) #_0:num))) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) p:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#prime:fun(num,bool) p:num)))) ((#=:fun(bool,fun(bool,bool)) ((#num_divides:fun(num,fun(num,bool)) p:num) ((#*:fun(num,fun(num,num)) a:num) b:num))) ((#\/:fun(bool,fun(bool,bool)) ((#num_divides:fun(num,fun(num,bool)) p:num) a:num)) ((#num_divides:fun(num,fun(num,bool)) p:num) b:num))))))))))
      #|ZERO_ONE_OR_PRIME =  |- (#forall:fun(fun(num,bool),bool) (\p:num. ((#=:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) p:num) (#NUMERAL:fun(num,num) #_0:num))) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) p:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#prime:fun(num,bool) p:num)))) (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\b:num. ((#==>:fun(bool,fun(bool,bool)) ((#num_divides:fun(num,fun(num,bool)) p:num) ((#*:fun(num,fun(num,num)) a:num) b:num))) ((#\/:fun(bool,fun(bool,bool)) ((#num_divides:fun(num,fun(num,bool)) p:num) a:num)) ((#num_divides:fun(num,fun(num,bool)) p:num) b:num))))))))))
      #|real_zpow =  |- (#forall:fun(fun(real,bool),bool) (\z:real. (#forall:fun(fun(int,bool),bool) (\i:int. ((#=:fun(real,fun(real,bool)) ((#real_zpow:fun(real,fun(int,real)) z:real) i:int)) (((#COND:fun(bool,fun(real,fun(real,real))) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) i:int)) ((#real_pow:fun(real,fun(num,real)) z:real) (#num_of_int:fun(int,num) i:int))) (#real_inv:fun(real,real) ((#real_pow:fun(real,fun(num,real)) z:real) (#num_of_int:fun(int,num) (#int_neg:fun(int,int) i:int))))))))))
      #|REAL_POW_ZPOW =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(real,fun(real,bool)) ((#real_pow:fun(real,fun(num,real)) x:real) n:num)) ((#real_zpow:fun(real,fun(int,real)) x:real) (#int_of_num:fun(num,int) n:num)))))))
      #|REAL_ZPOW_NUM =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(real,fun(real,bool)) ((#real_zpow:fun(real,fun(int,real)) x:real) (#int_of_num:fun(num,int) n:num))) ((#real_pow:fun(real,fun(num,real)) x:real) n:num))))))
      #|REAL_ZPOW_0 =  |- (#forall:fun(fun(real,bool),bool) (\x:real. ((#=:fun(real,fun(real,bool)) ((#real_zpow:fun(real,fun(int,real)) x:real) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))
      #|REAL_ZPOW_1 =  |- (#forall:fun(fun(real,bool),bool) (\x:real. ((#=:fun(real,fun(real,bool)) ((#real_zpow:fun(real,fun(int,real)) x:real) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) x:real)))
      #|REAL_ZPOW_2 =  |- (#forall:fun(fun(real,bool),bool) (\x:real. ((#=:fun(real,fun(real,bool)) ((#real_zpow:fun(real,fun(int,real)) x:real) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#real_mul:fun(real,fun(real,real)) x:real) x:real))))
      #|REAL_ZPOW_ONE =  |- (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(real,fun(real,bool)) ((#real_zpow:fun(real,fun(int,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) n:int)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))
      #|REAL_ZPOW_NEG =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(real,fun(real,bool)) ((#real_zpow:fun(real,fun(int,real)) x:real) (#int_neg:fun(int,int) n:int))) (#real_inv:fun(real,real) ((#real_zpow:fun(real,fun(int,real)) x:real) n:int)))))))
      #|REAL_ZPOW_MINUS1 =  |- (#forall:fun(fun(real,bool),bool) (\x:real. ((#=:fun(real,fun(real,bool)) ((#real_zpow:fun(real,fun(int,real)) x:real) (#int_neg:fun(int,int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) (#real_inv:fun(real,real) x:real))))
      #|REAL_ZPOW_ZERO =  |- (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(real,fun(real,bool)) ((#real_zpow:fun(real,fun(int,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) n:int)) (((#COND:fun(bool,fun(real,fun(real,real))) ((#=:fun(int,fun(int,bool)) n:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))))
      #|REAL_ZPOW_POW =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(real,fun(real,bool)) ((#real_zpow:fun(real,fun(int,real)) x:real) (#int_of_num:fun(num,int) n:num))) ((#real_pow:fun(real,fun(num,real)) x:real) n:num))))))) (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(real,fun(real,bool)) ((#real_zpow:fun(real,fun(int,real)) x:real) (#int_neg:fun(int,int) (#int_of_num:fun(num,int) n:num)))) (#real_inv:fun(real,real) ((#real_pow:fun(real,fun(num,real)) x:real) n:num))))))))
      #|REAL_INV_ZPOW =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(real,fun(real,bool)) (#real_inv:fun(real,real) ((#real_zpow:fun(real,fun(int,real)) x:real) n:int))) ((#real_zpow:fun(real,fun(int,real)) (#real_inv:fun(real,real) x:real)) n:int))))))
      #|REAL_ZPOW_INV =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(real,fun(real,bool)) ((#real_zpow:fun(real,fun(int,real)) (#real_inv:fun(real,real) x:real)) n:int)) (#real_inv:fun(real,real) ((#real_zpow:fun(real,fun(int,real)) x:real) n:int)))))))
      #|REAL_ZPOW_ZPOW =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(real,fun(real,bool)) ((#real_zpow:fun(real,fun(int,real)) ((#real_zpow:fun(real,fun(int,real)) x:real) m:int)) n:int)) ((#real_zpow:fun(real,fun(int,real)) x:real) ((#int_mul:fun(int,fun(int,int)) m:int) n:int)))))))))
      #|REAL_ZPOW_MUL =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(real,bool),bool) (\y:real. (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(real,fun(real,bool)) ((#real_zpow:fun(real,fun(int,real)) ((#real_mul:fun(real,fun(real,real)) x:real) y:real)) n:int)) ((#real_mul:fun(real,fun(real,real)) ((#real_zpow:fun(real,fun(int,real)) x:real) n:int)) ((#real_zpow:fun(real,fun(int,real)) y:real) n:int)))))))))
      #|REAL_ZPOW_DIV =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(real,bool),bool) (\y:real. (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(real,fun(real,bool)) ((#real_zpow:fun(real,fun(int,real)) ((#real_div:fun(real,fun(real,real)) x:real) y:real)) n:int)) ((#real_div:fun(real,fun(real,real)) ((#real_zpow:fun(real,fun(int,real)) x:real) n:int)) ((#real_zpow:fun(real,fun(int,real)) y:real) n:int)))))))))
      #|REAL_ZPOW_ADD =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(real,fun(real,bool)) x:real) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))) ((#=:fun(real,fun(real,bool)) ((#real_zpow:fun(real,fun(int,real)) x:real) ((#int_add:fun(int,fun(int,int)) m:int) n:int))) ((#real_mul:fun(real,fun(real,real)) ((#real_zpow:fun(real,fun(int,real)) x:real) m:int)) ((#real_zpow:fun(real,fun(int,real)) x:real) n:int))))))))))
      #|REAL_ZPOW_SUB =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(real,fun(real,bool)) x:real) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))) ((#=:fun(real,fun(real,bool)) ((#real_zpow:fun(real,fun(int,real)) x:real) ((#int_sub:fun(int,fun(int,int)) m:int) n:int))) ((#real_div:fun(real,fun(real,real)) ((#real_zpow:fun(real,fun(int,real)) x:real) m:int)) ((#real_zpow:fun(real,fun(int,real)) x:real) n:int))))))))))
      #|REAL_ZPOW_LE =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(int,bool),bool) (\n:int. ((#==>:fun(bool,fun(bool,bool)) ((#real_le:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) x:real)) ((#real_le:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) ((#real_zpow:fun(real,fun(int,real)) x:real) n:int)))))))
      #|REAL_ZPOW_LT =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(int,bool),bool) (\n:int. ((#==>:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) x:real)) ((#real_lt:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) ((#real_zpow:fun(real,fun(int,real)) x:real) n:int)))))))
      #|REAL_ZPOW_EQ_0 =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(real,fun(real,bool)) ((#real_zpow:fun(real,fun(int,real)) x:real) n:int)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(real,fun(real,bool)) x:real) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))) (#~:fun(bool,bool) ((#=:fun(int,fun(int,bool)) n:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))))))))))
      #|REAL_ABS_ZPOW =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(real,fun(real,bool)) (#real_abs:fun(real,real) ((#real_zpow:fun(real,fun(int,real)) x:real) n:int))) ((#real_zpow:fun(real,fun(int,real)) (#real_abs:fun(real,real) x:real)) n:int))))))
      #|REAL_SGN_ZPOW =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(real,fun(real,bool)) (#real_sgn:fun(real,real) ((#real_zpow:fun(real,fun(int,real)) x:real) n:int))) ((#real_zpow:fun(real,fun(int,real)) (#real_sgn:fun(real,real) x:real)) n:int))))))
      #|types = int/0 real/0 hreal/0 nadd/0 char/0 list/1 option/1 sum/2 recspace/1 num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = real_zpow prime num_lcm num_gcd num_coprime num_mod num_divides num_of_int int_lcm int_gcd int_coprime int_mod int_divides real_mod == rem div int_pow int_min int_max int_sgn int_abs int_mul int_sub int_add int_neg int_of_num int_gt int_ge int_lt int_le real_of_int int_of_real integer DECIMAL sqrt real_sgn real_min real_max real_div real_pow real_abs real_gt real_ge real_lt real_sub real_inv real_le real_mul real_add real_neg real_of_num dest_real mk_real treal_eq treal_inv treal_le treal_mul treal_add treal_neg treal_of_num hreal_inv hreal_le hreal_mul hreal_add hreal_of_num dest_hreal mk_hreal nadd_inv nadd_rinv nadd_mul nadd_add nadd_le nadd_of_num nadd_eq dest_nadd mk_nadd is_nadd dist ASCII _22943 _dest_char _mk_char list_of_seq PAIRWISE ALLPAIRS ZIP ITLIST2 ASSOC FILTER EL MAP2 ALL2 MEM ITLIST EX ALL NULL REPLICATE BUTLAST LAST MAP LENGTH REVERSE APPEND TL HD ISO CONS NIL _dest_list _mk_list SOME NONE _dest_option _mk_option OUTR OUTL INR INL _dest_sum _mk_sum FNIL FCONS CONSTR BOTTOM _dest_rec _mk_rec ZRECSPACE ZBOT ZCONSTR INJP INJF INJA INJN NUMRIGHT NUMLEFT NUMSUM NUMSND NUMFST NUMPAIR MEASURE WF minimal MOD DIV FACT - ODD EVEN MIN MAX > >= < <= EXP * + PRE BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 183
      #|int_arith =  |- ((#==>:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) x:int) y:int)) ((#int_le:fun(int,fun(int,bool)) ((#int_add:fun(int,fun(int,int)) x:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) y:int))
      #|int_reduce =  |- ((#=:fun(int,fun(int,bool)) ((#int_add:fun(int,fun(int,int)) ((#div:fun(int,fun(int,int)) (#int_neg:fun(int,int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#rem:fun(int,fun(int,int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))) (#int_neg:fun(int,int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))
      #|int_ring =  |- ((#=:fun(int,fun(int,bool)) ((#int_pow:fun(int,fun(num,int)) ((#int_add:fun(int,fun(int,int)) x:int) y:int)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#int_add:fun(int,fun(int,int)) ((#int_pow:fun(int,fun(num,int)) x:int) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#int_add:fun(int,fun(int,int)) ((#int_mul:fun(int,fun(int,int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#int_mul:fun(int,fun(int,int)) x:int) y:int))) ((#int_pow:fun(int,fun(num,int)) y:int) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))
      #|Warning: inventing type variables
      #|counter_tyvar = zz_counter:'?1
      #|counter_genvar = _32403:bool
      #|
    ),
  )
}

// Load-fidelity test for Library/products.ml: replays tools/ocaml_ref/Library_products_ref.ml
// (keep in sync; refresh with tools/ocaml_ref/refresh_ref.py).

///|
using @testkit {stm, sthm}

///|
test "Library/products matches Library/products.ml" {
  @products.load()
  let log = @testkit.Log::new()
  log.capture_reports()
  for
    th in [
      "simp", "theorems", "ind_defs", "class", "trivia", "canon", "meson", "firstorder",
      "metis", "thecops", "quot", "impconv", "pair", "compute", "nums", "recursion",
      "arith", "wf", "calc_num", "normalizer", "grobner", "ind_types", "lists", "realax",
      "calc_int", "realarith", "real", "calc_rat", "int", "sets", "iterate", "cart",
      "define", "Library/products",
    ] {
    log.show_theory_output(th)
  }
  log.show_theory_trace("Library/products")
  log.capture_stdout()
  // BEGIN generated theorem list
  log.attempt("NPRODUCT_SUPPORT", () => sthm(@products.thm("NPRODUCT_SUPPORT")))
  log.attempt("NPRODUCT_UNION", () => sthm(@products.thm("NPRODUCT_UNION")))
  log.attempt("NPRODUCT_IMAGE", () => sthm(@products.thm("NPRODUCT_IMAGE")))
  log.attempt("NPRODUCT_INJECTION", () => sthm(@products.thm("NPRODUCT_INJECTION")))
  log.attempt("NPRODUCT_ADD_SPLIT", () => sthm(@products.thm("NPRODUCT_ADD_SPLIT")))
  log.attempt("NPRODUCT_POS_LT", () => sthm(@products.thm("NPRODUCT_POS_LT")))
  log.attempt("NPRODUCT_POS_LT_NUMSEG", () => {
    sthm(@products.thm("NPRODUCT_POS_LT_NUMSEG"))
  })
  log.attempt("NPRODUCT_OFFSET", () => sthm(@products.thm("NPRODUCT_OFFSET")))
  log.attempt("NPRODUCT_SING", () => sthm(@products.thm("NPRODUCT_SING")))
  log.attempt("NPRODUCT_SING_NUMSEG", () => {
    sthm(@products.thm("NPRODUCT_SING_NUMSEG"))
  })
  log.attempt("NPRODUCT_CLAUSES_NUMSEG", () => {
    sthm(@products.thm("NPRODUCT_CLAUSES_NUMSEG"))
  })
  log.attempt("NPRODUCT_EQ", () => sthm(@products.thm("NPRODUCT_EQ")))
  log.attempt("NPRODUCT_EQ_NUMSEG", () => sthm(@products.thm("NPRODUCT_EQ_NUMSEG")))
  log.attempt("NPRODUCT_EQ_0", () => sthm(@products.thm("NPRODUCT_EQ_0")))
  log.attempt("NPRODUCT_EQ_0_NUMSEG", () => {
    sthm(@products.thm("NPRODUCT_EQ_0_NUMSEG"))
  })
  log.attempt("NPRODUCT_RESTRICT", () => sthm(@products.thm("NPRODUCT_RESTRICT")))
  log.attempt("NPRODUCT_RESTRICT_SET", () => {
    sthm(@products.thm("NPRODUCT_RESTRICT_SET"))
  })
  log.attempt("NPRODUCT_LE", () => sthm(@products.thm("NPRODUCT_LE")))
  log.attempt("NPRODUCT_LE_NUMSEG", () => sthm(@products.thm("NPRODUCT_LE_NUMSEG")))
  log.attempt("NPRODUCT_EQ_1", () => sthm(@products.thm("NPRODUCT_EQ_1")))
  log.attempt("NPRODUCT_EQ_1_NUMSEG", () => {
    sthm(@products.thm("NPRODUCT_EQ_1_NUMSEG"))
  })
  log.attempt("NPRODUCT_MUL_GEN", () => sthm(@products.thm("NPRODUCT_MUL_GEN")))
  log.attempt("NPRODUCT_MUL", () => sthm(@products.thm("NPRODUCT_MUL")))
  log.attempt("NPRODUCT_MUL_NUMSEG", () => sthm(@products.thm("NPRODUCT_MUL_NUMSEG")))
  log.attempt("NPRODUCT_CONST", () => sthm(@products.thm("NPRODUCT_CONST")))
  log.attempt("NPRODUCT_CONST_NUMSEG", () => {
    sthm(@products.thm("NPRODUCT_CONST_NUMSEG"))
  })
  log.attempt("NPRODUCT_CONST_NUMSEG_1", () => {
    sthm(@products.thm("NPRODUCT_CONST_NUMSEG_1"))
  })
  log.attempt("NPRODUCT_ONE", () => sthm(@products.thm("NPRODUCT_ONE")))
  log.attempt("NPRODUCT_CLOSED", () => sthm(@products.thm("NPRODUCT_CLOSED")))
  log.attempt("NPRODUCT_RELATED", () => sthm(@products.thm("NPRODUCT_RELATED")))
  log.attempt("NPRODUCT_CLOSED_NONEMPTY", () => {
    sthm(@products.thm("NPRODUCT_CLOSED_NONEMPTY"))
  })
  log.attempt("NPRODUCT_RELATED_NONEMPTY", () => {
    sthm(@products.thm("NPRODUCT_RELATED_NONEMPTY"))
  })
  log.attempt("CONG_NPRODUCT", () => sthm(@products.thm("CONG_NPRODUCT")))
  log.attempt("NPRODUCT_CLAUSES_LEFT", () => {
    sthm(@products.thm("NPRODUCT_CLAUSES_LEFT"))
  })
  log.attempt("NPRODUCT_CLAUSES_RIGHT", () => {
    sthm(@products.thm("NPRODUCT_CLAUSES_RIGHT"))
  })
  log.attempt("NPRODUCT_SUPERSET", () => sthm(@products.thm("NPRODUCT_SUPERSET")))
  log.attempt("NPRODUCT_UNIV", () => sthm(@products.thm("NPRODUCT_UNIV")))
  log.attempt("NPRODUCT_PAIR", () => sthm(@products.thm("NPRODUCT_PAIR")))
  log.attempt("NPRODUCT_REFLECT", () => sthm(@products.thm("NPRODUCT_REFLECT")))
  log.attempt("NPRODUCT_DELETE", () => sthm(@products.thm("NPRODUCT_DELETE")))
  log.attempt("NPRODUCT_FACT", () => sthm(@products.thm("NPRODUCT_FACT")))
  log.attempt("NPRODUCT_DELTA", () => sthm(@products.thm("NPRODUCT_DELTA")))
  log.attempt("EXP_NSUM", () => sthm(@products.thm("EXP_NSUM")))
  log.attempt("HAS_SIZE_CART", () => sthm(@products.thm("HAS_SIZE_CART")))
  log.attempt("CARD_CART", () => sthm(@products.thm("CARD_CART")))
  log.attempt("IPRODUCT_SUPPORT", () => sthm(@products.thm("IPRODUCT_SUPPORT")))
  log.attempt("IPRODUCT_UNION", () => sthm(@products.thm("IPRODUCT_UNION")))
  log.attempt("IPRODUCT_IMAGE", () => sthm(@products.thm("IPRODUCT_IMAGE")))
  log.attempt("IPRODUCT_INJECTION", () => sthm(@products.thm("IPRODUCT_INJECTION")))
  log.attempt("IPRODUCT_ADD_SPLIT", () => sthm(@products.thm("IPRODUCT_ADD_SPLIT")))
  log.attempt("IPRODUCT_POS_LE", () => sthm(@products.thm("IPRODUCT_POS_LE")))
  log.attempt("IPRODUCT_POS_LE_NUMSEG", () => {
    sthm(@products.thm("IPRODUCT_POS_LE_NUMSEG"))
  })
  log.attempt("IPRODUCT_POS_LT", () => sthm(@products.thm("IPRODUCT_POS_LT")))
  log.attempt("IPRODUCT_POS_LT_NUMSEG", () => {
    sthm(@products.thm("IPRODUCT_POS_LT_NUMSEG"))
  })
  log.attempt("IPRODUCT_OFFSET", () => sthm(@products.thm("IPRODUCT_OFFSET")))
  log.attempt("IPRODUCT_SING", () => sthm(@products.thm("IPRODUCT_SING")))
  log.attempt("IPRODUCT_SING_NUMSEG", () => {
    sthm(@products.thm("IPRODUCT_SING_NUMSEG"))
  })
  log.attempt("IPRODUCT_CLAUSES_NUMSEG", () => {
    sthm(@products.thm("IPRODUCT_CLAUSES_NUMSEG"))
  })
  log.attempt("IPRODUCT_EQ", () => sthm(@products.thm("IPRODUCT_EQ")))
  log.attempt("IPRODUCT_EQ_NUMSEG", () => sthm(@products.thm("IPRODUCT_EQ_NUMSEG")))
  log.attempt("IPRODUCT_EQ_0", () => sthm(@products.thm("IPRODUCT_EQ_0")))
  log.attempt("IPRODUCT_EQ_0_NUMSEG", () => {
    sthm(@products.thm("IPRODUCT_EQ_0_NUMSEG"))
  })
  log.attempt("IPRODUCT_RESTRICT", () => sthm(@products.thm("IPRODUCT_RESTRICT")))
  log.attempt("IPRODUCT_RESTRICT_SET", () => {
    sthm(@products.thm("IPRODUCT_RESTRICT_SET"))
  })
  log.attempt("IPRODUCT_LE", () => sthm(@products.thm("IPRODUCT_LE")))
  log.attempt("IPRODUCT_LE_NUMSEG", () => sthm(@products.thm("IPRODUCT_LE_NUMSEG")))
  log.attempt("IPRODUCT_EQ_1", () => sthm(@products.thm("IPRODUCT_EQ_1")))
  log.attempt("IPRODUCT_EQ_1_NUMSEG", () => {
    sthm(@products.thm("IPRODUCT_EQ_1_NUMSEG"))
  })
  log.attempt("IPRODUCT_MUL_GEN", () => sthm(@products.thm("IPRODUCT_MUL_GEN")))
  log.attempt("IPRODUCT_MUL", () => sthm(@products.thm("IPRODUCT_MUL")))
  log.attempt("IPRODUCT_MUL_NUMSEG", () => sthm(@products.thm("IPRODUCT_MUL_NUMSEG")))
  log.attempt("IPRODUCT_CONST", () => sthm(@products.thm("IPRODUCT_CONST")))
  log.attempt("IPRODUCT_CONST_NUMSEG", () => {
    sthm(@products.thm("IPRODUCT_CONST_NUMSEG"))
  })
  log.attempt("IPRODUCT_CONST_NUMSEG_1", () => {
    sthm(@products.thm("IPRODUCT_CONST_NUMSEG_1"))
  })
  log.attempt("IPRODUCT_NEG", () => sthm(@products.thm("IPRODUCT_NEG")))
  log.attempt("IPRODUCT_NEG_NUMSEG", () => sthm(@products.thm("IPRODUCT_NEG_NUMSEG")))
  log.attempt("IPRODUCT_NEG_NUMSEG_1", () => {
    sthm(@products.thm("IPRODUCT_NEG_NUMSEG_1"))
  })
  log.attempt("IPRODUCT_ONE", () => sthm(@products.thm("IPRODUCT_ONE")))
  log.attempt("IPRODUCT_LE_1", () => sthm(@products.thm("IPRODUCT_LE_1")))
  log.attempt("IPRODUCT_ABS", () => sthm(@products.thm("IPRODUCT_ABS")))
  log.attempt("IPRODUCT_CLOSED", () => sthm(@products.thm("IPRODUCT_CLOSED")))
  log.attempt("IPRODUCT_RELATED", () => sthm(@products.thm("IPRODUCT_RELATED")))
  log.attempt("IPRODUCT_CLOSED_NONEMPTY", () => {
    sthm(@products.thm("IPRODUCT_CLOSED_NONEMPTY"))
  })
  log.attempt("IPRODUCT_RELATED_NONEMPTY", () => {
    sthm(@products.thm("IPRODUCT_RELATED_NONEMPTY"))
  })
  log.attempt("IPRODUCT_CLAUSES_LEFT", () => {
    sthm(@products.thm("IPRODUCT_CLAUSES_LEFT"))
  })
  log.attempt("IPRODUCT_CLAUSES_RIGHT", () => {
    sthm(@products.thm("IPRODUCT_CLAUSES_RIGHT"))
  })
  log.attempt("INT_OF_NUM_NPRODUCT", () => sthm(@products.thm("INT_OF_NUM_NPRODUCT")))
  log.attempt("IPRODUCT_SUPERSET", () => sthm(@products.thm("IPRODUCT_SUPERSET")))
  log.attempt("IPRODUCT_UNIV", () => sthm(@products.thm("IPRODUCT_UNIV")))
  log.attempt("IPRODUCT_PAIR", () => sthm(@products.thm("IPRODUCT_PAIR")))
  log.attempt("IPRODUCT_REFLECT", () => sthm(@products.thm("IPRODUCT_REFLECT")))
  log.attempt("IPRODUCT_DELETE", () => sthm(@products.thm("IPRODUCT_DELETE")))
  log.attempt("IPRODUCT_DELTA", () => sthm(@products.thm("IPRODUCT_DELTA")))
  log.attempt("INT_POW_NSUM", () => sthm(@products.thm("INT_POW_NSUM")))
  log.attempt("PRODUCT_SUPPORT", () => sthm(@products.thm("PRODUCT_SUPPORT")))
  log.attempt("PRODUCT_UNION", () => sthm(@products.thm("PRODUCT_UNION")))
  log.attempt("PRODUCT_IMAGE", () => sthm(@products.thm("PRODUCT_IMAGE")))
  log.attempt("PRODUCT_INJECTION", () => sthm(@products.thm("PRODUCT_INJECTION")))
  log.attempt("PRODUCT_ADD_SPLIT", () => sthm(@products.thm("PRODUCT_ADD_SPLIT")))
  log.attempt("PRODUCT_POS_LE", () => sthm(@products.thm("PRODUCT_POS_LE")))
  log.attempt("PRODUCT_POS_LE_NUMSEG", () => {
    sthm(@products.thm("PRODUCT_POS_LE_NUMSEG"))
  })
  log.attempt("PRODUCT_POS_LT", () => sthm(@products.thm("PRODUCT_POS_LT")))
  log.attempt("PRODUCT_POS_LT_NUMSEG", () => {
    sthm(@products.thm("PRODUCT_POS_LT_NUMSEG"))
  })
  log.attempt("PRODUCT_OFFSET", () => sthm(@products.thm("PRODUCT_OFFSET")))
  log.attempt("PRODUCT_SING", () => sthm(@products.thm("PRODUCT_SING")))
  log.attempt("PRODUCT_SING_NUMSEG", () => sthm(@products.thm("PRODUCT_SING_NUMSEG")))
  log.attempt("PRODUCT_CLAUSES_NUMSEG", () => {
    sthm(@products.thm("PRODUCT_CLAUSES_NUMSEG"))
  })
  log.attempt("PRODUCT_EQ", () => sthm(@products.thm("PRODUCT_EQ")))
  log.attempt("PRODUCT_EQ_NUMSEG", () => sthm(@products.thm("PRODUCT_EQ_NUMSEG")))
  log.attempt("PRODUCT_EQ_0", () => sthm(@products.thm("PRODUCT_EQ_0")))
  log.attempt("PRODUCT_EQ_0_NUMSEG", () => sthm(@products.thm("PRODUCT_EQ_0_NUMSEG")))
  log.attempt("PRODUCT_RESTRICT", () => sthm(@products.thm("PRODUCT_RESTRICT")))
  log.attempt("PRODUCT_RESTRICT_SET", () => {
    sthm(@products.thm("PRODUCT_RESTRICT_SET"))
  })
  log.attempt("PRODUCT_LE", () => sthm(@products.thm("PRODUCT_LE")))
  log.attempt("PRODUCT_LE_NUMSEG", () => sthm(@products.thm("PRODUCT_LE_NUMSEG")))
  log.attempt("PRODUCT_EQ_1", () => sthm(@products.thm("PRODUCT_EQ_1")))
  log.attempt("PRODUCT_EQ_1_NUMSEG", () => sthm(@products.thm("PRODUCT_EQ_1_NUMSEG")))
  log.attempt("PRODUCT_MUL_GEN", () => sthm(@products.thm("PRODUCT_MUL_GEN")))
  log.attempt("PRODUCT_MUL", () => sthm(@products.thm("PRODUCT_MUL")))
  log.attempt("PRODUCT_MUL_NUMSEG", () => sthm(@products.thm("PRODUCT_MUL_NUMSEG")))
  log.attempt("PRODUCT_CONST", () => sthm(@products.thm("PRODUCT_CONST")))
  log.attempt("PRODUCT_CONST_NUMSEG", () => {
    sthm(@products.thm("PRODUCT_CONST_NUMSEG"))
  })
  log.attempt("PRODUCT_CONST_NUMSEG_1", () => {
    sthm(@products.thm("PRODUCT_CONST_NUMSEG_1"))
  })
  log.attempt("PRODUCT_NEG", () => sthm(@products.thm("PRODUCT_NEG")))
  log.attempt("PRODUCT_NEG_NUMSEG", () => sthm(@products.thm("PRODUCT_NEG_NUMSEG")))
  log.attempt("PRODUCT_NEG_NUMSEG_1", () => {
    sthm(@products.thm("PRODUCT_NEG_NUMSEG_1"))
  })
  log.attempt("PRODUCT_INV", () => sthm(@products.thm("PRODUCT_INV")))
  log.attempt("PRODUCT_DIV", () => sthm(@products.thm("PRODUCT_DIV")))
  log.attempt("PRODUCT_DIV_NUMSEG", () => sthm(@products.thm("PRODUCT_DIV_NUMSEG")))
  log.attempt("PRODUCT_ONE", () => sthm(@products.thm("PRODUCT_ONE")))
  log.attempt("PRODUCT_LE_1", () => sthm(@products.thm("PRODUCT_LE_1")))
  log.attempt("PRODUCT_ABS", () => sthm(@products.thm("PRODUCT_ABS")))
  log.attempt("PRODUCT_CLOSED", () => sthm(@products.thm("PRODUCT_CLOSED")))
  log.attempt("PRODUCT_RELATED", () => sthm(@products.thm("PRODUCT_RELATED")))
  log.attempt("PRODUCT_CLOSED_NONEMPTY", () => {
    sthm(@products.thm("PRODUCT_CLOSED_NONEMPTY"))
  })
  log.attempt("PRODUCT_RELATED_NONEMPTY", () => {
    sthm(@products.thm("PRODUCT_RELATED_NONEMPTY"))
  })
  log.attempt("PRODUCT_CLAUSES_LEFT", () => {
    sthm(@products.thm("PRODUCT_CLAUSES_LEFT"))
  })
  log.attempt("PRODUCT_CLAUSES_RIGHT", () => {
    sthm(@products.thm("PRODUCT_CLAUSES_RIGHT"))
  })
  log.attempt("REAL_OF_NUM_NPRODUCT", () => {
    sthm(@products.thm("REAL_OF_NUM_NPRODUCT"))
  })
  log.attempt("PRODUCT_SUPERSET", () => sthm(@products.thm("PRODUCT_SUPERSET")))
  log.attempt("PRODUCT_UNIV", () => sthm(@products.thm("PRODUCT_UNIV")))
  log.attempt("PRODUCT_PAIR", () => sthm(@products.thm("PRODUCT_PAIR")))
  log.attempt("PRODUCT_REFLECT", () => sthm(@products.thm("PRODUCT_REFLECT")))
  log.attempt("PRODUCT_DELETE", () => sthm(@products.thm("PRODUCT_DELETE")))
  log.attempt("PRODUCT_DELTA", () => sthm(@products.thm("PRODUCT_DELTA")))
  log.attempt("REAL_POW_NSUM", () => sthm(@products.thm("REAL_POW_NSUM")))
  log.attempt("POLYNOMIAL_FUNCTION_PRODUCT", () => {
    sthm(@products.thm("POLYNOMIAL_FUNCTION_PRODUCT"))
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
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..4..13..29..64..122..204..solved at 247
      #|Warning: inventing type variables
      #|0..0..1..solved at 5
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..2..solved at 7
      #|0..0..2..solved at 8
      #|0..0..2..solved at 7
      #|0..0..solved at 2
      #|0..0..3..solved at 9
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..3..solved at 6
      #|0..0..2..4..7..solved at 17
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..2..4..solved at 8
      #|0..0..1..2..7..14..21..solved at 28
      #|0..0..3..6..solved at 10
      #|0..0..2..4..8..26..55..85..141..solved at 150
      #|1 basis elements and 0 critical pairs
      #|3 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..4..7..19..solved at 33
      #|0..0..1..2..3..10..solved at 17
      #|0..0..2..4..7..19..solved at 33
      #|0..0..1..2..3..10..solved at 16
      #|0..0..3..6..17..36..64..solved at 95
      #|0..0..2..4..13..27..47..solved at 60
      #|0..0..solved at 3
      #|0..0..solved at 2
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
      #|0..0..1..4..13..29..64..122..204..solved at 247
      #|Warning: inventing type variables
      #|0..0..1..solved at 5
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..2..solved at 7
      #|0..0..2..solved at 8
      #|0..0..2..solved at 7
      #|0..0..solved at 2
      #|0..0..3..solved at 9
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..3..solved at 6
      #|0..0..3..solved at 6
      #|0..0..2..4..6..14..26..40..57..77..98..142..190..245..338..solved at 450
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..2..4..solved at 8
      #|0..0..1..2..7..14..21..solved at 28
      #|0..0..3..6..solved at 10
      #|0..0..2..4..8..26..55..85..141..solved at 150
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
      #|0..0..1..4..13..29..64..122..204..solved at 247
      #|Warning: inventing type variables
      #|0..0..1..solved at 5
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..2..solved at 7
      #|0..0..2..solved at 8
      #|0..0..2..solved at 7
      #|0..0..solved at 2
      #|0..0..3..solved at 9
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..3..solved at 6
      #|0..0..3..solved at 6
      #|0..0..2..4..6..14..26..40..57..77..98..142..190..245..338..solved at 450
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..2..4..solved at 8
      #|0..0..1..2..7..14..21..solved at 28
      #|0..0..3..6..solved at 10
      #|0..0..2..4..8..26..55..85..141..solved at 150
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Library/products quotations (197):
      #|  \226\136\128 f : (_) -> Num, \226\136\128 s : (_) -> Bool, nproduct(support(op_star, f, s), f) == nproduct(s, f)
      #|  \226\136\128 f : (_) -> Num, \226\136\128 s : (_) -> Bool, \226\136\128 t : (_) -> Bool, FINITE(s) && FINITE(t) && DISJOINT(s, t) \226\134\146 nproduct(UNION(s, t), f) == nproduct(s, f) * nproduct(t, f)
      #|  \226\136\128 f : (_) -> _, \226\136\128 g : (_) -> Num, \226\136\128 s : (_) -> Bool, (\226\136\128 x : _, \226\136\128 y : _, IN(x, s) && IN(y, s) && f(x) == f(y) \226\134\146 x == y) \226\134\146 nproduct(IMAGE(f, s), g) == nproduct(s, o(g, f))
      #|  \226\136\128 f : (_) -> Num, \226\136\128 p : (_) -> _, \226\136\128 s : (_) -> Bool, FINITE(s) && (\226\136\128 x : _, IN(x, s) \226\134\146 IN(p(x), s)) && (\226\136\128 x : _, \226\136\128 y : _, IN(x, s) && IN(y, s) && p(x) == p(y) \226\134\146 x == y) \226\134\146 nproduct(s, o(f, p)) == nproduct(s, f)
      #|  (x : Num) < x + 1
      #|  \226\136\128 f : (Num) -> Num, \226\136\128 m : Num, \226\136\128 n : Num, \226\136\128 p : Num, m <= n + 1 \226\134\146 nproduct(op_dot_dot(m, n + p), f) == nproduct(op_dot_dot(m, n), f) * nproduct(op_dot_dot(n + 1, n + p), f)
      #|  \226\136\128 f : (_) -> Num, \226\136\128 s : (_) -> Bool, FINITE(s) && (\226\136\128 x : _, IN(x, s) \226\134\146 0 < f(x)) \226\134\146 0 < nproduct(s, f)
      #|  \226\136\128 f : (Num) -> Num, \226\136\128 m : Num, \226\136\128 n : Num, (\226\136\128 x : Num, m <= x && x <= n \226\134\146 0 < f(x)) \226\134\146 0 < nproduct(op_dot_dot(m, n), f)
      #|  \226\136\128 f : (Num) -> Num, \226\136\128 m : Num, \226\136\128 p : Num, nproduct(op_dot_dot(m + p, (n : Num) + p), f) == nproduct(op_dot_dot(m, n), (i : Num) => f(i + p))
      #|  \226\136\128 f : (_) -> Num, \226\136\128 x : _, nproduct({x}, f) == f(x)
      #|  \226\136\128 f : (Num) -> Num, \226\136\128 n : Num, nproduct(op_dot_dot(n, n), f) == f(n)
      #|  !(SUC((n : Num)) <= n)
      #|  (\226\136\128 m : Num, nproduct(op_dot_dot(m, 0), (f : (Num) -> Num)) == (if m == 0 { f(0) } else { 1 })) && (\226\136\128 m : Num, \226\136\128 n : Num, nproduct(op_dot_dot(m, SUC(n)), f) == (if m <= SUC(n) { nproduct(op_dot_dot(m, n), f) * f(SUC(n)) } else { nproduct(op_dot_dot(m, n), f) }))
      #|  \226\136\128 f : (_) -> Num, \226\136\128 g : (_) -> Num, \226\136\128 s : (_) -> Bool, (\226\136\128 x : _, IN(x, s) \226\134\146 f(x) == g(x)) \226\134\146 nproduct(s, f) == nproduct(s, g)
      #|  \226\136\128 f : (Num) -> Num, \226\136\128 g : (Num) -> Num, \226\136\128 m : Num, \226\136\128 n : Num, (\226\136\128 i : Num, m <= i && i <= n \226\134\146 f(i) == g(i)) \226\134\146 nproduct(op_dot_dot(m, n), f) == nproduct(op_dot_dot(m, n), g)
      #|  \226\136\128 f : (_) -> Num, \226\136\128 s : (_) -> Bool, FINITE(s) \226\134\146 (nproduct(s, f) == 0) == (\226\136\131 x : _, IN(x, s) && f(x) == 0)
      #|  \226\136\128 f : (Num) -> Num, \226\136\128 m : Num, \226\136\128 n : Num, (nproduct(op_dot_dot(m, n), f) == 0) == (\226\136\131 x : Num, m <= x && x <= n && f(x) == 0)
      #|  \226\136\128 f : (_) -> Num, \226\136\128 s : (_) -> Bool, FINITE(s) \226\134\146 nproduct(s, (i : _) => if IN(i, s) { f(i) } else { 1 }) == nproduct(s, f)
      #|  \226\136\128 P : (A) -> Bool, \226\136\128 s : (A) -> Bool, \226\136\128 f : (A) -> Num, nproduct({(i : A) | IN(i, s) && P(i)}, f) == nproduct(s, (i : A) => if P(i) { f(i) } else { 1 })
      #|  \226\136\128 f : (_) -> Num, \226\136\128 s : (_) -> Bool, FINITE(s) && (\226\136\128 x : _, IN(x, s) \226\134\146 f(x) <= (g : (_) -> Num)(x)) \226\134\146 nproduct(s, f) <= nproduct(s, g)
      #|  \226\136\128 f : (Num) -> Num, \226\136\128 m : Num, \226\136\128 n : Num, (\226\136\128 i : Num, m <= i && i <= n \226\134\146 f(i) <= (g : (Num) -> Num)(i)) \226\134\146 nproduct(op_dot_dot(m, n), f) <= nproduct(op_dot_dot(m, n), g)
      #|  \226\136\128 f : (A) -> Num, \226\136\128 s : (A) -> Bool, (\226\136\128 x : A, IN(x, s) \226\134\146 f(x) == 1) \226\134\146 nproduct(s, f) == 1
      #|  \226\136\128 f : (Num) -> Num, \226\136\128 m : Num, \226\136\128 n : Num, (\226\136\128 i : Num, m <= i && i <= n \226\134\146 f(i) == 1) \226\134\146 nproduct(op_dot_dot(m, n), f) == 1
      #|  \226\136\128 f : (_) -> Num, \226\136\128 g : (_) -> Num, \226\136\128 s : (_) -> Bool, FINITE({(x : _) | IN(x, s) && !(f(x) == 1)}) && FINITE({(x : _) | IN(x, s) && !(g(x) == 1)}) \226\134\146 nproduct(s, (x : _) => f(x) * g(x)) == nproduct(s, f) * nproduct(s, g)
      #|  \226\136\128 f : (_) -> Num, \226\136\128 g : (_) -> Num, \226\136\128 s : (_) -> Bool, FINITE(s) \226\134\146 nproduct(s, (x : _) => f(x) * g(x)) == nproduct(s, f) * nproduct(s, g)
      #|  \226\136\128 f : (Num) -> Num, \226\136\128 g : (Num) -> Num, \226\136\128 m : Num, \226\136\128 n : Num, nproduct(op_dot_dot(m, n), (x : Num) => f(x) * g(x)) == nproduct(op_dot_dot(m, n), f) * nproduct(op_dot_dot(m, n), g)
      #|  \226\136\128 c : Num, \226\136\128 s : (_) -> Bool, FINITE(s) \226\134\146 nproduct(s, (x : _) => c) == EXP(c, CARD(s))
      #|  \226\136\128 c : Num, \226\136\128 m : Num, \226\136\128 n : Num, nproduct(op_dot_dot(m, n), (x : Num) => c) == EXP(c, n + 1 - m)
      #|  \226\136\128 c : Num, \226\136\128 n : Num, nproduct(op_dot_dot(1, n), (x : Num) => c) == EXP(c, n)
      #|  \226\136\128 s : (_) -> Bool, nproduct(s, (n : _) => 1) == 1
      #|  (P : (Num) -> Bool)
      #|  \226\136\128 P : (Num) -> Bool, \226\136\128 f : (A) -> Num, \226\136\128 s : (A) -> Bool, P(1) && (\226\136\128 x : Num, \226\136\128 y : Num, P(x) && P(y) \226\134\146 P(x * y)) && (\226\136\128 a : A, IN(a, s) \226\134\146 P(f(a))) \226\134\146 P(nproduct(s, f))
      #|  (R : (Num, Num) -> Bool)
      #|  \226\136\128 R : (Num, Num) -> Bool, \226\136\128 f : (A) -> Num, \226\136\128 g : (A) -> Num, \226\136\128 s : (A) -> Bool, R(1, 1) && (\226\136\128 m : Num, \226\136\128 n : Num, \226\136\128 m' : Num, \226\136\128 n' : Num, R(m, n) && R(m', n') \226\134\146 R(m * m', n * n')) && FINITE(s) && (\226\136\128 i : A, IN(i, s) \226\134\146 R(f(i), g(i))) \226\134\146 R(nproduct(s, f), nproduct(s, g))
      #|  (P : (Num) -> Bool)
      #|  \226\136\128 P : (Num) -> Bool, \226\136\128 f : (A) -> Num, \226\136\128 s : (A) -> Bool, FINITE(s) && !(s == {}) && (\226\136\128 x : Num, \226\136\128 y : Num, P(x) && P(y) \226\134\146 P(x * y)) && (\226\136\128 a : A, IN(a, s) \226\134\146 P(f(a))) \226\134\146 P(nproduct(s, f))
      #|  (R : (Num, Num) -> Bool)
      #|  \226\136\128 R : (Num, Num) -> Bool, \226\136\128 f : (A) -> Num, \226\136\128 g : (A) -> Num, \226\136\128 s : (A) -> Bool, (\226\136\128 m : Num, \226\136\128 n : Num, \226\136\128 m' : Num, \226\136\128 n' : Num, R(m, n) && R(m', n') \226\134\146 R(m * m', n * n')) && FINITE(s) && !(s == {}) && (\226\136\128 i : A, IN(i, s) \226\134\146 R(f(i), g(i))) \226\134\146 R(nproduct(s, f), nproduct(s, g))
      #|  (s : (A) -> Bool)
      #|  (g : (A) -> Num)
      #|  (f : (A) -> Num)
      #|  (x : Num) => (y : Num) => op_eq_eq(x, y, mod((n : Num)))
      #|  \226\136\128 n : Num, \226\136\128 f : (A) -> Num, \226\136\128 g : (A) -> Num, \226\136\128 s : (A) -> Bool, FINITE(s) && (\226\136\128 x : A, IN(x, s) \226\134\146 op_eq_eq(f(x), g(x), mod(n))) \226\134\146 op_eq_eq(nproduct(s, f), nproduct(s, g), mod(n))
      #|  \226\136\128 f : (Num) -> Num, \226\136\128 m : Num, \226\136\128 n : Num, m <= n \226\134\146 nproduct(op_dot_dot(m, n), f) == f(m) * nproduct(op_dot_dot(m + 1, n), f)
      #|  \226\136\128 f : (Num) -> Num, \226\136\128 m : Num, \226\136\128 n : Num, 0 < n && m <= n \226\134\146 nproduct(op_dot_dot(m, n), f) == nproduct(op_dot_dot(m, n - 1), f) * f(n)
      #|  \226\136\128 f : (A) -> Num, \226\136\128 u : (A) -> Bool, \226\136\128 v : (A) -> Bool, SUBSET(u, v) && (\226\136\128 x : A, IN(x, v) && !IN(x, u) \226\134\146 f(x) == 1) \226\134\146 nproduct(v, f) == nproduct(u, f)
      #|  \226\136\128 f : (A) -> Num, \226\136\128 s : (A) -> Bool, SUBSET(support(op_star, f, UNIV), s) \226\134\146 nproduct(s, f) == nproduct(UNIV, f)
      #|  \226\136\128 f : (Num) -> Num, \226\136\128 m : Num, \226\136\128 n : Num, nproduct(op_dot_dot(2 * m, 2 * n + 1), f) == nproduct(op_dot_dot(m, n), (i : Num) => f(2 * i) * f(2 * i + 1))
      #|  \226\136\128 x : (Num) -> Num, \226\136\128 m : Num, \226\136\128 n : Num, nproduct(op_dot_dot(m, n), x) == (if n < m { 1 } else { nproduct(op_dot_dot(0, n - m), (i : Num) => x(n - i)) })
      #|  \226\136\128 f : (_) -> Num, \226\136\128 s : (_) -> Bool, \226\136\128 a : _, FINITE(s) && IN(a, s) \226\134\146 f(a) * nproduct(DELETE(s, a), f) == nproduct(s, f)
      #|  1 <= SUC((n : Num))
      #|  \226\136\128 n : Num, nproduct(op_dot_dot(1, n), (m : Num) => m) == FACT(n)
      #|  \226\136\128 s : (_) -> Bool, \226\136\128 a : _, nproduct(s, (x : _) => if x == a { (b : Num) } else { 1 }) == (if IN(a, s) { b } else { 1 })
      #|  \226\136\128 m : Num, \226\136\128 n : (A) -> Num, \226\136\128 s : (A) -> Bool, FINITE(s) \226\134\146 EXP(m, nsum(s, n)) == nproduct(s, (i : A) => EXP(m, n(i)))
      #|  1 <= SUC((n : Num))
      #|  (n : Num) < (i : Num)
      #|  (i : Num)
      #|  (i : Num)
      #|  1 <= SUC((n : Num))
      #|  SUC((n : Num))
      #|  (w : Cart[A, N])
      #|  (b : A)
      #|  (v : Cart[A, N])
      #|  (a : A)
      #|  (n : Num) < (i : Num) && !(i == SUC(n)) \226\134\146 SUC(n) < i
      #|  1 <= SUC((n : Num))
      #|  (i : Num) <= (n : Num) \226\134\146 !(i == SUC(n))
      #|  (lambda : ((Num) -> A) -> Cart[A, N])((i : Num) => if i == SUC((n : Num)) { (select : ((A) -> Bool) -> A)((x : A) => false) } else { (op_dollar : (Cart[A, N], Num) -> A)((v : Cart[A, N]), i) })
      #|  op_dollar((v : Cart[A, N]), SUC((n : Num)))
      #|  (v : Cart[A, N])
      #|  (IMAGE : (((A, Cart[A, N])) -> Cart[A, N], ((A, Cart[A, N])) -> Bool, Cart[A, N]) -> Bool)(fn { ((x : A), (v : Cart[A, N])) => (lambda : ((Num) -> A) -> Cart[A, N])((i : Num) => if i == SUC((n : Num)) { x } else { (op_dollar : (Cart[A, N], Num) -> A)(v, i) }) }, {((x : A), (v : Cart[A, N])) | (IN : (A, (A) -> Bool) -> Bool)(x, {(x : A) | (P : (Num, A) -> Bool)(SUC(n), x)}) && (IN : (Cart[A, N], (Cart[A, N]) -> Bool) -> Bool)(v, {(v : Cart[A, N]) | (\226\136\128 i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && i <= n \226\134\146 P(i, (op_dollar : (Cart[A, N], Num) -> A)(v, i))) && (\226\136\128 i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && n < i \226\134\146 (op_dollar : (Cart[A, N], Num) -> A)(v, i) == (select : ((A) -> Bool) -> A)((x : A) => false))})})
      #|  \226\136\128 t : (_) -> Bool, t == (s : (_) -> Bool) && HAS_SIZE(t, (n : Num)) \226\134\146 HAS_SIZE(s, n)
      #|  {(v : Cart[A, N]) | \226\136\128 i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) \226\134\146 (op_dollar : (Cart[A, N], Num) -> A)(v, i) == (select : ((A) -> Bool) -> A)((x : A) => false)} == {(lambda : ((Num) -> A) -> Cart[A, N])((i : Num) => (select : ((A) -> Bool) -> A)((x : A) => false))}
      #|  (1 <= (i : Num) && i <= (n : Num) && 0 < i) == (1 <= i && i <= n)
      #|  (1 <= (i : Num) && i <= (n : Num) && i <= 0) == false
      #|  (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))
      #|  \226\136\128 n : Num, n <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) \226\134\146 (HAS_SIZE : ((Cart[A, N]) -> Bool, Num) -> Bool)({(v : Cart[A, N]) | (\226\136\128 i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && i <= n \226\134\146 (P : (Num, A) -> Bool)(i, (op_dollar : (Cart[A, N], Num) -> A)(v, i))) && (\226\136\128 i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && n < i \226\134\146 (op_dollar : (Cart[A, N], Num) -> A)(v, i) == (select : ((A) -> Bool) -> A)((x : A) => false))}, (nproduct : ((Num) -> Bool, (Num) -> Num) -> Num)(op_dot_dot(1, n), (m : (Num) -> Num)))
      #|  \226\136\128 P : (Num, A) -> Bool, \226\136\128 m : (Num) -> Num, (\226\136\128 i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) \226\134\146 (HAS_SIZE : ((A) -> Bool, Num) -> Bool)({(x : A) | P(i, x)}, m(i))) \226\134\146 (HAS_SIZE : ((Cart[A, N]) -> Bool, Num) -> Bool)({(v : Cart[A, N]) | \226\136\128 i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) \226\134\146 P(i, (op_dollar : (Cart[A, N], Num) -> A)(v, i))}, (nproduct : ((Num) -> Bool, (Num) -> Num) -> Num)(op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))), m))
      #|  HAS_SIZE((s : (_) -> Bool), (n : Num)) \226\134\146 CARD(s) == n
      #|  \226\136\128 P : (Num, A) -> Bool, (\226\136\128 i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) \226\134\146 (FINITE : ((A) -> Bool) -> Bool)({(x : A) | P(i, x)})) \226\134\146 (CARD : ((Cart[A, N]) -> Bool) -> Num)({(v : Cart[A, N]) | \226\136\128 i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) \226\134\146 P(i, (op_dollar : (Cart[A, N], Num) -> A)(v, i))}) == (nproduct : ((Num) -> Bool, (Num) -> Num) -> Num)(op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))), (i : Num) => (CARD : ((A) -> Bool) -> Num)({(x : A) | P(i, x)}))
      #|  (\226\136\128 f : (_) -> Num, \226\136\128 g : (_) -> Num, \226\136\128 s : (_) -> Bool, (\226\136\128 x : _, IN(x, s) \226\134\146 f(x) == g(x)) \226\134\146 nproduct(s, (i : _) => f(i)) == nproduct(s, g)) && (\226\136\128 f : (Num) -> Num, \226\136\128 g : (Num) -> Num, \226\136\128 a : Num, \226\136\128 b : Num, (\226\136\128 i : Num, a <= i && i <= b \226\134\146 f(i) == g(i)) \226\134\146 nproduct(op_dot_dot(a, b), (i : Num) => f(i)) == nproduct(op_dot_dot(a, b), g)) && (\226\136\128 f : (_) -> Num, \226\136\128 g : (_) -> Num, \226\136\128 p : (_) -> Bool, (\226\136\128 x : _, p(x) \226\134\146 f(x) == g(x)) \226\134\146 nproduct({(y : _) | p(y)}, (i : _) => f(i)) == nproduct({(y : _) | p(y)}, g))
      #|  \226\136\128 f : (_) -> Int, \226\136\128 s : (_) -> Bool, iproduct(support(op_star, f, s), f) == iproduct(s, f)
      #|  \226\136\128 f : (_) -> Int, \226\136\128 s : (_) -> Bool, \226\136\128 t : (_) -> Bool, FINITE(s) && FINITE(t) && DISJOINT(s, t) \226\134\146 iproduct(UNION(s, t), f) == iproduct(s, f) * iproduct(t, f)
      #|  \226\136\128 f : (_) -> _, \226\136\128 g : (_) -> Int, \226\136\128 s : (_) -> Bool, (\226\136\128 x : _, \226\136\128 y : _, IN(x, s) && IN(y, s) && f(x) == f(y) \226\134\146 x == y) \226\134\146 iproduct(IMAGE(f, s), g) == iproduct(s, o(g, f))
      #|  \226\136\128 f : (_) -> Int, \226\136\128 p : (_) -> _, \226\136\128 s : (_) -> Bool, FINITE(s) && (\226\136\128 x : _, IN(x, s) \226\134\146 IN(p(x), s)) && (\226\136\128 x : _, \226\136\128 y : _, IN(x, s) && IN(y, s) && p(x) == p(y) \226\134\146 x == y) \226\134\146 iproduct(s, o(f, p)) == iproduct(s, f)
      #|  (x : Num) < x + 1
      #|  \226\136\128 f : (Num) -> Int, \226\136\128 m : Num, \226\136\128 n : Num, \226\136\128 p : Num, m <= n + 1 \226\134\146 iproduct(op_dot_dot(m, n + p), f) == iproduct(op_dot_dot(m, n), f) * iproduct(op_dot_dot(n + 1, n + p), f)
      #|  \226\136\128 f : (_) -> Int, \226\136\128 s : (_) -> Bool, FINITE(s) && (\226\136\128 x : _, IN(x, s) \226\134\146 int_of_num(0) <= f(x)) \226\134\146 int_of_num(0) <= iproduct(s, f)
      #|  \226\136\128 f : (Num) -> Int, \226\136\128 m : Num, \226\136\128 n : Num, (\226\136\128 x : Num, m <= x && x <= n \226\134\146 int_of_num(0) <= f(x)) \226\134\146 int_of_num(0) <= iproduct(op_dot_dot(m, n), f)
      #|  \226\136\128 f : (_) -> Int, \226\136\128 s : (_) -> Bool, FINITE(s) && (\226\136\128 x : _, IN(x, s) \226\134\146 int_of_num(0) < f(x)) \226\134\146 int_of_num(0) < iproduct(s, f)
      #|  \226\136\128 f : (Num) -> Int, \226\136\128 m : Num, \226\136\128 n : Num, (\226\136\128 x : Num, m <= x && x <= n \226\134\146 int_of_num(0) < f(x)) \226\134\146 int_of_num(0) < iproduct(op_dot_dot(m, n), f)
      #|  \226\136\128 f : (Num) -> Int, \226\136\128 m : Num, \226\136\128 p : Num, iproduct(op_dot_dot(m + p, (n : Num) + p), f) == iproduct(op_dot_dot(m, n), (i : Num) => f(i + p))
      #|  \226\136\128 f : (_) -> Int, \226\136\128 x : _, iproduct({x}, f) == f(x)
      #|  \226\136\128 f : (Num) -> Int, \226\136\128 n : Num, iproduct(op_dot_dot(n, n), f) == f(n)
      #|  !(SUC((n : Num)) <= n)
      #|  (\226\136\128 m : Num, iproduct(op_dot_dot(m, 0), (f : (Num) -> Int)) == (if m == 0 { f(0) } else { int_of_num(1) })) && (\226\136\128 m : Num, \226\136\128 n : Num, iproduct(op_dot_dot(m, SUC(n)), f) == (if m <= SUC(n) { iproduct(op_dot_dot(m, n), f) * f(SUC(n)) } else { iproduct(op_dot_dot(m, n), f) }))
      #|  \226\136\128 f : (_) -> Int, \226\136\128 g : (_) -> Int, \226\136\128 s : (_) -> Bool, (\226\136\128 x : _, IN(x, s) \226\134\146 f(x) == g(x)) \226\134\146 iproduct(s, f) == iproduct(s, g)
      #|  \226\136\128 f : (Num) -> Int, \226\136\128 g : (Num) -> Int, \226\136\128 m : Num, \226\136\128 n : Num, (\226\136\128 i : Num, m <= i && i <= n \226\134\146 f(i) == g(i)) \226\134\146 iproduct(op_dot_dot(m, n), f) == iproduct(op_dot_dot(m, n), g)
      #|  \226\136\128 f : (_) -> Int, \226\136\128 s : (_) -> Bool, FINITE(s) \226\134\146 (iproduct(s, f) == int_of_num(0)) == (\226\136\131 x : _, IN(x, s) && f(x) == int_of_num(0))
      #|  \226\136\128 f : (Num) -> Int, \226\136\128 m : Num, \226\136\128 n : Num, (iproduct(op_dot_dot(m, n), f) == int_of_num(0)) == (\226\136\131 x : Num, m <= x && x <= n && f(x) == int_of_num(0))
      #|  \226\136\128 f : (_) -> Int, \226\136\128 s : (_) -> Bool, FINITE(s) \226\134\146 iproduct(s, (i : _) => if IN(i, s) { f(i) } else { int_of_num(1) }) == iproduct(s, f)
      #|  \226\136\128 P : (A) -> Bool, \226\136\128 s : (A) -> Bool, \226\136\128 f : (A) -> Int, iproduct({(i : A) | IN(i, s) && P(i)}, f) == iproduct(s, (i : A) => if P(i) { f(i) } else { int_of_num(1) })
      #|  \226\136\128 f : (_) -> Int, \226\136\128 s : (_) -> Bool, FINITE(s) && (\226\136\128 x : _, IN(x, s) \226\134\146 int_of_num(0) <= f(x) && f(x) <= (g : (_) -> Int)(x)) \226\134\146 iproduct(s, f) <= iproduct(s, g)
      #|  \226\136\128 f : (Num) -> Int, \226\136\128 m : Num, \226\136\128 n : Num, (\226\136\128 i : Num, m <= i && i <= n \226\134\146 int_of_num(0) <= f(i) && f(i) <= (g : (Num) -> Int)(i)) \226\134\146 iproduct(op_dot_dot(m, n), f) <= iproduct(op_dot_dot(m, n), g)
      #|  \226\136\128 f : (A) -> Int, \226\136\128 s : (A) -> Bool, (\226\136\128 x : A, IN(x, s) \226\134\146 f(x) == int_of_num(1)) \226\134\146 iproduct(s, f) == int_of_num(1)
      #|  \226\136\128 f : (Num) -> Int, \226\136\128 m : Num, \226\136\128 n : Num, (\226\136\128 i : Num, m <= i && i <= n \226\134\146 f(i) == int_of_num(1)) \226\134\146 iproduct(op_dot_dot(m, n), f) == int_of_num(1)
      #|  \226\136\128 f : (_) -> Int, \226\136\128 g : (_) -> Int, \226\136\128 s : (_) -> Bool, FINITE({(x : _) | IN(x, s) && !(f(x) == int_of_num(1))}) && FINITE({(x : _) | IN(x, s) && !(g(x) == int_of_num(1))}) \226\134\146 iproduct(s, (x : _) => f(x) * g(x)) == iproduct(s, f) * iproduct(s, g)
      #|  \226\136\128 f : (_) -> Int, \226\136\128 g : (_) -> Int, \226\136\128 s : (_) -> Bool, FINITE(s) \226\134\146 iproduct(s, (x : _) => f(x) * g(x)) == iproduct(s, f) * iproduct(s, g)
      #|  \226\136\128 f : (Num) -> Int, \226\136\128 g : (Num) -> Int, \226\136\128 m : Num, \226\136\128 n : Num, iproduct(op_dot_dot(m, n), (x : Num) => f(x) * g(x)) == iproduct(op_dot_dot(m, n), f) * iproduct(op_dot_dot(m, n), g)
      #|  \226\136\128 c : Int, \226\136\128 s : (_) -> Bool, FINITE(s) \226\134\146 iproduct(s, (x : _) => c) == pow(c, CARD(s))
      #|  \226\136\128 c : Int, \226\136\128 m : Num, \226\136\128 n : Num, iproduct(op_dot_dot(m, n), (x : Num) => c) == pow(c, n + 1 - m)
      #|  \226\136\128 c : Int, \226\136\128 n : Num, iproduct(op_dot_dot(1, n), (x : Num) => c) == pow(c, n)
      #|  \226\136\128 f : (A) -> Int, \226\136\128 s : (A) -> Bool, FINITE(s) \226\134\146 iproduct(s, (i : A) => -f(i)) == pow(-int_of_num(1), CARD(s)) * iproduct(s, f)
      #|  \226\136\128 f : (Num) -> Int, \226\136\128 m : Num, \226\136\128 n : Num, iproduct(op_dot_dot(m, n), (i : Num) => -f(i)) == pow(-int_of_num(1), n + 1 - m) * iproduct(op_dot_dot(m, n), f)
      #|  \226\136\128 f : (Num) -> Int, \226\136\128 n : Num, iproduct(op_dot_dot(1, n), (i : Num) => -f(i)) == pow(-int_of_num(1), n) * iproduct(op_dot_dot(1, n), f)
      #|  \226\136\128 s : (_) -> Bool, iproduct(s, (n : _) => int_of_num(1)) == int_of_num(1)
      #|  \226\136\128 f : (_) -> Int, \226\136\128 s : (_) -> Bool, FINITE(s) && (\226\136\128 x : _, IN(x, s) \226\134\146 int_of_num(0) <= f(x) && f(x) <= int_of_num(1)) \226\134\146 iproduct(s, f) <= int_of_num(1)
      #|  \226\136\128 f : (_) -> Int, \226\136\128 s : (_) -> Bool, FINITE(s) \226\134\146 iproduct(s, (x : _) => abs(f(x))) == abs(iproduct(s, f))
      #|  (P : (Int) -> Bool)
      #|  \226\136\128 P : (Int) -> Bool, \226\136\128 f : (A) -> Int, \226\136\128 s : (A) -> Bool, P(int_of_num(1)) && (\226\136\128 x : Int, \226\136\128 y : Int, P(x) && P(y) \226\134\146 P(x * y)) && (\226\136\128 a : A, IN(a, s) \226\134\146 P(f(a))) \226\134\146 P(iproduct(s, f))
      #|  (R : (Int, Int) -> Bool)
      #|  \226\136\128 R : (Int, Int) -> Bool, \226\136\128 f : (A) -> Int, \226\136\128 g : (A) -> Int, \226\136\128 s : (A) -> Bool, R(int_of_num(1), int_of_num(1)) && (\226\136\128 m : Int, \226\136\128 n : Int, \226\136\128 m' : Int, \226\136\128 n' : Int, R(m, n) && R(m', n') \226\134\146 R(m * m', n * n')) && FINITE(s) && (\226\136\128 i : A, IN(i, s) \226\134\146 R(f(i), g(i))) \226\134\146 R(iproduct(s, f), iproduct(s, g))
      #|  (P : (Int) -> Bool)
      #|  \226\136\128 P : (Int) -> Bool, \226\136\128 f : (A) -> Int, \226\136\128 s : (A) -> Bool, FINITE(s) && !(s == {}) && (\226\136\128 x : Int, \226\136\128 y : Int, P(x) && P(y) \226\134\146 P(x * y)) && (\226\136\128 a : A, IN(a, s) \226\134\146 P(f(a))) \226\134\146 P(iproduct(s, f))
      #|  (R : (Int, Int) -> Bool)
      #|  \226\136\128 R : (Int, Int) -> Bool, \226\136\128 f : (A) -> Int, \226\136\128 g : (A) -> Int, \226\136\128 s : (A) -> Bool, (\226\136\128 m : Int, \226\136\128 n : Int, \226\136\128 m' : Int, \226\136\128 n' : Int, R(m, n) && R(m', n') \226\134\146 R(m * m', n * n')) && FINITE(s) && !(s == {}) && (\226\136\128 i : A, IN(i, s) \226\134\146 R(f(i), g(i))) \226\134\146 R(iproduct(s, f), iproduct(s, g))
      #|  \226\136\128 f : (Num) -> Int, \226\136\128 m : Num, \226\136\128 n : Num, m <= n \226\134\146 iproduct(op_dot_dot(m, n), f) == f(m) * iproduct(op_dot_dot(m + 1, n), f)
      #|  \226\136\128 f : (Num) -> Int, \226\136\128 m : Num, \226\136\128 n : Num, 0 < n && m <= n \226\134\146 iproduct(op_dot_dot(m, n), f) == iproduct(op_dot_dot(m, n - 1), f) * f(n)
      #|  \226\136\128 f : (A) -> Num, \226\136\128 s : (A) -> Bool, FINITE(s) \226\134\146 int_of_num(nproduct(s, f)) == iproduct(s, (x : A) => int_of_num(f(x)))
      #|  \226\136\128 f : (A) -> Int, \226\136\128 u : (A) -> Bool, \226\136\128 v : (A) -> Bool, SUBSET(u, v) && (\226\136\128 x : A, IN(x, v) && !IN(x, u) \226\134\146 f(x) == int_of_num(1)) \226\134\146 iproduct(v, f) == iproduct(u, f)
      #|  \226\136\128 f : (A) -> Int, \226\136\128 s : (A) -> Bool, SUBSET(support(op_star, f, UNIV), s) \226\134\146 iproduct(s, f) == iproduct(UNIV, f)
      #|  \226\136\128 f : (Num) -> Int, \226\136\128 m : Num, \226\136\128 n : Num, iproduct(op_dot_dot(2 * m, 2 * n + 1), f) == iproduct(op_dot_dot(m, n), (i : Num) => f(2 * i) * f(2 * i + 1))
      #|  \226\136\128 x : (Num) -> Int, \226\136\128 m : Num, \226\136\128 n : Num, iproduct(op_dot_dot(m, n), x) == (if n < m { int_of_num(1) } else { iproduct(op_dot_dot(0, n - m), (i : Num) => x(n - i)) })
      #|  \226\136\128 f : (_) -> Int, \226\136\128 s : (_) -> Bool, \226\136\128 a : _, FINITE(s) && IN(a, s) \226\134\146 f(a) * iproduct(DELETE(s, a), f) == iproduct(s, f)
      #|  \226\136\128 s : (_) -> Bool, \226\136\128 a : _, iproduct(s, (x : _) => if x == a { (b : Int) } else { int_of_num(1) }) == (if IN(a, s) { b } else { int_of_num(1) })
      #|  \226\136\128 x : Int, \226\136\128 n : (A) -> Num, \226\136\128 s : (A) -> Bool, FINITE(s) \226\134\146 pow(x, nsum(s, n)) == iproduct(s, (i : A) => pow(x, n(i)))
      #|  (\226\136\128 f : (_) -> Int, \226\136\128 g : (_) -> Int, \226\136\128 s : (_) -> Bool, (\226\136\128 x : _, IN(x, s) \226\134\146 f(x) == g(x)) \226\134\146 iproduct(s, (i : _) => f(i)) == iproduct(s, g)) && (\226\136\128 f : (Num) -> Int, \226\136\128 g : (Num) -> Int, \226\136\128 a : Num, \226\136\128 b : Num, (\226\136\128 i : Num, a <= i && i <= b \226\134\146 f(i) == g(i)) \226\134\146 iproduct(op_dot_dot(a, b), (i : Num) => f(i)) == iproduct(op_dot_dot(a, b), g)) && (\226\136\128 f : (_) -> Int, \226\136\128 g : (_) -> Int, \226\136\128 p : (_) -> Bool, (\226\136\128 x : _, p(x) \226\134\146 f(x) == g(x)) \226\134\146 iproduct({(y : _) | p(y)}, (i : _) => f(i)) == iproduct({(y : _) | p(y)}, g))
      #|  \226\136\128 f : (_) -> Real, \226\136\128 s : (_) -> Bool, product(support(op_star, f, s), f) == product(s, f)
      #|  \226\136\128 f : (_) -> Real, \226\136\128 s : (_) -> Bool, \226\136\128 t : (_) -> Bool, FINITE(s) && FINITE(t) && DISJOINT(s, t) \226\134\146 product(UNION(s, t), f) == product(s, f) * product(t, f)
      #|  \226\136\128 f : (_) -> _, \226\136\128 g : (_) -> Real, \226\136\128 s : (_) -> Bool, (\226\136\128 x : _, \226\136\128 y : _, IN(x, s) && IN(y, s) && f(x) == f(y) \226\134\146 x == y) \226\134\146 product(IMAGE(f, s), g) == product(s, o(g, f))
      #|  \226\136\128 f : (_) -> Real, \226\136\128 p : (_) -> _, \226\136\128 s : (_) -> Bool, FINITE(s) && (\226\136\128 x : _, IN(x, s) \226\134\146 IN(p(x), s)) && (\226\136\128 x : _, \226\136\128 y : _, IN(x, s) && IN(y, s) && p(x) == p(y) \226\134\146 x == y) \226\134\146 product(s, o(f, p)) == product(s, f)
      #|  (x : Num) < x + 1
      #|  \226\136\128 f : (Num) -> Real, \226\136\128 m : Num, \226\136\128 n : Num, \226\136\128 p : Num, m <= n + 1 \226\134\146 product(op_dot_dot(m, n + p), f) == product(op_dot_dot(m, n), f) * product(op_dot_dot(n + 1, n + p), f)
      #|  \226\136\128 f : (_) -> Real, \226\136\128 s : (_) -> Bool, FINITE(s) && (\226\136\128 x : _, IN(x, s) \226\134\146 real_of_num(0) <= f(x)) \226\134\146 real_of_num(0) <= product(s, f)
      #|  \226\136\128 f : (Num) -> Real, \226\136\128 m : Num, \226\136\128 n : Num, (\226\136\128 x : Num, m <= x && x <= n \226\134\146 real_of_num(0) <= f(x)) \226\134\146 real_of_num(0) <= product(op_dot_dot(m, n), f)
      #|  \226\136\128 f : (_) -> Real, \226\136\128 s : (_) -> Bool, FINITE(s) && (\226\136\128 x : _, IN(x, s) \226\134\146 real_of_num(0) < f(x)) \226\134\146 real_of_num(0) < product(s, f)
      #|  \226\136\128 f : (Num) -> Real, \226\136\128 m : Num, \226\136\128 n : Num, (\226\136\128 x : Num, m <= x && x <= n \226\134\146 real_of_num(0) < f(x)) \226\134\146 real_of_num(0) < product(op_dot_dot(m, n), f)
      #|  \226\136\128 f : (Num) -> Real, \226\136\128 m : Num, \226\136\128 p : Num, product(op_dot_dot(m + p, (n : Num) + p), f) == product(op_dot_dot(m, n), (i : Num) => f(i + p))
      #|  \226\136\128 f : (_) -> Real, \226\136\128 x : _, product({x}, f) == f(x)
      #|  \226\136\128 f : (Num) -> Real, \226\136\128 n : Num, product(op_dot_dot(n, n), f) == f(n)
      #|  !(SUC((n : Num)) <= n)
      #|  (\226\136\128 m : Num, product(op_dot_dot(m, 0), (f : (Num) -> Real)) == (if m == 0 { f(0) } else { real_of_num(1) })) && (\226\136\128 m : Num, \226\136\128 n : Num, product(op_dot_dot(m, SUC(n)), f) == (if m <= SUC(n) { product(op_dot_dot(m, n), f) * f(SUC(n)) } else { product(op_dot_dot(m, n), f) }))
      #|  \226\136\128 f : (_) -> Real, \226\136\128 g : (_) -> Real, \226\136\128 s : (_) -> Bool, (\226\136\128 x : _, IN(x, s) \226\134\146 f(x) == g(x)) \226\134\146 product(s, f) == product(s, g)
      #|  \226\136\128 f : (Num) -> Real, \226\136\128 g : (Num) -> Real, \226\136\128 m : Num, \226\136\128 n : Num, (\226\136\128 i : Num, m <= i && i <= n \226\134\146 f(i) == g(i)) \226\134\146 product(op_dot_dot(m, n), f) == product(op_dot_dot(m, n), g)
      #|  \226\136\128 f : (_) -> Real, \226\136\128 s : (_) -> Bool, FINITE(s) \226\134\146 (product(s, f) == real_of_num(0)) == (\226\136\131 x : _, IN(x, s) && f(x) == real_of_num(0))
      #|  \226\136\128 f : (Num) -> Real, \226\136\128 m : Num, \226\136\128 n : Num, (product(op_dot_dot(m, n), f) == real_of_num(0)) == (\226\136\131 x : Num, m <= x && x <= n && f(x) == real_of_num(0))
      #|  \226\136\128 f : (_) -> Real, \226\136\128 s : (_) -> Bool, FINITE(s) \226\134\146 product(s, (i : _) => if IN(i, s) { f(i) } else { real_of_num(1) }) == product(s, f)
      #|  \226\136\128 P : (A) -> Bool, \226\136\128 s : (A) -> Bool, \226\136\128 f : (A) -> Real, product({(i : A) | IN(i, s) && P(i)}, f) == product(s, (i : A) => if P(i) { f(i) } else { real_of_num(1) })
      #|  \226\136\128 f : (_) -> Real, \226\136\128 s : (_) -> Bool, FINITE(s) && (\226\136\128 x : _, IN(x, s) \226\134\146 real_of_num(0) <= f(x) && f(x) <= (g : (_) -> Real)(x)) \226\134\146 product(s, f) <= product(s, g)
      #|  \226\136\128 f : (Num) -> Real, \226\136\128 m : Num, \226\136\128 n : Num, (\226\136\128 i : Num, m <= i && i <= n \226\134\146 real_of_num(0) <= f(i) && f(i) <= (g : (Num) -> Real)(i)) \226\134\146 product(op_dot_dot(m, n), f) <= product(op_dot_dot(m, n), g)
      #|  \226\136\128 f : (A) -> Real, \226\136\128 s : (A) -> Bool, (\226\136\128 x : A, IN(x, s) \226\134\146 f(x) == real_of_num(1)) \226\134\146 product(s, f) == real_of_num(1)
      #|  \226\136\128 f : (Num) -> Real, \226\136\128 m : Num, \226\136\128 n : Num, (\226\136\128 i : Num, m <= i && i <= n \226\134\146 f(i) == real_of_num(1)) \226\134\146 product(op_dot_dot(m, n), f) == real_of_num(1)
      #|  \226\136\128 f : (_) -> Real, \226\136\128 g : (_) -> Real, \226\136\128 s : (_) -> Bool, FINITE({(x : _) | IN(x, s) && !(f(x) == real_of_num(1))}) && FINITE({(x : _) | IN(x, s) && !(g(x) == real_of_num(1))}) \226\134\146 product(s, (x : _) => f(x) * g(x)) == product(s, f) * product(s, g)
      #|  \226\136\128 f : (_) -> Real, \226\136\128 g : (_) -> Real, \226\136\128 s : (_) -> Bool, FINITE(s) \226\134\146 product(s, (x : _) => f(x) * g(x)) == product(s, f) * product(s, g)
      #|  \226\136\128 f : (Num) -> Real, \226\136\128 g : (Num) -> Real, \226\136\128 m : Num, \226\136\128 n : Num, product(op_dot_dot(m, n), (x : Num) => f(x) * g(x)) == product(op_dot_dot(m, n), f) * product(op_dot_dot(m, n), g)
      #|  \226\136\128 c : Real, \226\136\128 s : (_) -> Bool, FINITE(s) \226\134\146 product(s, (x : _) => c) == pow(c, CARD(s))
      #|  \226\136\128 c : Real, \226\136\128 m : Num, \226\136\128 n : Num, product(op_dot_dot(m, n), (x : Num) => c) == pow(c, n + 1 - m)
      #|  \226\136\128 c : Real, \226\136\128 n : Num, product(op_dot_dot(1, n), (x : Num) => c) == pow(c, n)
      #|  \226\136\128 f : (A) -> Real, \226\136\128 s : (A) -> Bool, FINITE(s) \226\134\146 product(s, (i : A) => -f(i)) == pow(-real_of_num(1), CARD(s)) * product(s, f)
      #|  \226\136\128 f : (Num) -> Real, \226\136\128 m : Num, \226\136\128 n : Num, product(op_dot_dot(m, n), (i : Num) => -f(i)) == pow(-real_of_num(1), n + 1 - m) * product(op_dot_dot(m, n), f)
      #|  \226\136\128 f : (Num) -> Real, \226\136\128 n : Num, product(op_dot_dot(1, n), (i : Num) => -f(i)) == pow(-real_of_num(1), n) * product(op_dot_dot(1, n), f)
      #|  \226\136\128 f : (_) -> Real, \226\136\128 s : (_) -> Bool, FINITE(s) \226\134\146 product(s, (x : _) => inv(f(x))) == inv(product(s, f))
      #|  \226\136\128 f : (_) -> Real, \226\136\128 g : (_) -> Real, \226\136\128 s : (_) -> Bool, FINITE(s) \226\134\146 product(s, (x : _) => f(x) / g(x)) == product(s, f) / product(s, g)
      #|  \226\136\128 f : (Num) -> Real, \226\136\128 g : (Num) -> Real, \226\136\128 m : Num, \226\136\128 n : Num, product(op_dot_dot(m, n), (x : Num) => f(x) / g(x)) == product(op_dot_dot(m, n), f) / product(op_dot_dot(m, n), g)
      #|  \226\136\128 s : (_) -> Bool, product(s, (n : _) => real_of_num(1)) == real_of_num(1)
      #|  \226\136\128 f : (_) -> Real, \226\136\128 s : (_) -> Bool, FINITE(s) && (\226\136\128 x : _, IN(x, s) \226\134\146 real_of_num(0) <= f(x) && f(x) <= real_of_num(1)) \226\134\146 product(s, f) <= real_of_num(1)
      #|  \226\136\128 f : (_) -> Real, \226\136\128 s : (_) -> Bool, FINITE(s) \226\134\146 product(s, (x : _) => abs(f(x))) == abs(product(s, f))
      #|  (P : (Real) -> Bool)
      #|  \226\136\128 P : (Real) -> Bool, \226\136\128 f : (A) -> Real, \226\136\128 s : (A) -> Bool, P(real_of_num(1)) && (\226\136\128 x : Real, \226\136\128 y : Real, P(x) && P(y) \226\134\146 P(x * y)) && (\226\136\128 a : A, IN(a, s) \226\134\146 P(f(a))) \226\134\146 P(product(s, f))
      #|  (R : (Real, Real) -> Bool)
      #|  \226\136\128 R : (Real, Real) -> Bool, \226\136\128 f : (A) -> Real, \226\136\128 g : (A) -> Real, \226\136\128 s : (A) -> Bool, R(real_of_num(1), real_of_num(1)) && (\226\136\128 m : Real, \226\136\128 n : Real, \226\136\128 m' : Real, \226\136\128 n' : Real, R(m, n) && R(m', n') \226\134\146 R(m * m', n * n')) && FINITE(s) && (\226\136\128 i : A, IN(i, s) \226\134\146 R(f(i), g(i))) \226\134\146 R(product(s, f), product(s, g))
      #|  (P : (Real) -> Bool)
      #|  \226\136\128 P : (Real) -> Bool, \226\136\128 f : (A) -> Real, \226\136\128 s : (A) -> Bool, FINITE(s) && !(s == {}) && (\226\136\128 x : Real, \226\136\128 y : Real, P(x) && P(y) \226\134\146 P(x * y)) && (\226\136\128 a : A, IN(a, s) \226\134\146 P(f(a))) \226\134\146 P(product(s, f))
      #|  (R : (Real, Real) -> Bool)
      #|  \226\136\128 R : (Real, Real) -> Bool, \226\136\128 f : (A) -> Real, \226\136\128 g : (A) -> Real, \226\136\128 s : (A) -> Bool, (\226\136\128 m : Real, \226\136\128 n : Real, \226\136\128 m' : Real, \226\136\128 n' : Real, R(m, n) && R(m', n') \226\134\146 R(m * m', n * n')) && FINITE(s) && !(s == {}) && (\226\136\128 i : A, IN(i, s) \226\134\146 R(f(i), g(i))) \226\134\146 R(product(s, f), product(s, g))
      #|  \226\136\128 f : (Num) -> Real, \226\136\128 m : Num, \226\136\128 n : Num, m <= n \226\134\146 product(op_dot_dot(m, n), f) == f(m) * product(op_dot_dot(m + 1, n), f)
      #|  \226\136\128 f : (Num) -> Real, \226\136\128 m : Num, \226\136\128 n : Num, 0 < n && m <= n \226\134\146 product(op_dot_dot(m, n), f) == product(op_dot_dot(m, n - 1), f) * f(n)
      #|  \226\136\128 f : (A) -> Num, \226\136\128 s : (A) -> Bool, FINITE(s) \226\134\146 real_of_num(nproduct(s, f)) == product(s, (x : A) => real_of_num(f(x)))
      #|  \226\136\128 f : (A) -> Real, \226\136\128 u : (A) -> Bool, \226\136\128 v : (A) -> Bool, SUBSET(u, v) && (\226\136\128 x : A, IN(x, v) && !IN(x, u) \226\134\146 f(x) == real_of_num(1)) \226\134\146 product(v, f) == product(u, f)
      #|  \226\136\128 f : (A) -> Real, \226\136\128 s : (A) -> Bool, SUBSET(support(op_star, f, UNIV), s) \226\134\146 product(s, f) == product(UNIV, f)
      #|  \226\136\128 f : (Num) -> Real, \226\136\128 m : Num, \226\136\128 n : Num, product(op_dot_dot(2 * m, 2 * n + 1), f) == product(op_dot_dot(m, n), (i : Num) => f(2 * i) * f(2 * i + 1))
      #|  \226\136\128 x : (Num) -> Real, \226\136\128 m : Num, \226\136\128 n : Num, product(op_dot_dot(m, n), x) == (if n < m { real_of_num(1) } else { product(op_dot_dot(0, n - m), (i : Num) => x(n - i)) })
      #|  \226\136\128 f : (_) -> Real, \226\136\128 s : (_) -> Bool, \226\136\128 a : _, FINITE(s) && IN(a, s) \226\134\146 f(a) * product(DELETE(s, a), f) == product(s, f)
      #|  \226\136\128 s : (_) -> Bool, \226\136\128 a : _, product(s, (x : _) => if x == a { (b : Real) } else { real_of_num(1) }) == (if IN(a, s) { b } else { real_of_num(1) })
      #|  \226\136\128 x : Real, \226\136\128 n : (A) -> Num, \226\136\128 s : (A) -> Bool, FINITE(s) \226\134\146 pow(x, nsum(s, n)) == product(s, (i : A) => pow(x, n(i)))
      #|  \226\136\128 s : (A) -> Bool, \226\136\128 p : (Real, A) -> Real, FINITE(s) && (\226\136\128 i : A, IN(i, s) \226\134\146 polynomial_function((x : Real) => p(x, i))) \226\134\146 polynomial_function((x : Real) => product(s, p(x)))
      #|  (\226\136\128 f : (_) -> Real, \226\136\128 g : (_) -> Real, \226\136\128 s : (_) -> Bool, (\226\136\128 x : _, IN(x, s) \226\134\146 f(x) == g(x)) \226\134\146 product(s, (i : _) => f(i)) == product(s, g)) && (\226\136\128 f : (Num) -> Real, \226\136\128 g : (Num) -> Real, \226\136\128 a : Num, \226\136\128 b : Num, (\226\136\128 i : Num, a <= i && i <= b \226\134\146 f(i) == g(i)) \226\134\146 product(op_dot_dot(a, b), (i : Num) => f(i)) == product(op_dot_dot(a, b), g)) && (\226\136\128 f : (_) -> Real, \226\136\128 g : (_) -> Real, \226\136\128 p : (_) -> Bool, (\226\136\128 x : _, p(x) \226\134\146 f(x) == g(x)) \226\134\146 product({(y : _) | p(y)}, (i : _) => f(i)) == product({(y : _) | p(y)}, g))
      #|NPRODUCT_SUPPORT =  |- (#forall:fun(fun(fun('?1,num),bool),bool) (\f:fun('?1,num). (#forall:fun(fun(fun('?1,bool),bool),bool) (\s:fun('?1,bool). ((#=:fun(num,fun(num,bool)) ((#nproduct:fun(fun('?1,bool),fun(fun('?1,num),num)) (((#support:fun(fun(num,fun(num,num)),fun(fun('?1,num),fun(fun('?1,bool),fun('?1,bool)))) #*:fun(num,fun(num,num))) f:fun('?1,num)) s:fun('?1,bool))) f:fun('?1,num))) ((#nproduct:fun(fun('?1,bool),fun(fun('?1,num),num)) s:fun('?1,bool)) f:fun('?1,num)))))))
      #|NPRODUCT_UNION =  |- (#forall:fun(fun(fun('?2,num),bool),bool) (\f:fun('?2,num). (#forall:fun(fun(fun('?2,bool),bool),bool) (\s:fun('?2,bool). (#forall:fun(fun(fun('?2,bool),bool),bool) (\t:fun('?2,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('?2,bool),bool) s:fun('?2,bool))) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('?2,bool),bool) t:fun('?2,bool))) ((#DISJOINT:fun(fun('?2,bool),fun(fun('?2,bool),bool)) s:fun('?2,bool)) t:fun('?2,bool))))) ((#=:fun(num,fun(num,bool)) ((#nproduct:fun(fun('?2,bool),fun(fun('?2,num),num)) ((#UNION:fun(fun('?2,bool),fun(fun('?2,bool),fun('?2,bool))) s:fun('?2,bool)) t:fun('?2,bool))) f:fun('?2,num))) ((#*:fun(num,fun(num,num)) ((#nproduct:fun(fun('?2,bool),fun(fun('?2,num),num)) s:fun('?2,bool)) f:fun('?2,num))) ((#nproduct:fun(fun('?2,bool),fun(fun('?2,num),num)) t:fun('?2,bool)) f:fun('?2,num)))))))))))
      #|NPRODUCT_IMAGE =  |- (#forall:fun(fun(fun('?3,'?4),bool),bool) (\f:fun('?3,'?4). (#forall:fun(fun(fun('?4,num),bool),bool) (\g:fun('?4,num). (#forall:fun(fun(fun('?3,bool),bool),bool) (\s:fun('?3,bool). ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun('?3,bool),bool) (\x:'?3. (#forall:fun(fun('?3,bool),bool) (\y:'?3. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('?3,fun(fun('?3,bool),bool)) x:'?3) s:fun('?3,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('?3,fun(fun('?3,bool),bool)) y:'?3) s:fun('?3,bool))) ((#=:fun('?4,fun('?4,bool)) (f:fun('?3,'?4) x:'?3)) (f:fun('?3,'?4) y:'?3))))) ((#=:fun('?3,fun('?3,bool)) x:'?3) y:'?3))))))) ((#=:fun(num,fun(num,bool)) ((#nproduct:fun(fun('?4,bool),fun(fun('?4,num),num)) ((#IMAGE:fun(fun('?3,'?4),fun(fun('?3,bool),fun('?4,bool))) f:fun('?3,'?4)) s:fun('?3,bool))) g:fun('?4,num))) ((#nproduct:fun(fun('?3,bool),fun(fun('?3,num),num)) s:fun('?3,bool)) ((#o:fun(fun('?4,num),fun(fun('?3,'?4),fun('?3,num))) g:fun('?4,num)) f:fun('?3,'?4)))))))))))
      #|NPRODUCT_INJECTION =  |- (#forall:fun(fun(fun('?5,num),bool),bool) (\f:fun('?5,num). (#forall:fun(fun(fun('?5,'?5),bool),bool) (\p:fun('?5,'?5). (#forall:fun(fun(fun('?5,bool),bool),bool) (\s:fun('?5,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('?5,bool),bool) s:fun('?5,bool))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('?5,bool),bool) (\x:'?5. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('?5,fun(fun('?5,bool),bool)) x:'?5) s:fun('?5,bool))) ((#IN:fun('?5,fun(fun('?5,bool),bool)) (p:fun('?5,'?5) x:'?5)) s:fun('?5,bool)))))) (#forall:fun(fun('?5,bool),bool) (\x:'?5. (#forall:fun(fun('?5,bool),bool) (\y:'?5. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('?5,fun(fun('?5,bool),bool)) x:'?5) s:fun('?5,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('?5,fun(fun('?5,bool),bool)) y:'?5) s:fun('?5,bool))) ((#=:fun('?5,fun('?5,bool)) (p:fun('?5,'?5) x:'?5)) (p:fun('?5,'?5) y:'?5))))) ((#=:fun('?5,fun('?5,bool)) x:'?5) y:'?5))))))))) ((#=:fun(num,fun(num,bool)) ((#nproduct:fun(fun('?5,bool),fun(fun('?5,num),num)) s:fun('?5,bool)) ((#o:fun(fun('?5,num),fun(fun('?5,'?5),fun('?5,num))) f:fun('?5,num)) p:fun('?5,'?5)))) ((#nproduct:fun(fun('?5,bool),fun(fun('?5,num),num)) s:fun('?5,bool)) f:fun('?5,num))))))))))
      #|NPRODUCT_ADD_SPLIT =  |- (#forall:fun(fun(fun(num,num),bool),bool) (\f:fun(num,num). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(num,bool),bool) (\p:num. ((#==>:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) m:num) ((#+:fun(num,fun(num,num)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#=:fun(num,fun(num,bool)) ((#nproduct:fun(fun(num,bool),fun(fun(num,num),num)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) ((#+:fun(num,fun(num,num)) n:num) p:num))) f:fun(num,num))) ((#*:fun(num,fun(num,num)) ((#nproduct:fun(fun(num,bool),fun(fun(num,num),num)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) f:fun(num,num))) ((#nproduct:fun(fun(num,bool),fun(fun(num,num),num)) ((#..:fun(num,fun(num,fun(num,bool))) ((#+:fun(num,fun(num,num)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) ((#+:fun(num,fun(num,num)) n:num) p:num))) f:fun(num,num)))))))))))))
      #|NPRODUCT_POS_LT =  |- (#forall:fun(fun(fun('?6,num),bool),bool) (\f:fun('?6,num). (#forall:fun(fun(fun('?6,bool),bool),bool) (\s:fun('?6,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('?6,bool),bool) s:fun('?6,bool))) (#forall:fun(fun('?6,bool),bool) (\x:'?6. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('?6,fun(fun('?6,bool),bool)) x:'?6) s:fun('?6,bool))) ((#<:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) #_0:num)) (f:fun('?6,num) x:'?6))))))) ((#<:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) #_0:num)) ((#nproduct:fun(fun('?6,bool),fun(fun('?6,num),num)) s:fun('?6,bool)) f:fun('?6,num))))))))
      #|NPRODUCT_POS_LT_NUMSEG =  |- (#forall:fun(fun(fun(num,num),bool),bool) (\f:fun(num,num). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\x:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) m:num) x:num)) ((#<=:fun(num,fun(num,bool)) x:num) n:num))) ((#<:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) #_0:num)) (f:fun(num,num) x:num)))))) ((#<:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) #_0:num)) ((#nproduct:fun(fun(num,bool),fun(fun(num,num),num)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) f:fun(num,num))))))))))
      #|NPRODUCT_OFFSET =  |- (#forall:fun(fun(fun(num,num),bool),bool) (\f:fun(num,num). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\p:num. ((#=:fun(num,fun(num,bool)) ((#nproduct:fun(fun(num,bool),fun(fun(num,num),num)) ((#..:fun(num,fun(num,fun(num,bool))) ((#+:fun(num,fun(num,num)) m:num) p:num)) ((#+:fun(num,fun(num,num)) n:num) p:num))) f:fun(num,num))) ((#nproduct:fun(fun(num,bool),fun(fun(num,num),num)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) (\i:num. (f:fun(num,num) ((#+:fun(num,fun(num,num)) i:num) p:num)))))))))))
      #|NPRODUCT_SING =  |- (#forall:fun(fun(fun('?7,num),bool),bool) (\f:fun('?7,num). (#forall:fun(fun('?7,bool),bool) (\x:'?7. ((#=:fun(num,fun(num,bool)) ((#nproduct:fun(fun('?7,bool),fun(fun('?7,num),num)) ((#INSERT:fun('?7,fun(fun('?7,bool),fun('?7,bool))) x:'?7) #EMPTY:fun('?7,bool))) f:fun('?7,num))) (f:fun('?7,num) x:'?7))))))
      #|NPRODUCT_SING_NUMSEG =  |- (#forall:fun(fun(fun(num,num),bool),bool) (\f:fun(num,num). (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#nproduct:fun(fun(num,bool),fun(fun(num,num),num)) ((#..:fun(num,fun(num,fun(num,bool))) n:num) n:num)) f:fun(num,num))) (f:fun(num,num) n:num))))))
      #|NPRODUCT_CLAUSES_NUMSEG =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. ((#=:fun(num,fun(num,bool)) ((#nproduct:fun(fun(num,bool),fun(fun(num,num),num)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) (#NUMERAL:fun(num,num) #_0:num))) f:fun(num,num))) (((#COND:fun(bool,fun(num,fun(num,num))) ((#=:fun(num,fun(num,bool)) m:num) (#NUMERAL:fun(num,num) #_0:num))) (f:fun(num,num) (#NUMERAL:fun(num,num) #_0:num))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#nproduct:fun(fun(num,bool),fun(fun(num,num),num)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) (#SUC:fun(num,num) n:num))) f:fun(num,num))) (((#COND:fun(bool,fun(num,fun(num,num))) ((#<=:fun(num,fun(num,bool)) m:num) (#SUC:fun(num,num) n:num))) ((#*:fun(num,fun(num,num)) ((#nproduct:fun(fun(num,bool),fun(fun(num,num),num)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) f:fun(num,num))) (f:fun(num,num) (#SUC:fun(num,num) n:num)))) ((#nproduct:fun(fun(num,bool),fun(fun(num,num),num)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) f:fun(num,num)))))))))
      #|NPRODUCT_EQ =  |- (#forall:fun(fun(fun('?8,num),bool),bool) (\f:fun('?8,num). (#forall:fun(fun(fun('?8,num),bool),bool) (\g:fun('?8,num). (#forall:fun(fun(fun('?8,bool),bool),bool) (\s:fun('?8,bool). ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun('?8,bool),bool) (\x:'?8. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('?8,fun(fun('?8,bool),bool)) x:'?8) s:fun('?8,bool))) ((#=:fun(num,fun(num,bool)) (f:fun('?8,num) x:'?8)) (g:fun('?8,num) x:'?8)))))) ((#=:fun(num,fun(num,bool)) ((#nproduct:fun(fun('?8,bool),fun(fun('?8,num),num)) s:fun('?8,bool)) f:fun('?8,num))) ((#nproduct:fun(fun('?8,bool),fun(fun('?8,num),num)) s:fun('?8,bool)) g:fun('?8,num))))))))))
      #|NPRODUCT_EQ_NUMSEG =  |- (#forall:fun(fun(fun(num,num),bool),bool) (\f:fun(num,num). (#forall:fun(fun(fun(num,num),bool),bool) (\g:fun(num,num). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\i:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) m:num) i:num)) ((#<=:fun(num,fun(num,bool)) i:num) n:num))) ((#=:fun(num,fun(num,bool)) (f:fun(num,num) i:num)) (g:fun(num,num) i:num)))))) ((#=:fun(num,fun(num,bool)) ((#nproduct:fun(fun(num,bool),fun(fun(num,num),num)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) f:fun(num,num))) ((#nproduct:fun(fun(num,bool),fun(fun(num,num),num)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) g:fun(num,num))))))))))))
      #|NPRODUCT_EQ_0 =  |- (#forall:fun(fun(fun('?9,num),bool),bool) (\f:fun('?9,num). (#forall:fun(fun(fun('?9,bool),bool),bool) (\s:fun('?9,bool). ((#==>:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('?9,bool),bool) s:fun('?9,bool))) ((#=:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) ((#nproduct:fun(fun('?9,bool),fun(fun('?9,num),num)) s:fun('?9,bool)) f:fun('?9,num))) (#NUMERAL:fun(num,num) #_0:num))) (#?:fun(fun('?9,bool),bool) (\x:'?9. ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('?9,fun(fun('?9,bool),bool)) x:'?9) s:fun('?9,bool))) ((#=:fun(num,fun(num,bool)) (f:fun('?9,num) x:'?9)) (#NUMERAL:fun(num,num) #_0:num)))))))))))
      #|NPRODUCT_EQ_0_NUMSEG =  |- (#forall:fun(fun(fun(num,num),bool),bool) (\f:fun(num,num). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) ((#nproduct:fun(fun(num,bool),fun(fun(num,num),num)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) f:fun(num,num))) (#NUMERAL:fun(num,num) #_0:num))) (#?:fun(fun(num,bool),bool) (\x:num. ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) m:num) x:num)) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) x:num) n:num)) ((#=:fun(num,fun(num,bool)) (f:fun(num,num) x:num)) (#NUMERAL:fun(num,num) #_0:num)))))))))))))
      #|NPRODUCT_RESTRICT =  |- (#forall:fun(fun(fun('?10,num),bool),bool) (\f:fun('?10,num). (#forall:fun(fun(fun('?10,bool),bool),bool) (\s:fun('?10,bool). ((#==>:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('?10,bool),bool) s:fun('?10,bool))) ((#=:fun(num,fun(num,bool)) ((#nproduct:fun(fun('?10,bool),fun(fun('?10,num),num)) s:fun('?10,bool)) (\i:'?10. (((#COND:fun(bool,fun(num,fun(num,num))) ((#IN:fun('?10,fun(fun('?10,bool),bool)) i:'?10) s:fun('?10,bool))) (f:fun('?10,num) i:'?10)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#nproduct:fun(fun('?10,bool),fun(fun('?10,num),num)) s:fun('?10,bool)) f:fun('?10,num))))))))
      #|NPRODUCT_RESTRICT_SET =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\P:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,num),bool),bool) (\f:fun('A,num). ((#=:fun(num,fun(num,bool)) ((#nproduct:fun(fun('A,bool),fun(fun('A,num),num)) (#GSPEC:fun(fun('A,bool),fun('A,bool)) (\GEN%PVAR%1:'A. (#?:fun(fun('A,bool),bool) (\i:'A. (((#SETSPEC:fun('A,fun(bool,fun('A,bool))) GEN%PVAR%1:'A) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) i:'A) s:fun('A,bool))) (P:fun('A,bool) i:'A))) i:'A)))))) f:fun('A,num))) ((#nproduct:fun(fun('A,bool),fun(fun('A,num),num)) s:fun('A,bool)) (\i:'A. (((#COND:fun(bool,fun(num,fun(num,num))) (P:fun('A,bool) i:'A)) (f:fun('A,num) i:'A)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))))
      #|NPRODUCT_LE =  |- (#forall:fun(fun(fun('?11,num),bool),bool) (\f:fun('?11,num). (#forall:fun(fun(fun('?11,bool),bool),bool) (\s:fun('?11,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('?11,bool),bool) s:fun('?11,bool))) (#forall:fun(fun('?11,bool),bool) (\x:'?11. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('?11,fun(fun('?11,bool),bool)) x:'?11) s:fun('?11,bool))) ((#<=:fun(num,fun(num,bool)) (f:fun('?11,num) x:'?11)) (g:fun('?11,num) x:'?11))))))) ((#<=:fun(num,fun(num,bool)) ((#nproduct:fun(fun('?11,bool),fun(fun('?11,num),num)) s:fun('?11,bool)) f:fun('?11,num))) ((#nproduct:fun(fun('?11,bool),fun(fun('?11,num),num)) s:fun('?11,bool)) g:fun('?11,num))))))))
      #|NPRODUCT_LE_NUMSEG =  |- (#forall:fun(fun(fun(num,num),bool),bool) (\f:fun(num,num). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\i:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) m:num) i:num)) ((#<=:fun(num,fun(num,bool)) i:num) n:num))) ((#<=:fun(num,fun(num,bool)) (f:fun(num,num) i:num)) (g:fun(num,num) i:num)))))) ((#<=:fun(num,fun(num,bool)) ((#nproduct:fun(fun(num,bool),fun(fun(num,num),num)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) f:fun(num,num))) ((#nproduct:fun(fun(num,bool),fun(fun(num,num),num)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) g:fun(num,num))))))))))
      #|NPRODUCT_EQ_1 =  |- (#forall:fun(fun(fun('A,num),bool),bool) (\f:fun('A,num). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) s:fun('A,bool))) ((#=:fun(num,fun(num,bool)) (f:fun('A,num) x:'A)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#=:fun(num,fun(num,bool)) ((#nproduct:fun(fun('A,bool),fun(fun('A,num),num)) s:fun('A,bool)) f:fun('A,num))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))
      #|NPRODUCT_EQ_1_NUMSEG =  |- (#forall:fun(fun(fun(num,num),bool),bool) (\f:fun(num,num). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\i:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) m:num) i:num)) ((#<=:fun(num,fun(num,bool)) i:num) n:num))) ((#=:fun(num,fun(num,bool)) (f:fun(num,num) i:num)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#=:fun(num,fun(num,bool)) ((#nproduct:fun(fun(num,bool),fun(fun(num,num),num)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) f:fun(num,num))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))
      #|NPRODUCT_MUL_GEN =  |- (#forall:fun(fun(fun('?12,num),bool),bool) (\f:fun('?12,num). (#forall:fun(fun(fun('?12,num),bool),bool) (\g:fun('?12,num). (#forall:fun(fun(fun('?12,bool),bool),bool) (\s:fun('?12,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('?12,bool),bool) (#GSPEC:fun(fun('?12,bool),fun('?12,bool)) (\GEN%PVAR%2:'?12. (#?:fun(fun('?12,bool),bool) (\x:'?12. (((#SETSPEC:fun('?12,fun(bool,fun('?12,bool))) GEN%PVAR%2:'?12) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('?12,fun(fun('?12,bool),bool)) x:'?12) s:fun('?12,bool))) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) (f:fun('?12,num) x:'?12)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x:'?12))))))) (#FINITE:fun(fun('?12,bool),bool) (#GSPEC:fun(fun('?12,bool),fun('?12,bool)) (\GEN%PVAR%3:'?12. (#?:fun(fun('?12,bool),bool) (\x:'?12. (((#SETSPEC:fun('?12,fun(bool,fun('?12,bool))) GEN%PVAR%3:'?12) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('?12,fun(fun('?12,bool),bool)) x:'?12) s:fun('?12,bool))) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) (g:fun('?12,num) x:'?12)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x:'?12)))))))) ((#=:fun(num,fun(num,bool)) ((#nproduct:fun(fun('?12,bool),fun(fun('?12,num),num)) s:fun('?12,bool)) (\x:'?12. ((#*:fun(num,fun(num,num)) (f:fun('?12,num) x:'?12)) (g:fun('?12,num) x:'?12))))) ((#*:fun(num,fun(num,num)) ((#nproduct:fun(fun('?12,bool),fun(fun('?12,num),num)) s:fun('?12,bool)) f:fun('?12,num))) ((#nproduct:fun(fun('?12,bool),fun(fun('?12,num),num)) s:fun('?12,bool)) g:fun('?12,num)))))))))))
      #|NPRODUCT_MUL =  |- (#forall:fun(fun(fun('?13,num),bool),bool) (\f:fun('?13,num). (#forall:fun(fun(fun('?13,num),bool),bool) (\g:fun('?13,num). (#forall:fun(fun(fun('?13,bool),bool),bool) (\s:fun('?13,bool). ((#==>:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('?13,bool),bool) s:fun('?13,bool))) ((#=:fun(num,fun(num,bool)) ((#nproduct:fun(fun('?13,bool),fun(fun('?13,num),num)) s:fun('?13,bool)) (\x:'?13. ((#*:fun(num,fun(num,num)) (f:fun('?13,num) x:'?13)) (g:fun('?13,num) x:'?13))))) ((#*:fun(num,fun(num,num)) ((#nproduct:fun(fun('?13,bool),fun(fun('?13,num),num)) s:fun('?13,bool)) f:fun('?13,num))) ((#nproduct:fun(fun('?13,bool),fun(fun('?13,num),num)) s:fun('?13,bool)) g:fun('?13,num)))))))))))
      #|NPRODUCT_MUL_NUMSEG =  |- (#forall:fun(fun(fun(num,num),bool),bool) (\f:fun(num,num). (#forall:fun(fun(fun(num,num),bool),bool) (\g:fun(num,num). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#nproduct:fun(fun(num,bool),fun(fun(num,num),num)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) (\x:num. ((#*:fun(num,fun(num,num)) (f:fun(num,num) x:num)) (g:fun(num,num) x:num))))) ((#*:fun(num,fun(num,num)) ((#nproduct:fun(fun(num,bool),fun(fun(num,num),num)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) f:fun(num,num))) ((#nproduct:fun(fun(num,bool),fun(fun(num,num),num)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) g:fun(num,num))))))))))))
      #|NPRODUCT_CONST =  |- (#forall:fun(fun(num,bool),bool) (\c:num. (#forall:fun(fun(fun('?14,bool),bool),bool) (\s:fun('?14,bool). ((#==>:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('?14,bool),bool) s:fun('?14,bool))) ((#=:fun(num,fun(num,bool)) ((#nproduct:fun(fun('?14,bool),fun(fun('?14,num),num)) s:fun('?14,bool)) (\x:'?14. c:num))) ((#EXP:fun(num,fun(num,num)) c:num) (#CARD:fun(fun('?14,bool),num) s:fun('?14,bool)))))))))
      #|NPRODUCT_CONST_NUMSEG =  |- (#forall:fun(fun(num,bool),bool) (\c:num. (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#nproduct:fun(fun(num,bool),fun(fun(num,num),num)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) (\x:num. c:num))) ((#EXP:fun(num,fun(num,num)) c:num) ((#-:fun(num,fun(num,num)) ((#+:fun(num,fun(num,num)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) m:num)))))))))
      #|NPRODUCT_CONST_NUMSEG_1 =  |- (#forall:fun(fun(num,bool),bool) (\c:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#nproduct:fun(fun(num,bool),fun(fun(num,num),num)) ((#..:fun(num,fun(num,fun(num,bool))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) n:num)) (\x:num. c:num))) ((#EXP:fun(num,fun(num,num)) c:num) n:num))))))
      #|NPRODUCT_ONE =  |- (#forall:fun(fun(fun('?15,bool),bool),bool) (\s:fun('?15,bool). ((#=:fun(num,fun(num,bool)) ((#nproduct:fun(fun('?15,bool),fun(fun('?15,num),num)) s:fun('?15,bool)) (\n:'?15. (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))
      #|NPRODUCT_CLOSED =  |- (#forall:fun(fun(fun(num,bool),bool),bool) (\P:fun(num,bool). (#forall:fun(fun(fun('A,num),bool),bool) (\f:fun('A,num). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P:fun(num,bool) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\x:num. (#forall:fun(fun(num,bool),bool) (\y:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P:fun(num,bool) x:num)) (P:fun(num,bool) y:num))) (P:fun(num,bool) ((#*:fun(num,fun(num,num)) x:num) y:num)))))))) (#forall:fun(fun('A,bool),bool) (\a:'A. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) a:'A) s:fun('A,bool))) (P:fun(num,bool) (f:fun('A,num) a:'A)))))))) (P:fun(num,bool) ((#nproduct:fun(fun('A,bool),fun(fun('A,num),num)) s:fun('A,bool)) f:fun('A,num))))))))))
      #|NPRODUCT_RELATED =  |- (#forall:fun(fun(fun(num,fun(num,bool)),bool),bool) (\R:fun(num,fun(num,bool)). (#forall:fun(fun(fun('A,num),bool),bool) (\f:fun('A,num). (#forall:fun(fun(fun('A,num),bool),bool) (\g:fun('A,num). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((R:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(num,bool),bool) (\m':num. (#forall:fun(fun(num,bool),bool) (\n':num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((R:fun(num,fun(num,bool)) m:num) n:num)) ((R:fun(num,fun(num,bool)) m':num) n':num))) ((R:fun(num,fun(num,bool)) ((#*:fun(num,fun(num,num)) m:num) m':num)) ((#*:fun(num,fun(num,num)) n:num) n':num)))))))))))) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) s:fun('A,bool))) (#forall:fun(fun('A,bool),bool) (\i:'A. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) i:'A) s:fun('A,bool))) ((R:fun(num,fun(num,bool)) (f:fun('A,num) i:'A)) (g:fun('A,num) i:'A))))))))) ((R:fun(num,fun(num,bool)) ((#nproduct:fun(fun('A,bool),fun(fun('A,num),num)) s:fun('A,bool)) f:fun('A,num))) ((#nproduct:fun(fun('A,bool),fun(fun('A,num),num)) s:fun('A,bool)) g:fun('A,num))))))))))))
      #|NPRODUCT_CLOSED_NONEMPTY =  |- (#forall:fun(fun(fun(num,bool),bool),bool) (\P:fun(num,bool). (#forall:fun(fun(fun('A,num),bool),bool) (\f:fun('A,num). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) #EMPTY:fun('A,bool)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\x:num. (#forall:fun(fun(num,bool),bool) (\y:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P:fun(num,bool) x:num)) (P:fun(num,bool) y:num))) (P:fun(num,bool) ((#*:fun(num,fun(num,num)) x:num) y:num)))))))) (#forall:fun(fun('A,bool),bool) (\a:'A. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) a:'A) s:fun('A,bool))) (P:fun(num,bool) (f:fun('A,num) a:'A))))))))) (P:fun(num,bool) ((#nproduct:fun(fun('A,bool),fun(fun('A,num),num)) s:fun('A,bool)) f:fun('A,num))))))))))
      #|NPRODUCT_RELATED_NONEMPTY =  |- (#forall:fun(fun(fun(num,fun(num,bool)),bool),bool) (\R:fun(num,fun(num,bool)). (#forall:fun(fun(fun('A,num),bool),bool) (\f:fun('A,num). (#forall:fun(fun(fun('A,num),bool),bool) (\g:fun('A,num). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(num,bool),bool) (\m':num. (#forall:fun(fun(num,bool),bool) (\n':num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((R:fun(num,fun(num,bool)) m:num) n:num)) ((R:fun(num,fun(num,bool)) m':num) n':num))) ((R:fun(num,fun(num,bool)) ((#*:fun(num,fun(num,num)) m:num) m':num)) ((#*:fun(num,fun(num,num)) n:num) n':num)))))))))))) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) #EMPTY:fun('A,bool)))) (#forall:fun(fun('A,bool),bool) (\i:'A. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) i:'A) s:fun('A,bool))) ((R:fun(num,fun(num,bool)) (f:fun('A,num) i:'A)) (g:fun('A,num) i:'A))))))))) ((R:fun(num,fun(num,bool)) ((#nproduct:fun(fun('A,bool),fun(fun('A,num),num)) s:fun('A,bool)) f:fun('A,num))) ((#nproduct:fun(fun('A,bool),fun(fun('A,num),num)) s:fun('A,bool)) g:fun('A,num))))))))))))
      #|CONG_NPRODUCT =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(fun('A,num),bool),bool) (\f:fun('A,num). (#forall:fun(fun(fun('A,num),bool),bool) (\g:fun('A,num). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) s:fun('A,bool))) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) s:fun('A,bool))) (((#==:fun(num,fun(num,fun(fun(num,fun(num,bool)),bool))) (f:fun('A,num) x:'A)) (g:fun('A,num) x:'A)) (#num_mod:fun(num,fun(num,fun(num,bool))) n:num))))))) (((#==:fun(num,fun(num,fun(fun(num,fun(num,bool)),bool))) ((#nproduct:fun(fun('A,bool),fun(fun('A,num),num)) s:fun('A,bool)) f:fun('A,num))) ((#nproduct:fun(fun('A,bool),fun(fun('A,num),num)) s:fun('A,bool)) g:fun('A,num))) (#num_mod:fun(num,fun(num,fun(num,bool))) n:num)))))))))))
      #|NPRODUCT_CLAUSES_LEFT =  |- (#forall:fun(fun(fun(num,num),bool),bool) (\f:fun(num,num). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) m:num) n:num)) ((#=:fun(num,fun(num,bool)) ((#nproduct:fun(fun(num,bool),fun(fun(num,num),num)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) f:fun(num,num))) ((#*:fun(num,fun(num,num)) (f:fun(num,num) m:num)) ((#nproduct:fun(fun(num,bool),fun(fun(num,num),num)) ((#..:fun(num,fun(num,fun(num,bool))) ((#+:fun(num,fun(num,num)) m:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) n:num)) f:fun(num,num)))))))))))
      #|NPRODUCT_CLAUSES_RIGHT =  |- (#forall:fun(fun(fun(num,num),bool),bool) (\f:fun(num,num). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) #_0:num)) n:num)) ((#<=:fun(num,fun(num,bool)) m:num) n:num))) ((#=:fun(num,fun(num,bool)) ((#nproduct:fun(fun(num,bool),fun(fun(num,num),num)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) f:fun(num,num))) ((#*:fun(num,fun(num,num)) ((#nproduct:fun(fun(num,bool),fun(fun(num,num),num)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) ((#-:fun(num,fun(num,num)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) f:fun(num,num))) (f:fun(num,num) n:num))))))))))
      #|NPRODUCT_SUPERSET =  |- (#forall:fun(fun(fun('A,num),bool),bool) (\f:fun('A,num). (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\v:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) u:fun('A,bool)) v:fun('A,bool))) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) v:fun('A,bool))) (#~:fun(bool,bool) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) u:fun('A,bool))))) ((#=:fun(num,fun(num,bool)) (f:fun('A,num) x:'A)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))) ((#=:fun(num,fun(num,bool)) ((#nproduct:fun(fun('A,bool),fun(fun('A,num),num)) v:fun('A,bool)) f:fun('A,num))) ((#nproduct:fun(fun('A,bool),fun(fun('A,num),num)) u:fun('A,bool)) f:fun('A,num))))))))))
      #|NPRODUCT_UNIV =  |- (#forall:fun(fun(fun('A,num),bool),bool) (\f:fun('A,num). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) (((#support:fun(fun(num,fun(num,num)),fun(fun('A,num),fun(fun('A,bool),fun('A,bool)))) #*:fun(num,fun(num,num))) f:fun('A,num)) #UNIV:fun('A,bool))) s:fun('A,bool))) ((#=:fun(num,fun(num,bool)) ((#nproduct:fun(fun('A,bool),fun(fun('A,num),num)) s:fun('A,bool)) f:fun('A,num))) ((#nproduct:fun(fun('A,bool),fun(fun('A,num),num)) #UNIV:fun('A,bool)) f:fun('A,num))))))))
      #|NPRODUCT_PAIR =  |- (#forall:fun(fun(fun(num,num),bool),bool) (\f:fun(num,num). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#nproduct:fun(fun(num,bool),fun(fun(num,num),num)) ((#..:fun(num,fun(num,fun(num,bool))) ((#*:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) m:num)) ((#+:fun(num,fun(num,num)) ((#*:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) n:num)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) f:fun(num,num))) ((#nproduct:fun(fun(num,bool),fun(fun(num,num),num)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) (\i:num. ((#*:fun(num,fun(num,num)) (f:fun(num,num) ((#*:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) i:num))) (f:fun(num,num) ((#+:fun(num,fun(num,num)) ((#*:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) i:num)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))))))
      #|NPRODUCT_REFLECT =  |- (#forall:fun(fun(fun(num,num),bool),bool) (\x:fun(num,num). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#nproduct:fun(fun(num,bool),fun(fun(num,num),num)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) x:fun(num,num))) (((#COND:fun(bool,fun(num,fun(num,num))) ((#<:fun(num,fun(num,bool)) n:num) m:num)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) ((#nproduct:fun(fun(num,bool),fun(fun(num,num),num)) ((#..:fun(num,fun(num,fun(num,bool))) (#NUMERAL:fun(num,num) #_0:num)) ((#-:fun(num,fun(num,num)) n:num) m:num))) (\i:num. (x:fun(num,num) ((#-:fun(num,fun(num,num)) n:num) i:num))))))))))))
      #|NPRODUCT_DELETE =  |- (#forall:fun(fun(fun('?16,num),bool),bool) (\f:fun('?16,num). (#forall:fun(fun(fun('?16,bool),bool),bool) (\s:fun('?16,bool). (#forall:fun(fun('?16,bool),bool) (\a:'?16. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('?16,bool),bool) s:fun('?16,bool))) ((#IN:fun('?16,fun(fun('?16,bool),bool)) a:'?16) s:fun('?16,bool)))) ((#=:fun(num,fun(num,bool)) ((#*:fun(num,fun(num,num)) (f:fun('?16,num) a:'?16)) ((#nproduct:fun(fun('?16,bool),fun(fun('?16,num),num)) ((#DELETE:fun(fun('?16,bool),fun('?16,fun('?16,bool))) s:fun('?16,bool)) a:'?16)) f:fun('?16,num)))) ((#nproduct:fun(fun('?16,bool),fun(fun('?16,num),num)) s:fun('?16,bool)) f:fun('?16,num))))))))))
      #|NPRODUCT_FACT =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#nproduct:fun(fun(num,bool),fun(fun(num,num),num)) ((#..:fun(num,fun(num,fun(num,bool))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) n:num)) (\m:num. m:num))) (#FACT:fun(num,num) n:num))))
      #|NPRODUCT_DELTA =  |- (#forall:fun(fun(fun('?17,bool),bool),bool) (\s:fun('?17,bool). (#forall:fun(fun('?17,bool),bool) (\a:'?17. ((#=:fun(num,fun(num,bool)) ((#nproduct:fun(fun('?17,bool),fun(fun('?17,num),num)) s:fun('?17,bool)) (\x:'?17. (((#COND:fun(bool,fun(num,fun(num,num))) ((#=:fun('?17,fun('?17,bool)) x:'?17) a:'?17)) b:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) (((#COND:fun(bool,fun(num,fun(num,num))) ((#IN:fun('?17,fun(fun('?17,bool),bool)) a:'?17) s:fun('?17,bool))) b:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))
      #|EXP_NSUM =  |- (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(fun('A,num),bool),bool) (\n:fun('A,num). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) s:fun('A,bool))) ((#=:fun(num,fun(num,bool)) ((#EXP:fun(num,fun(num,num)) m:num) ((#nsum:fun(fun('A,bool),fun(fun('A,num),num)) s:fun('A,bool)) n:fun('A,num)))) ((#nproduct:fun(fun('A,bool),fun(fun('A,num),num)) s:fun('A,bool)) (\i:'A. ((#EXP:fun(num,fun(num,num)) m:num) (n:fun('A,num) i:'A))))))))))))
      #|HAS_SIZE_CART =  |- (#forall:fun(fun(fun(num,fun('A,bool)),bool),bool) (\P:fun(num,fun('A,bool)). (#forall:fun(fun(fun(num,num),bool),bool) (\m:fun(num,num). ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\i:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) i:num)) ((#<=:fun(num,fun(num,bool)) i:num) (#dimindex:fun(fun('N,bool),num) #UNIV:fun('N,bool))))) ((#HAS_SIZE:fun(fun('A,bool),fun(num,bool)) (#GSPEC:fun(fun('A,bool),fun('A,bool)) (\GEN%PVAR%4:'A. (#?:fun(fun('A,bool),bool) (\x:'A. (((#SETSPEC:fun('A,fun(bool,fun('A,bool))) GEN%PVAR%4:'A) ((P:fun(num,fun('A,bool)) i:num) x:'A)) x:'A)))))) (m:fun(num,num) i:num)))))) ((#HAS_SIZE:fun(fun(cart('A,'N),bool),fun(num,bool)) (#GSPEC:fun(fun(cart('A,'N),bool),fun(cart('A,'N),bool)) (\GEN%PVAR%5:cart('A,'N). (#?:fun(fun(cart('A,'N),bool),bool) (\v:cart('A,'N). (((#SETSPEC:fun(cart('A,'N),fun(bool,fun(cart('A,'N),bool))) GEN%PVAR%5:cart('A,'N)) (#forall:fun(fun(num,bool),bool) (\i:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) i:num)) ((#<=:fun(num,fun(num,bool)) i:num) (#dimindex:fun(fun('N,bool),num) #UNIV:fun('N,bool))))) ((P:fun(num,fun('A,bool)) i:num) ((#$:fun(cart('A,'N),fun(num,'A)) v:cart('A,'N)) i:num)))))) v:cart('A,'N))))))) ((#nproduct:fun(fun(num,bool),fun(fun(num,num),num)) ((#..:fun(num,fun(num,fun(num,bool))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) (#dimindex:fun(fun('N,bool),num) #UNIV:fun('N,bool)))) m:fun(num,num))))))))
      #|CARD_CART =  |- (#forall:fun(fun(fun(num,fun('A,bool)),bool),bool) (\P:fun(num,fun('A,bool)). ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\i:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) i:num)) ((#<=:fun(num,fun(num,bool)) i:num) (#dimindex:fun(fun('N,bool),num) #UNIV:fun('N,bool))))) (#FINITE:fun(fun('A,bool),bool) (#GSPEC:fun(fun('A,bool),fun('A,bool)) (\GEN%PVAR%6:'A. (#?:fun(fun('A,bool),bool) (\x:'A. (((#SETSPEC:fun('A,fun(bool,fun('A,bool))) GEN%PVAR%6:'A) ((P:fun(num,fun('A,bool)) i:num) x:'A)) x:'A)))))))))) ((#=:fun(num,fun(num,bool)) (#CARD:fun(fun(cart('A,'N),bool),num) (#GSPEC:fun(fun(cart('A,'N),bool),fun(cart('A,'N),bool)) (\GEN%PVAR%7:cart('A,'N). (#?:fun(fun(cart('A,'N),bool),bool) (\v:cart('A,'N). (((#SETSPEC:fun(cart('A,'N),fun(bool,fun(cart('A,'N),bool))) GEN%PVAR%7:cart('A,'N)) (#forall:fun(fun(num,bool),bool) (\i:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) i:num)) ((#<=:fun(num,fun(num,bool)) i:num) (#dimindex:fun(fun('N,bool),num) #UNIV:fun('N,bool))))) ((P:fun(num,fun('A,bool)) i:num) ((#$:fun(cart('A,'N),fun(num,'A)) v:cart('A,'N)) i:num)))))) v:cart('A,'N)))))))) ((#nproduct:fun(fun(num,bool),fun(fun(num,num),num)) ((#..:fun(num,fun(num,fun(num,bool))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) (#dimindex:fun(fun('N,bool),num) #UNIV:fun('N,bool)))) (\i:num. (#CARD:fun(fun('A,bool),num) (#GSPEC:fun(fun('A,bool),fun('A,bool)) (\GEN%PVAR%8:'A. (#?:fun(fun('A,bool),bool) (\x:'A. (((#SETSPEC:fun('A,fun(bool,fun('A,bool))) GEN%PVAR%8:'A) ((P:fun(num,fun('A,bool)) i:num) x:'A)) x:'A))))))))))))
      #|IPRODUCT_SUPPORT =  |- (#forall:fun(fun(fun('?18,int),bool),bool) (\f:fun('?18,int). (#forall:fun(fun(fun('?18,bool),bool),bool) (\s:fun('?18,bool). ((#=:fun(int,fun(int,bool)) ((#iproduct:fun(fun('?18,bool),fun(fun('?18,int),int)) (((#support:fun(fun(int,fun(int,int)),fun(fun('?18,int),fun(fun('?18,bool),fun('?18,bool)))) #int_mul:fun(int,fun(int,int))) f:fun('?18,int)) s:fun('?18,bool))) f:fun('?18,int))) ((#iproduct:fun(fun('?18,bool),fun(fun('?18,int),int)) s:fun('?18,bool)) f:fun('?18,int)))))))
      #|IPRODUCT_UNION =  |- (#forall:fun(fun(fun('?19,int),bool),bool) (\f:fun('?19,int). (#forall:fun(fun(fun('?19,bool),bool),bool) (\s:fun('?19,bool). (#forall:fun(fun(fun('?19,bool),bool),bool) (\t:fun('?19,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('?19,bool),bool) s:fun('?19,bool))) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('?19,bool),bool) t:fun('?19,bool))) ((#DISJOINT:fun(fun('?19,bool),fun(fun('?19,bool),bool)) s:fun('?19,bool)) t:fun('?19,bool))))) ((#=:fun(int,fun(int,bool)) ((#iproduct:fun(fun('?19,bool),fun(fun('?19,int),int)) ((#UNION:fun(fun('?19,bool),fun(fun('?19,bool),fun('?19,bool))) s:fun('?19,bool)) t:fun('?19,bool))) f:fun('?19,int))) ((#int_mul:fun(int,fun(int,int)) ((#iproduct:fun(fun('?19,bool),fun(fun('?19,int),int)) s:fun('?19,bool)) f:fun('?19,int))) ((#iproduct:fun(fun('?19,bool),fun(fun('?19,int),int)) t:fun('?19,bool)) f:fun('?19,int)))))))))))
      #|IPRODUCT_IMAGE =  |- (#forall:fun(fun(fun('?20,'?21),bool),bool) (\f:fun('?20,'?21). (#forall:fun(fun(fun('?21,int),bool),bool) (\g:fun('?21,int). (#forall:fun(fun(fun('?20,bool),bool),bool) (\s:fun('?20,bool). ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun('?20,bool),bool) (\x:'?20. (#forall:fun(fun('?20,bool),bool) (\y:'?20. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('?20,fun(fun('?20,bool),bool)) x:'?20) s:fun('?20,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('?20,fun(fun('?20,bool),bool)) y:'?20) s:fun('?20,bool))) ((#=:fun('?21,fun('?21,bool)) (f:fun('?20,'?21) x:'?20)) (f:fun('?20,'?21) y:'?20))))) ((#=:fun('?20,fun('?20,bool)) x:'?20) y:'?20))))))) ((#=:fun(int,fun(int,bool)) ((#iproduct:fun(fun('?21,bool),fun(fun('?21,int),int)) ((#IMAGE:fun(fun('?20,'?21),fun(fun('?20,bool),fun('?21,bool))) f:fun('?20,'?21)) s:fun('?20,bool))) g:fun('?21,int))) ((#iproduct:fun(fun('?20,bool),fun(fun('?20,int),int)) s:fun('?20,bool)) ((#o:fun(fun('?21,int),fun(fun('?20,'?21),fun('?20,int))) g:fun('?21,int)) f:fun('?20,'?21)))))))))))
      #|IPRODUCT_INJECTION =  |- (#forall:fun(fun(fun('?22,int),bool),bool) (\f:fun('?22,int). (#forall:fun(fun(fun('?22,'?22),bool),bool) (\p:fun('?22,'?22). (#forall:fun(fun(fun('?22,bool),bool),bool) (\s:fun('?22,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('?22,bool),bool) s:fun('?22,bool))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('?22,bool),bool) (\x:'?22. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('?22,fun(fun('?22,bool),bool)) x:'?22) s:fun('?22,bool))) ((#IN:fun('?22,fun(fun('?22,bool),bool)) (p:fun('?22,'?22) x:'?22)) s:fun('?22,bool)))))) (#forall:fun(fun('?22,bool),bool) (\x:'?22. (#forall:fun(fun('?22,bool),bool) (\y:'?22. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('?22,fun(fun('?22,bool),bool)) x:'?22) s:fun('?22,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('?22,fun(fun('?22,bool),bool)) y:'?22) s:fun('?22,bool))) ((#=:fun('?22,fun('?22,bool)) (p:fun('?22,'?22) x:'?22)) (p:fun('?22,'?22) y:'?22))))) ((#=:fun('?22,fun('?22,bool)) x:'?22) y:'?22))))))))) ((#=:fun(int,fun(int,bool)) ((#iproduct:fun(fun('?22,bool),fun(fun('?22,int),int)) s:fun('?22,bool)) ((#o:fun(fun('?22,int),fun(fun('?22,'?22),fun('?22,int))) f:fun('?22,int)) p:fun('?22,'?22)))) ((#iproduct:fun(fun('?22,bool),fun(fun('?22,int),int)) s:fun('?22,bool)) f:fun('?22,int))))))))))
      #|IPRODUCT_ADD_SPLIT =  |- (#forall:fun(fun(fun(num,int),bool),bool) (\f:fun(num,int). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(num,bool),bool) (\p:num. ((#==>:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) m:num) ((#+:fun(num,fun(num,num)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#=:fun(int,fun(int,bool)) ((#iproduct:fun(fun(num,bool),fun(fun(num,int),int)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) ((#+:fun(num,fun(num,num)) n:num) p:num))) f:fun(num,int))) ((#int_mul:fun(int,fun(int,int)) ((#iproduct:fun(fun(num,bool),fun(fun(num,int),int)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) f:fun(num,int))) ((#iproduct:fun(fun(num,bool),fun(fun(num,int),int)) ((#..:fun(num,fun(num,fun(num,bool))) ((#+:fun(num,fun(num,num)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) ((#+:fun(num,fun(num,num)) n:num) p:num))) f:fun(num,int)))))))))))))
      #|IPRODUCT_POS_LE =  |- (#forall:fun(fun(fun('?23,int),bool),bool) (\f:fun('?23,int). (#forall:fun(fun(fun('?23,bool),bool),bool) (\s:fun('?23,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('?23,bool),bool) s:fun('?23,bool))) (#forall:fun(fun('?23,bool),bool) (\x:'?23. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('?23,fun(fun('?23,bool),bool)) x:'?23) s:fun('?23,bool))) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) (f:fun('?23,int) x:'?23))))))) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) ((#iproduct:fun(fun('?23,bool),fun(fun('?23,int),int)) s:fun('?23,bool)) f:fun('?23,int))))))))
      #|IPRODUCT_POS_LE_NUMSEG =  |- (#forall:fun(fun(fun(num,int),bool),bool) (\f:fun(num,int). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\x:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) m:num) x:num)) ((#<=:fun(num,fun(num,bool)) x:num) n:num))) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) (f:fun(num,int) x:num)))))) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) ((#iproduct:fun(fun(num,bool),fun(fun(num,int),int)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) f:fun(num,int))))))))))
      #|IPRODUCT_POS_LT =  |- (#forall:fun(fun(fun('?24,int),bool),bool) (\f:fun('?24,int). (#forall:fun(fun(fun('?24,bool),bool),bool) (\s:fun('?24,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('?24,bool),bool) s:fun('?24,bool))) (#forall:fun(fun('?24,bool),bool) (\x:'?24. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('?24,fun(fun('?24,bool),bool)) x:'?24) s:fun('?24,bool))) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) (f:fun('?24,int) x:'?24))))))) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) ((#iproduct:fun(fun('?24,bool),fun(fun('?24,int),int)) s:fun('?24,bool)) f:fun('?24,int))))))))
      #|IPRODUCT_POS_LT_NUMSEG =  |- (#forall:fun(fun(fun(num,int),bool),bool) (\f:fun(num,int). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\x:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) m:num) x:num)) ((#<=:fun(num,fun(num,bool)) x:num) n:num))) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) (f:fun(num,int) x:num)))))) ((#int_lt:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) ((#iproduct:fun(fun(num,bool),fun(fun(num,int),int)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) f:fun(num,int))))))))))
      #|IPRODUCT_OFFSET =  |- (#forall:fun(fun(fun(num,int),bool),bool) (\f:fun(num,int). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\p:num. ((#=:fun(int,fun(int,bool)) ((#iproduct:fun(fun(num,bool),fun(fun(num,int),int)) ((#..:fun(num,fun(num,fun(num,bool))) ((#+:fun(num,fun(num,num)) m:num) p:num)) ((#+:fun(num,fun(num,num)) n:num) p:num))) f:fun(num,int))) ((#iproduct:fun(fun(num,bool),fun(fun(num,int),int)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) (\i:num. (f:fun(num,int) ((#+:fun(num,fun(num,num)) i:num) p:num)))))))))))
      #|IPRODUCT_SING =  |- (#forall:fun(fun(fun('?25,int),bool),bool) (\f:fun('?25,int). (#forall:fun(fun('?25,bool),bool) (\x:'?25. ((#=:fun(int,fun(int,bool)) ((#iproduct:fun(fun('?25,bool),fun(fun('?25,int),int)) ((#INSERT:fun('?25,fun(fun('?25,bool),fun('?25,bool))) x:'?25) #EMPTY:fun('?25,bool))) f:fun('?25,int))) (f:fun('?25,int) x:'?25))))))
      #|IPRODUCT_SING_NUMSEG =  |- (#forall:fun(fun(fun(num,int),bool),bool) (\f:fun(num,int). (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(int,fun(int,bool)) ((#iproduct:fun(fun(num,bool),fun(fun(num,int),int)) ((#..:fun(num,fun(num,fun(num,bool))) n:num) n:num)) f:fun(num,int))) (f:fun(num,int) n:num))))))
      #|IPRODUCT_CLAUSES_NUMSEG =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. ((#=:fun(int,fun(int,bool)) ((#iproduct:fun(fun(num,bool),fun(fun(num,int),int)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) (#NUMERAL:fun(num,num) #_0:num))) f:fun(num,int))) (((#COND:fun(bool,fun(int,fun(int,int))) ((#=:fun(num,fun(num,bool)) m:num) (#NUMERAL:fun(num,num) #_0:num))) (f:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(int,fun(int,bool)) ((#iproduct:fun(fun(num,bool),fun(fun(num,int),int)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) (#SUC:fun(num,num) n:num))) f:fun(num,int))) (((#COND:fun(bool,fun(int,fun(int,int))) ((#<=:fun(num,fun(num,bool)) m:num) (#SUC:fun(num,num) n:num))) ((#int_mul:fun(int,fun(int,int)) ((#iproduct:fun(fun(num,bool),fun(fun(num,int),int)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) f:fun(num,int))) (f:fun(num,int) (#SUC:fun(num,num) n:num)))) ((#iproduct:fun(fun(num,bool),fun(fun(num,int),int)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) f:fun(num,int)))))))))
      #|IPRODUCT_EQ =  |- (#forall:fun(fun(fun('?26,int),bool),bool) (\f:fun('?26,int). (#forall:fun(fun(fun('?26,int),bool),bool) (\g:fun('?26,int). (#forall:fun(fun(fun('?26,bool),bool),bool) (\s:fun('?26,bool). ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun('?26,bool),bool) (\x:'?26. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('?26,fun(fun('?26,bool),bool)) x:'?26) s:fun('?26,bool))) ((#=:fun(int,fun(int,bool)) (f:fun('?26,int) x:'?26)) (g:fun('?26,int) x:'?26)))))) ((#=:fun(int,fun(int,bool)) ((#iproduct:fun(fun('?26,bool),fun(fun('?26,int),int)) s:fun('?26,bool)) f:fun('?26,int))) ((#iproduct:fun(fun('?26,bool),fun(fun('?26,int),int)) s:fun('?26,bool)) g:fun('?26,int))))))))))
      #|IPRODUCT_EQ_NUMSEG =  |- (#forall:fun(fun(fun(num,int),bool),bool) (\f:fun(num,int). (#forall:fun(fun(fun(num,int),bool),bool) (\g:fun(num,int). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\i:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) m:num) i:num)) ((#<=:fun(num,fun(num,bool)) i:num) n:num))) ((#=:fun(int,fun(int,bool)) (f:fun(num,int) i:num)) (g:fun(num,int) i:num)))))) ((#=:fun(int,fun(int,bool)) ((#iproduct:fun(fun(num,bool),fun(fun(num,int),int)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) f:fun(num,int))) ((#iproduct:fun(fun(num,bool),fun(fun(num,int),int)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) g:fun(num,int))))))))))))
      #|IPRODUCT_EQ_0 =  |- (#forall:fun(fun(fun('?27,int),bool),bool) (\f:fun('?27,int). (#forall:fun(fun(fun('?27,bool),bool),bool) (\s:fun('?27,bool). ((#==>:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('?27,bool),bool) s:fun('?27,bool))) ((#=:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) ((#iproduct:fun(fun('?27,bool),fun(fun('?27,int),int)) s:fun('?27,bool)) f:fun('?27,int))) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) (#?:fun(fun('?27,bool),bool) (\x:'?27. ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('?27,fun(fun('?27,bool),bool)) x:'?27) s:fun('?27,bool))) ((#=:fun(int,fun(int,bool)) (f:fun('?27,int) x:'?27)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))))))))))))
      #|IPRODUCT_EQ_0_NUMSEG =  |- (#forall:fun(fun(fun(num,int),bool),bool) (\f:fun(num,int). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) ((#iproduct:fun(fun(num,bool),fun(fun(num,int),int)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) f:fun(num,int))) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))) (#?:fun(fun(num,bool),bool) (\x:num. ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) m:num) x:num)) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) x:num) n:num)) ((#=:fun(int,fun(int,bool)) (f:fun(num,int) x:num)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))))))))))))))
      #|IPRODUCT_RESTRICT =  |- (#forall:fun(fun(fun('?28,int),bool),bool) (\f:fun('?28,int). (#forall:fun(fun(fun('?28,bool),bool),bool) (\s:fun('?28,bool). ((#==>:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('?28,bool),bool) s:fun('?28,bool))) ((#=:fun(int,fun(int,bool)) ((#iproduct:fun(fun('?28,bool),fun(fun('?28,int),int)) s:fun('?28,bool)) (\i:'?28. (((#COND:fun(bool,fun(int,fun(int,int))) ((#IN:fun('?28,fun(fun('?28,bool),bool)) i:'?28) s:fun('?28,bool))) (f:fun('?28,int) i:'?28)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#iproduct:fun(fun('?28,bool),fun(fun('?28,int),int)) s:fun('?28,bool)) f:fun('?28,int))))))))
      #|IPRODUCT_RESTRICT_SET =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\P:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,int),bool),bool) (\f:fun('A,int). ((#=:fun(int,fun(int,bool)) ((#iproduct:fun(fun('A,bool),fun(fun('A,int),int)) (#GSPEC:fun(fun('A,bool),fun('A,bool)) (\GEN%PVAR%9:'A. (#?:fun(fun('A,bool),bool) (\i:'A. (((#SETSPEC:fun('A,fun(bool,fun('A,bool))) GEN%PVAR%9:'A) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) i:'A) s:fun('A,bool))) (P:fun('A,bool) i:'A))) i:'A)))))) f:fun('A,int))) ((#iproduct:fun(fun('A,bool),fun(fun('A,int),int)) s:fun('A,bool)) (\i:'A. (((#COND:fun(bool,fun(int,fun(int,int))) (P:fun('A,bool) i:'A)) (f:fun('A,int) i:'A)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))))))
      #|IPRODUCT_LE =  |- (#forall:fun(fun(fun('?29,int),bool),bool) (\f:fun('?29,int). (#forall:fun(fun(fun('?29,bool),bool),bool) (\s:fun('?29,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('?29,bool),bool) s:fun('?29,bool))) (#forall:fun(fun('?29,bool),bool) (\x:'?29. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('?29,fun(fun('?29,bool),bool)) x:'?29) s:fun('?29,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) (f:fun('?29,int) x:'?29))) ((#int_le:fun(int,fun(int,bool)) (f:fun('?29,int) x:'?29)) (g:fun('?29,int) x:'?29)))))))) ((#int_le:fun(int,fun(int,bool)) ((#iproduct:fun(fun('?29,bool),fun(fun('?29,int),int)) s:fun('?29,bool)) f:fun('?29,int))) ((#iproduct:fun(fun('?29,bool),fun(fun('?29,int),int)) s:fun('?29,bool)) g:fun('?29,int))))))))
      #|IPRODUCT_LE_NUMSEG =  |- (#forall:fun(fun(fun(num,int),bool),bool) (\f:fun(num,int). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\i:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) m:num) i:num)) ((#<=:fun(num,fun(num,bool)) i:num) n:num))) ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) (f:fun(num,int) i:num))) ((#int_le:fun(int,fun(int,bool)) (f:fun(num,int) i:num)) (g:fun(num,int) i:num))))))) ((#int_le:fun(int,fun(int,bool)) ((#iproduct:fun(fun(num,bool),fun(fun(num,int),int)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) f:fun(num,int))) ((#iproduct:fun(fun(num,bool),fun(fun(num,int),int)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) g:fun(num,int))))))))))
      #|IPRODUCT_EQ_1 =  |- (#forall:fun(fun(fun('A,int),bool),bool) (\f:fun('A,int). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) s:fun('A,bool))) ((#=:fun(int,fun(int,bool)) (f:fun('A,int) x:'A)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))) ((#=:fun(int,fun(int,bool)) ((#iproduct:fun(fun('A,bool),fun(fun('A,int),int)) s:fun('A,bool)) f:fun('A,int))) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))
      #|IPRODUCT_EQ_1_NUMSEG =  |- (#forall:fun(fun(fun(num,int),bool),bool) (\f:fun(num,int). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\i:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) m:num) i:num)) ((#<=:fun(num,fun(num,bool)) i:num) n:num))) ((#=:fun(int,fun(int,bool)) (f:fun(num,int) i:num)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))) ((#=:fun(int,fun(int,bool)) ((#iproduct:fun(fun(num,bool),fun(fun(num,int),int)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) f:fun(num,int))) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))))
      #|IPRODUCT_MUL_GEN =  |- (#forall:fun(fun(fun('?30,int),bool),bool) (\f:fun('?30,int). (#forall:fun(fun(fun('?30,int),bool),bool) (\g:fun('?30,int). (#forall:fun(fun(fun('?30,bool),bool),bool) (\s:fun('?30,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('?30,bool),bool) (#GSPEC:fun(fun('?30,bool),fun('?30,bool)) (\GEN%PVAR%10:'?30. (#?:fun(fun('?30,bool),bool) (\x:'?30. (((#SETSPEC:fun('?30,fun(bool,fun('?30,bool))) GEN%PVAR%10:'?30) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('?30,fun(fun('?30,bool),bool)) x:'?30) s:fun('?30,bool))) (#~:fun(bool,bool) ((#=:fun(int,fun(int,bool)) (f:fun('?30,int) x:'?30)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) x:'?30))))))) (#FINITE:fun(fun('?30,bool),bool) (#GSPEC:fun(fun('?30,bool),fun('?30,bool)) (\GEN%PVAR%11:'?30. (#?:fun(fun('?30,bool),bool) (\x:'?30. (((#SETSPEC:fun('?30,fun(bool,fun('?30,bool))) GEN%PVAR%11:'?30) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('?30,fun(fun('?30,bool),bool)) x:'?30) s:fun('?30,bool))) (#~:fun(bool,bool) ((#=:fun(int,fun(int,bool)) (g:fun('?30,int) x:'?30)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) x:'?30)))))))) ((#=:fun(int,fun(int,bool)) ((#iproduct:fun(fun('?30,bool),fun(fun('?30,int),int)) s:fun('?30,bool)) (\x:'?30. ((#int_mul:fun(int,fun(int,int)) (f:fun('?30,int) x:'?30)) (g:fun('?30,int) x:'?30))))) ((#int_mul:fun(int,fun(int,int)) ((#iproduct:fun(fun('?30,bool),fun(fun('?30,int),int)) s:fun('?30,bool)) f:fun('?30,int))) ((#iproduct:fun(fun('?30,bool),fun(fun('?30,int),int)) s:fun('?30,bool)) g:fun('?30,int)))))))))))
      #|IPRODUCT_MUL =  |- (#forall:fun(fun(fun('?31,int),bool),bool) (\f:fun('?31,int). (#forall:fun(fun(fun('?31,int),bool),bool) (\g:fun('?31,int). (#forall:fun(fun(fun('?31,bool),bool),bool) (\s:fun('?31,bool). ((#==>:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('?31,bool),bool) s:fun('?31,bool))) ((#=:fun(int,fun(int,bool)) ((#iproduct:fun(fun('?31,bool),fun(fun('?31,int),int)) s:fun('?31,bool)) (\x:'?31. ((#int_mul:fun(int,fun(int,int)) (f:fun('?31,int) x:'?31)) (g:fun('?31,int) x:'?31))))) ((#int_mul:fun(int,fun(int,int)) ((#iproduct:fun(fun('?31,bool),fun(fun('?31,int),int)) s:fun('?31,bool)) f:fun('?31,int))) ((#iproduct:fun(fun('?31,bool),fun(fun('?31,int),int)) s:fun('?31,bool)) g:fun('?31,int)))))))))))
      #|IPRODUCT_MUL_NUMSEG =  |- (#forall:fun(fun(fun(num,int),bool),bool) (\f:fun(num,int). (#forall:fun(fun(fun(num,int),bool),bool) (\g:fun(num,int). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(int,fun(int,bool)) ((#iproduct:fun(fun(num,bool),fun(fun(num,int),int)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) (\x:num. ((#int_mul:fun(int,fun(int,int)) (f:fun(num,int) x:num)) (g:fun(num,int) x:num))))) ((#int_mul:fun(int,fun(int,int)) ((#iproduct:fun(fun(num,bool),fun(fun(num,int),int)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) f:fun(num,int))) ((#iproduct:fun(fun(num,bool),fun(fun(num,int),int)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) g:fun(num,int))))))))))))
      #|IPRODUCT_CONST =  |- (#forall:fun(fun(int,bool),bool) (\c:int. (#forall:fun(fun(fun('?32,bool),bool),bool) (\s:fun('?32,bool). ((#==>:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('?32,bool),bool) s:fun('?32,bool))) ((#=:fun(int,fun(int,bool)) ((#iproduct:fun(fun('?32,bool),fun(fun('?32,int),int)) s:fun('?32,bool)) (\x:'?32. c:int))) ((#int_pow:fun(int,fun(num,int)) c:int) (#CARD:fun(fun('?32,bool),num) s:fun('?32,bool)))))))))
      #|IPRODUCT_CONST_NUMSEG =  |- (#forall:fun(fun(int,bool),bool) (\c:int. (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(int,fun(int,bool)) ((#iproduct:fun(fun(num,bool),fun(fun(num,int),int)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) (\x:num. c:int))) ((#int_pow:fun(int,fun(num,int)) c:int) ((#-:fun(num,fun(num,num)) ((#+:fun(num,fun(num,num)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) m:num)))))))))
      #|IPRODUCT_CONST_NUMSEG_1 =  |- (#forall:fun(fun(int,bool),bool) (\c:int. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(int,fun(int,bool)) ((#iproduct:fun(fun(num,bool),fun(fun(num,int),int)) ((#..:fun(num,fun(num,fun(num,bool))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) n:num)) (\x:num. c:int))) ((#int_pow:fun(int,fun(num,int)) c:int) n:num))))))
      #|IPRODUCT_NEG =  |- (#forall:fun(fun(fun('A,int),bool),bool) (\f:fun('A,int). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) s:fun('A,bool))) ((#=:fun(int,fun(int,bool)) ((#iproduct:fun(fun('A,bool),fun(fun('A,int),int)) s:fun('A,bool)) (\i:'A. (#int_neg:fun(int,int) (f:fun('A,int) i:'A))))) ((#int_mul:fun(int,fun(int,int)) ((#int_pow:fun(int,fun(num,int)) (#int_neg:fun(int,int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) (#CARD:fun(fun('A,bool),num) s:fun('A,bool)))) ((#iproduct:fun(fun('A,bool),fun(fun('A,int),int)) s:fun('A,bool)) f:fun('A,int)))))))))
      #|IPRODUCT_NEG_NUMSEG =  |- (#forall:fun(fun(fun(num,int),bool),bool) (\f:fun(num,int). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(int,fun(int,bool)) ((#iproduct:fun(fun(num,bool),fun(fun(num,int),int)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) (\i:num. (#int_neg:fun(int,int) (f:fun(num,int) i:num))))) ((#int_mul:fun(int,fun(int,int)) ((#int_pow:fun(int,fun(num,int)) (#int_neg:fun(int,int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#-:fun(num,fun(num,num)) ((#+:fun(num,fun(num,num)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) m:num))) ((#iproduct:fun(fun(num,bool),fun(fun(num,int),int)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) f:fun(num,int))))))))))
      #|IPRODUCT_NEG_NUMSEG_1 =  |- (#forall:fun(fun(fun(num,int),bool),bool) (\f:fun(num,int). (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(int,fun(int,bool)) ((#iproduct:fun(fun(num,bool),fun(fun(num,int),int)) ((#..:fun(num,fun(num,fun(num,bool))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) n:num)) (\i:num. (#int_neg:fun(int,int) (f:fun(num,int) i:num))))) ((#int_mul:fun(int,fun(int,int)) ((#int_pow:fun(int,fun(num,int)) (#int_neg:fun(int,int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) n:num)) ((#iproduct:fun(fun(num,bool),fun(fun(num,int),int)) ((#..:fun(num,fun(num,fun(num,bool))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) n:num)) f:fun(num,int))))))))
      #|IPRODUCT_ONE =  |- (#forall:fun(fun(fun('?33,bool),bool),bool) (\s:fun('?33,bool). ((#=:fun(int,fun(int,bool)) ((#iproduct:fun(fun('?33,bool),fun(fun('?33,int),int)) s:fun('?33,bool)) (\n:'?33. (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))
      #|IPRODUCT_LE_1 =  |- (#forall:fun(fun(fun('?34,int),bool),bool) (\f:fun('?34,int). (#forall:fun(fun(fun('?34,bool),bool),bool) (\s:fun('?34,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('?34,bool),bool) s:fun('?34,bool))) (#forall:fun(fun('?34,bool),bool) (\x:'?34. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('?34,fun(fun('?34,bool),bool)) x:'?34) s:fun('?34,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) (f:fun('?34,int) x:'?34))) ((#int_le:fun(int,fun(int,bool)) (f:fun('?34,int) x:'?34)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))) ((#int_le:fun(int,fun(int,bool)) ((#iproduct:fun(fun('?34,bool),fun(fun('?34,int),int)) s:fun('?34,bool)) f:fun('?34,int))) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))
      #|IPRODUCT_ABS =  |- (#forall:fun(fun(fun('?35,int),bool),bool) (\f:fun('?35,int). (#forall:fun(fun(fun('?35,bool),bool),bool) (\s:fun('?35,bool). ((#==>:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('?35,bool),bool) s:fun('?35,bool))) ((#=:fun(int,fun(int,bool)) ((#iproduct:fun(fun('?35,bool),fun(fun('?35,int),int)) s:fun('?35,bool)) (\x:'?35. (#int_abs:fun(int,int) (f:fun('?35,int) x:'?35))))) (#int_abs:fun(int,int) ((#iproduct:fun(fun('?35,bool),fun(fun('?35,int),int)) s:fun('?35,bool)) f:fun('?35,int)))))))))
      #|IPRODUCT_CLOSED =  |- (#forall:fun(fun(fun(int,bool),bool),bool) (\P:fun(int,bool). (#forall:fun(fun(fun('A,int),bool),bool) (\f:fun('A,int). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P:fun(int,bool) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P:fun(int,bool) x:int)) (P:fun(int,bool) y:int))) (P:fun(int,bool) ((#int_mul:fun(int,fun(int,int)) x:int) y:int)))))))) (#forall:fun(fun('A,bool),bool) (\a:'A. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) a:'A) s:fun('A,bool))) (P:fun(int,bool) (f:fun('A,int) a:'A)))))))) (P:fun(int,bool) ((#iproduct:fun(fun('A,bool),fun(fun('A,int),int)) s:fun('A,bool)) f:fun('A,int))))))))))
      #|IPRODUCT_RELATED =  |- (#forall:fun(fun(fun(int,fun(int,bool)),bool),bool) (\R:fun(int,fun(int,bool)). (#forall:fun(fun(fun('A,int),bool),bool) (\f:fun('A,int). (#forall:fun(fun(fun('A,int),bool),bool) (\g:fun('A,int). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((R:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. (#forall:fun(fun(int,bool),bool) (\m':int. (#forall:fun(fun(int,bool),bool) (\n':int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((R:fun(int,fun(int,bool)) m:int) n:int)) ((R:fun(int,fun(int,bool)) m':int) n':int))) ((R:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) m:int) m':int)) ((#int_mul:fun(int,fun(int,int)) n:int) n':int)))))))))))) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) s:fun('A,bool))) (#forall:fun(fun('A,bool),bool) (\i:'A. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) i:'A) s:fun('A,bool))) ((R:fun(int,fun(int,bool)) (f:fun('A,int) i:'A)) (g:fun('A,int) i:'A))))))))) ((R:fun(int,fun(int,bool)) ((#iproduct:fun(fun('A,bool),fun(fun('A,int),int)) s:fun('A,bool)) f:fun('A,int))) ((#iproduct:fun(fun('A,bool),fun(fun('A,int),int)) s:fun('A,bool)) g:fun('A,int))))))))))))
      #|IPRODUCT_CLOSED_NONEMPTY =  |- (#forall:fun(fun(fun(int,bool),bool),bool) (\P:fun(int,bool). (#forall:fun(fun(fun('A,int),bool),bool) (\f:fun('A,int). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) #EMPTY:fun('A,bool)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P:fun(int,bool) x:int)) (P:fun(int,bool) y:int))) (P:fun(int,bool) ((#int_mul:fun(int,fun(int,int)) x:int) y:int)))))))) (#forall:fun(fun('A,bool),bool) (\a:'A. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) a:'A) s:fun('A,bool))) (P:fun(int,bool) (f:fun('A,int) a:'A))))))))) (P:fun(int,bool) ((#iproduct:fun(fun('A,bool),fun(fun('A,int),int)) s:fun('A,bool)) f:fun('A,int))))))))))
      #|IPRODUCT_RELATED_NONEMPTY =  |- (#forall:fun(fun(fun(int,fun(int,bool)),bool),bool) (\R:fun(int,fun(int,bool)). (#forall:fun(fun(fun('A,int),bool),bool) (\f:fun('A,int). (#forall:fun(fun(fun('A,int),bool),bool) (\g:fun('A,int). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. (#forall:fun(fun(int,bool),bool) (\m':int. (#forall:fun(fun(int,bool),bool) (\n':int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((R:fun(int,fun(int,bool)) m:int) n:int)) ((R:fun(int,fun(int,bool)) m':int) n':int))) ((R:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) m:int) m':int)) ((#int_mul:fun(int,fun(int,int)) n:int) n':int)))))))))))) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) #EMPTY:fun('A,bool)))) (#forall:fun(fun('A,bool),bool) (\i:'A. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) i:'A) s:fun('A,bool))) ((R:fun(int,fun(int,bool)) (f:fun('A,int) i:'A)) (g:fun('A,int) i:'A))))))))) ((R:fun(int,fun(int,bool)) ((#iproduct:fun(fun('A,bool),fun(fun('A,int),int)) s:fun('A,bool)) f:fun('A,int))) ((#iproduct:fun(fun('A,bool),fun(fun('A,int),int)) s:fun('A,bool)) g:fun('A,int))))))))))))
      #|IPRODUCT_CLAUSES_LEFT =  |- (#forall:fun(fun(fun(num,int),bool),bool) (\f:fun(num,int). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) m:num) n:num)) ((#=:fun(int,fun(int,bool)) ((#iproduct:fun(fun(num,bool),fun(fun(num,int),int)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) f:fun(num,int))) ((#int_mul:fun(int,fun(int,int)) (f:fun(num,int) m:num)) ((#iproduct:fun(fun(num,bool),fun(fun(num,int),int)) ((#..:fun(num,fun(num,fun(num,bool))) ((#+:fun(num,fun(num,num)) m:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) n:num)) f:fun(num,int)))))))))))
      #|IPRODUCT_CLAUSES_RIGHT =  |- (#forall:fun(fun(fun(num,int),bool),bool) (\f:fun(num,int). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) #_0:num)) n:num)) ((#<=:fun(num,fun(num,bool)) m:num) n:num))) ((#=:fun(int,fun(int,bool)) ((#iproduct:fun(fun(num,bool),fun(fun(num,int),int)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) f:fun(num,int))) ((#int_mul:fun(int,fun(int,int)) ((#iproduct:fun(fun(num,bool),fun(fun(num,int),int)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) ((#-:fun(num,fun(num,num)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) f:fun(num,int))) (f:fun(num,int) n:num))))))))))
      #|INT_OF_NUM_NPRODUCT =  |- (#forall:fun(fun(fun('A,num),bool),bool) (\f:fun('A,num). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) s:fun('A,bool))) ((#=:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) ((#nproduct:fun(fun('A,bool),fun(fun('A,num),num)) s:fun('A,bool)) f:fun('A,num)))) ((#iproduct:fun(fun('A,bool),fun(fun('A,int),int)) s:fun('A,bool)) (\x:'A. (#int_of_num:fun(num,int) (f:fun('A,num) x:'A))))))))))
      #|IPRODUCT_SUPERSET =  |- (#forall:fun(fun(fun('A,int),bool),bool) (\f:fun('A,int). (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\v:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) u:fun('A,bool)) v:fun('A,bool))) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) v:fun('A,bool))) (#~:fun(bool,bool) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) u:fun('A,bool))))) ((#=:fun(int,fun(int,bool)) (f:fun('A,int) x:'A)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))) ((#=:fun(int,fun(int,bool)) ((#iproduct:fun(fun('A,bool),fun(fun('A,int),int)) v:fun('A,bool)) f:fun('A,int))) ((#iproduct:fun(fun('A,bool),fun(fun('A,int),int)) u:fun('A,bool)) f:fun('A,int))))))))))
      #|IPRODUCT_UNIV =  |- (#forall:fun(fun(fun('A,int),bool),bool) (\f:fun('A,int). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) (((#support:fun(fun(int,fun(int,int)),fun(fun('A,int),fun(fun('A,bool),fun('A,bool)))) #int_mul:fun(int,fun(int,int))) f:fun('A,int)) #UNIV:fun('A,bool))) s:fun('A,bool))) ((#=:fun(int,fun(int,bool)) ((#iproduct:fun(fun('A,bool),fun(fun('A,int),int)) s:fun('A,bool)) f:fun('A,int))) ((#iproduct:fun(fun('A,bool),fun(fun('A,int),int)) #UNIV:fun('A,bool)) f:fun('A,int))))))))
      #|IPRODUCT_PAIR =  |- (#forall:fun(fun(fun(num,int),bool),bool) (\f:fun(num,int). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(int,fun(int,bool)) ((#iproduct:fun(fun(num,bool),fun(fun(num,int),int)) ((#..:fun(num,fun(num,fun(num,bool))) ((#*:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) m:num)) ((#+:fun(num,fun(num,num)) ((#*:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) n:num)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) f:fun(num,int))) ((#iproduct:fun(fun(num,bool),fun(fun(num,int),int)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) (\i:num. ((#int_mul:fun(int,fun(int,int)) (f:fun(num,int) ((#*:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) i:num))) (f:fun(num,int) ((#+:fun(num,fun(num,num)) ((#*:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) i:num)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))))))
      #|IPRODUCT_REFLECT =  |- (#forall:fun(fun(fun(num,int),bool),bool) (\x:fun(num,int). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(int,fun(int,bool)) ((#iproduct:fun(fun(num,bool),fun(fun(num,int),int)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) x:fun(num,int))) (((#COND:fun(bool,fun(int,fun(int,int))) ((#<:fun(num,fun(num,bool)) n:num) m:num)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) ((#iproduct:fun(fun(num,bool),fun(fun(num,int),int)) ((#..:fun(num,fun(num,fun(num,bool))) (#NUMERAL:fun(num,num) #_0:num)) ((#-:fun(num,fun(num,num)) n:num) m:num))) (\i:num. (x:fun(num,int) ((#-:fun(num,fun(num,num)) n:num) i:num))))))))))))
      #|IPRODUCT_DELETE =  |- (#forall:fun(fun(fun('?36,int),bool),bool) (\f:fun('?36,int). (#forall:fun(fun(fun('?36,bool),bool),bool) (\s:fun('?36,bool). (#forall:fun(fun('?36,bool),bool) (\a:'?36. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('?36,bool),bool) s:fun('?36,bool))) ((#IN:fun('?36,fun(fun('?36,bool),bool)) a:'?36) s:fun('?36,bool)))) ((#=:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) (f:fun('?36,int) a:'?36)) ((#iproduct:fun(fun('?36,bool),fun(fun('?36,int),int)) ((#DELETE:fun(fun('?36,bool),fun('?36,fun('?36,bool))) s:fun('?36,bool)) a:'?36)) f:fun('?36,int)))) ((#iproduct:fun(fun('?36,bool),fun(fun('?36,int),int)) s:fun('?36,bool)) f:fun('?36,int))))))))))
      #|IPRODUCT_DELTA =  |- (#forall:fun(fun(fun('?37,bool),bool),bool) (\s:fun('?37,bool). (#forall:fun(fun('?37,bool),bool) (\a:'?37. ((#=:fun(int,fun(int,bool)) ((#iproduct:fun(fun('?37,bool),fun(fun('?37,int),int)) s:fun('?37,bool)) (\x:'?37. (((#COND:fun(bool,fun(int,fun(int,int))) ((#=:fun('?37,fun('?37,bool)) x:'?37) a:'?37)) b:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) (((#COND:fun(bool,fun(int,fun(int,int))) ((#IN:fun('?37,fun(fun('?37,bool),bool)) a:'?37) s:fun('?37,bool))) b:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))
      #|INT_POW_NSUM =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(fun('A,num),bool),bool) (\n:fun('A,num). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) s:fun('A,bool))) ((#=:fun(int,fun(int,bool)) ((#int_pow:fun(int,fun(num,int)) x:int) ((#nsum:fun(fun('A,bool),fun(fun('A,num),num)) s:fun('A,bool)) n:fun('A,num)))) ((#iproduct:fun(fun('A,bool),fun(fun('A,int),int)) s:fun('A,bool)) (\i:'A. ((#int_pow:fun(int,fun(num,int)) x:int) (n:fun('A,num) i:'A))))))))))))
      #|PRODUCT_SUPPORT =  |- (#forall:fun(fun(fun('?38,real),bool),bool) (\f:fun('?38,real). (#forall:fun(fun(fun('?38,bool),bool),bool) (\s:fun('?38,bool). ((#=:fun(real,fun(real,bool)) ((#product:fun(fun('?38,bool),fun(fun('?38,real),real)) (((#support:fun(fun(real,fun(real,real)),fun(fun('?38,real),fun(fun('?38,bool),fun('?38,bool)))) #real_mul:fun(real,fun(real,real))) f:fun('?38,real)) s:fun('?38,bool))) f:fun('?38,real))) ((#product:fun(fun('?38,bool),fun(fun('?38,real),real)) s:fun('?38,bool)) f:fun('?38,real)))))))
      #|PRODUCT_UNION =  |- (#forall:fun(fun(fun('?39,real),bool),bool) (\f:fun('?39,real). (#forall:fun(fun(fun('?39,bool),bool),bool) (\s:fun('?39,bool). (#forall:fun(fun(fun('?39,bool),bool),bool) (\t:fun('?39,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('?39,bool),bool) s:fun('?39,bool))) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('?39,bool),bool) t:fun('?39,bool))) ((#DISJOINT:fun(fun('?39,bool),fun(fun('?39,bool),bool)) s:fun('?39,bool)) t:fun('?39,bool))))) ((#=:fun(real,fun(real,bool)) ((#product:fun(fun('?39,bool),fun(fun('?39,real),real)) ((#UNION:fun(fun('?39,bool),fun(fun('?39,bool),fun('?39,bool))) s:fun('?39,bool)) t:fun('?39,bool))) f:fun('?39,real))) ((#real_mul:fun(real,fun(real,real)) ((#product:fun(fun('?39,bool),fun(fun('?39,real),real)) s:fun('?39,bool)) f:fun('?39,real))) ((#product:fun(fun('?39,bool),fun(fun('?39,real),real)) t:fun('?39,bool)) f:fun('?39,real)))))))))))
      #|PRODUCT_IMAGE =  |- (#forall:fun(fun(fun('?40,'?41),bool),bool) (\f:fun('?40,'?41). (#forall:fun(fun(fun('?41,real),bool),bool) (\g:fun('?41,real). (#forall:fun(fun(fun('?40,bool),bool),bool) (\s:fun('?40,bool). ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun('?40,bool),bool) (\x:'?40. (#forall:fun(fun('?40,bool),bool) (\y:'?40. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('?40,fun(fun('?40,bool),bool)) x:'?40) s:fun('?40,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('?40,fun(fun('?40,bool),bool)) y:'?40) s:fun('?40,bool))) ((#=:fun('?41,fun('?41,bool)) (f:fun('?40,'?41) x:'?40)) (f:fun('?40,'?41) y:'?40))))) ((#=:fun('?40,fun('?40,bool)) x:'?40) y:'?40))))))) ((#=:fun(real,fun(real,bool)) ((#product:fun(fun('?41,bool),fun(fun('?41,real),real)) ((#IMAGE:fun(fun('?40,'?41),fun(fun('?40,bool),fun('?41,bool))) f:fun('?40,'?41)) s:fun('?40,bool))) g:fun('?41,real))) ((#product:fun(fun('?40,bool),fun(fun('?40,real),real)) s:fun('?40,bool)) ((#o:fun(fun('?41,real),fun(fun('?40,'?41),fun('?40,real))) g:fun('?41,real)) f:fun('?40,'?41)))))))))))
      #|PRODUCT_INJECTION =  |- (#forall:fun(fun(fun('?42,real),bool),bool) (\f:fun('?42,real). (#forall:fun(fun(fun('?42,'?42),bool),bool) (\p:fun('?42,'?42). (#forall:fun(fun(fun('?42,bool),bool),bool) (\s:fun('?42,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('?42,bool),bool) s:fun('?42,bool))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('?42,bool),bool) (\x:'?42. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('?42,fun(fun('?42,bool),bool)) x:'?42) s:fun('?42,bool))) ((#IN:fun('?42,fun(fun('?42,bool),bool)) (p:fun('?42,'?42) x:'?42)) s:fun('?42,bool)))))) (#forall:fun(fun('?42,bool),bool) (\x:'?42. (#forall:fun(fun('?42,bool),bool) (\y:'?42. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('?42,fun(fun('?42,bool),bool)) x:'?42) s:fun('?42,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('?42,fun(fun('?42,bool),bool)) y:'?42) s:fun('?42,bool))) ((#=:fun('?42,fun('?42,bool)) (p:fun('?42,'?42) x:'?42)) (p:fun('?42,'?42) y:'?42))))) ((#=:fun('?42,fun('?42,bool)) x:'?42) y:'?42))))))))) ((#=:fun(real,fun(real,bool)) ((#product:fun(fun('?42,bool),fun(fun('?42,real),real)) s:fun('?42,bool)) ((#o:fun(fun('?42,real),fun(fun('?42,'?42),fun('?42,real))) f:fun('?42,real)) p:fun('?42,'?42)))) ((#product:fun(fun('?42,bool),fun(fun('?42,real),real)) s:fun('?42,bool)) f:fun('?42,real))))))))))
      #|PRODUCT_ADD_SPLIT =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(num,bool),bool) (\p:num. ((#==>:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) m:num) ((#+:fun(num,fun(num,num)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#=:fun(real,fun(real,bool)) ((#product:fun(fun(num,bool),fun(fun(num,real),real)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) ((#+:fun(num,fun(num,num)) n:num) p:num))) f:fun(num,real))) ((#real_mul:fun(real,fun(real,real)) ((#product:fun(fun(num,bool),fun(fun(num,real),real)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) f:fun(num,real))) ((#product:fun(fun(num,bool),fun(fun(num,real),real)) ((#..:fun(num,fun(num,fun(num,bool))) ((#+:fun(num,fun(num,num)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) ((#+:fun(num,fun(num,num)) n:num) p:num))) f:fun(num,real)))))))))))))
      #|PRODUCT_POS_LE =  |- (#forall:fun(fun(fun('?43,real),bool),bool) (\f:fun('?43,real). (#forall:fun(fun(fun('?43,bool),bool),bool) (\s:fun('?43,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('?43,bool),bool) s:fun('?43,bool))) (#forall:fun(fun('?43,bool),bool) (\x:'?43. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('?43,fun(fun('?43,bool),bool)) x:'?43) s:fun('?43,bool))) ((#real_le:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) (f:fun('?43,real) x:'?43))))))) ((#real_le:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) ((#product:fun(fun('?43,bool),fun(fun('?43,real),real)) s:fun('?43,bool)) f:fun('?43,real))))))))
      #|PRODUCT_POS_LE_NUMSEG =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\x:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) m:num) x:num)) ((#<=:fun(num,fun(num,bool)) x:num) n:num))) ((#real_le:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) (f:fun(num,real) x:num)))))) ((#real_le:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) ((#product:fun(fun(num,bool),fun(fun(num,real),real)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) f:fun(num,real))))))))))
      #|PRODUCT_POS_LT =  |- (#forall:fun(fun(fun('?44,real),bool),bool) (\f:fun('?44,real). (#forall:fun(fun(fun('?44,bool),bool),bool) (\s:fun('?44,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('?44,bool),bool) s:fun('?44,bool))) (#forall:fun(fun('?44,bool),bool) (\x:'?44. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('?44,fun(fun('?44,bool),bool)) x:'?44) s:fun('?44,bool))) ((#real_lt:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) (f:fun('?44,real) x:'?44))))))) ((#real_lt:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) ((#product:fun(fun('?44,bool),fun(fun('?44,real),real)) s:fun('?44,bool)) f:fun('?44,real))))))))
      #|PRODUCT_POS_LT_NUMSEG =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\x:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) m:num) x:num)) ((#<=:fun(num,fun(num,bool)) x:num) n:num))) ((#real_lt:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) (f:fun(num,real) x:num)))))) ((#real_lt:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) ((#product:fun(fun(num,bool),fun(fun(num,real),real)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) f:fun(num,real))))))))))
      #|PRODUCT_OFFSET =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\p:num. ((#=:fun(real,fun(real,bool)) ((#product:fun(fun(num,bool),fun(fun(num,real),real)) ((#..:fun(num,fun(num,fun(num,bool))) ((#+:fun(num,fun(num,num)) m:num) p:num)) ((#+:fun(num,fun(num,num)) n:num) p:num))) f:fun(num,real))) ((#product:fun(fun(num,bool),fun(fun(num,real),real)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) (\i:num. (f:fun(num,real) ((#+:fun(num,fun(num,num)) i:num) p:num)))))))))))
      #|PRODUCT_SING =  |- (#forall:fun(fun(fun('?45,real),bool),bool) (\f:fun('?45,real). (#forall:fun(fun('?45,bool),bool) (\x:'?45. ((#=:fun(real,fun(real,bool)) ((#product:fun(fun('?45,bool),fun(fun('?45,real),real)) ((#INSERT:fun('?45,fun(fun('?45,bool),fun('?45,bool))) x:'?45) #EMPTY:fun('?45,bool))) f:fun('?45,real))) (f:fun('?45,real) x:'?45))))))
      #|PRODUCT_SING_NUMSEG =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(real,fun(real,bool)) ((#product:fun(fun(num,bool),fun(fun(num,real),real)) ((#..:fun(num,fun(num,fun(num,bool))) n:num) n:num)) f:fun(num,real))) (f:fun(num,real) n:num))))))
      #|PRODUCT_CLAUSES_NUMSEG =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. ((#=:fun(real,fun(real,bool)) ((#product:fun(fun(num,bool),fun(fun(num,real),real)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) (#NUMERAL:fun(num,num) #_0:num))) f:fun(num,real))) (((#COND:fun(bool,fun(real,fun(real,real))) ((#=:fun(num,fun(num,bool)) m:num) (#NUMERAL:fun(num,num) #_0:num))) (f:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(real,fun(real,bool)) ((#product:fun(fun(num,bool),fun(fun(num,real),real)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) (#SUC:fun(num,num) n:num))) f:fun(num,real))) (((#COND:fun(bool,fun(real,fun(real,real))) ((#<=:fun(num,fun(num,bool)) m:num) (#SUC:fun(num,num) n:num))) ((#real_mul:fun(real,fun(real,real)) ((#product:fun(fun(num,bool),fun(fun(num,real),real)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) f:fun(num,real))) (f:fun(num,real) (#SUC:fun(num,num) n:num)))) ((#product:fun(fun(num,bool),fun(fun(num,real),real)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) f:fun(num,real)))))))))
      #|PRODUCT_EQ =  |- (#forall:fun(fun(fun('?46,real),bool),bool) (\f:fun('?46,real). (#forall:fun(fun(fun('?46,real),bool),bool) (\g:fun('?46,real). (#forall:fun(fun(fun('?46,bool),bool),bool) (\s:fun('?46,bool). ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun('?46,bool),bool) (\x:'?46. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('?46,fun(fun('?46,bool),bool)) x:'?46) s:fun('?46,bool))) ((#=:fun(real,fun(real,bool)) (f:fun('?46,real) x:'?46)) (g:fun('?46,real) x:'?46)))))) ((#=:fun(real,fun(real,bool)) ((#product:fun(fun('?46,bool),fun(fun('?46,real),real)) s:fun('?46,bool)) f:fun('?46,real))) ((#product:fun(fun('?46,bool),fun(fun('?46,real),real)) s:fun('?46,bool)) g:fun('?46,real))))))))))
      #|PRODUCT_EQ_NUMSEG =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). (#forall:fun(fun(fun(num,real),bool),bool) (\g:fun(num,real). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\i:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) m:num) i:num)) ((#<=:fun(num,fun(num,bool)) i:num) n:num))) ((#=:fun(real,fun(real,bool)) (f:fun(num,real) i:num)) (g:fun(num,real) i:num)))))) ((#=:fun(real,fun(real,bool)) ((#product:fun(fun(num,bool),fun(fun(num,real),real)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) f:fun(num,real))) ((#product:fun(fun(num,bool),fun(fun(num,real),real)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) g:fun(num,real))))))))))))
      #|PRODUCT_EQ_0 =  |- (#forall:fun(fun(fun('?47,real),bool),bool) (\f:fun('?47,real). (#forall:fun(fun(fun('?47,bool),bool),bool) (\s:fun('?47,bool). ((#==>:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('?47,bool),bool) s:fun('?47,bool))) ((#=:fun(bool,fun(bool,bool)) ((#=:fun(real,fun(real,bool)) ((#product:fun(fun('?47,bool),fun(fun('?47,real),real)) s:fun('?47,bool)) f:fun('?47,real))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))) (#?:fun(fun('?47,bool),bool) (\x:'?47. ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('?47,fun(fun('?47,bool),bool)) x:'?47) s:fun('?47,bool))) ((#=:fun(real,fun(real,bool)) (f:fun('?47,real) x:'?47)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))))))))))
      #|PRODUCT_EQ_0_NUMSEG =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(real,fun(real,bool)) ((#product:fun(fun(num,bool),fun(fun(num,real),real)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) f:fun(num,real))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))) (#?:fun(fun(num,bool),bool) (\x:num. ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) m:num) x:num)) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) x:num) n:num)) ((#=:fun(real,fun(real,bool)) (f:fun(num,real) x:num)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))))))))))))
      #|PRODUCT_RESTRICT =  |- (#forall:fun(fun(fun('?48,real),bool),bool) (\f:fun('?48,real). (#forall:fun(fun(fun('?48,bool),bool),bool) (\s:fun('?48,bool). ((#==>:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('?48,bool),bool) s:fun('?48,bool))) ((#=:fun(real,fun(real,bool)) ((#product:fun(fun('?48,bool),fun(fun('?48,real),real)) s:fun('?48,bool)) (\i:'?48. (((#COND:fun(bool,fun(real,fun(real,real))) ((#IN:fun('?48,fun(fun('?48,bool),bool)) i:'?48) s:fun('?48,bool))) (f:fun('?48,real) i:'?48)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#product:fun(fun('?48,bool),fun(fun('?48,real),real)) s:fun('?48,bool)) f:fun('?48,real))))))))
      #|PRODUCT_RESTRICT_SET =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\P:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,real),bool),bool) (\f:fun('A,real). ((#=:fun(real,fun(real,bool)) ((#product:fun(fun('A,bool),fun(fun('A,real),real)) (#GSPEC:fun(fun('A,bool),fun('A,bool)) (\GEN%PVAR%12:'A. (#?:fun(fun('A,bool),bool) (\i:'A. (((#SETSPEC:fun('A,fun(bool,fun('A,bool))) GEN%PVAR%12:'A) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) i:'A) s:fun('A,bool))) (P:fun('A,bool) i:'A))) i:'A)))))) f:fun('A,real))) ((#product:fun(fun('A,bool),fun(fun('A,real),real)) s:fun('A,bool)) (\i:'A. (((#COND:fun(bool,fun(real,fun(real,real))) (P:fun('A,bool) i:'A)) (f:fun('A,real) i:'A)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))))))
      #|PRODUCT_LE =  |- (#forall:fun(fun(fun('?49,real),bool),bool) (\f:fun('?49,real). (#forall:fun(fun(fun('?49,bool),bool),bool) (\s:fun('?49,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('?49,bool),bool) s:fun('?49,bool))) (#forall:fun(fun('?49,bool),bool) (\x:'?49. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('?49,fun(fun('?49,bool),bool)) x:'?49) s:fun('?49,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#real_le:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) (f:fun('?49,real) x:'?49))) ((#real_le:fun(real,fun(real,bool)) (f:fun('?49,real) x:'?49)) (g:fun('?49,real) x:'?49)))))))) ((#real_le:fun(real,fun(real,bool)) ((#product:fun(fun('?49,bool),fun(fun('?49,real),real)) s:fun('?49,bool)) f:fun('?49,real))) ((#product:fun(fun('?49,bool),fun(fun('?49,real),real)) s:fun('?49,bool)) g:fun('?49,real))))))))
      #|PRODUCT_LE_NUMSEG =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\i:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) m:num) i:num)) ((#<=:fun(num,fun(num,bool)) i:num) n:num))) ((#/\:fun(bool,fun(bool,bool)) ((#real_le:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) (f:fun(num,real) i:num))) ((#real_le:fun(real,fun(real,bool)) (f:fun(num,real) i:num)) (g:fun(num,real) i:num))))))) ((#real_le:fun(real,fun(real,bool)) ((#product:fun(fun(num,bool),fun(fun(num,real),real)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) f:fun(num,real))) ((#product:fun(fun(num,bool),fun(fun(num,real),real)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) g:fun(num,real))))))))))
      #|PRODUCT_EQ_1 =  |- (#forall:fun(fun(fun('A,real),bool),bool) (\f:fun('A,real). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) s:fun('A,bool))) ((#=:fun(real,fun(real,bool)) (f:fun('A,real) x:'A)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))) ((#=:fun(real,fun(real,bool)) ((#product:fun(fun('A,bool),fun(fun('A,real),real)) s:fun('A,bool)) f:fun('A,real))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))
      #|PRODUCT_EQ_1_NUMSEG =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\i:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) m:num) i:num)) ((#<=:fun(num,fun(num,bool)) i:num) n:num))) ((#=:fun(real,fun(real,bool)) (f:fun(num,real) i:num)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))) ((#=:fun(real,fun(real,bool)) ((#product:fun(fun(num,bool),fun(fun(num,real),real)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) f:fun(num,real))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))))
      #|PRODUCT_MUL_GEN =  |- (#forall:fun(fun(fun('?50,real),bool),bool) (\f:fun('?50,real). (#forall:fun(fun(fun('?50,real),bool),bool) (\g:fun('?50,real). (#forall:fun(fun(fun('?50,bool),bool),bool) (\s:fun('?50,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('?50,bool),bool) (#GSPEC:fun(fun('?50,bool),fun('?50,bool)) (\GEN%PVAR%13:'?50. (#?:fun(fun('?50,bool),bool) (\x:'?50. (((#SETSPEC:fun('?50,fun(bool,fun('?50,bool))) GEN%PVAR%13:'?50) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('?50,fun(fun('?50,bool),bool)) x:'?50) s:fun('?50,bool))) (#~:fun(bool,bool) ((#=:fun(real,fun(real,bool)) (f:fun('?50,real) x:'?50)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) x:'?50))))))) (#FINITE:fun(fun('?50,bool),bool) (#GSPEC:fun(fun('?50,bool),fun('?50,bool)) (\GEN%PVAR%14:'?50. (#?:fun(fun('?50,bool),bool) (\x:'?50. (((#SETSPEC:fun('?50,fun(bool,fun('?50,bool))) GEN%PVAR%14:'?50) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('?50,fun(fun('?50,bool),bool)) x:'?50) s:fun('?50,bool))) (#~:fun(bool,bool) ((#=:fun(real,fun(real,bool)) (g:fun('?50,real) x:'?50)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) x:'?50)))))))) ((#=:fun(real,fun(real,bool)) ((#product:fun(fun('?50,bool),fun(fun('?50,real),real)) s:fun('?50,bool)) (\x:'?50. ((#real_mul:fun(real,fun(real,real)) (f:fun('?50,real) x:'?50)) (g:fun('?50,real) x:'?50))))) ((#real_mul:fun(real,fun(real,real)) ((#product:fun(fun('?50,bool),fun(fun('?50,real),real)) s:fun('?50,bool)) f:fun('?50,real))) ((#product:fun(fun('?50,bool),fun(fun('?50,real),real)) s:fun('?50,bool)) g:fun('?50,real)))))))))))
      #|PRODUCT_MUL =  |- (#forall:fun(fun(fun('?51,real),bool),bool) (\f:fun('?51,real). (#forall:fun(fun(fun('?51,real),bool),bool) (\g:fun('?51,real). (#forall:fun(fun(fun('?51,bool),bool),bool) (\s:fun('?51,bool). ((#==>:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('?51,bool),bool) s:fun('?51,bool))) ((#=:fun(real,fun(real,bool)) ((#product:fun(fun('?51,bool),fun(fun('?51,real),real)) s:fun('?51,bool)) (\x:'?51. ((#real_mul:fun(real,fun(real,real)) (f:fun('?51,real) x:'?51)) (g:fun('?51,real) x:'?51))))) ((#real_mul:fun(real,fun(real,real)) ((#product:fun(fun('?51,bool),fun(fun('?51,real),real)) s:fun('?51,bool)) f:fun('?51,real))) ((#product:fun(fun('?51,bool),fun(fun('?51,real),real)) s:fun('?51,bool)) g:fun('?51,real)))))))))))
      #|PRODUCT_MUL_NUMSEG =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). (#forall:fun(fun(fun(num,real),bool),bool) (\g:fun(num,real). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(real,fun(real,bool)) ((#product:fun(fun(num,bool),fun(fun(num,real),real)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) (\x:num. ((#real_mul:fun(real,fun(real,real)) (f:fun(num,real) x:num)) (g:fun(num,real) x:num))))) ((#real_mul:fun(real,fun(real,real)) ((#product:fun(fun(num,bool),fun(fun(num,real),real)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) f:fun(num,real))) ((#product:fun(fun(num,bool),fun(fun(num,real),real)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) g:fun(num,real))))))))))))
      #|PRODUCT_CONST =  |- (#forall:fun(fun(real,bool),bool) (\c:real. (#forall:fun(fun(fun('?52,bool),bool),bool) (\s:fun('?52,bool). ((#==>:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('?52,bool),bool) s:fun('?52,bool))) ((#=:fun(real,fun(real,bool)) ((#product:fun(fun('?52,bool),fun(fun('?52,real),real)) s:fun('?52,bool)) (\x:'?52. c:real))) ((#real_pow:fun(real,fun(num,real)) c:real) (#CARD:fun(fun('?52,bool),num) s:fun('?52,bool)))))))))
      #|PRODUCT_CONST_NUMSEG =  |- (#forall:fun(fun(real,bool),bool) (\c:real. (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(real,fun(real,bool)) ((#product:fun(fun(num,bool),fun(fun(num,real),real)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) (\x:num. c:real))) ((#real_pow:fun(real,fun(num,real)) c:real) ((#-:fun(num,fun(num,num)) ((#+:fun(num,fun(num,num)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) m:num)))))))))
      #|PRODUCT_CONST_NUMSEG_1 =  |- (#forall:fun(fun(real,bool),bool) (\c:real. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(real,fun(real,bool)) ((#product:fun(fun(num,bool),fun(fun(num,real),real)) ((#..:fun(num,fun(num,fun(num,bool))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) n:num)) (\x:num. c:real))) ((#real_pow:fun(real,fun(num,real)) c:real) n:num))))))
      #|PRODUCT_NEG =  |- (#forall:fun(fun(fun('A,real),bool),bool) (\f:fun('A,real). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) s:fun('A,bool))) ((#=:fun(real,fun(real,bool)) ((#product:fun(fun('A,bool),fun(fun('A,real),real)) s:fun('A,bool)) (\i:'A. (#real_neg:fun(real,real) (f:fun('A,real) i:'A))))) ((#real_mul:fun(real,fun(real,real)) ((#real_pow:fun(real,fun(num,real)) (#real_neg:fun(real,real) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) (#CARD:fun(fun('A,bool),num) s:fun('A,bool)))) ((#product:fun(fun('A,bool),fun(fun('A,real),real)) s:fun('A,bool)) f:fun('A,real)))))))))
      #|PRODUCT_NEG_NUMSEG =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(real,fun(real,bool)) ((#product:fun(fun(num,bool),fun(fun(num,real),real)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) (\i:num. (#real_neg:fun(real,real) (f:fun(num,real) i:num))))) ((#real_mul:fun(real,fun(real,real)) ((#real_pow:fun(real,fun(num,real)) (#real_neg:fun(real,real) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#-:fun(num,fun(num,num)) ((#+:fun(num,fun(num,num)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) m:num))) ((#product:fun(fun(num,bool),fun(fun(num,real),real)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) f:fun(num,real))))))))))
      #|PRODUCT_NEG_NUMSEG_1 =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(real,fun(real,bool)) ((#product:fun(fun(num,bool),fun(fun(num,real),real)) ((#..:fun(num,fun(num,fun(num,bool))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) n:num)) (\i:num. (#real_neg:fun(real,real) (f:fun(num,real) i:num))))) ((#real_mul:fun(real,fun(real,real)) ((#real_pow:fun(real,fun(num,real)) (#real_neg:fun(real,real) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) n:num)) ((#product:fun(fun(num,bool),fun(fun(num,real),real)) ((#..:fun(num,fun(num,fun(num,bool))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) n:num)) f:fun(num,real))))))))
      #|PRODUCT_INV =  |- (#forall:fun(fun(fun('?53,real),bool),bool) (\f:fun('?53,real). (#forall:fun(fun(fun('?53,bool),bool),bool) (\s:fun('?53,bool). ((#==>:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('?53,bool),bool) s:fun('?53,bool))) ((#=:fun(real,fun(real,bool)) ((#product:fun(fun('?53,bool),fun(fun('?53,real),real)) s:fun('?53,bool)) (\x:'?53. (#real_inv:fun(real,real) (f:fun('?53,real) x:'?53))))) (#real_inv:fun(real,real) ((#product:fun(fun('?53,bool),fun(fun('?53,real),real)) s:fun('?53,bool)) f:fun('?53,real)))))))))
      #|PRODUCT_DIV =  |- (#forall:fun(fun(fun('?54,real),bool),bool) (\f:fun('?54,real). (#forall:fun(fun(fun('?54,real),bool),bool) (\g:fun('?54,real). (#forall:fun(fun(fun('?54,bool),bool),bool) (\s:fun('?54,bool). ((#==>:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('?54,bool),bool) s:fun('?54,bool))) ((#=:fun(real,fun(real,bool)) ((#product:fun(fun('?54,bool),fun(fun('?54,real),real)) s:fun('?54,bool)) (\x:'?54. ((#real_div:fun(real,fun(real,real)) (f:fun('?54,real) x:'?54)) (g:fun('?54,real) x:'?54))))) ((#real_div:fun(real,fun(real,real)) ((#product:fun(fun('?54,bool),fun(fun('?54,real),real)) s:fun('?54,bool)) f:fun('?54,real))) ((#product:fun(fun('?54,bool),fun(fun('?54,real),real)) s:fun('?54,bool)) g:fun('?54,real)))))))))))
      #|PRODUCT_DIV_NUMSEG =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). (#forall:fun(fun(fun(num,real),bool),bool) (\g:fun(num,real). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(real,fun(real,bool)) ((#product:fun(fun(num,bool),fun(fun(num,real),real)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) (\x:num. ((#real_div:fun(real,fun(real,real)) (f:fun(num,real) x:num)) (g:fun(num,real) x:num))))) ((#real_div:fun(real,fun(real,real)) ((#product:fun(fun(num,bool),fun(fun(num,real),real)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) f:fun(num,real))) ((#product:fun(fun(num,bool),fun(fun(num,real),real)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) g:fun(num,real))))))))))))
      #|PRODUCT_ONE =  |- (#forall:fun(fun(fun('?55,bool),bool),bool) (\s:fun('?55,bool). ((#=:fun(real,fun(real,bool)) ((#product:fun(fun('?55,bool),fun(fun('?55,real),real)) s:fun('?55,bool)) (\n:'?55. (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))
      #|PRODUCT_LE_1 =  |- (#forall:fun(fun(fun('?56,real),bool),bool) (\f:fun('?56,real). (#forall:fun(fun(fun('?56,bool),bool),bool) (\s:fun('?56,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('?56,bool),bool) s:fun('?56,bool))) (#forall:fun(fun('?56,bool),bool) (\x:'?56. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('?56,fun(fun('?56,bool),bool)) x:'?56) s:fun('?56,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#real_le:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) (f:fun('?56,real) x:'?56))) ((#real_le:fun(real,fun(real,bool)) (f:fun('?56,real) x:'?56)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))) ((#real_le:fun(real,fun(real,bool)) ((#product:fun(fun('?56,bool),fun(fun('?56,real),real)) s:fun('?56,bool)) f:fun('?56,real))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))
      #|PRODUCT_ABS =  |- (#forall:fun(fun(fun('?57,real),bool),bool) (\f:fun('?57,real). (#forall:fun(fun(fun('?57,bool),bool),bool) (\s:fun('?57,bool). ((#==>:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('?57,bool),bool) s:fun('?57,bool))) ((#=:fun(real,fun(real,bool)) ((#product:fun(fun('?57,bool),fun(fun('?57,real),real)) s:fun('?57,bool)) (\x:'?57. (#real_abs:fun(real,real) (f:fun('?57,real) x:'?57))))) (#real_abs:fun(real,real) ((#product:fun(fun('?57,bool),fun(fun('?57,real),real)) s:fun('?57,bool)) f:fun('?57,real)))))))))
      #|PRODUCT_CLOSED =  |- (#forall:fun(fun(fun(real,bool),bool),bool) (\P:fun(real,bool). (#forall:fun(fun(fun('A,real),bool),bool) (\f:fun('A,real). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P:fun(real,bool) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(real,bool),bool) (\y:real. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P:fun(real,bool) x:real)) (P:fun(real,bool) y:real))) (P:fun(real,bool) ((#real_mul:fun(real,fun(real,real)) x:real) y:real)))))))) (#forall:fun(fun('A,bool),bool) (\a:'A. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) a:'A) s:fun('A,bool))) (P:fun(real,bool) (f:fun('A,real) a:'A)))))))) (P:fun(real,bool) ((#product:fun(fun('A,bool),fun(fun('A,real),real)) s:fun('A,bool)) f:fun('A,real))))))))))
      #|PRODUCT_RELATED =  |- (#forall:fun(fun(fun(real,fun(real,bool)),bool),bool) (\R:fun(real,fun(real,bool)). (#forall:fun(fun(fun('A,real),bool),bool) (\f:fun('A,real). (#forall:fun(fun(fun('A,real),bool),bool) (\g:fun('A,real). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((R:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(real,bool),bool) (\m:real. (#forall:fun(fun(real,bool),bool) (\n:real. (#forall:fun(fun(real,bool),bool) (\m':real. (#forall:fun(fun(real,bool),bool) (\n':real. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((R:fun(real,fun(real,bool)) m:real) n:real)) ((R:fun(real,fun(real,bool)) m':real) n':real))) ((R:fun(real,fun(real,bool)) ((#real_mul:fun(real,fun(real,real)) m:real) m':real)) ((#real_mul:fun(real,fun(real,real)) n:real) n':real)))))))))))) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) s:fun('A,bool))) (#forall:fun(fun('A,bool),bool) (\i:'A. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) i:'A) s:fun('A,bool))) ((R:fun(real,fun(real,bool)) (f:fun('A,real) i:'A)) (g:fun('A,real) i:'A))))))))) ((R:fun(real,fun(real,bool)) ((#product:fun(fun('A,bool),fun(fun('A,real),real)) s:fun('A,bool)) f:fun('A,real))) ((#product:fun(fun('A,bool),fun(fun('A,real),real)) s:fun('A,bool)) g:fun('A,real))))))))))))
      #|PRODUCT_CLOSED_NONEMPTY =  |- (#forall:fun(fun(fun(real,bool),bool),bool) (\P:fun(real,bool). (#forall:fun(fun(fun('A,real),bool),bool) (\f:fun('A,real). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) #EMPTY:fun('A,bool)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(real,bool),bool) (\y:real. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P:fun(real,bool) x:real)) (P:fun(real,bool) y:real))) (P:fun(real,bool) ((#real_mul:fun(real,fun(real,real)) x:real) y:real)))))))) (#forall:fun(fun('A,bool),bool) (\a:'A. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) a:'A) s:fun('A,bool))) (P:fun(real,bool) (f:fun('A,real) a:'A))))))))) (P:fun(real,bool) ((#product:fun(fun('A,bool),fun(fun('A,real),real)) s:fun('A,bool)) f:fun('A,real))))))))))
      #|PRODUCT_RELATED_NONEMPTY =  |- (#forall:fun(fun(fun(real,fun(real,bool)),bool),bool) (\R:fun(real,fun(real,bool)). (#forall:fun(fun(fun('A,real),bool),bool) (\f:fun('A,real). (#forall:fun(fun(fun('A,real),bool),bool) (\g:fun('A,real). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(real,bool),bool) (\m:real. (#forall:fun(fun(real,bool),bool) (\n:real. (#forall:fun(fun(real,bool),bool) (\m':real. (#forall:fun(fun(real,bool),bool) (\n':real. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((R:fun(real,fun(real,bool)) m:real) n:real)) ((R:fun(real,fun(real,bool)) m':real) n':real))) ((R:fun(real,fun(real,bool)) ((#real_mul:fun(real,fun(real,real)) m:real) m':real)) ((#real_mul:fun(real,fun(real,real)) n:real) n':real)))))))))))) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) #EMPTY:fun('A,bool)))) (#forall:fun(fun('A,bool),bool) (\i:'A. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) i:'A) s:fun('A,bool))) ((R:fun(real,fun(real,bool)) (f:fun('A,real) i:'A)) (g:fun('A,real) i:'A))))))))) ((R:fun(real,fun(real,bool)) ((#product:fun(fun('A,bool),fun(fun('A,real),real)) s:fun('A,bool)) f:fun('A,real))) ((#product:fun(fun('A,bool),fun(fun('A,real),real)) s:fun('A,bool)) g:fun('A,real))))))))))))
      #|PRODUCT_CLAUSES_LEFT =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) m:num) n:num)) ((#=:fun(real,fun(real,bool)) ((#product:fun(fun(num,bool),fun(fun(num,real),real)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) f:fun(num,real))) ((#real_mul:fun(real,fun(real,real)) (f:fun(num,real) m:num)) ((#product:fun(fun(num,bool),fun(fun(num,real),real)) ((#..:fun(num,fun(num,fun(num,bool))) ((#+:fun(num,fun(num,num)) m:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) n:num)) f:fun(num,real)))))))))))
      #|PRODUCT_CLAUSES_RIGHT =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) #_0:num)) n:num)) ((#<=:fun(num,fun(num,bool)) m:num) n:num))) ((#=:fun(real,fun(real,bool)) ((#product:fun(fun(num,bool),fun(fun(num,real),real)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) f:fun(num,real))) ((#real_mul:fun(real,fun(real,real)) ((#product:fun(fun(num,bool),fun(fun(num,real),real)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) ((#-:fun(num,fun(num,num)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) f:fun(num,real))) (f:fun(num,real) n:num))))))))))
      #|REAL_OF_NUM_NPRODUCT =  |- (#forall:fun(fun(fun('A,num),bool),bool) (\f:fun('A,num). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) s:fun('A,bool))) ((#=:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) ((#nproduct:fun(fun('A,bool),fun(fun('A,num),num)) s:fun('A,bool)) f:fun('A,num)))) ((#product:fun(fun('A,bool),fun(fun('A,real),real)) s:fun('A,bool)) (\x:'A. (#real_of_num:fun(num,real) (f:fun('A,num) x:'A))))))))))
      #|PRODUCT_SUPERSET =  |- (#forall:fun(fun(fun('A,real),bool),bool) (\f:fun('A,real). (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\v:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) u:fun('A,bool)) v:fun('A,bool))) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) v:fun('A,bool))) (#~:fun(bool,bool) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) u:fun('A,bool))))) ((#=:fun(real,fun(real,bool)) (f:fun('A,real) x:'A)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))) ((#=:fun(real,fun(real,bool)) ((#product:fun(fun('A,bool),fun(fun('A,real),real)) v:fun('A,bool)) f:fun('A,real))) ((#product:fun(fun('A,bool),fun(fun('A,real),real)) u:fun('A,bool)) f:fun('A,real))))))))))
      #|PRODUCT_UNIV =  |- (#forall:fun(fun(fun('A,real),bool),bool) (\f:fun('A,real). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) (((#support:fun(fun(real,fun(real,real)),fun(fun('A,real),fun(fun('A,bool),fun('A,bool)))) #real_mul:fun(real,fun(real,real))) f:fun('A,real)) #UNIV:fun('A,bool))) s:fun('A,bool))) ((#=:fun(real,fun(real,bool)) ((#product:fun(fun('A,bool),fun(fun('A,real),real)) s:fun('A,bool)) f:fun('A,real))) ((#product:fun(fun('A,bool),fun(fun('A,real),real)) #UNIV:fun('A,bool)) f:fun('A,real))))))))
      #|PRODUCT_PAIR =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(real,fun(real,bool)) ((#product:fun(fun(num,bool),fun(fun(num,real),real)) ((#..:fun(num,fun(num,fun(num,bool))) ((#*:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) m:num)) ((#+:fun(num,fun(num,num)) ((#*:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) n:num)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) f:fun(num,real))) ((#product:fun(fun(num,bool),fun(fun(num,real),real)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) (\i:num. ((#real_mul:fun(real,fun(real,real)) (f:fun(num,real) ((#*:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) i:num))) (f:fun(num,real) ((#+:fun(num,fun(num,num)) ((#*:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) i:num)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))))))
      #|PRODUCT_REFLECT =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\x:fun(num,real). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(real,fun(real,bool)) ((#product:fun(fun(num,bool),fun(fun(num,real),real)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) x:fun(num,real))) (((#COND:fun(bool,fun(real,fun(real,real))) ((#<:fun(num,fun(num,bool)) n:num) m:num)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) ((#product:fun(fun(num,bool),fun(fun(num,real),real)) ((#..:fun(num,fun(num,fun(num,bool))) (#NUMERAL:fun(num,num) #_0:num)) ((#-:fun(num,fun(num,num)) n:num) m:num))) (\i:num. (x:fun(num,real) ((#-:fun(num,fun(num,num)) n:num) i:num))))))))))))
      #|PRODUCT_DELETE =  |- (#forall:fun(fun(fun('?58,real),bool),bool) (\f:fun('?58,real). (#forall:fun(fun(fun('?58,bool),bool),bool) (\s:fun('?58,bool). (#forall:fun(fun('?58,bool),bool) (\a:'?58. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('?58,bool),bool) s:fun('?58,bool))) ((#IN:fun('?58,fun(fun('?58,bool),bool)) a:'?58) s:fun('?58,bool)))) ((#=:fun(real,fun(real,bool)) ((#real_mul:fun(real,fun(real,real)) (f:fun('?58,real) a:'?58)) ((#product:fun(fun('?58,bool),fun(fun('?58,real),real)) ((#DELETE:fun(fun('?58,bool),fun('?58,fun('?58,bool))) s:fun('?58,bool)) a:'?58)) f:fun('?58,real)))) ((#product:fun(fun('?58,bool),fun(fun('?58,real),real)) s:fun('?58,bool)) f:fun('?58,real))))))))))
      #|PRODUCT_DELTA =  |- (#forall:fun(fun(fun('?59,bool),bool),bool) (\s:fun('?59,bool). (#forall:fun(fun('?59,bool),bool) (\a:'?59. ((#=:fun(real,fun(real,bool)) ((#product:fun(fun('?59,bool),fun(fun('?59,real),real)) s:fun('?59,bool)) (\x:'?59. (((#COND:fun(bool,fun(real,fun(real,real))) ((#=:fun('?59,fun('?59,bool)) x:'?59) a:'?59)) b:real) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) (((#COND:fun(bool,fun(real,fun(real,real))) ((#IN:fun('?59,fun(fun('?59,bool),bool)) a:'?59) s:fun('?59,bool))) b:real) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))
      #|REAL_POW_NSUM =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(fun('A,num),bool),bool) (\n:fun('A,num). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) s:fun('A,bool))) ((#=:fun(real,fun(real,bool)) ((#real_pow:fun(real,fun(num,real)) x:real) ((#nsum:fun(fun('A,bool),fun(fun('A,num),num)) s:fun('A,bool)) n:fun('A,num)))) ((#product:fun(fun('A,bool),fun(fun('A,real),real)) s:fun('A,bool)) (\i:'A. ((#real_pow:fun(real,fun(num,real)) x:real) (n:fun('A,num) i:'A))))))))))))
      #|POLYNOMIAL_FUNCTION_PRODUCT =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun(real,fun('A,real)),bool),bool) (\p:fun(real,fun('A,real)). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) s:fun('A,bool))) (#forall:fun(fun('A,bool),bool) (\i:'A. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) i:'A) s:fun('A,bool))) (#polynomial_function:fun(fun(real,real),bool) (\x:real. ((p:fun(real,fun('A,real)) x:real) i:'A)))))))) (#polynomial_function:fun(fun(real,real),bool) (\x:real. ((#product:fun(fun('A,bool),fun(fun('A,real),real)) s:fun('A,bool)) (p:fun(real,fun('A,real)) x:real)))))))))
      #|types = tybit1/1 tybit0/1 finite_prod/2 finite_diff/2 finite_sum/2 cart/2 finite_image/1 int/0 real/0 hreal/0 nadd/0 char/0 list/1 option/1 sum/2 recspace/1 num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = superadmissible tailadmissible admissible CASEWISE PCROSS vector mktybit1 _100531 _dest_tybit1 _mk_tybit1 mktybit0 _100512 _dest_tybit0 _mk_tybit0 dest_finite_prod mk_finite_prod dest_finite_diff mk_finite_diff sndcart fstcart pastecart dest_finite_sum mk_finite_sum lambda $ dest_cart mk_cart dest_finite_image finite_index dimindex polynomial_function sum nsum isum product iproduct nproduct iterato iterate support monoidal neutral .. has_sup has_inf inf sup COUNTABLE >_c >=_c =_c <_c <=_c ARBITRARY INTERSECTION_OF UNION_OF pairwise list_of_set set_of_list disjoint_union product_map cartesian_product RESTRICTION EXTENSIONAL ARB CROSS HAS_SIZE CARD ITSET FINREC REST CHOICE BIJ SURJ INJ IMAGE INFINITE FINITE SING DISJOINT PSUBSET SUBSET DELETE DIFF INTERS INTER UNIONS UNION UNIV INSERT EMPTY SETSPEC GSPEC IN real_zpow prime num_lcm num_gcd num_coprime num_mod num_divides num_of_int int_lcm int_gcd int_coprime int_mod int_divides real_mod == rem div int_pow int_min int_max int_sgn int_abs int_mul int_sub int_add int_neg int_of_num int_gt int_ge int_lt int_le real_of_int int_of_real integer DECIMAL sqrt real_sgn real_min real_max real_div real_pow real_abs real_gt real_ge real_lt real_sub real_inv real_le real_mul real_add real_neg real_of_num dest_real mk_real treal_eq treal_inv treal_le treal_mul treal_add treal_neg treal_of_num hreal_inv hreal_le hreal_mul hreal_add hreal_of_num dest_hreal mk_hreal nadd_inv nadd_rinv nadd_mul nadd_add nadd_le nadd_of_num nadd_eq dest_nadd mk_nadd is_nadd dist ASCII _22943 _dest_char _mk_char list_of_seq PAIRWISE ALLPAIRS ZIP ITLIST2 ASSOC FILTER EL MAP2 ALL2 MEM ITLIST EX ALL NULL REPLICATE BUTLAST LAST MAP LENGTH REVERSE APPEND TL HD ISO CONS NIL _dest_list _mk_list SOME NONE _dest_option _mk_option OUTR OUTL INR INL _dest_sum _mk_sum FNIL FCONS CONSTR BOTTOM _dest_rec _mk_rec ZRECSPACE ZBOT ZCONSTR INJP INJF INJA INJN NUMRIGHT NUMLEFT NUMSUM NUMSND NUMFST NUMPAIR MEASURE WF minimal MOD DIV FACT - ODD EVEN MIN MAX > >= < <= EXP * + PRE BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 263
      #|Warning: inventing type variables
      #|counter_tyvar = zz_counter:'?60
      #|counter_genvar = _117743:bool
      #|
    ),
  )
}

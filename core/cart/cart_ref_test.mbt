// Load-fidelity test for cart.ml: replays tools/ocaml_ref/cart_ref.ml
// (keep in sync; refresh with tools/ocaml_ref/refresh_ref.py).

///|
using @testkit {stm, sthm}

///|
test "cart matches cart.ml" {
  let log = @testkit.Log::new()
  log.capture_reports()
  for
    th in [
      "simp", "theorems", "ind_defs", "class", "trivia", "canon", "meson", "firstorder",
      "metis", "thecops", "quot", "impconv", "pair", "compute", "nums", "recursion",
      "arith", "wf", "calc_num", "normalizer", "grobner", "ind_types", "lists", "realax",
      "calc_int", "realarith", "real", "calc_rat", "int", "sets", "iterate", "cart",
    ] {
    log.show_theory_output(th)
  }
  log.show_theory_trace("cart")
  log.capture_stdout()
  // BEGIN generated theorem list
  log.attempt("dimindex", () => sthm(@cart.thm("dimindex")))
  log.attempt("DIMINDEX_NONZERO", () => sthm(@cart.thm("DIMINDEX_NONZERO")))
  log.attempt("DIMINDEX_GE_1", () => sthm(@cart.thm("DIMINDEX_GE_1")))
  log.attempt("DIMINDEX_UNIV", () => sthm(@cart.thm("DIMINDEX_UNIV")))
  log.attempt("DIMINDEX_UNIQUE", () => sthm(@cart.thm("DIMINDEX_UNIQUE")))
  log.attempt("UNIV_HAS_SIZE_DIMINDEX", () => {
    sthm(@cart.thm("UNIV_HAS_SIZE_DIMINDEX"))
  })
  log.attempt("HAS_SIZE_1", () => sthm(@cart.thm("HAS_SIZE_1")))
  log.attempt("NUMSEG_LT_DIMINDEX", () => sthm(@cart.thm("NUMSEG_LT_DIMINDEX")))
  log.attempt("DIMINDEX_1", () => sthm(@cart.thm("DIMINDEX_1")))
  log.attempt("finite_image_tybij", () => sthm(@cart.thm("finite_image_tybij")))
  log.attempt("FINITE_IMAGE_IMAGE", () => sthm(@cart.thm("FINITE_IMAGE_IMAGE")))
  log.attempt("HAS_SIZE_FINITE_IMAGE", () => {
    sthm(@cart.thm("HAS_SIZE_FINITE_IMAGE"))
  })
  log.attempt("CARD_FINITE_IMAGE", () => sthm(@cart.thm("CARD_FINITE_IMAGE")))
  log.attempt("FINITE_FINITE_IMAGE", () => {
    sthm(@cart.thm("FINITE_FINITE_IMAGE"))
  })
  log.attempt("DIMINDEX_FINITE_IMAGE", () => {
    sthm(@cart.thm("DIMINDEX_FINITE_IMAGE"))
  })
  log.attempt("FINITE_INDEX_WORKS", () => sthm(@cart.thm("FINITE_INDEX_WORKS")))
  log.attempt("FINITE_INDEX_INJ", () => sthm(@cart.thm("FINITE_INDEX_INJ")))
  log.attempt("FORALL_FINITE_INDEX", () => {
    sthm(@cart.thm("FORALL_FINITE_INDEX"))
  })
  log.attempt("cart_tybij", () => sthm(@cart.thm("cart_tybij")))
  log.attempt("finite_index", () => sthm(@cart.thm("finite_index")))
  log.attempt("CART_EQ", () => sthm(@cart.thm("CART_EQ")))
  log.attempt("lambda", () => sthm(@cart.thm("lambda")))
  log.attempt("LAMBDA_BETA", () => sthm(@cart.thm("LAMBDA_BETA")))
  log.attempt("LAMBDA_UNIQUE", () => sthm(@cart.thm("LAMBDA_UNIQUE")))
  log.attempt("LAMBDA_ETA", () => sthm(@cart.thm("LAMBDA_ETA")))
  log.attempt("FINITE_INDEX_INRANGE", () => {
    sthm(@cart.thm("FINITE_INDEX_INRANGE"))
  })
  log.attempt("FINITE_INDEX_INRANGE_2", () => {
    sthm(@cart.thm("FINITE_INDEX_INRANGE_2"))
  })
  log.attempt("CART_EQ_FULL", () => sthm(@cart.thm("CART_EQ_FULL")))
  log.attempt("finite_sum_tybij", () => sthm(@cart.thm("finite_sum_tybij")))
  log.attempt("pastecart", () => sthm(@cart.thm("pastecart")))
  log.attempt("fstcart", () => sthm(@cart.thm("fstcart")))
  log.attempt("sndcart", () => sthm(@cart.thm("sndcart")))
  log.attempt("FINITE_SUM_IMAGE", () => sthm(@cart.thm("FINITE_SUM_IMAGE")))
  log.attempt("DIMINDEX_HAS_SIZE_FINITE_SUM", () => {
    sthm(@cart.thm("DIMINDEX_HAS_SIZE_FINITE_SUM"))
  })
  log.attempt("DIMINDEX_FINITE_SUM", () => {
    sthm(@cart.thm("DIMINDEX_FINITE_SUM"))
  })
  log.attempt("FSTCART_PASTECART", () => sthm(@cart.thm("FSTCART_PASTECART")))
  log.attempt("SNDCART_PASTECART", () => sthm(@cart.thm("SNDCART_PASTECART")))
  log.attempt("PASTECART_FST_SND", () => sthm(@cart.thm("PASTECART_FST_SND")))
  log.attempt("PASTECART_EQ", () => sthm(@cart.thm("PASTECART_EQ")))
  log.attempt("FORALL_PASTECART", () => sthm(@cart.thm("FORALL_PASTECART")))
  log.attempt("EXISTS_PASTECART", () => sthm(@cart.thm("EXISTS_PASTECART")))
  log.attempt("PASTECART_INJ", () => sthm(@cart.thm("PASTECART_INJ")))
  log.attempt("FSTCART_COMPONENT", () => sthm(@cart.thm("FSTCART_COMPONENT")))
  log.attempt("SNDCART_COMPONENT", () => sthm(@cart.thm("SNDCART_COMPONENT")))
  log.attempt("PASTECART_COMPONENT", () => {
    sthm(@cart.thm("PASTECART_COMPONENT"))
  })
  log.attempt("finite_diff_tybij", () => sthm(@cart.thm("finite_diff_tybij")))
  log.attempt("FINITE_DIFF_IMAGE", () => sthm(@cart.thm("FINITE_DIFF_IMAGE")))
  log.attempt("DIMINDEX_HAS_SIZE_FINITE_DIFF", () => {
    sthm(@cart.thm("DIMINDEX_HAS_SIZE_FINITE_DIFF"))
  })
  log.attempt("DIMINDEX_FINITE_DIFF", () => {
    sthm(@cart.thm("DIMINDEX_FINITE_DIFF"))
  })
  log.attempt("finite_prod_tybij", () => sthm(@cart.thm("finite_prod_tybij")))
  log.attempt("FINITE_PROD_IMAGE", () => sthm(@cart.thm("FINITE_PROD_IMAGE")))
  log.attempt("DIMINDEX_HAS_SIZE_FINITE_PROD", () => {
    sthm(@cart.thm("DIMINDEX_HAS_SIZE_FINITE_PROD"))
  })
  log.attempt("DIMINDEX_FINITE_PROD", () => {
    sthm(@cart.thm("DIMINDEX_FINITE_PROD"))
  })
  log.attempt("tybit0_INDUCT", () => sthm(@cart.thm("tybit0_INDUCT")))
  log.attempt("tybit0_RECURSION", () => sthm(@cart.thm("tybit0_RECURSION")))
  log.attempt("tybit1_INDUCT", () => sthm(@cart.thm("tybit1_INDUCT")))
  log.attempt("tybit1_RECURSION", () => sthm(@cart.thm("tybit1_RECURSION")))
  log.attempt("HAS_SIZE_TYBIT0", () => sthm(@cart.thm("HAS_SIZE_TYBIT0")))
  log.attempt("HAS_SIZE_TYBIT1", () => sthm(@cart.thm("HAS_SIZE_TYBIT1")))
  log.attempt("DIMINDEX_TYBIT0", () => sthm(@cart.thm("DIMINDEX_TYBIT0")))
  log.attempt("DIMINDEX_TYBIT1", () => sthm(@cart.thm("DIMINDEX_TYBIT1")))
  log.attempt("DIMINDEX_CLAUSES", () => sthm(@cart.thm("DIMINDEX_CLAUSES")))
  log.attempt("FINITE_1", () => sthm(@cart.thm("FINITE_1")))
  log.attempt("FINITE_TYBIT0", () => sthm(@cart.thm("FINITE_TYBIT0")))
  log.attempt("FINITE_TYBIT1", () => sthm(@cart.thm("FINITE_TYBIT1")))
  log.attempt("FINITE_CLAUSES", () => sthm(@cart.thm("FINITE_CLAUSES")))
  log.attempt("DIMINDEX_2", () => sthm(@cart.thm("DIMINDEX_2")))
  log.attempt("DIMINDEX_3", () => sthm(@cart.thm("DIMINDEX_3")))
  log.attempt("DIMINDEX_4", () => sthm(@cart.thm("DIMINDEX_4")))
  log.attempt("HAS_SIZE_2", () => sthm(@cart.thm("HAS_SIZE_2")))
  log.attempt("HAS_SIZE_3", () => sthm(@cart.thm("HAS_SIZE_3")))
  log.attempt("HAS_SIZE_4", () => sthm(@cart.thm("HAS_SIZE_4")))
  log.attempt("FINITE_CART", () => sthm(@cart.thm("FINITE_CART")))
  log.attempt("HAS_SIZE_CART_UNIV", () => sthm(@cart.thm("HAS_SIZE_CART_UNIV")))
  log.attempt("CARD_CART_UNIV", () => sthm(@cart.thm("CARD_CART_UNIV")))
  log.attempt("FINITE_CART_UNIV", () => sthm(@cart.thm("FINITE_CART_UNIV")))
  log.attempt("vector", () => sthm(@cart.thm("vector")))
  log.attempt("IN_ELIM_PASTECART_THM", () => {
    sthm(@cart.thm("IN_ELIM_PASTECART_THM"))
  })
  log.attempt("PCROSS", () => sthm(@cart.thm("PCROSS")))
  log.attempt("FORALL_IN_PCROSS", () => sthm(@cart.thm("FORALL_IN_PCROSS")))
  log.attempt("EXISTS_IN_PCROSS", () => sthm(@cart.thm("EXISTS_IN_PCROSS")))
  log.attempt("PASTECART_IN_PCROSS", () => {
    sthm(@cart.thm("PASTECART_IN_PCROSS"))
  })
  log.attempt("PCROSS_EQ_EMPTY", () => sthm(@cart.thm("PCROSS_EQ_EMPTY")))
  log.attempt("PCROSS_EMPTY", () => sthm(@cart.thm("PCROSS_EMPTY")))
  log.attempt("PCROSS_SING", () => sthm(@cart.thm("PCROSS_SING")))
  log.attempt("SUBSET_PCROSS", () => sthm(@cart.thm("SUBSET_PCROSS")))
  log.attempt("PCROSS_MONO", () => sthm(@cart.thm("PCROSS_MONO")))
  log.attempt("PCROSS_EQ", () => sthm(@cart.thm("PCROSS_EQ")))
  log.attempt("UNIV_PCROSS_UNIV", () => sthm(@cart.thm("UNIV_PCROSS_UNIV")))
  log.attempt("HAS_SIZE_PCROSS", () => sthm(@cart.thm("HAS_SIZE_PCROSS")))
  log.attempt("FINITE_PCROSS", () => sthm(@cart.thm("FINITE_PCROSS")))
  log.attempt("FINITE_PCROSS_EQ", () => sthm(@cart.thm("FINITE_PCROSS_EQ")))
  log.attempt("IMAGE_FSTCART_PCROSS", () => {
    sthm(@cart.thm("IMAGE_FSTCART_PCROSS"))
  })
  log.attempt("IMAGE_SNDCART_PCROSS", () => {
    sthm(@cart.thm("IMAGE_SNDCART_PCROSS"))
  })
  log.attempt("PCROSS_INTER", () => sthm(@cart.thm("PCROSS_INTER")))
  log.attempt("PCROSS_UNION", () => sthm(@cart.thm("PCROSS_UNION")))
  log.attempt("PCROSS_DIFF", () => sthm(@cart.thm("PCROSS_DIFF")))
  log.attempt("INTER_PCROSS", () => sthm(@cart.thm("INTER_PCROSS")))
  log.attempt("PCROSS_UNIONS_UNIONS", () => {
    sthm(@cart.thm("PCROSS_UNIONS_UNIONS"))
  })
  log.attempt("PCROSS_UNIONS", () => sthm(@cart.thm("PCROSS_UNIONS")))
  log.attempt("PCROSS_INTERS_INTERS", () => {
    sthm(@cart.thm("PCROSS_INTERS_INTERS"))
  })
  log.attempt("PCROSS_INTERS", () => sthm(@cart.thm("PCROSS_INTERS")))
  log.attempt("DISJOINT_PCROSS", () => sthm(@cart.thm("DISJOINT_PCROSS")))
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
      #|cart quotations (143):
      #|  (dimindex : ((A) -> Bool) -> Num)((s : (A) -> Bool)) == (if (FINITE : ((A) -> Bool) -> Bool)((UNIV : (A) -> Bool)) { (CARD : ((A) -> Bool) -> Num)((UNIV : (A) -> Bool)) } else { 1 })
      #|  \226\136\128 s : (A) -> Bool, !(dimindex(s) == 0)
      #|  (1 <= (x : Num)) == !(x == 0)
      #|  \226\136\128 s : (A) -> Bool, 1 <= dimindex(s)
      #|  \226\136\128 s : (A) -> Bool, (dimindex : ((A) -> Bool) -> Num)(s) == (dimindex : ((A) -> Bool) -> Num)((UNIV : (A) -> Bool))
      #|  (HAS_SIZE : ((A) -> Bool, Num) -> Bool)((UNIV : (A) -> Bool), (n : Num)) \226\134\146 (dimindex : ((A) -> Bool) -> Num)((UNIV : (A) -> Bool)) == n
      #|  (HAS_SIZE : ((N) -> Bool, Num) -> Bool)((UNIV : (N) -> Bool), (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))) == (FINITE : ((N) -> Bool) -> Bool)((UNIV : (N) -> Bool))
      #|  UNIV == {one}
      #|  (HAS_SIZE : ((Unit) -> Bool, Num) -> Bool)((UNIV : (Unit) -> Bool), 1)
      #|  {(i : Num) | i < (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))} == op_dot_dot(0, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) - 1)
      #|  1
      #|  \226\136\131 x : Num, IN(x, op_dot_dot(1, (dimindex : ((A) -> Bool) -> Num)((UNIV : (A) -> Bool))))
      #|  (UNIV : (Finite_image[A]) -> Bool) == (IMAGE : ((Num) -> Finite_image[A], (Num) -> Bool, Finite_image[A]) -> Bool)((finite_index : (Num) -> Finite_image[A]), op_dot_dot(1, (dimindex : ((A) -> Bool) -> Num)((UNIV : (A) -> Bool))))
      #|  \226\136\128 s : (A) -> Bool, (HAS_SIZE : ((Finite_image[A]) -> Bool, Num) -> Bool)((UNIV : (Finite_image[A]) -> Bool), (dimindex : ((A) -> Bool) -> Num)(s))
      #|  \226\136\128 s : (A) -> Bool, (CARD : ((Finite_image[A]) -> Bool) -> Num)((UNIV : (Finite_image[A]) -> Bool)) == (dimindex : ((A) -> Bool) -> Num)(s)
      #|  (FINITE : ((Finite_image[A]) -> Bool) -> Bool)((UNIV : (Finite_image[A]) -> Bool))
      #|  (t : (A) -> Bool)
      #|  \226\136\128 s : (Finite_image[A]) -> Bool, \226\136\128 t : (A) -> Bool, dimindex(s) == dimindex(t)
      #|  \226\136\128 i : Finite_image[A], (existsunique : ((Num) -> Bool) -> Bool)((n : Num) => 1 <= n && n <= (dimindex : ((A) -> Bool) -> Num)((UNIV : (A) -> Bool)) && (finite_index : (Num) -> Finite_image[A])(n) == i)
      #|  \226\136\128 i : Num, \226\136\128 j : Num, 1 <= i && i <= (dimindex : ((A) -> Bool) -> Num)((UNIV : (A) -> Bool)) && 1 <= j && j <= (dimindex : ((A) -> Bool) -> Num)((UNIV : (A) -> Bool)) \226\134\146 ((finite_index : (Num) -> Finite_image[A])(i) == (finite_index : (Num) -> Finite_image[A])(j)) == (i == j)
      #|  (\226\136\128 k : Finite_image[N], (P : (Finite_image[N]) -> Bool)(k)) == (\226\136\128 i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) \226\134\146 P((finite_index : (Num) -> Finite_image[N])(i)))
      #|  \226\136\131 f : (Finite_image[B]) -> A, true
      #|  (op_dollar : (Cart[A, N], Num) -> A)((x : Cart[A, N]), (i : Num)) == dest_cart(x, finite_index(i))
      #|  \226\136\128 x : Cart[A, B], \226\136\128 y : Cart[A, B], (x == y) == (\226\136\128 i : Num, 1 <= i && i <= (dimindex : ((B) -> Bool) -> Num)((UNIV : (B) -> Bool)) \226\134\146 (op_dollar : (Cart[A, B], Num) -> A)(x, i) == (op_dollar : (Cart[A, B], Num) -> A)(y, i))
      #|  (lambda : ((Num) -> A) -> Cart[A, B])((g : (Num) -> A)) == (select : ((Cart[A, B]) -> Bool) -> Cart[A, B])((f : Cart[A, B]) => \226\136\128 i : Num, 1 <= i && i <= (dimindex : ((B) -> Bool) -> Num)((UNIV : (B) -> Bool)) \226\134\146 (op_dollar : (Cart[A, B], Num) -> A)(f, i) == g(i))
      #|  (mk_cart : ((Finite_image[B]) -> A) -> Cart[A, B])((k : Finite_image[B]) => (g : (Num) -> A)((select : ((Num) -> Bool) -> Num)((i : Num) => 1 <= i && i <= (dimindex : ((B) -> Bool) -> Num)((UNIV : (B) -> Bool)) && (finite_index : (Num) -> Finite_image[B])(i) == k)))
      #|  \226\136\128 i : Num, 1 <= i && i <= (dimindex : ((B) -> Bool) -> Num)((UNIV : (B) -> Bool)) \226\134\146 (op_dollar : (Cart[A, B], Num) -> A)((lambda : ((Num) -> A) -> Cart[A, B])((g : (Num) -> A)), i) == g(i)
      #|  \226\136\128 f : Cart[A, B], \226\136\128 g : (Num) -> A, (\226\136\128 i : Num, 1 <= i && i <= (dimindex : ((B) -> Bool) -> Num)((UNIV : (B) -> Bool)) \226\134\146 (op_dollar : (Cart[A, B], Num) -> A)(f, i) == g(i)) == ((lambda : ((Num) -> A) -> Cart[A, B])(g) == f)
      #|  \226\136\128 g : Cart[A, B], lambda((i : Num) => op_dollar(g, i)) == g
      #|  \226\136\128 i : Num, \226\136\131 k : Num, 1 <= k && k <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && (\226\136\128 x : Cart[A, N], (op_dollar : (Cart[A, N], Num) -> A)(x, i) == (op_dollar : (Cart[A, N], Num) -> A)(x, k))
      #|  \226\136\128 i : Num, \226\136\131 k : Num, 1 <= k && k <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && (\226\136\128 x : Cart[A, N], (op_dollar : (Cart[A, N], Num) -> A)(x, i) == (op_dollar : (Cart[A, N], Num) -> A)(x, k)) && (\226\136\128 y : Cart[B, N], (op_dollar : (Cart[B, N], Num) -> B)(y, i) == (op_dollar : (Cart[B, N], Num) -> B)(y, k))
      #|  \226\136\128 x : Cart[A, N], \226\136\128 y : Cart[A, N], (x == y) == (\226\136\128 i : Num, op_dollar(x, i) == op_dollar(y, i))
      #|  1 <= (a : Num) \226\134\146 1 <= a + (b : Num)
      #|  1
      #|  \226\136\131 x : Num, IN(x, op_dot_dot(1, (dimindex : ((A) -> Bool) -> Num)((UNIV : (A) -> Bool)) + (dimindex : ((B) -> Bool) -> Num)((UNIV : (B) -> Bool))))
      #|  (pastecart : (Cart[A, M], Cart[A, N]) -> Cart[A, Finite_sum[M, N]])((f : Cart[A, M]), (g : Cart[A, N])) == (lambda : ((Num) -> A) -> Cart[A, Finite_sum[M, N]])((i : Num) => if i <= (dimindex : ((M) -> Bool) -> Num)((UNIV : (M) -> Bool)) { (op_dollar : (Cart[A, M], Num) -> A)(f, i) } else { (op_dollar : (Cart[A, N], Num) -> A)(g, i - (dimindex : ((M) -> Bool) -> Num)((UNIV : (M) -> Bool))) })
      #|  (fstcart : (Cart[A, Finite_sum[M, N]]) -> Cart[A, M])((f : Cart[A, Finite_sum[M, N]])) == lambda((i : Num) => op_dollar(f, i))
      #|  (sndcart : (Cart[A, Finite_sum[M, N]]) -> Cart[A, N])((f : Cart[A, Finite_sum[M, N]])) == (lambda : ((Num) -> A) -> Cart[A, N])((i : Num) => (op_dollar : (Cart[A, Finite_sum[M, N]], Num) -> A)(f, i + (dimindex : ((M) -> Bool) -> Num)((UNIV : (M) -> Bool))))
      #|  (UNIV : (Finite_sum[A, B]) -> Bool) == (IMAGE : ((Num) -> Finite_sum[A, B], (Num) -> Bool, Finite_sum[A, B]) -> Bool)((mk_finite_sum : (Num) -> Finite_sum[A, B]), op_dot_dot(1, (dimindex : ((A) -> Bool) -> Num)((UNIV : (A) -> Bool)) + (dimindex : ((B) -> Bool) -> Num)((UNIV : (B) -> Bool))))
      #|  (HAS_SIZE : ((Finite_sum[M, N]) -> Bool, Num) -> Bool)((UNIV : (Finite_sum[M, N]) -> Bool), (dimindex : ((M) -> Bool) -> Num)((UNIV : (M) -> Bool)) + (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)))
      #|  (dimindex : ((Finite_sum[M, N]) -> Bool) -> Num)((UNIV : (Finite_sum[M, N]) -> Bool)) == (dimindex : ((M) -> Bool) -> Num)((UNIV : (M) -> Bool)) + (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))
      #|  (a : Num) <= (b : Num) \226\134\146 a <= b + (c : Num)
      #|  \226\136\128 x : Cart[A, M], \226\136\128 y : Cart[A, N], fstcart(pastecart(x, y)) == x
      #|  1 <= (i : Num) \226\134\146 !(i + (a : Num) <= a)
      #|  1 <= (i : Num) && i <= (b : Num) \226\134\146 1 <= i + (a : Num) && i + a <= a + b
      #|  \226\136\128 x : Cart[A, M], \226\136\128 y : Cart[A, N], sndcart(pastecart(x, y)) == y
      #|  !((i : Num) <= (a : Num)) \226\134\146 i - a + a == i
      #|  !((i : Num) <= (a : Num)) \226\134\146 1 <= i - a
      #|  (i : Num) <= (a : Num) + (b : Num) \226\134\146 i - a <= b
      #|  \226\136\128 z : Cart[A, Finite_sum[M, N]], pastecart(fstcart(z), sndcart(z)) == z
      #|  \226\136\128 x : Cart[A, Finite_sum[M, N]], \226\136\128 y : Cart[A, Finite_sum[M, N]], (x == y) == (fstcart(x) == fstcart(y) && sndcart(x) == sndcart(y))
      #|  (\226\136\128 p : Cart[A, Finite_sum[M, N]], (P : (Cart[A, Finite_sum[M, N]]) -> Bool)(p)) == (\226\136\128 x : Cart[A, M], \226\136\128 y : Cart[A, N], P(pastecart(x, y)))
      #|  (\226\136\131 p : Cart[A, Finite_sum[M, N]], (P : (Cart[A, Finite_sum[M, N]]) -> Bool)(p)) == (\226\136\131 x : Cart[A, M], \226\136\131 y : Cart[A, N], P(pastecart(x, y)))
      #|  \226\136\128 x : Cart[A, M], \226\136\128 y : Cart[A, N], \226\136\128 w : Cart[A, M], \226\136\128 z : Cart[A, N], (pastecart(x, y) == pastecart(w, z)) == (x == w && y == z)
      #|  \226\136\128 x : Cart[A, Finite_sum[M, N]], \226\136\128 i : Num, 1 <= i && i <= (dimindex : ((M) -> Bool) -> Num)((UNIV : (M) -> Bool)) \226\134\146 (op_dollar : (Cart[A, M], Num) -> A)((fstcart : (Cart[A, Finite_sum[M, N]]) -> Cart[A, M])(x), i) == (op_dollar : (Cart[A, Finite_sum[M, N]], Num) -> A)(x, i)
      #|  \226\136\128 x : Cart[A, Finite_sum[M, N]], \226\136\128 i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) \226\134\146 (op_dollar : (Cart[A, N], Num) -> A)((sndcart : (Cart[A, Finite_sum[M, N]]) -> Cart[A, N])(x), i) == (op_dollar : (Cart[A, Finite_sum[M, N]], Num) -> A)(x, i + (dimindex : ((M) -> Bool) -> Num)((UNIV : (M) -> Bool)))
      #|  (dimindex : ((M) -> Bool) -> Num)((UNIV : (M) -> Bool)) + 1 <= (i : Num) \226\134\146 1 <= i
      #|  (i : Num) <= (dimindex : ((Finite_sum[M, N]) -> Bool) -> Num)((UNIV : (Finite_sum[M, N]) -> Bool))
      #|  (\226\136\128 u : Cart[A, M], \226\136\128 v : Cart[A, N], \226\136\128 i : Num, 1 <= i && i <= (dimindex : ((M) -> Bool) -> Num)((UNIV : (M) -> Bool)) \226\134\146 (op_dollar : (Cart[A, Finite_sum[M, N]], Num) -> A)((pastecart : (Cart[A, M], Cart[A, N]) -> Cart[A, Finite_sum[M, N]])(u, v), i) == (op_dollar : (Cart[A, M], Num) -> A)(u, i)) && (\226\136\128 u : Cart[A, M], \226\136\128 v : Cart[A, N], \226\136\128 i : Num, (dimindex : ((M) -> Bool) -> Num)((UNIV : (M) -> Bool)) + 1 <= i && i <= (dimindex : ((M) -> Bool) -> Num)((UNIV : (M) -> Bool)) + (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) \226\134\146 (op_dollar : (Cart[A, Finite_sum[M, N]], Num) -> A)((pastecart : (Cart[A, M], Cart[A, N]) -> Cart[A, Finite_sum[M, N]])(u, v), i) == (op_dollar : (Cart[A, N], Num) -> A)(v, i - (dimindex : ((M) -> Bool) -> Num)((UNIV : (M) -> Bool))))
      #|  1
      #|  \226\136\131 x : Num, IN(x, op_dot_dot(1, if (dimindex : ((B) -> Bool) -> Num)((UNIV : (B) -> Bool)) < (dimindex : ((A) -> Bool) -> Num)((UNIV : (A) -> Bool)) { (dimindex : ((A) -> Bool) -> Num)((UNIV : (A) -> Bool)) - (dimindex : ((B) -> Bool) -> Num)((UNIV : (B) -> Bool)) } else { 1 }))
      #|  (UNIV : (Finite_diff[A, B]) -> Bool) == (IMAGE : ((Num) -> Finite_diff[A, B], (Num) -> Bool, Finite_diff[A, B]) -> Bool)((mk_finite_diff : (Num) -> Finite_diff[A, B]), op_dot_dot(1, if (dimindex : ((B) -> Bool) -> Num)((UNIV : (B) -> Bool)) < (dimindex : ((A) -> Bool) -> Num)((UNIV : (A) -> Bool)) { (dimindex : ((A) -> Bool) -> Num)((UNIV : (A) -> Bool)) - (dimindex : ((B) -> Bool) -> Num)((UNIV : (B) -> Bool)) } else { 1 }))
      #|  (HAS_SIZE : ((Finite_diff[M, N]) -> Bool, Num) -> Bool)((UNIV : (Finite_diff[M, N]) -> Bool), if (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) < (dimindex : ((M) -> Bool) -> Num)((UNIV : (M) -> Bool)) { (dimindex : ((M) -> Bool) -> Num)((UNIV : (M) -> Bool)) - (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) } else { 1 })
      #|  (dimindex : ((Finite_diff[M, N]) -> Bool) -> Num)((UNIV : (Finite_diff[M, N]) -> Bool)) == (if (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) < (dimindex : ((M) -> Bool) -> Num)((UNIV : (M) -> Bool)) { (dimindex : ((M) -> Bool) -> Num)((UNIV : (M) -> Bool)) - (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) } else { 1 })
      #|  1
      #|  \226\136\131 x : Num, IN(x, op_dot_dot(1, (dimindex : ((A) -> Bool) -> Num)((UNIV : (A) -> Bool)) * (dimindex : ((B) -> Bool) -> Num)((UNIV : (B) -> Bool))))
      #|  (UNIV : (Finite_prod[A, B]) -> Bool) == (IMAGE : ((Num) -> Finite_prod[A, B], (Num) -> Bool, Finite_prod[A, B]) -> Bool)((mk_finite_prod : (Num) -> Finite_prod[A, B]), op_dot_dot(1, (dimindex : ((A) -> Bool) -> Num)((UNIV : (A) -> Bool)) * (dimindex : ((B) -> Bool) -> Num)((UNIV : (B) -> Bool))))
      #|  (HAS_SIZE : ((Finite_prod[M, N]) -> Bool, Num) -> Bool)((UNIV : (Finite_prod[M, N]) -> Bool), (dimindex : ((M) -> Bool) -> Num)((UNIV : (M) -> Bool)) * (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)))
      #|  (dimindex : ((Finite_prod[M, N]) -> Bool) -> Num)((UNIV : (Finite_prod[M, N]) -> Bool)) == (dimindex : ((M) -> Bool) -> Num)((UNIV : (M) -> Bool)) * (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))
      #|  (UNIV : (Tybit0[A]) -> Bool) == (IMAGE : ((Finite_sum[A, A]) -> Tybit0[A], (Finite_sum[A, A]) -> Bool, Tybit0[A]) -> Bool)((mktybit0 : (Finite_sum[A, A]) -> Tybit0[A]), (UNIV : (Finite_sum[A, A]) -> Bool))
      #|  (HAS_SIZE : ((Tybit0[A]) -> Bool, Num) -> Bool)((UNIV : (Tybit0[A]) -> Bool), 2 * (dimindex : ((A) -> Bool) -> Num)((UNIV : (A) -> Bool)))
      #|  (UNIV : (Tybit1[A]) -> Bool) == (IMAGE : ((Finite_sum[Finite_sum[A, A], Unit]) -> Tybit1[A], (Finite_sum[Finite_sum[A, A], Unit]) -> Bool, Tybit1[A]) -> Bool)((mktybit1 : (Finite_sum[Finite_sum[A, A], Unit]) -> Tybit1[A]), (UNIV : (Finite_sum[Finite_sum[A, A], Unit]) -> Bool))
      #|  (HAS_SIZE : ((Tybit1[A]) -> Bool, Num) -> Bool)((UNIV : (Tybit1[A]) -> Bool), 2 * (dimindex : ((A) -> Bool) -> Num)((UNIV : (A) -> Bool)) + 1)
      #|  (dimindex : ((Tybit0[A]) -> Bool) -> Num)((UNIV : (Tybit0[A]) -> Bool)) == 2 * (dimindex : ((A) -> Bool) -> Num)((UNIV : (A) -> Bool))
      #|  (dimindex : ((Tybit1[A]) -> Bool) -> Num)((UNIV : (Tybit1[A]) -> Bool)) == 2 * (dimindex : ((A) -> Bool) -> Num)((UNIV : (A) -> Bool)) + 1
      #|  (dimindex : ((Unit) -> Bool) -> Num)((UNIV : (Unit) -> Bool)) == 1 && (dimindex : ((Tybit0[A]) -> Bool) -> Num)((UNIV : (Tybit0[A]) -> Bool)) == 2 * (dimindex : ((A) -> Bool) -> Num)((UNIV : (A) -> Bool)) && (dimindex : ((Tybit1[A]) -> Bool) -> Num)((UNIV : (Tybit1[A]) -> Bool)) == 2 * (dimindex : ((A) -> Bool) -> Num)((UNIV : (A) -> Bool)) + 1
      #|  (FINITE : ((Unit) -> Bool) -> Bool)((UNIV : (Unit) -> Bool))
      #|  (FINITE : ((Tybit0[A]) -> Bool) -> Bool)((UNIV : (Tybit0[A]) -> Bool))
      #|  (FINITE : ((Tybit1[A]) -> Bool) -> Bool)((UNIV : (Tybit1[A]) -> Bool))
      #|  (FINITE : ((Unit) -> Bool) -> Bool)((UNIV : (Unit) -> Bool)) && (FINITE : ((Tybit0[A]) -> Bool) -> Bool)((UNIV : (Tybit0[A]) -> Bool)) && (FINITE : ((Tybit1[A]) -> Bool) -> Bool)((UNIV : (Tybit1[A]) -> Bool))
      #|  ((dimindex : ((A) -> Bool) -> Num)((UNIV : (A) -> Bool)) == (n : Num)) == ((dimindex : ((A) -> Bool) -> Num)((s : (A) -> Bool)) == NUMERAL(n)) && ((dimindex : ((A) -> Bool) -> Num)((UNIV : (A) -> Bool)) == n) == ((dimindex : ((Tybit0[A]) -> Bool) -> Num)((UNIV : (Tybit0[A]) -> Bool)) == BIT0(n)) && ((dimindex : ((A) -> Bool) -> Num)((UNIV : (A) -> Bool)) == n) == ((dimindex : ((Tybit1[A]) -> Bool) -> Num)((UNIV : (Tybit1[A]) -> Bool)) == BIT1(n)) && (dimindex : ((Unit) -> Bool) -> Num)((UNIV : (Unit) -> Bool)) == BIT1(_0)
      #|  (n : Num)
      #|  (HAS_SIZE : ((A) -> Bool, Num) -> Bool)((UNIV : (A) -> Bool), (n : Num)) == ((FINITE : ((A) -> Bool) -> Bool)((UNIV : (A) -> Bool)) && (dimindex : ((A) -> Bool) -> Num)((UNIV : (A) -> Bool)) == n)
      #|  (HAS_SIZE : ((A) -> Bool, Num) -> Bool)((UNIV : (A) -> Bool))
      #|  (dimindex : ((2) -> Bool) -> Num)((UNIV : (2) -> Bool)) == 2
      #|  (dimindex : ((3) -> Bool) -> Num)((UNIV : (3) -> Bool)) == 3
      #|  (dimindex : ((4) -> Bool) -> Num)((UNIV : (4) -> Bool)) == 4
      #|  :2
      #|  :3
      #|  :4
      #|  (n : Num) < (i : Num) && !(i == SUC(n)) \226\134\146 SUC(n) < i
      #|  1 <= SUC((n : Num))
      #|  (i : Num) <= (n : Num) \226\134\146 !(i == SUC(n))
      #|  (lambda : ((Num) -> A) -> Cart[A, N])((i : Num) => if i == SUC((n : Num)) { (select : ((A) -> Bool) -> A)((x : A) => false) } else { (op_dollar : (Cart[A, N], Num) -> A)((v : Cart[A, N]), i) })
      #|  op_dollar((v : Cart[A, N]), SUC((n : Num)))
      #|  (v : Cart[A, N])
      #|  SUC((n : Num)) <= (m : Num) \226\134\146 n <= m
      #|  1 <= SUC((n : Num))
      #|  (IMAGE : (((A, Cart[A, N])) -> Cart[A, N], ((A, Cart[A, N])) -> Bool, Cart[A, N]) -> Bool)(fn { ((x : A), (v : Cart[A, N])) => (lambda : ((Num) -> A) -> Cart[A, N])((i : Num) => if i == SUC((n : Num)) { x } else { (op_dollar : (Cart[A, N], Num) -> A)(v, i) }) }, {((x : A), (v : Cart[A, N])) | (IN : (A, (A) -> Bool) -> Bool)(x, {(x : A) | (P : (Num, A) -> Bool)(SUC(n), x)}) && (IN : (Cart[A, N], (Cart[A, N]) -> Bool) -> Bool)(v, {(v : Cart[A, N]) | (\226\136\128 i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && i <= n \226\134\146 P(i, (op_dollar : (Cart[A, N], Num) -> A)(v, i))) && (\226\136\128 i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && n < i \226\134\146 (op_dollar : (Cart[A, N], Num) -> A)(v, i) == (select : ((A) -> Bool) -> A)((x : A) => false))})})
      #|  {(v : Cart[A, N]) | \226\136\128 i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) \226\134\146 (op_dollar : (Cart[A, N], Num) -> A)(v, i) == (select : ((A) -> Bool) -> A)((x : A) => false)} == {(lambda : ((Num) -> A) -> Cart[A, N])((i : Num) => (select : ((A) -> Bool) -> A)((x : A) => false))}
      #|  (1 <= (i : Num) && i <= (n : Num) && 0 < i) == (1 <= i && i <= n)
      #|  (1 <= (i : Num) && i <= (n : Num) && i <= 0) == false
      #|  (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))
      #|  \226\136\128 n : Num, n <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) \226\134\146 (FINITE : ((Cart[A, N]) -> Bool) -> Bool)({(v : Cart[A, N]) | (\226\136\128 i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && i <= n \226\134\146 (P : (Num, A) -> Bool)(i, (op_dollar : (Cart[A, N], Num) -> A)(v, i))) && (\226\136\128 i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && n < i \226\134\146 (op_dollar : (Cart[A, N], Num) -> A)(v, i) == (select : ((A) -> Bool) -> A)((x : A) => false))})
      #|  \226\136\128 P : (Num, A) -> Bool, (\226\136\128 i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) \226\134\146 (FINITE : ((A) -> Bool) -> Bool)({(x : A) | P(i, x)})) \226\134\146 (FINITE : ((Cart[A, N]) -> Bool) -> Bool)({(v : Cart[A, N]) | \226\136\128 i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) \226\134\146 P(i, (op_dollar : (Cart[A, N], Num) -> A)(v, i))})
      #|  (mk_cart : ((Finite_image[N]) -> A) -> Cart[A, N])
      #|  (HAS_SIZE : (((Finite_image[N]) -> A) -> Bool, Num) -> Bool)((UNIV : ((Finite_image[N]) -> A) -> Bool), EXP((m : Num), (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))))
      #|  \226\136\128 m : Num, (HAS_SIZE : ((A) -> Bool, Num) -> Bool)((UNIV : (A) -> Bool), m) \226\134\146 (HAS_SIZE : ((Cart[A, N]) -> Bool, Num) -> Bool)((UNIV : (Cart[A, N]) -> Bool), EXP(m, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))))
      #|  (FINITE : ((A) -> Bool) -> Bool)((UNIV : (A) -> Bool)) \226\134\146 (CARD : ((Cart[A, N]) -> Bool) -> Num)((UNIV : (Cart[A, N]) -> Bool)) == EXP((CARD : ((A) -> Bool) -> Num)((UNIV : (A) -> Bool)), (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)))
      #|  (FINITE : ((A) -> Bool) -> Bool)((UNIV : (A) -> Bool)) \226\134\146 (FINITE : ((Cart[A, N]) -> Bool) -> Bool)((UNIV : (Cart[A, N]) -> Bool))
      #|  (vector : (List[A]) -> Cart[A, N])((l : List[A])) == lambda((i : Num) => EL(i - 1, l))
      #|  \226\136\128 P : (Cart[A, M], Cart[A, N]) -> Bool, \226\136\128 a : Cart[A, M], \226\136\128 b : Cart[A, N], IN(pastecart(a, b), {pastecart((x : Cart[A, M]), (y : Cart[A, N])) | P(x, y)}) == P(a, b)
      #|  (PCROSS : ((Cart[A, M]) -> Bool, (Cart[A, N]) -> Bool, Cart[A, Finite_sum[M, N]]) -> Bool)((s : (Cart[A, M]) -> Bool), (t : (Cart[A, N]) -> Bool)) == {pastecart((x : Cart[A, M]), (y : Cart[A, N])) | IN(x, s) && IN(y, t)}
      #|  (\226\136\128 z : Cart[A, Finite_sum[M, N]], IN(z, PCROSS((s : (Cart[A, M]) -> Bool), (t : (Cart[A, N]) -> Bool))) \226\134\146 (P : (Cart[A, Finite_sum[M, N]]) -> Bool)(z)) == (\226\136\128 x : Cart[A, M], \226\136\128 y : Cart[A, N], IN(x, s) && IN(y, t) \226\134\146 P(pastecart(x, y)))
      #|  (\226\136\131 z : Cart[A, Finite_sum[M, N]], IN(z, PCROSS((s : (Cart[A, M]) -> Bool), (t : (Cart[A, N]) -> Bool))) && (P : (Cart[A, Finite_sum[M, N]]) -> Bool)(z)) == (\226\136\131 x : Cart[A, M], \226\136\131 y : Cart[A, N], IN(x, s) && IN(y, t) && P(pastecart(x, y)))
      #|  \226\136\128 s : (Cart[A, M]) -> Bool, \226\136\128 t : (Cart[A, N]) -> Bool, \226\136\128 x : Cart[A, M], \226\136\128 y : Cart[A, N], IN(pastecart(x, y), PCROSS(s, t)) == (IN(x, s) && IN(y, t))
      #|  \226\136\128 s : (Cart[A, M]) -> Bool, \226\136\128 t : (Cart[A, N]) -> Bool, (PCROSS(s, t) == {}) == (s == {} || t == {})
      #|  (\226\136\128 s : (Cart[A, M]) -> Bool, (PCROSS : ((Cart[A, M]) -> Bool, (Cart[A, N]) -> Bool, Cart[A, Finite_sum[M, N]]) -> Bool)(s, ({} : (Cart[A, N]) -> Bool)) == ({} : (Cart[A, Finite_sum[M, N]]) -> Bool)) && (\226\136\128 t : (Cart[A, N]) -> Bool, (PCROSS : ((Cart[A, M]) -> Bool, (Cart[A, N]) -> Bool, Cart[A, Finite_sum[M, N]]) -> Bool)(({} : (Cart[A, M]) -> Bool), t) == ({} : (Cart[A, Finite_sum[M, N]]) -> Bool))
      #|  \226\136\128 x : Cart[A, M], \226\136\128 y : Cart[A, N], PCROSS({x}, {y}) == {pastecart(x, y)}
      #|  \226\136\128 s : (Cart[A, M]) -> Bool, \226\136\128 t : (Cart[A, N]) -> Bool, \226\136\128 s' : (Cart[A, M]) -> Bool, \226\136\128 t' : (Cart[A, N]) -> Bool, SUBSET(PCROSS(s, t), PCROSS(s', t')) == (s == {} || t == {} || SUBSET(s, s') && SUBSET(t, t'))
      #|  \226\136\128 s : (Cart[A, M]) -> Bool, \226\136\128 t : (Cart[A, N]) -> Bool, \226\136\128 s' : (Cart[A, M]) -> Bool, \226\136\128 t' : (Cart[A, N]) -> Bool, SUBSET(s, s') && SUBSET(t, t') \226\134\146 SUBSET(PCROSS(s, t), PCROSS(s', t'))
      #|  \226\136\128 s : (Cart[Real, M]) -> Bool, \226\136\128 s' : (Cart[Real, M]) -> Bool, \226\136\128 t : (Cart[Real, N]) -> Bool, \226\136\128 t' : (Cart[Real, N]) -> Bool, (PCROSS(s, t) == PCROSS(s', t')) == ((s == {} || t == {}) && (s' == {} || t' == {}) || s == s' && t == t')
      #|  (PCROSS : ((Cart[A, M]) -> Bool, (Cart[A, N]) -> Bool, Cart[A, Finite_sum[M, N]]) -> Bool)((UNIV : (Cart[A, M]) -> Bool), (UNIV : (Cart[A, N]) -> Bool)) == (UNIV : (Cart[A, Finite_sum[M, N]]) -> Bool)
      #|  (z : Cart[A, Finite_sum[M, N]]) => (fstcart(z), sndcart(z))
      #|  GABS((f : ((Cart[A, M], Cart[A, N])) -> Cart[A, Finite_sum[M, N]]) => \226\136\128 x : Cart[A, M], \226\136\128 y : Cart[A, N], GEQ(f((x, y)), pastecart(x, y)))
      #|  (k : Num)
      #|  (m : Num) * (n : Num)
      #|  \226\136\128 s : (Cart[A, M]) -> Bool, \226\136\128 t : (Cart[A, N]) -> Bool, \226\136\128 m : Num, \226\136\128 n : Num, HAS_SIZE(s, m) && HAS_SIZE(t, n) \226\134\146 HAS_SIZE(PCROSS(s, t), m * n)
      #|  \226\136\128 s : (Cart[A, M]) -> Bool, \226\136\128 t : (Cart[A, N]) -> Bool, FINITE(s) && FINITE(t) \226\134\146 FINITE(PCROSS(s, t))
      #|  IMAGE(sndcart, PCROSS((s : (Cart[A, M]) -> Bool), (t : (Cart[A, N]) -> Bool)))
      #|  IMAGE(fstcart, PCROSS((s : (Cart[A, M]) -> Bool), (t : (Cart[A, N]) -> Bool)))
      #|  (t : (Cart[A, N]) -> Bool) == {}
      #|  (s : (Cart[A, M]) -> Bool) == {}
      #|  \226\136\128 s : (Cart[A, M]) -> Bool, \226\136\128 t : (Cart[A, N]) -> Bool, FINITE(PCROSS(s, t)) == (s == {} || t == {} || FINITE(s) && FINITE(t))
      #|  \226\136\128 s : (Cart[Real, M]) -> Bool, \226\136\128 t : (Cart[Real, N]) -> Bool, IMAGE(fstcart, PCROSS(s, t)) == (if t == {} { {} } else { s })
      #|  \226\136\128 s : (Cart[Real, M]) -> Bool, \226\136\128 t : (Cart[Real, N]) -> Bool, IMAGE(sndcart, PCROSS(s, t)) == (if s == {} { {} } else { t })
      #|  (\226\136\128 s : (Cart[A, M]) -> Bool, \226\136\128 t : (Cart[A, N]) -> Bool, \226\136\128 u : (Cart[A, N]) -> Bool, PCROSS(s, INTER(t, u)) == INTER(PCROSS(s, t), PCROSS(s, u))) && (\226\136\128 s : (Cart[A, M]) -> Bool, \226\136\128 t : (Cart[A, M]) -> Bool, \226\136\128 u : (Cart[A, N]) -> Bool, PCROSS(INTER(s, t), u) == INTER(PCROSS(s, u), PCROSS(t, u)))
      #|  (\226\136\128 s : (Cart[A, M]) -> Bool, \226\136\128 t : (Cart[A, N]) -> Bool, \226\136\128 u : (Cart[A, N]) -> Bool, PCROSS(s, UNION(t, u)) == UNION(PCROSS(s, t), PCROSS(s, u))) && (\226\136\128 s : (Cart[A, M]) -> Bool, \226\136\128 t : (Cart[A, M]) -> Bool, \226\136\128 u : (Cart[A, N]) -> Bool, PCROSS(UNION(s, t), u) == UNION(PCROSS(s, u), PCROSS(t, u)))
      #|  (\226\136\128 s : (Cart[A, M]) -> Bool, \226\136\128 t : (Cart[A, N]) -> Bool, \226\136\128 u : (Cart[A, N]) -> Bool, PCROSS(s, DIFF(t, u)) == DIFF(PCROSS(s, t), PCROSS(s, u))) && (\226\136\128 s : (Cart[A, M]) -> Bool, \226\136\128 t : (Cart[A, M]) -> Bool, \226\136\128 u : (Cart[A, N]) -> Bool, PCROSS(DIFF(s, t), u) == DIFF(PCROSS(s, u), PCROSS(t, u)))
      #|  \226\136\128 s : (Cart[A, M]) -> Bool, \226\136\128 s' : (Cart[A, M]) -> Bool, \226\136\128 t : (Cart[A, N]) -> Bool, \226\136\128 t' : (Cart[A, N]) -> Bool, INTER(PCROSS(s, t), PCROSS(s', t')) == PCROSS(INTER(s, s'), INTER(t, t'))
      #|  (\226\136\128 f : ((Cart[A, M]) -> Bool) -> Bool, \226\136\128 g : ((Cart[A, N]) -> Bool) -> Bool, PCROSS(UNIONS(f), UNIONS(g)) == UNIONS({PCROSS((s : (Cart[A, M]) -> Bool), (t : (Cart[A, N]) -> Bool)) | IN(s, f) && IN(t, g)})) && (\226\136\128 s : (Cart[A, M]) -> Bool, \226\136\128 f : ((Cart[A, N]) -> Bool) -> Bool, PCROSS(s, UNIONS(f)) == UNIONS({PCROSS(s, (t : (Cart[A, N]) -> Bool)) | IN(t, f)})) && (\226\136\128 f : ((Cart[A, M]) -> Bool) -> Bool, \226\136\128 t : (Cart[A, N]) -> Bool, PCROSS(UNIONS(f), t) == UNIONS({PCROSS((s : (Cart[A, M]) -> Bool), t) | IN(s, f)}))
      #|  (\226\136\128 f : ((Cart[A, M]) -> Bool) -> Bool, \226\136\128 g : ((Cart[A, N]) -> Bool) -> Bool, PCROSS(INTERS(f), INTERS(g)) == (if f == {} { INTERS({PCROSS(UNIV, (t : (Cart[A, N]) -> Bool)) | IN(t, g)}) } else { if g == {} { INTERS({PCROSS((s : (Cart[A, M]) -> Bool), UNIV) | IN(s, f)}) } else { INTERS({PCROSS((s : (Cart[A, M]) -> Bool), (t : (Cart[A, N]) -> Bool)) | IN(s, f) && IN(t, g)}) } })) && (\226\136\128 s : (Cart[A, M]) -> Bool, \226\136\128 f : ((Cart[A, N]) -> Bool) -> Bool, PCROSS(s, INTERS(f)) == (if f == {} { PCROSS(s, UNIV) } else { INTERS({PCROSS(s, (t : (Cart[A, N]) -> Bool)) | IN(t, f)}) })) && (\226\136\128 f : ((Cart[A, M]) -> Bool) -> Bool, \226\136\128 t : (Cart[A, N]) -> Bool, PCROSS(INTERS(f), t) == (if f == {} { PCROSS(UNIV, t) } else { INTERS({PCROSS((s : (Cart[A, M]) -> Bool), t) | IN(s, f)}) }))
      #|  \226\136\128 s : (Cart[A, M]) -> Bool, \226\136\128 t : (Cart[A, N]) -> Bool, \226\136\128 s' : (Cart[A, M]) -> Bool, \226\136\128 t' : (Cart[A, N]) -> Bool, DISJOINT(PCROSS(s, t), PCROSS(s', t')) == (DISJOINT(s, s') || DISJOINT(t, t'))
      #|dimindex =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#=:fun(num,fun(num,bool)) (#dimindex:fun(fun('A,bool),num) s:fun('A,bool))) (((#COND:fun(bool,fun(num,fun(num,num))) (#FINITE:fun(fun('A,bool),bool) #UNIV:fun('A,bool))) (#CARD:fun(fun('A,bool),num) #UNIV:fun('A,bool))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))
      #|DIMINDEX_NONZERO =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) (#dimindex:fun(fun('A,bool),num) s:fun('A,bool))) (#NUMERAL:fun(num,num) #_0:num)))))
      #|DIMINDEX_GE_1 =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#<=:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) (#dimindex:fun(fun('A,bool),num) s:fun('A,bool)))))
      #|DIMINDEX_UNIV =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#=:fun(num,fun(num,bool)) (#dimindex:fun(fun('A,bool),num) s:fun('A,bool))) (#dimindex:fun(fun('A,bool),num) #UNIV:fun('A,bool)))))
      #|DIMINDEX_UNIQUE =  |- ((#==>:fun(bool,fun(bool,bool)) ((#HAS_SIZE:fun(fun('A,bool),fun(num,bool)) #UNIV:fun('A,bool)) n:num)) ((#=:fun(num,fun(num,bool)) (#dimindex:fun(fun('A,bool),num) #UNIV:fun('A,bool))) n:num))
      #|UNIV_HAS_SIZE_DIMINDEX =  |- ((#=:fun(bool,fun(bool,bool)) ((#HAS_SIZE:fun(fun('N,bool),fun(num,bool)) #UNIV:fun('N,bool)) (#dimindex:fun(fun('N,bool),num) #UNIV:fun('N,bool)))) (#FINITE:fun(fun('N,bool),bool) #UNIV:fun('N,bool)))
      #|HAS_SIZE_1 =  |- ((#HAS_SIZE:fun(fun(1,bool),fun(num,bool)) #UNIV:fun(1,bool)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))
      #|NUMSEG_LT_DIMINDEX =  |- ((#=:fun(fun(num,bool),fun(fun(num,bool),bool)) (#GSPEC:fun(fun(num,bool),fun(num,bool)) (\GEN%PVAR%1:num. (#?:fun(fun(num,bool),bool) (\i:num. (((#SETSPEC:fun(num,fun(bool,fun(num,bool))) GEN%PVAR%1:num) ((#<:fun(num,fun(num,bool)) i:num) (#dimindex:fun(fun('N,bool),num) #UNIV:fun('N,bool)))) i:num)))))) ((#..:fun(num,fun(num,fun(num,bool))) (#NUMERAL:fun(num,num) #_0:num)) ((#-:fun(num,fun(num,num)) (#dimindex:fun(fun('N,bool),num) #UNIV:fun('N,bool))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))
      #|DIMINDEX_1 =  |- ((#=:fun(num,fun(num,bool)) (#dimindex:fun(fun(1,bool),num) #UNIV:fun(1,bool))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))
      #|finite_image_tybij =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(finite_image('A),bool),bool) (\a:finite_image('A). ((#=:fun(finite_image('A),fun(finite_image('A),bool)) (#finite_index:fun(num,finite_image('A)) (#dest_finite_image:fun(finite_image('A),num) a:finite_image('A)))) a:finite_image('A))))) (#forall:fun(fun(num,bool),bool) (\r:num. ((#=:fun(bool,fun(bool,bool)) ((#IN:fun(num,fun(fun(num,bool),bool)) r:num) ((#..:fun(num,fun(num,fun(num,bool))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) (#dimindex:fun(fun('A,bool),num) #UNIV:fun('A,bool))))) ((#=:fun(num,fun(num,bool)) (#dest_finite_image:fun(finite_image('A),num) (#finite_index:fun(num,finite_image('A)) r:num))) r:num)))))
      #|FINITE_IMAGE_IMAGE =  |- ((#=:fun(fun(finite_image('A),bool),fun(fun(finite_image('A),bool),bool)) #UNIV:fun(finite_image('A),bool)) ((#IMAGE:fun(fun(num,finite_image('A)),fun(fun(num,bool),fun(finite_image('A),bool))) #finite_index:fun(num,finite_image('A))) ((#..:fun(num,fun(num,fun(num,bool))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) (#dimindex:fun(fun('A,bool),num) #UNIV:fun('A,bool)))))
      #|HAS_SIZE_FINITE_IMAGE =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#HAS_SIZE:fun(fun(finite_image('A),bool),fun(num,bool)) #UNIV:fun(finite_image('A),bool)) (#dimindex:fun(fun('A,bool),num) s:fun('A,bool)))))
      #|CARD_FINITE_IMAGE =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#=:fun(num,fun(num,bool)) (#CARD:fun(fun(finite_image('A),bool),num) #UNIV:fun(finite_image('A),bool))) (#dimindex:fun(fun('A,bool),num) s:fun('A,bool)))))
      #|FINITE_FINITE_IMAGE =  |- (#FINITE:fun(fun(finite_image('A),bool),bool) #UNIV:fun(finite_image('A),bool))
      #|DIMINDEX_FINITE_IMAGE =  |- (#forall:fun(fun(fun(finite_image('A),bool),bool),bool) (\s:fun(finite_image('A),bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#=:fun(num,fun(num,bool)) (#dimindex:fun(fun(finite_image('A),bool),num) s:fun(finite_image('A),bool))) (#dimindex:fun(fun('A,bool),num) t:fun('A,bool)))))))
      #|FINITE_INDEX_WORKS =  |- (#forall:fun(fun(finite_image('A),bool),bool) (\i:finite_image('A). (#?!:fun(fun(num,bool),bool) (\n:num. ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) n:num)) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) n:num) (#dimindex:fun(fun('A,bool),num) #UNIV:fun('A,bool)))) ((#=:fun(finite_image('A),fun(finite_image('A),bool)) (#finite_index:fun(num,finite_image('A)) n:num)) i:finite_image('A))))))))
      #|FINITE_INDEX_INJ =  |- (#forall:fun(fun(num,bool),bool) (\i:num. (#forall:fun(fun(num,bool),bool) (\j:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) i:num)) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) i:num) (#dimindex:fun(fun('A,bool),num) #UNIV:fun('A,bool)))) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) j:num)) ((#<=:fun(num,fun(num,bool)) j:num) (#dimindex:fun(fun('A,bool),num) #UNIV:fun('A,bool))))))) ((#=:fun(bool,fun(bool,bool)) ((#=:fun(finite_image('A),fun(finite_image('A),bool)) (#finite_index:fun(num,finite_image('A)) i:num)) (#finite_index:fun(num,finite_image('A)) j:num))) ((#=:fun(num,fun(num,bool)) i:num) j:num)))))))
      #|FORALL_FINITE_INDEX =  |- ((#=:fun(bool,fun(bool,bool)) (#forall:fun(fun(finite_image('N),bool),bool) (\k:finite_image('N). (P:fun(finite_image('N),bool) k:finite_image('N))))) (#forall:fun(fun(num,bool),bool) (\i:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) i:num)) ((#<=:fun(num,fun(num,bool)) i:num) (#dimindex:fun(fun('N,bool),num) #UNIV:fun('N,bool))))) (P:fun(finite_image('N),bool) (#finite_index:fun(num,finite_image('N)) i:num))))))
      #|cart_tybij =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(cart('A,'B),bool),bool) (\a:cart('A,'B). ((#=:fun(cart('A,'B),fun(cart('A,'B),bool)) (#mk_cart:fun(fun(finite_image('B),'A),cart('A,'B)) (#dest_cart:fun(cart('A,'B),fun(finite_image('B),'A)) a:cart('A,'B)))) a:cart('A,'B))))) (#forall:fun(fun(fun(finite_image('B),'A),bool),bool) (\r:fun(finite_image('B),'A). ((#=:fun(bool,fun(bool,bool)) #T:bool) ((#=:fun(fun(finite_image('B),'A),fun(fun(finite_image('B),'A),bool)) (#dest_cart:fun(cart('A,'B),fun(finite_image('B),'A)) (#mk_cart:fun(fun(finite_image('B),'A),cart('A,'B)) r:fun(finite_image('B),'A)))) r:fun(finite_image('B),'A))))))
      #|finite_index =  |- (#forall:fun(fun(cart('A,'N),bool),bool) (\x:cart('A,'N). (#forall:fun(fun(num,bool),bool) (\i:num. ((#=:fun('A,fun('A,bool)) ((#$:fun(cart('A,'N),fun(num,'A)) x:cart('A,'N)) i:num)) ((#dest_cart:fun(cart('A,'N),fun(finite_image('N),'A)) x:cart('A,'N)) (#finite_index:fun(num,finite_image('N)) i:num)))))))
      #|CART_EQ =  |- (#forall:fun(fun(cart('A,'B),bool),bool) (\x:cart('A,'B). (#forall:fun(fun(cart('A,'B),bool),bool) (\y:cart('A,'B). ((#=:fun(bool,fun(bool,bool)) ((#=:fun(cart('A,'B),fun(cart('A,'B),bool)) x:cart('A,'B)) y:cart('A,'B))) (#forall:fun(fun(num,bool),bool) (\i:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) i:num)) ((#<=:fun(num,fun(num,bool)) i:num) (#dimindex:fun(fun('B,bool),num) #UNIV:fun('B,bool))))) ((#=:fun('A,fun('A,bool)) ((#$:fun(cart('A,'B),fun(num,'A)) x:cart('A,'B)) i:num)) ((#$:fun(cart('A,'B),fun(num,'A)) y:cart('A,'B)) i:num))))))))))
      #|lambda =  |- (#forall:fun(fun(fun(num,'A),bool),bool) (\g:fun(num,'A). ((#=:fun(cart('A,'B),fun(cart('A,'B),bool)) (#lambda:fun(fun(num,'A),cart('A,'B)) g:fun(num,'A))) (#@:fun(fun(cart('A,'B),bool),cart('A,'B)) (\f:cart('A,'B). (#forall:fun(fun(num,bool),bool) (\i:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) i:num)) ((#<=:fun(num,fun(num,bool)) i:num) (#dimindex:fun(fun('B,bool),num) #UNIV:fun('B,bool))))) ((#=:fun('A,fun('A,bool)) ((#$:fun(cart('A,'B),fun(num,'A)) f:cart('A,'B)) i:num)) (g:fun(num,'A) i:num))))))))))
      #|LAMBDA_BETA =  |- (#forall:fun(fun(num,bool),bool) (\i:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) i:num)) ((#<=:fun(num,fun(num,bool)) i:num) (#dimindex:fun(fun('B,bool),num) #UNIV:fun('B,bool))))) ((#=:fun('A,fun('A,bool)) ((#$:fun(cart('A,'B),fun(num,'A)) (#lambda:fun(fun(num,'A),cart('A,'B)) g:fun(num,'A))) i:num)) (g:fun(num,'A) i:num)))))
      #|LAMBDA_UNIQUE =  |- (#forall:fun(fun(cart('A,'B),bool),bool) (\f:cart('A,'B). (#forall:fun(fun(fun(num,'A),bool),bool) (\g:fun(num,'A). ((#=:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\i:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) i:num)) ((#<=:fun(num,fun(num,bool)) i:num) (#dimindex:fun(fun('B,bool),num) #UNIV:fun('B,bool))))) ((#=:fun('A,fun('A,bool)) ((#$:fun(cart('A,'B),fun(num,'A)) f:cart('A,'B)) i:num)) (g:fun(num,'A) i:num)))))) ((#=:fun(cart('A,'B),fun(cart('A,'B),bool)) (#lambda:fun(fun(num,'A),cart('A,'B)) g:fun(num,'A))) f:cart('A,'B)))))))
      #|LAMBDA_ETA =  |- (#forall:fun(fun(cart('A,'B),bool),bool) (\g:cart('A,'B). ((#=:fun(cart('A,'B),fun(cart('A,'B),bool)) (#lambda:fun(fun(num,'A),cart('A,'B)) (\i:num. ((#$:fun(cart('A,'B),fun(num,'A)) g:cart('A,'B)) i:num)))) g:cart('A,'B))))
      #|FINITE_INDEX_INRANGE =  |- (#forall:fun(fun(num,bool),bool) (\i:num. (#?:fun(fun(num,bool),bool) (\k:num. ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) k:num)) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) k:num) (#dimindex:fun(fun('N,bool),num) #UNIV:fun('N,bool)))) (#forall:fun(fun(cart('A,'N),bool),bool) (\x:cart('A,'N). ((#=:fun('A,fun('A,bool)) ((#$:fun(cart('A,'N),fun(num,'A)) x:cart('A,'N)) i:num)) ((#$:fun(cart('A,'N),fun(num,'A)) x:cart('A,'N)) k:num))))))))))
      #|FINITE_INDEX_INRANGE_2 =  |- (#forall:fun(fun(num,bool),bool) (\i:num. (#?:fun(fun(num,bool),bool) (\k:num. ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) k:num)) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) k:num) (#dimindex:fun(fun('N,bool),num) #UNIV:fun('N,bool)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(cart('A,'N),bool),bool) (\x:cart('A,'N). ((#=:fun('A,fun('A,bool)) ((#$:fun(cart('A,'N),fun(num,'A)) x:cart('A,'N)) i:num)) ((#$:fun(cart('A,'N),fun(num,'A)) x:cart('A,'N)) k:num))))) (#forall:fun(fun(cart('B,'N),bool),bool) (\y:cart('B,'N). ((#=:fun('B,fun('B,bool)) ((#$:fun(cart('B,'N),fun(num,'B)) y:cart('B,'N)) i:num)) ((#$:fun(cart('B,'N),fun(num,'B)) y:cart('B,'N)) k:num)))))))))))
      #|CART_EQ_FULL =  |- (#forall:fun(fun(cart('A,'N),bool),bool) (\x:cart('A,'N). (#forall:fun(fun(cart('A,'N),bool),bool) (\y:cart('A,'N). ((#=:fun(bool,fun(bool,bool)) ((#=:fun(cart('A,'N),fun(cart('A,'N),bool)) x:cart('A,'N)) y:cart('A,'N))) (#forall:fun(fun(num,bool),bool) (\i:num. ((#=:fun('A,fun('A,bool)) ((#$:fun(cart('A,'N),fun(num,'A)) x:cart('A,'N)) i:num)) ((#$:fun(cart('A,'N),fun(num,'A)) y:cart('A,'N)) i:num)))))))))
      #|finite_sum_tybij =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(finite_sum('A,'B),bool),bool) (\a:finite_sum('A,'B). ((#=:fun(finite_sum('A,'B),fun(finite_sum('A,'B),bool)) (#mk_finite_sum:fun(num,finite_sum('A,'B)) (#dest_finite_sum:fun(finite_sum('A,'B),num) a:finite_sum('A,'B)))) a:finite_sum('A,'B))))) (#forall:fun(fun(num,bool),bool) (\r:num. ((#=:fun(bool,fun(bool,bool)) ((#IN:fun(num,fun(fun(num,bool),bool)) r:num) ((#..:fun(num,fun(num,fun(num,bool))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) ((#+:fun(num,fun(num,num)) (#dimindex:fun(fun('A,bool),num) #UNIV:fun('A,bool))) (#dimindex:fun(fun('B,bool),num) #UNIV:fun('B,bool)))))) ((#=:fun(num,fun(num,bool)) (#dest_finite_sum:fun(finite_sum('A,'B),num) (#mk_finite_sum:fun(num,finite_sum('A,'B)) r:num))) r:num)))))
      #|pastecart =  |- (#forall:fun(fun(cart('A,'M),bool),bool) (\f:cart('A,'M). (#forall:fun(fun(cart('A,'N),bool),bool) (\g:cart('A,'N). ((#=:fun(cart('A,finite_sum('M,'N)),fun(cart('A,finite_sum('M,'N)),bool)) ((#pastecart:fun(cart('A,'M),fun(cart('A,'N),cart('A,finite_sum('M,'N)))) f:cart('A,'M)) g:cart('A,'N))) (#lambda:fun(fun(num,'A),cart('A,finite_sum('M,'N))) (\i:num. (((#COND:fun(bool,fun('A,fun('A,'A))) ((#<=:fun(num,fun(num,bool)) i:num) (#dimindex:fun(fun('M,bool),num) #UNIV:fun('M,bool)))) ((#$:fun(cart('A,'M),fun(num,'A)) f:cart('A,'M)) i:num)) ((#$:fun(cart('A,'N),fun(num,'A)) g:cart('A,'N)) ((#-:fun(num,fun(num,num)) i:num) (#dimindex:fun(fun('M,bool),num) #UNIV:fun('M,bool))))))))))))
      #|fstcart =  |- (#forall:fun(fun(cart('A,finite_sum('M,'N)),bool),bool) (\f:cart('A,finite_sum('M,'N)). ((#=:fun(cart('A,'M),fun(cart('A,'M),bool)) (#fstcart:fun(cart('A,finite_sum('M,'N)),cart('A,'M)) f:cart('A,finite_sum('M,'N)))) (#lambda:fun(fun(num,'A),cart('A,'M)) (\i:num. ((#$:fun(cart('A,finite_sum('M,'N)),fun(num,'A)) f:cart('A,finite_sum('M,'N))) i:num))))))
      #|sndcart =  |- (#forall:fun(fun(cart('A,finite_sum('M,'N)),bool),bool) (\f:cart('A,finite_sum('M,'N)). ((#=:fun(cart('A,'N),fun(cart('A,'N),bool)) (#sndcart:fun(cart('A,finite_sum('M,'N)),cart('A,'N)) f:cart('A,finite_sum('M,'N)))) (#lambda:fun(fun(num,'A),cart('A,'N)) (\i:num. ((#$:fun(cart('A,finite_sum('M,'N)),fun(num,'A)) f:cart('A,finite_sum('M,'N))) ((#+:fun(num,fun(num,num)) i:num) (#dimindex:fun(fun('M,bool),num) #UNIV:fun('M,bool)))))))))
      #|FINITE_SUM_IMAGE =  |- ((#=:fun(fun(finite_sum('A,'B),bool),fun(fun(finite_sum('A,'B),bool),bool)) #UNIV:fun(finite_sum('A,'B),bool)) ((#IMAGE:fun(fun(num,finite_sum('A,'B)),fun(fun(num,bool),fun(finite_sum('A,'B),bool))) #mk_finite_sum:fun(num,finite_sum('A,'B))) ((#..:fun(num,fun(num,fun(num,bool))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) ((#+:fun(num,fun(num,num)) (#dimindex:fun(fun('A,bool),num) #UNIV:fun('A,bool))) (#dimindex:fun(fun('B,bool),num) #UNIV:fun('B,bool))))))
      #|DIMINDEX_HAS_SIZE_FINITE_SUM =  |- ((#HAS_SIZE:fun(fun(finite_sum('M,'N),bool),fun(num,bool)) #UNIV:fun(finite_sum('M,'N),bool)) ((#+:fun(num,fun(num,num)) (#dimindex:fun(fun('M,bool),num) #UNIV:fun('M,bool))) (#dimindex:fun(fun('N,bool),num) #UNIV:fun('N,bool))))
      #|DIMINDEX_FINITE_SUM =  |- ((#=:fun(num,fun(num,bool)) (#dimindex:fun(fun(finite_sum('M,'N),bool),num) #UNIV:fun(finite_sum('M,'N),bool))) ((#+:fun(num,fun(num,num)) (#dimindex:fun(fun('M,bool),num) #UNIV:fun('M,bool))) (#dimindex:fun(fun('N,bool),num) #UNIV:fun('N,bool))))
      #|FSTCART_PASTECART =  |- (#forall:fun(fun(cart('A,'M),bool),bool) (\x:cart('A,'M). (#forall:fun(fun(cart('A,'N),bool),bool) (\y:cart('A,'N). ((#=:fun(cart('A,'M),fun(cart('A,'M),bool)) (#fstcart:fun(cart('A,finite_sum('M,'N)),cart('A,'M)) ((#pastecart:fun(cart('A,'M),fun(cart('A,'N),cart('A,finite_sum('M,'N)))) x:cart('A,'M)) y:cart('A,'N)))) x:cart('A,'M))))))
      #|SNDCART_PASTECART =  |- (#forall:fun(fun(cart('A,'M),bool),bool) (\x:cart('A,'M). (#forall:fun(fun(cart('A,'N),bool),bool) (\y:cart('A,'N). ((#=:fun(cart('A,'N),fun(cart('A,'N),bool)) (#sndcart:fun(cart('A,finite_sum('M,'N)),cart('A,'N)) ((#pastecart:fun(cart('A,'M),fun(cart('A,'N),cart('A,finite_sum('M,'N)))) x:cart('A,'M)) y:cart('A,'N)))) y:cart('A,'N))))))
      #|PASTECART_FST_SND =  |- (#forall:fun(fun(cart('A,finite_sum('M,'N)),bool),bool) (\z:cart('A,finite_sum('M,'N)). ((#=:fun(cart('A,finite_sum('M,'N)),fun(cart('A,finite_sum('M,'N)),bool)) ((#pastecart:fun(cart('A,'M),fun(cart('A,'N),cart('A,finite_sum('M,'N)))) (#fstcart:fun(cart('A,finite_sum('M,'N)),cart('A,'M)) z:cart('A,finite_sum('M,'N)))) (#sndcart:fun(cart('A,finite_sum('M,'N)),cart('A,'N)) z:cart('A,finite_sum('M,'N))))) z:cart('A,finite_sum('M,'N)))))
      #|PASTECART_EQ =  |- (#forall:fun(fun(cart('A,finite_sum('M,'N)),bool),bool) (\x:cart('A,finite_sum('M,'N)). (#forall:fun(fun(cart('A,finite_sum('M,'N)),bool),bool) (\y:cart('A,finite_sum('M,'N)). ((#=:fun(bool,fun(bool,bool)) ((#=:fun(cart('A,finite_sum('M,'N)),fun(cart('A,finite_sum('M,'N)),bool)) x:cart('A,finite_sum('M,'N))) y:cart('A,finite_sum('M,'N)))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(cart('A,'M),fun(cart('A,'M),bool)) (#fstcart:fun(cart('A,finite_sum('M,'N)),cart('A,'M)) x:cart('A,finite_sum('M,'N)))) (#fstcart:fun(cart('A,finite_sum('M,'N)),cart('A,'M)) y:cart('A,finite_sum('M,'N))))) ((#=:fun(cart('A,'N),fun(cart('A,'N),bool)) (#sndcart:fun(cart('A,finite_sum('M,'N)),cart('A,'N)) x:cart('A,finite_sum('M,'N)))) (#sndcart:fun(cart('A,finite_sum('M,'N)),cart('A,'N)) y:cart('A,finite_sum('M,'N))))))))))
      #|FORALL_PASTECART =  |- ((#=:fun(bool,fun(bool,bool)) (#forall:fun(fun(cart('A,finite_sum('M,'N)),bool),bool) (\p:cart('A,finite_sum('M,'N)). (P:fun(cart('A,finite_sum('M,'N)),bool) p:cart('A,finite_sum('M,'N)))))) (#forall:fun(fun(cart('A,'M),bool),bool) (\x:cart('A,'M). (#forall:fun(fun(cart('A,'N),bool),bool) (\y:cart('A,'N). (P:fun(cart('A,finite_sum('M,'N)),bool) ((#pastecart:fun(cart('A,'M),fun(cart('A,'N),cart('A,finite_sum('M,'N)))) x:cart('A,'M)) y:cart('A,'N))))))))
      #|EXISTS_PASTECART =  |- ((#=:fun(bool,fun(bool,bool)) (#?:fun(fun(cart('A,finite_sum('M,'N)),bool),bool) (\p:cart('A,finite_sum('M,'N)). (P:fun(cart('A,finite_sum('M,'N)),bool) p:cart('A,finite_sum('M,'N)))))) (#?:fun(fun(cart('A,'M),bool),bool) (\x:cart('A,'M). (#?:fun(fun(cart('A,'N),bool),bool) (\y:cart('A,'N). (P:fun(cart('A,finite_sum('M,'N)),bool) ((#pastecart:fun(cart('A,'M),fun(cart('A,'N),cart('A,finite_sum('M,'N)))) x:cart('A,'M)) y:cart('A,'N))))))))
      #|PASTECART_INJ =  |- (#forall:fun(fun(cart('A,'M),bool),bool) (\x:cart('A,'M). (#forall:fun(fun(cart('A,'N),bool),bool) (\y:cart('A,'N). (#forall:fun(fun(cart('A,'M),bool),bool) (\w:cart('A,'M). (#forall:fun(fun(cart('A,'N),bool),bool) (\z:cart('A,'N). ((#=:fun(bool,fun(bool,bool)) ((#=:fun(cart('A,finite_sum('M,'N)),fun(cart('A,finite_sum('M,'N)),bool)) ((#pastecart:fun(cart('A,'M),fun(cart('A,'N),cart('A,finite_sum('M,'N)))) x:cart('A,'M)) y:cart('A,'N))) ((#pastecart:fun(cart('A,'M),fun(cart('A,'N),cart('A,finite_sum('M,'N)))) w:cart('A,'M)) z:cart('A,'N)))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(cart('A,'M),fun(cart('A,'M),bool)) x:cart('A,'M)) w:cart('A,'M))) ((#=:fun(cart('A,'N),fun(cart('A,'N),bool)) y:cart('A,'N)) z:cart('A,'N))))))))))))
      #|FSTCART_COMPONENT =  |- (#forall:fun(fun(cart('A,finite_sum('M,'N)),bool),bool) (\x:cart('A,finite_sum('M,'N)). (#forall:fun(fun(num,bool),bool) (\i:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) i:num)) ((#<=:fun(num,fun(num,bool)) i:num) (#dimindex:fun(fun('M,bool),num) #UNIV:fun('M,bool))))) ((#=:fun('A,fun('A,bool)) ((#$:fun(cart('A,'M),fun(num,'A)) (#fstcart:fun(cart('A,finite_sum('M,'N)),cart('A,'M)) x:cart('A,finite_sum('M,'N)))) i:num)) ((#$:fun(cart('A,finite_sum('M,'N)),fun(num,'A)) x:cart('A,finite_sum('M,'N))) i:num)))))))
      #|SNDCART_COMPONENT =  |- (#forall:fun(fun(cart('A,finite_sum('M,'N)),bool),bool) (\x:cart('A,finite_sum('M,'N)). (#forall:fun(fun(num,bool),bool) (\i:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) i:num)) ((#<=:fun(num,fun(num,bool)) i:num) (#dimindex:fun(fun('N,bool),num) #UNIV:fun('N,bool))))) ((#=:fun('A,fun('A,bool)) ((#$:fun(cart('A,'N),fun(num,'A)) (#sndcart:fun(cart('A,finite_sum('M,'N)),cart('A,'N)) x:cart('A,finite_sum('M,'N)))) i:num)) ((#$:fun(cart('A,finite_sum('M,'N)),fun(num,'A)) x:cart('A,finite_sum('M,'N))) ((#+:fun(num,fun(num,num)) i:num) (#dimindex:fun(fun('M,bool),num) #UNIV:fun('M,bool))))))))))
      #|PASTECART_COMPONENT =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(cart('A,'M),bool),bool) (\u:cart('A,'M). (#forall:fun(fun(cart('A,'N),bool),bool) (\v:cart('A,'N). (#forall:fun(fun(num,bool),bool) (\i:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) i:num)) ((#<=:fun(num,fun(num,bool)) i:num) (#dimindex:fun(fun('M,bool),num) #UNIV:fun('M,bool))))) ((#=:fun('A,fun('A,bool)) ((#$:fun(cart('A,finite_sum('M,'N)),fun(num,'A)) ((#pastecart:fun(cart('A,'M),fun(cart('A,'N),cart('A,finite_sum('M,'N)))) u:cart('A,'M)) v:cart('A,'N))) i:num)) ((#$:fun(cart('A,'M),fun(num,'A)) u:cart('A,'M)) i:num)))))))))) (#forall:fun(fun(cart('A,'M),bool),bool) (\u:cart('A,'M). (#forall:fun(fun(cart('A,'N),bool),bool) (\v:cart('A,'N). (#forall:fun(fun(num,bool),bool) (\i:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) ((#+:fun(num,fun(num,num)) (#dimindex:fun(fun('M,bool),num) #UNIV:fun('M,bool))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) i:num)) ((#<=:fun(num,fun(num,bool)) i:num) ((#+:fun(num,fun(num,num)) (#dimindex:fun(fun('M,bool),num) #UNIV:fun('M,bool))) (#dimindex:fun(fun('N,bool),num) #UNIV:fun('N,bool)))))) ((#=:fun('A,fun('A,bool)) ((#$:fun(cart('A,finite_sum('M,'N)),fun(num,'A)) ((#pastecart:fun(cart('A,'M),fun(cart('A,'N),cart('A,finite_sum('M,'N)))) u:cart('A,'M)) v:cart('A,'N))) i:num)) ((#$:fun(cart('A,'N),fun(num,'A)) v:cart('A,'N)) ((#-:fun(num,fun(num,num)) i:num) (#dimindex:fun(fun('M,bool),num) #UNIV:fun('M,bool)))))))))))))
      #|finite_diff_tybij =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(finite_diff('A,'B),bool),bool) (\a:finite_diff('A,'B). ((#=:fun(finite_diff('A,'B),fun(finite_diff('A,'B),bool)) (#mk_finite_diff:fun(num,finite_diff('A,'B)) (#dest_finite_diff:fun(finite_diff('A,'B),num) a:finite_diff('A,'B)))) a:finite_diff('A,'B))))) (#forall:fun(fun(num,bool),bool) (\r:num. ((#=:fun(bool,fun(bool,bool)) ((#IN:fun(num,fun(fun(num,bool),bool)) r:num) ((#..:fun(num,fun(num,fun(num,bool))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) (((#COND:fun(bool,fun(num,fun(num,num))) ((#<:fun(num,fun(num,bool)) (#dimindex:fun(fun('B,bool),num) #UNIV:fun('B,bool))) (#dimindex:fun(fun('A,bool),num) #UNIV:fun('A,bool)))) ((#-:fun(num,fun(num,num)) (#dimindex:fun(fun('A,bool),num) #UNIV:fun('A,bool))) (#dimindex:fun(fun('B,bool),num) #UNIV:fun('B,bool)))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#=:fun(num,fun(num,bool)) (#dest_finite_diff:fun(finite_diff('A,'B),num) (#mk_finite_diff:fun(num,finite_diff('A,'B)) r:num))) r:num)))))
      #|FINITE_DIFF_IMAGE =  |- ((#=:fun(fun(finite_diff('A,'B),bool),fun(fun(finite_diff('A,'B),bool),bool)) #UNIV:fun(finite_diff('A,'B),bool)) ((#IMAGE:fun(fun(num,finite_diff('A,'B)),fun(fun(num,bool),fun(finite_diff('A,'B),bool))) #mk_finite_diff:fun(num,finite_diff('A,'B))) ((#..:fun(num,fun(num,fun(num,bool))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) (((#COND:fun(bool,fun(num,fun(num,num))) ((#<:fun(num,fun(num,bool)) (#dimindex:fun(fun('B,bool),num) #UNIV:fun('B,bool))) (#dimindex:fun(fun('A,bool),num) #UNIV:fun('A,bool)))) ((#-:fun(num,fun(num,num)) (#dimindex:fun(fun('A,bool),num) #UNIV:fun('A,bool))) (#dimindex:fun(fun('B,bool),num) #UNIV:fun('B,bool)))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))
      #|DIMINDEX_HAS_SIZE_FINITE_DIFF =  |- ((#HAS_SIZE:fun(fun(finite_diff('M,'N),bool),fun(num,bool)) #UNIV:fun(finite_diff('M,'N),bool)) (((#COND:fun(bool,fun(num,fun(num,num))) ((#<:fun(num,fun(num,bool)) (#dimindex:fun(fun('N,bool),num) #UNIV:fun('N,bool))) (#dimindex:fun(fun('M,bool),num) #UNIV:fun('M,bool)))) ((#-:fun(num,fun(num,num)) (#dimindex:fun(fun('M,bool),num) #UNIV:fun('M,bool))) (#dimindex:fun(fun('N,bool),num) #UNIV:fun('N,bool)))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))
      #|DIMINDEX_FINITE_DIFF =  |- ((#=:fun(num,fun(num,bool)) (#dimindex:fun(fun(finite_diff('M,'N),bool),num) #UNIV:fun(finite_diff('M,'N),bool))) (((#COND:fun(bool,fun(num,fun(num,num))) ((#<:fun(num,fun(num,bool)) (#dimindex:fun(fun('N,bool),num) #UNIV:fun('N,bool))) (#dimindex:fun(fun('M,bool),num) #UNIV:fun('M,bool)))) ((#-:fun(num,fun(num,num)) (#dimindex:fun(fun('M,bool),num) #UNIV:fun('M,bool))) (#dimindex:fun(fun('N,bool),num) #UNIV:fun('N,bool)))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))
      #|finite_prod_tybij =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(finite_prod('A,'B),bool),bool) (\a:finite_prod('A,'B). ((#=:fun(finite_prod('A,'B),fun(finite_prod('A,'B),bool)) (#mk_finite_prod:fun(num,finite_prod('A,'B)) (#dest_finite_prod:fun(finite_prod('A,'B),num) a:finite_prod('A,'B)))) a:finite_prod('A,'B))))) (#forall:fun(fun(num,bool),bool) (\r:num. ((#=:fun(bool,fun(bool,bool)) ((#IN:fun(num,fun(fun(num,bool),bool)) r:num) ((#..:fun(num,fun(num,fun(num,bool))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) ((#*:fun(num,fun(num,num)) (#dimindex:fun(fun('A,bool),num) #UNIV:fun('A,bool))) (#dimindex:fun(fun('B,bool),num) #UNIV:fun('B,bool)))))) ((#=:fun(num,fun(num,bool)) (#dest_finite_prod:fun(finite_prod('A,'B),num) (#mk_finite_prod:fun(num,finite_prod('A,'B)) r:num))) r:num)))))
      #|FINITE_PROD_IMAGE =  |- ((#=:fun(fun(finite_prod('A,'B),bool),fun(fun(finite_prod('A,'B),bool),bool)) #UNIV:fun(finite_prod('A,'B),bool)) ((#IMAGE:fun(fun(num,finite_prod('A,'B)),fun(fun(num,bool),fun(finite_prod('A,'B),bool))) #mk_finite_prod:fun(num,finite_prod('A,'B))) ((#..:fun(num,fun(num,fun(num,bool))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) ((#*:fun(num,fun(num,num)) (#dimindex:fun(fun('A,bool),num) #UNIV:fun('A,bool))) (#dimindex:fun(fun('B,bool),num) #UNIV:fun('B,bool))))))
      #|DIMINDEX_HAS_SIZE_FINITE_PROD =  |- ((#HAS_SIZE:fun(fun(finite_prod('M,'N),bool),fun(num,bool)) #UNIV:fun(finite_prod('M,'N),bool)) ((#*:fun(num,fun(num,num)) (#dimindex:fun(fun('M,bool),num) #UNIV:fun('M,bool))) (#dimindex:fun(fun('N,bool),num) #UNIV:fun('N,bool))))
      #|DIMINDEX_FINITE_PROD =  |- ((#=:fun(num,fun(num,bool)) (#dimindex:fun(fun(finite_prod('M,'N),bool),num) #UNIV:fun(finite_prod('M,'N),bool))) ((#*:fun(num,fun(num,num)) (#dimindex:fun(fun('M,bool),num) #UNIV:fun('M,bool))) (#dimindex:fun(fun('N,bool),num) #UNIV:fun('N,bool))))
      #|tybit0_INDUCT =  |- (#forall:fun(fun(fun(tybit0('A),bool),bool),bool) (\P:fun(tybit0('A),bool). ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(finite_sum('A,'A),bool),bool) (\a:finite_sum('A,'A). (P:fun(tybit0('A),bool) (#mktybit0:fun(finite_sum('A,'A),tybit0('A)) a:finite_sum('A,'A)))))) (#forall:fun(fun(tybit0('A),bool),bool) (\x:tybit0('A). (P:fun(tybit0('A),bool) x:tybit0('A)))))))
      #|tybit0_RECURSION =  |- (#forall:fun(fun(fun(finite_sum('A,'A),'Z),bool),bool) (\f:fun(finite_sum('A,'A),'Z). (#?:fun(fun(fun(tybit0('A),'Z),bool),bool) (\fn_:fun(tybit0('A),'Z). (#forall:fun(fun(finite_sum('A,'A),bool),bool) (\a:finite_sum('A,'A). ((#=:fun('Z,fun('Z,bool)) (fn_:fun(tybit0('A),'Z) (#mktybit0:fun(finite_sum('A,'A),tybit0('A)) a:finite_sum('A,'A)))) (f:fun(finite_sum('A,'A),'Z) a:finite_sum('A,'A)))))))))
      #|tybit1_INDUCT =  |- (#forall:fun(fun(fun(tybit1('A),bool),bool),bool) (\P:fun(tybit1('A),bool). ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(finite_sum(finite_sum('A,'A),1),bool),bool) (\a:finite_sum(finite_sum('A,'A),1). (P:fun(tybit1('A),bool) (#mktybit1:fun(finite_sum(finite_sum('A,'A),1),tybit1('A)) a:finite_sum(finite_sum('A,'A),1)))))) (#forall:fun(fun(tybit1('A),bool),bool) (\x:tybit1('A). (P:fun(tybit1('A),bool) x:tybit1('A)))))))
      #|tybit1_RECURSION =  |- (#forall:fun(fun(fun(finite_sum(finite_sum('A,'A),1),'Z),bool),bool) (\f:fun(finite_sum(finite_sum('A,'A),1),'Z). (#?:fun(fun(fun(tybit1('A),'Z),bool),bool) (\fn_:fun(tybit1('A),'Z). (#forall:fun(fun(finite_sum(finite_sum('A,'A),1),bool),bool) (\a:finite_sum(finite_sum('A,'A),1). ((#=:fun('Z,fun('Z,bool)) (fn_:fun(tybit1('A),'Z) (#mktybit1:fun(finite_sum(finite_sum('A,'A),1),tybit1('A)) a:finite_sum(finite_sum('A,'A),1)))) (f:fun(finite_sum(finite_sum('A,'A),1),'Z) a:finite_sum(finite_sum('A,'A),1)))))))))
      #|HAS_SIZE_TYBIT0 =  |- ((#HAS_SIZE:fun(fun(tybit0('A),bool),fun(num,bool)) #UNIV:fun(tybit0('A),bool)) ((#*:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#dimindex:fun(fun('A,bool),num) #UNIV:fun('A,bool))))
      #|HAS_SIZE_TYBIT1 =  |- ((#HAS_SIZE:fun(fun(tybit1('A),bool),fun(num,bool)) #UNIV:fun(tybit1('A),bool)) ((#+:fun(num,fun(num,num)) ((#*:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#dimindex:fun(fun('A,bool),num) #UNIV:fun('A,bool)))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))
      #|DIMINDEX_TYBIT0 =  |- ((#=:fun(num,fun(num,bool)) (#dimindex:fun(fun(tybit0('A),bool),num) #UNIV:fun(tybit0('A),bool))) ((#*:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#dimindex:fun(fun('A,bool),num) #UNIV:fun('A,bool))))
      #|DIMINDEX_TYBIT1 =  |- ((#=:fun(num,fun(num,bool)) (#dimindex:fun(fun(tybit1('A),bool),num) #UNIV:fun(tybit1('A),bool))) ((#+:fun(num,fun(num,num)) ((#*:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#dimindex:fun(fun('A,bool),num) #UNIV:fun('A,bool)))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))
      #|DIMINDEX_CLAUSES =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) (#dimindex:fun(fun(1,bool),num) #UNIV:fun(1,bool))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) (#dimindex:fun(fun(tybit0('A),bool),num) #UNIV:fun(tybit0('A),bool))) ((#*:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#dimindex:fun(fun('A,bool),num) #UNIV:fun('A,bool))))) ((#=:fun(num,fun(num,bool)) (#dimindex:fun(fun(tybit1('A),bool),num) #UNIV:fun(tybit1('A),bool))) ((#+:fun(num,fun(num,num)) ((#*:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#dimindex:fun(fun('A,bool),num) #UNIV:fun('A,bool)))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))
      #|FINITE_1 =  |- (#FINITE:fun(fun(1,bool),bool) #UNIV:fun(1,bool))
      #|FINITE_TYBIT0 =  |- (#FINITE:fun(fun(tybit0('A),bool),bool) #UNIV:fun(tybit0('A),bool))
      #|FINITE_TYBIT1 =  |- (#FINITE:fun(fun(tybit1('A),bool),bool) #UNIV:fun(tybit1('A),bool))
      #|FINITE_CLAUSES =  |- ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun(1,bool),bool) #UNIV:fun(1,bool))) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun(tybit0('A),bool),bool) #UNIV:fun(tybit0('A),bool))) (#FINITE:fun(fun(tybit1('A),bool),bool) #UNIV:fun(tybit1('A),bool))))
      #|DIMINDEX_2 =  |- ((#=:fun(num,fun(num,bool)) (#dimindex:fun(fun(tybit0(1),bool),num) #UNIV:fun(tybit0(1),bool))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))
      #|DIMINDEX_3 =  |- ((#=:fun(num,fun(num,bool)) (#dimindex:fun(fun(tybit1(1),bool),num) #UNIV:fun(tybit1(1),bool))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num))))
      #|DIMINDEX_4 =  |- ((#=:fun(num,fun(num,bool)) (#dimindex:fun(fun(tybit0(tybit0(1)),bool),num) #UNIV:fun(tybit0(tybit0(1)),bool))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))
      #|HAS_SIZE_2 =  |- ((#HAS_SIZE:fun(fun(tybit0(1),bool),fun(num,bool)) #UNIV:fun(tybit0(1),bool)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))
      #|HAS_SIZE_3 =  |- ((#HAS_SIZE:fun(fun(tybit1(1),bool),fun(num,bool)) #UNIV:fun(tybit1(1),bool)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num))))
      #|HAS_SIZE_4 =  |- ((#HAS_SIZE:fun(fun(tybit0(tybit0(1)),bool),fun(num,bool)) #UNIV:fun(tybit0(tybit0(1)),bool)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))
      #|FINITE_CART =  |- (#forall:fun(fun(fun(num,fun('A,bool)),bool),bool) (\P:fun(num,fun('A,bool)). ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\i:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) i:num)) ((#<=:fun(num,fun(num,bool)) i:num) (#dimindex:fun(fun('N,bool),num) #UNIV:fun('N,bool))))) (#FINITE:fun(fun('A,bool),bool) (#GSPEC:fun(fun('A,bool),fun('A,bool)) (\GEN%PVAR%2:'A. (#?:fun(fun('A,bool),bool) (\x:'A. (((#SETSPEC:fun('A,fun(bool,fun('A,bool))) GEN%PVAR%2:'A) ((P:fun(num,fun('A,bool)) i:num) x:'A)) x:'A)))))))))) (#FINITE:fun(fun(cart('A,'N),bool),bool) (#GSPEC:fun(fun(cart('A,'N),bool),fun(cart('A,'N),bool)) (\GEN%PVAR%3:cart('A,'N). (#?:fun(fun(cart('A,'N),bool),bool) (\v:cart('A,'N). (((#SETSPEC:fun(cart('A,'N),fun(bool,fun(cart('A,'N),bool))) GEN%PVAR%3:cart('A,'N)) (#forall:fun(fun(num,bool),bool) (\i:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) i:num)) ((#<=:fun(num,fun(num,bool)) i:num) (#dimindex:fun(fun('N,bool),num) #UNIV:fun('N,bool))))) ((P:fun(num,fun('A,bool)) i:num) ((#$:fun(cart('A,'N),fun(num,'A)) v:cart('A,'N)) i:num)))))) v:cart('A,'N))))))))))
      #|HAS_SIZE_CART_UNIV =  |- (#forall:fun(fun(num,bool),bool) (\m:num. ((#==>:fun(bool,fun(bool,bool)) ((#HAS_SIZE:fun(fun('A,bool),fun(num,bool)) #UNIV:fun('A,bool)) m:num)) ((#HAS_SIZE:fun(fun(cart('A,'N),bool),fun(num,bool)) #UNIV:fun(cart('A,'N),bool)) ((#EXP:fun(num,fun(num,num)) m:num) (#dimindex:fun(fun('N,bool),num) #UNIV:fun('N,bool)))))))
      #|CARD_CART_UNIV =  |- ((#==>:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) #UNIV:fun('A,bool))) ((#=:fun(num,fun(num,bool)) (#CARD:fun(fun(cart('A,'N),bool),num) #UNIV:fun(cart('A,'N),bool))) ((#EXP:fun(num,fun(num,num)) (#CARD:fun(fun('A,bool),num) #UNIV:fun('A,bool))) (#dimindex:fun(fun('N,bool),num) #UNIV:fun('N,bool)))))
      #|FINITE_CART_UNIV =  |- ((#==>:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) #UNIV:fun('A,bool))) (#FINITE:fun(fun(cart('A,'N),bool),bool) #UNIV:fun(cart('A,'N),bool)))
      #|vector =  |- (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#=:fun(cart('A,'N),fun(cart('A,'N),bool)) (#vector:fun(list('A),cart('A,'N)) l:list('A))) (#lambda:fun(fun(num,'A),cart('A,'N)) (\i:num. ((#EL:fun(num,fun(list('A),'A)) ((#-:fun(num,fun(num,num)) i:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) l:list('A)))))))
      #|IN_ELIM_PASTECART_THM =  |- (#forall:fun(fun(fun(cart('A,'M),fun(cart('A,'N),bool)),bool),bool) (\P:fun(cart('A,'M),fun(cart('A,'N),bool)). (#forall:fun(fun(cart('A,'M),bool),bool) (\a:cart('A,'M). (#forall:fun(fun(cart('A,'N),bool),bool) (\b:cart('A,'N). ((#=:fun(bool,fun(bool,bool)) ((#IN:fun(cart('A,finite_sum('M,'N)),fun(fun(cart('A,finite_sum('M,'N)),bool),bool)) ((#pastecart:fun(cart('A,'M),fun(cart('A,'N),cart('A,finite_sum('M,'N)))) a:cart('A,'M)) b:cart('A,'N))) (#GSPEC:fun(fun(cart('A,finite_sum('M,'N)),bool),fun(cart('A,finite_sum('M,'N)),bool)) (\GEN%PVAR%4:cart('A,finite_sum('M,'N)). (#?:fun(fun(cart('A,'M),bool),bool) (\x:cart('A,'M). (#?:fun(fun(cart('A,'N),bool),bool) (\y:cart('A,'N). (((#SETSPEC:fun(cart('A,finite_sum('M,'N)),fun(bool,fun(cart('A,finite_sum('M,'N)),bool))) GEN%PVAR%4:cart('A,finite_sum('M,'N))) ((P:fun(cart('A,'M),fun(cart('A,'N),bool)) x:cart('A,'M)) y:cart('A,'N))) ((#pastecart:fun(cart('A,'M),fun(cart('A,'N),cart('A,finite_sum('M,'N)))) x:cart('A,'M)) y:cart('A,'N))))))))))) ((P:fun(cart('A,'M),fun(cart('A,'N),bool)) a:cart('A,'M)) b:cart('A,'N)))))))))
      #|PCROSS =  |- (#forall:fun(fun(fun(cart('A,'M),bool),bool),bool) (\s:fun(cart('A,'M),bool). (#forall:fun(fun(fun(cart('A,'N),bool),bool),bool) (\t:fun(cart('A,'N),bool). ((#=:fun(fun(cart('A,finite_sum('M,'N)),bool),fun(fun(cart('A,finite_sum('M,'N)),bool),bool)) ((#PCROSS:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'N),bool),fun(cart('A,finite_sum('M,'N)),bool))) s:fun(cart('A,'M),bool)) t:fun(cart('A,'N),bool))) (#GSPEC:fun(fun(cart('A,finite_sum('M,'N)),bool),fun(cart('A,finite_sum('M,'N)),bool)) (\GEN%PVAR%5:cart('A,finite_sum('M,'N)). (#?:fun(fun(cart('A,'M),bool),bool) (\x:cart('A,'M). (#?:fun(fun(cart('A,'N),bool),bool) (\y:cart('A,'N). (((#SETSPEC:fun(cart('A,finite_sum('M,'N)),fun(bool,fun(cart('A,finite_sum('M,'N)),bool))) GEN%PVAR%5:cart('A,finite_sum('M,'N))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(cart('A,'M),fun(fun(cart('A,'M),bool),bool)) x:cart('A,'M)) s:fun(cart('A,'M),bool))) ((#IN:fun(cart('A,'N),fun(fun(cart('A,'N),bool),bool)) y:cart('A,'N)) t:fun(cart('A,'N),bool)))) ((#pastecart:fun(cart('A,'M),fun(cart('A,'N),cart('A,finite_sum('M,'N)))) x:cart('A,'M)) y:cart('A,'N))))))))))))))
      #|FORALL_IN_PCROSS =  |- ((#=:fun(bool,fun(bool,bool)) (#forall:fun(fun(cart('A,finite_sum('M,'N)),bool),bool) (\z:cart('A,finite_sum('M,'N)). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(cart('A,finite_sum('M,'N)),fun(fun(cart('A,finite_sum('M,'N)),bool),bool)) z:cart('A,finite_sum('M,'N))) ((#PCROSS:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'N),bool),fun(cart('A,finite_sum('M,'N)),bool))) s:fun(cart('A,'M),bool)) t:fun(cart('A,'N),bool)))) (P:fun(cart('A,finite_sum('M,'N)),bool) z:cart('A,finite_sum('M,'N))))))) (#forall:fun(fun(cart('A,'M),bool),bool) (\x:cart('A,'M). (#forall:fun(fun(cart('A,'N),bool),bool) (\y:cart('A,'N). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(cart('A,'M),fun(fun(cart('A,'M),bool),bool)) x:cart('A,'M)) s:fun(cart('A,'M),bool))) ((#IN:fun(cart('A,'N),fun(fun(cart('A,'N),bool),bool)) y:cart('A,'N)) t:fun(cart('A,'N),bool)))) (P:fun(cart('A,finite_sum('M,'N)),bool) ((#pastecart:fun(cart('A,'M),fun(cart('A,'N),cart('A,finite_sum('M,'N)))) x:cart('A,'M)) y:cart('A,'N)))))))))
      #|EXISTS_IN_PCROSS =  |- ((#=:fun(bool,fun(bool,bool)) (#?:fun(fun(cart('A,finite_sum('M,'N)),bool),bool) (\z:cart('A,finite_sum('M,'N)). ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(cart('A,finite_sum('M,'N)),fun(fun(cart('A,finite_sum('M,'N)),bool),bool)) z:cart('A,finite_sum('M,'N))) ((#PCROSS:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'N),bool),fun(cart('A,finite_sum('M,'N)),bool))) s:fun(cart('A,'M),bool)) t:fun(cart('A,'N),bool)))) (P:fun(cart('A,finite_sum('M,'N)),bool) z:cart('A,finite_sum('M,'N))))))) (#?:fun(fun(cart('A,'M),bool),bool) (\x:cart('A,'M). (#?:fun(fun(cart('A,'N),bool),bool) (\y:cart('A,'N). ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(cart('A,'M),fun(fun(cart('A,'M),bool),bool)) x:cart('A,'M)) s:fun(cart('A,'M),bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(cart('A,'N),fun(fun(cart('A,'N),bool),bool)) y:cart('A,'N)) t:fun(cart('A,'N),bool))) (P:fun(cart('A,finite_sum('M,'N)),bool) ((#pastecart:fun(cart('A,'M),fun(cart('A,'N),cart('A,finite_sum('M,'N)))) x:cart('A,'M)) y:cart('A,'N))))))))))
      #|PASTECART_IN_PCROSS =  |- (#forall:fun(fun(fun(cart('A,'M),bool),bool),bool) (\s:fun(cart('A,'M),bool). (#forall:fun(fun(fun(cart('A,'N),bool),bool),bool) (\t:fun(cart('A,'N),bool). (#forall:fun(fun(cart('A,'M),bool),bool) (\x:cart('A,'M). (#forall:fun(fun(cart('A,'N),bool),bool) (\y:cart('A,'N). ((#=:fun(bool,fun(bool,bool)) ((#IN:fun(cart('A,finite_sum('M,'N)),fun(fun(cart('A,finite_sum('M,'N)),bool),bool)) ((#pastecart:fun(cart('A,'M),fun(cart('A,'N),cart('A,finite_sum('M,'N)))) x:cart('A,'M)) y:cart('A,'N))) ((#PCROSS:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'N),bool),fun(cart('A,finite_sum('M,'N)),bool))) s:fun(cart('A,'M),bool)) t:fun(cart('A,'N),bool)))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(cart('A,'M),fun(fun(cart('A,'M),bool),bool)) x:cart('A,'M)) s:fun(cart('A,'M),bool))) ((#IN:fun(cart('A,'N),fun(fun(cart('A,'N),bool),bool)) y:cart('A,'N)) t:fun(cart('A,'N),bool))))))))))))
      #|PCROSS_EQ_EMPTY =  |- (#forall:fun(fun(fun(cart('A,'M),bool),bool),bool) (\s:fun(cart('A,'M),bool). (#forall:fun(fun(fun(cart('A,'N),bool),bool),bool) (\t:fun(cart('A,'N),bool). ((#=:fun(bool,fun(bool,bool)) ((#=:fun(fun(cart('A,finite_sum('M,'N)),bool),fun(fun(cart('A,finite_sum('M,'N)),bool),bool)) ((#PCROSS:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'N),bool),fun(cart('A,finite_sum('M,'N)),bool))) s:fun(cart('A,'M),bool)) t:fun(cart('A,'N),bool))) #EMPTY:fun(cart('A,finite_sum('M,'N)),bool))) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'M),bool),bool)) s:fun(cart('A,'M),bool)) #EMPTY:fun(cart('A,'M),bool))) ((#=:fun(fun(cart('A,'N),bool),fun(fun(cart('A,'N),bool),bool)) t:fun(cart('A,'N),bool)) #EMPTY:fun(cart('A,'N),bool))))))))
      #|PCROSS_EMPTY =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(cart('A,'M),bool),bool),bool) (\s:fun(cart('A,'M),bool). ((#=:fun(fun(cart('A,finite_sum('M,'N)),bool),fun(fun(cart('A,finite_sum('M,'N)),bool),bool)) ((#PCROSS:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'N),bool),fun(cart('A,finite_sum('M,'N)),bool))) s:fun(cart('A,'M),bool)) #EMPTY:fun(cart('A,'N),bool))) #EMPTY:fun(cart('A,finite_sum('M,'N)),bool))))) (#forall:fun(fun(fun(cart('A,'N),bool),bool),bool) (\t:fun(cart('A,'N),bool). ((#=:fun(fun(cart('A,finite_sum('M,'N)),bool),fun(fun(cart('A,finite_sum('M,'N)),bool),bool)) ((#PCROSS:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'N),bool),fun(cart('A,finite_sum('M,'N)),bool))) #EMPTY:fun(cart('A,'M),bool)) t:fun(cart('A,'N),bool))) #EMPTY:fun(cart('A,finite_sum('M,'N)),bool)))))
      #|PCROSS_SING =  |- (#forall:fun(fun(cart('A,'M),bool),bool) (\x:cart('A,'M). (#forall:fun(fun(cart('A,'N),bool),bool) (\y:cart('A,'N). ((#=:fun(fun(cart('A,finite_sum('M,'N)),bool),fun(fun(cart('A,finite_sum('M,'N)),bool),bool)) ((#PCROSS:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'N),bool),fun(cart('A,finite_sum('M,'N)),bool))) ((#INSERT:fun(cart('A,'M),fun(fun(cart('A,'M),bool),fun(cart('A,'M),bool))) x:cart('A,'M)) #EMPTY:fun(cart('A,'M),bool))) ((#INSERT:fun(cart('A,'N),fun(fun(cart('A,'N),bool),fun(cart('A,'N),bool))) y:cart('A,'N)) #EMPTY:fun(cart('A,'N),bool)))) ((#INSERT:fun(cart('A,finite_sum('M,'N)),fun(fun(cart('A,finite_sum('M,'N)),bool),fun(cart('A,finite_sum('M,'N)),bool))) ((#pastecart:fun(cart('A,'M),fun(cart('A,'N),cart('A,finite_sum('M,'N)))) x:cart('A,'M)) y:cart('A,'N))) #EMPTY:fun(cart('A,finite_sum('M,'N)),bool)))))))
      #|SUBSET_PCROSS =  |- (#forall:fun(fun(fun(cart('A,'M),bool),bool),bool) (\s:fun(cart('A,'M),bool). (#forall:fun(fun(fun(cart('A,'N),bool),bool),bool) (\t:fun(cart('A,'N),bool). (#forall:fun(fun(fun(cart('A,'M),bool),bool),bool) (\s':fun(cart('A,'M),bool). (#forall:fun(fun(fun(cart('A,'N),bool),bool),bool) (\t':fun(cart('A,'N),bool). ((#=:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun(cart('A,finite_sum('M,'N)),bool),fun(fun(cart('A,finite_sum('M,'N)),bool),bool)) ((#PCROSS:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'N),bool),fun(cart('A,finite_sum('M,'N)),bool))) s:fun(cart('A,'M),bool)) t:fun(cart('A,'N),bool))) ((#PCROSS:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'N),bool),fun(cart('A,finite_sum('M,'N)),bool))) s':fun(cart('A,'M),bool)) t':fun(cart('A,'N),bool)))) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'M),bool),bool)) s:fun(cart('A,'M),bool)) #EMPTY:fun(cart('A,'M),bool))) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(fun(cart('A,'N),bool),fun(fun(cart('A,'N),bool),bool)) t:fun(cart('A,'N),bool)) #EMPTY:fun(cart('A,'N),bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'M),bool),bool)) s:fun(cart('A,'M),bool)) s':fun(cart('A,'M),bool))) ((#SUBSET:fun(fun(cart('A,'N),bool),fun(fun(cart('A,'N),bool),bool)) t:fun(cart('A,'N),bool)) t':fun(cart('A,'N),bool))))))))))))))
      #|PCROSS_MONO =  |- (#forall:fun(fun(fun(cart('A,'M),bool),bool),bool) (\s:fun(cart('A,'M),bool). (#forall:fun(fun(fun(cart('A,'N),bool),bool),bool) (\t:fun(cart('A,'N),bool). (#forall:fun(fun(fun(cart('A,'M),bool),bool),bool) (\s':fun(cart('A,'M),bool). (#forall:fun(fun(fun(cart('A,'N),bool),bool),bool) (\t':fun(cart('A,'N),bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'M),bool),bool)) s:fun(cart('A,'M),bool)) s':fun(cart('A,'M),bool))) ((#SUBSET:fun(fun(cart('A,'N),bool),fun(fun(cart('A,'N),bool),bool)) t:fun(cart('A,'N),bool)) t':fun(cart('A,'N),bool)))) ((#SUBSET:fun(fun(cart('A,finite_sum('M,'N)),bool),fun(fun(cart('A,finite_sum('M,'N)),bool),bool)) ((#PCROSS:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'N),bool),fun(cart('A,finite_sum('M,'N)),bool))) s:fun(cart('A,'M),bool)) t:fun(cart('A,'N),bool))) ((#PCROSS:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'N),bool),fun(cart('A,finite_sum('M,'N)),bool))) s':fun(cart('A,'M),bool)) t':fun(cart('A,'N),bool))))))))))))
      #|PCROSS_EQ =  |- (#forall:fun(fun(fun(cart(real,'M),bool),bool),bool) (\s:fun(cart(real,'M),bool). (#forall:fun(fun(fun(cart(real,'M),bool),bool),bool) (\s':fun(cart(real,'M),bool). (#forall:fun(fun(fun(cart(real,'N),bool),bool),bool) (\t:fun(cart(real,'N),bool). (#forall:fun(fun(fun(cart(real,'N),bool),bool),bool) (\t':fun(cart(real,'N),bool). ((#=:fun(bool,fun(bool,bool)) ((#=:fun(fun(cart(real,finite_sum('M,'N)),bool),fun(fun(cart(real,finite_sum('M,'N)),bool),bool)) ((#PCROSS:fun(fun(cart(real,'M),bool),fun(fun(cart(real,'N),bool),fun(cart(real,finite_sum('M,'N)),bool))) s:fun(cart(real,'M),bool)) t:fun(cart(real,'N),bool))) ((#PCROSS:fun(fun(cart(real,'M),bool),fun(fun(cart(real,'N),bool),fun(cart(real,finite_sum('M,'N)),bool))) s':fun(cart(real,'M),bool)) t':fun(cart(real,'N),bool)))) ((#\/:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(fun(cart(real,'M),bool),fun(fun(cart(real,'M),bool),bool)) s:fun(cart(real,'M),bool)) #EMPTY:fun(cart(real,'M),bool))) ((#=:fun(fun(cart(real,'N),bool),fun(fun(cart(real,'N),bool),bool)) t:fun(cart(real,'N),bool)) #EMPTY:fun(cart(real,'N),bool)))) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(fun(cart(real,'M),bool),fun(fun(cart(real,'M),bool),bool)) s':fun(cart(real,'M),bool)) #EMPTY:fun(cart(real,'M),bool))) ((#=:fun(fun(cart(real,'N),bool),fun(fun(cart(real,'N),bool),bool)) t':fun(cart(real,'N),bool)) #EMPTY:fun(cart(real,'N),bool))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(fun(cart(real,'M),bool),fun(fun(cart(real,'M),bool),bool)) s:fun(cart(real,'M),bool)) s':fun(cart(real,'M),bool))) ((#=:fun(fun(cart(real,'N),bool),fun(fun(cart(real,'N),bool),bool)) t:fun(cart(real,'N),bool)) t':fun(cart(real,'N),bool)))))))))))))
      #|UNIV_PCROSS_UNIV =  |- ((#=:fun(fun(cart('A,finite_sum('M,'N)),bool),fun(fun(cart('A,finite_sum('M,'N)),bool),bool)) ((#PCROSS:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'N),bool),fun(cart('A,finite_sum('M,'N)),bool))) #UNIV:fun(cart('A,'M),bool)) #UNIV:fun(cart('A,'N),bool))) #UNIV:fun(cart('A,finite_sum('M,'N)),bool))
      #|HAS_SIZE_PCROSS =  |- (#forall:fun(fun(fun(cart('A,'M),bool),bool),bool) (\s:fun(cart('A,'M),bool). (#forall:fun(fun(fun(cart('A,'N),bool),bool),bool) (\t:fun(cart('A,'N),bool). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#HAS_SIZE:fun(fun(cart('A,'M),bool),fun(num,bool)) s:fun(cart('A,'M),bool)) m:num)) ((#HAS_SIZE:fun(fun(cart('A,'N),bool),fun(num,bool)) t:fun(cart('A,'N),bool)) n:num))) ((#HAS_SIZE:fun(fun(cart('A,finite_sum('M,'N)),bool),fun(num,bool)) ((#PCROSS:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'N),bool),fun(cart('A,finite_sum('M,'N)),bool))) s:fun(cart('A,'M),bool)) t:fun(cart('A,'N),bool))) ((#*:fun(num,fun(num,num)) m:num) n:num)))))))))))
      #|FINITE_PCROSS =  |- (#forall:fun(fun(fun(cart('A,'M),bool),bool),bool) (\s:fun(cart('A,'M),bool). (#forall:fun(fun(fun(cart('A,'N),bool),bool),bool) (\t:fun(cart('A,'N),bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun(cart('A,'M),bool),bool) s:fun(cart('A,'M),bool))) (#FINITE:fun(fun(cart('A,'N),bool),bool) t:fun(cart('A,'N),bool)))) (#FINITE:fun(fun(cart('A,finite_sum('M,'N)),bool),bool) ((#PCROSS:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'N),bool),fun(cart('A,finite_sum('M,'N)),bool))) s:fun(cart('A,'M),bool)) t:fun(cart('A,'N),bool))))))))
      #|FINITE_PCROSS_EQ =  |- (#forall:fun(fun(fun(cart('A,'M),bool),bool),bool) (\s:fun(cart('A,'M),bool). (#forall:fun(fun(fun(cart('A,'N),bool),bool),bool) (\t:fun(cart('A,'N),bool). ((#=:fun(bool,fun(bool,bool)) (#FINITE:fun(fun(cart('A,finite_sum('M,'N)),bool),bool) ((#PCROSS:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'N),bool),fun(cart('A,finite_sum('M,'N)),bool))) s:fun(cart('A,'M),bool)) t:fun(cart('A,'N),bool)))) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'M),bool),bool)) s:fun(cart('A,'M),bool)) #EMPTY:fun(cart('A,'M),bool))) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(fun(cart('A,'N),bool),fun(fun(cart('A,'N),bool),bool)) t:fun(cart('A,'N),bool)) #EMPTY:fun(cart('A,'N),bool))) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun(cart('A,'M),bool),bool) s:fun(cart('A,'M),bool))) (#FINITE:fun(fun(cart('A,'N),bool),bool) t:fun(cart('A,'N),bool))))))))))
      #|IMAGE_FSTCART_PCROSS =  |- (#forall:fun(fun(fun(cart(real,'M),bool),bool),bool) (\s:fun(cart(real,'M),bool). (#forall:fun(fun(fun(cart(real,'N),bool),bool),bool) (\t:fun(cart(real,'N),bool). ((#=:fun(fun(cart(real,'M),bool),fun(fun(cart(real,'M),bool),bool)) ((#IMAGE:fun(fun(cart(real,finite_sum('M,'N)),cart(real,'M)),fun(fun(cart(real,finite_sum('M,'N)),bool),fun(cart(real,'M),bool))) #fstcart:fun(cart(real,finite_sum('M,'N)),cart(real,'M))) ((#PCROSS:fun(fun(cart(real,'M),bool),fun(fun(cart(real,'N),bool),fun(cart(real,finite_sum('M,'N)),bool))) s:fun(cart(real,'M),bool)) t:fun(cart(real,'N),bool)))) (((#COND:fun(bool,fun(fun(cart(real,'M),bool),fun(fun(cart(real,'M),bool),fun(cart(real,'M),bool)))) ((#=:fun(fun(cart(real,'N),bool),fun(fun(cart(real,'N),bool),bool)) t:fun(cart(real,'N),bool)) #EMPTY:fun(cart(real,'N),bool))) #EMPTY:fun(cart(real,'M),bool)) s:fun(cart(real,'M),bool)))))))
      #|IMAGE_SNDCART_PCROSS =  |- (#forall:fun(fun(fun(cart(real,'M),bool),bool),bool) (\s:fun(cart(real,'M),bool). (#forall:fun(fun(fun(cart(real,'N),bool),bool),bool) (\t:fun(cart(real,'N),bool). ((#=:fun(fun(cart(real,'N),bool),fun(fun(cart(real,'N),bool),bool)) ((#IMAGE:fun(fun(cart(real,finite_sum('M,'N)),cart(real,'N)),fun(fun(cart(real,finite_sum('M,'N)),bool),fun(cart(real,'N),bool))) #sndcart:fun(cart(real,finite_sum('M,'N)),cart(real,'N))) ((#PCROSS:fun(fun(cart(real,'M),bool),fun(fun(cart(real,'N),bool),fun(cart(real,finite_sum('M,'N)),bool))) s:fun(cart(real,'M),bool)) t:fun(cart(real,'N),bool)))) (((#COND:fun(bool,fun(fun(cart(real,'N),bool),fun(fun(cart(real,'N),bool),fun(cart(real,'N),bool)))) ((#=:fun(fun(cart(real,'M),bool),fun(fun(cart(real,'M),bool),bool)) s:fun(cart(real,'M),bool)) #EMPTY:fun(cart(real,'M),bool))) #EMPTY:fun(cart(real,'N),bool)) t:fun(cart(real,'N),bool)))))))
      #|PCROSS_INTER =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(cart('A,'M),bool),bool),bool) (\s:fun(cart('A,'M),bool). (#forall:fun(fun(fun(cart('A,'N),bool),bool),bool) (\t:fun(cart('A,'N),bool). (#forall:fun(fun(fun(cart('A,'N),bool),bool),bool) (\u:fun(cart('A,'N),bool). ((#=:fun(fun(cart('A,finite_sum('M,'N)),bool),fun(fun(cart('A,finite_sum('M,'N)),bool),bool)) ((#PCROSS:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'N),bool),fun(cart('A,finite_sum('M,'N)),bool))) s:fun(cart('A,'M),bool)) ((#INTER:fun(fun(cart('A,'N),bool),fun(fun(cart('A,'N),bool),fun(cart('A,'N),bool))) t:fun(cart('A,'N),bool)) u:fun(cart('A,'N),bool)))) ((#INTER:fun(fun(cart('A,finite_sum('M,'N)),bool),fun(fun(cart('A,finite_sum('M,'N)),bool),fun(cart('A,finite_sum('M,'N)),bool))) ((#PCROSS:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'N),bool),fun(cart('A,finite_sum('M,'N)),bool))) s:fun(cart('A,'M),bool)) t:fun(cart('A,'N),bool))) ((#PCROSS:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'N),bool),fun(cart('A,finite_sum('M,'N)),bool))) s:fun(cart('A,'M),bool)) u:fun(cart('A,'N),bool))))))))))) (#forall:fun(fun(fun(cart('A,'M),bool),bool),bool) (\s:fun(cart('A,'M),bool). (#forall:fun(fun(fun(cart('A,'M),bool),bool),bool) (\t:fun(cart('A,'M),bool). (#forall:fun(fun(fun(cart('A,'N),bool),bool),bool) (\u:fun(cart('A,'N),bool). ((#=:fun(fun(cart('A,finite_sum('M,'N)),bool),fun(fun(cart('A,finite_sum('M,'N)),bool),bool)) ((#PCROSS:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'N),bool),fun(cart('A,finite_sum('M,'N)),bool))) ((#INTER:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'M),bool),fun(cart('A,'M),bool))) s:fun(cart('A,'M),bool)) t:fun(cart('A,'M),bool))) u:fun(cart('A,'N),bool))) ((#INTER:fun(fun(cart('A,finite_sum('M,'N)),bool),fun(fun(cart('A,finite_sum('M,'N)),bool),fun(cart('A,finite_sum('M,'N)),bool))) ((#PCROSS:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'N),bool),fun(cart('A,finite_sum('M,'N)),bool))) s:fun(cart('A,'M),bool)) u:fun(cart('A,'N),bool))) ((#PCROSS:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'N),bool),fun(cart('A,finite_sum('M,'N)),bool))) t:fun(cart('A,'M),bool)) u:fun(cart('A,'N),bool)))))))))))
      #|PCROSS_UNION =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(cart('A,'M),bool),bool),bool) (\s:fun(cart('A,'M),bool). (#forall:fun(fun(fun(cart('A,'N),bool),bool),bool) (\t:fun(cart('A,'N),bool). (#forall:fun(fun(fun(cart('A,'N),bool),bool),bool) (\u:fun(cart('A,'N),bool). ((#=:fun(fun(cart('A,finite_sum('M,'N)),bool),fun(fun(cart('A,finite_sum('M,'N)),bool),bool)) ((#PCROSS:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'N),bool),fun(cart('A,finite_sum('M,'N)),bool))) s:fun(cart('A,'M),bool)) ((#UNION:fun(fun(cart('A,'N),bool),fun(fun(cart('A,'N),bool),fun(cart('A,'N),bool))) t:fun(cart('A,'N),bool)) u:fun(cart('A,'N),bool)))) ((#UNION:fun(fun(cart('A,finite_sum('M,'N)),bool),fun(fun(cart('A,finite_sum('M,'N)),bool),fun(cart('A,finite_sum('M,'N)),bool))) ((#PCROSS:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'N),bool),fun(cart('A,finite_sum('M,'N)),bool))) s:fun(cart('A,'M),bool)) t:fun(cart('A,'N),bool))) ((#PCROSS:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'N),bool),fun(cart('A,finite_sum('M,'N)),bool))) s:fun(cart('A,'M),bool)) u:fun(cart('A,'N),bool))))))))))) (#forall:fun(fun(fun(cart('A,'M),bool),bool),bool) (\s:fun(cart('A,'M),bool). (#forall:fun(fun(fun(cart('A,'M),bool),bool),bool) (\t:fun(cart('A,'M),bool). (#forall:fun(fun(fun(cart('A,'N),bool),bool),bool) (\u:fun(cart('A,'N),bool). ((#=:fun(fun(cart('A,finite_sum('M,'N)),bool),fun(fun(cart('A,finite_sum('M,'N)),bool),bool)) ((#PCROSS:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'N),bool),fun(cart('A,finite_sum('M,'N)),bool))) ((#UNION:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'M),bool),fun(cart('A,'M),bool))) s:fun(cart('A,'M),bool)) t:fun(cart('A,'M),bool))) u:fun(cart('A,'N),bool))) ((#UNION:fun(fun(cart('A,finite_sum('M,'N)),bool),fun(fun(cart('A,finite_sum('M,'N)),bool),fun(cart('A,finite_sum('M,'N)),bool))) ((#PCROSS:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'N),bool),fun(cart('A,finite_sum('M,'N)),bool))) s:fun(cart('A,'M),bool)) u:fun(cart('A,'N),bool))) ((#PCROSS:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'N),bool),fun(cart('A,finite_sum('M,'N)),bool))) t:fun(cart('A,'M),bool)) u:fun(cart('A,'N),bool)))))))))))
      #|PCROSS_DIFF =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(cart('A,'M),bool),bool),bool) (\s:fun(cart('A,'M),bool). (#forall:fun(fun(fun(cart('A,'N),bool),bool),bool) (\t:fun(cart('A,'N),bool). (#forall:fun(fun(fun(cart('A,'N),bool),bool),bool) (\u:fun(cart('A,'N),bool). ((#=:fun(fun(cart('A,finite_sum('M,'N)),bool),fun(fun(cart('A,finite_sum('M,'N)),bool),bool)) ((#PCROSS:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'N),bool),fun(cart('A,finite_sum('M,'N)),bool))) s:fun(cart('A,'M),bool)) ((#DIFF:fun(fun(cart('A,'N),bool),fun(fun(cart('A,'N),bool),fun(cart('A,'N),bool))) t:fun(cart('A,'N),bool)) u:fun(cart('A,'N),bool)))) ((#DIFF:fun(fun(cart('A,finite_sum('M,'N)),bool),fun(fun(cart('A,finite_sum('M,'N)),bool),fun(cart('A,finite_sum('M,'N)),bool))) ((#PCROSS:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'N),bool),fun(cart('A,finite_sum('M,'N)),bool))) s:fun(cart('A,'M),bool)) t:fun(cart('A,'N),bool))) ((#PCROSS:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'N),bool),fun(cart('A,finite_sum('M,'N)),bool))) s:fun(cart('A,'M),bool)) u:fun(cart('A,'N),bool))))))))))) (#forall:fun(fun(fun(cart('A,'M),bool),bool),bool) (\s:fun(cart('A,'M),bool). (#forall:fun(fun(fun(cart('A,'M),bool),bool),bool) (\t:fun(cart('A,'M),bool). (#forall:fun(fun(fun(cart('A,'N),bool),bool),bool) (\u:fun(cart('A,'N),bool). ((#=:fun(fun(cart('A,finite_sum('M,'N)),bool),fun(fun(cart('A,finite_sum('M,'N)),bool),bool)) ((#PCROSS:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'N),bool),fun(cart('A,finite_sum('M,'N)),bool))) ((#DIFF:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'M),bool),fun(cart('A,'M),bool))) s:fun(cart('A,'M),bool)) t:fun(cart('A,'M),bool))) u:fun(cart('A,'N),bool))) ((#DIFF:fun(fun(cart('A,finite_sum('M,'N)),bool),fun(fun(cart('A,finite_sum('M,'N)),bool),fun(cart('A,finite_sum('M,'N)),bool))) ((#PCROSS:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'N),bool),fun(cart('A,finite_sum('M,'N)),bool))) s:fun(cart('A,'M),bool)) u:fun(cart('A,'N),bool))) ((#PCROSS:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'N),bool),fun(cart('A,finite_sum('M,'N)),bool))) t:fun(cart('A,'M),bool)) u:fun(cart('A,'N),bool)))))))))))
      #|INTER_PCROSS =  |- (#forall:fun(fun(fun(cart('A,'M),bool),bool),bool) (\s:fun(cart('A,'M),bool). (#forall:fun(fun(fun(cart('A,'M),bool),bool),bool) (\s':fun(cart('A,'M),bool). (#forall:fun(fun(fun(cart('A,'N),bool),bool),bool) (\t:fun(cart('A,'N),bool). (#forall:fun(fun(fun(cart('A,'N),bool),bool),bool) (\t':fun(cart('A,'N),bool). ((#=:fun(fun(cart('A,finite_sum('M,'N)),bool),fun(fun(cart('A,finite_sum('M,'N)),bool),bool)) ((#INTER:fun(fun(cart('A,finite_sum('M,'N)),bool),fun(fun(cart('A,finite_sum('M,'N)),bool),fun(cart('A,finite_sum('M,'N)),bool))) ((#PCROSS:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'N),bool),fun(cart('A,finite_sum('M,'N)),bool))) s:fun(cart('A,'M),bool)) t:fun(cart('A,'N),bool))) ((#PCROSS:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'N),bool),fun(cart('A,finite_sum('M,'N)),bool))) s':fun(cart('A,'M),bool)) t':fun(cart('A,'N),bool)))) ((#PCROSS:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'N),bool),fun(cart('A,finite_sum('M,'N)),bool))) ((#INTER:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'M),bool),fun(cart('A,'M),bool))) s:fun(cart('A,'M),bool)) s':fun(cart('A,'M),bool))) ((#INTER:fun(fun(cart('A,'N),bool),fun(fun(cart('A,'N),bool),fun(cart('A,'N),bool))) t:fun(cart('A,'N),bool)) t':fun(cart('A,'N),bool))))))))))))
      #|PCROSS_UNIONS_UNIONS =  |- (#forall:fun(fun(fun(fun(cart('A,'M),bool),bool),bool),bool) (\f:fun(fun(cart('A,'M),bool),bool). (#forall:fun(fun(fun(fun(cart('A,'N),bool),bool),bool),bool) (\g:fun(fun(cart('A,'N),bool),bool). ((#=:fun(fun(cart('A,finite_sum('M,'N)),bool),fun(fun(cart('A,finite_sum('M,'N)),bool),bool)) ((#PCROSS:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'N),bool),fun(cart('A,finite_sum('M,'N)),bool))) (#UNIONS:fun(fun(fun(cart('A,'M),bool),bool),fun(cart('A,'M),bool)) f:fun(fun(cart('A,'M),bool),bool))) (#UNIONS:fun(fun(fun(cart('A,'N),bool),bool),fun(cart('A,'N),bool)) g:fun(fun(cart('A,'N),bool),bool)))) (#UNIONS:fun(fun(fun(cart('A,finite_sum('M,'N)),bool),bool),fun(cart('A,finite_sum('M,'N)),bool)) (#GSPEC:fun(fun(fun(cart('A,finite_sum('M,'N)),bool),bool),fun(fun(cart('A,finite_sum('M,'N)),bool),bool)) (\GEN%PVAR%6:fun(cart('A,finite_sum('M,'N)),bool). (#?:fun(fun(fun(cart('A,'M),bool),bool),bool) (\s:fun(cart('A,'M),bool). (#?:fun(fun(fun(cart('A,'N),bool),bool),bool) (\t:fun(cart('A,'N),bool). (((#SETSPEC:fun(fun(cart('A,finite_sum('M,'N)),bool),fun(bool,fun(fun(cart('A,finite_sum('M,'N)),bool),bool))) GEN%PVAR%6:fun(cart('A,finite_sum('M,'N)),bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(fun(cart('A,'M),bool),fun(fun(fun(cart('A,'M),bool),bool),bool)) s:fun(cart('A,'M),bool)) f:fun(fun(cart('A,'M),bool),bool))) ((#IN:fun(fun(cart('A,'N),bool),fun(fun(fun(cart('A,'N),bool),bool),bool)) t:fun(cart('A,'N),bool)) g:fun(fun(cart('A,'N),bool),bool)))) ((#PCROSS:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'N),bool),fun(cart('A,finite_sum('M,'N)),bool))) s:fun(cart('A,'M),bool)) t:fun(cart('A,'N),bool)))))))))))))))
      #|PCROSS_UNIONS =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(cart('A,'M),bool),bool),bool) (\s:fun(cart('A,'M),bool). (#forall:fun(fun(fun(fun(cart('A,'N),bool),bool),bool),bool) (\f:fun(fun(cart('A,'N),bool),bool). ((#=:fun(fun(cart('A,finite_sum('M,'N)),bool),fun(fun(cart('A,finite_sum('M,'N)),bool),bool)) ((#PCROSS:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'N),bool),fun(cart('A,finite_sum('M,'N)),bool))) s:fun(cart('A,'M),bool)) (#UNIONS:fun(fun(fun(cart('A,'N),bool),bool),fun(cart('A,'N),bool)) f:fun(fun(cart('A,'N),bool),bool)))) (#UNIONS:fun(fun(fun(cart('A,finite_sum('M,'N)),bool),bool),fun(cart('A,finite_sum('M,'N)),bool)) (#GSPEC:fun(fun(fun(cart('A,finite_sum('M,'N)),bool),bool),fun(fun(cart('A,finite_sum('M,'N)),bool),bool)) (\GEN%PVAR%7:fun(cart('A,finite_sum('M,'N)),bool). (#?:fun(fun(fun(cart('A,'N),bool),bool),bool) (\t:fun(cart('A,'N),bool). (((#SETSPEC:fun(fun(cart('A,finite_sum('M,'N)),bool),fun(bool,fun(fun(cart('A,finite_sum('M,'N)),bool),bool))) GEN%PVAR%7:fun(cart('A,finite_sum('M,'N)),bool)) ((#IN:fun(fun(cart('A,'N),bool),fun(fun(fun(cart('A,'N),bool),bool),bool)) t:fun(cart('A,'N),bool)) f:fun(fun(cart('A,'N),bool),bool))) ((#PCROSS:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'N),bool),fun(cart('A,finite_sum('M,'N)),bool))) s:fun(cart('A,'M),bool)) t:fun(cart('A,'N),bool)))))))))))))) (#forall:fun(fun(fun(fun(cart('A,'M),bool),bool),bool),bool) (\f:fun(fun(cart('A,'M),bool),bool). (#forall:fun(fun(fun(cart('A,'N),bool),bool),bool) (\t:fun(cart('A,'N),bool). ((#=:fun(fun(cart('A,finite_sum('M,'N)),bool),fun(fun(cart('A,finite_sum('M,'N)),bool),bool)) ((#PCROSS:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'N),bool),fun(cart('A,finite_sum('M,'N)),bool))) (#UNIONS:fun(fun(fun(cart('A,'M),bool),bool),fun(cart('A,'M),bool)) f:fun(fun(cart('A,'M),bool),bool))) t:fun(cart('A,'N),bool))) (#UNIONS:fun(fun(fun(cart('A,finite_sum('M,'N)),bool),bool),fun(cart('A,finite_sum('M,'N)),bool)) (#GSPEC:fun(fun(fun(cart('A,finite_sum('M,'N)),bool),bool),fun(fun(cart('A,finite_sum('M,'N)),bool),bool)) (\GEN%PVAR%8:fun(cart('A,finite_sum('M,'N)),bool). (#?:fun(fun(fun(cart('A,'M),bool),bool),bool) (\s:fun(cart('A,'M),bool). (((#SETSPEC:fun(fun(cart('A,finite_sum('M,'N)),bool),fun(bool,fun(fun(cart('A,finite_sum('M,'N)),bool),bool))) GEN%PVAR%8:fun(cart('A,finite_sum('M,'N)),bool)) ((#IN:fun(fun(cart('A,'M),bool),fun(fun(fun(cart('A,'M),bool),bool),bool)) s:fun(cart('A,'M),bool)) f:fun(fun(cart('A,'M),bool),bool))) ((#PCROSS:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'N),bool),fun(cart('A,finite_sum('M,'N)),bool))) s:fun(cart('A,'M),bool)) t:fun(cart('A,'N),bool))))))))))))))
      #|PCROSS_INTERS_INTERS =  |- (#forall:fun(fun(fun(fun(cart('A,'M),bool),bool),bool),bool) (\f:fun(fun(cart('A,'M),bool),bool). (#forall:fun(fun(fun(fun(cart('A,'N),bool),bool),bool),bool) (\g:fun(fun(cart('A,'N),bool),bool). ((#=:fun(fun(cart('A,finite_sum('M,'N)),bool),fun(fun(cart('A,finite_sum('M,'N)),bool),bool)) ((#PCROSS:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'N),bool),fun(cart('A,finite_sum('M,'N)),bool))) (#INTERS:fun(fun(fun(cart('A,'M),bool),bool),fun(cart('A,'M),bool)) f:fun(fun(cart('A,'M),bool),bool))) (#INTERS:fun(fun(fun(cart('A,'N),bool),bool),fun(cart('A,'N),bool)) g:fun(fun(cart('A,'N),bool),bool)))) (((#COND:fun(bool,fun(fun(cart('A,finite_sum('M,'N)),bool),fun(fun(cart('A,finite_sum('M,'N)),bool),fun(cart('A,finite_sum('M,'N)),bool)))) ((#=:fun(fun(fun(cart('A,'M),bool),bool),fun(fun(fun(cart('A,'M),bool),bool),bool)) f:fun(fun(cart('A,'M),bool),bool)) #EMPTY:fun(fun(cart('A,'M),bool),bool))) (#INTERS:fun(fun(fun(cart('A,finite_sum('M,'N)),bool),bool),fun(cart('A,finite_sum('M,'N)),bool)) (#GSPEC:fun(fun(fun(cart('A,finite_sum('M,'N)),bool),bool),fun(fun(cart('A,finite_sum('M,'N)),bool),bool)) (\GEN%PVAR%9:fun(cart('A,finite_sum('M,'N)),bool). (#?:fun(fun(fun(cart('A,'N),bool),bool),bool) (\t:fun(cart('A,'N),bool). (((#SETSPEC:fun(fun(cart('A,finite_sum('M,'N)),bool),fun(bool,fun(fun(cart('A,finite_sum('M,'N)),bool),bool))) GEN%PVAR%9:fun(cart('A,finite_sum('M,'N)),bool)) ((#IN:fun(fun(cart('A,'N),bool),fun(fun(fun(cart('A,'N),bool),bool),bool)) t:fun(cart('A,'N),bool)) g:fun(fun(cart('A,'N),bool),bool))) ((#PCROSS:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'N),bool),fun(cart('A,finite_sum('M,'N)),bool))) #UNIV:fun(cart('A,'M),bool)) t:fun(cart('A,'N),bool))))))))) (((#COND:fun(bool,fun(fun(cart('A,finite_sum('M,'N)),bool),fun(fun(cart('A,finite_sum('M,'N)),bool),fun(cart('A,finite_sum('M,'N)),bool)))) ((#=:fun(fun(fun(cart('A,'N),bool),bool),fun(fun(fun(cart('A,'N),bool),bool),bool)) g:fun(fun(cart('A,'N),bool),bool)) #EMPTY:fun(fun(cart('A,'N),bool),bool))) (#INTERS:fun(fun(fun(cart('A,finite_sum('M,'N)),bool),bool),fun(cart('A,finite_sum('M,'N)),bool)) (#GSPEC:fun(fun(fun(cart('A,finite_sum('M,'N)),bool),bool),fun(fun(cart('A,finite_sum('M,'N)),bool),bool)) (\GEN%PVAR%10:fun(cart('A,finite_sum('M,'N)),bool). (#?:fun(fun(fun(cart('A,'M),bool),bool),bool) (\s:fun(cart('A,'M),bool). (((#SETSPEC:fun(fun(cart('A,finite_sum('M,'N)),bool),fun(bool,fun(fun(cart('A,finite_sum('M,'N)),bool),bool))) GEN%PVAR%10:fun(cart('A,finite_sum('M,'N)),bool)) ((#IN:fun(fun(cart('A,'M),bool),fun(fun(fun(cart('A,'M),bool),bool),bool)) s:fun(cart('A,'M),bool)) f:fun(fun(cart('A,'M),bool),bool))) ((#PCROSS:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'N),bool),fun(cart('A,finite_sum('M,'N)),bool))) s:fun(cart('A,'M),bool)) #UNIV:fun(cart('A,'N),bool))))))))) (#INTERS:fun(fun(fun(cart('A,finite_sum('M,'N)),bool),bool),fun(cart('A,finite_sum('M,'N)),bool)) (#GSPEC:fun(fun(fun(cart('A,finite_sum('M,'N)),bool),bool),fun(fun(cart('A,finite_sum('M,'N)),bool),bool)) (\GEN%PVAR%11:fun(cart('A,finite_sum('M,'N)),bool). (#?:fun(fun(fun(cart('A,'M),bool),bool),bool) (\s:fun(cart('A,'M),bool). (#?:fun(fun(fun(cart('A,'N),bool),bool),bool) (\t:fun(cart('A,'N),bool). (((#SETSPEC:fun(fun(cart('A,finite_sum('M,'N)),bool),fun(bool,fun(fun(cart('A,finite_sum('M,'N)),bool),bool))) GEN%PVAR%11:fun(cart('A,finite_sum('M,'N)),bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(fun(cart('A,'M),bool),fun(fun(fun(cart('A,'M),bool),bool),bool)) s:fun(cart('A,'M),bool)) f:fun(fun(cart('A,'M),bool),bool))) ((#IN:fun(fun(cart('A,'N),bool),fun(fun(fun(cart('A,'N),bool),bool),bool)) t:fun(cart('A,'N),bool)) g:fun(fun(cart('A,'N),bool),bool)))) ((#PCROSS:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'N),bool),fun(cart('A,finite_sum('M,'N)),bool))) s:fun(cart('A,'M),bool)) t:fun(cart('A,'N),bool)))))))))))))))))
      #|PCROSS_INTERS =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(cart('A,'M),bool),bool),bool) (\s:fun(cart('A,'M),bool). (#forall:fun(fun(fun(fun(cart('A,'N),bool),bool),bool),bool) (\f:fun(fun(cart('A,'N),bool),bool). ((#=:fun(fun(cart('A,finite_sum('M,'N)),bool),fun(fun(cart('A,finite_sum('M,'N)),bool),bool)) ((#PCROSS:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'N),bool),fun(cart('A,finite_sum('M,'N)),bool))) s:fun(cart('A,'M),bool)) (#INTERS:fun(fun(fun(cart('A,'N),bool),bool),fun(cart('A,'N),bool)) f:fun(fun(cart('A,'N),bool),bool)))) (((#COND:fun(bool,fun(fun(cart('A,finite_sum('M,'N)),bool),fun(fun(cart('A,finite_sum('M,'N)),bool),fun(cart('A,finite_sum('M,'N)),bool)))) ((#=:fun(fun(fun(cart('A,'N),bool),bool),fun(fun(fun(cart('A,'N),bool),bool),bool)) f:fun(fun(cart('A,'N),bool),bool)) #EMPTY:fun(fun(cart('A,'N),bool),bool))) ((#PCROSS:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'N),bool),fun(cart('A,finite_sum('M,'N)),bool))) s:fun(cart('A,'M),bool)) #UNIV:fun(cart('A,'N),bool))) (#INTERS:fun(fun(fun(cart('A,finite_sum('M,'N)),bool),bool),fun(cart('A,finite_sum('M,'N)),bool)) (#GSPEC:fun(fun(fun(cart('A,finite_sum('M,'N)),bool),bool),fun(fun(cart('A,finite_sum('M,'N)),bool),bool)) (\GEN%PVAR%12:fun(cart('A,finite_sum('M,'N)),bool). (#?:fun(fun(fun(cart('A,'N),bool),bool),bool) (\t:fun(cart('A,'N),bool). (((#SETSPEC:fun(fun(cart('A,finite_sum('M,'N)),bool),fun(bool,fun(fun(cart('A,finite_sum('M,'N)),bool),bool))) GEN%PVAR%12:fun(cart('A,finite_sum('M,'N)),bool)) ((#IN:fun(fun(cart('A,'N),bool),fun(fun(fun(cart('A,'N),bool),bool),bool)) t:fun(cart('A,'N),bool)) f:fun(fun(cart('A,'N),bool),bool))) ((#PCROSS:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'N),bool),fun(cart('A,finite_sum('M,'N)),bool))) s:fun(cart('A,'M),bool)) t:fun(cart('A,'N),bool))))))))))))))) (#forall:fun(fun(fun(fun(cart('A,'M),bool),bool),bool),bool) (\f:fun(fun(cart('A,'M),bool),bool). (#forall:fun(fun(fun(cart('A,'N),bool),bool),bool) (\t:fun(cart('A,'N),bool). ((#=:fun(fun(cart('A,finite_sum('M,'N)),bool),fun(fun(cart('A,finite_sum('M,'N)),bool),bool)) ((#PCROSS:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'N),bool),fun(cart('A,finite_sum('M,'N)),bool))) (#INTERS:fun(fun(fun(cart('A,'M),bool),bool),fun(cart('A,'M),bool)) f:fun(fun(cart('A,'M),bool),bool))) t:fun(cart('A,'N),bool))) (((#COND:fun(bool,fun(fun(cart('A,finite_sum('M,'N)),bool),fun(fun(cart('A,finite_sum('M,'N)),bool),fun(cart('A,finite_sum('M,'N)),bool)))) ((#=:fun(fun(fun(cart('A,'M),bool),bool),fun(fun(fun(cart('A,'M),bool),bool),bool)) f:fun(fun(cart('A,'M),bool),bool)) #EMPTY:fun(fun(cart('A,'M),bool),bool))) ((#PCROSS:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'N),bool),fun(cart('A,finite_sum('M,'N)),bool))) #UNIV:fun(cart('A,'M),bool)) t:fun(cart('A,'N),bool))) (#INTERS:fun(fun(fun(cart('A,finite_sum('M,'N)),bool),bool),fun(cart('A,finite_sum('M,'N)),bool)) (#GSPEC:fun(fun(fun(cart('A,finite_sum('M,'N)),bool),bool),fun(fun(cart('A,finite_sum('M,'N)),bool),bool)) (\GEN%PVAR%13:fun(cart('A,finite_sum('M,'N)),bool). (#?:fun(fun(fun(cart('A,'M),bool),bool),bool) (\s:fun(cart('A,'M),bool). (((#SETSPEC:fun(fun(cart('A,finite_sum('M,'N)),bool),fun(bool,fun(fun(cart('A,finite_sum('M,'N)),bool),bool))) GEN%PVAR%13:fun(cart('A,finite_sum('M,'N)),bool)) ((#IN:fun(fun(cart('A,'M),bool),fun(fun(fun(cart('A,'M),bool),bool),bool)) s:fun(cart('A,'M),bool)) f:fun(fun(cart('A,'M),bool),bool))) ((#PCROSS:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'N),bool),fun(cart('A,finite_sum('M,'N)),bool))) s:fun(cart('A,'M),bool)) t:fun(cart('A,'N),bool)))))))))))))))
      #|DISJOINT_PCROSS =  |- (#forall:fun(fun(fun(cart('A,'M),bool),bool),bool) (\s:fun(cart('A,'M),bool). (#forall:fun(fun(fun(cart('A,'N),bool),bool),bool) (\t:fun(cart('A,'N),bool). (#forall:fun(fun(fun(cart('A,'M),bool),bool),bool) (\s':fun(cart('A,'M),bool). (#forall:fun(fun(fun(cart('A,'N),bool),bool),bool) (\t':fun(cart('A,'N),bool). ((#=:fun(bool,fun(bool,bool)) ((#DISJOINT:fun(fun(cart('A,finite_sum('M,'N)),bool),fun(fun(cart('A,finite_sum('M,'N)),bool),bool)) ((#PCROSS:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'N),bool),fun(cart('A,finite_sum('M,'N)),bool))) s:fun(cart('A,'M),bool)) t:fun(cart('A,'N),bool))) ((#PCROSS:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'N),bool),fun(cart('A,finite_sum('M,'N)),bool))) s':fun(cart('A,'M),bool)) t':fun(cart('A,'N),bool)))) ((#\/:fun(bool,fun(bool,bool)) ((#DISJOINT:fun(fun(cart('A,'M),bool),fun(fun(cart('A,'M),bool),bool)) s:fun(cart('A,'M),bool)) s':fun(cart('A,'M),bool))) ((#DISJOINT:fun(fun(cart('A,'N),bool),fun(fun(cart('A,'N),bool),bool)) t:fun(cart('A,'N),bool)) t':fun(cart('A,'N),bool))))))))))))
      #|types = tybit1/1 tybit0/1 finite_prod/2 finite_diff/2 finite_sum/2 cart/2 finite_image/1 int/0 real/0 hreal/0 nadd/0 char/0 list/1 option/1 sum/2 recspace/1 num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = PCROSS vector mktybit1 _100531 _dest_tybit1 _mk_tybit1 mktybit0 _100512 _dest_tybit0 _mk_tybit0 dest_finite_prod mk_finite_prod dest_finite_diff mk_finite_diff sndcart fstcart pastecart dest_finite_sum mk_finite_sum lambda $ dest_cart mk_cart dest_finite_image finite_index dimindex polynomial_function sum nsum isum product iproduct nproduct iterato iterate support monoidal neutral .. has_sup has_inf inf sup COUNTABLE >_c >=_c =_c <_c <=_c ARBITRARY INTERSECTION_OF UNION_OF pairwise list_of_set set_of_list disjoint_union product_map cartesian_product RESTRICTION EXTENSIONAL ARB CROSS HAS_SIZE CARD ITSET FINREC REST CHOICE BIJ SURJ INJ IMAGE INFINITE FINITE SING DISJOINT PSUBSET SUBSET DELETE DIFF INTERS INTER UNIONS UNION UNIV INSERT EMPTY SETSPEC GSPEC IN real_zpow prime num_lcm num_gcd num_coprime num_mod num_divides num_of_int int_lcm int_gcd int_coprime int_mod int_divides real_mod == rem div int_pow int_min int_max int_sgn int_abs int_mul int_sub int_add int_neg int_of_num int_gt int_ge int_lt int_le real_of_int int_of_real integer DECIMAL sqrt real_sgn real_min real_max real_div real_pow real_abs real_gt real_ge real_lt real_sub real_inv real_le real_mul real_add real_neg real_of_num dest_real mk_real treal_eq treal_inv treal_le treal_mul treal_add treal_neg treal_of_num hreal_inv hreal_le hreal_mul hreal_add hreal_of_num dest_hreal mk_hreal nadd_inv nadd_rinv nadd_mul nadd_add nadd_le nadd_of_num nadd_eq dest_nadd mk_nadd is_nadd dist ASCII _22943 _dest_char _mk_char list_of_seq PAIRWISE ALLPAIRS ZIP ITLIST2 ASSOC FILTER EL MAP2 ALL2 MEM ITLIST EX ALL NULL REPLICATE BUTLAST LAST MAP LENGTH REVERSE APPEND TL HD ISO CONS NIL _dest_list _mk_list SOME NONE _dest_option _mk_option OUTR OUTL INR INL _dest_sum _mk_sum FNIL FCONS CONSTR BOTTOM _dest_rec _mk_rec ZRECSPACE ZBOT ZCONSTR INJP INJF INJA INJN NUMRIGHT NUMLEFT NUMSUM NUMSND NUMFST NUMPAIR MEASURE WF minimal MOD DIV FACT - ODD EVEN MIN MAX > >= < <= EXP * + PRE BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 259
      #|Warning: inventing type variables
      #|counter_tyvar = zz_counter:'?1
      #|counter_genvar = _102854:bool
      #|
    ),
  )
}

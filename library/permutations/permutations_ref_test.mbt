// Load-fidelity test for Library/permutations.ml: replays tools/ocaml_ref/Library_permutations_ref.ml
// (keep in sync; refresh with tools/ocaml_ref/refresh_ref.py).

///|
using @testkit {stm, sthm}

///|
test "Library/permutations matches Library/permutations.ml" {
  @permutations.load()
  let log = @testkit.Log::new()
  log.capture_reports()
  for
    th in [
      "simp", "theorems", "ind_defs", "class", "trivia", "canon", "meson", "firstorder",
      "metis", "thecops", "quot", "impconv", "pair", "compute", "nums", "recursion",
      "arith", "wf", "calc_num", "normalizer", "grobner", "ind_types", "lists", "realax",
      "calc_int", "realarith", "real", "calc_rat", "int", "sets", "iterate", "cart",
      "define", "Library/permutations",
    ] {
    log.show_theory_output(th)
  }
  log.show_theory_trace("Library/permutations")
  log.capture_stdout()
  // BEGIN generated theorem list
  log.attempt("permutes", () => sthm(@permutations.thm("permutes")))
  log.attempt("inverse", () => sthm(@permutations.thm("inverse")))
  log.attempt("SURJECTIVE_INVERSE", () => {
    sthm(@permutations.thm("SURJECTIVE_INVERSE"))
  })
  log.attempt("SURJECTIVE_INVERSE_o", () => {
    sthm(@permutations.thm("SURJECTIVE_INVERSE_o"))
  })
  log.attempt("INJECTIVE_INVERSE", () => sthm(@permutations.thm("INJECTIVE_INVERSE")))
  log.attempt("INJECTIVE_INVERSE_o", () => {
    sthm(@permutations.thm("INJECTIVE_INVERSE_o"))
  })
  log.attempt("INVERSE_UNIQUE_o", () => sthm(@permutations.thm("INVERSE_UNIQUE_o")))
  log.attempt("INVERSE_I", () => sthm(@permutations.thm("INVERSE_I")))
  log.attempt("INVERSE_UNIQUE_ALT", () => {
    sthm(@permutations.thm("INVERSE_UNIQUE_ALT"))
  })
  log.attempt("swap", () => sthm(@permutations.thm("swap")))
  log.attempt("SWAP_REFL", () => sthm(@permutations.thm("SWAP_REFL")))
  log.attempt("SWAP_SYM", () => sthm(@permutations.thm("SWAP_SYM")))
  log.attempt("SWAP_IDEMPOTENT", () => sthm(@permutations.thm("SWAP_IDEMPOTENT")))
  log.attempt("INVERSE_SWAP", () => sthm(@permutations.thm("INVERSE_SWAP")))
  log.attempt("SWAP_GALOIS", () => sthm(@permutations.thm("SWAP_GALOIS")))
  log.attempt("SWAP_LEFT", () => sthm(@permutations.thm("SWAP_LEFT")))
  log.attempt("SWAP_RIGHT", () => sthm(@permutations.thm("SWAP_RIGHT")))
  log.attempt("SWAP_OTHER", () => sthm(@permutations.thm("SWAP_OTHER")))
  log.attempt("SWAP_TRIPLE", () => sthm(@permutations.thm("SWAP_TRIPLE")))
  log.attempt("SWAP_TRIPLE_ALT", () => sthm(@permutations.thm("SWAP_TRIPLE_ALT")))
  log.attempt("INVOLUTION_SIZE_2_IS_SWAP", () => {
    sthm(@permutations.thm("INVOLUTION_SIZE_2_IS_SWAP"))
  })
  log.attempt("INVOLUTION_MOVES_2_IS_SWAP", () => {
    sthm(@permutations.thm("INVOLUTION_MOVES_2_IS_SWAP"))
  })
  log.attempt("PERMUTES_IN_IMAGE", () => sthm(@permutations.thm("PERMUTES_IN_IMAGE")))
  log.attempt("PERMUTES_IMAGE", () => sthm(@permutations.thm("PERMUTES_IMAGE")))
  log.attempt("PERMUTES_INJECTIVE", () => {
    sthm(@permutations.thm("PERMUTES_INJECTIVE"))
  })
  log.attempt("PERMUTES_SURJECTIVE", () => {
    sthm(@permutations.thm("PERMUTES_SURJECTIVE"))
  })
  log.attempt("PERMUTES_INVERSES_o", () => {
    sthm(@permutations.thm("PERMUTES_INVERSES_o"))
  })
  log.attempt("PERMUTES_INVERSES", () => sthm(@permutations.thm("PERMUTES_INVERSES")))
  log.attempt("PERMUTES_SUBSET", () => sthm(@permutations.thm("PERMUTES_SUBSET")))
  log.attempt("PERMUTES_EMPTY", () => sthm(@permutations.thm("PERMUTES_EMPTY")))
  log.attempt("PERMUTES_SING", () => sthm(@permutations.thm("PERMUTES_SING")))
  log.attempt("PERMUTES_UNIV", () => sthm(@permutations.thm("PERMUTES_UNIV")))
  log.attempt("PERMUTES_INVERSE_EQ", () => {
    sthm(@permutations.thm("PERMUTES_INVERSE_EQ"))
  })
  log.attempt("PERMUTES_SWAP", () => sthm(@permutations.thm("PERMUTES_SWAP")))
  log.attempt("PERMUTES_SUPERSET", () => sthm(@permutations.thm("PERMUTES_SUPERSET")))
  log.attempt("PERMUTES_BIJECTIONS", () => {
    sthm(@permutations.thm("PERMUTES_BIJECTIONS"))
  })
  log.attempt("PERMUTES_INVERSE_FUNCTION", () => {
    sthm(@permutations.thm("PERMUTES_INVERSE_FUNCTION"))
  })
  log.attempt("PERMUTES_ALT", () => sthm(@permutations.thm("PERMUTES_ALT")))
  log.attempt("PERMUTES_RESTRICT_SET", () => {
    sthm(@permutations.thm("PERMUTES_RESTRICT_SET"))
  })
  log.attempt("PERMUTES_RESTRICT", () => sthm(@permutations.thm("PERMUTES_RESTRICT")))
  log.attempt("PERMUTES_CARTESIAN_PRODUCT", () => {
    sthm(@permutations.thm("PERMUTES_CARTESIAN_PRODUCT"))
  })
  log.attempt("PERMUTES_TRANSFER_BIJECTIONS", () => {
    sthm(@permutations.thm("PERMUTES_TRANSFER_BIJECTIONS"))
  })
  log.attempt("PERMUTES_TRANSFER", () => sthm(@permutations.thm("PERMUTES_TRANSFER")))
  log.attempt("SWAP_CONJUGATE", () => sthm(@permutations.thm("SWAP_CONJUGATE")))
  log.attempt("PERMUTES_ID", () => sthm(@permutations.thm("PERMUTES_ID")))
  log.attempt("PERMUTES_I", () => sthm(@permutations.thm("PERMUTES_I")))
  log.attempt("PERMUTES_COMPOSE", () => sthm(@permutations.thm("PERMUTES_COMPOSE")))
  log.attempt("PERMUTES_INVERSE", () => sthm(@permutations.thm("PERMUTES_INVERSE")))
  log.attempt("PERMUTES_INVERSE_INVERSE", () => {
    sthm(@permutations.thm("PERMUTES_INVERSE_INVERSE"))
  })
  log.attempt("PERMUTES_INSERT_LEMMA", () => {
    sthm(@permutations.thm("PERMUTES_INSERT_LEMMA"))
  })
  log.attempt("PERMUTES_INSERT", () => sthm(@permutations.thm("PERMUTES_INSERT")))
  log.attempt("HAS_SIZE_PERMUTATIONS", () => {
    sthm(@permutations.thm("HAS_SIZE_PERMUTATIONS"))
  })
  log.attempt("FINITE_PERMUTATIONS", () => {
    sthm(@permutations.thm("FINITE_PERMUTATIONS"))
  })
  log.attempt("CARD_PERMUTATIONS", () => sthm(@permutations.thm("CARD_PERMUTATIONS")))
  log.attempt("PERMUTES_FINITE_INJECTIVE", () => {
    sthm(@permutations.thm("PERMUTES_FINITE_INJECTIVE"))
  })
  log.attempt("PERMUTES_FINITE_SURJECTIVE", () => {
    sthm(@permutations.thm("PERMUTES_FINITE_SURJECTIVE"))
  })
  log.attempt("RESTRICT_PERMUTES_SUBSET", () => {
    sthm(@permutations.thm("RESTRICT_PERMUTES_SUBSET"))
  })
  log.attempt("RESTRICT_I", () => sthm(@permutations.thm("RESTRICT_I")))
  log.attempt("RESTRICT_COMPOSE", () => sthm(@permutations.thm("RESTRICT_COMPOSE")))
  log.attempt("RESTRICT_INVERSE", () => sthm(@permutations.thm("RESTRICT_INVERSE")))
  log.attempt("RESTRICT_SWAP", () => sthm(@permutations.thm("RESTRICT_SWAP")))
  log.attempt("ITERATE_PERMUTE", () => sthm(@permutations.thm("ITERATE_PERMUTE")))
  log.attempt("NSUM_PERMUTE", () => sthm(@permutations.thm("NSUM_PERMUTE")))
  log.attempt("NSUM_PERMUTE_NUMSEG", () => {
    sthm(@permutations.thm("NSUM_PERMUTE_NUMSEG"))
  })
  log.attempt("SUM_PERMUTE", () => sthm(@permutations.thm("SUM_PERMUTE")))
  log.attempt("SUM_PERMUTE_NUMSEG", () => {
    sthm(@permutations.thm("SUM_PERMUTE_NUMSEG"))
  })
  log.attempt("SWAP_COMMON", () => sthm(@permutations.thm("SWAP_COMMON")))
  log.attempt("SWAP_COMMON'", () => sthm(@permutations.thm("SWAP_COMMON'")))
  log.attempt("SWAP_INDEPENDENT", () => sthm(@permutations.thm("SWAP_INDEPENDENT")))
  log.attempt("three_cycle", () => sthm(@permutations.thm("three_cycle")))
  log.attempt("PERMUTES_THREE_CYCLE", () => {
    sthm(@permutations.thm("PERMUTES_THREE_CYCLE"))
  })
  log.attempt("THREE_CYCLE_COMPOSE_REVERSE", () => {
    sthm(@permutations.thm("THREE_CYCLE_COMPOSE_REVERSE"))
  })
  log.attempt("THREE_CYCLE_INVERSE", () => {
    sthm(@permutations.thm("THREE_CYCLE_INVERSE"))
  })
  log.attempt("THREE_CYCLE_AS_COMMUTATOR", () => {
    sthm(@permutations.thm("THREE_CYCLE_AS_COMMUTATOR"))
  })
  log.attempt("THREE_CYCLE_COMMUTATOR", () => {
    sthm(@permutations.thm("THREE_CYCLE_COMMUTATOR"))
  })
  log.attempt("THREE_CYCLE_NOT_I", () => sthm(@permutations.thm("THREE_CYCLE_NOT_I")))
  log.attempt("swapseq_RULES", () => sthm(@permutations.thm("swapseq_RULES")))
  log.attempt("swapseq_INDUCT", () => sthm(@permutations.thm("swapseq_INDUCT")))
  log.attempt("swapseq_CASES", () => sthm(@permutations.thm("swapseq_CASES")))
  log.attempt("permutation", () => sthm(@permutations.thm("permutation")))
  log.attempt("SWAPSEQ_I", () => sthm(@permutations.thm("SWAPSEQ_I")))
  log.attempt("PERMUTATION_I", () => sthm(@permutations.thm("PERMUTATION_I")))
  log.attempt("SWAPSEQ_SWAP", () => sthm(@permutations.thm("SWAPSEQ_SWAP")))
  log.attempt("PERMUTATION_SWAP", () => sthm(@permutations.thm("PERMUTATION_SWAP")))
  log.attempt("SWAPSEQ_COMPOSE", () => sthm(@permutations.thm("SWAPSEQ_COMPOSE")))
  log.attempt("PERMUTATION_COMPOSE", () => {
    sthm(@permutations.thm("PERMUTATION_COMPOSE"))
  })
  log.attempt("SWAPSEQ_ENDSWAP", () => sthm(@permutations.thm("SWAPSEQ_ENDSWAP")))
  log.attempt("SWAPSEQ_INVERSE_EXISTS", () => {
    sthm(@permutations.thm("SWAPSEQ_INVERSE_EXISTS"))
  })
  log.attempt("SWAPSEQ_INVERSE", () => sthm(@permutations.thm("SWAPSEQ_INVERSE")))
  log.attempt("PERMUTATION_INVERSE", () => {
    sthm(@permutations.thm("PERMUTATION_INVERSE"))
  })
  log.attempt("SYMMETRY_LEMMA", () => sthm(@permutations.thm("SYMMETRY_LEMMA")))
  log.attempt("SWAP_GENERAL", () => sthm(@permutations.thm("SWAP_GENERAL")))
  log.attempt("FIXING_SWAPSEQ_DECREASE", () => {
    sthm(@permutations.thm("FIXING_SWAPSEQ_DECREASE"))
  })
  log.attempt("SWAPSEQ_IDENTITY_EVEN", () => {
    sthm(@permutations.thm("SWAPSEQ_IDENTITY_EVEN"))
  })
  log.attempt("evenperm", () => sthm(@permutations.thm("evenperm")))
  log.attempt("SWAPSEQ_EVEN_EVEN", () => sthm(@permutations.thm("SWAPSEQ_EVEN_EVEN")))
  log.attempt("EVENPERM_UNIQUE", () => sthm(@permutations.thm("EVENPERM_UNIQUE")))
  log.attempt("EVENPERM_I", () => sthm(@permutations.thm("EVENPERM_I")))
  log.attempt("EVENPERM_ID", () => sthm(@permutations.thm("EVENPERM_ID")))
  log.attempt("EVENPERM_SWAP", () => sthm(@permutations.thm("EVENPERM_SWAP")))
  log.attempt("EVENPERM_COMPOSE", () => sthm(@permutations.thm("EVENPERM_COMPOSE")))
  log.attempt("EVENPERM_INVERSE", () => sthm(@permutations.thm("EVENPERM_INVERSE")))
  log.attempt("PERMUTATION_BIJECTIVE", () => {
    sthm(@permutations.thm("PERMUTATION_BIJECTIVE"))
  })
  log.attempt("PERMUTATION_FINITE_SUPPORT", () => {
    sthm(@permutations.thm("PERMUTATION_FINITE_SUPPORT"))
  })
  log.attempt("PERMUTATION_LEMMA", () => sthm(@permutations.thm("PERMUTATION_LEMMA")))
  log.attempt("PERMUTATION", () => sthm(@permutations.thm("PERMUTATION")))
  log.attempt("PERMUTATION_INVERSE_WORKS", () => {
    sthm(@permutations.thm("PERMUTATION_INVERSE_WORKS"))
  })
  log.attempt("PERMUTATION_INVERSE_COMPOSE", () => {
    sthm(@permutations.thm("PERMUTATION_INVERSE_COMPOSE"))
  })
  log.attempt("PERMUTATION_COMPOSE_EQ", () => {
    sthm(@permutations.thm("PERMUTATION_COMPOSE_EQ"))
  })
  log.attempt("PERMUTATION_COMPOSE_SWAP", () => {
    sthm(@permutations.thm("PERMUTATION_COMPOSE_SWAP"))
  })
  log.attempt("PERMUTATION_PERMUTES", () => {
    sthm(@permutations.thm("PERMUTATION_PERMUTES"))
  })
  log.attempt("PERMUTATION_RESTRICT", () => {
    sthm(@permutations.thm("PERMUTATION_RESTRICT"))
  })
  log.attempt("PERMUTES_INDUCT", () => sthm(@permutations.thm("PERMUTES_INDUCT")))
  log.attempt("PERMUTES_INDUCT_STRONG", () => {
    sthm(@permutations.thm("PERMUTES_INDUCT_STRONG"))
  })
  log.attempt("sign", () => sthm(@permutations.thm("sign")))
  log.attempt("SIGN_NZ", () => sthm(@permutations.thm("SIGN_NZ")))
  log.attempt("SIGN_I", () => sthm(@permutations.thm("SIGN_I")))
  log.attempt("SIGN_ID", () => sthm(@permutations.thm("SIGN_ID")))
  log.attempt("SIGN_INVERSE", () => sthm(@permutations.thm("SIGN_INVERSE")))
  log.attempt("SIGN_COMPOSE", () => sthm(@permutations.thm("SIGN_COMPOSE")))
  log.attempt("SIGN_SWAP", () => sthm(@permutations.thm("SIGN_SWAP")))
  log.attempt("SIGN_IDEMPOTENT", () => sthm(@permutations.thm("SIGN_IDEMPOTENT")))
  log.attempt("REAL_ABS_SIGN", () => sthm(@permutations.thm("REAL_ABS_SIGN")))
  log.attempt("REAL_SGN_SIGN", () => sthm(@permutations.thm("REAL_SGN_SIGN")))
  log.attempt("EVENPERM_TRANSFER", () => sthm(@permutations.thm("EVENPERM_TRANSFER")))
  log.attempt("SIGN_TRANSFER", () => sthm(@permutations.thm("SIGN_TRANSFER")))
  log.attempt("SIGN_CARTESIAN_PRODUCT", () => {
    sthm(@permutations.thm("SIGN_CARTESIAN_PRODUCT"))
  })
  log.attempt("PERMUTES_NUMSET_LE", () => {
    sthm(@permutations.thm("PERMUTES_NUMSET_LE"))
  })
  log.attempt("PERMUTES_NUMSET_GE", () => {
    sthm(@permutations.thm("PERMUTES_NUMSET_GE"))
  })
  log.attempt("IMAGE_INVERSE_PERMUTATIONS", () => {
    sthm(@permutations.thm("IMAGE_INVERSE_PERMUTATIONS"))
  })
  log.attempt("IMAGE_COMPOSE_PERMUTATIONS_L", () => {
    sthm(@permutations.thm("IMAGE_COMPOSE_PERMUTATIONS_L"))
  })
  log.attempt("IMAGE_COMPOSE_PERMUTATIONS_R", () => {
    sthm(@permutations.thm("IMAGE_COMPOSE_PERMUTATIONS_R"))
  })
  log.attempt("PERMUTES_IN_NUMSEG", () => {
    sthm(@permutations.thm("PERMUTES_IN_NUMSEG"))
  })
  log.attempt("SUM_PERMUTATIONS_INVERSE", () => {
    sthm(@permutations.thm("SUM_PERMUTATIONS_INVERSE"))
  })
  log.attempt("SUM_PERMUTATIONS_COMPOSE_L", () => {
    sthm(@permutations.thm("SUM_PERMUTATIONS_COMPOSE_L"))
  })
  log.attempt("SUM_PERMUTATIONS_COMPOSE_R", () => {
    sthm(@permutations.thm("SUM_PERMUTATIONS_COMPOSE_R"))
  })
  log.attempt("CARD_EVEN_PERMUTATIONS", () => {
    sthm(@permutations.thm("CARD_EVEN_PERMUTATIONS"))
  })
  log.attempt("PERMUTES_INVOLUTION", () => {
    sthm(@permutations.thm("PERMUTES_INVOLUTION"))
  })
  log.attempt("SIGN_INVOLUTION", () => sthm(@permutations.thm("SIGN_INVOLUTION")))
  log.attempt("PERMUTES_CYCLIC", () => sthm(@permutations.thm("PERMUTES_CYCLIC")))
  log.attempt("PERMUTES_CYCLIC_N", () => sthm(@permutations.thm("PERMUTES_CYCLIC_N")))
  log.attempt("PERMUTATION_CYCLIC", () => {
    sthm(@permutations.thm("PERMUTATION_CYCLIC"))
  })
  log.attempt("PERMUTATION_CYCLIC_N", () => {
    sthm(@permutations.thm("PERMUTATION_CYCLIC_N"))
  })
  log.attempt("EVENPERM_CYCLIC", () => sthm(@permutations.thm("EVENPERM_CYCLIC")))
  log.attempt("EVENPERM_CYCLIC_N", () => sthm(@permutations.thm("EVENPERM_CYCLIC_N")))
  log.attempt("SIGN_CYCLIC", () => sthm(@permutations.thm("SIGN_CYCLIC")))
  log.attempt("SIGN_CYCLIC_N", () => sthm(@permutations.thm("SIGN_CYCLIC_N")))
  log.attempt("SUM_OVER_PERMUTATIONS_INSERT", () => {
    sthm(@permutations.thm("SUM_OVER_PERMUTATIONS_INSERT"))
  })
  log.attempt("SUM_OVER_PERMUTATIONS_NUMSEG", () => {
    sthm(@permutations.thm("SUM_OVER_PERMUTATIONS_NUMSEG"))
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
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..3..8..18..34..69..128..225..460..877..solved at 1636
      #|0..0..1..2..6..12..29..54..solved at 102
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..2..10..20..52..solved at 72
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|Warning: inventing type variables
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
      #|0..0..solved at 3
      #|Warning: inventing type variables
      #|Warning: inventing type variables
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
      #|0..0..solved at 4
      #|0..0..solved at 5
      #|0..0..solved at 5
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..3..8..21..45..92..171..307..628..solved at 690
      #|0..0..3..8..21..46..93..171..323..647..solved at 707
      #|0..0..4..10..26..solved at 34
      #|Warning: inventing type variables
      #|0..0..1..3..7..28..solved at 76
      #|0..0..1..3..7..30..91..274..solved at 737
      #|Warning: inventing type variables
      #|0..0..1..3..7..30..91..274..solved at 737
      #|0..0..0..1..3..10..25..67..168..493..1373..solved at 1795
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..2..6..solved at 10
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..6..12..solved at 18
      #|Warning: inventing type variables
      #|0..0..1..3..12..35..109..323..939..2807..solved at 5066
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..6..12..solved at 18
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..2..8..solved at 13
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..0..0..2..5..8..11..14..17..34..51..68..91..114..137..188..239..290..351..412..473..568..663..758..867..976..1085..1298..1511..1724..1962..2200..2438..2884..3330..3776..4296..4816..5336..solved at 5512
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
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 6
      #|Warning: inventing type variables
      #|0..0..2..5..15..solved at 20
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..1..2..7..15..43..solved at 53
      #|0..0..2..4..solved at 8
      #|0..0..1..2..5..11..28..56..111..205..400..743..solved at 1363
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..5..10..18..37..67..solved at 111
      #|0..0..2..solved at 5
      #|0..0..2..6..15..39..solved at 48
      #|Warning: inventing type variables
      #|0..0..1..4..solved at 8
      #|0..0..1..3..7..30..91..274..solved at 737
      #|0..0..0..2..7..19..58..164..440..solved at 1116
      #|0..0..1..2..solved at 6
      #|0..0..1..5..solved at 9
      #|0..0..1..4..10..21..49..105..232..599..1492..3629..solved at 3675
      #|0..0..solved at 2
      #|0..0..1..2..5..9..15..28..43..64..106..148..209..312..415..560..858..1156..1607..2452..3297..4542..6767..8992..12211..solved at 41581
      #|0..0..1..solved at 5
      #|0..0..1..2..solved at 7
      #|0..0..2..solved at 5
      #|0..0..0..0..3..8..18..43..107..285..743..1921..4889..12303..solved at 30497
      #|0..0..1..2..5..9..15..solved at 42
      #|0..0..1..solved at 5
      #|0..0..2..solved at 5
      #|0..0..0..0..1..3..5..8..11..14..94..290..756..2023..solved at 5056
      #|0..0..1..2..5..9..15..solved at 42
      #|0..0..2..4..solved at 10
      #|0..0..2..5..solved at 11
      #|0..0..solved at 4
      #|0..0..0..0..0..1..4..7..16..25..34..61..88..115..202..289..376..649..1002..1355..solved at 26009
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..2..5..15..solved at 27
      #|0..0..2..5..15..51..151..433..solved at 783
      #|0..0..2..5..15..51..151..433..solved at 783
      #|0..0..2..5..15..solved at 27
      #|0..0..2..6..17..solved at 32
      #|0..0..2..6..17..53..155..440..solved at 790
      #|0..0..2..6..17..53..155..440..solved at 790
      #|0..0..2..6..17..solved at 32
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..2..4..9..21..44..82..156..326..655..1505..3543..8960..22649..solved at 35827
      #|0..0..1..2..6..12..27..solved at 50
      #|0..0..1..2..6..12..27..50..98..200..412..970..2239..5777..14683..41614..113583..solved at 136827
      #|0..0..2..4..9..22..46..95..191..460..1082..2888..solved at 4940
      #|0..0..1..2..6..13..29..69..146..372..solved at 599
      #|0..0..1..2..6..12..27..50..98..200..406..951..2107..5399..solved at 6302
      #|0..0..0..1..5..18..solved at 30
      #|0..0..0..0..3..9..23..85..242..674..2059..6103..17816..solved at 51719
      #|0..0..1..3..7..15..26..50..96..162..317..605..1040..1846..3220..5224..8819..14822..24013..40491..solved at 50986
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..2..6..solved at 10
      #|0..0..1..solved at 4
      #|0..0..1..2..8..21..60..solved at 134
      #|Warning: inventing type variables
      #|0..0..1..2..9..17..33..solved at 42
      #|0..0..1..2..5..11..20..35..60..106..solved at 130
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..1..4..12..solved at 30
      #|0..0..1..2..5..13..26..solved at 33
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..2..4..solved at 8
      #|0..0..2..4..solved at 8
      #|Warning: inventing type variables
      #|0..0..1..3..8..13..solved at 19
      #|Warning: inventing type variables
      #|0..0..1..3..8..14..solved at 20
      #|0..0..1..3..7..30..91..274..solved at 737
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..2..5..10..17..30..44..62..97..134..185..269..365..490..737..solved at 1208
      #|0..0..2..solved at 6
      #|0..0..2..6..15..41..105..252..630..1563..3784..9119..22332..solved at 22472
      #|0..0..1..3..7..30..91..274..solved at 737
      #|0..0..0..2..7..19..58..164..440..solved at 1116
      #|0..0..1..solved at 4
      #|0..0..1..2..5..10..17..30..44..62..97..134..185..269..365..490..737..solved at 1208
      #|0..0..2..solved at 6
      #|0..0..2..6..15..41..105..252..630..1563..3784..9119..22332..solved at 22472
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..0..0..solved at 4
      #|0..0..0..1..3..7..solved at 12
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..2..5..11..28..56..111..205..380..677..solved at 1197
      #|0..0..0..2..4..10..24..45..100..193..351..675..1230..2204..solved at 3755
      #|0..0..1..2..5..solved at 13
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 5
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..3..6..15..49..94..165..241..323..424..589..774..1113..1562..2112..2823..3610..4502..5619..6940..8453..10183..12107..14192..16519..19073..22189..solved at 23996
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
      #|0..0..solved at 3
      #|0..0..solved at 7
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 6
      #|0..0..solved at 8
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 8
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 6
      #|0..0..solved at 5
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 7
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 6
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 6
      #|0..0..solved at 5
      #|0..0..solved at 8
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
      #|0..0..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 7
      #|0..0..solved at 3
      #|0..0..solved at 5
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
      #|0..0..solved at 7
      #|0..0..solved at 2
      #|0..0..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 7
      #|0..0..solved at 3
      #|0..0..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 9
      #|0..0..solved at 10
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 5
      #|0..0..solved at 7
      #|0..0..3..6..15..51..97..solved at 124
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..2..3..11..22..solved at 37
      #|0..0..2..4..11..26..50..solved at 57
      #|Warning: inventing type variables
      #|0..0..1..4..solved at 8
      #|Warning: inventing type variables
      #|0..0..2..4..12..solved at 21
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 6
      #|0..0..2..4..10..24..46..solved at 53
      #|0..0..3..8..22..solved at 33
      #|0..0..0..0..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..2..3..7..13..21..38..59..86..129..177..solved at 217
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 5
      #|0..0..solved at 3
      #|0..0..solved at 6
      #|0..0..5..11..25..43..solved at 57
      #|0..0..6..13..30..52..solved at 62
      #|0..0..solved at 3
      #|0..0..5..11..25..43..303..solved at 317
      #|0..0..solved at 6
      #|0..0..6..13..30..52..464..solved at 474
      #|0..0..solved at 5
      #|0..0..6..13..30..52..411..876..1965..solved at 1977
      #|0..0..6..13..30..52..solved at 59
      #|0..0..7..15..35..61..573..1208..solved at 1253
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..4..8..solved at 18
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..4..8..solved at 18
      #|0..0..solved at 5
      #|0..0..solved at 4
      #|0..0..solved at 7
      #|0..0..solved at 6
      #|0..0..7..14..36..65..solved at 101
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..7..14..solved at 18
      #|0..0..8..16..solved at 21
      #|0..0..7..14..solved at 18
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..2..3..9..solved at 15
      #|0..0..1..2..3..12..solved at 20
      #|Warning: inventing type variables
      #|0..0..0..solved at 4
      #|0..0..1..2..7..15..25..46..70..103..162..227..303..solved at 432
      #|Warning: inventing type variables
      #|0..0..1..2..5..8..17..30..53..84..147..234..solved at 468
      #|0..0..1..2..5..8..17..30..53..84..147..234..solved at 617
      #|0..0..1..2..5..8..19..34..59..92..162..256..solved at 307
      #|0..0..3..6..15..24..53..88..153..254..456..708..solved at 740
      #|Warning: inventing type variables
      #|0..0..0..0..1..2..3..6..9..12..15..25..35..45..55..65..75..92..109..126..solved at 143
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..2..7..15..43..88..solved at 111
      #|Warning: inventing type variables
      #|0..0..solved at 4
      #|0..0..4..8..solved at 12
      #|0..0..4..8..solved at 16
      #|0..0..solved at 4
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..2..4..14..solved at 28
      #|0..0..2..4..solved at 8
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..4..8..solved at 12
      #|0..0..solved at 2
      #|0..0..3..6..25..65..186..490..1271..3303..solved at 4780
      #|0..0..3..7..solved at 11
      #|0..0..solved at 4
      #|0..0..5..13..solved at 20
      #|0..0..4..10..solved at 22
      #|0..0..5..10..solved at 28
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..7..16..solved at 50
      #|0..0..3..6..solved at 10
      #|0..0..4..8..27..76..210..542..1426..solved at 1966
      #|0..0..4..9..solved at 28
      #|0..0..5..10..solved at 14
      #|0..0..5..12..38..112..solved at 168
      #|0..0..6..13..46..solved at 56
      #|Warning: inventing type variables
      #|0..0..1..4..11..37..78..solved at 102
      #|0..0..1..3..solved at 7
      #|Warning: inventing type variables
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..1..2..5..15..28..49..88..136..191..287..387..521..752..1029..1341..solved at 1927
      #|0..0..2..4..8..17..solved at 34
      #|0..0..solved at 3
      #|0..0..3..6..17..39..78..solved at 118
      #|0..0..2..5..solved at 9
      #|0..0..2..4..12..solved at 17
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..2..5..9..15..31..47..72..118..164..231..solved at 311
      #|0..0..1..5..18..solved at 23
      #|0..0..1..2..5..9..15..30..45..68..110..152..213..solved at 345
      #|0..0..1..5..17..solved at 22
      #|0..0..1..3..solved at 7
      #|0..0..1..solved at 5
      #|0..0..3..solved at 9
      #|0..0..solved at 2
      #|0..0..2..4..10..18..30..60..94..152..solved at 197
      #|0..0..solved at 2
      #|0..0..2..4..10..18..30..60..94..152..solved at 197
      #|0..0..2..5..12..25..solved at 34
      #|0..0..2..solved at 8
      #|0..0..2..solved at 8
      #|0..0..2..solved at 8
      #|0..0..3..7..solved at 12
      #|0..0..4..9..22..42..71..181..336..584..solved at 1243
      #|0..0..solved at 4
      #|0..0..solved at 5
      #|0..0..5..12..29..57..97..227..426..730..solved at 1231
      #|0..0..solved at 4
      #|0..0..2..4..solved at 15
      #|0..0..1..2..7..solved at 18
      #|0..0..2..solved at 8
      #|0..0..2..5..solved at 10
      #|0..0..1..2..3..7..14..29..56..103..solved at 124
      #|0..0..1..solved at 4
      #|0..0..1..2..3..7..12..17..28..48..solved at 67
      #|0..0..1..2..5..solved at 11
      #|0..0..1..solved at 4
      #|0..0..0..2..4..8..17..solved at 31
      #|0..0..1..2..solved at 6
      #|0..0..1..2..7..15..45..91..252..solved at 358
      #|0..0..1..2..solved at 6
      #|0..0..1..2..7..15..46..92..257..solved at 312
      #|0..0..1..3..9..48..206..884..solved at 3701
      #|0..0..1..3..9..48..206..884..solved at 3704
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..1..2..5..9..15..30..47..76..solved at 122
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..1..2..6..12..27..solved at 44
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..2..9..17..33..51..77..solved at 86
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..2..7..13..23..47..75..120..solved at 170
      #|0..0..2..4..solved at 8
      #|0..0..1..3..6..21..52..115..solved at 177
      #|0..0..2..solved at 5
      #|0..0..1..3..6..21..52..115..solved at 177
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|0..0..2..solved at 5
      #|0..0..2..6..13..solved at 21
      #|0..0..solved at 2
      #|0..0..2..5..13..27..58..106..191..solved at 200
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..4..9..solved at 21
      #|0..0..5..11..solved at 34
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..5..12..solved at 30
      #|0..0..6..14..43..92..225..439..solved at 619
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..5..11..solved at 23
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..6..14..solved at 32
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..5..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..solved at 6
      #|0..0..solved at 2
      #|0..0..1..3..solved at 8
      #|0..0..solved at 2
      #|0..0..1..2..8..18..54..112..292..564..solved at 675
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..1..2..8..18..54..112..292..564..solved at 675
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..4..solved at 7
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..1..4..solved at 14
      #|0..0..0..0..0..solved at 7
      #|0..0..0..0..0..solved at 5
      #|Warning: inventing type variables
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|Warning: inventing type variables
      #|0..0..2..4..solved at 9
      #|0..0..4..8..solved at 16
      #|0..0..3..6..solved at 15
      #|0..0..4..8..solved at 17
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..5..10..solved at 18
      #|0..0..4..8..solved at 16
      #|0..0..5..10..solved at 17
      #|0..0..5..10..solved at 17
      #|0..0..6..12..solved at 19
      #|Library/permutations quotations (749):
      #|  (permutes : ((_) -> _, (_) -> Bool) -> Bool)((p : (_) -> _), (s : (_) -> Bool)) == ((\226\136\128 x : _, !IN(x, s) \226\134\146 p(x) == x) && (\226\136\128 y : _, existsunique((x : _) => p(x) == y)))
      #|  (inverse : ((_) -> _, _) -> _)((f : (_) -> _)) == ((y : _) => select((x : _) => f(x) == y))
      #|  \226\136\128 f : (_) -> _, (\226\136\128 y : _, \226\136\131 x : _, f(x) == y) == (\226\136\128 y : _, f(inverse(f, y)) == y)
      #|  \226\136\128 f : (_) -> _, (\226\136\128 y : _, \226\136\131 x : _, f(x) == y) == (o(f, inverse(f)) == I)
      #|  \226\136\128 f : (_) -> _, (\226\136\128 x : _, \226\136\128 x' : _, f(x) == f(x') \226\134\146 x == x') == (\226\136\128 x : _, inverse(f, f(x)) == x)
      #|  \226\136\128 f : (_) -> _, (\226\136\128 x : _, \226\136\128 x' : _, f(x) == f(x') \226\134\146 x == x') == (o(inverse(f), f) == I)
      #|  \226\136\128 f : (_) -> _, \226\136\128 g : (_) -> _, o(f, g) == I && o(g, f) == I \226\134\146 inverse(f) == g
      #|  (inverse : ((_) -> _, _) -> _)((I : (_) -> _)) == (I : (_) -> _)
      #|  (x : A)
      #|  (y : A)
      #|  \226\136\128 f : (A) -> A, \226\136\128 g : (A) -> A, (\226\136\128 x : A, f(g(x)) == x) && (\226\136\128 x : A, g(f(x)) == x) \226\134\146 inverse(f) == g
      #|  (swap : ((_, _), _) -> _)(((i : _), (j : _)), (k : _)) == (if k == i { j } else { if k == j { i } else { k } })
      #|  \226\136\128 a : _, swap((a, a)) == I
      #|  \226\136\128 a : _, \226\136\128 b : _, swap((a, b)) == swap((b, a))
      #|  \226\136\128 a : _, \226\136\128 b : _, o(swap((a, b)), swap((a, b))) == I
      #|  \226\136\128 a : _, \226\136\128 b : _, inverse(swap((a, b))) == swap((a, b))
      #|  \226\136\128 a : _, \226\136\128 b : _, \226\136\128 x : _, \226\136\128 y : _, (x == swap((a, b), y)) == (y == swap((a, b), x))
      #|  \226\136\128 a : A, \226\136\128 b : A, swap((a, b), a) == b
      #|  \226\136\128 a : A, \226\136\128 b : A, swap((a, b), b) == a
      #|  \226\136\128 a : A, \226\136\128 b : A, \226\136\128 x : A, !(x == a) && !(x == b) \226\134\146 swap((a, b), x) == x
      #|  (x : A) == (c : A)
      #|  (x : A) == (b : A)
      #|  (x : A) == (a : A)
      #|  (x : A)
      #|  !((b : A) == (a : A)) && !((c : A) == b) && !(c == a)
      #|  \226\136\128 a : A, \226\136\128 b : A, \226\136\128 c : A, !(a == b) && !(b == c) && !(a == c) \226\134\146 o(swap((a, b)), o(swap((b, c)), swap((a, b)))) == swap((a, c))
      #|  (z : A) == (y : A)
      #|  (z : A) == (x : A)
      #|  (z : A) == (a : A)
      #|  (z : A)
      #|  !((x : A) == (a : A)) && !((y : A) == a) && !(y == x)
      #|  \226\136\128 a : A, \226\136\128 x : A, \226\136\128 y : A, !(a == x) && !(a == y) && !(x == y) \226\134\146 o(swap((a, x)), o(swap((a, y)), swap((a, x)))) == swap((x, y))
      #|  \226\136\128 s : (A) -> Bool, \226\136\128 p : (A) -> A, (\226\136\128 x : A, IN(x, s) \226\134\146 IN(p(x), s)) && (\226\136\128 x : A, IN(x, s) \226\134\146 p(p(x)) == x) && HAS_SIZE({(x : A) | IN(x, s) && !(p(x) == x)}, 2) \226\134\146 (\226\136\131 a : A, \226\136\131 b : A, IN(a, s) && IN(b, s) && !(a == b) && (\226\136\128 x : A, IN(x, s) \226\134\146 p(x) == swap((a, b), x)))
      #|  \226\136\128 s : (A) -> Bool, \226\136\128 p : (A) -> A, FINITE(s) && (\226\136\128 x : A, IN(x, s) \226\134\146 IN(p(x), s)) && (\226\136\128 x : A, IN(x, s) \226\134\146 p(p(x)) == x) && CARD({(x : A) | IN(x, s) && !(p(x) == x)}) == 2 \226\134\146 (\226\136\131 a : A, \226\136\131 b : A, IN(a, s) && IN(b, s) && !(a == b) && (\226\136\128 x : A, IN(x, s) \226\134\146 p(x) == swap((a, b), x)))
      #|  \226\136\128 p : (_) -> _, \226\136\128 s : (_) -> Bool, \226\136\128 x : _, permutes(p, s) \226\134\146 IN(p(x), s) == IN(x, s)
      #|  \226\136\128 p : (_) -> _, \226\136\128 s : (_) -> Bool, permutes(p, s) \226\134\146 IMAGE(p, s) == s
      #|  \226\136\128 p : (_) -> _, \226\136\128 s : (_) -> Bool, permutes(p, s) \226\134\146 (\226\136\128 x : _, \226\136\128 y : _, (p(x) == p(y)) == (x == y))
      #|  \226\136\128 p : (_) -> _, \226\136\128 s : (_) -> Bool, permutes(p, s) \226\134\146 (\226\136\128 y : _, \226\136\131 x : _, p(x) == y)
      #|  \226\136\128 p : (_) -> _, \226\136\128 s : (_) -> Bool, permutes(p, s) \226\134\146 o(p, inverse(p)) == I && o(inverse(p), p) == I
      #|  \226\136\128 p : (_) -> _, \226\136\128 s : (_) -> Bool, permutes(p, s) \226\134\146 (\226\136\128 x : _, p(inverse(p, x)) == x) && (\226\136\128 x : _, inverse(p, p(x)) == x)
      #|  \226\136\128 p : (_) -> _, \226\136\128 s : (_) -> Bool, \226\136\128 t : (_) -> Bool, permutes(p, s) && SUBSET(s, t) \226\134\146 permutes(p, t)
      #|  \226\136\128 p : (_) -> _, permutes(p, {}) == (p == I)
      #|  \226\136\128 p : (_) -> _, \226\136\128 a : _, permutes(p, {a}) == (p == I)
      #|  \226\136\128 p : (A) -> A, permutes(p, UNIV) == (\226\136\128 y : A, existsunique((x : A) => p(x) == y))
      #|  \226\136\128 p : (_) -> _, \226\136\128 s : (_) -> Bool, permutes(p, s) \226\134\146 (\226\136\128 x : _, \226\136\128 y : _, (inverse(p, y) == x) == (p(x) == y))
      #|  \226\136\128 a : _, \226\136\128 b : _, \226\136\128 s : (_) -> Bool, IN(a, s) && IN(b, s) \226\134\146 permutes(swap((a, b)), s)
      #|  \226\136\128 p : (_) -> _, \226\136\128 s : (_) -> Bool, \226\136\128 t : (_) -> Bool, permutes(p, s) && (\226\136\128 x : _, IN(x, DIFF(s, t)) \226\134\146 p(x) == x) \226\134\146 permutes(p, t)
      #|  \226\136\128 p : (_) -> _, \226\136\128 q : (_) -> _, (\226\136\128 x : _, IN(x, (s : (_) -> Bool)) \226\134\146 IN(p(x), s)) && (\226\136\128 x : _, !IN(x, s) \226\134\146 p(x) == x) && (\226\136\128 x : _, IN(x, s) \226\134\146 IN(q(x), s)) && (\226\136\128 x : _, !IN(x, s) \226\134\146 q(x) == x) && (\226\136\128 x : _, p(q(x)) == x) && (\226\136\128 x : _, q(p(x)) == x) \226\134\146 permutes(p, s)
      #|  (x : A)
      #|  (q : (A) -> A)((x : A))
      #|  IN((x : A), (s : (A) -> Bool))
      #|  (x : A)
      #|  inverse((p : (A) -> A))
      #|  \226\136\128 s : (A) -> Bool, \226\136\128 p : (A) -> A, permutes(p, s) == (\226\136\131 q : (A) -> A, (\226\136\128 x : A, !IN(x, s) \226\134\146 p(x) == x) && (\226\136\128 x : A, IN(x, s) \226\134\146 IN(p(x), s)) && (\226\136\128 x : A, IN(x, s) \226\134\146 p(q(x)) == x && q(p(x)) == x))
      #|  IMAGE((p : (A) -> A), (s : (A) -> Bool))
      #|  \226\136\128 s : (_) -> Bool, (\226\136\128 y : _, !IN(y, s) \226\134\146 (P : (_) -> Bool)(y)) && (\226\136\128 y : _, IN(y, s) \226\134\146 P(y)) \226\134\146 (\226\136\128 y : _, P(y))
      #|  \226\136\128 p : (A) -> A, \226\136\128 s : (A) -> Bool, permutes(p, s) == ((\226\136\128 x : A, IN(x, s) \226\134\146 IN(p(x), s)) && (\226\136\128 x : A, !IN(x, s) \226\134\146 p(x) == x) && (\226\136\128 y : A, IN(y, s) \226\134\146 existsunique((x : A) => IN(x, s) && p(x) == y)))
      #|  \226\136\128 Q : (A) -> Bool, \226\136\128 p : (A) -> A, \226\136\128 s : (A) -> Bool, permutes(p, s) && (\226\136\128 x : A, IN(x, s) \226\134\146 Q(p(x)) == Q(x)) \226\134\146 permutes((i : A) => if Q(i) { p(i) } else { i }, {(x : A) | IN(x, s) && Q(x)})
      #|  \226\136\128 Q : (A) -> Bool, \226\136\128 p : (A) -> A, \226\136\128 s : (A) -> Bool, permutes(p, s) && (\226\136\128 x : A, IN(x, s) \226\134\146 Q(p(x)) == Q(x)) \226\134\146 permutes((i : A) => if Q(i) { p(i) } else { i }, s)
      #|  \226\136\128 p : (A) -> A, \226\136\128 q : (B) -> B, \226\136\128 s : (A) -> Bool, \226\136\128 t : (B) -> Bool, permutes(p, s) && permutes(q, t) \226\134\146 permutes(fn { (i, j) => if IN(i, s) && IN(j, t) { (p(i), q(j)) } else { (i, j) } }, CROSS(s, t))
      #|  \226\136\128 f : (A) -> B, \226\136\128 f' : (B) -> A, \226\136\128 p : (B) -> B, \226\136\128 s : (A) -> Bool, \226\136\128 t : (B) -> Bool, (\226\136\128 x : A, f'(f(x)) == x) && (\226\136\128 y : B, f(f'(y)) == y) && (\226\136\128 x : A, IN(x, s) \226\134\146 IN(f(x), t)) && (\226\136\128 y : B, IN(y, t) \226\134\146 IN(f'(y), s)) \226\134\146 permutes(o(f', o(p, f)), s) == permutes(p, t)
      #|  \226\136\128 f : (A) -> B, \226\136\128 p : (A) -> A, \226\136\128 q : (B) -> B, \226\136\128 s : (A) -> Bool, permutes(p, s) && (\226\136\128 x : A, \226\136\128 y : A, IN(x, s) && IN(y, s) && f(x) == f(y) \226\134\146 x == y) && (\226\136\128 x : A, IN(x, s) \226\134\146 q(f(x)) == f(p(x))) && (\226\136\128 y : B, !IN(y, IMAGE(f, s)) \226\134\146 q(y) == y) \226\134\146 permutes(q, IMAGE(f, s))
      #|  (p : (A) -> A)
      #|  !(inverse((p : (A) -> A), (x : A)) == (a : A)) && !(inverse(p, x) == (b : A))
      #|  (x : A) == (p : (A) -> A)((b : A))
      #|  (x : A) == (p : (A) -> A)((a : A))
      #|  (x : A)
      #|  o(inverse((p : (A) -> A)), p) == I
      #|  \226\136\128 y : A, inverse((p : (A) -> A), p(y)) == y
      #|  o((p : (A) -> A), inverse(p)) == I
      #|  \226\136\128 y : A, (p : (A) -> A)(inverse(p, y)) == y
      #|  \226\136\128 p : (A) -> A, \226\136\128 s : (A) -> Bool, \226\136\128 a : A, \226\136\128 b : A, permutes(p, s) \226\134\146 o(p, o(swap((a, b)), inverse(p))) == swap((p(a), p(b)))
      #|  \226\136\128 s : (A) -> Bool, permutes((x : A) => x, s)
      #|  \226\136\128 s : (_) -> Bool, permutes(I, s)
      #|  \226\136\128 p : (_) -> _, \226\136\128 q : (_) -> _, \226\136\128 s : (_) -> Bool, permutes(p, s) && permutes(q, s) \226\134\146 permutes(o(q, p), s)
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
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
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  op_bslash_slash
      #|  op_bslash_slash
      #|  op_tilde
      #|  false
      #|  \226\136\128 p : (_) -> _, \226\136\128 s : (_) -> Bool, permutes(p, s) \226\134\146 permutes(inverse(p), s)
      #|  \226\136\128 p : (_) -> _, permutes(p, (s : (_) -> Bool)) \226\134\146 inverse(inverse(p)) == p
      #|  INSERT((a : A), (s : (A) -> Bool))
      #|  \226\136\128 p : (A) -> A, \226\136\128 a : A, \226\136\128 s : (A) -> Bool, permutes(p, INSERT(a, s)) \226\134\146 permutes(o(swap((a, p(a))), p), s)
      #|  (q : (A) -> A)
      #|  (b : A)
      #|  o(swap(((a : A), (p : (A) -> A)(a))), p)
      #|  (p : (A) -> A)((a : A))
      #|  (p : (A) -> A)
      #|  {(p : (A) -> A) | permutes(p, INSERT((a : A), (s : (A) -> Bool)))} == IMAGE(fn { (b, p) => o(swap((a, b)), p) }, {((b : A), (p : (A) -> A)) | IN(b, INSERT(a, s)) && IN(p, {(p : (A) -> A) | permutes(p, s)})})
      #|  (q : (A) -> A) => o(swap(((a : A), (b : A))), q)
      #|  (q : (A) -> A)((a : A)) == a && (r : (A) -> A)(a) == a
      #|  (a : A)
      #|  (c : A) == (b : A)
      #|  (r : (A) -> A)
      #|  (c : A)
      #|  (q : (A) -> A)
      #|  (b : A)
      #|  (k : Num)
      #|  (s : (A) -> Bool)
      #|  (a : A)
      #|  {(x : _) | x == (a : _)} == {a}
      #|  \226\136\128 s : (A) -> Bool, \226\136\128 n : Num, HAS_SIZE(s, n) \226\134\146 HAS_SIZE({(p : (A) -> A) | permutes(p, s)}, FACT(n))
      #|  \226\136\128 s : (_) -> Bool, FINITE(s) \226\134\146 FINITE({(p : (_) -> _) | permutes(p, s)})
      #|  \226\136\128 s : (_) -> Bool, FINITE(s) \226\134\146 CARD({(p : (_) -> _) | permutes(p, s)}) == FACT(CARD(s))
      #|  IN((y : A), (s : (A) -> Bool))
      #|  (y : A)
      #|  (p : (A) -> A)
      #|  ((p : Bool) \226\134\146 (q : Bool) == (r : Bool)) \226\134\146 (p && q) == (p && r)
      #|  \226\136\128 s : (A) -> Bool, \226\136\128 p : (A) -> A, FINITE(s) \226\134\146 permutes(p, s) == ((\226\136\128 x : A, !IN(x, s) \226\134\146 p(x) == x) && (\226\136\128 x : A, IN(x, s) \226\134\146 IN(p(x), s)) && (\226\136\128 x : A, \226\136\128 y : A, IN(x, s) && IN(y, s) && p(x) == p(y) \226\134\146 x == y))
      #|  IN((y : A), (s : (A) -> Bool))
      #|  (y : A)
      #|  (p : (A) -> A)
      #|  ((p : Bool) \226\134\146 (q : Bool) == (r : Bool)) \226\134\146 (p && q) == (p && r)
      #|  \226\136\128 s : (A) -> Bool, \226\136\128 p : (A) -> A, FINITE(s) \226\134\146 permutes(p, s) == ((\226\136\128 x : A, !IN(x, s) \226\134\146 p(x) == x) && (\226\136\128 x : A, IN(x, s) \226\134\146 IN(p(x), s)) && (\226\136\128 y : A, IN(y, s) \226\134\146 (\226\136\131 x : A, IN(x, s) && p(x) == y)))
      #|  (y : A)
      #|  (x : A)
      #|  IN((f : (A) -> A)((x : A)), (t : (A) -> Bool))
      #|  (x : A)
      #|  (x : A)
      #|  (t : (A) -> Bool)
      #|  \226\136\128 s : (A) -> Bool, \226\136\128 t : (A) -> Bool, \226\136\128 f : (A) -> A, FINITE(t) && SUBSET(t, s) && permutes(f, s) && IMAGE(f, t) == t \226\134\146 permutes((x : A) => if IN(x, t) { f(x) } else { x }, t)
      #|  \226\136\128 t : (A) -> Bool, ((x : A) => if IN(x, t) { I(x) } else { x }) == I
      #|  IN((g : (A) -> A)((x : A)), (t : (A) -> Bool))
      #|  IN((x : A), (t : (A) -> Bool))
      #|  (x : A)
      #|  \226\136\128 s : (A) -> Bool, \226\136\128 t : (A) -> Bool, \226\136\128 f : (A) -> A, \226\136\128 g : (A) -> A, SUBSET(t, s) && permutes(f, s) && permutes(g, s) && IMAGE(f, t) == t && IMAGE(g, t) == t \226\134\146 ((x : A) => if IN(x, t) { o(f, g, x) } else { x }) == o((x : A) => if IN(x, t) { f(x) } else { x }, (x : A) => if IN(x, t) { g(x) } else { x })
      #|  (g : (A) -> A)(inverse((f : (A) -> A), (y : A))) == f(inverse(f, y))
      #|  IN(inverse((f : (A) -> A), (y : A)), (t : (A) -> Bool))
      #|  IN((y : A), (t : (A) -> Bool))
      #|  (y : A)
      #|  permutes((f : (A) -> A), (s : (A) -> Bool))
      #|  \226\136\128 y : A, (f : (A) -> A)(inverse(f, y)) == y
      #|  permutes((f : (A) -> A), (s : (A) -> Bool))
      #|  inverse((f : (A) -> A), (z : A)) == (w : A)
      #|  (w : A)
      #|  IN((z : A), IMAGE((f : (A) -> A), (t : (A) -> Bool)))
      #|  \226\136\128 z : A, IN(z, (t : (A) -> Bool)) \226\134\146 IN(inverse((f : (A) -> A), z), t)
      #|  permutes((g : (A) -> A), (t : (A) -> Bool))
      #|  (g : (A) -> A) == ((x : A) => if IN(x, (t : (A) -> Bool)) { (f : (A) -> A)(x) } else { x })
      #|  \226\136\128 s : (A) -> Bool, \226\136\128 t : (A) -> Bool, \226\136\128 f : (A) -> A, FINITE(t) && SUBSET(t, s) && permutes(f, s) && IMAGE(f, t) == t \226\134\146 ((x : A) => if IN(x, t) { inverse(f, x) } else { x }) == inverse((x : A) => if IN(x, t) { f(x) } else { x })
      #|  IN((x : A), (s : (A) -> Bool))
      #|  (x : A)
      #|  \226\136\128 s : (A) -> Bool, \226\136\128 a : A, \226\136\128 b : A, IN(a, s) && IN(b, s) \226\134\146 ((x : A) => if IN(x, s) { swap((a, b), x) } else { x }) == swap((a, b))
      #|  \226\136\128 op : (_, _) -> _, monoidal(op) \226\134\146 (\226\136\128 f : (_) -> _, \226\136\128 p : (_) -> _, \226\136\128 s : (_) -> Bool, permutes(p, s) \226\134\146 iterate(op, s, f) == iterate(op, s, o(f, p)))
      #|  \226\136\128 f : (_) -> Num, \226\136\128 p : (_) -> _, \226\136\128 s : (_) -> Bool, permutes(p, s) \226\134\146 nsum(s, f) == nsum(s, o(f, p))
      #|  \226\136\128 f : (Num) -> Num, \226\136\128 p : (Num) -> Num, \226\136\128 m : Num, \226\136\128 n : Num, permutes(p, op_dot_dot(m, n)) \226\134\146 nsum(op_dot_dot(m, n), f) == nsum(op_dot_dot(m, n), o(f, p))
      #|  \226\136\128 f : (_) -> Real, \226\136\128 p : (_) -> _, \226\136\128 s : (_) -> Bool, permutes(p, s) \226\134\146 sum(s, f) == sum(s, o(f, p))
      #|  \226\136\128 f : (Num) -> Real, \226\136\128 p : (Num) -> Num, \226\136\128 m : Num, \226\136\128 n : Num, permutes(p, op_dot_dot(m, n)) \226\134\146 sum(op_dot_dot(m, n), f) == sum(op_dot_dot(m, n), o(f, p))
      #|  (x : A) == (c : A)
      #|  (x : A) == (b : A)
      #|  (x : A) == (a : A)
      #|  (x : A)
      #|  \226\136\128 a : A, \226\136\128 b : A, \226\136\128 c : A, !(a == c) && !(b == c) \226\134\146 o(swap((a, b)), swap((a, c))) == o(swap((b, c)), swap((a, b)))
      #|  \226\136\128 a : A, \226\136\128 b : A, \226\136\128 c : A, !(a == b) && !(a == c) \226\134\146 o(swap((a, c)), swap((b, c))) == o(swap((b, c)), swap((a, b)))
      #|  (x : A) == (c : A)
      #|  (x : A) == (b : A)
      #|  (x : A) == (a : A)
      #|  (x : A)
      #|  \226\136\128 a : A, \226\136\128 b : A, \226\136\128 c : A, \226\136\128 d : A, !(a == c) && !(a == d) && !(b == c) && !(b == d) \226\134\146 o(swap((a, b)), swap((c, d))) == o(swap((c, d)), swap((a, b)))
      #|  (three_cycle : (A, A, A, A) -> A)((a : A), (b : A), (c : A)) == ((x : A) => if x == a { b } else { if x == b { c } else { if x == c { a } else { x } } })
      #|  \226\136\128 s : (A) -> Bool, \226\136\128 a : A, \226\136\128 b : A, \226\136\128 c : A, IN(a, s) && IN(b, s) && IN(c, s) && !(a == b) && !(b == c) && !(a == c) \226\134\146 permutes(three_cycle(a, b, c), s)
      #|  \226\136\128 a : A, \226\136\128 b : A, \226\136\128 c : A, !(a == b) && !(b == c) && !(a == c) \226\134\146 o(three_cycle(a, b, c), three_cycle(a, c, b)) == I && o(three_cycle(a, c, b), three_cycle(a, b, c)) == I
      #|  (c : A)
      #|  (b : A)
      #|  (a : A)
      #|  \226\136\128 a : A, \226\136\128 b : A, \226\136\128 c : A, !(a == b) && !(b == c) && !(a == c) \226\134\146 inverse(three_cycle(a, b, c)) == three_cycle(a, c, b)
      #|  (x : A) == (e : A)
      #|  (x : A) == (d : A)
      #|  (x : A) == (c : A)
      #|  (x : A) == (b : A)
      #|  (x : A) == (a : A)
      #|  (x : A)
      #|  \226\136\128 a : A, \226\136\128 b : A, \226\136\128 c : A, \226\136\128 d : A, \226\136\128 e : A, !(a == b) && !(a == c) && !(a == d) && !(a == e) && !(b == c) && !(b == d) && !(b == e) && !(c == d) && !(c == e) && !(d == e) \226\134\146 three_cycle(a, b, c) == o(three_cycle(d, c, a), o(three_cycle(c, b, e), o(three_cycle(d, a, c), three_cycle(c, e, b))))
      #|  inverse(three_cycle((c : A), (e : A), (b : A))) == three_cycle(c, b, e)
      #|  inverse(three_cycle((d : A), (a : A), (c : A))) == three_cycle(d, c, a)
      #|  \226\136\128 a : A, \226\136\128 b : A, \226\136\128 c : A, \226\136\128 d : A, \226\136\128 e : A, !(a == b) && !(a == c) && !(a == d) && !(a == e) && !(b == c) && !(b == d) && !(b == e) && !(c == d) && !(c == e) && !(d == e) \226\134\146 three_cycle(a, b, c) == o(inverse(three_cycle(d, a, c)), o(inverse(three_cycle(c, e, b)), o(three_cycle(d, a, c), three_cycle(c, e, b))))
      #|  \226\136\128 a : A, \226\136\128 b : A, \226\136\128 c : A, !(a == b) && !(b == c) && !(a == c) \226\134\146 !(three_cycle(a, b, c) == I)
      #|  (swapseq : (Num, (_) -> _) -> Bool)(0, I) && (\226\136\128 a : _, \226\136\128 b : _, \226\136\128 p : (_) -> _, \226\136\128 n : Num, swapseq(n, p) && !(a == b) \226\134\146 swapseq(SUC(n), o(swap((a, b)), p)))
      #|  (permutation : ((_) -> _) -> Bool)((p : (_) -> _)) == (\226\136\131 n : Num, swapseq(n, p))
      #|  (permutation : ((_) -> _) -> Bool)((I : (_) -> _))
      #|  1
      #|  \226\136\128 a : _, \226\136\128 b : _, swapseq(if a == b { 0 } else { 1 }, swap((a, b)))
      #|  \226\136\128 a : _, \226\136\128 b : _, permutation(swap((a, b)))
      #|  \226\136\128 n : Num, \226\136\128 p : (_) -> _, \226\136\128 m : Num, \226\136\128 q : (_) -> _, swapseq(n, p) && swapseq(m, q) \226\134\146 swapseq(n + m, o(p, q))
      #|  \226\136\128 p : (_) -> _, \226\136\128 q : (_) -> _, permutation(p) && permutation(q) \226\134\146 permutation(o(p, q))
      #|  \226\136\128 n : Num, \226\136\128 p : (A) -> A, \226\136\128 a : A, \226\136\128 b : A, swapseq(n, p) && !(a == b) \226\134\146 swapseq(SUC(n), o(p, swap((a, b))))
      #|  o((q : (A) -> A), swap(((a : A), (b : A))))
      #|  (b : A)
      #|  (a : A)
      #|  (q : (A) -> A)
      #|  (n : Num)
      #|  \226\136\128 n : Num, \226\136\128 p : (A) -> A, swapseq(n, p) \226\134\146 (\226\136\131 q : (A) -> A, swapseq(n, q) && o(p, q) == I && o(q, p) == I)
      #|  \226\136\128 n : Num, \226\136\128 p : (_) -> _, swapseq(n, p) \226\134\146 swapseq(n, inverse(p))
      #|  \226\136\128 p : (_) -> _, permutation(p) \226\134\146 permutation(inverse(p))
      #|  (b : A) == (d : A)
      #|  (b : A) == (c : A)
      #|  (a : A) == (d : A)
      #|  (a : A) == (c : A)
      #|  (\226\136\128 a : A, \226\136\128 b : A, \226\136\128 c : A, \226\136\128 d : A, (P : (A, A, A, A) -> Bool)(a, b, c, d) \226\134\146 P(a, b, d, c)) && (\226\136\128 a : A, \226\136\128 b : A, \226\136\128 c : A, \226\136\128 d : A, !(a == b) && !(c == d) && (a == c && b == d || a == c && !(b == d) || !(a == c) && b == d || !(a == c) && !(a == d) && !(b == c) && !(b == d)) \226\134\146 P(a, b, c, d)) \226\134\146 (\226\136\128 a : A, \226\136\128 b : A, \226\136\128 c : A, \226\136\128 d : A, !(a == b) && !(c == d) \226\134\146 P(a, b, c, d))
      #|  (b : A)
      #|  (d : A)
      #|  (c : A)
      #|  (c : A)
      #|  (d : A)
      #|  (c : A)
      #|  (b : A)
      #|  (d : A)
      #|  (b : A)
      #|  \226\136\128 a : A, \226\136\128 b : A, \226\136\128 c : A, \226\136\128 d : A, !(a == b) && !(c == d) \226\134\146 o(swap((a, b)), swap((c, d))) == I || (\226\136\131 x : A, \226\136\131 y : A, \226\136\131 z : A, !(x == a) && !(y == a) && !(z == a) && !(x == y) && o(swap((a, b)), swap((c, d))) == o(swap((x, y)), swap((a, z))))
      #|  (n : Num)
      #|  (n : Num)
      #|  (r : (A) -> A) == o(swap(((a : A), (z : A))), (q : (A) -> A))
      #|  (z : A)
      #|  (a : A)
      #|  (q : (A) -> A)
      #|  (z : A)
      #|  (y : A)
      #|  (x : A)
      #|  (d : A)
      #|  (c : A)
      #|  (b : A)
      #|  (a : A)
      #|  (m : Num)
      #|  (q : (A) -> A)
      #|  (d : A)
      #|  (c : A)
      #|  \226\136\128 n : Num, \226\136\128 p : (A) -> A, \226\136\128 a : A, \226\136\128 b : A, swapseq(n, p) && !(a == b) && o(swap((a, b)), p, a) == a \226\134\146 !(n == 0) && swapseq(n - 1, o(swap((a, b)), p))
      #|  (m : Num)
      #|  (m : Num)
      #|  !((m : Num) == 0)
      #|  (m : Num) - 1 < SUC(m)
      #|  SUC((m : Num)) == (n : Num)
      #|  (m : Num) - 1
      #|  (b : A)
      #|  (a : A)
      #|  (p : (A) -> A)
      #|  (m : Num)
      #|  (m : Num)
      #|  (p : (A) -> A)
      #|  (b : A)
      #|  (a : A)
      #|  (n : Num)
      #|  \226\136\128 n : Num, (swapseq : (Num, (A) -> A) -> Bool)(n, (I : (A) -> A)) \226\134\146 EVEN(n)
      #|  (evenperm : ((_) -> _) -> Bool)((p : (_) -> _)) == EVEN(select((n : Num) => swapseq(n, p)))
      #|  (swapseq : (Num, (A) -> A) -> Bool)((n : Num) + (m : Num))
      #|  \226\136\128 m : Num, \226\136\128 n : Num, \226\136\128 p : (A) -> A, swapseq(m, p) && swapseq(n, p) \226\134\146 EVEN(m) == EVEN(n)
      #|  \226\136\128 n : Num, \226\136\128 p : (_) -> _, \226\136\128 b : Bool, swapseq(n, p) && EVEN(n) == b \226\134\146 evenperm(p) == b
      #|  (evenperm : ((_) -> _) -> Bool)((I : (_) -> _)) == true
      #|  evenperm((x : A) => x)
      #|  EVEN(1)
      #|  EVEN(0)
      #|  \226\136\128 a : A, \226\136\128 b : A, evenperm(swap((a, b))) == (a == b)
      #|  \226\136\128 p : (_) -> _, \226\136\128 q : (_) -> _, permutation(p) && permutation(q) \226\134\146 evenperm(o(p, q)) == (evenperm(p) == evenperm(q))
      #|  \226\136\128 p : (_) -> _, permutation(p) \226\134\146 evenperm(inverse(p)) == evenperm(p)
      #|  \226\136\128 p : (_) -> _, permutation(p) \226\134\146 (\226\136\128 y : _, existsunique((x : _) => p(x) == y))
      #|  INSERT((a : A), INSERT((b : A), {(x : A) | !((p : (A) -> A)(x) == x)}))
      #|  (p : (A) -> A)
      #|  (b : A)
      #|  (a : A)
      #|  {(x : _) | false} == {}
      #|  \226\136\128 p : (A) -> A, permutation(p) \226\134\146 FINITE({(x : A) | !(p(x) == x)})
      #|  (p : (A) -> A)((a : A)) == a
      #|  (if (p : Bool) { (x : Bool) } else { (y : Bool) }) == (p && x || !p && y)
      #|  ((if (p : Bool) { (x : _) } else { (y : _) }) == (a : _)) == (if p { x == a } else { y == a })
      #|  (p : (A) -> A)((a : A)) == a
      #|  \226\136\128 y : A, existsunique((x : A) => (p : (A) -> A)(x) == y)
      #|  permutation(o(o(swap(((a : A), (p : (A) -> A)(a))), swap((a, p(a)))), p))
      #|  (s : (A) -> Bool)
      #|  (a : A)
      #|  (p : (A) -> A) == I
      #|  \226\136\128 s : (A) -> Bool, \226\136\128 p : (A) -> A, FINITE(s) && (\226\136\128 y : A, existsunique((x : A) => p(x) == y)) && (\226\136\128 x : A, !IN(x, s) \226\134\146 p(x) == x) \226\134\146 permutation(p)
      #|  {(x : A) | !((p : (A) -> A)(x) == x)}
      #|  \226\136\128 p : (A) -> A, permutation(p) == ((\226\136\128 y : A, existsunique((x : A) => p(x) == y)) && FINITE({(x : A) | !(p(x) == x)}))
      #|  \226\136\128 p : (_) -> _, permutation(p) \226\134\146 o(inverse(p), p) == I && o(p, inverse(p)) == I
      #|  \226\136\128 p : (_) -> _, \226\136\128 q : (_) -> _, permutation(p) && permutation(q) \226\134\146 inverse(o(p, q)) == o(inverse(q), inverse(p))
      #|  inverse((q : (A) -> A))
      #|  inverse((p : (A) -> A))
      #|  (\226\136\128 p : (A) -> A, \226\136\128 q : (A) -> A, permutation(p) \226\134\146 permutation(o(p, q)) == permutation(q)) && (\226\136\128 p : (A) -> A, \226\136\128 q : (A) -> A, permutation(q) \226\134\146 permutation(o(p, q)) == permutation(p))
      #|  (\226\136\128 p : (A) -> A, \226\136\128 a : A, \226\136\128 b : A, permutation(o(swap((a, b)), p)) == permutation(p)) && (\226\136\128 p : (A) -> A, \226\136\128 a : A, \226\136\128 b : A, permutation(o(p, swap((a, b)))) == permutation(p))
      #|  (s : (A) -> Bool)
      #|  {(x : A) | !((p : (A) -> A)(x) == x)}
      #|  \226\136\128 p : (A) -> A, permutation(p) == (\226\136\131 s : (A) -> Bool, FINITE(s) && permutes(p, s))
      #|  \226\136\128 Q : (A) -> Bool, \226\136\128 p : (A) -> A, permutation(p) && (\226\136\128 x : A, Q(p(x)) == Q(x)) \226\134\146 permutation((i : A) => if Q(i) { p(i) } else { i })
      #|  (p : (A) -> A) == o(swap(((x : A), p(x))), o(swap((x, p(x))), p))
      #|  ((a : Bool) && (b : Bool) && (c : Bool) \226\134\146 (d : Bool)) == (b \226\134\146 a \226\134\146 c \226\134\146 d)
      #|  \226\136\128 P : ((A) -> A) -> Bool, \226\136\128 s : (A) -> Bool, FINITE(s) && P(I) && (\226\136\128 a : A, \226\136\128 b : A, \226\136\128 p : (A) -> A, IN(a, s) && IN(b, s) && P(p) && permutation(p) \226\134\146 P(o(swap((a, b)), p))) \226\134\146 (\226\136\128 p : (A) -> A, permutes(p, s) \226\134\146 P(p))
      #|  (a : A) == (b : A)
      #|  (b : A)
      #|  (a : A)
      #|  ((p : Bool) \226\134\146 (q : Bool)) == (p \226\134\146 p && q)
      #|  \226\136\128 P : ((A) -> A) -> Bool, \226\136\128 s : (A) -> Bool, FINITE(s) && P(I) && (\226\136\128 a : A, \226\136\128 b : A, \226\136\128 p : (A) -> A, IN(a, s) && IN(b, s) && !(a == b) && P(p) && permutes(p, s) \226\134\146 P(o(swap((a, b)), p))) \226\134\146 (\226\136\128 p : (A) -> A, permutes(p, s) \226\134\146 P(p))
      #|  (sign : ((_) -> _) -> Real)((p : (_) -> _)) == (if evenperm(p) { real_of_num(1) } else { -real_of_num(1) })
      #|  \226\136\128 p : (_) -> _, !(sign(p) == real_of_num(0))
      #|  (sign : ((_) -> _) -> Real)((I : (_) -> _)) == real_of_num(1)
      #|  sign((x : A) => x) == real_of_num(1)
      #|  \226\136\128 p : (_) -> _, permutation(p) \226\134\146 sign(inverse(p)) == sign(p)
      #|  \226\136\128 p : (_) -> _, \226\136\128 q : (_) -> _, permutation(p) && permutation(q) \226\134\146 sign(o(p, q)) == sign(p) * sign(q)
      #|  \226\136\128 a : _, \226\136\128 b : _, sign(swap((a, b))) == (if a == b { real_of_num(1) } else { -real_of_num(1) })
      #|  \226\136\128 p : (_) -> _, sign(p) * sign(p) == real_of_num(1)
      #|  \226\136\128 p : (_) -> _, abs(sign(p)) == real_of_num(1)
      #|  \226\136\128 p : (A) -> A, real_sgn(sign(p)) == sign(p)
      #|  (x : A)
      #|  \226\136\131 x : A, (y : B) == (f : (A) -> B)(x) && IN(x, (s : (A) -> Bool))
      #|  (y : B)
      #|  (p : (A) -> A)
      #|  IMAGE((f : (A) -> B), (s : (A) -> Bool))
      #|  evenperm(swap(((a : A), (b : A)))) == evenperm(swap(((f : (A) -> B)(a), f(b))))
      #|  (p : (A) -> A)
      #|  (b : A)
      #|  (a : A)
      #|  ((x : B) => if IN(x, IMAGE((f : (A) -> B), (s : (A) -> Bool))) { f((g : (B) -> A)(x)) } else { x }) == I
      #|  \226\136\128 p : (A) -> A, \226\136\128 q : (B) -> B, ((\226\136\128 x : A, IN(x, (s : (A) -> Bool)) \226\134\146 q((f : (A) -> B)(x)) == f(p(x))) && (\226\136\128 y : B, !IN(y, IMAGE(f, s)) \226\134\146 q(y) == y)) == (q == ((x : B) => if IN(x, IMAGE(f, s)) { f(p((g : (B) -> A)(x))) } else { x }))
      #|  (g : (B) -> A)
      #|  \226\136\128 f : (A) -> B, \226\136\128 s : (A) -> Bool, \226\136\128 p : (A) -> A, \226\136\128 q : (B) -> B, FINITE(s) && (\226\136\128 x : A, \226\136\128 y : A, IN(x, s) && IN(y, s) && f(x) == f(y) \226\134\146 x == y) && permutes(p, s) && (\226\136\128 x : A, IN(x, s) \226\134\146 q(f(x)) == f(p(x))) && (\226\136\128 y : B, !IN(y, IMAGE(f, s)) \226\134\146 q(y) == y) \226\134\146 evenperm(q) == evenperm(p)
      #|  \226\136\128 f : (A) -> B, \226\136\128 s : (A) -> Bool, \226\136\128 p : (A) -> A, \226\136\128 q : (B) -> B, FINITE(s) && (\226\136\128 x : A, \226\136\128 y : A, IN(x, s) && IN(y, s) && f(x) == f(y) \226\134\146 x == y) && permutes(p, s) && (\226\136\128 x : A, IN(x, s) \226\134\146 q(f(x)) == f(p(x))) && (\226\136\128 y : B, !IN(y, IMAGE(f, s)) \226\134\146 q(y) == y) \226\134\146 sign(q) == sign(p)
      #|  (s : (A) -> Bool)
      #|  (x : A) => (x, (b : B))
      #|  CROSS((s : (A) -> Bool), (t : (B) -> Bool))
      #|  CROSS((s : (A) -> Bool), {(b : B)})
      #|  IN((j : B), (t : (B) -> Bool))
      #|  (j : B) == (b : B)
      #|  IN((i : A), (s : (A) -> Bool))
      #|  (j : B)
      #|  (i : A)
      #|  fn { (i, j) => if IN(i, (s : (A) -> Bool)) && IN(j, INSERT((b : B), (t : (B) -> Bool))) { ((p : (A) -> A)(i), j) } else { (i, j) } } == o(fn { (i, j) => if IN(i, s) && IN(j, {b}) { (p(i), j) } else { (i, j) } }, fn { (i, j) => if IN(i, s) && IN(j, t) { (p(i), j) } else { (i, j) } })
      #|  (t : (B) -> Bool)
      #|  (b : B)
      #|  \226\136\128 p : (A) -> A, \226\136\128 s : (A) -> Bool, \226\136\128 t : (B) -> Bool, permutes(p, s) && FINITE(s) && FINITE(t) \226\134\146 sign(fn { (i, j) => if IN(i, s) && IN(j, t) { (p(i), j) } else { (i, j) } }) == pow(sign(p), CARD(t))
      #|  CROSS((t : (B) -> Bool), (s : (A) -> Bool))
      #|  GABS((f : ((B, A)) -> (A, B)) => \226\136\128 i : B, \226\136\128 j : A, GEQ(f((i, j)), (j, i)))
      #|  (s : (A) -> Bool)
      #|  (t : (B) -> Bool)
      #|  (p : (B) -> B)
      #|  \226\136\128 p : (B) -> B, \226\136\128 s : (A) -> Bool, \226\136\128 t : (B) -> Bool, FINITE(s) && permutes(p, t) && FINITE(t) \226\134\146 sign(fn { (i, j) => if IN(i, s) && IN(j, t) { (i, p(j)) } else { (i, j) } }) == pow(sign(p), CARD(s))
      #|  CROSS((s : (A) -> Bool), (t : (B) -> Bool))
      #|  fn { (i, j) => if IN(i, (s : (A) -> Bool)) && IN(j, (t : (B) -> Bool)) { ((p : (A) -> A)(i), (q : (B) -> B)(j)) } else { (i, j) } } == o(fn { (i, j) => if IN(i, s) && IN(j, t) { (p(i), j) } else { (i, j) } }, fn { (i, j) => if IN(i, s) && IN(j, t) { (i, q(j)) } else { (i, j) } })
      #|  \226\136\128 p : (A) -> A, \226\136\128 q : (B) -> B, \226\136\128 s : (A) -> Bool, \226\136\128 t : (B) -> Bool, FINITE(s) && FINITE(t) && permutes(p, s) && permutes(q, t) \226\134\146 sign(fn { (i, j) => if IN(i, s) && IN(j, t) { (p(i), q(j)) } else { (i, j) } }) == pow(sign(p), CARD(t)) * pow(sign(q), CARD(s))
      #|  IN((n : Num), (s : (Num) -> Bool))
      #|  (n : Num)
      #|  \226\136\128 p : (Num) -> Num, \226\136\128 s : (Num) -> Bool, permutes(p, s) && (\226\136\128 i : Num, IN(i, s) \226\134\146 p(i) <= i) \226\134\146 p == I
      #|  (s : (Num) -> Bool)
      #|  inverse((p : (Num) -> Num))
      #|  \226\136\128 p : (Num) -> Num, \226\136\128 s : (Num) -> Bool, permutes(p, s) && (\226\136\128 i : Num, IN(i, s) \226\134\146 i <= p(i)) \226\134\146 p == I
      #|  \226\136\128 s : (A) -> Bool, {inverse((p : (A) -> A)) | permutes(p, s)} == {(p : (A) -> A) | permutes(p, s)}
      #|  o(inverse((q : (A) -> A)), (p : (A) -> A))
      #|  (p : (A) -> A)
      #|  \226\136\128 s : (A) -> Bool, \226\136\128 q : (A) -> A, permutes(q, s) \226\134\146 {o(q, (p : (A) -> A)) | permutes(p, s)} == {(p : (A) -> A) | permutes(p, s)}
      #|  o((p : (A) -> A), inverse((q : (A) -> A)))
      #|  (p : (A) -> A)
      #|  \226\136\128 s : (A) -> Bool, \226\136\128 q : (A) -> A, permutes(q, s) \226\134\146 {o((p : (A) -> A), q) | permutes(p, s)} == {(p : (A) -> A) | permutes(p, s)}
      #|  \226\136\128 p : (Num) -> Num, \226\136\128 n : Num, \226\136\128 i : Num, permutes(p, op_dot_dot(1, n)) && IN(i, op_dot_dot(1, n)) \226\134\146 1 <= p(i) && p(i) <= n
      #|  {(f : (_) -> _)((x : _)) | (p : (_) -> Bool)(x)} == IMAGE(f, {(x : _) | p(x)})
      #|  \226\136\128 f : ((Num) -> Num) -> Real, \226\136\128 m : Num, \226\136\128 n : Num, sum({(p : (Num) -> Num) | permutes(p, op_dot_dot(m, n))}, f) == sum({(p : (Num) -> Num) | permutes(p, op_dot_dot(m, n))}, (p : (Num) -> Num) => f(inverse(p)))
      #|  (p : (Num) -> Num) => o(inverse((q : (Num) -> Num)), p)
      #|  {(f : (_) -> _)((x : _)) | (p : (_) -> Bool)(x)} == IMAGE(f, {(x : _) | p(x)})
      #|  \226\136\128 f : ((Num) -> Num) -> Real, \226\136\128 m : Num, \226\136\128 n : Num, \226\136\128 q : (Num) -> Num, permutes(q, op_dot_dot(m, n)) \226\134\146 sum({(p : (Num) -> Num) | permutes(p, op_dot_dot(m, n))}, f) == sum({(p : (Num) -> Num) | permutes(p, op_dot_dot(m, n))}, (p : (Num) -> Num) => f(o(q, p)))
      #|  (p : (Num) -> Num) => o(p, inverse((q : (Num) -> Num)))
      #|  {(f : (_) -> _)((x : _)) | (p : (_) -> Bool)(x)} == IMAGE(f, {(x : _) | p(x)})
      #|  \226\136\128 f : ((Num) -> Num) -> Real, \226\136\128 m : Num, \226\136\128 n : Num, \226\136\128 q : (Num) -> Num, permutes(q, op_dot_dot(m, n)) \226\134\146 sum({(p : (Num) -> Num) | permutes(p, op_dot_dot(m, n))}, f) == sum({(p : (Num) -> Num) | permutes(p, op_dot_dot(m, n))}, (p : (Num) -> Num) => f(o(p, q)))
      #|  (\226\136\128 x : _, (f : (_) -> _)(f(x)) == x) \226\134\146 (\226\136\128 x : _, \226\136\128 y : _, (P : (_) -> Bool)(x) && P(y) && f(x) == f(y) \226\134\146 x == y)
      #|  (b : Num) == (a : Num) \226\134\146 2 * a == a + b
      #|  (\226\136\128 x : _, (P : (_) -> Bool)(x) \226\134\146 !P((f : (_) -> _)(x))) \226\134\146 INTER({(x : _) | P(x)}, IMAGE(f, {(x : _) | P(x)})) == {}
      #|  (\226\136\128 x : _, (P : (_) -> Bool)(x) \226\134\146 P((f : (_) -> _)(x))) && (\226\136\128 x : _, f(f(x)) == x) && (\226\136\128 x : _, P(x) \226\134\146 (Q : (_) -> Bool)(x) || Q(f(x))) \226\134\146 {(x : _) | P(x)} == UNION({(x : _) | P(x) && Q(x)}, IMAGE(f, {(x : _) | P(x) && Q(x)}))
      #|  FACT(CARD((s : (A) -> Bool))) == CARD(UNION({(p : (A) -> A) | permutes(p, s) && evenperm(p)}, IMAGE((p : (A) -> A) => o(swap(((a : A), (b : A))), p), {(p : (A) -> A) | permutes(p, s) && evenperm(p)})))
      #|  {(p : (_) -> _) | permutes(p, (s : (_) -> Bool)) && (Q : ((_) -> _) -> Bool)(p)} == {(p : (_) -> _) | IN(p, {(p : (_) -> _) | permutes(p, s)}) && Q(p)}
      #|  \226\136\128 Q : ((A) -> A) -> Bool, FINITE({(p : (A) -> A) | permutes(p, (s : (A) -> Bool)) && Q(p)})
      #|  \226\136\128 p : (A) -> A, permutes(p, (s : (A) -> Bool)) \226\134\146 permutation(p)
      #|  HAS_SIZE((s : (_) -> Bool), 2)
      #|  (s : (A) -> Bool)
      #|  2
      #|  \226\136\131 a : A, \226\136\131 b : A, IN(a, (s : (A) -> Bool)) && IN(b, s) && !(a == b)
      #|  \226\136\128 s : (A) -> Bool, FINITE(s) && 2 <= CARD(s) \226\134\146 2 * CARD({(p : (A) -> A) | permutes(p, s) && evenperm(p)}) == FACT(CARD(s))
      #|  (p : (A) -> A)
      #|  \226\136\128 p : (A) -> A, \226\136\128 s : (A) -> Bool, (\226\136\128 x : A, p(p(x)) == x) && (\226\136\128 x : A, !IN(x, s) \226\134\146 p(x) == x) \226\134\146 permutes(p, s)
      #|  CARD({(a : A), (p : (A) -> A)(a)})
      #|  2 <= (n : Num) \226\134\146 n - 1 - 1 + 2 == n
      #|  (m : Num) + 2 == (n : Num) \226\134\146 SUC(DIV(m, 2)) == DIV(n, 2)
      #|  (s : (A) -> Bool)
      #|  FINITE({(x : A) | !((p : (A) -> A)(x) == x)})
      #|  {(x : A) | !((p : (A) -> A)(if x == (a : A) { p(a) } else { if x == p(a) { a } else { x } }) == x)} == DELETE(DELETE({(x : A) | !(p(x) == x)}, a), p(a))
      #|  -real_of_num(1) * (a : Real) == (b : Real) \226\134\146 (s : Real) * -real_of_num(1) == a \226\134\146 s == b
      #|  o((p : (A) -> A), swap(((a : A), p(a))))
      #|  permutation((p : (A) -> A))
      #|  ((n : Num) - 1 - 1 < n) == !(n == 0)
      #|  DELETE(DELETE((s : (A) -> Bool), (a : A)), (p : (A) -> A)(a))
      #|  IN((a : A), (s : (A) -> Bool)) && IN((p : (A) -> A)(a), s)
      #|  (a : A)
      #|  (p : (A) -> A) == I
      #|  CARD((s : (A) -> Bool))
      #|  \226\136\128 p : (A) -> A, \226\136\128 s : (A) -> Bool, FINITE(s) && (\226\136\128 x : A, p(p(x)) == x) && (\226\136\128 x : A, !IN(x, s) \226\134\146 p(x) == x) \226\134\146 sign(p) == pow(-real_of_num(1), DIV(CARD({(x : A) | !(p(x) == x)}), 2))
      #|  (x : Num) < (n : Num) \226\134\146 x + 1 < 2 * n
      #|  \226\136\128 n : Num, permutes((i : Num) => if i < n { MOD(i + 1, n) } else { i }, {(i : Num) | i < n})
      #|  (m : Num) < (n : Num)
      #|  (n : Num) == 0
      #|  (m : Num)
      #|  ((i : Num) => if i < (n : Num) { MOD(SUC(i + (k : Num)), n) } else { i }) == o((i : Num) => if i < n { MOD(i + 1, n) } else { i }, (i : Num) => if i < n { MOD(i + k, n) } else { i })
      #|  \226\136\128 n : Num, \226\136\128 k : Num, permutes((i : Num) => if i < n { MOD(i + k, n) } else { i }, {(i : Num) | i < n})
      #|  {(i : Num) | i < (n : Num)}
      #|  \226\136\128 n : Num, permutation((i : Num) => if i < n { MOD(i + 1, n) } else { i })
      #|  {(i : Num) | i < (n : Num)}
      #|  \226\136\128 n : Num, \226\136\128 k : Num, permutation((i : Num) => if i < n { MOD(i + k, n) } else { i })
      #|  (m : Num) < (n : Num) \226\134\146 m < SUC(n)
      #|  (m : Num) < (n : Num)
      #|  (m : Num) + 1 < (n : Num) \226\134\146 m < n && m < SUC(n)
      #|  (m : Num) + 1 < (n : Num)
      #|  (m : Num)
      #|  ((m : Num) + 1 < SUC((n : Num))) == (m < n)
      #|  (x : Num) < (n : Num) \226\134\146 x + 1 < 2 * n
      #|  ((i : Num) => if i < SUC((n : Num)) { MOD(i + 1, SUC(n)) } else { i }) == o(swap((0, n)), (i : Num) => if i < n { MOD(i + 1, n) } else { i })
      #|  \226\136\128 n : Num, evenperm((i : Num) => if i < n { MOD(i + 1, n) } else { i }) == (n == 0 || ODD(n))
      #|  (n : Num) == 0
      #|  (m : Num) < (n : Num)
      #|  (n : Num) == 0
      #|  (m : Num)
      #|  ((i : Num) => if i < (n : Num) { MOD(SUC(i + (k : Num)), n) } else { i }) == o((i : Num) => if i < n { MOD(i + 1, n) } else { i }, (i : Num) => if i < n { MOD(i + k, n) } else { i })
      #|  \226\136\128 n : Num, \226\136\128 k : Num, evenperm((i : Num) => if i < n { MOD(i + k, n) } else { i }) == (n == 0 || ODD(n) || EVEN(k))
      #|  ((n : Num) <= 1) == (n == 1 || n == 0)
      #|  (n : Num) == 1
      #|  \226\136\128 n : Num, sign((i : Num) => if i < n { MOD(i + 1, n) } else { i }) == pow(-real_of_num(1), n - 1)
      #|  ((n : Num) <= 1) == (n == 1 || n == 0)
      #|  (n : Num) == 1
      #|  \226\136\128 n : Num, \226\136\128 k : Num, sign((i : Num) => if i < n { MOD(i + k, n) } else { i }) == pow(-real_of_num(1), k * (n - 1))
      #|  {(p : (_) -> _) | permutes(p, {})} == {I}
      #|  IMAGE((f : ((_, _)) -> _), {((x : _), (y : _)) | IN(x, {}) && IN(y, (t : (_) -> Bool))}) == {} && IMAGE(f, {((x : _), (y : _)) | IN(x, INSERT((a : _), (s : (_) -> Bool))) && IN(y, t)}) == UNION(IMAGE((y : _) => f((a, y)), t), IMAGE(f, {((x : _), (y : _)) | IN(x, s) && IN(y, t)}))
      #|  UNION({}, (t : (_) -> Bool)) == t && UNION(INSERT((x : _), (s : (_) -> Bool)), t) == INSERT(x, UNION(s, t))
      #|  fn { (b, p) => (f : ((_) -> _) -> _)(o(swap(((a : _), b)), p)) } == o(f, fn { (b, p) => o(swap((a, b)), p) })
      #|  (p : (A) -> A) => o(swap(((a : A), (c : A))), p)
      #|  (a : A)
      #|  (p : Bool) && (p \226\134\146 (q : Bool)) \226\134\146 p && q
      #|  (q : (A) -> A)
      #|  (c : A)
      #|  (p : (A) -> A)
      #|  (b : A)
      #|  \226\136\128 f : ((A) -> A) -> Real, \226\136\128 a : A, \226\136\128 s : (A) -> Bool, FINITE(s) && !IN(a, s) \226\134\146 sum({(p : (A) -> A) | permutes(p, INSERT(a, s))}, f) == sum(INSERT(a, s), (b : A) => sum({(p : (A) -> A) | permutes(p, s)}, (q : (A) -> A) => f(o(swap((a, b)), q))))
      #|  \226\136\128 f : ((Num) -> Num) -> Real, \226\136\128 m : Num, \226\136\128 n : Num, m <= n \226\134\146 sum({(p : (Num) -> Num) | permutes(p, op_dot_dot(m, n))}, f) == sum(op_dot_dot(m, n), (i : Num) => sum({(p : (Num) -> Num) | permutes(p, op_dot_dot(m + 1, n))}, (q : (Num) -> Num) => f(o(swap((m, i)), q))))
      #|permutes =  |- (#forall:fun(fun(fun('?1,bool),bool),bool) (\s:fun('?1,bool). (#forall:fun(fun(fun('?1,'?1),bool),bool) (\p:fun('?1,'?1). ((#=:fun(bool,fun(bool,bool)) ((#permutes:fun(fun('?1,'?1),fun(fun('?1,bool),bool)) p:fun('?1,'?1)) s:fun('?1,bool))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('?1,bool),bool) (\x:'?1. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#IN:fun('?1,fun(fun('?1,bool),bool)) x:'?1) s:fun('?1,bool)))) ((#=:fun('?1,fun('?1,bool)) (p:fun('?1,'?1) x:'?1)) x:'?1))))) (#forall:fun(fun('?1,bool),bool) (\y:'?1. (#?!:fun(fun('?1,bool),bool) (\x:'?1. ((#=:fun('?1,fun('?1,bool)) (p:fun('?1,'?1) x:'?1)) y:'?1)))))))))))
      #|inverse =  |- (#forall:fun(fun(fun('?2,'?3),bool),bool) (\f:fun('?2,'?3). ((#=:fun(fun('?3,'?2),fun(fun('?3,'?2),bool)) (#inverse:fun(fun('?2,'?3),fun('?3,'?2)) f:fun('?2,'?3))) (\y:'?3. (#@:fun(fun('?2,bool),'?2) (\x:'?2. ((#=:fun('?3,fun('?3,bool)) (f:fun('?2,'?3) x:'?2)) y:'?3)))))))
      #|SURJECTIVE_INVERSE =  |- (#forall:fun(fun(fun('?4,'?5),bool),bool) (\f:fun('?4,'?5). ((#=:fun(bool,fun(bool,bool)) (#forall:fun(fun('?5,bool),bool) (\y:'?5. (#?:fun(fun('?4,bool),bool) (\x:'?4. ((#=:fun('?5,fun('?5,bool)) (f:fun('?4,'?5) x:'?4)) y:'?5)))))) (#forall:fun(fun('?5,bool),bool) (\y:'?5. ((#=:fun('?5,fun('?5,bool)) (f:fun('?4,'?5) ((#inverse:fun(fun('?4,'?5),fun('?5,'?4)) f:fun('?4,'?5)) y:'?5))) y:'?5))))))
      #|SURJECTIVE_INVERSE_o =  |- (#forall:fun(fun(fun('?6,'?7),bool),bool) (\f:fun('?6,'?7). ((#=:fun(bool,fun(bool,bool)) (#forall:fun(fun('?7,bool),bool) (\y:'?7. (#?:fun(fun('?6,bool),bool) (\x:'?6. ((#=:fun('?7,fun('?7,bool)) (f:fun('?6,'?7) x:'?6)) y:'?7)))))) ((#=:fun(fun('?7,'?7),fun(fun('?7,'?7),bool)) ((#o:fun(fun('?6,'?7),fun(fun('?7,'?6),fun('?7,'?7))) f:fun('?6,'?7)) (#inverse:fun(fun('?6,'?7),fun('?7,'?6)) f:fun('?6,'?7)))) #I:fun('?7,'?7)))))
      #|INJECTIVE_INVERSE =  |- (#forall:fun(fun(fun('?8,'?9),bool),bool) (\f:fun('?8,'?9). ((#=:fun(bool,fun(bool,bool)) (#forall:fun(fun('?8,bool),bool) (\x:'?8. (#forall:fun(fun('?8,bool),bool) (\x':'?8. ((#==>:fun(bool,fun(bool,bool)) ((#=:fun('?9,fun('?9,bool)) (f:fun('?8,'?9) x:'?8)) (f:fun('?8,'?9) x':'?8))) ((#=:fun('?8,fun('?8,bool)) x:'?8) x':'?8))))))) (#forall:fun(fun('?8,bool),bool) (\x:'?8. ((#=:fun('?8,fun('?8,bool)) ((#inverse:fun(fun('?8,'?9),fun('?9,'?8)) f:fun('?8,'?9)) (f:fun('?8,'?9) x:'?8))) x:'?8))))))
      #|INJECTIVE_INVERSE_o =  |- (#forall:fun(fun(fun('?10,'?11),bool),bool) (\f:fun('?10,'?11). ((#=:fun(bool,fun(bool,bool)) (#forall:fun(fun('?10,bool),bool) (\x:'?10. (#forall:fun(fun('?10,bool),bool) (\x':'?10. ((#==>:fun(bool,fun(bool,bool)) ((#=:fun('?11,fun('?11,bool)) (f:fun('?10,'?11) x:'?10)) (f:fun('?10,'?11) x':'?10))) ((#=:fun('?10,fun('?10,bool)) x:'?10) x':'?10))))))) ((#=:fun(fun('?10,'?10),fun(fun('?10,'?10),bool)) ((#o:fun(fun('?11,'?10),fun(fun('?10,'?11),fun('?10,'?10))) (#inverse:fun(fun('?10,'?11),fun('?11,'?10)) f:fun('?10,'?11))) f:fun('?10,'?11))) #I:fun('?10,'?10)))))
      #|INVERSE_UNIQUE_o =  |- (#forall:fun(fun(fun('?12,'?13),bool),bool) (\f:fun('?12,'?13). (#forall:fun(fun(fun('?13,'?12),bool),bool) (\g:fun('?13,'?12). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(fun('?13,'?13),fun(fun('?13,'?13),bool)) ((#o:fun(fun('?12,'?13),fun(fun('?13,'?12),fun('?13,'?13))) f:fun('?12,'?13)) g:fun('?13,'?12))) #I:fun('?13,'?13))) ((#=:fun(fun('?12,'?12),fun(fun('?12,'?12),bool)) ((#o:fun(fun('?13,'?12),fun(fun('?12,'?13),fun('?12,'?12))) g:fun('?13,'?12)) f:fun('?12,'?13))) #I:fun('?12,'?12)))) ((#=:fun(fun('?13,'?12),fun(fun('?13,'?12),bool)) (#inverse:fun(fun('?12,'?13),fun('?13,'?12)) f:fun('?12,'?13))) g:fun('?13,'?12)))))))
      #|INVERSE_I =  |- ((#=:fun(fun('?14,'?14),fun(fun('?14,'?14),bool)) (#inverse:fun(fun('?14,'?14),fun('?14,'?14)) #I:fun('?14,'?14))) #I:fun('?14,'?14))
      #|INVERSE_UNIQUE_ALT =  |- (#forall:fun(fun(fun('A,'A),bool),bool) (\f:fun('A,'A). (#forall:fun(fun(fun('A,'A),bool),bool) (\g:fun('A,'A). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#=:fun('A,fun('A,bool)) (f:fun('A,'A) (g:fun('A,'A) x:'A))) x:'A)))) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#=:fun('A,fun('A,bool)) (g:fun('A,'A) (f:fun('A,'A) x:'A))) x:'A))))) ((#=:fun(fun('A,'A),fun(fun('A,'A),bool)) (#inverse:fun(fun('A,'A),fun('A,'A)) f:fun('A,'A))) g:fun('A,'A)))))))
      #|swap =  |- (#forall:fun(fun('?15,bool),bool) (\j:'?15. (#forall:fun(fun('?15,bool),bool) (\i:'?15. (#forall:fun(fun('?15,bool),bool) (\k:'?15. ((#=:fun('?15,fun('?15,bool)) ((#swap:fun(prod('?15,'?15),fun('?15,'?15)) ((#,:fun('?15,fun('?15,prod('?15,'?15))) i:'?15) j:'?15)) k:'?15)) (((#COND:fun(bool,fun('?15,fun('?15,'?15))) ((#=:fun('?15,fun('?15,bool)) k:'?15) i:'?15)) j:'?15) (((#COND:fun(bool,fun('?15,fun('?15,'?15))) ((#=:fun('?15,fun('?15,bool)) k:'?15) j:'?15)) i:'?15) k:'?15)))))))))
      #|SWAP_REFL =  |- (#forall:fun(fun('?16,bool),bool) (\a:'?16. ((#=:fun(fun('?16,'?16),fun(fun('?16,'?16),bool)) (#swap:fun(prod('?16,'?16),fun('?16,'?16)) ((#,:fun('?16,fun('?16,prod('?16,'?16))) a:'?16) a:'?16))) #I:fun('?16,'?16))))
      #|SWAP_SYM =  |- (#forall:fun(fun('?17,bool),bool) (\a:'?17. (#forall:fun(fun('?17,bool),bool) (\b:'?17. ((#=:fun(fun('?17,'?17),fun(fun('?17,'?17),bool)) (#swap:fun(prod('?17,'?17),fun('?17,'?17)) ((#,:fun('?17,fun('?17,prod('?17,'?17))) a:'?17) b:'?17))) (#swap:fun(prod('?17,'?17),fun('?17,'?17)) ((#,:fun('?17,fun('?17,prod('?17,'?17))) b:'?17) a:'?17)))))))
      #|SWAP_IDEMPOTENT =  |- (#forall:fun(fun('?18,bool),bool) (\a:'?18. (#forall:fun(fun('?18,bool),bool) (\b:'?18. ((#=:fun(fun('?18,'?18),fun(fun('?18,'?18),bool)) ((#o:fun(fun('?18,'?18),fun(fun('?18,'?18),fun('?18,'?18))) (#swap:fun(prod('?18,'?18),fun('?18,'?18)) ((#,:fun('?18,fun('?18,prod('?18,'?18))) a:'?18) b:'?18))) (#swap:fun(prod('?18,'?18),fun('?18,'?18)) ((#,:fun('?18,fun('?18,prod('?18,'?18))) a:'?18) b:'?18)))) #I:fun('?18,'?18))))))
      #|INVERSE_SWAP =  |- (#forall:fun(fun('?19,bool),bool) (\a:'?19. (#forall:fun(fun('?19,bool),bool) (\b:'?19. ((#=:fun(fun('?19,'?19),fun(fun('?19,'?19),bool)) (#inverse:fun(fun('?19,'?19),fun('?19,'?19)) (#swap:fun(prod('?19,'?19),fun('?19,'?19)) ((#,:fun('?19,fun('?19,prod('?19,'?19))) a:'?19) b:'?19)))) (#swap:fun(prod('?19,'?19),fun('?19,'?19)) ((#,:fun('?19,fun('?19,prod('?19,'?19))) a:'?19) b:'?19)))))))
      #|SWAP_GALOIS =  |- (#forall:fun(fun('?20,bool),bool) (\a:'?20. (#forall:fun(fun('?20,bool),bool) (\b:'?20. (#forall:fun(fun('?20,bool),bool) (\x:'?20. (#forall:fun(fun('?20,bool),bool) (\y:'?20. ((#=:fun(bool,fun(bool,bool)) ((#=:fun('?20,fun('?20,bool)) x:'?20) ((#swap:fun(prod('?20,'?20),fun('?20,'?20)) ((#,:fun('?20,fun('?20,prod('?20,'?20))) a:'?20) b:'?20)) y:'?20))) ((#=:fun('?20,fun('?20,bool)) y:'?20) ((#swap:fun(prod('?20,'?20),fun('?20,'?20)) ((#,:fun('?20,fun('?20,prod('?20,'?20))) a:'?20) b:'?20)) x:'?20)))))))))))
      #|SWAP_LEFT =  |- (#forall:fun(fun('A,bool),bool) (\a:'A. (#forall:fun(fun('A,bool),bool) (\b:'A. ((#=:fun('A,fun('A,bool)) ((#swap:fun(prod('A,'A),fun('A,'A)) ((#,:fun('A,fun('A,prod('A,'A))) a:'A) b:'A)) a:'A)) b:'A)))))
      #|SWAP_RIGHT =  |- (#forall:fun(fun('A,bool),bool) (\a:'A. (#forall:fun(fun('A,bool),bool) (\b:'A. ((#=:fun('A,fun('A,bool)) ((#swap:fun(prod('A,'A),fun('A,'A)) ((#,:fun('A,fun('A,prod('A,'A))) a:'A) b:'A)) b:'A)) a:'A)))))
      #|SWAP_OTHER =  |- (#forall:fun(fun('A,bool),bool) (\a:'A. (#forall:fun(fun('A,bool),bool) (\b:'A. (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) x:'A) a:'A))) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) x:'A) b:'A)))) ((#=:fun('A,fun('A,bool)) ((#swap:fun(prod('A,'A),fun('A,'A)) ((#,:fun('A,fun('A,prod('A,'A))) a:'A) b:'A)) x:'A)) x:'A))))))))
      #|SWAP_TRIPLE =  |- (#forall:fun(fun('A,bool),bool) (\a:'A. (#forall:fun(fun('A,bool),bool) (\b:'A. (#forall:fun(fun('A,bool),bool) (\c:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) a:'A) b:'A))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) b:'A) c:'A))) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) a:'A) c:'A))))) ((#=:fun(fun('A,'A),fun(fun('A,'A),bool)) ((#o:fun(fun('A,'A),fun(fun('A,'A),fun('A,'A))) (#swap:fun(prod('A,'A),fun('A,'A)) ((#,:fun('A,fun('A,prod('A,'A))) a:'A) b:'A))) ((#o:fun(fun('A,'A),fun(fun('A,'A),fun('A,'A))) (#swap:fun(prod('A,'A),fun('A,'A)) ((#,:fun('A,fun('A,prod('A,'A))) b:'A) c:'A))) (#swap:fun(prod('A,'A),fun('A,'A)) ((#,:fun('A,fun('A,prod('A,'A))) a:'A) b:'A))))) (#swap:fun(prod('A,'A),fun('A,'A)) ((#,:fun('A,fun('A,prod('A,'A))) a:'A) c:'A))))))))))
      #|SWAP_TRIPLE_ALT =  |- (#forall:fun(fun('A,bool),bool) (\a:'A. (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('A,bool),bool) (\y:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) a:'A) x:'A))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) a:'A) y:'A))) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) x:'A) y:'A))))) ((#=:fun(fun('A,'A),fun(fun('A,'A),bool)) ((#o:fun(fun('A,'A),fun(fun('A,'A),fun('A,'A))) (#swap:fun(prod('A,'A),fun('A,'A)) ((#,:fun('A,fun('A,prod('A,'A))) a:'A) x:'A))) ((#o:fun(fun('A,'A),fun(fun('A,'A),fun('A,'A))) (#swap:fun(prod('A,'A),fun('A,'A)) ((#,:fun('A,fun('A,prod('A,'A))) a:'A) y:'A))) (#swap:fun(prod('A,'A),fun('A,'A)) ((#,:fun('A,fun('A,prod('A,'A))) a:'A) x:'A))))) (#swap:fun(prod('A,'A),fun('A,'A)) ((#,:fun('A,fun('A,prod('A,'A))) x:'A) y:'A))))))))))
      #|INVOLUTION_SIZE_2_IS_SWAP =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,'A),bool),bool) (\p:fun('A,'A). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) s:fun('A,bool))) ((#IN:fun('A,fun(fun('A,bool),bool)) (p:fun('A,'A) x:'A)) s:fun('A,bool)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) s:fun('A,bool))) ((#=:fun('A,fun('A,bool)) (p:fun('A,'A) (p:fun('A,'A) x:'A))) x:'A))))) ((#HAS_SIZE:fun(fun('A,bool),fun(num,bool)) (#GSPEC:fun(fun('A,bool),fun('A,bool)) (\GEN%PVAR%1:'A. (#?:fun(fun('A,bool),bool) (\x:'A. (((#SETSPEC:fun('A,fun(bool,fun('A,bool))) GEN%PVAR%1:'A) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) s:fun('A,bool))) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) (p:fun('A,'A) x:'A)) x:'A)))) x:'A)))))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) (#?:fun(fun('A,bool),bool) (\a:'A. (#?:fun(fun('A,bool),bool) (\b:'A. ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) a:'A) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) b:'A) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) a:'A) b:'A))) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) s:fun('A,bool))) ((#=:fun('A,fun('A,bool)) (p:fun('A,'A) x:'A)) ((#swap:fun(prod('A,'A),fun('A,'A)) ((#,:fun('A,fun('A,prod('A,'A))) a:'A) b:'A)) x:'A)))))))))))))))))
      #|INVOLUTION_MOVES_2_IS_SWAP =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,'A),bool),bool) (\p:fun('A,'A). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) s:fun('A,bool))) ((#IN:fun('A,fun(fun('A,bool),bool)) (p:fun('A,'A) x:'A)) s:fun('A,bool)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) s:fun('A,bool))) ((#=:fun('A,fun('A,bool)) (p:fun('A,'A) (p:fun('A,'A) x:'A))) x:'A))))) ((#=:fun(num,fun(num,bool)) (#CARD:fun(fun('A,bool),num) (#GSPEC:fun(fun('A,bool),fun('A,bool)) (\GEN%PVAR%2:'A. (#?:fun(fun('A,bool),bool) (\x:'A. (((#SETSPEC:fun('A,fun(bool,fun('A,bool))) GEN%PVAR%2:'A) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) s:fun('A,bool))) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) (p:fun('A,'A) x:'A)) x:'A)))) x:'A))))))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))) (#?:fun(fun('A,bool),bool) (\a:'A. (#?:fun(fun('A,bool),bool) (\b:'A. ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) a:'A) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) b:'A) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) a:'A) b:'A))) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) s:fun('A,bool))) ((#=:fun('A,fun('A,bool)) (p:fun('A,'A) x:'A)) ((#swap:fun(prod('A,'A),fun('A,'A)) ((#,:fun('A,fun('A,prod('A,'A))) a:'A) b:'A)) x:'A)))))))))))))))))
      #|PERMUTES_IN_IMAGE =  |- (#forall:fun(fun(fun('?21,'?21),bool),bool) (\p:fun('?21,'?21). (#forall:fun(fun(fun('?21,bool),bool),bool) (\s:fun('?21,bool). (#forall:fun(fun('?21,bool),bool) (\x:'?21. ((#==>:fun(bool,fun(bool,bool)) ((#permutes:fun(fun('?21,'?21),fun(fun('?21,bool),bool)) p:fun('?21,'?21)) s:fun('?21,bool))) ((#=:fun(bool,fun(bool,bool)) ((#IN:fun('?21,fun(fun('?21,bool),bool)) (p:fun('?21,'?21) x:'?21)) s:fun('?21,bool))) ((#IN:fun('?21,fun(fun('?21,bool),bool)) x:'?21) s:fun('?21,bool))))))))))
      #|PERMUTES_IMAGE =  |- (#forall:fun(fun(fun('?22,'?22),bool),bool) (\p:fun('?22,'?22). (#forall:fun(fun(fun('?22,bool),bool),bool) (\s:fun('?22,bool). ((#==>:fun(bool,fun(bool,bool)) ((#permutes:fun(fun('?22,'?22),fun(fun('?22,bool),bool)) p:fun('?22,'?22)) s:fun('?22,bool))) ((#=:fun(fun('?22,bool),fun(fun('?22,bool),bool)) ((#IMAGE:fun(fun('?22,'?22),fun(fun('?22,bool),fun('?22,bool))) p:fun('?22,'?22)) s:fun('?22,bool))) s:fun('?22,bool)))))))
      #|PERMUTES_INJECTIVE =  |- (#forall:fun(fun(fun('?23,'?23),bool),bool) (\p:fun('?23,'?23). (#forall:fun(fun(fun('?23,bool),bool),bool) (\s:fun('?23,bool). ((#==>:fun(bool,fun(bool,bool)) ((#permutes:fun(fun('?23,'?23),fun(fun('?23,bool),bool)) p:fun('?23,'?23)) s:fun('?23,bool))) (#forall:fun(fun('?23,bool),bool) (\x:'?23. (#forall:fun(fun('?23,bool),bool) (\y:'?23. ((#=:fun(bool,fun(bool,bool)) ((#=:fun('?23,fun('?23,bool)) (p:fun('?23,'?23) x:'?23)) (p:fun('?23,'?23) y:'?23))) ((#=:fun('?23,fun('?23,bool)) x:'?23) y:'?23)))))))))))
      #|PERMUTES_SURJECTIVE =  |- (#forall:fun(fun(fun('?24,'?24),bool),bool) (\p:fun('?24,'?24). (#forall:fun(fun(fun('?24,bool),bool),bool) (\s:fun('?24,bool). ((#==>:fun(bool,fun(bool,bool)) ((#permutes:fun(fun('?24,'?24),fun(fun('?24,bool),bool)) p:fun('?24,'?24)) s:fun('?24,bool))) (#forall:fun(fun('?24,bool),bool) (\y:'?24. (#?:fun(fun('?24,bool),bool) (\x:'?24. ((#=:fun('?24,fun('?24,bool)) (p:fun('?24,'?24) x:'?24)) y:'?24))))))))))
      #|PERMUTES_INVERSES_o =  |- (#forall:fun(fun(fun('?25,'?25),bool),bool) (\p:fun('?25,'?25). (#forall:fun(fun(fun('?25,bool),bool),bool) (\s:fun('?25,bool). ((#==>:fun(bool,fun(bool,bool)) ((#permutes:fun(fun('?25,'?25),fun(fun('?25,bool),bool)) p:fun('?25,'?25)) s:fun('?25,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(fun('?25,'?25),fun(fun('?25,'?25),bool)) ((#o:fun(fun('?25,'?25),fun(fun('?25,'?25),fun('?25,'?25))) p:fun('?25,'?25)) (#inverse:fun(fun('?25,'?25),fun('?25,'?25)) p:fun('?25,'?25)))) #I:fun('?25,'?25))) ((#=:fun(fun('?25,'?25),fun(fun('?25,'?25),bool)) ((#o:fun(fun('?25,'?25),fun(fun('?25,'?25),fun('?25,'?25))) (#inverse:fun(fun('?25,'?25),fun('?25,'?25)) p:fun('?25,'?25))) p:fun('?25,'?25))) #I:fun('?25,'?25))))))))
      #|PERMUTES_INVERSES =  |- (#forall:fun(fun(fun('?26,'?26),bool),bool) (\p:fun('?26,'?26). (#forall:fun(fun(fun('?26,bool),bool),bool) (\s:fun('?26,bool). ((#==>:fun(bool,fun(bool,bool)) ((#permutes:fun(fun('?26,'?26),fun(fun('?26,bool),bool)) p:fun('?26,'?26)) s:fun('?26,bool))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('?26,bool),bool) (\x:'?26. ((#=:fun('?26,fun('?26,bool)) (p:fun('?26,'?26) ((#inverse:fun(fun('?26,'?26),fun('?26,'?26)) p:fun('?26,'?26)) x:'?26))) x:'?26)))) (#forall:fun(fun('?26,bool),bool) (\x:'?26. ((#=:fun('?26,fun('?26,bool)) ((#inverse:fun(fun('?26,'?26),fun('?26,'?26)) p:fun('?26,'?26)) (p:fun('?26,'?26) x:'?26))) x:'?26)))))))))
      #|PERMUTES_SUBSET =  |- (#forall:fun(fun(fun('?27,'?27),bool),bool) (\p:fun('?27,'?27). (#forall:fun(fun(fun('?27,bool),bool),bool) (\s:fun('?27,bool). (#forall:fun(fun(fun('?27,bool),bool),bool) (\t:fun('?27,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#permutes:fun(fun('?27,'?27),fun(fun('?27,bool),bool)) p:fun('?27,'?27)) s:fun('?27,bool))) ((#SUBSET:fun(fun('?27,bool),fun(fun('?27,bool),bool)) s:fun('?27,bool)) t:fun('?27,bool)))) ((#permutes:fun(fun('?27,'?27),fun(fun('?27,bool),bool)) p:fun('?27,'?27)) t:fun('?27,bool)))))))))
      #|PERMUTES_EMPTY =  |- (#forall:fun(fun(fun('?28,'?28),bool),bool) (\p:fun('?28,'?28). ((#=:fun(bool,fun(bool,bool)) ((#permutes:fun(fun('?28,'?28),fun(fun('?28,bool),bool)) p:fun('?28,'?28)) #EMPTY:fun('?28,bool))) ((#=:fun(fun('?28,'?28),fun(fun('?28,'?28),bool)) p:fun('?28,'?28)) #I:fun('?28,'?28)))))
      #|PERMUTES_SING =  |- (#forall:fun(fun(fun('?29,'?29),bool),bool) (\p:fun('?29,'?29). (#forall:fun(fun('?29,bool),bool) (\a:'?29. ((#=:fun(bool,fun(bool,bool)) ((#permutes:fun(fun('?29,'?29),fun(fun('?29,bool),bool)) p:fun('?29,'?29)) ((#INSERT:fun('?29,fun(fun('?29,bool),fun('?29,bool))) a:'?29) #EMPTY:fun('?29,bool)))) ((#=:fun(fun('?29,'?29),fun(fun('?29,'?29),bool)) p:fun('?29,'?29)) #I:fun('?29,'?29)))))))
      #|PERMUTES_UNIV =  |- (#forall:fun(fun(fun('A,'A),bool),bool) (\p:fun('A,'A). ((#=:fun(bool,fun(bool,bool)) ((#permutes:fun(fun('A,'A),fun(fun('A,bool),bool)) p:fun('A,'A)) #UNIV:fun('A,bool))) (#forall:fun(fun('A,bool),bool) (\y:'A. (#?!:fun(fun('A,bool),bool) (\x:'A. ((#=:fun('A,fun('A,bool)) (p:fun('A,'A) x:'A)) y:'A))))))))
      #|PERMUTES_INVERSE_EQ =  |- (#forall:fun(fun(fun('?30,'?30),bool),bool) (\p:fun('?30,'?30). (#forall:fun(fun(fun('?30,bool),bool),bool) (\s:fun('?30,bool). ((#==>:fun(bool,fun(bool,bool)) ((#permutes:fun(fun('?30,'?30),fun(fun('?30,bool),bool)) p:fun('?30,'?30)) s:fun('?30,bool))) (#forall:fun(fun('?30,bool),bool) (\x:'?30. (#forall:fun(fun('?30,bool),bool) (\y:'?30. ((#=:fun(bool,fun(bool,bool)) ((#=:fun('?30,fun('?30,bool)) ((#inverse:fun(fun('?30,'?30),fun('?30,'?30)) p:fun('?30,'?30)) y:'?30)) x:'?30)) ((#=:fun('?30,fun('?30,bool)) (p:fun('?30,'?30) x:'?30)) y:'?30)))))))))))
      #|PERMUTES_SWAP =  |- (#forall:fun(fun('?31,bool),bool) (\a:'?31. (#forall:fun(fun('?31,bool),bool) (\b:'?31. (#forall:fun(fun(fun('?31,bool),bool),bool) (\s:fun('?31,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('?31,fun(fun('?31,bool),bool)) a:'?31) s:fun('?31,bool))) ((#IN:fun('?31,fun(fun('?31,bool),bool)) b:'?31) s:fun('?31,bool)))) ((#permutes:fun(fun('?31,'?31),fun(fun('?31,bool),bool)) (#swap:fun(prod('?31,'?31),fun('?31,'?31)) ((#,:fun('?31,fun('?31,prod('?31,'?31))) a:'?31) b:'?31))) s:fun('?31,bool)))))))))
      #|PERMUTES_SUPERSET =  |- (#forall:fun(fun(fun('?32,'?32),bool),bool) (\p:fun('?32,'?32). (#forall:fun(fun(fun('?32,bool),bool),bool) (\s:fun('?32,bool). (#forall:fun(fun(fun('?32,bool),bool),bool) (\t:fun('?32,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#permutes:fun(fun('?32,'?32),fun(fun('?32,bool),bool)) p:fun('?32,'?32)) s:fun('?32,bool))) (#forall:fun(fun('?32,bool),bool) (\x:'?32. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('?32,fun(fun('?32,bool),bool)) x:'?32) ((#DIFF:fun(fun('?32,bool),fun(fun('?32,bool),fun('?32,bool))) s:fun('?32,bool)) t:fun('?32,bool)))) ((#=:fun('?32,fun('?32,bool)) (p:fun('?32,'?32) x:'?32)) x:'?32)))))) ((#permutes:fun(fun('?32,'?32),fun(fun('?32,bool),bool)) p:fun('?32,'?32)) t:fun('?32,bool)))))))))
      #|PERMUTES_BIJECTIONS =  |- (#forall:fun(fun(fun('?33,'?33),bool),bool) (\p:fun('?33,'?33). (#forall:fun(fun(fun('?33,'?33),bool),bool) (\q:fun('?33,'?33). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('?33,bool),bool) (\x:'?33. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('?33,fun(fun('?33,bool),bool)) x:'?33) s:fun('?33,bool))) ((#IN:fun('?33,fun(fun('?33,bool),bool)) (p:fun('?33,'?33) x:'?33)) s:fun('?33,bool)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('?33,bool),bool) (\x:'?33. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#IN:fun('?33,fun(fun('?33,bool),bool)) x:'?33) s:fun('?33,bool)))) ((#=:fun('?33,fun('?33,bool)) (p:fun('?33,'?33) x:'?33)) x:'?33))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('?33,bool),bool) (\x:'?33. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('?33,fun(fun('?33,bool),bool)) x:'?33) s:fun('?33,bool))) ((#IN:fun('?33,fun(fun('?33,bool),bool)) (q:fun('?33,'?33) x:'?33)) s:fun('?33,bool)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('?33,bool),bool) (\x:'?33. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#IN:fun('?33,fun(fun('?33,bool),bool)) x:'?33) s:fun('?33,bool)))) ((#=:fun('?33,fun('?33,bool)) (q:fun('?33,'?33) x:'?33)) x:'?33))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('?33,bool),bool) (\x:'?33. ((#=:fun('?33,fun('?33,bool)) (p:fun('?33,'?33) (q:fun('?33,'?33) x:'?33))) x:'?33)))) (#forall:fun(fun('?33,bool),bool) (\x:'?33. ((#=:fun('?33,fun('?33,bool)) (q:fun('?33,'?33) (p:fun('?33,'?33) x:'?33))) x:'?33))))))))) ((#permutes:fun(fun('?33,'?33),fun(fun('?33,bool),bool)) p:fun('?33,'?33)) s:fun('?33,bool)))))))
      #|PERMUTES_INVERSE_FUNCTION =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,'A),bool),bool) (\p:fun('A,'A). ((#=:fun(bool,fun(bool,bool)) ((#permutes:fun(fun('A,'A),fun(fun('A,bool),bool)) p:fun('A,'A)) s:fun('A,bool))) (#?:fun(fun(fun('A,'A),bool),bool) (\q:fun('A,'A). ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) s:fun('A,bool)))) ((#=:fun('A,fun('A,bool)) (p:fun('A,'A) x:'A)) x:'A))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) s:fun('A,bool))) ((#IN:fun('A,fun(fun('A,bool),bool)) (p:fun('A,'A) x:'A)) s:fun('A,bool)))))) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('A,fun('A,bool)) (p:fun('A,'A) (q:fun('A,'A) x:'A))) x:'A)) ((#=:fun('A,fun('A,bool)) (q:fun('A,'A) (p:fun('A,'A) x:'A))) x:'A))))))))))))))
      #|PERMUTES_ALT =  |- (#forall:fun(fun(fun('A,'A),bool),bool) (\p:fun('A,'A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#=:fun(bool,fun(bool,bool)) ((#permutes:fun(fun('A,'A),fun(fun('A,bool),bool)) p:fun('A,'A)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) s:fun('A,bool))) ((#IN:fun('A,fun(fun('A,bool),bool)) (p:fun('A,'A) x:'A)) s:fun('A,bool)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) s:fun('A,bool)))) ((#=:fun('A,fun('A,bool)) (p:fun('A,'A) x:'A)) x:'A))))) (#forall:fun(fun('A,bool),bool) (\y:'A. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) y:'A) s:fun('A,bool))) (#?!:fun(fun('A,bool),bool) (\x:'A. ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) s:fun('A,bool))) ((#=:fun('A,fun('A,bool)) (p:fun('A,'A) x:'A)) y:'A))))))))))))))
      #|PERMUTES_RESTRICT_SET =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\Q:fun('A,bool). (#forall:fun(fun(fun('A,'A),bool),bool) (\p:fun('A,'A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#permutes:fun(fun('A,'A),fun(fun('A,bool),bool)) p:fun('A,'A)) s:fun('A,bool))) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) s:fun('A,bool))) ((#=:fun(bool,fun(bool,bool)) (Q:fun('A,bool) (p:fun('A,'A) x:'A))) (Q:fun('A,bool) x:'A))))))) ((#permutes:fun(fun('A,'A),fun(fun('A,bool),bool)) (\i:'A. (((#COND:fun(bool,fun('A,fun('A,'A))) (Q:fun('A,bool) i:'A)) (p:fun('A,'A) i:'A)) i:'A))) (#GSPEC:fun(fun('A,bool),fun('A,bool)) (\GEN%PVAR%3:'A. (#?:fun(fun('A,bool),bool) (\x:'A. (((#SETSPEC:fun('A,fun(bool,fun('A,bool))) GEN%PVAR%3:'A) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) s:fun('A,bool))) (Q:fun('A,bool) x:'A))) x:'A)))))))))))))
      #|PERMUTES_RESTRICT =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\Q:fun('A,bool). (#forall:fun(fun(fun('A,'A),bool),bool) (\p:fun('A,'A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#permutes:fun(fun('A,'A),fun(fun('A,bool),bool)) p:fun('A,'A)) s:fun('A,bool))) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) s:fun('A,bool))) ((#=:fun(bool,fun(bool,bool)) (Q:fun('A,bool) (p:fun('A,'A) x:'A))) (Q:fun('A,bool) x:'A))))))) ((#permutes:fun(fun('A,'A),fun(fun('A,bool),bool)) (\i:'A. (((#COND:fun(bool,fun('A,fun('A,'A))) (Q:fun('A,bool) i:'A)) (p:fun('A,'A) i:'A)) i:'A))) s:fun('A,bool)))))))))
      #|PERMUTES_CARTESIAN_PRODUCT =  |- (#forall:fun(fun(fun('A,'A),bool),bool) (\p:fun('A,'A). (#forall:fun(fun(fun('B,'B),bool),bool) (\q:fun('B,'B). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('B,bool),bool),bool) (\t:fun('B,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#permutes:fun(fun('A,'A),fun(fun('A,bool),bool)) p:fun('A,'A)) s:fun('A,bool))) ((#permutes:fun(fun('B,'B),fun(fun('B,bool),bool)) q:fun('B,'B)) t:fun('B,bool)))) ((#permutes:fun(fun(prod('A,'B),prod('A,'B)),fun(fun(prod('A,'B),bool),bool)) (#GABS:fun(fun(fun(prod('A,'B),prod('A,'B)),bool),fun(prod('A,'B),prod('A,'B))) (\f:fun(prod('A,'B),prod('A,'B)). (#forall:fun(fun('A,bool),bool) (\i:'A. (#forall:fun(fun('B,bool),bool) (\j:'B. ((#GEQ:fun(prod('A,'B),fun(prod('A,'B),bool)) (f:fun(prod('A,'B),prod('A,'B)) ((#,:fun('A,fun('B,prod('A,'B))) i:'A) j:'B))) (((#COND:fun(bool,fun(prod('A,'B),fun(prod('A,'B),prod('A,'B)))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) i:'A) s:fun('A,bool))) ((#IN:fun('B,fun(fun('B,bool),bool)) j:'B) t:fun('B,bool)))) ((#,:fun('A,fun('B,prod('A,'B))) (p:fun('A,'A) i:'A)) (q:fun('B,'B) j:'B))) ((#,:fun('A,fun('B,prod('A,'B))) i:'A) j:'B)))))))))) ((#CROSS:fun(fun('A,bool),fun(fun('B,bool),fun(prod('A,'B),bool))) s:fun('A,bool)) t:fun('B,bool))))))))))))
      #|PERMUTES_TRANSFER_BIJECTIONS =  |- (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun(fun('B,'A),bool),bool) (\f':fun('B,'A). (#forall:fun(fun(fun('B,'B),bool),bool) (\p:fun('B,'B). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('B,bool),bool),bool) (\t:fun('B,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#=:fun('A,fun('A,bool)) (f':fun('B,'A) (f:fun('A,'B) x:'A))) x:'A)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('B,bool),bool) (\y:'B. ((#=:fun('B,fun('B,bool)) (f:fun('A,'B) (f':fun('B,'A) y:'B))) y:'B)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) s:fun('A,bool))) ((#IN:fun('B,fun(fun('B,bool),bool)) (f:fun('A,'B) x:'A)) t:fun('B,bool)))))) (#forall:fun(fun('B,bool),bool) (\y:'B. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('B,fun(fun('B,bool),bool)) y:'B) t:fun('B,bool))) ((#IN:fun('A,fun(fun('A,bool),bool)) (f':fun('B,'A) y:'B)) s:fun('A,bool))))))))) ((#=:fun(bool,fun(bool,bool)) ((#permutes:fun(fun('A,'A),fun(fun('A,bool),bool)) ((#o:fun(fun('B,'A),fun(fun('A,'B),fun('A,'A))) f':fun('B,'A)) ((#o:fun(fun('B,'B),fun(fun('A,'B),fun('A,'B))) p:fun('B,'B)) f:fun('A,'B)))) s:fun('A,bool))) ((#permutes:fun(fun('B,'B),fun(fun('B,bool),bool)) p:fun('B,'B)) t:fun('B,bool))))))))))))))
      #|PERMUTES_TRANSFER =  |- (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun(fun('A,'A),bool),bool) (\p:fun('A,'A). (#forall:fun(fun(fun('B,'B),bool),bool) (\q:fun('B,'B). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#permutes:fun(fun('A,'A),fun(fun('A,bool),bool)) p:fun('A,'A)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('A,bool),bool) (\y:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) y:'A) s:fun('A,bool))) ((#=:fun('B,fun('B,bool)) (f:fun('A,'B) x:'A)) (f:fun('A,'B) y:'A))))) ((#=:fun('A,fun('A,bool)) x:'A) y:'A))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) s:fun('A,bool))) ((#=:fun('B,fun('B,bool)) (q:fun('B,'B) (f:fun('A,'B) x:'A))) (f:fun('A,'B) (p:fun('A,'A) x:'A))))))) (#forall:fun(fun('B,bool),bool) (\y:'B. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#IN:fun('B,fun(fun('B,bool),bool)) y:'B) ((#IMAGE:fun(fun('A,'B),fun(fun('A,bool),fun('B,bool))) f:fun('A,'B)) s:fun('A,bool))))) ((#=:fun('B,fun('B,bool)) (q:fun('B,'B) y:'B)) y:'B)))))))) ((#permutes:fun(fun('B,'B),fun(fun('B,bool),bool)) q:fun('B,'B)) ((#IMAGE:fun(fun('A,'B),fun(fun('A,bool),fun('B,bool))) f:fun('A,'B)) s:fun('A,bool))))))))))))
      #|SWAP_CONJUGATE =  |- (#forall:fun(fun(fun('A,'A),bool),bool) (\p:fun('A,'A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\a:'A. (#forall:fun(fun('A,bool),bool) (\b:'A. ((#==>:fun(bool,fun(bool,bool)) ((#permutes:fun(fun('A,'A),fun(fun('A,bool),bool)) p:fun('A,'A)) s:fun('A,bool))) ((#=:fun(fun('A,'A),fun(fun('A,'A),bool)) ((#o:fun(fun('A,'A),fun(fun('A,'A),fun('A,'A))) p:fun('A,'A)) ((#o:fun(fun('A,'A),fun(fun('A,'A),fun('A,'A))) (#swap:fun(prod('A,'A),fun('A,'A)) ((#,:fun('A,fun('A,prod('A,'A))) a:'A) b:'A))) (#inverse:fun(fun('A,'A),fun('A,'A)) p:fun('A,'A))))) (#swap:fun(prod('A,'A),fun('A,'A)) ((#,:fun('A,fun('A,prod('A,'A))) (p:fun('A,'A) a:'A)) (p:fun('A,'A) b:'A)))))))))))))
      #|PERMUTES_ID =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#permutes:fun(fun('A,'A),fun(fun('A,bool),bool)) (\x:'A. x:'A)) s:fun('A,bool))))
      #|PERMUTES_I =  |- (#forall:fun(fun(fun('?34,bool),bool),bool) (\s:fun('?34,bool). ((#permutes:fun(fun('?34,'?34),fun(fun('?34,bool),bool)) #I:fun('?34,'?34)) s:fun('?34,bool))))
      #|PERMUTES_COMPOSE =  |- (#forall:fun(fun(fun('?35,'?35),bool),bool) (\p:fun('?35,'?35). (#forall:fun(fun(fun('?35,'?35),bool),bool) (\q:fun('?35,'?35). (#forall:fun(fun(fun('?35,bool),bool),bool) (\s:fun('?35,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#permutes:fun(fun('?35,'?35),fun(fun('?35,bool),bool)) p:fun('?35,'?35)) s:fun('?35,bool))) ((#permutes:fun(fun('?35,'?35),fun(fun('?35,bool),bool)) q:fun('?35,'?35)) s:fun('?35,bool)))) ((#permutes:fun(fun('?35,'?35),fun(fun('?35,bool),bool)) ((#o:fun(fun('?35,'?35),fun(fun('?35,'?35),fun('?35,'?35))) q:fun('?35,'?35)) p:fun('?35,'?35))) s:fun('?35,bool)))))))))
      #|PERMUTES_INVERSE =  |- (#forall:fun(fun(fun('?36,'?36),bool),bool) (\p:fun('?36,'?36). (#forall:fun(fun(fun('?36,bool),bool),bool) (\s:fun('?36,bool). ((#==>:fun(bool,fun(bool,bool)) ((#permutes:fun(fun('?36,'?36),fun(fun('?36,bool),bool)) p:fun('?36,'?36)) s:fun('?36,bool))) ((#permutes:fun(fun('?36,'?36),fun(fun('?36,bool),bool)) (#inverse:fun(fun('?36,'?36),fun('?36,'?36)) p:fun('?36,'?36))) s:fun('?36,bool)))))))
      #|PERMUTES_INVERSE_INVERSE =  |- (#forall:fun(fun(fun('?37,'?37),bool),bool) (\p:fun('?37,'?37). ((#==>:fun(bool,fun(bool,bool)) ((#permutes:fun(fun('?37,'?37),fun(fun('?37,bool),bool)) p:fun('?37,'?37)) s:fun('?37,bool))) ((#=:fun(fun('?37,'?37),fun(fun('?37,'?37),bool)) (#inverse:fun(fun('?37,'?37),fun('?37,'?37)) (#inverse:fun(fun('?37,'?37),fun('?37,'?37)) p:fun('?37,'?37)))) p:fun('?37,'?37)))))
      #|PERMUTES_INSERT_LEMMA =  |- (#forall:fun(fun(fun('A,'A),bool),bool) (\p:fun('A,'A). (#forall:fun(fun('A,bool),bool) (\a:'A. (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#permutes:fun(fun('A,'A),fun(fun('A,bool),bool)) p:fun('A,'A)) ((#INSERT:fun('A,fun(fun('A,bool),fun('A,bool))) a:'A) s:fun('A,bool)))) ((#permutes:fun(fun('A,'A),fun(fun('A,bool),bool)) ((#o:fun(fun('A,'A),fun(fun('A,'A),fun('A,'A))) (#swap:fun(prod('A,'A),fun('A,'A)) ((#,:fun('A,fun('A,prod('A,'A))) a:'A) (p:fun('A,'A) a:'A)))) p:fun('A,'A))) s:fun('A,bool)))))))))
      #|PERMUTES_INSERT =  |- ((#=:fun(fun(fun('A,'A),bool),fun(fun(fun('A,'A),bool),bool)) (#GSPEC:fun(fun(fun('A,'A),bool),fun(fun('A,'A),bool)) (\GEN%PVAR%4:fun('A,'A). (#?:fun(fun(fun('A,'A),bool),bool) (\p:fun('A,'A). (((#SETSPEC:fun(fun('A,'A),fun(bool,fun(fun('A,'A),bool))) GEN%PVAR%4:fun('A,'A)) ((#permutes:fun(fun('A,'A),fun(fun('A,bool),bool)) p:fun('A,'A)) ((#INSERT:fun('A,fun(fun('A,bool),fun('A,bool))) a:'A) s:fun('A,bool)))) p:fun('A,'A))))))) ((#IMAGE:fun(fun(prod('A,fun('A,'A)),fun('A,'A)),fun(fun(prod('A,fun('A,'A)),bool),fun(fun('A,'A),bool))) (#GABS:fun(fun(fun(prod('A,fun('A,'A)),fun('A,'A)),bool),fun(prod('A,fun('A,'A)),fun('A,'A))) (\f:fun(prod('A,fun('A,'A)),fun('A,'A)). (#forall:fun(fun('A,bool),bool) (\b:'A. (#forall:fun(fun(fun('A,'A),bool),bool) (\p:fun('A,'A). ((#GEQ:fun(fun('A,'A),fun(fun('A,'A),bool)) (f:fun(prod('A,fun('A,'A)),fun('A,'A)) ((#,:fun('A,fun(fun('A,'A),prod('A,fun('A,'A)))) b:'A) p:fun('A,'A)))) ((#o:fun(fun('A,'A),fun(fun('A,'A),fun('A,'A))) (#swap:fun(prod('A,'A),fun('A,'A)) ((#,:fun('A,fun('A,prod('A,'A))) a:'A) b:'A))) p:fun('A,'A)))))))))) (#GSPEC:fun(fun(prod('A,fun('A,'A)),bool),fun(prod('A,fun('A,'A)),bool)) (\GEN%PVAR%5:prod('A,fun('A,'A)). (#?:fun(fun('A,bool),bool) (\b:'A. (#?:fun(fun(fun('A,'A),bool),bool) (\p:fun('A,'A). (((#SETSPEC:fun(prod('A,fun('A,'A)),fun(bool,fun(prod('A,fun('A,'A)),bool))) GEN%PVAR%5:prod('A,fun('A,'A))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) b:'A) ((#INSERT:fun('A,fun(fun('A,bool),fun('A,bool))) a:'A) s:fun('A,bool)))) ((#IN:fun(fun('A,'A),fun(fun(fun('A,'A),bool),bool)) p:fun('A,'A)) (#GSPEC:fun(fun(fun('A,'A),bool),fun(fun('A,'A),bool)) (\GEN%PVAR%6:fun('A,'A). (#?:fun(fun(fun('A,'A),bool),bool) (\p:fun('A,'A). (((#SETSPEC:fun(fun('A,'A),fun(bool,fun(fun('A,'A),bool))) GEN%PVAR%6:fun('A,'A)) ((#permutes:fun(fun('A,'A),fun(fun('A,bool),bool)) p:fun('A,'A)) s:fun('A,bool))) p:fun('A,'A))))))))) ((#,:fun('A,fun(fun('A,'A),prod('A,fun('A,'A)))) b:'A) p:fun('A,'A)))))))))))
      #|HAS_SIZE_PERMUTATIONS =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#HAS_SIZE:fun(fun('A,bool),fun(num,bool)) s:fun('A,bool)) n:num)) ((#HAS_SIZE:fun(fun(fun('A,'A),bool),fun(num,bool)) (#GSPEC:fun(fun(fun('A,'A),bool),fun(fun('A,'A),bool)) (\GEN%PVAR%7:fun('A,'A). (#?:fun(fun(fun('A,'A),bool),bool) (\p:fun('A,'A). (((#SETSPEC:fun(fun('A,'A),fun(bool,fun(fun('A,'A),bool))) GEN%PVAR%7:fun('A,'A)) ((#permutes:fun(fun('A,'A),fun(fun('A,bool),bool)) p:fun('A,'A)) s:fun('A,bool))) p:fun('A,'A))))))) (#FACT:fun(num,num) n:num)))))))
      #|FINITE_PERMUTATIONS =  |- (#forall:fun(fun(fun('?38,bool),bool),bool) (\s:fun('?38,bool). ((#==>:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('?38,bool),bool) s:fun('?38,bool))) (#FINITE:fun(fun(fun('?38,'?38),bool),bool) (#GSPEC:fun(fun(fun('?38,'?38),bool),fun(fun('?38,'?38),bool)) (\GEN%PVAR%8:fun('?38,'?38). (#?:fun(fun(fun('?38,'?38),bool),bool) (\p:fun('?38,'?38). (((#SETSPEC:fun(fun('?38,'?38),fun(bool,fun(fun('?38,'?38),bool))) GEN%PVAR%8:fun('?38,'?38)) ((#permutes:fun(fun('?38,'?38),fun(fun('?38,bool),bool)) p:fun('?38,'?38)) s:fun('?38,bool))) p:fun('?38,'?38))))))))))
      #|CARD_PERMUTATIONS =  |- (#forall:fun(fun(fun('?39,bool),bool),bool) (\s:fun('?39,bool). ((#==>:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('?39,bool),bool) s:fun('?39,bool))) ((#=:fun(num,fun(num,bool)) (#CARD:fun(fun(fun('?39,'?39),bool),num) (#GSPEC:fun(fun(fun('?39,'?39),bool),fun(fun('?39,'?39),bool)) (\GEN%PVAR%9:fun('?39,'?39). (#?:fun(fun(fun('?39,'?39),bool),bool) (\p:fun('?39,'?39). (((#SETSPEC:fun(fun('?39,'?39),fun(bool,fun(fun('?39,'?39),bool))) GEN%PVAR%9:fun('?39,'?39)) ((#permutes:fun(fun('?39,'?39),fun(fun('?39,bool),bool)) p:fun('?39,'?39)) s:fun('?39,bool))) p:fun('?39,'?39)))))))) (#FACT:fun(num,num) (#CARD:fun(fun('?39,bool),num) s:fun('?39,bool)))))))
      #|PERMUTES_FINITE_INJECTIVE =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,'A),bool),bool) (\p:fun('A,'A). ((#==>:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) s:fun('A,bool))) ((#=:fun(bool,fun(bool,bool)) ((#permutes:fun(fun('A,'A),fun(fun('A,bool),bool)) p:fun('A,'A)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) s:fun('A,bool)))) ((#=:fun('A,fun('A,bool)) (p:fun('A,'A) x:'A)) x:'A))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) s:fun('A,bool))) ((#IN:fun('A,fun(fun('A,bool),bool)) (p:fun('A,'A) x:'A)) s:fun('A,bool)))))) (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('A,bool),bool) (\y:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) y:'A) s:fun('A,bool))) ((#=:fun('A,fun('A,bool)) (p:fun('A,'A) x:'A)) (p:fun('A,'A) y:'A))))) ((#=:fun('A,fun('A,bool)) x:'A) y:'A))))))))))))))
      #|PERMUTES_FINITE_SURJECTIVE =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,'A),bool),bool) (\p:fun('A,'A). ((#==>:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) s:fun('A,bool))) ((#=:fun(bool,fun(bool,bool)) ((#permutes:fun(fun('A,'A),fun(fun('A,bool),bool)) p:fun('A,'A)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) s:fun('A,bool)))) ((#=:fun('A,fun('A,bool)) (p:fun('A,'A) x:'A)) x:'A))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) s:fun('A,bool))) ((#IN:fun('A,fun(fun('A,bool),bool)) (p:fun('A,'A) x:'A)) s:fun('A,bool)))))) (#forall:fun(fun('A,bool),bool) (\y:'A. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) y:'A) s:fun('A,bool))) (#?:fun(fun('A,bool),bool) (\x:'A. ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) s:fun('A,bool))) ((#=:fun('A,fun('A,bool)) (p:fun('A,'A) x:'A)) y:'A)))))))))))))))
      #|RESTRICT_PERMUTES_SUBSET =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). (#forall:fun(fun(fun('A,'A),bool),bool) (\f:fun('A,'A). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) t:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) t:fun('A,bool)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#permutes:fun(fun('A,'A),fun(fun('A,bool),bool)) f:fun('A,'A)) s:fun('A,bool))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#IMAGE:fun(fun('A,'A),fun(fun('A,bool),fun('A,bool))) f:fun('A,'A)) t:fun('A,bool))) t:fun('A,bool)))))) ((#permutes:fun(fun('A,'A),fun(fun('A,bool),bool)) (\x:'A. (((#COND:fun(bool,fun('A,fun('A,'A))) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) t:fun('A,bool))) (f:fun('A,'A) x:'A)) x:'A))) t:fun('A,bool)))))))))
      #|RESTRICT_I =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). ((#=:fun(fun('A,'A),fun(fun('A,'A),bool)) (\x:'A. (((#COND:fun(bool,fun('A,fun('A,'A))) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) t:fun('A,bool))) (#I:fun('A,'A) x:'A)) x:'A))) #I:fun('A,'A))))
      #|RESTRICT_COMPOSE =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). (#forall:fun(fun(fun('A,'A),bool),bool) (\f:fun('A,'A). (#forall:fun(fun(fun('A,'A),bool),bool) (\g:fun('A,'A). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) t:fun('A,bool)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#permutes:fun(fun('A,'A),fun(fun('A,bool),bool)) f:fun('A,'A)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#permutes:fun(fun('A,'A),fun(fun('A,bool),bool)) g:fun('A,'A)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#IMAGE:fun(fun('A,'A),fun(fun('A,bool),fun('A,bool))) f:fun('A,'A)) t:fun('A,bool))) t:fun('A,bool))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#IMAGE:fun(fun('A,'A),fun(fun('A,bool),fun('A,bool))) g:fun('A,'A)) t:fun('A,bool))) t:fun('A,bool))))))) ((#=:fun(fun('A,'A),fun(fun('A,'A),bool)) (\x:'A. (((#COND:fun(bool,fun('A,fun('A,'A))) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) t:fun('A,bool))) (((#o:fun(fun('A,'A),fun(fun('A,'A),fun('A,'A))) f:fun('A,'A)) g:fun('A,'A)) x:'A)) x:'A))) ((#o:fun(fun('A,'A),fun(fun('A,'A),fun('A,'A))) (\x:'A. (((#COND:fun(bool,fun('A,fun('A,'A))) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) t:fun('A,bool))) (f:fun('A,'A) x:'A)) x:'A))) (\x:'A. (((#COND:fun(bool,fun('A,fun('A,'A))) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) t:fun('A,bool))) (g:fun('A,'A) x:'A)) x:'A)))))))))))))
      #|RESTRICT_INVERSE =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). (#forall:fun(fun(fun('A,'A),bool),bool) (\f:fun('A,'A). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) t:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) t:fun('A,bool)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#permutes:fun(fun('A,'A),fun(fun('A,bool),bool)) f:fun('A,'A)) s:fun('A,bool))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#IMAGE:fun(fun('A,'A),fun(fun('A,bool),fun('A,bool))) f:fun('A,'A)) t:fun('A,bool))) t:fun('A,bool)))))) ((#=:fun(fun('A,'A),fun(fun('A,'A),bool)) (\x:'A. (((#COND:fun(bool,fun('A,fun('A,'A))) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) t:fun('A,bool))) ((#inverse:fun(fun('A,'A),fun('A,'A)) f:fun('A,'A)) x:'A)) x:'A))) (#inverse:fun(fun('A,'A),fun('A,'A)) (\x:'A. (((#COND:fun(bool,fun('A,fun('A,'A))) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) t:fun('A,bool))) (f:fun('A,'A) x:'A)) x:'A)))))))))))
      #|RESTRICT_SWAP =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\a:'A. (#forall:fun(fun('A,bool),bool) (\b:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) a:'A) s:fun('A,bool))) ((#IN:fun('A,fun(fun('A,bool),bool)) b:'A) s:fun('A,bool)))) ((#=:fun(fun('A,'A),fun(fun('A,'A),bool)) (\x:'A. (((#COND:fun(bool,fun('A,fun('A,'A))) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) s:fun('A,bool))) ((#swap:fun(prod('A,'A),fun('A,'A)) ((#,:fun('A,fun('A,prod('A,'A))) a:'A) b:'A)) x:'A)) x:'A))) (#swap:fun(prod('A,'A),fun('A,'A)) ((#,:fun('A,fun('A,prod('A,'A))) a:'A) b:'A))))))))))
      #|ITERATE_PERMUTE =  |- (#forall:fun(fun(fun('?40,fun('?40,'?40)),bool),bool) (\op:fun('?40,fun('?40,'?40)). ((#==>:fun(bool,fun(bool,bool)) (#monoidal:fun(fun('?40,fun('?40,'?40)),bool) op:fun('?40,fun('?40,'?40)))) (#forall:fun(fun(fun('?41,'?40),bool),bool) (\f:fun('?41,'?40). (#forall:fun(fun(fun('?41,'?41),bool),bool) (\p:fun('?41,'?41). (#forall:fun(fun(fun('?41,bool),bool),bool) (\s:fun('?41,bool). ((#==>:fun(bool,fun(bool,bool)) ((#permutes:fun(fun('?41,'?41),fun(fun('?41,bool),bool)) p:fun('?41,'?41)) s:fun('?41,bool))) ((#=:fun('?40,fun('?40,bool)) (((#iterate:fun(fun('?40,fun('?40,'?40)),fun(fun('?41,bool),fun(fun('?41,'?40),'?40))) op:fun('?40,fun('?40,'?40))) s:fun('?41,bool)) f:fun('?41,'?40))) (((#iterate:fun(fun('?40,fun('?40,'?40)),fun(fun('?41,bool),fun(fun('?41,'?40),'?40))) op:fun('?40,fun('?40,'?40))) s:fun('?41,bool)) ((#o:fun(fun('?41,'?40),fun(fun('?41,'?41),fun('?41,'?40))) f:fun('?41,'?40)) p:fun('?41,'?41))))))))))))))
      #|NSUM_PERMUTE =  |- (#forall:fun(fun(fun('?42,num),bool),bool) (\f:fun('?42,num). (#forall:fun(fun(fun('?42,'?42),bool),bool) (\p:fun('?42,'?42). (#forall:fun(fun(fun('?42,bool),bool),bool) (\s:fun('?42,bool). ((#==>:fun(bool,fun(bool,bool)) ((#permutes:fun(fun('?42,'?42),fun(fun('?42,bool),bool)) p:fun('?42,'?42)) s:fun('?42,bool))) ((#=:fun(num,fun(num,bool)) ((#nsum:fun(fun('?42,bool),fun(fun('?42,num),num)) s:fun('?42,bool)) f:fun('?42,num))) ((#nsum:fun(fun('?42,bool),fun(fun('?42,num),num)) s:fun('?42,bool)) ((#o:fun(fun('?42,num),fun(fun('?42,'?42),fun('?42,num))) f:fun('?42,num)) p:fun('?42,'?42)))))))))))
      #|NSUM_PERMUTE_NUMSEG =  |- (#forall:fun(fun(fun(num,num),bool),bool) (\f:fun(num,num). (#forall:fun(fun(fun(num,num),bool),bool) (\p:fun(num,num). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#permutes:fun(fun(num,num),fun(fun(num,bool),bool)) p:fun(num,num)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num))) ((#=:fun(num,fun(num,bool)) ((#nsum:fun(fun(num,bool),fun(fun(num,num),num)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) f:fun(num,num))) ((#nsum:fun(fun(num,bool),fun(fun(num,num),num)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) ((#o:fun(fun(num,num),fun(fun(num,num),fun(num,num))) f:fun(num,num)) p:fun(num,num)))))))))))))
      #|SUM_PERMUTE =  |- (#forall:fun(fun(fun('?43,real),bool),bool) (\f:fun('?43,real). (#forall:fun(fun(fun('?43,'?43),bool),bool) (\p:fun('?43,'?43). (#forall:fun(fun(fun('?43,bool),bool),bool) (\s:fun('?43,bool). ((#==>:fun(bool,fun(bool,bool)) ((#permutes:fun(fun('?43,'?43),fun(fun('?43,bool),bool)) p:fun('?43,'?43)) s:fun('?43,bool))) ((#=:fun(real,fun(real,bool)) ((#sum:fun(fun('?43,bool),fun(fun('?43,real),real)) s:fun('?43,bool)) f:fun('?43,real))) ((#sum:fun(fun('?43,bool),fun(fun('?43,real),real)) s:fun('?43,bool)) ((#o:fun(fun('?43,real),fun(fun('?43,'?43),fun('?43,real))) f:fun('?43,real)) p:fun('?43,'?43)))))))))))
      #|SUM_PERMUTE_NUMSEG =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). (#forall:fun(fun(fun(num,num),bool),bool) (\p:fun(num,num). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#permutes:fun(fun(num,num),fun(fun(num,bool),bool)) p:fun(num,num)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num))) ((#=:fun(real,fun(real,bool)) ((#sum:fun(fun(num,bool),fun(fun(num,real),real)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) f:fun(num,real))) ((#sum:fun(fun(num,bool),fun(fun(num,real),real)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) ((#o:fun(fun(num,real),fun(fun(num,num),fun(num,real))) f:fun(num,real)) p:fun(num,num)))))))))))))
      #|SWAP_COMMON =  |- (#forall:fun(fun('A,bool),bool) (\a:'A. (#forall:fun(fun('A,bool),bool) (\b:'A. (#forall:fun(fun('A,bool),bool) (\c:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) a:'A) c:'A))) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) b:'A) c:'A)))) ((#=:fun(fun('A,'A),fun(fun('A,'A),bool)) ((#o:fun(fun('A,'A),fun(fun('A,'A),fun('A,'A))) (#swap:fun(prod('A,'A),fun('A,'A)) ((#,:fun('A,fun('A,prod('A,'A))) a:'A) b:'A))) (#swap:fun(prod('A,'A),fun('A,'A)) ((#,:fun('A,fun('A,prod('A,'A))) a:'A) c:'A)))) ((#o:fun(fun('A,'A),fun(fun('A,'A),fun('A,'A))) (#swap:fun(prod('A,'A),fun('A,'A)) ((#,:fun('A,fun('A,prod('A,'A))) b:'A) c:'A))) (#swap:fun(prod('A,'A),fun('A,'A)) ((#,:fun('A,fun('A,prod('A,'A))) a:'A) b:'A)))))))))))
      #|SWAP_COMMON' =  |- (#forall:fun(fun('A,bool),bool) (\a:'A. (#forall:fun(fun('A,bool),bool) (\b:'A. (#forall:fun(fun('A,bool),bool) (\c:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) a:'A) b:'A))) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) a:'A) c:'A)))) ((#=:fun(fun('A,'A),fun(fun('A,'A),bool)) ((#o:fun(fun('A,'A),fun(fun('A,'A),fun('A,'A))) (#swap:fun(prod('A,'A),fun('A,'A)) ((#,:fun('A,fun('A,prod('A,'A))) a:'A) c:'A))) (#swap:fun(prod('A,'A),fun('A,'A)) ((#,:fun('A,fun('A,prod('A,'A))) b:'A) c:'A)))) ((#o:fun(fun('A,'A),fun(fun('A,'A),fun('A,'A))) (#swap:fun(prod('A,'A),fun('A,'A)) ((#,:fun('A,fun('A,prod('A,'A))) b:'A) c:'A))) (#swap:fun(prod('A,'A),fun('A,'A)) ((#,:fun('A,fun('A,prod('A,'A))) a:'A) b:'A)))))))))))
      #|SWAP_INDEPENDENT =  |- (#forall:fun(fun('A,bool),bool) (\a:'A. (#forall:fun(fun('A,bool),bool) (\b:'A. (#forall:fun(fun('A,bool),bool) (\c:'A. (#forall:fun(fun('A,bool),bool) (\d:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) a:'A) c:'A))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) a:'A) d:'A))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) b:'A) c:'A))) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) b:'A) d:'A)))))) ((#=:fun(fun('A,'A),fun(fun('A,'A),bool)) ((#o:fun(fun('A,'A),fun(fun('A,'A),fun('A,'A))) (#swap:fun(prod('A,'A),fun('A,'A)) ((#,:fun('A,fun('A,prod('A,'A))) a:'A) b:'A))) (#swap:fun(prod('A,'A),fun('A,'A)) ((#,:fun('A,fun('A,prod('A,'A))) c:'A) d:'A)))) ((#o:fun(fun('A,'A),fun(fun('A,'A),fun('A,'A))) (#swap:fun(prod('A,'A),fun('A,'A)) ((#,:fun('A,fun('A,prod('A,'A))) c:'A) d:'A))) (#swap:fun(prod('A,'A),fun('A,'A)) ((#,:fun('A,fun('A,prod('A,'A))) a:'A) b:'A)))))))))))))
      #|three_cycle =  |- (#forall:fun(fun('A,bool),bool) (\b:'A. (#forall:fun(fun('A,bool),bool) (\c:'A. (#forall:fun(fun('A,bool),bool) (\a:'A. ((#=:fun(fun('A,'A),fun(fun('A,'A),bool)) (((#three_cycle:fun('A,fun('A,fun('A,fun('A,'A)))) a:'A) b:'A) c:'A)) (\x:'A. (((#COND:fun(bool,fun('A,fun('A,'A))) ((#=:fun('A,fun('A,bool)) x:'A) a:'A)) b:'A) (((#COND:fun(bool,fun('A,fun('A,'A))) ((#=:fun('A,fun('A,bool)) x:'A) b:'A)) c:'A) (((#COND:fun(bool,fun('A,fun('A,'A))) ((#=:fun('A,fun('A,bool)) x:'A) c:'A)) a:'A) x:'A)))))))))))
      #|PERMUTES_THREE_CYCLE =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\a:'A. (#forall:fun(fun('A,bool),bool) (\b:'A. (#forall:fun(fun('A,bool),bool) (\c:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) a:'A) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) b:'A) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) c:'A) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) a:'A) b:'A))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) b:'A) c:'A))) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) a:'A) c:'A)))))))) ((#permutes:fun(fun('A,'A),fun(fun('A,bool),bool)) (((#three_cycle:fun('A,fun('A,fun('A,fun('A,'A)))) a:'A) b:'A) c:'A)) s:fun('A,bool)))))))))))
      #|THREE_CYCLE_COMPOSE_REVERSE =  |- (#forall:fun(fun('A,bool),bool) (\a:'A. (#forall:fun(fun('A,bool),bool) (\b:'A. (#forall:fun(fun('A,bool),bool) (\c:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) a:'A) b:'A))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) b:'A) c:'A))) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) a:'A) c:'A))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(fun('A,'A),fun(fun('A,'A),bool)) ((#o:fun(fun('A,'A),fun(fun('A,'A),fun('A,'A))) (((#three_cycle:fun('A,fun('A,fun('A,fun('A,'A)))) a:'A) b:'A) c:'A)) (((#three_cycle:fun('A,fun('A,fun('A,fun('A,'A)))) a:'A) c:'A) b:'A))) #I:fun('A,'A))) ((#=:fun(fun('A,'A),fun(fun('A,'A),bool)) ((#o:fun(fun('A,'A),fun(fun('A,'A),fun('A,'A))) (((#three_cycle:fun('A,fun('A,fun('A,fun('A,'A)))) a:'A) c:'A) b:'A)) (((#three_cycle:fun('A,fun('A,fun('A,fun('A,'A)))) a:'A) b:'A) c:'A))) #I:fun('A,'A))))))))))
      #|THREE_CYCLE_INVERSE =  |- (#forall:fun(fun('A,bool),bool) (\a:'A. (#forall:fun(fun('A,bool),bool) (\b:'A. (#forall:fun(fun('A,bool),bool) (\c:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) a:'A) b:'A))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) b:'A) c:'A))) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) a:'A) c:'A))))) ((#=:fun(fun('A,'A),fun(fun('A,'A),bool)) (#inverse:fun(fun('A,'A),fun('A,'A)) (((#three_cycle:fun('A,fun('A,fun('A,fun('A,'A)))) a:'A) b:'A) c:'A))) (((#three_cycle:fun('A,fun('A,fun('A,fun('A,'A)))) a:'A) c:'A) b:'A)))))))))
      #|THREE_CYCLE_AS_COMMUTATOR =  |- (#forall:fun(fun('A,bool),bool) (\a:'A. (#forall:fun(fun('A,bool),bool) (\b:'A. (#forall:fun(fun('A,bool),bool) (\c:'A. (#forall:fun(fun('A,bool),bool) (\d:'A. (#forall:fun(fun('A,bool),bool) (\e:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) a:'A) b:'A))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) a:'A) c:'A))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) a:'A) d:'A))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) a:'A) e:'A))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) b:'A) c:'A))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) b:'A) d:'A))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) b:'A) e:'A))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) c:'A) d:'A))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) c:'A) e:'A))) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) d:'A) e:'A)))))))))))) ((#=:fun(fun('A,'A),fun(fun('A,'A),bool)) (((#three_cycle:fun('A,fun('A,fun('A,fun('A,'A)))) a:'A) b:'A) c:'A)) ((#o:fun(fun('A,'A),fun(fun('A,'A),fun('A,'A))) (((#three_cycle:fun('A,fun('A,fun('A,fun('A,'A)))) d:'A) c:'A) a:'A)) ((#o:fun(fun('A,'A),fun(fun('A,'A),fun('A,'A))) (((#three_cycle:fun('A,fun('A,fun('A,fun('A,'A)))) c:'A) b:'A) e:'A)) ((#o:fun(fun('A,'A),fun(fun('A,'A),fun('A,'A))) (((#three_cycle:fun('A,fun('A,fun('A,fun('A,'A)))) d:'A) a:'A) c:'A)) (((#three_cycle:fun('A,fun('A,fun('A,fun('A,'A)))) c:'A) e:'A) b:'A))))))))))))))))
      #|THREE_CYCLE_COMMUTATOR =  |- (#forall:fun(fun('A,bool),bool) (\a:'A. (#forall:fun(fun('A,bool),bool) (\b:'A. (#forall:fun(fun('A,bool),bool) (\c:'A. (#forall:fun(fun('A,bool),bool) (\d:'A. (#forall:fun(fun('A,bool),bool) (\e:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) a:'A) b:'A))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) a:'A) c:'A))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) a:'A) d:'A))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) a:'A) e:'A))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) b:'A) c:'A))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) b:'A) d:'A))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) b:'A) e:'A))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) c:'A) d:'A))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) c:'A) e:'A))) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) d:'A) e:'A)))))))))))) ((#=:fun(fun('A,'A),fun(fun('A,'A),bool)) (((#three_cycle:fun('A,fun('A,fun('A,fun('A,'A)))) a:'A) b:'A) c:'A)) ((#o:fun(fun('A,'A),fun(fun('A,'A),fun('A,'A))) (#inverse:fun(fun('A,'A),fun('A,'A)) (((#three_cycle:fun('A,fun('A,fun('A,fun('A,'A)))) d:'A) a:'A) c:'A))) ((#o:fun(fun('A,'A),fun(fun('A,'A),fun('A,'A))) (#inverse:fun(fun('A,'A),fun('A,'A)) (((#three_cycle:fun('A,fun('A,fun('A,fun('A,'A)))) c:'A) e:'A) b:'A))) ((#o:fun(fun('A,'A),fun(fun('A,'A),fun('A,'A))) (((#three_cycle:fun('A,fun('A,fun('A,fun('A,'A)))) d:'A) a:'A) c:'A)) (((#three_cycle:fun('A,fun('A,fun('A,fun('A,'A)))) c:'A) e:'A) b:'A))))))))))))))))
      #|THREE_CYCLE_NOT_I =  |- (#forall:fun(fun('A,bool),bool) (\a:'A. (#forall:fun(fun('A,bool),bool) (\b:'A. (#forall:fun(fun('A,bool),bool) (\c:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) a:'A) b:'A))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) b:'A) c:'A))) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) a:'A) c:'A))))) (#~:fun(bool,bool) ((#=:fun(fun('A,'A),fun(fun('A,'A),bool)) (((#three_cycle:fun('A,fun('A,fun('A,fun('A,'A)))) a:'A) b:'A) c:'A)) #I:fun('A,'A))))))))))
      #|swapseq_RULES =  |- ((#/\:fun(bool,fun(bool,bool)) ((#swapseq:fun(num,fun(fun('?44,'?44),bool)) (#NUMERAL:fun(num,num) #_0:num)) #I:fun('?44,'?44))) (#forall:fun(fun('?44,bool),bool) (\a:'?44. (#forall:fun(fun('?44,bool),bool) (\b:'?44. (#forall:fun(fun(fun('?44,'?44),bool),bool) (\p:fun('?44,'?44). (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#swapseq:fun(num,fun(fun('?44,'?44),bool)) n:num) p:fun('?44,'?44))) (#~:fun(bool,bool) ((#=:fun('?44,fun('?44,bool)) a:'?44) b:'?44)))) ((#swapseq:fun(num,fun(fun('?44,'?44),bool)) (#SUC:fun(num,num) n:num)) ((#o:fun(fun('?44,'?44),fun(fun('?44,'?44),fun('?44,'?44))) (#swap:fun(prod('?44,'?44),fun('?44,'?44)) ((#,:fun('?44,fun('?44,prod('?44,'?44))) a:'?44) b:'?44))) p:fun('?44,'?44)))))))))))))
      #|swapseq_INDUCT =  |- (#forall:fun(fun(fun(num,fun(fun('?44,'?44),bool)),bool),bool) (\swapseq':fun(num,fun(fun('?44,'?44),bool)). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((swapseq':fun(num,fun(fun('?44,'?44),bool)) (#NUMERAL:fun(num,num) #_0:num)) #I:fun('?44,'?44))) (#forall:fun(fun('?44,bool),bool) (\a:'?44. (#forall:fun(fun('?44,bool),bool) (\b:'?44. (#forall:fun(fun(fun('?44,'?44),bool),bool) (\p:fun('?44,'?44). (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((swapseq':fun(num,fun(fun('?44,'?44),bool)) n:num) p:fun('?44,'?44))) (#~:fun(bool,bool) ((#=:fun('?44,fun('?44,bool)) a:'?44) b:'?44)))) ((swapseq':fun(num,fun(fun('?44,'?44),bool)) (#SUC:fun(num,num) n:num)) ((#o:fun(fun('?44,'?44),fun(fun('?44,'?44),fun('?44,'?44))) (#swap:fun(prod('?44,'?44),fun('?44,'?44)) ((#,:fun('?44,fun('?44,prod('?44,'?44))) a:'?44) b:'?44))) p:fun('?44,'?44)))))))))))))) (#forall:fun(fun(num,bool),bool) (\a0:num. (#forall:fun(fun(fun('?44,'?44),bool),bool) (\a1:fun('?44,'?44). ((#==>:fun(bool,fun(bool,bool)) ((#swapseq:fun(num,fun(fun('?44,'?44),bool)) a0:num) a1:fun('?44,'?44))) ((swapseq':fun(num,fun(fun('?44,'?44),bool)) a0:num) a1:fun('?44,'?44))))))))))
      #|swapseq_CASES =  |- (#forall:fun(fun(num,bool),bool) (\a0:num. (#forall:fun(fun(fun('?44,'?44),bool),bool) (\a1:fun('?44,'?44). ((#=:fun(bool,fun(bool,bool)) ((#swapseq:fun(num,fun(fun('?44,'?44),bool)) a0:num) a1:fun('?44,'?44))) ((#\/:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) a0:num) (#NUMERAL:fun(num,num) #_0:num))) ((#=:fun(fun('?44,'?44),fun(fun('?44,'?44),bool)) a1:fun('?44,'?44)) #I:fun('?44,'?44)))) (#?:fun(fun('?44,bool),bool) (\a:'?44. (#?:fun(fun('?44,bool),bool) (\b:'?44. (#?:fun(fun(fun('?44,'?44),bool),bool) (\p:fun('?44,'?44). (#?:fun(fun(num,bool),bool) (\n:num. ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) a0:num) (#SUC:fun(num,num) n:num))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(fun('?44,'?44),fun(fun('?44,'?44),bool)) a1:fun('?44,'?44)) ((#o:fun(fun('?44,'?44),fun(fun('?44,'?44),fun('?44,'?44))) (#swap:fun(prod('?44,'?44),fun('?44,'?44)) ((#,:fun('?44,fun('?44,prod('?44,'?44))) a:'?44) b:'?44))) p:fun('?44,'?44)))) ((#/\:fun(bool,fun(bool,bool)) ((#swapseq:fun(num,fun(fun('?44,'?44),bool)) n:num) p:fun('?44,'?44))) (#~:fun(bool,bool) ((#=:fun('?44,fun('?44,bool)) a:'?44) b:'?44)))))))))))))))))))
      #|permutation =  |- (#forall:fun(fun(fun('?45,'?45),bool),bool) (\p:fun('?45,'?45). ((#=:fun(bool,fun(bool,bool)) (#permutation:fun(fun('?45,'?45),bool) p:fun('?45,'?45))) (#?:fun(fun(num,bool),bool) (\n:num. ((#swapseq:fun(num,fun(fun('?45,'?45),bool)) n:num) p:fun('?45,'?45)))))))
      #|SWAPSEQ_I =  |- ((#swapseq:fun(num,fun(fun('?44,'?44),bool)) (#NUMERAL:fun(num,num) #_0:num)) #I:fun('?44,'?44))
      #|PERMUTATION_I =  |- (#permutation:fun(fun('?46,'?46),bool) #I:fun('?46,'?46))
      #|SWAPSEQ_SWAP =  |- (#forall:fun(fun('?47,bool),bool) (\a:'?47. (#forall:fun(fun('?47,bool),bool) (\b:'?47. ((#swapseq:fun(num,fun(fun('?47,'?47),bool)) (((#COND:fun(bool,fun(num,fun(num,num))) ((#=:fun('?47,fun('?47,bool)) a:'?47) b:'?47)) (#NUMERAL:fun(num,num) #_0:num)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#swap:fun(prod('?47,'?47),fun('?47,'?47)) ((#,:fun('?47,fun('?47,prod('?47,'?47))) a:'?47) b:'?47)))))))
      #|PERMUTATION_SWAP =  |- (#forall:fun(fun('?48,bool),bool) (\a:'?48. (#forall:fun(fun('?48,bool),bool) (\b:'?48. (#permutation:fun(fun('?48,'?48),bool) (#swap:fun(prod('?48,'?48),fun('?48,'?48)) ((#,:fun('?48,fun('?48,prod('?48,'?48))) a:'?48) b:'?48)))))))
      #|SWAPSEQ_COMPOSE =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(fun('?49,'?49),bool),bool) (\p:fun('?49,'?49). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(fun('?49,'?49),bool),bool) (\q:fun('?49,'?49). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#swapseq:fun(num,fun(fun('?49,'?49),bool)) n:num) p:fun('?49,'?49))) ((#swapseq:fun(num,fun(fun('?49,'?49),bool)) m:num) q:fun('?49,'?49)))) ((#swapseq:fun(num,fun(fun('?49,'?49),bool)) ((#+:fun(num,fun(num,num)) n:num) m:num)) ((#o:fun(fun('?49,'?49),fun(fun('?49,'?49),fun('?49,'?49))) p:fun('?49,'?49)) q:fun('?49,'?49))))))))))))
      #|PERMUTATION_COMPOSE =  |- (#forall:fun(fun(fun('?50,'?50),bool),bool) (\p:fun('?50,'?50). (#forall:fun(fun(fun('?50,'?50),bool),bool) (\q:fun('?50,'?50). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#permutation:fun(fun('?50,'?50),bool) p:fun('?50,'?50))) (#permutation:fun(fun('?50,'?50),bool) q:fun('?50,'?50)))) (#permutation:fun(fun('?50,'?50),bool) ((#o:fun(fun('?50,'?50),fun(fun('?50,'?50),fun('?50,'?50))) p:fun('?50,'?50)) q:fun('?50,'?50))))))))
      #|SWAPSEQ_ENDSWAP =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(fun('A,'A),bool),bool) (\p:fun('A,'A). (#forall:fun(fun('A,bool),bool) (\a:'A. (#forall:fun(fun('A,bool),bool) (\b:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#swapseq:fun(num,fun(fun('A,'A),bool)) n:num) p:fun('A,'A))) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) a:'A) b:'A)))) ((#swapseq:fun(num,fun(fun('A,'A),bool)) (#SUC:fun(num,num) n:num)) ((#o:fun(fun('A,'A),fun(fun('A,'A),fun('A,'A))) p:fun('A,'A)) (#swap:fun(prod('A,'A),fun('A,'A)) ((#,:fun('A,fun('A,prod('A,'A))) a:'A) b:'A)))))))))))))
      #|SWAPSEQ_INVERSE_EXISTS =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(fun('A,'A),bool),bool) (\p:fun('A,'A). ((#==>:fun(bool,fun(bool,bool)) ((#swapseq:fun(num,fun(fun('A,'A),bool)) n:num) p:fun('A,'A))) (#?:fun(fun(fun('A,'A),bool),bool) (\q:fun('A,'A). ((#/\:fun(bool,fun(bool,bool)) ((#swapseq:fun(num,fun(fun('A,'A),bool)) n:num) q:fun('A,'A))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(fun('A,'A),fun(fun('A,'A),bool)) ((#o:fun(fun('A,'A),fun(fun('A,'A),fun('A,'A))) p:fun('A,'A)) q:fun('A,'A))) #I:fun('A,'A))) ((#=:fun(fun('A,'A),fun(fun('A,'A),bool)) ((#o:fun(fun('A,'A),fun(fun('A,'A),fun('A,'A))) q:fun('A,'A)) p:fun('A,'A))) #I:fun('A,'A)))))))))))
      #|SWAPSEQ_INVERSE =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(fun('?51,'?51),bool),bool) (\p:fun('?51,'?51). ((#==>:fun(bool,fun(bool,bool)) ((#swapseq:fun(num,fun(fun('?51,'?51),bool)) n:num) p:fun('?51,'?51))) ((#swapseq:fun(num,fun(fun('?51,'?51),bool)) n:num) (#inverse:fun(fun('?51,'?51),fun('?51,'?51)) p:fun('?51,'?51))))))))
      #|PERMUTATION_INVERSE =  |- (#forall:fun(fun(fun('?52,'?52),bool),bool) (\p:fun('?52,'?52). ((#==>:fun(bool,fun(bool,bool)) (#permutation:fun(fun('?52,'?52),bool) p:fun('?52,'?52))) (#permutation:fun(fun('?52,'?52),bool) (#inverse:fun(fun('?52,'?52),fun('?52,'?52)) p:fun('?52,'?52))))))
      #|SYMMETRY_LEMMA =  |- ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\a:'A. (#forall:fun(fun('A,bool),bool) (\b:'A. (#forall:fun(fun('A,bool),bool) (\c:'A. (#forall:fun(fun('A,bool),bool) (\d:'A. ((#==>:fun(bool,fun(bool,bool)) ((((P:fun('A,fun('A,fun('A,fun('A,bool)))) a:'A) b:'A) c:'A) d:'A)) ((((P:fun('A,fun('A,fun('A,fun('A,bool)))) a:'A) b:'A) d:'A) c:'A))))))))))) (#forall:fun(fun('A,bool),bool) (\a:'A. (#forall:fun(fun('A,bool),bool) (\b:'A. (#forall:fun(fun('A,bool),bool) (\c:'A. (#forall:fun(fun('A,bool),bool) (\d:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) a:'A) b:'A))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) c:'A) d:'A))) ((#\/:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('A,fun('A,bool)) a:'A) c:'A)) ((#=:fun('A,fun('A,bool)) b:'A) d:'A))) ((#\/:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('A,fun('A,bool)) a:'A) c:'A)) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) b:'A) d:'A)))) ((#\/:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) a:'A) c:'A))) ((#=:fun('A,fun('A,bool)) b:'A) d:'A))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) a:'A) c:'A))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) a:'A) d:'A))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) b:'A) c:'A))) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) b:'A) d:'A))))))))))) ((((P:fun('A,fun('A,fun('A,fun('A,bool)))) a:'A) b:'A) c:'A) d:'A)))))))))))) (#forall:fun(fun('A,bool),bool) (\a:'A. (#forall:fun(fun('A,bool),bool) (\b:'A. (#forall:fun(fun('A,bool),bool) (\c:'A. (#forall:fun(fun('A,bool),bool) (\d:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) a:'A) b:'A))) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) c:'A) d:'A)))) ((((P:fun('A,fun('A,fun('A,fun('A,bool)))) a:'A) b:'A) c:'A) d:'A)))))))))))
      #|SWAP_GENERAL =  |- (#forall:fun(fun('A,bool),bool) (\a:'A. (#forall:fun(fun('A,bool),bool) (\b:'A. (#forall:fun(fun('A,bool),bool) (\c:'A. (#forall:fun(fun('A,bool),bool) (\d:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) a:'A) b:'A))) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) c:'A) d:'A)))) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(fun('A,'A),fun(fun('A,'A),bool)) ((#o:fun(fun('A,'A),fun(fun('A,'A),fun('A,'A))) (#swap:fun(prod('A,'A),fun('A,'A)) ((#,:fun('A,fun('A,prod('A,'A))) a:'A) b:'A))) (#swap:fun(prod('A,'A),fun('A,'A)) ((#,:fun('A,fun('A,prod('A,'A))) c:'A) d:'A)))) #I:fun('A,'A))) (#?:fun(fun('A,bool),bool) (\x:'A. (#?:fun(fun('A,bool),bool) (\y:'A. (#?:fun(fun('A,bool),bool) (\z:'A. ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) x:'A) a:'A))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) y:'A) a:'A))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) z:'A) a:'A))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) x:'A) y:'A))) ((#=:fun(fun('A,'A),fun(fun('A,'A),bool)) ((#o:fun(fun('A,'A),fun(fun('A,'A),fun('A,'A))) (#swap:fun(prod('A,'A),fun('A,'A)) ((#,:fun('A,fun('A,prod('A,'A))) a:'A) b:'A))) (#swap:fun(prod('A,'A),fun('A,'A)) ((#,:fun('A,fun('A,prod('A,'A))) c:'A) d:'A)))) ((#o:fun(fun('A,'A),fun(fun('A,'A),fun('A,'A))) (#swap:fun(prod('A,'A),fun('A,'A)) ((#,:fun('A,fun('A,prod('A,'A))) x:'A) y:'A))) (#swap:fun(prod('A,'A),fun('A,'A)) ((#,:fun('A,fun('A,prod('A,'A))) a:'A) z:'A))))))))))))))))))))))))
      #|FIXING_SWAPSEQ_DECREASE =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(fun('A,'A),bool),bool) (\p:fun('A,'A). (#forall:fun(fun('A,bool),bool) (\a:'A. (#forall:fun(fun('A,bool),bool) (\b:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#swapseq:fun(num,fun(fun('A,'A),bool)) n:num) p:fun('A,'A))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) a:'A) b:'A))) ((#=:fun('A,fun('A,bool)) (((#o:fun(fun('A,'A),fun(fun('A,'A),fun('A,'A))) (#swap:fun(prod('A,'A),fun('A,'A)) ((#,:fun('A,fun('A,prod('A,'A))) a:'A) b:'A))) p:fun('A,'A)) a:'A)) a:'A)))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) #_0:num)))) ((#swapseq:fun(num,fun(fun('A,'A),bool)) ((#-:fun(num,fun(num,num)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) ((#o:fun(fun('A,'A),fun(fun('A,'A),fun('A,'A))) (#swap:fun(prod('A,'A),fun('A,'A)) ((#,:fun('A,fun('A,prod('A,'A))) a:'A) b:'A))) p:fun('A,'A)))))))))))))
      #|SWAPSEQ_IDENTITY_EVEN =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#swapseq:fun(num,fun(fun('A,'A),bool)) n:num) #I:fun('A,'A))) (#EVEN:fun(num,bool) n:num))))
      #|evenperm =  |- (#forall:fun(fun(fun('?53,'?53),bool),bool) (\p:fun('?53,'?53). ((#=:fun(bool,fun(bool,bool)) (#evenperm:fun(fun('?53,'?53),bool) p:fun('?53,'?53))) (#EVEN:fun(num,bool) (#@:fun(fun(num,bool),num) (\n:num. ((#swapseq:fun(num,fun(fun('?53,'?53),bool)) n:num) p:fun('?53,'?53))))))))
      #|SWAPSEQ_EVEN_EVEN =  |- (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(fun('A,'A),bool),bool) (\p:fun('A,'A). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#swapseq:fun(num,fun(fun('A,'A),bool)) m:num) p:fun('A,'A))) ((#swapseq:fun(num,fun(fun('A,'A),bool)) n:num) p:fun('A,'A)))) ((#=:fun(bool,fun(bool,bool)) (#EVEN:fun(num,bool) m:num)) (#EVEN:fun(num,bool) n:num)))))))))
      #|EVENPERM_UNIQUE =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(fun('?54,'?54),bool),bool) (\p:fun('?54,'?54). (#forall:fun(fun(bool,bool),bool) (\b:bool. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#swapseq:fun(num,fun(fun('?54,'?54),bool)) n:num) p:fun('?54,'?54))) ((#=:fun(bool,fun(bool,bool)) (#EVEN:fun(num,bool) n:num)) b:bool))) ((#=:fun(bool,fun(bool,bool)) (#evenperm:fun(fun('?54,'?54),bool) p:fun('?54,'?54))) b:bool))))))))
      #|EVENPERM_I =  |- ((#=:fun(bool,fun(bool,bool)) (#evenperm:fun(fun('?55,'?55),bool) #I:fun('?55,'?55))) #T:bool)
      #|EVENPERM_ID =  |- (#evenperm:fun(fun('A,'A),bool) (\x:'A. x:'A))
      #|EVENPERM_SWAP =  |- (#forall:fun(fun('A,bool),bool) (\a:'A. (#forall:fun(fun('A,bool),bool) (\b:'A. ((#=:fun(bool,fun(bool,bool)) (#evenperm:fun(fun('A,'A),bool) (#swap:fun(prod('A,'A),fun('A,'A)) ((#,:fun('A,fun('A,prod('A,'A))) a:'A) b:'A)))) ((#=:fun('A,fun('A,bool)) a:'A) b:'A))))))
      #|EVENPERM_COMPOSE =  |- (#forall:fun(fun(fun('?56,'?56),bool),bool) (\p:fun('?56,'?56). (#forall:fun(fun(fun('?56,'?56),bool),bool) (\q:fun('?56,'?56). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#permutation:fun(fun('?56,'?56),bool) p:fun('?56,'?56))) (#permutation:fun(fun('?56,'?56),bool) q:fun('?56,'?56)))) ((#=:fun(bool,fun(bool,bool)) (#evenperm:fun(fun('?56,'?56),bool) ((#o:fun(fun('?56,'?56),fun(fun('?56,'?56),fun('?56,'?56))) p:fun('?56,'?56)) q:fun('?56,'?56)))) ((#=:fun(bool,fun(bool,bool)) (#evenperm:fun(fun('?56,'?56),bool) p:fun('?56,'?56))) (#evenperm:fun(fun('?56,'?56),bool) q:fun('?56,'?56)))))))))
      #|EVENPERM_INVERSE =  |- (#forall:fun(fun(fun('?57,'?57),bool),bool) (\p:fun('?57,'?57). ((#==>:fun(bool,fun(bool,bool)) (#permutation:fun(fun('?57,'?57),bool) p:fun('?57,'?57))) ((#=:fun(bool,fun(bool,bool)) (#evenperm:fun(fun('?57,'?57),bool) (#inverse:fun(fun('?57,'?57),fun('?57,'?57)) p:fun('?57,'?57)))) (#evenperm:fun(fun('?57,'?57),bool) p:fun('?57,'?57))))))
      #|PERMUTATION_BIJECTIVE =  |- (#forall:fun(fun(fun('?58,'?58),bool),bool) (\p:fun('?58,'?58). ((#==>:fun(bool,fun(bool,bool)) (#permutation:fun(fun('?58,'?58),bool) p:fun('?58,'?58))) (#forall:fun(fun('?58,bool),bool) (\y:'?58. (#?!:fun(fun('?58,bool),bool) (\x:'?58. ((#=:fun('?58,fun('?58,bool)) (p:fun('?58,'?58) x:'?58)) y:'?58))))))))
      #|PERMUTATION_FINITE_SUPPORT =  |- (#forall:fun(fun(fun('A,'A),bool),bool) (\p:fun('A,'A). ((#==>:fun(bool,fun(bool,bool)) (#permutation:fun(fun('A,'A),bool) p:fun('A,'A))) (#FINITE:fun(fun('A,bool),bool) (#GSPEC:fun(fun('A,bool),fun('A,bool)) (\GEN%PVAR%10:'A. (#?:fun(fun('A,bool),bool) (\x:'A. (((#SETSPEC:fun('A,fun(bool,fun('A,bool))) GEN%PVAR%10:'A) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) (p:fun('A,'A) x:'A)) x:'A))) x:'A)))))))))
      #|PERMUTATION_LEMMA =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,'A),bool),bool) (\p:fun('A,'A). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\y:'A. (#?!:fun(fun('A,bool),bool) (\x:'A. ((#=:fun('A,fun('A,bool)) (p:fun('A,'A) x:'A)) y:'A)))))) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) s:fun('A,bool)))) ((#=:fun('A,fun('A,bool)) (p:fun('A,'A) x:'A)) x:'A))))))) (#permutation:fun(fun('A,'A),bool) p:fun('A,'A)))))))
      #|PERMUTATION =  |- (#forall:fun(fun(fun('A,'A),bool),bool) (\p:fun('A,'A). ((#=:fun(bool,fun(bool,bool)) (#permutation:fun(fun('A,'A),bool) p:fun('A,'A))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\y:'A. (#?!:fun(fun('A,bool),bool) (\x:'A. ((#=:fun('A,fun('A,bool)) (p:fun('A,'A) x:'A)) y:'A)))))) (#FINITE:fun(fun('A,bool),bool) (#GSPEC:fun(fun('A,bool),fun('A,bool)) (\GEN%PVAR%11:'A. (#?:fun(fun('A,bool),bool) (\x:'A. (((#SETSPEC:fun('A,fun(bool,fun('A,bool))) GEN%PVAR%11:'A) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) (p:fun('A,'A) x:'A)) x:'A))) x:'A))))))))))
      #|PERMUTATION_INVERSE_WORKS =  |- (#forall:fun(fun(fun('?59,'?59),bool),bool) (\p:fun('?59,'?59). ((#==>:fun(bool,fun(bool,bool)) (#permutation:fun(fun('?59,'?59),bool) p:fun('?59,'?59))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(fun('?59,'?59),fun(fun('?59,'?59),bool)) ((#o:fun(fun('?59,'?59),fun(fun('?59,'?59),fun('?59,'?59))) (#inverse:fun(fun('?59,'?59),fun('?59,'?59)) p:fun('?59,'?59))) p:fun('?59,'?59))) #I:fun('?59,'?59))) ((#=:fun(fun('?59,'?59),fun(fun('?59,'?59),bool)) ((#o:fun(fun('?59,'?59),fun(fun('?59,'?59),fun('?59,'?59))) p:fun('?59,'?59)) (#inverse:fun(fun('?59,'?59),fun('?59,'?59)) p:fun('?59,'?59)))) #I:fun('?59,'?59))))))
      #|PERMUTATION_INVERSE_COMPOSE =  |- (#forall:fun(fun(fun('?60,'?60),bool),bool) (\p:fun('?60,'?60). (#forall:fun(fun(fun('?60,'?60),bool),bool) (\q:fun('?60,'?60). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#permutation:fun(fun('?60,'?60),bool) p:fun('?60,'?60))) (#permutation:fun(fun('?60,'?60),bool) q:fun('?60,'?60)))) ((#=:fun(fun('?60,'?60),fun(fun('?60,'?60),bool)) (#inverse:fun(fun('?60,'?60),fun('?60,'?60)) ((#o:fun(fun('?60,'?60),fun(fun('?60,'?60),fun('?60,'?60))) p:fun('?60,'?60)) q:fun('?60,'?60)))) ((#o:fun(fun('?60,'?60),fun(fun('?60,'?60),fun('?60,'?60))) (#inverse:fun(fun('?60,'?60),fun('?60,'?60)) q:fun('?60,'?60))) (#inverse:fun(fun('?60,'?60),fun('?60,'?60)) p:fun('?60,'?60)))))))))
      #|PERMUTATION_COMPOSE_EQ =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,'A),bool),bool) (\p:fun('A,'A). (#forall:fun(fun(fun('A,'A),bool),bool) (\q:fun('A,'A). ((#==>:fun(bool,fun(bool,bool)) (#permutation:fun(fun('A,'A),bool) p:fun('A,'A))) ((#=:fun(bool,fun(bool,bool)) (#permutation:fun(fun('A,'A),bool) ((#o:fun(fun('A,'A),fun(fun('A,'A),fun('A,'A))) p:fun('A,'A)) q:fun('A,'A)))) (#permutation:fun(fun('A,'A),bool) q:fun('A,'A))))))))) (#forall:fun(fun(fun('A,'A),bool),bool) (\p:fun('A,'A). (#forall:fun(fun(fun('A,'A),bool),bool) (\q:fun('A,'A). ((#==>:fun(bool,fun(bool,bool)) (#permutation:fun(fun('A,'A),bool) q:fun('A,'A))) ((#=:fun(bool,fun(bool,bool)) (#permutation:fun(fun('A,'A),bool) ((#o:fun(fun('A,'A),fun(fun('A,'A),fun('A,'A))) p:fun('A,'A)) q:fun('A,'A)))) (#permutation:fun(fun('A,'A),bool) p:fun('A,'A)))))))))
      #|PERMUTATION_COMPOSE_SWAP =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,'A),bool),bool) (\p:fun('A,'A). (#forall:fun(fun('A,bool),bool) (\a:'A. (#forall:fun(fun('A,bool),bool) (\b:'A. ((#=:fun(bool,fun(bool,bool)) (#permutation:fun(fun('A,'A),bool) ((#o:fun(fun('A,'A),fun(fun('A,'A),fun('A,'A))) (#swap:fun(prod('A,'A),fun('A,'A)) ((#,:fun('A,fun('A,prod('A,'A))) a:'A) b:'A))) p:fun('A,'A)))) (#permutation:fun(fun('A,'A),bool) p:fun('A,'A)))))))))) (#forall:fun(fun(fun('A,'A),bool),bool) (\p:fun('A,'A). (#forall:fun(fun('A,bool),bool) (\a:'A. (#forall:fun(fun('A,bool),bool) (\b:'A. ((#=:fun(bool,fun(bool,bool)) (#permutation:fun(fun('A,'A),bool) ((#o:fun(fun('A,'A),fun(fun('A,'A),fun('A,'A))) p:fun('A,'A)) (#swap:fun(prod('A,'A),fun('A,'A)) ((#,:fun('A,fun('A,prod('A,'A))) a:'A) b:'A))))) (#permutation:fun(fun('A,'A),bool) p:fun('A,'A))))))))))
      #|PERMUTATION_PERMUTES =  |- (#forall:fun(fun(fun('A,'A),bool),bool) (\p:fun('A,'A). ((#=:fun(bool,fun(bool,bool)) (#permutation:fun(fun('A,'A),bool) p:fun('A,'A))) (#?:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) s:fun('A,bool))) ((#permutes:fun(fun('A,'A),fun(fun('A,bool),bool)) p:fun('A,'A)) s:fun('A,bool))))))))
      #|PERMUTATION_RESTRICT =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\Q:fun('A,bool). (#forall:fun(fun(fun('A,'A),bool),bool) (\p:fun('A,'A). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#permutation:fun(fun('A,'A),bool) p:fun('A,'A))) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#=:fun(bool,fun(bool,bool)) (Q:fun('A,bool) (p:fun('A,'A) x:'A))) (Q:fun('A,bool) x:'A)))))) (#permutation:fun(fun('A,'A),bool) (\i:'A. (((#COND:fun(bool,fun('A,fun('A,'A))) (Q:fun('A,bool) i:'A)) (p:fun('A,'A) i:'A)) i:'A))))))))
      #|PERMUTES_INDUCT =  |- (#forall:fun(fun(fun(fun('A,'A),bool),bool),bool) (\P:fun(fun('A,'A),bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) (P:fun(fun('A,'A),bool) #I:fun('A,'A))) (#forall:fun(fun('A,bool),bool) (\a:'A. (#forall:fun(fun('A,bool),bool) (\b:'A. (#forall:fun(fun(fun('A,'A),bool),bool) (\p:fun('A,'A). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) a:'A) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) b:'A) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) (P:fun(fun('A,'A),bool) p:fun('A,'A))) (#permutation:fun(fun('A,'A),bool) p:fun('A,'A)))))) (P:fun(fun('A,'A),bool) ((#o:fun(fun('A,'A),fun(fun('A,'A),fun('A,'A))) (#swap:fun(prod('A,'A),fun('A,'A)) ((#,:fun('A,fun('A,prod('A,'A))) a:'A) b:'A))) p:fun('A,'A))))))))))))) (#forall:fun(fun(fun('A,'A),bool),bool) (\p:fun('A,'A). ((#==>:fun(bool,fun(bool,bool)) ((#permutes:fun(fun('A,'A),fun(fun('A,bool),bool)) p:fun('A,'A)) s:fun('A,bool))) (P:fun(fun('A,'A),bool) p:fun('A,'A))))))))))
      #|PERMUTES_INDUCT_STRONG =  |- (#forall:fun(fun(fun(fun('A,'A),bool),bool),bool) (\P:fun(fun('A,'A),bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) (P:fun(fun('A,'A),bool) #I:fun('A,'A))) (#forall:fun(fun('A,bool),bool) (\a:'A. (#forall:fun(fun('A,bool),bool) (\b:'A. (#forall:fun(fun(fun('A,'A),bool),bool) (\p:fun('A,'A). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) a:'A) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) b:'A) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) a:'A) b:'A))) ((#/\:fun(bool,fun(bool,bool)) (P:fun(fun('A,'A),bool) p:fun('A,'A))) ((#permutes:fun(fun('A,'A),fun(fun('A,bool),bool)) p:fun('A,'A)) s:fun('A,bool))))))) (P:fun(fun('A,'A),bool) ((#o:fun(fun('A,'A),fun(fun('A,'A),fun('A,'A))) (#swap:fun(prod('A,'A),fun('A,'A)) ((#,:fun('A,fun('A,prod('A,'A))) a:'A) b:'A))) p:fun('A,'A))))))))))))) (#forall:fun(fun(fun('A,'A),bool),bool) (\p:fun('A,'A). ((#==>:fun(bool,fun(bool,bool)) ((#permutes:fun(fun('A,'A),fun(fun('A,bool),bool)) p:fun('A,'A)) s:fun('A,bool))) (P:fun(fun('A,'A),bool) p:fun('A,'A))))))))))
      #|sign =  |- (#forall:fun(fun(fun('?61,'?61),bool),bool) (\p:fun('?61,'?61). ((#=:fun(real,fun(real,bool)) (#sign:fun(fun('?61,'?61),real) p:fun('?61,'?61))) (((#COND:fun(bool,fun(real,fun(real,real))) (#evenperm:fun(fun('?61,'?61),bool) p:fun('?61,'?61))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#real_neg:fun(real,real) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))
      #|SIGN_NZ =  |- (#forall:fun(fun(fun('?62,'?62),bool),bool) (\p:fun('?62,'?62). (#~:fun(bool,bool) ((#=:fun(real,fun(real,bool)) (#sign:fun(fun('?62,'?62),real) p:fun('?62,'?62))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))))
      #|SIGN_I =  |- ((#=:fun(real,fun(real,bool)) (#sign:fun(fun('?63,'?63),real) #I:fun('?63,'?63))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))
      #|SIGN_ID =  |- ((#=:fun(real,fun(real,bool)) (#sign:fun(fun('A,'A),real) (\x:'A. x:'A))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))
      #|SIGN_INVERSE =  |- (#forall:fun(fun(fun('?64,'?64),bool),bool) (\p:fun('?64,'?64). ((#==>:fun(bool,fun(bool,bool)) (#permutation:fun(fun('?64,'?64),bool) p:fun('?64,'?64))) ((#=:fun(real,fun(real,bool)) (#sign:fun(fun('?64,'?64),real) (#inverse:fun(fun('?64,'?64),fun('?64,'?64)) p:fun('?64,'?64)))) (#sign:fun(fun('?64,'?64),real) p:fun('?64,'?64))))))
      #|SIGN_COMPOSE =  |- (#forall:fun(fun(fun('?65,'?65),bool),bool) (\p:fun('?65,'?65). (#forall:fun(fun(fun('?65,'?65),bool),bool) (\q:fun('?65,'?65). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#permutation:fun(fun('?65,'?65),bool) p:fun('?65,'?65))) (#permutation:fun(fun('?65,'?65),bool) q:fun('?65,'?65)))) ((#=:fun(real,fun(real,bool)) (#sign:fun(fun('?65,'?65),real) ((#o:fun(fun('?65,'?65),fun(fun('?65,'?65),fun('?65,'?65))) p:fun('?65,'?65)) q:fun('?65,'?65)))) ((#real_mul:fun(real,fun(real,real)) (#sign:fun(fun('?65,'?65),real) p:fun('?65,'?65))) (#sign:fun(fun('?65,'?65),real) q:fun('?65,'?65)))))))))
      #|SIGN_SWAP =  |- (#forall:fun(fun('?66,bool),bool) (\a:'?66. (#forall:fun(fun('?66,bool),bool) (\b:'?66. ((#=:fun(real,fun(real,bool)) (#sign:fun(fun('?66,'?66),real) (#swap:fun(prod('?66,'?66),fun('?66,'?66)) ((#,:fun('?66,fun('?66,prod('?66,'?66))) a:'?66) b:'?66)))) (((#COND:fun(bool,fun(real,fun(real,real))) ((#=:fun('?66,fun('?66,bool)) a:'?66) b:'?66)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#real_neg:fun(real,real) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))
      #|SIGN_IDEMPOTENT =  |- (#forall:fun(fun(fun('?67,'?67),bool),bool) (\p:fun('?67,'?67). ((#=:fun(real,fun(real,bool)) ((#real_mul:fun(real,fun(real,real)) (#sign:fun(fun('?67,'?67),real) p:fun('?67,'?67))) (#sign:fun(fun('?67,'?67),real) p:fun('?67,'?67)))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))
      #|REAL_ABS_SIGN =  |- (#forall:fun(fun(fun('?68,'?68),bool),bool) (\p:fun('?68,'?68). ((#=:fun(real,fun(real,bool)) (#real_abs:fun(real,real) (#sign:fun(fun('?68,'?68),real) p:fun('?68,'?68)))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))
      #|REAL_SGN_SIGN =  |- (#forall:fun(fun(fun('A,'A),bool),bool) (\p:fun('A,'A). ((#=:fun(real,fun(real,bool)) (#real_sgn:fun(real,real) (#sign:fun(fun('A,'A),real) p:fun('A,'A)))) (#sign:fun(fun('A,'A),real) p:fun('A,'A)))))
      #|EVENPERM_TRANSFER =  |- (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,'A),bool),bool) (\p:fun('A,'A). (#forall:fun(fun(fun('B,'B),bool),bool) (\q:fun('B,'B). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('A,bool),bool) (\y:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) y:'A) s:fun('A,bool))) ((#=:fun('B,fun('B,bool)) (f:fun('A,'B) x:'A)) (f:fun('A,'B) y:'A))))) ((#=:fun('A,fun('A,bool)) x:'A) y:'A))))))) ((#/\:fun(bool,fun(bool,bool)) ((#permutes:fun(fun('A,'A),fun(fun('A,bool),bool)) p:fun('A,'A)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) s:fun('A,bool))) ((#=:fun('B,fun('B,bool)) (q:fun('B,'B) (f:fun('A,'B) x:'A))) (f:fun('A,'B) (p:fun('A,'A) x:'A))))))) (#forall:fun(fun('B,bool),bool) (\y:'B. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#IN:fun('B,fun(fun('B,bool),bool)) y:'B) ((#IMAGE:fun(fun('A,'B),fun(fun('A,bool),fun('B,bool))) f:fun('A,'B)) s:fun('A,bool))))) ((#=:fun('B,fun('B,bool)) (q:fun('B,'B) y:'B)) y:'B))))))))) ((#=:fun(bool,fun(bool,bool)) (#evenperm:fun(fun('B,'B),bool) q:fun('B,'B))) (#evenperm:fun(fun('A,'A),bool) p:fun('A,'A))))))))))))
      #|SIGN_TRANSFER =  |- (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,'A),bool),bool) (\p:fun('A,'A). (#forall:fun(fun(fun('B,'B),bool),bool) (\q:fun('B,'B). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('A,bool),bool) (\y:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) y:'A) s:fun('A,bool))) ((#=:fun('B,fun('B,bool)) (f:fun('A,'B) x:'A)) (f:fun('A,'B) y:'A))))) ((#=:fun('A,fun('A,bool)) x:'A) y:'A))))))) ((#/\:fun(bool,fun(bool,bool)) ((#permutes:fun(fun('A,'A),fun(fun('A,bool),bool)) p:fun('A,'A)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) s:fun('A,bool))) ((#=:fun('B,fun('B,bool)) (q:fun('B,'B) (f:fun('A,'B) x:'A))) (f:fun('A,'B) (p:fun('A,'A) x:'A))))))) (#forall:fun(fun('B,bool),bool) (\y:'B. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#IN:fun('B,fun(fun('B,bool),bool)) y:'B) ((#IMAGE:fun(fun('A,'B),fun(fun('A,bool),fun('B,bool))) f:fun('A,'B)) s:fun('A,bool))))) ((#=:fun('B,fun('B,bool)) (q:fun('B,'B) y:'B)) y:'B))))))))) ((#=:fun(real,fun(real,bool)) (#sign:fun(fun('B,'B),real) q:fun('B,'B))) (#sign:fun(fun('A,'A),real) p:fun('A,'A))))))))))))
      #|SIGN_CARTESIAN_PRODUCT =  |- (#forall:fun(fun(fun('A,'A),bool),bool) (\p:fun('A,'A). (#forall:fun(fun(fun('B,'B),bool),bool) (\q:fun('B,'B). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('B,bool),bool),bool) (\t:fun('B,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('B,bool),bool) t:fun('B,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#permutes:fun(fun('A,'A),fun(fun('A,bool),bool)) p:fun('A,'A)) s:fun('A,bool))) ((#permutes:fun(fun('B,'B),fun(fun('B,bool),bool)) q:fun('B,'B)) t:fun('B,bool)))))) ((#=:fun(real,fun(real,bool)) (#sign:fun(fun(prod('A,'B),prod('A,'B)),real) (#GABS:fun(fun(fun(prod('A,'B),prod('A,'B)),bool),fun(prod('A,'B),prod('A,'B))) (\f:fun(prod('A,'B),prod('A,'B)). (#forall:fun(fun('A,bool),bool) (\i:'A. (#forall:fun(fun('B,bool),bool) (\j:'B. ((#GEQ:fun(prod('A,'B),fun(prod('A,'B),bool)) (f:fun(prod('A,'B),prod('A,'B)) ((#,:fun('A,fun('B,prod('A,'B))) i:'A) j:'B))) (((#COND:fun(bool,fun(prod('A,'B),fun(prod('A,'B),prod('A,'B)))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) i:'A) s:fun('A,bool))) ((#IN:fun('B,fun(fun('B,bool),bool)) j:'B) t:fun('B,bool)))) ((#,:fun('A,fun('B,prod('A,'B))) (p:fun('A,'A) i:'A)) (q:fun('B,'B) j:'B))) ((#,:fun('A,fun('B,prod('A,'B))) i:'A) j:'B))))))))))) ((#real_mul:fun(real,fun(real,real)) ((#real_pow:fun(real,fun(num,real)) (#sign:fun(fun('A,'A),real) p:fun('A,'A))) (#CARD:fun(fun('B,bool),num) t:fun('B,bool)))) ((#real_pow:fun(real,fun(num,real)) (#sign:fun(fun('B,'B),real) q:fun('B,'B))) (#CARD:fun(fun('A,bool),num) s:fun('A,bool))))))))))))))
      #|PERMUTES_NUMSET_LE =  |- (#forall:fun(fun(fun(num,num),bool),bool) (\p:fun(num,num). (#forall:fun(fun(fun(num,bool),bool),bool) (\s:fun(num,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#permutes:fun(fun(num,num),fun(fun(num,bool),bool)) p:fun(num,num)) s:fun(num,bool))) (#forall:fun(fun(num,bool),bool) (\i:num. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(num,fun(fun(num,bool),bool)) i:num) s:fun(num,bool))) ((#<=:fun(num,fun(num,bool)) (p:fun(num,num) i:num)) i:num)))))) ((#=:fun(fun(num,num),fun(fun(num,num),bool)) p:fun(num,num)) #I:fun(num,num)))))))
      #|PERMUTES_NUMSET_GE =  |- (#forall:fun(fun(fun(num,num),bool),bool) (\p:fun(num,num). (#forall:fun(fun(fun(num,bool),bool),bool) (\s:fun(num,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#permutes:fun(fun(num,num),fun(fun(num,bool),bool)) p:fun(num,num)) s:fun(num,bool))) (#forall:fun(fun(num,bool),bool) (\i:num. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(num,fun(fun(num,bool),bool)) i:num) s:fun(num,bool))) ((#<=:fun(num,fun(num,bool)) i:num) (p:fun(num,num) i:num))))))) ((#=:fun(fun(num,num),fun(fun(num,num),bool)) p:fun(num,num)) #I:fun(num,num)))))))
      #|IMAGE_INVERSE_PERMUTATIONS =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#=:fun(fun(fun('A,'A),bool),fun(fun(fun('A,'A),bool),bool)) (#GSPEC:fun(fun(fun('A,'A),bool),fun(fun('A,'A),bool)) (\GEN%PVAR%12:fun('A,'A). (#?:fun(fun(fun('A,'A),bool),bool) (\p:fun('A,'A). (((#SETSPEC:fun(fun('A,'A),fun(bool,fun(fun('A,'A),bool))) GEN%PVAR%12:fun('A,'A)) ((#permutes:fun(fun('A,'A),fun(fun('A,bool),bool)) p:fun('A,'A)) s:fun('A,bool))) (#inverse:fun(fun('A,'A),fun('A,'A)) p:fun('A,'A)))))))) (#GSPEC:fun(fun(fun('A,'A),bool),fun(fun('A,'A),bool)) (\GEN%PVAR%13:fun('A,'A). (#?:fun(fun(fun('A,'A),bool),bool) (\p:fun('A,'A). (((#SETSPEC:fun(fun('A,'A),fun(bool,fun(fun('A,'A),bool))) GEN%PVAR%13:fun('A,'A)) ((#permutes:fun(fun('A,'A),fun(fun('A,bool),bool)) p:fun('A,'A)) s:fun('A,bool))) p:fun('A,'A)))))))))
      #|IMAGE_COMPOSE_PERMUTATIONS_L =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,'A),bool),bool) (\q:fun('A,'A). ((#==>:fun(bool,fun(bool,bool)) ((#permutes:fun(fun('A,'A),fun(fun('A,bool),bool)) q:fun('A,'A)) s:fun('A,bool))) ((#=:fun(fun(fun('A,'A),bool),fun(fun(fun('A,'A),bool),bool)) (#GSPEC:fun(fun(fun('A,'A),bool),fun(fun('A,'A),bool)) (\GEN%PVAR%14:fun('A,'A). (#?:fun(fun(fun('A,'A),bool),bool) (\p:fun('A,'A). (((#SETSPEC:fun(fun('A,'A),fun(bool,fun(fun('A,'A),bool))) GEN%PVAR%14:fun('A,'A)) ((#permutes:fun(fun('A,'A),fun(fun('A,bool),bool)) p:fun('A,'A)) s:fun('A,bool))) ((#o:fun(fun('A,'A),fun(fun('A,'A),fun('A,'A))) q:fun('A,'A)) p:fun('A,'A)))))))) (#GSPEC:fun(fun(fun('A,'A),bool),fun(fun('A,'A),bool)) (\GEN%PVAR%15:fun('A,'A). (#?:fun(fun(fun('A,'A),bool),bool) (\p:fun('A,'A). (((#SETSPEC:fun(fun('A,'A),fun(bool,fun(fun('A,'A),bool))) GEN%PVAR%15:fun('A,'A)) ((#permutes:fun(fun('A,'A),fun(fun('A,bool),bool)) p:fun('A,'A)) s:fun('A,bool))) p:fun('A,'A))))))))))))
      #|IMAGE_COMPOSE_PERMUTATIONS_R =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,'A),bool),bool) (\q:fun('A,'A). ((#==>:fun(bool,fun(bool,bool)) ((#permutes:fun(fun('A,'A),fun(fun('A,bool),bool)) q:fun('A,'A)) s:fun('A,bool))) ((#=:fun(fun(fun('A,'A),bool),fun(fun(fun('A,'A),bool),bool)) (#GSPEC:fun(fun(fun('A,'A),bool),fun(fun('A,'A),bool)) (\GEN%PVAR%16:fun('A,'A). (#?:fun(fun(fun('A,'A),bool),bool) (\p:fun('A,'A). (((#SETSPEC:fun(fun('A,'A),fun(bool,fun(fun('A,'A),bool))) GEN%PVAR%16:fun('A,'A)) ((#permutes:fun(fun('A,'A),fun(fun('A,bool),bool)) p:fun('A,'A)) s:fun('A,bool))) ((#o:fun(fun('A,'A),fun(fun('A,'A),fun('A,'A))) p:fun('A,'A)) q:fun('A,'A)))))))) (#GSPEC:fun(fun(fun('A,'A),bool),fun(fun('A,'A),bool)) (\GEN%PVAR%17:fun('A,'A). (#?:fun(fun(fun('A,'A),bool),bool) (\p:fun('A,'A). (((#SETSPEC:fun(fun('A,'A),fun(bool,fun(fun('A,'A),bool))) GEN%PVAR%17:fun('A,'A)) ((#permutes:fun(fun('A,'A),fun(fun('A,bool),bool)) p:fun('A,'A)) s:fun('A,bool))) p:fun('A,'A))))))))))))
      #|PERMUTES_IN_NUMSEG =  |- (#forall:fun(fun(fun(num,num),bool),bool) (\p:fun(num,num). (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(num,bool),bool) (\i:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#permutes:fun(fun(num,num),fun(fun(num,bool),bool)) p:fun(num,num)) ((#..:fun(num,fun(num,fun(num,bool))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) n:num))) ((#IN:fun(num,fun(fun(num,bool),bool)) i:num) ((#..:fun(num,fun(num,fun(num,bool))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) n:num)))) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) (p:fun(num,num) i:num))) ((#<=:fun(num,fun(num,bool)) (p:fun(num,num) i:num)) n:num)))))))))
      #|SUM_PERMUTATIONS_INVERSE =  |- (#forall:fun(fun(fun(fun(num,num),real),bool),bool) (\f:fun(fun(num,num),real). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(real,fun(real,bool)) ((#sum:fun(fun(fun(num,num),bool),fun(fun(fun(num,num),real),real)) (#GSPEC:fun(fun(fun(num,num),bool),fun(fun(num,num),bool)) (\GEN%PVAR%18:fun(num,num). (#?:fun(fun(fun(num,num),bool),bool) (\p:fun(num,num). (((#SETSPEC:fun(fun(num,num),fun(bool,fun(fun(num,num),bool))) GEN%PVAR%18:fun(num,num)) ((#permutes:fun(fun(num,num),fun(fun(num,bool),bool)) p:fun(num,num)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num))) p:fun(num,num))))))) f:fun(fun(num,num),real))) ((#sum:fun(fun(fun(num,num),bool),fun(fun(fun(num,num),real),real)) (#GSPEC:fun(fun(fun(num,num),bool),fun(fun(num,num),bool)) (\GEN%PVAR%19:fun(num,num). (#?:fun(fun(fun(num,num),bool),bool) (\p:fun(num,num). (((#SETSPEC:fun(fun(num,num),fun(bool,fun(fun(num,num),bool))) GEN%PVAR%19:fun(num,num)) ((#permutes:fun(fun(num,num),fun(fun(num,bool),bool)) p:fun(num,num)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num))) p:fun(num,num))))))) (\p:fun(num,num). (f:fun(fun(num,num),real) (#inverse:fun(fun(num,num),fun(num,num)) p:fun(num,num))))))))))))
      #|SUM_PERMUTATIONS_COMPOSE_L =  |- (#forall:fun(fun(fun(fun(num,num),real),bool),bool) (\f:fun(fun(num,num),real). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(fun(num,num),bool),bool) (\q:fun(num,num). ((#==>:fun(bool,fun(bool,bool)) ((#permutes:fun(fun(num,num),fun(fun(num,bool),bool)) q:fun(num,num)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num))) ((#=:fun(real,fun(real,bool)) ((#sum:fun(fun(fun(num,num),bool),fun(fun(fun(num,num),real),real)) (#GSPEC:fun(fun(fun(num,num),bool),fun(fun(num,num),bool)) (\GEN%PVAR%20:fun(num,num). (#?:fun(fun(fun(num,num),bool),bool) (\p:fun(num,num). (((#SETSPEC:fun(fun(num,num),fun(bool,fun(fun(num,num),bool))) GEN%PVAR%20:fun(num,num)) ((#permutes:fun(fun(num,num),fun(fun(num,bool),bool)) p:fun(num,num)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num))) p:fun(num,num))))))) f:fun(fun(num,num),real))) ((#sum:fun(fun(fun(num,num),bool),fun(fun(fun(num,num),real),real)) (#GSPEC:fun(fun(fun(num,num),bool),fun(fun(num,num),bool)) (\GEN%PVAR%21:fun(num,num). (#?:fun(fun(fun(num,num),bool),bool) (\p:fun(num,num). (((#SETSPEC:fun(fun(num,num),fun(bool,fun(fun(num,num),bool))) GEN%PVAR%21:fun(num,num)) ((#permutes:fun(fun(num,num),fun(fun(num,bool),bool)) p:fun(num,num)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num))) p:fun(num,num))))))) (\p:fun(num,num). (f:fun(fun(num,num),real) ((#o:fun(fun(num,num),fun(fun(num,num),fun(num,num))) q:fun(num,num)) p:fun(num,num)))))))))))))))
      #|SUM_PERMUTATIONS_COMPOSE_R =  |- (#forall:fun(fun(fun(fun(num,num),real),bool),bool) (\f:fun(fun(num,num),real). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(fun(num,num),bool),bool) (\q:fun(num,num). ((#==>:fun(bool,fun(bool,bool)) ((#permutes:fun(fun(num,num),fun(fun(num,bool),bool)) q:fun(num,num)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num))) ((#=:fun(real,fun(real,bool)) ((#sum:fun(fun(fun(num,num),bool),fun(fun(fun(num,num),real),real)) (#GSPEC:fun(fun(fun(num,num),bool),fun(fun(num,num),bool)) (\GEN%PVAR%22:fun(num,num). (#?:fun(fun(fun(num,num),bool),bool) (\p:fun(num,num). (((#SETSPEC:fun(fun(num,num),fun(bool,fun(fun(num,num),bool))) GEN%PVAR%22:fun(num,num)) ((#permutes:fun(fun(num,num),fun(fun(num,bool),bool)) p:fun(num,num)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num))) p:fun(num,num))))))) f:fun(fun(num,num),real))) ((#sum:fun(fun(fun(num,num),bool),fun(fun(fun(num,num),real),real)) (#GSPEC:fun(fun(fun(num,num),bool),fun(fun(num,num),bool)) (\GEN%PVAR%23:fun(num,num). (#?:fun(fun(fun(num,num),bool),bool) (\p:fun(num,num). (((#SETSPEC:fun(fun(num,num),fun(bool,fun(fun(num,num),bool))) GEN%PVAR%23:fun(num,num)) ((#permutes:fun(fun(num,num),fun(fun(num,bool),bool)) p:fun(num,num)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num))) p:fun(num,num))))))) (\p:fun(num,num). (f:fun(fun(num,num),real) ((#o:fun(fun(num,num),fun(fun(num,num),fun(num,num))) p:fun(num,num)) q:fun(num,num)))))))))))))))
      #|CARD_EVEN_PERMUTATIONS =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) s:fun('A,bool))) ((#<=:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#CARD:fun(fun('A,bool),num) s:fun('A,bool))))) ((#=:fun(num,fun(num,bool)) ((#*:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#CARD:fun(fun(fun('A,'A),bool),num) (#GSPEC:fun(fun(fun('A,'A),bool),fun(fun('A,'A),bool)) (\GEN%PVAR%24:fun('A,'A). (#?:fun(fun(fun('A,'A),bool),bool) (\p:fun('A,'A). (((#SETSPEC:fun(fun('A,'A),fun(bool,fun(fun('A,'A),bool))) GEN%PVAR%24:fun('A,'A)) ((#/\:fun(bool,fun(bool,bool)) ((#permutes:fun(fun('A,'A),fun(fun('A,bool),bool)) p:fun('A,'A)) s:fun('A,bool))) (#evenperm:fun(fun('A,'A),bool) p:fun('A,'A)))) p:fun('A,'A))))))))) (#FACT:fun(num,num) (#CARD:fun(fun('A,bool),num) s:fun('A,bool)))))))
      #|PERMUTES_INVOLUTION =  |- (#forall:fun(fun(fun('A,'A),bool),bool) (\p:fun('A,'A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#=:fun('A,fun('A,bool)) (p:fun('A,'A) (p:fun('A,'A) x:'A))) x:'A)))) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) s:fun('A,bool)))) ((#=:fun('A,fun('A,bool)) (p:fun('A,'A) x:'A)) x:'A)))))) ((#permutes:fun(fun('A,'A),fun(fun('A,bool),bool)) p:fun('A,'A)) s:fun('A,bool)))))))
      #|SIGN_INVOLUTION =  |- (#forall:fun(fun(fun('A,'A),bool),bool) (\p:fun('A,'A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#=:fun('A,fun('A,bool)) (p:fun('A,'A) (p:fun('A,'A) x:'A))) x:'A)))) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) s:fun('A,bool)))) ((#=:fun('A,fun('A,bool)) (p:fun('A,'A) x:'A)) x:'A))))))) ((#=:fun(real,fun(real,bool)) (#sign:fun(fun('A,'A),real) p:fun('A,'A))) ((#real_pow:fun(real,fun(num,real)) (#real_neg:fun(real,real) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#DIV:fun(num,fun(num,num)) (#CARD:fun(fun('A,bool),num) (#GSPEC:fun(fun('A,bool),fun('A,bool)) (\GEN%PVAR%25:'A. (#?:fun(fun('A,bool),bool) (\x:'A. (((#SETSPEC:fun('A,fun(bool,fun('A,bool))) GEN%PVAR%25:'A) (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) (p:fun('A,'A) x:'A)) x:'A))) x:'A))))))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))))
      #|PERMUTES_CYCLIC =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#permutes:fun(fun(num,num),fun(fun(num,bool),bool)) (\i:num. (((#COND:fun(bool,fun(num,fun(num,num))) ((#<:fun(num,fun(num,bool)) i:num) n:num)) ((#MOD:fun(num,fun(num,num)) ((#+:fun(num,fun(num,num)) i:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) n:num)) i:num))) (#GSPEC:fun(fun(num,bool),fun(num,bool)) (\GEN%PVAR%26:num. (#?:fun(fun(num,bool),bool) (\i:num. (((#SETSPEC:fun(num,fun(bool,fun(num,bool))) GEN%PVAR%26:num) ((#<:fun(num,fun(num,bool)) i:num) n:num)) i:num))))))))
      #|PERMUTES_CYCLIC_N =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(num,bool),bool) (\k:num. ((#permutes:fun(fun(num,num),fun(fun(num,bool),bool)) (\i:num. (((#COND:fun(bool,fun(num,fun(num,num))) ((#<:fun(num,fun(num,bool)) i:num) n:num)) ((#MOD:fun(num,fun(num,num)) ((#+:fun(num,fun(num,num)) i:num) k:num)) n:num)) i:num))) (#GSPEC:fun(fun(num,bool),fun(num,bool)) (\GEN%PVAR%27:num. (#?:fun(fun(num,bool),bool) (\i:num. (((#SETSPEC:fun(num,fun(bool,fun(num,bool))) GEN%PVAR%27:num) ((#<:fun(num,fun(num,bool)) i:num) n:num)) i:num))))))))))
      #|PERMUTATION_CYCLIC =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#permutation:fun(fun(num,num),bool) (\i:num. (((#COND:fun(bool,fun(num,fun(num,num))) ((#<:fun(num,fun(num,bool)) i:num) n:num)) ((#MOD:fun(num,fun(num,num)) ((#+:fun(num,fun(num,num)) i:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) n:num)) i:num)))))
      #|PERMUTATION_CYCLIC_N =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(num,bool),bool) (\k:num. (#permutation:fun(fun(num,num),bool) (\i:num. (((#COND:fun(bool,fun(num,fun(num,num))) ((#<:fun(num,fun(num,bool)) i:num) n:num)) ((#MOD:fun(num,fun(num,num)) ((#+:fun(num,fun(num,num)) i:num) k:num)) n:num)) i:num)))))))
      #|EVENPERM_CYCLIC =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) (#evenperm:fun(fun(num,num),bool) (\i:num. (((#COND:fun(bool,fun(num,fun(num,num))) ((#<:fun(num,fun(num,bool)) i:num) n:num)) ((#MOD:fun(num,fun(num,num)) ((#+:fun(num,fun(num,num)) i:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) n:num)) i:num)))) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) #_0:num))) (#ODD:fun(num,bool) n:num)))))
      #|EVENPERM_CYCLIC_N =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(num,bool),bool) (\k:num. ((#=:fun(bool,fun(bool,bool)) (#evenperm:fun(fun(num,num),bool) (\i:num. (((#COND:fun(bool,fun(num,fun(num,num))) ((#<:fun(num,fun(num,bool)) i:num) n:num)) ((#MOD:fun(num,fun(num,num)) ((#+:fun(num,fun(num,num)) i:num) k:num)) n:num)) i:num)))) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) #_0:num))) ((#\/:fun(bool,fun(bool,bool)) (#ODD:fun(num,bool) n:num)) (#EVEN:fun(num,bool) k:num))))))))
      #|SIGN_CYCLIC =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(real,fun(real,bool)) (#sign:fun(fun(num,num),real) (\i:num. (((#COND:fun(bool,fun(num,fun(num,num))) ((#<:fun(num,fun(num,bool)) i:num) n:num)) ((#MOD:fun(num,fun(num,num)) ((#+:fun(num,fun(num,num)) i:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) n:num)) i:num)))) ((#real_pow:fun(real,fun(num,real)) (#real_neg:fun(real,real) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#-:fun(num,fun(num,num)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))
      #|SIGN_CYCLIC_N =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(num,bool),bool) (\k:num. ((#=:fun(real,fun(real,bool)) (#sign:fun(fun(num,num),real) (\i:num. (((#COND:fun(bool,fun(num,fun(num,num))) ((#<:fun(num,fun(num,bool)) i:num) n:num)) ((#MOD:fun(num,fun(num,num)) ((#+:fun(num,fun(num,num)) i:num) k:num)) n:num)) i:num)))) ((#real_pow:fun(real,fun(num,real)) (#real_neg:fun(real,real) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#*:fun(num,fun(num,num)) k:num) ((#-:fun(num,fun(num,num)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))
      #|SUM_OVER_PERMUTATIONS_INSERT =  |- (#forall:fun(fun(fun(fun('A,'A),real),bool),bool) (\f:fun(fun('A,'A),real). (#forall:fun(fun('A,bool),bool) (\a:'A. (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) s:fun('A,bool))) (#~:fun(bool,bool) ((#IN:fun('A,fun(fun('A,bool),bool)) a:'A) s:fun('A,bool))))) ((#=:fun(real,fun(real,bool)) ((#sum:fun(fun(fun('A,'A),bool),fun(fun(fun('A,'A),real),real)) (#GSPEC:fun(fun(fun('A,'A),bool),fun(fun('A,'A),bool)) (\GEN%PVAR%28:fun('A,'A). (#?:fun(fun(fun('A,'A),bool),bool) (\p:fun('A,'A). (((#SETSPEC:fun(fun('A,'A),fun(bool,fun(fun('A,'A),bool))) GEN%PVAR%28:fun('A,'A)) ((#permutes:fun(fun('A,'A),fun(fun('A,bool),bool)) p:fun('A,'A)) ((#INSERT:fun('A,fun(fun('A,bool),fun('A,bool))) a:'A) s:fun('A,bool)))) p:fun('A,'A))))))) f:fun(fun('A,'A),real))) ((#sum:fun(fun('A,bool),fun(fun('A,real),real)) ((#INSERT:fun('A,fun(fun('A,bool),fun('A,bool))) a:'A) s:fun('A,bool))) (\b:'A. ((#sum:fun(fun(fun('A,'A),bool),fun(fun(fun('A,'A),real),real)) (#GSPEC:fun(fun(fun('A,'A),bool),fun(fun('A,'A),bool)) (\GEN%PVAR%29:fun('A,'A). (#?:fun(fun(fun('A,'A),bool),bool) (\p:fun('A,'A). (((#SETSPEC:fun(fun('A,'A),fun(bool,fun(fun('A,'A),bool))) GEN%PVAR%29:fun('A,'A)) ((#permutes:fun(fun('A,'A),fun(fun('A,bool),bool)) p:fun('A,'A)) s:fun('A,bool))) p:fun('A,'A))))))) (\q:fun('A,'A). (f:fun(fun('A,'A),real) ((#o:fun(fun('A,'A),fun(fun('A,'A),fun('A,'A))) (#swap:fun(prod('A,'A),fun('A,'A)) ((#,:fun('A,fun('A,prod('A,'A))) a:'A) b:'A))) q:fun('A,'A)))))))))))))))
      #|SUM_OVER_PERMUTATIONS_NUMSEG =  |- (#forall:fun(fun(fun(fun(num,num),real),bool),bool) (\f:fun(fun(num,num),real). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) m:num) n:num)) ((#=:fun(real,fun(real,bool)) ((#sum:fun(fun(fun(num,num),bool),fun(fun(fun(num,num),real),real)) (#GSPEC:fun(fun(fun(num,num),bool),fun(fun(num,num),bool)) (\GEN%PVAR%30:fun(num,num). (#?:fun(fun(fun(num,num),bool),bool) (\p:fun(num,num). (((#SETSPEC:fun(fun(num,num),fun(bool,fun(fun(num,num),bool))) GEN%PVAR%30:fun(num,num)) ((#permutes:fun(fun(num,num),fun(fun(num,bool),bool)) p:fun(num,num)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num))) p:fun(num,num))))))) f:fun(fun(num,num),real))) ((#sum:fun(fun(num,bool),fun(fun(num,real),real)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) (\i:num. ((#sum:fun(fun(fun(num,num),bool),fun(fun(fun(num,num),real),real)) (#GSPEC:fun(fun(fun(num,num),bool),fun(fun(num,num),bool)) (\GEN%PVAR%31:fun(num,num). (#?:fun(fun(fun(num,num),bool),bool) (\p:fun(num,num). (((#SETSPEC:fun(fun(num,num),fun(bool,fun(fun(num,num),bool))) GEN%PVAR%31:fun(num,num)) ((#permutes:fun(fun(num,num),fun(fun(num,bool),bool)) p:fun(num,num)) ((#..:fun(num,fun(num,fun(num,bool))) ((#+:fun(num,fun(num,num)) m:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) n:num))) p:fun(num,num))))))) (\q:fun(num,num). (f:fun(fun(num,num),real) ((#o:fun(fun(num,num),fun(fun(num,num),fun(num,num))) (#swap:fun(prod(num,num),fun(num,num)) ((#,:fun(num,fun(num,prod(num,num))) m:num) i:num))) q:fun(num,num)))))))))))))))
      #|types = tybit1/1 tybit0/1 finite_prod/2 finite_diff/2 finite_sum/2 cart/2 finite_image/1 int/0 real/0 hreal/0 nadd/0 char/0 list/1 option/1 sum/2 recspace/1 num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = sign evenperm permutation swapseq three_cycle swap inverse permutes superadmissible tailadmissible admissible CASEWISE PCROSS vector mktybit1 _100531 _dest_tybit1 _mk_tybit1 mktybit0 _100512 _dest_tybit0 _mk_tybit0 dest_finite_prod mk_finite_prod dest_finite_diff mk_finite_diff sndcart fstcart pastecart dest_finite_sum mk_finite_sum lambda $ dest_cart mk_cart dest_finite_image finite_index dimindex polynomial_function sum nsum isum product iproduct nproduct iterato iterate support monoidal neutral .. has_sup has_inf inf sup COUNTABLE >_c >=_c =_c <_c <=_c ARBITRARY INTERSECTION_OF UNION_OF pairwise list_of_set set_of_list disjoint_union product_map cartesian_product RESTRICTION EXTENSIONAL ARB CROSS HAS_SIZE CARD ITSET FINREC REST CHOICE BIJ SURJ INJ IMAGE INFINITE FINITE SING DISJOINT PSUBSET SUBSET DELETE DIFF INTERS INTER UNIONS UNION UNIV INSERT EMPTY SETSPEC GSPEC IN real_zpow prime num_lcm num_gcd num_coprime num_mod num_divides num_of_int int_lcm int_gcd int_coprime int_mod int_divides real_mod == rem div int_pow int_min int_max int_sgn int_abs int_mul int_sub int_add int_neg int_of_num int_gt int_ge int_lt int_le real_of_int int_of_real integer DECIMAL sqrt real_sgn real_min real_max real_div real_pow real_abs real_gt real_ge real_lt real_sub real_inv real_le real_mul real_add real_neg real_of_num dest_real mk_real treal_eq treal_inv treal_le treal_mul treal_add treal_neg treal_of_num hreal_inv hreal_le hreal_mul hreal_add hreal_of_num dest_hreal mk_hreal nadd_inv nadd_rinv nadd_mul nadd_add nadd_le nadd_of_num nadd_eq dest_nadd mk_nadd is_nadd dist ASCII _22943 _dest_char _mk_char list_of_seq PAIRWISE ALLPAIRS ZIP ITLIST2 ASSOC FILTER EL MAP2 ALL2 MEM ITLIST EX ALL NULL REPLICATE BUTLAST LAST MAP LENGTH REVERSE APPEND TL HD ISO CONS NIL _dest_list _mk_list SOME NONE _dest_option _mk_option OUTR OUTL INR INL _dest_sum _mk_sum FNIL FCONS CONSTR BOTTOM _dest_rec _mk_rec ZRECSPACE ZBOT ZCONSTR INJP INJF INJA INJN NUMRIGHT NUMLEFT NUMSUM NUMSND NUMFST NUMPAIR MEASURE WF minimal MOD DIV FACT - ODD EVEN MIN MAX > >= < <= EXP * + PRE BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 271
      #|Warning: inventing type variables
      #|counter_tyvar = zz_counter:'?69
      #|counter_genvar = _143776:bool
      #|
    ),
  )
}

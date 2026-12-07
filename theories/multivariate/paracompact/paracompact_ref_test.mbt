// Load-fidelity test for Multivariate/paracompact.ml: replays tools/ocaml_ref/Multivariate_paracompact_ref.ml
// (keep in sync; refresh with tools/ocaml_ref/refresh_ref.py).

///|
using @testkit {stm, sthm}

///|
test "Multivariate/paracompact matches Multivariate/paracompact.ml" {
  @paracompact.load()
  let log = @testkit.Log::new()
  log.capture_reports()
  for
    th in [
      "simp", "theorems", "ind_defs", "class", "trivia", "canon", "meson", "firstorder",
      "metis", "thecops", "quot", "impconv", "pair", "compute", "nums", "recursion",
      "arith", "wf", "calc_num", "normalizer", "grobner", "ind_types", "lists", "realax",
      "calc_int", "realarith", "real", "calc_rat", "int", "sets", "iterate", "cart",
      "define", "Library/wo", "Library/card", "Library/floor", "Multivariate/misc",
      "Library/products", "Library/iter", "Multivariate/metric", "Multivariate/paracompact",
    ] {
    log.show_theory_output(th)
  }
  log.show_theory_trace("Multivariate/paracompact")
  log.capture_stdout()
  // BEGIN generated theorem list
  log.attempt("countably_paracompact_space", () => {
    sthm(@paracompact.thm("countably_paracompact_space"))
  })
  log.attempt("PARACOMPACT_IMP_COUNTABLY_PARACOMPACT_SPACE", () => {
    sthm(@paracompact.thm("PARACOMPACT_IMP_COUNTABLY_PARACOMPACT_SPACE"))
  })
  log.attempt("METRIZABLE_IMP_COUNTABLY_PARACOMPACT_SPACE", () => {
    sthm(@paracompact.thm("METRIZABLE_IMP_COUNTABLY_PARACOMPACT_SPACE"))
  })
  log.attempt("COUNTABLY_PARACOMPACT_IMP_DOWKER", () => {
    sthm(@paracompact.thm("COUNTABLY_PARACOMPACT_IMP_DOWKER"))
  })
  log.attempt("DOWKER_BACKWARD", () => sthm(@paracompact.thm("DOWKER_BACKWARD")))
  log.attempt("NORMAL_COUNTABLY_PARACOMPACT_CHARACTERIZATION", () => {
    sthm(@paracompact.thm("NORMAL_COUNTABLY_PARACOMPACT_CHARACTERIZATION"))
  })
  log.attempt("COUNTABLY_PARACOMPACT_SPACE_CLOSED_SUBSET", () => {
    sthm(@paracompact.thm("COUNTABLY_PARACOMPACT_SPACE_CLOSED_SUBSET"))
  })
  log.attempt("COUNTABLY_PARACOMPACT_SPACE_PRODUCT_COMPACT", () => {
    sthm(@paracompact.thm("COUNTABLY_PARACOMPACT_SPACE_PRODUCT_COMPACT"))
  })
  log.attempt("CLOSED_G_DELTA_IN_SIGMA_LOCALLY_FINITE_BASE", () => {
    sthm(@paracompact.thm("CLOSED_G_DELTA_IN_SIGMA_LOCALLY_FINITE_BASE"))
  })
  log.attempt("URYSOHN_FUNCTION_G_DELTA", () => {
    sthm(@paracompact.thm("URYSOHN_FUNCTION_G_DELTA"))
  })
  log.attempt("OPEN_SIGMA_LF_CLOSURE_COVER", () => {
    sthm(@paracompact.thm("OPEN_SIGMA_LF_CLOSURE_COVER"))
  })
  log.attempt("NORMAL_SPACE_SIGMA_LOCALLY_FINITE_BASE", () => {
    sthm(@paracompact.thm("NORMAL_SPACE_SIGMA_LOCALLY_FINITE_BASE"))
  })
  log.attempt("CLOSED_GDELTA_IN_SIGMA_LF_BASE", () => {
    sthm(@paracompact.thm("CLOSED_GDELTA_IN_SIGMA_LF_BASE"))
  })
  log.attempt("URYSOHN_FUNCTION_CLOSED_GDELTA", () => {
    sthm(@paracompact.thm("URYSOHN_FUNCTION_CLOSED_GDELTA"))
  })
  log.attempt("NAGATA_SMIRNOV_METRIZATION", () => {
    sthm(@paracompact.thm("NAGATA_SMIRNOV_METRIZATION"))
  })
  log.attempt("PARACOMPACT_LOCALLY_METRIZABLE_SIGMA_LF_BASE", () => {
    sthm(@paracompact.thm("PARACOMPACT_LOCALLY_METRIZABLE_SIGMA_LF_BASE"))
  })
  log.attempt("collectionwise_normal_space", () => {
    sthm(@paracompact.thm("collectionwise_normal_space"))
  })
  log.attempt("PARACOMPACT_HAUSDORFF_IMP_COLLECTIONWISE_NORMAL", () => {
    sthm(@paracompact.thm("PARACOMPACT_HAUSDORFF_IMP_COLLECTIONWISE_NORMAL"))
  })
  log.attempt("COLLECTIONWISE_NORMAL_IMP_NORMAL", () => {
    sthm(@paracompact.thm("COLLECTIONWISE_NORMAL_IMP_NORMAL"))
  })
  log.attempt("METRIZABLE_IMP_COLLECTIONWISE_NORMAL", () => {
    sthm(@paracompact.thm("METRIZABLE_IMP_COLLECTIONWISE_NORMAL"))
  })
  log.attempt("COLLECTIONWISE_NORMAL_SPACE_CLOSED_SUBSET", () => {
    sthm(@paracompact.thm("COLLECTIONWISE_NORMAL_SPACE_CLOSED_SUBSET"))
  })
  log.attempt("PARACOMPACT_LOCALLY_METRIZABLE_IMP_METRIZABLE", () => {
    sthm(@paracompact.thm("PARACOMPACT_LOCALLY_METRIZABLE_IMP_METRIZABLE"))
  })
  log.attempt("realcompact_space", () => sthm(@paracompact.thm("realcompact_space")))
  log.attempt("locally_metrizable_space", () => {
    sthm(@paracompact.thm("locally_metrizable_space"))
  })
  log.attempt("SMIRNOV_METRIZATION", () => {
    sthm(@paracompact.thm("SMIRNOV_METRIZATION"))
  })
  log.attempt("SMIRNOV_METRIZATION_SECOND_COUNTABLE", () => {
    sthm(@paracompact.thm("SMIRNOV_METRIZATION_SECOND_COUNTABLE"))
  })
  log.attempt("SHRINK_DISJOINT_LATER", () => {
    sthm(@paracompact.thm("SHRINK_DISJOINT_LATER"))
  })
  log.attempt("SHRINK_SEQUENCE_LOCALLY_FINITE", () => {
    sthm(@paracompact.thm("SHRINK_SEQUENCE_LOCALLY_FINITE"))
  })
  log.attempt("SHRINK_SEQUENCE_COVERS", () => {
    sthm(@paracompact.thm("SHRINK_SEQUENCE_COVERS"))
  })
  log.attempt("LOCALLY_FINITE_LEVEL_UNION_GEN", () => {
    sthm(@paracompact.thm("LOCALLY_FINITE_LEVEL_UNION_GEN"))
  })
  log.attempt("REGULAR_OPEN_COVER_CLOSURE_SHRINK", () => {
    sthm(@paracompact.thm("REGULAR_OPEN_COVER_CLOSURE_SHRINK"))
  })
  log.attempt("POINT_FINITE_CP_CLOSED_IMP_LOCALLY_FINITE", () => {
    sthm(@paracompact.thm("POINT_FINITE_CP_CLOSED_IMP_LOCALLY_FINITE"))
  })
  log.attempt("CLF_OPEN_CLOSURE_IMP_LF_CLOSED", () => {
    sthm(@paracompact.thm("CLF_OPEN_CLOSURE_IMP_LF_CLOSED"))
  })
  log.attempt("CP_INDEXED_CLOSED_COVER", () => {
    sthm(@paracompact.thm("CP_INDEXED_CLOSED_COVER"))
  })
  log.attempt("CP_IMPLIES_NORMAL_SPACE", () => {
    sthm(@paracompact.thm("CP_IMPLIES_NORMAL_SPACE"))
  })
  log.attempt("DOWKER_DISCRETE_EXPANSION", () => {
    sthm(@paracompact.thm("DOWKER_DISCRETE_EXPANSION"))
  })
  log.attempt("CLOSED_REFINEMENT_IMP_PARACOMPACT", () => {
    sthm(@paracompact.thm("CLOSED_REFINEMENT_IMP_PARACOMPACT"))
  })
  log.attempt("MICHAEL_PARACOMPACT", () => {
    sthm(@paracompact.thm("MICHAEL_PARACOMPACT"))
  })
  log.attempt("MICHAEL_PARACOMPACT_EQ", () => {
    sthm(@paracompact.thm("MICHAEL_PARACOMPACT_EQ"))
  })
  log.attempt("PARACOMPACT_SPACE_CLOSED_MAP_IMAGE", () => {
    sthm(@paracompact.thm("PARACOMPACT_SPACE_CLOSED_MAP_IMAGE"))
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
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..12..31..56..solved at 80
      #|0..0..1..2..5..11..27..48..solved at 66
      #|0..0..1..2..7..solved at 12
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..4..12..23..47..81..133..237..458..solved at 479
      #|0..0..2..4..12..23..47..81..133..237..458..solved at 479
      #|0..0..2..4..6..solved at 11
      #|0..0..1..5..10..19..solved at 26
      #|0..0..1..solved at 5
      #|0..0..1..2..6..solved at 11
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..6..13..solved at 19
      #|0..0..1..2..solved at 6
      #|0..0..1..2..6..13..34..106..solved at 120
      #|0..0..1..2..solved at 6
      #|0..0..1..2..6..13..34..106..252..solved at 271
      #|0..0..1..2..solved at 6
      #|0..0..1..2..6..13..solved at 19
      #|0..0..1..2..solved at 6
      #|0..0..1..2..5..9..15..26..42..68..119..208..373..solved at 554
      #|2 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|4 basis elements and 4 critical pairs
      #|5 basis elements and 6 critical pairs
      #|6 basis elements and 7 critical pairs
      #|6 basis elements and 6 critical pairs
      #|7 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|2 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|4 basis elements and 4 critical pairs
      #|5 basis elements and 5 critical pairs
      #|5 basis elements and 4 critical pairs
      #|6 basis elements and 6 critical pairs
      #|6 basis elements and 5 critical pairs
      #|7 basis elements and 7 critical pairs
      #|7 basis elements and 6 critical pairs
      #|7 basis elements and 5 critical pairs
      #|7 basis elements and 4 critical pairs
      #|8 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|0..0..2..solved at 5
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|5 basis elements and 2 critical pairs
      #|6 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|5 basis elements and 2 critical pairs
      #|5 basis elements and 1 critical pairs
      #|5 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|7 basis elements and 8 critical pairs
      #|8 basis elements and 10 critical pairs
      #|9 basis elements and 12 critical pairs
      #|10 basis elements and 16 critical pairs
      #|10 basis elements and 15 critical pairs
      #|11 basis elements and 17 critical pairs
      #|11 basis elements and 16 critical pairs
      #|12 basis elements and 18 critical pairs
      #|12 basis elements and 17 critical pairs
      #|13 basis elements and 20 critical pairs
      #|13 basis elements and 19 critical pairs
      #|13 basis elements and 18 critical pairs
      #|13 basis elements and 17 critical pairs
      #|14 basis elements and 20 critical pairs
      #|14 basis elements and 19 critical pairs
      #|14 basis elements and 18 critical pairs
      #|14 basis elements and 17 critical pairs
      #|15 basis elements and 18 critical pairs
      #|15 basis elements and 17 critical pairs
      #|15 basis elements and 16 critical pairs
      #|15 basis elements and 15 critical pairs
      #|15 basis elements and 14 critical pairs
      #|15 basis elements and 13 critical pairs
      #|15 basis elements and 12 critical pairs
      #|15 basis elements and 11 critical pairs
      #|16 basis elements and 17 critical pairs
      #|16 basis elements and 16 critical pairs
      #|16 basis elements and 15 critical pairs
      #|16 basis elements and 14 critical pairs
      #|16 basis elements and 13 critical pairs
      #|17 basis elements and 16 critical pairs
      #|17 basis elements and 15 critical pairs
      #|17 basis elements and 14 critical pairs
      #|17 basis elements and 13 critical pairs
      #|18 basis elements and 14 critical pairs
      #|18 basis elements and 13 critical pairs
      #|18 basis elements and 12 critical pairs
      #|18 basis elements and 11 critical pairs
      #|18 basis elements and 10 critical pairs
      #|19 basis elements and 14 critical pairs
      #|19 basis elements and 13 critical pairs
      #|19 basis elements and 12 critical pairs
      #|19 basis elements and 11 critical pairs
      #|20 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|5 basis elements and 2 critical pairs
      #|5 basis elements and 1 critical pairs
      #|5 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|7 basis elements and 4 critical pairs
      #|7 basis elements and 3 critical pairs
      #|7 basis elements and 2 critical pairs
      #|7 basis elements and 1 critical pairs
      #|7 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|5 basis elements and 2 critical pairs
      #|5 basis elements and 1 critical pairs
      #|5 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|7 basis elements and 8 critical pairs
      #|8 basis elements and 10 critical pairs
      #|9 basis elements and 12 critical pairs
      #|10 basis elements and 16 critical pairs
      #|10 basis elements and 15 critical pairs
      #|11 basis elements and 17 critical pairs
      #|11 basis elements and 16 critical pairs
      #|12 basis elements and 18 critical pairs
      #|12 basis elements and 17 critical pairs
      #|13 basis elements and 20 critical pairs
      #|13 basis elements and 19 critical pairs
      #|13 basis elements and 18 critical pairs
      #|13 basis elements and 17 critical pairs
      #|14 basis elements and 20 critical pairs
      #|14 basis elements and 19 critical pairs
      #|14 basis elements and 18 critical pairs
      #|14 basis elements and 17 critical pairs
      #|15 basis elements and 18 critical pairs
      #|15 basis elements and 17 critical pairs
      #|15 basis elements and 16 critical pairs
      #|15 basis elements and 15 critical pairs
      #|15 basis elements and 14 critical pairs
      #|15 basis elements and 13 critical pairs
      #|15 basis elements and 12 critical pairs
      #|15 basis elements and 11 critical pairs
      #|16 basis elements and 17 critical pairs
      #|16 basis elements and 16 critical pairs
      #|16 basis elements and 15 critical pairs
      #|16 basis elements and 14 critical pairs
      #|16 basis elements and 13 critical pairs
      #|17 basis elements and 16 critical pairs
      #|17 basis elements and 15 critical pairs
      #|17 basis elements and 14 critical pairs
      #|17 basis elements and 13 critical pairs
      #|18 basis elements and 14 critical pairs
      #|18 basis elements and 13 critical pairs
      #|18 basis elements and 12 critical pairs
      #|18 basis elements and 11 critical pairs
      #|18 basis elements and 10 critical pairs
      #|19 basis elements and 14 critical pairs
      #|19 basis elements and 13 critical pairs
      #|19 basis elements and 12 critical pairs
      #|19 basis elements and 11 critical pairs
      #|20 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|0..0..1..2..6..solved at 11
      #|0..0..1..solved at 4
      #|0..0..2..solved at 5
      #|0..0..2..solved at 6
      #|0..0..1..2..6..solved at 11
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..3..8..17..32..63..114..198..359..solved at 473
      #|0..0..1..3..7..15..solved at 26
      #|0..0..1..3..7..15..31..solved at 47
      #|0..0..0..0..0..4..12..solved at 26
      #|0..0..0..0..0..3..6..9..23..solved at 32
      #|0..0..2..4..solved at 8
      #|0..0..1..2..solved at 6
      #|0..0..0..3..solved at 7
      #|0..0..2..7..17..solved at 22
      #|0..0..1..3..7..solved at 12
      #|0..0..1..2..5..solved at 11
      #|0..0..1..2..solved at 6
      #|0..0..2..4..7..11..solved at 17
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|2 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 1 critical pairs
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..3..solved at 7
      #|0..0..1..2..5..solved at 11
      #|0..0..1..3..8..solved at 13
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..2..6..14..28..59..110..solved at 150
      #|0..0..1..2..solved at 6
      #|0..0..0..0..1..3..5..10..solved at 17
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..5..11..29..60..103..209..392..639..1109..solved at 1593
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|2 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|4 basis elements and 4 critical pairs
      #|5 basis elements and 6 critical pairs
      #|6 basis elements and 7 critical pairs
      #|6 basis elements and 6 critical pairs
      #|7 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|2 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|4 basis elements and 4 critical pairs
      #|5 basis elements and 5 critical pairs
      #|5 basis elements and 4 critical pairs
      #|6 basis elements and 6 critical pairs
      #|6 basis elements and 5 critical pairs
      #|7 basis elements and 7 critical pairs
      #|7 basis elements and 6 critical pairs
      #|7 basis elements and 5 critical pairs
      #|7 basis elements and 4 critical pairs
      #|8 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|2 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|4 basis elements and 4 critical pairs
      #|5 basis elements and 6 critical pairs
      #|6 basis elements and 7 critical pairs
      #|6 basis elements and 6 critical pairs
      #|7 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|2 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|4 basis elements and 4 critical pairs
      #|5 basis elements and 5 critical pairs
      #|5 basis elements and 4 critical pairs
      #|6 basis elements and 6 critical pairs
      #|6 basis elements and 5 critical pairs
      #|7 basis elements and 7 critical pairs
      #|7 basis elements and 6 critical pairs
      #|7 basis elements and 5 critical pairs
      #|7 basis elements and 4 critical pairs
      #|8 basis elements and 0 critical pairs
      #|Generating HOL version of proof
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
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..6..11..solved at 22
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..3..8..25..74..225..solved at 234
      #|0..0..1..2..4..6..8..solved at 14
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 3 critical pairs
      #|4 basis elements and 5 critical pairs
      #|4 basis elements and 4 critical pairs
      #|5 basis elements and 4 critical pairs
      #|5 basis elements and 3 critical pairs
      #|6 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..4..solved at 8
      #|0..0..1..4..solved at 8
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..0..2..5..10..24..54..114..solved at 194
      #|0..0..0..2..5..11..solved at 17
      #|0..0..0..solved at 3
      #|0..0..1..2..solved at 6
      #|0..0..0..solved at 3
      #|0..0..1..2..solved at 6
      #|0..0..0..solved at 3
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..3..7..13..39..85..133..207..solved at 223
      #|0..0..solved at 3
      #|0..0..2..4..6..15..30..53..94..solved at 132
      #|0..0..3..7..13..39..85..133..207..solved at 223
      #|0..0..solved at 3
      #|0..0..2..4..6..15..30..53..95..solved at 134
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..2..solved at 5
      #|0..0..1..solved at 5
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..2..5..9..15..22..29..36..47..58..73..solved at 88
      #|0..0..0..1..2..3..7..11..15..26..37..48..solved at 132
      #|2 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|4 basis elements and 4 critical pairs
      #|5 basis elements and 5 critical pairs
      #|5 basis elements and 4 critical pairs
      #|6 basis elements and 6 critical pairs
      #|6 basis elements and 5 critical pairs
      #|7 basis elements and 7 critical pairs
      #|7 basis elements and 6 critical pairs
      #|7 basis elements and 5 critical pairs
      #|7 basis elements and 4 critical pairs
      #|8 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|2 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|4 basis elements and 4 critical pairs
      #|5 basis elements and 6 critical pairs
      #|6 basis elements and 7 critical pairs
      #|6 basis elements and 6 critical pairs
      #|7 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|2 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|5 basis elements and 5 critical pairs
      #|6 basis elements and 6 critical pairs
      #|6 basis elements and 5 critical pairs
      #|7 basis elements and 8 critical pairs
      #|8 basis elements and 11 critical pairs
      #|9 basis elements and 17 critical pairs
      #|9 basis elements and 16 critical pairs
      #|10 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|2 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|5 basis elements and 5 critical pairs
      #|6 basis elements and 6 critical pairs
      #|6 basis elements and 5 critical pairs
      #|7 basis elements and 8 critical pairs
      #|8 basis elements and 11 critical pairs
      #|9 basis elements and 17 critical pairs
      #|9 basis elements and 16 critical pairs
      #|9 basis elements and 15 critical pairs
      #|10 basis elements and 21 critical pairs
      #|10 basis elements and 20 critical pairs
      #|11 basis elements and 25 critical pairs
      #|11 basis elements and 24 critical pairs
      #|12 basis elements and 28 critical pairs
      #|13 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|2 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|5 basis elements and 2 critical pairs
      #|5 basis elements and 1 critical pairs
      #|5 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|4 basis elements and 1 critical pairs
      #|4 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|7 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|7 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|4 basis elements and 3 critical pairs
      #|5 basis elements and 4 critical pairs
      #|6 basis elements and 6 critical pairs
      #|7 basis elements and 9 critical pairs
      #|7 basis elements and 8 critical pairs
      #|7 basis elements and 7 critical pairs
      #|8 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|4 basis elements and 3 critical pairs
      #|5 basis elements and 4 critical pairs
      #|6 basis elements and 6 critical pairs
      #|7 basis elements and 9 critical pairs
      #|7 basis elements and 8 critical pairs
      #|7 basis elements and 7 critical pairs
      #|7 basis elements and 6 critical pairs
      #|8 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|6 basis elements and 2 critical pairs
      #|6 basis elements and 1 critical pairs
      #|6 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|6 basis elements and 4 critical pairs
      #|6 basis elements and 3 critical pairs
      #|6 basis elements and 2 critical pairs
      #|6 basis elements and 1 critical pairs
      #|6 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|2 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|2 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|6 basis elements and 3 critical pairs
      #|6 basis elements and 2 critical pairs
      #|6 basis elements and 1 critical pairs
      #|6 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|6 basis elements and 5 critical pairs
      #|6 basis elements and 4 critical pairs
      #|6 basis elements and 3 critical pairs
      #|6 basis elements and 2 critical pairs
      #|6 basis elements and 1 critical pairs
      #|6 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|2 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|2 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|6 basis elements and 4 critical pairs
      #|6 basis elements and 3 critical pairs
      #|6 basis elements and 2 critical pairs
      #|6 basis elements and 1 critical pairs
      #|6 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|6 basis elements and 6 critical pairs
      #|6 basis elements and 5 critical pairs
      #|6 basis elements and 4 critical pairs
      #|6 basis elements and 3 critical pairs
      #|6 basis elements and 2 critical pairs
      #|6 basis elements and 1 critical pairs
      #|6 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|2 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|2 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|6 basis elements and 3 critical pairs
      #|6 basis elements and 2 critical pairs
      #|6 basis elements and 1 critical pairs
      #|6 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|6 basis elements and 5 critical pairs
      #|6 basis elements and 4 critical pairs
      #|6 basis elements and 3 critical pairs
      #|6 basis elements and 2 critical pairs
      #|6 basis elements and 1 critical pairs
      #|6 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|2 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|2 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|0..0..2..4..6..8..solved at 20
      #|0..0..2..4..6..8..26..60..100..232..382..solved at 454
      #|0..0..2..4..6..8..26..60..100..232..382..solved at 462
      #|0..0..2..4..6..8..solved at 16
      #|0..0..1..2..3..4..solved at 12
      #|0..0..1..2..3..4..solved at 12
      #|0..0..1..2..3..4..solved at 13
      #|0..0..solved at 2
      #|0..0..1..2..3..7..13..21..33..50..solved at 68
      #|0..0..0..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..1..2..3..7..14..32..54..80..solved at 129
      #|0..0..1..2..3..4..12..20..28..solved at 46
      #|0..0..1..3..7..12..22..solved at 35
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..1..2..6..11..solved at 22
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..2..6..11..solved at 22
      #|0..0..solved at 2
      #|0..0..1..2..6..11..solved at 22
      #|0..0..0..2..4..solved at 9
      #|0..0..1..2..6..12..27..solved at 44
      #|0..0..solved at 2
      #|0..0..1..2..6..12..27..solved at 44
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..2..6..12..solved at 18
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..2..4..11..20..34..61..95..solved at 107
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..3..7..13..25..40..61..96..133..180..238..solved at 266
      #|0..0..1..4..12..27..45..76..120..solved at 160
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..3..10..21..36..53..solved at 69
      #|Warning: inventing type variables
      #|0..0..1..5..13..23..33..51..76..101..132..169..206..solved at 244
      #|Warning: inventing type variables
      #|0..0..1..3..9..19..29..solved at 39
      #|Warning: inventing type variables
      #|0..0..1..4..9..solved at 15
      #|0..0..1..3..9..19..29..solved at 39
      #|Warning: inventing type variables
      #|0..0..1..2..9..16..32..50..solved at 58
      #|0..0..1..3..6..13..27..55..98..solved at 161
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..2..solved at 10
      #|0..0..1..2..solved at 10
      #|0..0..solved at 2
      #|0..0..1..2..solved at 8
      #|0..0..1..2..solved at 8
      #|0..0..solved at 2
      #|0..0..1..2..solved at 10
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 10
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 8
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..4..9..24..45..76..126..solved at 150
      #|0..0..1..4..11..28..50..solved at 70
      #|0..0..1..3..7..18..34..55..85..117..155..212..284..374..543..739..1018..1357..solved at 1481
      #|0..0..1..3..9..19..29..solved at 39
      #|0..0..1..3..5..18..57..112..176..245..314..387..480..581..814..1182..1573..2248..3205..4203..5398..6757..8130..9625..11424..13370..15633..18436..21380..solved at 23834
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..2..7..12..25..44..82..161..338..722..solved at 1281
      #|0..0..0..1..2..3..4..5..6..solved at 13
      #|0..0..0..0..1..8..solved at 27
      #|0..0..1..2..7..13..solved at 31
      #|Warning: inventing type variables
      #|0..0..1..2..5..solved at 11
      #|0..0..1..3..9..23..45..solved at 52
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 7
      #|0..0..1..3..9..20..35..solved at 42
      #|0..0..1..3..7..15..28..47..solved at 55
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..3..11..24..37..solved at 50
      #|0..0..1..3..11..24..37..solved at 48
      #|0..0..1..4..12..22..46..solved at 57
      #|0..0..2..10..35..83..solved at 94
      #|0..0..1..6..25..61..191..solved at 202
      #|0..0..solved at 2
      #|0..0..3..10..solved at 14
      #|0..0..1..2..5..9..15..30..47..76..solved at 122
      #|0..0..0..1..2..3..8..solved at 16
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..4..10..solved at 18
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..4..10..solved at 21
      #|0..0..solved at 2
      #|0..0..2..5..11..26..solved at 51
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..2..4..9..21..solved at 34
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..7..17..32..solved at 41
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..3..8..17..solved at 38
      #|0..0..2..6..13..29..solved at 61
      #|0..0..1..3..8..19..solved at 34
      #|0..0..solved at 2
      #|0..0..1..3..8..19..solved at 34
      #|0..0..3..8..27..74..252..solved at 382
      #|0..0..3..9..31..solved at 57
      #|0..0..4..11..36..98..306..888..solved at 1648
      #|0..0..3..solved at 9
      #|0..0..solved at 2
      #|0..0..3..11..38..solved at 68
      #|0..0..solved at 4
      #|0..0..solved at 5
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..3..10..32..89..solved at 125
      #|0..0..solved at 2
      #|0..0..1..3..6..17..solved at 34
      #|0..0..2..6..10..22..42..67..solved at 74
      #|0..0..1..solved at 5
      #|0..0..1..2..3..4..7..18..29..50..71..solved at 85
      #|0..0..solved at 3
      #|0..0..1..2..3..7..13..21..42..69..105..solved at 159
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..4..11..26..59..123..solved at 143
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..4..11..26..solved at 32
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..0..1..10..19..39..solved at 52
      #|0..0..0..1..10..19..39..solved at 59
      #|0..0..0..1..10..19..39..solved at 59
      #|0..0..0..1..10..19..39..solved at 52
      #|0..0..1..4..9..19..41..75..solved at 84
      #|0..0..1..3..solved at 7
      #|0..0..1..4..solved at 9
      #|0..0..1..solved at 4
      #|0..0..0..1..2..3..solved at 8
      #|0..0..0..2..4..9..21..41..67..106..solved at 121
      #|0..0..0..solved at 3
      #|0..0..1..2..solved at 9
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..3..7..16..31..90..167..273..solved at 297
      #|0..0..2..7..solved at 12
      #|0..0..0..2..4..7..16..25..solved at 32
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..5..11..29..60..103..209..392..639..1109..solved at 1593
      #|0..0..2..4..solved at 8
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..2..7..solved at 12
      #|0..0..solved at 2
      #|0..0..1..11..31..53..125..227..355..647..972..1329..2036..2771..3600..solved at 3688
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..0..0..0..2..4..6..8..10..12..19..26..33..43..53..63..75..87..99..113..127..141..solved at 160
      #|0..0..0..0..0..2..4..6..9..12..15..20..25..30..54..78..102..solved at 121
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..0..0..1..solved at 6
      #|0..0..2..4..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..5..solved at 9
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..4..solved at 9
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..0..1..solved at 5
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..0..2..solved at 6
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
      #|0..0..0..1..solved at 5
      #|0..0..1..2..5..11..18..solved at 25
      #|0..0..1..2..4..7..10..solved at 16
      #|0..0..0..1..2..3..7..12..17..solved at 25
      #|0..0..0..1..solved at 5
      #|0..0..1..2..5..11..18..solved at 25
      #|0..0..1..2..4..7..10..solved at 16
      #|0..0..0..1..2..3..7..12..17..solved at 25
      #|0..0..0..1..solved at 5
      #|0..0..1..2..5..11..18..solved at 25
      #|0..0..1..2..4..7..10..solved at 16
      #|0..0..0..1..2..3..7..12..17..solved at 25
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..1..4..9..18..33..50..73..solved at 82
      #|0..0..solved at 2
      #|0..0..1..2..6..12..solved at 18
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..1..4..9..18..33..50..73..solved at 82
      #|0..0..solved at 2
      #|0..0..1..2..6..12..solved at 18
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..1..4..9..18..33..50..73..solved at 82
      #|0..0..solved at 2
      #|0..0..1..2..6..12..solved at 18
      #|0..0..1..2..7..15..27..solved at 42
      #|0..0..1..solved at 4
      #|0..0..0..1..2..3..solved at 8
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..0..1..2..3..solved at 8
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..3..solved at 7
      #|0..0..1..2..5..solved at 11
      #|0..0..1..2..3..7..14..25..solved at 44
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..5..14..solved at 26
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..0..1..3..5..10..16..22..39..56..77..120..168..solved at 222
      #|0..0..0..0..1..4..7..solved at 13
      #|Warning: inventing type variables
      #|0..0..4..8..12..solved at 19
      #|0..0..4..8..12..solved at 18
      #|0..0..4..8..12..solved at 23
      #|0..0..4..8..12..solved at 20
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..1..2..6..12..22..38..60..94..165..284..solved at 406
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..0..0..0..solved at 12
      #|Warning: inventing type variables
      #|0..0..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..1..2..3..solved at 8
      #|0..0..1..2..3..solved at 8
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..6..solved at 13
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..2..solved at 5
      #|0..0..2..solved at 6
      #|0..0..2..solved at 5
      #|0..0..1..3..solved at 7
      #|0..0..0..1..2..3..6..9..12..19..26..33..51..69..87..121..155..189..263..337..411..710..1059..1458..2107..2971..4050..solved at 5051
      #|0..0..0..1..2..3..6..9..12..19..26..33..51..69..87..121..155..189..263..337..411..710..1059..1458..2104..2962..4032..solved at 4992
      #|0..0..1..3..solved at 7
      #|0..0..1..2..6..12..26..solved at 49
      #|0..0..1..3..5..solved at 10
      #|0..0..0..1..2..3..9..17..31..68..116..solved at 155
      #|0..0..1..2..5..10..20..40..66..143..242..427..solved at 641
      #|0..0..2..4..solved at 8
      #|0..0..2..4..solved at 8
      #|0..0..1..2..5..12..20..solved at 27
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..6..solved at 10
      #|0..0..3..6..solved at 10
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..1..2..6..12..26..solved at 49
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..3..solved at 7
      #|0..0..1..2..5..10..20..40..64..124..189..283..488..758..1235..2037..3006..4677..7536..11913..18411..solved at 24712
      #|0..0..1..2..4..13..23..41..solved at 52
      #|0..0..2..4..8..21..40..67..114..192..275..469..746..1144..1876..2916..4428..6893..10808..16554..solved at 16618
      #|0..0..1..4..8..solved at 15
      #|0..0..solved at 2
      #|0..0..2..4..10..20..40..80..128..257..396..602..1031..1590..2588..solved at 3240
      #|0..0..2..4..8..21..41..71..124..215..315..532..837..1286..2212..3650..solved at 4959
      #|0..0..solved at 2
      #|0..0..2..4..10..20..40..80..128..256..394..600..1030..1590..2588..solved at 3154
      #|0..0..2..4..8..21..40..67..115..199..288..498..793..1213..solved at 1250
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..2..5..12..31..72..136..270..496..921..1706..3164..5657..10613..18945..solved at 33208
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..2..5..12..31..71..132..261..480..895..1673..3118..5575..solved at 5590
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..4..solved at 7
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..4..10..22..49..99..201..365..656..1120..1852..3096..5120..8630..14677..solved at 15315
      #|0..0..solved at 5
      #|0..0..solved at 3
      #|0..0..4..solved at 7
      #|0..0..solved at 5
      #|0..0..solved at 3
      #|0..0..4..11..25..54..112..226..412..731..1262..2100..3503..5855..9821..16518..28428..47421..79051..solved at 79973
      #|0..0..0..1..2..3..12..solved at 22
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..2..4..10..20..40..80..128..264..412..634..1080..1656..2688..solved at 3271
      #|0..0..2..4..8..21..41..71..126..223..332..565..885..1356..solved at 1393
      #|0..0..solved at 2
      #|0..0..2..4..10..20..40..80..128..264..412..634..1080..1656..2688..solved at 3362
      #|0..0..2..4..8..21..42..75..134..236..346..582..909..1402..solved at 1435
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..2..5..12..31..72..136..272..503..936..1740..3227..5923..solved at 5942
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..2..5..12..31..73..140..280..516..952..1760..3252..5965..solved at 5976
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 5
      #|0..0..4..solved at 7
      #|0..0..solved at 3
      #|0..0..solved at 5
      #|0..0..4..10..22..49..99..201..365..656..1120..1852..3096..5120..8630..14677..solved at 15315
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..4..solved at 7
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..4..11..25..54..112..226..412..731..1262..2100..3503..5855..9821..16518..28428..47421..79051..solved at 79973
      #|0..0..2..4..7..16..29..50..83..123..176..249..332..445..solved at 480
      #|0..0..1..3..6..13..24..39..58..solved at 92
      #|0..0..1..2..5..10..21..37..solved at 49
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|4 basis elements and 1 critical pairs
      #|4 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|6 basis elements and 6 critical pairs
      #|7 basis elements and 9 critical pairs
      #|8 basis elements and 11 critical pairs
      #|8 basis elements and 10 critical pairs
      #|9 basis elements and 14 critical pairs
      #|10 basis elements and 15 critical pairs
      #|11 basis elements and 16 critical pairs
      #|11 basis elements and 15 critical pairs
      #|11 basis elements and 14 critical pairs
      #|11 basis elements and 13 critical pairs
      #|12 basis elements and 16 critical pairs
      #|12 basis elements and 15 critical pairs
      #|12 basis elements and 14 critical pairs
      #|12 basis elements and 13 critical pairs
      #|12 basis elements and 12 critical pairs
      #|12 basis elements and 11 critical pairs
      #|12 basis elements and 10 critical pairs
      #|12 basis elements and 9 critical pairs
      #|12 basis elements and 8 critical pairs
      #|12 basis elements and 7 critical pairs
      #|13 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|4 basis elements and 1 critical pairs
      #|4 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|6 basis elements and 6 critical pairs
      #|7 basis elements and 7 critical pairs
      #|7 basis elements and 6 critical pairs
      #|8 basis elements and 9 critical pairs
      #|9 basis elements and 10 critical pairs
      #|9 basis elements and 9 critical pairs
      #|10 basis elements and 10 critical pairs
      #|11 basis elements and 13 critical pairs
      #|11 basis elements and 12 critical pairs
      #|11 basis elements and 11 critical pairs
      #|11 basis elements and 10 critical pairs
      #|12 basis elements and 13 critical pairs
      #|12 basis elements and 12 critical pairs
      #|12 basis elements and 11 critical pairs
      #|13 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..6..12..21..solved at 30
      #|0..0..1..2..6..12..21..solved at 30
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..2..8..18..solved at 25
      #|0..0..0..2..8..18..solved at 25
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..0..2..8..solved at 13
      #|0..0..1..2..7..13..27..43..69..100..155..218..313..426..569..741..973..1239..1595..solved at 1919
      #|0..0..1..3..7..solved at 12
      #|0..0..1..solved at 4
      #|0..0..1..2..3..solved at 8
      #|Warning: inventing type variables
      #|0..0..0..1..2..3..8..solved at 16
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..1..2..5..solved at 11
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..0..0..solved at 4
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..0..2..solved at 6
      #|0..0..0..2..4..8..solved at 15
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
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 5
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..9..18..solved at 52
      #|0..0..10..20..solved at 57
      #|0..0..10..20..solved at 57
      #|0..0..11..22..solved at 62
      #|0..0..1..2..solved at 12
      #|0..0..2..4..solved at 14
      #|0..0..2..4..solved at 14
      #|0..0..2..4..solved at 18
      #|0..0..2..4..58..133..solved at 443
      #|0..0..3..6..127..287..solved at 796
      #|0..0..3..6..79..179..solved at 569
      #|0..0..3..6..87..201..solved at 692
      #|0..0..2..4..58..133..solved at 443
      #|0..0..3..6..127..287..solved at 796
      #|0..0..3..6..79..179..solved at 569
      #|0..0..3..6..87..201..solved at 692
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..6..129..291..solved at 1630
      #|0..0..solved at 2
      #|0..0..4..8..214..477..solved at 2423
      #|0..0..solved at 2
      #|0..0..4..8..158..353..solved at 1944
      #|0..0..solved at 2
      #|0..0..4..8..166..375..solved at 2069
      #|0..0..solved at 2
      #|0..0..3..6..129..291..solved at 1630
      #|0..0..solved at 2
      #|0..0..4..8..214..477..solved at 2424
      #|0..0..solved at 2
      #|0..0..4..8..158..353..solved at 1944
      #|0..0..solved at 2
      #|0..0..4..8..166..375..solved at 2070
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..1..2..solved at 24
      #|0..0..2..4..solved at 28
      #|0..0..2..4..solved at 27
      #|0..0..2..4..solved at 32
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..2..4..solved at 44
      #|0..0..3..6..solved at 49
      #|0..0..3..6..solved at 48
      #|0..0..3..6..solved at 54
      #|0..0..3..6..127..solved at 198
      #|0..0..4..8..212..solved at 376
      #|0..0..4..8..156..solved at 231
      #|0..0..4..8..164..374..solved at 1318
      #|0..0..4..8..212..solved at 291
      #|0..0..5..10..313..solved at 493
      #|0..0..5..10..249..solved at 332
      #|0..0..5..10..257..576..solved at 1876
      #|0..0..4..8..156..solved at 231
      #|0..0..5..10..249..solved at 421
      #|0..0..5..10..185..solved at 264
      #|0..0..5..10..193..436..solved at 1524
      #|0..0..4..8..164..375..solved at 1223
      #|0..0..5..10..257..577..solved at 2988
      #|0..0..5..10..193..437..solved at 1425
      #|0..0..5..10..201..456..3475..solved at 5109
      #|0..0..3..6..127..solved at 207
      #|0..0..4..8..212..solved at 385
      #|0..0..4..8..156..solved at 240
      #|0..0..4..8..164..374..solved at 1348
      #|0..0..4..8..212..solved at 300
      #|0..0..5..10..313..solved at 502
      #|0..0..5..10..249..solved at 341
      #|0..0..5..10..257..576..solved at 1912
      #|0..0..4..8..156..solved at 240
      #|0..0..5..10..249..solved at 430
      #|0..0..5..10..185..solved at 273
      #|0..0..5..10..193..436..solved at 1554
      #|0..0..4..8..164..375..solved at 1247
      #|0..0..5..10..257..577..solved at 3016
      #|0..0..5..10..193..437..solved at 1449
      #|0..0..5..10..201..456..3479..solved at 5148
      #|0..0..solved at 4
      #|0..0..solved at 5
      #|0..0..solved at 5
      #|0..0..solved at 5
      #|0..0..solved at 5
      #|0..0..solved at 6
      #|0..0..solved at 6
      #|0..0..solved at 6
      #|0..0..solved at 5
      #|0..0..solved at 6
      #|0..0..solved at 6
      #|0..0..solved at 6
      #|0..0..solved at 5
      #|0..0..solved at 6
      #|0..0..solved at 6
      #|0..0..solved at 6
      #|0..0..1..4..11..34..74..144..299..897..2236..5564..solved at 5583
      #|0..0..1..4..11..solved at 17
      #|0..0..solved at 2
      #|0..0..2..6..solved at 11
      #|0..0..1..3..solved at 8
      #|0..0..2..6..solved at 11
      #|0..0..1..3..solved at 8
      #|0..0..2..6..13..32..solved at 62
      #|0..0..1..4..9..29..65..123..solved at 133
      #|0..0..0..2..6..25..58..111..236..solved at 744
      #|0..0..1..4..9..32..72..135..279..814..2008..solved at 2025
      #|0..0..2..6..20..62..157..337..802..2420..6499..17735..solved at 28824
      #|0..0..0..solved at 6
      #|0..0..0..solved at 5
      #|0..0..0..solved at 6
      #|0..0..0..solved at 5
      #|0..0..solved at 2
      #|0..0..0..2..5..10..solved at 16
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..0..2..4..8..solved at 15
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..0..2..solved at 6
      #|0..0..0..2..4..8..solved at 15
      #|Warning: inventing type variables
      #|0..0..0..2..4..8..solved at 16
      #|0..0..2..solved at 5
      #|0..0..3..solved at 6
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
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|1 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..4..10..26..solved at 38
      #|0..0..4..10..solved at 19
      #|0..0..solved at 2
      #|0..0..5..10..23..62..119..213..solved at 268
      #|0..0..3..6..17..50..102..211..solved at 233
      #|0..0..solved at 2
      #|0..0..1..3..6..solved at 13
      #|0..0..1..3..solved at 8
      #|0..0..2..solved at 5
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..5..solved at 10
      #|0..0..solved at 2
      #|0..0..1..2..solved at 9
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..5..solved at 10
      #|0..0..solved at 2
      #|0..0..1..2..solved at 9
      #|0..0..2..solved at 6
      #|0..0..0..0..2..4..6..10..14..18..26..34..42..solved at 52
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..3..solved at 7
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..2..6..12..27..solved at 44
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..0..0..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..0..2..solved at 6
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..1..3..7..solved at 13
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..2..3..7..13..21..34..solved at 47
      #|0..0..1..2..3..7..solved at 15
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..3..solved at 7
      #|0..0..1..2..5..8..11..16..21..26..solved at 35
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..3..solved at 7
      #|0..0..1..2..5..8..11..16..21..26..solved at 36
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..0..1..2..3..8..14..22..38..solved at 51
      #|0..0..0..1..solved at 5
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..0..1..2..3..8..14..22..38..solved at 52
      #|0..0..0..1..solved at 5
      #|0..0..1..2..3..7..12..17..22..27..32..55..solved at 76
      #|0..0..1..2..4..9..16..25..36..49..63..86..109..142..188..238..294..365..440..519..610..705..solved at 752
      #|Warning: inventing type variables
      #|0..0..3..solved at 6
      #|0..0..2..6..11..solved at 25
      #|0..0..1..2..solved at 6
      #|0..0..1..2..4..9..16..27..solved at 35
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..3..9..17..solved at 24
      #|0..0..1..2..3..9..18..31..63..115..solved at 206
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..3..solved at 8
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..3..7..13..solved at 20
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..2..5..solved at 11
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..2..3..8..solved at 14
      #|0..0..solved at 2
      #|0..0..1..2..3..solved at 8
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..2..6..solved at 11
      #|Warning: inventing type variables
      #|0..0..0..1..solved at 5
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..0..2..4..solved at 9
      #|0..0..0..solved at 3
      #|0..0..0..0..2..4..6..9..12..15..24..33..42..62..82..102..136..170..204..250..296..342..solved at 358
      #|0..0..0..0..2..4..6..9..12..15..24..33..42..62..82..102..136..170..204..250..296..342..solved at 358
      #|0..0..0..0..0..2..4..6..8..10..12..19..26..33..43..53..63..77..91..105..119..133..147..solved at 166
      #|0..0..0..0..0..2..4..6..8..10..12..19..26..33..43..53..63..77..91..105..119..133..147..solved at 166
      #|0..0..solved at 2
      #|0..0..1..2..4..solved at 9
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..solved at 10
      #|Warning: inventing type variables
      #|0..0..0..3..6..21..44..173..359..solved at 1438
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..0..3..6..26..54..219..478..solved at 2003
      #|0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..0..0..3..solved at 8
      #|0..0..1..solved at 4
      #|0..0..2..4..7..solved at 12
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
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..0..2..4..solved at 9
      #|0..0..0..solved at 3
      #|0..0..0..0..2..4..6..9..12..15..24..33..42..62..82..102..136..170..204..250..296..342..solved at 358
      #|0..0..0..0..2..4..6..9..12..15..24..33..42..62..82..102..136..170..204..250..296..342..solved at 358
      #|0..0..0..0..0..2..4..6..8..10..12..19..26..33..43..53..63..77..91..105..119..133..147..solved at 166
      #|0..0..0..0..0..2..4..6..8..10..12..19..26..33..43..53..63..77..91..105..119..133..147..solved at 166
      #|0..0..solved at 2
      #|0..0..1..2..4..solved at 9
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..solved at 10
      #|Warning: inventing type variables
      #|0..0..0..3..6..21..44..173..359..solved at 1438
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..0..3..6..26..54..219..478..solved at 2003
      #|0..0..1..3..solved at 7
      #|0..0..solved at 2
      #|0..0..1..3..solved at 7
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..3..solved at 7
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..3..solved at 7
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..2..7..16..solved at 36
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..2..3..8..17..33..59..101..160..274..solved at 290
      #|Warning: inventing type variables
      #|0..0..1..2..3..8..17..33..59..101..160..274..solved at 290
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..3..5..solved at 10
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..3..5..solved at 10
      #|0..0..solved at 2
      #|0..0..1..3..5..solved at 10
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..3..5..solved at 10
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..0..0..0..1..2..3..4..5..6..7..8..9..14..19..24..29..34..39..44..49..54..solved at 85
      #|0..0..1..2..solved at 6
      #|0..0..1..3..5..solved at 10
      #|0..0..0..0..0..1..3..5..12..solved at 21
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..0..0..1..2..3..5..7..9..15..21..34..54..75..102..131..164..198..solved at 219
      #|0..0..1..3..solved at 7
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..0..0..1..3..5..7..9..11..17..23..36..56..77..104..133..166..200..solved at 217
      #|Warning: inventing type variables
      #|0..0..0..0..1..3..5..7..9..11..17..23..38..61..86..119..155..194..235..solved at 254
      #|0..0..0..0..1..3..5..7..9..11..17..23..38..61..86..119..155..194..235..solved at 252
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..1..3..solved at 7
      #|Warning: inventing type variables
      #|0..0..1..3..solved at 7
      #|0..0..1..3..solved at 7
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..0..0..4..9..16..25..36..50..73..98..127..173..223..283..365..457..556..solved at 616
      #|0..0..solved at 2
      #|0..0..0..0..4..9..17..26..37..51..77..105..solved at 115
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..0..8..17..28..45..64..84..112..140..175..227..286..353..452..559..678..solved at 743
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..6..13..22..33..46..60..82..104..133..182..238..solved at 286
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..0..4..9..17..27..39..53..76..99..solved at 111
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 7
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..9..solved at 14
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..1..2..5..solved at 13
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..2..5..8..12..16..20..29..38..47..59..71..83..solved at 100
      #|0..0..solved at 2
      #|0..0..0..1..3..5..7..9..11..solved at 18
      #|0..0..1..2..3..7..13..21..31..43..56..85..117..153..205..solved at 248
      #|0..0..0..solved at 3
      #|0..0..0..1..6..12..23..37..55..solved at 63
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..1..solved at 4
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
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..1..4..7..11..15..19..solved at 31
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..1..2..7..14..25..38..51..64..81..106..172..256..353..476..632..817..1035..1291..1589..1930..2311..2741..3203..3697..4237..4807..5438..6188..solved at 6242
      #|0..0..1..2..7..16..31..49..68..93..128..203..368..558..775..1048..1403..1939..2576..solved at 2615
      #|0..0..1..2..5..solved at 11
      #|0..0..1..2..6..11..19..solved at 27
      #|0..0..2..5..8..solved at 20
      #|0..0..2..solved at 6
      #|0..0..1..2..4..solved at 9
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..2..solved at 6
      #|0..0..2..solved at 6
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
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
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..3..6..solved at 12
      #|0..0..solved at 2
      #|0..0..0..1..3..5..7..9..11..solved at 19
      #|0..0..solved at 2
      #|0..0..0..1..3..5..7..9..11..solved at 19
      #|0..0..1..2..3..7..13..21..solved at 29
      #|0..0..1..2..3..7..13..21..solved at 29
      #|0..0..1..2..5..solved at 11
      #|0..0..1..2..solved at 7
      #|Warning: inventing type variables
      #|0..0..1..3..7..solved at 13
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..solved at 9
      #|0..0..solved at 2
      #|0..0..1..2..4..solved at 9
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..0..2..4..solved at 9
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..4..solved at 9
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..2..7..solved at 13
      #|0..0..1..2..7..14..solved at 30
      #|Warning: inventing type variables
      #|0..0..0..0..0..3..solved at 9
      #|0..0..0..0..solved at 4
      #|0..0..0..0..1..3..5..11..solved at 20
      #|0..0..0..0..solved at 4
      #|0..0..0..0..1..3..5..11..solved at 20
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..0..0..0..0..4..9..14..22..30..38..50..66..83..solved at 98
      #|0..0..1..solved at 4
      #|0..0..0..0..3..8..14..22..solved at 30
      #|0..0..0..0..3..8..13..solved at 20
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..6..11..19..28..37..46..solved at 54
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..0..0..3..7..12..18..solved at 26
      #|0..0..1..3..7..solved at 14
      #|0..0..1..3..solved at 8
      #|0..0..0..0..2..6..10..solved at 18
      #|0..0..0..0..3..8..13..solved at 20
      #|0..0..1..solved at 4
      #|0..0..0..0..2..6..10..solved at 18
      #|0..0..1..solved at 4
      #|0..0..0..2..4..6..8..10..12..solved at 20
      #|0..0..solved at 2
      #|0..0..0..1..3..5..7..9..11..21..33..45..solved at 62
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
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
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..4..10..16..solved at 23
      #|0..0..solved at 2
      #|0..0..0..0..3..8..14..20..26..32..41..50..solved at 64
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..2..4..8..solved at 14
      #|Warning: inventing type variables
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
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..0..2..solved at 6
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|Warning: inventing type variables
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
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..4..solved at 9
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 6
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
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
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
      #|0..0..1..4..11..29..solved at 49
      #|Warning: inventing type variables
      #|0..0..2..solved at 5
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..4..8..13..solved at 21
      #|0..0..1..solved at 4
      #|0..0..0..1..solved at 5
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..solved at 5
      #|0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..2..solved at 6
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..2..4..8..solved at 13
      #|Warning: inventing type variables
      #|0..0..1..3..7..solved at 12
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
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
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..2..solved at 5
      #|0..0..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..2..solved at 6
      #|0..0..solved at 3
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
      #|Warning: inventing type variables
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..2..5..11..20..33..51..69..solved at 78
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
      #|0..0..2..solved at 7
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..2..4..6..8..solved at 15
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|Warning: inventing type variables
      #|0..0..1..2..6..solved at 11
      #|0..0..1..2..5..solved at 10
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..7..15..solved at 30
      #|0..0..1..2..7..15..solved at 30
      #|0..0..1..2..solved at 6
      #|0..0..1..2..5..13..27..solved at 51
      #|0..0..1..2..5..solved at 13
      #|0..0..1..2..6..12..28..51..solved at 79
      #|0..0..1..2..3..solved at 8
      #|0..0..1..2..7..15..solved at 24
      #|0..0..1..2..6..12..solved at 23
      #|0..0..1..2..6..12..28..51..solved at 79
      #|0..0..1..2..7..15..solved at 24
      #|0..0..1..2..6..12..solved at 23
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..1..2..4..solved at 9
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..2..6..11..solved at 18
      #|0..0..solved at 2
      #|0..0..0..1..3..solved at 8
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..2..6..solved at 12
      #|0..0..2..4..solved at 8
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..0..2..6..solved at 15
      #|Warning: inventing type variables
      #|0..0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..0..2..4..8..14..25..39..solved at 48
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..0..solved at 3
      #|0..0..1..2..5..solved at 10
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..1..3..7..solved at 12
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..2..4..solved at 9
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..3..solved at 7
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..3..7..12..17..solved at 26
      #|0..0..solved at 2
      #|0..0..1..2..5..solved at 11
      #|0..0..solved at 2
      #|0..0..1..2..5..9..15..solved at 26
      #|0..0..2..solved at 6
      #|0..0..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..3..5..10..20..36..65..110..174..284..447..669..1055..1660..solved at 2258
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..2..5..solved at 10
      #|0..0..2..5..solved at 10
      #|0..0..1..2..3..7..12..17..22..27..32..48..64..80..solved at 108
      #|0..0..0..0..1..2..3..6..11..19..solved at 31
      #|0..0..1..2..solved at 6
      #|0..0..1..2..3..7..13..23..36..55..76..108..142..190..252..333..424..547..686..855..1115..1433..1904..2489..3269..4227..solved at 5240
      #|0..0..1..2..4..9..15..solved at 22
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..7..13..26..solved at 48
      #|0..0..0..0..1..2..3..7..17..28..48..76..115..172..264..362..514..692..926..solved at 1187
      #|0..0..1..2..7..13..26..43..69..102..161..225..321..solved at 436
      #|Warning: inventing type variables
      #|0..0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..2..5..solved at 10
      #|0..0..2..5..solved at 10
      #|0..0..1..2..3..7..12..17..22..27..32..48..64..80..solved at 108
      #|0..0..0..0..1..2..3..6..11..19..solved at 31
      #|0..0..1..2..solved at 6
      #|0..0..1..2..3..7..13..23..36..55..76..108..142..190..252..333..424..547..686..855..1115..1433..1904..2489..3269..4227..solved at 5240
      #|0..0..1..2..4..9..15..solved at 22
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..0..0..1..3..5..9..solved at 16
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..7..13..26..solved at 48
      #|0..0..0..0..1..2..3..7..17..28..48..76..115..172..264..362..514..692..926..solved at 1187
      #|0..0..1..2..7..13..26..43..69..102..161..225..321..solved at 436
      #|0..0..0..solved at 3
      #|0..0..1..2..7..solved at 18
      #|0..0..0..solved at 3
      #|0..0..1..2..7..solved at 17
      #|Warning: inventing type variables
      #|0..0..1..3..solved at 7
      #|0..0..1..3..18..37..solved at 44
      #|0..0..2..7..solved at 18
      #|0..0..2..6..solved at 18
      #|0..0..3..10..solved at 21
      #|0..0..3..9..solved at 20
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..1..2..8..15..28..solved at 34
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..1..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..1..3..5..solved at 10
      #|0..0..1..2..4..6..8..solved at 14
      #|0..0..0..1..4..solved at 9
      #|0..0..0..1..3..7..13..solved at 21
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..3..solved at 7
      #|0..0..1..3..5..solved at 10
      #|0..0..1..2..4..6..8..solved at 14
      #|0..0..0..1..4..solved at 9
      #|0..0..0..1..3..7..13..solved at 21
      #|0..0..1..3..solved at 7
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..1..2..7..solved at 12
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..1..2..7..solved at 12
      #|0..0..0..solved at 3
      #|0..0..1..2..solved at 6
      #|0..0..1..3..6..10..solved at 18
      #|0..0..1..2..solved at 6
      #|0..0..1..3..6..10..solved at 18
      #|0..0..2..4..solved at 9
      #|0..0..1..2..5..solved at 10
      #|0..0..1..2..5..9..15..23..34..48..solved at 65
      #|0..0..0..1..2..3..9..15..21..solved at 29
      #|0..0..2..4..solved at 9
      #|0..0..1..2..5..solved at 10
      #|0..0..1..2..5..9..15..23..34..48..solved at 65
      #|0..0..0..1..2..3..9..15..21..solved at 29
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..0..2..5..11..solved at 18
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..0..2..5..11..solved at 18
      #|0..0..1..solved at 4
      #|0..0..2..solved at 6
      #|0..0..solved at 3
      #|0..0..1..2..5..solved at 10
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..1..2..6..solved at 11
      #|0..0..0..0..1..solved at 6
      #|0..0..1..3..10..24..48..solved at 55
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..1..2..6..solved at 11
      #|0..0..0..0..1..solved at 6
      #|0..0..1..3..10..24..48..solved at 55
      #|0..0..1..2..6..13..21..49..101..192..354..607..971..1581..2511..3892..6273..solved at 9572
      #|0..0..0..2..4..9..17..26..55..114..212..381..651..1042..1683..2679..4127..6599..solved at 9983
      #|0..0..1..2..5..11..23..42..63..113..189..313..521..810..1227..1928..2958..4471..6799..10276..15409..23190..34517..51413..solved at 76441
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..0..0..2..4..6..10..14..18..30..42..62..solved at 78
      #|0..0..1..2..5..solved at 10
      #|0..0..0..0..solved at 4
      #|0..0..0..1..3..7..14..24..38..solved at 57
      #|0..0..0..2..solved at 6
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..0..0..2..4..6..10..14..18..30..42..62..solved at 78
      #|0..0..1..2..5..solved at 10
      #|0..0..0..0..solved at 4
      #|0..0..0..1..3..7..14..24..38..solved at 57
      #|0..0..0..2..solved at 6
      #|0..0..2..4..solved at 8
      #|0..0..solved at 2
      #|0..0..1..3..6..solved at 11
      #|0..0..1..3..6..solved at 11
      #|0..0..1..2..4..10..19..solved at 27
      #|0..0..0..1..2..3..8..14..22..36..50..67..solved at 92
      #|0..0..solved at 2
      #|0..0..1..2..5..solved at 11
      #|0..0..solved at 2
      #|0..0..1..2..5..9..15..solved at 26
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..0..1..2..3..7..14..22..39..59..79..104..solved at 130
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..5..solved at 10
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..5..solved at 13
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..1..2..3..5..7..9..16..23..38..solved at 53
      #|0..0..solved at 2
      #|0..0..0..0..1..2..3..5..7..9..16..23..38..solved at 53
      #|0..0..1..solved at 4
      #|0..0..1..2..5..solved at 16
      #|0..0..1..solved at 4
      #|0..0..1..2..5..solved at 16
      #|0..0..1..2..3..solved at 8
      #|0..0..1..2..5..solved at 10
      #|0..0..1..2..5..solved at 10
      #|0..0..1..2..3..7..13..21..33..48..66..solved at 87
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..2..3..7..13..21..33..48..66..solved at 87
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..2..3..7..12..17..23..29..35..63..solved at 91
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..3..solved at 9
      #|0..0..1..3..7..solved at 14
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..3..8..solved at 14
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..0..0..0..1..2..3..4..5..6..7..8..9..solved at 23
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..0..0..0..1..2..3..4..5..6..7..8..9..solved at 23
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..2..5..solved at 10
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..2..3..solved at 8
      #|0..0..solved at 2
      #|0..0..1..2..3..7..13..solved at 22
      #|0..0..solved at 2
      #|0..0..0..0..1..2..3..5..7..9..16..23..38..solved at 53
      #|0..0..1..2..solved at 6
      #|0..0..1..2..5..solved at 10
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..2..3..solved at 8
      #|0..0..solved at 2
      #|0..0..1..2..3..7..13..solved at 22
      #|0..0..solved at 2
      #|0..0..0..0..1..2..3..5..7..9..16..23..38..solved at 53
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..1..2..3..8..14..22..34..46..59..102..solved at 133
      #|0..0..0..1..2..3..4..5..6..solved at 19
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..1..3..solved at 7
      #|0..0..3..solved at 6
      #|0..0..3..solved at 6
      #|0..0..0..0..0..0..solved at 6
      #|0..0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..1..3..5..7..9..11..19..27..38..58..78..100..126..152..178..219..260..319..387..455..527..solved at 550
      #|0..0..0..0..1..3..5..7..9..11..18..25..35..54..73..94..120..146..172..210..248..304..369..434..503..solved at 526
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..0..0..0..5..12..19..34..49..64..79..94..109..138..167..196..225..254..283..312..341..370..419..468..517..582..647..712..777..842..907..1000..1093..1186..1279..1372..1465..1558..1651..1744..solved at 1775
      #|Warning: inventing type variables
      #|0..0..0..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 8
      #|0..0..0..0..solved at 4
      #|0..0..1..3..solved at 7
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
      #|0..0..2..4..solved at 14
      #|0..0..2..4..solved at 14
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..0..3..7..solved at 14
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..5..10..solved at 14
      #|0..0..5..10..solved at 14
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..0..3..7..solved at 13
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..7..17..solved at 30
      #|0..0..3..7..17..solved at 30
      #|0..0..3..7..17..solved at 30
      #|0..0..3..7..17..solved at 30
      #|0..0..2..5..solved at 14
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..1..2..6..11..19..28..37..46..69..92..129..solved at 143
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..3..6..26..53..100..198..330..solved at 350
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..3..6..24..50..93..185..306..457..685..993..solved at 1028
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..3..6..26..53..100..198..330..solved at 350
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..3..6..24..50..92..183..304..455..682..989..solved at 1023
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..0..0..0..2..5..8..12..16..20..26..32..38..51..64..77..92..107..122..140..158..176..208..240..272..306..340..374..418..462..506..solved at 604
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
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
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..solved at 8
      #|0..0..3..6..12..25..43..solved at 49
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..11..26..45..90..155..solved at 187
      #|0..0..solved at 2
      #|0..0..1..2..4..6..8..solved at 14
      #|0..0..2..solved at 6
      #|0..0..1..2..4..6..8..solved at 14
      #|Warning: inventing type variables
      #|0..0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..3..solved at 7
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..3..solved at 7
      #|0..0..2..solved at 5
      #|0..0..2..solved at 6
      #|0..0..2..solved at 6
      #|0..0..2..4..solved at 8
      #|0..0..2..4..solved at 8
      #|0..0..2..4..solved at 9
      #|0..0..2..solved at 5
      #|0..0..2..4..solved at 8
      #|0..0..2..4..solved at 9
      #|0..0..2..4..solved at 8
      #|0..0..2..4..solved at 9
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..3..solved at 7
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..1..3..solved at 7
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..2..solved at 5
      #|0..0..1..2..5..11..18..28..43..59..77..107..137..186..257..328..469..649..857..1220..1721..2373..3263..4714..6600..9577..13984..20197..solved at 23114
      #|0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..3..solved at 7
      #|0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..2..5..solved at 11
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..2..5..solved at 11
      #|0..0..0..0..2..solved at 7
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..2..4..solved at 9
      #|Warning: inventing type variables
      #|0..0..1..4..11..27..58..128..263..503..959..solved at 973
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..1..3..solved at 7
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..2..3..6..9..12..solved at 19
      #|Warning: inventing type variables
      #|0..0..0..0..1..2..3..6..9..12..22..32..46..65..84..solved at 101
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..0..1..solved at 5
      #|0..0..0..solved at 3
      #|0..0..2..solved at 7
      #|Warning: inventing type variables
      #|0..0..1..4..14..41..solved at 103
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..0..1..2..3..solved at 8
      #|0..0..solved at 2
      #|0..0..2..solved at 7
      #|0..0..1..2..5..10..22..38..solved at 50
      #|0..0..3..solved at 9
      #|0..0..3..7..19..solved at 34
      #|0..0..3..7..19..solved at 34
      #|0..0..solved at 2
      #|0..0..3..6..19..37..75..solved at 105
      #|0..0..solved at 2
      #|0..0..3..6..19..37..75..solved at 105
      #|0..0..solved at 3
      #|0..0..1..2..7..13..25..39..57..77..111..146..197..solved at 211
      #|0..0..1..2..7..13..25..39..57..77..111..146..197..solved at 211
      #|0..0..3..6..solved at 10
      #|0..0..3..6..solved at 10
      #|0..0..solved at 2
      #|0..0..2..solved at 7
      #|0..0..solved at 2
      #|0..0..2..solved at 7
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..2..5..8..15..24..37..solved at 51
      #|0..0..0..0..2..5..8..15..24..37..57..85..solved at 102
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..2..5..9..15..22..29..36..47..58..73..solved at 88
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..4..10..solved at 18
      #|0..0..1..solved at 4
      #|0..0..1..2..7..17..28..solved at 35
      #|0..0..1..4..9..solved at 14
      #|0..0..0..1..4..solved at 9
      #|0..0..0..0..2..6..10..solved at 18
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..4..10..solved at 18
      #|0..0..1..solved at 4
      #|0..0..1..2..7..17..28..solved at 35
      #|0..0..1..4..9..solved at 14
      #|0..0..0..1..4..solved at 9
      #|0..0..0..0..2..6..10..solved at 18
      #|0..0..0..0..0..2..solved at 9
      #|0..0..0..0..0..2..solved at 9
      #|Warning: inventing type variables
      #|0..0..1..2..6..17..34..solved at 43
      #|0..0..1..2..5..12..22..38..56..79..112..154..204..287..372..499..solved at 668
      #|0..0..solved at 2
      #|0..0..1..2..6..18..36..solved at 45
      #|0..0..1..2..6..18..36..solved at 45
      #|0..0..1..2..5..9..15..30..46..72..121..182..solved at 208
      #|0..0..1..2..5..9..15..30..46..72..121..182..solved at 208
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..4..10..18..32..solved at 40
      #|0..0..1..2..4..solved at 9
      #|0..0..1..2..solved at 6
      #|0..0..1..2..5..12..22..38..57..81..117..solved at 162
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..5..9..15..30..49..81..136..solved at 184
      #|0..0..1..2..5..9..15..30..49..81..136..solved at 183
      #|0..0..1..3..solved at 7
      #|0..0..1..2..5..9..15..26..solved at 39
      #|0..0..0..1..3..7..solved at 14
      #|0..0..1..3..solved at 7
      #|0..0..1..2..5..9..15..26..solved at 39
      #|0..0..0..1..3..7..solved at 14
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..2..4..solved at 9
      #|0..0..2..4..solved at 8
      #|0..0..1..3..solved at 7
      #|0..0..2..4..solved at 11
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..2..4..solved at 9
      #|0..0..2..4..solved at 8
      #|0..0..1..3..solved at 7
      #|0..0..2..4..solved at 11
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..0..1..2..3..4..5..6..solved at 17
      #|0..0..1..2..5..9..15..30..47..76..solved at 120
      #|0..0..solved at 2
      #|0..0..2..4..solved at 9
      #|0..0..2..4..solved at 8
      #|0..0..1..3..solved at 7
      #|0..0..2..4..solved at 11
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..2..4..solved at 9
      #|0..0..2..4..solved at 8
      #|0..0..1..3..solved at 7
      #|0..0..2..4..solved at 11
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..0..1..2..3..4..5..6..solved at 17
      #|0..0..1..2..5..9..15..30..47..76..solved at 120
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..2..4..solved at 9
      #|0..0..2..4..solved at 11
      #|0..0..2..solved at 6
      #|0..0..2..solved at 6
      #|0..0..2..4..6..14..24..34..48..63..80..115..150..188..274..solved at 337
      #|0..0..2..4..8..16..27..39..58..79..111..158..212..309..474..solved at 667
      #|0..0..2..4..8..16..27..39..51..63..82..108..141..211..304..446..620..855..solved at 1115
      #|0..0..2..4..10..18..30..44..58..72..100..128..170..286..424..660..960..1356..solved at 1579
      #|0..0..solved at 2
      #|0..0..1..2..5..9..15..22..29..36..50..64..85..143..212..330..480..678..solved at 901
      #|0..0..1..2..7..17..30..solved at 37
      #|0..0..1..2..4..solved at 11
      #|0..0..0..0..1..4..9..19..solved at 28
      #|0..0..1..2..3..7..13..21..34..solved at 47
      #|0..0..1..2..4..solved at 11
      #|0..0..1..2..4..solved at 11
      #|0..0..0..0..1..4..9..19..solved at 28
      #|0..0..1..2..3..7..13..21..34..solved at 47
      #|0..0..1..2..4..solved at 11
      #|0..0..1..solved at 4
      #|0..0..1..2..3..7..solved at 13
      #|0..0..1..2..3..solved at 9
      #|0..0..1..solved at 4
      #|0..0..1..2..3..7..solved at 13
      #|0..0..1..2..3..solved at 9
      #|0..0..1..3..5..7..12..solved at 19
      #|0..0..1..2..3..12..solved at 21
      #|0..0..1..2..3..7..13..21..34..solved at 47
      #|0..0..0..0..1..4..9..19..solved at 28
      #|0..0..0..1..2..3..4..5..6..10..14..18..solved at 32
      #|0..0..2..solved at 5
      #|0..0..1..2..3..7..14..25..45..75..114..162..233..329..455..639..solved at 792
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..0..0..1..2..3..6..14..22..32..53..solved at 66
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..5..solved at 11
      #|0..0..1..2..3..7..13..21..33..48..66..solved at 87
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..5..10..18..29..47..66..solved at 100
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..2..6..13..28..48..80..120..205..313..494..720..1030..1414..solved at 1810
      #|Warning: inventing type variables
      #|0..0..0..0..2..solved at 7
      #|0..0..1..2..solved at 6
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..2..6..10..14..24..34..44..solved at 53
      #|0..0..2..4..solved at 8
      #|0..0..1..2..5..8..11..18..27..39..60..82..106..solved at 141
      #|0..0..1..2..solved at 6
      #|0..0..0..1..2..3..solved at 8
      #|0..0..1..2..5..solved at 13
      #|0..0..0..1..2..3..9..15..21..solved at 29
      #|0..0..2..4..solved at 8
      #|0..0..1..2..5..9..15..23..solved at 37
      #|Warning: inventing type variables
      #|0..0..1..2..6..10..14..24..34..44..solved at 53
      #|0..0..2..4..solved at 8
      #|0..0..1..2..5..8..11..18..27..38..57..77..99..136..183..solved at 223
      #|0..0..1..2..5..9..solved at 16
      #|0..0..1..2..5..9..solved at 16
      #|0..0..1..2..5..9..solved at 21
      #|0..0..solved at 2
      #|0..0..1..2..5..8..11..17..23..29..51..83..115..169..256..379..536..solved at 657
      #|0..0..1..solved at 4
      #|0..0..1..2..3..solved at 8
      #|0..0..0..0..1..2..3..4..5..6..9..12..15..solved at 27
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..2..3..9..solved at 15
      #|0..0..0..0..1..2..3..4..5..6..9..12..15..30..53..78..118..176..241..328..solved at 355
      #|0..0..solved at 3
      #|0..0..3..solved at 7
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..3..solved at 7
      #|0..0..3..solved at 7
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..3..solved at 7
      #|0..0..3..solved at 7
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..solved at 3
      #|0..0..3..solved at 7
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..solved at 3
      #|0..0..2..solved at 5
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..2..7..solved at 14
      #|0..0..2..solved at 8
      #|0..0..solved at 3
      #|0..0..2..solved at 5
      #|0..0..solved at 3
      #|0..0..2..solved at 5
      #|0..0..solved at 3
      #|0..0..2..7..solved at 14
      #|0..0..2..7..solved at 14
      #|0..0..2..7..solved at 17
      #|0..0..2..7..solved at 17
      #|0..0..solved at 3
      #|0..0..3..solved at 8
      #|0..0..2..solved at 6
      #|0..0..2..solved at 6
      #|0..0..3..solved at 8
      #|0..0..3..solved at 8
      #|0..0..2..solved at 6
      #|0..0..2..solved at 6
      #|0..0..3..solved at 8
      #|0..0..3..solved at 8
      #|0..0..2..solved at 6
      #|0..0..2..solved at 6
      #|0..0..solved at 3
      #|0..0..3..solved at 8
      #|0..0..2..solved at 6
      #|0..0..2..solved at 6
      #|0..0..2..solved at 5
      #|0..0..solved at 3
      #|0..0..2..solved at 5
      #|0..0..solved at 3
      #|0..0..2..7..solved at 12
      #|0..0..2..7..solved at 12
      #|0..0..2..7..solved at 16
      #|0..0..2..7..solved at 16
      #|0..0..2..solved at 5
      #|0..0..solved at 3
      #|0..0..2..solved at 5
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..2..7..solved at 12
      #|0..0..2..solved at 8
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..2..solved at 6
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..solved at 3
      #|0..0..2..solved at 8
      #|0..0..solved at 3
      #|0..0..2..solved at 6
      #|0..0..solved at 3
      #|0..0..2..solved at 6
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..2..7..solved at 15
      #|0..0..2..7..solved at 15
      #|0..0..solved at 3
      #|0..0..2..solved at 6
      #|0..0..solved at 3
      #|0..0..2..solved at 6
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..2..7..solved at 18
      #|0..0..2..7..solved at 18
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..2..solved at 6
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..solved at 3
      #|0..0..2..solved at 8
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..2..7..solved at 12
      #|0..0..1..2..7..solved at 12
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..2..6..solved at 11
      #|0..0..1..2..6..solved at 11
      #|0..0..1..2..solved at 6
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 4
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
      #|0..0..solved at 4
      #|0..0..solved at 4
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
      #|0..0..solved at 4
      #|0..0..solved at 4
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
      #|0..0..solved at 4
      #|0..0..solved at 4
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
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..0..1..2..3..solved at 8
      #|0..0..1..2..5..9..15..30..47..76..solved at 125
      #|0..0..1..2..solved at 8
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..5..13..26..50..89..152..242..solved at 255
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..3..7..13..24..43..65..113..174..265..402..576..828..1244..1787..2605..3878..solved at 4718
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..5..solved at 9
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..2..6..13..21..31..42..53..75..114..153..211..286..361..453..575..697..849..solved at 1093
      #|0..0..1..2..solved at 6
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..0..0..0..4..12..solved at 25
      #|0..0..0..0..solved at 4
      #|0..0..0..2..4..solved at 9
      #|0..0..0..0..solved at 4
      #|0..0..1..2..3..7..13..23..35..54..76..141..225..solved at 420
      #|0..0..1..2..3..7..13..23..35..54..76..141..225..solved at 420
      #|0..0..1..2..3..7..13..23..35..54..76..141..225..solved at 420
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..solved at 13
      #|0..0..solved at 2
      #|0..0..1..2..3..7..13..23..35..54..76..141..225..solved at 404
      #|0..0..1..2..3..7..13..23..35..54..76..141..225..solved at 404
      #|0..0..1..2..3..7..13..23..35..54..76..141..225..solved at 404
      #|0..0..1..2..5..9..15..27..40..60..110..190..327..solved at 355
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..solved at 13
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..1..4..9..solved at 17
      #|0..0..1..2..5..9..17..solved at 32
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..4..solved at 10
      #|0..0..1..2..solved at 6
      #|0..0..1..4..solved at 10
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..6..17..34..solved at 43
      #|0..0..1..2..6..18..36..solved at 45
      #|0..0..1..2..5..9..15..30..46..72..120..180..solved at 205
      #|0..0..1..2..3..14..33..59..112..solved at 132
      #|0..0..1..2..3..14..33..60..113..solved at 133
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..0..0..3..8..15..solved at 22
      #|0..0..solved at 2
      #|0..0..0..2..5..solved at 10
      #|0..0..1..2..5..9..15..28..43..71..114..174..254..393..559..solved at 798
      #|0..0..1..solved at 4
      #|0..0..0..1..2..3..8..solved at 16
      #|0..0..1..2..3..7..solved at 16
      #|0..0..1..solved at 4
      #|0..0..1..3..solved at 7
      #|0..0..1..2..3..7..13..21..35..solved at 49
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..5..9..15..28..43..69..112..solved at 153
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..6..solved at 13
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..3..5..11..solved at 17
      #|0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..0..1..2..3..8..solved at 16
      #|0..0..1..2..5..9..15..30..47..76..solved at 125
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..2..6..solved at 14
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..3..solved at 6
      #|0..0..3..solved at 6
      #|0..0..1..2..5..solved at 11
      #|0..0..1..2..solved at 7
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..0..2..5..solved at 10
      #|0..0..1..solved at 4
      #|0..0..0..2..4..9..15..23..solved at 32
      #|0..0..1..solved at 4
      #|0..0..0..2..5..solved at 10
      #|0..0..1..solved at 4
      #|0..0..0..2..4..9..15..23..solved at 32
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..0..1..2..3..11..solved at 18
      #|Warning: inventing type variables
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..1..solved at 6
      #|0..0..2..solved at 7
      #|0..0..3..solved at 7
      #|0..0..3..8..solved at 13
      #|0..0..2..solved at 6
      #|0..0..2..solved at 6
      #|0..0..1..solved at 5
      #|0..0..1..solved at 5
      #|0..0..solved at 5
      #|0..0..solved at 5
      #|0..0..3..solved at 7
      #|0..0..3..solved at 7
      #|0..0..2..solved at 6
      #|0..0..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..3..solved at 7
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..0..0..0..3..11..20..49..80..112..solved at 145
      #|0..0..1..solved at 4
      #|0..0..1..5..solved at 11
      #|0..0..solved at 2
      #|0..0..0..0..solved at 4
      #|Warning: inventing type variables
      #|0..0..0..1..2..3..solved at 8
      #|0..0..0..1..2..3..solved at 8
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..3..solved at 7
      #|0..0..1..3..solved at 7
      #|0..0..0..1..3..6..solved at 11
      #|0..0..0..0..0..2..4..6..9..12..15..18..21..24..39..54..69..90..111..132..155..178..201..244..287..330..391..452..513..583..653..723..833..943..1053..solved at 1094
      #|0..0..1..2..3..15..33..53..103..solved at 113
      #|0..0..1..2..4..7..10..solved at 16
      #|0..0..0..2..4..7..11..15..solved at 22
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..2..5..solved at 10
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..0..1..3..5..solved at 10
      #|0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..2..4..solved at 8
      #|0..0..0..0..0..1..5..9..25..47..77..120..165..solved at 193
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..0..2..6..10..solved at 15
      #|0..0..0..2..6..10..solved at 27
      #|0..0..3..solved at 6
      #|0..0..2..6..11..solved at 25
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..3..7..13..solved at 23
      #|Warning: inventing type variables
      #|0..0..0..2..solved at 7
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..0..0..0..solved at 5
      #|Warning: inventing type variables
      #|0..0..0..2..solved at 7
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..2..5..solved at 11
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..9..20..38..solved at 54
      #|0..0..2..solved at 7
      #|0..0..1..3..10..20..solved at 26
      #|0..0..solved at 3
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..2..5..10..16..solved at 23
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..2..solved at 6
      #|0..0..0..0..0..solved at 5
      #|0..0..1..3..solved at 7
      #|0..0..0..solved at 3
      #|0..0..0..0..0..0..2..4..6..9..12..15..28..41..65..94..solved at 118
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..0..1..2..3..7..14..22..solved at 30
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..0..1..2..3..8..solved at 16
      #|0..0..1..solved at 4
      #|0..0..0..1..2..3..8..solved at 16
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..5..solved at 10
      #|0..0..1..2..solved at 6
      #|0..0..0..solved at 3
      #|0..0..0..0..2..solved at 7
      #|0..0..1..solved at 4
      #|0..0..1..2..3..7..solved at 13
      #|0..0..1..2..3..solved at 9
      #|0..0..0..2..solved at 6
      #|0..0..1..2..5..solved at 11
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..3..solved at 7
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 6
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..0..0..1..2..3..5..7..9..13..17..21..29..37..45..53..61..69..105..141..177..221..265..solved at 293
      #|0..0..1..2..solved at 6
      #|0..0..0..0..2..5..10..18..30..54..solved at 62
      #|0..0..solved at 2
      #|0..0..0..2..5..8..solved at 14
      #|0..0..solved at 2
      #|0..0..2..4..6..8..25..solved at 40
      #|0..0..0..0..0..0..5..10..15..25..35..45..56..67..78..106..134..162..215..268..321..455..589..723..953..1183..1413..1691..1969..2247..2686..3125..3564..4290..5016..5742..6855..7968..9081..10551..12021..13491..15558..17625..19692..solved at 19831
      #|0..0..1..3..solved at 7
      #|0..0..0..0..3..9..15..solved at 22
      #|0..0..0..0..2..5..8..16..26..36..solved at 44
      #|0..0..1..3..7..17..39..82..solved at 154
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..2..4..solved at 8
      #|0..0..1..4..9..19..41..75..148..272..465..741..1112..1675..2387..3212..4203..5441..6994..8900..solved at 9654
      #|0..0..solved at 2
      #|0..0..1..6..17..40..solved at 64
      #|0..0..1..8..22..46..solved at 84
      #|0..0..1..2..5..16..34..80..solved at 156
      #|0..0..1..4..10..22..54..112..solved at 201
      #|0..0..solved at 2
      #|0..0..1..3..solved at 9
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..5..solved at 14
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..2..solved at 8
      #|0..0..3..6..solved at 10
      #|0..0..1..4..10..29..81..171..326..solved at 492
      #|0..0..3..8..solved at 12
      #|0..0..1..6..15..35..100..198..360..solved at 567
      #|0..0..1..4..14..38..88..206..414..745..1370..2419..4012..6769..10546..15670..22682..31995..43635..61466..solved at 64655
      #|0..0..1..6..20..52..131..287..566..1061..1937..3408..5941..10102..16274..25015..36697..52236..73117..102344..solved at 116672
      #|0..0..solved at 3
      #|0..0..2..4..solved at 10
      #|0..0..solved at 3
      #|0..0..2..6..solved at 16
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..1..3..5..solved at 10
      #|0..0..0..0..1..2..3..6..9..12..18..24..solved at 34
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..0..2..solved at 6
      #|0..0..1..2..solved at 9
      #|0..0..2..4..17..37..78..130..203..285..solved at 631
      #|0..0..2..4..18..38..79..131..204..286..solved at 650
      #|0..0..1..solved at 5
      #|0..0..1..solved at 7
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..2..6..10..14..18..22..26..30..34..84..134..184..278..372..466..560..654..748..880..1012..1144..solved at 1168
      #|0..0..0..3..solved at 7
      #|0..0..0..3..solved at 8
      #|0..0..0..1..3..5..solved at 11
      #|0..0..0..1..3..5..solved at 11
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..0..0..1..solved at 6
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..0..2..5..solved at 10
      #|0..0..0..2..5..solved at 10
      #|Warning: inventing type variables
      #|0..0..0..2..solved at 6
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..0..1..2..3..9..18..29..solved at 36
      #|0..0..2..4..10..solved at 23
      #|0..0..2..solved at 6
      #|0..0..2..solved at 6
      #|0..0..1..3..solved at 7
      #|0..0..1..3..5..7..13..solved at 21
      #|0..0..2..solved at 6
      #|0..0..2..solved at 5
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..2..solved at 6
      #|0..0..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..0..3..solved at 7
      #|0..0..1..2..4..11..20..30..solved at 41
      #|0..0..1..solved at 4
      #|0..0..0..3..solved at 7
      #|0..0..1..2..4..11..19..28..solved at 39
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..4..7..17..31..54..95..146..solved at 195
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..0..2..solved at 6
      #|0..0..1..2..4..solved at 9
      #|0..0..1..2..4..7..10..14..solved at 23
      #|0..0..0..2..solved at 6
      #|0..0..1..3..solved at 7
      #|0..0..0..0..0..1..3..5..11..17..23..32..41..50..solved at 65
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..0..4..solved at 8
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..solved at 6
      #|0..0..0..solved at 3
      #|0..0..1..3..7..solved at 12
      #|0..0..1..solved at 5
      #|0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..0..0..4..solved at 9
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..0..0..4..8..12..23..40..59..84..119..156..233..338..443..solved at 465
      #|0..0..0..0..4..8..12..23..40..59..84..119..156..233..338..443..solved at 515
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..solved at 8
      #|0..0..2..4..solved at 9
      #|0..0..1..solved at 6
      #|0..0..1..solved at 5
      #|0..0..0..solved at 5
      #|0..0..0..solved at 6
      #|0..0..1..solved at 6
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..solved at 5
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 6
      #|0..0..0..solved at 4
      #|0..0..0..solved at 7
      #|0..0..0..solved at 3
      #|0..0..0..solved at 5
      #|0..0..1..solved at 5
      #|0..0..1..solved at 6
      #|0..0..0..solved at 4
      #|0..0..0..solved at 7
      #|0..0..1..solved at 4
      #|0..0..1..solved at 6
      #|0..0..0..solved at 3
      #|0..0..0..solved at 5
      #|0..0..1..solved at 5
      #|0..0..1..solved at 7
      #|0..0..1..solved at 4
      #|0..0..0..solved at 4
      #|0..0..0..solved at 6
      #|0..0..0..solved at 3
      #|0..0..0..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..3..solved at 8
      #|0..0..0..0..solved at 6
      #|0..0..0..0..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..3..solved at 8
      #|0..0..0..0..solved at 6
      #|0..0..0..0..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..3..solved at 8
      #|0..0..0..0..solved at 4
      #|0..0..0..0..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..3..solved at 8
      #|0..0..1..solved at 4
      #|0..0..0..0..solved at 4
      #|0..0..0..0..solved at 6
      #|Warning: inventing type variables
      #|0..0..1..2..4..solved at 9
      #|Warning: inventing type variables
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|0..0..2..solved at 7
      #|0..0..2..solved at 7
      #|0..0..2..solved at 6
      #|0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..solved at 7
      #|0..0..3..solved at 6
      #|0..0..2..solved at 6
      #|0..0..2..solved at 6
      #|0..0..3..solved at 9
      #|0..0..2..solved at 6
      #|0..0..3..solved at 9
      #|0..0..3..solved at 7
      #|0..0..3..solved at 6
      #|0..0..2..solved at 6
      #|0..0..2..solved at 6
      #|0..0..2..solved at 6
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..2..solved at 7
      #|0..0..1..solved at 4
      #|0..0..2..solved at 7
      #|0..0..2..solved at 6
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..2..solved at 6
      #|0..0..2..solved at 5
      #|0..0..1..solved at 5
      #|0..0..1..solved at 5
      #|0..0..2..solved at 8
      #|0..0..1..solved at 5
      #|0..0..2..solved at 8
      #|0..0..2..solved at 6
      #|0..0..2..solved at 5
      #|0..0..1..solved at 5
      #|0..0..1..solved at 5
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..0..4..solved at 8
      #|0..0..0..4..8..12..25..38..51..solved at 79
      #|0..0..1..5..13..28..solved at 34
      #|0..0..0..4..8..12..25..38..51..solved at 67
      #|0..0..1..5..12..27..solved at 33
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..0..2..4..solved at 9
      #|0..0..0..1..3..solved at 9
      #|0..0..1..solved at 5
      #|0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..2..5..solved at 9
      #|0..0..1..solved at 5
      #|0..0..0..solved at 3
      #|0..0..2..5..solved at 9
      #|Warning: inventing type variables
      #|0..0..0..0..3..7..solved at 13
      #|0..0..0..2..4..8..16..25..40..65..94..135..193..solved at 253
      #|0..0..1..2..5..9..solved at 16
      #|0..0..1..2..5..9..solved at 21
      #|0..0..1..2..5..9..solved at 16
      #|0..0..1..2..5..9..solved at 21
      #|Warning: inventing type variables
      #|0..0..1..2..5..18..36..65..106..154..217..289..369..495..668..880..1164..1562..solved at 1653
      #|0..0..1..2..5..18..36..65..106..154..217..289..369..495..669..882..1168..1621..solved at 1712
      #|0..0..1..2..5..18..36..67..110..158..221..297..381..507..685..902..solved at 1091
      #|0..0..1..2..5..18..36..65..106..154..217..289..369..495..669..882..1168..1567..solved at 1658
      #|0..0..1..2..5..27..57..110..187..276..391..528..677..910..1243..1650..solved at 1999
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..solved at 4
      #|0..0..0..0..3..7..13..29..50..82..130..185..255..361..475..635..863..1130..1473..1971..solved at 2064
      #|0..0..1..2..5..12..22..36..54..75..105..140..183..248..359..solved at 403
      #|0..0..1..2..solved at 6
      #|0..0..1..3..solved at 7
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..3..solved at 6
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..2..solved at 5
      #|0..0..1..solved at 5
      #|0..0..2..solved at 6
      #|0..0..1..solved at 5
      #|0..0..3..solved at 6
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..0..solved at 3
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..12..21..42..74..122..solved at 148
      #|0..0..1..solved at 4
      #|0..0..1..2..11..21..40..69..113..168..255..349..466..685..solved at 894
      #|0..0..1..solved at 4
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..0..0..4..9..solved at 15
      #|0..0..0..solved at 3
      #|0..0..1..2..solved at 6
      #|0..0..1..2..5..18..36..64..111..166..242..329..428..571..779..1027..1354..solved at 1565
      #|0..0..3..6..14..28..52..solved at 71
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..2..5..10..23..42..solved at 56
      #|0..0..solved at 2
      #|0..0..1..3..9..16..36..67..106..194..304..solved at 331
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..2..5..21..46..87..147..224..319..435..569..758..1029..1391..1899..solved at 2341
      #|0..0..1..3..solved at 7
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..2..4..8..18..35..62..98..solved at 110
      #|0..0..2..4..solved at 8
      #|0..0..2..4..10..22..42..solved at 52
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..5..12..22..38..64..solved at 74
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..4..10..17..32..56..92..144..212..286..390..498..636..solved at 769
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..4..10..17..32..56..92..144..212..286..390..498..636..solved at 772
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..2..4..9..19..42..solved at 55
      #|0..0..1..5..11..20..47..80..solved at 119
      #|0..0..1..5..solved at 13
      #|0..0..2..5..11..21..41..77..127..solved at 197
      #|0..0..2..5..11..21..41..77..127..solved at 198
      #|0..0..1..3..7..12..26..52..88..149..260..solved at 377
      #|0..0..2..5..11..21..41..77..129..solved at 199
      #|0..0..1..4..9..16..solved at 42
      #|0..0..0..0..0..0..solved at 9
      #|0..0..1..solved at 5
      #|0..0..0..solved at 4
      #|0..0..1..solved at 4
      #|0..0..0..6..solved at 10
      #|0..0..1..5..solved at 9
      #|0..0..0..4..11..18..solved at 23
      #|0..0..1..4..12..solved at 17
      #|0..0..0..2..6..11..18..solved at 34
      #|0..0..0..4..solved at 8
      #|0..0..1..5..solved at 9
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..1..4..solved at 9
      #|0..0..1..2..5..8..12..solved at 19
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..8..solved at 14
      #|0..0..1..2..5..12..solved at 23
      #|0..0..1..2..6..solved at 13
      #|0..0..1..2..3..5..solved at 14
      #|0..0..1..2..4..solved at 11
      #|0..0..1..solved at 4
      #|0..0..1..2..3..solved at 8
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..0..0..2..4..6..10..18..29..44..63..83..116..162..210..276..356..442..547..678..812..990..1194..solved at 1334
      #|0..0..solved at 2
      #|0..0..0..0..2..4..6..8..10..12..19..26..46..76..107..147..205..263..336..421..506..604..741..881..1044..1232..1422..1629..1879..2131..2424..2817..3214..3651..4172..4695..solved at 5087
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..0..2..4..10..18..32..51..80..solved at 113
      #|0..0..0..2..4..10..18..32..51..80..solved at 113
      #|0..0..1..2..5..8..12..17..solved at 25
      #|0..0..1..2..3..9..17..25..solved at 33
      #|0..0..1..2..3..7..solved at 17
      #|0..0..1..2..5..solved at 13
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..1..2..3..7..13..21..solved at 33
      #|0..0..0..solved at 3
      #|0..0..1..3..solved at 7
      #|0..0..0..2..solved at 6
      #|0..0..1..2..3..7..13..21..35..solved at 49
      #|0..0..0..2..5..11..23..solved at 33
      #|0..0..3..8..19..43..81..132..221..325..solved at 349
      #|0..0..1..solved at 5
      #|0..0..0..0..0..solved at 5
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..14..29..45..solved at 66
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..solved at 6
      #|0..0..2..4..10..19..solved at 30
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..5..solved at 10
      #|0..0..1..5..solved at 9
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..0..0..1..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..1..5..solved at 12
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..3..9..solved at 15
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..0..0..solved at 4
      #|0..0..2..solved at 5
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..1..solved at 5
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..3..solved at 9
      #|0..0..1..2..5..9..solved at 18
      #|0..0..0..2..4..6..solved at 15
      #|0..0..1..2..4..9..16..29..49..73..solved at 92
      #|0..0..1..2..3..13..24..35..56..77..98..128..158..188..317..446..575..786..997..1208..1470..1732..1994..2353..2712..3071..3579..4087..4595..solved at 4827
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..2..5..9..15..23..34..48..solved at 65
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..2..5..9..15..26..40..62..91..129..185..solved at 233
      #|0..0..0..solved at 3
      #|0..0..1..2..solved at 7
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..2..5..solved at 10
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..3..6..9..solved at 15
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..3..5..14..34..57..90..129..169..244..369..510..752..1102..1514..2024..2580..3292..4288..5422..6658..8154..9827..11675..solved at 11732
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..3..solved at 6
      #|0..0..solved at 2
      #|0..0..1..3..7..11..solved at 17
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..3..5..8..12..solved at 19
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..4..solved at 9
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..2..6..solved at 19
      #|0..0..0..2..6..solved at 13
      #|0..0..1..3..solved at 7
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..2..5..solved at 10
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..4..8..17..solved at 24
      #|0..0..solved at 2
      #|0..0..1..2..5..11..18..33..59..90..137..198..265..359..506..solved at 652
      #|0..0..solved at 2
      #|0..0..3..solved at 8
      #|0..0..2..4..8..18..31..60..101..150..solved at 163
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..1..3..solved at 7
      #|0..0..0..0..0..2..4..6..8..10..12..16..20..24..33..42..51..69..87..105..136..167..198..272..346..420..solved at 579
      #|0..0..1..solved at 4
      #|0..0..1..2..11..23..49..91..170..261..412..605..977..1629..2596..solved at 3144
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..0..1..3..5..10..16..22..solved at 29
      #|0..0..1..3..5..solved at 10
      #|0..0..0..0..0..2..4..6..10..15..20..26..35..44..60..93..126..164..220..276..339..429..519..625..762..899..1061..1245..1429..1619..1870..2121..2414..2842..3298..3771..4325..4898..5489..6562..7686..8963..solved at 8993
      #|0..0..1..3..solved at 7
      #|0..0..1..2..4..solved at 9
      #|0..0..0..0..1..2..3..8..17..27..38..57..76..119..solved at 130
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..2..5..solved at 10
      #|0..0..1..2..5..solved at 10
      #|0..0..0..0..0..2..solved at 9
      #|0..0..0..0..0..2..solved at 9
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..0..2..4..solved at 9
      #|0..0..1..2..3..4..7..11..15..22..solved at 32
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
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
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..3..solved at 10
      #|0..0..0..0..1..2..3..6..14..24..41..solved at 56
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..10..19..solved at 34
      #|0..0..1..solved at 4
      #|0..0..0..0..0..0..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..0..0..0..0..solved at 8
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
      #|0..0..1..2..6..10..16..23..30..37..solved at 45
      #|0..0..0..0..3..solved at 8
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..9..solved at 21
      #|0..0..solved at 2
      #|0..0..1..2..5..13..23..40..85..175..289..429..616..839..1266..2029..2859..4521..6346..8908..11958..16873..22149..29861..38765..50684..64789..solved at 83620
      #|0..0..1..solved at 4
      #|0..0..1..2..5..solved at 13
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..2..5..9..solved at 21
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..5..10..20..34..52..74..131..195..solved at 221
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..0..0..1..2..3..6..15..24..35..55..solved at 69
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..0..1..2..3..solved at 8
      #|0..0..1..2..3..9..17..25..solved at 32
      #|0..0..0..1..2..3..7..14..22..solved at 30
      #|0..0..1..2..3..7..solved at 17
      #|0..0..1..2..3..solved at 9
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..0..2..solved at 9
      #|0..0..0..solved at 3
      #|0..0..1..2..5..11..18..25..36..50..71..100..135..solved at 170
      #|0..0..1..2..5..8..11..solved at 21
      #|0..0..1..2..3..solved at 8
      #|0..0..solved at 2
      #|0..0..1..3..7..12..19..27..35..47..63..79..105..158..217..317..425..561..807..1106..1605..2654..4003..5714..8590..12127..16690..22914..31350..42377..solved at 49994
      #|0..0..1..2..5..11..18..25..36..50..71..100..135..solved at 170
      #|0..0..1..2..5..8..11..solved at 21
      #|0..0..1..2..3..solved at 8
      #|0..0..1..solved at 4
      #|0..0..1..2..5..8..11..20..32..44..66..89..113..solved at 138
      #|0..0..1..2..3..solved at 9
      #|0..0..1..2..5..solved at 13
      #|0..0..1..2..5..solved at 11
      #|0..0..1..2..solved at 7
      #|0..0..1..2..5..10..15..20..solved at 29
      #|0..0..1..2..5..solved at 13
      #|0..0..1..solved at 4
      #|0..0..1..5..solved at 11
      #|0..0..solved at 2
      #|0..0..0..0..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..0..0..0..3..11..20..49..80..112..solved at 145
      #|0..0..0..0..1..2..3..6..9..12..17..22..27..39..51..63..80..97..114..134..154..174..250..326..402..solved at 444
      #|Warning: inventing type variables
      #|0..0..1..2..3..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..3..solved at 8
      #|0..0..1..2..solved at 6
      #|0..0..1..2..3..4..17..39..solved at 61
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..0..2..6..10..16..22..28..34..40..46..solved at 56
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..4..solved at 9
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..5..13..25..solved at 31
      #|0..0..solved at 3
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..0..1..4..7..solved at 12
      #|0..0..2..4..solved at 8
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..2..4..6..8..10..12..20..28..36..57..78..99..135..171..207..357..507..683..936..1189..1482..1854..2226..2636..3182..3728..4377..solved at 4570
      #|0..0..solved at 2
      #|0..0..0..0..1..3..5..11..20..30..solved at 38
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..2..5..solved at 10
      #|0..0..0..1..3..5..13..25..38..62..94..134..202..296..solved at 336
      #|0..0..1..2..5..11..17..23..solved at 33
      #|0..0..1..2..5..solved at 11
      #|0..0..0..2..solved at 6
      #|0..0..1..3..solved at 7
      #|0..0..0..0..0..1..3..5..11..17..23..32..41..50..solved at 65
      #|0..0..1..solved at 4
      #|0..0..0..1..3..5..solved at 10
      #|0..0..1..3..5..solved at 10
      #|0..0..0..0..0..3..6..9..16..23..30..46..62..79..122..165..220..309..409..533..702..882..1093..1385..1691..2030..2414..2865..3419..4180..5050..6077..solved at 6102
      #|0..0..1..2..4..solved at 9
      #|0..0..0..0..1..2..3..6..9..12..16..20..24..54..89..125..195..284..374..581..819..1106..solved at 1273
      #|0..0..1..3..6..9..solved at 15
      #|0..0..1..2..5..solved at 11
      #|0..0..1..2..solved at 7
      #|0..0..1..2..7..solved at 12
      #|0..0..0..0..0..0..1..4..7..11..15..19..26..33..43..57..71..88..105..127..149..176..206..236..276..316..357..400..446..492..554..618..682..770..858..951..1044..solved at 1071
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..1..3..5..12..20..30..47..69..solved at 85
      #|0..0..0..1..2..3..5..7..9..solved at 19
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..1..2..5..8..solved at 17
      #|0..0..1..2..5..8..solved at 16
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..0..0..1..3..5..7..9..11..16..21..solved at 31
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..0..0..0..0..1..6..11..17..23..29..38..47..59..78..97..118..139..165..191..218..248..278..315..352..389..426..466..506..557..609..661..744..827..915..1003..solved at 1048
      #|0..0..0..1..2..3..8..solved at 16
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..1..2..5..8..solved at 17
      #|0..0..1..2..5..8..solved at 16
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..2..5..solved at 11
      #|0..0..1..2..5..11..17..23..solved at 33
      #|0..0..1..2..5..solved at 11
      #|0..0..1..2..solved at 7
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..4..11..22..40..69..solved at 82
      #|0..0..0..0..1..4..7..10..13..16..23..30..45..72..100..134..171..212..254..solved at 271
      #|0..0..1..2..4..8..12..solved at 20
      #|0..0..0..1..3..5..11..19..27..39..51..63..82..101..120..154..197..240..309..382..464..556..648..743..849..975..1182..1420..1715..2048..2409..2835..solved at 2998
      #|0..0..0..2..5..solved at 10
      #|0..0..1..solved at 4
      #|0..0..1..2..4..solved at 9
      #|0..0..0..1..2..3..4..5..6..9..12..15..23..31..39..47..55..63..98..133..168..209..251..293..solved at 314
      #|Warning: inventing type variables
      #|0..0..1..2..3..10..solved at 19
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..2..6..12..27..solved at 44
      #|Warning: inventing type variables
      #|0..0..1..2..6..12..27..solved at 44
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..0..solved at 7
      #|0..0..0..6..12..18..30..42..54..74..solved at 83
      #|0..0..solved at 2
      #|0..0..0..6..12..18..30..42..54..70..solved at 79
      #|0..0..solved at 2
      #|0..0..1..4..10..solved at 19
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..6..12..20..solved at 29
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..4..10..20..solved at 32
      #|0..0..2..4..solved at 8
      #|0..0..2..4..solved at 8
      #|0..0..solved at 2
      #|0..0..1..4..9..18..29..43..solved at 60
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..2..5..solved at 12
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..2..4..solved at 8
      #|0..0..1..3..solved at 9
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..0..solved at 3
      #|0..0..1..3..5..9..15..25..solved at 33
      #|0..0..1..3..solved at 7
      #|0..0..1..3..solved at 7
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..3..7..17..32..53..74..95..121..147..185..223..261..solved at 295
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..solved at 5
      #|0..0..0..solved at 3
      #|0..0..2..5..solved at 9
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..1..2..3..7..13..21..34..solved at 47
      #|0..0..0..0..1..4..9..19..solved at 28
      #|0..0..1..2..4..9..15..solved at 23
      #|0..0..1..2..4..9..15..solved at 23
      #|0..0..1..solved at 4
      #|0..0..1..2..3..7..solved at 13
      #|0..0..1..2..3..solved at 9
      #|0..0..0..1..2..3..9..15..21..solved at 29
      #|0..0..2..4..solved at 8
      #|0..0..1..2..5..9..15..23..solved at 37
      #|0..0..solved at 2
      #|0..0..1..2..5..solved at 10
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..2..3..7..solved at 13
      #|0..0..1..2..3..solved at 9
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..3..5..10..20..33..solved at 48
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..2..5..solved at 9
      #|0..0..1..3..7..solved at 13
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..2..7..solved at 12
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..3..6..9..12..solved at 20
      #|Warning: inventing type variables
      #|0..0..0..1..2..3..solved at 8
      #|0..0..0..1..2..3..solved at 8
      #|0..0..0..1..2..3..solved at 10
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..1..4..11..24..42..solved at 56
      #|0..0..1..3..5..solved at 10
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..2..3..7..14..25..45..70..99..147..196..256..solved at 295
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..0..0..0..2..4..6..8..10..12..23..34..solved at 50
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..1..3..solved at 7
      #|0..0..1..2..3..7..13..21..36..solved at 51
      #|0..0..0..1..3..7..solved at 14
      #|0..0..1..2..solved at 6
      #|0..0..0..0..1..4..9..19..solved at 28
      #|0..0..1..2..3..7..13..21..34..solved at 47
      #|0..0..1..2..solved at 6
      #|0..0..1..4..solved at 9
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..1..2..solved at 6
      #|0..0..1..3..7..solved at 13
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..solved at 7
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..3..5..solved at 10
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..3..solved at 7
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..3..7..12..17..27..solved at 40
      #|0..0..solved at 2
      #|0..0..1..2..3..7..13..23..solved at 38
      #|0..0..solved at 2
      #|0..0..1..2..3..7..solved at 15
      #|0..0..1..3..solved at 7
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..3..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..solved at 13
      #|0..0..1..2..5..solved at 13
      #|0..0..1..2..3..7..12..17..24..31..38..60..82..111..solved at 156
      #|0..0..1..2..3..7..12..17..24..31..38..60..82..111..solved at 156
      #|0..0..1..2..3..7..12..17..24..31..38..54..70..86..solved at 127
      #|0..0..1..2..3..11..21..31..68..111..154..278..420..562..1380..2297..4114..solved at 7622
      #|0..0..1..2..3..11..21..31..68..111..154..278..420..562..1380..2297..4114..solved at 7684
      #|0..0..1..2..8..19..65..168..solved at 344
      #|0..0..1..2..8..19..65..168..solved at 391
      #|0..0..solved at 2
      #|0..0..1..2..6..11..solved at 17
      #|0..0..1..2..5..12..22..solved at 38
      #|0..0..1..2..3..7..solved at 14
      #|0..0..3..6..11..solved at 19
      #|0..0..1..2..3..7..12..17..22..27..32..55..78..106..solved at 134
      #|0..0..1..2..3..7..12..17..22..27..32..54..76..98..168..238..375..solved at 456
      #|0..0..1..2..3..solved at 8
      #|0..0..0..0..2..5..solved at 11
      #|0..0..solved at 2
      #|0..0..2..4..solved at 8
      #|0..0..2..solved at 6
      #|0..0..1..2..3..7..12..17..23..29..35..61..87..119..solved at 167
      #|0..0..0..solved at 3
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..2..4..solved at 9
      #|0..0..1..2..4..solved at 9
      #|0..0..1..2..solved at 6
      #|0..0..0..0..1..3..5..7..9..11..23..35..solved at 47
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..8..15..30..solved at 36
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..2..6..13..solved at 23
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..2..7..18..33..56..94..142..210..solved at 227
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..1..2..5..11..19..28..43..63..87..116..146..179..242..308..solved at 328
      #|0..0..solved at 2
      #|0..0..1..6..12..24..48..82..solved at 106
      #|0..0..solved at 2
      #|0..0..0..2..7..13..31..solved at 44
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..1..2..3..7..12..17..24..31..38..67..96..132..solved at 180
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
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..2..4..6..8..11..14..17..23..solved at 33
      #|0..0..solved at 2
      #|0..0..0..2..4..6..10..14..18..solved at 26
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..2..4..6..8..11..14..17..23..solved at 33
      #|0..0..solved at 2
      #|0..0..0..2..4..6..10..14..18..solved at 26
      #|0..0..solved at 2
      #|0..0..1..2..3..8..14..20..28..solved at 37
      #|0..0..1..2..3..7..12..17..34..53..87..solved at 123
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..3..5..solved at 10
      #|0..0..1..3..solved at 7
      #|0..0..1..solved at 4
      #|0..0..0..1..2..3..11..solved at 21
      #|0..0..0..0..2..4..6..solved at 12
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..0..solved at 3
      #|0..0..1..5..13..solved at 22
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..6..14..25..solved at 31
      #|0..0..1..6..14..25..solved at 36
      #|0..0..2..8..17..29..solved at 36
      #|0..0..2..8..17..29..solved at 41
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..4..solved at 9
      #|0..0..1..2..3..4..6..8..10..solved at 18
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..0..1..2..3..6..9..12..15..18..21..30..39..48..65..82..99..solved at 133
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..2..5..9..15..30..47..76..solved at 125
      #|0..0..1..3..solved at 8
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..1..2..3..7..15..29..61..108..176..260..387..562..solved at 687
      #|0..0..0..1..3..7..12..19..36..58..96..160..268..432..657..976..1427..2105..3058..4503..6648..9750..14541..solved at 14607
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..2..5..9..15..solved at 24
      #|0..0..1..3..solved at 7
      #|Warning: inventing type variables
      #|0..0..1..3..solved at 7
      #|Warning: inventing type variables
      #|0..0..2..4..9..22..40..70..solved at 93
      #|0..0..0..2..4..solved at 9
      #|0..0..2..4..11..25..43..76..125..181..282..430..596..solved at 929
      #|0..0..solved at 2
      #|0..0..2..4..9..22..42..78..solved at 101
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..0..0..solved at 4
      #|0..0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..1..solved at 6
      #|0..0..solved at 2
      #|0..0..1..3..5..solved at 10
      #|0..0..1..2..4..solved at 11
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..3..solved at 7
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..1..4..7..solved at 12
      #|0..0..0..1..2..3..14..solved at 22
      #|0..0..0..1..3..5..17..30..43..solved at 51
      #|0..0..1..3..6..solved at 15
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..2..4..solved at 8
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..4..solved at 8
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..2..4..10..18..30..solved at 45
      #|0..0..2..4..10..18..30..44..58..92..144..196..solved at 229
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..2..6..solved at 10
      #|0..0..0..2..6..solved at 11
      #|0..0..0..2..6..solved at 13
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..2..6..solved at 10
      #|0..0..0..2..6..solved at 11
      #|0..0..0..2..6..solved at 13
      #|Warning: inventing type variables
      #|0..0..2..4..solved at 8
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..4..solved at 8
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..2..4..10..18..30..solved at 45
      #|0..0..2..4..10..18..30..44..58..92..144..196..solved at 229
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..5..solved at 9
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..2..5..solved at 9
      #|0..0..1..6..14..solved at 19
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..2..4..10..20..34..52..72..94..128..solved at 151
      #|0..0..2..4..10..20..34..52..72..94..132..solved at 155
      #|0..0..2..4..10..20..solved at 31
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..0..0..solved at 4
      #|0..0..0..0..0..0..solved at 6
      #|0..0..2..4..6..15..solved at 24
      #|0..0..0..0..0..solved at 5
      #|0..0..2..4..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..0..solved at 4
      #|Warning: inventing type variables
      #|0..0..0..0..solved at 4
      #|0..0..0..0..0..0..solved at 6
      #|0..0..2..4..6..15..solved at 24
      #|0..0..0..0..0..solved at 5
      #|0..0..2..4..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..0..solved at 4
      #|0..0..1..2..6..solved at 11
      #|0..0..1..3..solved at 7
      #|0..0..0..0..solved at 4
      #|0..0..0..0..solved at 4
      #|0..0..2..6..10..22..solved at 29
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..6..solved at 12
      #|0..0..0..0..0..solved at 6
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..6..solved at 12
      #|0..0..0..0..0..solved at 6
      #|0..0..0..solved at 3
      #|0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..4..9..solved at 14
      #|0..0..1..2..4..solved at 11
      #|0..0..1..2..4..solved at 11
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..6..13..solved at 18
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..1..4..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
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
      #|0..0..solved at 4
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
      #|0..0..2..12..solved at 23
      #|0..0..0..solved at 3
      #|0..0..0..8..solved at 14
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..8..solved at 20
      #|0..0..0..solved at 3
      #|0..0..0..4..solved at 11
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..8..solved at 20
      #|0..0..0..solved at 3
      #|0..0..0..4..solved at 11
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..12..solved at 17
      #|0..0..0..0..6..solved at 11
      #|0..0..0..0..4..solved at 20
      #|0..0..1..solved at 4
      #|0..0..3..solved at 8
      #|0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..3..solved at 8
      #|0..0..solved at 3
      #|0..0..2..8..solved at 12
      #|0..0..0..6..solved at 11
      #|0..0..0..6..solved at 10
      #|0..0..0..solved at 5
      #|0..0..0..solved at 3
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..2..6..15..30..solved at 39
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..3..7..14..solved at 20
      #|0..0..0..2..6..13..solved at 22
      #|0..0..2..8..16..26..36..54..80..118..solved at 128
      #|0..0..0..4..10..22..solved at 30
      #|0..0..0..5..12..23..solved at 31
      #|0..0..0..5..12..23..solved at 29
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..3..solved at 6
      #|0..0..2..8..solved at 12
      #|0..0..2..solved at 5
      #|0..0..1..solved at 5
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..0..solved at 6
      #|0..0..1..solved at 4
      #|0..0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..3..solved at 6
      #|0..0..2..8..solved at 12
      #|0..0..2..solved at 5
      #|0..0..1..solved at 5
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..1..8..solved at 13
      #|0..0..2..solved at 5
      #|0..0..1..8..solved at 12
      #|0..0..1..solved at 4
      #|0..0..0..solved at 6
      #|0..0..1..solved at 4
      #|0..0..0..solved at 4
      #|0..0..2..4..solved at 8
      #|0..0..0..1..solved at 6
      #|0..0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..4..solved at 8
      #|0..0..3..6..13..solved at 18
      #|0..0..2..8..solved at 12
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..0..solved at 5
      #|0..0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..8..solved at 12
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..0..solved at 5
      #|0..0..0..solved at 3
      #|0..0..4..8..solved at 12
      #|0..0..2..7..16..solved at 24
      #|0..0..2..7..16..solved at 21
      #|0..0..solved at 2
      #|0..0..1..solved at 6
      #|0..0..1..solved at 5
      #|0..0..1..solved at 7
      #|0..0..1..solved at 5
      #|0..0..1..solved at 7
      #|0..0..1..solved at 7
      #|0..0..1..solved at 5
      #|0..0..1..solved at 6
      #|0..0..1..solved at 7
      #|0..0..1..solved at 7
      #|0..0..1..7..18..solved at 23
      #|0..0..1..7..18..solved at 24
      #|0..0..1..solved at 6
      #|0..0..1..solved at 5
      #|0..0..1..solved at 7
      #|0..0..1..solved at 6
      #|0..0..1..solved at 8
      #|0..0..1..solved at 8
      #|0..0..1..solved at 5
      #|0..0..1..solved at 6
      #|0..0..1..7..18..solved at 24
      #|0..0..1..7..18..solved at 23
      #|0..0..1..solved at 5
      #|0..0..1..solved at 6
      #|0..0..0..solved at 3
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..2..4..6..solved at 11
      #|0..0..solved at 2
      #|0..0..2..5..solved at 9
      #|0..0..2..4..10..solved at 15
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..0..0..solved at 4
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..2..9..21..50..95..171..304..516..solved at 529
      #|0..0..6..solved at 9
      #|0..0..6..12..solved at 16
      #|0..0..6..12..35..solved at 40
      #|0..0..2..9..solved at 15
      #|0..0..1..2..solved at 6
      #|0..0..1..3..11..23..54..solved at 61
      #|0..0..solved at 2
      #|0..0..6..14..42..solved at 79
      #|0..0..8..20..49..98..180..273..416..599..866..solved at 952
      #|0..0..5..10..19..solved at 24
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
      #|0..0..3..solved at 7
      #|0..0..3..solved at 6
      #|0..0..solved at 2
      #|0..0..3..solved at 7
      #|0..0..3..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..6..14..29..solved at 36
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..6..14..29..solved at 36
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..2..4..solved at 8
      #|0..0..2..4..6..solved at 11
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..2..4..solved at 8
      #|0..0..2..4..6..solved at 11
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..3..11..29..solved at 35
      #|0..0..0..7..solved at 12
      #|0..0..0..7..solved at 13
      #|0..0..1..3..5..10..19..31..57..97..145..220..338..500..713..1144..1787..2911..solved at 3089
      #|0..0..0..solved at 3
      #|0..0..0..3..12..31..76..168..355..775..1580..solved at 2453
      #|0..0..0..3..12..31..76..168..355..775..1580..solved at 2451
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..2..6..14..24..56..solved at 63
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..4..6..8..10..solved at 17
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..4..9..solved at 13
      #|0..0..solved at 2
      #|0..0..2..8..18..solved at 26
      #|0..0..solved at 2
      #|0..0..2..8..18..solved at 23
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..6..solved at 10
      #|0..0..solved at 2
      #|0..0..0..2..solved at 7
      #|0..0..solved at 2
      #|0..0..0..2..solved at 6
      #|0..0..3..solved at 6
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 6
      #|0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..3..solved at 8
      #|0..0..3..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..solved at 8
      #|0..0..3..solved at 8
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..2..solved at 7
      #|0..0..2..solved at 7
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..2..solved at 7
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..0..2..7..14..solved at 22
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..4..9..14..27..solved at 38
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..3..8..13..26..solved at 38
      #|0..0..solved at 2
      #|0..0..0..1..2..3..solved at 8
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..2..6..solved at 13
      #|0..0..4..solved at 7
      #|0..0..3..solved at 8
      #|0..0..3..solved at 8
      #|0..0..2..solved at 6
      #|0..0..2..solved at 6
      #|0..0..3..solved at 6
      #|0..0..2..5..solved at 9
      #|0..0..2..6..solved at 10
      #|0..0..1..4..9..20..solved at 34
      #|0..0..1..3..5..9..13..18..solved at 26
      #|0..0..1..2..5..solved at 10
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..2..solved at 6
      #|0..0..2..solved at 5
      #|0..0..2..4..6..solved at 11
      #|0..0..0..0..0..solved at 5
      #|0..0..0..0..1..solved at 6
      #|0..0..0..0..1..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..0..1..2..3..8..solved at 16
      #|0..0..1..solved at 4
      #|0..0..0..1..2..3..8..solved at 16
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..5..solved at 10
      #|0..0..1..2..solved at 6
      #|0..0..0..solved at 3
      #|0..0..0..0..2..solved at 7
      #|0..0..1..solved at 4
      #|0..0..1..2..3..7..solved at 13
      #|0..0..1..2..3..solved at 9
      #|0..0..0..1..solved at 5
      #|0..0..1..2..5..solved at 11
      #|Warning: inventing type variables
      #|0..0..0..1..2..3..8..13..18..57..118..228..519..solved at 739
      #|0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..1..2..3..11..solved at 21
      #|0..0..2..4..6..22..solved at 44
      #|0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 4
      #|0..0..0..1..2..3..7..11..15..28..41..54..86..118..150..214..278..342..solved at 386
      #|0..0..1..solved at 4
      #|0..0..2..4..solved at 8
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..0..solved at 4
      #|0..0..0..1..2..3..7..11..15..27..39..51..82..113..144..211..278..345..solved at 1169
      #|0..0..1..3..solved at 7
      #|0..0..2..4..8..18..solved at 29
      #|0..0..0..0..1..2..3..4..5..6..9..12..15..solved at 29
      #|0..0..4..solved at 7
      #|0..0..2..4..6..14..29..55..116..192..282..438..608..822..1149..solved at 1427
      #|0..0..2..4..6..14..28..53..111..180..265..435..622..865..1235..solved at 1556
      #|0..0..1..solved at 6
      #|0..0..1..solved at 6
      #|0..0..1..2..3..7..14..25..49..78..solved at 93
      #|0..0..1..2..3..7..14..25..solved at 37
      #|0..0..4..13..25..54..solved at 66
      #|0..0..5..14..28..65..138..solved at 149
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|Warning: inventing type variables
      #|0..0..2..4..12..22..solved at 28
      #|Warning: inventing type variables
      #|0..0..0..1..4..solved at 9
      #|0..0..5..10..23..44..solved at 50
      #|0..0..5..10..23..44..solved at 50
      #|0..0..1..solved at 5
      #|0..0..0..solved at 3
      #|0..0..0..solved at 5
      #|0..0..0..solved at 3
      #|0..0..0..solved at 5
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..2..4..12..22..solved at 28
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..2..4..solved at 9
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..2..4..solved at 9
      #|Warning: inventing type variables
      #|0..0..0..0..1..2..3..6..9..12..22..32..46..65..84..solved at 101
      #|Warning: inventing type variables
      #|0..0..0..1..4..solved at 9
      #|0..0..4..solved at 7
      #|0..0..4..solved at 7
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..1..4..9..24..50..90..164..solved at 182
      #|0..0..2..solved at 5
      #|0..0..3..solved at 6
      #|0..0..1..solved at 4
      #|0..0..2..solved at 5
      #|0..0..3..7..15..34..solved at 53
      #|0..0..1..solved at 5
      #|0..0..2..5..12..23..48..82..124..209..315..solved at 340
      #|0..0..2..solved at 5
      #|0..0..3..solved at 6
      #|0..0..1..solved at 4
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..4..11..25..solved at 35
      #|0..0..3..9..solved at 16
      #|0..0..4..12..33..85..171..319..619..1102..1972..solved at 2839
      #|0..0..4..solved at 7
      #|0..0..solved at 3
      #|0..0..4..solved at 7
      #|0..0..3..solved at 6
      #|0..0..solved at 3
      #|0..0..4..solved at 7
      #|0..0..3..solved at 6
      #|0..0..solved at 3
      #|0..0..4..solved at 7
      #|0..0..solved at 2
      #|0..0..3..solved at 6
      #|0..0..1..solved at 5
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..2..solved at 6
      #|0..0..2..solved at 6
      #|0..0..1..3..solved at 7
      #|0..0..1..3..5..7..13..solved at 21
      #|0..0..2..solved at 6
      #|0..0..2..solved at 5
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..2..solved at 6
      #|0..0..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..1..solved at 7
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..7..solved at 12
      #|0..0..1..7..solved at 13
      #|0..0..0..1..solved at 5
      #|0..0..1..7..solved at 11
      #|0..0..0..2..solved at 6
      #|0..0..1..solved at 7
      #|0..0..solved at 2
      #|0..0..1..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..6..15..solved at 22
      #|0..0..1..solved at 7
      #|0..0..1..solved at 6
      #|0..0..solved at 2
      #|0..0..0..2..9..solved at 20
      #|0..0..1..5..11..19..28..41..64..solved at 79
      #|0..0..1..5..11..19..28..42..67..solved at 86
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..2..5..solved at 9
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..5..solved at 9
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..2..7..solved at 13
      #|0..0..0..solved at 3
      #|0..0..1..4..solved at 8
      #|0..0..1..4..solved at 8
      #|0..0..0..1..2..3..solved at 8
      #|0..0..0..0..0..0..0..9..19..29..solved at 54
      #|0..0..0..0..0..0..0..9..19..29..solved at 54
      #|0..0..1..3..7..solved at 13
      #|0..0..1..3..7..solved at 13
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|0..0..1..6..23..solved at 69
      #|0..0..1..6..23..solved at 64
      #|0..0..1..6..23..82..273..888..solved at 2523
      #|0..0..1..2..3..solved at 8
      #|0..0..1..2..3..solved at 8
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|0..0..0..solved at 3
      #|0..0..0..solved at 4
      #|0..0..0..1..2..3..solved at 8
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..4..9..16..solved at 26
      #|0..0..1..solved at 4
      #|0..0..1..4..9..16..solved at 29
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..1..2..3..6..solved at 12
      #|0..0..1..solved at 4
      #|0..0..0..3..solved at 7
      #|0..0..1..3..solved at 7
      #|0..0..1..3..solved at 7
      #|0..0..1..3..solved at 9
      #|0..0..0..0..3..solved at 10
      #|0..0..1..4..8..16..solved at 22
      #|0..0..1..4..8..18..solved at 25
      #|0..0..0..0..0..3..8..13..solved at 21
      #|0..0..0..0..0..3..7..11..solved at 20
      #|0..0..1..solved at 5
      #|0..0..1..2..6..solved at 13
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..2..6..solved at 13
      #|0..0..1..2..solved at 7
      #|0..0..1..3..solved at 7
      #|0..0..1..solved at 4
      #|0..0..1..4..9..solved at 14
      #|0..0..1..4..7..11..20..29..45..solved at 54
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..0..solved at 4
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..3..8..solved at 13
      #|0..0..solved at 2
      #|0..0..2..solved at 7
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..4..7..solved at 12
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..2..3..solved at 8
      #|0..0..1..solved at 4
      #|0..0..1..2..3..solved at 9
      #|0..0..1..solved at 4
      #|0..0..2..6..14..24..44..96..158..276..432..656..958..1366..1892..2626..solved at 3002
      #|0..0..2..6..14..24..44..78..116..214..solved at 270
      #|0..0..2..6..12..27..50..86..155..246..solved at 308
      #|0..0..2..8..14..26..40..70..122..178..278..400..532..750..1046..solved at 1127
      #|0..0..2..4..10..solved at 20
      #|0..0..2..6..12..27..50..86..155..246..solved at 267
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..2..4..solved at 11
      #|0..0..1..2..4..solved at 11
      #|0..0..1..solved at 4
      #|0..0..0..0..solved at 4
      #|0..0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..0..0..0..2..9..16..34..52..74..solved at 89
      #|Warning: inventing type variables
      #|0..0..1..3..solved at 7
      #|0..0..1..2..3..4..6..13..20..solved at 30
      #|0..0..0..0..0..2..8..14..27..solved at 38
      #|0..0..0..0..0..2..7..12..22..33..44..solved at 56
      #|0..0..0..0..solved at 4
      #|0..0..0..0..solved at 4
      #|0..0..1..3..solved at 7
      #|0..0..1..2..7..solved at 13
      #|Warning: inventing type variables
      #|0..0..1..3..solved at 7
      #|0..0..1..6..solved at 12
      #|0..0..1..2..3..solved at 8
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..0..0..solved at 4
      #|0..0..1..3..5..9..solved at 15
      #|0..0..1..3..5..8..solved at 14
      #|0..0..solved at 2
      #|0..0..1..4..solved at 10
      #|0..0..1..4..8..solved at 17
      #|0..0..solved at 2
      #|0..0..1..5..solved at 9
      #|0..0..0..2..4..7..solved at 13
      #|0..0..1..4..9..solved at 20
      #|0..0..solved at 2
      #|0..0..1..7..15..36..solved at 51
      #|0..0..1..7..15..33..81..solved at 95
      #|0..0..solved at 2
      #|0..0..1..3..7..19..44..77..157..272..solved at 293
      #|0..0..1..3..7..19..46..84..solved at 117
      #|0..0..3..16..32..65..149..267..480..753..solved at 794
      #|0..0..1..solved at 4
      #|0..0..0..0..solved at 4
      #|0..0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..2..5..solved at 11
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..0..1..2..3..7..11..15..27..39..51..solved at 139
      #|0..0..solved at 2
      #|0..0..1..2..5..9..15..22..29..36..47..58..73..solved at 87
      #|0..0..solved at 2
      #|0..0..1..2..7..14..33..solved at 59
      #|0..0..1..2..6..12..27..52..101..191..464..953..2063..solved at 2749
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..5..solved at 11
      #|0..0..1..solved at 4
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
      #|0..0..1..solved at 4
      #|0..0..2..7..16..solved at 24
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..2..6..10..24..49..87..solved at 98
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..0..1..solved at 5
      #|0..0..1..2..5..9..solved at 20
      #|Warning: inventing type variables
      #|0..0..1..2..3..solved at 8
      #|0..0..0..0..solved at 4
      #|Warning: inventing type variables
      #|0..0..0..2..solved at 6
      #|0..0..1..5..13..solved at 24
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..2..5..9..15..22..29..36..47..58..73..solved at 87
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..1..2..3..solved at 8
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..2..5..13..solved at 19
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..1..2..6..11..18..27..36..45..62..79..103..166..230..310..solved at 378
      #|0..0..3..6..11..23..44..77..147..232..338..508..701..941..1308..solved at 1552
      #|0..0..3..6..11..23..43..75..142..220..321..505..717..992..1413..solved at 1717
      #|0..0..2..solved at 8
      #|0..0..2..solved at 8
      #|0..0..2..4..8..16..29..47..79..116..solved at 131
      #|0..0..2..4..8..16..29..47..solved at 59
      #|0..0..5..15..30..64..solved at 76
      #|0..0..6..16..33..74..153..solved at 164
      #|0..0..4..solved at 7
      #|0..0..3..9..22..solved at 44
      #|0..0..3..10..solved at 14
      #|0..0..3..9..solved at 13
      #|0..0..3..8..21..solved at 39
      #|0..0..7..solved at 14
      #|0..0..7..solved at 11
      #|0..0..7..solved at 12
      #|0..0..7..solved at 11
      #|0..0..7..solved at 16
      #|0..0..7..solved at 11
      #|0..0..7..solved at 14
      #|0..0..7..solved at 11
      #|0..0..7..solved at 14
      #|0..0..7..solved at 11
      #|0..0..7..solved at 12
      #|0..0..7..solved at 11
      #|0..0..7..16..32..69..solved at 85
      #|0..0..7..solved at 11
      #|0..0..7..14..28..63..solved at 74
      #|0..0..7..solved at 11
      #|0..0..7..solved at 14
      #|0..0..7..solved at 11
      #|0..0..7..solved at 12
      #|0..0..7..solved at 11
      #|0..0..7..solved at 16
      #|0..0..7..solved at 11
      #|0..0..7..solved at 14
      #|0..0..7..solved at 11
      #|0..0..7..solved at 14
      #|0..0..7..solved at 11
      #|0..0..7..solved at 12
      #|0..0..7..solved at 11
      #|0..0..7..16..32..69..solved at 85
      #|0..0..7..solved at 11
      #|0..0..7..14..28..63..solved at 74
      #|0..0..7..solved at 11
      #|0..0..7..solved at 14
      #|0..0..7..solved at 10
      #|0..0..7..solved at 12
      #|0..0..7..solved at 10
      #|0..0..7..solved at 16
      #|0..0..7..solved at 10
      #|0..0..7..solved at 14
      #|0..0..7..solved at 10
      #|0..0..7..solved at 14
      #|0..0..7..solved at 10
      #|0..0..7..solved at 12
      #|0..0..7..solved at 10
      #|0..0..7..16..32..69..solved at 85
      #|0..0..7..solved at 10
      #|0..0..7..14..28..63..solved at 74
      #|0..0..7..solved at 10
      #|0..0..7..solved at 14
      #|0..0..7..solved at 10
      #|0..0..7..solved at 12
      #|0..0..7..solved at 10
      #|0..0..7..solved at 16
      #|0..0..7..solved at 10
      #|0..0..7..solved at 14
      #|0..0..7..solved at 10
      #|0..0..7..solved at 14
      #|0..0..7..solved at 10
      #|0..0..7..solved at 12
      #|0..0..7..solved at 10
      #|0..0..7..16..32..69..solved at 85
      #|0..0..7..solved at 10
      #|0..0..7..14..28..63..solved at 74
      #|0..0..7..solved at 10
      #|0..0..7..21..70..154..solved at 169
      #|0..0..7..21..70..152..solved at 158
      #|0..0..8..solved at 12
      #|0..0..8..solved at 12
      #|0..0..9..solved at 14
      #|0..0..7..solved at 10
      #|0..0..8..solved at 14
      #|0..0..8..solved at 14
      #|0..0..9..solved at 16
      #|0..0..7..solved at 12
      #|0..0..8..solved at 12
      #|0..0..8..solved at 12
      #|0..0..9..solved at 14
      #|0..0..7..solved at 10
      #|0..0..8..16..33..solved at 39
      #|0..0..8..16..33..solved at 38
      #|0..0..9..18..solved at 29
      #|0..0..7..18..38..85..173..313..563..925..1421..2172..3180..4462..6241..solved at 7792
      #|0..0..8..solved at 12
      #|0..0..8..solved at 12
      #|0..0..9..solved at 14
      #|0..0..7..solved at 10
      #|0..0..8..solved at 14
      #|0..0..8..solved at 14
      #|0..0..9..solved at 16
      #|0..0..7..solved at 12
      #|0..0..8..solved at 12
      #|0..0..8..solved at 12
      #|0..0..9..solved at 14
      #|0..0..7..solved at 10
      #|0..0..8..16..33..solved at 39
      #|0..0..8..16..33..solved at 38
      #|0..0..9..18..solved at 29
      #|0..0..7..18..38..85..173..313..563..925..1421..2172..3180..4462..6243..solved at 7790
      #|0..0..solved at 3
      #|0..0..1..2..solved at 6
      #|0..0..0..1..2..3..4..5..6..9..12..15..20..25..30..solved at 51
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..0..0..0..0..solved at 6
      #|0..0..0..0..solved at 4
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..3..6..solved at 12
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..1..solved at 5
      #|Warning: inventing type variables
      #|0..0..0..1..solved at 5
      #|Warning: inventing type variables
      #|0..0..1..2..5..solved at 12
      #|0..0..2..solved at 5
      #|0..0..0..0..1..2..3..5..7..9..21..35..54..79..104..137..173..216..solved at 246
      #|0..0..1..solved at 4
      #|0..0..2..solved at 6
      #|0..0..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..3..7..solved at 21
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..7..13..24..solved at 31
      #|0..0..1..solved at 4
      #|0..0..0..0..0..2..4..6..8..10..12..16..20..24..35..46..57..76..95..114..153..192..231..313..395..477..solved at 701
      #|0..0..1..2..solved at 6
      #|0..0..1..2..5..solved at 13
      #|0..0..1..3..solved at 7
      #|0..0..solved at 2
      #|0..0..1..5..12..35..80..solved at 87
      #|0..0..solved at 2
      #|0..0..1..4..11..29..74..solved at 81
      #|0..0..0..4..11..24..51..94..153..solved at 162
      #|0..0..1..5..17..solved at 22
      #|0..0..2..7..solved at 11
      #|0..0..0..solved at 3
      #|0..0..0..3..11..23..47..solved at 91
      #|0..0..0..3..11..solved at 26
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..0..0..0..1..2..3..4..5..6..7..8..9..solved at 24
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..0..0..0..1..2..3..4..5..6..7..8..9..solved at 24
      #|Warning: inventing type variables
      #|0..0..0..0..0..0..2..5..8..11..14..17..20..23..26..30..34..38..44..50..56..67..78..91..111..131..154..177..200..227..254..281..308..348..388..428..468..508..556..611..666..721..786..851..919..987..1055..1127..1208..1289..1370..solved at 1460
      #|0..0..0..0..0..0..2..6..10..14..18..22..30..38..49..63..77..93..109..125..141..157..173..189..solved at 218
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..0..0..3..8..13..18..23..28..37..46..55..89..123..157..198..239..280..335..390..445..519..593..667..755..843..931..1040..1149..1258..solved at 1285
      #|0..0..1..2..6..10..14..28..44..solved at 57
      #|0..0..0..0..1..3..5..9..13..17..30..43..64..95..126..164..solved at 192
      #|0..0..0..0..0..0..2..5..8..11..14..17..28..39..57..85..124..173..224..293..364..435..516..606..744..887..1068..1258..1503..1758..2220..2787..3401..4084..4794..5869..solved at 6563
      #|0..0..0..0..1..3..5..9..13..17..25..33..41..54..67..80..98..116..134..156..178..200..266..332..398..480..562..644..solved at 730
      #|0..0..0..0..1..4..7..14..21..28..44..60..solved at 77
      #|0..0..solved at 2
      #|0..0..0..0..0..0..3..6..9..15..21..27..33..39..45..56..67..78..113..148..183..245..307..375..457..539..solved at 568
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..0..0..2..7..12..20..28..36..52..68..86..118..150..183..222..261..313..384..455..539..solved at 635
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..0..0..2..7..12..20..28..36..52..68..86..118..150..183..222..261..313..384..455..539..solved at 635
      #|0..0..0..0..0..0..2..5..8..11..14..17..28..39..57..81..113..155..197..254..317..382..453..530..solved at 639
      #|0..0..1..2..4..solved at 11
      #|0..0..1..2..5..solved at 13
      #|0..0..2..solved at 7
      #|0..0..1..solved at 4
      #|0..0..1..5..15..32..66..solved at 79
      #|0..0..1..solved at 4
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..2..5..solved at 10
      #|0..0..1..2..5..solved at 10
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..0..0..1..3..5..7..9..11..16..21..solved at 31
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..2..4..7..11..15..19..23..27..34..41..solved at 53
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..1..5..13..27..49..78..solved at 95
      #|0..0..0..1..2..3..solved at 8
      #|0..0..1..solved at 4
      #|0..0..1..5..13..27..49..78..solved at 95
      #|0..0..1..2..5..18..36..68..112..164..231..313..403..545..741..980..solved at 1188
      #|0..0..1..2..5..18..36..68..112..164..231..313..403..545..741..980..solved at 1188
      #|0..0..1..2..3..7..14..25..51..84..131..198..274..369..510..667..883..1184..1534..1969..2572..solved at 2804
      #|0..0..1..2..3..7..14..25..51..84..131..198..274..369..510..667..883..1184..1534..1969..2572..solved at 2804
      #|0..0..solved at 2
      #|0..0..2..4..solved at 8
      #|0..0..2..4..solved at 8
      #|0..0..solved at 2
      #|0..0..4..8..solved at 12
      #|0..0..4..8..solved at 13
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..5..12..28..50..82..121..167..222..285..370..477..614..807..1027..1307..1642..2014..2434..2909..3434..4013..4670..5412..6214..7139..8132..9185..10334..11626..solved at 12973
      #|0..0..1..2..5..12..28..50..82..121..167..222..285..370..477..614..807..1027..1307..1642..2014..2434..2909..3434..4013..4670..5412..6214..7139..8132..9185..10334..11626..solved at 13044
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..1..2..3..solved at 8
      #|0..0..1..2..solved at 6
      #|0..0..1..2..5..solved at 13
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..2..6..11..25..55..105..192..330..531..solved at 636
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..2..6..11..25..55..105..192..330..531..solved at 574
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..1..2..3..7..16..33..70..122..211..solved at 284
      #|0..0..1..solved at 7
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..1..2..3..7..16..33..70..122..211..solved at 260
      #|0..0..1..solved at 5
      #|0..0..1..2..5..12..28..50..82..121..167..222..285..370..478..616..811..1032..1313..1648..2020..2440..2915..3440..4019..4676..5419..6222..7149..8144..9199..10354..11656..solved at 12962
      #|0..0..1..2..5..9..42..76..137..216..299..400..529..662..819..1034..1343..1706..2259..2814..3465..4154..4915..5712..6650..7642..8703..9983..11271..12724..14299..15946..17707..19864..22161..24776..solved at 27367
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..8..solved at 13
      #|0..0..2..4..8..solved at 13
      #|0..0..1..2..5..9..15..22..solved at 36
      #|0..0..1..2..5..9..15..22..solved at 36
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..solved at 13
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..solved at 13
      #|0..0..2..7..16..38..93..176..364..928..solved at 964
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..3..6..solved at 10
      #|0..0..3..6..solved at 10
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..6..solved at 10
      #|0..0..solved at 5
      #|0..0..solved at 3
      #|0..0..6..solved at 11
      #|0..0..7..solved at 11
      #|0..0..7..solved at 11
      #|0..0..0..1..2..3..solved at 8
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 8
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..0..2..solved at 6
      #|0..0..1..solved at 5
      #|0..0..0..2..solved at 6
      #|0..0..0..solved at 3
      #|0..0..1..solved at 5
      #|0..0..0..0..3..solved at 8
      #|0..0..0..2..solved at 6
      #|0..0..1..solved at 5
      #|0..0..0..2..solved at 6
      #|0..0..0..solved at 3
      #|0..0..1..solved at 5
      #|0..0..0..0..3..solved at 8
      #|0..0..0..solved at 3
      #|0..0..1..solved at 5
      #|0..0..0..solved at 3
      #|0..0..0..0..2..solved at 7
      #|0..0..1..2..5..11..21..38..62..solved at 80
      #|0..0..1..2..5..11..21..36..58..87..126..192..271..solved at 326
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..5..solved at 8
      #|0..0..4..solved at 11
      #|0..0..solved at 5
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..5..solved at 10
      #|0..0..solved at 5
      #|0..0..4..solved at 9
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..5..solved at 8
      #|0..0..4..solved at 11
      #|0..0..solved at 5
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..5..solved at 10
      #|0..0..solved at 5
      #|0..0..4..solved at 9
      #|0..0..solved at 4
      #|0..0..3..6..solved at 11
      #|0..0..3..6..solved at 11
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
      #|0..0..0..2..5..solved at 10
      #|0..0..2..4..solved at 8
      #|0..0..2..4..solved at 8
      #|0..0..4..8..solved at 17
      #|0..0..4..8..solved at 14
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..1..2..3..7..14..22..solved at 30
      #|0..0..2..4..solved at 8
      #|0..0..1..2..3..7..13..21..36..solved at 58
      #|0..0..1..solved at 5
      #|0..0..1..6..solved at 11
      #|0..0..1..5..12..28..50..86..145..221..330..solved at 485
      #|0..0..2..4..8..24..45..78..124..183..solved at 211
      #|0..0..2..4..8..23..42..70..111..158..240..447..714..1130..1813..2763..4161..6610..solved at 6818
      #|0..0..1..2..3..solved at 16
      #|Warning: inventing type variables
      #|0..0..0..1..solved at 5
      #|0..0..1..solved at 5
      #|0..0..3..solved at 6
      #|0..0..2..solved at 6
      #|0..0..3..solved at 8
      #|0..0..2..solved at 5
      #|0..0..1..solved at 5
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..2..6..12..solved at 19
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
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
      #|0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..2..6..13..24..46..84..142..229..348..494..671..888..1133..1482..1898..2389..solved at 2906
      #|0..0..2..6..13..24..46..84..142..229..348..494..671..888..1133..1486..1906..2403..solved at 2932
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..2..5..solved at 10
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..1..solved at 5
      #|0..0..0..0..0..0..1..2..3..5..7..9..11..13..15..solved at 26
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..solved at 5
      #|0..0..0..1..solved at 5
      #|0..0..2..4..6..15..solved at 27
      #|0..0..1..2..5..9..15..solved at 24
      #|0..0..1..solved at 4
      #|0..0..0..solved at 4
      #|0..0..1..solved at 4
      #|0..0..0..6..solved at 10
      #|0..0..1..5..solved at 9
      #|0..0..0..4..11..18..solved at 23
      #|0..0..1..4..12..solved at 17
      #|0..0..0..2..6..11..18..solved at 34
      #|0..0..0..4..solved at 8
      #|0..0..1..5..solved at 9
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..solved at 6
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..3..solved at 6
      #|0..0..2..4..9..20..solved at 27
      #|0..0..3..solved at 6
      #|0..0..2..4..solved at 11
      #|0..0..2..4..solved at 13
      #|0..0..1..solved at 4
      #|0..0..2..4..solved at 11
      #|0..0..2..4..solved at 13
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..0..0..solved at 4
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..5..solved at 10
      #|0..0..1..2..5..solved at 10
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..1..3..8..18..solved at 39
      #|0..0..solved at 2
      #|0..0..0..1..3..8..solved at 21
      #|0..0..1..solved at 5
      #|0..0..0..1..3..8..16..29..43..64..solved at 88
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..0..2..4..solved at 9
      #|0..0..0..2..4..solved at 9
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..1..3..5..10..18..30..51..80..111..156..207..269..385..519..667..887..1137..1409..1807..2510..3317..4378..6015..7927..10261..13103..16514..21024..solved at 24463
      #|0..0..1..2..5..8..solved at 17
      #|0..0..1..2..solved at 7
      #|0..0..solved at 2
      #|0..0..2..4..solved at 8
      #|0..0..2..6..solved at 10
      #|0..0..2..6..10..22..44..79..solved at 87
      #|0..0..1..solved at 5
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..solved at 6
      #|0..0..3..10..17..solved at 22
      #|0..0..1..solved at 8
      #|0..0..1..solved at 5
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..1..2..5..solved at 11
      #|0..0..1..2..5..solved at 11
      #|0..0..1..2..solved at 6
      #|0..0..0..solved at 3
      #|0..0..0..0..2..solved at 7
      #|0..0..0..solved at 3
      #|0..0..0..2..solved at 6
      #|0..0..1..2..3..7..13..21..35..54..81..115..162..227..solved at 284
      #|0..0..1..2..5..8..11..15..19..23..56..108..161..240..396..590..855..1249..1739..2385..solved at 2912
      #|0..0..1..2..solved at 6
      #|0..0..0..1..2..3..11..solved at 19
      #|0..0..0..0..0..2..5..8..11..14..17..24..31..38..47..56..65..74..83..92..101..110..119..solved at 139
      #|0..0..1..2..4..solved at 11
      #|0..0..solved at 2
      #|0..0..1..3..solved at 7
      #|0..0..1..2..4..solved at 11
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..2..4..solved at 9
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..0..1..3..5..7..9..11..13..15..17..solved at 26
      #|0..0..solved at 2
      #|0..0..1..3..solved at 7
      #|0..0..1..3..6..solved at 11
      #|0..0..solved at 2
      #|0..0..1..3..solved at 7
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..solved at 10
      #|0..0..0..0..0..0..solved at 8
      #|0..0..1..3..solved at 7
      #|0..0..1..3..solved at 7
      #|0..0..0..2..5..solved at 10
      #|0..0..1..3..6..solved at 11
      #|0..0..1..3..6..solved at 11
      #|0..0..1..3..6..solved at 11
      #|0..0..0..2..4..7..13..solved at 20
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 7
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..4..6..8..10..12..14..solved at 22
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 8
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..3..6..solved at 11
      #|0..0..solved at 2
      #|0..0..1..3..solved at 7
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..4..solved at 17
      #|0..0..0..2..4..9..15..solved at 22
      #|0..0..1..2..3..solved at 8
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..1..2..3..4..5..6..7..8..9..19..29..39..solved at 58
      #|0..0..1..3..solved at 7
      #|Warning: inventing type variables
      #|0..0..1..solved at 5
      #|0..0..1..3..solved at 7
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..solved at 8
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..1..4..solved at 10
      #|0..0..0..1..2..3..8..solved at 16
      #|0..0..0..1..2..3..8..solved at 16
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..3..solved at 8
      #|0..0..1..3..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..11..21..36..56..84..117..solved at 139
      #|0..0..1..2..5..11..21..36..56..84..117..solved at 139
      #|0..0..1..2..3..7..13..22..33..47..62..89..116..158..236..331..451..597..773..992..solved at 1031
      #|0..0..1..2..3..7..13..22..33..47..62..89..116..158..236..331..451..597..773..992..solved at 1031
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..3..solved at 8
      #|0..0..1..2..3..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..3..solved at 8
      #|0..0..1..2..3..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..3..solved at 8
      #|0..0..1..3..solved at 8
      #|0..0..1..2..3..solved at 8
      #|0..0..1..2..3..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..3..8..17..31..52..78..106..148..190..252..solved at 323
      #|0..0..1..2..3..8..17..31..52..78..106..148..190..252..solved at 323
      #|0..0..1..2..solved at 6
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..0..1..2..3..5..7..9..23..41..62..88..132..solved at 148
      #|0..0..1..3..7..solved at 13
      #|0..0..1..2..4..solved at 11
      #|0..0..1..2..solved at 6
      #|0..0..1..2..4..solved at 10
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..4..8..12..22..32..42..70..102..148..215..306..431..solved at 443
      #|0..0..0..0..1..3..5..7..9..11..22..33..solved at 45
      #|0..0..1..5..13..24..solved at 30
      #|0..0..0..1..solved at 5
      #|0..0..3..solved at 6
      #|0..0..2..6..13..solved at 27
      #|0..0..3..solved at 6
      #|0..0..2..6..13..solved at 27
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..2..3..7..13..solved at 22
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..2..4..6..9..12..15..solved at 27
      #|0..0..0..2..5..solved at 10
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..1..2..3..8..15..23..solved at 32
      #|0..0..0..1..2..3..solved at 8
      #|Warning: inventing type variables
      #|0..0..0..2..5..10..solved at 16
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..solved at 4
      #|0..0..0..0..0..0..0..0..0..16..40..64..125..186..247..solved at 281
      #|0..0..0..0..0..0..0..0..0..16..40..64..125..186..247..solved at 281
      #|0..0..0..0..4..12..30..53..solved at 64
      #|0..0..2..4..14..32..59..91..solved at 104
      #|0..0..1..2..5..14..26..solved at 39
      #|0..0..1..7..15..37..84..181..504..1147..2213..4717..solved at 7124
      #|0..0..1..10..19..42..90..177..559..1975..solved at 3655
      #|0..0..1..8..20..41..82..159..310..526..816..1216..1731..2344..solved at 2471
      #|0..0..1..5..22..52..115..192..316..solved at 348
      #|0..0..0..1..2..7..31..61..solved at 76
      #|0..0..0..2..7..17..60..129..231..459..801..1253..1978..2844..solved at 2979
      #|0..0..0..1..2..6..26..51..solved at 59
      #|0..0..1..7..17..45..151..367..977..3699..14783..solved at 67897
      #|0..0..solved at 2
      #|0..0..0..0..0..3..8..17..33..49..65..96..127..162..224..286..350..solved at 407
      #|Warning: inventing type variables
      #|0..0..1..3..8..solved at 13
      #|Warning: inventing type variables
      #|0..0..1..3..8..solved at 13
      #|Warning: inventing type variables
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..2..5..solved at 10
      #|0..0..1..3..solved at 7
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..2..5..solved at 9
      #|0..0..1..3..solved at 7
      #|0..0..2..4..8..32..73..115..252..solved at 262
      #|0..0..2..4..8..32..73..115..252..solved at 262
      #|0..0..1..2..9..18..31..55..88..solved at 97
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..3..solved at 6
      #|0..0..3..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..0..0..3..7..11..solved at 18
      #|0..0..0..0..3..7..11..solved at 20
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..4..8..solved at 16
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..0..solved at 3
      #|0..0..0..0..10..24..50..78..110..152..218..288..solved at 298
      #|0..0..0..0..14..34..72..113..160..222..320..424..solved at 466
      #|Warning: inventing type variables
      #|0..0..0..2..solved at 6
      #|0..0..0..2..4..8..solved at 15
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..2..6..12..27..solved at 44
      #|0..0..solved at 2
      #|0..0..1..3..solved at 7
      #|0..0..solved at 2
      #|0..0..0..0..3..7..14..22..32..43..60..77..solved at 87
      #|0..0..0..0..3..7..14..22..32..43..60..77..solved at 87
      #|Warning: inventing type variables
      #|0..0..1..2..6..12..27..solved at 44
      #|0..0..0..0..0..0..2..4..6..12..18..24..30..37..44..56..74..92..110..128..146..164..182..200..221..250..279..308..337..366..395..424..453..490..539..588..637..solved at 667
      #|0..0..0..0..0..2..4..6..8..10..12..19..26..33..43..53..63..77..91..105..119..133..147..solved at 166
      #|0..0..1..2..solved at 6
      #|0..0..0..4..8..18..29..42..70..106..148..solved at 161
      #|0..0..2..4..10..22..38..55..79..109..solved at 131
      #|0..0..solved at 2
      #|0..0..1..3..5..solved at 10
      #|0..0..solved at 2
      #|0..0..1..2..4..7..solved at 13
      #|Warning: inventing type variables
      #|0..0..1..2..5..solved at 10
      #|0..0..1..2..5..solved at 10
      #|0..0..0..2..solved at 6
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..6..14..25..40..59..81..112..145..195..268..350..453..586..solved at 613
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..6..14..24..42..65..91..124..159..202..solved at 226
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..1..3..5..7..9..11..16..21..34..61..92..133..180..236..296..377..471..582..716..876..1050..1257..1493..1755..2044..2368..2712..3171..3659..4199..4779..5428..6101..6976..7918..8946..10070..solved at 10417
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..2..6..10..14..18..22..34..46..79..131..187..261..352..452..582..738..907..1105..1364..1656..1992..2379..2789..3250..3785..4357..5009..5832..6692..7654..8748..9908..solved at 10770
      #|Warning: inventing type variables
      #|0..0..1..3..solved at 7
      #|0..0..0..solved at 3
      #|0..0..1..2..3..solved at 8
      #|0..0..solved at 2
      #|0..0..1..4..10..solved at 19
      #|0..0..solved at 2
      #|0..0..1..4..10..solved at 19
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..2..4..solved at 9
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..0..0..1..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..2..5..8..21..solved at 42
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..2..solved at 7
      #|Warning: inventing type variables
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
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..1..2..3..8..solved at 14
      #|0..0..2..4..10..17..solved at 28
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..1..2..3..7..13..solved at 22
      #|0..0..solved at 2
      #|0..0..0..1..2..3..5..7..9..12..15..18..30..42..54..88..128..168..230..293..357..456..559..667..812..962..1112..1299..solved at 1472
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..1..2..3..5..7..9..15..24..33..52..74..99..137..175..214..270..335..402..486..solved at 568
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..10..solved at 17
      #|0..0..0..4..8..14..24..39..55..74..93..119..162..212..268..352..solved at 388
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..6..16..solved at 24
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..6..16..solved at 27
      #|0..0..solved at 2
      #|0..0..4..11..26..46..82..141..242..398..solved at 573
      #|0..0..solved at 2
      #|0..0..1..2..4..solved at 9
      #|0..0..solved at 2
      #|0..0..0..0..3..7..12..18..24..30..38..46..solved at 56
      #|0..0..0..0..3..7..12..18..24..30..38..46..solved at 56
      #|0..0..1..2..solved at 6
      #|0..0..1..2..5..9..19..32..45..66..94..122..178..247..316..429..569..709..938..1264..1603..solved at 2003
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 9
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..4..13..27..56..solved at 79
      #|0..0..1..2..4..13..25..48..solved at 71
      #|0..0..3..6..13..34..64..124..solved at 147
      #|0..0..1..2..4..13..25..48..solved at 71
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|0..0..1..2..4..13..27..56..solved at 79
      #|0..0..1..5..solved at 10
      #|0..0..1..2..3..6..9..12..solved at 19
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..3..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..3..solved at 8
      #|0..0..solved at 2
      #|0..0..1..2..solved at 14
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..4..11..solved at 16
      #|0..0..1..2..6..12..22..solved at 31
      #|0..0..1..2..6..12..22..solved at 29
      #|0..0..1..3..6..15..46..134..391..1473..solved at 2781
      #|0..0..solved at 2
      #|0..0..1..2..6..13..24..solved at 32
      #|0..0..1..3..5..8..15..26..solved at 38
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..1..3..solved at 7
      #|0..0..1..2..5..9..15..solved at 24
      #|0..0..1..3..9..19..solved at 25
      #|0..0..1..2..5..9..16..24..36..solved at 47
      #|0..0..1..3..8..16..24..38..58..78..98..118..138..176..232..288..368..494..620..746..872..998..1226..1582..1938..solved at 2237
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
      #|0..0..1..2..3..7..14..solved at 23
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..8..16..29..solved at 38
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..8..16..29..solved at 38
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..6..13..23..36..solved at 45
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..2..4..9..22..40..72..solved at 95
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 7
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..3..8..18..39..73..117..178..259..solved at 304
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..3..solved at 8
      #|Warning: inventing type variables
      #|0..0..solved at 3
      #|0..0..2..solved at 5
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..2..5..solved at 11
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..solved at 11
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..2..5..9..solved at 15
      #|0..0..1..2..5..9..solved at 15
      #|0..0..1..3..6..solved at 11
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..5..solved at 10
      #|0..0..1..5..solved at 12
      #|0..0..1..3..7..solved at 13
      #|0..0..3..8..19..41..76..121..185..277..solved at 326
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..0..1..4..solved at 9
      #|0..0..solved at 2
      #|0..0..0..1..4..solved at 9
      #|Warning: inventing type variables
      #|0..0..3..solved at 6
      #|0..0..2..6..13..solved at 27
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..2..4..6..21..46..124..226..413..solved at 435
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..0..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..0..0..solved at 4
      #|0..0..0..0..solved at 4
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..0..0..0..1..2..3..4..5..6..7..8..9..solved at 25
      #|0..0..1..4..11..solved at 16
      #|0..0..1..4..10..solved at 15
      #|0..0..1..solved at 4
      #|0..0..1..2..4..7..solved at 13
      #|0..0..0..1..2..3..solved at 8
      #|0..0..1..3..solved at 7
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..3..solved at 7
      #|0..0..0..1..2..3..5..7..9..15..26..solved at 38
      #|0..0..2..solved at 7
      #|0..0..2..solved at 5
      #|0..0..0..2..4..6..solved at 16
      #|0..0..0..2..4..6..solved at 11
      #|0..0..3..solved at 6
      #|0..0..2..6..11..solved at 25
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..0..1..2..3..6..solved at 13
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..1..2..3..solved at 8
      #|0..0..0..0..1..2..3..solved at 9
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..2..5..12..24..46..82..140..solved at 168
      #|0..0..2..4..8..19..34..53..76..100..131..181..235..308..solved at 346
      #|0..0..0..1..2..3..6..9..12..solved at 21
      #|0..0..0..0..1..2..3..solved at 9
      #|0..0..solved at 2
      #|0..0..1..3..solved at 7
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..2..5..9..15..22..29..36..47..58..73..solved at 87
      #|0..0..1..solved at 4
      #|0..0..1..2..3..7..15..solved at 24
      #|0..0..1..2..3..7..15..solved at 29
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..2..solved at 5
      #|0..0..4..9..18..39..68..solved at 77
      #|0..0..4..9..18..35..59..solved at 68
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..2..4..6..18..solved at 24
      #|0..0..1..2..3..9..solved at 15
      #|0..0..solved at 3
      #|0..0..2..4..6..18..solved at 24
      #|0..0..1..2..5..13..solved at 19
      #|0..0..solved at 3
      #|0..0..1..2..4..11..solved at 17
      #|0..0..1..2..4..11..solved at 17
      #|0..0..0..0..0..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..0..3..6..10..21..32..46..77..117..168..solved at 193
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..4..8..12..24..39..56..89..128..174..260..358..solved at 380
      #|0..0..1..4..9..solved at 14
      #|0..0..1..3..solved at 7
      #|0..0..0..1..2..3..7..11..15..solved at 25
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..0..0..2..4..6..11..20..32..48..68..88..121..168..217..287..369..457..565..693..823..998..1199..solved at 1326
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..0..0..2..4..6..9..12..15..23..31..52..83..115..155..216..277..353..443..533..636..782..930..1100..1294..1488..1694..1941..2188..2471..2850..3229..3644..4143..4642..solved at 5005
      #|Warning: inventing type variables
      #|0..0..0..0..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..1..2..4..10..19..35..59..solved at 77
      #|0..0..0..0..1..2..3..4..5..6..10..14..solved at 24
      #|0..0..1..3..7..solved at 16
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..1..2..3..8..solved at 14
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..0..0..3..7..12..18..24..30..38..46..solved at 56
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..2..4..9..solved at 16
      #|0..0..0..solved at 3
      #|0..0..1..3..8..18..solved at 24
      #|0..0..1..2..6..17..32..solved at 55
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..5..13..22..39..73..solved at 87
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..6..14..24..38..56..77..107..139..179..240..308..392..solved at 491
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..3..7..11..20..32..47..66..90..117..206..307..434..solved at 460
      #|0..0..1..2..solved at 6
      #|0..0..1..2..4..solved at 11
      #|0..0..1..solved at 4
      #|0..0..1..2..3..solved at 8
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..3..solved at 8
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..1..3..solved at 7
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..3..solved at 7
      #|0..0..solved at 2
      #|0..0..1..3..solved at 7
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..1..2..3..6..9..14..20..26..36..52..72..93..118..143..175..236..308..381..469..557..649..802..963..1135..1347..1562..1782..2166..2551..2953..solved at 3026
      #|0..0..1..4..7..10..21..34..solved at 42
      #|0..0..0..0..1..3..5..7..9..11..16..21..26..31..36..41..54..70..86..109..149..191..241..314..393..489..591..701..855..1039..1223..1463..1771..2089..2433..solved at 2550
      #|0..0..0..2..4..7..10..13..solved at 20
      #|0..0..0..0..2..4..6..11..16..21..solved at 30
      #|0..0..2..4..7..solved at 14
      #|0..0..2..4..6..8..solved at 14
      #|Warning: inventing type variables
      #|0..0..1..2..9..17..solved at 23
      #|Warning: inventing type variables
      #|0..0..1..2..9..17..solved at 23
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..2..3..7..13..23..36..59..84..134..198..370..580..955..1393..2226..3196..5274..7720..12440..17951..28461..solved at 38219
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..3..10..22..34..61..106..155..236..solved at 250
      #|0..0..1..3..solved at 7
      #|0..0..1..2..3..7..12..17..solved at 30
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..solved at 10
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..0..1..2..3..8..solved at 16
      #|0..0..1..solved at 4
      #|0..0..0..1..2..3..8..solved at 16
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..5..solved at 10
      #|0..0..1..2..solved at 6
      #|0..0..0..solved at 3
      #|0..0..0..0..2..solved at 7
      #|0..0..1..solved at 4
      #|0..0..1..2..3..7..solved at 13
      #|0..0..1..2..3..solved at 9
      #|0..0..0..1..solved at 5
      #|0..0..1..2..5..solved at 11
      #|0..0..2..6..19..50..122..297..solved at 445
      #|0..0..2..6..19..50..122..297..solved at 445
      #|0..0..2..6..19..50..122..297..solved at 445
      #|0..0..2..6..19..50..122..297..solved at 445
      #|0..0..0..0..1..2..3..4..5..6..14..22..solved at 51
      #|0..0..1..3..solved at 7
      #|Warning: inventing type variables
      #|0..0..0..0..1..2..3..6..9..12..17..28..39..55..73..91..120..158..196..251..338..425..538..698..858..1034..solved at 1896
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..1..2..5..9..15..solved at 24
      #|0..0..1..solved at 4
      #|0..0..1..3..solved at 7
      #|0..0..1..4..solved at 8
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..3..7..15..solved at 21
      #|0..0..2..solved at 5
      #|0..0..3..7..15..solved at 21
      #|0..0..2..solved at 6
      #|0..0..2..solved at 6
      #|0..0..1..3..solved at 7
      #|0..0..1..3..5..7..13..solved at 21
      #|0..0..2..solved at 6
      #|0..0..2..solved at 5
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..2..solved at 6
      #|0..0..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..0..0..solved at 4
      #|0..0..0..0..0..2..7..14..27..43..68..solved at 83
      #|0..0..0..0..1..2..3..4..5..6..7..8..9..37..65..93..solved at 140
      #|0..0..1..2..3..4..6..13..20..solved at 30
      #|0..0..0..0..0..2..8..14..27..solved at 38
      #|0..0..0..0..0..2..7..12..22..33..44..solved at 56
      #|0..0..0..0..solved at 4
      #|0..0..0..0..solved at 4
      #|0..0..1..3..solved at 7
      #|0..0..1..2..7..solved at 13
      #|Warning: inventing type variables
      #|0..0..1..3..solved at 7
      #|Warning: inventing type variables
      #|0..0..1..3..solved at 7
      #|0..0..1..6..solved at 12
      #|0..0..1..2..3..solved at 8
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..0..0..1..2..3..4..5..6..14..22..solved at 51
      #|0..0..1..3..5..9..solved at 15
      #|0..0..1..3..5..8..solved at 14
      #|0..0..solved at 2
      #|0..0..1..4..solved at 10
      #|0..0..1..4..8..solved at 17
      #|0..0..solved at 2
      #|0..0..1..5..solved at 9
      #|0..0..0..2..4..7..solved at 13
      #|0..0..1..4..9..solved at 20
      #|0..0..solved at 2
      #|0..0..1..7..15..36..solved at 51
      #|0..0..1..7..15..33..81..solved at 95
      #|0..0..solved at 2
      #|0..0..1..3..7..19..44..77..157..272..solved at 293
      #|0..0..1..3..7..19..46..84..solved at 117
      #|0..0..3..16..32..65..149..267..480..753..solved at 794
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..4..8..14..20..solved at 35
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..1..4..8..14..20..solved at 35
      #|0..0..1..4..solved at 8
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..0..0..3..9..15..33..solved at 44
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..4..9..solved at 14
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..2..5..solved at 11
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..0..1..2..3..7..11..15..27..39..51..solved at 139
      #|0..0..solved at 2
      #|0..0..1..2..5..9..15..22..29..36..47..58..73..solved at 87
      #|0..0..solved at 2
      #|0..0..1..2..7..14..33..solved at 59
      #|0..0..1..2..6..12..27..52..101..191..464..953..2063..solved at 2749
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..5..solved at 11
      #|0..0..1..solved at 4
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
      #|0..0..1..solved at 4
      #|0..0..2..7..16..solved at 24
      #|0..0..2..6..10..24..51..92..solved at 103
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..0..1..solved at 5
      #|0..0..1..2..5..9..solved at 20
      #|Warning: inventing type variables
      #|0..0..1..2..3..solved at 8
      #|0..0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..5..9..15..22..29..36..47..58..73..solved at 87
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..1..2..solved at 6
      #|0..0..0..1..2..3..4..5..6..9..12..15..20..25..30..solved at 51
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..0..0..0..0..solved at 6
      #|0..0..0..0..solved at 4
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..3..6..solved at 12
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..1..solved at 5
      #|Warning: inventing type variables
      #|0..0..0..1..solved at 5
      #|Warning: inventing type variables
      #|0..0..1..2..5..solved at 12
      #|0..0..2..solved at 5
      #|0..0..0..0..1..2..3..5..7..9..21..35..54..79..104..137..173..216..solved at 246
      #|0..0..1..solved at 4
      #|0..0..2..solved at 6
      #|0..0..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..solved at 13
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..0..0..solved at 4
      #|Warning: inventing type variables
      #|0..0..0..0..0..0..7..23..solved at 46
      #|0..0..0..0..0..4..12..solved at 19
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..0..0..0..0..0..0..0..solved at 15
      #|0..0..0..0..solved at 4
      #|0..0..0..0..solved at 4
      #|Warning: inventing type variables
      #|0..0..0..solved at 4
      #|0..0..0..3..7..16..solved at 29
      #|0..0..0..3..7..16..solved at 29
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..4..8..16..28..44..solved at 51
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..6..18..32..55..104..155..solved at 186
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..6..18..32..55..104..155..solved at 186
      #|0..0..2..4..6..21..53..97..198..337..solved at 348
      #|0..0..0..0..0..6..19..32..73..138..solved at 149
      #|0..0..0..0..4..solved at 12
      #|0..0..0..0..4..solved at 11
      #|0..0..0..0..0..2..solved at 17
      #|0..0..3..6..9..12..solved at 21
      #|0..0..0..0..0..5..solved at 11
      #|0..0..2..4..6..20..solved at 26
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..0..3..24..56..solved at 101
      #|0..0..0..0..0..2..18..48..solved at 96
      #|0..0..1..2..3..4..solved at 12
      #|0..0..1..2..3..4..12..20..28..42..56..70..84..98..112..138..164..190..252..314..376..450..524..598..678..758..838..solved at 881
      #|0..0..1..2..3..4..solved at 12
      #|0..0..1..2..3..4..12..20..28..42..56..70..84..98..112..138..164..190..252..314..376..450..524..598..678..758..838..solved at 906
      #|0..0..1..2..5..solved at 13
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..0..3..6..11..solved at 20
      #|Warning: inventing type variables
      #|0..0..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..1..3..7..15..26..46..68..96..131..170..215..282..353..442..551..664..793..960..1141..1356..1635..1922..2251..2650..3069..3550..4173..4844..5633..6658..7711..8946..10399..11928..13639..solved at 14255
      #|Warning: inventing type variables
      #|0..0..2..4..10..30..58..solved at 77
      #|0..0..1..3..solved at 7
      #|0..0..1..3..solved at 7
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..5..solved at 10
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..5..solved at 10
      #|0..0..solved at 2
      #|0..0..1..7..26..64..solved at 160
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..1..solved at 5
      #|0..0..1..5..10..18..30..46..67..98..140..205..309..solved at 331
      #|0..0..1..solved at 4
      #|0..0..1..4..9..17..29..45..66..97..139..204..308..solved at 328
      #|0..0..0..solved at 3
      #|0..0..1..2..7..solved at 13
      #|0..0..1..2..7..solved at 12
      #|Warning: inventing type variables
      #|0..0..0..1..solved at 5
      #|0..0..0..solved at 3
      #|0..0..2..solved at 5
      #|0..0..1..solved at 6
      #|0..0..2..solved at 8
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..0..1..3..5..9..13..17..21..25..29..47..65..83..113..149..185..221..solved at 247
      #|0..0..0..0..1..2..3..4..5..6..7..8..9..16..23..30..44..58..72..91..110..129..148..167..186..245..304..363..422..481..540..solved at 577
      #|0..0..0..0..0..0..7..16..25..42..59..76..103..130..157..solved at 185
      #|Warning: inventing type variables
      #|0..0..0..1..solved at 5
      #|Warning: inventing type variables
      #|0..0..0..1..2..3..solved at 8
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..solved at 6
      #|0..0..0..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..2..5..solved at 10
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..0..0..3..solved at 8
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..0..0..0..1..2..3..4..5..6..7..8..9..11..13..15..17..19..21..23..25..27..29..31..33..35..37..39..41..43..45..solved at 112
      #|0..0..0..0..0..0..1..2..3..4..5..6..7..8..9..11..13..15..17..19..21..23..25..27..29..31..33..35..37..39..41..43..45..solved at 112
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..0..0..0..solved at 5
      #|0..0..0..0..0..solved at 5
      #|0..0..0..4..8..16..39..71..127..219..350..676..1200..solved at 1494
      #|0..0..0..3..7..15..38..70..126..218..349..675..1199..solved at 1491
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..0..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..2..solved at 6
      #|0..0..0..2..solved at 6
      #|0..0..0..2..solved at 7
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..0..7..16..solved at 22
      #|0..0..0..solved at 3
      #|0..0..0..7..16..solved at 22
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..2..5..solved at 10
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..1..solved at 5
      #|0..0..0..2..6..solved at 16
      #|0..0..1..solved at 4
      #|0..0..0..1..5..solved at 15
      #|0..0..0..3..8..13..26..49..72..111..160..solved at 175
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..0..0..0..1..2..3..4..5..6..7..8..9..solved at 21
      #|0..0..1..2..3..7..14..21..28..38..solved at 52
      #|0..0..1..2..3..7..14..21..28..38..solved at 51
      #|Warning: inventing type variables
      #|0..0..0..1..solved at 5
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..2..5..9..16..28..solved at 36
      #|0..0..0..2..4..11..22..33..56..79..102..125..152..179..213..252..291..363..435..507..solved at 568
      #|0..0..1..5..9..solved at 18
      #|0..0..1..5..9..solved at 22
      #|0..0..1..solved at 4
      #|0..0..1..2..5..solved at 13
      #|0..0..solved at 2
      #|0..0..2..9..solved at 13
      #|0..0..1..2..5..solved at 13
      #|0..0..solved at 2
      #|0..0..1..3..solved at 7
      #|0..0..1..6..solved at 10
      #|0..0..1..2..5..15..solved at 25
      #|0..0..2..6..12..solved at 19
      #|0..0..solved at 2
      #|0..0..2..7..16..29..solved at 45
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..3..solved at 6
      #|0..0..solved at 2
      #|0..0..3..8..17..solved at 24
      #|0..0..solved at 2
      #|0..0..3..9..21..38..solved at 54
      #|0..0..4..8..19..45..solved at 55
      #|0..0..3..solved at 6
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..0..0..2..4..6..10..14..18..26..34..42..65..88..111..153..195..237..294..351..408..solved at 424
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..0..0..2..4..6..10..14..18..26..34..42..65..88..111..153..195..237..294..351..408..solved at 424
      #|0..0..0..0..2..4..6..10..14..18..26..34..42..65..88..111..153..195..237..291..345..399..solved at 415
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..2..4..6..10..14..18..26..34..42..65..88..111..153..195..237..294..351..408..solved at 424
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..3..9..17..27..solved at 35
      #|0..0..1..2..3..9..17..27..solved at 35
      #|Warning: inventing type variables
      #|0..0..2..4..solved at 8
      #|Warning: inventing type variables
      #|0..0..1..2..5..8..11..20..30..42..66..90..119..solved at 147
      #|Warning: inventing type variables
      #|0..0..1..2..5..8..11..17..23..29..solved at 44
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..0..2..solved at 6
      #|0..0..2..4..9..23..41..75..146..245..solved at 339
      #|0..0..1..2..3..7..13..21..37..solved at 54
      #|0..0..1..2..3..7..14..solved at 34
      #|0..0..1..2..3..7..14..solved at 33
      #|Warning: inventing type variables
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..2..3..7..solved at 18
      #|0..0..1..2..6..11..18..25..solved at 36
      #|0..0..1..2..5..8..solved at 17
      #|0..0..1..2..6..10..14..18..22..26..39..52..65..84..103..122..solved at 145
      #|Warning: inventing type variables
      #|0..0..1..4..solved at 9
      #|Warning: inventing type variables
      #|0..0..0..0..0..solved at 5
      #|0..0..0..0..0..solved at 5
      #|0..0..3..6..14..solved at 21
      #|0..0..0..solved at 4
      #|0..0..1..solved at 4
      #|0..0..0..6..solved at 10
      #|0..0..1..4..11..22..42..74..124..204..310..solved at 339
      #|0..0..0..2..10..20..41..79..142..258..solved at 407
      #|0..0..1..solved at 4
      #|0..0..3..6..14..solved at 21
      #|0..0..0..solved at 7
      #|0..0..1..solved at 4
      #|0..0..0..8..solved at 12
      #|0..0..1..6..15..28..53..96..165..271..411..solved at 449
      #|0..0..0..5..15..27..52..98..175..315..solved at 496
      #|0..0..1..solved at 4
      #|0..0..0..8..18..solved at 23
      #|0..0..0..7..17..solved at 24
      #|Warning: inventing type variables
      #|0..0..0..0..0..3..6..9..solved at 16
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..solved at 5
      #|0..0..1..solved at 5
      #|0..0..0..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..8..19..38..solved at 49
      #|0..0..1..2..9..21..43..87..185..solved at 195
      #|0..0..1..2..9..21..43..87..185..solved at 195
      #|0..0..2..solved at 6
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..3..6..13..22..40..62..84..110..144..178..230..290..350..solved at 361
      #|0..0..solved at 2
      #|0..0..1..2..5..9..solved at 23
      #|0..0..1..2..3..7..solved at 18
      #|0..0..1..2..5..solved at 10
      #|0..0..2..4..solved at 8
      #|0..0..2..4..solved at 8
      #|0..0..1..2..5..9..15..27..43..69..solved at 97
      #|0..0..2..4..solved at 8
      #|0..0..2..4..solved at 8
      #|0..0..1..2..5..9..15..27..43..69..solved at 97
      #|0..0..2..4..solved at 8
      #|0..0..2..4..solved at 8
      #|0..0..2..4..solved at 8
      #|0..0..2..4..solved at 8
      #|0..0..0..0..3..8..15..solved at 22
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 1 critical pairs
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|2 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|0..0..0..0..3..8..15..solved at 22
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..4..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..2..6..solved at 10
      #|0..0..2..solved at 5
      #|0..0..1..2..solved at 8
      #|0..0..1..2..solved at 6
      #|0..0..2..4..8..solved at 15
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..6..solved at 10
      #|0..0..3..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..2..7..solved at 11
      #|0..0..3..solved at 8
      #|0..0..2..solved at 7
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..9..18..36..78..144..265..solved at 276
      #|0..0..solved at 2
      #|0..0..3..solved at 6
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 2 critical pairs
      #|4 basis elements and 3 critical pairs
      #|4 basis elements and 2 critical pairs
      #|5 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|0..0..3..6..20..37..65..108..solved at 131
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..2..4..solved at 11
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..6..11..25..44..67..116..174..267..405..582..803..solved at 839
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..0..0..0..0..2..8..14..25..36..47..62..77..95..117..139..163..187..211..235..259..283..307..solved at 333
      #|0..0..1..solved at 4
      #|0..0..1..2..4..solved at 11
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..3..6..10..15..solved at 25
      #|0..0..2..6..10..24..49..87..solved at 98
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..4..7..14..21..32..solved at 40
      #|0..0..0..0..0..3..9..15..27..39..51..solved at 60
      #|0..0..1..solved at 4
      #|0..0..1..4..11..29..solved at 49
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 7
      #|0..0..1..2..solved at 6
      #|0..0..1..2..5..solved at 11
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..8..16..36..75..145..265..419..solved at 460
      #|Warning: inventing type variables
      #|0..0..0..2..solved at 6
      #|0..0..0..2..4..8..solved at 15
      #|Warning: inventing type variables
      #|0..0..1..3..6..solved at 15
      #|Warning: inventing type variables
      #|0..0..1..solved at 5
      #|0..0..1..3..solved at 7
      #|0..0..1..3..6..solved at 15
      #|0..0..solved at 2
      #|0..0..1..3..solved at 7
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..1..3..5..9..15..solved at 22
      #|0..0..1..2..3..4..7..14..21..30..49..68..91..116..141..173..229..285..343..433..523..622..780..938..1096..solved at 1191
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..0..0..0..0..2..8..14..25..36..47..62..77..95..117..139..163..187..211..235..259..283..307..solved at 333
      #|0..0..1..solved at 4
      #|0..0..1..2..4..solved at 11
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..3..6..10..15..solved at 25
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..4..7..14..21..32..solved at 40
      #|0..0..0..0..0..3..9..15..27..39..51..solved at 60
      #|0..0..1..solved at 4
      #|0..0..1..4..11..29..solved at 49
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..5..solved at 11
      #|0..0..1..2..solved at 7
      #|0..0..1..2..solved at 6
      #|0..0..1..3..solved at 7
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..2..4..solved at 8
      #|Warning: inventing type variables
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
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..3..6..solved at 15
      #|Warning: inventing type variables
      #|0..0..1..solved at 5
      #|0..0..1..3..solved at 7
      #|0..0..1..3..6..solved at 15
      #|0..0..solved at 2
      #|0..0..1..3..solved at 7
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..1..3..5..9..15..solved at 22
      #|0..0..1..2..3..4..7..14..21..30..49..68..91..116..141..173..229..285..343..433..523..622..780..938..1096..solved at 1191
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..3..solved at 8
      #|0..0..1..2..3..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..3..solved at 8
      #|0..0..1..2..3..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..3..7..12..17..solved at 25
      #|0..0..1..2..3..7..12..17..solved at 25
      #|Warning: inventing type variables
      #|0..0..1..3..solved at 7
      #|Warning: inventing type variables
      #|0..0..1..3..solved at 7
      #|0..0..1..6..solved at 12
      #|0..0..1..2..3..solved at 8
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|Warning: inventing type variables
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..2..6..solved at 10
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..3..7..solved at 11
      #|0..0..2..solved at 6
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..2..5..solved at 9
      #|0..0..1..2..3..4..9..22..35..56..77..solved at 90
      #|0..0..1..2..3..4..11..22..33..54..75..solved at 87
      #|0..0..1..2..3..solved at 8
      #|0..0..1..2..3..solved at 8
      #|0..0..1..2..3..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..0..0..0..1..2..3..10..17..24..38..52..solved at 66
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..0..1..9..17..solved at 26
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..3..5..9..solved at 15
      #|0..0..1..3..5..8..solved at 14
      #|0..0..solved at 2
      #|0..0..1..4..solved at 10
      #|0..0..1..4..8..solved at 17
      #|0..0..solved at 2
      #|0..0..1..5..solved at 9
      #|0..0..0..2..4..7..solved at 13
      #|0..0..1..4..9..solved at 20
      #|0..0..solved at 2
      #|0..0..1..7..15..36..solved at 51
      #|0..0..1..7..15..33..81..solved at 95
      #|0..0..solved at 2
      #|0..0..1..3..7..19..44..77..157..272..solved at 293
      #|0..0..1..3..7..19..46..84..solved at 117
      #|0..0..3..16..32..65..149..267..480..753..solved at 794
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..0..1..solved at 5
      #|0..0..1..2..5..9..solved at 20
      #|0..0..1..solved at 4
      #|0..0..1..solved at 6
      #|0..0..solved at 2
      #|0..0..1..3..solved at 7
      #|0..0..0..2..solved at 7
      #|0..0..1..3..solved at 7
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..3..4..5..10..25..40..69..98..139..solved at 155
      #|0..0..solved at 2
      #|0..0..1..2..3..4..5..6..13..20..27..54..91..128..173..232..315..solved at 335
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..3..solved at 8
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..2..5..solved at 11
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..0..1..2..3..7..11..15..27..39..51..solved at 139
      #|0..0..solved at 2
      #|0..0..1..2..5..9..15..22..29..36..47..58..73..solved at 87
      #|0..0..solved at 2
      #|0..0..1..2..7..14..33..solved at 59
      #|0..0..1..2..6..12..27..52..101..191..464..953..2063..solved at 2749
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..5..solved at 11
      #|0..0..1..solved at 4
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
      #|0..0..1..solved at 4
      #|0..0..2..7..16..solved at 24
      #|0..0..1..3..solved at 8
      #|0..0..2..6..solved at 10
      #|0..0..1..3..solved at 8
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..1..3..solved at 7
      #|0..0..1..3..solved at 7
      #|0..0..solved at 4
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..6..22..51..131..275..541..1134..solved at 2146
      #|0..0..1..2..3..7..12..17..solved at 25
      #|0..0..1..9..solved at 13
      #|0..0..0..4..solved at 9
      #|0..0..2..solved at 5
      #|0..0..1..solved at 5
      #|0..0..0..solved at 3
      #|0..0..1..4..solved at 8
      #|0..0..1..3..solved at 7
      #|0..0..2..8..14..36..81..170..solved at 181
      #|0..0..2..8..16..36..79..154..291..478..solved at 522
      #|0..0..1..2..3..7..13..solved at 22
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..2..3..4..5..10..19..28..42..56..70..84..98..112..129..146..163..183..203..223..265..307..349..429..509..589..683..777..871..1013..1155..1297..1455..1613..1771..1949..2127..2305..solved at 2433
      #|0..0..0..2..5..8..21..44..69..112..solved at 133
      #|Warning: inventing type variables
      #|0..0..2..solved at 7
      #|0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..4..solved at 10
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..1..2..3..4..5..6..9..12..15..20..25..30..solved at 51
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 6
      #|0..0..1..2..3..7..13..21..38..58..85..121..161..205..275..349..439..603..799..1070..1434..1923..2510..3232..4077..solved at 4478
      #|0..0..0..0..2..4..6..9..12..15..24..33..42..56..70..84..100..116..132..solved at 146
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 6
      #|0..0..1..2..3..7..13..27..50..76..113..159..209..273..363..457..597..761..949..1227..1643..2173..2817..3570..solved at 4352
      #|0..0..0..0..2..4..6..9..12..15..24..33..42..56..70..84..100..116..132..solved at 146
      #|0..0..0..0..2..4..6..9..12..15..24..33..42..56..70..84..100..116..132..solved at 146
      #|0..0..0..0..2..4..6..9..12..15..24..33..42..56..70..84..100..116..132..solved at 146
      #|0..0..2..9..20..43..96..186..334..599..solved at 727
      #|0..0..1..2..4..7..solved at 13
      #|0..0..1..2..4..7..solved at 13
      #|0..0..1..2..4..7..solved at 13
      #|0..0..1..2..4..7..solved at 13
      #|0..0..3..6..solved at 12
      #|0..0..3..6..solved at 10
      #|0..0..solved at 2
      #|0..0..2..9..17..29..solved at 36
      #|0..0..2..9..17..29..solved at 36
      #|0..0..2..9..17..29..solved at 36
      #|0..0..0..4..9..16..31..50..99..191..solved at 201
      #|0..0..0..4..9..16..31..50..99..191..solved at 201
      #|0..0..0..4..9..16..31..50..99..191..solved at 201
      #|0..0..0..6..13..22..solved at 30
      #|0..0..0..6..13..22..solved at 30
      #|0..0..0..6..13..22..solved at 30
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 9
      #|0..0..1..solved at 9
      #|0..0..1..solved at 9
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 5
      #|0..0..0..solved at 5
      #|0..0..0..solved at 5
      #|0..0..3..12..solved at 21
      #|0..0..3..12..solved at 21
      #|0..0..3..12..solved at 21
      #|0..0..3..12..23..solved at 30
      #|0..0..3..12..23..solved at 30
      #|0..0..3..12..23..solved at 30
      #|0..0..2..4..8..solved at 15
      #|0..0..2..4..8..solved at 15
      #|0..0..2..4..8..solved at 15
      #|0..0..2..4..7..solved at 15
      #|0..0..2..4..7..solved at 15
      #|0..0..2..4..7..solved at 15
      #|0..0..2..4..7..solved at 15
      #|0..0..2..4..7..solved at 15
      #|0..0..2..4..7..solved at 15
      #|0..0..0..solved at 4
      #|0..0..0..solved at 4
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..1..solved at 5
      #|0..0..1..solved at 5
      #|0..0..1..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..2..solved at 6
      #|0..0..solved at 3
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..3..solved at 7
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..1..6..solved at 10
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 6
      #|0..0..1..solved at 5
      #|0..0..2..8..solved at 12
      #|0..0..0..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..5..14..25..solved at 39
      #|0..0..1..6..solved at 10
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..2..6..solved at 10
      #|0..0..1..solved at 4
      #|0..0..1..5..10..17..solved at 27
      #|Warning: inventing type variables
      #|0..0..0..2..4..8..13..22..36..solved at 48
      #|0..0..0..2..4..solved at 9
      #|0..0..2..4..solved at 8
      #|0..0..2..solved at 5
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..5..solved at 10
      #|0..0..4..solved at 7
      #|0..0..5..13..solved at 17
      #|0..0..4..13..25..39..solved at 58
      #|0..0..5..solved at 8
      #|0..0..5..16..solved at 21
      #|0..0..5..solved at 8
      #|0..0..4..solved at 8
      #|0..0..5..solved at 8
      #|0..0..4..11..solved at 16
      #|0..0..4..solved at 8
      #|0..0..4..solved at 8
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..0..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..1..3..5..9..15..solved at 22
      #|0..0..3..solved at 6
      #|0..0..3..solved at 6
      #|0..0..2..solved at 6
      #|0..0..2..8..solved at 16
      #|0..0..1..solved at 6
      #|0..0..1..3..solved at 7
      #|0..0..4..solved at 11
      #|0..0..3..solved at 7
      #|0..0..4..solved at 13
      #|0..0..3..solved at 9
      #|0..0..4..solved at 11
      #|0..0..3..solved at 7
      #|0..0..4..solved at 14
      #|0..0..3..solved at 10
      #|0..0..4..solved at 11
      #|0..0..3..solved at 7
      #|0..0..4..solved at 13
      #|0..0..3..solved at 9
      #|0..0..4..solved at 11
      #|0..0..3..solved at 7
      #|0..0..4..13..solved at 17
      #|0..0..3..11..solved at 23
      #|0..0..1..2..7..14..22..solved at 29
      #|0..0..solved at 2
      #|0..0..1..2..7..14..22..solved at 29
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..7..14..22..solved at 29
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..7..14..22..solved at 29
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..0..2..solved at 6
      #|0..0..1..2..5..solved at 11
      #|0..0..1..2..solved at 7
      #|0..0..1..2..solved at 6
      #|0..0..1..2..5..solved at 11
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..solved at 8
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..solved at 11
      #|0..0..1..3..solved at 7
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..5..10..19..31..solved at 38
      #|0..0..1..4..16..33..55..solved at 63
      #|0..0..1..solved at 4
      #|0..0..0..2..10..18..solved at 33
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..5..19..40..70..solved at 79
      #|0..0..0..2..6..10..28..46..64..99..134..169..216..263..310..433..solved at 479
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 7
      #|0..0..2..solved at 5
      #|0..0..1..2..5..solved at 14
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..3..solved at 8
      #|0..0..1..2..7..14..21..solved at 28
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..7..14..21..solved at 28
      #|0..0..1..2..3..solved at 8
      #|0..0..1..solved at 4
      #|0..0..1..3..8..solved at 14
      #|0..0..2..4..solved at 9
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..1..2..5..solved at 10
      #|0..0..0..0..0..2..solved at 9
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..1..2..5..solved at 10
      #|0..0..0..0..0..2..solved at 9
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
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
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..3..9..solved at 15
      #|0..0..1..2..3..9..solved at 15
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 6
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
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
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..7..14..23..solved at 30
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..3..5..solved at 11
      #|0..0..1..2..7..14..22..solved at 29
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..3..13..29..48..87..solved at 97
      #|0..0..solved at 2
      #|0..0..0..1..2..3..solved at 10
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..3..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..3..solved at 8
      #|0..0..0..1..solved at 5
      #|0..0..0..2..5..solved at 10
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..1..2..3..solved at 8
      #|Warning: inventing type variables
      #|0..0..2..solved at 6
      #|0..0..2..solved at 5
      #|0..0..2..solved at 6
      #|0..0..2..solved at 5
      #|0..0..1..2..5..solved at 10
      #|0..0..1..solved at 4
      #|0..0..1..2..5..solved at 10
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 7
      #|Warning: inventing type variables
      #|0..0..2..solved at 5
      #|0..0..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..2..7..13..26..41..solved at 56
      #|0..0..3..solved at 6
      #|0..0..3..6..solved at 15
      #|Warning: inventing type variables
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..7..13..34..66..135..253..solved at 266
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..4..solved at 11
      #|0..0..2..4..solved at 9
      #|0..0..1..2..4..solved at 11
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..3..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..3..solved at 11
      #|0..0..1..3..9..solved at 15
      #|0..0..1..3..solved at 9
      #|0..0..1..3..solved at 8
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..0..1..solved at 6
      #|0..0..0..solved at 3
      #|0..0..0..1..solved at 6
      #|0..0..1..2..3..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..8..solved at 15
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..solved at 4
      #|0..0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..9..22..solved at 30
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 6
      #|0..0..0..solved at 3
      #|0..0..0..1..5..10..19..31..57..96..solved at 156
      #|0..0..1..4..solved at 11
      #|0..0..solved at 2
      #|0..0..2..solved at 7
      #|0..0..1..3..13..29..56..solved at 63
      #|0..0..1..3..7..12..solved at 24
      #|0..0..solved at 2
      #|0..0..3..7..solved at 11
      #|0..0..2..8..20..45..83..154..286..519..988..1806..solved at 1853
      #|0..0..solved at 3
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..3..7..solved at 11
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..6..19..solved at 24
      #|0..0..3..6..20..41..81..159..296..529..1050..1890..3698..6797..solved at 6823
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..3..solved at 6
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..3..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..2..5..8..11..16..21..26..50..solved at 69
      #|0..0..1..2..5..8..11..16..21..26..50..solved at 69
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..0..2..solved at 6
      #|0..0..0..2..solved at 6
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..15..solved at 23
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..2..6..14..solved at 27
      #|0..0..2..6..solved at 16
      #|0..0..solved at 2
      #|0..0..2..4..10..20..37..solved at 47
      #|0..0..1..2..3..7..12..17..24..31..38..solved at 53
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..4..7..13..24..39..58..solved at 87
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..0..solved at 4
      #|0..0..0..3..6..11..25..47..76..150..solved at 181
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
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
      #|0..0..2..5..10..19..34..55..82..114..153..198..253..332..429..548..697..872..1088..1346..1640..1985..2360..2778..3249..3818..4491..5286..6145..7091..8170..9414..10800..12350..14099..16096..18472..21144..24136..27527..31258..35333..39837..44779..50214..56427..solved at 58127
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..2..4..8..solved at 15
      #|0..0..2..4..6..10..19..28..39..58..86..solved at 97
      #|0..0..solved at 2
      #|0..0..2..4..6..solved at 11
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..3..5..10..solved at 17
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..solved at 7
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..solved at 6
      #|0..0..4..9..solved at 13
      #|0..0..solved at 3
      #|0..0..2..solved at 5
      #|0..0..2..5..12..23..49..85..132..195..269..354..477..614..780..1042..1335..1699..2177..2693..3280..4007..4763..5612..6704..7845..9127..10671..12264..solved at 13553
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..3..4..14..24..34..50..66..82..113..144..175..212..249..286..323..360..397..461..561..661..776..897..1018..1139..solved at 1179
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..4..6..8..13..18..23..28..33..38..45..52..59..solved at 71
      #|0..0..1..4..7..11..solved at 17
      #|0..0..1..2..4..6..8..13..19..solved at 28
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..solved at 4
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..solved at 4
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..1..5..12..24..43..solved at 77
      #|0..0..0..solved at 6
      #|0..0..0..solved at 6
      #|0..0..0..3..7..15..30..solved at 49
      #|0..0..1..solved at 4
      #|0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..1..2..5..9..15..solved at 28
      #|0..0..5..10..24..solved at 31
      #|0..0..1..2..5..9..15..solved at 28
      #|0..0..5..10..24..solved at 31
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..2..5..solved at 10
      #|0..0..1..2..5..8..solved at 14
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..3..10..21..49..97..208..391..663..1084..1919..solved at 1975
      #|0..0..3..10..21..49..97..208..391..663..1084..1919..solved at 1975
      #|0..0..solved at 2
      #|0..0..2..solved at 11
      #|0..0..2..10..solved at 24
      #|0..0..2..10..solved at 24
      #|0..0..2..solved at 11
      #|0..0..solved at 2
      #|0..0..3..10..25..63..133..308..730..1589..3560..8453..19894..47274..solved at 47475
      #|0..0..3..10..25..65..137..314..727..1574..3547..8464..19974..47447..solved at 47648
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..solved at 15
      #|0..0..solved at 2
      #|0..0..3..14..solved at 33
      #|0..0..solved at 2
      #|0..0..3..14..solved at 33
      #|0..0..solved at 2
      #|0..0..3..solved at 15
      #|0..0..2..8..18..solved at 30
      #|Warning: inventing type variables
      #|0..0..solved at 4
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..solved at 3
      #|0..0..1..solved at 9
      #|0..0..4..11..28..solved at 36
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..4..12..29..solved at 37
      #|0..0..2..solved at 7
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 9
      #|0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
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
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..7..26..solved at 58
      #|0..0..solved at 3
      #|0..0..solved at 6
      #|0..0..solved at 3
      #|0..0..8..solved at 14
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..solved at 8
      #|0..0..0..0..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..solved at 6
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..solved at 6
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..2..5..9..15..22..29..36..solved at 48
      #|0..0..1..2..5..9..15..22..29..36..solved at 48
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..7..15..36..solved at 60
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..2..5..solved at 11
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..6..13..23..46..solved at 81
      #|0..0..1..3..solved at 7
      #|0..0..solved at 3
      #|0..0..0..2..solved at 6
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..2..4..8..solved at 13
      #|0..0..solved at 2
      #|0..0..0..0..solved at 4
      #|0..0..0..0..solved at 4
      #|0..0..1..2..6..solved at 11
      #|0..0..1..2..6..solved at 13
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..2..4..solved at 9
      #|0..0..1..solved at 4
      #|0..0..1..2..5..9..15..30..47..76..solved at 125
      #|0..0..1..solved at 4
      #|0..0..1..2..5..solved at 11
      #|0..0..0..solved at 3
      #|0..0..1..3..solved at 8
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..1..2..3..7..15..29..61..108..176..260..387..562..solved at 687
      #|0..0..0..1..3..7..12..19..36..58..96..160..268..432..657..976..1427..2105..3058..4503..6648..9750..14541..solved at 14607
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..3..solved at 7
      #|0..0..1..2..solved at 6
      #|0..0..1..2..3..solved at 8
      #|0..0..1..2..solved at 6
      #|0..0..1..2..3..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..3..5..9..13..19..solved at 28
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..3..5..9..13..20..solved at 30
      #|Warning: inventing type variables
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..1..2..5..9..15..solved at 24
      #|0..0..1..2..5..9..15..solved at 24
      #|0..0..1..3..7..13..20..33..51..71..109..185..278..504..solved at 654
      #|0..0..0..0..1..2..3..5..7..9..12..15..18..solved at 144
      #|0..0..0..0..1..2..3..5..7..9..12..15..18..solved at 144
      #|0..0..1..2..8..15..30..solved at 49
      #|0..0..1..2..8..15..30..solved at 43
      #|0..0..1..2..3..8..15..22..33..solved at 48
      #|0..0..3..solved at 6
      #|0..0..3..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..1..2..5..9..15..solved at 24
      #|0..0..1..2..5..9..15..solved at 24
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..1..2..3..5..7..9..12..15..18..solved at 144
      #|0..0..0..0..1..2..3..5..7..9..12..15..18..solved at 144
      #|Warning: inventing type variables
      #|0..0..3..6..13..solved at 20
      #|0..0..3..6..13..solved at 20
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..3..6..solved at 10
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..3..solved at 7
      #|0..0..1..3..solved at 7
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..3..5..10..20..36..65..110..174..284..447..669..1055..1660..solved at 2258
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..2..4..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..2..3..4..9..15..22..solved at 31
      #|0..0..0..4..13..22..45..88..149..234..369..solved at 413
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 6
      #|0..0..0..2..4..6..13..27..47..85..137..207..321..455..617..879..solved at 1075
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..3..5..10..20..36..65..110..174..284..447..669..1055..1660..solved at 2258
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..0..2..4..6..13..27..47..85..137..207..321..455..617..879..solved at 1075
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..0..2..4..6..13..27..47..85..137..207..321..455..617..879..solved at 1075
      #|0..0..solved at 2
      #|0..0..2..4..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..0..3..6..9..17..27..37..54..73..94..129..166..213..271..341..419..514..621..746..889..1038..1206..1421..solved at 1496
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..3..5..10..20..36..65..110..174..284..447..669..1055..1660..solved at 2258
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..4..11..21..43..75..solved at 84
      #|0..0..1..2..solved at 6
      #|0..0..1..2..3..7..17..30..46..70..solved at 95
      #|0..0..1..2..solved at 6
      #|0..0..1..3..solved at 7
      #|0..0..1..solved at 4
      #|0..0..1..3..solved at 7
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..3..7..solved at 13
      #|0..0..1..3..7..solved at 13
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..5..solved at 10
      #|0..0..1..2..4..9..15..solved at 21
      #|0..0..1..2..5..solved at 10
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|4 basis elements and 1 critical pairs
      #|4 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|5 basis elements and 2 critical pairs
      #|5 basis elements and 1 critical pairs
      #|5 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..1..2..5..12..22..38..57..80..113..152..201..287..386..solved at 491
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..2..solved at 5
      #|0..0..2..6..solved at 13
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..5..10..21..41..68..113..173..251..371..527..716..978..1321..1715..2277..3023..3919..5148..solved at 5246
      #|0..0..1..3..solved at 7
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..3..10..21..32..47..solved at 56
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..3..6..solved at 10
      #|0..0..3..7..13..solved at 19
      #|0..0..solved at 2
      #|0..0..3..7..13..solved at 19
      #|0..0..3..7..13..solved at 19
      #|0..0..0..1..3..6..14..25..41..solved at 50
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..1..3..7..16..29..52..solved at 61
      #|Warning: inventing type variables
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
      #|0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..5..8..11..solved at 18
      #|0..0..0..1..3..7..16..29..52..solved at 61
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..4..solved at 9
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..1..solved at 5
      #|0..0..1..2..5..solved at 10
      #|0..0..1..2..5..solved at 10
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..solved at 10
      #|0..0..1..2..5..solved at 10
      #|0..0..0..1..3..7..16..29..52..solved at 61
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..3..7..solved at 13
      #|0..0..solved at 2
      #|0..0..3..13..32..67..164..337..solved at 347
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..6..solved at 10
      #|0..0..4..8..20..39..66..solved at 78
      #|0..0..4..8..20..39..66..solved at 78
      #|0..0..2..4..8..18..34..solved at 48
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..2..5..12..solved at 23
      #|0..0..4..8..20..39..68..solved at 84
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..3..8..15..22..solved at 40
      #|0..0..0..0..2..5..9..15..22..29..39..49..62..77..95..115..137..160..188..216..247..279..314..349..388..427..466..505..solved at 543
      #|0..0..0..0..0..3..7..12..21..32..43..56..69..86..105..129..155..185..solved at 207
      #|0..0..0..0..3..6..9..18..37..61..91..135..182..254..355..463..602..776..962..1194..1473..1775..2170..2651..3160..3781..4476..5214..6032..6950..7938..9113..10438..11871..solved at 13299
      #|0..0..2..4..10..21..37..65..99..141..195..275..370..504..664..857..1095..1372..1693..2067..2493..2975..3519..4155..4866..5642..6498..7418..8423..9537..10743..12332..14140..16166..18468..21075..23933..solved at 25132
      #|0..0..3..6..13..25..43..67..118..185..283..463..720..1052..1575..solved at 1699
      #|0..0..1..2..14..36..64..100..142..194..270..354..453..595..747..932..1168..1429..1718..2074..2452..2896..3412..3982..4591..5284..6013..6817..7956..9182..10556..12166..13908..15902..solved at 16928
      #|0..0..5..10..21..41..73..116..177..248..343..501..700..953..solved at 1143
      #|0..0..1..2..solved at 6
      #|0..0..1..2..3..4..5..11..20..29..45..62..solved at 76
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..2..4..solved at 9
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..0..0..solved at 4
      #|0..0..0..0..solved at 4
      #|0..0..2..4..8..16..27..40..53..66..83..110..141..176..234..296..solved at 356
      #|0..0..2..6..17..40..99..214..464..948..2179..4161..solved at 5932
      #|0..0..1..4..15..33..solved at 46
      #|0..0..2..4..8..16..27..40..53..66..83..110..141..176..234..296..solved at 356
      #|0..0..1..4..7..solved at 16
      #|0..0..0..2..12..26..63..160..319..683..1505..3018..6014..solved at 6147
      #|0..0..1..2..3..solved at 8
      #|0..0..0..0..solved at 4
      #|0..0..1..2..4..solved at 9
      #|0..0..2..4..8..solved at 16
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..1..2..4..7..11..solved at 19
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..2..solved at 6
      #|0..0..0..0..solved at 4
      #|0..0..0..0..3..7..15..solved at 55
      #|0..0..1..2..3..4..5..7..9..11..13..15..17..19..21..23..solved at 46
      #|0..0..1..2..5..solved at 10
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..8..16..solved at 26
      #|0..0..2..4..solved at 8
      #|0..0..2..4..8..17..solved at 23
      #|0..0..3..6..solved at 10
      #|0..0..0..0..solved at 4
      #|0..0..0..0..solved at 7
      #|0..0..2..4..17..34..64..100..solved at 135
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..3..solved at 8
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..2..5..9..15..22..29..36..47..58..73..solved at 87
      #|0..0..0..1..2..3..7..11..15..27..39..51..solved at 139
      #|0..0..1..2..3..8..15..22..solved at 30
      #|0..0..1..2..5..10..17..26..35..44..57..73..93..145..218..328..480..702..964..solved at 1118
      #|0..0..1..4..9..18..solved at 28
      #|0..0..1..4..solved at 14
      #|0..0..solved at 2
      #|0..0..1..2..solved at 7
      #|0..0..1..2..solved at 8
      #|0..0..1..2..solved at 7
      #|0..0..1..2..solved at 7
      #|0..0..1..2..solved at 8
      #|0..0..1..6..solved at 10
      #|0..0..1..solved at 4
      #|0..0..2..5..11..solved at 17
      #|0..0..2..4..solved at 8
      #|0..0..2..4..solved at 8
      #|0..0..2..4..8..solved at 13
      #|Warning: inventing type variables
      #|0..0..1..2..4..6..8..solved at 14
      #|0..0..0..2..5..9..solved at 16
      #|0..0..1..2..solved at 9
      #|0..0..1..solved at 4
      #|0..0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..2..solved at 5
      #|0..0..2..solved at 7
      #|0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..3..solved at 8
      #|0..0..1..2..3..solved at 8
      #|0..0..2..solved at 5
      #|0..0..1..2..3..7..20..41..62..106..158..235..340..457..610..803..1003..1215..1485..1793..2214..2771..3402..4263..5330..6481..8003..10058..12206..15115..solved at 15293
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..2..4..6..solved at 11
      #|0..0..1..solved at 4
      #|0..0..1..3..solved at 7
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..1..2..4..15..30..57..107..172..292..466..704..1071..1582..2314..solved at 3184
      #|0..0..solved at 2
      #|0..0..1..2..4..solved at 9
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..3..solved at 7
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..3..8..solved at 14
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..5..12..solved at 18
      #|0..0..solved at 2
      #|0..0..0..1..4..7..solved at 12
      #|0..0..solved at 2
      #|0..0..2..4..solved at 8
      #|0..0..2..4..solved at 8
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..3..7..15..24..solved at 51
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..3..8..solved at 14
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..6..12..solved at 17
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..3..7..15..solved at 21
      #|0..0..1..3..7..15..solved at 31
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..3..7..15..solved at 21
      #|0..0..solved at 2
      #|0..0..1..3..7..15..solved at 32
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..5..12..37..solved at 60
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..2..3..9..solved at 15
      #|0..0..1..2..5..solved at 10
      #|0..0..1..5..solved at 12
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..1..2..3..7..14..29..50..solved at 68
      #|0..0..1..3..solved at 7
      #|0..0..1..2..solved at 6
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..6..solved at 10
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..2..4..9..23..43..77..solved at 107
      #|0..0..2..4..10..22..39..71..141..solved at 193
      #|0..0..2..4..10..solved at 15
      #|0..0..4..solved at 7
      #|0..0..2..4..8..16..27..39..69..102..167..265..407..solved at 445
      #|0..0..2..solved at 5
      #|0..0..2..5..solved at 9
      #|0..0..2..5..solved at 9
      #|0..0..2..solved at 5
      #|0..0..2..5..solved at 9
      #|0..0..3..6..12..solved at 17
      #|0..0..3..7..solved at 11
      #|0..0..3..7..solved at 11
      #|0..0..3..7..solved at 11
      #|0..0..3..7..solved at 11
      #|0..0..3..7..solved at 11
      #|0..0..3..7..solved at 11
      #|0..0..3..7..solved at 11
      #|0..0..3..solved at 6
      #|0..0..3..7..solved at 11
      #|0..0..4..9..solved at 13
      #|0..0..4..9..solved at 13
      #|0..0..4..9..solved at 14
      #|0..0..4..9..solved at 13
      #|0..0..4..solved at 7
      #|0..0..1..2..solved at 6
      #|0..0..solved at 3
      #|0..0..2..4..solved at 8
      #|0..0..2..4..8..solved at 13
      #|0..0..2..4..8..solved at 13
      #|0..0..1..2..4..solved at 11
      #|0..0..0..1..2..3..6..9..12..solved at 31
      #|0..0..0..1..4..7..solved at 12
      #|0..0..0..0..2..5..9..30..58..solved at 76
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..1..7..21..67..207..580..1533..4471..13714..solved at 20199
      #|0..0..2..solved at 5
      #|0..0..1..5..11..18..solved at 28
      #|0..0..3..9..solved at 14
      #|0..0..2..7..14..solved at 20
      #|0..0..2..7..12..22..solved at 37
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..2..5..13..30..solved at 40
      #|0..0..solved at 2
      #|0..0..0..0..1..3..5..12..19..26..solved at 35
      #|0..0..1..2..solved at 6
      #|0..0..1..3..5..solved at 10
      #|0..0..1..3..solved at 7
      #|0..0..1..2..5..solved at 11
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..3..7..12..17..22..27..32..55..78..106..solved at 154
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..0..0..2..solved at 8
      #|0..0..1..2..5..11..solved at 18
      #|0..0..1..2..5..11..18..solved at 29
      #|0..0..1..2..3..8..16..solved at 23
      #|0..0..1..2..solved at 6
      #|0..0..1..2..3..solved at 8
      #|0..0..1..2..3..solved at 8
      #|0..0..1..solved at 4
      #|0..0..2..solved at 5
      #|0..0..1..2..4..solved at 9
      #|0..0..1..solved at 4
      #|0..0..0..0..0..0..0..solved at 7
      #|0..0..1..2..solved at 6
      #|0..0..0..0..0..0..0..solved at 7
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..3..7..12..17..24..31..38..67..96..132..solved at 180
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..3..solved at 7
      #|0..0..1..solved at 4
      #|0..0..1..3..7..20..solved at 26
      #|2 basis elements and 1 critical pairs
      #|3 basis elements and 1 critical pairs
      #|3 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|0..0..1..4..8..14..20..solved at 35
      #|0..0..0..1..2..3..solved at 9
      #|0..0..1..2..5..10..solved at 21
      #|0..0..1..2..solved at 6
      #|0..0..1..4..8..14..20..solved at 35
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..3..7..17..solved at 23
      #|0..0..1..2..5..14..solved at 20
      #|0..0..1..2..solved at 6
      #|0..0..1..2..7..15..34..68..127..solved at 185
      #|0..0..1..3..7..17..33..solved at 41
      #|0..0..1..2..5..14..solved at 20
      #|0..0..1..3..7..20..40..solved at 48
      #|0..0..1..2..solved at 6
      #|0..0..1..2..5..14..solved at 20
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..0..0..3..7..solved at 13
      #|0..0..1..4..solved at 8
      #|0..0..1..2..solved at 8
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..1..solved at 5
      #|0..0..0..solved at 3
      #|0..0..1..solved at 5
      #|0..0..1..solved at 5
      #|0..0..1..solved at 5
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..1..3..solved at 7
      #|0..0..1..4..9..22..44..solved at 53
      #|0..0..solved at 2
      #|0..0..1..4..9..solved at 21
      #|0..0..0..solved at 3
      #|0..0..1..5..11..28..57..141..solved at 165
      #|0..0..1..8..19..37..solved at 53
      #|0..0..1..8..19..37..solved at 53
      #|0..0..1..8..19..37..solved at 53
      #|0..0..1..6..12..25..solved at 33
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..3..7..solved at 17
      #|0..0..0..1..5..9..solved at 14
      #|0..0..1..9..21..40..73..132..solved at 169
      #|0..0..2..solved at 7
      #|0..0..1..6..13..30..58..solved at 68
      #|0..0..1..solved at 6
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|0..0..1..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..10..solved at 16
      #|0..0..1..solved at 6
      #|0..0..1..8..solved at 12
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|0..0..1..solved at 5
      #|0..0..0..solved at 3
      #|0..0..1..solved at 5
      #|0..0..1..solved at 5
      #|0..0..1..solved at 5
      #|0..0..2..6..14..31..solved at 37
      #|0..0..solved at 2
      #|0..0..1..3..solved at 8
      #|0..0..0..solved at 4
      #|0..0..1..solved at 4
      #|0..0..2..6..solved at 12
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..4..10..solved at 14
      #|0..0..4..10..solved at 14
      #|0..0..4..10..25..54..solved at 60
      #|0..0..4..10..25..54..solved at 60
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..2..3..8..solved at 14
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..4..12..36..97..252..627..solved at 992
      #|0..0..1..4..13..41..114..304..782..1904..4592..solved at 9359
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..3..8..solved at 14
      #|0..0..1..solved at 4
      #|0..0..1..3..5..8..13..solved at 20
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..3..solved at 8
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..1..3..6..solved at 12
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..0..0..2..4..6..17..47..84..solved at 227
      #|0..0..1..2..solved at 6
      #|0..0..0..1..2..3..6..10..14..solved at 21
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..3..solved at 7
      #|0..0..1..3..solved at 7
      #|0..0..1..solved at 4
      #|0..0..1..3..solved at 7
      #|0..0..1..3..solved at 7
      #|0..0..1..solved at 4
      #|0..0..0..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..4..solved at 10
      #|0..0..0..2..4..7..solved at 14
      #|0..0..1..solved at 5
      #|0..0..1..solved at 5
      #|0..0..1..solved at 5
      #|0..0..1..2..3..4..5..6..7..8..9..10..11..12..13..14..15..16..17..18..19..20..21..22..23..24..25..26..27..28..29..30..31..32..33..34..35..36..37..38..39..40..41..42..43..44..45..46..47..48..49..0..0..0..0..1..2..3..5..7..9..solved at 21
      #|0..0..0..0..0..0..1..2..3..4..5..6..7..8..9..24..39..57..76..95..116..139..162..188..233..278..332..386..440..526..619..712..817..936..1055..solved at 1081
      #|0..0..0..1..3..5..11..17..23..solved at 30
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..2..5..solved at 13
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..10..solved at 15
      #|0..0..0..solved at 6
      #|0..0..0..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..2..5..solved at 13
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..0..2..solved at 6
      #|0..0..0..6..solved at 10
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 8
      #|0..0..1..solved at 4
      #|0..0..2..solved at 8
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..1..3..20..45..solved at 60
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..8..solved at 19
      #|0..0..solved at 2
      #|0..0..0..solved at 5
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..2..solved at 5
      #|0..0..1..8..solved at 32
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..6..17..34..solved at 42
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 6
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..solved at 8
      #|0..0..1..4..13..35..72..solved at 87
      #|0..0..solved at 2
      #|0..0..1..4..solved at 9
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..5..16..51..98..156..287..solved at 345
      #|0..0..2..4..9..24..51..solved at 59
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 7
      #|0..0..1..5..31..75..141..solved at 181
      #|0..0..2..solved at 5
      #|0..0..1..solved at 6
      #|0..0..3..11..66..183..solved at 295
      #|0..0..2..4..9..solved at 16
      #|0..0..4..solved at 7
      #|0..0..solved at 2
      #|0..0..4..solved at 8
      #|0..0..solved at 2
      #|0..0..3..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..3..solved at 6
      #|0..0..2..solved at 11
      #|0..0..3..21..solved at 28
      #|0..0..2..solved at 13
      #|0..0..3..17..solved at 36
      #|0..0..3..7..16..solved at 23
      #|0..0..3..17..solved at 36
      #|0..0..solved at 3
      #|0..0..2..13..49..solved at 97
      #|0..0..2..solved at 16
      #|0..0..2..12..solved at 41
      #|0..0..3..15..67..146..262..solved at 354
      #|0..0..4..solved at 7
      #|0..0..3..solved at 13
      #|0..0..4..solved at 7
      #|0..0..3..solved at 19
      #|0..0..3..solved at 18
      #|0..0..5..solved at 8
      #|0..0..4..solved at 7
      #|0..0..3..solved at 13
      #|0..0..5..solved at 8
      #|0..0..4..22..89..195..348..solved at 409
      #|0..0..4..20..85..200..370..679..1103..solved at 1245
      #|0..0..5..solved at 8
      #|0..0..4..solved at 7
      #|0..0..3..solved at 13
      #|0..0..5..solved at 8
      #|0..0..1..2..4..solved at 11
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..3..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..2..solved at 6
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
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|0..0..1..solved at 4
      #|0..0..1..4..solved at 8
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..4..solved at 11
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..0..2..4..6..8..10..12..18..24..30..52..74..96..144..192..240..292..344..396..480..564..648..solved at 757
      #|0..0..0..1..2..3..4..5..6..9..12..15..26..37..48..74..100..126..153..180..207..258..309..360..solved at 465
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..0..0..2..4..6..12..18..24..36..48..60..solved at 70
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..3..6..9..12..19..26..33..40..47..54..76..98..120..solved at 136
      #|0..0..0..0..0..4..8..12..24..36..48..60..72..84..148..212..276..solved at 294
      #|0..0..0..0..0..3..6..9..14..19..24..29..34..39..solved at 83
      #|0..0..1..4..solved at 8
      #|0..0..0..1..solved at 5
      #|0..0..2..solved at 7
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 6
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..4..solved at 8
      #|0..0..1..2..3..solved at 8
      #|0..0..1..2..7..solved at 17
      #|0..0..1..2..7..solved at 17
      #|0..0..1..2..3..solved at 8
      #|0..0..1..2..3..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..2..4..solved at 10
      #|0..0..2..4..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..4..solved at 8
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..3..7..15..solved at 29
      #|0..0..1..2..3..8..solved at 14
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..1..3..5..solved at 10
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..1..5..9..solved at 15
      #|0..0..2..7..12..solved at 17
      #|0..0..0..4..8..12..solved at 17
      #|0..0..2..solved at 5
      #|0..0..1..6..solved at 10
      #|0..0..1..solved at 4
      #|0..0..2..solved at 5
      #|0..0..1..5..solved at 9
      #|0..0..2..8..solved at 12
      #|0..0..0..4..8..12..solved at 21
      #|0..0..0..4..8..12..solved at 17
      #|0..0..2..solved at 5
      #|0..0..1..2..3..solved at 8
      #|0..0..1..2..3..9..solved at 15
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..1..3..5..solved at 10
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|4 basis elements and 1 critical pairs
      #|4 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|5 basis elements and 2 critical pairs
      #|5 basis elements and 1 critical pairs
      #|5 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|0..0..1..2..solved at 6
      #|0..0..1..3..solved at 8
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|4 basis elements and 1 critical pairs
      #|4 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|6 basis elements and 6 critical pairs
      #|7 basis elements and 9 critical pairs
      #|8 basis elements and 11 critical pairs
      #|8 basis elements and 10 critical pairs
      #|9 basis elements and 14 critical pairs
      #|10 basis elements and 15 critical pairs
      #|11 basis elements and 16 critical pairs
      #|11 basis elements and 15 critical pairs
      #|11 basis elements and 14 critical pairs
      #|11 basis elements and 13 critical pairs
      #|12 basis elements and 16 critical pairs
      #|12 basis elements and 15 critical pairs
      #|12 basis elements and 14 critical pairs
      #|12 basis elements and 13 critical pairs
      #|12 basis elements and 12 critical pairs
      #|12 basis elements and 11 critical pairs
      #|12 basis elements and 10 critical pairs
      #|12 basis elements and 9 critical pairs
      #|12 basis elements and 8 critical pairs
      #|12 basis elements and 7 critical pairs
      #|13 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|4 basis elements and 1 critical pairs
      #|4 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|6 basis elements and 6 critical pairs
      #|7 basis elements and 7 critical pairs
      #|7 basis elements and 6 critical pairs
      #|8 basis elements and 9 critical pairs
      #|9 basis elements and 10 critical pairs
      #|9 basis elements and 9 critical pairs
      #|10 basis elements and 10 critical pairs
      #|11 basis elements and 13 critical pairs
      #|11 basis elements and 12 critical pairs
      #|11 basis elements and 11 critical pairs
      #|11 basis elements and 10 critical pairs
      #|12 basis elements and 13 critical pairs
      #|12 basis elements and 12 critical pairs
      #|12 basis elements and 11 critical pairs
      #|13 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|4 basis elements and 1 critical pairs
      #|4 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|5 basis elements and 2 critical pairs
      #|5 basis elements and 1 critical pairs
      #|5 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|0..0..1..5..11..24..54..solved at 67
      #|0..0..1..2..3..9..solved at 15
      #|0..0..0..8..25..62..160..396..solved at 903
      #|0..0..3..solved at 6
      #|0..0..3..solved at 6
      #|0..0..4..11..24..49..86..145..solved at 153
      #|0..0..3..solved at 6
      #|0..0..3..8..15..solved at 20
      #|0..0..3..solved at 6
      #|0..0..3..solved at 6
      #|0..0..4..10..21..46..84..143..solved at 151
      #|0..0..3..7..13..solved at 18
      #|0..0..0..10..31..76..200..476..solved at 1039
      #|0..0..1..3..5..11..solved at 17
      #|0..0..1..solved at 4
      #|0..0..2..solved at 5
      #|0..0..3..solved at 6
      #|0..0..3..solved at 6
      #|0..0..3..8..17..39..71..136..solved at 178
      #|0..0..3..solved at 6
      #|0..0..3..8..15..32..56..solved at 63
      #|0..0..3..solved at 6
      #|0..0..3..solved at 6
      #|0..0..1..3..5..solved at 10
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..3..8..16..34..60..93..solved at 101
      #|0..0..3..solved at 6
      #|0..0..2..5..8..solved at 13
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..3..solved at 6
      #|0..0..3..6..11..23..47..84..155..solved at 174
      #|0..0..2..4..solved at 8
      #|0..0..solved at 2
      #|0..0..2..4..10..solved at 16
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..2..12..36..103..solved at 137
      #|0..0..2..solved at 5
      #|0..0..2..4..solved at 8
      #|0..0..2..4..solved at 8
      #|0..0..2..4..9..18..solved at 25
      #|0..0..2..4..9..18..solved at 25
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|4 basis elements and 1 critical pairs
      #|4 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|5 basis elements and 2 critical pairs
      #|5 basis elements and 1 critical pairs
      #|5 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..3..8..solved at 14
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..7..13..solved at 26
      #|0..0..solved at 2
      #|0..0..2..4..solved at 8
      #|0..0..2..4..solved at 8
      #|0..0..2..4..6..solved at 11
      #|0..0..1..2..7..solved at 15
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..3..7..13..23..solved at 36
      #|0..0..1..2..3..7..13..23..36..55..solved at 71
      #|0..0..solved at 2
      #|0..0..3..14..40..97..253..602..1373..3301..solved at 3764
      #|0..0..solved at 2
      #|0..0..4..19..55..solved at 81
      #|Warning: inventing type variables
      #|0..0..0..2..solved at 6
      #|0..0..0..2..4..8..solved at 15
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..1..solved at 5
      #|0..0..2..4..6..10..14..18..solved at 25
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..3..solved at 7
      #|0..0..2..4..13..24..45..solved at 51
      #|0..0..1..2..3..8..15..22..36..51..66..120..174..231..345..459..604..solved at 926
      #|0..0..0..solved at 4
      #|0..0..1..2..3..8..15..22..36..51..66..120..174..231..345..459..604..solved at 926
      #|0..0..0..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..2..5..9..15..22..31..41..55..69..87..solved at 104
      #|Warning: inventing type variables
      #|0..0..0..0..1..2..3..4..5..6..11..16..21..27..33..39..60..81..102..128..176..224..279..347..415..485..solved at 522
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..3..solved at 7
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..1..3..solved at 9
      #|0..0..2..solved at 6
      #|0..0..3..solved at 6
      #|0..0..1..solved at 4
      #|0..0..2..solved at 5
      #|0..0..2..solved at 6
      #|0..0..3..solved at 7
      #|0..0..solved at 4
      #|0..0..4..solved at 7
      #|0..0..1..solved at 4
      #|0..0..2..solved at 5
      #|0..0..solved at 3
      #|0..0..3..solved at 6
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..3..solved at 6
      #|0..0..1..6..solved at 10
      #|0..0..2..solved at 5
      #|0..0..1..3..5..12..22..34..54..87..solved at 101
      #|0..0..1..4..7..19..35..59..135..274..solved at 288
      #|0..0..1..4..7..19..34..55..129..260..510..solved at 525
      #|0..0..3..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..2..4..14..27..48..84..136..224..384..592..948..solved at 1523
      #|0..0..3..6..14..27..49..78..128..192..solved at 231
      #|0..0..solved at 2
      #|0..0..3..6..14..29..52..79..120..168..251..solved at 297
      #|0..0..3..6..14..27..49..81..solved at 93
      #|0..0..solved at 2
      #|0..0..3..6..14..29..52..81..solved at 89
      #|0..0..3..6..14..29..52..79..120..168..251..solved at 297
      #|0..0..3..6..14..29..52..79..120..168..251..solved at 297
      #|0..0..3..6..14..solved at 19
      #|0..0..3..6..14..solved at 19
      #|0..0..3..6..14..solved at 19
      #|0..0..3..6..14..solved at 19
      #|0..0..solved at 2
      #|0..0..3..6..15..29..50..solved at 62
      #|0..0..3..6..14..27..47..71..105..142..203..solved at 224
      #|0..0..solved at 2
      #|0..0..3..6..14..solved at 19
      #|0..0..3..6..14..solved at 19
      #|0..0..3..6..14..solved at 19
      #|0..0..4..8..19..38..68..105..157..solved at 178
      #|0..0..4..8..19..38..67..101..151..208..solved at 229
      #|0..0..3..6..14..27..47..71..105..142..203..solved at 230
      #|0..0..1..solved at 5
      #|0..0..1..2..5..solved at 11
      #|0..0..1..solved at 4
      #|0..0..1..4..13..43..solved at 109
      #|0..0..0..0..1..3..5..7..9..11..16..21..solved at 31
      #|0..0..1..solved at 4
      #|0..0..1..2..4..solved at 11
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..2..8..solved at 13
      #|0..0..1..2..5..12..24..42..solved at 54
      #|0..0..0..0..3..9..15..24..35..48..80..118..solved at 159
      #|0..0..1..2..4..solved at 9
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..4..solved at 11
      #|0..0..solved at 2
      #|0..0..2..4..solved at 9
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..4..solved at 11
      #|0..0..5..26..89..274..827..2298..solved at 6180
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..3..solved at 9
      #|Warning: inventing type variables
      #|0..0..0..2..7..solved at 13
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..3..6..18..34..solved at 53
      #|Warning: inventing type variables
      #|0..0..1..2..5..10..18..solved at 28
      #|0..0..2..4..9..solved at 14
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..2..5..solved at 9
      #|0..0..2..5..solved at 9
      #|0..0..1..solved at 4
      #|0..0..1..3..solved at 7
      #|0..0..solved at 2
      #|0..0..1..2..3..solved at 8
      #|0..0..solved at 2
      #|0..0..2..5..8..solved at 16
      #|0..0..solved at 2
      #|0..0..1..3..6..solved at 35
      #|0..0..2..6..12..solved at 61
      #|0..0..solved at 3
      #|0..0..2..4..9..solved at 14
      #|0..0..solved at 2
      #|0..0..2..4..solved at 8
      #|0..0..3..6..solved at 10
      #|0..0..3..6..solved at 10
      #|0..0..2..4..solved at 15
      #|0..0..2..4..solved at 14
      #|0..0..2..8..20..solved at 26
      #|0..0..2..8..20..solved at 25
      #|0..0..1..4..12..23..solved at 40
      #|0..0..2..7..solved at 12
      #|0..0..2..7..solved at 11
      #|0..0..solved at 2
      #|0..0..1..3..solved at 7
      #|0..0..3..6..14..solved at 21
      #|0..0..1..4..12..30..solved at 62
      #|0..0..1..4..12..30..solved at 62
      #|0..0..4..11..23..solved at 30
      #|0..0..4..11..23..80..solved at 86
      #|0..0..2..solved at 5
      #|0..0..2..6..13..solved at 18
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..2..5..10..solved at 16
      #|0..0..2..5..10..solved at 16
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 5
      #|0..0..solved at 5
      #|0..0..3..solved at 7
      #|0..0..5..solved at 8
      #|0..0..5..solved at 8
      #|0..0..3..solved at 6
      #|0..0..solved at 2
      #|0..0..2..4..12..27..79..137..313..507..solved at 581
      #|0..0..2..4..12..27..79..137..313..504..solved at 578
      #|0..0..solved at 2
      #|0..0..3..solved at 6
      #|0..0..3..solved at 6
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|2 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|0..0..0..solved at 3
      #|0..0..2..8..20..solved at 25
      #|0..0..2..8..solved at 13
      #|0..0..0..0..0..0..0..0..2..9..16..32..48..64..81..98..115..147..179..211..256..301..346..409..472..535..643..751..859..1086..1346..1606..1982..2384..2786..4145..solved at 4974
      #|0..0..0..2..4..8..solved at 18
      #|0..0..1..3..solved at 8
      #|0..0..1..solved at 7
      #|0..0..3..solved at 7
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..3..7..13..solved at 22
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..3..7..13..solved at 22
      #|0..0..0..2..4..8..solved at 14
      #|0..0..1..2..3..7..solved at 22
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..1..3..7..solved at 12
      #|0..0..0..2..4..8..14..22..solved at 34
      #|0..0..0..2..4..11..19..35..53..82..113..solved at 122
      #|0..0..0..2..4..11..19..35..53..82..113..solved at 122
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..2..3..7..solved at 22
      #|0..0..0..solved at 3
      #|0..0..1..2..3..8..15..22..solved at 45
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..3..solved at 7
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..1..3..5..solved at 10
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..1..7..20..44..95..196..solved at 216
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..3..6..solved at 12
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..9..19..37..62..91..121..158..214..solved at 235
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..5..10..22..38..78..132..352..829..2649..solved at 8038
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|3 basis elements and 1 critical pairs
      #|4 basis elements and 3 critical pairs
      #|5 basis elements and 5 critical pairs
      #|5 basis elements and 4 critical pairs
      #|5 basis elements and 3 critical pairs
      #|5 basis elements and 2 critical pairs
      #|5 basis elements and 1 critical pairs
      #|5 basis elements and 0 critical pairs
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..2..5..9..15..solved at 26
      #|0..0..0..2..4..8..solved at 15
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|Warning: inventing type variables
      #|0..0..0..1..2..3..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..2..solved at 9
      #|0..0..1..2..solved at 9
      #|0..0..2..7..solved at 11
      #|0..0..2..7..solved at 11
      #|0..0..1..solved at 5
      #|0..0..1..solved at 5
      #|0..0..1..2..solved at 9
      #|0..0..1..2..solved at 9
      #|0..0..2..11..39..solved at 44
      #|0..0..2..11..39..solved at 44
      #|0..0..2..9..17..solved at 22
      #|0..0..2..9..17..solved at 22
      #|0..0..2..4..solved at 14
      #|0..0..2..4..solved at 14
      #|0..0..1..solved at 5
      #|0..0..1..solved at 5
      #|0..0..2..8..solved at 12
      #|0..0..2..8..solved at 12
      #|0..0..2..11..36..86..solved at 92
      #|0..0..2..11..36..86..solved at 92
      #|0..0..2..8..solved at 12
      #|0..0..2..8..solved at 12
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..1..4..8..13..solved at 20
      #|0..0..1..4..8..13..solved at 20
      #|Warning: inventing type variables
      #|0..0..1..2..5..9..15..solved at 26
      #|0..0..0..2..4..8..solved at 15
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..3..solved at 7
      #|0..0..2..5..17..41..75..148..solved at 166
      #|0..0..2..5..17..41..75..148..solved at 166
      #|0..0..2..5..17..41..75..148..solved at 166
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..0..solved at 5
      #|0..0..0..solved at 3
      #|0..0..0..solved at 5
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..0..0..0..solved at 5
      #|0..0..0..0..0..solved at 5
      #|Warning: inventing type variables
      #|0..0..1..2..5..9..15..solved at 26
      #|0..0..0..1..3..7..solved at 14
      #|Warning: inventing type variables
      #|0..0..1..solved at 5
      #|0..0..0..solved at 3
      #|0..0..2..5..solved at 9
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..0..2..4..6..10..18..27..37..solved at 50
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..2..8..solved at 14
      #|0..0..2..8..solved at 14
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..2..8..16..28..63..solved at 112
      #|0..0..2..8..16..28..63..solved at 112
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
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
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..4..solved at 9
      #|0..0..4..9..solved at 17
      #|0..0..4..9..solved at 13
      #|0..0..5..12..solved at 23
      #|0..0..5..solved at 9
      #|0..0..2..4..9..19..solved at 31
      #|0..0..2..4..9..19..solved at 31
      #|0..0..2..4..7..17..solved at 29
      #|0..0..2..4..7..17..solved at 29
      #|0..0..2..4..solved at 11
      #|0..0..2..4..solved at 11
      #|0..0..2..4..solved at 9
      #|0..0..2..4..solved at 9
      #|0..0..1..solved at 5
      #|0..0..1..solved at 5
      #|0..0..1..solved at 5
      #|0..0..1..solved at 5
      #|0..0..2..4..8..16..33..73..144..282..463..717..1097..1558..solved at 1840
      #|0..0..2..4..8..16..33..73..144..282..463..717..1097..1558..solved at 1840
      #|0..0..2..4..6..14..30..70..151..302..489..785..1185..1642..solved at 2014
      #|0..0..2..4..6..14..30..70..151..302..489..785..1185..1642..solved at 2014
      #|0..0..3..10..solved at 21
      #|0..0..3..10..solved at 21
      #|0..0..3..9..21..solved at 38
      #|0..0..3..9..21..solved at 38
      #|0..0..3..11..solved at 20
      #|0..0..3..11..solved at 20
      #|0..0..3..11..26..solved at 48
      #|0..0..3..11..26..solved at 48
      #|0..0..3..10..solved at 19
      #|0..0..3..10..solved at 19
      #|0..0..3..9..19..solved at 36
      #|0..0..3..9..19..solved at 36
      #|0..0..3..11..solved at 18
      #|0..0..3..11..solved at 18
      #|0..0..3..11..24..solved at 46
      #|0..0..3..11..24..solved at 46
      #|0..0..3..11..27..52..118..248..529..1087..1967..3149..solved at 4621
      #|0..0..3..11..27..52..118..248..529..1087..1967..3149..solved at 4621
      #|0..0..3..12..28..52..116..242..517..1069..1944..3122..solved at 4583
      #|0..0..3..12..28..52..116..242..517..1069..1944..3122..solved at 4583
      #|0..0..3..11..25..50..117..251..551..1133..2034..3266..solved at 4776
      #|0..0..3..11..25..50..117..251..551..1133..2034..3266..solved at 4776
      #|0..0..3..12..26..50..115..245..539..1115..2011..3239..solved at 4738
      #|0..0..3..12..26..50..115..245..539..1115..2011..3239..solved at 4738
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..5..14..solved at 31
      #|0..0..2..5..14..29..58..solved at 94
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..3..7..15..33..solved at 41
      #|0..0..0..3..7..15..33..solved at 47
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..3..solved at 9
      #|0..0..2..4..solved at 8
      #|0..0..solved at 2
      #|0..0..1..2..5..solved at 11
      #|0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..2..4..6..12..solved at 18
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..3..solved at 7
      #|0..0..4..solved at 10
      #|0..0..3..solved at 8
      #|0..0..3..solved at 6
      #|0..0..4..solved at 9
      #|0..0..3..solved at 6
      #|0..0..3..8..17..solved at 26
      #|0..0..4..11..solved at 15
      #|0..0..3..9..solved at 13
      #|0..0..3..solved at 6
      #|0..0..4..solved at 9
      #|0..0..3..solved at 6
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..3..solved at 6
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..2..6..solved at 13
      #|0..0..solved at 2
      #|0..0..3..solved at 6
      #|0..0..solved at 2
      #|0..0..2..6..13..22..solved at 35
      #|0..0..2..solved at 5
      #|0..0..2..7..15..25..48..72..97..solved at 109
      #|0..0..5..10..23..solved at 31
      #|0..0..5..solved at 11
      #|0..0..solved at 2
      #|0..0..5..solved at 11
      #|0..0..solved at 2
      #|0..0..4..solved at 8
      #|0..0..5..17..solved at 22
      #|0..0..solved at 2
      #|0..0..5..17..solved at 22
      #|0..0..solved at 2
      #|0..0..4..15..33..66..151..303..solved at 583
      #|0..0..3..solved at 6
      #|0..0..3..12..solved at 19
      #|0..0..4..solved at 10
      #|0..0..4..solved at 7
      #|0..0..4..16..solved at 20
      #|0..0..4..solved at 7
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..3..solved at 9
      #|0..0..1..2..7..14..28..49..80..126..205..305..454..645..877..1173..solved at 1189
      #|Warning: inventing type variables
      #|0..0..3..9..22..51..101..186..329..540..890..1462..2507..4171..solved at 5015
      #|Warning: inventing type variables
      #|0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..1..3..solved at 9
      #|0..0..solved at 2
      #|0..0..2..6..solved at 11
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..3..6..solved at 10
      #|0..0..solved at 2
      #|0..0..1..2..12..26..solved at 58
      #|0..0..1..2..solved at 6
      #|0..0..1..2..3..solved at 8
      #|0..0..1..2..3..solved at 8
      #|0..0..3..6..solved at 10
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..4..solved at 8
      #|0..0..solved at 2
      #|0..0..1..3..7..solved at 12
      #|0..0..1..3..7..solved at 12
      #|0..0..3..7..15..30..solved at 39
      #|0..0..2..4..11..20..33..50..69..88..117..160..225..323..447..598..solved at 688
      #|0..0..3..7..15..28..51..84..128..188..solved at 218
      #|0..0..0..0..2..4..6..10..14..18..26..34..42..65..88..111..153..195..237..291..345..399..solved at 415
      #|0..0..0..0..2..4..6..10..14..18..26..34..42..65..88..111..153..195..237..291..345..399..solved at 415
      #|Warning: inventing type variables
      #|0..0..1..2..5..9..15..solved at 26
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..1..3..solved at 7
      #|0..0..1..3..5..10..20..34..58..91..solved at 105
      #|0..0..2..5..13..solved at 25
      #|0..0..1..3..5..solved at 10
      #|0..0..1..2..5..9..15..26..37..52..73..94..121..solved at 142
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..2..solved at 6
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..1..2..5..solved at 10
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..2..4..8..17..31..solved at 38
      #|0..0..1..2..5..solved at 10
      #|0..0..4..8..solved at 13
      #|0..0..4..8..solved at 13
      #|0..0..2..4..solved at 10
      #|0..0..2..4..solved at 10
      #|0..0..1..2..solved at 6
      #|0..0..2..4..6..22..solved at 34
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..4..8..solved at 18
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..0..solved at 3
      #|0..0..0..0..2..solved at 7
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..2..6..11..18..solved at 26
      #|0..0..1..3..9..solved at 15
      #|0..0..1..3..5..solved at 10
      #|0..0..1..2..3..5..solved at 11
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..2..3..6..solved at 12
      #|0..0..1..2..5..solved at 12
      #|0..0..1..3..5..solved at 10
      #|0..0..0..1..2..3..7..11..15..solved at 23
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..0..1..4..7..solved at 12
      #|0..0..0..0..0..1..5..9..19..31..43..58..73..88..119..150..181..223..265..307..379..455..531..651..786..929..1088..1252..solved at 1286
      #|0..0..1..2..solved at 6
      #|0..0..0..0..1..2..3..6..10..14..19..26..33..55..77..99..134..169..204..solved at 252
      #|0..0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..2..5..solved at 10
      #|0..0..solved at 2
      #|0..0..0..0..1..3..5..12..22..33..solved at 41
      #|0..0..1..3..7..solved at 13
      #|0..0..solved at 2
      #|0..0..0..0..1..3..5..13..24..36..solved at 44
      #|0..0..0..1..2..3..8..16..25..37..52..67..100..155..211..301..solved at 350
      #|0..0..1..solved at 4
      #|0..0..1..3..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..1..2..solved at 7
      #|0..0..1..2..solved at 6
      #|0..0..0..2..4..solved at 9
      #|0..0..1..solved at 4
      #|0..0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..2..4..solved at 8
      #|0..0..2..4..solved at 8
      #|0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..0..2..solved at 6
      #|0..0..1..3..solved at 7
      #|0..0..2..solved at 7
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..0..0..2..5..12..27..55..92..132..183..235..solved at 279
      #|0..0..1..solved at 4
      #|0..0..0..2..solved at 7
      #|0..0..2..5..9..solved at 18
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..solved at 5
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..0..0..3..7..12..17..22..27..37..47..solved at 57
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..3..9..19..34..58..84..116..157..202..255..348..445..578..solved at 613
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..solved at 8
      #|0..0..1..3..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..16..36..85..174..solved at 191
      #|0..0..0..0..0..solved at 5
      #|0..0..1..solved at 6
      #|0..0..1..solved at 6
      #|0..0..1..solved at 6
      #|0..0..1..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..4..solved at 7
      #|0..0..4..solved at 7
      #|0..0..4..8..19..solved at 24
      #|0..0..1..2..3..7..13..solved at 22
      #|0..0..solved at 2
      #|0..0..4..8..solved at 14
      #|0..0..4..8..solved at 14
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..3..7..13..solved at 22
      #|0..0..1..2..3..7..13..solved at 22
      #|0..0..solved at 2
      #|0..0..0..1..3..6..12..18..27..solved at 42
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..0..2..solved at 6
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..1..3..solved at 8
      #|0..0..0..solved at 3
      #|0..0..1..2..4..solved at 11
      #|0..0..1..solved at 4
      #|0..0..0..1..2..3..solved at 8
      #|0..0..0..2..5..solved at 10
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..2..4..6..8..10..12..solved at 20
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..0..1..3..5..solved at 10
      #|0..0..1..2..solved at 6
      #|0..0..1..2..4..solved at 9
      #|0..0..solved at 2
      #|0..0..1..3..7..12..solved at 23
      #|0..0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..3..10..18..solved at 29
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..1..4..solved at 9
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..0..1..2..3..8..16..25..42..solved at 52
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..3..solved at 7
      #|0..0..1..3..solved at 7
      #|0..0..1..3..solved at 7
      #|0..0..1..2..5..solved at 10
      #|0..0..1..2..solved at 6
      #|0..0..2..5..solved at 9
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..1..2..3..7..12..17..25..33..41..solved at 60
      #|0..0..1..3..solved at 7
      #|0..0..1..2..7..solved at 14
      #|0..0..0..1..2..3..8..solved at 16
      #|0..0..0..1..3..5..solved at 10
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..4..11..29..72..solved at 160
      #|0..0..1..solved at 4
      #|0..0..1..3..solved at 7
      #|0..0..1..solved at 4
      #|0..0..1..2..3..6..9..12..18..24..30..44..58..72..solved at 87
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..1..2..4..solved at 9
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 8
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..1..3..5..10..solved at 20
      #|0..0..2..solved at 5
      #|0..0..2..6..solved at 10
      #|0..0..solved at 2
      #|0..0..1..3..solved at 7
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..6..solved at 13
      #|0..0..0..1..solved at 5
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..5..10..17..25..solved at 38
      #|0..0..1..solved at 4
      #|0..0..0..0..0..0..2..4..6..8..10..12..15..18..21..35..49..63..81..99..117..139..161..183..210..237..264..291..318..345..solved at 378
      #|0..0..0..0..0..0..3..6..9..14..19..24..30..36..42..56..70..84..100..116..132..152..172..192..213..234..255..276..297..318..solved at 345
      #|0..0..1..solved at 4
      #|0..0..1..3..5..solved at 10
      #|0..0..1..solved at 4
      #|0..0..1..2..4..13..27..solved at 51
      #|0..0..0..0..2..4..6..8..10..12..solved at 20
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..3..5..11..25..solved at 32
      #|0..0..1..2..4..11..19..solved at 27
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..4..solved at 9
      #|0..0..solved at 2
      #|0..0..1..2..4..13..solved at 19
      #|0..0..1..2..solved at 6
      #|0..0..1..3..solved at 7
      #|0..0..1..3..solved at 7
      #|0..0..1..3..solved at 7
      #|0..0..1..solved at 4
      #|0..0..1..2..3..7..13..solved at 21
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..6..12..21..solved at 29
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..0..1..2..3..solved at 8
      #|0..0..0..2..5..solved at 10
      #|0..0..1..3..solved at 7
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..1..3..5..solved at 10
      #|0..0..1..3..solved at 7
      #|0..0..1..solved at 4
      #|0..0..1..2..3..7..13..solved at 21
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..2..4..8..solved at 16
      #|0..0..2..4..9..solved at 16
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..2..7..22..55..solved at 64
      #|0..0..2..7..22..solved at 35
      #|0..0..0..0..1..3..5..15..solved at 29
      #|0..0..0..solved at 3
      #|0..0..1..2..3..7..13..solved at 22
      #|0..0..0..solved at 3
      #|0..0..1..2..7..13..22..44..79..solved at 98
      #|0..0..2..4..solved at 11
      #|0..0..2..4..9..24..52..116..249..456..solved at 476
      #|0..0..2..7..23..solved at 35
      #|0..0..0..0..1..3..5..15..solved at 29
      #|0..0..3..6..16..solved at 27
      #|0..0..1..3..5..solved at 10
      #|0..0..0..1..3..solved at 9
      #|0..0..1..5..10..22..solved at 40
      #|0..0..1..2..5..solved at 10
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..0..1..3..5..solved at 10
      #|0..0..1..3..5..solved at 10
      #|0..0..1..solved at 4
      #|0..0..1..3..solved at 7
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..1..3..5..solved at 10
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..0..1..3..5..solved at 10
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..4..solved at 9
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..2..solved at 5
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..5..solved at 10
      #|0..0..1..2..solved at 6
      #|0..0..1..2..5..solved at 11
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..3..8..solved at 14
      #|0..0..solved at 2
      #|0..0..1..3..5..10..solved at 16
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..3..8..solved at 14
      #|0..0..solved at 2
      #|0..0..1..3..5..10..solved at 16
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..0..12..45..125..367..1052..2948..9567..29197..88647..293108..953925..solved at 3064208
      #|0..0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..1..3..5..solved at 10
      #|0..0..solved at 2
      #|0..0..1..2..4..6..8..solved at 15
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..4..solved at 8
      #|0..0..0..0..0..3..6..9..16..23..30..38..46..54..solved at 65
      #|0..0..0..1..2..3..solved at 8
      #|0..0..solved at 2
      #|0..0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..2..solved at 5
      #|0..0..1..solved at 6
      #|0..0..0..solved at 4
      #|0..0..0..0..0..3..6..9..16..23..30..38..46..54..solved at 65
      #|0..0..0..0..0..0..1..2..3..6..9..12..15..18..21..31..41..51..76..115..154..206..solved at 236
      #|0..0..0..0..0..0..3..6..9..15..21..27..33..39..45..57..69..81..107..145..183..235..solved at 264
      #|0..0..0..0..0..0..1..2..3..6..9..12..15..18..21..31..41..51..76..115..154..206..solved at 236
      #|0..0..0..0..0..2..4..6..11..16..21..27..33..39..solved at 51
      #|0..0..0..0..0..3..6..9..16..23..30..38..46..54..solved at 65
      #|0..0..0..0..0..0..1..2..3..6..9..12..15..18..21..31..41..51..76..115..154..206..solved at 236
      #|0..0..solved at 2
      #|0..0..0..0..0..2..5..8..11..14..17..20..23..26..29..32..35..38..41..44..47..50..53..solved at 67
      #|0..0..solved at 2
      #|0..0..0..0..0..2..5..8..11..14..17..20..23..26..29..32..35..38..41..44..47..50..53..solved at 67
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..4..solved at 9
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..10..solved at 21
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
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
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..2..3..solved at 8
      #|0..0..1..2..3..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..4..13..solved at 21
      #|0..0..1..solved at 4
      #|0..0..0..1..3..7..13..solved at 21
      #|0..0..1..2..3..7..13..21..45..73..113..175..244..339..528..753..1049..solved at 1318
      #|0..0..1..2..4..solved at 9
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..2..solved at 7
      #|0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..2..4..6..11..17..23..solved at 32
      #|Warning: inventing type variables
      #|0..0..2..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..3..solved at 7
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..3..6..10..18..36..67..107..164..227..296..373..461..556..659..774..901..1052..1234..1431..1652..1903..2165..2469..2791..3129..3555..4037..4531..5049..5597..6172..solved at 6413
      #|0..0..3..6..10..18..36..67..107..164..227..296..373..461..556..659..774..901..1052..1234..1431..1652..1903..2165..2469..2791..3130..3559..4044..4541..5062..5613..6191..solved at 6435
      #|0..0..1..2..5..8..12..solved at 19
      #|0..0..2..solved at 5
      #|0..0..0..1..2..3..solved at 8
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..2..4..8..solved at 13
      #|0..0..2..4..8..16..29..solved at 43
      #|0..0..0..1..2..3..solved at 9
      #|0..0..2..4..8..17..solved at 23
      #|0..0..1..solved at 4
      #|0..0..0..2..5..8..16..24..32..solved at 42
      #|0..0..0..solved at 3
      #|0..0..5..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..5..13..31..60..solved at 66
      #|0..0..5..solved at 8
      #|0..0..1..solved at 4
      #|0..0..0..2..5..8..16..24..32..solved at 43
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..3..7..solved at 16
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..solved at 11
      #|0..0..0..solved at 3
      #|0..0..1..4..9..19..35..68..116..solved at 139
      #|0..0..1..2..4..solved at 11
      #|0..0..3..6..14..solved at 21
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..3..solved at 8
      #|0..0..3..solved at 8
      #|0..0..2..6..solved at 15
      #|0..0..2..6..solved at 15
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..solved at 6
      #|0..0..2..4..solved at 14
      #|0..0..2..solved at 7
      #|0..0..solved at 2
      #|0..0..6..solved at 9
      #|0..0..solved at 2
      #|0..0..6..solved at 9
      #|0..0..solved at 4
      #|0..0..5..solved at 13
      #|0..0..4..solved at 7
      #|0..0..4..9..solved at 14
      #|0..0..4..9..22..63..125..solved at 133
      #|0..0..5..11..solved at 16
      #|0..0..4..8..solved at 23
      #|0..0..5..11..solved at 16
      #|0..0..4..8..solved at 20
      #|0..0..4..solved at 12
      #|0..0..4..solved at 11
      #|0..0..4..solved at 12
      #|0..0..4..solved at 11
      #|0..0..3..15..44..solved at 94
      #|0..0..2..4..15..36..65..solved at 94
      #|0..0..2..5..18..39..72..solved at 106
      #|0..0..2..5..18..39..72..solved at 106
      #|0..0..3..solved at 6
      #|0..0..2..solved at 7
      #|0..0..3..solved at 6
      #|0..0..solved at 2
      #|0..0..3..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 6
      #|0..0..1..solved at 5
      #|0..0..0..1..2..3..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..13..26..47..solved at 70
      #|0..0..3..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..6..20..41..76..solved at 118
      #|0..0..4..solved at 7
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..6..20..41..76..solved at 122
      #|0..0..4..solved at 7
      #|0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..3..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..5..solved at 8
      #|0..0..1..2..3..9..16..23..35..47..59..84..109..134..solved at 149
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..3..solved at 7
      #|0..0..1..solved at 4
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 1 critical pairs
      #|4 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|0..0..1..solved at 4
      #|0..0..1..3..solved at 8
      #|0..0..1..3..solved at 8
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..3..solved at 6
      #|0..0..3..6..solved at 10
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..3..6..solved at 10
      #|0..0..4..8..solved at 12
      #|0..0..solved at 3
      #|0..0..4..solved at 7
      #|0..0..solved at 2
      #|0..0..4..solved at 7
      #|0..0..4..8..solved at 12
      #|0..0..5..solved at 8
      #|0..0..5..10..solved at 14
      #|0..0..3..solved at 6
      #|0..0..solved at 2
      #|0..0..3..6..solved at 10
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|0..0..2..4..10..solved at 16
      #|1 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..solved at 8
      #|0..0..3..6..15..solved at 21
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|4 basis elements and 1 critical pairs
      #|4 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|7 basis elements and 6 critical pairs
      #|8 basis elements and 7 critical pairs
      #|9 basis elements and 8 critical pairs
      #|9 basis elements and 7 critical pairs
      #|10 basis elements and 8 critical pairs
      #|11 basis elements and 10 critical pairs
      #|11 basis elements and 9 critical pairs
      #|11 basis elements and 8 critical pairs
      #|12 basis elements and 12 critical pairs
      #|13 basis elements and 15 critical pairs
      #|14 basis elements and 18 critical pairs
      #|14 basis elements and 17 critical pairs
      #|14 basis elements and 16 critical pairs
      #|14 basis elements and 15 critical pairs
      #|15 basis elements and 19 critical pairs
      #|15 basis elements and 18 critical pairs
      #|15 basis elements and 17 critical pairs
      #|15 basis elements and 16 critical pairs
      #|16 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|4 basis elements and 1 critical pairs
      #|4 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|7 basis elements and 7 critical pairs
      #|8 basis elements and 8 critical pairs
      #|9 basis elements and 8 critical pairs
      #|9 basis elements and 7 critical pairs
      #|10 basis elements and 9 critical pairs
      #|11 basis elements and 11 critical pairs
      #|12 basis elements and 15 critical pairs
      #|12 basis elements and 14 critical pairs
      #|13 basis elements and 16 critical pairs
      #|14 basis elements and 18 critical pairs
      #|14 basis elements and 17 critical pairs
      #|14 basis elements and 16 critical pairs
      #|14 basis elements and 15 critical pairs
      #|14 basis elements and 14 critical pairs
      #|15 basis elements and 18 critical pairs
      #|15 basis elements and 17 critical pairs
      #|15 basis elements and 16 critical pairs
      #|15 basis elements and 15 critical pairs
      #|15 basis elements and 14 critical pairs
      #|16 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|4 basis elements and 4 critical pairs
      #|5 basis elements and 6 critical pairs
      #|6 basis elements and 7 critical pairs
      #|7 basis elements and 9 critical pairs
      #|7 basis elements and 8 critical pairs
      #|8 basis elements and 10 critical pairs
      #|9 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..3..solved at 6
      #|0..0..4..8..36..109..755..7279..solved at 26563
      #|1 basis elements and 0 critical pairs
      #|2 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 1 critical pairs
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..5..10..solved at 18
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|4 basis elements and 1 critical pairs
      #|4 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|7 basis elements and 8 critical pairs
      #|8 basis elements and 9 critical pairs
      #|8 basis elements and 8 critical pairs
      #|9 basis elements and 9 critical pairs
      #|10 basis elements and 11 critical pairs
      #|10 basis elements and 10 critical pairs
      #|10 basis elements and 9 critical pairs
      #|11 basis elements and 11 critical pairs
      #|11 basis elements and 10 critical pairs
      #|11 basis elements and 9 critical pairs
      #|12 basis elements and 12 critical pairs
      #|13 basis elements and 16 critical pairs
      #|14 basis elements and 20 critical pairs
      #|14 basis elements and 19 critical pairs
      #|15 basis elements and 22 critical pairs
      #|15 basis elements and 21 critical pairs
      #|15 basis elements and 20 critical pairs
      #|15 basis elements and 19 critical pairs
      #|15 basis elements and 18 critical pairs
      #|15 basis elements and 17 critical pairs
      #|15 basis elements and 16 critical pairs
      #|15 basis elements and 15 critical pairs
      #|15 basis elements and 14 critical pairs
      #|15 basis elements and 13 critical pairs
      #|15 basis elements and 12 critical pairs
      #|15 basis elements and 11 critical pairs
      #|15 basis elements and 10 critical pairs
      #|15 basis elements and 9 critical pairs
      #|15 basis elements and 8 critical pairs
      #|15 basis elements and 7 critical pairs
      #|16 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|4 basis elements and 1 critical pairs
      #|4 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|7 basis elements and 8 critical pairs
      #|8 basis elements and 9 critical pairs
      #|8 basis elements and 8 critical pairs
      #|9 basis elements and 9 critical pairs
      #|10 basis elements and 11 critical pairs
      #|10 basis elements and 10 critical pairs
      #|10 basis elements and 9 critical pairs
      #|11 basis elements and 11 critical pairs
      #|11 basis elements and 10 critical pairs
      #|11 basis elements and 9 critical pairs
      #|12 basis elements and 12 critical pairs
      #|13 basis elements and 16 critical pairs
      #|14 basis elements and 20 critical pairs
      #|14 basis elements and 19 critical pairs
      #|15 basis elements and 22 critical pairs
      #|15 basis elements and 21 critical pairs
      #|15 basis elements and 20 critical pairs
      #|15 basis elements and 19 critical pairs
      #|15 basis elements and 18 critical pairs
      #|15 basis elements and 17 critical pairs
      #|15 basis elements and 16 critical pairs
      #|15 basis elements and 15 critical pairs
      #|15 basis elements and 14 critical pairs
      #|15 basis elements and 13 critical pairs
      #|15 basis elements and 12 critical pairs
      #|15 basis elements and 11 critical pairs
      #|15 basis elements and 10 critical pairs
      #|15 basis elements and 9 critical pairs
      #|15 basis elements and 8 critical pairs
      #|15 basis elements and 7 critical pairs
      #|16 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|4 basis elements and 1 critical pairs
      #|4 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|6 basis elements and 6 critical pairs
      #|7 basis elements and 7 critical pairs
      #|7 basis elements and 6 critical pairs
      #|8 basis elements and 6 critical pairs
      #|8 basis elements and 5 critical pairs
      #|9 basis elements and 7 critical pairs
      #|10 basis elements and 9 critical pairs
      #|10 basis elements and 8 critical pairs
      #|10 basis elements and 7 critical pairs
      #|10 basis elements and 6 critical pairs
      #|10 basis elements and 5 critical pairs
      #|11 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|0..0..7..14..solved at 18
      #|0..0..7..solved at 10
      #|0..0..7..solved at 10
      #|0..0..7..solved at 10
      #|0..0..7..solved at 10
      #|0..0..7..solved at 10
      #|0..0..7..solved at 10
      #|0..0..7..solved at 10
      #|0..0..7..solved at 10
      #|0..0..7..solved at 10
      #|0..0..7..solved at 10
      #|0..0..7..solved at 10
      #|0..0..7..solved at 10
      #|0..0..7..solved at 10
      #|0..0..solved at 2
      #|0..0..7..14..solved at 18
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..1..2..solved at 7
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..3..solved at 6
      #|0..0..4..solved at 7
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 7
      #|0..0..solved at 3
      #|0..0..3..solved at 6
      #|0..0..3..solved at 6
      #|0..0..2..solved at 7
      #|0..0..solved at 2
      #|0..0..1..4..9..23..73..151..448..973..2415..5216..12311..25767..59006..solved at 59131
      #|0..0..4..10..24..61..solved at 68
      #|0..0..4..solved at 7
      #|0..0..2..4..solved at 8
      #|0..0..2..4..solved at 8
      #|0..0..2..4..solved at 8
      #|0..0..2..4..solved at 8
      #|0..0..2..4..9..solved at 14
      #|0..0..3..6..14..solved at 19
      #|0..0..1..2..solved at 6
      #|0..0..3..solved at 6
      #|0..0..3..6..16..solved at 22
      #|0..0..3..6..solved at 10
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..3..7..19..36..solved at 42
      #|0..0..3..solved at 6
      #|0..0..4..solved at 7
      #|0..0..1..solved at 4
      #|0..0..5..solved at 8
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..3..6..15..29..53..solved at 62
      #|0..0..6..solved at 9
      #|0..0..solved at 2
      #|0..0..3..7..21..40..solved at 46
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..1..solved at 4
      #|0..0..4..solved at 7
      #|0..0..4..solved at 7
      #|0..0..7..14..40..82..147..255..429..650..1185..solved at 1379
      #|0..0..solved at 2
      #|0..0..7..14..38..77..139..solved at 149
      #|0..0..6..solved at 9
      #|0..0..solved at 2
      #|0..0..3..7..21..40..solved at 46
      #|0..0..solved at 5
      #|0..0..solved at 5
      #|0..0..1..solved at 4
      #|0..0..4..solved at 7
      #|0..0..4..solved at 7
      #|3 basis elements and 1 critical pairs
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|2 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|0..0..7..14..39..79..142..251..427..658..1221..solved at 1415
      #|0..0..solved at 2
      #|0..0..7..14..37..74..134..solved at 144
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..solved at 6
      #|0..0..3..solved at 6
      #|0..0..3..6..15..29..52..83..solved at 94
      #|0..0..3..6..15..29..52..83..solved at 94
      #|0..0..4..9..22..43..solved at 49
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..4..solved at 7
      #|0..0..solved at 2
      #|0..0..4..8..18..36..67..112..solved at 123
      #|0..0..4..8..18..36..68..solved at 76
      #|0..0..5..11..29..57..solved at 63
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..5..solved at 8
      #|0..0..solved at 2
      #|0..0..5..10..25..50..94..159..solved at 170
      #|0..0..5..10..25..50..95..solved at 103
      #|0..0..6..13..32..61..solved at 67
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..6..solved at 9
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..6..solved at 9
      #|0..0..6..12..solved at 16
      #|0..0..6..12..solved at 16
      #|0..0..6..12..28..54..99..solved at 107
      #|0..0..6..12..28..54..99..solved at 107
      #|0..0..6..12..solved at 16
      #|0..0..6..12..solved at 16
      #|0..0..6..12..31..70..solved at 83
      #|0..0..6..12..28..54..99..solved at 107
      #|0..0..6..12..28..54..100..solved at 111
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..8..16..34..68..126..solved at 134
      #|0..0..8..16..34..68..125..solved at 133
      #|0..0..6..solved at 9
      #|0..0..6..12..solved at 16
      #|0..0..6..12..solved at 16
      #|0..0..6..12..28..54..99..solved at 107
      #|0..0..6..12..28..54..99..solved at 107
      #|0..0..6..12..solved at 16
      #|0..0..6..12..solved at 16
      #|0..0..6..12..31..70..solved at 83
      #|0..0..6..12..28..54..99..solved at 107
      #|0..0..6..12..28..54..100..solved at 111
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..8..16..34..68..128..solved at 136
      #|0..0..8..16..34..68..127..solved at 135
      #|0..0..4..9..22..43..solved at 49
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..6..solved at 9
      #|0..0..6..solved at 9
      #|0..0..2..solved at 5
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..6..solved at 9
      #|0..0..7..solved at 10
      #|0..0..9..solved at 12
      #|0..0..9..solved at 12
      #|0..0..9..solved at 12
      #|0..0..9..solved at 12
      #|0..0..solved at 5
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..3..solved at 6
      #|0..0..0..1..3..7..solved at 12
      #|0..0..3..6..17..solved at 23
      #|0..0..1..solved at 4
      #|0..0..1..2..7..13..23..39..59..83..118..154..207..284..381..498..643..806..996..solved at 1227
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..6..11..solved at 17
      #|0..0..1..2..3..8..solved at 14
      #|0..0..2..solved at 5
      #|0..0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..3..8..solved at 14
      #|0..0..1..2..3..8..solved at 14
      #|0..0..1..3..5..solved at 10
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..5..solved at 10
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..0..0..0..2..5..8..11..14..17..20..23..26..30..34..38..42..46..50..54..58..62..66..70..74..78..82..86..90..94..98..solved at 117
      #|0..0..1..2..3..8..solved at 14
      #|0..0..1..2..6..solved at 11
      #|0..0..1..2..6..12..solved at 18
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..3..9..24..46..85..140..219..325..468..solved at 481
      #|0..0..2..4..solved at 8
      #|0..0..solved at 2
      #|0..0..1..2..10..24..52..98..solved at 110
      #|0..0..0..0..3..6..9..22..40..64..solved at 74
      #|0..0..4..8..22..41..62..solved at 88
      #|0..0..solved at 2
      #|0..0..4..8..22..41..62..solved at 87
      #|0..0..solved at 2
      #|0..0..4..8..22..41..62..solved at 85
      #|0..0..solved at 2
      #|0..0..4..8..22..41..62..solved at 86
      #|0..0..solved at 2
      #|0..0..1..5..13..31..51..101..190..294..471..780..solved at 875
      #|0..0..1..5..13..31..51..101..190..294..471..780..solved at 868
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..solved at 6
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..0..3..7..14..29..solved at 37
      #|0..0..1..5..13..solved at 20
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..0..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..0..0..solved at 4
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..2..4..8..17..29..42..solved at 56
      #|Warning: inventing type variables
      #|0..0..1..3..5..7..13..27..41..61..91..121..151..181..211..247..289..331..383..solved at 472
      #|0..0..2..solved at 5
      #|0..0..2..6..16..27..51..solved at 78
      #|0..0..1..3..8..14..28..solved at 36
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..5..12..24..solved at 43
      #|0..0..4..10..21..solved at 36
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..4..10..20..solved at 32
      #|0..0..3..8..17..solved at 25
      #|0..0..3..7..15..28..58..solved at 90
      #|0..0..2..5..12..21..45..solved at 69
      #|0..0..2..5..10..19..40..solved at 65
      #|0..0..1..3..7..12..27..solved at 44
      #|0..0..4..10..20..44..solved at 56
      #|0..0..3..8..17..37..solved at 43
      #|0..0..5..12..23..46..96..197..382..668..solved at 710
      #|0..0..4..10..20..39..84..180..360..641..solved at 678
      #|0..0..5..12..23..46..96..197..382..668..solved at 710
      #|0..0..4..10..20..39..84..180..360..641..solved at 678
      #|0..0..4..10..20..41..solved at 64
      #|0..0..3..8..17..34..solved at 52
      #|0..0..6..15..solved at 25
      #|0..0..5..13..solved at 22
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..6..15..solved at 29
      #|0..0..5..13..solved at 26
      #|0..0..6..15..solved at 27
      #|0..0..5..13..solved at 24
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..6..15..solved at 25
      #|0..0..5..13..solved at 22
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..6..15..solved at 29
      #|0..0..5..13..solved at 26
      #|0..0..6..15..solved at 27
      #|0..0..5..13..solved at 24
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..8..19..36..73..146..295..583..1012..solved at 1054
      #|0..0..7..17..33..66..134..278..561..985..solved at 1022
      #|0..0..8..19..36..73..148..303..600..1041..solved at 1090
      #|0..0..7..17..33..66..136..286..578..1014..solved at 1058
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..8..19..36..73..148..303..600..1041..solved at 1090
      #|0..0..7..17..33..66..136..286..578..1014..solved at 1058
      #|0..0..8..19..36..73..146..295..583..1012..solved at 1054
      #|0..0..7..17..33..66..134..278..561..985..solved at 1022
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..3..12..solved at 27
      #|0..0..2..8..solved at 16
      #|0..0..4..10..solved at 18
      #|0..0..3..8..solved at 15
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..5..12..23..solved at 32
      #|0..0..4..10..20..solved at 25
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..3..8..15..30..65..132..257..429..656..978..1367..1894..2621..3610..4776..solved at 4860
      #|0..0..2..6..12..23..52..111..226..386..600..903..1273..1774..2464..3409..4525..solved at 4546
      #|0..0..4..10..solved at 18
      #|0..0..3..8..solved at 15
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..5..11..25..54..112..204..385..698..1304..2305..3549..5527..8113..11105..15308..21085..28497..solved at 29453
      #|0..0..4..9..22..47..100..187..363..671..1272..2264..3499..5468..8035..11008..15192..20944..28331..solved at 29262
      #|0..0..5..11..25..54..112..204..385..698..1304..2304..3547..5524..8110..11102..15305..21083..28496..solved at 29465
      #|0..0..4..9..22..47..100..187..363..671..1272..2263..3497..5465..8032..11005..15189..20942..28330..solved at 29274
      #|0..0..3..7..15..33..69..solved at 107
      #|0..0..2..5..12..26..56..solved at 86
      #|0..0..4..9..solved at 18
      #|0..0..3..7..solved at 15
      #|0..0..3..7..15..31..63..114..180..279..465..712..1053..1538..solved at 1695
      #|0..0..2..5..12..24..51..97..158..252..433..671..1003..1479..solved at 1617
      #|0..0..1..solved at 5
      #|0..0..2..6..13..27..56..95..157..245..355..491..685..912..1216..1641..2116..2976..solved at 3117
      #|0..0..1..3..8..14..24..35..46..60..83..106..165..solved at 251
      #|0..0..3..7..15..30..60..106..194..349..557..899..1468..2244..3331..solved at 3636
      #|0..0..3..7..15..30..59..104..189..337..540..896..1482..2290..3425..solved at 3775
      #|0..0..2..solved at 9
      #|0..0..2..solved at 9
      #|0..0..2..5..12..23..45..76..124..228..solved at 243
      #|0..0..2..5..12..23..45..76..solved at 88
      #|0..0..5..17..35..78..solved at 90
      #|0..0..6..18..38..90..192..solved at 203
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..solved at 6
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..0..3..7..14..29..solved at 37
      #|0..0..1..5..13..solved at 20
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..2..4..solved at 9
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..2..4..8..solved at 17
      #|0..0..1..2..3..7..14..24..solved at 43
      #|0..0..2..4..8..solved at 18
      #|0..0..1..2..3..7..14..24..solved at 44
      #|0..0..2..4..6..solved at 11
      #|0..0..2..4..6..23..43..63..solved at 74
      #|0..0..1..2..3..solved at 8
      #|0..0..2..4..6..solved at 12
      #|0..0..2..4..6..20..40..60..solved at 69
      #|0..0..1..2..3..solved at 10
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..2..4..10..17..solved at 29
      #|0..0..2..4..10..17..solved at 25
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..3..7..14..30..59..109..solved at 119
      #|0..0..1..2..solved at 6
      #|0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..2..4..solved at 9
      #|0..0..1..2..solved at 9
      #|0..0..2..4..solved at 8
      #|0..0..1..2..solved at 7
      #|0..0..2..4..10..17..solved at 26
      #|0..0..2..4..solved at 9
      #|0..0..1..2..solved at 8
      #|0..0..2..4..solved at 8
      #|0..0..1..2..solved at 7
      #|0..0..2..4..10..17..solved at 23
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..3..9..21..38..solved at 46
      #|0..0..1..2..solved at 6
      #|0..0..solved at 3
      #|0..0..1..2..solved at 6
      #|0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 7
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..2..4..8..20..35..61..solved at 72
      #|0..0..1..3..7..12..21..35..49..solved at 71
      #|0..0..2..5..10..23..42..75..solved at 106
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..5..10..25..solved at 38
      #|0..0..2..4..10..20..33..52..85..125..188..291..401..567..844..1154..1596..solved at 2079
      #|0..0..1..2..6..11..18..28..38..50..69..88..111..solved at 167
      #|0..0..solved at 2
      #|0..0..1..4..solved at 8
      #|0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..2..solved at 7
      #|0..0..2..solved at 7
      #|0..0..0..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..0..1..solved at 5
      #|0..0..2..solved at 5
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..1..3..solved at 8
      #|0..0..solved at 2
      #|0..0..0..1..2..3..7..11..15..solved at 23
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..1..3..5..14..29..solved at 45
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..3..5..11..25..solved at 32
      #|0..0..1..2..4..11..19..solved at 27
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..4..solved at 9
      #|0..0..solved at 2
      #|0..0..1..2..4..13..solved at 19
      #|0..0..1..2..solved at 6
      #|0..0..1..3..solved at 7
      #|0..0..1..3..solved at 7
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..2..7..solved at 11
      #|0..0..1..4..solved at 9
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..2..4..solved at 8
      #|0..0..2..5..solved at 9
      #|0..0..1..2..4..solved at 11
      #|0..0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..5..13..solved at 18
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..3..7..12..17..22..27..32..solved at 50
      #|0..0..1..2..3..7..12..17..22..27..32..solved at 50
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..4..solved at 9
      #|0..0..4..solved at 9
      #|0..0..3..solved at 7
      #|0..0..3..solved at 7
      #|0..0..3..solved at 7
      #|0..0..2..solved at 5
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..2..4..solved at 11
      #|0..0..solved at 2
      #|0..0..0..solved at 5
      #|0..0..2..8..solved at 12
      #|0..0..1..2..4..solved at 11
      #|0..0..solved at 2
      #|0..0..0..solved at 5
      #|0..0..2..7..solved at 11
      #|0..0..1..solved at 4
      #|0..0..1..3..solved at 7
      #|0..0..1..solved at 4
      #|0..0..1..3..solved at 7
      #|0..0..1..2..4..solved at 11
      #|0..0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..3..7..solved at 12
      #|0..0..3..solved at 8
      #|0..0..2..13..solved at 30
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|0..0..1..2..3..7..12..17..22..27..32..solved at 50
      #|0..0..1..2..3..7..12..17..22..27..32..solved at 50
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..4..solved at 7
      #|0..0..1..solved at 4
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..7..solved at 10
      #|0..0..7..solved at 10
      #|0..0..7..14..solved at 18
      #|0..0..7..14..solved at 18
      #|0..0..7..14..solved at 18
      #|0..0..7..14..solved at 18
      #|0..0..6..12..30..solved at 37
      #|0..0..5..10..25..solved at 32
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..1..2..4..solved at 11
      #|0..0..0..0..1..2..3..7..solved at 14
      #|0..0..1..3..8..solved at 16
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..3..solved at 8
      #|0..0..1..solved at 4
      #|0..0..1..3..solved at 7
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..2..4..18..solved at 26
      #|0..0..0..1..3..9..28..51..81..143..212..305..solved at 326
      #|0..0..1..3..solved at 7
      #|0..0..1..solved at 4
      #|0..0..1..2..4..solved at 11
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..0..1..5..21..59..103..162..276..401..594..solved at 631
      #|0..0..2..4..solved at 8
      #|0..0..2..5..17..43..96..161..253..417..642..947..solved at 1080
      #|0..0..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..0..1..2..3..solved at 8
      #|0..0..0..1..solved at 5
      #|0..0..2..solved at 6
      #|0..0..1..2..4..10..solved at 18
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..1..solved at 6
      #|0..0..1..2..4..solved at 11
      #|0..0..1..6..23..solved at 66
      #|0..0..solved at 2
      #|0..0..2..8..28..87..265..643..1591..solved at 2760
      #|0..0..2..solved at 6
      #|0..0..1..2..4..12..22..41..72..107..176..solved at 262
      #|0..0..0..solved at 3
      #|0..0..2..4..8..solved at 16
      #|0..0..1..2..3..7..14..25..42..solved at 53
      #|0..0..1..2..3..7..13..solved at 21
      #|0..0..1..2..solved at 6
      #|0..0..1..2..4..solved at 12
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..1..2..3..4..solved at 10
      #|0..0..1..2..3..4..solved at 10
      #|0..0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..1..solved at 5
      #|0..0..1..2..4..solved at 9
      #|0..0..2..4..6..14..28..50..89..142..205..solved at 263
      #|0..0..1..3..5..10..21..39..72..125..192..solved at 247
      #|0..0..1..3..6..12..24..43..75..128..201..solved at 223
      #|0..0..2..4..6..14..27..46..80..solved at 121
      #|0..0..1..2..3..7..13..21..40..solved at 57
      #|0..0..1..3..7..14..29..51..86..solved at 103
      #|0..0..solved at 2
      #|0..0..2..5..solved at 9
      #|0..0..0..0..0..0..3..6..9..15..21..27..33..39..45..66..87..108..169..230..291..412..533..654..1017..1380..1743..2294..2845..3396..solved at 3877
      #|0..0..solved at 2
      #|0..0..3..solved at 7
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..2..4..8..solved at 17
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..3..solved at 8
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..1..2..4..solved at 9
      #|0..0..1..2..7..solved at 12
      #|0..0..solved at 2
      #|0..0..1..3..8..solved at 20
      #|0..0..0..1..4..solved at 9
      #|0..0..3..solved at 6
      #|0..0..0..2..solved at 8
      #|0..0..1..5..solved at 11
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..3..solved at 6
      #|0..0..1..3..5..7..solved at 13
      #|0..0..1..solved at 5
      #|0..0..1..solved at 5
      #|0..0..0..solved at 3
      #|0..0..1..3..5..solved at 10
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..1..2..3..solved at 8
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..5..solved at 11
      #|0..0..1..2..3..7..13..solved at 21
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..4..solved at 8
      #|0..0..0..1..solved at 5
      #|0..0..1..solved at 5
      #|0..0..0..1..3..solved at 8
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|0..0..0..2..solved at 8
      #|0..0..1..solved at 4
      #|0..0..1..3..12..solved at 19
      #|0..0..0..2..8..17..44..91..144..solved at 200
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..6..solved at 11
      #|0..0..3..6..19..35..81..136..301..496..1183..1960..solved at 2066
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..2..4..solved at 8
      #|0..0..1..3..solved at 7
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..3..solved at 7
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..1..2..solved at 6
      #|0..0..1..2..7..13..solved at 19
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..3..solved at 7
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..1..2..solved at 6
      #|0..0..1..2..7..13..solved at 19
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..0..0..solved at 4
      #|0..0..0..0..0..solved at 5
      #|0..0..solved at 2
      #|0..0..1..3..14..35..77..solved at 160
      #|0..0..1..2..11..26..55..solved at 114
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..1..2..12..solved at 29
      #|0..0..1..2..12..solved at 29
      #|0..0..1..4..solved at 16
      #|0..0..1..4..solved at 16
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..0..0..3..7..12..17..22..27..37..47..solved at 57
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..3..9..22..39..73..169..325..611..solved at 780
      #|0..0..solved at 2
      #|0..0..1..2..7..16..solved at 38
      #|0..0..1..2..5..13..30..102..solved at 137
      #|0..0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..1..3..5..solved at 10
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..3..7..13..solved at 21
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..1..5..solved at 11
      #|0..0..1..2..solved at 7
      #|0..0..0..1..2..3..solved at 8
      #|0..0..0..1..3..5..solved at 10
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..3..solved at 7
      #|0..0..1..3..solved at 7
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|Multivariate/paracompact quotations (1856):
      #|  (countably_paracompact_space : (Topology[A]) -> Bool)((top : Topology[A])) == (\226\136\128 U : ((A) -> Bool) -> Bool, COUNTABLE(U) && (\226\136\128 u : (A) -> Bool, IN(u, U) \226\134\146 open_in(top, u)) && UNIONS(U) == topspace(top) \226\134\146 (\226\136\131 V : ((A) -> Bool) -> Bool, (\226\136\128 v : (A) -> Bool, IN(v, V) \226\134\146 open_in(top, v)) && UNIONS(V) == topspace(top) && (\226\136\128 v : (A) -> Bool, IN(v, V) \226\134\146 (\226\136\131 u : (A) -> Bool, IN(u, U) && SUBSET(v, u))) && locally_finite_in(top, V)))
      #|  (U : ((A) -> Bool) -> Bool)
      #|  \226\136\128 top : Topology[A], paracompact_space(top) \226\134\146 countably_paracompact_space(top)
      #|  \226\136\128 top : Topology[A], metrizable_space(top) \226\134\146 countably_paracompact_space(top)
      #|  \226\136\128 f : (Num, A) -> Bool, (\226\136\128 n : Num, SUBSET(f(SUC(n)), f(n))) \226\134\146 (\226\136\128 m : Num, \226\136\128 n : Num, m <= n \226\134\146 SUBSET(f(n), f(m)))
      #|  !IN((y : A), UNIONS({(v : (A) -> Bool) | IN(v, (V : ((A) -> Bool) -> Bool)) && !(INTER(v, (f : (Num, A) -> Bool)((n0 : Num))) == {})}))
      #|  (n0 : Num)
      #|  UNIONS({(v : (A) -> Bool) | IN(v, (V : ((A) -> Bool) -> Bool)) && !(INTER(v, (f : (Num, A) -> Bool)((n0 : Num))) == {})})
      #|  (n0 : Num)
      #|  (y : A)
      #|  (y : A)
      #|  (\226\136\128 x : A, !IN(x, (s : (A) -> Bool))) \226\134\146 s == {}
      #|  SUBSET((f : (Num, A) -> Bool)((N : Num)), f((nv : ((A) -> Bool) -> Num)((w : (A) -> Bool))))
      #|  !(INTER((w : (A) -> Bool), (f : (Num, A) -> Bool)((N : Num))) == {})
      #|  (w : (A) -> Bool)
      #|  \226\136\128 v : (A) -> Bool, IN(v, (V : ((A) -> Bool) -> Bool)) \226\134\146 SUBSET(v, DIFF(topspace((top : Topology[A])), (f : (Num, A) -> Bool)((nv : ((A) -> Bool) -> Num)(v))))
      #|  SUBSET((f : (Num, A) -> Bool)((N : Num)), f((nv : ((A) -> Bool) -> Num)((w : (A) -> Bool))))
      #|  (w : (A) -> Bool)
      #|  (w : (A) -> Bool)
      #|  (N : Num)
      #|  (N : Num)
      #|  (nv : ((A) -> Bool) -> Num)
      #|  (x : A)
      #|  (w : (A) -> Bool)
      #|  {(v : (A) -> Bool) | IN(v, (V : ((A) -> Bool) -> Bool)) && !(INTER(v, (u : (A) -> Bool)) == {})}
      #|  FINITE({(v : (A) -> Bool) | IN(v, (V : ((A) -> Bool) -> Bool)) && IN((x : A), v)})
      #|  (u : (A) -> Bool)
      #|  (x : A)
      #|  (w : (A) -> Bool)
      #|  locally_finite_in((top : Topology[A]), (V : ((A) -> Bool) -> Bool))
      #|  IN((w : (A) -> Bool), (V : ((A) -> Bool) -> Bool))
      #|  (w : (A) -> Bool)
      #|  0
      #|  IN((x : A), topspace((top : Topology[A])))
      #|  (x : A)
      #|  \226\136\128 x : A, \226\136\131 n : Num, !IN(x, UNIONS({(v : (A) -> Bool) | IN(v, (V : ((A) -> Bool) -> Bool)) && !(INTER(v, (f : (Num, A) -> Bool)(n)) == {})}))
      #|  (x : A)
      #|  (v0 : (A) -> Bool)
      #|  (v0 : (A) -> Bool)
      #|  IN((x : A), UNIONS((V : ((A) -> Bool) -> Bool)))
      #|  (n : Num)
      #|  IN((x : A), topspace((top : Topology[A])))
      #|  (x : A)
      #|  (n : Num)
      #|  \226\136\128 x : A, \226\136\131 n : Num, !IN(x, (f : (Num, A) -> Bool)(n))
      #|  (n : Num) => UNIONS({(v : (A) -> Bool) | IN(v, (V : ((A) -> Bool) -> Bool)) && !(INTER(v, (f : (Num, A) -> Bool)(n)) == {})})
      #|  0
      #|  (v : (A) -> Bool)
      #|  IN((v : (A) -> Bool), (V : ((A) -> Bool) -> Bool))
      #|  (v : (A) -> Bool)
      #|  (nv : ((A) -> Bool) -> Num)
      #|  \226\136\131 nv : ((A) -> Bool) -> Num, \226\136\128 v : (A) -> Bool, IN(v, (V : ((A) -> Bool) -> Bool)) \226\134\146 SUBSET(v, DIFF(topspace((top : Topology[A])), (f : (Num, A) -> Bool)(nv(v))))
      #|  (V : ((A) -> Bool) -> Bool)
      #|  (m : Num)
      #|  (m : Num)
      #|  (x : A)
      #|  (x : A)
      #|  SUBSET((s : (A) -> Bool), (t : (A) -> Bool)) \226\134\146 SUBSET(DIFF(t, s), t)
      #|  IMAGE((n : Num) => DIFF(topspace((top : Topology[A])), (f : (Num, A) -> Bool)(n)), UNIV)
      #|  INTERS({(f : (Num, A) -> Bool)((n : Num)) | IN(n, UNIV)}) == {}
      #|  \226\136\128 x : A, \226\136\131 n : Num, !IN(x, (f : (Num, A) -> Bool)(n))
      #|  (f : (Num, A) -> Bool)
      #|  \226\136\128 top : Topology[A], countably_paracompact_space(top) \226\134\146 (\226\136\128 f : (Num, A) -> Bool, (\226\136\128 n : Num, closed_in(top, f(n))) && (\226\136\128 n : Num, SUBSET(f(SUC(n)), f(n))) && INTERS({f((n : Num)) | IN(n, UNIV)}) == {} \226\134\146 (\226\136\131 g : (Num, A) -> Bool, (\226\136\128 n : Num, open_in(top, g(n))) && (\226\136\128 n : Num, SUBSET(f(n), g(n))) && INTERS({g((n : Num)) | IN(n, UNIV)}) == {}))
      #|  (N : Num)
      #|  (nv : ((A) -> Bool) -> Num)((w : (A) -> Bool))
      #|  (n0 : Num)
      #|  IN((h : (A) -> Bool), (s : ((A) -> Bool) -> Bool)) \226\134\146 SUBSET(INTER((t : (A) -> Bool), INTERS(s)), h)
      #|  (H : (Num, A) -> Bool)((n0 : Num))
      #|  SUBSET((s : (A) -> Bool), (c : (A) -> Bool)) \226\134\146 INTER(s, DIFF((t : (A) -> Bool), c)) == {}
      #|  (m : Num)
      #|  (m : Num)
      #|  (s : (A) -> Bool)
      #|  IMAGE((n : Num) => INTER((u : (Num, A) -> Bool)(n), INTERS(IMAGE((H : (Num, A) -> Bool), {(i : Num) | i < n}))), {(j : Num) | j <= (n0 : Num)})
      #|  (n0 : Num)
      #|  DIFF(topspace((top : Topology[A])), closure_of(top, (H : (Num, A) -> Bool)((n0 : Num))))
      #|  (n0 : Num)
      #|  \226\136\131 n0 : Num, !IN((x : A), (g : (Num, A) -> Bool)(n0))
      #|  (x : A)
      #|  SUBSET((s : (A) -> Bool), (t : (A) -> Bool)) \226\134\146 SUBSET(INTER(s, (u : (A) -> Bool)), t)
      #|  (n : Num)
      #|  (u : (Num, A) -> Bool)((n : Num))
      #|  (n : Num)
      #|  (x : A)
      #|  (j : Num)
      #|  (j : Num)
      #|  (i : Num)
      #|  !((p : Bool) && (q : Bool)) == (p \226\134\146 !q)
      #|  IN((x : A), DIFF(topspace((top : Topology[A])), UNIONS(IMAGE((u : (Num, A) -> Bool), {(i : Num) | i <= (j : Num)}))))
      #|  (j : Num)
      #|  (n : Num)
      #|  (n : Num)
      #|  (x : A)
      #|  UNIONS(IMAGE((u : (Num, A) -> Bool), UNIV)) == topspace((top : Topology[A]))
      #|  \226\136\131 n : Num, IN((x : A), (u : (Num, A) -> Bool)(n))
      #|  (x : A)
      #|  SUBSET((s : (A) -> Bool), (t : (A) -> Bool)) \226\134\146 SUBSET(INTER(s, (u : (A) -> Bool)), t)
      #|  (n : Num)
      #|  0
      #|  (n : Num) == 0
      #|  (n : Num)
      #|  IMAGE((n : Num) => INTER((u : (Num, A) -> Bool)(n), INTERS(IMAGE((H : (Num, A) -> Bool), {(i : Num) | i < n}))), UNIV)
      #|  (n : Num)
      #|  (H : (Num, A) -> Bool)
      #|  \226\136\131 H : (Num, A) -> Bool, \226\136\128 n : Num, open_in((top : Topology[A]), H(n)) && SUBSET(DIFF(topspace(top), UNIONS(IMAGE((u : (Num, A) -> Bool), {(i : Num) | i <= n}))), H(n)) && SUBSET(closure_of(top, H(n)), (g : (Num, A) -> Bool)(n))
      #|  (g : (Num, A) -> Bool)
      #|  0
      #|  (k : Num)
      #|  UNIONS(IMAGE((u : (Num, A) -> Bool), UNIV)) == topspace((top : Topology[A]))
      #|  \226\136\131 k : Num, IN((x : A), (u : (Num, A) -> Bool)(k))
      #|  IN((x : A), topspace((top : Topology[A])))
      #|  (x : A)
      #|  SUBSET((s : ((A) -> Bool) -> Bool), (t : ((A) -> Bool) -> Bool)) \226\134\146 SUBSET(DIFF((u : (A) -> Bool), UNIONS(t)), DIFF(u, UNIONS(s)))
      #|  (n : Num) => DIFF(topspace((top : Topology[A])), UNIONS(IMAGE((u : (Num, A) -> Bool), {(i : Num) | i <= n})))
      #|  COUNTABLE(IMAGE((u : (Num, A) -> Bool), UNIV))
      #|  (u : (Num, A) -> Bool)
      #|  UNIONS((U : ((A) -> Bool) -> Bool)) == topspace((top : Topology[A]))
      #|  ({} : ((A) -> Bool) -> Bool)
      #|  (U : ((A) -> Bool) -> Bool) == {}
      #|  (U : ((A) -> Bool) -> Bool)
      #|  \226\136\128 top : Topology[A], normal_space(top) && (\226\136\128 f : (Num, A) -> Bool, (\226\136\128 n : Num, closed_in(top, f(n))) && (\226\136\128 n : Num, SUBSET(f(SUC(n)), f(n))) && INTERS({f((n : Num)) | IN(n, UNIV)}) == {} \226\134\146 (\226\136\131 g : (Num, A) -> Bool, (\226\136\128 n : Num, open_in(top, g(n))) && (\226\136\128 n : Num, SUBSET(f(n), g(n))) && INTERS({g((n : Num)) | IN(n, UNIV)}) == {})) \226\134\146 countably_paracompact_space(top)
      #|  ({} : (A) -> Bool)
      #|  ({} : (A) -> Bool)
      #|  ({} : (A) -> Bool)
      #|  \226\136\128 top : Topology[A], normal_space(top) \226\134\146 countably_paracompact_space(top) == (\226\136\128 f : (Num, A) -> Bool, (\226\136\128 n : Num, closed_in(top, f(n))) && (\226\136\128 n : Num, SUBSET(f(SUC(n)), f(n))) && INTERS({f((n : Num)) | IN(n, UNIV)}) == {} \226\134\146 (\226\136\131 g : (Num, A) -> Bool, (\226\136\128 n : Num, open_in(top, g(n))) && (\226\136\128 n : Num, SUBSET(f(n), g(n))) && INTERS({g((n : Num)) | IN(n, UNIV)}) == {}))
      #|  {INTER((s : (A) -> Bool), (v : (A) -> Bool)) | IN(v, (V : ((A) -> Bool) -> Bool))}
      #|  SUBSET((v : (A) -> Bool), (f : ((A) -> Bool, A) -> Bool)((x : (A) -> Bool)))
      #|  (x : (A) -> Bool)
      #|  (x : (A) -> Bool)
      #|  (x : (A) -> Bool)
      #|  !SUBSET((v : (A) -> Bool), DIFF(topspace((top : Topology[A])), (s : (A) -> Bool)))
      #|  (v : (A) -> Bool)
      #|  IN((x : A), (s : (A) -> Bool))
      #|  IN((x : A), (v : (A) -> Bool))
      #|  (v : (A) -> Bool)
      #|  INTER((s : (A) -> Bool), (v : (A) -> Bool))
      #|  (v : (A) -> Bool)
      #|  UNIONS((V : ((A) -> Bool) -> Bool)) == topspace((top : Topology[A]))
      #|  IN((x : A), UNIONS((V : ((A) -> Bool) -> Bool)))
      #|  IN((x : A), (s : (A) -> Bool))
      #|  IN((x : A), topspace((top : Topology[A])))
      #|  (x : A)
      #|  (v : (A) -> Bool)
      #|  {INTER((s : (A) -> Bool), v) | v : (A) -> Bool | IN(v, (V : ((A) -> Bool) -> Bool)) && !SUBSET(v, DIFF(topspace((top : Topology[A])), s))}
      #|  COUNTABLE((U : ((A) -> Bool) -> Bool))
      #|  (V : ((A) -> Bool) -> Bool)
      #|  closed_in((top : Topology[A]), (s : (A) -> Bool))
      #|  \226\136\128 u : (A) -> Bool, IN(u, (U : ((A) -> Bool) -> Bool)) \226\134\146 open_in((top : Topology[A]), (f : ((A) -> Bool, A) -> Bool)(u)) && u == INTER((s : (A) -> Bool), f(u))
      #|  (u : (A) -> Bool)
      #|  (u : (A) -> Bool)
      #|  \226\136\128 u : (A) -> Bool, IN(u, (U : ((A) -> Bool) -> Bool)) \226\134\146 SUBSET((f : ((A) -> Bool, A) -> Bool)(u), topspace((top : Topology[A])))
      #|  COUNTABLE((U : ((A) -> Bool) -> Bool))
      #|  (u : (A) -> Bool)
      #|  \226\136\128 u : (A) -> Bool, IN(u, (U : ((A) -> Bool) -> Bool)) \226\134\146 SUBSET(u, (f : ((A) -> Bool, A) -> Bool)(u))
      #|  SUBSET((s : (A) -> Bool), topspace((top : Topology[A])))
      #|  (x : (A) -> Bool)
      #|  INSERT(DIFF(topspace((top : Topology[A])), (s : (A) -> Bool)), IMAGE((f : ((A) -> Bool, A) -> Bool), (U : ((A) -> Bool) -> Bool)))
      #|  ({} : (A) -> Bool)
      #|  (u : (A) -> Bool)
      #|  IN((u : (A) -> Bool), (U : ((A) -> Bool) -> Bool))
      #|  (u : (A) -> Bool)
      #|  (f : ((A) -> Bool, A) -> Bool)
      #|  \226\136\131 f : ((A) -> Bool, A) -> Bool, \226\136\128 u : (A) -> Bool, IN(u, (U : ((A) -> Bool) -> Bool)) \226\134\146 open_in((top : Topology[A]), f(u)) && u == INTER((s : (A) -> Bool), f(u))
      #|  (U : ((A) -> Bool) -> Bool)
      #|  \226\136\128 top : Topology[A], \226\136\128 s : (A) -> Bool, countably_paracompact_space(top) && closed_in(top, s) \226\134\146 countably_paracompact_space(subtopology(top, s))
      #|  (U : (((A, B)) -> Bool) -> Bool)
      #|  (w' : (A) -> Bool)
      #|  (z : (A) -> Bool)
      #|  (u : ((A, B)) -> Bool)
      #|  \226\136\131 u' : ((A, B)) -> Bool, \226\136\131 w' : (A) -> Bool, (IN(w', (Z : ((A) -> Bool) -> Bool)) && IN(u', (Ux : (A, ((A, B)) -> Bool) -> Bool)((xw : ((A) -> Bool) -> A)(w')))) && INTER(CROSS((z : (A) -> Bool), topspace((top' : Topology[B]))), (u : ((A, B)) -> Bool)) == INTER(CROSS(w', topspace(top')), u')
      #|  (u : ((A, B)) -> Bool)
      #|  (z : (A) -> Bool)
      #|  (v : ((A, B)) -> Bool) => select((u : ((A, B)) -> Bool) => \226\136\131 w : (A) -> Bool, (IN(w, (Z : ((A) -> Bool) -> Bool)) && IN(u, (Ux : (A, ((A, B)) -> Bool) -> Bool)((xw : ((A) -> Bool) -> A)(w)))) && v == INTER(CROSS(w, topspace((top' : Topology[B]))), u))
      #|  (u : ((A, B)) -> Bool)
      #|  (z : (A) -> Bool)
      #|  INTER(CROSS((z : (A) -> Bool), topspace((top' : Topology[B]))), (u : ((A, B)) -> Bool))
      #|  (u : ((A, B)) -> Bool)
      #|  (xw : ((A) -> Bool) -> A)((z : (A) -> Bool))
      #|  IN(((a : A), (b : B)), UNIONS((Ux : (A, ((A, B)) -> Bool) -> Bool)((xw : ((A) -> Bool) -> A)((z : (A) -> Bool)))))
      #|  (z : (A) -> Bool)
      #|  IN((a : A), UNIONS((Z : ((A) -> Bool) -> Bool)))
      #|  (s : ((A, B)) -> Bool)
      #|  (b : B)
      #|  (a : A)
      #|  (u : ((A, B)) -> Bool)
      #|  (z : (A) -> Bool)
      #|  {INTER(CROSS((z : (A) -> Bool), topspace((top' : Topology[B]))), (u : ((A, B)) -> Bool)) | IN(z, (Z : ((A) -> Bool) -> Bool)) && IN(u, (Ux : (A, ((A, B)) -> Bool) -> Bool)((xw : ((A) -> Bool) -> A)(z)))}
      #|  (p : A)
      #|  (p : A)
      #|  (G : (((A, B)) -> Bool) -> Bool)
      #|  (c : (A) -> Bool)
      #|  (z : (A) -> Bool)
      #|  (z : (A) -> Bool)
      #|  \226\136\131 xw : ((A) -> Bool) -> A, \226\136\128 z : (A) -> Bool, IN(z, (Z : ((A) -> Bool) -> Bool)) \226\134\146 IN(xw(z), topspace((top : Topology[A]))) && SUBSET(z, (W : ((((A, B)) -> Bool) -> Bool, A) -> Bool)((Ux : (A, ((A, B)) -> Bool) -> Bool)(xw(z))))
      #|  (Z : ((A) -> Bool) -> Bool)
      #|  (x : A)
      #|  (x : A)
      #|  (V : (A, A) -> Bool)((x : A))
      #|  (x : A)
      #|  (y : A)
      #|  (y : A)
      #|  open_in((top : Topology[A]), (W : ((((A, B)) -> Bool) -> Bool, A) -> Bool)((Ux : (A, ((A, B)) -> Bool) -> Bool)((q : A))))
      #|  (q : A)
      #|  (x : A)
      #|  (y : A)
      #|  (y : A)
      #|  (q : A)
      #|  \226\136\128 p : A, IN(p, topspace((top : Topology[A]))) \226\134\146 SUBSET(CROSS((W : ((((A, B)) -> Bool) -> Bool, A) -> Bool)((Ux : (A, ((A, B)) -> Bool) -> Bool)(p)), topspace((top' : Topology[B]))), UNIONS(Ux(p)))
      #|  IMAGE((W : ((((A, B)) -> Bool) -> Bool, A) -> Bool), IMAGE((Ux : (A, ((A, B)) -> Bool) -> Bool), topspace((top : Topology[A]))))
      #|  COUNTABLE((U : (((A, B)) -> Bool) -> Bool))
      #|  (y : A)
      #|  (y : A)
      #|  (G : (((A, B)) -> Bool) -> Bool)
      #|  {(G : (((A, B)) -> Bool) -> Bool) | SUBSET(G, (U : (((A, B)) -> Bool) -> Bool)) && FINITE(G)}
      #|  COUNTABLE(IMAGE((Ux : (A, ((A, B)) -> Bool) -> Bool), topspace((top : Topology[A]))))
      #|  (x0 : A)
      #|  IN(((a : A), (b : B)), UNIONS((Ux : (A, ((A, B)) -> Bool) -> Bool)((x0 : A))))
      #|  (x0 : A)
      #|  (t : (A) -> Bool)
      #|  (b : B)
      #|  (a : A)
      #|  (p : A)
      #|  \226\136\128 p : A, IN(p, topspace((top : Topology[A]))) \226\134\146 SUBSET(CROSS((W : ((((A, B)) -> Bool) -> Bool, A) -> Bool)((Ux : (A, ((A, B)) -> Bool) -> Bool)(p)), topspace((top' : Topology[B]))), UNIONS(Ux(p)))
      #|  (W : ((((A, B)) -> Bool) -> Bool, A) -> Bool) == ((G : (((A, B)) -> Bool) -> Bool) => UNIONS({(V : (A, A) -> Bool)((x : A)) | IN(x, topspace((top : Topology[A]))) && (Ux : (A, ((A, B)) -> Bool) -> Bool)(x) == G}))
      #|  (Ux : (A, ((A, B)) -> Bool) -> Bool)
      #|  (V : (A, A) -> Bool)
      #|  ((x : A), (b : B))
      #|  (b : B)
      #|  (a : A)
      #|  (x : A)
      #|  \226\136\128 x : A, IN(x, topspace((top : Topology[A]))) \226\134\146 (\226\136\131 v : (A) -> Bool, \226\136\131 Ux : (((A, B)) -> Bool) -> Bool, open_in(top, v) && IN(x, v) && FINITE(Ux) && SUBSET(Ux, (U : (((A, B)) -> Bool) -> Bool)) && SUBSET(CROSS(v, topspace((top' : Topology[B]))), UNIONS(Ux)))
      #|  (U : (((A, B)) -> Bool) -> Bool)
      #|  \226\136\128 top : Topology[A], \226\136\128 top' : Topology[B], countably_paracompact_space(top) && compact_space(top') \226\134\146 countably_paracompact_space(prod_topology(top, top'))
      #|  UNIONS((Sn : (Num, (A) -> Bool) -> Bool)((n : Num)))
      #|  (top : Topology[A])
      #|  (n : Num)
      #|  (n : Num)
      #|  SUBSET(UNIONS((Sn : (Num, (A) -> Bool) -> Bool)((m : Num))), topspace((top : Topology[A])))
      #|  UNIONS((Sn : (Num, (A) -> Bool) -> Bool)((m : Num)))
      #|  (top : Topology[A])
      #|  (m : Num)
      #|  (m : Num)
      #|  (x : A)
      #|  UNIONS((Sn : (Num, (A) -> Bool) -> Bool)(0))
      #|  (top : Topology[A])
      #|  0
      #|  IN((x : A), topspace((top : Topology[A])))
      #|  IN((x : A), (C : (A) -> Bool))
      #|  (x : A)
      #|  (n : Num)
      #|  IMAGE((n : Num) => DIFF(topspace((top : Topology[A])), closure_of(top, UNIONS((Sn : (Num, (A) -> Bool) -> Bool)(n)))), UNIV)
      #|  (b : (A) -> Bool)
      #|  (m : Num)
      #|  (m : Num)
      #|  \226\136\131 m : Num, IN((b : (A) -> Bool), (Bn : (Num, (A) -> Bool) -> Bool)(m))
      #|  SUBSET(closure_of((top : Topology[A]), (b : (A) -> Bool)), (v : (A) -> Bool))
      #|  INTER(closure_of((top : Topology[A]), (b : (A) -> Bool)), (C : (A) -> Bool)) == {}
      #|  (b : (A) -> Bool)
      #|  (u : (A) -> Bool)
      #|  (x : A)
      #|  (v : (A) -> Bool)
      #|  (u : (A) -> Bool)
      #|  (x : A)
      #|  DIFF(topspace((top : Topology[A])), (C : (A) -> Bool))
      #|  regular_space((top : Topology[A]))
      #|  (x : A)
      #|  \226\136\128 x : A, IN(x, topspace((top : Topology[A]))) && !IN(x, (C : (A) -> Bool)) \226\134\146 (\226\136\131 m : Num, IN(x, UNIONS((Sn : (Num, (A) -> Bool) -> Bool)(m))))
      #|  (b : (A) -> Bool)
      #|  (n : Num)
      #|  \226\136\128 n : Num, INTER(closure_of((top : Topology[A]), UNIONS((Sn : (Num, (A) -> Bool) -> Bool)(n))), (C : (A) -> Bool)) == {}
      #|  SUBSET((Sn : (Num, (A) -> Bool) -> Bool)((n : Num)), (Bn : (Num, (A) -> Bool) -> Bool)(n))
      #|  (n : Num)
      #|  \226\136\128 n : Num, locally_finite_in((top : Topology[A]), (Sn : (Num, (A) -> Bool) -> Bool)(n))
      #|  (Sn : (Num, (A) -> Bool) -> Bool) == ((n : Num) => {(b : (A) -> Bool) | IN(b, (Bn : (Num, (A) -> Bool) -> Bool)(n)) && INTER(closure_of((top : Topology[A]), b), (C : (A) -> Bool)) == {}})
      #|  (Bn : (Num, (A) -> Bool) -> Bool)
      #|  \226\136\128 top : Topology[A], \226\136\128 C : (A) -> Bool, \226\136\128 B : ((A) -> Bool) -> Bool, regular_space(top) && closed_in(top, C) && (\226\136\128 b : (A) -> Bool, IN(b, B) \226\134\146 open_in(top, b)) && (\226\136\128 x : A, \226\136\128 u : (A) -> Bool, open_in(top, u) && IN(x, u) \226\134\146 (\226\136\131 b : (A) -> Bool, IN(b, B) && IN(x, b) && SUBSET(b, u))) && sigma_locally_finite_in(top, B) \226\134\146 gdelta_in(top, C)
      #|  (x : A)
      #|  (N : Num)
      #|  (N : Num)
      #|  abs((g : (A) -> Real)((x : A)))
      #|  (!(p : Bool) \226\134\146 false) \226\134\146 p
      #|  \226\136\128 m : Num, sum(op_dot_dot(0, m), (k : Num) => (fn_ : (Num, A) -> Real)(k, (x : A)) * pow(inv(real_of_num(2)), k + 1)) == real_of_num(0)
      #|  \226\136\128 n : Num, (fn_ : (Num, A) -> Real)(n, (x : A)) == real_of_num(0)
      #|  IN((x : A), (A : (A) -> Bool))
      #|  real_of_num(0) <= sum(op_dot_dot(0, (N : Num) + (n : Num)), (k : Num) => (fn_ : (Num, A) -> Real)(k, (x : A)) * pow(inv(real_of_num(2)), k + 1))
      #|  (k : Num) => (fn_ : (Num, A) -> Real)(k, (x : A)) * pow(inv(real_of_num(2)), k + 1)
      #|  op_dot_dot(0, (N : Num) + (n : Num))
      #|  op_dot_dot((n : Num), n)
      #|  pow(inv(real_of_num(2)), (n : Num) + 1) <= sum(op_dot_dot(0, (N : Num) + n), (k : Num) => (fn_ : (Num, A) -> Real)(k, (x : A)) * pow(inv(real_of_num(2)), k + 1))
      #|  (x : A)
      #|  (N : Num) + (n : Num)
      #|  (N : Num)
      #|  pow(inv(real_of_num(2)), (n : Num) + 1)
      #|  (fn_ : (Num, A) -> Real)((n : Num), (x : A)) == real_of_num(1)
      #|  (!(p : Bool) \226\134\146 false) \226\134\146 p
      #|  (n : Num)
      #|  (x : A)
      #|  real_of_num(1) < (g : (A) -> Real)((x : A))
      #|  (N : Num)
      #|  (x : A)
      #|  (N : Num)
      #|  (N : Num)
      #|  (g : (A) -> Real)((x : A)) - real_of_num(1)
      #|  (g : (A) -> Real)((x : A)) < real_of_num(0)
      #|  (N : Num)
      #|  (x : A)
      #|  (N : Num)
      #|  (N : Num)
      #|  -(g : (A) -> Real)((x : A))
      #|  real_of_num(0) <= (b : Real) \226\134\146 real_of_num(1) - b <= real_of_num(1)
      #|  real_of_num(1) - inv(real_of_num(2)) == inv(real_of_num(2))
      #|  (m : Num)
      #|  0
      #|  inv(real_of_num(2))
      #|  sum(op_dot_dot(0, (m : Num)), (k : Num) => pow(inv(real_of_num(2)), k + 1))
      #|  \226\136\128 m : Num, real_of_num(0) <= sum(op_dot_dot(0, m), (k : Num) => (fn_ : (Num, A) -> Real)(k, (x : A)) * pow(inv(real_of_num(2)), k + 1)) && sum(op_dot_dot(0, m), (k : Num) => fn_(k, x) * pow(inv(real_of_num(2)), k + 1)) <= real_of_num(1)
      #|  (x : A)
      #|  (g : (A) -> Real)
      #|  (m : Num)
      #|  (a : Real) <= (b : Real) && real_of_num(0) <= (c : Real) \226\134\146 a - c <= b
      #|  real_of_num(1) - inv(real_of_num(2)) == inv(real_of_num(2))
      #|  (nn : Num)
      #|  SUC((m : Num))
      #|  inv(real_of_num(2))
      #|  pow(inv(real_of_num(2)), (m : Num))
      #|  sum(op_dot_dot((m : Num) + 1, (nn : Num)), (k : Num) => pow(inv(real_of_num(2)), k + 1))
      #|  (a : Real) - (b : Real) == (c : Real) && real_of_num(0) <= c \226\134\146 abs(a - b) <= c
      #|  sum(op_dot_dot((m : Num) + 1, (nn : Num)), (k : Num) => (fn_ : (Num, A) -> Real)(k, (x : A)) * pow(inv(real_of_num(2)), k + 1))
      #|  real_of_num(0) <= sum(op_dot_dot((m : Num) + 1, (nn : Num)), (k : Num) => (fn_ : (Num, A) -> Real)(k, (x : A)) * pow(inv(real_of_num(2)), k + 1))
      #|  (nn : Num)
      #|  (m : Num)
      #|  0
      #|  (k : Num) => (fn_ : (Num, A) -> Real)(k, (x : A)) * pow(inv(real_of_num(2)), k + 1)
      #|  sum(op_dot_dot(0, (nn : Num)), (k : Num) => (fn_ : (Num, A) -> Real)(k, (x : A)) * pow(inv(real_of_num(2)), k + 1)) - sum(op_dot_dot(0, (m : Num)), (k : Num) => fn_(k, x) * pow(inv(real_of_num(2)), k + 1)) == sum(op_dot_dot(m + 1, nn), (k : Num) => fn_(k, x) * pow(inv(real_of_num(2)), k + 1))
      #|  (nn : Num)
      #|  (m : Num)
      #|  (N : Num)
      #|  (e : Real)
      #|  inv(real_of_num(2))
      #|  (e : Real)
      #|  (g : (A) -> Real)
      #|  \226\136\131 g : (A) -> Real, continuous_map(((top : Topology[A]), euclideanreal), g) && (\226\136\128 e : Real, real_of_num(0) < e \226\134\146 eventually((n : Num) => \226\136\128 x : A, IN(x, topspace(top)) \226\134\146 abs(g(x) - sum(op_dot_dot(0, n), (k : Num) => (fn_ : (Num, A) -> Real)(k, x) * pow(inv(real_of_num(2)), k + 1))) < e, sequentially))
      #|  (n : Num) => (x : A) => sum(op_dot_dot(0, n), (k : Num) => (fn_ : (Num, A) -> Real)(k, x) * pow(inv(real_of_num(2)), k + 1))
      #|  real_euclidean_metric
      #|  (top : Topology[A])
      #|  \226\136\128 n : Num, continuous_map(((top : Topology[A]), euclideanreal), (x : A) => sum(op_dot_dot(0, n), (k : Num) => (fn_ : (Num, A) -> Real)(k, x) * pow(inv(real_of_num(2)), k + 1)))
      #|  continuous_map(((top : Topology[A]), subtopology(euclideanreal, real_interval([(real_of_num(0), real_of_num(1))]))), (fn_ : (Num, A) -> Real)((n : Num)))
      #|  continuous_map(((top : Topology[A]), subtopology(euclideanreal, real_interval([(real_of_num(0), real_of_num(1))]))), (fn_ : (Num, A) -> Real)((n : Num)))
      #|  (\226\136\128 n : Num, continuous_map(((top : Topology[A]), euclideanreal), (fn_ : (Num, A) -> Real)(n))) && (\226\136\128 n : Num, \226\136\128 x : A, IN(x, topspace(top)) \226\134\146 real_of_num(0) <= fn_(n, x) && fn_(n, x) <= real_of_num(1))
      #|  (fn_ : (Num, A) -> Real)
      #|  real_of_num(1)
      #|  real_of_num(0)
      #|  DIFF(topspace((top : Topology[A])), (U : (Num, A) -> Bool)((n : Num)))
      #|  (A : (A) -> Bool)
      #|  (top : Topology[A])
      #|  \226\136\128 n : Num, \226\136\131 fn_ : (A) -> Real, continuous_map(((top : Topology[A]), subtopology(euclideanreal, real_interval([(real_of_num(0), real_of_num(1))]))), fn_) && (\226\136\128 x : A, IN(x, (A : (A) -> Bool)) \226\134\146 fn_(x) == real_of_num(0)) && (\226\136\128 x : A, IN(x, DIFF(topspace(top), (U : (Num, A) -> Bool)(n))) \226\134\146 fn_(x) == real_of_num(1))
      #|  \226\136\128 n : Num, SUBSET((A : (A) -> Bool), (U : (Num, A) -> Bool)(n))
      #|  {(U : (Num, A) -> Bool)((n : Num)) | IN(n, UNIV)} == INSERT(topspace((top : Topology[A])), (u : ((A) -> Bool) -> Bool))
      #|  (A : (A) -> Bool) == INTERS({(U : (Num, A) -> Bool)((n : Num)) | IN(n, UNIV)})
      #|  IN((U : (Num, A) -> Bool)((n : Num)), INSERT(topspace((top : Topology[A])), (u : ((A) -> Bool) -> Bool)))
      #|  \226\136\128 n : Num, open_in((top : Topology[A]), (U : (Num, A) -> Bool)(n))
      #|  (U : (Num, A) -> Bool)
      #|  INSERT(topspace((top : Topology[A])), (u : ((A) -> Bool) -> Bool))
      #|  (u : ((A) -> Bool) -> Bool)
      #|  gdelta_in((top : Topology[A]), (A : (A) -> Bool))
      #|  \226\136\128 top : Topology[A], \226\136\128 A : (A) -> Bool, normal_space(top) && closed_in(top, A) && gdelta_in(top, A) \226\134\146 (\226\136\131 f : (A) -> Real, continuous_map((top, euclideanreal), f) && (\226\136\128 x : A, IN(x, topspace(top)) \226\134\146 real_of_num(0) <= f(x) && f(x) <= real_of_num(1)) && (\226\136\128 x : A, IN(x, topspace(top)) \226\134\146 (f(x) == real_of_num(0)) == IN(x, A)))
      #|  (b : (A) -> Bool)
      #|  (m : Num)
      #|  UNIONS({(b' : (A) -> Bool) | IN(b', (Bn : (Num, (A) -> Bool) -> Bool)((m : Num))) && SUBSET(closure_of((top : Topology[A]), b'), (W : (A) -> Bool))})
      #|  (p : Num)
      #|  (p : Num)
      #|  (t : ((A) -> Bool) -> Bool)
      #|  IN((b : (A) -> Bool), (B : ((A) -> Bool) -> Bool))
      #|  (m : Num)
      #|  \226\136\131 m : Num, IN((b : (A) -> Bool), (Bn : (Num, (A) -> Bool) -> Bool)(m))
      #|  (u : (A) -> Bool)
      #|  (v : (A) -> Bool)
      #|  SUBSET(closure_of((top : Topology[A]), (b : (A) -> Bool)), (W : (A) -> Bool))
      #|  (b : (A) -> Bool)
      #|  \226\136\131 b : (A) -> Bool, IN(b, (B : ((A) -> Bool) -> Bool)) && IN((x : A), b) && SUBSET(b, (u : (A) -> Bool))
      #|  (v : (A) -> Bool)
      #|  (u : (A) -> Bool)
      #|  (x : A)
      #|  (W : (A) -> Bool)
      #|  regular_space((top : Topology[A]))
      #|  (x : A)
      #|  (Bn : (Num, (A) -> Bool) -> Bool)((n : Num))
      #|  \226\136\128 n : Num, locally_finite_in((top : Topology[A]), {(b : (A) -> Bool) | IN(b, (Bn : (Num, (A) -> Bool) -> Bool)(n)) && SUBSET(closure_of(top, b), (W : (A) -> Bool))})
      #|  (n : Num) => UNIONS({(b : (A) -> Bool) | IN(b, (Bn : (Num, (A) -> Bool) -> Bool)(n)) && SUBSET(closure_of((top : Topology[A]), b), (W : (A) -> Bool))})
      #|  (n : Num)
      #|  (Bn : (Num, (A) -> Bool) -> Bool)((n : Num))
      #|  \226\136\128 n : Num, \226\136\128 b : (A) -> Bool, IN(b, (Bn : (Num, (A) -> Bool) -> Bool)(n)) \226\134\146 open_in((top : Topology[A]), b)
      #|  (Bn : (Num, (A) -> Bool) -> Bool)
      #|  \226\136\128 top : Topology[A], \226\136\128 B : ((A) -> Bool) -> Bool, \226\136\128 W : (A) -> Bool, regular_space(top) && open_in(top, W) && (\226\136\128 b : (A) -> Bool, IN(b, B) \226\134\146 open_in(top, b)) && (\226\136\128 x : A, \226\136\128 u : (A) -> Bool, open_in(top, u) && IN(x, u) \226\134\146 (\226\136\131 b : (A) -> Bool, IN(b, B) && IN(x, b) && SUBSET(b, u))) && sigma_locally_finite_in(top, B) \226\134\146 (\226\136\131 En : (Num, A) -> Bool, (\226\136\128 n : Num, open_in(top, En(n))) && (\226\136\128 n : Num, SUBSET(closure_of(top, En(n)), W)) && SUBSET(W, UNIONS({En((n : Num)) | IN(n, UNIV)})))
      #|  (V : (Num, A) -> Bool)((p : Num))
      #|  (top : Topology[A])
      #|  (p : Num)
      #|  \226\136\128 k : Num, IN(k, op_dot_dot(0, (m : Num))) \226\134\146 !IN((x : A), closure_of((top : Topology[A]), (V : (Num, A) -> Bool)(k)))
      #|  (U : (Num, A) -> Bool)((m : Num))
      #|  (top : Topology[A])
      #|  (m : Num)
      #|  (p : Num)
      #|  (m : Num)
      #|  (k : Num)
      #|  \226\136\131 k' : Num, closure_of((top : Topology[A]), (U : (Num, A) -> Bool)((k : Num))) == closure_of(top, U(k')) && IN(k', op_dot_dot(0, (p : Num)))
      #|  closure_of((top : Topology[A]), (U : (Num, A) -> Bool)((k : Num)))
      #|  (k : Num)
      #|  IN((x : A), (V' : (Num, A) -> Bool)((p : Num)))
      #|  IN((x : A), (V : (Num, A) -> Bool)((p : Num))) && (\226\136\128 k : Num, IN(k, op_dot_dot(0, p)) \226\134\146 !IN(x, closure_of((top : Topology[A]), (U : (Num, A) -> Bool)(k))))
      #|  (k : Num)
      #|  \226\136\131 k' : Num, closure_of((top : Topology[A]), (V : (Num, A) -> Bool)((k : Num))) == closure_of(top, V(k')) && IN(k', op_dot_dot(0, (m : Num)))
      #|  closure_of((top : Topology[A]), (V : (Num, A) -> Bool)((k : Num)))
      #|  (k : Num)
      #|  IN((x : A), (U' : (Num, A) -> Bool)((m : Num)))
      #|  IN((x : A), (U : (Num, A) -> Bool)((m : Num))) && (\226\136\128 k : Num, IN(k, op_dot_dot(0, m)) \226\134\146 !IN(x, closure_of((top : Topology[A]), (V : (Num, A) -> Bool)(k))))
      #|  (p : Num)
      #|  (sv : (A) -> Bool)
      #|  (m : Num)
      #|  (su : (A) -> Bool)
      #|  (x : A)
      #|  DISJOINT((s : (A) -> Bool), (t : (A) -> Bool)) == (\226\136\128 x : A, IN(x, s) \226\134\146 !IN(x, t))
      #|  (x : A)
      #|  (k : Num)
      #|  \226\136\128 n : Num, SUBSET(closure_of((top : Topology[A]), (U : (Num, A) -> Bool)(n)), DIFF(topspace(top), (t : (A) -> Bool)))
      #|  (k : Num)
      #|  (c : (A) -> Bool)
      #|  (m : Num)
      #|  (V' : (Num, A) -> Bool)((m : Num))
      #|  (m : Num)
      #|  (sv : (A) -> Bool)
      #|  IN((x : A), topspace((top : Topology[A])))
      #|  IN((x : A), DIFF(topspace((top : Topology[A])), (s : (A) -> Bool)))
      #|  IN((x : A), UNIONS({(V : (Num, A) -> Bool)((n : Num)) | IN(n, UNIV)}))
      #|  (x : A)
      #|  (x : A)
      #|  (k : Num)
      #|  \226\136\128 n : Num, SUBSET(closure_of((top : Topology[A]), (V : (Num, A) -> Bool)(n)), DIFF(topspace(top), (s : (A) -> Bool)))
      #|  (k : Num)
      #|  (c : (A) -> Bool)
      #|  (m : Num)
      #|  (U' : (Num, A) -> Bool)((m : Num))
      #|  (m : Num)
      #|  (su : (A) -> Bool)
      #|  IN((x : A), topspace((top : Topology[A])))
      #|  IN((x : A), DIFF(topspace((top : Topology[A])), (t : (A) -> Bool)))
      #|  IN((x : A), UNIONS({(U : (Num, A) -> Bool)((n : Num)) | IN(n, UNIV)}))
      #|  (x : A)
      #|  \226\136\128 n : Num, open_in((top : Topology[A]), (V' : (Num, A) -> Bool)(n))
      #|  \226\136\128 n : Num, open_in((top : Topology[A]), (U' : (Num, A) -> Bool)(n))
      #|  UNIONS({(V' : (Num, A) -> Bool)((n : Num)) | IN(n, UNIV)})
      #|  UNIONS({(U' : (Num, A) -> Bool)((n : Num)) | IN(n, UNIV)})
      #|  (V' : (Num, A) -> Bool) == ((n : Num) => DIFF((V : (Num, A) -> Bool)(n), UNIONS(IMAGE((k : Num) => closure_of((top : Topology[A]), (U : (Num, A) -> Bool)(k)), op_dot_dot(0, n)))))
      #|  (U' : (Num, A) -> Bool) == ((n : Num) => DIFF((U : (Num, A) -> Bool)(n), UNIONS(IMAGE((k : Num) => closure_of((top : Topology[A]), (V : (Num, A) -> Bool)(k)), op_dot_dot(0, n)))))
      #|  (V : (Num, A) -> Bool)
      #|  SUBSET((t : (A) -> Bool), (u : (A) -> Bool)) && DISJOINT((s : (A) -> Bool), t) \226\134\146 SUBSET(t, DIFF(u, s))
      #|  DIFF(topspace((top : Topology[A])), (s : (A) -> Bool))
      #|  (B : ((A) -> Bool) -> Bool)
      #|  (top : Topology[A])
      #|  (U : (Num, A) -> Bool)
      #|  SUBSET((s : (A) -> Bool), (u : (A) -> Bool)) && DISJOINT(s, (t : (A) -> Bool)) \226\134\146 SUBSET(s, DIFF(u, t))
      #|  DIFF(topspace((top : Topology[A])), (t : (A) -> Bool))
      #|  (B : ((A) -> Bool) -> Bool)
      #|  (top : Topology[A])
      #|  (t : (A) -> Bool)
      #|  (s : (A) -> Bool)
      #|  \226\136\128 top : Topology[A], \226\136\128 B : ((A) -> Bool) -> Bool, regular_space(top) && (\226\136\128 b : (A) -> Bool, IN(b, B) \226\134\146 open_in(top, b)) && (\226\136\128 x : A, \226\136\128 u : (A) -> Bool, open_in(top, u) && IN(x, u) \226\134\146 (\226\136\131 b : (A) -> Bool, IN(b, B) && IN(x, b) && SUBSET(b, u))) && sigma_locally_finite_in(top, B) \226\134\146 normal_space(top)
      #|  (n : Num)
      #|  (En : (Num, A) -> Bool)((m : Num))
      #|  (top : Topology[A])
      #|  (m : Num)
      #|  SUBSET(DIFF(topspace((top : Topology[A])), (s : (A) -> Bool)), UNIONS({(En : (Num, A) -> Bool)((n : Num)) | IN(n, UNIV)}))
      #|  IN((x : A), UNIONS({(En : (Num, A) -> Bool)((n : Num)) | IN(n, UNIV)}))
      #|  \226\136\131 m : Num, IN((x : A), (En : (Num, A) -> Bool)(m))
      #|  (!(p : Bool) \226\134\146 false) \226\134\146 p
      #|  0
      #|  IN((x : A), topspace((top : Topology[A])))
      #|  (n : Num)
      #|  (n : Num)
      #|  (x : A)
      #|  (s : (A) -> Bool) == INTERS({DIFF(topspace((top : Topology[A])), closure_of(top, (En : (Num, A) -> Bool)((n : Num)))) | IN(n, UNIV)})
      #|  (En : (Num, A) -> Bool)
      #|  DIFF(topspace((top : Topology[A])), (s : (A) -> Bool))
      #|  (B : ((A) -> Bool) -> Bool)
      #|  (top : Topology[A])
      #|  \226\136\128 top : Topology[A], \226\136\128 B : ((A) -> Bool) -> Bool, \226\136\128 s : (A) -> Bool, regular_space(top) && (\226\136\128 b : (A) -> Bool, IN(b, B) \226\134\146 open_in(top, b)) && (\226\136\128 x : A, \226\136\128 u : (A) -> Bool, open_in(top, u) && IN(x, u) \226\134\146 (\226\136\131 b : (A) -> Bool, IN(b, B) && IN(x, b) && SUBSET(b, u))) && sigma_locally_finite_in(top, B) && closed_in(top, s) \226\134\146 gdelta_in(top, s)
      #|  (M : Num) + (n0 : Num)
      #|  (x : A)
      #|  (M : Num) + (n0 : Num)
      #|  (M : Num)
      #|  inv(pow(real_of_num(2), (n0 : Num) + 1))
      #|  !((g : (A) -> Real)((x : A)) <= real_of_num(0))
      #|  (j : Num)
      #|  sum({(n0 : Num)}, (k : Num) => (h : (Num, A) -> Real)(k, (x : A)) * inv(pow(real_of_num(2), k + 1)))
      #|  (n : Num)
      #|  \226\136\128 n : Num, (n0 : Num) <= n \226\134\146 inv(pow(real_of_num(2), n0 + 1)) <= sum(op_dot_dot(0, n), (k : Num) => (h : (Num, A) -> Real)(k, (x : A)) * inv(pow(real_of_num(2), k + 1)))
      #|  (x : A)
      #|  (n0 : Num)
      #|  (h : (Num, A) -> Real)((n0 : Num), (x : A)) == real_of_num(1)
      #|  \226\136\131 n0 : Num, !IN((x : A), (c : (Num, A) -> Bool)(n0))
      #|  (x : A)
      #|  (x : A)
      #|  (M : Num)
      #|  (M : Num)
      #|  abs((g : (A) -> Real)((x : A)))
      #|  !(real_of_num(0) < abs((g : (A) -> Real)((x : A))))
      #|  (h : (Num, A) -> Real)((i : Num), (x : A)) == real_of_num(0)
      #|  (i : Num)
      #|  \226\136\128 n : Num, sum(op_dot_dot(0, n), (k : Num) => (h : (Num, A) -> Real)(k, (x : A)) * inv(pow(real_of_num(2), k + 1))) == real_of_num(0)
      #|  IN((x : A), topspace((top : Topology[A])))
      #|  (x : A)
      #|  real_of_num(0) <= (y : Real) \226\134\146 real_of_num(1) - y <= real_of_num(1)
      #|  ((k : Num) => pow(inv(real_of_num(2)), k + 1)) == ((k : Num) => pow(inv(real_of_num(2)), k) - pow(inv(real_of_num(2)), k + 1))
      #|  (i : Num)
      #|  sum(op_dot_dot(0, (M : Num)), (k : Num) => pow(inv(real_of_num(2)), k + 1))
      #|  sum(op_dot_dot(0, (M : Num)), (k : Num) => (h : (Num, A) -> Real)(k, (x : A)) * inv(pow(real_of_num(2), k + 1))) <= real_of_num(1)
      #|  (x : A)
      #|  (M : Num)
      #|  (M : Num)
      #|  (g : (A) -> Real)((x : A)) - real_of_num(1)
      #|  !(real_of_num(1) < (g : (A) -> Real)((x : A)))
      #|  (i : Num)
      #|  real_of_num(0) <= sum(op_dot_dot(0, (M : Num)), (k : Num) => (h : (Num, A) -> Real)(k, (x : A)) * inv(pow(real_of_num(2), k + 1)))
      #|  (x : A)
      #|  (M : Num)
      #|  (M : Num)
      #|  -(g : (A) -> Real)((x : A))
      #|  !((g : (A) -> Real)((x : A)) < real_of_num(0))
      #|  (x : A)
      #|  (g : (A) -> Real)
      #|  (g : (A) -> Real)
      #|  (k : Num)
      #|  sum(op_dot_dot((m' : Num) + 1, (q : Num)), (k : Num) => pow(inv(real_of_num(2)), k + 1))
      #|  pow(inv(real_of_num(2)), (m' : Num) + 1)
      #|  pow(inv(real_of_num(2)), (N : Num))
      #|  real_of_num(0) <= sum(op_dot_dot((m' : Num) + 1, (q : Num)), (k : Num) => (h : (Num, A) -> Real)(k, (y : A)) * inv(pow(real_of_num(2), k + 1)))
      #|  (a : Real) + (b : Real) == (c : Real) \226\134\146 c - a == b
      #|  sum(op_dot_dot(0, (q : Num)), (k : Num) => (h : (Num, A) -> Real)(k, (y : A)) * inv(pow(real_of_num(2), k + 1))) - sum(op_dot_dot(0, (m' : Num)), (k : Num) => h(k, y) * inv(pow(real_of_num(2), k + 1))) == sum(op_dot_dot(m' + 1, q), (k : Num) => h(k, y) * inv(pow(real_of_num(2), k + 1)))
      #|  (y : A)
      #|  (q : Num)
      #|  (m' : Num)
      #|  real_of_num(0) <= (y : Real) \226\134\146 (x : Real) - y <= x
      #|  ((k : Num) => pow(inv(real_of_num(2)), k + 1)) == ((k : Num) => pow(inv(real_of_num(2)), k) - pow(inv(real_of_num(2)), k + 1))
      #|  \226\136\128 a : Num, \226\136\128 b : Num, sum(op_dot_dot(a, b), (k : Num) => pow(inv(real_of_num(2)), k + 1)) <= pow(inv(real_of_num(2)), a)
      #|  (N : Num)
      #|  (N : Num)
      #|  (e : Real)
      #|  inv(real_of_num(2))
      #|  (e : Real)
      #|  0
      #|  (n : Num) => (x : A) => sum(op_dot_dot(0, n), (k : Num) => (h : (Num, A) -> Real)(k, x) * inv(pow(real_of_num(2), k + 1)))
      #|  real_euclidean_metric
      #|  (top : Topology[A])
      #|  IN((f : (A) -> Real)((y : A)), real_interval([(real_of_num(0), real_of_num(1))]))
      #|  (y : A)
      #|  (f : (A) -> Real)
      #|  (f : (A) -> Real)
      #|  real_of_num(1)
      #|  real_of_num(0)
      #|  DIFF(topspace((top : Topology[A])), (c : (Num, A) -> Bool)((n : Num)))
      #|  (s : (A) -> Bool)
      #|  (top : Topology[A])
      #|  (n : Num)
      #|  \226\136\128 n : Num, \226\136\131 f : (A) -> Real, continuous_map(((top : Topology[A]), euclideanreal), f) && (\226\136\128 x : A, IN(x, topspace(top)) \226\134\146 real_of_num(0) <= f(x) && f(x) <= real_of_num(1)) && (\226\136\128 x : A, IN(x, (s : (A) -> Bool)) \226\134\146 f(x) == real_of_num(0)) && (\226\136\128 x : A, IN(x, DIFF(topspace(top), (c : (Num, A) -> Bool)(n))) \226\134\146 f(x) == real_of_num(1))
      #|  \226\136\131 h : (Num, A) -> Real, (\226\136\128 n : Num, continuous_map(((top : Topology[A]), euclideanreal), h(n))) && (\226\136\128 n : Num, \226\136\128 x : A, IN(x, topspace(top)) \226\134\146 real_of_num(0) <= h(n, x) && h(n, x) <= real_of_num(1)) && (\226\136\128 n : Num, \226\136\128 x : A, IN(x, (s : (A) -> Bool)) \226\134\146 h(n, x) == real_of_num(0)) && (\226\136\128 n : Num, \226\136\128 x : A, IN(x, DIFF(topspace(top), (c : (Num, A) -> Bool)(n))) \226\134\146 h(n, x) == real_of_num(1))
      #|  \226\136\128 n : Num, SUBSET((s : (A) -> Bool), (c : (Num, A) -> Bool)(n))
      #|  SUBSET((s : (A) -> Bool), topspace((top : Topology[A])))
      #|  (c : (Num, A) -> Bool)
      #|  \226\136\128 top : Topology[A], \226\136\128 s : (A) -> Bool, normal_space(top) && closed_in(top, s) && gdelta_in(top, s) \226\134\146 (\226\136\131 f : (A) -> Real, continuous_map((top, euclideanreal), f) && (\226\136\128 x : A, IN(x, topspace(top)) \226\134\146 real_of_num(0) <= f(x) && f(x) <= real_of_num(1)) && (\226\136\128 x : A, IN(x, s) \226\134\146 f(x) == real_of_num(0)) && (\226\136\128 x : A, IN(x, DIFF(topspace(top), s)) \226\134\146 real_of_num(0) < f(x)))
      #|  real_of_num(0) <= (x : Real) \226\134\146 abs(x) == x
      #|  !(real_of_num(0) < abs((x : Real))) \226\134\146 x == real_of_num(0)
      #|  (t' : Real)
      #|  (d : Real) - abs((t0 : Real) - (a : Real))
      #|  (t0 : Real)
      #|  \226\136\128 a : Real, \226\136\128 d : Real, real_of_num(0) < d \226\134\146 real_open({(t : Real) | abs(t - a) < d})
      #|  mdist(metric((topspace((top : Topology[A])), (d : ((A, A)) -> Real)))) == d
      #|  mspace(metric((topspace((top : Topology[A])), (d : ((A, A)) -> Real)))) == topspace(top)
      #|  SUBSET(mball(metric((topspace((top : Topology[A])), (d : ((A, A)) -> Real))), ((x : A), (r : Real))), (u : (A) -> Bool))
      #|  (z : A)
      #|  (x : A)
      #|  \226\136\128 a : A, IN(a, topspace((top : Topology[A]))) \226\134\146 (d : ((A, A)) -> Real)((a, a)) == real_of_num(0)
      #|  \226\136\128 x : A, \226\136\128 r : Real, IN(x, topspace((top : Topology[A]))) && real_of_num(0) < r \226\134\146 open_in(top, {(y : A) | IN(y, topspace(top)) && (d : ((A, A)) -> Real)((x, y)) < r})
      #|  {(y : A) | IN(y, topspace((top : Topology[A]))) && (d : ((A, A)) -> Real)(((x : A), y)) < (r : Real)}
      #|  (r : Real)
      #|  (x : A)
      #|  \226\136\128 x : A, IN(x, (u : (A) -> Bool)) \226\134\146 (\226\136\131 r : Real, real_of_num(0) < r && SUBSET(mball(metric((topspace((top : Topology[A])), (d : ((A, A)) -> Real))), (x, r)), u))
      #|  IN((x : A), topspace((top : Topology[A])))
      #|  (x : A)
      #|  mspace(metric((topspace((top : Topology[A])), (d : ((A, A)) -> Real)))) == topspace(top)
      #|  open_in(mtopology(metric((topspace((top : Topology[A])), (d : ((A, A)) -> Real)))), (u : (A) -> Bool))
      #|  SUBSET((u : (A) -> Bool), topspace((top : Topology[A]))) && (\226\136\128 x : A, IN(x, u) \226\134\146 (\226\136\131 r : Real, real_of_num(0) < r && SUBSET(mball(metric((topspace(top), (d : ((A, A)) -> Real))), (x, r)), u)))
      #|  (b0 : (A) -> Bool)
      #|  (n0 : Num)
      #|  (b' : (A) -> Bool)
      #|  (n' : Num)
      #|  abs((g : ((A) -> Bool, A) -> Real)((b' : (A) -> Bool), (x : A)) * inv(real_of_num(SUC((n' : Num)))) - g(b', (y : A)) * inv(real_of_num(SUC(n'))))
      #|  (y : A)
      #|  (x : A)
      #|  \226\136\128 x : A, \226\136\128 y : A, \226\136\128 z : Real, IN(x, topspace((top : Topology[A]))) && IN(y, topspace(top)) && IN(z, {abs((g : ((A) -> Bool, A) -> Real)(b, x) * inv(real_of_num(SUC(n))) - g(b, y) * inv(real_of_num(SUC(n)))) | n : Num, b : (A) -> Bool | IN(b, (Bn : (Num, (A) -> Bool) -> Bool)(n))}) \226\134\146 z <= real_of_num(1)
      #|  (b' : (A) -> Bool)
      #|  (n' : Num)
      #|  (w : Real)
      #|  real_of_num(1)
      #|  abs((g : ((A) -> Bool, A) -> Real)((b0 : (A) -> Bool), (x : A)) * inv(real_of_num(SUC((n0 : Num)))) - g(b0, (y : A)) * inv(real_of_num(SUC(n0))))
      #|  sup({abs((g : ((A) -> Bool, A) -> Real)(b, (x : A)) * inv(real_of_num(SUC(n))) - g(b, (y : A)) * inv(real_of_num(SUC(n)))) | n : Num, b : (A) -> Bool | IN(b, (Bn : (Num, (A) -> Bool) -> Bool)(n))}) < g((b0 : (A) -> Bool), x) * inv(real_of_num(SUC((n0 : Num))))
      #|  false
      #|  (y : A)
      #|  \226\136\128 x : A, IN(x, topspace((top : Topology[A]))) && !IN(x, (b0 : (A) -> Bool)) \226\134\146 (g : ((A) -> Bool, A) -> Real)(b0, x) == real_of_num(0)
      #|  (g : ((A) -> Bool, A) -> Real)((b0 : (A) -> Bool), (y : A)) == real_of_num(0)
      #|  IN((y : A), (b0 : (A) -> Bool))
      #|  (y : A)
      #|  (g : ((A) -> Bool, A) -> Real)((b0 : (A) -> Bool), (x : A)) * inv(real_of_num(SUC((n0 : Num))))
      #|  real_of_num(0) < (g : ((A) -> Bool, A) -> Real)((b0 : (A) -> Bool), (x : A))
      #|  (b0 : (A) -> Bool)
      #|  \226\136\128 b : (A) -> Bool, IN(b, (B : ((A) -> Bool) -> Bool)) \226\134\146 continuous_map(((top : Topology[A]), euclideanreal), (g : ((A) -> Bool, A) -> Real)(b)) && (\226\136\128 x : A, IN(x, topspace(top)) \226\134\146 real_of_num(0) <= g(b, x) && g(b, x) <= real_of_num(1)) && (\226\136\128 x : A, IN(x, topspace(top)) && !IN(x, b) \226\134\146 g(b, x) == real_of_num(0)) && (\226\136\128 x : A, IN(x, b) \226\134\146 real_of_num(0) < g(b, x))
      #|  (\226\136\128 x : A, IN(x, topspace((top : Topology[A]))) && !IN(x, (b0 : (A) -> Bool)) \226\134\146 (g : ((A) -> Bool, A) -> Real)(b0, x) == real_of_num(0)) && (\226\136\128 x : A, IN(x, b0) \226\134\146 real_of_num(0) < g(b0, x))
      #|  (mm : Num)
      #|  (mm : Num)
      #|  (s : ((A) -> Bool) -> Bool)
      #|  (B : ((A) -> Bool) -> Bool) == UNIONS({(Bn : (Num, (A) -> Bool) -> Bool)((n : Num)) | IN(n, UNIV)})
      #|  IN((b0 : (A) -> Bool), (B : ((A) -> Bool) -> Bool))
      #|  \226\136\131 n0 : Num, IN((b0 : (A) -> Bool), (Bn : (Num, (A) -> Bool) -> Bool)(n0))
      #|  (b0 : (A) -> Bool)
      #|  (u : (A) -> Bool)
      #|  (x : A)
      #|  \226\136\128 x : A, \226\136\128 u : (A) -> Bool, open_in((top : Topology[A]), u) && IN(x, u) \226\134\146 (\226\136\131 b : (A) -> Bool, IN(b, (B : ((A) -> Bool) -> Bool)) && IN(x, b) && SUBSET(b, u))
      #|  IN((x : A), topspace((top : Topology[A])))
      #|  (x : A)
      #|  (u : (A) -> Bool)
      #|  \226\136\128 z : A, IN(z, (V : (A) -> Bool)) && IN(z, topspace((top : Topology[A]))) \226\134\146 (d : ((A, A)) -> Real)(((y0 : A), z)) < (eps : Real)
      #|  (d : ((A, A)) -> Real)(((y0 : A), (z : A))) < (eps : Real)
      #|  mdist(metric((topspace((top : Topology[A])), (d : ((A, A)) -> Real)))) == d
      #|  mspace(metric((topspace((top : Topology[A])), (d : ((A, A)) -> Real)))) == topspace(top)
      #|  (z : A)
      #|  (y0 : A)
      #|  (x : A)
      #|  metric((topspace((top : Topology[A])), (d : ((A, A)) -> Real)))
      #|  (d : ((A, A)) -> Real)(((x : A), (y0 : A))) + d((y0, (z : A)))
      #|  IN((z : A), topspace((top : Topology[A])))
      #|  (z : A)
      #|  (V : (A) -> Bool)
      #|  real_of_num(0) < (eps : Real)
      #|  real_of_num(0) < (eps : Real)
      #|  (eps : Real) / real_of_num(4)
      #|  real_of_num(1) * inv(real_of_num((N0 : Num)))
      #|  !((N0 : Num) == 0)
      #|  !((nn' : Num) <= (N0 : Num))
      #|  inv(real_of_num(SUC((nn' : Num)))) <= inv(real_of_num((N0 : Num)))
      #|  real_of_num(0) <= (g : ((A) -> Bool, A) -> Real)((b' : (A) -> Bool), (z : A)) && g(b', z) <= real_of_num(1)
      #|  real_of_num(0) <= (g : ((A) -> Bool, A) -> Real)((b' : (A) -> Bool), (y0 : A)) && g(b', y0) <= real_of_num(1)
      #|  abs((g : ((A) -> Bool, A) -> Real)((b' : (A) -> Bool), (y0 : A)) - g(b', (z : A))) <= real_of_num(1)
      #|  abs((g : ((A) -> Bool, A) -> Real)((b' : (A) -> Bool), (y0 : A)) * inv(real_of_num(SUC((nn' : Num)))) - g(b', (z : A)) * inv(real_of_num(SUC(nn')))) == abs(g(b', y0) - g(b', z)) * inv(real_of_num(SUC(nn')))
      #|  IN((b' : (A) -> Bool), (B : ((A) -> Bool) -> Bool))
      #|  (nn' : Num)
      #|  IN((z : A), (Vn : (Num, A) -> Bool)((nn' : Num)))
      #|  (nn' : Num) <= (N0 : Num)
      #|  (b' : (A) -> Bool)
      #|  (nn' : Num)
      #|  (w : Real)
      #|  (z : A)
      #|  (y0 : A)
      #|  \226\136\128 x : A, \226\136\128 y : A, !({abs((g : ((A) -> Bool, A) -> Real)(b, x) * inv(real_of_num(SUC(n))) - g(b, y) * inv(real_of_num(SUC(n)))) | n : Num, b : (A) -> Bool | IN(b, (Bn : (Num, (A) -> Bool) -> Bool)(n))} == {})
      #|  (eps : Real) / real_of_num(2)
      #|  \226\136\128 x : A, \226\136\128 y : A, (d : ((A, A)) -> Real)((x, y)) == sup({abs((g : ((A) -> Bool, A) -> Real)(b, x) * inv(real_of_num(SUC(n))) - g(b, y) * inv(real_of_num(SUC(n)))) | n : Num, b : (A) -> Bool | IN(b, (Bn : (Num, (A) -> Bool) -> Bool)(n))})
      #|  (z : A)
      #|  (m : Num)
      #|  (m : Num)
      #|  (m : Num)
      #|  (m : Num)
      #|  !((N0 : Num) == 0)
      #|  0
      #|  INTERS(IMAGE((Vn : (Num, A) -> Bool), {(m : Num) | m <= (N0 : Num)}))
      #|  (Vn : (Num, A) -> Bool)
      #|  real_of_num(0) < (eps : Real)
      #|  (z : A)
      #|  (b0 : (A) -> Bool)
      #|  \226\136\128 b : (A) -> Bool, IN(b, (B : ((A) -> Bool) -> Bool)) \226\134\146 continuous_map(((top : Topology[A]), euclideanreal), (g : ((A) -> Bool, A) -> Real)(b)) && (\226\136\128 x : A, IN(x, topspace(top)) \226\134\146 real_of_num(0) <= g(b, x) && g(b, x) <= real_of_num(1)) && (\226\136\128 x : A, IN(x, topspace(top)) && !IN(x, b) \226\134\146 g(b, x) == real_of_num(0)) && (\226\136\128 x : A, IN(x, b) \226\134\146 real_of_num(0) < g(b, x))
      #|  (g : ((A) -> Bool, A) -> Real)((b0 : (A) -> Bool), (z : A)) == real_of_num(0)
      #|  (y0 : A)
      #|  (b0 : (A) -> Bool)
      #|  \226\136\128 b : (A) -> Bool, IN(b, (B : ((A) -> Bool) -> Bool)) \226\134\146 continuous_map(((top : Topology[A]), euclideanreal), (g : ((A) -> Bool, A) -> Real)(b)) && (\226\136\128 x : A, IN(x, topspace(top)) \226\134\146 real_of_num(0) <= g(b, x) && g(b, x) <= real_of_num(1)) && (\226\136\128 x : A, IN(x, topspace(top)) && !IN(x, b) \226\134\146 g(b, x) == real_of_num(0)) && (\226\136\128 x : A, IN(x, b) \226\134\146 real_of_num(0) < g(b, x))
      #|  (g : ((A) -> Bool, A) -> Real)((b0 : (A) -> Bool), (y0 : A)) == real_of_num(0)
      #|  (b0 : (A) -> Bool)
      #|  (nn : Num)
      #|  \226\136\128 n : Num, \226\136\128 b : (A) -> Bool, IN(b, (Bn : (Num, (A) -> Bool) -> Bool)(n)) \226\134\146 IN(b, (B : ((A) -> Bool) -> Bool))
      #|  IN((b0 : (A) -> Bool), (B : ((A) -> Bool) -> Bool))
      #|  (z : A)
      #|  INTER((b0 : (A) -> Bool), (LF : (Num, A) -> Bool)((nn : Num))) == {}
      #|  !IN((z : A), (b0 : (A) -> Bool))
      #|  (nn : Num)
      #|  \226\136\128 n : Num, open_in((top : Topology[A]), (LF : (Num, A) -> Bool)(n)) && IN((y0 : A), LF(n)) && FINITE({(b : (A) -> Bool) | IN(b, (Bn : (Num, (A) -> Bool) -> Bool)(n)) && !(INTER(b, LF(n)) == {})})
      #|  (y0 : A)
      #|  INTER((b0 : (A) -> Bool), (LF : (Num, A) -> Bool)((nn : Num))) == {}
      #|  !IN((y0 : A), (b0 : (A) -> Bool))
      #|  !IN((b0 : (A) -> Bool), (Fb : ((A) -> Bool) -> Bool))
      #|  INTER((b0 : (A) -> Bool), (LF : (Num, A) -> Bool)((nn : Num))) == {}
      #|  IN((z : A), (Wb : ((A) -> Bool, A) -> Bool)((b0 : (A) -> Bool)))
      #|  (z : A)
      #|  (b0 : (A) -> Bool)
      #|  \226\136\128 b : (A) -> Bool, IN(b, (Fb : ((A) -> Bool) -> Bool)) \226\134\146 open_in((top : Topology[A]), (Wb : ((A) -> Bool, A) -> Bool)(b)) && IN((y0 : A), Wb(b)) && (\226\136\128 z : A, IN(z, Wb(b)) && IN(z, topspace(top)) \226\134\146 abs((g : ((A) -> Bool, A) -> Real)(b, z) - g(b, y0)) < (eps : Real) / real_of_num(2))
      #|  abs((g : ((A) -> Bool, A) -> Real)((b0 : (A) -> Bool), (z : A)) - g(b0, (y0 : A)))
      #|  IN((b0 : (A) -> Bool), (Fb : ((A) -> Bool) -> Bool))
      #|  abs((g : ((A) -> Bool, A) -> Real)((b0 : (A) -> Bool), (z : A)) * inv(real_of_num(SUC((nn : Num)))) - g(b0, (y0 : A)) * inv(real_of_num(SUC(nn)))) == abs(g(b0, z) - g(b0, y0)) * inv(real_of_num(SUC(nn)))
      #|  (b0 : (A) -> Bool)
      #|  (z : A)
      #|  (b0 : (A) -> Bool)
      #|  \226\136\128 b : (A) -> Bool, IN(b, (Fb : ((A) -> Bool) -> Bool)) \226\134\146 open_in((top : Topology[A]), (Wb : ((A) -> Bool, A) -> Bool)(b)) && IN((y0 : A), Wb(b)) && (\226\136\128 z : A, IN(z, Wb(b)) && IN(z, topspace(top)) \226\134\146 abs((g : ((A) -> Bool, A) -> Real)(b, z) - g(b, y0)) < (eps : Real) / real_of_num(2))
      #|  (b0 : (A) -> Bool)
      #|  (nn : Num)
      #|  \226\136\128 n : Num, open_in((top : Topology[A]), (LF : (Num, A) -> Bool)(n)) && IN((y0 : A), LF(n)) && FINITE({(b : (A) -> Bool) | IN(b, (Bn : (Num, (A) -> Bool) -> Bool)(n)) && !(INTER(b, LF(n)) == {})})
      #|  (b0 : (A) -> Bool)
      #|  \226\136\128 b : (A) -> Bool, IN(b, (Fb : ((A) -> Bool) -> Bool)) \226\134\146 open_in((top : Topology[A]), (Wb : ((A) -> Bool, A) -> Bool)(b)) && IN((y0 : A), Wb(b)) && (\226\136\128 z : A, IN(z, Wb(b)) && IN(z, topspace(top)) \226\134\146 abs((g : ((A) -> Bool, A) -> Real)(b, z) - g(b, y0)) < (eps : Real) / real_of_num(2))
      #|  (b0 : (A) -> Bool)
      #|  (nn : Num)
      #|  \226\136\128 n : Num, open_in((top : Topology[A]), (LF : (Num, A) -> Bool)(n)) && IN((y0 : A), LF(n)) && FINITE({(b : (A) -> Bool) | IN(b, (Bn : (Num, (A) -> Bool) -> Bool)(n)) && !(INTER(b, LF(n)) == {})})
      #|  INTER((LF : (Num, A) -> Bool)((nn : Num)), INTERS(IMAGE((Wb : ((A) -> Bool, A) -> Bool), (Fb : ((A) -> Bool) -> Bool))))
      #|  real_of_num(0) < (eps : Real)
      #|  (z : A)
      #|  (b : (A) -> Bool)
      #|  \226\136\128 b : (A) -> Bool, IN(b, (B : ((A) -> Bool) -> Bool)) \226\134\146 continuous_map(((top : Topology[A]), euclideanreal), (g : ((A) -> Bool, A) -> Real)(b)) && (\226\136\128 x : A, IN(x, topspace(top)) \226\134\146 real_of_num(0) <= g(b, x) && g(b, x) <= real_of_num(1)) && (\226\136\128 x : A, IN(x, topspace(top)) && !IN(x, b) \226\134\146 g(b, x) == real_of_num(0)) && (\226\136\128 x : A, IN(x, b) \226\134\146 real_of_num(0) < g(b, x))
      #|  (g : ((A) -> Bool, A) -> Real)((b : (A) -> Bool), (z : A)) == real_of_num(0)
      #|  (y0 : A)
      #|  (b : (A) -> Bool)
      #|  \226\136\128 b : (A) -> Bool, IN(b, (B : ((A) -> Bool) -> Bool)) \226\134\146 continuous_map(((top : Topology[A]), euclideanreal), (g : ((A) -> Bool, A) -> Real)(b)) && (\226\136\128 x : A, IN(x, topspace(top)) \226\134\146 real_of_num(0) <= g(b, x) && g(b, x) <= real_of_num(1)) && (\226\136\128 x : A, IN(x, topspace(top)) && !IN(x, b) \226\134\146 g(b, x) == real_of_num(0)) && (\226\136\128 x : A, IN(x, b) \226\134\146 real_of_num(0) < g(b, x))
      #|  (g : ((A) -> Bool, A) -> Real)((b : (A) -> Bool), (y0 : A)) == real_of_num(0)
      #|  (b : (A) -> Bool)
      #|  (nn : Num)
      #|  \226\136\128 n : Num, \226\136\128 b : (A) -> Bool, IN(b, (Bn : (Num, (A) -> Bool) -> Bool)(n)) \226\134\146 IN(b, (B : ((A) -> Bool) -> Bool))
      #|  IN((b : (A) -> Bool), (B : ((A) -> Bool) -> Bool))
      #|  (z : A)
      #|  INTER((b : (A) -> Bool), (LF : (Num, A) -> Bool)((nn : Num))) == {}
      #|  !IN((z : A), (b : (A) -> Bool))
      #|  (y0 : A)
      #|  INTER((b : (A) -> Bool), (LF : (Num, A) -> Bool)((nn : Num))) == {}
      #|  !IN((y0 : A), (b : (A) -> Bool))
      #|  (b : (A) -> Bool)
      #|  (Fb : ((A) -> Bool) -> Bool) == {}
      #|  INTER((b : (A) -> Bool), (LF : (Num, A) -> Bool)((nn : Num))) == {}
      #|  (b : (A) -> Bool)
      #|  (z : A)
      #|  (nn : Num)
      #|  \226\136\128 n : Num, open_in((top : Topology[A]), (LF : (Num, A) -> Bool)(n)) && IN((y0 : A), LF(n)) && FINITE({(b : (A) -> Bool) | IN(b, (Bn : (Num, (A) -> Bool) -> Bool)(n)) && !(INTER(b, LF(n)) == {})})
      #|  (LF : (Num, A) -> Bool)((nn : Num))
      #|  (Fb : ((A) -> Bool) -> Bool) == {}
      #|  (Wb : ((A) -> Bool, A) -> Bool)
      #|  real_of_num(0) < (eps : Real)
      #|  {(z : A) | IN(z, topspace((top : Topology[A]))) && abs((g : ((A) -> Bool, A) -> Real)((b0 : (A) -> Bool), z) - g(b0, (y0 : A))) < (eps : Real) / real_of_num(2)}
      #|  {(z : A) | IN(z, topspace((top : Topology[A]))) && abs((g : ((A) -> Bool, A) -> Real)((b0 : (A) -> Bool), z) - g(b0, (y0 : A))) < (eps : Real) / real_of_num(2)} == {(x : A) | IN(x, topspace(top)) && IN(g(b0, x), {(t : Real) | abs(t - g(b0, y0)) < eps / real_of_num(2)})}
      #|  ((a : Bool) \226\134\146 (b : Bool)) \226\134\146 a \226\134\146 b
      #|  real_of_num(0) < (eps : Real)
      #|  {(t : Real) | abs(t - (g : ((A) -> Bool, A) -> Real)((b0 : (A) -> Bool), (y0 : A))) < (eps : Real) / real_of_num(2)}
      #|  euclideanreal
      #|  (top : Topology[A])
      #|  (g : ((A) -> Bool, A) -> Real)((b0 : (A) -> Bool))
      #|  open_in((top : Topology[A]), {(z : A) | IN(z, topspace(top)) && abs((g : ((A) -> Bool, A) -> Real)((b0 : (A) -> Bool), z) - g(b0, (y0 : A))) < (eps : Real) / real_of_num(2)})
      #|  (b0 : (A) -> Bool)
      #|  \226\136\128 b : (A) -> Bool, IN(b, (B : ((A) -> Bool) -> Bool)) \226\134\146 continuous_map(((top : Topology[A]), euclideanreal), (g : ((A) -> Bool, A) -> Real)(b)) && (\226\136\128 x : A, IN(x, topspace(top)) \226\134\146 real_of_num(0) <= g(b, x) && g(b, x) <= real_of_num(1)) && (\226\136\128 x : A, IN(x, topspace(top)) && !IN(x, b) \226\134\146 g(b, x) == real_of_num(0)) && (\226\136\128 x : A, IN(x, b) \226\134\146 real_of_num(0) < g(b, x))
      #|  continuous_map(((top : Topology[A]), euclideanreal), (g : ((A) -> Bool, A) -> Real)((b0 : (A) -> Bool)))
      #|  IN((b0 : (A) -> Bool), (Fb : ((A) -> Bool) -> Bool))
      #|  (b0 : (A) -> Bool)
      #|  (nn : Num)
      #|  \226\136\128 n : Num, \226\136\128 b : (A) -> Bool, IN(b, (Bn : (Num, (A) -> Bool) -> Bool)(n)) \226\134\146 IN(b, (B : ((A) -> Bool) -> Bool))
      #|  IN((b0 : (A) -> Bool), (B : ((A) -> Bool) -> Bool))
      #|  (b0 : (A) -> Bool)
      #|  \226\136\128 b : (A) -> Bool, IN(b, (Fb : ((A) -> Bool) -> Bool)) \226\134\146 (\226\136\131 Wb : (A) -> Bool, open_in((top : Topology[A]), Wb) && IN((y0 : A), Wb) && (\226\136\128 z : A, IN(z, Wb) && IN(z, topspace(top)) \226\134\146 abs((g : ((A) -> Bool, A) -> Real)(b, z) - g(b, y0)) < (eps : Real) / real_of_num(2)))
      #|  (nn : Num)
      #|  \226\136\128 n : Num, open_in((top : Topology[A]), (LF : (Num, A) -> Bool)(n)) && IN((y0 : A), LF(n)) && FINITE({(b : (A) -> Bool) | IN(b, (Bn : (Num, (A) -> Bool) -> Bool)(n)) && !(INTER(b, LF(n)) == {})})
      #|  FINITE((Fb : ((A) -> Bool) -> Bool))
      #|  (Fb : ((A) -> Bool) -> Bool) == {(b : (A) -> Bool) | IN(b, (Bn : (Num, (A) -> Bool) -> Bool)((nn : Num))) && !(INTER(b, (LF : (Num, A) -> Bool)(nn)) == {})}
      #|  (nn : Num)
      #|  \226\136\128 n : Num, n <= (N0 : Num) \226\134\146 (\226\136\131 Vn : (A) -> Bool, open_in((top : Topology[A]), Vn) && IN((y0 : A), Vn) && (\226\136\128 z : A, \226\136\128 b : (A) -> Bool, IN(z, Vn) && IN(z, topspace(top)) && IN(b, (Bn : (Num, (A) -> Bool) -> Bool)(n)) \226\134\146 abs((g : ((A) -> Bool, A) -> Real)(b, z) * inv(real_of_num(SUC(n))) - g(b, y0) * inv(real_of_num(SUC(n)))) <= (eps : Real) / real_of_num(2)))
      #|  (V : (A) -> Bool)
      #|  \226\136\131 V : (A) -> Bool, open_in((top : Topology[A]), V) && IN((y0 : A), V) && (\226\136\128 z : A, IN(z, V) && IN(z, topspace(top)) \226\134\146 (d : ((A, A)) -> Real)((y0, z)) < (eps : Real))
      #|  (y0 : A)
      #|  locally_finite_in((top : Topology[A]), (Bn : (Num, (A) -> Bool) -> Bool)((nn : Num)))
      #|  (nn : Num)
      #|  (LF : (Num, A) -> Bool)
      #|  \226\136\131 LF : (Num, A) -> Bool, \226\136\128 n : Num, open_in((top : Topology[A]), LF(n)) && IN((y0 : A), LF(n)) && FINITE({(b : (A) -> Bool) | IN(b, (Bn : (Num, (A) -> Bool) -> Bool)(n)) && !(INTER(b, LF(n)) == {})})
      #|  real_of_num(0) < (eps : Real)
      #|  \226\136\131 N0 : Num, !(N0 == 0) && real_of_num(0) < inv(real_of_num(N0)) && inv(real_of_num(N0)) < (eps : Real) / real_of_num(4)
      #|  (d : ((A, A)) -> Real)(((x : A), (y0 : A))) < (r : Real)
      #|  real_of_num(0) < (eps : Real)
      #|  (eps : Real) == (r : Real) - (d : ((A, A)) -> Real)(((x : A), (y0 : A)))
      #|  (y0 : A)
      #|  \226\136\128 x : A, \226\136\128 r : Real, IN(x, topspace((top : Topology[A]))) && real_of_num(0) < r \226\134\146 open_in(top, {(y : A) | IN(y, topspace(top)) && (d : ((A, A)) -> Real)((x, y)) < r})
      #|  (a : A)
      #|  metric((topspace((top : Topology[A])), (d : ((A, A)) -> Real)))
      #|  (a : A)
      #|  \226\136\128 a : A, IN(a, topspace((top : Topology[A]))) \226\134\146 (d : ((A, A)) -> Real)((a, a)) == real_of_num(0)
      #|  mdist(metric((topspace((top : Topology[A])), (d : ((A, A)) -> Real)))) == d
      #|  mspace(metric((topspace((top : Topology[A])), (d : ((A, A)) -> Real)))) == topspace(top)
      #|  (top : Topology[A]) == mtopology(metric((topspace(top), (d : ((A, A)) -> Real))))
      #|  (b' : (A) -> Bool)
      #|  (n' : Num)
      #|  (b'' : (A) -> Bool)
      #|  (n'' : Num)
      #|  abs((g : ((A) -> Bool, A) -> Real)((b'' : (A) -> Bool), (y : A)) * inv(real_of_num(SUC((n'' : Num)))) - g(b'', (z : A)) * inv(real_of_num(SUC(n''))))
      #|  (z : A)
      #|  (y : A)
      #|  \226\136\128 x : A, \226\136\128 y : A, \226\136\128 z : Real, IN(x, topspace((top : Topology[A]))) && IN(y, topspace(top)) && IN(z, {abs((g : ((A) -> Bool, A) -> Real)(b, x) * inv(real_of_num(SUC(n))) - g(b, y) * inv(real_of_num(SUC(n)))) | n : Num, b : (A) -> Bool | IN(b, (Bn : (Num, (A) -> Bool) -> Bool)(n))}) \226\134\146 z <= real_of_num(1)
      #|  (b'' : (A) -> Bool)
      #|  (n'' : Num)
      #|  (v : Real)
      #|  real_of_num(1)
      #|  (b' : (A) -> Bool)
      #|  (n' : Num)
      #|  (b'' : (A) -> Bool)
      #|  (n'' : Num)
      #|  abs((g : ((A) -> Bool, A) -> Real)((b'' : (A) -> Bool), (x : A)) * inv(real_of_num(SUC((n'' : Num)))) - g(b'', (y : A)) * inv(real_of_num(SUC(n''))))
      #|  (y : A)
      #|  (x : A)
      #|  \226\136\128 x : A, \226\136\128 y : A, \226\136\128 z : Real, IN(x, topspace((top : Topology[A]))) && IN(y, topspace(top)) && IN(z, {abs((g : ((A) -> Bool, A) -> Real)(b, x) * inv(real_of_num(SUC(n))) - g(b, y) * inv(real_of_num(SUC(n)))) | n : Num, b : (A) -> Bool | IN(b, (Bn : (Num, (A) -> Bool) -> Bool)(n))}) \226\134\146 z <= real_of_num(1)
      #|  (b'' : (A) -> Bool)
      #|  (n'' : Num)
      #|  (v : Real)
      #|  real_of_num(1)
      #|  abs((g : ((A) -> Bool, A) -> Real)((b' : (A) -> Bool), (x : A)) * inv(real_of_num(SUC((n' : Num)))) - g(b', (y : A)) * inv(real_of_num(SUC(n')))) + abs(g(b', y) * inv(real_of_num(SUC(n'))) - g(b', (z : A)) * inv(real_of_num(SUC(n'))))
      #|  (b' : (A) -> Bool)
      #|  (n' : Num)
      #|  (w : Real)
      #|  (z : A)
      #|  (x : A)
      #|  \226\136\128 x : A, \226\136\128 y : A, !({abs((g : ((A) -> Bool, A) -> Real)(b, x) * inv(real_of_num(SUC(n))) - g(b, y) * inv(real_of_num(SUC(n)))) | n : Num, b : (A) -> Bool | IN(b, (Bn : (Num, (A) -> Bool) -> Bool)(n))} == {})
      #|  \226\136\128 x : A, \226\136\128 y : A, (d : ((A, A)) -> Real)((x, y)) == sup({abs((g : ((A) -> Bool, A) -> Real)(b, x) * inv(real_of_num(SUC(n))) - g(b, y) * inv(real_of_num(SUC(n)))) | n : Num, b : (A) -> Bool | IN(b, (Bn : (Num, (A) -> Bool) -> Bool)(n))})
      #|  \226\136\128 x : A, \226\136\128 y : A, (d : ((A, A)) -> Real)((x, y)) == sup({abs((g : ((A) -> Bool, A) -> Real)(b, x) * inv(real_of_num(SUC(n))) - g(b, y) * inv(real_of_num(SUC(n)))) | n : Num, b : (A) -> Bool | IN(b, (Bn : (Num, (A) -> Bool) -> Bool)(n))})
      #|  (b' : (A) -> Bool)
      #|  (n' : Num)
      #|  (w : Real)
      #|  (x : A)
      #|  (x : A)
      #|  \226\136\128 x : A, \226\136\128 y : A, !({abs((g : ((A) -> Bool, A) -> Real)(b, x) * inv(real_of_num(SUC(n))) - g(b, y) * inv(real_of_num(SUC(n)))) | n : Num, b : (A) -> Bool | IN(b, (Bn : (Num, (A) -> Bool) -> Bool)(n))} == {})
      #|  real_of_num(0) <= (x : Real) && x <= real_of_num(0) \226\134\146 x == real_of_num(0)
      #|  \226\136\128 x : A, \226\136\128 y : A, (d : ((A, A)) -> Real)((x, y)) == sup({abs((g : ((A) -> Bool, A) -> Real)(b, x) * inv(real_of_num(SUC(n))) - g(b, y) * inv(real_of_num(SUC(n)))) | n : Num, b : (A) -> Bool | IN(b, (Bn : (Num, (A) -> Bool) -> Bool)(n))})
      #|  (b0 : (A) -> Bool)
      #|  (n0 : Num)
      #|  (b' : (A) -> Bool)
      #|  (n' : Num)
      #|  abs((g : ((A) -> Bool, A) -> Real)((b' : (A) -> Bool), (x : A)) * inv(real_of_num(SUC((n' : Num)))) - g(b', (y : A)) * inv(real_of_num(SUC(n'))))
      #|  (y : A)
      #|  (x : A)
      #|  \226\136\128 x : A, \226\136\128 y : A, \226\136\128 z : Real, IN(x, topspace((top : Topology[A]))) && IN(y, topspace(top)) && IN(z, {abs((g : ((A) -> Bool, A) -> Real)(b, x) * inv(real_of_num(SUC(n))) - g(b, y) * inv(real_of_num(SUC(n)))) | n : Num, b : (A) -> Bool | IN(b, (Bn : (Num, (A) -> Bool) -> Bool)(n))}) \226\134\146 z <= real_of_num(1)
      #|  (b' : (A) -> Bool)
      #|  (n' : Num)
      #|  (w : Real)
      #|  real_of_num(1)
      #|  real_of_num(0) < (g : ((A) -> Bool, A) -> Real)((b0 : (A) -> Bool), (x : A))
      #|  (g : ((A) -> Bool, A) -> Real)((b0 : (A) -> Bool), (y : A)) == real_of_num(0)
      #|  (g : ((A) -> Bool, A) -> Real)((b0 : (A) -> Bool), (x : A)) * inv(real_of_num(SUC((n0 : Num)))) == abs(g(b0, x) * inv(real_of_num(SUC(n0))) - g(b0, (y : A)) * inv(real_of_num(SUC(n0))))
      #|  (g : ((A) -> Bool, A) -> Real)((b0 : (A) -> Bool), (x : A)) * inv(real_of_num(SUC((n0 : Num))))
      #|  (y : A)
      #|  \226\136\128 x : A, IN(x, topspace((top : Topology[A]))) && !IN(x, (b0 : (A) -> Bool)) \226\134\146 (g : ((A) -> Bool, A) -> Real)(b0, x) == real_of_num(0)
      #|  (g : ((A) -> Bool, A) -> Real)((b0 : (A) -> Bool), (y : A)) == real_of_num(0)
      #|  (x : A)
      #|  \226\136\128 x : A, IN(x, (b0 : (A) -> Bool)) \226\134\146 real_of_num(0) < (g : ((A) -> Bool, A) -> Real)(b0, x)
      #|  real_of_num(0) < (g : ((A) -> Bool, A) -> Real)((b0 : (A) -> Bool), (x : A))
      #|  (b0 : (A) -> Bool)
      #|  \226\136\128 b : (A) -> Bool, IN(b, (B : ((A) -> Bool) -> Bool)) \226\134\146 continuous_map(((top : Topology[A]), euclideanreal), (g : ((A) -> Bool, A) -> Real)(b)) && (\226\136\128 x : A, IN(x, topspace(top)) \226\134\146 real_of_num(0) <= g(b, x) && g(b, x) <= real_of_num(1)) && (\226\136\128 x : A, IN(x, topspace(top)) && !IN(x, b) \226\134\146 g(b, x) == real_of_num(0)) && (\226\136\128 x : A, IN(x, b) \226\134\146 real_of_num(0) < g(b, x))
      #|  (m : Num)
      #|  (m : Num)
      #|  (s : ((A) -> Bool) -> Bool)
      #|  (B : ((A) -> Bool) -> Bool) == UNIONS({(Bn : (Num, (A) -> Bool) -> Bool)((n : Num)) | IN(n, UNIV)})
      #|  IN((b0 : (A) -> Bool), (B : ((A) -> Bool) -> Bool))
      #|  \226\136\131 n0 : Num, IN((b0 : (A) -> Bool), (Bn : (Num, (A) -> Bool) -> Bool)(n0))
      #|  SUBSET((b0 : (A) -> Bool), DIFF(topspace((top : Topology[A])), {(y : A)}))
      #|  !IN((y : A), (b0 : (A) -> Bool))
      #|  (b0 : (A) -> Bool)
      #|  DIFF(topspace((top : Topology[A])), {(y : A)})
      #|  (x : A)
      #|  \226\136\128 x : A, \226\136\128 u : (A) -> Bool, open_in((top : Topology[A]), u) && IN(x, u) \226\134\146 (\226\136\131 b : (A) -> Bool, IN(b, (B : ((A) -> Bool) -> Bool)) && IN(x, b) && SUBSET(b, u))
      #|  \226\136\128 x : A, \226\136\128 y : A, (d : ((A, A)) -> Real)((x, y)) == sup({abs((g : ((A) -> Bool, A) -> Real)(b, x) * inv(real_of_num(SUC(n))) - g(b, y) * inv(real_of_num(SUC(n)))) | n : Num, b : (A) -> Bool | IN(b, (Bn : (Num, (A) -> Bool) -> Bool)(n))})
      #|  real_of_num(0) < (d : ((A, A)) -> Real)(((x : A), (y : A)))
      #|  (x : A) == (y : A)
      #|  (b' : (A) -> Bool)
      #|  (n' : Num)
      #|  abs((g : ((A) -> Bool, A) -> Real)((b' : (A) -> Bool), (x : A)) * inv(real_of_num(SUC((n' : Num)))) - g(b', (y : A)) * inv(real_of_num(SUC(n'))))
      #|  (y : A)
      #|  (x : A)
      #|  \226\136\128 x : A, \226\136\128 y : A, \226\136\128 z : Real, IN(x, topspace((top : Topology[A]))) && IN(y, topspace(top)) && IN(z, {abs((g : ((A) -> Bool, A) -> Real)(b, x) * inv(real_of_num(SUC(n))) - g(b, y) * inv(real_of_num(SUC(n)))) | n : Num, b : (A) -> Bool | IN(b, (Bn : (Num, (A) -> Bool) -> Bool)(n))}) \226\134\146 z <= real_of_num(1)
      #|  (b' : (A) -> Bool)
      #|  (n' : Num)
      #|  (w : Real)
      #|  (y : A)
      #|  (x : A)
      #|  \226\136\128 x : A, \226\136\128 y : A, !({abs((g : ((A) -> Bool, A) -> Real)(b, x) * inv(real_of_num(SUC(n))) - g(b, y) * inv(real_of_num(SUC(n)))) | n : Num, b : (A) -> Bool | IN(b, (Bn : (Num, (A) -> Bool) -> Bool)(n))} == {})
      #|  real_of_num(0) <= (x : Real) && x <= real_of_num(1) \226\134\146 real_of_num(0) <= x
      #|  \226\136\128 x : A, \226\136\128 y : A, (d : ((A, A)) -> Real)((x, y)) == sup({abs((g : ((A) -> Bool, A) -> Real)(b, x) * inv(real_of_num(SUC(n))) - g(b, y) * inv(real_of_num(SUC(n)))) | n : Num, b : (A) -> Bool | IN(b, (Bn : (Num, (A) -> Bool) -> Bool)(n))})
      #|  is_metric_space((topspace((top : Topology[A])), (d : ((A, A)) -> Real)))
      #|  inv(real_of_num(SUC((n' : Num)))) <= real_of_num(1)
      #|  real_of_num(0) <= inv(real_of_num(SUC((n' : Num))))
      #|  (g : ((A) -> Bool, A) -> Real)((b' : (A) -> Bool), (y : A)) <= real_of_num(1)
      #|  real_of_num(0) <= (g : ((A) -> Bool, A) -> Real)((b' : (A) -> Bool), (y : A))
      #|  real_of_num(1) * real_of_num(1)
      #|  real_of_num(0) <= inv(real_of_num(SUC((n' : Num))))
      #|  real_of_num(0) <= (g : ((A) -> Bool, A) -> Real)((b' : (A) -> Bool), (y : A))
      #|  inv(real_of_num(SUC((n' : Num)))) <= real_of_num(1)
      #|  real_of_num(0) <= inv(real_of_num(SUC((n' : Num))))
      #|  (g : ((A) -> Bool, A) -> Real)((b' : (A) -> Bool), (x : A)) <= real_of_num(1)
      #|  real_of_num(0) <= (g : ((A) -> Bool, A) -> Real)((b' : (A) -> Bool), (x : A))
      #|  real_of_num(1) * real_of_num(1)
      #|  real_of_num(0) <= inv(real_of_num(SUC((n' : Num))))
      #|  real_of_num(0) <= (g : ((A) -> Bool, A) -> Real)((b' : (A) -> Bool), (x : A))
      #|  real_of_num(0) <= inv(real_of_num(SUC((n' : Num)))) && inv(real_of_num(SUC(n'))) <= real_of_num(1)
      #|  (y : A)
      #|  (b' : (A) -> Bool)
      #|  \226\136\128 b : (A) -> Bool, \226\136\128 x : A, IN(b, (B : ((A) -> Bool) -> Bool)) && IN(x, topspace((top : Topology[A]))) \226\134\146 real_of_num(0) <= (g : ((A) -> Bool, A) -> Real)(b, x) && g(b, x) <= real_of_num(1)
      #|  real_of_num(0) <= (g : ((A) -> Bool, A) -> Real)((b' : (A) -> Bool), (y : A)) && g(b', y) <= real_of_num(1)
      #|  (x : A)
      #|  (b' : (A) -> Bool)
      #|  \226\136\128 b : (A) -> Bool, \226\136\128 x : A, IN(b, (B : ((A) -> Bool) -> Bool)) && IN(x, topspace((top : Topology[A]))) \226\134\146 real_of_num(0) <= (g : ((A) -> Bool, A) -> Real)(b, x) && g(b, x) <= real_of_num(1)
      #|  real_of_num(0) <= (g : ((A) -> Bool, A) -> Real)((b' : (A) -> Bool), (x : A)) && g(b', x) <= real_of_num(1)
      #|  (b' : (A) -> Bool)
      #|  (n' : Num)
      #|  \226\136\128 n : Num, \226\136\128 b : (A) -> Bool, IN(b, (Bn : (Num, (A) -> Bool) -> Bool)(n)) \226\134\146 IN(b, (B : ((A) -> Bool) -> Bool))
      #|  IN((b' : (A) -> Bool), (B : ((A) -> Bool) -> Bool))
      #|  real_of_num(0) <= (u : Real) && u <= real_of_num(1) && real_of_num(0) <= (v : Real) && v <= real_of_num(1) \226\134\146 abs(u - v) <= real_of_num(1)
      #|  (b' : (A) -> Bool)
      #|  (n' : Num)
      #|  \226\136\128 x : A, \226\136\128 y : A, \226\136\128 z : Real, IN(x, topspace((top : Topology[A]))) && IN(y, topspace(top)) && IN(z, {abs((g : ((A) -> Bool, A) -> Real)(b, x) * inv(real_of_num(SUC(n))) - g(b, y) * inv(real_of_num(SUC(n)))) | n : Num, b : (A) -> Bool | IN(b, (Bn : (Num, (A) -> Bool) -> Bool)(n))}) \226\134\146 z <= real_of_num(1)
      #|  (x : A)
      #|  (b : (A) -> Bool)
      #|  \226\136\128 b : (A) -> Bool, IN(b, (B : ((A) -> Bool) -> Bool)) \226\134\146 continuous_map(((top : Topology[A]), euclideanreal), (g : ((A) -> Bool, A) -> Real)(b)) && (\226\136\128 x : A, IN(x, topspace(top)) \226\134\146 real_of_num(0) <= g(b, x) && g(b, x) <= real_of_num(1)) && (\226\136\128 x : A, IN(x, topspace(top)) && !IN(x, b) \226\134\146 g(b, x) == real_of_num(0)) && (\226\136\128 x : A, IN(x, b) \226\134\146 real_of_num(0) < g(b, x))
      #|  \226\136\128 b : (A) -> Bool, \226\136\128 x : A, IN(b, (B : ((A) -> Bool) -> Bool)) && IN(x, topspace((top : Topology[A]))) \226\134\146 real_of_num(0) <= (g : ((A) -> Bool, A) -> Real)(b, x) && g(b, x) <= real_of_num(1)
      #|  (n : Num)
      #|  (Bn : (Num, (A) -> Bool) -> Bool)((n : Num))
      #|  (B : ((A) -> Bool) -> Bool) == UNIONS({(Bn : (Num, (A) -> Bool) -> Bool)((n : Num)) | IN(n, UNIV)})
      #|  \226\136\128 n : Num, \226\136\128 b : (A) -> Bool, IN(b, (Bn : (Num, (A) -> Bool) -> Bool)(n)) \226\134\146 IN(b, (B : ((A) -> Bool) -> Bool))
      #|  !((J : ((Num, (A) -> Bool)) -> Bool) == {})
      #|  \226\136\128 x : A, \226\136\128 y : A, !({abs((g : ((A) -> Bool, A) -> Real)(b, x) * inv(real_of_num(SUC(n))) - g(b, y) * inv(real_of_num(SUC(n)))) | n : Num, b : (A) -> Bool | IN(b, (Bn : (Num, (A) -> Bool) -> Bool)(n))} == {})
      #|  (p : (A, A)) => sup({abs((g : ((A) -> Bool, A) -> Real)(b, FST(p)) * inv(real_of_num(SUC(n))) - g(b, SND(p)) * inv(real_of_num(SUC(n)))) | n : Num, b : (A) -> Bool | IN(b, (Bn : (Num, (A) -> Bool) -> Bool)(n))})
      #|  (d : ((A, A)) -> Real)
      #|  \226\136\131 d : ((A, A)) -> Real, \226\136\128 x : A, \226\136\128 y : A, d((x, y)) == sup({abs((g : ((A) -> Bool, A) -> Real)(b, x) * inv(real_of_num(SUC(n))) - g(b, y) * inv(real_of_num(SUC(n)))) | n : Num, b : (A) -> Bool | IN(b, (Bn : (Num, (A) -> Bool) -> Bool)(n))})
      #|  (b0 : (A) -> Bool)
      #|  (n0 : Num)
      #|  ((n0 : Num), (b0 : (A) -> Bool))
      #|  (b0 : (A) -> Bool)
      #|  (n0 : Num)
      #|  (B : ((A) -> Bool) -> Bool) == UNIONS({(Bn : (Num, (A) -> Bool) -> Bool)((n : Num)) | IN(n, UNIV)})
      #|  !((B : ((A) -> Bool) -> Bool) == {})
      #|  \226\136\131 n0 : Num, \226\136\131 b0 : (A) -> Bool, IN(b0, (Bn : (Num, (A) -> Bool) -> Bool)(n0))
      #|  !((J : ((Num, (A) -> Bool)) -> Bool) == {})
      #|  (J : ((Num, (A) -> Bool)) -> Bool) == {((n : Num), (b : (A) -> Bool)) | IN(b, (Bn : (Num, (A) -> Bool) -> Bool)(n))}
      #|  topspace((top : Topology[A]))
      #|  (a : A)
      #|  (a : A)
      #|  !((B : ((A) -> Bool) -> Bool) == {})
      #|  (g : ((A) -> Bool, A) -> Real)
      #|  SUBSET((b : (A) -> Bool), topspace((top : Topology[A])))
      #|  IN((x : A), (b : (A) -> Bool))
      #|  \226\136\128 x : A, IN(x, DIFF(topspace((top : Topology[A])), DIFF(topspace(top), (b : (A) -> Bool)))) \226\134\146 real_of_num(0) < (f : (A) -> Real)(x)
      #|  (x : A)
      #|  (f : (A) -> Real)
      #|  (f : (A) -> Real)
      #|  DIFF(topspace((top : Topology[A])), (b : (A) -> Bool))
      #|  (top : Topology[A])
      #|  SUBSET((b : (A) -> Bool), topspace((top : Topology[A])))
      #|  open_in((top : Topology[A]), (b : (A) -> Bool))
      #|  (b : (A) -> Bool)
      #|  \226\136\128 b : (A) -> Bool, IN(b, (B : ((A) -> Bool) -> Bool)) \226\134\146 (\226\136\131 f : (A) -> Real, continuous_map(((top : Topology[A]), euclideanreal), f) && (\226\136\128 x : A, IN(x, topspace(top)) \226\134\146 real_of_num(0) <= f(x) && f(x) <= real_of_num(1)) && (\226\136\128 x : A, IN(x, topspace(top)) && !IN(x, b) \226\134\146 f(x) == real_of_num(0)) && (\226\136\128 x : A, IN(x, b) \226\134\146 real_of_num(0) < f(x)))
      #|  (B : ((A) -> Bool) -> Bool)
      #|  \226\136\128 s : (A) -> Bool, closed_in((top : Topology[A]), s) \226\134\146 gdelta_in(top, s)
      #|  (B : ((A) -> Bool) -> Bool)
      #|  normal_space((top : Topology[A]))
      #|  (Bn : (Num, (A) -> Bool) -> Bool)
      #|  sigma_locally_finite_in((top : Topology[A]), (B : ((A) -> Bool) -> Bool))
      #|  (Bn : (Num, (A) -> Bool) -> Bool)
      #|  (top : Topology[A]) == discrete_topology({})
      #|  topspace((top : Topology[A])) == {}
      #|  \226\136\128 top : Topology[A], regular_space(top) && hausdorff_space(top) && (\226\136\131 B : ((A) -> Bool) -> Bool, (\226\136\128 b : (A) -> Bool, IN(b, B) \226\134\146 open_in(top, b)) && (\226\136\128 x : A, \226\136\128 u : (A) -> Bool, open_in(top, u) && IN(x, u) \226\134\146 (\226\136\131 b : (A) -> Bool, IN(b, B) && IN(x, b) && SUBSET(b, u))) && sigma_locally_finite_in(top, B)) \226\134\146 metrizable_space(top)
      #|  (d : ((A, A)) -> Real)(((x : A), (y : A))) == real_of_num(0)
      #|  metric((topspace((top : Topology[A])), (d : ((A, A)) -> Real)))
      #|  (nn' : Num)
      #|  (nn' : Num)
      #|  (nn' : Num)
      #|  (nn' : Num)
      #|  (nn' : Num)
      #|  (nn' : Num)
      #|  (b' : (A) -> Bool)
      #|  (z : A)
      #|  (D : (Num, (A) -> Bool) -> Bool)
      #|  INTER((u : (A) -> Bool), (c0 : (A) -> Bool))
      #|  mball((mc : ((A) -> Bool) -> Metric[A])((c0 : (A) -> Bool)), ((x : A), (eps : ((A) -> Bool) -> Real)(c0)))
      #|  (a : Real) + (b : Real) < real_of_num(2) * b && real_of_num(2) * b <= (c : Real) \226\134\146 a + b <= c
      #|  (a : Real) < (b : Real) / real_of_num(2) \226\134\146 real_of_num(2) * a < b
      #|  (N : Num) - 1 + 1 == N
      #|  inf(IMAGE((eps : ((A) -> Bool) -> Real), (CC_x : ((A) -> Bool) -> Bool)))
      #|  real_of_num(2) * inv(real_of_num((N : Num) - 1 + 1)) <= (eps : ((A) -> Bool) -> Real)((c0 : (A) -> Bool))
      #|  (a : Real) < (b : Real) \226\134\146 a + b < real_of_num(2) * b
      #|  mdist((mc : ((A) -> Bool) -> Metric[A])((c0 : (A) -> Bool)), ((y : A), (x : A))) + inv(real_of_num((N : Num) - 1 + 1)) < real_of_num(2) * inv(real_of_num(N - 1 + 1))
      #|  IN((x : A), mball((mc : ((A) -> Bool) -> Metric[A])((c0 : (A) -> Bool)), ((y : A), inv(real_of_num((N : Num) - 1 + 1)))))
      #|  mball((mc : ((A) -> Bool) -> Metric[A])((c0 : (A) -> Bool)), ((y : A), inv(real_of_num((N : Num) - 1 + 1))))
      #|  SUBSET((d : (A) -> Bool), mball((mc : ((A) -> Bool) -> Metric[A])((c0 : (A) -> Bool)), ((x : A), (eps : ((A) -> Bool) -> Real)(c0))))
      #|  (c0 : (A) -> Bool)
      #|  IMAGE((eps : ((A) -> Bool) -> Real), (CC_x : ((A) -> Bool) -> Bool))
      #|  inf(IMAGE((eps : ((A) -> Bool) -> Real), (CC_x : ((A) -> Bool) -> Bool))) <= eps((c0 : (A) -> Bool))
      #|  IN((c0 : (A) -> Bool), (CC_x : ((A) -> Bool) -> Bool))
      #|  IN((x : A), mball((mc : ((A) -> Bool) -> Metric[A])((c0 : (A) -> Bool)), ((y : A), inv(real_of_num((N : Num) - 1 + 1)))))
      #|  IN((x : A), mspace((mc : ((A) -> Bool) -> Metric[A])((c0 : (A) -> Bool))))
      #|  IN((x : A), (c0 : (A) -> Bool))
      #|  (y : A)
      #|  (c0 : (A) -> Bool)
      #|  (d : (A) -> Bool)
      #|  (N : Num) - 1
      #|  (N : Num) - 1
      #|  (d : (A) -> Bool)
      #|  (d : (A) -> Bool)
      #|  \226\136\131 d : (A) -> Bool, IN(d, (D : (Num, (A) -> Bool) -> Bool)((N : Num) - 1)) && IN((x : A), d)
      #|  (N : Num)
      #|  inf(IMAGE((eps : ((A) -> Bool) -> Real), (CC_x : ((A) -> Bool) -> Bool))) / real_of_num(2)
      #|  real_of_num(0) < inf(IMAGE((eps : ((A) -> Bool) -> Real), (CC_x : ((A) -> Bool) -> Bool)))
      #|  !((CC_x : ((A) -> Bool) -> Bool) == {})
      #|  (c : (A) -> Bool)
      #|  {(c : (A) -> Bool) | IN(c, (CC : ((A) -> Bool) -> Bool)) && !(INTER(c, (w : (A) -> Bool)) == {})}
      #|  FINITE((CC_x : ((A) -> Bool) -> Bool))
      #|  (CC_x : ((A) -> Bool) -> Bool) == {(c : (A) -> Bool) | IN(c, (CC : ((A) -> Bool) -> Bool)) && IN((x : A), c)}
      #|  (eps : ((A) -> Bool) -> Real)
      #|  (y : A)
      #|  (y : A)
      #|  (r : Real)
      #|  (r : Real)
      #|  (x : A)
      #|  (u : (A) -> Bool)
      #|  subtopology((top : Topology[A]), (c : (A) -> Bool)) == mtopology((mc : ((A) -> Bool) -> Metric[A])(c))
      #|  open_in(mtopology((mc : ((A) -> Bool) -> Metric[A])((c : (A) -> Bool))), INTER((u : (A) -> Bool), c))
      #|  (c : (A) -> Bool)
      #|  \226\136\128 c : (A) -> Bool, IN(c, (CC : ((A) -> Bool) -> Bool)) && IN((x : A), c) \226\134\146 (\226\136\131 e : Real, real_of_num(0) < e && SUBSET(mball((mc : ((A) -> Bool) -> Metric[A])(c), (x, e)), INTER((u : (A) -> Bool), c)))
      #|  (w : (A) -> Bool)
      #|  (x : A)
      #|  IN((x : A), topspace((top : Topology[A])))
      #|  (u : (A) -> Bool)
      #|  (x : A)
      #|  UNIONS({(D : (Num, (A) -> Bool) -> Bool)((m : Num)) | IN(m, UNIV)})
      #|  (D : (Num, (A) -> Bool) -> Bool)
      #|  (x' : A)
      #|  (c : (A) -> Bool)
      #|  (x' : A)
      #|  (c : (A) -> Bool)
      #|  (b : (A) -> Bool)
      #|  (d : (A) -> Bool)
      #|  (d : (A) -> Bool)
      #|  (Dm : ((A) -> Bool) -> Bool)
      #|  (Dm : ((A) -> Bool) -> Bool)
      #|  (z : A)
      #|  (c : (A) -> Bool)
      #|  (c : (A) -> Bool)
      #|  \226\136\131 c : (A) -> Bool, IN(c, (CC : ((A) -> Bool) -> Bool)) && IN((z : A), c)
      #|  IN((z : A), mspace((mc : ((A) -> Bool) -> Metric[A])((c : (A) -> Bool))))
      #|  (x' : A)
      #|  (c : (A) -> Bool)
      #|  (z : A)
      #|  (v : (A) -> Bool)
      #|  subtopology((top : Topology[A]), (c : (A) -> Bool)) == mtopology((mc : ((A) -> Bool) -> Metric[A])(c))
      #|  open_in(subtopology((top : Topology[A]), (c : (A) -> Bool)), mball((mc : ((A) -> Bool) -> Metric[A])(c), ((x' : A), inv(real_of_num((m : Num) + 1)))))
      #|  (x' : A)
      #|  (c : (A) -> Bool)
      #|  {mball((mc : ((A) -> Bool) -> Metric[A])((c : (A) -> Bool)), ((x : A), inv(real_of_num((m : Num) + 1)))) | IN(c, (CC : ((A) -> Bool) -> Bool)) && IN(x, c)}
      #|  (m : Num)
      #|  \226\136\128 m : Num, \226\136\131 Dm : ((A) -> Bool) -> Bool, (\226\136\128 d : (A) -> Bool, IN(d, Dm) \226\134\146 open_in((top : Topology[A]), d)) && UNIONS(Dm) == topspace(top) && (\226\136\128 d : (A) -> Bool, IN(d, Dm) \226\134\146 (\226\136\131 c : (A) -> Bool, \226\136\131 x : A, IN(c, (CC : ((A) -> Bool) -> Bool)) && IN(x, c) && SUBSET(d, mball((mc : ((A) -> Bool) -> Metric[A])(c), (x, inv(real_of_num(m + 1))))))) && locally_finite_in(top, Dm)
      #|  INTER(topspace((top : Topology[A])), (c : (A) -> Bool)) == c
      #|  SUBSET((c : (A) -> Bool), topspace((top : Topology[A])))
      #|  subtopology((top : Topology[A]), (c : (A) -> Bool)) == mtopology((mc : ((A) -> Bool) -> Metric[A])(c))
      #|  (c : (A) -> Bool)
      #|  \226\136\128 c : (A) -> Bool, IN(c, (CC : ((A) -> Bool) -> Bool)) \226\134\146 mspace((mc : ((A) -> Bool) -> Metric[A])(c)) == c
      #|  \226\136\131 mc : ((A) -> Bool) -> Metric[A], \226\136\128 c : (A) -> Bool, IN(c, (CC : ((A) -> Bool) -> Bool)) \226\134\146 subtopology((top : Topology[A]), c) == mtopology(mc(c))
      #|  subtopology(subtopology((top : Topology[A]), (u : (A) -> Bool)), (c : (A) -> Bool)) == subtopology(top, c)
      #|  (u : (A) -> Bool)
      #|  (c : (A) -> Bool)
      #|  (c : (A) -> Bool)
      #|  \226\136\128 c : (A) -> Bool, IN(c, (CC : ((A) -> Bool) -> Bool)) \226\134\146 metrizable_space(subtopology((top : Topology[A]), c))
      #|  (CC : ((A) -> Bool) -> Bool)
      #|  (u : (A) -> Bool)
      #|  (x : A)
      #|  {(u : (A) -> Bool) | open_in((top : Topology[A]), u) && metrizable_space(subtopology(top, u))}
      #|  \226\136\128 top : Topology[A], paracompact_space(top) && hausdorff_space(top) && (\226\136\128 x : A, IN(x, topspace(top)) \226\134\146 (\226\136\131 u : (A) -> Bool, open_in(top, u) && IN(x, u) && metrizable_space(subtopology(top, u)))) \226\134\146 (\226\136\131 B : ((A) -> Bool) -> Bool, (\226\136\128 b : (A) -> Bool, IN(b, B) \226\134\146 open_in(top, b)) && (\226\136\128 x : A, \226\136\128 u : (A) -> Bool, open_in(top, u) && IN(x, u) \226\134\146 (\226\136\131 b : (A) -> Bool, IN(b, B) && IN(x, b) && SUBSET(b, u))) && sigma_locally_finite_in(top, B))
      #|  (topspace : (Topology[A], A) -> Bool)
      #|  (collectionwise_normal_space : (Topology[A]) -> Bool)((top : Topology[A])) == (\226\136\128 F : ((A) -> Bool) -> Bool, (\226\136\128 c : (A) -> Bool, IN(c, F) \226\134\146 closed_in(top, c)) && pairwise(DISJOINT, F) && locally_finite_in(top, F) \226\134\146 (\226\136\131 G : ((A) -> Bool, A) -> Bool, (\226\136\128 c : (A) -> Bool, IN(c, F) \226\134\146 open_in(top, G(c)) && SUBSET(c, G(c))) && pairwise((c : (A) -> Bool) => (d : (A) -> Bool) => DISJOINT(G(c), G(d)), F)))
      #|  \226\136\128 s : (A) -> Bool, \226\136\128 t : (A) -> Bool, \226\136\128 a : (A) -> Bool, \226\136\128 b : (A) -> Bool, SUBSET(s, a) && SUBSET(t, b) && DISJOINT(a, b) \226\134\146 DISJOINT(s, t)
      #|  (c : (A) -> Bool)
      #|  (x : A)
      #|  (H : ((A) -> Bool, A) -> Bool)((c : (A) -> Bool))
      #|  closure_of((top : Topology[A]), (H : ((A) -> Bool, A) -> Bool)((c : (A) -> Bool)))
      #|  \226\136\128 u : (A) -> Bool, SUBSET((s : (A) -> Bool), u) && DISJOINT(u, (t : (A) -> Bool)) \226\134\146 DISJOINT(s, t)
      #|  (d : (A) -> Bool)
      #|  (c : (A) -> Bool)
      #|  (c : (A) -> Bool)
      #|  (d : (A) -> Bool)
      #|  (d : (A) -> Bool)
      #|  (x : A)
      #|  (c : (A) -> Bool)
      #|  (c : (A) -> Bool) => DIFF((H : ((A) -> Bool, A) -> Bool)(c), UNIONS({closure_of((top : Topology[A]), H((d : (A) -> Bool))) | IN(d, (fam : ((A) -> Bool) -> Bool)) && !(d == c)}))
      #|  {closure_of((top : Topology[A]), (H : ((A) -> Bool, A) -> Bool)((d : (A) -> Bool))) | IN(d, (fam : ((A) -> Bool) -> Bool))}
      #|  (c : (A) -> Bool)
      #|  \226\136\128 c : (A) -> Bool, IN(c, (fam : ((A) -> Bool) -> Bool)) \226\134\146 closed_in((top : Topology[A]), UNIONS({closure_of(top, (H : ((A) -> Bool, A) -> Bool)((d : (A) -> Bool))) | IN(d, fam) && !(d == c)}))
      #|  !((c' : (A) -> Bool) == (c : (A) -> Bool))
      #|  IN((c : (A) -> Bool), (fam : ((A) -> Bool) -> Bool))
      #|  !(INTER((w : (A) -> Bool), (c : (A) -> Bool)) == {})
      #|  (c' : (A) -> Bool)
      #|  (w : (A) -> Bool)
      #|  SUBSET((w : (A) -> Bool), DIFF(topspace((top : Topology[A])), UNIONS(DELETE((fam : ((A) -> Bool) -> Bool), (c' : (A) -> Bool)))))
      #|  (c' : (A) -> Bool) == (c : (A) -> Bool)
      #|  !(INTER((w : (A) -> Bool), (c' : (A) -> Bool)) == {})
      #|  (c' : (A) -> Bool)
      #|  select((c' : (A) -> Bool) => IN(c', (fam : ((A) -> Bool) -> Bool)) && (\226\136\131 x : A, IN(x, (w : (A) -> Bool)) && IN(x, c'))) == (c : (A) -> Bool)
      #|  (w : (A) -> Bool)
      #|  (w : (A) -> Bool)
      #|  IN((z : A), UNIONS({(w : (A) -> Bool) | IN(w, (W : ((A) -> Bool) -> Bool)) && !(INTER(w, (c : (A) -> Bool)) == {})}))
      #|  (z : A)
      #|  !(INTER(closure_of((top : Topology[A]), (H : ((A) -> Bool, A) -> Bool)((c : (A) -> Bool))), (V : (A) -> Bool)) == {})
      #|  (c : (A) -> Bool)
      #|  (s : (A) -> Bool)
      #|  IMAGE((w : (A) -> Bool) => closure_of((top : Topology[A]), (H : ((A) -> Bool, A) -> Bool)(select((c : (A) -> Bool) => IN(c, (fam : ((A) -> Bool) -> Bool)) && !(INTER(w, c) == {})))), {(w : (A) -> Bool) | IN(w, (W : ((A) -> Bool) -> Bool)) && !(INTER((V : (A) -> Bool), w) == {})})
      #|  (V : (A) -> Bool)
      #|  (V : (A) -> Bool)
      #|  (x : A)
      #|  locally_finite_in((top : Topology[A]), (W : ((A) -> Bool) -> Bool))
      #|  (x : A)
      #|  locally_finite_in((top : Topology[A]), {closure_of(top, (H : ((A) -> Bool, A) -> Bool)((c : (A) -> Bool))) | IN(c, (fam : ((A) -> Bool) -> Bool))})
      #|  UNIONS(DELETE((fam : ((A) -> Bool) -> Bool), (c : (A) -> Bool)))
      #|  DIFF(topspace((top : Topology[A])), UNIONS(DELETE((fam : ((A) -> Bool) -> Bool), (c : (A) -> Bool))))
      #|  \226\136\128 c : (A) -> Bool, \226\136\128 d : (A) -> Bool, IN(c, (fam : ((A) -> Bool) -> Bool)) && IN(d, fam) && !(c == d) \226\134\146 DISJOINT(closure_of((top : Topology[A]), (H : ((A) -> Bool, A) -> Bool)(c)), d)
      #|  UNIONS({(w : (A) -> Bool) | IN(w, (W : ((A) -> Bool) -> Bool)) && !(INTER(w, (c : (A) -> Bool)) == {})})
      #|  (c : (A) -> Bool)
      #|  \226\136\128 c : (A) -> Bool, IN(c, (fam : ((A) -> Bool) -> Bool)) \226\134\146 SUBSET(closure_of((top : Topology[A]), (H : ((A) -> Bool, A) -> Bool)(c)), DIFF(topspace(top), UNIONS(DELETE(fam, c))))
      #|  (H : ((A) -> Bool, A) -> Bool)
      #|  (w : (A) -> Bool)
      #|  (w : (A) -> Bool)
      #|  IN((x : A), UNIONS((W : ((A) -> Bool) -> Bool)))
      #|  (x : A)
      #|  (c : (A) -> Bool)
      #|  \226\136\128 c : (A) -> Bool, IN(c, (fam : ((A) -> Bool) -> Bool)) \226\134\146 (\226\136\131 v : (A) -> Bool, open_in((top : Topology[A]), v) && SUBSET(c, v) && SUBSET(closure_of(top, v), UNIONS({(w : (A) -> Bool) | IN(w, (W : ((A) -> Bool) -> Bool)) && !(INTER(w, c) == {})})))
      #|  (c : (A) -> Bool)
      #|  (y : A)
      #|  SUBSET((c : (A) -> Bool), UNIONS(DELETE((fam : ((A) -> Bool) -> Bool), (c' : (A) -> Bool))))
      #|  (z : A)
      #|  !(INTER((w : (A) -> Bool), (c : (A) -> Bool)) == {})
      #|  (c' : (A) -> Bool) == (c : (A) -> Bool)
      #|  (c : (A) -> Bool)
      #|  IN((z : A), UNIONS((fam : ((A) -> Bool) -> Bool)))
      #|  (z : A)
      #|  !(INTER((w : (A) -> Bool), (c : (A) -> Bool)) == {})
      #|  (c' : (A) -> Bool)
      #|  IN((u : (A) -> Bool), INSERT(DIFF(topspace((top : Topology[A])), UNIONS((fam : ((A) -> Bool) -> Bool))), IMAGE((c : (A) -> Bool) => DIFF(topspace(top), UNIONS(DELETE(fam, c))), fam)))
      #|  (u : (A) -> Bool)
      #|  (w : (A) -> Bool)
      #|  \226\136\128 w : (A) -> Bool, \226\136\128 c : (A) -> Bool, IN(w, (W : ((A) -> Bool) -> Bool)) && IN(c, (fam : ((A) -> Bool) -> Bool)) && !(INTER(w, c) == {}) \226\134\146 SUBSET(w, DIFF(topspace((top : Topology[A])), UNIONS(DELETE(fam, c))))
      #|  (W : ((A) -> Bool) -> Bool)
      #|  DIFF(topspace((top : Topology[A])), UNIONS((fam : ((A) -> Bool) -> Bool)))
      #|  (c : (A) -> Bool)
      #|  DIFF(topspace((top : Topology[A])), UNIONS(DELETE((fam : ((A) -> Bool) -> Bool), (c : (A) -> Bool))))
      #|  (c : (A) -> Bool)
      #|  IN((x : A), UNIONS((fam : ((A) -> Bool) -> Bool)))
      #|  (x : A)
      #|  INSERT(DIFF(topspace((top : Topology[A])), UNIONS((fam : ((A) -> Bool) -> Bool))), IMAGE((c : (A) -> Bool) => DIFF(topspace(top), UNIONS(DELETE(fam, c))), fam))
      #|  (d : (A) -> Bool)
      #|  (c : (A) -> Bool)
      #|  pairwise(DISJOINT, (fam : ((A) -> Bool) -> Bool))
      #|  (d : (A) -> Bool) == (c : (A) -> Bool)
      #|  (d : (A) -> Bool)
      #|  (x : A)
      #|  (c : (A) -> Bool)
      #|  \226\136\128 c : (A) -> Bool, IN(c, (fam : ((A) -> Bool) -> Bool)) \226\134\146 SUBSET(c, DIFF(topspace((top : Topology[A])), UNIONS(DELETE(fam, c))))
      #|  closed_in((top : Topology[A]), UNIONS((fam : ((A) -> Bool) -> Bool)))
      #|  (fam : ((A) -> Bool) -> Bool)
      #|  (c : (A) -> Bool)
      #|  \226\136\128 c : (A) -> Bool, IN(c, (fam : ((A) -> Bool) -> Bool)) \226\134\146 closed_in((top : Topology[A]), UNIONS(DELETE(fam, c)))
      #|  normal_space((top : Topology[A]))
      #|  (fam : ((A) -> Bool) -> Bool)
      #|  \226\136\128 top : Topology[A], paracompact_space(top) && hausdorff_space(top) \226\134\146 collectionwise_normal_space(top)
      #|  pairwise((c : (A) -> Bool) => (d : (A) -> Bool) => DISJOINT((G : ((A) -> Bool, A) -> Bool)(c), G(d)), {(s : (A) -> Bool), (t : (A) -> Bool)})
      #|  (G : ((A) -> Bool, A) -> Bool)((t : (A) -> Bool))
      #|  (G : ((A) -> Bool, A) -> Bool)((s : (A) -> Bool))
      #|  (G : ((A) -> Bool, A) -> Bool)
      #|  locally_finite_in((top : Topology[A]), {(s : (A) -> Bool), (t : (A) -> Bool)})
      #|  pairwise(DISJOINT, {(s : (A) -> Bool), (t : (A) -> Bool)})
      #|  {(s : (A) -> Bool), (t : (A) -> Bool)}
      #|  (s : (A) -> Bool) == (t : (A) -> Bool)
      #|  (t : (A) -> Bool)
      #|  (s : (A) -> Bool)
      #|  \226\136\128 top : Topology[A], collectionwise_normal_space(top) && t1_space(top) \226\134\146 normal_space(top)
      #|  \226\136\128 top : Topology[A], metrizable_space(top) \226\134\146 collectionwise_normal_space(top)
      #|  (d : (A) -> Bool)
      #|  (c : (A) -> Bool)
      #|  pairwise((c : (A) -> Bool) => (d : (A) -> Bool) => DISJOINT((G : ((A) -> Bool, A) -> Bool)(c), G(d)), (CC : ((A) -> Bool) -> Bool))
      #|  \226\136\128 a : (A) -> Bool, \226\136\128 b : (A) -> Bool, \226\136\128 c : (A) -> Bool, DISJOINT(a, b) \226\134\146 DISJOINT(INTER(a, c), INTER(b, c))
      #|  (d : (A) -> Bool)
      #|  (c : (A) -> Bool)
      #|  (c : (A) -> Bool)
      #|  (c : (A) -> Bool)
      #|  (G : ((A) -> Bool, A) -> Bool)((c : (A) -> Bool))
      #|  (c : (A) -> Bool)
      #|  (c : (A) -> Bool) => INTER((G : ((A) -> Bool, A) -> Bool)(c), (s : (A) -> Bool))
      #|  (G : ((A) -> Bool, A) -> Bool)
      #|  (CC : ((A) -> Bool) -> Bool)
      #|  locally_finite_in((top : Topology[A]), (CC : ((A) -> Bool) -> Bool))
      #|  (c : (A) -> Bool)
      #|  (c : (A) -> Bool)
      #|  \226\136\128 c : (A) -> Bool, IN(c, (CC : ((A) -> Bool) -> Bool)) \226\134\146 closed_in((top : Topology[A]), c) && SUBSET(c, (s : (A) -> Bool))
      #|  (CC : ((A) -> Bool) -> Bool)
      #|  \226\136\128 top : Topology[A], \226\136\128 s : (A) -> Bool, collectionwise_normal_space(top) && closed_in(top, s) \226\134\146 collectionwise_normal_space(subtopology(top, s))
      #|  (top : Topology[A])
      #|  \226\136\128 top : Topology[A], paracompact_space(top) && hausdorff_space(top) && (\226\136\128 x : A, IN(x, topspace(top)) \226\134\146 (\226\136\131 u : (A) -> Bool, open_in(top, u) && IN(x, u) && metrizable_space(subtopology(top, u)))) \226\134\146 metrizable_space(top)
      #|  (realcompact_space : (Topology[A]) -> Bool)((top : Topology[A])) == (completely_regular_space(top) && (\226\136\131 f : (A, A) -> Real, embedding_map((top, product_topology(topspace(top), (i : A) => euclideanreal)), f) && closed_in(product_topology(topspace(top), (i : A) => euclideanreal), IMAGE(f, topspace(top)))))
      #|  (locally_metrizable_space : (Topology[A]) -> Bool)((top : Topology[A])) == (\226\136\128 x : A, IN(x, topspace(top)) \226\134\146 (\226\136\131 U : (A) -> Bool, open_in(top, U) && IN(x, U) && metrizable_space(subtopology(top, U))))
      #|  topspace((top : Topology[A]))
      #|  (x : A)
      #|  \226\136\128 top : Topology[A], metrizable_space(top) == (paracompact_space(top) && hausdorff_space(top) && locally_metrizable_space(top))
      #|  \226\136\128 top : Topology[A], paracompact_space(top) && hausdorff_space(top) && locally_metrizable_space(top) && second_countable(top) \226\134\146 metrizable_space(top)
      #|  (m : Num)
      #|  (y : A)
      #|  SUBSET((s : (A) -> Bool), (t : (A) -> Bool)) \226\134\146 INTER(s, DIFF((u : (A) -> Bool), t)) == {}
      #|  \226\136\128 f : (Num, A) -> Bool, \226\136\128 m : Num, \226\136\128 n : Num, m < n \226\134\146 INTER(f(m), DIFF(f(n), UNIONS({f((k : Num)) | k < n}))) == {}
      #|  INTER((u : (A) -> Bool), (f : (Num, A) -> Bool)((m : Num))) == {}
      #|  INTER(DIFF((f : (Num, A) -> Bool)((n : Num)), UNIONS({f((k : Num)) | k < n})), f((m : Num))) == {}
      #|  INTER((f : (Num, A) -> Bool)((m : Num)), DIFF(f((n : Num)), UNIONS({f((k : Num)) | k < n}))) == {}
      #|  (n : Num)
      #|  (n : Num)
      #|  (u : (A) -> Bool)
      #|  IMAGE((n : Num) => DIFF((f : (Num, A) -> Bool)(n), UNIONS({f((k : Num)) | k < n})), {(n : Num) | n <= (m : Num)})
      #|  (f : (Num, A) -> Bool)((m : Num))
      #|  IN((x : A), UNIONS({(f : (Num, A) -> Bool)((n : Num)) | IN(n, UNIV)}))
      #|  (p : Num) => IN((x : A), (f : (Num, A) -> Bool)(p))
      #|  \226\136\131 m : Num, IN((x : A), (f : (Num, A) -> Bool)(m)) && (\226\136\128 k : Num, k < m \226\134\146 !IN(x, f(k)))
      #|  (x : A)
      #|  (n : Num)
      #|  (f : (Num, A) -> Bool)((n : Num))
      #|  (n : Num)
      #|  \226\136\128 top : Topology[A], \226\136\128 f : (Num, A) -> Bool, (\226\136\128 n : Num, open_in(top, f(n))) && UNIONS({f((n : Num)) | IN(n, UNIV)}) == topspace(top) \226\134\146 locally_finite_in(top, {DIFF(f((n : Num)), UNIONS({f((k : Num)) | k < n})) | IN(n, UNIV)})
      #|  (m : Num)
      #|  DIFF((f : (Num, A) -> Bool)((m : Num)), UNIONS({f((k : Num)) | k < m}))
      #|  (p : Num) => IN((x : A), (f : (Num, A) -> Bool)(p))
      #|  \226\136\131 m : Num, IN((x : A), (f : (Num, A) -> Bool)(m)) && (\226\136\128 k : Num, k < m \226\134\146 !IN(x, f(k)))
      #|  (n' : Num)
      #|  (s : (A) -> Bool)
      #|  IN((x : A), UNIONS({(f : (Num, A) -> Bool)((n : Num)) | IN(n, UNIV)}))
      #|  (n : Num)
      #|  (f : (Num, A) -> Bool)((n : Num))
      #|  (n : Num)
      #|  (s : (A) -> Bool)
      #|  (x : A)
      #|  \226\136\128 top : Topology[A], \226\136\128 f : (Num, A) -> Bool, UNIONS({f((n : Num)) | IN(n, UNIV)}) == topspace(top) \226\134\146 UNIONS({DIFF(f((n : Num)), UNIONS({f((k : Num)) | k < n})) | IN(n, UNIV)}) == topspace(top)
      #|  SUBSET(INTERS(IMAGE((Wfn : (Num, A) -> Bool), (N0 : (Num) -> Bool))), Wfn((n0 : Num)))
      #|  (s : (A) -> Bool)
      #|  (n0 : Num)
      #|  IN((n0 : Num), (N0 : (Num) -> Bool))
      #|  (n0 : Num)
      #|  (n0 : Num)
      #|  (s : (A) -> Bool)
      #|  UNIONS(IMAGE((n : Num) => {(s : (A) -> Bool) | IN(s, (f : (Num, (A) -> Bool) -> Bool)(n)) && !(INTER(s, (Wfn : (Num, A) -> Bool)(n)) == {})}, (N0 : (Num) -> Bool)))
      #|  INTER((W0 : (A) -> Bool), INTERS(IMAGE((Wfn : (Num, A) -> Bool), (N0 : (Num) -> Bool))))
      #|  (s : (A) -> Bool)
      #|  (n0 : Num)
      #|  IN((n0 : Num), (N0 : (Num) -> Bool))
      #|  (n0 : Num)
      #|  (s : (A) -> Bool)
      #|  (s : ((A) -> Bool) -> Bool) == {} \226\134\146 FINITE(s)
      #|  (W0 : (A) -> Bool)
      #|  (N0 : (Num) -> Bool) == {}
      #|  (Wfn : (Num, A) -> Bool)
      #|  (x : A)
      #|  \226\136\128 n : Num, \226\136\131 W : (A) -> Bool, open_in((top : Topology[A]), W) && IN((x : A), W) && FINITE({(s : (A) -> Bool) | IN(s, (f : (Num, (A) -> Bool) -> Bool)(n)) && !(INTER(s, W) == {})})
      #|  {(u : (A) -> Bool) | IN(u, {(A : (Num, A) -> Bool)((k : Num)) | IN(k, UNIV)}) && !(INTER(u, (W0 : (A) -> Bool)) == {})}
      #|  (n2 : Num)
      #|  (n1 : Num)
      #|  (n1 : Num) == (n2 : Num)
      #|  \226\136\128 n1 : Num, \226\136\128 n2 : Num, IN(n1, (N0 : (Num) -> Bool)) && IN(n2, N0) && (A : (Num, A) -> Bool)(n1) == A(n2) \226\134\146 n1 == n2
      #|  FINITE((N0 : (Num) -> Bool))
      #|  (N0 : (Num) -> Bool) == {(n : Num) | !(INTER((A : (Num, A) -> Bool)(n), (W0 : (A) -> Bool)) == {})}
      #|  (W0 : (A) -> Bool)
      #|  (x : A)
      #|  (x : A)
      #|  (n : Num)
      #|  (s : (A) -> Bool)
      #|  \226\136\128 s : (A) -> Bool, IN(s, UNIONS({(f : (Num, (A) -> Bool) -> Bool)((n : Num)) | IN(n, UNIV)})) == (\226\136\131 n : Num, IN(s, f(n)))
      #|  \226\136\128 n : Num, SUBSET((A : (Num, A) -> Bool)(n), topspace((top : Topology[A])))
      #|  \226\136\128 top : Topology[A], \226\136\128 A : (Num, A) -> Bool, \226\136\128 f : (Num, (A) -> Bool) -> Bool, locally_finite_in(top, {A((n : Num)) | IN(n, UNIV)}) && (\226\136\128 n : Num, locally_finite_in(top, f(n))) && (\226\136\128 n : Num, \226\136\128 s : (A) -> Bool, IN(s, f(n)) \226\134\146 SUBSET(s, A(n))) && (\226\136\128 m : Num, \226\136\128 n : Num, !(m == n) \226\134\146 INTER(A(m), A(n)) == {}) \226\134\146 locally_finite_in(top, UNIONS({f((n : Num)) | IN(n, UNIV)}))
      #|  (n : Num)
      #|  {(b : (A) -> Bool) | open_in((top : Topology[A]), b) && (\226\136\131 u : (A) -> Bool, IN(u, (U : ((A) -> Bool) -> Bool)) && SUBSET(closure_of(top, b), u))}
      #|  \226\136\128 top : Topology[A], \226\136\128 U : ((A) -> Bool) -> Bool, regular_space(top) && (\226\136\128 u : (A) -> Bool, IN(u, U) \226\134\146 open_in(top, u)) && UNIONS(U) == topspace(top) \226\134\146 (\226\136\131 W : ((A) -> Bool) -> Bool, (\226\136\128 w : (A) -> Bool, IN(w, W) \226\134\146 open_in(top, w)) && UNIONS(W) == topspace(top) && (\226\136\128 w : (A) -> Bool, IN(w, W) \226\134\146 (\226\136\131 u : (A) -> Bool, IN(u, U) && SUBSET(closure_of(top, w), u))))
      #|  SUBSET((O : (A) -> Bool), closure_of((top : Topology[A]), O))
      #|  SUBSET((v : (A) -> Bool), (CX : (A) -> Bool))
      #|  DISJOINT((CX : (A) -> Bool), closure_of((top : Topology[A]), (O : (A) -> Bool)))
      #|  !(INTER((v : (A) -> Bool), (O : (A) -> Bool)) == {})
      #|  (v : (A) -> Bool)
      #|  (y : A)
      #|  SUBSET((v : (A) -> Bool), (CX : (A) -> Bool))
      #|  IN((x : A), (v : (A) -> Bool))
      #|  (top : Topology[A])
      #|  SUBSET((O : (A) -> Bool), closure_of((top : Topology[A]), O))
      #|  (v : (A) -> Bool)
      #|  {(v : (A) -> Bool) | IN(v, (V : ((A) -> Bool) -> Bool)) && IN((x : A), v)}
      #|  (O : (A) -> Bool)
      #|  (O : (A) -> Bool)
      #|  (x : A)
      #|  (CX : (A) -> Bool)
      #|  IN((x : A), DIFF(topspace((top : Topology[A])), (CX : (A) -> Bool)))
      #|  !IN((x : A), (CX : (A) -> Bool))
      #|  closed_in((top : Topology[A]), (CX : (A) -> Bool))
      #|  (CX : (A) -> Bool) == UNIONS({(v : (A) -> Bool) | IN(v, (V : ((A) -> Bool) -> Bool)) && !IN((x : A), v)})
      #|  (x : A)
      #|  (v : (A) -> Bool)
      #|  \226\136\128 top : Topology[A], \226\136\128 V : ((A) -> Bool) -> Bool, regular_space(top) && (\226\136\128 v : (A) -> Bool, IN(v, V) \226\134\146 closed_in(top, v)) && UNIONS(V) == topspace(top) && (\226\136\128 W : ((A) -> Bool) -> Bool, SUBSET(W, V) \226\134\146 closed_in(top, UNIONS(W))) && (\226\136\128 x : A, IN(x, topspace(top)) \226\134\146 FINITE({(v : (A) -> Bool) | IN(v, V) && IN(x, v)})) \226\134\146 locally_finite_in(top, V)
      #|  (top : Topology[A])
      #|  closure_of((top : Topology[A]), (r : (A) -> Bool))
      #|  (u : (A) -> Bool)
      #|  (u : (A) -> Bool)
      #|  (r : (A) -> Bool)
      #|  (r : (A) -> Bool)
      #|  (n0 : Num)
      #|  IN((r : (A) -> Bool), (R : ((A) -> Bool) -> Bool))
      #|  IN((d : (A) -> Bool), (Dn0 : ((A) -> Bool) -> Bool))
      #|  \226\136\131 r : (A) -> Bool, IN(r, (fn_ : (Num, (A) -> Bool) -> Bool)((n0 : Num))) && (d : (A) -> Bool) == INTER(r, (S : (Num, A) -> Bool)(n0))
      #|  (n0 : Num)
      #|  (Dn0 : ((A) -> Bool) -> Bool)
      #|  (d : (A) -> Bool)
      #|  SUBSET(INTER((r : (A) -> Bool), (S : (Num, A) -> Bool)((n0 : Num))), closure_of((top : Topology[A]), INTER(r, S(n0))))
      #|  (r : (A) -> Bool)
      #|  (n0 : Num)
      #|  (r : (A) -> Bool)
      #|  SUBSET(INTER((r : (A) -> Bool), (S : (Num, A) -> Bool)((n0 : Num))), topspace((top : Topology[A])))
      #|  IN((x : A), INTER((r : (A) -> Bool), (S : (Num, A) -> Bool)((n0 : Num))))
      #|  (r : (A) -> Bool)
      #|  (n0 : Num)
      #|  (Dn : (Num, (A) -> Bool) -> Bool)((n0 : Num))
      #|  INTER((r : (A) -> Bool), (S : (Num, A) -> Bool)((n0 : Num)))
      #|  closure_of((top : Topology[A]), INTER((r : (A) -> Bool), (S : (Num, A) -> Bool)((n0 : Num))))
      #|  IN((x : A), (P : (Num, A) -> Bool)((n0 : Num)))
      #|  \226\136\131 r : (A) -> Bool, IN(r, (fn_ : (Num, (A) -> Bool) -> Bool)((n0 : Num))) && IN((x : A), r)
      #|  IN((x : A), (s : (A) -> Bool))
      #|  IN((x : A), (P : (Num, A) -> Bool)((n0 : Num)))
      #|  (n0 : Num)
      #|  (s : (A) -> Bool)
      #|  (x : A)
      #|  {closure_of((top : Topology[A]), (d : (A) -> Bool)) | IN(d, UNIONS({(Dn : (Num, (A) -> Bool) -> Bool)((n : Num)) | IN(n, UNIV)}))}
      #|  (S : (Num, A) -> Bool)
      #|  (top : Topology[A])
      #|  locally_finite_in((top : Topology[A]), UNIONS({(Dn : (Num, (A) -> Bool) -> Bool)((n : Num)) | IN(n, UNIV)}))
      #|  \226\136\128 n : Num, \226\136\128 s : (A) -> Bool, IN(s, (Dn : (Num, (A) -> Bool) -> Bool)(n)) \226\134\146 SUBSET(s, (S : (Num, A) -> Bool)(n))
      #|  (s : (A) -> Bool) == INTER((r : (A) -> Bool), (S : (Num, A) -> Bool)((n : Num)))
      #|  !(INTER((s : (A) -> Bool), (O : (A) -> Bool)) == {})
      #|  (r : (A) -> Bool)
      #|  (r : (A) -> Bool)
      #|  (s : (A) -> Bool)
      #|  IMAGE((r : (A) -> Bool) => INTER(r, (S : (Num, A) -> Bool)((n : Num))), {(r : (A) -> Bool) | IN(r, (fn_ : (Num, (A) -> Bool) -> Bool)(n)) && !(INTER(r, (O : (A) -> Bool)) == {})})
      #|  (O : (A) -> Bool)
      #|  (O : (A) -> Bool)
      #|  (x : A)
      #|  (n : Num)
      #|  (x : A)
      #|  (n : Num)
      #|  (r : (A) -> Bool)
      #|  (r : (A) -> Bool)
      #|  \226\136\128 n : Num, locally_finite_in((top : Topology[A]), (Dn : (Num, (A) -> Bool) -> Bool)(n))
      #|  (Dn : (Num, (A) -> Bool) -> Bool) == ((n : Num) => {INTER(r, (S : (Num, A) -> Bool)(n)) | r : (A) -> Bool | IN(r, (fn_ : (Num, (A) -> Bool) -> Bool)(n))})
      #|  INTER((s : (A) -> Bool), (t : (A) -> Bool)) == {} \226\134\146 INTER(t, DIFF(s, (a : (A) -> Bool))) == {}
      #|  (m : Num)
      #|  (n : Num)
      #|  (P : (Num, A) -> Bool)
      #|  INTER((s : (A) -> Bool), (t : (A) -> Bool)) == {} \226\134\146 INTER(DIFF(s, (a : (A) -> Bool)), t) == {}
      #|  (n : Num)
      #|  (m : Num)
      #|  (P : (Num, A) -> Bool)
      #|  !((m : Num) == (n : Num)) \226\134\146 m < n || n < m
      #|  \226\136\128 m : Num, \226\136\128 n : Num, !(m == n) \226\134\146 INTER((S : (Num, A) -> Bool)(m), S(n)) == {}
      #|  (top : Topology[A])
      #|  UNIONS({(S : (Num, A) -> Bool)((n : Num)) | IN(n, UNIV)}) == topspace((top : Topology[A]))
      #|  (top : Topology[A])
      #|  locally_finite_in((top : Topology[A]), {(S : (Num, A) -> Bool)((n : Num)) | IN(n, UNIV)})
      #|  (S : (Num, A) -> Bool) == ((n : Num) => DIFF((P : (Num, A) -> Bool)(n), UNIONS({P((k : Num)) | k < n})))
      #|  (r : (A) -> Bool)
      #|  (n0 : Num)
      #|  (P : (Num, A) -> Bool)((n0 : Num))
      #|  IN((r : (A) -> Bool), (R : ((A) -> Bool) -> Bool))
      #|  \226\136\131 n0 : Num, IN((r : (A) -> Bool), (fn_ : (Num, (A) -> Bool) -> Bool)(n0))
      #|  (r : (A) -> Bool)
      #|  IN((x : A), UNIONS((R : ((A) -> Bool) -> Bool)))
      #|  (x : A)
      #|  UNIONS({(P : (Num, A) -> Bool)((n : Num)) | IN(n, UNIV)}) == topspace((top : Topology[A]))
      #|  \226\136\128 n : Num, open_in((top : Topology[A]), (P : (Num, A) -> Bool)(n))
      #|  (P : (Num, A) -> Bool) == ((n : Num) => UNIONS((fn_ : (Num, (A) -> Bool) -> Bool)(n)))
      #|  \226\136\128 n : Num, SUBSET((fn_ : (Num, (A) -> Bool) -> Bool)(n), (R : ((A) -> Bool) -> Bool))
      #|  (fn_ : (Num, (A) -> Bool) -> Bool)
      #|  \226\136\128 top : Topology[A], \226\136\128 U : ((A) -> Bool) -> Bool, \226\136\128 R : ((A) -> Bool) -> Bool, (\226\136\128 r : (A) -> Bool, IN(r, R) \226\134\146 open_in(top, r)) && UNIONS(R) == topspace(top) && (\226\136\128 r : (A) -> Bool, IN(r, R) \226\134\146 (\226\136\131 u : (A) -> Bool, IN(u, U) && SUBSET(closure_of(top, r), u))) && sigma_locally_finite_in(top, R) \226\134\146 (\226\136\131 V : ((A) -> Bool) -> Bool, (\226\136\128 v : (A) -> Bool, IN(v, V) \226\134\146 closed_in(top, v)) && UNIONS(V) == topspace(top) && (\226\136\128 v : (A) -> Bool, IN(v, V) \226\134\146 (\226\136\131 u : (A) -> Bool, IN(u, U) && SUBSET(v, u))) && locally_finite_in(top, V))
      #|  (w : (A) -> Bool)
      #|  (f : ((A) -> Bool, A) -> Bool)((w : (A) -> Bool))
      #|  UNIONS({(v' : (A) -> Bool) | IN(v', (V : ((A) -> Bool) -> Bool)) && (f : ((A) -> Bool, A) -> Bool)(v') == f((w : (A) -> Bool))})
      #|  (w : (A) -> Bool)
      #|  (w : (A) -> Bool)
      #|  (w : (A) -> Bool)
      #|  IN((x : A), UNIONS({(v : (A) -> Bool) | IN(v, (V : ((A) -> Bool) -> Bool)) && (f : ((A) -> Bool, A) -> Bool)(v) == (u0 : (A) -> Bool)}))
      #|  (u0 : (A) -> Bool)
      #|  (t : (A) -> Bool)
      #|  (x : A)
      #|  UNIONS({UNIONS({(v : (A) -> Bool) | IN(v, (V : ((A) -> Bool) -> Bool)) && (f : ((A) -> Bool, A) -> Bool)(v) == (u : (A) -> Bool)}) | IN(u, (S : ((A) -> Bool) -> Bool))}) == UNIONS({(v : (A) -> Bool) | IN(v, V) && IN(f(v), S)})
      #|  (S : ((A) -> Bool) -> Bool)
      #|  (v : (A) -> Bool)
      #|  (f : ((A) -> Bool, A) -> Bool)((v : (A) -> Bool))
      #|  (v : (A) -> Bool)
      #|  IN((x : A), UNIONS((V : ((A) -> Bool) -> Bool)))
      #|  (x : A)
      #|  (u : (A) -> Bool)
      #|  (u : (A) -> Bool)
      #|  (u : (A) -> Bool)
      #|  (u : (A) -> Bool) => UNIONS({(v : (A) -> Bool) | IN(v, (V : ((A) -> Bool) -> Bool)) && (f : ((A) -> Bool, A) -> Bool)(v) == u})
      #|  (f : ((A) -> Bool, A) -> Bool)
      #|  \226\136\131 f : ((A) -> Bool, A) -> Bool, \226\136\128 v : (A) -> Bool, IN(v, (V : ((A) -> Bool) -> Bool)) \226\134\146 IN(f(v), (U : ((A) -> Bool) -> Bool)) && SUBSET(v, f(v))
      #|  (V : ((A) -> Bool) -> Bool)
      #|  (U : ((A) -> Bool) -> Bool)
      #|  \226\136\128 top : Topology[A], \226\136\128 U : ((A) -> Bool) -> Bool, (\226\136\128 U' : ((A) -> Bool) -> Bool, (\226\136\128 u : (A) -> Bool, IN(u, U') \226\134\146 open_in(top, u)) && UNIONS(U') == topspace(top) \226\134\146 (\226\136\131 V : ((A) -> Bool) -> Bool, (\226\136\128 v : (A) -> Bool, IN(v, V) \226\134\146 closed_in(top, v)) && UNIONS(V) == topspace(top) && (\226\136\128 v : (A) -> Bool, IN(v, V) \226\134\146 (\226\136\131 u : (A) -> Bool, IN(u, U') && SUBSET(v, u))) && (\226\136\128 W : ((A) -> Bool) -> Bool, SUBSET(W, V) \226\134\146 closed_in(top, UNIONS(W))))) && (\226\136\128 u : (A) -> Bool, IN(u, U) \226\134\146 open_in(top, u)) && UNIONS(U) == topspace(top) \226\134\146 (\226\136\131 c : ((A) -> Bool, A) -> Bool, (\226\136\128 u : (A) -> Bool, IN(u, U) \226\134\146 closed_in(top, c(u))) && (\226\136\128 u : (A) -> Bool, IN(u, U) \226\134\146 SUBSET(c(u), u)) && UNIONS({c((u : (A) -> Bool)) | IN(u, U)}) == topspace(top) && (\226\136\128 S : ((A) -> Bool) -> Bool, SUBSET(S, U) \226\134\146 closed_in(top, UNIONS({c((u : (A) -> Bool)) | IN(u, S)}))))
      #|  SUBSET(UNIONS(DIFF((V : ((A) -> Bool) -> Bool), (V1 : ((A) -> Bool) -> Bool))), DIFF(topspace((top : Topology[A])), (t : (A) -> Bool)))
      #|  IN((w : (A) -> Bool), (V1 : ((A) -> Bool) -> Bool))
      #|  (w : (A) -> Bool)
      #|  SUBSET(UNIONS((V1 : ((A) -> Bool) -> Bool)), DIFF(topspace((top : Topology[A])), (s : (A) -> Bool)))
      #|  DIFF(topspace((top : Topology[A])), UNIONS(DIFF((V : ((A) -> Bool) -> Bool), (V1 : ((A) -> Bool) -> Bool))))
      #|  DIFF(topspace((top : Topology[A])), UNIONS((V1 : ((A) -> Bool) -> Bool)))
      #|  SUBSET((V1 : ((A) -> Bool) -> Bool), (V : ((A) -> Bool) -> Bool))
      #|  UNION(UNIONS((V1 : ((A) -> Bool) -> Bool)), UNIONS(DIFF((V : ((A) -> Bool) -> Bool), V1))) == topspace((top : Topology[A]))
      #|  (v : (A) -> Bool)
      #|  (v : (A) -> Bool)
      #|  \226\136\128 v : (A) -> Bool, IN(v, DIFF((V : ((A) -> Bool) -> Bool), (V1 : ((A) -> Bool) -> Bool))) \226\134\146 SUBSET(v, DIFF(topspace((top : Topology[A])), (t : (A) -> Bool)))
      #|  closed_in((top : Topology[A]), UNIONS(DIFF((V : ((A) -> Bool) -> Bool), (V1 : ((A) -> Bool) -> Bool))))
      #|  closed_in((top : Topology[A]), UNIONS((V1 : ((A) -> Bool) -> Bool)))
      #|  SUBSET((V1 : ((A) -> Bool) -> Bool), (V : ((A) -> Bool) -> Bool))
      #|  (V1 : ((A) -> Bool) -> Bool) == {(v : (A) -> Bool) | IN(v, (V : ((A) -> Bool) -> Bool)) && SUBSET(v, DIFF(topspace((top : Topology[A])), (s : (A) -> Bool)))}
      #|  (u : (A) -> Bool)
      #|  (v : (A) -> Bool)
      #|  (v : (A) -> Bool)
      #|  \226\136\128 v : (A) -> Bool, IN(v, (V : ((A) -> Bool) -> Bool)) \226\134\146 SUBSET(v, DIFF(topspace((top : Topology[A])), (s : (A) -> Bool))) || SUBSET(v, DIFF(topspace(top), (t : (A) -> Bool)))
      #|  (V : ((A) -> Bool) -> Bool)
      #|  {DIFF(topspace((top : Topology[A])), (s : (A) -> Bool)), DIFF(topspace(top), (t : (A) -> Bool))}
      #|  SUBSET((s : (A) -> Bool), topspace((top : Topology[A]))) && SUBSET((t : (A) -> Bool), topspace(top))
      #|  (t : (A) -> Bool)
      #|  (s : (A) -> Bool)
      #|  \226\136\128 top : Topology[A], (\226\136\128 U : ((A) -> Bool) -> Bool, (\226\136\128 u : (A) -> Bool, IN(u, U) \226\134\146 open_in(top, u)) && UNIONS(U) == topspace(top) \226\134\146 (\226\136\131 V : ((A) -> Bool) -> Bool, (\226\136\128 v : (A) -> Bool, IN(v, V) \226\134\146 closed_in(top, v)) && UNIONS(V) == topspace(top) && (\226\136\128 v : (A) -> Bool, IN(v, V) \226\134\146 (\226\136\131 u : (A) -> Bool, IN(u, U) && SUBSET(v, u))) && (\226\136\128 W : ((A) -> Bool) -> Bool, SUBSET(W, V) \226\134\146 closed_in(top, UNIONS(W))))) \226\134\146 normal_space(top)
      #|  {(a : A)}
      #|  (a : A)
      #|  (s : (A) -> Bool) == {}
      #|  \226\136\128 s : (A) -> Bool, (\226\136\128 x : A, \226\136\128 y : A, IN(x, s) && IN(y, s) \226\134\146 x == y) \226\134\146 FINITE(s)
      #|  !(INTER((t : (A) -> Bool), DIFF(topspace((top : Topology[A])), closure_of(top, (R : (A) -> Bool)))) == {})
      #|  (R : (A) -> Bool)
      #|  SUBSET(INTER((f : (K, A) -> Bool)((k0 : K)), (R : (A) -> Bool)), closure_of((top : Topology[A]), R))
      #|  (k0 : K)
      #|  (t : (A) -> Bool)
      #|  ({} : ((A) -> Bool) -> Bool)
      #|  DIFF(topspace((top : Topology[A])), closure_of(top, (R : (A) -> Bool)))
      #|  (k0 : K)
      #|  (k0 : K)
      #|  (t : (A) -> Bool)
      #|  !(INTER(INTER((f : (K, A) -> Bool)((k2 : K)), (R : (A) -> Bool)), (v1 : (A) -> Bool)) == {})
      #|  !(INTER(INTER((f : (K, A) -> Bool)((k1 : K)), (R : (A) -> Bool)), (v1 : (A) -> Bool)) == {})
      #|  (k2 : K)
      #|  (k1 : K)
      #|  IMAGE((k : K) => INTER((f : (K, A) -> Bool)(k), (R : (A) -> Bool)), {(k : K) | IN(k, (s : (K) -> Bool)) && !(INTER(INTER(f(k), R), (v1 : (A) -> Bool)) == {})})
      #|  (v1 : (A) -> Bool)
      #|  (v1 : (A) -> Bool)
      #|  IN((x : A), (S' : (A) -> Bool))
      #|  IN((x : A), (S' : (A) -> Bool))
      #|  IN((x : A), closure_of((top : Topology[A]), (R : (A) -> Bool)))
      #|  (x : A)
      #|  SUBSET((a : (A) -> Bool), (t : (A) -> Bool)) \226\134\146 SUBSET(INTER(a, (r : (A) -> Bool)), t)
      #|  (k : K)
      #|  (k : K)
      #|  (d : (K, A) -> Bool)((k : K))
      #|  (x : A)
      #|  UNIONS({(d : (K, A) -> Bool)((k : K)) | IN(k, (s : (K) -> Bool))})
      #|  SUBSET((a : (A) -> Bool), (b : (A) -> Bool)) && SUBSET(a, (c : (A) -> Bool)) \226\134\146 SUBSET(a, INTER(b, c))
      #|  (k : K)
      #|  (k : K)
      #|  (k : K) => INTER((f : (K, A) -> Bool)(k), (R : (A) -> Bool))
      #|  SUBSET(DIFF(topspace((top : Topology[A])), (S' : (A) -> Bool)), (v0 : (A) -> Bool))
      #|  SUBSET((S' : (A) -> Bool), topspace((top : Topology[A])))
      #|  DISJOINT((u0 : (A) -> Bool), (v0 : (A) -> Bool))
      #|  SUBSET((u0 : (A) -> Bool), topspace((top : Topology[A])))
      #|  DIFF(topspace((top : Topology[A])), (v0 : (A) -> Bool))
      #|  (u0 : (A) -> Bool)
      #|  (v0 : (A) -> Bool)
      #|  (u0 : (A) -> Bool)
      #|  SUBSET((d : (A) -> Bool), (s : (A) -> Bool)) && SUBSET(s, (u : (A) -> Bool)) \226\134\146 INTER(d, DIFF(u, s)) == {}
      #|  DIFF(topspace((top : Topology[A])), (S' : (A) -> Bool))
      #|  UNIONS({(d : (K, A) -> Bool)((k : K)) | IN(k, (s : (K) -> Bool))})
      #|  (R : (A) -> Bool)
      #|  \226\136\131 R : (A) -> Bool, open_in((top : Topology[A]), R) && SUBSET(UNIONS({(d : (K, A) -> Bool)((k : K)) | IN(k, (s : (K) -> Bool))}), R) && SUBSET(closure_of(top, R), (S' : (A) -> Bool))
      #|  (k' : K)
      #|  (k0 : K)
      #|  pairwise((a : K) => (b : K) => DISJOINT((f : (K, A) -> Bool)(a), f(b)), (s : (K) -> Bool))
      #|  !(INTER((f : (K, A) -> Bool)((k0 : K)), f((k' : K))) == {})
      #|  (!(p : Bool) \226\134\146 false) \226\134\146 p
      #|  (k' : K)
      #|  \226\136\128 k' : K, IN(k', (s : (K) -> Bool)) && !(INTER((f : (K, A) -> Bool)((k0 : K)), f(k')) == {}) \226\134\146 k' == k0
      #|  (k2 : K)
      #|  (k1 : K)
      #|  (f : (K, A) -> Bool)((k0 : K))
      #|  (k0 : K)
      #|  (t : (A) -> Bool)
      #|  (x : A)
      #|  SUBSET(UNIONS({(d : (K, A) -> Bool)((k : K)) | IN(k, (s : (K) -> Bool))}), (S' : (A) -> Bool))
      #|  (v0 : (A) -> Bool)
      #|  (y : A)
      #|  (v0 : (A) -> Bool)
      #|  (v0 : (A) -> Bool)
      #|  (x : A)
      #|  open_in((top : Topology[A]), (S' : (A) -> Bool))
      #|  (S' : (A) -> Bool) == {(x : A) | \226\136\131 v : (A) -> Bool, open_in((top : Topology[A]), v) && IN(x, v) && (\226\136\128 k1 : K, \226\136\128 k2 : K, IN(k1, (s : (K) -> Bool)) && IN(k2, s) && !(INTER(v, (f : (K, A) -> Bool)(k1)) == {}) && !(INTER(v, f(k2)) == {}) \226\134\146 k1 == k2)}
      #|  \226\136\128 top : Topology[A], \226\136\128 s : (K) -> Bool, \226\136\128 f : (K, A) -> Bool, \226\136\128 d : (K, A) -> Bool, normal_space(top) && (\226\136\128 k : K, IN(k, s) \226\134\146 open_in(top, f(k))) && pairwise((a : K) => (b : K) => DISJOINT(f(a), f(b)), s) && (\226\136\128 k : K, IN(k, s) \226\134\146 SUBSET(d(k), f(k))) && closed_in(top, UNIONS({d((k : K)) | IN(k, s)})) \226\134\146 (\226\136\131 w : (K, A) -> Bool, (\226\136\128 k : K, IN(k, s) \226\134\146 open_in(top, w(k))) && (\226\136\128 k : K, IN(k, s) \226\134\146 SUBSET(d(k), w(k))) && (\226\136\128 k : K, IN(k, s) \226\134\146 SUBSET(w(k), f(k))) && locally_finite_in(top, {w((k : K)) | IN(k, s)}))
      #|  (W : ((A) -> Bool) -> Bool)
      #|  (W : ((A) -> Bool) -> Bool)
      #|  (U : ((A) -> Bool) -> Bool)
      #|  (C : ((A) -> Bool) -> Bool)
      #|  (C : ((A) -> Bool) -> Bool)
      #|  (B : ((A) -> Bool) -> Bool)
      #|  (B : ((A) -> Bool) -> Bool)
      #|  (top : Topology[A])
      #|  (U : ((A) -> Bool) -> Bool)
      #|  \226\136\128 top : Topology[A], regular_space(top) && (\226\136\128 U : ((A) -> Bool) -> Bool, (\226\136\128 u : (A) -> Bool, IN(u, U) \226\134\146 open_in(top, u)) && UNIONS(U) == topspace(top) \226\134\146 (\226\136\131 V : ((A) -> Bool) -> Bool, (\226\136\128 v : (A) -> Bool, IN(v, V) \226\134\146 closed_in(top, v)) && UNIONS(V) == topspace(top) && (\226\136\128 v : (A) -> Bool, IN(v, V) \226\134\146 (\226\136\131 u : (A) -> Bool, IN(u, U) && SUBSET(v, u))) && locally_finite_in(top, V))) \226\134\146 paracompact_space(top)
      #|  (R : ((A) -> Bool) -> Bool)
      #|  (U : ((A) -> Bool) -> Bool)
      #|  (top : Topology[A])
      #|  (nn : Num)
      #|  (nn : Num) => {(EE : (Num, (A) -> Bool, A) -> Bool)(nn, (w : (A) -> Bool)) | IN(w, (W : ((A) -> Bool) -> Bool))}
      #|  closure_of((top : Topology[A]), (ww : (A) -> Bool))
      #|  (u : (A) -> Bool)
      #|  (ww : (A) -> Bool)
      #|  \226\136\131 u : (A) -> Bool, IN(u, (U : ((A) -> Bool) -> Bool)) && SUBSET(closure_of((top : Topology[A]), (ww : (A) -> Bool)), u)
      #|  (C : (Num, (A) -> Bool, A) -> Bool)(SUC((nn : Num)), (ww : (A) -> Bool))
      #|  (VV : (Num, (A) -> Bool, A) -> Bool)(SUC((nn : Num)), (ww : (A) -> Bool))
      #|  SUBSET((EE : (Num, (A) -> Bool, A) -> Bool)((nn : Num), (ww : (A) -> Bool)), ww)
      #|  (nn : Num)
      #|  (F' : ((A) -> Bool) -> Bool)
      #|  (r : (A) -> Bool)
      #|  (x : A)
      #|  (w : (A) -> Bool)
      #|  (n : Num)
      #|  {(EE : (Num, (A) -> Bool, A) -> Bool)((n : Num), (w'' : (A) -> Bool)) | IN(w'', (W : ((A) -> Bool) -> Bool))}
      #|  (EE : (Num, (A) -> Bool, A) -> Bool)((n : Num), (w : (A) -> Bool))
      #|  IN((x : A), UNIONS({(cc : ((A) -> Bool, A) -> Bool)((u : (A) -> Bool)) | IN(u, {(VV : (Num, (A) -> Bool, A) -> Bool)(SUC((n : Num)), (w : (A) -> Bool)) | IN(n, UNIV) && IN(w, (W : ((A) -> Bool) -> Bool))})}))
      #|  (x : A)
      #|  (VV : (Num, (A) -> Bool, A) -> Bool)(SUC((nn : Num)), (w' : (A) -> Bool))
      #|  (nn : Num)
      #|  (F' : ((A) -> Bool) -> Bool)
      #|  (s : (A) -> Bool)
      #|  (nn : Num)
      #|  (nn : Num)
      #|  (F' : ((A) -> Bool) -> Bool)
      #|  (r : (A) -> Bool)
      #|  UNIONS({{(EE : (Num, (A) -> Bool, A) -> Bool)((n : Num), (w : (A) -> Bool)) | IN(w, (W : ((A) -> Bool) -> Bool))} | IN(n, UNIV)})
      #|  (EE : (Num, (A) -> Bool, A) -> Bool)
      #|  (w : (A) -> Bool) => (cc : ((A) -> Bool, A) -> Bool)((VV : (Num, (A) -> Bool, A) -> Bool)(SUC((nn : Num)), w))
      #|  (w : (A) -> Bool) => (VV : (Num, (A) -> Bool, A) -> Bool)(SUC((nn : Num)), w)
      #|  (W : ((A) -> Bool) -> Bool)
      #|  (top : Topology[A])
      #|  (nn : Num)
      #|  \226\136\128 n : Num, \226\136\131 EE : ((A) -> Bool, A) -> Bool, (\226\136\128 w : (A) -> Bool, IN(w, (W : ((A) -> Bool) -> Bool)) \226\134\146 open_in((top : Topology[A]), EE(w))) && (\226\136\128 w : (A) -> Bool, IN(w, W) \226\134\146 SUBSET((cc : ((A) -> Bool, A) -> Bool)((VV : (Num, (A) -> Bool, A) -> Bool)(SUC(n), w)), EE(w))) && (\226\136\128 w : (A) -> Bool, IN(w, W) \226\134\146 SUBSET(EE(w), VV(SUC(n), w))) && locally_finite_in(top, {EE((w : (A) -> Bool)) | IN(w, W)})
      #|  (cc : ((A) -> Bool, A) -> Bool)
      #|  (w0 : (A) -> Bool)
      #|  (n0 : Num)
      #|  (VV : (Num, (A) -> Bool, A) -> Bool)(SUC((n0 : Num)), (w0 : (A) -> Bool))
      #|  (w0 : (A) -> Bool)
      #|  (n0 : Num)
      #|  (x : A)
      #|  (x : A)
      #|  (ww : (A) -> Bool)
      #|  (nn : Num)
      #|  {(VV : (Num, (A) -> Bool, A) -> Bool)(SUC((n : Num)), (w : (A) -> Bool)) | IN(n, UNIV) && IN(w, (W : ((A) -> Bool) -> Bool))}
      #|  (top : Topology[A])
      #|  (x : A)
      #|  (v : (A) -> Bool)
      #|  (n0 : Num)
      #|  !(p : Bool) == (p \226\134\146 false)
      #|  (v : (A) -> Bool)
      #|  SUC((n0 : Num))
      #|  !(p : Bool) == (p \226\134\146 false)
      #|  (v : (A) -> Bool)
      #|  (s : (A) -> Bool)
      #|  !((p : Bool) && (q : Bool)) == (p \226\134\146 !q)
      #|  (n0 : Num)
      #|  (mn : (Num, A) -> Bool)((n0 : Num))
      #|  (n0 : Num)
      #|  SUC((n0 : Num))
      #|  (mn : (Num, A) -> Bool)(SUC((n0 : Num)))
      #|  (n0 : Num)
      #|  woset((ord : ((A) -> Bool, (A) -> Bool) -> Bool))
      #|  (mn : (Num, A) -> Bool)(SUC((n0 : Num))) == mn(n0)
      #|  (w_min : (A) -> Bool)
      #|  0
      #|  (mn : (Num, A) -> Bool)(0)
      #|  (kk : Num)
      #|  (kk : Num)
      #|  (z : (A) -> Bool)
      #|  {(mn : (Num, A) -> Bool)((k : Num)) | IN(k, UNIV)}
      #|  !((p : Bool) && (q : Bool)) == (p \226\134\146 !q)
      #|  (x : A)
      #|  (mn : (Num, A) -> Bool)(SUC((k : Num)))
      #|  (k : Num)
      #|  !IN((x : A), (C : (Num, (A) -> Bool, A) -> Bool)((k : Num), (mn : (Num, A) -> Bool)(k)))
      #|  (mn : (Num, A) -> Bool)((k : Num)) == mn(SUC(k))
      #|  (mn : (Num, A) -> Bool)((k : Num))
      #|  (mn : (Num, A) -> Bool)(SUC((k : Num)))
      #|  (k : Num)
      #|  SUC((k : Num))
      #|  \226\136\128 k : Num, (ord : ((A) -> Bool, (A) -> Bool) -> Bool)((mn : (Num, A) -> Bool)(SUC(k)), mn(k))
      #|  (mn : (Num, A) -> Bool)
      #|  IN((x : A), UNIONS({(C : (Num, (A) -> Bool, A) -> Bool)((n : Num), (w : (A) -> Bool)) | IN(w, (W : ((A) -> Bool) -> Bool))}))
      #|  (n : Num)
      #|  {(w : (A) -> Bool) | IN(w, (W : ((A) -> Bool) -> Bool)) && IN((x : A), (C : (Num, (A) -> Bool, A) -> Bool)((n : Num), w))}
      #|  \226\136\128 n : Num, \226\136\131 w0 : (A) -> Bool, IN(w0, (W : ((A) -> Bool) -> Bool)) && IN((x : A), (C : (Num, (A) -> Bool, A) -> Bool)(n, w0)) && (\226\136\128 v : (A) -> Bool, IN(v, W) && IN(x, C(n, v)) \226\134\146 (ord : ((A) -> Bool, (A) -> Bool) -> Bool)(w0, v))
      #|  (x : A)
      #|  \226\136\128 x : A, IN(x, topspace((top : Topology[A]))) \226\134\146 (\226\136\131 n : Num, \226\136\131 w : (A) -> Bool, IN(w, (W : ((A) -> Bool) -> Bool)) && IN(x, (VV : (Num, (A) -> Bool, A) -> Bool)(SUC(n), w)))
      #|  INTER((VV : (Num, (A) -> Bool, A) -> Bool)((n : Num), (w2 : (A) -> Bool)), (C : (Num, (A) -> Bool, A) -> Bool)(n, (w1 : (A) -> Bool))) == {}
      #|  (w1 : (A) -> Bool)
      #|  (C : (Num, (A) -> Bool, A) -> Bool)((n : Num), (w1 : (A) -> Bool))
      #|  (y : A)
      #|  SUBSET((C : (Num, (A) -> Bool, A) -> Bool)((n : Num), (w1 : (A) -> Bool)), UNIONS({C(n, (v : (A) -> Bool)) | IN(v, (W : ((A) -> Bool) -> Bool)) && !(v == (w2 : (A) -> Bool))}))
      #|  SUBSET((VV : (Num, (A) -> Bool, A) -> Bool)((n : Num), (w1 : (A) -> Bool)), (C : (Num, (A) -> Bool, A) -> Bool)(n, w1))
      #|  \226\136\128 n : Num, \226\136\128 w1 : (A) -> Bool, \226\136\128 w2 : (A) -> Bool, IN(w1, (W : ((A) -> Bool) -> Bool)) && IN(w2, W) && !(w1 == w2) \226\134\146 INTER((VV : (Num, (A) -> Bool, A) -> Bool)(n, w1), VV(n, w2)) == {}
      #|  (v : (A) -> Bool)
      #|  (C : (Num, (A) -> Bool, A) -> Bool)((n : Num), (v : (A) -> Bool))
      #|  IN((y : A), UNIONS({(C : (Num, (A) -> Bool, A) -> Bool)((n : Num), (v' : (A) -> Bool)) | IN(v', (W : ((A) -> Bool) -> Bool)) && !(v' == (w : (A) -> Bool))}))
      #|  (!(p : Bool) \226\134\146 false) \226\134\146 p
      #|  (v : (A) -> Bool) == (w : (A) -> Bool)
      #|  IN((y : A), UNIONS({(C : (Num, (A) -> Bool, A) -> Bool)((n : Num), (v : (A) -> Bool)) | IN(v, (W : ((A) -> Bool) -> Bool))}))
      #|  \226\136\131 v : (A) -> Bool, IN(v, (W : ((A) -> Bool) -> Bool)) && IN((y : A), (C : (Num, (A) -> Bool, A) -> Bool)((n : Num), v))
      #|  (n : Num)
      #|  (y : A)
      #|  \226\136\128 n : Num, \226\136\128 w : (A) -> Bool, IN(w, (W : ((A) -> Bool) -> Bool)) \226\134\146 SUBSET((VV : (Num, (A) -> Bool, A) -> Bool)(n, w), (C : (Num, (A) -> Bool, A) -> Bool)(n, w))
      #|  {(C : (Num, (A) -> Bool, A) -> Bool)((n : Num), (w' : (A) -> Bool)) | IN(w', {(v : (A) -> Bool) | IN(v, (W : ((A) -> Bool) -> Bool)) && !(v == (w : (A) -> Bool))})} == {C(n, (v : (A) -> Bool)) | IN(v, W) && !(v == w)}
      #|  {(v : (A) -> Bool) | IN(v, (W : ((A) -> Bool) -> Bool)) && !(v == (w : (A) -> Bool))}
      #|  (n : Num)
      #|  \226\136\128 n : Num, \226\136\128 w : (A) -> Bool, IN(w, (W : ((A) -> Bool) -> Bool)) \226\134\146 open_in((top : Topology[A]), (VV : (Num, (A) -> Bool, A) -> Bool)(n, w))
      #|  (VV : (Num, (A) -> Bool, A) -> Bool) == ((n : Num) => (w : (A) -> Bool) => DIFF(topspace((top : Topology[A])), UNIONS({(C : (Num, (A) -> Bool, A) -> Bool)(n, (v : (A) -> Bool)) | IN(v, (W : ((A) -> Bool) -> Bool)) && !(v == w)})))
      #|  (w2 : (A) -> Bool)
      #|  (C : (Num, (A) -> Bool, A) -> Bool)((n : Num), (w2 : (A) -> Bool))
      #|  (y : A)
      #|  SUBSET((C : (Num, (A) -> Bool, A) -> Bool)((n : Num), (w2 : (A) -> Bool)), UNIONS({C(n, (v : (A) -> Bool)) | IN(v, (W : ((A) -> Bool) -> Bool)) && (ord : ((A) -> Bool, (A) -> Bool) -> Bool)(v, (w1 : (A) -> Bool)) && !(v == w1)}))
      #|  (w1 : (A) -> Bool)
      #|  (n : Num)
      #|  SUBSET((C : (Num, (A) -> Bool, A) -> Bool)(SUC((n : Num)), (w1 : (A) -> Bool)), DIFF(w1, UNIONS({C(n, (v : (A) -> Bool)) | IN(v, (W : ((A) -> Bool) -> Bool)) && (ord : ((A) -> Bool, (A) -> Bool) -> Bool)(v, w1) && !(v == w1)})))
      #|  \226\136\128 n : Num, \226\136\128 w1 : (A) -> Bool, \226\136\128 w2 : (A) -> Bool, IN(w1, (W : ((A) -> Bool) -> Bool)) && IN(w2, W) && (ord : ((A) -> Bool, (A) -> Bool) -> Bool)(w2, w1) && !(w2 == w1) \226\134\146 INTER((C : (Num, (A) -> Bool, A) -> Bool)(SUC(n), w1), C(n, w2)) == {}
      #|  (a : A)
      #|  UNIONS({UNIONS({(v : (A) -> Bool) | IN(v, (V2 : ((A) -> Bool) -> Bool)) && (g2 : ((A) -> Bool, A) -> Bool)(v) == w'}) | w' : (A) -> Bool | IN(w', (ss : ((A) -> Bool) -> Bool))}) == UNIONS({(v : (A) -> Bool) | IN(v, V2) && IN(g2(v), ss)})
      #|  (ss : ((A) -> Bool) -> Bool)
      #|  (v : (A) -> Bool)
      #|  (g2 : ((A) -> Bool, A) -> Bool)((v : (A) -> Bool))
      #|  UNIONS({(v' : (A) -> Bool) | IN(v', (V2 : ((A) -> Bool) -> Bool)) && (g2 : ((A) -> Bool, A) -> Bool)(v') == g2((v : (A) -> Bool))})
      #|  (v : (A) -> Bool)
      #|  (y : A)
      #|  (v : (A) -> Bool)
      #|  (y : A)
      #|  (v : (A) -> Bool)
      #|  (w' : (A) -> Bool)
      #|  (v : (A) -> Bool)
      #|  (v : (A) -> Bool)
      #|  (w' : (A) -> Bool)
      #|  (w' : (A) -> Bool)
      #|  (w' : (A) -> Bool) => UNIONS({(v : (A) -> Bool) | IN(v, (V2 : ((A) -> Bool) -> Bool)) && (g2 : ((A) -> Bool, A) -> Bool)(v) == w'})
      #|  (v : (A) -> Bool)
      #|  (w' : (A) -> Bool)
      #|  (w' : (A) -> Bool)
      #|  (oo : (A) -> Bool)
      #|  (v : (A) -> Bool)
      #|  IN((v : (A) -> Bool), (V2 : ((A) -> Bool) -> Bool))
      #|  (v : (A) -> Bool)
      #|  (g2 : ((A) -> Bool, A) -> Bool)
      #|  \226\136\131 g2 : ((A) -> Bool, A) -> Bool, \226\136\128 v : (A) -> Bool, IN(v, (V2 : ((A) -> Bool) -> Bool)) \226\134\146 IN(g2(v), (W : ((A) -> Bool) -> Bool)) && SUBSET(v, DIFF(g2(v), UNIONS({(C : (Num, (A) -> Bool, A) -> Bool)((n : Num), (u : (A) -> Bool)) | IN(u, W) && (ord : ((A) -> Bool, (A) -> Bool) -> Bool)(u, g2(v)) && !(u == g2(v))})))
      #|  (V2 : ((A) -> Bool) -> Bool)
      #|  woset((ord : ((A) -> Bool, (A) -> Bool) -> Bool))
      #|  (vv : (A) -> Bool)
      #|  (ss : (A) -> Bool)
      #|  !((p : Bool) && (q : Bool)) == (p \226\134\146 !q)
      #|  (ww : (A) -> Bool)
      #|  (ww : (A) -> Bool)
      #|  DIFF((ww : (A) -> Bool), UNIONS({(C : (Num, (A) -> Bool, A) -> Bool)((n : Num), (v : (A) -> Bool)) | IN(v, (W : ((A) -> Bool) -> Bool)) && (ord : ((A) -> Bool, (A) -> Bool) -> Bool)(v, ww) && !(v == ww)}))
      #|  (ww : (A) -> Bool)
      #|  IN((xx : A), UNIONS({(C : (Num, (A) -> Bool, A) -> Bool)((n : Num), (ww : (A) -> Bool)) | IN(ww, (W : ((A) -> Bool) -> Bool))}))
      #|  {(ww : (A) -> Bool) | IN(ww, (W : ((A) -> Bool) -> Bool)) && IN((xx : A), (C : (Num, (A) -> Bool, A) -> Bool)((n : Num), ww))}
      #|  (xx : A)
      #|  (w' : (A) -> Bool)
      #|  (w' : (A) -> Bool)
      #|  {(v : (A) -> Bool) | IN(v, (W : ((A) -> Bool) -> Bool)) && (ord : ((A) -> Bool, (A) -> Bool) -> Bool)(v, (w' : (A) -> Bool)) && !(v == w')}
      #|  (w' : (A) -> Bool)
      #|  {DIFF(w', UNIONS({(C : (Num, (A) -> Bool, A) -> Bool)((n : Num), (v : (A) -> Bool)) | IN(v, (W : ((A) -> Bool) -> Bool)) && (ord : ((A) -> Bool, (A) -> Bool) -> Bool)(v, w') && !(v == w')})) | w' : (A) -> Bool | IN(w', W)}
      #|  \226\136\131 c' : ((A) -> Bool, A) -> Bool, (\226\136\128 w' : (A) -> Bool, IN(w', (W : ((A) -> Bool) -> Bool)) \226\134\146 closed_in((top : Topology[A]), c'(w'))) && (\226\136\128 w' : (A) -> Bool, IN(w', W) \226\134\146 SUBSET(c'(w'), DIFF(w', UNIONS({(C : (Num, (A) -> Bool, A) -> Bool)((n : Num), (v : (A) -> Bool)) | IN(v, W) && (ord : ((A) -> Bool, (A) -> Bool) -> Bool)(v, w') && !(v == w')})))) && UNIONS({c'((w' : (A) -> Bool)) | IN(w', W)}) == topspace(top) && (\226\136\128 ss : ((A) -> Bool) -> Bool, SUBSET(ss, W) \226\134\146 closed_in(top, UNIONS({c'((w' : (A) -> Bool)) | IN(w', ss)})))
      #|  (n : Num)
      #|  \226\136\128 n : Num, \226\136\128 w : (A) -> Bool, IN(w, (W : ((A) -> Bool) -> Bool)) \226\134\146 SUBSET((C : (Num, (A) -> Bool, A) -> Bool)(SUC(n), w), DIFF(w, UNIONS({C(n, (v : (A) -> Bool)) | IN(v, W) && (ord : ((A) -> Bool, (A) -> Bool) -> Bool)(v, w) && !(v == w)})))
      #|  DIFF((w : (A) -> Bool), UNIONS({(C : (Num, (A) -> Bool, A) -> Bool)((n : Num), (v : (A) -> Bool)) | IN(v, (W : ((A) -> Bool) -> Bool)) && (ord : ((A) -> Bool, (A) -> Bool) -> Bool)(v, w) && !(v == w)}))
      #|  (w : (A) -> Bool)
      #|  (c' : ((A) -> Bool, A) -> Bool)
      #|  \226\136\131 c' : ((A) -> Bool, A) -> Bool, (\226\136\128 w : (A) -> Bool, IN(w, (W : ((A) -> Bool) -> Bool)) \226\134\146 closed_in((top : Topology[A]), c'(w))) && (\226\136\128 w : (A) -> Bool, IN(w, W) \226\134\146 SUBSET(c'(w), DIFF(w, UNIONS({(C : (Num, (A) -> Bool, A) -> Bool)((n : Num), (v : (A) -> Bool)) | IN(v, W) && (ord : ((A) -> Bool, (A) -> Bool) -> Bool)(v, w) && !(v == w)})))) && UNIONS({c'((w : (A) -> Bool)) | IN(w, W)}) == topspace(top) && (\226\136\128 ss : ((A) -> Bool) -> Bool, SUBSET(ss, W) \226\134\146 closed_in(top, UNIONS({c'((w : (A) -> Bool)) | IN(w, ss)})))
      #|  (\226\136\128 w : (A) -> Bool, IN(w, (W : ((A) -> Bool) -> Bool)) \226\134\146 closed_in((top : Topology[A]), (nxt : (((A) -> Bool, A) -> Bool, (A) -> Bool, A) -> Bool)((C : (Num, (A) -> Bool, A) -> Bool)((n : Num)), w))) && (\226\136\128 w : (A) -> Bool, IN(w, W) \226\134\146 SUBSET(nxt(C(n), w), DIFF(w, UNIONS({C(n, (v : (A) -> Bool)) | IN(v, W) && (ord : ((A) -> Bool, (A) -> Bool) -> Bool)(v, w) && !(v == w)})))) && UNIONS({nxt(C(n), (w : (A) -> Bool)) | IN(w, W)}) == topspace(top) && (\226\136\128 ss : ((A) -> Bool) -> Bool, SUBSET(ss, W) \226\134\146 closed_in(top, UNIONS({nxt(C(n), (w : (A) -> Bool)) | IN(w, ss)})))
      #|  (vv : (A) -> Bool)
      #|  (g : ((A) -> Bool, A) -> Bool)((vv : (A) -> Bool))
      #|  UNIONS({(v' : (A) -> Bool) | IN(v', (V : ((A) -> Bool) -> Bool)) && (g : ((A) -> Bool, A) -> Bool)(v') == g((vv : (A) -> Bool))})
      #|  (vv : (A) -> Bool)
      #|  (y : A)
      #|  (vv : (A) -> Bool)
      #|  (y : A)
      #|  (vv : (A) -> Bool)
      #|  (ww : (A) -> Bool)
      #|  UNIONS({UNIONS({(v : (A) -> Bool) | IN(v, (V : ((A) -> Bool) -> Bool)) && (g : ((A) -> Bool, A) -> Bool)(v) == (w : (A) -> Bool)}) | IN(w, (ss : ((A) -> Bool) -> Bool))}) == UNIONS({(v : (A) -> Bool) | IN(v, V) && IN(g(v), ss)})
      #|  (ss : ((A) -> Bool) -> Bool)
      #|  (v : (A) -> Bool)
      #|  (v : (A) -> Bool)
      #|  (g : ((A) -> Bool, A) -> Bool)((v : (A) -> Bool))
      #|  UNIONS({(v' : (A) -> Bool) | IN(v', (V : ((A) -> Bool) -> Bool)) && (g : ((A) -> Bool, A) -> Bool)(v') == g((v : (A) -> Bool))})
      #|  (v : (A) -> Bool)
      #|  (x : A)
      #|  (w : (A) -> Bool)
      #|  (v : (A) -> Bool)
      #|  (v : (A) -> Bool)
      #|  (w : (A) -> Bool)
      #|  (w : (A) -> Bool)
      #|  (w : (A) -> Bool) => UNIONS({(v : (A) -> Bool) | IN(v, (V : ((A) -> Bool) -> Bool)) && (g : ((A) -> Bool, A) -> Bool)(v) == w})
      #|  (v : (A) -> Bool)
      #|  (w' : (A) -> Bool)
      #|  (w' : (A) -> Bool)
      #|  (oo : (A) -> Bool)
      #|  (v : (A) -> Bool)
      #|  IN((v : (A) -> Bool), (V : ((A) -> Bool) -> Bool))
      #|  (v : (A) -> Bool)
      #|  (g : ((A) -> Bool, A) -> Bool)
      #|  \226\136\131 g : ((A) -> Bool, A) -> Bool, \226\136\128 v : (A) -> Bool, IN(v, (V : ((A) -> Bool) -> Bool)) \226\134\146 IN(g(v), (W : ((A) -> Bool) -> Bool)) && SUBSET(v, DIFF(g(v), UNIONS({(C : (Num, (A) -> Bool, A) -> Bool)((n : Num), (u : (A) -> Bool)) | IN(u, W) && (ord : ((A) -> Bool, (A) -> Bool) -> Bool)(u, g(v)) && !(u == g(v))})))
      #|  (V : ((A) -> Bool) -> Bool)
      #|  {DIFF(w, UNIONS({(C : (Num, (A) -> Bool, A) -> Bool)((n : Num), (v : (A) -> Bool)) | IN(v, (W : ((A) -> Bool) -> Bool)) && (ord : ((A) -> Bool, (A) -> Bool) -> Bool)(v, w) && !(v == w)})) | w : (A) -> Bool | IN(w, W)}
      #|  \226\136\131 c' : ((A) -> Bool, A) -> Bool, (\226\136\128 w : (A) -> Bool, IN(w, (W : ((A) -> Bool) -> Bool)) \226\134\146 closed_in((top : Topology[A]), c'(w))) && (\226\136\128 w : (A) -> Bool, IN(w, W) \226\134\146 SUBSET(c'(w), DIFF(w, UNIONS({(C : (Num, (A) -> Bool, A) -> Bool)((n : Num), (v : (A) -> Bool)) | IN(v, W) && (ord : ((A) -> Bool, (A) -> Bool) -> Bool)(v, w) && !(v == w)})))) && UNIONS({c'((w : (A) -> Bool)) | IN(w, W)}) == topspace(top) && (\226\136\128 ss : ((A) -> Bool) -> Bool, SUBSET(ss, W) \226\134\146 closed_in(top, UNIONS({c'((w : (A) -> Bool)) | IN(w, ss)})))
      #|  woset((ord : ((A) -> Bool, (A) -> Bool) -> Bool))
      #|  (vv : (A) -> Bool)
      #|  (ss : (A) -> Bool)
      #|  !((p : Bool) && (q : Bool)) == (p \226\134\146 !q)
      #|  (ww : (A) -> Bool)
      #|  (ww : (A) -> Bool)
      #|  DIFF((ww : (A) -> Bool), UNIONS({(C : (Num, (A) -> Bool, A) -> Bool)((n : Num), (v : (A) -> Bool)) | IN(v, (W : ((A) -> Bool) -> Bool)) && (ord : ((A) -> Bool, (A) -> Bool) -> Bool)(v, ww) && !(v == ww)}))
      #|  (ww : (A) -> Bool)
      #|  IN((xx : A), UNIONS({(C : (Num, (A) -> Bool, A) -> Bool)((n : Num), (w : (A) -> Bool)) | IN(w, (W : ((A) -> Bool) -> Bool))}))
      #|  {(w : (A) -> Bool) | IN(w, (W : ((A) -> Bool) -> Bool)) && IN((xx : A), (C : (Num, (A) -> Bool, A) -> Bool)((n : Num), w))}
      #|  (xx : A)
      #|  (ww : (A) -> Bool)
      #|  (ww : (A) -> Bool)
      #|  {(v : (A) -> Bool) | IN(v, (W : ((A) -> Bool) -> Bool)) && (ord : ((A) -> Bool, (A) -> Bool) -> Bool)(v, (w : (A) -> Bool)) && !(v == w)}
      #|  (w : (A) -> Bool)
      #|  (\226\136\128 w : (A) -> Bool, IN(w, (W : ((A) -> Bool) -> Bool)) \226\134\146 open_in((top : Topology[A]), DIFF(w, UNIONS({(C : (Num, (A) -> Bool, A) -> Bool)((n : Num), (v : (A) -> Bool)) | IN(v, W) && (ord : ((A) -> Bool, (A) -> Bool) -> Bool)(v, w) && !(v == w)})))) && UNIONS({DIFF(w, UNIONS({C(n, (v : (A) -> Bool)) | IN(v, W) && ord(v, w) && !(v == w)})) | w : (A) -> Bool | IN(w, W)}) == topspace(top)
      #|  \226\136\128 n : Num, (\226\136\128 w : (A) -> Bool, IN(w, (W : ((A) -> Bool) -> Bool)) \226\134\146 closed_in((top : Topology[A]), (C : (Num, (A) -> Bool, A) -> Bool)(n, w))) && (\226\136\128 w : (A) -> Bool, IN(w, W) \226\134\146 SUBSET(C(n, w), w)) && UNIONS({C(n, (w : (A) -> Bool)) | IN(w, W)}) == topspace(top) && (\226\136\128 ss : ((A) -> Bool) -> Bool, SUBSET(ss, W) \226\134\146 closed_in(top, UNIONS({C(n, (w : (A) -> Bool)) | IN(w, ss)})))
      #|  (C : (Num, (A) -> Bool, A) -> Bool)
      #|  (c : ((A) -> Bool, A) -> Bool) => (n : Num) => (nxt : (((A) -> Bool, A) -> Bool, (A) -> Bool, A) -> Bool)(c)
      #|  (c0 : ((A) -> Bool, A) -> Bool)
      #|  (nxt : (((A) -> Bool, A) -> Bool, (A) -> Bool, A) -> Bool) == ((c : ((A) -> Bool, A) -> Bool) => select((c' : ((A) -> Bool, A) -> Bool) => (\226\136\128 w : (A) -> Bool, IN(w, (W : ((A) -> Bool) -> Bool)) \226\134\146 closed_in((top : Topology[A]), c'(w))) && (\226\136\128 w : (A) -> Bool, IN(w, W) \226\134\146 SUBSET(c'(w), DIFF(w, UNIONS({c((v : (A) -> Bool)) | IN(v, W) && (ord : ((A) -> Bool, (A) -> Bool) -> Bool)(v, w) && !(v == w)})))) && UNIONS({c'((w : (A) -> Bool)) | IN(w, W)}) == topspace(top) && (\226\136\128 ss : ((A) -> Bool) -> Bool, SUBSET(ss, W) \226\134\146 closed_in(top, UNIONS({c'((w : (A) -> Bool)) | IN(w, ss)})))))
      #|  (c0 : ((A) -> Bool, A) -> Bool)
      #|  (W : ((A) -> Bool) -> Bool)
      #|  (top : Topology[A])
      #|  (ord : ((A) -> Bool, (A) -> Bool) -> Bool)
      #|  (W : ((A) -> Bool) -> Bool)
      #|  normal_space((top : Topology[A]))
      #|  \226\136\131 R : ((A) -> Bool) -> Bool, (\226\136\128 r : (A) -> Bool, IN(r, R) \226\134\146 open_in((top : Topology[A]), r)) && UNIONS(R) == topspace(top) && (\226\136\128 r : (A) -> Bool, IN(r, R) \226\134\146 (\226\136\131 u : (A) -> Bool, IN(u, (U : ((A) -> Bool) -> Bool)) && SUBSET(closure_of(top, r), u))) && sigma_locally_finite_in(top, R)
      #|  (W : ((A) -> Bool) -> Bool)
      #|  (U : ((A) -> Bool) -> Bool)
      #|  (top : Topology[A])
      #|  (U : ((A) -> Bool) -> Bool)
      #|  \226\136\128 top : Topology[A], regular_space(top) && (\226\136\128 U : ((A) -> Bool) -> Bool, (\226\136\128 u : (A) -> Bool, IN(u, U) \226\134\146 open_in(top, u)) && UNIONS(U) == topspace(top) \226\134\146 (\226\136\131 V : ((A) -> Bool) -> Bool, (\226\136\128 v : (A) -> Bool, IN(v, V) \226\134\146 closed_in(top, v)) && UNIONS(V) == topspace(top) && (\226\136\128 v : (A) -> Bool, IN(v, V) \226\134\146 (\226\136\131 u : (A) -> Bool, IN(u, U) && SUBSET(v, u))) && (\226\136\128 W : ((A) -> Bool) -> Bool, SUBSET(W, V) \226\134\146 closed_in(top, UNIONS(W))))) \226\134\146 paracompact_space(top)
      #|  (n : Num)
      #|  (n : Num)
      #|  IN((w : (A) -> Bool), (W : ((A) -> Bool) -> Bool))
      #|  (w : (A) -> Bool)
      #|  (w1 : (A) -> Bool)
      #|  (n : Num)
      #|  (n0 : Num)
      #|  (ww : (A) -> Bool)
      #|  SUC((nn : Num))
      #|  (w' : (A) -> Bool)
      #|  (nn : Num)
      #|  (w' : (A) -> Bool)
      #|  UNIONS({(cc : ((A) -> Bool, A) -> Bool)((VV : (Num, (A) -> Bool, A) -> Bool)(SUC((nn : Num)), (k : (A) -> Bool))) | IN(k, (W : ((A) -> Bool) -> Bool))}) == UNIONS({cc((u : (A) -> Bool)) | IN(u, {VV(SUC(nn), (w : (A) -> Bool)) | IN(w, W)})})
      #|  (k : (A) -> Bool)
      #|  (nn : Num)
      #|  (VV : (Num, (A) -> Bool, A) -> Bool)(SUC((nn : Num)), (k : (A) -> Bool))
      #|  (k : (A) -> Bool)
      #|  (b : (A) -> Bool)
      #|  (a : (A) -> Bool)
      #|  (k : (A) -> Bool)
      #|  (k : (A) -> Bool)
      #|  SUC((nn : Num))
      #|  (b : (A) -> Bool)
      #|  (a : (A) -> Bool)
      #|  SUC((nn : Num))
      #|  (w' : (A) -> Bool)
      #|  (nn : Num)
      #|  (n : Num)
      #|  (w : (A) -> Bool)
      #|  (ww : (A) -> Bool)
      #|  (nn : Num)
      #|  SUC((nn : Num))
      #|  (nn : Num)
      #|  (V : ((A) -> Bool) -> Bool)
      #|  (W : ((A) -> Bool) -> Bool)
      #|  (V : ((A) -> Bool) -> Bool)
      #|  (V : ((A) -> Bool) -> Bool)
      #|  (U : ((A) -> Bool) -> Bool)
      #|  (U : ((A) -> Bool) -> Bool)
      #|  \226\136\128 top : Topology[A], regular_space(top) \226\134\146 paracompact_space(top) == (\226\136\128 U : ((A) -> Bool) -> Bool, (\226\136\128 u : (A) -> Bool, IN(u, U) \226\134\146 open_in(top, u)) && UNIONS(U) == topspace(top) \226\134\146 (\226\136\131 V : ((A) -> Bool) -> Bool, (\226\136\128 v : (A) -> Bool, IN(v, V) \226\134\146 closed_in(top, v)) && UNIONS(V) == topspace(top) && (\226\136\128 v : (A) -> Bool, IN(v, V) \226\134\146 (\226\136\131 u : (A) -> Bool, IN(u, U) && SUBSET(v, u))) && (\226\136\128 W : ((A) -> Bool) -> Bool, SUBSET(W, V) \226\134\146 closed_in(top, UNIONS(W)))))
      #|  regular_space((top' : Topology[B]))
      #|  (top : Topology[A])
      #|  (f : (A) -> B)
      #|  t1_space((top' : Topology[B]))
      #|  normal_space((top' : Topology[B]))
      #|  closed_map(((top : Topology[A]), (top' : Topology[B])), (f : (A) -> B))
      #|  (K : ((A) -> Bool) -> Bool)
      #|  closed_in((top : Topology[A]), UNIONS((S0 : ((A) -> Bool) -> Bool)))
      #|  (a0 : A)
      #|  (k0' : (A) -> Bool)
      #|  IMAGE((f : (A) -> B), (k0' : (A) -> Bool))
      #|  (k0' : (A) -> Bool)
      #|  (a0 : A)
      #|  (k0' : (A) -> Bool)
      #|  (a0 : A)
      #|  (a0 : A)
      #|  IN((bb : B), (t0 : (B) -> Bool))
      #|  (k0' : (A) -> Bool)
      #|  (t0 : (B) -> Bool)
      #|  (bb : B)
      #|  UNIONS({IMAGE((f : (A) -> B), (k : (A) -> Bool)) | IN(k, (S0 : ((A) -> Bool) -> Bool))}) == IMAGE(f, UNIONS(S0))
      #|  (kk : (A) -> Bool)
      #|  (kk : (A) -> Bool)
      #|  (kk : (A) -> Bool)
      #|  (s : (B) -> Bool)
      #|  SUBSET((SS : ((B) -> Bool) -> Bool), {IMAGE((f : (A) -> B), (k : (A) -> Bool)) | IN(k, (K : ((A) -> Bool) -> Bool))})
      #|  (s : (B) -> Bool)
      #|  (SS : ((B) -> Bool) -> Bool) == {IMAGE((f : (A) -> B), (k : (A) -> Bool)) | IN(k, (S0 : ((A) -> Bool) -> Bool))}
      #|  SUBSET((S0 : ((A) -> Bool) -> Bool), (K : ((A) -> Bool) -> Bool))
      #|  (S0 : ((A) -> Bool) -> Bool) == {(k : (A) -> Bool) | IN(k, (K : ((A) -> Bool) -> Bool)) && IN(IMAGE((f : (A) -> B), k), (SS : ((B) -> Bool) -> Bool))}
      #|  (SS : ((B) -> Bool) -> Bool)
      #|  IN((a : A), {(x : A) | IN(x, topspace((top : Topology[A]))) && IN((f : (A) -> B)(x), (u0 : (B) -> Bool))})
      #|  (a : A)
      #|  (y : B)
      #|  (u0 : (B) -> Bool)
      #|  (u0' : (B) -> Bool)
      #|  (u0' : (B) -> Bool)
      #|  \226\136\131 preimg : (A) -> Bool, IN(preimg, {{(x : A) | IN(x, topspace((top : Topology[A]))) && IN((f : (A) -> B)(x), (u : (B) -> Bool))} | IN(u, (U : ((B) -> Bool) -> Bool))}) && SUBSET((k0 : (A) -> Bool), preimg)
      #|  \226\136\131 u0 : (B) -> Bool, IN(u0, (U : ((B) -> Bool) -> Bool)) && SUBSET((k0 : (A) -> Bool), {(x : A) | IN(x, topspace((top : Topology[A]))) && IN((f : (A) -> B)(x), u0)})
      #|  (k0 : (A) -> Bool)
      #|  IMAGE((f : (A) -> B), (k : (A) -> Bool))
      #|  (k : (A) -> Bool)
      #|  IN((x : A), UNIONS((K : ((A) -> Bool) -> Bool)))
      #|  (x : A)
      #|  IN((y : B), IMAGE((f : (A) -> B), topspace((top : Topology[A]))))
      #|  (y : B)
      #|  IMAGE((f : (A) -> B), topspace((top : Topology[A])))
      #|  (k : (A) -> Bool)
      #|  (k : (A) -> Bool)
      #|  (k : (A) -> Bool)
      #|  {IMAGE((f : (A) -> B), (k : (A) -> Bool)) | IN(k, (K : ((A) -> Bool) -> Bool))}
      #|  (K : ((A) -> Bool) -> Bool)
      #|  {(x : A) | IN(x, topspace((top : Topology[A]))) && IN((f : (A) -> B)(x), (u : (B) -> Bool))}
      #|  (u : (B) -> Bool)
      #|  IN((f : (A) -> B)((x : A)), UNIONS((U : ((B) -> Bool) -> Bool)))
      #|  IN((f : (A) -> B)((x : A)), topspace((top' : Topology[B])))
      #|  (x : A)
      #|  (top' : Topology[B])
      #|  (u : (B) -> Bool)
      #|  {{(x : A) | IN(x, topspace((top : Topology[A]))) && IN((f : (A) -> B)(x), (u : (B) -> Bool))} | IN(u, (U : ((B) -> Bool) -> Bool))}
      #|  (U : ((B) -> Bool) -> Bool)
      #|  \226\136\128 U : ((B) -> Bool) -> Bool, (\226\136\128 u : (B) -> Bool, IN(u, U) \226\134\146 open_in((top' : Topology[B]), u)) && UNIONS(U) == topspace(top') \226\134\146 (\226\136\131 V : ((B) -> Bool) -> Bool, (\226\136\128 v : (B) -> Bool, IN(v, V) \226\134\146 closed_in(top', v)) && UNIONS(V) == topspace(top') && (\226\136\128 v : (B) -> Bool, IN(v, V) \226\134\146 (\226\136\131 u : (B) -> Bool, IN(u, U) && SUBSET(v, u))) && (\226\136\128 W : ((B) -> Bool) -> Bool, SUBSET(W, V) \226\134\146 closed_in(top', UNIONS(W))))
      #|  regular_space((top : Topology[A]))
      #|  \226\136\128 top : Topology[A], \226\136\128 top' : Topology[B], \226\136\128 f : (A) -> B, paracompact_space(top) && hausdorff_space(top) && continuous_map((top, top'), f) && closed_map((top, top'), f) && IMAGE(f, topspace(top)) == topspace(top') \226\134\146 paracompact_space(top')
      #|countably_paracompact_space =  |- (#forall:fun(fun(topology('A),bool),bool) (\top:topology('A). ((#=:fun(bool,fun(bool,bool)) (#countably_paracompact_space:fun(topology('A),bool) top:topology('A))) (#forall:fun(fun(fun(fun('A,bool),bool),bool),bool) (\U:fun(fun('A,bool),bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#COUNTABLE:fun(fun(fun('A,bool),bool),bool) U:fun(fun('A,bool),bool))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) u:fun('A,bool)) U:fun(fun('A,bool),bool))) ((#open_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) u:fun('A,bool)))))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (#UNIONS:fun(fun(fun('A,bool),bool),fun('A,bool)) U:fun(fun('A,bool),bool))) (#topspace:fun(topology('A),fun('A,bool)) top:topology('A)))))) (#?:fun(fun(fun(fun('A,bool),bool),bool),bool) (\V:fun(fun('A,bool),bool). ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,bool),bool),bool) (\v:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) v:fun('A,bool)) V:fun(fun('A,bool),bool))) ((#open_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) v:fun('A,bool)))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (#UNIONS:fun(fun(fun('A,bool),bool),fun('A,bool)) V:fun(fun('A,bool),bool))) (#topspace:fun(topology('A),fun('A,bool)) top:topology('A)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,bool),bool),bool) (\v:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) v:fun('A,bool)) V:fun(fun('A,bool),bool))) (#?:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) u:fun('A,bool)) U:fun(fun('A,bool),bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) v:fun('A,bool)) u:fun('A,bool))))))))) ((#locally_finite_in:fun(topology('A),fun(fun(fun('A,bool),bool),bool)) top:topology('A)) V:fun(fun('A,bool),bool)))))))))))))
      #|PARACOMPACT_IMP_COUNTABLY_PARACOMPACT_SPACE =  |- (#forall:fun(fun(topology('A),bool),bool) (\top:topology('A). ((#==>:fun(bool,fun(bool,bool)) (#paracompact_space:fun(topology('A),bool) top:topology('A))) (#countably_paracompact_space:fun(topology('A),bool) top:topology('A)))))
      #|METRIZABLE_IMP_COUNTABLY_PARACOMPACT_SPACE =  |- (#forall:fun(fun(topology('A),bool),bool) (\top:topology('A). ((#==>:fun(bool,fun(bool,bool)) (#metrizable_space:fun(topology('A),bool) top:topology('A))) (#countably_paracompact_space:fun(topology('A),bool) top:topology('A)))))
      #|COUNTABLY_PARACOMPACT_IMP_DOWKER =  |- (#forall:fun(fun(topology('A),bool),bool) (\top:topology('A). ((#==>:fun(bool,fun(bool,bool)) (#countably_paracompact_space:fun(topology('A),bool) top:topology('A))) (#forall:fun(fun(fun(num,fun('A,bool)),bool),bool) (\f:fun(num,fun('A,bool)). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#closed_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) (f:fun(num,fun('A,bool)) n:num))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) (f:fun(num,fun('A,bool)) (#SUC:fun(num,num) n:num))) (f:fun(num,fun('A,bool)) n:num))))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (#INTERS:fun(fun(fun('A,bool),bool),fun('A,bool)) (#GSPEC:fun(fun(fun('A,bool),bool),fun(fun('A,bool),bool)) (\GEN%PVAR%1:fun('A,bool). (#?:fun(fun(num,bool),bool) (\n:num. (((#SETSPEC:fun(fun('A,bool),fun(bool,fun(fun('A,bool),bool))) GEN%PVAR%1:fun('A,bool)) ((#IN:fun(num,fun(fun(num,bool),bool)) n:num) #UNIV:fun(num,bool))) (f:fun(num,fun('A,bool)) n:num)))))))) #EMPTY:fun('A,bool))))) (#?:fun(fun(fun(num,fun('A,bool)),bool),bool) (\g:fun(num,fun('A,bool)). ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#open_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) (g:fun(num,fun('A,bool)) n:num))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) (f:fun(num,fun('A,bool)) n:num)) (g:fun(num,fun('A,bool)) n:num))))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (#INTERS:fun(fun(fun('A,bool),bool),fun('A,bool)) (#GSPEC:fun(fun(fun('A,bool),bool),fun(fun('A,bool),bool)) (\GEN%PVAR%2:fun('A,bool). (#?:fun(fun(num,bool),bool) (\n:num. (((#SETSPEC:fun(fun('A,bool),fun(bool,fun(fun('A,bool),bool))) GEN%PVAR%2:fun('A,bool)) ((#IN:fun(num,fun(fun(num,bool),bool)) n:num) #UNIV:fun(num,bool))) (g:fun(num,fun('A,bool)) n:num)))))))) #EMPTY:fun('A,bool))))))))))))
      #|DOWKER_BACKWARD =  |- (#forall:fun(fun(topology('A),bool),bool) (\top:topology('A). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#normal_space:fun(topology('A),bool) top:topology('A))) (#forall:fun(fun(fun(num,fun('A,bool)),bool),bool) (\f:fun(num,fun('A,bool)). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#closed_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) (f:fun(num,fun('A,bool)) n:num))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) (f:fun(num,fun('A,bool)) (#SUC:fun(num,num) n:num))) (f:fun(num,fun('A,bool)) n:num))))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (#INTERS:fun(fun(fun('A,bool),bool),fun('A,bool)) (#GSPEC:fun(fun(fun('A,bool),bool),fun(fun('A,bool),bool)) (\GEN%PVAR%3:fun('A,bool). (#?:fun(fun(num,bool),bool) (\n:num. (((#SETSPEC:fun(fun('A,bool),fun(bool,fun(fun('A,bool),bool))) GEN%PVAR%3:fun('A,bool)) ((#IN:fun(num,fun(fun(num,bool),bool)) n:num) #UNIV:fun(num,bool))) (f:fun(num,fun('A,bool)) n:num)))))))) #EMPTY:fun('A,bool))))) (#?:fun(fun(fun(num,fun('A,bool)),bool),bool) (\g:fun(num,fun('A,bool)). ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#open_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) (g:fun(num,fun('A,bool)) n:num))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) (f:fun(num,fun('A,bool)) n:num)) (g:fun(num,fun('A,bool)) n:num))))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (#INTERS:fun(fun(fun('A,bool),bool),fun('A,bool)) (#GSPEC:fun(fun(fun('A,bool),bool),fun(fun('A,bool),bool)) (\GEN%PVAR%4:fun('A,bool). (#?:fun(fun(num,bool),bool) (\n:num. (((#SETSPEC:fun(fun('A,bool),fun(bool,fun(fun('A,bool),bool))) GEN%PVAR%4:fun('A,bool)) ((#IN:fun(num,fun(fun(num,bool),bool)) n:num) #UNIV:fun(num,bool))) (g:fun(num,fun('A,bool)) n:num)))))))) #EMPTY:fun('A,bool))))))))))) (#countably_paracompact_space:fun(topology('A),bool) top:topology('A)))))
      #|NORMAL_COUNTABLY_PARACOMPACT_CHARACTERIZATION =  |- (#forall:fun(fun(topology('A),bool),bool) (\top:topology('A). ((#==>:fun(bool,fun(bool,bool)) (#normal_space:fun(topology('A),bool) top:topology('A))) ((#=:fun(bool,fun(bool,bool)) (#countably_paracompact_space:fun(topology('A),bool) top:topology('A))) (#forall:fun(fun(fun(num,fun('A,bool)),bool),bool) (\f:fun(num,fun('A,bool)). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#closed_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) (f:fun(num,fun('A,bool)) n:num))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) (f:fun(num,fun('A,bool)) (#SUC:fun(num,num) n:num))) (f:fun(num,fun('A,bool)) n:num))))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (#INTERS:fun(fun(fun('A,bool),bool),fun('A,bool)) (#GSPEC:fun(fun(fun('A,bool),bool),fun(fun('A,bool),bool)) (\GEN%PVAR%5:fun('A,bool). (#?:fun(fun(num,bool),bool) (\n:num. (((#SETSPEC:fun(fun('A,bool),fun(bool,fun(fun('A,bool),bool))) GEN%PVAR%5:fun('A,bool)) ((#IN:fun(num,fun(fun(num,bool),bool)) n:num) #UNIV:fun(num,bool))) (f:fun(num,fun('A,bool)) n:num)))))))) #EMPTY:fun('A,bool))))) (#?:fun(fun(fun(num,fun('A,bool)),bool),bool) (\g:fun(num,fun('A,bool)). ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#open_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) (g:fun(num,fun('A,bool)) n:num))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) (f:fun(num,fun('A,bool)) n:num)) (g:fun(num,fun('A,bool)) n:num))))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (#INTERS:fun(fun(fun('A,bool),bool),fun('A,bool)) (#GSPEC:fun(fun(fun('A,bool),bool),fun(fun('A,bool),bool)) (\GEN%PVAR%6:fun('A,bool). (#?:fun(fun(num,bool),bool) (\n:num. (((#SETSPEC:fun(fun('A,bool),fun(bool,fun(fun('A,bool),bool))) GEN%PVAR%6:fun('A,bool)) ((#IN:fun(num,fun(fun(num,bool),bool)) n:num) #UNIV:fun(num,bool))) (g:fun(num,fun('A,bool)) n:num)))))))) #EMPTY:fun('A,bool)))))))))))))
      #|COUNTABLY_PARACOMPACT_SPACE_CLOSED_SUBSET =  |- (#forall:fun(fun(topology('A),bool),bool) (\top:topology('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#countably_paracompact_space:fun(topology('A),bool) top:topology('A))) ((#closed_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) s:fun('A,bool)))) (#countably_paracompact_space:fun(topology('A),bool) ((#subtopology:fun(topology('A),fun(fun('A,bool),topology('A))) top:topology('A)) s:fun('A,bool))))))))
      #|COUNTABLY_PARACOMPACT_SPACE_PRODUCT_COMPACT =  |- (#forall:fun(fun(topology('A),bool),bool) (\top:topology('A). (#forall:fun(fun(topology('B),bool),bool) (\top':topology('B). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#countably_paracompact_space:fun(topology('A),bool) top:topology('A))) (#compact_space:fun(topology('B),bool) top':topology('B)))) (#countably_paracompact_space:fun(topology(prod('A,'B)),bool) ((#prod_topology:fun(topology('A),fun(topology('B),topology(prod('A,'B)))) top:topology('A)) top':topology('B))))))))
      #|CLOSED_G_DELTA_IN_SIGMA_LOCALLY_FINITE_BASE =  |- (#forall:fun(fun(topology('A),bool),bool) (\top:topology('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\C:fun('A,bool). (#forall:fun(fun(fun(fun('A,bool),bool),bool),bool) (\B:fun(fun('A,bool),bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#regular_space:fun(topology('A),bool) top:topology('A))) ((#/\:fun(bool,fun(bool,bool)) ((#closed_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) C:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) b:fun('A,bool)) B:fun(fun('A,bool),bool))) ((#open_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) b:fun('A,bool)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#open_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) u:fun('A,bool))) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) u:fun('A,bool)))) (#?:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) b:fun('A,bool)) B:fun(fun('A,bool),bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) b:fun('A,bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) b:fun('A,bool)) u:fun('A,bool)))))))))))) ((#sigma_locally_finite_in:fun(topology('A),fun(fun(fun('A,bool),bool),bool)) top:topology('A)) B:fun(fun('A,bool),bool))))))) ((#gdelta_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) C:fun('A,bool)))))))))
      #|URYSOHN_FUNCTION_G_DELTA =  |- (#forall:fun(fun(topology('A),bool),bool) (\top:topology('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\A:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#normal_space:fun(topology('A),bool) top:topology('A))) ((#/\:fun(bool,fun(bool,bool)) ((#closed_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) A:fun('A,bool))) ((#gdelta_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) A:fun('A,bool))))) (#?:fun(fun(fun('A,real),bool),bool) (\f:fun('A,real). ((#/\:fun(bool,fun(bool,bool)) ((#continuous_map:fun(prod(topology('A),topology(real)),fun(fun('A,real),bool)) ((#,:fun(topology('A),fun(topology(real),prod(topology('A),topology(real)))) top:topology('A)) #euclideanreal:topology(real))) f:fun('A,real))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) (#topspace:fun(topology('A),fun('A,bool)) top:topology('A)))) ((#/\:fun(bool,fun(bool,bool)) ((#real_le:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) (f:fun('A,real) x:'A))) ((#real_le:fun(real,fun(real,bool)) (f:fun('A,real) x:'A)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) (#topspace:fun(topology('A),fun('A,bool)) top:topology('A)))) ((#=:fun(bool,fun(bool,bool)) ((#=:fun(real,fun(real,bool)) (f:fun('A,real) x:'A)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) A:fun('A,bool)))))))))))))))
      #|OPEN_SIGMA_LF_CLOSURE_COVER =  |- (#forall:fun(fun(topology('A),bool),bool) (\top:topology('A). (#forall:fun(fun(fun(fun('A,bool),bool),bool),bool) (\B:fun(fun('A,bool),bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\W:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#regular_space:fun(topology('A),bool) top:topology('A))) ((#/\:fun(bool,fun(bool,bool)) ((#open_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) W:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) b:fun('A,bool)) B:fun(fun('A,bool),bool))) ((#open_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) b:fun('A,bool)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#open_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) u:fun('A,bool))) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) u:fun('A,bool)))) (#?:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) b:fun('A,bool)) B:fun(fun('A,bool),bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) b:fun('A,bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) b:fun('A,bool)) u:fun('A,bool)))))))))))) ((#sigma_locally_finite_in:fun(topology('A),fun(fun(fun('A,bool),bool),bool)) top:topology('A)) B:fun(fun('A,bool),bool))))))) (#?:fun(fun(fun(num,fun('A,bool)),bool),bool) (\En:fun(num,fun('A,bool)). ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#open_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) (En:fun(num,fun('A,bool)) n:num))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#closure_of:fun(topology('A),fun(fun('A,bool),fun('A,bool))) top:topology('A)) (En:fun(num,fun('A,bool)) n:num))) W:fun('A,bool))))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) W:fun('A,bool)) (#UNIONS:fun(fun(fun('A,bool),bool),fun('A,bool)) (#GSPEC:fun(fun(fun('A,bool),bool),fun(fun('A,bool),bool)) (\GEN%PVAR%7:fun('A,bool). (#?:fun(fun(num,bool),bool) (\n:num. (((#SETSPEC:fun(fun('A,bool),fun(bool,fun(fun('A,bool),bool))) GEN%PVAR%7:fun('A,bool)) ((#IN:fun(num,fun(fun(num,bool),bool)) n:num) #UNIV:fun(num,bool))) (En:fun(num,fun('A,bool)) n:num)))))))))))))))))))
      #|NORMAL_SPACE_SIGMA_LOCALLY_FINITE_BASE =  |- (#forall:fun(fun(topology('A),bool),bool) (\top:topology('A). (#forall:fun(fun(fun(fun('A,bool),bool),bool),bool) (\B:fun(fun('A,bool),bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#regular_space:fun(topology('A),bool) top:topology('A))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) b:fun('A,bool)) B:fun(fun('A,bool),bool))) ((#open_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) b:fun('A,bool)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#open_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) u:fun('A,bool))) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) u:fun('A,bool)))) (#?:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) b:fun('A,bool)) B:fun(fun('A,bool),bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) b:fun('A,bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) b:fun('A,bool)) u:fun('A,bool)))))))))))) ((#sigma_locally_finite_in:fun(topology('A),fun(fun(fun('A,bool),bool),bool)) top:topology('A)) B:fun(fun('A,bool),bool)))))) (#normal_space:fun(topology('A),bool) top:topology('A)))))))
      #|CLOSED_GDELTA_IN_SIGMA_LF_BASE =  |- (#forall:fun(fun(topology('A),bool),bool) (\top:topology('A). (#forall:fun(fun(fun(fun('A,bool),bool),bool),bool) (\B:fun(fun('A,bool),bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#regular_space:fun(topology('A),bool) top:topology('A))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) b:fun('A,bool)) B:fun(fun('A,bool),bool))) ((#open_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) b:fun('A,bool)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#open_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) u:fun('A,bool))) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) u:fun('A,bool)))) (#?:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) b:fun('A,bool)) B:fun(fun('A,bool),bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) b:fun('A,bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) b:fun('A,bool)) u:fun('A,bool)))))))))))) ((#/\:fun(bool,fun(bool,bool)) ((#sigma_locally_finite_in:fun(topology('A),fun(fun(fun('A,bool),bool),bool)) top:topology('A)) B:fun(fun('A,bool),bool))) ((#closed_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) s:fun('A,bool))))))) ((#gdelta_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) s:fun('A,bool)))))))))
      #|URYSOHN_FUNCTION_CLOSED_GDELTA =  |- (#forall:fun(fun(topology('A),bool),bool) (\top:topology('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#normal_space:fun(topology('A),bool) top:topology('A))) ((#/\:fun(bool,fun(bool,bool)) ((#closed_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) s:fun('A,bool))) ((#gdelta_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) s:fun('A,bool))))) (#?:fun(fun(fun('A,real),bool),bool) (\f:fun('A,real). ((#/\:fun(bool,fun(bool,bool)) ((#continuous_map:fun(prod(topology('A),topology(real)),fun(fun('A,real),bool)) ((#,:fun(topology('A),fun(topology(real),prod(topology('A),topology(real)))) top:topology('A)) #euclideanreal:topology(real))) f:fun('A,real))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) (#topspace:fun(topology('A),fun('A,bool)) top:topology('A)))) ((#/\:fun(bool,fun(bool,bool)) ((#real_le:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) (f:fun('A,real) x:'A))) ((#real_le:fun(real,fun(real,bool)) (f:fun('A,real) x:'A)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) s:fun('A,bool))) ((#=:fun(real,fun(real,bool)) (f:fun('A,real) x:'A)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))))) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) ((#DIFF:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) (#topspace:fun(topology('A),fun('A,bool)) top:topology('A))) s:fun('A,bool)))) ((#real_lt:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) (f:fun('A,real) x:'A)))))))))))))))
      #|NAGATA_SMIRNOV_METRIZATION =  |- (#forall:fun(fun(topology('A),bool),bool) (\top:topology('A). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#regular_space:fun(topology('A),bool) top:topology('A))) ((#/\:fun(bool,fun(bool,bool)) (#hausdorff_space:fun(topology('A),bool) top:topology('A))) (#?:fun(fun(fun(fun('A,bool),bool),bool),bool) (\B:fun(fun('A,bool),bool). ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) b:fun('A,bool)) B:fun(fun('A,bool),bool))) ((#open_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) b:fun('A,bool)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#open_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) u:fun('A,bool))) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) u:fun('A,bool)))) (#?:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) b:fun('A,bool)) B:fun(fun('A,bool),bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) b:fun('A,bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) b:fun('A,bool)) u:fun('A,bool)))))))))))) ((#sigma_locally_finite_in:fun(topology('A),fun(fun(fun('A,bool),bool),bool)) top:topology('A)) B:fun(fun('A,bool),bool))))))))) (#metrizable_space:fun(topology('A),bool) top:topology('A)))))
      #|PARACOMPACT_LOCALLY_METRIZABLE_SIGMA_LF_BASE =  |- (#forall:fun(fun(topology('A),bool),bool) (\top:topology('A). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#paracompact_space:fun(topology('A),bool) top:topology('A))) ((#/\:fun(bool,fun(bool,bool)) (#hausdorff_space:fun(topology('A),bool) top:topology('A))) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) (#topspace:fun(topology('A),fun('A,bool)) top:topology('A)))) (#?:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). ((#/\:fun(bool,fun(bool,bool)) ((#open_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) u:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) u:fun('A,bool))) (#metrizable_space:fun(topology('A),bool) ((#subtopology:fun(topology('A),fun(fun('A,bool),topology('A))) top:topology('A)) u:fun('A,bool))))))))))))) (#?:fun(fun(fun(fun('A,bool),bool),bool),bool) (\B:fun(fun('A,bool),bool). ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) b:fun('A,bool)) B:fun(fun('A,bool),bool))) ((#open_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) b:fun('A,bool)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#open_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) u:fun('A,bool))) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) u:fun('A,bool)))) (#?:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) b:fun('A,bool)) B:fun(fun('A,bool),bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) b:fun('A,bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) b:fun('A,bool)) u:fun('A,bool)))))))))))) ((#sigma_locally_finite_in:fun(topology('A),fun(fun(fun('A,bool),bool),bool)) top:topology('A)) B:fun(fun('A,bool),bool)))))))))
      #|collectionwise_normal_space =  |- (#forall:fun(fun(topology('A),bool),bool) (\top:topology('A). ((#=:fun(bool,fun(bool,bool)) (#collectionwise_normal_space:fun(topology('A),bool) top:topology('A))) (#forall:fun(fun(fun(fun('A,bool),bool),bool),bool) (\F:fun(fun('A,bool),bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,bool),bool),bool) (\c:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) c:fun('A,bool)) F:fun(fun('A,bool),bool))) ((#closed_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) c:fun('A,bool)))))) ((#/\:fun(bool,fun(bool,bool)) ((#pairwise:fun(fun(fun('A,bool),fun(fun('A,bool),bool)),fun(fun(fun('A,bool),bool),bool)) #DISJOINT:fun(fun('A,bool),fun(fun('A,bool),bool))) F:fun(fun('A,bool),bool))) ((#locally_finite_in:fun(topology('A),fun(fun(fun('A,bool),bool),bool)) top:topology('A)) F:fun(fun('A,bool),bool))))) (#?:fun(fun(fun(fun('A,bool),fun('A,bool)),bool),bool) (\G:fun(fun('A,bool),fun('A,bool)). ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,bool),bool),bool) (\c:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) c:fun('A,bool)) F:fun(fun('A,bool),bool))) ((#/\:fun(bool,fun(bool,bool)) ((#open_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) (G:fun(fun('A,bool),fun('A,bool)) c:fun('A,bool)))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) c:fun('A,bool)) (G:fun(fun('A,bool),fun('A,bool)) c:fun('A,bool)))))))) ((#pairwise:fun(fun(fun('A,bool),fun(fun('A,bool),bool)),fun(fun(fun('A,bool),bool),bool)) (\c:fun('A,bool). (\d:fun('A,bool). ((#DISJOINT:fun(fun('A,bool),fun(fun('A,bool),bool)) (G:fun(fun('A,bool),fun('A,bool)) c:fun('A,bool))) (G:fun(fun('A,bool),fun('A,bool)) d:fun('A,bool)))))) F:fun(fun('A,bool),bool)))))))))))
      #|PARACOMPACT_HAUSDORFF_IMP_COLLECTIONWISE_NORMAL =  |- (#forall:fun(fun(topology('A),bool),bool) (\top:topology('A). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#paracompact_space:fun(topology('A),bool) top:topology('A))) (#hausdorff_space:fun(topology('A),bool) top:topology('A)))) (#collectionwise_normal_space:fun(topology('A),bool) top:topology('A)))))
      #|COLLECTIONWISE_NORMAL_IMP_NORMAL =  |- (#forall:fun(fun(topology('A),bool),bool) (\top:topology('A). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#collectionwise_normal_space:fun(topology('A),bool) top:topology('A))) (#t1_space:fun(topology('A),bool) top:topology('A)))) (#normal_space:fun(topology('A),bool) top:topology('A)))))
      #|METRIZABLE_IMP_COLLECTIONWISE_NORMAL =  |- (#forall:fun(fun(topology('A),bool),bool) (\top:topology('A). ((#==>:fun(bool,fun(bool,bool)) (#metrizable_space:fun(topology('A),bool) top:topology('A))) (#collectionwise_normal_space:fun(topology('A),bool) top:topology('A)))))
      #|COLLECTIONWISE_NORMAL_SPACE_CLOSED_SUBSET =  |- (#forall:fun(fun(topology('A),bool),bool) (\top:topology('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#collectionwise_normal_space:fun(topology('A),bool) top:topology('A))) ((#closed_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) s:fun('A,bool)))) (#collectionwise_normal_space:fun(topology('A),bool) ((#subtopology:fun(topology('A),fun(fun('A,bool),topology('A))) top:topology('A)) s:fun('A,bool))))))))
      #|PARACOMPACT_LOCALLY_METRIZABLE_IMP_METRIZABLE =  |- (#forall:fun(fun(topology('A),bool),bool) (\top:topology('A). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#paracompact_space:fun(topology('A),bool) top:topology('A))) ((#/\:fun(bool,fun(bool,bool)) (#hausdorff_space:fun(topology('A),bool) top:topology('A))) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) (#topspace:fun(topology('A),fun('A,bool)) top:topology('A)))) (#?:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). ((#/\:fun(bool,fun(bool,bool)) ((#open_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) u:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) u:fun('A,bool))) (#metrizable_space:fun(topology('A),bool) ((#subtopology:fun(topology('A),fun(fun('A,bool),topology('A))) top:topology('A)) u:fun('A,bool))))))))))))) (#metrizable_space:fun(topology('A),bool) top:topology('A)))))
      #|realcompact_space =  |- (#forall:fun(fun(topology('A),bool),bool) (\top:topology('A). ((#=:fun(bool,fun(bool,bool)) (#realcompact_space:fun(topology('A),bool) top:topology('A))) ((#/\:fun(bool,fun(bool,bool)) (#completely_regular_space:fun(topology('A),bool) top:topology('A))) (#?:fun(fun(fun('A,fun('A,real)),bool),bool) (\f:fun('A,fun('A,real)). ((#/\:fun(bool,fun(bool,bool)) ((#embedding_map:fun(prod(topology('A),topology(fun('A,real))),fun(fun('A,fun('A,real)),bool)) ((#,:fun(topology('A),fun(topology(fun('A,real)),prod(topology('A),topology(fun('A,real))))) top:topology('A)) ((#product_topology:fun(fun('A,bool),fun(fun('A,topology(real)),topology(fun('A,real)))) (#topspace:fun(topology('A),fun('A,bool)) top:topology('A))) (\i:'A. #euclideanreal:topology(real))))) f:fun('A,fun('A,real)))) ((#closed_in:fun(topology(fun('A,real)),fun(fun(fun('A,real),bool),bool)) ((#product_topology:fun(fun('A,bool),fun(fun('A,topology(real)),topology(fun('A,real)))) (#topspace:fun(topology('A),fun('A,bool)) top:topology('A))) (\i:'A. #euclideanreal:topology(real)))) ((#IMAGE:fun(fun('A,fun('A,real)),fun(fun('A,bool),fun(fun('A,real),bool))) f:fun('A,fun('A,real))) (#topspace:fun(topology('A),fun('A,bool)) top:topology('A)))))))))))
      #|locally_metrizable_space =  |- (#forall:fun(fun(topology('A),bool),bool) (\top:topology('A). ((#=:fun(bool,fun(bool,bool)) (#locally_metrizable_space:fun(topology('A),bool) top:topology('A))) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) (#topspace:fun(topology('A),fun('A,bool)) top:topology('A)))) (#?:fun(fun(fun('A,bool),bool),bool) (\U:fun('A,bool). ((#/\:fun(bool,fun(bool,bool)) ((#open_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) U:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) U:fun('A,bool))) (#metrizable_space:fun(topology('A),bool) ((#subtopology:fun(topology('A),fun(fun('A,bool),topology('A))) top:topology('A)) U:fun('A,bool)))))))))))))
      #|SMIRNOV_METRIZATION =  |- (#forall:fun(fun(topology('A),bool),bool) (\top:topology('A). ((#=:fun(bool,fun(bool,bool)) (#metrizable_space:fun(topology('A),bool) top:topology('A))) ((#/\:fun(bool,fun(bool,bool)) (#paracompact_space:fun(topology('A),bool) top:topology('A))) ((#/\:fun(bool,fun(bool,bool)) (#hausdorff_space:fun(topology('A),bool) top:topology('A))) (#locally_metrizable_space:fun(topology('A),bool) top:topology('A)))))))
      #|SMIRNOV_METRIZATION_SECOND_COUNTABLE =  |- (#forall:fun(fun(topology('A),bool),bool) (\top:topology('A). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#paracompact_space:fun(topology('A),bool) top:topology('A))) ((#/\:fun(bool,fun(bool,bool)) (#hausdorff_space:fun(topology('A),bool) top:topology('A))) ((#/\:fun(bool,fun(bool,bool)) (#locally_metrizable_space:fun(topology('A),bool) top:topology('A))) (#second_countable:fun(topology('A),bool) top:topology('A)))))) (#metrizable_space:fun(topology('A),bool) top:topology('A)))))
      #|SHRINK_DISJOINT_LATER =  |- (#forall:fun(fun(fun(num,fun('A,bool)),bool),bool) (\f:fun(num,fun('A,bool)). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) m:num) n:num)) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#INTER:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) (f:fun(num,fun('A,bool)) m:num)) ((#DIFF:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) (f:fun(num,fun('A,bool)) n:num)) (#UNIONS:fun(fun(fun('A,bool),bool),fun('A,bool)) (#GSPEC:fun(fun(fun('A,bool),bool),fun(fun('A,bool),bool)) (\GEN%PVAR%8:fun('A,bool). (#?:fun(fun(num,bool),bool) (\k:num. (((#SETSPEC:fun(fun('A,bool),fun(bool,fun(fun('A,bool),bool))) GEN%PVAR%8:fun('A,bool)) ((#<:fun(num,fun(num,bool)) k:num) n:num)) (f:fun(num,fun('A,bool)) k:num)))))))))) #EMPTY:fun('A,bool)))))))))
      #|SHRINK_SEQUENCE_LOCALLY_FINITE =  |- (#forall:fun(fun(topology('A),bool),bool) (\top:topology('A). (#forall:fun(fun(fun(num,fun('A,bool)),bool),bool) (\f:fun(num,fun('A,bool)). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#open_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) (f:fun(num,fun('A,bool)) n:num))))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (#UNIONS:fun(fun(fun('A,bool),bool),fun('A,bool)) (#GSPEC:fun(fun(fun('A,bool),bool),fun(fun('A,bool),bool)) (\GEN%PVAR%9:fun('A,bool). (#?:fun(fun(num,bool),bool) (\n:num. (((#SETSPEC:fun(fun('A,bool),fun(bool,fun(fun('A,bool),bool))) GEN%PVAR%9:fun('A,bool)) ((#IN:fun(num,fun(fun(num,bool),bool)) n:num) #UNIV:fun(num,bool))) (f:fun(num,fun('A,bool)) n:num)))))))) (#topspace:fun(topology('A),fun('A,bool)) top:topology('A))))) ((#locally_finite_in:fun(topology('A),fun(fun(fun('A,bool),bool),bool)) top:topology('A)) (#GSPEC:fun(fun(fun('A,bool),bool),fun(fun('A,bool),bool)) (\GEN%PVAR%10:fun('A,bool). (#?:fun(fun(num,bool),bool) (\n:num. (((#SETSPEC:fun(fun('A,bool),fun(bool,fun(fun('A,bool),bool))) GEN%PVAR%10:fun('A,bool)) ((#IN:fun(num,fun(fun(num,bool),bool)) n:num) #UNIV:fun(num,bool))) ((#DIFF:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) (f:fun(num,fun('A,bool)) n:num)) (#UNIONS:fun(fun(fun('A,bool),bool),fun('A,bool)) (#GSPEC:fun(fun(fun('A,bool),bool),fun(fun('A,bool),bool)) (\GEN%PVAR%11:fun('A,bool). (#?:fun(fun(num,bool),bool) (\k:num. (((#SETSPEC:fun(fun('A,bool),fun(bool,fun(fun('A,bool),bool))) GEN%PVAR%11:fun('A,bool)) ((#<:fun(num,fun(num,bool)) k:num) n:num)) (f:fun(num,fun('A,bool)) k:num)))))))))))))))))))
      #|SHRINK_SEQUENCE_COVERS =  |- (#forall:fun(fun(topology('A),bool),bool) (\top:topology('A). (#forall:fun(fun(fun(num,fun('A,bool)),bool),bool) (\f:fun(num,fun('A,bool)). ((#==>:fun(bool,fun(bool,bool)) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (#UNIONS:fun(fun(fun('A,bool),bool),fun('A,bool)) (#GSPEC:fun(fun(fun('A,bool),bool),fun(fun('A,bool),bool)) (\GEN%PVAR%12:fun('A,bool). (#?:fun(fun(num,bool),bool) (\n:num. (((#SETSPEC:fun(fun('A,bool),fun(bool,fun(fun('A,bool),bool))) GEN%PVAR%12:fun('A,bool)) ((#IN:fun(num,fun(fun(num,bool),bool)) n:num) #UNIV:fun(num,bool))) (f:fun(num,fun('A,bool)) n:num)))))))) (#topspace:fun(topology('A),fun('A,bool)) top:topology('A)))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (#UNIONS:fun(fun(fun('A,bool),bool),fun('A,bool)) (#GSPEC:fun(fun(fun('A,bool),bool),fun(fun('A,bool),bool)) (\GEN%PVAR%13:fun('A,bool). (#?:fun(fun(num,bool),bool) (\n:num. (((#SETSPEC:fun(fun('A,bool),fun(bool,fun(fun('A,bool),bool))) GEN%PVAR%13:fun('A,bool)) ((#IN:fun(num,fun(fun(num,bool),bool)) n:num) #UNIV:fun(num,bool))) ((#DIFF:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) (f:fun(num,fun('A,bool)) n:num)) (#UNIONS:fun(fun(fun('A,bool),bool),fun('A,bool)) (#GSPEC:fun(fun(fun('A,bool),bool),fun(fun('A,bool),bool)) (\GEN%PVAR%14:fun('A,bool). (#?:fun(fun(num,bool),bool) (\k:num. (((#SETSPEC:fun(fun('A,bool),fun(bool,fun(fun('A,bool),bool))) GEN%PVAR%14:fun('A,bool)) ((#<:fun(num,fun(num,bool)) k:num) n:num)) (f:fun(num,fun('A,bool)) k:num))))))))))))))) (#topspace:fun(topology('A),fun('A,bool)) top:topology('A))))))))
      #|LOCALLY_FINITE_LEVEL_UNION_GEN =  |- (#forall:fun(fun(topology('A),bool),bool) (\top:topology('A). (#forall:fun(fun(fun(num,fun('A,bool)),bool),bool) (\A:fun(num,fun('A,bool)). (#forall:fun(fun(fun(num,fun(fun('A,bool),bool)),bool),bool) (\f:fun(num,fun(fun('A,bool),bool)). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#locally_finite_in:fun(topology('A),fun(fun(fun('A,bool),bool),bool)) top:topology('A)) (#GSPEC:fun(fun(fun('A,bool),bool),fun(fun('A,bool),bool)) (\GEN%PVAR%15:fun('A,bool). (#?:fun(fun(num,bool),bool) (\n:num. (((#SETSPEC:fun(fun('A,bool),fun(bool,fun(fun('A,bool),bool))) GEN%PVAR%15:fun('A,bool)) ((#IN:fun(num,fun(fun(num,bool),bool)) n:num) #UNIV:fun(num,bool))) (A:fun(num,fun('A,bool)) n:num)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#locally_finite_in:fun(topology('A),fun(fun(fun('A,bool),bool),bool)) top:topology('A)) (f:fun(num,fun(fun('A,bool),bool)) n:num))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) s:fun('A,bool)) (f:fun(num,fun(fun('A,bool),bool)) n:num))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) (A:fun(num,fun('A,bool)) n:num)))))))) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) m:num) n:num))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#INTER:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) (A:fun(num,fun('A,bool)) m:num)) (A:fun(num,fun('A,bool)) n:num))) #EMPTY:fun('A,bool))))))))))) ((#locally_finite_in:fun(topology('A),fun(fun(fun('A,bool),bool),bool)) top:topology('A)) (#UNIONS:fun(fun(fun(fun('A,bool),bool),bool),fun(fun('A,bool),bool)) (#GSPEC:fun(fun(fun(fun('A,bool),bool),bool),fun(fun(fun('A,bool),bool),bool)) (\GEN%PVAR%16:fun(fun('A,bool),bool). (#?:fun(fun(num,bool),bool) (\n:num. (((#SETSPEC:fun(fun(fun('A,bool),bool),fun(bool,fun(fun(fun('A,bool),bool),bool))) GEN%PVAR%16:fun(fun('A,bool),bool)) ((#IN:fun(num,fun(fun(num,bool),bool)) n:num) #UNIV:fun(num,bool))) (f:fun(num,fun(fun('A,bool),bool)) n:num)))))))))))))))
      #|REGULAR_OPEN_COVER_CLOSURE_SHRINK =  |- (#forall:fun(fun(topology('A),bool),bool) (\top:topology('A). (#forall:fun(fun(fun(fun('A,bool),bool),bool),bool) (\U:fun(fun('A,bool),bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#regular_space:fun(topology('A),bool) top:topology('A))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) u:fun('A,bool)) U:fun(fun('A,bool),bool))) ((#open_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) u:fun('A,bool)))))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (#UNIONS:fun(fun(fun('A,bool),bool),fun('A,bool)) U:fun(fun('A,bool),bool))) (#topspace:fun(topology('A),fun('A,bool)) top:topology('A)))))) (#?:fun(fun(fun(fun('A,bool),bool),bool),bool) (\W:fun(fun('A,bool),bool). ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,bool),bool),bool) (\w:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) w:fun('A,bool)) W:fun(fun('A,bool),bool))) ((#open_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) w:fun('A,bool)))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (#UNIONS:fun(fun(fun('A,bool),bool),fun('A,bool)) W:fun(fun('A,bool),bool))) (#topspace:fun(topology('A),fun('A,bool)) top:topology('A)))) (#forall:fun(fun(fun('A,bool),bool),bool) (\w:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) w:fun('A,bool)) W:fun(fun('A,bool),bool))) (#?:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) u:fun('A,bool)) U:fun(fun('A,bool),bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#closure_of:fun(topology('A),fun(fun('A,bool),fun('A,bool))) top:topology('A)) w:fun('A,bool))) u:fun('A,bool)))))))))))))))))
      #|POINT_FINITE_CP_CLOSED_IMP_LOCALLY_FINITE =  |- (#forall:fun(fun(topology('A),bool),bool) (\top:topology('A). (#forall:fun(fun(fun(fun('A,bool),bool),bool),bool) (\V:fun(fun('A,bool),bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#regular_space:fun(topology('A),bool) top:topology('A))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,bool),bool),bool) (\v:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) v:fun('A,bool)) V:fun(fun('A,bool),bool))) ((#closed_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) v:fun('A,bool)))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (#UNIONS:fun(fun(fun('A,bool),bool),fun('A,bool)) V:fun(fun('A,bool),bool))) (#topspace:fun(topology('A),fun('A,bool)) top:topology('A)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(fun('A,bool),bool),bool),bool) (\W:fun(fun('A,bool),bool). ((#==>:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun(fun('A,bool),bool),fun(fun(fun('A,bool),bool),bool)) W:fun(fun('A,bool),bool)) V:fun(fun('A,bool),bool))) ((#closed_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) (#UNIONS:fun(fun(fun('A,bool),bool),fun('A,bool)) W:fun(fun('A,bool),bool))))))) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) (#topspace:fun(topology('A),fun('A,bool)) top:topology('A)))) (#FINITE:fun(fun(fun('A,bool),bool),bool) (#GSPEC:fun(fun(fun('A,bool),bool),fun(fun('A,bool),bool)) (\GEN%PVAR%17:fun('A,bool). (#?:fun(fun(fun('A,bool),bool),bool) (\v:fun('A,bool). (((#SETSPEC:fun(fun('A,bool),fun(bool,fun(fun('A,bool),bool))) GEN%PVAR%17:fun('A,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) v:fun('A,bool)) V:fun(fun('A,bool),bool))) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) v:fun('A,bool)))) v:fun('A,bool))))))))))))))) ((#locally_finite_in:fun(topology('A),fun(fun(fun('A,bool),bool),bool)) top:topology('A)) V:fun(fun('A,bool),bool)))))))
      #|CLF_OPEN_CLOSURE_IMP_LF_CLOSED =  |- (#forall:fun(fun(topology('A),bool),bool) (\top:topology('A). (#forall:fun(fun(fun(fun('A,bool),bool),bool),bool) (\U:fun(fun('A,bool),bool). (#forall:fun(fun(fun(fun('A,bool),bool),bool),bool) (\R:fun(fun('A,bool),bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,bool),bool),bool) (\r:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) r:fun('A,bool)) R:fun(fun('A,bool),bool))) ((#open_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) r:fun('A,bool)))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (#UNIONS:fun(fun(fun('A,bool),bool),fun('A,bool)) R:fun(fun('A,bool),bool))) (#topspace:fun(topology('A),fun('A,bool)) top:topology('A)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,bool),bool),bool) (\r:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) r:fun('A,bool)) R:fun(fun('A,bool),bool))) (#?:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) u:fun('A,bool)) U:fun(fun('A,bool),bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#closure_of:fun(topology('A),fun(fun('A,bool),fun('A,bool))) top:topology('A)) r:fun('A,bool))) u:fun('A,bool))))))))) ((#sigma_locally_finite_in:fun(topology('A),fun(fun(fun('A,bool),bool),bool)) top:topology('A)) R:fun(fun('A,bool),bool)))))) (#?:fun(fun(fun(fun('A,bool),bool),bool),bool) (\V:fun(fun('A,bool),bool). ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,bool),bool),bool) (\v:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) v:fun('A,bool)) V:fun(fun('A,bool),bool))) ((#closed_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) v:fun('A,bool)))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (#UNIONS:fun(fun(fun('A,bool),bool),fun('A,bool)) V:fun(fun('A,bool),bool))) (#topspace:fun(topology('A),fun('A,bool)) top:topology('A)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,bool),bool),bool) (\v:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) v:fun('A,bool)) V:fun(fun('A,bool),bool))) (#?:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) u:fun('A,bool)) U:fun(fun('A,bool),bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) v:fun('A,bool)) u:fun('A,bool))))))))) ((#locally_finite_in:fun(topology('A),fun(fun(fun('A,bool),bool),bool)) top:topology('A)) V:fun(fun('A,bool),bool))))))))))))))
      #|CP_INDEXED_CLOSED_COVER =  |- (#forall:fun(fun(topology('A),bool),bool) (\top:topology('A). (#forall:fun(fun(fun(fun('A,bool),bool),bool),bool) (\U:fun(fun('A,bool),bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(fun('A,bool),bool),bool),bool) (\U':fun(fun('A,bool),bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) u:fun('A,bool)) U':fun(fun('A,bool),bool))) ((#open_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) u:fun('A,bool)))))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (#UNIONS:fun(fun(fun('A,bool),bool),fun('A,bool)) U':fun(fun('A,bool),bool))) (#topspace:fun(topology('A),fun('A,bool)) top:topology('A))))) (#?:fun(fun(fun(fun('A,bool),bool),bool),bool) (\V:fun(fun('A,bool),bool). ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,bool),bool),bool) (\v:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) v:fun('A,bool)) V:fun(fun('A,bool),bool))) ((#closed_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) v:fun('A,bool)))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (#UNIONS:fun(fun(fun('A,bool),bool),fun('A,bool)) V:fun(fun('A,bool),bool))) (#topspace:fun(topology('A),fun('A,bool)) top:topology('A)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,bool),bool),bool) (\v:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) v:fun('A,bool)) V:fun(fun('A,bool),bool))) (#?:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) u:fun('A,bool)) U':fun(fun('A,bool),bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) v:fun('A,bool)) u:fun('A,bool))))))))) (#forall:fun(fun(fun(fun('A,bool),bool),bool),bool) (\W:fun(fun('A,bool),bool). ((#==>:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun(fun('A,bool),bool),fun(fun(fun('A,bool),bool),bool)) W:fun(fun('A,bool),bool)) V:fun(fun('A,bool),bool))) ((#closed_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) (#UNIONS:fun(fun(fun('A,bool),bool),fun('A,bool)) W:fun(fun('A,bool),bool))))))))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) u:fun('A,bool)) U:fun(fun('A,bool),bool))) ((#open_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) u:fun('A,bool)))))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (#UNIONS:fun(fun(fun('A,bool),bool),fun('A,bool)) U:fun(fun('A,bool),bool))) (#topspace:fun(topology('A),fun('A,bool)) top:topology('A)))))) (#?:fun(fun(fun(fun('A,bool),fun('A,bool)),bool),bool) (\c:fun(fun('A,bool),fun('A,bool)). ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) u:fun('A,bool)) U:fun(fun('A,bool),bool))) ((#closed_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) (c:fun(fun('A,bool),fun('A,bool)) u:fun('A,bool))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) u:fun('A,bool)) U:fun(fun('A,bool),bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) (c:fun(fun('A,bool),fun('A,bool)) u:fun('A,bool))) u:fun('A,bool)))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (#UNIONS:fun(fun(fun('A,bool),bool),fun('A,bool)) (#GSPEC:fun(fun(fun('A,bool),bool),fun(fun('A,bool),bool)) (\GEN%PVAR%18:fun('A,bool). (#?:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). (((#SETSPEC:fun(fun('A,bool),fun(bool,fun(fun('A,bool),bool))) GEN%PVAR%18:fun('A,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) u:fun('A,bool)) U:fun(fun('A,bool),bool))) (c:fun(fun('A,bool),fun('A,bool)) u:fun('A,bool))))))))) (#topspace:fun(topology('A),fun('A,bool)) top:topology('A)))) (#forall:fun(fun(fun(fun('A,bool),bool),bool),bool) (\S:fun(fun('A,bool),bool). ((#==>:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun(fun('A,bool),bool),fun(fun(fun('A,bool),bool),bool)) S:fun(fun('A,bool),bool)) U:fun(fun('A,bool),bool))) ((#closed_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) (#UNIONS:fun(fun(fun('A,bool),bool),fun('A,bool)) (#GSPEC:fun(fun(fun('A,bool),bool),fun(fun('A,bool),bool)) (\GEN%PVAR%19:fun('A,bool). (#?:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). (((#SETSPEC:fun(fun('A,bool),fun(bool,fun(fun('A,bool),bool))) GEN%PVAR%19:fun('A,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) u:fun('A,bool)) S:fun(fun('A,bool),bool))) (c:fun(fun('A,bool),fun('A,bool)) u:fun('A,bool))))))))))))))))))))))
      #|CP_IMPLIES_NORMAL_SPACE =  |- (#forall:fun(fun(topology('A),bool),bool) (\top:topology('A). ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(fun('A,bool),bool),bool),bool) (\U:fun(fun('A,bool),bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) u:fun('A,bool)) U:fun(fun('A,bool),bool))) ((#open_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) u:fun('A,bool)))))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (#UNIONS:fun(fun(fun('A,bool),bool),fun('A,bool)) U:fun(fun('A,bool),bool))) (#topspace:fun(topology('A),fun('A,bool)) top:topology('A))))) (#?:fun(fun(fun(fun('A,bool),bool),bool),bool) (\V:fun(fun('A,bool),bool). ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,bool),bool),bool) (\v:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) v:fun('A,bool)) V:fun(fun('A,bool),bool))) ((#closed_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) v:fun('A,bool)))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (#UNIONS:fun(fun(fun('A,bool),bool),fun('A,bool)) V:fun(fun('A,bool),bool))) (#topspace:fun(topology('A),fun('A,bool)) top:topology('A)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,bool),bool),bool) (\v:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) v:fun('A,bool)) V:fun(fun('A,bool),bool))) (#?:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) u:fun('A,bool)) U:fun(fun('A,bool),bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) v:fun('A,bool)) u:fun('A,bool))))))))) (#forall:fun(fun(fun(fun('A,bool),bool),bool),bool) (\W:fun(fun('A,bool),bool). ((#==>:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun(fun('A,bool),bool),fun(fun(fun('A,bool),bool),bool)) W:fun(fun('A,bool),bool)) V:fun(fun('A,bool),bool))) ((#closed_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) (#UNIONS:fun(fun(fun('A,bool),bool),fun('A,bool)) W:fun(fun('A,bool),bool))))))))))))))) (#normal_space:fun(topology('A),bool) top:topology('A)))))
      #|DOWKER_DISCRETE_EXPANSION =  |- (#forall:fun(fun(topology('A),bool),bool) (\top:topology('A). (#forall:fun(fun(fun('K,bool),bool),bool) (\s:fun('K,bool). (#forall:fun(fun(fun('K,fun('A,bool)),bool),bool) (\f:fun('K,fun('A,bool)). (#forall:fun(fun(fun('K,fun('A,bool)),bool),bool) (\d:fun('K,fun('A,bool)). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#normal_space:fun(topology('A),bool) top:topology('A))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('K,bool),bool) (\k:'K. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('K,fun(fun('K,bool),bool)) k:'K) s:fun('K,bool))) ((#open_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) (f:fun('K,fun('A,bool)) k:'K)))))) ((#/\:fun(bool,fun(bool,bool)) ((#pairwise:fun(fun('K,fun('K,bool)),fun(fun('K,bool),bool)) (\a:'K. (\b:'K. ((#DISJOINT:fun(fun('A,bool),fun(fun('A,bool),bool)) (f:fun('K,fun('A,bool)) a:'K)) (f:fun('K,fun('A,bool)) b:'K))))) s:fun('K,bool))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('K,bool),bool) (\k:'K. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('K,fun(fun('K,bool),bool)) k:'K) s:fun('K,bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) (d:fun('K,fun('A,bool)) k:'K)) (f:fun('K,fun('A,bool)) k:'K)))))) ((#closed_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) (#UNIONS:fun(fun(fun('A,bool),bool),fun('A,bool)) (#GSPEC:fun(fun(fun('A,bool),bool),fun(fun('A,bool),bool)) (\GEN%PVAR%20:fun('A,bool). (#?:fun(fun('K,bool),bool) (\k:'K. (((#SETSPEC:fun(fun('A,bool),fun(bool,fun(fun('A,bool),bool))) GEN%PVAR%20:fun('A,bool)) ((#IN:fun('K,fun(fun('K,bool),bool)) k:'K) s:fun('K,bool))) (d:fun('K,fun('A,bool)) k:'K))))))))))))) (#?:fun(fun(fun('K,fun('A,bool)),bool),bool) (\w:fun('K,fun('A,bool)). ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('K,bool),bool) (\k:'K. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('K,fun(fun('K,bool),bool)) k:'K) s:fun('K,bool))) ((#open_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) (w:fun('K,fun('A,bool)) k:'K)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('K,bool),bool) (\k:'K. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('K,fun(fun('K,bool),bool)) k:'K) s:fun('K,bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) (d:fun('K,fun('A,bool)) k:'K)) (w:fun('K,fun('A,bool)) k:'K)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('K,bool),bool) (\k:'K. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('K,fun(fun('K,bool),bool)) k:'K) s:fun('K,bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) (w:fun('K,fun('A,bool)) k:'K)) (f:fun('K,fun('A,bool)) k:'K)))))) ((#locally_finite_in:fun(topology('A),fun(fun(fun('A,bool),bool),bool)) top:topology('A)) (#GSPEC:fun(fun(fun('A,bool),bool),fun(fun('A,bool),bool)) (\GEN%PVAR%21:fun('A,bool). (#?:fun(fun('K,bool),bool) (\k:'K. (((#SETSPEC:fun(fun('A,bool),fun(bool,fun(fun('A,bool),bool))) GEN%PVAR%21:fun('A,bool)) ((#IN:fun('K,fun(fun('K,bool),bool)) k:'K) s:fun('K,bool))) (w:fun('K,fun('A,bool)) k:'K)))))))))))))))))))))
      #|CLOSED_REFINEMENT_IMP_PARACOMPACT =  |- (#forall:fun(fun(topology('A),bool),bool) (\top:topology('A). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#regular_space:fun(topology('A),bool) top:topology('A))) (#forall:fun(fun(fun(fun('A,bool),bool),bool),bool) (\U:fun(fun('A,bool),bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) u:fun('A,bool)) U:fun(fun('A,bool),bool))) ((#open_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) u:fun('A,bool)))))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (#UNIONS:fun(fun(fun('A,bool),bool),fun('A,bool)) U:fun(fun('A,bool),bool))) (#topspace:fun(topology('A),fun('A,bool)) top:topology('A))))) (#?:fun(fun(fun(fun('A,bool),bool),bool),bool) (\V:fun(fun('A,bool),bool). ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,bool),bool),bool) (\v:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) v:fun('A,bool)) V:fun(fun('A,bool),bool))) ((#closed_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) v:fun('A,bool)))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (#UNIONS:fun(fun(fun('A,bool),bool),fun('A,bool)) V:fun(fun('A,bool),bool))) (#topspace:fun(topology('A),fun('A,bool)) top:topology('A)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,bool),bool),bool) (\v:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) v:fun('A,bool)) V:fun(fun('A,bool),bool))) (#?:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) u:fun('A,bool)) U:fun(fun('A,bool),bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) v:fun('A,bool)) u:fun('A,bool))))))))) ((#locally_finite_in:fun(topology('A),fun(fun(fun('A,bool),bool),bool)) top:topology('A)) V:fun(fun('A,bool),bool)))))))))))) (#paracompact_space:fun(topology('A),bool) top:topology('A)))))
      #|MICHAEL_PARACOMPACT =  |- (#forall:fun(fun(topology('A),bool),bool) (\top:topology('A). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#regular_space:fun(topology('A),bool) top:topology('A))) (#forall:fun(fun(fun(fun('A,bool),bool),bool),bool) (\U:fun(fun('A,bool),bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) u:fun('A,bool)) U:fun(fun('A,bool),bool))) ((#open_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) u:fun('A,bool)))))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (#UNIONS:fun(fun(fun('A,bool),bool),fun('A,bool)) U:fun(fun('A,bool),bool))) (#topspace:fun(topology('A),fun('A,bool)) top:topology('A))))) (#?:fun(fun(fun(fun('A,bool),bool),bool),bool) (\V:fun(fun('A,bool),bool). ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,bool),bool),bool) (\v:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) v:fun('A,bool)) V:fun(fun('A,bool),bool))) ((#closed_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) v:fun('A,bool)))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (#UNIONS:fun(fun(fun('A,bool),bool),fun('A,bool)) V:fun(fun('A,bool),bool))) (#topspace:fun(topology('A),fun('A,bool)) top:topology('A)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,bool),bool),bool) (\v:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) v:fun('A,bool)) V:fun(fun('A,bool),bool))) (#?:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) u:fun('A,bool)) U:fun(fun('A,bool),bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) v:fun('A,bool)) u:fun('A,bool))))))))) (#forall:fun(fun(fun(fun('A,bool),bool),bool),bool) (\W:fun(fun('A,bool),bool). ((#==>:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun(fun('A,bool),bool),fun(fun(fun('A,bool),bool),bool)) W:fun(fun('A,bool),bool)) V:fun(fun('A,bool),bool))) ((#closed_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) (#UNIONS:fun(fun(fun('A,bool),bool),fun('A,bool)) W:fun(fun('A,bool),bool)))))))))))))))) (#paracompact_space:fun(topology('A),bool) top:topology('A)))))
      #|MICHAEL_PARACOMPACT_EQ =  |- (#forall:fun(fun(topology('A),bool),bool) (\top:topology('A). ((#==>:fun(bool,fun(bool,bool)) (#regular_space:fun(topology('A),bool) top:topology('A))) ((#=:fun(bool,fun(bool,bool)) (#paracompact_space:fun(topology('A),bool) top:topology('A))) (#forall:fun(fun(fun(fun('A,bool),bool),bool),bool) (\U:fun(fun('A,bool),bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) u:fun('A,bool)) U:fun(fun('A,bool),bool))) ((#open_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) u:fun('A,bool)))))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (#UNIONS:fun(fun(fun('A,bool),bool),fun('A,bool)) U:fun(fun('A,bool),bool))) (#topspace:fun(topology('A),fun('A,bool)) top:topology('A))))) (#?:fun(fun(fun(fun('A,bool),bool),bool),bool) (\V:fun(fun('A,bool),bool). ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,bool),bool),bool) (\v:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) v:fun('A,bool)) V:fun(fun('A,bool),bool))) ((#closed_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) v:fun('A,bool)))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (#UNIONS:fun(fun(fun('A,bool),bool),fun('A,bool)) V:fun(fun('A,bool),bool))) (#topspace:fun(topology('A),fun('A,bool)) top:topology('A)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,bool),bool),bool) (\v:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) v:fun('A,bool)) V:fun(fun('A,bool),bool))) (#?:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(fun('A,bool),fun(fun(fun('A,bool),bool),bool)) u:fun('A,bool)) U:fun(fun('A,bool),bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) v:fun('A,bool)) u:fun('A,bool))))))))) (#forall:fun(fun(fun(fun('A,bool),bool),bool),bool) (\W:fun(fun('A,bool),bool). ((#==>:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun(fun('A,bool),bool),fun(fun(fun('A,bool),bool),bool)) W:fun(fun('A,bool),bool)) V:fun(fun('A,bool),bool))) ((#closed_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) (#UNIONS:fun(fun(fun('A,bool),bool),fun('A,bool)) W:fun(fun('A,bool),bool))))))))))))))))))
      #|PARACOMPACT_SPACE_CLOSED_MAP_IMAGE =  |- (#forall:fun(fun(topology('A),bool),bool) (\top:topology('A). (#forall:fun(fun(topology('B),bool),bool) (\top':topology('B). (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#paracompact_space:fun(topology('A),bool) top:topology('A))) ((#/\:fun(bool,fun(bool,bool)) (#hausdorff_space:fun(topology('A),bool) top:topology('A))) ((#/\:fun(bool,fun(bool,bool)) ((#continuous_map:fun(prod(topology('A),topology('B)),fun(fun('A,'B),bool)) ((#,:fun(topology('A),fun(topology('B),prod(topology('A),topology('B)))) top:topology('A)) top':topology('B))) f:fun('A,'B))) ((#/\:fun(bool,fun(bool,bool)) ((#closed_map:fun(prod(topology('A),topology('B)),fun(fun('A,'B),bool)) ((#,:fun(topology('A),fun(topology('B),prod(topology('A),topology('B)))) top:topology('A)) top':topology('B))) f:fun('A,'B))) ((#=:fun(fun('B,bool),fun(fun('B,bool),bool)) ((#IMAGE:fun(fun('A,'B),fun(fun('A,bool),fun('B,bool))) f:fun('A,'B)) (#topspace:fun(topology('A),fun('A,bool)) top:topology('A)))) (#topspace:fun(topology('B),fun('B,bool)) top':topology('B)))))))) (#paracompact_space:fun(topology('B),bool) top':topology('B)))))))))
      #|types = metric/1 net/1 topology/1 tybit1/1 tybit0/1 finite_prod/2 finite_diff/2 finite_sum/2 cart/2 finite_image/1 int/0 real/0 hreal/0 nadd/0 char/0 list/1 option/1 sum/2 recspace/1 num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = locally_metrizable_space realcompact_space collectionwise_normal_space countably_paracompact_space cantor_set cantor_map cantor_term cantor_space dimension_le sigma_locally_finite_in paracompact_space cfunspace funspace nsphere euclidean_space capped_metric fccoverable_in ulc_space fccoverable_space mdiameter cauchy_continuous_map uniformly_continuous_map lipschitz_continuous_map prod_metric completely_metrizable_space contractible_space homotopy_equivalent_space homotopic_with alexandroff_compactification kification k_space quasi_components_of quasi_component_of locally_connected_space locally_connected_at weakly_locally_connected_at locally_path_connected_space locally_path_connected_at weakly_locally_path_connected_at completely_regular_space normal_space path_components_of path_component_of path_connected_in path_connected_space path_in real_summable real_infsum real_sums reallim ---> topcontinuous_at totally_bounded_in mcomplete cauchy_in limit atpointof real_compact real_bounded real_euclidean_metric euclideanreal real_closed real_open locally_compact_space regular_space kolmogorov_quotient t0_space neighbourhood_base_of neighbourhood_base_at monotone_map connected_components_of connected_component_of separated_between connected_in connected_space metrizable_space discrete_metric mbounded msphere mcball mtopology submetric mball mdist mspace dest_metric metric is_metric_space borel_measurable_map borel_in gdelta_in fsigma_in sequentially trivial_limit eventually within netlimit netlimits netfilter dest_net mk_net separable_space first_countable second_countable lindelof_space perfect_map proper_map kc_space hausdorff_space t1_space separated_in compact_space compact_in retract_of_space retraction_map section_map retraction_maps embedding_map homeomorphic_space homeomorphic_maps homeomorphic_map sum_topology product_topology prod_topology quotient_map closed_map open_map continuous_map locally_finite_in frontier_of interior_of closure_of derived_set_of hereditarily subtopology discrete_space discrete_topology closed_in topspace open_in topology istopology ITER suslin suslin_operation relative_to from hull matrify vectorize closed_real_interval open_real_interval is_realinterval frac floor rational ^_c *_c +_c ordinal linseg inseg properly strictly antichain chain wqoset woset toset poset qoset fld superadmissible tailadmissible admissible CASEWISE PCROSS vector mktybit1 _100531 _dest_tybit1 _mk_tybit1 mktybit0 _100512 _dest_tybit0 _mk_tybit0 dest_finite_prod mk_finite_prod dest_finite_diff mk_finite_diff sndcart fstcart pastecart dest_finite_sum mk_finite_sum lambda $ dest_cart mk_cart dest_finite_image finite_index dimindex polynomial_function sum nsum isum product iproduct nproduct iterato iterate support monoidal neutral .. has_sup has_inf inf sup COUNTABLE >_c >=_c =_c <_c <=_c ARBITRARY INTERSECTION_OF UNION_OF pairwise list_of_set set_of_list disjoint_union product_map cartesian_product RESTRICTION EXTENSIONAL ARB CROSS HAS_SIZE CARD ITSET FINREC REST CHOICE BIJ SURJ INJ IMAGE INFINITE FINITE SING DISJOINT PSUBSET SUBSET DELETE DIFF INTERS INTER UNIONS UNION UNIV INSERT EMPTY SETSPEC GSPEC IN real_zpow prime num_lcm num_gcd num_coprime num_mod num_divides num_of_int int_lcm int_gcd int_coprime int_mod int_divides real_mod == rem div int_pow int_min int_max int_sgn int_abs int_mul int_sub int_add int_neg int_of_num int_gt int_ge int_lt int_le real_of_int int_of_real integer DECIMAL sqrt real_sgn real_min real_max real_div real_pow real_abs real_gt real_ge real_lt real_sub real_inv real_le real_mul real_add real_neg real_of_num dest_real mk_real treal_eq treal_inv treal_le treal_mul treal_add treal_neg treal_of_num hreal_inv hreal_le hreal_mul hreal_add hreal_of_num dest_hreal mk_hreal nadd_inv nadd_rinv nadd_mul nadd_add nadd_le nadd_of_num nadd_eq dest_nadd mk_nadd is_nadd dist ASCII _22943 _dest_char _mk_char list_of_seq PAIRWISE ALLPAIRS ZIP ITLIST2 ASSOC FILTER EL MAP2 ALL2 MEM ITLIST EX ALL NULL REPLICATE BUTLAST LAST MAP LENGTH REVERSE APPEND TL HD ISO CONS NIL _dest_list _mk_list SOME NONE _dest_option _mk_option OUTR OUTL INR INL _dest_sum _mk_sum FNIL FCONS CONSTR BOTTOM _dest_rec _mk_rec ZRECSPACE ZBOT ZCONSTR INJP INJF INJA INJN NUMRIGHT NUMLEFT NUMSUM NUMSND NUMFST NUMPAIR MEASURE WF minimal MOD DIV FACT - ODD EVEN MIN MAX > >= < <= EXP * + PRE BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 429
      #|Warning: inventing type variables
      #|counter_tyvar = zz_counter:'?1
      #|counter_genvar = _1113843:bool
      #|
    ),
  )
}

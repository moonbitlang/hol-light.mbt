// Complex/grobner_examples.ml in its directory's load order: the test block of
// complex/grobner_examples/grobner_examples_ref_test.mbt (tools/ocaml_ref/chain_test.py), with the same golden
// (tools/ocaml_ref/Complex_grobner_examples_ref.expected).

///|
test "Complex/grobner_examples matches Complex/grobner_examples.ml" {
  @testkit.release_output()
  @grobner_examples.load()
  let log = @testkit.Log::new()
  log.capture_reports()
  for
    th in [
      "simp", "theorems", "ind_defs", "class", "trivia", "canon", "meson", "firstorder",
      "metis", "thecops", "quot", "impconv", "pair", "compute", "nums", "recursion",
      "arith", "wf", "calc_num", "normalizer", "grobner", "ind_types", "lists", "realax",
      "calc_int", "realarith", "real", "calc_rat", "int", "sets", "iterate", "cart",
      "define", "Library/analysis", "Library/transc", "Library/floor", "Complex/complexnumbers",
      "Complex/complex_transc", "Complex/cpoly", "Complex/fundamental", "Complex/quelim",
      "Complex/complex_grobner", "Complex/complex_real", "Complex/quelim_examples",
      "Complex/grobner_examples",
    ] {
    log.show_theory_output(th)
  }
  log.show_theory_trace("Complex/grobner_examples")
  log.capture_stdout()
  // BEGIN generated theorem list
  log.attempt("LAGRANGE_4", () => sthm(@grobner_examples.thm("LAGRANGE_4")))
  log.attempt("LAGRANGE_8", () => sthm(@grobner_examples.thm("LAGRANGE_8")))
  log.attempt("LIOUVILLE", () => sthm(@grobner_examples.thm("LIOUVILLE")))
  log.attempt("FLECK", () => sthm(@grobner_examples.thm("FLECK")))
  log.attempt("HURWITZ", () => sthm(@grobner_examples.thm("HURWITZ")))
  log.attempt("SCHUR", () => sthm(@grobner_examples.thm("SCHUR")))
  log.attempt("det3", () => sthm(@grobner_examples.thm("det3")))
  log.attempt("DET_TRANSPOSE", () => sthm(@grobner_examples.thm("DET_TRANSPOSE")))
  log.attempt("sdet3", () => sthm(@grobner_examples.thm("sdet3")))
  log.attempt("SDET3_PERMUTE_1", () => sthm(@grobner_examples.thm("SDET3_PERMUTE_1")))
  log.attempt("SDET3_PERMUTE_2", () => sthm(@grobner_examples.thm("SDET3_PERMUTE_2")))
  log.attempt("SDET_SUM", () => sthm(@grobner_examples.thm("SDET_SUM")))
  log.attempt("SDET_CRAMER", () => sthm(@grobner_examples.thm("SDET_CRAMER")))
  log.attempt("SDET_NZ", () => sthm(@grobner_examples.thm("SDET_NZ")))
  log.attempt("SDET_LINCOMB", () => sthm(@grobner_examples.thm("SDET_LINCOMB")))
  log.attempt("collinear", () => sthm(@grobner_examples.thm("collinear")))
  log.attempt("parallel", () => sthm(@grobner_examples.thm("parallel")))
  log.attempt("perpendicular", () => sthm(@grobner_examples.thm("perpendicular")))
  log.attempt("oncircle_with_diagonal", () => {
    sthm(@grobner_examples.thm("oncircle_with_diagonal"))
  })
  log.attempt("length", () => sthm(@grobner_examples.thm("length")))
  log.attempt("lengths_eq", () => sthm(@grobner_examples.thm("lengths_eq")))
  log.attempt("is_midpoint", () => sthm(@grobner_examples.thm("is_midpoint")))
  log.attempt("is_intersection", () => sthm(@grobner_examples.thm("is_intersection")))
  log.attempt("isotropic", () => sthm(@grobner_examples.thm("isotropic")))
  log.attempt("distinctpairs", () => sthm(@grobner_examples.thm("distinctpairs")))
  log.attempt("PAIR_BETA_THM", () => sthm(@grobner_examples.thm("PAIR_BETA_THM")))
  log.attempt("CENTROID", () => sthm(@grobner_examples.thm("CENTROID")))
  log.attempt("GAUSS", () => sthm(@grobner_examples.thm("GAUSS")))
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
      #|0..0..solved at 2
      #|0..0..1..2..6..12..27..solved at 44
      #|0..0..2..5..13..solved at 19
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 2 critical pairs
      #|4 basis elements and 3 critical pairs
      #|5 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|0..0..1..solved at 4
      #|0..0..0..2..5..10..36..99..238..solved at 539
      #|0..0..2..7..16..35..82..solved at 89
      #|0..0..1..2..3..9..18..30..66..122..244..644..1599..3479..solved at 7777
      #|0..0..1..3..5..11..25..43..85..168..300..solved at 387
      #|0..0..1..3..5..11..25..43..85..168..300..715..1496..3025..solved at 4032
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|2 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 1 critical pairs
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|0..0..3..solved at 6
      #|0..0..1..4..12..54..158..817..solved at 3550
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|4 basis elements and 1 critical pairs
      #|4 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|6 basis elements and 10 critical pairs
      #|7 basis elements and 11 critical pairs
      #|7 basis elements and 10 critical pairs
      #|8 basis elements and 11 critical pairs
      #|8 basis elements and 10 critical pairs
      #|9 basis elements and 12 critical pairs
      #|10 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|6 basis elements and 10 critical pairs
      #|7 basis elements and 11 critical pairs
      #|7 basis elements and 10 critical pairs
      #|8 basis elements and 11 critical pairs
      #|8 basis elements and 10 critical pairs
      #|9 basis elements and 14 critical pairs
      #|9 basis elements and 13 critical pairs
      #|10 basis elements and 19 critical pairs
      #|11 basis elements and 22 critical pairs
      #|12 basis elements and 25 critical pairs
      #|13 basis elements and 31 critical pairs
      #|13 basis elements and 30 critical pairs
      #|13 basis elements and 29 critical pairs
      #|13 basis elements and 28 critical pairs
      #|13 basis elements and 27 critical pairs
      #|14 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|4 basis elements and 1 critical pairs
      #|4 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|6 basis elements and 11 critical pairs
      #|7 basis elements and 12 critical pairs
      #|7 basis elements and 11 critical pairs
      #|8 basis elements and 12 critical pairs
      #|8 basis elements and 11 critical pairs
      #|9 basis elements and 14 critical pairs
      #|10 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|6 basis elements and 11 critical pairs
      #|7 basis elements and 12 critical pairs
      #|7 basis elements and 11 critical pairs
      #|8 basis elements and 12 critical pairs
      #|8 basis elements and 11 critical pairs
      #|9 basis elements and 16 critical pairs
      #|9 basis elements and 15 critical pairs
      #|10 basis elements and 20 critical pairs
      #|11 basis elements and 26 critical pairs
      #|12 basis elements and 30 critical pairs
      #|13 basis elements and 34 critical pairs
      #|14 basis elements and 41 critical pairs
      #|14 basis elements and 40 critical pairs
      #|14 basis elements and 39 critical pairs
      #|14 basis elements and 38 critical pairs
      #|14 basis elements and 37 critical pairs
      #|15 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|4 basis elements and 3 critical pairs
      #|5 basis elements and 4 critical pairs
      #|5 basis elements and 3 critical pairs
      #|6 basis elements and 5 critical pairs
      #|7 basis elements and 7 critical pairs
      #|7 basis elements and 6 critical pairs
      #|8 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|2 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|0..0..2..solved at 5
      #|2 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 1 critical pairs
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 2 critical pairs
      #|4 basis elements and 3 critical pairs
      #|4 basis elements and 2 critical pairs
      #|5 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 2 critical pairs
      #|4 basis elements and 3 critical pairs
      #|4 basis elements and 2 critical pairs
      #|5 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|2 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 2 critical pairs
      #|4 basis elements and 3 critical pairs
      #|4 basis elements and 2 critical pairs
      #|5 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|2 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 2 critical pairs
      #|4 basis elements and 3 critical pairs
      #|4 basis elements and 2 critical pairs
      #|5 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|2 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 1 critical pairs
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|2 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 1 critical pairs
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|0..0..1..2..5..solved at 11
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|2 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|4 basis elements and 3 critical pairs
      #|5 basis elements and 4 critical pairs
      #|5 basis elements and 3 critical pairs
      #|6 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|2 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 2 critical pairs
      #|4 basis elements and 3 critical pairs
      #|4 basis elements and 2 critical pairs
      #|5 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|2 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 1 critical pairs
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|0..0..solved at 2
      #|0..0..1..2..3..17..34..51..188..430..703..solved at 2179
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|0..0..2..7..solved at 11
      #|0..0..2..6..17..60..191..914..4108..solved at 4606
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|1 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..3..9..22..45..78..124..solved at 152
      #|0..0..1..3..13..26..56..93..solved at 101
      #|0..0..solved at 3
      #|0..0..2..6..12..22..45..86..156..309..656..1564..solved at 2043
      #|0..0..1..3..5..12..28..62..139..319..800..solved at 1691
      #|0..0..1..3..5..11..solved at 23
      #|0..0..1..2..3..8..15..22..solved at 39
      #|0..0..2..6..solved at 13
      #|0..0..1..solved at 4
      #|0..0..1..2..4..solved at 9
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..3..11..25..45..solved at 58
      #|0..0..4..9..29..64..115..236..413..744..solved at 985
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
      #|0..0..1..3..7..15..26..46..72..105..165..245..353..solved at 452
      #|0..0..1..3..7..15..26..46..75..112..195..315..485..solved at 574
      #|0..0..1..solved at 4
      #|0..0..1..3..8..20..42..solved at 77
      #|0..0..solved at 2
      #|0..0..1..solved at 6
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..4..8..18..35..61..95..141..194..solved at 213
      #|0..0..4..8..18..35..61..95..141..194..solved at 213
      #|0..0..4..8..18..35..61..95..141..194..solved at 213
      #|0..0..4..8..18..35..61..95..141..194..solved at 213
      #|0..0..4..8..18..35..61..95..141..194..solved at 213
      #|0..0..4..8..18..35..61..95..141..194..solved at 213
      #|0..0..4..8..18..35..61..95..141..194..solved at 213
      #|0..0..4..8..18..35..61..95..141..194..solved at 213
      #|0..0..1..3..solved at 7
      #|0..0..1..2..5..11..22..solved at 30
      #|0..0..1..2..5..13..28..solved at 53
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..4..8..13..solved at 22
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..solved at 10
      #|0..0..1..solved at 4
      #|0..0..1..6..17..39..106..248..577..1307..2968..7046..17225..43831..115757..solved at 115951
      #|Warning: inventing type variables
      #|0..0..2..4..solved at 8
      #|0..0..solved at 2
      #|0..0..1..3..5..14..28..60..solved at 69
      #|0..0..2..4..13..26..58..105..216..364..solved at 472
      #|0..0..4..8..23..44..86..147..260..412..solved at 484
      #|0..0..4..8..18..34..57..89..solved at 100
      #|0..0..4..11..26..48..86..143..205..289..402..552..753..1023..solved at 1173
      #|0..0..2..5..12..24..42..69..101..141..193..282..386..531..solved at 556
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..2..5..solved at 10
      #|Warning: inventing type variables
      #|0..0..2..5..solved at 9
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..3..solved at 7
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|4 basis elements and 5 critical pairs
      #|5 basis elements and 8 critical pairs
      #|5 basis elements and 7 critical pairs
      #|6 basis elements and 11 critical pairs
      #|7 basis elements and 0 critical pairs
      #|CPU time (user): <t>
      #|4 basis elements and 5 critical pairs
      #|5 basis elements and 8 critical pairs
      #|5 basis elements and 7 critical pairs
      #|6 basis elements and 11 critical pairs
      #|7 basis elements and 0 critical pairs
      #|CPU time (user): <t>
      #|4 basis elements and 2 critical pairs
      #|5 basis elements and 3 critical pairs
      #|5 basis elements and 2 critical pairs
      #|6 basis elements and 0 critical pairs
      #|CPU time (user): <t>
      #|4 basis elements and 2 critical pairs
      #|5 basis elements and 3 critical pairs
      #|5 basis elements and 2 critical pairs
      #|6 basis elements and 0 critical pairs
      #|CPU time (user): <t>
      #|7 basis elements and 9 critical pairs
      #|8 basis elements and 10 critical pairs
      #|9 basis elements and 12 critical pairs
      #|10 basis elements and 15 critical pairs
      #|11 basis elements and 18 critical pairs
      #|11 basis elements and 17 critical pairs
      #|12 basis elements and 22 critical pairs
      #|13 basis elements and 26 critical pairs
      #|14 basis elements and 33 critical pairs
      #|15 basis elements and 39 critical pairs
      #|15 basis elements and 38 critical pairs
      #|15 basis elements and 37 critical pairs
      #|15 basis elements and 36 critical pairs
      #|15 basis elements and 35 critical pairs
      #|16 basis elements and 44 critical pairs
      #|17 basis elements and 54 critical pairs
      #|18 basis elements and 61 critical pairs
      #|19 basis elements and 65 critical pairs
      #|19 basis elements and 64 critical pairs
      #|19 basis elements and 63 critical pairs
      #|20 basis elements and 67 critical pairs
      #|20 basis elements and 66 critical pairs
      #|20 basis elements and 65 critical pairs
      #|20 basis elements and 64 critical pairs
      #|21 basis elements and 74 critical pairs
      #|21 basis elements and 73 critical pairs
      #|21 basis elements and 72 critical pairs
      #|21 basis elements and 71 critical pairs
      #|21 basis elements and 70 critical pairs
      #|21 basis elements and 69 critical pairs
      #|21 basis elements and 68 critical pairs
      #|21 basis elements and 67 critical pairs
      #|21 basis elements and 66 critical pairs
      #|21 basis elements and 65 critical pairs
      #|21 basis elements and 64 critical pairs
      #|21 basis elements and 63 critical pairs
      #|22 basis elements and 74 critical pairs
      #|22 basis elements and 73 critical pairs
      #|23 basis elements and 84 critical pairs
      #|23 basis elements and 83 critical pairs
      #|24 basis elements and 94 critical pairs
      #|24 basis elements and 93 critical pairs
      #|24 basis elements and 92 critical pairs
      #|24 basis elements and 91 critical pairs
      #|24 basis elements and 90 critical pairs
      #|25 basis elements and 98 critical pairs
      #|25 basis elements and 97 critical pairs
      #|25 basis elements and 96 critical pairs
      #|25 basis elements and 95 critical pairs
      #|26 basis elements and 107 critical pairs
      #|26 basis elements and 106 critical pairs
      #|26 basis elements and 105 critical pairs
      #|26 basis elements and 104 critical pairs
      #|27 basis elements and 119 critical pairs
      #|28 basis elements and 129 critical pairs
      #|28 basis elements and 128 critical pairs
      #|28 basis elements and 127 critical pairs
      #|28 basis elements and 126 critical pairs
      #|29 basis elements and 0 critical pairs
      #|CPU time (user): <t>
      #|7 basis elements and 6 critical pairs
      #|8 basis elements and 7 critical pairs
      #|9 basis elements and 9 critical pairs
      #|9 basis elements and 8 critical pairs
      #|10 basis elements and 12 critical pairs
      #|11 basis elements and 18 critical pairs
      #|11 basis elements and 17 critical pairs
      #|11 basis elements and 16 critical pairs
      #|12 basis elements and 21 critical pairs
      #|12 basis elements and 20 critical pairs
      #|13 basis elements and 28 critical pairs
      #|13 basis elements and 27 critical pairs
      #|13 basis elements and 26 critical pairs
      #|13 basis elements and 25 critical pairs
      #|14 basis elements and 30 critical pairs
      #|14 basis elements and 29 critical pairs
      #|14 basis elements and 28 critical pairs
      #|14 basis elements and 27 critical pairs
      #|14 basis elements and 26 critical pairs
      #|14 basis elements and 25 critical pairs
      #|15 basis elements and 32 critical pairs
      #|15 basis elements and 31 critical pairs
      #|16 basis elements and 40 critical pairs
      #|17 basis elements and 51 critical pairs
      #|18 basis elements and 60 critical pairs
      #|18 basis elements and 59 critical pairs
      #|18 basis elements and 58 critical pairs
      #|19 basis elements and 64 critical pairs
      #|19 basis elements and 63 critical pairs
      #|19 basis elements and 62 critical pairs
      #|20 basis elements and 0 critical pairs
      #|7 basis elements and 6 critical pairs
      #|8 basis elements and 8 critical pairs
      #|9 basis elements and 11 critical pairs
      #|9 basis elements and 10 critical pairs
      #|10 basis elements and 13 critical pairs
      #|11 basis elements and 18 critical pairs
      #|12 basis elements and 24 critical pairs
      #|12 basis elements and 23 critical pairs
      #|12 basis elements and 22 critical pairs
      #|13 basis elements and 28 critical pairs
      #|13 basis elements and 27 critical pairs
      #|13 basis elements and 26 critical pairs
      #|13 basis elements and 25 critical pairs
      #|14 basis elements and 33 critical pairs
      #|15 basis elements and 42 critical pairs
      #|16 basis elements and 49 critical pairs
      #|17 basis elements and 53 critical pairs
      #|17 basis elements and 52 critical pairs
      #|17 basis elements and 51 critical pairs
      #|18 basis elements and 55 critical pairs
      #|18 basis elements and 54 critical pairs
      #|18 basis elements and 53 critical pairs
      #|18 basis elements and 52 critical pairs
      #|19 basis elements and 61 critical pairs
      #|19 basis elements and 60 critical pairs
      #|19 basis elements and 59 critical pairs
      #|19 basis elements and 58 critical pairs
      #|19 basis elements and 57 critical pairs
      #|19 basis elements and 56 critical pairs
      #|19 basis elements and 55 critical pairs
      #|19 basis elements and 54 critical pairs
      #|19 basis elements and 53 critical pairs
      #|19 basis elements and 52 critical pairs
      #|19 basis elements and 51 critical pairs
      #|19 basis elements and 50 critical pairs
      #|20 basis elements and 59 critical pairs
      #|20 basis elements and 58 critical pairs
      #|21 basis elements and 67 critical pairs
      #|21 basis elements and 66 critical pairs
      #|21 basis elements and 65 critical pairs
      #|21 basis elements and 64 critical pairs
      #|21 basis elements and 63 critical pairs
      #|21 basis elements and 62 critical pairs
      #|22 basis elements and 69 critical pairs
      #|22 basis elements and 68 critical pairs
      #|22 basis elements and 67 critical pairs
      #|22 basis elements and 66 critical pairs
      #|23 basis elements and 0 critical pairs
      #|7 basis elements and 9 critical pairs
      #|8 basis elements and 10 critical pairs
      #|9 basis elements and 12 critical pairs
      #|10 basis elements and 14 critical pairs
      #|10 basis elements and 13 critical pairs
      #|11 basis elements and 17 critical pairs
      #|12 basis elements and 22 critical pairs
      #|13 basis elements and 25 critical pairs
      #|13 basis elements and 24 critical pairs
      #|13 basis elements and 23 critical pairs
      #|13 basis elements and 22 critical pairs
      #|13 basis elements and 21 critical pairs
      #|14 basis elements and 27 critical pairs
      #|14 basis elements and 26 critical pairs
      #|15 basis elements and 34 critical pairs
      #|15 basis elements and 33 critical pairs
      #|15 basis elements and 32 critical pairs
      #|16 basis elements and 40 critical pairs
      #|16 basis elements and 39 critical pairs
      #|17 basis elements and 44 critical pairs
      #|17 basis elements and 43 critical pairs
      #|17 basis elements and 42 critical pairs
      #|17 basis elements and 41 critical pairs
      #|17 basis elements and 40 critical pairs
      #|18 basis elements and 46 critical pairs
      #|18 basis elements and 45 critical pairs
      #|18 basis elements and 44 critical pairs
      #|18 basis elements and 43 critical pairs
      #|18 basis elements and 42 critical pairs
      #|18 basis elements and 41 critical pairs
      #|18 basis elements and 40 critical pairs
      #|18 basis elements and 39 critical pairs
      #|18 basis elements and 38 critical pairs
      #|18 basis elements and 37 critical pairs
      #|18 basis elements and 36 critical pairs
      #|18 basis elements and 35 critical pairs
      #|18 basis elements and 34 critical pairs
      #|18 basis elements and 33 critical pairs
      #|18 basis elements and 32 critical pairs
      #|18 basis elements and 31 critical pairs
      #|18 basis elements and 30 critical pairs
      #|18 basis elements and 29 critical pairs
      #|18 basis elements and 28 critical pairs
      #|18 basis elements and 27 critical pairs
      #|18 basis elements and 26 critical pairs
      #|19 basis elements and 36 critical pairs
      #|19 basis elements and 35 critical pairs
      #|20 basis elements and 47 critical pairs
      #|21 basis elements and 56 critical pairs
      #|21 basis elements and 55 critical pairs
      #|21 basis elements and 54 critical pairs
      #|21 basis elements and 53 critical pairs
      #|21 basis elements and 52 critical pairs
      #|22 basis elements and 57 critical pairs
      #|23 basis elements and 62 critical pairs
      #|24 basis elements and 71 critical pairs
      #|24 basis elements and 70 critical pairs
      #|24 basis elements and 69 critical pairs
      #|24 basis elements and 68 critical pairs
      #|24 basis elements and 67 critical pairs
      #|24 basis elements and 66 critical pairs
      #|24 basis elements and 65 critical pairs
      #|24 basis elements and 64 critical pairs
      #|24 basis elements and 63 critical pairs
      #|24 basis elements and 62 critical pairs
      #|24 basis elements and 61 critical pairs
      #|24 basis elements and 60 critical pairs
      #|24 basis elements and 59 critical pairs
      #|24 basis elements and 58 critical pairs
      #|24 basis elements and 57 critical pairs
      #|24 basis elements and 56 critical pairs
      #|24 basis elements and 55 critical pairs
      #|24 basis elements and 54 critical pairs
      #|24 basis elements and 53 critical pairs
      #|24 basis elements and 52 critical pairs
      #|25 basis elements and 66 critical pairs
      #|25 basis elements and 65 critical pairs
      #|25 basis elements and 64 critical pairs
      #|26 basis elements and 71 critical pairs
      #|26 basis elements and 70 critical pairs
      #|26 basis elements and 69 critical pairs
      #|26 basis elements and 68 critical pairs
      #|26 basis elements and 67 critical pairs
      #|27 basis elements and 0 critical pairs
      #|CPU time (user): <t>
      #|9 basis elements and 9 critical pairs
      #|10 basis elements and 11 critical pairs
      #|11 basis elements and 14 critical pairs
      #|12 basis elements and 17 critical pairs
      #|12 basis elements and 16 critical pairs
      #|13 basis elements and 20 critical pairs
      #|14 basis elements and 26 critical pairs
      #|15 basis elements and 34 critical pairs
      #|16 basis elements and 39 critical pairs
      #|16 basis elements and 38 critical pairs
      #|16 basis elements and 37 critical pairs
      #|16 basis elements and 36 critical pairs
      #|17 basis elements and 40 critical pairs
      #|17 basis elements and 39 critical pairs
      #|17 basis elements and 38 critical pairs
      #|17 basis elements and 37 critical pairs
      #|17 basis elements and 36 critical pairs
      #|18 basis elements and 41 critical pairs
      #|18 basis elements and 40 critical pairs
      #|18 basis elements and 39 critical pairs
      #|18 basis elements and 38 critical pairs
      #|18 basis elements and 37 critical pairs
      #|19 basis elements and 46 critical pairs
      #|20 basis elements and 54 critical pairs
      #|20 basis elements and 53 critical pairs
      #|21 basis elements and 66 critical pairs
      #|21 basis elements and 65 critical pairs
      #|21 basis elements and 64 critical pairs
      #|22 basis elements and 76 critical pairs
      #|23 basis elements and 89 critical pairs
      #|23 basis elements and 88 critical pairs
      #|24 basis elements and 93 critical pairs
      #|24 basis elements and 92 critical pairs
      #|24 basis elements and 91 critical pairs
      #|24 basis elements and 90 critical pairs
      #|24 basis elements and 89 critical pairs
      #|25 basis elements and 100 critical pairs
      #|26 basis elements and 113 critical pairs
      #|27 basis elements and 122 critical pairs
      #|27 basis elements and 121 critical pairs
      #|27 basis elements and 120 critical pairs
      #|27 basis elements and 119 critical pairs
      #|27 basis elements and 118 critical pairs
      #|27 basis elements and 117 critical pairs
      #|27 basis elements and 116 critical pairs
      #|27 basis elements and 115 critical pairs
      #|27 basis elements and 114 critical pairs
      #|27 basis elements and 113 critical pairs
      #|27 basis elements and 112 critical pairs
      #|27 basis elements and 111 critical pairs
      #|27 basis elements and 110 critical pairs
      #|27 basis elements and 109 critical pairs
      #|27 basis elements and 108 critical pairs
      #|27 basis elements and 107 critical pairs
      #|27 basis elements and 106 critical pairs
      #|27 basis elements and 105 critical pairs
      #|27 basis elements and 104 critical pairs
      #|27 basis elements and 103 critical pairs
      #|27 basis elements and 102 critical pairs
      #|27 basis elements and 101 critical pairs
      #|27 basis elements and 100 critical pairs
      #|27 basis elements and 99 critical pairs
      #|27 basis elements and 98 critical pairs
      #|27 basis elements and 97 critical pairs
      #|27 basis elements and 96 critical pairs
      #|27 basis elements and 95 critical pairs
      #|27 basis elements and 94 critical pairs
      #|27 basis elements and 93 critical pairs
      #|27 basis elements and 92 critical pairs
      #|27 basis elements and 91 critical pairs
      #|27 basis elements and 90 critical pairs
      #|27 basis elements and 89 critical pairs
      #|27 basis elements and 88 critical pairs
      #|27 basis elements and 87 critical pairs
      #|27 basis elements and 86 critical pairs
      #|27 basis elements and 85 critical pairs
      #|27 basis elements and 84 critical pairs
      #|28 basis elements and 96 critical pairs
      #|28 basis elements and 95 critical pairs
      #|28 basis elements and 94 critical pairs
      #|28 basis elements and 93 critical pairs
      #|28 basis elements and 92 critical pairs
      #|28 basis elements and 91 critical pairs
      #|28 basis elements and 90 critical pairs
      #|28 basis elements and 89 critical pairs
      #|28 basis elements and 88 critical pairs
      #|28 basis elements and 87 critical pairs
      #|28 basis elements and 86 critical pairs
      #|28 basis elements and 85 critical pairs
      #|29 basis elements and 99 critical pairs
      #|29 basis elements and 98 critical pairs
      #|30 basis elements and 116 critical pairs
      #|31 basis elements and 128 critical pairs
      #|31 basis elements and 127 critical pairs
      #|31 basis elements and 126 critical pairs
      #|32 basis elements and 132 critical pairs
      #|32 basis elements and 131 critical pairs
      #|32 basis elements and 130 critical pairs
      #|32 basis elements and 129 critical pairs
      #|33 basis elements and 0 critical pairs
      #|CPU time (user): <t>
      #|9 basis elements and 9 critical pairs
      #|10 basis elements and 12 critical pairs
      #|11 basis elements and 17 critical pairs
      #|12 basis elements and 17 critical pairs
      #|13 basis elements and 18 critical pairs
      #|13 basis elements and 17 critical pairs
      #|14 basis elements and 22 critical pairs
      #|15 basis elements and 24 critical pairs
      #|16 basis elements and 26 critical pairs
      #|16 basis elements and 25 critical pairs
      #|17 basis elements and 29 critical pairs
      #|18 basis elements and 33 critical pairs
      #|18 basis elements and 32 critical pairs
      #|19 basis elements and 36 critical pairs
      #|19 basis elements and 35 critical pairs
      #|20 basis elements and 44 critical pairs
      #|21 basis elements and 50 critical pairs
      #|22 basis elements and 58 critical pairs
      #|22 basis elements and 57 critical pairs
      #|23 basis elements and 65 critical pairs
      #|24 basis elements and 76 critical pairs
      #|25 basis elements and 83 critical pairs
      #|25 basis elements and 82 critical pairs
      #|25 basis elements and 81 critical pairs
      #|26 basis elements and 96 critical pairs
      #|27 basis elements and 108 critical pairs
      #|28 basis elements and 124 critical pairs
      #|28 basis elements and 123 critical pairs
      #|28 basis elements and 122 critical pairs
      #|28 basis elements and 121 critical pairs
      #|29 basis elements and 138 critical pairs
      #|30 basis elements and 152 critical pairs
      #|30 basis elements and 151 critical pairs
      #|30 basis elements and 150 critical pairs
      #|30 basis elements and 149 critical pairs
      #|31 basis elements and 168 critical pairs
      #|32 basis elements and 181 critical pairs
      #|32 basis elements and 180 critical pairs
      #|32 basis elements and 179 critical pairs
      #|32 basis elements and 178 critical pairs
      #|32 basis elements and 177 critical pairs
      #|32 basis elements and 176 critical pairs
      #|33 basis elements and 189 critical pairs
      #|34 basis elements and 206 critical pairs
      #|34 basis elements and 205 critical pairs
      #|35 basis elements and 223 critical pairs
      #|35 basis elements and 222 critical pairs
      #|36 basis elements and 241 critical pairs
      #|36 basis elements and 240 critical pairs
      #|37 basis elements and 266 critical pairs
      #|38 basis elements and 290 critical pairs
      #|38 basis elements and 289 critical pairs
      #|38 basis elements and 288 critical pairs
      #|38 basis elements and 287 critical pairs
      #|39 basis elements and 313 critical pairs
      #|39 basis elements and 312 critical pairs
      #|40 basis elements and 336 critical pairs
      #|40 basis elements and 335 critical pairs
      #|40 basis elements and 334 critical pairs
      #|40 basis elements and 333 critical pairs
      #|41 basis elements and 341 critical pairs
      #|42 basis elements and 364 critical pairs
      #|42 basis elements and 363 critical pairs
      #|43 basis elements and 388 critical pairs
      #|43 basis elements and 387 critical pairs
      #|44 basis elements and 409 critical pairs
      #|45 basis elements and 418 critical pairs
      #|46 basis elements and 449 critical pairs
      #|46 basis elements and 448 critical pairs
      #|46 basis elements and 447 critical pairs
      #|46 basis elements and 446 critical pairs
      #|46 basis elements and 445 critical pairs
      #|47 basis elements and 468 critical pairs
      #|48 basis elements and 490 critical pairs
      #|48 basis elements and 489 critical pairs
      #|49 basis elements and 514 critical pairs
      #|49 basis elements and 513 critical pairs
      #|49 basis elements and 512 critical pairs
      #|49 basis elements and 511 critical pairs
      #|49 basis elements and 510 critical pairs
      #|49 basis elements and 509 critical pairs
      #|50 basis elements and 535 critical pairs
      #|50 basis elements and 534 critical pairs
      #|51 basis elements and 560 critical pairs
      #|51 basis elements and 559 critical pairs
      #|52 basis elements and 575 critical pairs
      #|53 basis elements and 596 critical pairs
      #|54 basis elements and 620 critical pairs
      #|54 basis elements and 619 critical pairs
      #|55 basis elements and 645 critical pairs
      #|56 basis elements and 668 critical pairs
      #|57 basis elements and 693 critical pairs
      #|57 basis elements and 692 critical pairs
      #|57 basis elements and 691 critical pairs
      #|57 basis elements and 690 critical pairs
      #|57 basis elements and 689 critical pairs
      #|57 basis elements and 688 critical pairs
      #|57 basis elements and 687 critical pairs
      #|57 basis elements and 686 critical pairs
      #|57 basis elements and 685 critical pairs
      #|57 basis elements and 684 critical pairs
      #|57 basis elements and 683 critical pairs
      #|57 basis elements and 682 critical pairs
      #|58 basis elements and 700 critical pairs
      #|58 basis elements and 699 critical pairs
      #|59 basis elements and 726 critical pairs
      #|59 basis elements and 725 critical pairs
      #|60 basis elements and 750 critical pairs
      #|60 basis elements and 749 critical pairs
      #|60 basis elements and 748 critical pairs
      #|61 basis elements and 779 critical pairs
      #|61 basis elements and 778 critical pairs
      #|61 basis elements and 777 critical pairs
      #|61 basis elements and 776 critical pairs
      #|61 basis elements and 775 critical pairs
      #|61 basis elements and 774 critical pairs
      #|61 basis elements and 773 critical pairs
      #|61 basis elements and 772 critical pairs
      #|61 basis elements and 771 critical pairs
      #|61 basis elements and 770 critical pairs
      #|62 basis elements and 796 critical pairs
      #|62 basis elements and 795 critical pairs
      #|63 basis elements and 812 critical pairs
      #|64 basis elements and 840 critical pairs
      #|64 basis elements and 839 critical pairs
      #|65 basis elements and 864 critical pairs
      #|65 basis elements and 863 critical pairs
      #|66 basis elements and 887 critical pairs
      #|67 basis elements and 923 critical pairs
      #|68 basis elements and 964 critical pairs
      #|69 basis elements and 1003 critical pairs
      #|70 basis elements and 1046 critical pairs
      #|71 basis elements and 1089 critical pairs
      #|71 basis elements and 1088 critical pairs
      #|71 basis elements and 1087 critical pairs
      #|71 basis elements and 1086 critical pairs
      #|71 basis elements and 1085 critical pairs
      #|71 basis elements and 1084 critical pairs
      #|71 basis elements and 1083 critical pairs
      #|72 basis elements and 1122 critical pairs
      #|72 basis elements and 1121 critical pairs
      #|72 basis elements and 1120 critical pairs
      #|72 basis elements and 1119 critical pairs
      #|72 basis elements and 1118 critical pairs
      #|73 basis elements and 1155 critical pairs
      #|73 basis elements and 1154 critical pairs
      #|73 basis elements and 1153 critical pairs
      #|73 basis elements and 1152 critical pairs
      #|73 basis elements and 1151 critical pairs
      #|73 basis elements and 1150 critical pairs
      #|73 basis elements and 1149 critical pairs
      #|73 basis elements and 1148 critical pairs
      #|73 basis elements and 1147 critical pairs
      #|73 basis elements and 1146 critical pairs
      #|73 basis elements and 1145 critical pairs
      #|73 basis elements and 1144 critical pairs
      #|74 basis elements and 1182 critical pairs
      #|74 basis elements and 1181 critical pairs
      #|74 basis elements and 1180 critical pairs
      #|74 basis elements and 1179 critical pairs
      #|74 basis elements and 1178 critical pairs
      #|74 basis elements and 1177 critical pairs
      #|74 basis elements and 1176 critical pairs
      #|75 basis elements and 1215 critical pairs
      #|76 basis elements and 1252 critical pairs
      #|77 basis elements and 1287 critical pairs
      #|77 basis elements and 1286 critical pairs
      #|77 basis elements and 1285 critical pairs
      #|78 basis elements and 1327 critical pairs
      #|78 basis elements and 1326 critical pairs
      #|78 basis elements and 1325 critical pairs
      #|79 basis elements and 1367 critical pairs
      #|79 basis elements and 1366 critical pairs
      #|80 basis elements and 1404 critical pairs
      #|80 basis elements and 1403 critical pairs
      #|80 basis elements and 1402 critical pairs
      #|80 basis elements and 1401 critical pairs
      #|81 basis elements and 1438 critical pairs
      #|81 basis elements and 1437 critical pairs
      #|81 basis elements and 1436 critical pairs
      #|81 basis elements and 1435 critical pairs
      #|81 basis elements and 1434 critical pairs
      #|81 basis elements and 1433 critical pairs
      #|81 basis elements and 1432 critical pairs
      #|81 basis elements and 1431 critical pairs
      #|81 basis elements and 1430 critical pairs
      #|81 basis elements and 1429 critical pairs
      #|81 basis elements and 1428 critical pairs
      #|81 basis elements and 1427 critical pairs
      #|81 basis elements and 1426 critical pairs
      #|81 basis elements and 1425 critical pairs
      #|81 basis elements and 1424 critical pairs
      #|81 basis elements and 1423 critical pairs
      #|81 basis elements and 1422 critical pairs
      #|81 basis elements and 1421 critical pairs
      #|81 basis elements and 1420 critical pairs
      #|81 basis elements and 1419 critical pairs
      #|81 basis elements and 1418 critical pairs
      #|81 basis elements and 1417 critical pairs
      #|82 basis elements and 1447 critical pairs
      #|82 basis elements and 1446 critical pairs
      #|83 basis elements and 1496 critical pairs
      #|84 basis elements and 1546 critical pairs
      #|84 basis elements and 1545 critical pairs
      #|85 basis elements and 0 critical pairs
      #|CPU time (user): <t>
      #|11 basis elements and 10 critical pairs
      #|12 basis elements and 13 critical pairs
      #|13 basis elements and 18 critical pairs
      #|14 basis elements and 19 critical pairs
      #|15 basis elements and 20 critical pairs
      #|15 basis elements and 19 critical pairs
      #|16 basis elements and 24 critical pairs
      #|17 basis elements and 27 critical pairs
      #|18 basis elements and 29 critical pairs
      #|18 basis elements and 28 critical pairs
      #|19 basis elements and 33 critical pairs
      #|20 basis elements and 37 critical pairs
      #|20 basis elements and 36 critical pairs
      #|21 basis elements and 40 critical pairs
      #|21 basis elements and 39 critical pairs
      #|22 basis elements and 49 critical pairs
      #|23 basis elements and 56 critical pairs
      #|24 basis elements and 64 critical pairs
      #|24 basis elements and 63 critical pairs
      #|25 basis elements and 72 critical pairs
      #|26 basis elements and 83 critical pairs
      #|27 basis elements and 90 critical pairs
      #|27 basis elements and 89 critical pairs
      #|27 basis elements and 88 critical pairs
      #|28 basis elements and 104 critical pairs
      #|29 basis elements and 117 critical pairs
      #|30 basis elements and 134 critical pairs
      #|30 basis elements and 133 critical pairs
      #|31 basis elements and 140 critical pairs
      #|31 basis elements and 139 critical pairs
      #|31 basis elements and 138 critical pairs
      #|32 basis elements and 157 critical pairs
      #|33 basis elements and 173 critical pairs
      #|33 basis elements and 172 critical pairs
      #|33 basis elements and 171 critical pairs
      #|33 basis elements and 170 critical pairs
      #|34 basis elements and 190 critical pairs
      #|35 basis elements and 203 critical pairs
      #|35 basis elements and 202 critical pairs
      #|35 basis elements and 201 critical pairs
      #|35 basis elements and 200 critical pairs
      #|35 basis elements and 199 critical pairs
      #|35 basis elements and 198 critical pairs
      #|36 basis elements and 212 critical pairs
      #|37 basis elements and 231 critical pairs
      #|37 basis elements and 230 critical pairs
      #|38 basis elements and 250 critical pairs
      #|38 basis elements and 249 critical pairs
      #|39 basis elements and 269 critical pairs
      #|39 basis elements and 268 critical pairs
      #|40 basis elements and 296 critical pairs
      #|41 basis elements and 322 critical pairs
      #|41 basis elements and 321 critical pairs
      #|41 basis elements and 320 critical pairs
      #|42 basis elements and 330 critical pairs
      #|42 basis elements and 329 critical pairs
      #|43 basis elements and 357 critical pairs
      #|43 basis elements and 356 critical pairs
      #|44 basis elements and 382 critical pairs
      #|44 basis elements and 381 critical pairs
      #|44 basis elements and 380 critical pairs
      #|44 basis elements and 379 critical pairs
      #|45 basis elements and 389 critical pairs
      #|46 basis elements and 414 critical pairs
      #|46 basis elements and 413 critical pairs
      #|47 basis elements and 440 critical pairs
      #|47 basis elements and 439 critical pairs
      #|48 basis elements and 463 critical pairs
      #|49 basis elements and 475 critical pairs
      #|49 basis elements and 474 critical pairs
      #|50 basis elements and 491 critical pairs
      #|51 basis elements and 511 critical pairs
      #|52 basis elements and 535 critical pairs
      #|53 basis elements and 556 critical pairs
      #|54 basis elements and 580 critical pairs
      #|55 basis elements and 603 critical pairs
      #|55 basis elements and 602 critical pairs
      #|55 basis elements and 601 critical pairs
      #|55 basis elements and 600 critical pairs
      #|55 basis elements and 599 critical pairs
      #|55 basis elements and 598 critical pairs
      #|55 basis elements and 597 critical pairs
      #|55 basis elements and 596 critical pairs
      #|55 basis elements and 595 critical pairs
      #|55 basis elements and 594 critical pairs
      #|56 basis elements and 612 critical pairs
      #|56 basis elements and 611 critical pairs
      #|57 basis elements and 636 critical pairs
      #|57 basis elements and 635 critical pairs
      #|58 basis elements and 658 critical pairs
      #|59 basis elements and 688 critical pairs
      #|59 basis elements and 687 critical pairs
      #|60 basis elements and 717 critical pairs
      #|60 basis elements and 716 critical pairs
      #|60 basis elements and 715 critical pairs
      #|60 basis elements and 714 critical pairs
      #|60 basis elements and 713 critical pairs
      #|60 basis elements and 712 critical pairs
      #|60 basis elements and 711 critical pairs
      #|60 basis elements and 710 critical pairs
      #|60 basis elements and 709 critical pairs
      #|61 basis elements and 736 critical pairs
      #|61 basis elements and 735 critical pairs
      #|61 basis elements and 734 critical pairs
      #|62 basis elements and 751 critical pairs
      #|63 basis elements and 780 critical pairs
      #|63 basis elements and 779 critical pairs
      #|64 basis elements and 804 critical pairs
      #|64 basis elements and 803 critical pairs
      #|65 basis elements and 827 critical pairs
      #|66 basis elements and 863 critical pairs
      #|67 basis elements and 903 critical pairs
      #|68 basis elements and 941 critical pairs
      #|69 basis elements and 983 critical pairs
      #|70 basis elements and 1024 critical pairs
      #|71 basis elements and 1064 critical pairs
      #|71 basis elements and 1063 critical pairs
      #|71 basis elements and 1062 critical pairs
      #|71 basis elements and 1061 critical pairs
      #|71 basis elements and 1060 critical pairs
      #|71 basis elements and 1059 critical pairs
      #|72 basis elements and 1097 critical pairs
      #|72 basis elements and 1096 critical pairs
      #|72 basis elements and 1095 critical pairs
      #|72 basis elements and 1094 critical pairs
      #|72 basis elements and 1093 critical pairs
      #|73 basis elements and 1129 critical pairs
      #|73 basis elements and 1128 critical pairs
      #|73 basis elements and 1127 critical pairs
      #|73 basis elements and 1126 critical pairs
      #|73 basis elements and 1125 critical pairs
      #|73 basis elements and 1124 critical pairs
      #|74 basis elements and 1136 critical pairs
      #|75 basis elements and 1186 critical pairs
      #|75 basis elements and 1185 critical pairs
      #|75 basis elements and 1184 critical pairs
      #|75 basis elements and 1183 critical pairs
      #|75 basis elements and 1182 critical pairs
      #|75 basis elements and 1181 critical pairs
      #|76 basis elements and 1206 critical pairs
      #|76 basis elements and 1205 critical pairs
      #|77 basis elements and 1245 critical pairs
      #|77 basis elements and 1244 critical pairs
      #|78 basis elements and 1285 critical pairs
      #|78 basis elements and 1284 critical pairs
      #|78 basis elements and 1283 critical pairs
      #|78 basis elements and 1282 critical pairs
      #|78 basis elements and 1281 critical pairs
      #|78 basis elements and 1280 critical pairs
      #|79 basis elements and 1324 critical pairs
      #|80 basis elements and 1355 critical pairs
      #|80 basis elements and 1354 critical pairs
      #|80 basis elements and 1353 critical pairs
      #|80 basis elements and 1352 critical pairs
      #|80 basis elements and 1351 critical pairs
      #|80 basis elements and 1350 critical pairs
      #|80 basis elements and 1349 critical pairs
      #|80 basis elements and 1348 critical pairs
      #|80 basis elements and 1347 critical pairs
      #|80 basis elements and 1346 critical pairs
      #|80 basis elements and 1345 critical pairs
      #|80 basis elements and 1344 critical pairs
      #|80 basis elements and 1343 critical pairs
      #|80 basis elements and 1342 critical pairs
      #|81 basis elements and 1370 critical pairs
      #|81 basis elements and 1369 critical pairs
      #|81 basis elements and 1368 critical pairs
      #|81 basis elements and 1367 critical pairs
      #|81 basis elements and 1366 critical pairs
      #|81 basis elements and 1365 critical pairs
      #|81 basis elements and 1364 critical pairs
      #|81 basis elements and 1363 critical pairs
      #|81 basis elements and 1362 critical pairs
      #|82 basis elements and 1393 critical pairs
      #|82 basis elements and 1392 critical pairs
      #|82 basis elements and 1391 critical pairs
      #|82 basis elements and 1390 critical pairs
      #|82 basis elements and 1389 critical pairs
      #|82 basis elements and 1388 critical pairs
      #|83 basis elements and 1431 critical pairs
      #|83 basis elements and 1430 critical pairs
      #|83 basis elements and 1429 critical pairs
      #|83 basis elements and 1428 critical pairs
      #|83 basis elements and 1427 critical pairs
      #|83 basis elements and 1426 critical pairs
      #|83 basis elements and 1425 critical pairs
      #|83 basis elements and 1424 critical pairs
      #|84 basis elements and 1467 critical pairs
      #|85 basis elements and 1507 critical pairs
      #|86 basis elements and 1545 critical pairs
      #|86 basis elements and 1544 critical pairs
      #|86 basis elements and 1543 critical pairs
      #|86 basis elements and 1542 critical pairs
      #|87 basis elements and 1587 critical pairs
      #|87 basis elements and 1586 critical pairs
      #|87 basis elements and 1585 critical pairs
      #|88 basis elements and 1630 critical pairs
      #|88 basis elements and 1629 critical pairs
      #|89 basis elements and 1669 critical pairs
      #|89 basis elements and 1668 critical pairs
      #|89 basis elements and 1667 critical pairs
      #|89 basis elements and 1666 critical pairs
      #|90 basis elements and 1705 critical pairs
      #|90 basis elements and 1704 critical pairs
      #|90 basis elements and 1703 critical pairs
      #|90 basis elements and 1702 critical pairs
      #|90 basis elements and 1701 critical pairs
      #|90 basis elements and 1700 critical pairs
      #|90 basis elements and 1699 critical pairs
      #|90 basis elements and 1698 critical pairs
      #|90 basis elements and 1697 critical pairs
      #|90 basis elements and 1696 critical pairs
      #|90 basis elements and 1695 critical pairs
      #|90 basis elements and 1694 critical pairs
      #|90 basis elements and 1693 critical pairs
      #|90 basis elements and 1692 critical pairs
      #|90 basis elements and 1691 critical pairs
      #|90 basis elements and 1690 critical pairs
      #|90 basis elements and 1689 critical pairs
      #|90 basis elements and 1688 critical pairs
      #|90 basis elements and 1687 critical pairs
      #|90 basis elements and 1686 critical pairs
      #|90 basis elements and 1685 critical pairs
      #|90 basis elements and 1684 critical pairs
      #|91 basis elements and 1717 critical pairs
      #|91 basis elements and 1716 critical pairs
      #|92 basis elements and 1771 critical pairs
      #|93 basis elements and 1826 critical pairs
      #|93 basis elements and 1825 critical pairs
      #|94 basis elements and 0 critical pairs
      #|CPU time (user): <t>
      #|1 basis elements and 0 critical pairs
      #|CPU time (user): <t>
      #|1 basis elements and 0 critical pairs
      #|CPU time (user): <t>
      #|1 basis elements and 0 critical pairs
      #|CPU time (user): <t>
      #|1 basis elements and 0 critical pairs
      #|CPU time (user): <t>
      #|1 basis elements and 0 critical pairs
      #|CPU time (user): <t>
      #|1 basis elements and 0 critical pairs
      #|CPU time (user): <t>
      #|7 basis elements and 8 critical pairs
      #|8 basis elements and 10 critical pairs
      #|9 basis elements and 16 critical pairs
      #|10 basis elements and 17 critical pairs
      #|10 basis elements and 16 critical pairs
      #|11 basis elements and 20 critical pairs
      #|11 basis elements and 19 critical pairs
      #|11 basis elements and 18 critical pairs
      #|11 basis elements and 17 critical pairs
      #|12 basis elements and 21 critical pairs
      #|12 basis elements and 20 critical pairs
      #|12 basis elements and 19 critical pairs
      #|12 basis elements and 18 critical pairs
      #|12 basis elements and 17 critical pairs
      #|13 basis elements and 17 critical pairs
      #|13 basis elements and 16 critical pairs
      #|14 basis elements and 0 critical pairs
      #|CPU time (user): <t>
      #|7 basis elements and 9 critical pairs
      #|8 basis elements and 9 critical pairs
      #|8 basis elements and 8 critical pairs
      #|9 basis elements and 14 critical pairs
      #|10 basis elements and 18 critical pairs
      #|11 basis elements and 19 critical pairs
      #|11 basis elements and 18 critical pairs
      #|12 basis elements and 23 critical pairs
      #|12 basis elements and 22 critical pairs
      #|12 basis elements and 21 critical pairs
      #|12 basis elements and 20 critical pairs
      #|12 basis elements and 19 critical pairs
      #|13 basis elements and 23 critical pairs
      #|13 basis elements and 22 critical pairs
      #|13 basis elements and 21 critical pairs
      #|13 basis elements and 20 critical pairs
      #|13 basis elements and 19 critical pairs
      #|14 basis elements and 21 critical pairs
      #|15 basis elements and 22 critical pairs
      #|15 basis elements and 21 critical pairs
      #|16 basis elements and 0 critical pairs
      #|CPU time (user): <t>
      #|5 basis elements and 5 critical pairs
      #|6 basis elements and 7 critical pairs
      #|7 basis elements and 10 critical pairs
      #|8 basis elements and 14 critical pairs
      #|9 basis elements and 19 critical pairs
      #|9 basis elements and 18 critical pairs
      #|9 basis elements and 17 critical pairs
      #|10 basis elements and 21 critical pairs
      #|11 basis elements and 0 critical pairs
      #|CPU time (user): <t>
      #|14 basis elements and 41 critical pairs
      #|15 basis elements and 41 critical pairs
      #|15 basis elements and 40 critical pairs
      #|16 basis elements and 43 critical pairs
      #|17 basis elements and 46 critical pairs
      #|18 basis elements and 50 critical pairs
      #|19 basis elements and 56 critical pairs
      #|20 basis elements and 61 critical pairs
      #|21 basis elements and 68 critical pairs
      #|22 basis elements and 77 critical pairs
      #|23 basis elements and 87 critical pairs
      #|24 basis elements and 98 critical pairs
      #|25 basis elements and 109 critical pairs
      #|26 basis elements and 122 critical pairs
      #|27 basis elements and 135 critical pairs
      #|28 basis elements and 148 critical pairs
      #|29 basis elements and 163 critical pairs
      #|30 basis elements and 180 critical pairs
      #|31 basis elements and 198 critical pairs
      #|31 basis elements and 197 critical pairs
      #|32 basis elements and 218 critical pairs
      #|33 basis elements and 239 critical pairs
      #|34 basis elements and 261 critical pairs
      #|35 basis elements and 285 critical pairs
      #|36 basis elements and 298 critical pairs
      #|36 basis elements and 297 critical pairs
      #|37 basis elements and 319 critical pairs
      #|38 basis elements and 344 critical pairs
      #|39 basis elements and 369 critical pairs
      #|40 basis elements and 395 critical pairs
      #|41 basis elements and 423 critical pairs
      #|42 basis elements and 429 critical pairs
      #|43 basis elements and 442 critical pairs
      #|43 basis elements and 441 critical pairs
      #|43 basis elements and 440 critical pairs
      #|43 basis elements and 439 critical pairs
      #|43 basis elements and 438 critical pairs
      #|43 basis elements and 437 critical pairs
      #|43 basis elements and 436 critical pairs
      #|43 basis elements and 435 critical pairs
      #|43 basis elements and 434 critical pairs
      #|43 basis elements and 433 critical pairs
      #|43 basis elements and 432 critical pairs
      #|43 basis elements and 431 critical pairs
      #|43 basis elements and 430 critical pairs
      #|43 basis elements and 429 critical pairs
      #|43 basis elements and 428 critical pairs
      #|43 basis elements and 427 critical pairs
      #|43 basis elements and 426 critical pairs
      #|43 basis elements and 425 critical pairs
      #|43 basis elements and 424 critical pairs
      #|43 basis elements and 423 critical pairs
      #|43 basis elements and 422 critical pairs
      #|43 basis elements and 421 critical pairs
      #|43 basis elements and 420 critical pairs
      #|43 basis elements and 419 critical pairs
      #|44 basis elements and 429 critical pairs
      #|45 basis elements and 438 critical pairs
      #|45 basis elements and 437 critical pairs
      #|45 basis elements and 436 critical pairs
      #|45 basis elements and 435 critical pairs
      #|45 basis elements and 434 critical pairs
      #|45 basis elements and 433 critical pairs
      #|46 basis elements and 449 critical pairs
      #|47 basis elements and 464 critical pairs
      #|47 basis elements and 463 critical pairs
      #|47 basis elements and 462 critical pairs
      #|47 basis elements and 461 critical pairs
      #|48 basis elements and 479 critical pairs
      #|48 basis elements and 478 critical pairs
      #|48 basis elements and 477 critical pairs
      #|48 basis elements and 476 critical pairs
      #|48 basis elements and 475 critical pairs
      #|48 basis elements and 474 critical pairs
      #|49 basis elements and 491 critical pairs
      #|50 basis elements and 503 critical pairs
      #|50 basis elements and 502 critical pairs
      #|50 basis elements and 501 critical pairs
      #|50 basis elements and 500 critical pairs
      #|50 basis elements and 499 critical pairs
      #|50 basis elements and 498 critical pairs
      #|50 basis elements and 497 critical pairs
      #|50 basis elements and 496 critical pairs
      #|51 basis elements and 513 critical pairs
      #|52 basis elements and 529 critical pairs
      #|52 basis elements and 528 critical pairs
      #|52 basis elements and 527 critical pairs
      #|52 basis elements and 526 critical pairs
      #|52 basis elements and 525 critical pairs
      #|52 basis elements and 524 critical pairs
      #|52 basis elements and 523 critical pairs
      #|52 basis elements and 522 critical pairs
      #|53 basis elements and 541 critical pairs
      #|54 basis elements and 559 critical pairs
      #|54 basis elements and 558 critical pairs
      #|54 basis elements and 557 critical pairs
      #|54 basis elements and 556 critical pairs
      #|54 basis elements and 555 critical pairs
      #|54 basis elements and 554 critical pairs
      #|55 basis elements and 572 critical pairs
      #|55 basis elements and 571 critical pairs
      #|55 basis elements and 570 critical pairs
      #|55 basis elements and 569 critical pairs
      #|55 basis elements and 568 critical pairs
      #|55 basis elements and 567 critical pairs
      #|56 basis elements and 584 critical pairs
      #|57 basis elements and 595 critical pairs
      #|57 basis elements and 594 critical pairs
      #|57 basis elements and 593 critical pairs
      #|57 basis elements and 592 critical pairs
      #|57 basis elements and 591 critical pairs
      #|57 basis elements and 590 critical pairs
      #|57 basis elements and 589 critical pairs
      #|57 basis elements and 588 critical pairs
      #|57 basis elements and 587 critical pairs
      #|58 basis elements and 602 critical pairs
      #|59 basis elements and 616 critical pairs
      #|59 basis elements and 615 critical pairs
      #|59 basis elements and 614 critical pairs
      #|59 basis elements and 613 critical pairs
      #|59 basis elements and 612 critical pairs
      #|60 basis elements and 636 critical pairs
      #|61 basis elements and 665 critical pairs
      #|61 basis elements and 664 critical pairs
      #|61 basis elements and 663 critical pairs
      #|61 basis elements and 662 critical pairs
      #|61 basis elements and 661 critical pairs
      #|61 basis elements and 660 critical pairs
      #|61 basis elements and 659 critical pairs
      #|61 basis elements and 658 critical pairs
      #|61 basis elements and 657 critical pairs
      #|61 basis elements and 656 critical pairs
      #|61 basis elements and 655 critical pairs
      #|61 basis elements and 654 critical pairs
      #|61 basis elements and 653 critical pairs
      #|61 basis elements and 652 critical pairs
      #|61 basis elements and 651 critical pairs
      #|61 basis elements and 650 critical pairs
      #|61 basis elements and 649 critical pairs
      #|62 basis elements and 670 critical pairs
      #|63 basis elements and 695 critical pairs
      #|64 basis elements and 718 critical pairs
      #|64 basis elements and 717 critical pairs
      #|64 basis elements and 716 critical pairs
      #|64 basis elements and 715 critical pairs
      #|64 basis elements and 714 critical pairs
      #|64 basis elements and 713 critical pairs
      #|65 basis elements and 743 critical pairs
      #|65 basis elements and 742 critical pairs
      #|66 basis elements and 762 critical pairs
      #|66 basis elements and 761 critical pairs
      #|67 basis elements and 777 critical pairs
      #|67 basis elements and 776 critical pairs
      #|67 basis elements and 775 critical pairs
      #|67 basis elements and 774 critical pairs
      #|67 basis elements and 773 critical pairs
      #|68 basis elements and 796 critical pairs
      #|68 basis elements and 795 critical pairs
      #|68 basis elements and 794 critical pairs
      #|68 basis elements and 793 critical pairs
      #|68 basis elements and 792 critical pairs
      #|68 basis elements and 791 critical pairs
      #|68 basis elements and 790 critical pairs
      #|68 basis elements and 789 critical pairs
      #|68 basis elements and 788 critical pairs
      #|68 basis elements and 787 critical pairs
      #|68 basis elements and 786 critical pairs
      #|68 basis elements and 785 critical pairs
      #|68 basis elements and 784 critical pairs
      #|68 basis elements and 783 critical pairs
      #|68 basis elements and 782 critical pairs
      #|68 basis elements and 781 critical pairs
      #|68 basis elements and 780 critical pairs
      #|68 basis elements and 779 critical pairs
      #|68 basis elements and 778 critical pairs
      #|68 basis elements and 777 critical pairs
      #|68 basis elements and 776 critical pairs
      #|68 basis elements and 775 critical pairs
      #|68 basis elements and 774 critical pairs
      #|68 basis elements and 773 critical pairs
      #|68 basis elements and 772 critical pairs
      #|68 basis elements and 771 critical pairs
      #|68 basis elements and 770 critical pairs
      #|68 basis elements and 769 critical pairs
      #|68 basis elements and 768 critical pairs
      #|68 basis elements and 767 critical pairs
      #|68 basis elements and 766 critical pairs
      #|68 basis elements and 765 critical pairs
      #|68 basis elements and 764 critical pairs
      #|68 basis elements and 763 critical pairs
      #|68 basis elements and 762 critical pairs
      #|68 basis elements and 761 critical pairs
      #|68 basis elements and 760 critical pairs
      #|68 basis elements and 759 critical pairs
      #|68 basis elements and 758 critical pairs
      #|68 basis elements and 757 critical pairs
      #|68 basis elements and 756 critical pairs
      #|68 basis elements and 755 critical pairs
      #|68 basis elements and 754 critical pairs
      #|68 basis elements and 753 critical pairs
      #|68 basis elements and 752 critical pairs
      #|68 basis elements and 751 critical pairs
      #|68 basis elements and 750 critical pairs
      #|68 basis elements and 749 critical pairs
      #|68 basis elements and 748 critical pairs
      #|68 basis elements and 747 critical pairs
      #|68 basis elements and 746 critical pairs
      #|68 basis elements and 745 critical pairs
      #|68 basis elements and 744 critical pairs
      #|68 basis elements and 743 critical pairs
      #|68 basis elements and 742 critical pairs
      #|68 basis elements and 741 critical pairs
      #|68 basis elements and 740 critical pairs
      #|68 basis elements and 739 critical pairs
      #|68 basis elements and 738 critical pairs
      #|68 basis elements and 737 critical pairs
      #|68 basis elements and 736 critical pairs
      #|68 basis elements and 735 critical pairs
      #|68 basis elements and 734 critical pairs
      #|68 basis elements and 733 critical pairs
      #|68 basis elements and 732 critical pairs
      #|68 basis elements and 731 critical pairs
      #|68 basis elements and 730 critical pairs
      #|68 basis elements and 729 critical pairs
      #|68 basis elements and 728 critical pairs
      #|68 basis elements and 727 critical pairs
      #|68 basis elements and 726 critical pairs
      #|68 basis elements and 725 critical pairs
      #|68 basis elements and 724 critical pairs
      #|68 basis elements and 723 critical pairs
      #|68 basis elements and 722 critical pairs
      #|68 basis elements and 721 critical pairs
      #|68 basis elements and 720 critical pairs
      #|68 basis elements and 719 critical pairs
      #|68 basis elements and 718 critical pairs
      #|68 basis elements and 717 critical pairs
      #|68 basis elements and 716 critical pairs
      #|68 basis elements and 715 critical pairs
      #|68 basis elements and 714 critical pairs
      #|68 basis elements and 713 critical pairs
      #|68 basis elements and 712 critical pairs
      #|68 basis elements and 711 critical pairs
      #|68 basis elements and 710 critical pairs
      #|68 basis elements and 709 critical pairs
      #|68 basis elements and 708 critical pairs
      #|68 basis elements and 707 critical pairs
      #|68 basis elements and 706 critical pairs
      #|68 basis elements and 705 critical pairs
      #|68 basis elements and 704 critical pairs
      #|68 basis elements and 703 critical pairs
      #|68 basis elements and 702 critical pairs
      #|68 basis elements and 701 critical pairs
      #|68 basis elements and 700 critical pairs
      #|68 basis elements and 699 critical pairs
      #|68 basis elements and 698 critical pairs
      #|68 basis elements and 697 critical pairs
      #|68 basis elements and 696 critical pairs
      #|68 basis elements and 695 critical pairs
      #|68 basis elements and 694 critical pairs
      #|68 basis elements and 693 critical pairs
      #|68 basis elements and 692 critical pairs
      #|68 basis elements and 691 critical pairs
      #|68 basis elements and 690 critical pairs
      #|68 basis elements and 689 critical pairs
      #|68 basis elements and 688 critical pairs
      #|68 basis elements and 687 critical pairs
      #|68 basis elements and 686 critical pairs
      #|68 basis elements and 685 critical pairs
      #|68 basis elements and 684 critical pairs
      #|68 basis elements and 683 critical pairs
      #|68 basis elements and 682 critical pairs
      #|68 basis elements and 681 critical pairs
      #|68 basis elements and 680 critical pairs
      #|68 basis elements and 679 critical pairs
      #|68 basis elements and 678 critical pairs
      #|69 basis elements and 714 critical pairs
      #|70 basis elements and 756 critical pairs
      #|70 basis elements and 755 critical pairs
      #|70 basis elements and 754 critical pairs
      #|70 basis elements and 753 critical pairs
      #|71 basis elements and 789 critical pairs
      #|71 basis elements and 788 critical pairs
      #|72 basis elements and 830 critical pairs
      #|72 basis elements and 829 critical pairs
      #|72 basis elements and 828 critical pairs
      #|73 basis elements and 862 critical pairs
      #|73 basis elements and 861 critical pairs
      #|73 basis elements and 860 critical pairs
      #|73 basis elements and 859 critical pairs
      #|73 basis elements and 858 critical pairs
      #|73 basis elements and 857 critical pairs
      #|73 basis elements and 856 critical pairs
      #|73 basis elements and 855 critical pairs
      #|74 basis elements and 889 critical pairs
      #|75 basis elements and 935 critical pairs
      #|75 basis elements and 934 critical pairs
      #|76 basis elements and 978 critical pairs
      #|77 basis elements and 1020 critical pairs
      #|77 basis elements and 1019 critical pairs
      #|77 basis elements and 1018 critical pairs
      #|77 basis elements and 1017 critical pairs
      #|78 basis elements and 1052 critical pairs
      #|79 basis elements and 1096 critical pairs
      #|79 basis elements and 1095 critical pairs
      #|79 basis elements and 1094 critical pairs
      #|79 basis elements and 1093 critical pairs
      #|79 basis elements and 1092 critical pairs
      #|79 basis elements and 1091 critical pairs
      #|79 basis elements and 1090 critical pairs
      #|79 basis elements and 1089 critical pairs
      #|79 basis elements and 1088 critical pairs
      #|79 basis elements and 1087 critical pairs
      #|79 basis elements and 1086 critical pairs
      #|79 basis elements and 1085 critical pairs
      #|79 basis elements and 1084 critical pairs
      #|79 basis elements and 1083 critical pairs
      #|79 basis elements and 1082 critical pairs
      #|79 basis elements and 1081 critical pairs
      #|79 basis elements and 1080 critical pairs
      #|79 basis elements and 1079 critical pairs
      #|79 basis elements and 1078 critical pairs
      #|79 basis elements and 1077 critical pairs
      #|79 basis elements and 1076 critical pairs
      #|79 basis elements and 1075 critical pairs
      #|79 basis elements and 1074 critical pairs
      #|79 basis elements and 1073 critical pairs
      #|79 basis elements and 1072 critical pairs
      #|79 basis elements and 1071 critical pairs
      #|79 basis elements and 1070 critical pairs
      #|79 basis elements and 1069 critical pairs
      #|80 basis elements and 1110 critical pairs
      #|80 basis elements and 1109 critical pairs
      #|80 basis elements and 1108 critical pairs
      #|80 basis elements and 1107 critical pairs
      #|80 basis elements and 1106 critical pairs
      #|80 basis elements and 1105 critical pairs
      #|80 basis elements and 1104 critical pairs
      #|80 basis elements and 1103 critical pairs
      #|80 basis elements and 1102 critical pairs
      #|80 basis elements and 1101 critical pairs
      #|80 basis elements and 1100 critical pairs
      #|80 basis elements and 1099 critical pairs
      #|80 basis elements and 1098 critical pairs
      #|80 basis elements and 1097 critical pairs
      #|80 basis elements and 1096 critical pairs
      #|81 basis elements and 1139 critical pairs
      #|81 basis elements and 1138 critical pairs
      #|81 basis elements and 1137 critical pairs
      #|81 basis elements and 1136 critical pairs
      #|81 basis elements and 1135 critical pairs
      #|81 basis elements and 1134 critical pairs
      #|81 basis elements and 1133 critical pairs
      #|81 basis elements and 1132 critical pairs
      #|81 basis elements and 1131 critical pairs
      #|81 basis elements and 1130 critical pairs
      #|81 basis elements and 1129 critical pairs
      #|81 basis elements and 1128 critical pairs
      #|81 basis elements and 1127 critical pairs
      #|81 basis elements and 1126 critical pairs
      #|81 basis elements and 1125 critical pairs
      #|81 basis elements and 1124 critical pairs
      #|81 basis elements and 1123 critical pairs
      #|81 basis elements and 1122 critical pairs
      #|81 basis elements and 1121 critical pairs
      #|81 basis elements and 1120 critical pairs
      #|81 basis elements and 1119 critical pairs
      #|81 basis elements and 1118 critical pairs
      #|81 basis elements and 1117 critical pairs
      #|81 basis elements and 1116 critical pairs
      #|81 basis elements and 1115 critical pairs
      #|81 basis elements and 1114 critical pairs
      #|81 basis elements and 1113 critical pairs
      #|81 basis elements and 1112 critical pairs
      #|81 basis elements and 1111 critical pairs
      #|81 basis elements and 1110 critical pairs
      #|81 basis elements and 1109 critical pairs
      #|81 basis elements and 1108 critical pairs
      #|81 basis elements and 1107 critical pairs
      #|81 basis elements and 1106 critical pairs
      #|81 basis elements and 1105 critical pairs
      #|82 basis elements and 1143 critical pairs
      #|83 basis elements and 1182 critical pairs
      #|84 basis elements and 1223 critical pairs
      #|85 basis elements and 1265 critical pairs
      #|86 basis elements and 1305 critical pairs
      #|87 basis elements and 1346 critical pairs
      #|88 basis elements and 1381 critical pairs
      #|89 basis elements and 1417 critical pairs
      #|90 basis elements and 1452 critical pairs
      #|91 basis elements and 1488 critical pairs
      #|92 basis elements and 1515 critical pairs
      #|93 basis elements and 1576 critical pairs
      #|94 basis elements and 1604 critical pairs
      #|95 basis elements and 1666 critical pairs
      #|95 basis elements and 1665 critical pairs
      #|96 basis elements and 1721 critical pairs
      #|96 basis elements and 1720 critical pairs
      #|96 basis elements and 1719 critical pairs
      #|96 basis elements and 1718 critical pairs
      #|96 basis elements and 1717 critical pairs
      #|96 basis elements and 1716 critical pairs
      #|96 basis elements and 1715 critical pairs
      #|96 basis elements and 1714 critical pairs
      #|96 basis elements and 1713 critical pairs
      #|96 basis elements and 1712 critical pairs
      #|96 basis elements and 1711 critical pairs
      #|96 basis elements and 1710 critical pairs
      #|96 basis elements and 1709 critical pairs
      #|96 basis elements and 1708 critical pairs
      #|96 basis elements and 1707 critical pairs
      #|96 basis elements and 1706 critical pairs
      #|96 basis elements and 1705 critical pairs
      #|96 basis elements and 1704 critical pairs
      #|96 basis elements and 1703 critical pairs
      #|96 basis elements and 1702 critical pairs
      #|96 basis elements and 1701 critical pairs
      #|96 basis elements and 1700 critical pairs
      #|97 basis elements and 1751 critical pairs
      #|97 basis elements and 1750 critical pairs
      #|97 basis elements and 1749 critical pairs
      #|97 basis elements and 1748 critical pairs
      #|97 basis elements and 1747 critical pairs
      #|97 basis elements and 1746 critical pairs
      #|97 basis elements and 1745 critical pairs
      #|97 basis elements and 1744 critical pairs
      #|97 basis elements and 1743 critical pairs
      #|97 basis elements and 1742 critical pairs
      #|97 basis elements and 1741 critical pairs
      #|97 basis elements and 1740 critical pairs
      #|97 basis elements and 1739 critical pairs
      #|97 basis elements and 1738 critical pairs
      #|97 basis elements and 1737 critical pairs
      #|97 basis elements and 1736 critical pairs
      #|97 basis elements and 1735 critical pairs
      #|97 basis elements and 1734 critical pairs
      #|97 basis elements and 1733 critical pairs
      #|97 basis elements and 1732 critical pairs
      #|97 basis elements and 1731 critical pairs
      #|97 basis elements and 1730 critical pairs
      #|97 basis elements and 1729 critical pairs
      #|97 basis elements and 1728 critical pairs
      #|97 basis elements and 1727 critical pairs
      #|97 basis elements and 1726 critical pairs
      #|98 basis elements and 1761 critical pairs
      #|98 basis elements and 1760 critical pairs
      #|98 basis elements and 1759 critical pairs
      #|99 basis elements and 1795 critical pairs
      #|99 basis elements and 1794 critical pairs
      #|99 basis elements and 1793 critical pairs
      #|99 basis elements and 1792 critical pairs
      #|99 basis elements and 1791 critical pairs
      #|99 basis elements and 1790 critical pairs
      #|99 basis elements and 1789 critical pairs
      #|99 basis elements and 1788 critical pairs
      #|99 basis elements and 1787 critical pairs
      #|99 basis elements and 1786 critical pairs
      #|99 basis elements and 1785 critical pairs
      #|99 basis elements and 1784 critical pairs
      #|99 basis elements and 1783 critical pairs
      #|99 basis elements and 1782 critical pairs
      #|99 basis elements and 1781 critical pairs
      #|99 basis elements and 1780 critical pairs
      #|99 basis elements and 1779 critical pairs
      #|99 basis elements and 1778 critical pairs
      #|99 basis elements and 1777 critical pairs
      #|100 basis elements and 1837 critical pairs
      #|100 basis elements and 1836 critical pairs
      #|100 basis elements and 1835 critical pairs
      #|100 basis elements and 1834 critical pairs
      #|100 basis elements and 1833 critical pairs
      #|100 basis elements and 1832 critical pairs
      #|100 basis elements and 1831 critical pairs
      #|100 basis elements and 1830 critical pairs
      #|100 basis elements and 1829 critical pairs
      #|101 basis elements and 1869 critical pairs
      #|101 basis elements and 1868 critical pairs
      #|101 basis elements and 1867 critical pairs
      #|102 basis elements and 1908 critical pairs
      #|102 basis elements and 1907 critical pairs
      #|102 basis elements and 1906 critical pairs
      #|102 basis elements and 1905 critical pairs
      #|102 basis elements and 1904 critical pairs
      #|102 basis elements and 1903 critical pairs
      #|102 basis elements and 1902 critical pairs
      #|102 basis elements and 1901 critical pairs
      #|102 basis elements and 1900 critical pairs
      #|102 basis elements and 1899 critical pairs
      #|102 basis elements and 1898 critical pairs
      #|102 basis elements and 1897 critical pairs
      #|102 basis elements and 1896 critical pairs
      #|102 basis elements and 1895 critical pairs
      #|102 basis elements and 1894 critical pairs
      #|102 basis elements and 1893 critical pairs
      #|102 basis elements and 1892 critical pairs
      #|103 basis elements and 1953 critical pairs
      #|103 basis elements and 1952 critical pairs
      #|103 basis elements and 1951 critical pairs
      #|104 basis elements and 2004 critical pairs
      #|104 basis elements and 2003 critical pairs
      #|104 basis elements and 2002 critical pairs
      #|104 basis elements and 2001 critical pairs
      #|104 basis elements and 2000 critical pairs
      #|104 basis elements and 1999 critical pairs
      #|104 basis elements and 1998 critical pairs
      #|104 basis elements and 1997 critical pairs
      #|104 basis elements and 1996 critical pairs
      #|104 basis elements and 1995 critical pairs
      #|104 basis elements and 1994 critical pairs
      #|104 basis elements and 1993 critical pairs
      #|104 basis elements and 1992 critical pairs
      #|105 basis elements and 2050 critical pairs
      #|105 basis elements and 2049 critical pairs
      #|105 basis elements and 2048 critical pairs
      #|105 basis elements and 2047 critical pairs
      #|106 basis elements and 2111 critical pairs
      #|106 basis elements and 2110 critical pairs
      #|106 basis elements and 2109 critical pairs
      #|106 basis elements and 2108 critical pairs
      #|106 basis elements and 2107 critical pairs
      #|106 basis elements and 2106 critical pairs
      #|106 basis elements and 2105 critical pairs
      #|106 basis elements and 2104 critical pairs
      #|106 basis elements and 2103 critical pairs
      #|106 basis elements and 2102 critical pairs
      #|107 basis elements and 2160 critical pairs
      #|108 basis elements and 2225 critical pairs
      #|109 basis elements and 2278 critical pairs
      #|109 basis elements and 2277 critical pairs
      #|110 basis elements and 2336 critical pairs
      #|110 basis elements and 2335 critical pairs
      #|111 basis elements and 2390 critical pairs
      #|111 basis elements and 2389 critical pairs
      #|111 basis elements and 2388 critical pairs
      #|111 basis elements and 2387 critical pairs
      #|111 basis elements and 2386 critical pairs
      #|111 basis elements and 2385 critical pairs
      #|112 basis elements and 2441 critical pairs
      #|112 basis elements and 2440 critical pairs
      #|112 basis elements and 2439 critical pairs
      #|112 basis elements and 2438 critical pairs
      #|112 basis elements and 2437 critical pairs
      #|112 basis elements and 2436 critical pairs
      #|112 basis elements and 2435 critical pairs
      #|112 basis elements and 2434 critical pairs
      #|112 basis elements and 2433 critical pairs
      #|112 basis elements and 2432 critical pairs
      #|112 basis elements and 2431 critical pairs
      #|112 basis elements and 2430 critical pairs
      #|113 basis elements and 2480 critical pairs
      #|114 basis elements and 2528 critical pairs
      #|114 basis elements and 2527 critical pairs
      #|114 basis elements and 2526 critical pairs
      #|114 basis elements and 2525 critical pairs
      #|114 basis elements and 2524 critical pairs
      #|115 basis elements and 2583 critical pairs
      #|116 basis elements and 2631 critical pairs
      #|117 basis elements and 2686 critical pairs
      #|117 basis elements and 2685 critical pairs
      #|117 basis elements and 2684 critical pairs
      #|117 basis elements and 2683 critical pairs
      #|118 basis elements and 2731 critical pairs
      #|118 basis elements and 2730 critical pairs
      #|119 basis elements and 2784 critical pairs
      #|119 basis elements and 2783 critical pairs
      #|119 basis elements and 2782 critical pairs
      #|119 basis elements and 2781 critical pairs
      #|119 basis elements and 2780 critical pairs
      #|119 basis elements and 2779 critical pairs
      #|119 basis elements and 2778 critical pairs
      #|119 basis elements and 2777 critical pairs
      #|119 basis elements and 2776 critical pairs
      #|119 basis elements and 2775 critical pairs
      #|119 basis elements and 2774 critical pairs
      #|120 basis elements and 2824 critical pairs
      #|121 basis elements and 2872 critical pairs
      #|121 basis elements and 2871 critical pairs
      #|121 basis elements and 2870 critical pairs
      #|121 basis elements and 2869 critical pairs
      #|121 basis elements and 2868 critical pairs
      #|121 basis elements and 2867 critical pairs
      #|121 basis elements and 2866 critical pairs
      #|121 basis elements and 2865 critical pairs
      #|121 basis elements and 2864 critical pairs
      #|121 basis elements and 2863 critical pairs
      #|121 basis elements and 2862 critical pairs
      #|121 basis elements and 2861 critical pairs
      #|121 basis elements and 2860 critical pairs
      #|121 basis elements and 2859 critical pairs
      #|121 basis elements and 2858 critical pairs
      #|121 basis elements and 2857 critical pairs
      #|121 basis elements and 2856 critical pairs
      #|121 basis elements and 2855 critical pairs
      #|121 basis elements and 2854 critical pairs
      #|121 basis elements and 2853 critical pairs
      #|121 basis elements and 2852 critical pairs
      #|121 basis elements and 2851 critical pairs
      #|121 basis elements and 2850 critical pairs
      #|121 basis elements and 2849 critical pairs
      #|121 basis elements and 2848 critical pairs
      #|121 basis elements and 2847 critical pairs
      #|121 basis elements and 2846 critical pairs
      #|121 basis elements and 2845 critical pairs
      #|121 basis elements and 2844 critical pairs
      #|121 basis elements and 2843 critical pairs
      #|121 basis elements and 2842 critical pairs
      #|121 basis elements and 2841 critical pairs
      #|121 basis elements and 2840 critical pairs
      #|121 basis elements and 2839 critical pairs
      #|121 basis elements and 2838 critical pairs
      #|121 basis elements and 2837 critical pairs
      #|121 basis elements and 2836 critical pairs
      #|121 basis elements and 2835 critical pairs
      #|121 basis elements and 2834 critical pairs
      #|121 basis elements and 2833 critical pairs
      #|122 basis elements and 2893 critical pairs
      #|122 basis elements and 2892 critical pairs
      #|122 basis elements and 2891 critical pairs
      #|123 basis elements and 2972 critical pairs
      #|123 basis elements and 2971 critical pairs
      #|124 basis elements and 3056 critical pairs
      #|124 basis elements and 3055 critical pairs
      #|124 basis elements and 3054 critical pairs
      #|124 basis elements and 3053 critical pairs
      #|124 basis elements and 3052 critical pairs
      #|124 basis elements and 3051 critical pairs
      #|124 basis elements and 3050 critical pairs
      #|124 basis elements and 3049 critical pairs
      #|124 basis elements and 3048 critical pairs
      #|125 basis elements and 3111 critical pairs
      #|125 basis elements and 3110 critical pairs
      #|125 basis elements and 3109 critical pairs
      #|125 basis elements and 3108 critical pairs
      #|125 basis elements and 3107 critical pairs
      #|125 basis elements and 3106 critical pairs
      #|125 basis elements and 3105 critical pairs
      #|126 basis elements and 3189 critical pairs
      #|126 basis elements and 3188 critical pairs
      #|127 basis elements and 3270 critical pairs
      #|127 basis elements and 3269 critical pairs
      #|127 basis elements and 3268 critical pairs
      #|128 basis elements and 3338 critical pairs
      #|129 basis elements and 3412 critical pairs
      #|129 basis elements and 3411 critical pairs
      #|129 basis elements and 3410 critical pairs
      #|129 basis elements and 3409 critical pairs
      #|129 basis elements and 3408 critical pairs
      #|129 basis elements and 3407 critical pairs
      #|129 basis elements and 3406 critical pairs
      #|129 basis elements and 3405 critical pairs
      #|129 basis elements and 3404 critical pairs
      #|129 basis elements and 3403 critical pairs
      #|129 basis elements and 3402 critical pairs
      #|129 basis elements and 3401 critical pairs
      #|129 basis elements and 3400 critical pairs
      #|129 basis elements and 3399 critical pairs
      #|129 basis elements and 3398 critical pairs
      #|129 basis elements and 3397 critical pairs
      #|129 basis elements and 3396 critical pairs
      #|129 basis elements and 3395 critical pairs
      #|129 basis elements and 3394 critical pairs
      #|129 basis elements and 3393 critical pairs
      #|129 basis elements and 3392 critical pairs
      #|129 basis elements and 3391 critical pairs
      #|129 basis elements and 3390 critical pairs
      #|129 basis elements and 3389 critical pairs
      #|129 basis elements and 3388 critical pairs
      #|129 basis elements and 3387 critical pairs
      #|129 basis elements and 3386 critical pairs
      #|129 basis elements and 3385 critical pairs
      #|129 basis elements and 3384 critical pairs
      #|129 basis elements and 3383 critical pairs
      #|129 basis elements and 3382 critical pairs
      #|129 basis elements and 3381 critical pairs
      #|129 basis elements and 3380 critical pairs
      #|129 basis elements and 3379 critical pairs
      #|129 basis elements and 3378 critical pairs
      #|129 basis elements and 3377 critical pairs
      #|129 basis elements and 3376 critical pairs
      #|129 basis elements and 3375 critical pairs
      #|129 basis elements and 3374 critical pairs
      #|129 basis elements and 3373 critical pairs
      #|129 basis elements and 3372 critical pairs
      #|129 basis elements and 3371 critical pairs
      #|129 basis elements and 3370 critical pairs
      #|129 basis elements and 3369 critical pairs
      #|129 basis elements and 3368 critical pairs
      #|129 basis elements and 3367 critical pairs
      #|129 basis elements and 3366 critical pairs
      #|129 basis elements and 3365 critical pairs
      #|129 basis elements and 3364 critical pairs
      #|129 basis elements and 3363 critical pairs
      #|129 basis elements and 3362 critical pairs
      #|129 basis elements and 3361 critical pairs
      #|129 basis elements and 3360 critical pairs
      #|130 basis elements and 3443 critical pairs
      #|130 basis elements and 3442 critical pairs
      #|130 basis elements and 3441 critical pairs
      #|130 basis elements and 3440 critical pairs
      #|130 basis elements and 3439 critical pairs
      #|130 basis elements and 3438 critical pairs
      #|130 basis elements and 3437 critical pairs
      #|130 basis elements and 3436 critical pairs
      #|131 basis elements and 3494 critical pairs
      #|131 basis elements and 3493 critical pairs
      #|131 basis elements and 3492 critical pairs
      #|131 basis elements and 3491 critical pairs
      #|132 basis elements and 3575 critical pairs
      #|132 basis elements and 3574 critical pairs
      #|132 basis elements and 3573 critical pairs
      #|133 basis elements and 3624 critical pairs
      #|133 basis elements and 3623 critical pairs
      #|133 basis elements and 3622 critical pairs
      #|133 basis elements and 3621 critical pairs
      #|133 basis elements and 3620 critical pairs
      #|133 basis elements and 3619 critical pairs
      #|133 basis elements and 3618 critical pairs
      #|133 basis elements and 3617 critical pairs
      #|133 basis elements and 3616 critical pairs
      #|133 basis elements and 3615 critical pairs
      #|133 basis elements and 3614 critical pairs
      #|133 basis elements and 3613 critical pairs
      #|133 basis elements and 3612 critical pairs
      #|133 basis elements and 3611 critical pairs
      #|133 basis elements and 3610 critical pairs
      #|134 basis elements and 3711 critical pairs
      #|134 basis elements and 3710 critical pairs
      #|135 basis elements and 3800 critical pairs
      #|135 basis elements and 3799 critical pairs
      #|135 basis elements and 3798 critical pairs
      #|136 basis elements and 3893 critical pairs
      #|136 basis elements and 3892 critical pairs
      #|136 basis elements and 3891 critical pairs
      #|137 basis elements and 3990 critical pairs
      #|137 basis elements and 3989 critical pairs
      #|137 basis elements and 3988 critical pairs
      #|137 basis elements and 3987 critical pairs
      #|137 basis elements and 3986 critical pairs
      #|137 basis elements and 3985 critical pairs
      #|138 basis elements and 4061 critical pairs
      #|138 basis elements and 4060 critical pairs
      #|138 basis elements and 4059 critical pairs
      #|138 basis elements and 4058 critical pairs
      #|138 basis elements and 4057 critical pairs
      #|138 basis elements and 4056 critical pairs
      #|138 basis elements and 4055 critical pairs
      #|138 basis elements and 4054 critical pairs
      #|138 basis elements and 4053 critical pairs
      #|138 basis elements and 4052 critical pairs
      #|138 basis elements and 4051 critical pairs
      #|138 basis elements and 4050 critical pairs
      #|138 basis elements and 4049 critical pairs
      #|139 basis elements and 4133 critical pairs
      #|140 basis elements and 4224 critical pairs
      #|140 basis elements and 4223 critical pairs
      #|140 basis elements and 4222 critical pairs
      #|140 basis elements and 4221 critical pairs
      #|140 basis elements and 4220 critical pairs
      #|141 basis elements and 4297 critical pairs
      #|141 basis elements and 4296 critical pairs
      #|142 basis elements and 4379 critical pairs
      #|142 basis elements and 4378 critical pairs
      #|142 basis elements and 4377 critical pairs
      #|142 basis elements and 4376 critical pairs
      #|143 basis elements and 4447 critical pairs
      #|143 basis elements and 4446 critical pairs
      #|144 basis elements and 4532 critical pairs
      #|144 basis elements and 4531 critical pairs
      #|144 basis elements and 4530 critical pairs
      #|144 basis elements and 4529 critical pairs
      #|144 basis elements and 4528 critical pairs
      #|145 basis elements and 4570 critical pairs
      #|145 basis elements and 4569 critical pairs
      #|145 basis elements and 4568 critical pairs
      #|145 basis elements and 4567 critical pairs
      #|145 basis elements and 4566 critical pairs
      #|146 basis elements and 4655 critical pairs
      #|147 basis elements and 4747 critical pairs
      #|148 basis elements and 4844 critical pairs
      #|149 basis elements and 4942 critical pairs
      #|150 basis elements and 5024 critical pairs
      #|150 basis elements and 5023 critical pairs
      #|151 basis elements and 5123 critical pairs
      #|152 basis elements and 5214 critical pairs
      #|153 basis elements and 5305 critical pairs
      #|153 basis elements and 5304 critical pairs
      #|154 basis elements and 5387 critical pairs
      #|154 basis elements and 5386 critical pairs
      #|155 basis elements and 5470 critical pairs
      #|155 basis elements and 5469 critical pairs
      #|155 basis elements and 5468 critical pairs
      #|155 basis elements and 5467 critical pairs
      #|155 basis elements and 5466 critical pairs
      #|155 basis elements and 5465 critical pairs
      #|156 basis elements and 5558 critical pairs
      #|156 basis elements and 5557 critical pairs
      #|156 basis elements and 5556 critical pairs
      #|156 basis elements and 5555 critical pairs
      #|156 basis elements and 5554 critical pairs
      #|156 basis elements and 5553 critical pairs
      #|156 basis elements and 5552 critical pairs
      #|157 basis elements and 5646 critical pairs
      #|158 basis elements and 5747 critical pairs
      #|158 basis elements and 5746 critical pairs
      #|158 basis elements and 5745 critical pairs
      #|158 basis elements and 5744 critical pairs
      #|159 basis elements and 5833 critical pairs
      #|160 basis elements and 5941 critical pairs
      #|161 basis elements and 6047 critical pairs
      #|161 basis elements and 6046 critical pairs
      #|161 basis elements and 6045 critical pairs
      #|161 basis elements and 6044 critical pairs
      #|162 basis elements and 6151 critical pairs
      #|162 basis elements and 6150 critical pairs
      #|163 basis elements and 6247 critical pairs
      #|164 basis elements and 6341 critical pairs
      #|165 basis elements and 6460 critical pairs
      #|165 basis elements and 6459 critical pairs
      #|166 basis elements and 6561 critical pairs
      #|167 basis elements and 6658 critical pairs
      #|167 basis elements and 6657 critical pairs
      #|168 basis elements and 6756 critical pairs
      #|168 basis elements and 6755 critical pairs
      #|169 basis elements and 6874 critical pairs
      #|169 basis elements and 6873 critical pairs
      #|170 basis elements and 6954 critical pairs
      #|171 basis elements and 7064 critical pairs
      #|171 basis elements and 7063 critical pairs
      #|172 basis elements and 7181 critical pairs
      #|172 basis elements and 7180 critical pairs
      #|173 basis elements and 7299 critical pairs
      #|173 basis elements and 7298 critical pairs
      #|173 basis elements and 7297 critical pairs
      #|173 basis elements and 7296 critical pairs
      #|173 basis elements and 7295 critical pairs
      #|174 basis elements and 7385 critical pairs
      #|175 basis elements and 7483 critical pairs
      #|176 basis elements and 7591 critical pairs
      #|176 basis elements and 7590 critical pairs
      #|177 basis elements and 7667 critical pairs
      #|178 basis elements and 7766 critical pairs
      #|178 basis elements and 7765 critical pairs
      #|178 basis elements and 7764 critical pairs
      #|178 basis elements and 7763 critical pairs
      #|179 basis elements and 7878 critical pairs
      #|179 basis elements and 7877 critical pairs
      #|179 basis elements and 7876 critical pairs
      #|179 basis elements and 7875 critical pairs
      #|179 basis elements and 7874 critical pairs
      #|179 basis elements and 7873 critical pairs
      #|180 basis elements and 7991 critical pairs
      #|180 basis elements and 7990 critical pairs
      #|180 basis elements and 7989 critical pairs
      #|181 basis elements and 8107 critical pairs
      #|181 basis elements and 8106 critical pairs
      #|181 basis elements and 8105 critical pairs
      #|181 basis elements and 8104 critical pairs
      #|181 basis elements and 8103 critical pairs
      #|181 basis elements and 8102 critical pairs
      #|181 basis elements and 8101 critical pairs
      #|181 basis elements and 8100 critical pairs
      #|181 basis elements and 8099 critical pairs
      #|182 basis elements and 8211 critical pairs
      #|182 basis elements and 8210 critical pairs
      #|182 basis elements and 8209 critical pairs
      #|182 basis elements and 8208 critical pairs
      #|182 basis elements and 8207 critical pairs
      #|182 basis elements and 8206 critical pairs
      #|182 basis elements and 8205 critical pairs
      #|182 basis elements and 8204 critical pairs
      #|183 basis elements and 8325 critical pairs
      #|184 basis elements and 8446 critical pairs
      #|184 basis elements and 8445 critical pairs
      #|184 basis elements and 8444 critical pairs
      #|185 basis elements and 8533 critical pairs
      #|185 basis elements and 8532 critical pairs
      #|185 basis elements and 8531 critical pairs
      #|186 basis elements and 8645 critical pairs
      #|186 basis elements and 8644 critical pairs
      #|187 basis elements and 8764 critical pairs
      #|187 basis elements and 8763 critical pairs
      #|187 basis elements and 8762 critical pairs
      #|187 basis elements and 8761 critical pairs
      #|187 basis elements and 8760 critical pairs
      #|187 basis elements and 8759 critical pairs
      #|187 basis elements and 8758 critical pairs
      #|187 basis elements and 8757 critical pairs
      #|188 basis elements and 8875 critical pairs
      #|189 basis elements and 8986 critical pairs
      #|189 basis elements and 8985 critical pairs
      #|189 basis elements and 8984 critical pairs
      #|190 basis elements and 9078 critical pairs
      #|190 basis elements and 9077 critical pairs
      #|190 basis elements and 9076 critical pairs
      #|190 basis elements and 9075 critical pairs
      #|190 basis elements and 9074 critical pairs
      #|190 basis elements and 9073 critical pairs
      #|191 basis elements and 9148 critical pairs
      #|192 basis elements and 9254 critical pairs
      #|193 basis elements and 9371 critical pairs
      #|193 basis elements and 9370 critical pairs
      #|194 basis elements and 9482 critical pairs
      #|194 basis elements and 9481 critical pairs
      #|195 basis elements and 9591 critical pairs
      #|196 basis elements and 9695 critical pairs
      #|197 basis elements and 9789 critical pairs
      #|198 basis elements and 9881 critical pairs
      #|199 basis elements and 9973 critical pairs
      #|199 basis elements and 9972 critical pairs
      #|199 basis elements and 9971 critical pairs
      #|199 basis elements and 9970 critical pairs
      #|199 basis elements and 9969 critical pairs
      #|199 basis elements and 9968 critical pairs
      #|199 basis elements and 9967 critical pairs
      #|200 basis elements and 10045 critical pairs
      #|200 basis elements and 10044 critical pairs
      #|201 basis elements and 10165 critical pairs
      #|201 basis elements and 10164 critical pairs
      #|202 basis elements and 10272 critical pairs
      #|202 basis elements and 10271 critical pairs
      #|202 basis elements and 10270 critical pairs
      #|202 basis elements and 10269 critical pairs
      #|202 basis elements and 10268 critical pairs
      #|202 basis elements and 10267 critical pairs
      #|202 basis elements and 10266 critical pairs
      #|202 basis elements and 10265 critical pairs
      #|202 basis elements and 10264 critical pairs
      #|202 basis elements and 10263 critical pairs
      #|202 basis elements and 10262 critical pairs
      #|202 basis elements and 10261 critical pairs
      #|203 basis elements and 10336 critical pairs
      #|203 basis elements and 10335 critical pairs
      #|203 basis elements and 10334 critical pairs
      #|203 basis elements and 10333 critical pairs
      #|203 basis elements and 10332 critical pairs
      #|203 basis elements and 10331 critical pairs
      #|203 basis elements and 10330 critical pairs
      #|203 basis elements and 10329 critical pairs
      #|203 basis elements and 10328 critical pairs
      #|203 basis elements and 10327 critical pairs
      #|203 basis elements and 10326 critical pairs
      #|204 basis elements and 10430 critical pairs
      #|204 basis elements and 10429 critical pairs
      #|205 basis elements and 10543 critical pairs
      #|205 basis elements and 10542 critical pairs
      #|205 basis elements and 10541 critical pairs
      #|205 basis elements and 10540 critical pairs
      #|205 basis elements and 10539 critical pairs
      #|205 basis elements and 10538 critical pairs
      #|205 basis elements and 10537 critical pairs
      #|205 basis elements and 10536 critical pairs
      #|205 basis elements and 10535 critical pairs
      #|205 basis elements and 10534 critical pairs
      #|205 basis elements and 10533 critical pairs
      #|205 basis elements and 10532 critical pairs
      #|206 basis elements and 10655 critical pairs
      #|206 basis elements and 10654 critical pairs
      #|206 basis elements and 10653 critical pairs
      #|207 basis elements and 10746 critical pairs
      #|207 basis elements and 10745 critical pairs
      #|207 basis elements and 10744 critical pairs
      #|207 basis elements and 10743 critical pairs
      #|207 basis elements and 10742 critical pairs
      #|207 basis elements and 10741 critical pairs
      #|207 basis elements and 10740 critical pairs
      #|207 basis elements and 10739 critical pairs
      #|207 basis elements and 10738 critical pairs
      #|207 basis elements and 10737 critical pairs
      #|207 basis elements and 10736 critical pairs
      #|207 basis elements and 10735 critical pairs
      #|207 basis elements and 10734 critical pairs
      #|207 basis elements and 10733 critical pairs
      #|207 basis elements and 10732 critical pairs
      #|207 basis elements and 10731 critical pairs
      #|207 basis elements and 10730 critical pairs
      #|207 basis elements and 10729 critical pairs
      #|207 basis elements and 10728 critical pairs
      #|207 basis elements and 10727 critical pairs
      #|207 basis elements and 10726 critical pairs
      #|207 basis elements and 10725 critical pairs
      #|207 basis elements and 10724 critical pairs
      #|207 basis elements and 10723 critical pairs
      #|207 basis elements and 10722 critical pairs
      #|207 basis elements and 10721 critical pairs
      #|207 basis elements and 10720 critical pairs
      #|207 basis elements and 10719 critical pairs
      #|207 basis elements and 10718 critical pairs
      #|207 basis elements and 10717 critical pairs
      #|208 basis elements and 10853 critical pairs
      #|208 basis elements and 10852 critical pairs
      #|208 basis elements and 10851 critical pairs
      #|208 basis elements and 10850 critical pairs
      #|208 basis elements and 10849 critical pairs
      #|208 basis elements and 10848 critical pairs
      #|208 basis elements and 10847 critical pairs
      #|208 basis elements and 10846 critical pairs
      #|209 basis elements and 10984 critical pairs
      #|209 basis elements and 10983 critical pairs
      #|209 basis elements and 10982 critical pairs
      #|209 basis elements and 10981 critical pairs
      #|209 basis elements and 10980 critical pairs
      #|209 basis elements and 10979 critical pairs
      #|209 basis elements and 10978 critical pairs
      #|209 basis elements and 10977 critical pairs
      #|210 basis elements and 11111 critical pairs
      #|210 basis elements and 11110 critical pairs
      #|210 basis elements and 11109 critical pairs
      #|210 basis elements and 11108 critical pairs
      #|210 basis elements and 11107 critical pairs
      #|210 basis elements and 11106 critical pairs
      #|210 basis elements and 11105 critical pairs
      #|210 basis elements and 11104 critical pairs
      #|210 basis elements and 11103 critical pairs
      #|210 basis elements and 11102 critical pairs
      #|210 basis elements and 11101 critical pairs
      #|210 basis elements and 11100 critical pairs
      #|210 basis elements and 11099 critical pairs
      #|210 basis elements and 11098 critical pairs
      #|210 basis elements and 11097 critical pairs
      #|210 basis elements and 11096 critical pairs
      #|210 basis elements and 11095 critical pairs
      #|210 basis elements and 11094 critical pairs
      #|210 basis elements and 11093 critical pairs
      #|210 basis elements and 11092 critical pairs
      #|210 basis elements and 11091 critical pairs
      #|210 basis elements and 11090 critical pairs
      #|211 basis elements and 11220 critical pairs
      #|211 basis elements and 11219 critical pairs
      #|211 basis elements and 11218 critical pairs
      #|211 basis elements and 11217 critical pairs
      #|212 basis elements and 11239 critical pairs
      #|213 basis elements and 11316 critical pairs
      #|214 basis elements and 11428 critical pairs
      #|215 basis elements and 11541 critical pairs
      #|216 basis elements and 11652 critical pairs
      #|217 basis elements and 11772 critical pairs
      #|218 basis elements and 11883 critical pairs
      #|218 basis elements and 11882 critical pairs
      #|218 basis elements and 11881 critical pairs
      #|218 basis elements and 11880 critical pairs
      #|218 basis elements and 11879 critical pairs
      #|218 basis elements and 11878 critical pairs
      #|218 basis elements and 11877 critical pairs
      #|218 basis elements and 11876 critical pairs
      #|218 basis elements and 11875 critical pairs
      #|219 basis elements and 11958 critical pairs
      #|219 basis elements and 11957 critical pairs
      #|220 basis elements and 12055 critical pairs
      #|221 basis elements and 12156 critical pairs
      #|221 basis elements and 12155 critical pairs
      #|221 basis elements and 12154 critical pairs
      #|221 basis elements and 12153 critical pairs
      #|222 basis elements and 12242 critical pairs
      #|222 basis elements and 12241 critical pairs
      #|222 basis elements and 12240 critical pairs
      #|222 basis elements and 12239 critical pairs
      #|222 basis elements and 12238 critical pairs
      #|222 basis elements and 12237 critical pairs
      #|222 basis elements and 12236 critical pairs
      #|222 basis elements and 12235 critical pairs
      #|222 basis elements and 12234 critical pairs
      #|222 basis elements and 12233 critical pairs
      #|222 basis elements and 12232 critical pairs
      #|222 basis elements and 12231 critical pairs
      #|222 basis elements and 12230 critical pairs
      #|222 basis elements and 12229 critical pairs
      #|222 basis elements and 12228 critical pairs
      #|222 basis elements and 12227 critical pairs
      #|223 basis elements and 12311 critical pairs
      #|224 basis elements and 12364 critical pairs
      #|224 basis elements and 12363 critical pairs
      #|224 basis elements and 12362 critical pairs
      #|224 basis elements and 12361 critical pairs
      #|224 basis elements and 12360 critical pairs
      #|225 basis elements and 12432 critical pairs
      #|225 basis elements and 12431 critical pairs
      #|225 basis elements and 12430 critical pairs
      #|225 basis elements and 12429 critical pairs
      #|225 basis elements and 12428 critical pairs
      #|225 basis elements and 12427 critical pairs
      #|225 basis elements and 12426 critical pairs
      #|225 basis elements and 12425 critical pairs
      #|225 basis elements and 12424 critical pairs
      #|225 basis elements and 12423 critical pairs
      #|226 basis elements and 12512 critical pairs
      #|227 basis elements and 12563 critical pairs
      #|227 basis elements and 12562 critical pairs
      #|227 basis elements and 12561 critical pairs
      #|227 basis elements and 12560 critical pairs
      #|227 basis elements and 12559 critical pairs
      #|227 basis elements and 12558 critical pairs
      #|227 basis elements and 12557 critical pairs
      #|227 basis elements and 12556 critical pairs
      #|227 basis elements and 12555 critical pairs
      #|227 basis elements and 12554 critical pairs
      #|227 basis elements and 12553 critical pairs
      #|227 basis elements and 12552 critical pairs
      #|227 basis elements and 12551 critical pairs
      #|227 basis elements and 12550 critical pairs
      #|227 basis elements and 12549 critical pairs
      #|227 basis elements and 12548 critical pairs
      #|228 basis elements and 12678 critical pairs
      #|228 basis elements and 12677 critical pairs
      #|229 basis elements and 12747 critical pairs
      #|230 basis elements and 12778 critical pairs
      #|230 basis elements and 12777 critical pairs
      #|230 basis elements and 12776 critical pairs
      #|230 basis elements and 12775 critical pairs
      #|231 basis elements and 12845 critical pairs
      #|231 basis elements and 12844 critical pairs
      #|231 basis elements and 12843 critical pairs
      #|231 basis elements and 12842 critical pairs
      #|231 basis elements and 12841 critical pairs
      #|231 basis elements and 12840 critical pairs
      #|231 basis elements and 12839 critical pairs
      #|231 basis elements and 12838 critical pairs
      #|231 basis elements and 12837 critical pairs
      #|231 basis elements and 12836 critical pairs
      #|231 basis elements and 12835 critical pairs
      #|231 basis elements and 12834 critical pairs
      #|231 basis elements and 12833 critical pairs
      #|231 basis elements and 12832 critical pairs
      #|231 basis elements and 12831 critical pairs
      #|231 basis elements and 12830 critical pairs
      #|231 basis elements and 12829 critical pairs
      #|231 basis elements and 12828 critical pairs
      #|231 basis elements and 12827 critical pairs
      #|231 basis elements and 12826 critical pairs
      #|231 basis elements and 12825 critical pairs
      #|231 basis elements and 12824 critical pairs
      #|231 basis elements and 12823 critical pairs
      #|231 basis elements and 12822 critical pairs
      #|231 basis elements and 12821 critical pairs
      #|231 basis elements and 12820 critical pairs
      #|231 basis elements and 12819 critical pairs
      #|231 basis elements and 12818 critical pairs
      #|231 basis elements and 12817 critical pairs
      #|231 basis elements and 12816 critical pairs
      #|231 basis elements and 12815 critical pairs
      #|231 basis elements and 12814 critical pairs
      #|231 basis elements and 12813 critical pairs
      #|231 basis elements and 12812 critical pairs
      #|231 basis elements and 12811 critical pairs
      #|232 basis elements and 12914 critical pairs
      #|232 basis elements and 12913 critical pairs
      #|232 basis elements and 12912 critical pairs
      #|232 basis elements and 12911 critical pairs
      #|232 basis elements and 12910 critical pairs
      #|232 basis elements and 12909 critical pairs
      #|232 basis elements and 12908 critical pairs
      #|232 basis elements and 12907 critical pairs
      #|232 basis elements and 12906 critical pairs
      #|232 basis elements and 12905 critical pairs
      #|232 basis elements and 12904 critical pairs
      #|232 basis elements and 12903 critical pairs
      #|232 basis elements and 12902 critical pairs
      #|232 basis elements and 12901 critical pairs
      #|232 basis elements and 12900 critical pairs
      #|232 basis elements and 12899 critical pairs
      #|232 basis elements and 12898 critical pairs
      #|232 basis elements and 12897 critical pairs
      #|232 basis elements and 12896 critical pairs
      #|232 basis elements and 12895 critical pairs
      #|232 basis elements and 12894 critical pairs
      #|232 basis elements and 12893 critical pairs
      #|232 basis elements and 12892 critical pairs
      #|232 basis elements and 12891 critical pairs
      #|232 basis elements and 12890 critical pairs
      #|232 basis elements and 12889 critical pairs
      #|232 basis elements and 12888 critical pairs
      #|232 basis elements and 12887 critical pairs
      #|232 basis elements and 12886 critical pairs
      #|232 basis elements and 12885 critical pairs
      #|232 basis elements and 12884 critical pairs
      #|232 basis elements and 12883 critical pairs
      #|232 basis elements and 12882 critical pairs
      #|232 basis elements and 12881 critical pairs
      #|232 basis elements and 12880 critical pairs
      #|232 basis elements and 12879 critical pairs
      #|232 basis elements and 12878 critical pairs
      #|232 basis elements and 12877 critical pairs
      #|232 basis elements and 12876 critical pairs
      #|232 basis elements and 12875 critical pairs
      #|232 basis elements and 12874 critical pairs
      #|232 basis elements and 12873 critical pairs
      #|232 basis elements and 12872 critical pairs
      #|232 basis elements and 12871 critical pairs
      #|232 basis elements and 12870 critical pairs
      #|232 basis elements and 12869 critical pairs
      #|232 basis elements and 12868 critical pairs
      #|232 basis elements and 12867 critical pairs
      #|232 basis elements and 12866 critical pairs
      #|232 basis elements and 12865 critical pairs
      #|232 basis elements and 12864 critical pairs
      #|232 basis elements and 12863 critical pairs
      #|232 basis elements and 12862 critical pairs
      #|232 basis elements and 12861 critical pairs
      #|232 basis elements and 12860 critical pairs
      #|232 basis elements and 12859 critical pairs
      #|232 basis elements and 12858 critical pairs
      #|232 basis elements and 12857 critical pairs
      #|232 basis elements and 12856 critical pairs
      #|232 basis elements and 12855 critical pairs
      #|232 basis elements and 12854 critical pairs
      #|232 basis elements and 12853 critical pairs
      #|232 basis elements and 12852 critical pairs
      #|232 basis elements and 12851 critical pairs
      #|232 basis elements and 12850 critical pairs
      #|232 basis elements and 12849 critical pairs
      #|232 basis elements and 12848 critical pairs
      #|232 basis elements and 12847 critical pairs
      #|232 basis elements and 12846 critical pairs
      #|232 basis elements and 12845 critical pairs
      #|232 basis elements and 12844 critical pairs
      #|232 basis elements and 12843 critical pairs
      #|232 basis elements and 12842 critical pairs
      #|232 basis elements and 12841 critical pairs
      #|232 basis elements and 12840 critical pairs
      #|232 basis elements and 12839 critical pairs
      #|232 basis elements and 12838 critical pairs
      #|232 basis elements and 12837 critical pairs
      #|232 basis elements and 12836 critical pairs
      #|232 basis elements and 12835 critical pairs
      #|232 basis elements and 12834 critical pairs
      #|232 basis elements and 12833 critical pairs
      #|232 basis elements and 12832 critical pairs
      #|232 basis elements and 12831 critical pairs
      #|232 basis elements and 12830 critical pairs
      #|232 basis elements and 12829 critical pairs
      #|232 basis elements and 12828 critical pairs
      #|232 basis elements and 12827 critical pairs
      #|232 basis elements and 12826 critical pairs
      #|232 basis elements and 12825 critical pairs
      #|232 basis elements and 12824 critical pairs
      #|232 basis elements and 12823 critical pairs
      #|232 basis elements and 12822 critical pairs
      #|232 basis elements and 12821 critical pairs
      #|232 basis elements and 12820 critical pairs
      #|232 basis elements and 12819 critical pairs
      #|232 basis elements and 12818 critical pairs
      #|232 basis elements and 12817 critical pairs
      #|232 basis elements and 12816 critical pairs
      #|232 basis elements and 12815 critical pairs
      #|232 basis elements and 12814 critical pairs
      #|232 basis elements and 12813 critical pairs
      #|232 basis elements and 12812 critical pairs
      #|232 basis elements and 12811 critical pairs
      #|232 basis elements and 12810 critical pairs
      #|232 basis elements and 12809 critical pairs
      #|232 basis elements and 12808 critical pairs
      #|232 basis elements and 12807 critical pairs
      #|232 basis elements and 12806 critical pairs
      #|232 basis elements and 12805 critical pairs
      #|232 basis elements and 12804 critical pairs
      #|232 basis elements and 12803 critical pairs
      #|232 basis elements and 12802 critical pairs
      #|232 basis elements and 12801 critical pairs
      #|232 basis elements and 12800 critical pairs
      #|232 basis elements and 12799 critical pairs
      #|232 basis elements and 12798 critical pairs
      #|232 basis elements and 12797 critical pairs
      #|233 basis elements and 12878 critical pairs
      #|234 basis elements and 12960 critical pairs
      #|234 basis elements and 12959 critical pairs
      #|234 basis elements and 12958 critical pairs
      #|234 basis elements and 12957 critical pairs
      #|234 basis elements and 12956 critical pairs
      #|234 basis elements and 12955 critical pairs
      #|234 basis elements and 12954 critical pairs
      #|234 basis elements and 12953 critical pairs
      #|234 basis elements and 12952 critical pairs
      #|234 basis elements and 12951 critical pairs
      #|234 basis elements and 12950 critical pairs
      #|234 basis elements and 12949 critical pairs
      #|234 basis elements and 12948 critical pairs
      #|234 basis elements and 12947 critical pairs
      #|234 basis elements and 12946 critical pairs
      #|234 basis elements and 12945 critical pairs
      #|234 basis elements and 12944 critical pairs
      #|234 basis elements and 12943 critical pairs
      #|234 basis elements and 12942 critical pairs
      #|234 basis elements and 12941 critical pairs
      #|234 basis elements and 12940 critical pairs
      #|234 basis elements and 12939 critical pairs
      #|234 basis elements and 12938 critical pairs
      #|234 basis elements and 12937 critical pairs
      #|234 basis elements and 12936 critical pairs
      #|234 basis elements and 12935 critical pairs
      #|234 basis elements and 12934 critical pairs
      #|234 basis elements and 12933 critical pairs
      #|234 basis elements and 12932 critical pairs
      #|234 basis elements and 12931 critical pairs
      #|234 basis elements and 12930 critical pairs
      #|234 basis elements and 12929 critical pairs
      #|234 basis elements and 12928 critical pairs
      #|234 basis elements and 12927 critical pairs
      #|234 basis elements and 12926 critical pairs
      #|234 basis elements and 12925 critical pairs
      #|234 basis elements and 12924 critical pairs
      #|234 basis elements and 12923 critical pairs
      #|234 basis elements and 12922 critical pairs
      #|234 basis elements and 12921 critical pairs
      #|234 basis elements and 12920 critical pairs
      #|234 basis elements and 12919 critical pairs
      #|234 basis elements and 12918 critical pairs
      #|234 basis elements and 12917 critical pairs
      #|234 basis elements and 12916 critical pairs
      #|234 basis elements and 12915 critical pairs
      #|234 basis elements and 12914 critical pairs
      #|234 basis elements and 12913 critical pairs
      #|235 basis elements and 12995 critical pairs
      #|236 basis elements and 13083 critical pairs
      #|236 basis elements and 13082 critical pairs
      #|236 basis elements and 13081 critical pairs
      #|236 basis elements and 13080 critical pairs
      #|236 basis elements and 13079 critical pairs
      #|236 basis elements and 13078 critical pairs
      #|236 basis elements and 13077 critical pairs
      #|236 basis elements and 13076 critical pairs
      #|236 basis elements and 13075 critical pairs
      #|236 basis elements and 13074 critical pairs
      #|236 basis elements and 13073 critical pairs
      #|236 basis elements and 13072 critical pairs
      #|236 basis elements and 13071 critical pairs
      #|236 basis elements and 13070 critical pairs
      #|236 basis elements and 13069 critical pairs
      #|236 basis elements and 13068 critical pairs
      #|236 basis elements and 13067 critical pairs
      #|236 basis elements and 13066 critical pairs
      #|236 basis elements and 13065 critical pairs
      #|236 basis elements and 13064 critical pairs
      #|236 basis elements and 13063 critical pairs
      #|236 basis elements and 13062 critical pairs
      #|236 basis elements and 13061 critical pairs
      #|236 basis elements and 13060 critical pairs
      #|236 basis elements and 13059 critical pairs
      #|236 basis elements and 13058 critical pairs
      #|236 basis elements and 13057 critical pairs
      #|236 basis elements and 13056 critical pairs
      #|236 basis elements and 13055 critical pairs
      #|236 basis elements and 13054 critical pairs
      #|236 basis elements and 13053 critical pairs
      #|236 basis elements and 13052 critical pairs
      #|236 basis elements and 13051 critical pairs
      #|236 basis elements and 13050 critical pairs
      #|236 basis elements and 13049 critical pairs
      #|236 basis elements and 13048 critical pairs
      #|236 basis elements and 13047 critical pairs
      #|236 basis elements and 13046 critical pairs
      #|236 basis elements and 13045 critical pairs
      #|236 basis elements and 13044 critical pairs
      #|236 basis elements and 13043 critical pairs
      #|236 basis elements and 13042 critical pairs
      #|236 basis elements and 13041 critical pairs
      #|236 basis elements and 13040 critical pairs
      #|236 basis elements and 13039 critical pairs
      #|236 basis elements and 13038 critical pairs
      #|236 basis elements and 13037 critical pairs
      #|236 basis elements and 13036 critical pairs
      #|236 basis elements and 13035 critical pairs
      #|236 basis elements and 13034 critical pairs
      #|236 basis elements and 13033 critical pairs
      #|237 basis elements and 13163 critical pairs
      #|237 basis elements and 13162 critical pairs
      #|237 basis elements and 13161 critical pairs
      #|237 basis elements and 13160 critical pairs
      #|237 basis elements and 13159 critical pairs
      #|237 basis elements and 13158 critical pairs
      #|237 basis elements and 13157 critical pairs
      #|237 basis elements and 13156 critical pairs
      #|238 basis elements and 13280 critical pairs
      #|238 basis elements and 13279 critical pairs
      #|238 basis elements and 13278 critical pairs
      #|238 basis elements and 13277 critical pairs
      #|238 basis elements and 13276 critical pairs
      #|239 basis elements and 13334 critical pairs
      #|239 basis elements and 13333 critical pairs
      #|239 basis elements and 13332 critical pairs
      #|239 basis elements and 13331 critical pairs
      #|239 basis elements and 13330 critical pairs
      #|239 basis elements and 13329 critical pairs
      #|239 basis elements and 13328 critical pairs
      #|240 basis elements and 13454 critical pairs
      #|241 basis elements and 13588 critical pairs
      #|242 basis elements and 13663 critical pairs
      #|243 basis elements and 13711 critical pairs
      #|243 basis elements and 13710 critical pairs
      #|243 basis elements and 13709 critical pairs
      #|243 basis elements and 13708 critical pairs
      #|243 basis elements and 13707 critical pairs
      #|243 basis elements and 13706 critical pairs
      #|243 basis elements and 13705 critical pairs
      #|243 basis elements and 13704 critical pairs
      #|243 basis elements and 13703 critical pairs
      #|243 basis elements and 13702 critical pairs
      #|244 basis elements and 13764 critical pairs
      #|244 basis elements and 13763 critical pairs
      #|244 basis elements and 13762 critical pairs
      #|244 basis elements and 13761 critical pairs
      #|244 basis elements and 13760 critical pairs
      #|244 basis elements and 13759 critical pairs
      #|244 basis elements and 13758 critical pairs
      #|244 basis elements and 13757 critical pairs
      #|245 basis elements and 13889 critical pairs
      #|245 basis elements and 13888 critical pairs
      #|246 basis elements and 14013 critical pairs
      #|246 basis elements and 14012 critical pairs
      #|246 basis elements and 14011 critical pairs
      #|247 basis elements and 14099 critical pairs
      #|247 basis elements and 14098 critical pairs
      #|247 basis elements and 14097 critical pairs
      #|247 basis elements and 14096 critical pairs
      #|247 basis elements and 14095 critical pairs
      #|247 basis elements and 14094 critical pairs
      #|247 basis elements and 14093 critical pairs
      #|247 basis elements and 14092 critical pairs
      #|247 basis elements and 14091 critical pairs
      #|248 basis elements and 14187 critical pairs
      #|248 basis elements and 14186 critical pairs
      #|248 basis elements and 14185 critical pairs
      #|248 basis elements and 14184 critical pairs
      #|248 basis elements and 14183 critical pairs
      #|248 basis elements and 14182 critical pairs
      #|248 basis elements and 14181 critical pairs
      #|248 basis elements and 14180 critical pairs
      #|248 basis elements and 14179 critical pairs
      #|248 basis elements and 14178 critical pairs
      #|248 basis elements and 14177 critical pairs
      #|248 basis elements and 14176 critical pairs
      #|248 basis elements and 14175 critical pairs
      #|248 basis elements and 14174 critical pairs
      #|248 basis elements and 14173 critical pairs
      #|248 basis elements and 14172 critical pairs
      #|248 basis elements and 14171 critical pairs
      #|248 basis elements and 14170 critical pairs
      #|248 basis elements and 14169 critical pairs
      #|248 basis elements and 14168 critical pairs
      #|249 basis elements and 14291 critical pairs
      #|249 basis elements and 14290 critical pairs
      #|249 basis elements and 14289 critical pairs
      #|249 basis elements and 14288 critical pairs
      #|250 basis elements and 14418 critical pairs
      #|250 basis elements and 14417 critical pairs
      #|250 basis elements and 14416 critical pairs
      #|250 basis elements and 14415 critical pairs
      #|250 basis elements and 14414 critical pairs
      #|250 basis elements and 14413 critical pairs
      #|250 basis elements and 14412 critical pairs
      #|250 basis elements and 14411 critical pairs
      #|250 basis elements and 14410 critical pairs
      #|250 basis elements and 14409 critical pairs
      #|250 basis elements and 14408 critical pairs
      #|250 basis elements and 14407 critical pairs
      #|250 basis elements and 14406 critical pairs
      #|250 basis elements and 14405 critical pairs
      #|250 basis elements and 14404 critical pairs
      #|250 basis elements and 14403 critical pairs
      #|250 basis elements and 14402 critical pairs
      #|250 basis elements and 14401 critical pairs
      #|250 basis elements and 14400 critical pairs
      #|250 basis elements and 14399 critical pairs
      #|250 basis elements and 14398 critical pairs
      #|250 basis elements and 14397 critical pairs
      #|250 basis elements and 14396 critical pairs
      #|250 basis elements and 14395 critical pairs
      #|250 basis elements and 14394 critical pairs
      #|250 basis elements and 14393 critical pairs
      #|250 basis elements and 14392 critical pairs
      #|250 basis elements and 14391 critical pairs
      #|250 basis elements and 14390 critical pairs
      #|250 basis elements and 14389 critical pairs
      #|250 basis elements and 14388 critical pairs
      #|250 basis elements and 14387 critical pairs
      #|250 basis elements and 14386 critical pairs
      #|250 basis elements and 14385 critical pairs
      #|250 basis elements and 14384 critical pairs
      #|250 basis elements and 14383 critical pairs
      #|250 basis elements and 14382 critical pairs
      #|250 basis elements and 14381 critical pairs
      #|250 basis elements and 14380 critical pairs
      #|250 basis elements and 14379 critical pairs
      #|250 basis elements and 14378 critical pairs
      #|250 basis elements and 14377 critical pairs
      #|250 basis elements and 14376 critical pairs
      #|250 basis elements and 14375 critical pairs
      #|250 basis elements and 14374 critical pairs
      #|250 basis elements and 14373 critical pairs
      #|250 basis elements and 14372 critical pairs
      #|250 basis elements and 14371 critical pairs
      #|250 basis elements and 14370 critical pairs
      #|250 basis elements and 14369 critical pairs
      #|250 basis elements and 14368 critical pairs
      #|250 basis elements and 14367 critical pairs
      #|250 basis elements and 14366 critical pairs
      #|250 basis elements and 14365 critical pairs
      #|250 basis elements and 14364 critical pairs
      #|250 basis elements and 14363 critical pairs
      #|250 basis elements and 14362 critical pairs
      #|250 basis elements and 14361 critical pairs
      #|250 basis elements and 14360 critical pairs
      #|250 basis elements and 14359 critical pairs
      #|250 basis elements and 14358 critical pairs
      #|250 basis elements and 14357 critical pairs
      #|250 basis elements and 14356 critical pairs
      #|250 basis elements and 14355 critical pairs
      #|250 basis elements and 14354 critical pairs
      #|250 basis elements and 14353 critical pairs
      #|250 basis elements and 14352 critical pairs
      #|250 basis elements and 14351 critical pairs
      #|250 basis elements and 14350 critical pairs
      #|250 basis elements and 14349 critical pairs
      #|250 basis elements and 14348 critical pairs
      #|250 basis elements and 14347 critical pairs
      #|250 basis elements and 14346 critical pairs
      #|250 basis elements and 14345 critical pairs
      #|250 basis elements and 14344 critical pairs
      #|250 basis elements and 14343 critical pairs
      #|250 basis elements and 14342 critical pairs
      #|250 basis elements and 14341 critical pairs
      #|250 basis elements and 14340 critical pairs
      #|250 basis elements and 14339 critical pairs
      #|250 basis elements and 14338 critical pairs
      #|250 basis elements and 14337 critical pairs
      #|250 basis elements and 14336 critical pairs
      #|250 basis elements and 14335 critical pairs
      #|250 basis elements and 14334 critical pairs
      #|250 basis elements and 14333 critical pairs
      #|250 basis elements and 14332 critical pairs
      #|250 basis elements and 14331 critical pairs
      #|250 basis elements and 14330 critical pairs
      #|250 basis elements and 14329 critical pairs
      #|250 basis elements and 14328 critical pairs
      #|250 basis elements and 14327 critical pairs
      #|250 basis elements and 14326 critical pairs
      #|250 basis elements and 14325 critical pairs
      #|250 basis elements and 14324 critical pairs
      #|250 basis elements and 14323 critical pairs
      #|250 basis elements and 14322 critical pairs
      #|250 basis elements and 14321 critical pairs
      #|250 basis elements and 14320 critical pairs
      #|250 basis elements and 14319 critical pairs
      #|250 basis elements and 14318 critical pairs
      #|250 basis elements and 14317 critical pairs
      #|250 basis elements and 14316 critical pairs
      #|250 basis elements and 14315 critical pairs
      #|250 basis elements and 14314 critical pairs
      #|250 basis elements and 14313 critical pairs
      #|250 basis elements and 14312 critical pairs
      #|250 basis elements and 14311 critical pairs
      #|250 basis elements and 14310 critical pairs
      #|250 basis elements and 14309 critical pairs
      #|250 basis elements and 14308 critical pairs
      #|250 basis elements and 14307 critical pairs
      #|250 basis elements and 14306 critical pairs
      #|250 basis elements and 14305 critical pairs
      #|250 basis elements and 14304 critical pairs
      #|250 basis elements and 14303 critical pairs
      #|251 basis elements and 14450 critical pairs
      #|251 basis elements and 14449 critical pairs
      #|251 basis elements and 14448 critical pairs
      #|251 basis elements and 14447 critical pairs
      #|251 basis elements and 14446 critical pairs
      #|251 basis elements and 14445 critical pairs
      #|251 basis elements and 14444 critical pairs
      #|251 basis elements and 14443 critical pairs
      #|251 basis elements and 14442 critical pairs
      #|251 basis elements and 14441 critical pairs
      #|251 basis elements and 14440 critical pairs
      #|251 basis elements and 14439 critical pairs
      #|251 basis elements and 14438 critical pairs
      #|251 basis elements and 14437 critical pairs
      #|251 basis elements and 14436 critical pairs
      #|251 basis elements and 14435 critical pairs
      #|251 basis elements and 14434 critical pairs
      #|251 basis elements and 14433 critical pairs
      #|251 basis elements and 14432 critical pairs
      #|251 basis elements and 14431 critical pairs
      #|251 basis elements and 14430 critical pairs
      #|251 basis elements and 14429 critical pairs
      #|251 basis elements and 14428 critical pairs
      #|251 basis elements and 14427 critical pairs
      #|251 basis elements and 14426 critical pairs
      #|251 basis elements and 14425 critical pairs
      #|251 basis elements and 14424 critical pairs
      #|251 basis elements and 14423 critical pairs
      #|251 basis elements and 14422 critical pairs
      #|251 basis elements and 14421 critical pairs
      #|251 basis elements and 14420 critical pairs
      #|251 basis elements and 14419 critical pairs
      #|251 basis elements and 14418 critical pairs
      #|251 basis elements and 14417 critical pairs
      #|251 basis elements and 14416 critical pairs
      #|251 basis elements and 14415 critical pairs
      #|251 basis elements and 14414 critical pairs
      #|251 basis elements and 14413 critical pairs
      #|251 basis elements and 14412 critical pairs
      #|251 basis elements and 14411 critical pairs
      #|251 basis elements and 14410 critical pairs
      #|251 basis elements and 14409 critical pairs
      #|251 basis elements and 14408 critical pairs
      #|251 basis elements and 14407 critical pairs
      #|251 basis elements and 14406 critical pairs
      #|251 basis elements and 14405 critical pairs
      #|251 basis elements and 14404 critical pairs
      #|251 basis elements and 14403 critical pairs
      #|251 basis elements and 14402 critical pairs
      #|251 basis elements and 14401 critical pairs
      #|251 basis elements and 14400 critical pairs
      #|251 basis elements and 14399 critical pairs
      #|251 basis elements and 14398 critical pairs
      #|251 basis elements and 14397 critical pairs
      #|251 basis elements and 14396 critical pairs
      #|252 basis elements and 14560 critical pairs
      #|252 basis elements and 14559 critical pairs
      #|252 basis elements and 14558 critical pairs
      #|252 basis elements and 14557 critical pairs
      #|252 basis elements and 14556 critical pairs
      #|252 basis elements and 14555 critical pairs
      #|252 basis elements and 14554 critical pairs
      #|252 basis elements and 14553 critical pairs
      #|252 basis elements and 14552 critical pairs
      #|252 basis elements and 14551 critical pairs
      #|252 basis elements and 14550 critical pairs
      #|252 basis elements and 14549 critical pairs
      #|252 basis elements and 14548 critical pairs
      #|252 basis elements and 14547 critical pairs
      #|252 basis elements and 14546 critical pairs
      #|252 basis elements and 14545 critical pairs
      #|252 basis elements and 14544 critical pairs
      #|252 basis elements and 14543 critical pairs
      #|252 basis elements and 14542 critical pairs
      #|252 basis elements and 14541 critical pairs
      #|252 basis elements and 14540 critical pairs
      #|252 basis elements and 14539 critical pairs
      #|252 basis elements and 14538 critical pairs
      #|252 basis elements and 14537 critical pairs
      #|252 basis elements and 14536 critical pairs
      #|252 basis elements and 14535 critical pairs
      #|252 basis elements and 14534 critical pairs
      #|252 basis elements and 14533 critical pairs
      #|252 basis elements and 14532 critical pairs
      #|252 basis elements and 14531 critical pairs
      #|252 basis elements and 14530 critical pairs
      #|252 basis elements and 14529 critical pairs
      #|252 basis elements and 14528 critical pairs
      #|252 basis elements and 14527 critical pairs
      #|252 basis elements and 14526 critical pairs
      #|252 basis elements and 14525 critical pairs
      #|252 basis elements and 14524 critical pairs
      #|253 basis elements and 14598 critical pairs
      #|253 basis elements and 14597 critical pairs
      #|253 basis elements and 14596 critical pairs
      #|253 basis elements and 14595 critical pairs
      #|253 basis elements and 14594 critical pairs
      #|253 basis elements and 14593 critical pairs
      #|253 basis elements and 14592 critical pairs
      #|253 basis elements and 14591 critical pairs
      #|253 basis elements and 14590 critical pairs
      #|253 basis elements and 14589 critical pairs
      #|253 basis elements and 14588 critical pairs
      #|253 basis elements and 14587 critical pairs
      #|253 basis elements and 14586 critical pairs
      #|253 basis elements and 14585 critical pairs
      #|253 basis elements and 14584 critical pairs
      #|253 basis elements and 14583 critical pairs
      #|253 basis elements and 14582 critical pairs
      #|253 basis elements and 14581 critical pairs
      #|253 basis elements and 14580 critical pairs
      #|253 basis elements and 14579 critical pairs
      #|253 basis elements and 14578 critical pairs
      #|253 basis elements and 14577 critical pairs
      #|253 basis elements and 14576 critical pairs
      #|253 basis elements and 14575 critical pairs
      #|253 basis elements and 14574 critical pairs
      #|253 basis elements and 14573 critical pairs
      #|253 basis elements and 14572 critical pairs
      #|253 basis elements and 14571 critical pairs
      #|253 basis elements and 14570 critical pairs
      #|253 basis elements and 14569 critical pairs
      #|253 basis elements and 14568 critical pairs
      #|253 basis elements and 14567 critical pairs
      #|253 basis elements and 14566 critical pairs
      #|253 basis elements and 14565 critical pairs
      #|253 basis elements and 14564 critical pairs
      #|253 basis elements and 14563 critical pairs
      #|253 basis elements and 14562 critical pairs
      #|253 basis elements and 14561 critical pairs
      #|253 basis elements and 14560 critical pairs
      #|253 basis elements and 14559 critical pairs
      #|253 basis elements and 14558 critical pairs
      #|253 basis elements and 14557 critical pairs
      #|253 basis elements and 14556 critical pairs
      #|253 basis elements and 14555 critical pairs
      #|253 basis elements and 14554 critical pairs
      #|253 basis elements and 14553 critical pairs
      #|253 basis elements and 14552 critical pairs
      #|253 basis elements and 14551 critical pairs
      #|253 basis elements and 14550 critical pairs
      #|253 basis elements and 14549 critical pairs
      #|253 basis elements and 14548 critical pairs
      #|253 basis elements and 14547 critical pairs
      #|253 basis elements and 14546 critical pairs
      #|253 basis elements and 14545 critical pairs
      #|253 basis elements and 14544 critical pairs
      #|253 basis elements and 14543 critical pairs
      #|253 basis elements and 14542 critical pairs
      #|253 basis elements and 14541 critical pairs
      #|253 basis elements and 14540 critical pairs
      #|253 basis elements and 14539 critical pairs
      #|253 basis elements and 14538 critical pairs
      #|253 basis elements and 14537 critical pairs
      #|253 basis elements and 14536 critical pairs
      #|253 basis elements and 14535 critical pairs
      #|253 basis elements and 14534 critical pairs
      #|253 basis elements and 14533 critical pairs
      #|253 basis elements and 14532 critical pairs
      #|253 basis elements and 14531 critical pairs
      #|253 basis elements and 14530 critical pairs
      #|253 basis elements and 14529 critical pairs
      #|253 basis elements and 14528 critical pairs
      #|253 basis elements and 14527 critical pairs
      #|253 basis elements and 14526 critical pairs
      #|253 basis elements and 14525 critical pairs
      #|253 basis elements and 14524 critical pairs
      #|253 basis elements and 14523 critical pairs
      #|253 basis elements and 14522 critical pairs
      #|253 basis elements and 14521 critical pairs
      #|253 basis elements and 14520 critical pairs
      #|253 basis elements and 14519 critical pairs
      #|253 basis elements and 14518 critical pairs
      #|253 basis elements and 14517 critical pairs
      #|253 basis elements and 14516 critical pairs
      #|253 basis elements and 14515 critical pairs
      #|253 basis elements and 14514 critical pairs
      #|253 basis elements and 14513 critical pairs
      #|253 basis elements and 14512 critical pairs
      #|253 basis elements and 14511 critical pairs
      #|253 basis elements and 14510 critical pairs
      #|253 basis elements and 14509 critical pairs
      #|253 basis elements and 14508 critical pairs
      #|253 basis elements and 14507 critical pairs
      #|253 basis elements and 14506 critical pairs
      #|253 basis elements and 14505 critical pairs
      #|253 basis elements and 14504 critical pairs
      #|253 basis elements and 14503 critical pairs
      #|253 basis elements and 14502 critical pairs
      #|253 basis elements and 14501 critical pairs
      #|253 basis elements and 14500 critical pairs
      #|253 basis elements and 14499 critical pairs
      #|253 basis elements and 14498 critical pairs
      #|253 basis elements and 14497 critical pairs
      #|253 basis elements and 14496 critical pairs
      #|253 basis elements and 14495 critical pairs
      #|253 basis elements and 14494 critical pairs
      #|253 basis elements and 14493 critical pairs
      #|253 basis elements and 14492 critical pairs
      #|253 basis elements and 14491 critical pairs
      #|253 basis elements and 14490 critical pairs
      #|253 basis elements and 14489 critical pairs
      #|253 basis elements and 14488 critical pairs
      #|253 basis elements and 14487 critical pairs
      #|253 basis elements and 14486 critical pairs
      #|253 basis elements and 14485 critical pairs
      #|253 basis elements and 14484 critical pairs
      #|253 basis elements and 14483 critical pairs
      #|253 basis elements and 14482 critical pairs
      #|253 basis elements and 14481 critical pairs
      #|253 basis elements and 14480 critical pairs
      #|253 basis elements and 14479 critical pairs
      #|253 basis elements and 14478 critical pairs
      #|253 basis elements and 14477 critical pairs
      #|253 basis elements and 14476 critical pairs
      #|253 basis elements and 14475 critical pairs
      #|253 basis elements and 14474 critical pairs
      #|253 basis elements and 14473 critical pairs
      #|253 basis elements and 14472 critical pairs
      #|253 basis elements and 14471 critical pairs
      #|253 basis elements and 14470 critical pairs
      #|253 basis elements and 14469 critical pairs
      #|253 basis elements and 14468 critical pairs
      #|253 basis elements and 14467 critical pairs
      #|253 basis elements and 14466 critical pairs
      #|253 basis elements and 14465 critical pairs
      #|253 basis elements and 14464 critical pairs
      #|253 basis elements and 14463 critical pairs
      #|253 basis elements and 14462 critical pairs
      #|253 basis elements and 14461 critical pairs
      #|253 basis elements and 14460 critical pairs
      #|253 basis elements and 14459 critical pairs
      #|253 basis elements and 14458 critical pairs
      #|253 basis elements and 14457 critical pairs
      #|253 basis elements and 14456 critical pairs
      #|253 basis elements and 14455 critical pairs
      #|253 basis elements and 14454 critical pairs
      #|253 basis elements and 14453 critical pairs
      #|253 basis elements and 14452 critical pairs
      #|253 basis elements and 14451 critical pairs
      #|253 basis elements and 14450 critical pairs
      #|253 basis elements and 14449 critical pairs
      #|253 basis elements and 14448 critical pairs
      #|253 basis elements and 14447 critical pairs
      #|253 basis elements and 14446 critical pairs
      #|253 basis elements and 14445 critical pairs
      #|253 basis elements and 14444 critical pairs
      #|253 basis elements and 14443 critical pairs
      #|253 basis elements and 14442 critical pairs
      #|253 basis elements and 14441 critical pairs
      #|253 basis elements and 14440 critical pairs
      #|253 basis elements and 14439 critical pairs
      #|253 basis elements and 14438 critical pairs
      #|253 basis elements and 14437 critical pairs
      #|253 basis elements and 14436 critical pairs
      #|253 basis elements and 14435 critical pairs
      #|253 basis elements and 14434 critical pairs
      #|253 basis elements and 14433 critical pairs
      #|253 basis elements and 14432 critical pairs
      #|253 basis elements and 14431 critical pairs
      #|253 basis elements and 14430 critical pairs
      #|253 basis elements and 14429 critical pairs
      #|253 basis elements and 14428 critical pairs
      #|253 basis elements and 14427 critical pairs
      #|253 basis elements and 14426 critical pairs
      #|253 basis elements and 14425 critical pairs
      #|253 basis elements and 14424 critical pairs
      #|253 basis elements and 14423 critical pairs
      #|253 basis elements and 14422 critical pairs
      #|253 basis elements and 14421 critical pairs
      #|253 basis elements and 14420 critical pairs
      #|253 basis elements and 14419 critical pairs
      #|253 basis elements and 14418 critical pairs
      #|253 basis elements and 14417 critical pairs
      #|253 basis elements and 14416 critical pairs
      #|253 basis elements and 14415 critical pairs
      #|253 basis elements and 14414 critical pairs
      #|253 basis elements and 14413 critical pairs
      #|253 basis elements and 14412 critical pairs
      #|253 basis elements and 14411 critical pairs
      #|253 basis elements and 14410 critical pairs
      #|253 basis elements and 14409 critical pairs
      #|253 basis elements and 14408 critical pairs
      #|253 basis elements and 14407 critical pairs
      #|253 basis elements and 14406 critical pairs
      #|253 basis elements and 14405 critical pairs
      #|253 basis elements and 14404 critical pairs
      #|253 basis elements and 14403 critical pairs
      #|253 basis elements and 14402 critical pairs
      #|253 basis elements and 14401 critical pairs
      #|253 basis elements and 14400 critical pairs
      #|253 basis elements and 14399 critical pairs
      #|253 basis elements and 14398 critical pairs
      #|253 basis elements and 14397 critical pairs
      #|253 basis elements and 14396 critical pairs
      #|253 basis elements and 14395 critical pairs
      #|253 basis elements and 14394 critical pairs
      #|253 basis elements and 14393 critical pairs
      #|253 basis elements and 14392 critical pairs
      #|253 basis elements and 14391 critical pairs
      #|253 basis elements and 14390 critical pairs
      #|253 basis elements and 14389 critical pairs
      #|253 basis elements and 14388 critical pairs
      #|253 basis elements and 14387 critical pairs
      #|253 basis elements and 14386 critical pairs
      #|253 basis elements and 14385 critical pairs
      #|253 basis elements and 14384 critical pairs
      #|253 basis elements and 14383 critical pairs
      #|253 basis elements and 14382 critical pairs
      #|253 basis elements and 14381 critical pairs
      #|253 basis elements and 14380 critical pairs
      #|253 basis elements and 14379 critical pairs
      #|253 basis elements and 14378 critical pairs
      #|253 basis elements and 14377 critical pairs
      #|253 basis elements and 14376 critical pairs
      #|253 basis elements and 14375 critical pairs
      #|253 basis elements and 14374 critical pairs
      #|253 basis elements and 14373 critical pairs
      #|253 basis elements and 14372 critical pairs
      #|253 basis elements and 14371 critical pairs
      #|253 basis elements and 14370 critical pairs
      #|253 basis elements and 14369 critical pairs
      #|253 basis elements and 14368 critical pairs
      #|253 basis elements and 14367 critical pairs
      #|253 basis elements and 14366 critical pairs
      #|253 basis elements and 14365 critical pairs
      #|253 basis elements and 14364 critical pairs
      #|253 basis elements and 14363 critical pairs
      #|253 basis elements and 14362 critical pairs
      #|253 basis elements and 14361 critical pairs
      #|253 basis elements and 14360 critical pairs
      #|253 basis elements and 14359 critical pairs
      #|253 basis elements and 14358 critical pairs
      #|253 basis elements and 14357 critical pairs
      #|253 basis elements and 14356 critical pairs
      #|253 basis elements and 14355 critical pairs
      #|253 basis elements and 14354 critical pairs
      #|253 basis elements and 14353 critical pairs
      #|253 basis elements and 14352 critical pairs
      #|253 basis elements and 14351 critical pairs
      #|253 basis elements and 14350 critical pairs
      #|253 basis elements and 14349 critical pairs
      #|253 basis elements and 14348 critical pairs
      #|253 basis elements and 14347 critical pairs
      #|253 basis elements and 14346 critical pairs
      #|253 basis elements and 14345 critical pairs
      #|253 basis elements and 14344 critical pairs
      #|253 basis elements and 14343 critical pairs
      #|253 basis elements and 14342 critical pairs
      #|253 basis elements and 14341 critical pairs
      #|253 basis elements and 14340 critical pairs
      #|253 basis elements and 14339 critical pairs
      #|253 basis elements and 14338 critical pairs
      #|253 basis elements and 14337 critical pairs
      #|253 basis elements and 14336 critical pairs
      #|253 basis elements and 14335 critical pairs
      #|253 basis elements and 14334 critical pairs
      #|253 basis elements and 14333 critical pairs
      #|253 basis elements and 14332 critical pairs
      #|253 basis elements and 14331 critical pairs
      #|253 basis elements and 14330 critical pairs
      #|253 basis elements and 14329 critical pairs
      #|253 basis elements and 14328 critical pairs
      #|253 basis elements and 14327 critical pairs
      #|253 basis elements and 14326 critical pairs
      #|253 basis elements and 14325 critical pairs
      #|253 basis elements and 14324 critical pairs
      #|253 basis elements and 14323 critical pairs
      #|253 basis elements and 14322 critical pairs
      #|253 basis elements and 14321 critical pairs
      #|253 basis elements and 14320 critical pairs
      #|253 basis elements and 14319 critical pairs
      #|253 basis elements and 14318 critical pairs
      #|253 basis elements and 14317 critical pairs
      #|253 basis elements and 14316 critical pairs
      #|253 basis elements and 14315 critical pairs
      #|253 basis elements and 14314 critical pairs
      #|253 basis elements and 14313 critical pairs
      #|253 basis elements and 14312 critical pairs
      #|253 basis elements and 14311 critical pairs
      #|253 basis elements and 14310 critical pairs
      #|253 basis elements and 14309 critical pairs
      #|253 basis elements and 14308 critical pairs
      #|253 basis elements and 14307 critical pairs
      #|253 basis elements and 14306 critical pairs
      #|253 basis elements and 14305 critical pairs
      #|253 basis elements and 14304 critical pairs
      #|253 basis elements and 14303 critical pairs
      #|253 basis elements and 14302 critical pairs
      #|253 basis elements and 14301 critical pairs
      #|253 basis elements and 14300 critical pairs
      #|253 basis elements and 14299 critical pairs
      #|253 basis elements and 14298 critical pairs
      #|253 basis elements and 14297 critical pairs
      #|253 basis elements and 14296 critical pairs
      #|253 basis elements and 14295 critical pairs
      #|253 basis elements and 14294 critical pairs
      #|253 basis elements and 14293 critical pairs
      #|253 basis elements and 14292 critical pairs
      #|253 basis elements and 14291 critical pairs
      #|253 basis elements and 14290 critical pairs
      #|253 basis elements and 14289 critical pairs
      #|253 basis elements and 14288 critical pairs
      #|253 basis elements and 14287 critical pairs
      #|253 basis elements and 14286 critical pairs
      #|253 basis elements and 14285 critical pairs
      #|253 basis elements and 14284 critical pairs
      #|253 basis elements and 14283 critical pairs
      #|253 basis elements and 14282 critical pairs
      #|253 basis elements and 14281 critical pairs
      #|253 basis elements and 14280 critical pairs
      #|253 basis elements and 14279 critical pairs
      #|253 basis elements and 14278 critical pairs
      #|253 basis elements and 14277 critical pairs
      #|253 basis elements and 14276 critical pairs
      #|253 basis elements and 14275 critical pairs
      #|253 basis elements and 14274 critical pairs
      #|253 basis elements and 14273 critical pairs
      #|253 basis elements and 14272 critical pairs
      #|253 basis elements and 14271 critical pairs
      #|253 basis elements and 14270 critical pairs
      #|253 basis elements and 14269 critical pairs
      #|253 basis elements and 14268 critical pairs
      #|253 basis elements and 14267 critical pairs
      #|253 basis elements and 14266 critical pairs
      #|253 basis elements and 14265 critical pairs
      #|253 basis elements and 14264 critical pairs
      #|253 basis elements and 14263 critical pairs
      #|253 basis elements and 14262 critical pairs
      #|253 basis elements and 14261 critical pairs
      #|253 basis elements and 14260 critical pairs
      #|253 basis elements and 14259 critical pairs
      #|253 basis elements and 14258 critical pairs
      #|253 basis elements and 14257 critical pairs
      #|253 basis elements and 14256 critical pairs
      #|253 basis elements and 14255 critical pairs
      #|253 basis elements and 14254 critical pairs
      #|253 basis elements and 14253 critical pairs
      #|253 basis elements and 14252 critical pairs
      #|253 basis elements and 14251 critical pairs
      #|253 basis elements and 14250 critical pairs
      #|253 basis elements and 14249 critical pairs
      #|253 basis elements and 14248 critical pairs
      #|253 basis elements and 14247 critical pairs
      #|253 basis elements and 14246 critical pairs
      #|253 basis elements and 14245 critical pairs
      #|253 basis elements and 14244 critical pairs
      #|253 basis elements and 14243 critical pairs
      #|253 basis elements and 14242 critical pairs
      #|253 basis elements and 14241 critical pairs
      #|253 basis elements and 14240 critical pairs
      #|253 basis elements and 14239 critical pairs
      #|253 basis elements and 14238 critical pairs
      #|253 basis elements and 14237 critical pairs
      #|253 basis elements and 14236 critical pairs
      #|253 basis elements and 14235 critical pairs
      #|253 basis elements and 14234 critical pairs
      #|253 basis elements and 14233 critical pairs
      #|253 basis elements and 14232 critical pairs
      #|253 basis elements and 14231 critical pairs
      #|253 basis elements and 14230 critical pairs
      #|253 basis elements and 14229 critical pairs
      #|253 basis elements and 14228 critical pairs
      #|253 basis elements and 14227 critical pairs
      #|253 basis elements and 14226 critical pairs
      #|253 basis elements and 14225 critical pairs
      #|253 basis elements and 14224 critical pairs
      #|253 basis elements and 14223 critical pairs
      #|253 basis elements and 14222 critical pairs
      #|253 basis elements and 14221 critical pairs
      #|253 basis elements and 14220 critical pairs
      #|253 basis elements and 14219 critical pairs
      #|253 basis elements and 14218 critical pairs
      #|253 basis elements and 14217 critical pairs
      #|253 basis elements and 14216 critical pairs
      #|253 basis elements and 14215 critical pairs
      #|253 basis elements and 14214 critical pairs
      #|253 basis elements and 14213 critical pairs
      #|253 basis elements and 14212 critical pairs
      #|253 basis elements and 14211 critical pairs
      #|253 basis elements and 14210 critical pairs
      #|253 basis elements and 14209 critical pairs
      #|253 basis elements and 14208 critical pairs
      #|253 basis elements and 14207 critical pairs
      #|253 basis elements and 14206 critical pairs
      #|253 basis elements and 14205 critical pairs
      #|253 basis elements and 14204 critical pairs
      #|253 basis elements and 14203 critical pairs
      #|253 basis elements and 14202 critical pairs
      #|253 basis elements and 14201 critical pairs
      #|253 basis elements and 14200 critical pairs
      #|253 basis elements and 14199 critical pairs
      #|253 basis elements and 14198 critical pairs
      #|253 basis elements and 14197 critical pairs
      #|253 basis elements and 14196 critical pairs
      #|253 basis elements and 14195 critical pairs
      #|253 basis elements and 14194 critical pairs
      #|253 basis elements and 14193 critical pairs
      #|253 basis elements and 14192 critical pairs
      #|253 basis elements and 14191 critical pairs
      #|253 basis elements and 14190 critical pairs
      #|253 basis elements and 14189 critical pairs
      #|253 basis elements and 14188 critical pairs
      #|253 basis elements and 14187 critical pairs
      #|253 basis elements and 14186 critical pairs
      #|253 basis elements and 14185 critical pairs
      #|253 basis elements and 14184 critical pairs
      #|253 basis elements and 14183 critical pairs
      #|253 basis elements and 14182 critical pairs
      #|253 basis elements and 14181 critical pairs
      #|253 basis elements and 14180 critical pairs
      #|253 basis elements and 14179 critical pairs
      #|253 basis elements and 14178 critical pairs
      #|253 basis elements and 14177 critical pairs
      #|253 basis elements and 14176 critical pairs
      #|253 basis elements and 14175 critical pairs
      #|253 basis elements and 14174 critical pairs
      #|253 basis elements and 14173 critical pairs
      #|253 basis elements and 14172 critical pairs
      #|253 basis elements and 14171 critical pairs
      #|254 basis elements and 14327 critical pairs
      #|254 basis elements and 14326 critical pairs
      #|255 basis elements and 14455 critical pairs
      #|255 basis elements and 14454 critical pairs
      #|255 basis elements and 14453 critical pairs
      #|255 basis elements and 14452 critical pairs
      #|255 basis elements and 14451 critical pairs
      #|255 basis elements and 14450 critical pairs
      #|255 basis elements and 14449 critical pairs
      #|255 basis elements and 14448 critical pairs
      #|255 basis elements and 14447 critical pairs
      #|256 basis elements and 14562 critical pairs
      #|256 basis elements and 14561 critical pairs
      #|256 basis elements and 14560 critical pairs
      #|257 basis elements and 14667 critical pairs
      #|257 basis elements and 14666 critical pairs
      #|257 basis elements and 14665 critical pairs
      #|257 basis elements and 14664 critical pairs
      #|258 basis elements and 14793 critical pairs
      #|259 basis elements and 14872 critical pairs
      #|259 basis elements and 14871 critical pairs
      #|259 basis elements and 14870 critical pairs
      #|259 basis elements and 14869 critical pairs
      #|259 basis elements and 14868 critical pairs
      #|259 basis elements and 14867 critical pairs
      #|259 basis elements and 14866 critical pairs
      #|259 basis elements and 14865 critical pairs
      #|259 basis elements and 14864 critical pairs
      #|259 basis elements and 14863 critical pairs
      #|259 basis elements and 14862 critical pairs
      #|259 basis elements and 14861 critical pairs
      #|259 basis elements and 14860 critical pairs
      #|259 basis elements and 14859 critical pairs
      #|259 basis elements and 14858 critical pairs
      #|259 basis elements and 14857 critical pairs
      #|259 basis elements and 14856 critical pairs
      #|259 basis elements and 14855 critical pairs
      #|259 basis elements and 14854 critical pairs
      #|259 basis elements and 14853 critical pairs
      #|259 basis elements and 14852 critical pairs
      #|259 basis elements and 14851 critical pairs
      #|259 basis elements and 14850 critical pairs
      #|259 basis elements and 14849 critical pairs
      #|259 basis elements and 14848 critical pairs
      #|259 basis elements and 14847 critical pairs
      #|259 basis elements and 14846 critical pairs
      #|259 basis elements and 14845 critical pairs
      #|259 basis elements and 14844 critical pairs
      #|260 basis elements and 15021 critical pairs
      #|260 basis elements and 15020 critical pairs
      #|261 basis elements and 15192 critical pairs
      #|261 basis elements and 15191 critical pairs
      #|261 basis elements and 15190 critical pairs
      #|261 basis elements and 15189 critical pairs
      #|261 basis elements and 15188 critical pairs
      #|261 basis elements and 15187 critical pairs
      #|261 basis elements and 15186 critical pairs
      #|261 basis elements and 15185 critical pairs
      #|261 basis elements and 15184 critical pairs
      #|261 basis elements and 15183 critical pairs
      #|261 basis elements and 15182 critical pairs
      #|261 basis elements and 15181 critical pairs
      #|261 basis elements and 15180 critical pairs
      #|261 basis elements and 15179 critical pairs
      #|261 basis elements and 15178 critical pairs
      #|261 basis elements and 15177 critical pairs
      #|261 basis elements and 15176 critical pairs
      #|261 basis elements and 15175 critical pairs
      #|261 basis elements and 15174 critical pairs
      #|261 basis elements and 15173 critical pairs
      #|261 basis elements and 15172 critical pairs
      #|261 basis elements and 15171 critical pairs
      #|261 basis elements and 15170 critical pairs
      #|261 basis elements and 15169 critical pairs
      #|261 basis elements and 15168 critical pairs
      #|261 basis elements and 15167 critical pairs
      #|261 basis elements and 15166 critical pairs
      #|261 basis elements and 15165 critical pairs
      #|261 basis elements and 15164 critical pairs
      #|261 basis elements and 15163 critical pairs
      #|261 basis elements and 15162 critical pairs
      #|261 basis elements and 15161 critical pairs
      #|261 basis elements and 15160 critical pairs
      #|261 basis elements and 15159 critical pairs
      #|261 basis elements and 15158 critical pairs
      #|261 basis elements and 15157 critical pairs
      #|261 basis elements and 15156 critical pairs
      #|261 basis elements and 15155 critical pairs
      #|261 basis elements and 15154 critical pairs
      #|261 basis elements and 15153 critical pairs
      #|261 basis elements and 15152 critical pairs
      #|261 basis elements and 15151 critical pairs
      #|261 basis elements and 15150 critical pairs
      #|261 basis elements and 15149 critical pairs
      #|261 basis elements and 15148 critical pairs
      #|261 basis elements and 15147 critical pairs
      #|261 basis elements and 15146 critical pairs
      #|261 basis elements and 15145 critical pairs
      #|261 basis elements and 15144 critical pairs
      #|261 basis elements and 15143 critical pairs
      #|261 basis elements and 15142 critical pairs
      #|261 basis elements and 15141 critical pairs
      #|261 basis elements and 15140 critical pairs
      #|261 basis elements and 15139 critical pairs
      #|261 basis elements and 15138 critical pairs
      #|261 basis elements and 15137 critical pairs
      #|261 basis elements and 15136 critical pairs
      #|261 basis elements and 15135 critical pairs
      #|261 basis elements and 15134 critical pairs
      #|261 basis elements and 15133 critical pairs
      #|261 basis elements and 15132 critical pairs
      #|261 basis elements and 15131 critical pairs
      #|261 basis elements and 15130 critical pairs
      #|261 basis elements and 15129 critical pairs
      #|261 basis elements and 15128 critical pairs
      #|261 basis elements and 15127 critical pairs
      #|261 basis elements and 15126 critical pairs
      #|261 basis elements and 15125 critical pairs
      #|261 basis elements and 15124 critical pairs
      #|261 basis elements and 15123 critical pairs
      #|261 basis elements and 15122 critical pairs
      #|261 basis elements and 15121 critical pairs
      #|261 basis elements and 15120 critical pairs
      #|261 basis elements and 15119 critical pairs
      #|261 basis elements and 15118 critical pairs
      #|261 basis elements and 15117 critical pairs
      #|261 basis elements and 15116 critical pairs
      #|261 basis elements and 15115 critical pairs
      #|261 basis elements and 15114 critical pairs
      #|261 basis elements and 15113 critical pairs
      #|261 basis elements and 15112 critical pairs
      #|261 basis elements and 15111 critical pairs
      #|261 basis elements and 15110 critical pairs
      #|261 basis elements and 15109 critical pairs
      #|261 basis elements and 15108 critical pairs
      #|261 basis elements and 15107 critical pairs
      #|261 basis elements and 15106 critical pairs
      #|261 basis elements and 15105 critical pairs
      #|261 basis elements and 15104 critical pairs
      #|261 basis elements and 15103 critical pairs
      #|261 basis elements and 15102 critical pairs
      #|261 basis elements and 15101 critical pairs
      #|261 basis elements and 15100 critical pairs
      #|261 basis elements and 15099 critical pairs
      #|261 basis elements and 15098 critical pairs
      #|261 basis elements and 15097 critical pairs
      #|261 basis elements and 15096 critical pairs
      #|261 basis elements and 15095 critical pairs
      #|261 basis elements and 15094 critical pairs
      #|261 basis elements and 15093 critical pairs
      #|261 basis elements and 15092 critical pairs
      #|261 basis elements and 15091 critical pairs
      #|261 basis elements and 15090 critical pairs
      #|261 basis elements and 15089 critical pairs
      #|261 basis elements and 15088 critical pairs
      #|261 basis elements and 15087 critical pairs
      #|261 basis elements and 15086 critical pairs
      #|261 basis elements and 15085 critical pairs
      #|261 basis elements and 15084 critical pairs
      #|261 basis elements and 15083 critical pairs
      #|261 basis elements and 15082 critical pairs
      #|261 basis elements and 15081 critical pairs
      #|261 basis elements and 15080 critical pairs
      #|261 basis elements and 15079 critical pairs
      #|261 basis elements and 15078 critical pairs
      #|261 basis elements and 15077 critical pairs
      #|261 basis elements and 15076 critical pairs
      #|261 basis elements and 15075 critical pairs
      #|261 basis elements and 15074 critical pairs
      #|261 basis elements and 15073 critical pairs
      #|261 basis elements and 15072 critical pairs
      #|261 basis elements and 15071 critical pairs
      #|261 basis elements and 15070 critical pairs
      #|261 basis elements and 15069 critical pairs
      #|261 basis elements and 15068 critical pairs
      #|261 basis elements and 15067 critical pairs
      #|261 basis elements and 15066 critical pairs
      #|261 basis elements and 15065 critical pairs
      #|261 basis elements and 15064 critical pairs
      #|261 basis elements and 15063 critical pairs
      #|261 basis elements and 15062 critical pairs
      #|261 basis elements and 15061 critical pairs
      #|261 basis elements and 15060 critical pairs
      #|261 basis elements and 15059 critical pairs
      #|261 basis elements and 15058 critical pairs
      #|261 basis elements and 15057 critical pairs
      #|261 basis elements and 15056 critical pairs
      #|261 basis elements and 15055 critical pairs
      #|261 basis elements and 15054 critical pairs
      #|261 basis elements and 15053 critical pairs
      #|261 basis elements and 15052 critical pairs
      #|261 basis elements and 15051 critical pairs
      #|261 basis elements and 15050 critical pairs
      #|261 basis elements and 15049 critical pairs
      #|261 basis elements and 15048 critical pairs
      #|261 basis elements and 15047 critical pairs
      #|261 basis elements and 15046 critical pairs
      #|261 basis elements and 15045 critical pairs
      #|261 basis elements and 15044 critical pairs
      #|261 basis elements and 15043 critical pairs
      #|261 basis elements and 15042 critical pairs
      #|261 basis elements and 15041 critical pairs
      #|261 basis elements and 15040 critical pairs
      #|261 basis elements and 15039 critical pairs
      #|261 basis elements and 15038 critical pairs
      #|261 basis elements and 15037 critical pairs
      #|261 basis elements and 15036 critical pairs
      #|261 basis elements and 15035 critical pairs
      #|261 basis elements and 15034 critical pairs
      #|261 basis elements and 15033 critical pairs
      #|261 basis elements and 15032 critical pairs
      #|262 basis elements and 15158 critical pairs
      #|262 basis elements and 15157 critical pairs
      #|262 basis elements and 15156 critical pairs
      #|262 basis elements and 15155 critical pairs
      #|262 basis elements and 15154 critical pairs
      #|262 basis elements and 15153 critical pairs
      #|262 basis elements and 15152 critical pairs
      #|262 basis elements and 15151 critical pairs
      #|262 basis elements and 15150 critical pairs
      #|262 basis elements and 15149 critical pairs
      #|262 basis elements and 15148 critical pairs
      #|262 basis elements and 15147 critical pairs
      #|262 basis elements and 15146 critical pairs
      #|262 basis elements and 15145 critical pairs
      #|262 basis elements and 15144 critical pairs
      #|262 basis elements and 15143 critical pairs
      #|262 basis elements and 15142 critical pairs
      #|262 basis elements and 15141 critical pairs
      #|262 basis elements and 15140 critical pairs
      #|262 basis elements and 15139 critical pairs
      #|262 basis elements and 15138 critical pairs
      #|262 basis elements and 15137 critical pairs
      #|262 basis elements and 15136 critical pairs
      #|262 basis elements and 15135 critical pairs
      #|262 basis elements and 15134 critical pairs
      #|262 basis elements and 15133 critical pairs
      #|262 basis elements and 15132 critical pairs
      #|262 basis elements and 15131 critical pairs
      #|262 basis elements and 15130 critical pairs
      #|262 basis elements and 15129 critical pairs
      #|262 basis elements and 15128 critical pairs
      #|262 basis elements and 15127 critical pairs
      #|262 basis elements and 15126 critical pairs
      #|262 basis elements and 15125 critical pairs
      #|262 basis elements and 15124 critical pairs
      #|262 basis elements and 15123 critical pairs
      #|262 basis elements and 15122 critical pairs
      #|262 basis elements and 15121 critical pairs
      #|262 basis elements and 15120 critical pairs
      #|262 basis elements and 15119 critical pairs
      #|262 basis elements and 15118 critical pairs
      #|262 basis elements and 15117 critical pairs
      #|262 basis elements and 15116 critical pairs
      #|262 basis elements and 15115 critical pairs
      #|262 basis elements and 15114 critical pairs
      #|262 basis elements and 15113 critical pairs
      #|262 basis elements and 15112 critical pairs
      #|262 basis elements and 15111 critical pairs
      #|262 basis elements and 15110 critical pairs
      #|262 basis elements and 15109 critical pairs
      #|262 basis elements and 15108 critical pairs
      #|262 basis elements and 15107 critical pairs
      #|262 basis elements and 15106 critical pairs
      #|262 basis elements and 15105 critical pairs
      #|262 basis elements and 15104 critical pairs
      #|262 basis elements and 15103 critical pairs
      #|262 basis elements and 15102 critical pairs
      #|262 basis elements and 15101 critical pairs
      #|262 basis elements and 15100 critical pairs
      #|262 basis elements and 15099 critical pairs
      #|262 basis elements and 15098 critical pairs
      #|262 basis elements and 15097 critical pairs
      #|262 basis elements and 15096 critical pairs
      #|262 basis elements and 15095 critical pairs
      #|262 basis elements and 15094 critical pairs
      #|262 basis elements and 15093 critical pairs
      #|262 basis elements and 15092 critical pairs
      #|262 basis elements and 15091 critical pairs
      #|262 basis elements and 15090 critical pairs
      #|262 basis elements and 15089 critical pairs
      #|262 basis elements and 15088 critical pairs
      #|262 basis elements and 15087 critical pairs
      #|262 basis elements and 15086 critical pairs
      #|262 basis elements and 15085 critical pairs
      #|262 basis elements and 15084 critical pairs
      #|262 basis elements and 15083 critical pairs
      #|262 basis elements and 15082 critical pairs
      #|262 basis elements and 15081 critical pairs
      #|262 basis elements and 15080 critical pairs
      #|262 basis elements and 15079 critical pairs
      #|262 basis elements and 15078 critical pairs
      #|262 basis elements and 15077 critical pairs
      #|262 basis elements and 15076 critical pairs
      #|262 basis elements and 15075 critical pairs
      #|262 basis elements and 15074 critical pairs
      #|262 basis elements and 15073 critical pairs
      #|262 basis elements and 15072 critical pairs
      #|262 basis elements and 15071 critical pairs
      #|262 basis elements and 15070 critical pairs
      #|262 basis elements and 15069 critical pairs
      #|262 basis elements and 15068 critical pairs
      #|262 basis elements and 15067 critical pairs
      #|262 basis elements and 15066 critical pairs
      #|262 basis elements and 15065 critical pairs
      #|262 basis elements and 15064 critical pairs
      #|262 basis elements and 15063 critical pairs
      #|262 basis elements and 15062 critical pairs
      #|262 basis elements and 15061 critical pairs
      #|262 basis elements and 15060 critical pairs
      #|262 basis elements and 15059 critical pairs
      #|262 basis elements and 15058 critical pairs
      #|262 basis elements and 15057 critical pairs
      #|262 basis elements and 15056 critical pairs
      #|262 basis elements and 15055 critical pairs
      #|262 basis elements and 15054 critical pairs
      #|262 basis elements and 15053 critical pairs
      #|262 basis elements and 15052 critical pairs
      #|262 basis elements and 15051 critical pairs
      #|262 basis elements and 15050 critical pairs
      #|262 basis elements and 15049 critical pairs
      #|262 basis elements and 15048 critical pairs
      #|262 basis elements and 15047 critical pairs
      #|262 basis elements and 15046 critical pairs
      #|262 basis elements and 15045 critical pairs
      #|262 basis elements and 15044 critical pairs
      #|262 basis elements and 15043 critical pairs
      #|262 basis elements and 15042 critical pairs
      #|262 basis elements and 15041 critical pairs
      #|262 basis elements and 15040 critical pairs
      #|262 basis elements and 15039 critical pairs
      #|262 basis elements and 15038 critical pairs
      #|262 basis elements and 15037 critical pairs
      #|262 basis elements and 15036 critical pairs
      #|262 basis elements and 15035 critical pairs
      #|262 basis elements and 15034 critical pairs
      #|262 basis elements and 15033 critical pairs
      #|262 basis elements and 15032 critical pairs
      #|262 basis elements and 15031 critical pairs
      #|262 basis elements and 15030 critical pairs
      #|262 basis elements and 15029 critical pairs
      #|262 basis elements and 15028 critical pairs
      #|262 basis elements and 15027 critical pairs
      #|262 basis elements and 15026 critical pairs
      #|262 basis elements and 15025 critical pairs
      #|262 basis elements and 15024 critical pairs
      #|262 basis elements and 15023 critical pairs
      #|262 basis elements and 15022 critical pairs
      #|262 basis elements and 15021 critical pairs
      #|262 basis elements and 15020 critical pairs
      #|262 basis elements and 15019 critical pairs
      #|262 basis elements and 15018 critical pairs
      #|262 basis elements and 15017 critical pairs
      #|262 basis elements and 15016 critical pairs
      #|262 basis elements and 15015 critical pairs
      #|262 basis elements and 15014 critical pairs
      #|262 basis elements and 15013 critical pairs
      #|262 basis elements and 15012 critical pairs
      #|262 basis elements and 15011 critical pairs
      #|262 basis elements and 15010 critical pairs
      #|262 basis elements and 15009 critical pairs
      #|262 basis elements and 15008 critical pairs
      #|262 basis elements and 15007 critical pairs
      #|262 basis elements and 15006 critical pairs
      #|262 basis elements and 15005 critical pairs
      #|262 basis elements and 15004 critical pairs
      #|262 basis elements and 15003 critical pairs
      #|262 basis elements and 15002 critical pairs
      #|262 basis elements and 15001 critical pairs
      #|262 basis elements and 15000 critical pairs
      #|262 basis elements and 14999 critical pairs
      #|262 basis elements and 14998 critical pairs
      #|262 basis elements and 14997 critical pairs
      #|262 basis elements and 14996 critical pairs
      #|262 basis elements and 14995 critical pairs
      #|262 basis elements and 14994 critical pairs
      #|262 basis elements and 14993 critical pairs
      #|262 basis elements and 14992 critical pairs
      #|262 basis elements and 14991 critical pairs
      #|262 basis elements and 14990 critical pairs
      #|262 basis elements and 14989 critical pairs
      #|262 basis elements and 14988 critical pairs
      #|262 basis elements and 14987 critical pairs
      #|262 basis elements and 14986 critical pairs
      #|262 basis elements and 14985 critical pairs
      #|262 basis elements and 14984 critical pairs
      #|262 basis elements and 14983 critical pairs
      #|262 basis elements and 14982 critical pairs
      #|262 basis elements and 14981 critical pairs
      #|262 basis elements and 14980 critical pairs
      #|262 basis elements and 14979 critical pairs
      #|262 basis elements and 14978 critical pairs
      #|262 basis elements and 14977 critical pairs
      #|262 basis elements and 14976 critical pairs
      #|262 basis elements and 14975 critical pairs
      #|262 basis elements and 14974 critical pairs
      #|262 basis elements and 14973 critical pairs
      #|262 basis elements and 14972 critical pairs
      #|262 basis elements and 14971 critical pairs
      #|262 basis elements and 14970 critical pairs
      #|262 basis elements and 14969 critical pairs
      #|262 basis elements and 14968 critical pairs
      #|262 basis elements and 14967 critical pairs
      #|262 basis elements and 14966 critical pairs
      #|262 basis elements and 14965 critical pairs
      #|262 basis elements and 14964 critical pairs
      #|262 basis elements and 14963 critical pairs
      #|262 basis elements and 14962 critical pairs
      #|262 basis elements and 14961 critical pairs
      #|262 basis elements and 14960 critical pairs
      #|262 basis elements and 14959 critical pairs
      #|262 basis elements and 14958 critical pairs
      #|262 basis elements and 14957 critical pairs
      #|262 basis elements and 14956 critical pairs
      #|262 basis elements and 14955 critical pairs
      #|262 basis elements and 14954 critical pairs
      #|262 basis elements and 14953 critical pairs
      #|262 basis elements and 14952 critical pairs
      #|262 basis elements and 14951 critical pairs
      #|262 basis elements and 14950 critical pairs
      #|262 basis elements and 14949 critical pairs
      #|262 basis elements and 14948 critical pairs
      #|262 basis elements and 14947 critical pairs
      #|262 basis elements and 14946 critical pairs
      #|262 basis elements and 14945 critical pairs
      #|262 basis elements and 14944 critical pairs
      #|262 basis elements and 14943 critical pairs
      #|262 basis elements and 14942 critical pairs
      #|262 basis elements and 14941 critical pairs
      #|262 basis elements and 14940 critical pairs
      #|262 basis elements and 14939 critical pairs
      #|262 basis elements and 14938 critical pairs
      #|262 basis elements and 14937 critical pairs
      #|262 basis elements and 14936 critical pairs
      #|262 basis elements and 14935 critical pairs
      #|262 basis elements and 14934 critical pairs
      #|262 basis elements and 14933 critical pairs
      #|262 basis elements and 14932 critical pairs
      #|262 basis elements and 14931 critical pairs
      #|262 basis elements and 14930 critical pairs
      #|262 basis elements and 14929 critical pairs
      #|262 basis elements and 14928 critical pairs
      #|262 basis elements and 14927 critical pairs
      #|262 basis elements and 14926 critical pairs
      #|262 basis elements and 14925 critical pairs
      #|262 basis elements and 14924 critical pairs
      #|262 basis elements and 14923 critical pairs
      #|262 basis elements and 14922 critical pairs
      #|262 basis elements and 14921 critical pairs
      #|262 basis elements and 14920 critical pairs
      #|262 basis elements and 14919 critical pairs
      #|262 basis elements and 14918 critical pairs
      #|262 basis elements and 14917 critical pairs
      #|262 basis elements and 14916 critical pairs
      #|262 basis elements and 14915 critical pairs
      #|262 basis elements and 14914 critical pairs
      #|262 basis elements and 14913 critical pairs
      #|263 basis elements and 15032 critical pairs
      #|263 basis elements and 15031 critical pairs
      #|263 basis elements and 15030 critical pairs
      #|263 basis elements and 15029 critical pairs
      #|263 basis elements and 15028 critical pairs
      #|263 basis elements and 15027 critical pairs
      #|263 basis elements and 15026 critical pairs
      #|263 basis elements and 15025 critical pairs
      #|263 basis elements and 15024 critical pairs
      #|263 basis elements and 15023 critical pairs
      #|264 basis elements and 15103 critical pairs
      #|264 basis elements and 15102 critical pairs
      #|264 basis elements and 15101 critical pairs
      #|264 basis elements and 15100 critical pairs
      #|264 basis elements and 15099 critical pairs
      #|264 basis elements and 15098 critical pairs
      #|264 basis elements and 15097 critical pairs
      #|264 basis elements and 15096 critical pairs
      #|265 basis elements and 15177 critical pairs
      #|265 basis elements and 15176 critical pairs
      #|265 basis elements and 15175 critical pairs
      #|265 basis elements and 15174 critical pairs
      #|265 basis elements and 15173 critical pairs
      #|265 basis elements and 15172 critical pairs
      #|265 basis elements and 15171 critical pairs
      #|265 basis elements and 15170 critical pairs
      #|265 basis elements and 15169 critical pairs
      #|265 basis elements and 15168 critical pairs
      #|265 basis elements and 15167 critical pairs
      #|266 basis elements and 15272 critical pairs
      #|266 basis elements and 15271 critical pairs
      #|266 basis elements and 15270 critical pairs
      #|267 basis elements and 15409 critical pairs
      #|267 basis elements and 15408 critical pairs
      #|267 basis elements and 15407 critical pairs
      #|267 basis elements and 15406 critical pairs
      #|267 basis elements and 15405 critical pairs
      #|267 basis elements and 15404 critical pairs
      #|267 basis elements and 15403 critical pairs
      #|267 basis elements and 15402 critical pairs
      #|267 basis elements and 15401 critical pairs
      #|267 basis elements and 15400 critical pairs
      #|267 basis elements and 15399 critical pairs
      #|267 basis elements and 15398 critical pairs
      #|267 basis elements and 15397 critical pairs
      #|267 basis elements and 15396 critical pairs
      #|267 basis elements and 15395 critical pairs
      #|267 basis elements and 15394 critical pairs
      #|267 basis elements and 15393 critical pairs
      #|267 basis elements and 15392 critical pairs
      #|267 basis elements and 15391 critical pairs
      #|267 basis elements and 15390 critical pairs
      #|267 basis elements and 15389 critical pairs
      #|267 basis elements and 15388 critical pairs
      #|267 basis elements and 15387 critical pairs
      #|267 basis elements and 15386 critical pairs
      #|267 basis elements and 15385 critical pairs
      #|267 basis elements and 15384 critical pairs
      #|267 basis elements and 15383 critical pairs
      #|267 basis elements and 15382 critical pairs
      #|267 basis elements and 15381 critical pairs
      #|267 basis elements and 15380 critical pairs
      #|267 basis elements and 15379 critical pairs
      #|267 basis elements and 15378 critical pairs
      #|267 basis elements and 15377 critical pairs
      #|267 basis elements and 15376 critical pairs
      #|267 basis elements and 15375 critical pairs
      #|267 basis elements and 15374 critical pairs
      #|267 basis elements and 15373 critical pairs
      #|267 basis elements and 15372 critical pairs
      #|267 basis elements and 15371 critical pairs
      #|267 basis elements and 15370 critical pairs
      #|268 basis elements and 15466 critical pairs
      #|268 basis elements and 15465 critical pairs
      #|268 basis elements and 15464 critical pairs
      #|268 basis elements and 15463 critical pairs
      #|268 basis elements and 15462 critical pairs
      #|268 basis elements and 15461 critical pairs
      #|268 basis elements and 15460 critical pairs
      #|268 basis elements and 15459 critical pairs
      #|268 basis elements and 15458 critical pairs
      #|268 basis elements and 15457 critical pairs
      #|268 basis elements and 15456 critical pairs
      #|268 basis elements and 15455 critical pairs
      #|268 basis elements and 15454 critical pairs
      #|268 basis elements and 15453 critical pairs
      #|268 basis elements and 15452 critical pairs
      #|268 basis elements and 15451 critical pairs
      #|268 basis elements and 15450 critical pairs
      #|268 basis elements and 15449 critical pairs
      #|268 basis elements and 15448 critical pairs
      #|268 basis elements and 15447 critical pairs
      #|268 basis elements and 15446 critical pairs
      #|268 basis elements and 15445 critical pairs
      #|268 basis elements and 15444 critical pairs
      #|268 basis elements and 15443 critical pairs
      #|268 basis elements and 15442 critical pairs
      #|268 basis elements and 15441 critical pairs
      #|268 basis elements and 15440 critical pairs
      #|268 basis elements and 15439 critical pairs
      #|268 basis elements and 15438 critical pairs
      #|268 basis elements and 15437 critical pairs
      #|268 basis elements and 15436 critical pairs
      #|268 basis elements and 15435 critical pairs
      #|268 basis elements and 15434 critical pairs
      #|268 basis elements and 15433 critical pairs
      #|268 basis elements and 15432 critical pairs
      #|268 basis elements and 15431 critical pairs
      #|268 basis elements and 15430 critical pairs
      #|268 basis elements and 15429 critical pairs
      #|268 basis elements and 15428 critical pairs
      #|268 basis elements and 15427 critical pairs
      #|268 basis elements and 15426 critical pairs
      #|268 basis elements and 15425 critical pairs
      #|268 basis elements and 15424 critical pairs
      #|268 basis elements and 15423 critical pairs
      #|268 basis elements and 15422 critical pairs
      #|268 basis elements and 15421 critical pairs
      #|268 basis elements and 15420 critical pairs
      #|268 basis elements and 15419 critical pairs
      #|268 basis elements and 15418 critical pairs
      #|268 basis elements and 15417 critical pairs
      #|268 basis elements and 15416 critical pairs
      #|268 basis elements and 15415 critical pairs
      #|268 basis elements and 15414 critical pairs
      #|268 basis elements and 15413 critical pairs
      #|268 basis elements and 15412 critical pairs
      #|269 basis elements and 15535 critical pairs
      #|269 basis elements and 15534 critical pairs
      #|269 basis elements and 15533 critical pairs
      #|269 basis elements and 15532 critical pairs
      #|270 basis elements and 15686 critical pairs
      #|271 basis elements and 15794 critical pairs
      #|271 basis elements and 15793 critical pairs
      #|271 basis elements and 15792 critical pairs
      #|272 basis elements and 15959 critical pairs
      #|272 basis elements and 15958 critical pairs
      #|273 basis elements and 16099 critical pairs
      #|273 basis elements and 16098 critical pairs
      #|273 basis elements and 16097 critical pairs
      #|273 basis elements and 16096 critical pairs
      #|274 basis elements and 16219 critical pairs
      #|275 basis elements and 16376 critical pairs
      #|275 basis elements and 16375 critical pairs
      #|275 basis elements and 16374 critical pairs
      #|276 basis elements and 16513 critical pairs
      #|277 basis elements and 16659 critical pairs
      #|277 basis elements and 16658 critical pairs
      #|277 basis elements and 16657 critical pairs
      #|277 basis elements and 16656 critical pairs
      #|277 basis elements and 16655 critical pairs
      #|277 basis elements and 16654 critical pairs
      #|277 basis elements and 16653 critical pairs
      #|277 basis elements and 16652 critical pairs
      #|277 basis elements and 16651 critical pairs
      #|277 basis elements and 16650 critical pairs
      #|277 basis elements and 16649 critical pairs
      #|277 basis elements and 16648 critical pairs
      #|277 basis elements and 16647 critical pairs
      #|277 basis elements and 16646 critical pairs
      #|277 basis elements and 16645 critical pairs
      #|277 basis elements and 16644 critical pairs
      #|277 basis elements and 16643 critical pairs
      #|277 basis elements and 16642 critical pairs
      #|277 basis elements and 16641 critical pairs
      #|277 basis elements and 16640 critical pairs
      #|277 basis elements and 16639 critical pairs
      #|277 basis elements and 16638 critical pairs
      #|277 basis elements and 16637 critical pairs
      #|277 basis elements and 16636 critical pairs
      #|277 basis elements and 16635 critical pairs
      #|277 basis elements and 16634 critical pairs
      #|277 basis elements and 16633 critical pairs
      #|278 basis elements and 16760 critical pairs
      #|278 basis elements and 16759 critical pairs
      #|278 basis elements and 16758 critical pairs
      #|278 basis elements and 16757 critical pairs
      #|278 basis elements and 16756 critical pairs
      #|278 basis elements and 16755 critical pairs
      #|278 basis elements and 16754 critical pairs
      #|278 basis elements and 16753 critical pairs
      #|278 basis elements and 16752 critical pairs
      #|278 basis elements and 16751 critical pairs
      #|278 basis elements and 16750 critical pairs
      #|278 basis elements and 16749 critical pairs
      #|278 basis elements and 16748 critical pairs
      #|278 basis elements and 16747 critical pairs
      #|278 basis elements and 16746 critical pairs
      #|278 basis elements and 16745 critical pairs
      #|278 basis elements and 16744 critical pairs
      #|278 basis elements and 16743 critical pairs
      #|279 basis elements and 0 critical pairs
      #|CPU time (user): <t>
      #|1 basis elements and 0 critical pairs
      #|CPU time (user): <t>
      #|1 basis elements and 0 critical pairs
      #|CPU time (user): <t>
      #|1 basis elements and 0 critical pairs
      #|CPU time (user): <t>
      #|1 basis elements and 0 critical pairs
      #|CPU time (user): <t>
      #|1 basis elements and 0 critical pairs
      #|CPU time (user): <t>
      #|3 basis elements and 1 critical pairs
      #|4 basis elements and 0 critical pairs
      #|3 basis elements and 1 critical pairs
      #|4 basis elements and 0 critical pairs
      #|3 basis elements and 1 critical pairs
      #|4 basis elements and 0 critical pairs
      #|CPU time (user): <t>
      #|1 basis elements and 0 critical pairs
      #|CPU time (user): <t>
      #|Warning: inventing type variables
      #|9 basis elements and 5 critical pairs
      #|10 basis elements and 5 critical pairs
      #|11 basis elements and 4 critical pairs
      #|12 basis elements and 3 critical pairs
      #|13 basis elements and 3 critical pairs
      #|13 basis elements and 2 critical pairs
      #|13 basis elements and 1 critical pairs
      #|14 basis elements and 0 critical pairs
      #|CPU time (user): <t>
      #|11 basis elements and 8 critical pairs
      #|12 basis elements and 10 critical pairs
      #|13 basis elements and 12 critical pairs
      #|14 basis elements and 13 critical pairs
      #|14 basis elements and 12 critical pairs
      #|15 basis elements and 0 critical pairs
      #|CPU time (user): <t>
      #|Complex/grobner_examples quotations (42):
      #|  \226\136\128 a : Complex, \226\136\128 b : Complex, \226\136\128 c : Complex, a * pow((x : Complex), 2) + (b * x + c) == Cx(real_of_num(0)) && a * pow((y : Complex), 2) + (b * y + c) == Cx(real_of_num(0)) && !(x == y) \226\134\146 a * (x + y) + b == Cx(real_of_num(0))
      #|  \226\136\128 a : Complex, \226\136\128 b : Complex, \226\136\128 c : Complex, a * pow((x : Complex), 2) + (b * x + c) == Cx(real_of_num(0)) && Cx(real_of_num(2)) * (a * pow((y : Complex), 2)) + (Cx(real_of_num(2)) * (b * y) + Cx(real_of_num(2)) * c) == Cx(real_of_num(0)) && !(x == y) \226\134\146 a * (x + y) + b == Cx(real_of_num(0))
      #|  !((y_1 : Complex) == Cx(real_of_num(2)) * (y_3 : Complex) && (y_2 : Complex) == Cx(real_of_num(2)) * (y_4 : Complex) && y_1 * y_3 == y_2 * y_4 && (pow(y_1, 2) - pow(y_2, 2)) * (z : Complex) == Cx(real_of_num(1)))
      #|  \226\136\128 y_1 : Complex, \226\136\128 y_2 : Complex, \226\136\128 y_3 : Complex, \226\136\128 y_4 : Complex, y_1 == Cx(real_of_num(2)) * y_3 && y_2 == Cx(real_of_num(2)) * y_4 && y_1 * y_3 == y_2 * y_4 \226\134\146 pow(y_1, 2) == pow(y_2, 2)
      #|  !(pow((c : Complex), 2) == pow((a : Complex), 2) + pow((b : Complex), 2) && pow(c, 2) == pow((x0 : Complex), 2) + pow((y0 : Complex) - b, 2) && y0 * (t1 : Complex) == a + x0 && y0 * (t2 : Complex) == a - x0 && (Cx(real_of_num(1)) - t1 * t2) * (t : Complex) == t1 + t2 && (u : Complex) * (b * t - a) == Cx(real_of_num(1)) && (v1 : Complex) * a + ((v2 : Complex) * x0 + (v3 : Complex) * y0) == Cx(real_of_num(1)))
      #|  pow((c : Complex), 2) == pow((a : Complex), 2) + pow((b : Complex), 2) && pow(c, 2) == pow((x0 : Complex), 2) + pow((y0 : Complex) - b, 2) && y0 * (t1 : Complex) == a + x0 && y0 * (t2 : Complex) == a - x0 && (Cx(real_of_num(1)) - t1 * t2) * (t : Complex) == t1 + t2 && (!(a == Cx(real_of_num(0))) || !(x0 == Cx(real_of_num(0))) || !(y0 == Cx(real_of_num(0)))) \226\134\146 b * t == a
      #|  pow((c : Complex), 2) == pow((a : Complex), 2) + pow((b : Complex), 2) && pow(c, 2) == pow((x0 : Complex), 2) + pow((y0 : Complex) - b, 2) && y0 * (t1 : Complex) == a + x0 && y0 * (t2 : Complex) == a - x0 && (Cx(real_of_num(1)) - t1 * t2) * (t : Complex) == t1 + t2 && !(a == Cx(real_of_num(0))) && !(x0 == Cx(real_of_num(0))) && !(y0 == Cx(real_of_num(0))) \226\134\146 b * t == a
      #|  pow((x1 : Complex) - (x0 : Complex), 2) + pow((y1 : Complex) - (y0 : Complex), 2) == pow((x2 : Complex) - x0, 2) + pow((y2 : Complex) - y0, 2) && pow(x2 - x0, 2) + pow(y2 - y0, 2) == pow((x3 : Complex) - x0, 2) + pow((y3 : Complex) - y0, 2) && pow(x1 - (x0' : Complex), 2) + pow(y1 - (y0' : Complex), 2) == pow(x2 - x0', 2) + pow(y2 - y0', 2) && pow(x2 - x0', 2) + pow(y2 - y0', 2) == pow(x3 - x0', 2) + pow(y3 - y0', 2) && (a12 : Complex) * (x1 - x2) + (b12 : Complex) * (y1 - y2) == Cx(real_of_num(1)) && (a13 : Complex) * (x1 - x3) + (b13 : Complex) * (y1 - y3) == Cx(real_of_num(1)) && (a23 : Complex) * (x2 - x3) + (b23 : Complex) * (y2 - y3) == Cx(real_of_num(1)) && !(pow(x1 - x0, 2) + pow(y1 - y0, 2) == Cx(real_of_num(0))) \226\134\146 x0' == x0 && y0' == y0
      #|  !(pow((x1 : Complex) - (x0 : Complex), 2) + pow((y1 : Complex) - (y0 : Complex), 2) == pow((x2 : Complex) - x0, 2) + pow((y2 : Complex) - y0, 2) && pow(x2 - x0, 2) + pow(y2 - y0, 2) == pow((x3 : Complex) - x0, 2) + pow((y3 : Complex) - y0, 2) && pow(x1 - (x0' : Complex), 2) + pow(y1 - (y0' : Complex), 2) == pow(x2 - x0', 2) + pow(y2 - y0', 2) && pow(x2 - x0', 2) + pow(y2 - y0', 2) == pow(x3 - x0', 2) + pow(y3 - y0', 2) && (a12 : Complex) * (x1 - x2) + (b12 : Complex) * (y1 - y2) == Cx(real_of_num(1)) && (a13 : Complex) * (x1 - x3) + (b13 : Complex) * (y1 - y3) == Cx(real_of_num(1)) && (a23 : Complex) * (x2 - x3) + (b23 : Complex) * (y2 - y3) == Cx(real_of_num(1)) && (z : Complex) * (x0' - x0) == Cx(real_of_num(1)) && (z' : Complex) * (y0' - y0) == Cx(real_of_num(1)) && (z'' : Complex) * (pow(x1 - x0, 2) + pow(y1 - y0, 2)) == Cx(real_of_num(1)) && (z''' : Complex) * (pow(x1 - (x09 : Complex), 2) + pow(y1 - (y09 : Complex), 2)) == Cx(real_of_num(1)))
      #|  (pow((x1 : Complex), 2) + (pow((x2 : Complex), 2) + (pow((x3 : Complex), 2) + pow((x4 : Complex), 2)))) * (pow((y1 : Complex), 2) + (pow((y2 : Complex), 2) + (pow((y3 : Complex), 2) + pow((y4 : Complex), 2)))) == pow(x1 * y1 - x2 * y2 - x3 * y3 - x4 * y4, 2) + (pow(x1 * y2 + x2 * y1 + x3 * y4 - x4 * y3, 2) + (pow(x1 * y3 - x2 * y4 + x3 * y1 + x4 * y2, 2) + pow(x1 * y4 + x2 * y3 - x3 * y2 + x4 * y1, 2)))
      #|  (pow((p1 : Complex), 2) + (pow((q1 : Complex), 2) + (pow((r1 : Complex), 2) + (pow((s1 : Complex), 2) + (pow((t1 : Complex), 2) + (pow((u1 : Complex), 2) + (pow((v1 : Complex), 2) + pow((w1 : Complex), 2)))))))) * (pow((p2 : Complex), 2) + (pow((q2 : Complex), 2) + (pow((r2 : Complex), 2) + (pow((s2 : Complex), 2) + (pow((t2 : Complex), 2) + (pow((u2 : Complex), 2) + (pow((v2 : Complex), 2) + pow((w2 : Complex), 2)))))))) == pow(p1 * p2 - q1 * q2 - r1 * r2 - s1 * s2 - t1 * t2 - u1 * u2 - v1 * v2 - w1 * w2, 2) + (pow(p1 * q2 + (q1 * p2 + (r1 * s2 - s1 * r2 + (t1 * u2 - u1 * t2 - v1 * w2 + w1 * v2))), 2) + (pow(p1 * r2 - q1 * s2 + (r1 * p2 + (s1 * q2 + (t1 * v2 + (u1 * w2 - v1 * t2 - w1 * u2)))), 2) + (pow(p1 * s2 + (q1 * r2 - r1 * q2 + (s1 * p2 + (t1 * w2 - u1 * v2 + (v1 * u2 - w1 * t2)))), 2) + (pow(p1 * t2 - q1 * u2 - r1 * v2 - s1 * w2 + (t1 * p2 + (u1 * q2 + (v1 * r2 + w1 * s2))), 2) + (pow(p1 * u2 + (q1 * t2 - r1 * w2 + (s1 * v2 - t1 * q2 + (u1 * p2 - v1 * s2 + w1 * r2))), 2) + (pow(p1 * v2 + (q1 * w2 + (r1 * t2 - s1 * u2 - t1 * r2 + (u1 * s2 + (v1 * p2 - w1 * q2)))), 2) + pow(p1 * w2 - q1 * v2 + (r1 * u2 + (s1 * t2 - t1 * s2 - u1 * r2 + (v1 * q2 + w1 * p2))), 2)))))))
      #|  pow(pow((x1 : Complex), 2) + (pow((x2 : Complex), 2) + (pow((x3 : Complex), 2) + pow((x4 : Complex), 2))), 2) == Cx(real_of_num(1) / real_of_num(6)) * (pow(x1 + x2, 4) + (pow(x1 + x3, 4) + (pow(x1 + x4, 4) + (pow(x2 + x3, 4) + (pow(x2 + x4, 4) + pow(x3 + x4, 4)))))) + Cx(real_of_num(1) / real_of_num(6)) * (pow(x1 - x2, 4) + (pow(x1 - x3, 4) + (pow(x1 - x4, 4) + (pow(x2 - x3, 4) + (pow(x2 - x4, 4) + pow(x3 - x4, 4))))))
      #|  pow(pow((x1 : Complex), 2) + (pow((x2 : Complex), 2) + (pow((x3 : Complex), 2) + pow((x4 : Complex), 2))), 3) == Cx(real_of_num(1) / real_of_num(60)) * (pow(x1 + (x2 + x3), 6) + (pow(x1 + (x2 - x3), 6) + (pow(x1 - x2 + x3, 6) + (pow(x1 - x2 - x3, 6) + (pow(x1 + (x2 + x4), 6) + (pow(x1 + (x2 - x4), 6) + (pow(x1 - x2 + x4, 6) + (pow(x1 - x2 - x4, 6) + (pow(x1 + (x3 + x4), 6) + (pow(x1 + (x3 - x4), 6) + (pow(x1 - x3 + x4, 6) + (pow(x1 - x3 - x4, 6) + (pow(x2 + (x3 + x4), 6) + (pow(x2 + (x3 - x4), 6) + (pow(x2 - x3 + x4, 6) + pow(x2 - x3 - x4, 6)))))))))))))))) + (Cx(real_of_num(1) / real_of_num(30)) * (pow(x1 + x2, 6) + (pow(x1 - x2, 6) + (pow(x1 + x3, 6) + (pow(x1 - x3, 6) + (pow(x1 + x4, 6) + (pow(x1 - x4, 6) + (pow(x2 + x3, 6) + (pow(x2 - x3, 6) + (pow(x2 + x4, 6) + (pow(x2 - x4, 6) + (pow(x3 + x4, 6) + pow(x3 - x4, 6)))))))))))) + Cx(real_of_num(3) / real_of_num(5)) * (pow(x1, 6) + (pow(x2, 6) + (pow(x3, 6) + pow(x4, 6)))))
      #|  \226\136\128 x1 : Complex, \226\136\128 x2 : Complex, \226\136\128 x3 : Complex, \226\136\128 x4 : Complex, pow(pow(x1, 2) + (pow(x2, 2) + (pow(x3, 2) + pow(x4, 2))), 4) == Cx(real_of_num(1) / real_of_num(840)) * (pow(x1 + (x2 + (x3 + x4)), 8) + (pow(x1 + (x2 + (x3 - x4)), 8) + (pow(x1 + (x2 - x3 + x4), 8) + (pow(x1 + (x2 - x3 - x4), 8) + (pow(x1 - x2 + (x3 + x4), 8) + (pow(x1 - x2 + (x3 - x4), 8) + (pow(x1 - x2 - x3 + x4, 8) + pow(x1 - x2 - x3 - x4, 8)))))))) + (Cx(real_of_num(1) / real_of_num(5040)) * (pow(Cx(real_of_num(2)) * x1 + (x2 + x3), 8) + (pow(Cx(real_of_num(2)) * x1 + (x2 - x3), 8) + (pow(Cx(real_of_num(2)) * x1 - x2 + x3, 8) + (pow(Cx(real_of_num(2)) * x1 - x2 - x3, 8) + (pow(Cx(real_of_num(2)) * x1 + (x2 + x4), 8) + (pow(Cx(real_of_num(2)) * x1 + (x2 - x4), 8) + (pow(Cx(real_of_num(2)) * x1 - x2 + x4, 8) + (pow(Cx(real_of_num(2)) * x1 - x2 - x4, 8) + (pow(Cx(real_of_num(2)) * x1 + (x3 + x4), 8) + (pow(Cx(real_of_num(2)) * x1 + (x3 - x4), 8) + (pow(Cx(real_of_num(2)) * x1 - x3 + x4, 8) + (pow(Cx(real_of_num(2)) * x1 - x3 - x4, 8) + (pow(Cx(real_of_num(2)) * x2 + (x3 + x4), 8) + (pow(Cx(real_of_num(2)) * x2 + (x3 - x4), 8) + (pow(Cx(real_of_num(2)) * x2 - x3 + x4, 8) + (pow(Cx(real_of_num(2)) * x2 - x3 - x4, 8) + (pow(x1 + (Cx(real_of_num(2)) * x2 + x3), 8) + (pow(x1 + (Cx(real_of_num(2)) * x2 - x3), 8) + (pow(x1 - Cx(real_of_num(2)) * x2 + x3, 8) + (pow(x1 - Cx(real_of_num(2)) * x2 - x3, 8) + (pow(x1 + (Cx(real_of_num(2)) * x2 + x4), 8) + (pow(x1 + (Cx(real_of_num(2)) * x2 - x4), 8) + (pow(x1 - Cx(real_of_num(2)) * x2 + x4, 8) + (pow(x1 - Cx(real_of_num(2)) * x2 - x4, 8) + (pow(x1 + (Cx(real_of_num(2)) * x3 + x4), 8) + (pow(x1 + (Cx(real_of_num(2)) * x3 - x4), 8) + (pow(x1 - Cx(real_of_num(2)) * x3 + x4, 8) + (pow(x1 - Cx(real_of_num(2)) * x3 - x4, 8) + (pow(x2 + (Cx(real_of_num(2)) * x3 + x4), 8) + (pow(x2 + (Cx(real_of_num(2)) * x3 - x4), 8) + (pow(x2 - Cx(real_of_num(2)) * x3 + x4, 8) + (pow(x2 - Cx(real_of_num(2)) * x3 - x4, 8) + (pow(x1 + (x2 + Cx(real_of_num(2)) * x3), 8) + (pow(x1 + (x2 - Cx(real_of_num(2)) * x3), 8) + (pow(x1 - x2 + Cx(real_of_num(2)) * x3, 8) + (pow(x1 - x2 - Cx(real_of_num(2)) * x3, 8) + (pow(x1 + (x2 + Cx(real_of_num(2)) * x4), 8) + (pow(x1 + (x2 - Cx(real_of_num(2)) * x4), 8) + (pow(x1 - x2 + Cx(real_of_num(2)) * x4, 8) + (pow(x1 - x2 - Cx(real_of_num(2)) * x4, 8) + (pow(x1 + (x3 + Cx(real_of_num(2)) * x4), 8) + (pow(x1 + (x3 - Cx(real_of_num(2)) * x4), 8) + (pow(x1 - x3 + Cx(real_of_num(2)) * x4, 8) + (pow(x1 - x3 - Cx(real_of_num(2)) * x4, 8) + (pow(x2 + (x3 + Cx(real_of_num(2)) * x4), 8) + (pow(x2 + (x3 - Cx(real_of_num(2)) * x4), 8) + (pow(x2 - x3 + Cx(real_of_num(2)) * x4, 8) + pow(x2 - x3 - Cx(real_of_num(2)) * x4, 8)))))))))))))))))))))))))))))))))))))))))))))))) + (Cx(real_of_num(1) / real_of_num(84)) * (pow(x1 + x2, 8) + (pow(x1 - x2, 8) + (pow(x1 + x3, 8) + (pow(x1 - x3, 8) + (pow(x1 + x4, 8) + (pow(x1 - x4, 8) + (pow(x2 + x3, 8) + (pow(x2 - x3, 8) + (pow(x2 + x4, 8) + (pow(x2 - x4, 8) + (pow(x3 + x4, 8) + pow(x3 - x4, 8)))))))))))) + Cx(real_of_num(1) / real_of_num(840)) * (pow(Cx(real_of_num(2)) * x1, 8) + (pow(Cx(real_of_num(2)) * x2, 8) + (pow(Cx(real_of_num(2)) * x3, 8) + pow(Cx(real_of_num(2)) * x4, 8))))))
      #|  Cx(real_of_num(22680)) * pow(pow((x1 : Complex), 2) + (pow((x2 : Complex), 2) + (pow((x3 : Complex), 2) + pow((x4 : Complex), 2))), 5) == Cx(real_of_num(9)) * (pow(Cx(real_of_num(2)) * x1, 10) + (pow(Cx(real_of_num(2)) * x2, 10) + (pow(Cx(real_of_num(2)) * x3, 10) + pow(Cx(real_of_num(2)) * x4, 10)))) + (Cx(real_of_num(180)) * (pow(x1 + x2, 10) + (pow(x1 - x2, 10) + (pow(x1 + x3, 10) + (pow(x1 - x3, 10) + (pow(x1 + x4, 10) + (pow(x1 - x4, 10) + (pow(x2 + x3, 10) + (pow(x2 - x3, 10) + (pow(x2 + x4, 10) + (pow(x2 - x4, 10) + (pow(x3 + x4, 10) + pow(x3 - x4, 10)))))))))))) + (pow(Cx(real_of_num(2)) * x1 + (x2 + x3), 10) + (pow(Cx(real_of_num(2)) * x1 + (x2 - x3), 10) + (pow(Cx(real_of_num(2)) * x1 - x2 + x3, 10) + (pow(Cx(real_of_num(2)) * x1 - x2 - x3, 10) + (pow(Cx(real_of_num(2)) * x1 + (x2 + x4), 10) + (pow(Cx(real_of_num(2)) * x1 + (x2 - x4), 10) + (pow(Cx(real_of_num(2)) * x1 - x2 + x4, 10) + (pow(Cx(real_of_num(2)) * x1 - x2 - x4, 10) + (pow(Cx(real_of_num(2)) * x1 + (x3 + x4), 10) + (pow(Cx(real_of_num(2)) * x1 + (x3 - x4), 10) + (pow(Cx(real_of_num(2)) * x1 - x3 + x4, 10) + (pow(Cx(real_of_num(2)) * x1 - x3 - x4, 10) + (pow(Cx(real_of_num(2)) * x2 + (x3 + x4), 10) + (pow(Cx(real_of_num(2)) * x2 + (x3 - x4), 10) + (pow(Cx(real_of_num(2)) * x2 - x3 + x4, 10) + (pow(Cx(real_of_num(2)) * x2 - x3 - x4, 10) + (pow(x1 + (Cx(real_of_num(2)) * x2 + x3), 10) + (pow(x1 + (Cx(real_of_num(2)) * x2 - x3), 10) + (pow(x1 - Cx(real_of_num(2)) * x2 + x3, 10) + (pow(x1 - Cx(real_of_num(2)) * x2 - x3, 10) + (pow(x1 + (Cx(real_of_num(2)) * x2 + x4), 10) + (pow(x1 + (Cx(real_of_num(2)) * x2 - x4), 10) + (pow(x1 - Cx(real_of_num(2)) * x2 + x4, 10) + (pow(x1 - Cx(real_of_num(2)) * x2 - x4, 10) + (pow(x1 + (Cx(real_of_num(2)) * x3 + x4), 10) + (pow(x1 + (Cx(real_of_num(2)) * x3 - x4), 10) + (pow(x1 - Cx(real_of_num(2)) * x3 + x4, 10) + (pow(x1 - Cx(real_of_num(2)) * x3 - x4, 10) + (pow(x2 + (Cx(real_of_num(2)) * x3 + x4), 10) + (pow(x2 + (Cx(real_of_num(2)) * x3 - x4), 10) + (pow(x2 - Cx(real_of_num(2)) * x3 + x4, 10) + (pow(x2 - Cx(real_of_num(2)) * x3 - x4, 10) + (pow(x1 + (x2 + Cx(real_of_num(2)) * x3), 10) + (pow(x1 + (x2 - Cx(real_of_num(2)) * x3), 10) + (pow(x1 - x2 + Cx(real_of_num(2)) * x3, 10) + (pow(x1 - x2 - Cx(real_of_num(2)) * x3, 10) + (pow(x1 + (x2 + Cx(real_of_num(2)) * x4), 10) + (pow(x1 + (x2 - Cx(real_of_num(2)) * x4), 10) + (pow(x1 - x2 + Cx(real_of_num(2)) * x4, 10) + (pow(x1 - x2 - Cx(real_of_num(2)) * x4, 10) + (pow(x1 + (x3 + Cx(real_of_num(2)) * x4), 10) + (pow(x1 + (x3 - Cx(real_of_num(2)) * x4), 10) + (pow(x1 - x3 + Cx(real_of_num(2)) * x4, 10) + (pow(x1 - x3 - Cx(real_of_num(2)) * x4, 10) + (pow(x2 + (x3 + Cx(real_of_num(2)) * x4), 10) + (pow(x2 + (x3 - Cx(real_of_num(2)) * x4), 10) + (pow(x2 - x3 + Cx(real_of_num(2)) * x4, 10) + pow(x2 - x3 - Cx(real_of_num(2)) * x4, 10))))))))))))))))))))))))))))))))))))))))))))))) + Cx(real_of_num(9)) * (pow(x1 + (x2 + (x3 + x4)), 10) + (pow(x1 + (x2 + (x3 - x4)), 10) + (pow(x1 + (x2 - x3 + x4), 10) + (pow(x1 + (x2 - x3 - x4), 10) + (pow(x1 - x2 + (x3 + x4), 10) + (pow(x1 - x2 + (x3 - x4), 10) + (pow(x1 - x2 - x3 + x4, 10) + pow(x1 - x2 - x3 - x4, 10))))))))))
      #|  (x1 : Complex) == (u3 : Complex) && x1 * ((u2 : Complex) - (u1 : Complex)) == (x2 : Complex) * u3 && (x4 : Complex) * (x2 - u1) == x1 * ((x3 : Complex) - u1) && x3 * u3 == x4 * u2 && !(u1 == Cx(real_of_num(0))) && !(u3 == Cx(real_of_num(0))) \226\134\146 pow(x3, 2) + pow(x4, 2) == pow(u2 - x3, 2) + pow(u3 - x4, 2)
      #|  (u1 : Complex) * (x1 : Complex) - u1 * (u3 : Complex) == Cx(real_of_num(0)) && u3 * (x2 : Complex) - ((u2 : Complex) - u1) * x1 == Cx(real_of_num(0)) && x1 * (x4 : Complex) - (x2 - u1) * (x3 : Complex) - u1 * x1 == Cx(real_of_num(0)) && u3 * x4 - u2 * x3 == Cx(real_of_num(0)) && !(u1 == Cx(real_of_num(0))) && !(u3 == Cx(real_of_num(0))) \226\134\146 Cx(real_of_num(2)) * (u2 * x4) + (Cx(real_of_num(2)) * (u3 * x3) - pow(u3, 2) - pow(u2, 2)) == Cx(real_of_num(0))
      #|  (y1 : Complex) * (y3 : Complex) + (x1 : Complex) * (x3 : Complex) == Cx(real_of_num(0)) && y3 * ((y2 : Complex) - y3) + ((x2 : Complex) - x3) * x3 == Cx(real_of_num(0)) && !(x3 == Cx(real_of_num(0))) && !(y3 == Cx(real_of_num(0))) \226\134\146 y1 * (x2 - x3) == x1 * (y2 - y3)
      #|  Cx(real_of_num(2)) * ((u2 : Complex) * (x2 : Complex)) + (Cx(real_of_num(2)) * ((u3 : Complex) * (x1 : Complex)) - pow(u3, 2) - pow(u2, 2)) == Cx(real_of_num(0)) && Cx(real_of_num(2)) * ((u1 : Complex) * x2) - pow(u1, 2) == Cx(real_of_num(0)) && -pow((x3 : Complex), 2) + (Cx(real_of_num(2)) * (x2 * x3) + (Cx(real_of_num(2)) * ((u4 : Complex) * x1) - pow(u4, 2))) == Cx(real_of_num(0)) && u3 * (x5 : Complex) + ((-u2 + u1) * (x4 : Complex) - u1 * u3) == Cx(real_of_num(0)) && (u2 - u1) * x5 + (u3 * x4 + ((-u2 + u1) * x3 - u3 * u4)) == Cx(real_of_num(0)) && u3 * (x7 : Complex) - u2 * (x6 : Complex) == Cx(real_of_num(0)) && u2 * x7 + (u3 * x6 - u2 * x3 - u3 * u4) == Cx(real_of_num(0)) && !(Cx(real_of_num(4)) * (u1 * u3) == Cx(real_of_num(0))) && !(Cx(real_of_num(2)) * u1 == Cx(real_of_num(0))) && !(-pow(u3, 2) - pow(u2, 2) + (Cx(real_of_num(2)) * (u1 * u2) - pow(u1, 2)) == Cx(real_of_num(0))) && !(u3 == Cx(real_of_num(0))) && !(-pow(u3, 2) - pow(u2, 2) == Cx(real_of_num(0))) && !(u2 == Cx(real_of_num(0))) \226\134\146 x4 * x7 + ((-x5 + x3) * x6 - x3 * x4) == Cx(real_of_num(0))
      #|  (det3 : ((Complex, Complex, Complex, Complex, Complex, Complex, Complex, Complex, Complex)) -> Complex)(((a11 : Complex), (a12 : Complex), (a13 : Complex), (a21 : Complex), (a22 : Complex), (a23 : Complex), (a31 : Complex), (a32 : Complex), (a33 : Complex))) == a11 * (a22 * a33 - a32 * a23) - a12 * (a21 * a33 - a31 * a23) + a13 * (a21 * a32 - a31 * a22)
      #|  det3(((a1 : Complex), (b1 : Complex), (c1 : Complex), (a2 : Complex), (b2 : Complex), (c2 : Complex), (a3 : Complex), (b3 : Complex), (c3 : Complex))) == det3((a1, a2, a3, b1, b2, b3, c1, c2, c3))
      #|  (sdet3 : (((Complex, Complex), (Complex, Complex), Complex, Complex)) -> Complex)(((p : (Complex, Complex)), (q : (Complex, Complex)), (r : (Complex, Complex)))) == det3((FST(p), SND(p), Cx(real_of_num(1)), FST(q), SND(q), Cx(real_of_num(1)), FST(r), SND(r), Cx(real_of_num(1))))
      #|  sdet3(((p : (Complex, Complex)), (q : (Complex, Complex)), (r : (Complex, Complex)))) == sdet3((q, r, p))
      #|  sdet3(((p : (Complex, Complex)), (q : (Complex, Complex)), (r : (Complex, Complex)))) == -sdet3((p, r, q))
      #|  sdet3(((p : (Complex, Complex)), (q : (Complex, Complex)), (r : (Complex, Complex)))) - sdet3(((t : (Complex, Complex)), q, r)) - sdet3((p, t, r)) - sdet3((p, q, t)) == Cx(real_of_num(0))
      #|  sdet3(((s : (Complex, Complex)), (t : (Complex, Complex)), (q : (Complex, Complex)))) * sdet3((t, (p : (Complex, Complex)), (r : (Complex, Complex)))) == sdet3((t, q, r)) * sdet3((s, t, p)) + sdet3((t, p, q)) * sdet3((s, t, r))
      #|  \226\136\128 p : (Complex, Complex), \226\136\128 q : (Complex, Complex), \226\136\128 r : (Complex, Complex), !(sdet3((p, q, r)) == Cx(real_of_num(0))) \226\134\146 !(p == q) && !(q == r) && !(r == p)
      #|  FST((p : (Complex, Complex))) * sdet3(((i : (Complex, Complex)), (j : (Complex, Complex)), (k : (Complex, Complex)))) == FST(i) * sdet3((j, k, p)) + (FST(j) * sdet3((k, i, p)) + FST(k) * sdet3((i, j, p))) && SND(p) * sdet3((i, j, k)) == SND(i) * sdet3((j, k, p)) + (SND(j) * sdet3((k, i, p)) + SND(k) * sdet3((i, j, p)))
      #|  (collinear : ((Real, Real), (Real, Real), (Real, Real)) -> Bool)((a : (Real, Real)), (b : (Real, Real)), (c : (Real, Real))) == ((FST(a) - FST(b)) * (SND(b) - SND(c)) == (SND(a) - SND(b)) * (FST(b) - FST(c)))
      #|  (parallel : (((Real, Real), Real, Real), ((Real, Real), Real, Real)) -> Bool)(((a : (Real, Real)), (b : (Real, Real))), ((c : (Real, Real)), (d : (Real, Real)))) == ((FST(a) - FST(b)) * (SND(c) - SND(d)) == (SND(a) - SND(b)) * (FST(c) - FST(d)))
      #|  (perpendicular : (((Real, Real), Real, Real), ((Real, Real), Real, Real)) -> Bool)(((a : (Real, Real)), (b : (Real, Real))), ((c : (Real, Real)), (d : (Real, Real)))) == ((FST(a) - FST(b)) * (FST(c) - FST(d)) + (SND(a) - SND(b)) * (SND(c) - SND(d)) == real_of_num(0))
      #|  (oncircle_with_diagonal : ((Real, Real), ((Real, Real), Real, Real)) -> Bool)((a : (Real, Real)), ((b : (Real, Real)), (c : (Real, Real)))) == perpendicular((b, a), (c, a))
      #|  (length : (((Real, Real), Real, Real)) -> Real)(((a : (Real, Real)), (b : (Real, Real)))) == sqrt(pow(FST(a) - FST(b), 2) + pow(SND(a) - SND(b), 2))
      #|  (lengths_eq : (((Real, Real), Real, Real), ((Real, Real), Real, Real)) -> Bool)(((a : (Real, Real)), (b : (Real, Real))), ((c : (Real, Real)), (d : (Real, Real)))) == (pow(FST(a) - FST(b), 2) + pow(SND(a) - SND(b), 2) == pow(FST(c) - FST(d), 2) + pow(SND(c) - SND(d), 2))
      #|  (is_midpoint : ((Real, Real), ((Real, Real), Real, Real)) -> Bool)((b : (Real, Real)), ((a : (Real, Real)), (c : (Real, Real)))) == (real_of_num(2) * FST(b) == FST(a) + FST(c) && real_of_num(2) * SND(b) == SND(a) + SND(c))
      #|  (is_intersection : ((Real, Real), ((Real, Real), Real, Real), ((Real, Real), Real, Real)) -> Bool)((p : (Real, Real)), ((a : (Real, Real)), (b : (Real, Real))), ((c : (Real, Real)), (d : (Real, Real)))) == (collinear(a, p, b) && collinear(c, p, d))
      #|  (isotropic : (((Real, Real), Real, Real)) -> Bool)(((a : (Real, Real)), (b : (Real, Real)))) == perpendicular((a, b), (a, b))
      #|  (distinctpairs : (List[((Real, Real), Real, Real)]) -> Bool)((pprs : List[((Real, Real), Real, Real)])) == !(ITLIST(GABS((f : (((Real, Real), Real, Real), Real) -> Real) => \226\136\128 a : (Real, Real), \226\136\128 b : (Real, Real), GEQ(f((a, b)), (pr : Real) => (pow(FST(a) - FST(b), 2) + pow(SND(a) - SND(b), 2)) * pr)), pprs, real_of_num(1)) == real_of_num(0))
      #|  :(Real, Real)
      #|  GABS((f : ((_, _)) -> _) => \226\136\128 x : _, \226\136\128 y : _, GEQ(f((x, y)), (P : (_, _) -> _)(x, y)), ((a : _), (b : _))) == P(a, b)
      #|  is_midpoint((d : (Real, Real)), ((b : (Real, Real)), (c : (Real, Real)))) && is_midpoint((e : (Real, Real)), ((a : (Real, Real)), c)) && is_midpoint((f : (Real, Real)), (a, b)) && is_intersection((m : (Real, Real)), (b, e), (a, d)) \226\134\146 collinear(c, f, m)
      #|  collinear((x : (Real, Real)), (a0 : (Real, Real)), (a3 : (Real, Real))) && collinear(x, (a1 : (Real, Real)), (a2 : (Real, Real))) && collinear((y : (Real, Real)), a2, a3) && collinear(y, a1, a0) && is_midpoint((m1 : (Real, Real)), (a1, a3)) && is_midpoint((m2 : (Real, Real)), (a0, a2)) && is_midpoint((m3 : (Real, Real)), (x, y)) \226\134\146 collinear(m1, m2, m3)
      #|LAGRANGE_4 =  |- ((#=:fun(complex,fun(complex,bool)) ((#complex_mul:fun(complex,fun(complex,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) x1:complex) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) x2:complex) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) x3:complex) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#complex_pow:fun(complex,fun(num,complex)) x4:complex) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) y1:complex) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) y2:complex) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) y3:complex) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#complex_pow:fun(complex,fun(num,complex)) y4:complex) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) x1:complex) y1:complex)) ((#complex_mul:fun(complex,fun(complex,complex)) x2:complex) y2:complex))) ((#complex_mul:fun(complex,fun(complex,complex)) x3:complex) y3:complex))) ((#complex_mul:fun(complex,fun(complex,complex)) x4:complex) y4:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) x1:complex) y2:complex)) ((#complex_mul:fun(complex,fun(complex,complex)) x2:complex) y1:complex))) ((#complex_mul:fun(complex,fun(complex,complex)) x3:complex) y4:complex))) ((#complex_mul:fun(complex,fun(complex,complex)) x4:complex) y3:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) x1:complex) y3:complex)) ((#complex_mul:fun(complex,fun(complex,complex)) x2:complex) y4:complex))) ((#complex_mul:fun(complex,fun(complex,complex)) x3:complex) y1:complex))) ((#complex_mul:fun(complex,fun(complex,complex)) x4:complex) y2:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) x1:complex) y4:complex)) ((#complex_mul:fun(complex,fun(complex,complex)) x2:complex) y3:complex))) ((#complex_mul:fun(complex,fun(complex,complex)) x3:complex) y2:complex))) ((#complex_mul:fun(complex,fun(complex,complex)) x4:complex) y1:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))
      #|LAGRANGE_8 =  |- ((#=:fun(complex,fun(complex,bool)) ((#complex_mul:fun(complex,fun(complex,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) p1:complex) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) q1:complex) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) r1:complex) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) s1:complex) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) t1:complex) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) u1:complex) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) v1:complex) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#complex_pow:fun(complex,fun(num,complex)) w1:complex) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) p2:complex) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) q2:complex) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) r2:complex) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) s2:complex) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) t2:complex) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) u2:complex) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) v2:complex) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#complex_pow:fun(complex,fun(num,complex)) w2:complex) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) p1:complex) p2:complex)) ((#complex_mul:fun(complex,fun(complex,complex)) q1:complex) q2:complex))) ((#complex_mul:fun(complex,fun(complex,complex)) r1:complex) r2:complex))) ((#complex_mul:fun(complex,fun(complex,complex)) s1:complex) s2:complex))) ((#complex_mul:fun(complex,fun(complex,complex)) t1:complex) t2:complex))) ((#complex_mul:fun(complex,fun(complex,complex)) u1:complex) u2:complex))) ((#complex_mul:fun(complex,fun(complex,complex)) v1:complex) v2:complex))) ((#complex_mul:fun(complex,fun(complex,complex)) w1:complex) w2:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) p1:complex) q2:complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) q1:complex) p2:complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) r1:complex) s2:complex)) ((#complex_mul:fun(complex,fun(complex,complex)) s1:complex) r2:complex))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) t1:complex) u2:complex)) ((#complex_mul:fun(complex,fun(complex,complex)) u1:complex) t2:complex))) ((#complex_mul:fun(complex,fun(complex,complex)) v1:complex) w2:complex))) ((#complex_mul:fun(complex,fun(complex,complex)) w1:complex) v2:complex)))))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) p1:complex) r2:complex)) ((#complex_mul:fun(complex,fun(complex,complex)) q1:complex) s2:complex))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) r1:complex) p2:complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) s1:complex) q2:complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) t1:complex) v2:complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) u1:complex) w2:complex)) ((#complex_mul:fun(complex,fun(complex,complex)) v1:complex) t2:complex))) ((#complex_mul:fun(complex,fun(complex,complex)) w1:complex) u2:complex))))))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) p1:complex) s2:complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) q1:complex) r2:complex)) ((#complex_mul:fun(complex,fun(complex,complex)) r1:complex) q2:complex))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) s1:complex) p2:complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) t1:complex) w2:complex)) ((#complex_mul:fun(complex,fun(complex,complex)) u1:complex) v2:complex))) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) v1:complex) u2:complex)) ((#complex_mul:fun(complex,fun(complex,complex)) w1:complex) t2:complex))))))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) p1:complex) t2:complex)) ((#complex_mul:fun(complex,fun(complex,complex)) q1:complex) u2:complex))) ((#complex_mul:fun(complex,fun(complex,complex)) r1:complex) v2:complex))) ((#complex_mul:fun(complex,fun(complex,complex)) s1:complex) w2:complex))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) t1:complex) p2:complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) u1:complex) q2:complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) v1:complex) r2:complex)) ((#complex_mul:fun(complex,fun(complex,complex)) w1:complex) s2:complex)))))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) p1:complex) u2:complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) q1:complex) t2:complex)) ((#complex_mul:fun(complex,fun(complex,complex)) r1:complex) w2:complex))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) s1:complex) v2:complex)) ((#complex_mul:fun(complex,fun(complex,complex)) t1:complex) q2:complex))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) u1:complex) p2:complex)) ((#complex_mul:fun(complex,fun(complex,complex)) v1:complex) s2:complex))) ((#complex_mul:fun(complex,fun(complex,complex)) w1:complex) r2:complex)))))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) p1:complex) v2:complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) q1:complex) w2:complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) r1:complex) t2:complex)) ((#complex_mul:fun(complex,fun(complex,complex)) s1:complex) u2:complex))) ((#complex_mul:fun(complex,fun(complex,complex)) t1:complex) r2:complex))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) u1:complex) s2:complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) v1:complex) p2:complex)) ((#complex_mul:fun(complex,fun(complex,complex)) w1:complex) q2:complex))))))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) p1:complex) w2:complex)) ((#complex_mul:fun(complex,fun(complex,complex)) q1:complex) v2:complex))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) r1:complex) u2:complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) s1:complex) t2:complex)) ((#complex_mul:fun(complex,fun(complex,complex)) t1:complex) s2:complex))) ((#complex_mul:fun(complex,fun(complex,complex)) u1:complex) r2:complex))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) v1:complex) q2:complex)) ((#complex_mul:fun(complex,fun(complex,complex)) w1:complex) p2:complex)))))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))))
      #|LIOUVILLE =  |- ((#=:fun(complex,fun(complex,bool)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) x1:complex) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) x2:complex) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) x3:complex) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#complex_pow:fun(complex,fun(num,complex)) x4:complex) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) ((#real_div:fun(real,fun(real,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x1:complex) x2:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x1:complex) x3:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x1:complex) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x2:complex) x3:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x2:complex) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x3:complex) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))))) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) ((#real_div:fun(real,fun(real,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x1:complex) x2:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x1:complex) x3:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x1:complex) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x2:complex) x3:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x2:complex) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x3:complex) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))))))
      #|FLECK =  |- ((#=:fun(complex,fun(complex,bool)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) x1:complex) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) x2:complex) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) x3:complex) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#complex_pow:fun(complex,fun(num,complex)) x4:complex) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) ((#real_div:fun(real,fun(real,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x1:complex) ((#complex_add:fun(complex,fun(complex,complex)) x2:complex) x3:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x1:complex) ((#complex_sub:fun(complex,fun(complex,complex)) x2:complex) x3:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x1:complex) x2:complex)) x3:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x1:complex) x2:complex)) x3:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x1:complex) ((#complex_add:fun(complex,fun(complex,complex)) x2:complex) x4:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x1:complex) ((#complex_sub:fun(complex,fun(complex,complex)) x2:complex) x4:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x1:complex) x2:complex)) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x1:complex) x2:complex)) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x1:complex) ((#complex_add:fun(complex,fun(complex,complex)) x3:complex) x4:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x1:complex) ((#complex_sub:fun(complex,fun(complex,complex)) x3:complex) x4:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x1:complex) x3:complex)) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x1:complex) x3:complex)) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x2:complex) ((#complex_add:fun(complex,fun(complex,complex)) x3:complex) x4:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x2:complex) ((#complex_sub:fun(complex,fun(complex,complex)) x3:complex) x4:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x2:complex) x3:complex)) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x2:complex) x3:complex)) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))))))))))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) ((#real_div:fun(real,fun(real,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x1:complex) x2:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x1:complex) x2:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x1:complex) x3:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x1:complex) x3:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x1:complex) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x1:complex) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x2:complex) x3:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x2:complex) x3:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x2:complex) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x2:complex) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x3:complex) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x3:complex) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))))))))))) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) ((#real_div:fun(real,fun(real,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) x1:complex) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) x2:complex) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) x3:complex) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#complex_pow:fun(complex,fun(num,complex)) x4:complex) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))))
      #|HURWITZ =  |- (#forall:fun(fun(complex,bool),bool) (\x1:complex. (#forall:fun(fun(complex,bool),bool) (\x2:complex. (#forall:fun(fun(complex,bool),bool) (\x3:complex. (#forall:fun(fun(complex,bool),bool) (\x4:complex. ((#=:fun(complex,fun(complex,bool)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) x1:complex) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) x2:complex) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) x3:complex) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#complex_pow:fun(complex,fun(num,complex)) x4:complex) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) ((#real_div:fun(real,fun(real,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x1:complex) ((#complex_add:fun(complex,fun(complex,complex)) x2:complex) ((#complex_add:fun(complex,fun(complex,complex)) x3:complex) x4:complex)))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x1:complex) ((#complex_add:fun(complex,fun(complex,complex)) x2:complex) ((#complex_sub:fun(complex,fun(complex,complex)) x3:complex) x4:complex)))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x1:complex) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x2:complex) x3:complex)) x4:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x1:complex) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x2:complex) x3:complex)) x4:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x1:complex) x2:complex)) ((#complex_add:fun(complex,fun(complex,complex)) x3:complex) x4:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x1:complex) x2:complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x3:complex) x4:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x1:complex) x2:complex)) x3:complex)) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x1:complex) x2:complex)) x3:complex)) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) ((#real_div:fun(real,fun(real,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))))))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x1:complex)) ((#complex_add:fun(complex,fun(complex,complex)) x2:complex) x3:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x1:complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x2:complex) x3:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x1:complex)) x2:complex)) x3:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x1:complex)) x2:complex)) x3:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x1:complex)) ((#complex_add:fun(complex,fun(complex,complex)) x2:complex) x4:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x1:complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x2:complex) x4:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x1:complex)) x2:complex)) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x1:complex)) x2:complex)) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x1:complex)) ((#complex_add:fun(complex,fun(complex,complex)) x3:complex) x4:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x1:complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x3:complex) x4:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x1:complex)) x3:complex)) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x1:complex)) x3:complex)) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x2:complex)) ((#complex_add:fun(complex,fun(complex,complex)) x3:complex) x4:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x2:complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x3:complex) x4:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x2:complex)) x3:complex)) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x2:complex)) x3:complex)) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x1:complex) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x2:complex)) x3:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x1:complex) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x2:complex)) x3:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x1:complex) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x2:complex))) x3:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x1:complex) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x2:complex))) x3:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x1:complex) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x2:complex)) x4:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x1:complex) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x2:complex)) x4:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x1:complex) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x2:complex))) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x1:complex) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x2:complex))) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x1:complex) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x3:complex)) x4:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x1:complex) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x3:complex)) x4:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x1:complex) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x3:complex))) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x1:complex) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x3:complex))) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x2:complex) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x3:complex)) x4:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x2:complex) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x3:complex)) x4:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x2:complex) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x3:complex))) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x2:complex) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x3:complex))) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x1:complex) ((#complex_add:fun(complex,fun(complex,complex)) x2:complex) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x3:complex)))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x1:complex) ((#complex_sub:fun(complex,fun(complex,complex)) x2:complex) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x3:complex)))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x1:complex) x2:complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x3:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x1:complex) x2:complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x3:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x1:complex) ((#complex_add:fun(complex,fun(complex,complex)) x2:complex) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x4:complex)))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x1:complex) ((#complex_sub:fun(complex,fun(complex,complex)) x2:complex) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x4:complex)))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x1:complex) x2:complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x4:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x1:complex) x2:complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x4:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x1:complex) ((#complex_add:fun(complex,fun(complex,complex)) x3:complex) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x4:complex)))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x1:complex) ((#complex_sub:fun(complex,fun(complex,complex)) x3:complex) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x4:complex)))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x1:complex) x3:complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x4:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x1:complex) x3:complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x4:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x2:complex) ((#complex_add:fun(complex,fun(complex,complex)) x3:complex) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x4:complex)))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x2:complex) ((#complex_sub:fun(complex,fun(complex,complex)) x3:complex) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x4:complex)))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x2:complex) x3:complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x4:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x2:complex) x3:complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x4:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))))))))))))))))))))))))))))))))))))))))))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) ((#real_div:fun(real,fun(real,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x1:complex) x2:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x1:complex) x2:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x1:complex) x3:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x1:complex) x3:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x1:complex) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x1:complex) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x2:complex) x3:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x2:complex) x3:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x2:complex) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x2:complex) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x3:complex) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x3:complex) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))))))))))) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) ((#real_div:fun(real,fun(real,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x1:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x2:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x3:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))))))))))))))
      #|SCHUR =  |- ((#=:fun(complex,fun(complex,bool)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))))))))))) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) x1:complex) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) x2:complex) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) x3:complex) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#complex_pow:fun(complex,fun(num,complex)) x4:complex) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x1:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x2:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x3:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x1:complex) x2:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x1:complex) x2:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x1:complex) x3:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x1:complex) x3:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x1:complex) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x1:complex) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x2:complex) x3:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x2:complex) x3:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x2:complex) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x2:complex) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x3:complex) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x3:complex) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))))))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x1:complex)) ((#complex_add:fun(complex,fun(complex,complex)) x2:complex) x3:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x1:complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x2:complex) x3:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x1:complex)) x2:complex)) x3:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x1:complex)) x2:complex)) x3:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x1:complex)) ((#complex_add:fun(complex,fun(complex,complex)) x2:complex) x4:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x1:complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x2:complex) x4:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x1:complex)) x2:complex)) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x1:complex)) x2:complex)) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x1:complex)) ((#complex_add:fun(complex,fun(complex,complex)) x3:complex) x4:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x1:complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x3:complex) x4:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x1:complex)) x3:complex)) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x1:complex)) x3:complex)) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x2:complex)) ((#complex_add:fun(complex,fun(complex,complex)) x3:complex) x4:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x2:complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x3:complex) x4:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x2:complex)) x3:complex)) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x2:complex)) x3:complex)) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x1:complex) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x2:complex)) x3:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x1:complex) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x2:complex)) x3:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x1:complex) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x2:complex))) x3:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x1:complex) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x2:complex))) x3:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x1:complex) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x2:complex)) x4:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x1:complex) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x2:complex)) x4:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x1:complex) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x2:complex))) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x1:complex) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x2:complex))) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x1:complex) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x3:complex)) x4:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x1:complex) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x3:complex)) x4:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x1:complex) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x3:complex))) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x1:complex) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x3:complex))) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x2:complex) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x3:complex)) x4:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x2:complex) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x3:complex)) x4:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x2:complex) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x3:complex))) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x2:complex) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x3:complex))) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x1:complex) ((#complex_add:fun(complex,fun(complex,complex)) x2:complex) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x3:complex)))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x1:complex) ((#complex_sub:fun(complex,fun(complex,complex)) x2:complex) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x3:complex)))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x1:complex) x2:complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x3:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x1:complex) x2:complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x3:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x1:complex) ((#complex_add:fun(complex,fun(complex,complex)) x2:complex) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x4:complex)))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x1:complex) ((#complex_sub:fun(complex,fun(complex,complex)) x2:complex) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x4:complex)))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x1:complex) x2:complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x4:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x1:complex) x2:complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x4:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x1:complex) ((#complex_add:fun(complex,fun(complex,complex)) x3:complex) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x4:complex)))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x1:complex) ((#complex_sub:fun(complex,fun(complex,complex)) x3:complex) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x4:complex)))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x1:complex) x3:complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x4:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x1:complex) x3:complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x4:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x2:complex) ((#complex_add:fun(complex,fun(complex,complex)) x3:complex) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x4:complex)))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x2:complex) ((#complex_sub:fun(complex,fun(complex,complex)) x3:complex) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x4:complex)))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x2:complex) x3:complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x4:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x2:complex) x3:complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) x4:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))))))))))))))))))))))))))))))))))))))))))))))) ((#complex_mul:fun(complex,fun(complex,complex)) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x1:complex) ((#complex_add:fun(complex,fun(complex,complex)) x2:complex) ((#complex_add:fun(complex,fun(complex,complex)) x3:complex) x4:complex)))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x1:complex) ((#complex_add:fun(complex,fun(complex,complex)) x2:complex) ((#complex_sub:fun(complex,fun(complex,complex)) x3:complex) x4:complex)))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x1:complex) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x2:complex) x3:complex)) x4:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) x1:complex) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x2:complex) x3:complex)) x4:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x1:complex) x2:complex)) ((#complex_add:fun(complex,fun(complex,complex)) x3:complex) x4:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x1:complex) x2:complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x3:complex) x4:complex))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x1:complex) x2:complex)) x3:complex)) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#complex_pow:fun(complex,fun(num,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) x1:complex) x2:complex)) x3:complex)) x4:complex)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))))))))))
      #|det3 =  |- (#forall:fun(fun(complex,bool),bool) (\a11:complex. (#forall:fun(fun(complex,bool),bool) (\a12:complex. (#forall:fun(fun(complex,bool),bool) (\a33:complex. (#forall:fun(fun(complex,bool),bool) (\a23:complex. (#forall:fun(fun(complex,bool),bool) (\a13:complex. (#forall:fun(fun(complex,bool),bool) (\a21:complex. (#forall:fun(fun(complex,bool),bool) (\a32:complex. (#forall:fun(fun(complex,bool),bool) (\a31:complex. (#forall:fun(fun(complex,bool),bool) (\a22:complex. ((#=:fun(complex,fun(complex,bool)) (#det3:fun(prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,complex)))))))),complex) ((#,:fun(complex,fun(prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,complex))))))),prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,complex)))))))))) a11:complex) ((#,:fun(complex,fun(prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,complex)))))),prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,complex))))))))) a12:complex) ((#,:fun(complex,fun(prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,complex))))),prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,complex)))))))) a13:complex) ((#,:fun(complex,fun(prod(complex,prod(complex,prod(complex,prod(complex,complex)))),prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,complex))))))) a21:complex) ((#,:fun(complex,fun(prod(complex,prod(complex,prod(complex,complex))),prod(complex,prod(complex,prod(complex,prod(complex,complex)))))) a22:complex) ((#,:fun(complex,fun(prod(complex,prod(complex,complex)),prod(complex,prod(complex,prod(complex,complex))))) a23:complex) ((#,:fun(complex,fun(prod(complex,complex),prod(complex,prod(complex,complex)))) a31:complex) ((#,:fun(complex,fun(complex,prod(complex,complex))) a32:complex) a33:complex)))))))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) a11:complex) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) a22:complex) a33:complex)) ((#complex_mul:fun(complex,fun(complex,complex)) a32:complex) a23:complex)))) ((#complex_mul:fun(complex,fun(complex,complex)) a12:complex) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) a21:complex) a33:complex)) ((#complex_mul:fun(complex,fun(complex,complex)) a31:complex) a23:complex))))) ((#complex_mul:fun(complex,fun(complex,complex)) a13:complex) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) a21:complex) a32:complex)) ((#complex_mul:fun(complex,fun(complex,complex)) a31:complex) a22:complex)))))))))))))))))))))))
      #|DET_TRANSPOSE =  |- ((#=:fun(complex,fun(complex,bool)) (#det3:fun(prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,complex)))))))),complex) ((#,:fun(complex,fun(prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,complex))))))),prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,complex)))))))))) a1:complex) ((#,:fun(complex,fun(prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,complex)))))),prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,complex))))))))) b1:complex) ((#,:fun(complex,fun(prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,complex))))),prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,complex)))))))) c1:complex) ((#,:fun(complex,fun(prod(complex,prod(complex,prod(complex,prod(complex,complex)))),prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,complex))))))) a2:complex) ((#,:fun(complex,fun(prod(complex,prod(complex,prod(complex,complex))),prod(complex,prod(complex,prod(complex,prod(complex,complex)))))) b2:complex) ((#,:fun(complex,fun(prod(complex,prod(complex,complex)),prod(complex,prod(complex,prod(complex,complex))))) c2:complex) ((#,:fun(complex,fun(prod(complex,complex),prod(complex,prod(complex,complex)))) a3:complex) ((#,:fun(complex,fun(complex,prod(complex,complex))) b3:complex) c3:complex)))))))))) (#det3:fun(prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,complex)))))))),complex) ((#,:fun(complex,fun(prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,complex))))))),prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,complex)))))))))) a1:complex) ((#,:fun(complex,fun(prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,complex)))))),prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,complex))))))))) a2:complex) ((#,:fun(complex,fun(prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,complex))))),prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,complex)))))))) a3:complex) ((#,:fun(complex,fun(prod(complex,prod(complex,prod(complex,prod(complex,complex)))),prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,complex))))))) b1:complex) ((#,:fun(complex,fun(prod(complex,prod(complex,prod(complex,complex))),prod(complex,prod(complex,prod(complex,prod(complex,complex)))))) b2:complex) ((#,:fun(complex,fun(prod(complex,prod(complex,complex)),prod(complex,prod(complex,prod(complex,complex))))) b3:complex) ((#,:fun(complex,fun(prod(complex,complex),prod(complex,prod(complex,complex)))) c1:complex) ((#,:fun(complex,fun(complex,prod(complex,complex))) c2:complex) c3:complex))))))))))
      #|sdet3 =  |- (#forall:fun(fun(prod(complex,complex),bool),bool) (\p:prod(complex,complex). (#forall:fun(fun(prod(complex,complex),bool),bool) (\q:prod(complex,complex). (#forall:fun(fun(prod(complex,complex),bool),bool) (\r:prod(complex,complex). ((#=:fun(complex,fun(complex,bool)) (#sdet3:fun(prod(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex))),complex) ((#,:fun(prod(complex,complex),fun(prod(prod(complex,complex),prod(complex,complex)),prod(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex))))) p:prod(complex,complex)) ((#,:fun(prod(complex,complex),fun(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex)))) q:prod(complex,complex)) r:prod(complex,complex))))) (#det3:fun(prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,complex)))))))),complex) ((#,:fun(complex,fun(prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,complex))))))),prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,complex)))))))))) (#FST:fun(prod(complex,complex),complex) p:prod(complex,complex))) ((#,:fun(complex,fun(prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,complex)))))),prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,complex))))))))) (#SND:fun(prod(complex,complex),complex) p:prod(complex,complex))) ((#,:fun(complex,fun(prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,complex))))),prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,complex)))))))) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#,:fun(complex,fun(prod(complex,prod(complex,prod(complex,prod(complex,complex)))),prod(complex,prod(complex,prod(complex,prod(complex,prod(complex,complex))))))) (#FST:fun(prod(complex,complex),complex) q:prod(complex,complex))) ((#,:fun(complex,fun(prod(complex,prod(complex,prod(complex,complex))),prod(complex,prod(complex,prod(complex,prod(complex,complex)))))) (#SND:fun(prod(complex,complex),complex) q:prod(complex,complex))) ((#,:fun(complex,fun(prod(complex,prod(complex,complex)),prod(complex,prod(complex,prod(complex,complex))))) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#,:fun(complex,fun(prod(complex,complex),prod(complex,prod(complex,complex)))) (#FST:fun(prod(complex,complex),complex) r:prod(complex,complex))) ((#,:fun(complex,fun(complex,prod(complex,complex))) (#SND:fun(prod(complex,complex),complex) r:prod(complex,complex))) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))))))))))))
      #|SDET3_PERMUTE_1 =  |- ((#=:fun(complex,fun(complex,bool)) (#sdet3:fun(prod(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex))),complex) ((#,:fun(prod(complex,complex),fun(prod(prod(complex,complex),prod(complex,complex)),prod(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex))))) p:prod(complex,complex)) ((#,:fun(prod(complex,complex),fun(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex)))) q:prod(complex,complex)) r:prod(complex,complex))))) (#sdet3:fun(prod(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex))),complex) ((#,:fun(prod(complex,complex),fun(prod(prod(complex,complex),prod(complex,complex)),prod(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex))))) q:prod(complex,complex)) ((#,:fun(prod(complex,complex),fun(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex)))) r:prod(complex,complex)) p:prod(complex,complex)))))
      #|SDET3_PERMUTE_2 =  |- ((#=:fun(complex,fun(complex,bool)) (#sdet3:fun(prod(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex))),complex) ((#,:fun(prod(complex,complex),fun(prod(prod(complex,complex),prod(complex,complex)),prod(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex))))) p:prod(complex,complex)) ((#,:fun(prod(complex,complex),fun(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex)))) q:prod(complex,complex)) r:prod(complex,complex))))) (#complex_neg:fun(complex,complex) (#sdet3:fun(prod(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex))),complex) ((#,:fun(prod(complex,complex),fun(prod(prod(complex,complex),prod(complex,complex)),prod(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex))))) p:prod(complex,complex)) ((#,:fun(prod(complex,complex),fun(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex)))) r:prod(complex,complex)) q:prod(complex,complex))))))
      #|SDET_SUM =  |- ((#=:fun(complex,fun(complex,bool)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) ((#complex_sub:fun(complex,fun(complex,complex)) (#sdet3:fun(prod(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex))),complex) ((#,:fun(prod(complex,complex),fun(prod(prod(complex,complex),prod(complex,complex)),prod(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex))))) p:prod(complex,complex)) ((#,:fun(prod(complex,complex),fun(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex)))) q:prod(complex,complex)) r:prod(complex,complex))))) (#sdet3:fun(prod(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex))),complex) ((#,:fun(prod(complex,complex),fun(prod(prod(complex,complex),prod(complex,complex)),prod(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex))))) t:prod(complex,complex)) ((#,:fun(prod(complex,complex),fun(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex)))) q:prod(complex,complex)) r:prod(complex,complex)))))) (#sdet3:fun(prod(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex))),complex) ((#,:fun(prod(complex,complex),fun(prod(prod(complex,complex),prod(complex,complex)),prod(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex))))) p:prod(complex,complex)) ((#,:fun(prod(complex,complex),fun(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex)))) t:prod(complex,complex)) r:prod(complex,complex)))))) (#sdet3:fun(prod(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex))),complex) ((#,:fun(prod(complex,complex),fun(prod(prod(complex,complex),prod(complex,complex)),prod(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex))))) p:prod(complex,complex)) ((#,:fun(prod(complex,complex),fun(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex)))) q:prod(complex,complex)) t:prod(complex,complex)))))) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))
      #|SDET_CRAMER =  |- ((#=:fun(complex,fun(complex,bool)) ((#complex_mul:fun(complex,fun(complex,complex)) (#sdet3:fun(prod(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex))),complex) ((#,:fun(prod(complex,complex),fun(prod(prod(complex,complex),prod(complex,complex)),prod(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex))))) s:prod(complex,complex)) ((#,:fun(prod(complex,complex),fun(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex)))) t:prod(complex,complex)) q:prod(complex,complex))))) (#sdet3:fun(prod(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex))),complex) ((#,:fun(prod(complex,complex),fun(prod(prod(complex,complex),prod(complex,complex)),prod(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex))))) t:prod(complex,complex)) ((#,:fun(prod(complex,complex),fun(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex)))) p:prod(complex,complex)) r:prod(complex,complex)))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#sdet3:fun(prod(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex))),complex) ((#,:fun(prod(complex,complex),fun(prod(prod(complex,complex),prod(complex,complex)),prod(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex))))) t:prod(complex,complex)) ((#,:fun(prod(complex,complex),fun(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex)))) q:prod(complex,complex)) r:prod(complex,complex))))) (#sdet3:fun(prod(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex))),complex) ((#,:fun(prod(complex,complex),fun(prod(prod(complex,complex),prod(complex,complex)),prod(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex))))) s:prod(complex,complex)) ((#,:fun(prod(complex,complex),fun(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex)))) t:prod(complex,complex)) p:prod(complex,complex)))))) ((#complex_mul:fun(complex,fun(complex,complex)) (#sdet3:fun(prod(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex))),complex) ((#,:fun(prod(complex,complex),fun(prod(prod(complex,complex),prod(complex,complex)),prod(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex))))) t:prod(complex,complex)) ((#,:fun(prod(complex,complex),fun(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex)))) p:prod(complex,complex)) q:prod(complex,complex))))) (#sdet3:fun(prod(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex))),complex) ((#,:fun(prod(complex,complex),fun(prod(prod(complex,complex),prod(complex,complex)),prod(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex))))) s:prod(complex,complex)) ((#,:fun(prod(complex,complex),fun(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex)))) t:prod(complex,complex)) r:prod(complex,complex)))))))
      #|SDET_NZ =  |- (#forall:fun(fun(prod(complex,complex),bool),bool) (\p:prod(complex,complex). (#forall:fun(fun(prod(complex,complex),bool),bool) (\q:prod(complex,complex). (#forall:fun(fun(prod(complex,complex),bool),bool) (\r:prod(complex,complex). ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(complex,fun(complex,bool)) (#sdet3:fun(prod(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex))),complex) ((#,:fun(prod(complex,complex),fun(prod(prod(complex,complex),prod(complex,complex)),prod(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex))))) p:prod(complex,complex)) ((#,:fun(prod(complex,complex),fun(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex)))) q:prod(complex,complex)) r:prod(complex,complex))))) (#Cx:fun(real,complex) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(prod(complex,complex),fun(prod(complex,complex),bool)) p:prod(complex,complex)) q:prod(complex,complex)))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(prod(complex,complex),fun(prod(complex,complex),bool)) q:prod(complex,complex)) r:prod(complex,complex)))) (#~:fun(bool,bool) ((#=:fun(prod(complex,complex),fun(prod(complex,complex),bool)) r:prod(complex,complex)) p:prod(complex,complex))))))))))))
      #|SDET_LINCOMB =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(complex,fun(complex,bool)) ((#complex_mul:fun(complex,fun(complex,complex)) (#FST:fun(prod(complex,complex),complex) p:prod(complex,complex))) (#sdet3:fun(prod(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex))),complex) ((#,:fun(prod(complex,complex),fun(prod(prod(complex,complex),prod(complex,complex)),prod(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex))))) i:prod(complex,complex)) ((#,:fun(prod(complex,complex),fun(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex)))) j:prod(complex,complex)) k:prod(complex,complex)))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#FST:fun(prod(complex,complex),complex) i:prod(complex,complex))) (#sdet3:fun(prod(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex))),complex) ((#,:fun(prod(complex,complex),fun(prod(prod(complex,complex),prod(complex,complex)),prod(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex))))) j:prod(complex,complex)) ((#,:fun(prod(complex,complex),fun(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex)))) k:prod(complex,complex)) p:prod(complex,complex)))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#FST:fun(prod(complex,complex),complex) j:prod(complex,complex))) (#sdet3:fun(prod(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex))),complex) ((#,:fun(prod(complex,complex),fun(prod(prod(complex,complex),prod(complex,complex)),prod(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex))))) k:prod(complex,complex)) ((#,:fun(prod(complex,complex),fun(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex)))) i:prod(complex,complex)) p:prod(complex,complex)))))) ((#complex_mul:fun(complex,fun(complex,complex)) (#FST:fun(prod(complex,complex),complex) k:prod(complex,complex))) (#sdet3:fun(prod(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex))),complex) ((#,:fun(prod(complex,complex),fun(prod(prod(complex,complex),prod(complex,complex)),prod(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex))))) i:prod(complex,complex)) ((#,:fun(prod(complex,complex),fun(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex)))) j:prod(complex,complex)) p:prod(complex,complex))))))))) ((#=:fun(complex,fun(complex,bool)) ((#complex_mul:fun(complex,fun(complex,complex)) (#SND:fun(prod(complex,complex),complex) p:prod(complex,complex))) (#sdet3:fun(prod(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex))),complex) ((#,:fun(prod(complex,complex),fun(prod(prod(complex,complex),prod(complex,complex)),prod(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex))))) i:prod(complex,complex)) ((#,:fun(prod(complex,complex),fun(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex)))) j:prod(complex,complex)) k:prod(complex,complex)))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#SND:fun(prod(complex,complex),complex) i:prod(complex,complex))) (#sdet3:fun(prod(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex))),complex) ((#,:fun(prod(complex,complex),fun(prod(prod(complex,complex),prod(complex,complex)),prod(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex))))) j:prod(complex,complex)) ((#,:fun(prod(complex,complex),fun(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex)))) k:prod(complex,complex)) p:prod(complex,complex)))))) ((#complex_add:fun(complex,fun(complex,complex)) ((#complex_mul:fun(complex,fun(complex,complex)) (#SND:fun(prod(complex,complex),complex) j:prod(complex,complex))) (#sdet3:fun(prod(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex))),complex) ((#,:fun(prod(complex,complex),fun(prod(prod(complex,complex),prod(complex,complex)),prod(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex))))) k:prod(complex,complex)) ((#,:fun(prod(complex,complex),fun(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex)))) i:prod(complex,complex)) p:prod(complex,complex)))))) ((#complex_mul:fun(complex,fun(complex,complex)) (#SND:fun(prod(complex,complex),complex) k:prod(complex,complex))) (#sdet3:fun(prod(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex))),complex) ((#,:fun(prod(complex,complex),fun(prod(prod(complex,complex),prod(complex,complex)),prod(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex))))) i:prod(complex,complex)) ((#,:fun(prod(complex,complex),fun(prod(complex,complex),prod(prod(complex,complex),prod(complex,complex)))) j:prod(complex,complex)) p:prod(complex,complex)))))))))
      #|collinear =  |- (#forall:fun(fun(prod(real,real),bool),bool) (\a:prod(real,real). (#forall:fun(fun(prod(real,real),bool),bool) (\b:prod(real,real). (#forall:fun(fun(prod(real,real),bool),bool) (\c:prod(real,real). ((#=:fun(bool,fun(bool,bool)) (((#collinear:fun(prod(real,real),fun(prod(real,real),fun(prod(real,real),bool))) a:prod(real,real)) b:prod(real,real)) c:prod(real,real))) ((#=:fun(real,fun(real,bool)) ((#real_mul:fun(real,fun(real,real)) ((#real_sub:fun(real,fun(real,real)) (#FST:fun(prod(real,real),real) a:prod(real,real))) (#FST:fun(prod(real,real),real) b:prod(real,real)))) ((#real_sub:fun(real,fun(real,real)) (#SND:fun(prod(real,real),real) b:prod(real,real))) (#SND:fun(prod(real,real),real) c:prod(real,real))))) ((#real_mul:fun(real,fun(real,real)) ((#real_sub:fun(real,fun(real,real)) (#SND:fun(prod(real,real),real) a:prod(real,real))) (#SND:fun(prod(real,real),real) b:prod(real,real)))) ((#real_sub:fun(real,fun(real,real)) (#FST:fun(prod(real,real),real) b:prod(real,real))) (#FST:fun(prod(real,real),real) c:prod(real,real))))))))))))
      #|parallel =  |- (#forall:fun(fun(prod(real,real),bool),bool) (\a:prod(real,real). (#forall:fun(fun(prod(real,real),bool),bool) (\b:prod(real,real). (#forall:fun(fun(prod(real,real),bool),bool) (\c:prod(real,real). (#forall:fun(fun(prod(real,real),bool),bool) (\d:prod(real,real). ((#=:fun(bool,fun(bool,bool)) ((#parallel:fun(prod(prod(real,real),prod(real,real)),fun(prod(prod(real,real),prod(real,real)),bool)) ((#,:fun(prod(real,real),fun(prod(real,real),prod(prod(real,real),prod(real,real)))) a:prod(real,real)) b:prod(real,real))) ((#,:fun(prod(real,real),fun(prod(real,real),prod(prod(real,real),prod(real,real)))) c:prod(real,real)) d:prod(real,real)))) ((#=:fun(real,fun(real,bool)) ((#real_mul:fun(real,fun(real,real)) ((#real_sub:fun(real,fun(real,real)) (#FST:fun(prod(real,real),real) a:prod(real,real))) (#FST:fun(prod(real,real),real) b:prod(real,real)))) ((#real_sub:fun(real,fun(real,real)) (#SND:fun(prod(real,real),real) c:prod(real,real))) (#SND:fun(prod(real,real),real) d:prod(real,real))))) ((#real_mul:fun(real,fun(real,real)) ((#real_sub:fun(real,fun(real,real)) (#SND:fun(prod(real,real),real) a:prod(real,real))) (#SND:fun(prod(real,real),real) b:prod(real,real)))) ((#real_sub:fun(real,fun(real,real)) (#FST:fun(prod(real,real),real) c:prod(real,real))) (#FST:fun(prod(real,real),real) d:prod(real,real))))))))))))))
      #|perpendicular =  |- (#forall:fun(fun(prod(real,real),bool),bool) (\a:prod(real,real). (#forall:fun(fun(prod(real,real),bool),bool) (\b:prod(real,real). (#forall:fun(fun(prod(real,real),bool),bool) (\c:prod(real,real). (#forall:fun(fun(prod(real,real),bool),bool) (\d:prod(real,real). ((#=:fun(bool,fun(bool,bool)) ((#perpendicular:fun(prod(prod(real,real),prod(real,real)),fun(prod(prod(real,real),prod(real,real)),bool)) ((#,:fun(prod(real,real),fun(prod(real,real),prod(prod(real,real),prod(real,real)))) a:prod(real,real)) b:prod(real,real))) ((#,:fun(prod(real,real),fun(prod(real,real),prod(prod(real,real),prod(real,real)))) c:prod(real,real)) d:prod(real,real)))) ((#=:fun(real,fun(real,bool)) ((#real_add:fun(real,fun(real,real)) ((#real_mul:fun(real,fun(real,real)) ((#real_sub:fun(real,fun(real,real)) (#FST:fun(prod(real,real),real) a:prod(real,real))) (#FST:fun(prod(real,real),real) b:prod(real,real)))) ((#real_sub:fun(real,fun(real,real)) (#FST:fun(prod(real,real),real) c:prod(real,real))) (#FST:fun(prod(real,real),real) d:prod(real,real))))) ((#real_mul:fun(real,fun(real,real)) ((#real_sub:fun(real,fun(real,real)) (#SND:fun(prod(real,real),real) a:prod(real,real))) (#SND:fun(prod(real,real),real) b:prod(real,real)))) ((#real_sub:fun(real,fun(real,real)) (#SND:fun(prod(real,real),real) c:prod(real,real))) (#SND:fun(prod(real,real),real) d:prod(real,real)))))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))))))))))
      #|oncircle_with_diagonal =  |- (#forall:fun(fun(prod(real,real),bool),bool) (\b:prod(real,real). (#forall:fun(fun(prod(real,real),bool),bool) (\c:prod(real,real). (#forall:fun(fun(prod(real,real),bool),bool) (\a:prod(real,real). ((#=:fun(bool,fun(bool,bool)) ((#oncircle_with_diagonal:fun(prod(real,real),fun(prod(prod(real,real),prod(real,real)),bool)) a:prod(real,real)) ((#,:fun(prod(real,real),fun(prod(real,real),prod(prod(real,real),prod(real,real)))) b:prod(real,real)) c:prod(real,real)))) ((#perpendicular:fun(prod(prod(real,real),prod(real,real)),fun(prod(prod(real,real),prod(real,real)),bool)) ((#,:fun(prod(real,real),fun(prod(real,real),prod(prod(real,real),prod(real,real)))) b:prod(real,real)) a:prod(real,real))) ((#,:fun(prod(real,real),fun(prod(real,real),prod(prod(real,real),prod(real,real)))) c:prod(real,real)) a:prod(real,real))))))))))
      #|length =  |- (#forall:fun(fun(prod(real,real),bool),bool) (\a:prod(real,real). (#forall:fun(fun(prod(real,real),bool),bool) (\b:prod(real,real). ((#=:fun(real,fun(real,bool)) (#length:fun(prod(prod(real,real),prod(real,real)),real) ((#,:fun(prod(real,real),fun(prod(real,real),prod(prod(real,real),prod(real,real)))) a:prod(real,real)) b:prod(real,real)))) (#sqrt:fun(real,real) ((#real_add:fun(real,fun(real,real)) ((#real_pow:fun(real,fun(num,real)) ((#real_sub:fun(real,fun(real,real)) (#FST:fun(prod(real,real),real) a:prod(real,real))) (#FST:fun(prod(real,real),real) b:prod(real,real)))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#real_pow:fun(real,fun(num,real)) ((#real_sub:fun(real,fun(real,real)) (#SND:fun(prod(real,real),real) a:prod(real,real))) (#SND:fun(prod(real,real),real) b:prod(real,real)))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))))
      #|lengths_eq =  |- (#forall:fun(fun(prod(real,real),bool),bool) (\a:prod(real,real). (#forall:fun(fun(prod(real,real),bool),bool) (\b:prod(real,real). (#forall:fun(fun(prod(real,real),bool),bool) (\c:prod(real,real). (#forall:fun(fun(prod(real,real),bool),bool) (\d:prod(real,real). ((#=:fun(bool,fun(bool,bool)) ((#lengths_eq:fun(prod(prod(real,real),prod(real,real)),fun(prod(prod(real,real),prod(real,real)),bool)) ((#,:fun(prod(real,real),fun(prod(real,real),prod(prod(real,real),prod(real,real)))) a:prod(real,real)) b:prod(real,real))) ((#,:fun(prod(real,real),fun(prod(real,real),prod(prod(real,real),prod(real,real)))) c:prod(real,real)) d:prod(real,real)))) ((#=:fun(real,fun(real,bool)) ((#real_add:fun(real,fun(real,real)) ((#real_pow:fun(real,fun(num,real)) ((#real_sub:fun(real,fun(real,real)) (#FST:fun(prod(real,real),real) a:prod(real,real))) (#FST:fun(prod(real,real),real) b:prod(real,real)))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#real_pow:fun(real,fun(num,real)) ((#real_sub:fun(real,fun(real,real)) (#SND:fun(prod(real,real),real) a:prod(real,real))) (#SND:fun(prod(real,real),real) b:prod(real,real)))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#real_add:fun(real,fun(real,real)) ((#real_pow:fun(real,fun(num,real)) ((#real_sub:fun(real,fun(real,real)) (#FST:fun(prod(real,real),real) c:prod(real,real))) (#FST:fun(prod(real,real),real) d:prod(real,real)))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#real_pow:fun(real,fun(num,real)) ((#real_sub:fun(real,fun(real,real)) (#SND:fun(prod(real,real),real) c:prod(real,real))) (#SND:fun(prod(real,real),real) d:prod(real,real)))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))))))))
      #|is_midpoint =  |- (#forall:fun(fun(prod(real,real),bool),bool) (\b:prod(real,real). (#forall:fun(fun(prod(real,real),bool),bool) (\a:prod(real,real). (#forall:fun(fun(prod(real,real),bool),bool) (\c:prod(real,real). ((#=:fun(bool,fun(bool,bool)) ((#is_midpoint:fun(prod(real,real),fun(prod(prod(real,real),prod(real,real)),bool)) b:prod(real,real)) ((#,:fun(prod(real,real),fun(prod(real,real),prod(prod(real,real),prod(real,real)))) a:prod(real,real)) c:prod(real,real)))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(real,fun(real,bool)) ((#real_mul:fun(real,fun(real,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) (#FST:fun(prod(real,real),real) b:prod(real,real)))) ((#real_add:fun(real,fun(real,real)) (#FST:fun(prod(real,real),real) a:prod(real,real))) (#FST:fun(prod(real,real),real) c:prod(real,real))))) ((#=:fun(real,fun(real,bool)) ((#real_mul:fun(real,fun(real,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) (#SND:fun(prod(real,real),real) b:prod(real,real)))) ((#real_add:fun(real,fun(real,real)) (#SND:fun(prod(real,real),real) a:prod(real,real))) (#SND:fun(prod(real,real),real) c:prod(real,real))))))))))))
      #|is_intersection =  |- (#forall:fun(fun(prod(real,real),bool),bool) (\a:prod(real,real). (#forall:fun(fun(prod(real,real),bool),bool) (\b:prod(real,real). (#forall:fun(fun(prod(real,real),bool),bool) (\c:prod(real,real). (#forall:fun(fun(prod(real,real),bool),bool) (\p:prod(real,real). (#forall:fun(fun(prod(real,real),bool),bool) (\d:prod(real,real). ((#=:fun(bool,fun(bool,bool)) (((#is_intersection:fun(prod(real,real),fun(prod(prod(real,real),prod(real,real)),fun(prod(prod(real,real),prod(real,real)),bool))) p:prod(real,real)) ((#,:fun(prod(real,real),fun(prod(real,real),prod(prod(real,real),prod(real,real)))) a:prod(real,real)) b:prod(real,real))) ((#,:fun(prod(real,real),fun(prod(real,real),prod(prod(real,real),prod(real,real)))) c:prod(real,real)) d:prod(real,real)))) ((#/\:fun(bool,fun(bool,bool)) (((#collinear:fun(prod(real,real),fun(prod(real,real),fun(prod(real,real),bool))) a:prod(real,real)) p:prod(real,real)) b:prod(real,real))) (((#collinear:fun(prod(real,real),fun(prod(real,real),fun(prod(real,real),bool))) c:prod(real,real)) p:prod(real,real)) d:prod(real,real))))))))))))))
      #|isotropic =  |- (#forall:fun(fun(prod(real,real),bool),bool) (\a:prod(real,real). (#forall:fun(fun(prod(real,real),bool),bool) (\b:prod(real,real). ((#=:fun(bool,fun(bool,bool)) (#isotropic:fun(prod(prod(real,real),prod(real,real)),bool) ((#,:fun(prod(real,real),fun(prod(real,real),prod(prod(real,real),prod(real,real)))) a:prod(real,real)) b:prod(real,real)))) ((#perpendicular:fun(prod(prod(real,real),prod(real,real)),fun(prod(prod(real,real),prod(real,real)),bool)) ((#,:fun(prod(real,real),fun(prod(real,real),prod(prod(real,real),prod(real,real)))) a:prod(real,real)) b:prod(real,real))) ((#,:fun(prod(real,real),fun(prod(real,real),prod(prod(real,real),prod(real,real)))) a:prod(real,real)) b:prod(real,real))))))))
      #|distinctpairs =  |- (#forall:fun(fun(list(prod(prod(real,real),prod(real,real))),bool),bool) (\pprs:list(prod(prod(real,real),prod(real,real))). ((#=:fun(bool,fun(bool,bool)) (#distinctpairs:fun(list(prod(prod(real,real),prod(real,real))),bool) pprs:list(prod(prod(real,real),prod(real,real))))) (#~:fun(bool,bool) ((#=:fun(real,fun(real,bool)) (((#ITLIST:fun(fun(prod(prod(real,real),prod(real,real)),fun(real,real)),fun(list(prod(prod(real,real),prod(real,real))),fun(real,real))) (#GABS:fun(fun(fun(prod(prod(real,real),prod(real,real)),fun(real,real)),bool),fun(prod(prod(real,real),prod(real,real)),fun(real,real))) (\f:fun(prod(prod(real,real),prod(real,real)),fun(real,real)). (#forall:fun(fun(prod(real,real),bool),bool) (\a:prod(real,real). (#forall:fun(fun(prod(real,real),bool),bool) (\b:prod(real,real). ((#GEQ:fun(fun(real,real),fun(fun(real,real),bool)) (f:fun(prod(prod(real,real),prod(real,real)),fun(real,real)) ((#,:fun(prod(real,real),fun(prod(real,real),prod(prod(real,real),prod(real,real)))) a:prod(real,real)) b:prod(real,real)))) (\pr:real. ((#real_mul:fun(real,fun(real,real)) ((#real_add:fun(real,fun(real,real)) ((#real_pow:fun(real,fun(num,real)) ((#real_sub:fun(real,fun(real,real)) (#FST:fun(prod(real,real),real) a:prod(real,real))) (#FST:fun(prod(real,real),real) b:prod(real,real)))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#real_pow:fun(real,fun(num,real)) ((#real_sub:fun(real,fun(real,real)) (#SND:fun(prod(real,real),real) a:prod(real,real))) (#SND:fun(prod(real,real),real) b:prod(real,real)))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) pr:real)))))))))) pprs:list(prod(prod(real,real),prod(real,real)))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))))))
      #|PAIR_BETA_THM =  |- ((#=:fun('?1,fun('?1,bool)) ((#GABS:fun(fun(fun(prod('?2,'?3),'?1),bool),fun(prod('?2,'?3),'?1)) (\f:fun(prod('?2,'?3),'?1). (#forall:fun(fun('?2,bool),bool) (\x:'?2. (#forall:fun(fun('?3,bool),bool) (\y:'?3. ((#GEQ:fun('?1,fun('?1,bool)) (f:fun(prod('?2,'?3),'?1) ((#,:fun('?2,fun('?3,prod('?2,'?3))) x:'?2) y:'?3))) ((P:fun('?2,fun('?3,'?1)) x:'?2) y:'?3)))))))) ((#,:fun('?2,fun('?3,prod('?2,'?3))) a:'?2) b:'?3))) ((P:fun('?2,fun('?3,'?1)) a:'?2) b:'?3))
      #|CENTROID =  |- ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#is_midpoint:fun(prod(real,real),fun(prod(prod(real,real),prod(real,real)),bool)) d:prod(real,real)) ((#,:fun(prod(real,real),fun(prod(real,real),prod(prod(real,real),prod(real,real)))) b:prod(real,real)) c:prod(real,real)))) ((#/\:fun(bool,fun(bool,bool)) ((#is_midpoint:fun(prod(real,real),fun(prod(prod(real,real),prod(real,real)),bool)) e:prod(real,real)) ((#,:fun(prod(real,real),fun(prod(real,real),prod(prod(real,real),prod(real,real)))) a:prod(real,real)) c:prod(real,real)))) ((#/\:fun(bool,fun(bool,bool)) ((#is_midpoint:fun(prod(real,real),fun(prod(prod(real,real),prod(real,real)),bool)) f:prod(real,real)) ((#,:fun(prod(real,real),fun(prod(real,real),prod(prod(real,real),prod(real,real)))) a:prod(real,real)) b:prod(real,real)))) (((#is_intersection:fun(prod(real,real),fun(prod(prod(real,real),prod(real,real)),fun(prod(prod(real,real),prod(real,real)),bool))) m:prod(real,real)) ((#,:fun(prod(real,real),fun(prod(real,real),prod(prod(real,real),prod(real,real)))) b:prod(real,real)) e:prod(real,real))) ((#,:fun(prod(real,real),fun(prod(real,real),prod(prod(real,real),prod(real,real)))) a:prod(real,real)) d:prod(real,real))))))) (((#collinear:fun(prod(real,real),fun(prod(real,real),fun(prod(real,real),bool))) c:prod(real,real)) f:prod(real,real)) m:prod(real,real)))
      #|GAUSS =  |- ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (((#collinear:fun(prod(real,real),fun(prod(real,real),fun(prod(real,real),bool))) x:prod(real,real)) a0:prod(real,real)) a3:prod(real,real))) ((#/\:fun(bool,fun(bool,bool)) (((#collinear:fun(prod(real,real),fun(prod(real,real),fun(prod(real,real),bool))) x:prod(real,real)) a1:prod(real,real)) a2:prod(real,real))) ((#/\:fun(bool,fun(bool,bool)) (((#collinear:fun(prod(real,real),fun(prod(real,real),fun(prod(real,real),bool))) y:prod(real,real)) a2:prod(real,real)) a3:prod(real,real))) ((#/\:fun(bool,fun(bool,bool)) (((#collinear:fun(prod(real,real),fun(prod(real,real),fun(prod(real,real),bool))) y:prod(real,real)) a1:prod(real,real)) a0:prod(real,real))) ((#/\:fun(bool,fun(bool,bool)) ((#is_midpoint:fun(prod(real,real),fun(prod(prod(real,real),prod(real,real)),bool)) m1:prod(real,real)) ((#,:fun(prod(real,real),fun(prod(real,real),prod(prod(real,real),prod(real,real)))) a1:prod(real,real)) a3:prod(real,real)))) ((#/\:fun(bool,fun(bool,bool)) ((#is_midpoint:fun(prod(real,real),fun(prod(prod(real,real),prod(real,real)),bool)) m2:prod(real,real)) ((#,:fun(prod(real,real),fun(prod(real,real),prod(prod(real,real),prod(real,real)))) a0:prod(real,real)) a2:prod(real,real)))) ((#is_midpoint:fun(prod(real,real),fun(prod(prod(real,real),prod(real,real)),bool)) m3:prod(real,real)) ((#,:fun(prod(real,real),fun(prod(real,real),prod(prod(real,real),prod(real,real)))) x:prod(real,real)) y:prod(real,real)))))))))) (((#collinear:fun(prod(real,real),fun(prod(real,real),fun(prod(real,real),bool))) m1:prod(real,real)) m2:prod(real,real)) m3:prod(real,real)))
      #|types = complex/0 metric/1 topology/1 tybit1/1 tybit0/1 finite_prod/2 finite_diff/2 finite_sum/2 cart/2 finite_image/1 int/0 real/0 hreal/0 nadd/0 char/0 list/1 option/1 sum/2 recspace/1 num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = distinctpairs isotropic is_intersection is_midpoint lengths_eq length oncircle_with_diagonal perpendicular parallel collinear sdet3 det3 constant degree normalize order poly_divides poly_exp poly_mul poly_neg poly_cmul poly_add poly unwinding clog csin ccos cexp csqrt cnj complex_pow complex_div complex_inv complex_mul complex_sub complex_add complex_neg Cx ii complex_norm Im Re coords complex frac floor rational integral integrable defint rsum fine gauge tdiv dsize division atn acs asn tan pi root ln cos sin exp diffs differentiable contl diffl tends_real_real suminf summable sums mono subseq lim cauchy convergent tends_num_real tendsto bounded tends dorder mr1 ball mtop mdist metric ismet limpt closed neigh open topology istopology re_compl re_subset re_universe re_null re_intersect re_union re_Union psum superadmissible tailadmissible admissible CASEWISE PCROSS vector mktybit1 _100531 _dest_tybit1 _mk_tybit1 mktybit0 _100512 _dest_tybit0 _mk_tybit0 dest_finite_prod mk_finite_prod dest_finite_diff mk_finite_diff sndcart fstcart pastecart dest_finite_sum mk_finite_sum lambda $ dest_cart mk_cart dest_finite_image finite_index dimindex polynomial_function sum nsum isum product iproduct nproduct iterato iterate support monoidal neutral .. has_sup has_inf inf sup COUNTABLE >_c >=_c =_c <_c <=_c ARBITRARY INTERSECTION_OF UNION_OF pairwise list_of_set set_of_list disjoint_union product_map cartesian_product RESTRICTION EXTENSIONAL ARB CROSS HAS_SIZE CARD ITSET FINREC REST CHOICE BIJ SURJ INJ IMAGE INFINITE FINITE SING DISJOINT PSUBSET SUBSET DELETE DIFF INTERS INTER UNIONS UNION UNIV INSERT EMPTY SETSPEC GSPEC IN real_zpow prime num_lcm num_gcd num_coprime num_mod num_divides num_of_int int_lcm int_gcd int_coprime int_mod int_divides real_mod == rem div int_pow int_min int_max int_sgn int_abs int_mul int_sub int_add int_neg int_of_num int_gt int_ge int_lt int_le real_of_int int_of_real integer DECIMAL sqrt real_sgn real_min real_max real_div real_pow real_abs real_gt real_ge real_lt real_sub real_inv real_le real_mul real_add real_neg real_of_num dest_real mk_real treal_eq treal_inv treal_le treal_mul treal_add treal_neg treal_of_num hreal_inv hreal_le hreal_mul hreal_add hreal_of_num dest_hreal mk_hreal nadd_inv nadd_rinv nadd_mul nadd_add nadd_le nadd_of_num nadd_eq dest_nadd mk_nadd is_nadd dist ASCII _22943 _dest_char _mk_char list_of_seq PAIRWISE ALLPAIRS ZIP ITLIST2 ASSOC FILTER EL MAP2 ALL2 MEM ITLIST EX ALL NULL REPLICATE BUTLAST LAST MAP LENGTH REVERSE APPEND TL HD ISO CONS NIL _dest_list _mk_list SOME NONE _dest_option _mk_option OUTR OUTL INR INL _dest_sum _mk_sum FNIL FCONS CONSTR BOTTOM _dest_rec _mk_rec ZRECSPACE ZBOT ZCONSTR INJP INJF INJA INJN NUMRIGHT NUMLEFT NUMSUM NUMSND NUMFST NUMPAIR MEASURE WF minimal MOD DIV FACT - ODD EVEN MIN MAX > >= < <= EXP * + PRE BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 361
      #|Warning: inventing type variables
      #|counter_tyvar = zz_counter:'?4
      #|counter_genvar = _139135:bool
      #|
    ),
  )
}

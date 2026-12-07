// Load-fidelity test for Examples/rectypes.ml: replays tools/ocaml_ref/Examples_rectypes_ref.ml
// (keep in sync; refresh with tools/ocaml_ref/refresh_ref.py).

///|
using @testkit {stm, sthm}

///|
test "Examples/rectypes matches Examples/rectypes.ml" {
  @rectypes.load()
  let log = @testkit.Log::new()
  log.capture_reports()
  for
    th in [
      "simp", "theorems", "ind_defs", "class", "trivia", "canon", "meson", "firstorder",
      "metis", "thecops", "quot", "impconv", "pair", "compute", "nums", "recursion",
      "arith", "wf", "calc_num", "normalizer", "grobner", "ind_types", "lists", "realax",
      "calc_int", "realarith", "real", "calc_rat", "int", "sets", "iterate", "cart",
      "define", "Examples/rectypes",
    ] {
    log.show_theory_output(th)
  }
  log.show_theory_trace("Examples/rectypes")
  log.capture_stdout()
  // BEGIN generated theorem list
  log.attempt("term_INDUCTION", () => sthm(@rectypes.thm("term_INDUCTION")))
  log.attempt("term_RECURSION", () => sthm(@rectypes.thm("term_RECURSION")))
  log.attempt("bintree_INDUCTION", () => sthm(@rectypes.thm("bintree_INDUCTION")))
  log.attempt("bintree_RECURSION", () => sthm(@rectypes.thm("bintree_RECURSION")))
  log.attempt("etree_INDUCTION", () => sthm(@rectypes.thm("etree_INDUCTION")))
  log.attempt("etree_RECURSION", () => sthm(@rectypes.thm("etree_RECURSION")))
  log.attempt("ptree_INDUCTION", () => sthm(@rectypes.thm("ptree_INDUCTION")))
  log.attempt("ptree_RECURSION", () => sthm(@rectypes.thm("ptree_RECURSION")))
  log.attempt("mut_INDUCTION", () => sthm(@rectypes.thm("mut_INDUCTION")))
  log.attempt("mut_RECURSION", () => sthm(@rectypes.thm("mut_RECURSION")))
  log.attempt("groof_INDUCTION", () => sthm(@rectypes.thm("groof_INDUCTION")))
  log.attempt("groof_RECURSION", () => sthm(@rectypes.thm("groof_RECURSION")))
  log.attempt("biterm_INDUCTION", () => sthm(@rectypes.thm("biterm_INDUCTION")))
  log.attempt("biterm_RECURSION", () => sthm(@rectypes.thm("biterm_RECURSION")))
  log.attempt("triterm_INDUCTION", () => sthm(@rectypes.thm("triterm_INDUCTION")))
  log.attempt("triterm_RECURSION", () => sthm(@rectypes.thm("triterm_RECURSION")))
  log.attempt("xtree_INDUCTION", () => sthm(@rectypes.thm("xtree_INDUCTION")))
  log.attempt("xtree_RECURSION", () => sthm(@rectypes.thm("xtree_RECURSION")))
  log.attempt("simper_INDUCTION", () => sthm(@rectypes.thm("simper_INDUCTION")))
  log.attempt("simper_RECURSION", () => sthm(@rectypes.thm("simper_RECURSION")))
  log.attempt("array_INDUCTION", () => sthm(@rectypes.thm("array_INDUCTION")))
  log.attempt("array_RECURSION", () => sthm(@rectypes.thm("array_RECURSION")))
  log.attempt("value_INDUCTION", () => sthm(@rectypes.thm("value_INDUCTION")))
  log.attempt("value_RECURSION", () => sthm(@rectypes.thm("value_RECURSION")))
  log.attempt("example_INDUCTION", () => sthm(@rectypes.thm("example_INDUCTION")))
  log.attempt("example_RECURSION", () => sthm(@rectypes.thm("example_RECURSION")))
  log.attempt("zonk_INDUCTION", () => sthm(@rectypes.thm("zonk_INDUCTION")))
  log.attempt("zonk_RECURSION", () => sthm(@rectypes.thm("zonk_RECURSION")))
  log.attempt("string_INDUCTION", () => sthm(@rectypes.thm("string_INDUCTION")))
  log.attempt("string_RECURSION", () => sthm(@rectypes.thm("string_RECURSION")))
  log.attempt("strid_INDUCTION", () => sthm(@rectypes.thm("strid_INDUCTION")))
  log.attempt("strid_RECURSION", () => sthm(@rectypes.thm("strid_RECURSION")))
  log.attempt("nonemptylist_INDUCTION", () => {
    sthm(@rectypes.thm("nonemptylist_INDUCTION"))
  })
  log.attempt("nonemptylist_RECURSION", () => {
    sthm(@rectypes.thm("nonemptylist_RECURSION"))
  })
  log.attempt("long_INDUCTION", () => sthm(@rectypes.thm("long_INDUCTION")))
  log.attempt("long_RECURSION", () => sthm(@rectypes.thm("long_RECURSION")))
  log.attempt("myra_INDUCTION", () => sthm(@rectypes.thm("myra_INDUCTION")))
  log.attempt("myra_RECURSION", () => sthm(@rectypes.thm("myra_RECURSION")))
  log.attempt("daryl_INDUCTION", () => sthm(@rectypes.thm("daryl_INDUCTION")))
  log.attempt("daryl_RECURSION", () => sthm(@rectypes.thm("daryl_RECURSION")))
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
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|CPU time (user): <t>
      #|Examples/rectypes quotations (0):
      #|term_INDUCTION =  |- (#forall:fun(fun(fun(term,bool),bool),bool) (\P0:fun(term,bool). (#forall:fun(fun(fun(list(term),bool),bool),bool) (\P1:fun(list(term),bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\a:int. (P0:fun(term,bool) (#Vari:fun(int,term) a:int))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\a0:int. (#forall:fun(fun(list(term),bool),bool) (\a1:list(term). ((#==>:fun(bool,fun(bool,bool)) (P1:fun(list(term),bool) a1:list(term))) (P0:fun(term,bool) ((#Fni:fun(int,fun(list(term),term)) a0:int) a1:list(term))))))))) ((#/\:fun(bool,fun(bool,bool)) (P1:fun(list(term),bool) #NIL:list(term))) (#forall:fun(fun(term,bool),bool) (\a0:term. (#forall:fun(fun(list(term),bool),bool) (\a1:list(term). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P0:fun(term,bool) a0:term)) (P1:fun(list(term),bool) a1:list(term)))) (P1:fun(list(term),bool) ((#CONS:fun(term,fun(list(term),list(term))) a0:term) a1:list(term)))))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(term,bool),bool) (\x0:term. (P0:fun(term,bool) x0:term)))) (#forall:fun(fun(list(term),bool),bool) (\x1:list(term). (P1:fun(list(term),bool) x1:list(term))))))))))
      #|term_RECURSION =  |- (#forall:fun(fun(fun(int,'Z1),bool),bool) (\f0:fun(int,'Z1). (#forall:fun(fun(fun(int,fun(list(term),fun('Z0,'Z1))),bool),bool) (\f1:fun(int,fun(list(term),fun('Z0,'Z1))). (#forall:fun(fun('Z0,bool),bool) (\f2:'Z0. (#forall:fun(fun(fun(term,fun(list(term),fun('Z1,fun('Z0,'Z0)))),bool),bool) (\f3:fun(term,fun(list(term),fun('Z1,fun('Z0,'Z0)))). (#?:fun(fun(fun(list(term),'Z0),bool),bool) (\fn0:fun(list(term),'Z0). (#?:fun(fun(fun(term,'Z1),bool),bool) (\fn1:fun(term,'Z1). ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\a:int. ((#=:fun('Z1,fun('Z1,bool)) (fn1:fun(term,'Z1) (#Vari:fun(int,term) a:int))) (f0:fun(int,'Z1) a:int))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\a0:int. (#forall:fun(fun(list(term),bool),bool) (\a1:list(term). ((#=:fun('Z1,fun('Z1,bool)) (fn1:fun(term,'Z1) ((#Fni:fun(int,fun(list(term),term)) a0:int) a1:list(term)))) (((f1:fun(int,fun(list(term),fun('Z0,'Z1))) a0:int) a1:list(term)) (fn0:fun(list(term),'Z0) a1:list(term))))))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('Z0,fun('Z0,bool)) (fn0:fun(list(term),'Z0) #NIL:list(term))) f2:'Z0)) (#forall:fun(fun(term,bool),bool) (\a0:term. (#forall:fun(fun(list(term),bool),bool) (\a1:list(term). ((#=:fun('Z0,fun('Z0,bool)) (fn0:fun(list(term),'Z0) ((#CONS:fun(term,fun(list(term),list(term))) a0:term) a1:list(term)))) ((((f3:fun(term,fun(list(term),fun('Z1,fun('Z0,'Z0)))) a0:term) a1:list(term)) (fn1:fun(term,'Z1) a0:term)) (fn0:fun(list(term),'Z0) a1:list(term)))))))))))))))))))))))
      #|bintree_INDUCTION =  |- (#forall:fun(fun(fun(bintree,bool),bool),bool) (\P0:fun(bintree,bool). (#forall:fun(fun(fun(prod(bintree,bintree),bool),bool),bool) (\P1:fun(prod(bintree,bintree),bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P0:fun(bintree,bool) #Leafb:bintree)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(prod(bintree,bintree),bool),bool) (\a:prod(bintree,bintree). ((#==>:fun(bool,fun(bool,bool)) (P1:fun(prod(bintree,bintree),bool) a:prod(bintree,bintree))) (P0:fun(bintree,bool) (#Branchb:fun(prod(bintree,bintree),bintree) a:prod(bintree,bintree))))))) (#forall:fun(fun(bintree,bool),bool) (\a0:bintree. (#forall:fun(fun(bintree,bool),bool) (\a1:bintree. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P0:fun(bintree,bool) a0:bintree)) (P0:fun(bintree,bool) a1:bintree))) (P1:fun(prod(bintree,bintree),bool) ((#,:fun(bintree,fun(bintree,prod(bintree,bintree))) a0:bintree) a1:bintree)))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(bintree,bool),bool) (\x0:bintree. (P0:fun(bintree,bool) x0:bintree)))) (#forall:fun(fun(prod(bintree,bintree),bool),bool) (\x1:prod(bintree,bintree). (P1:fun(prod(bintree,bintree),bool) x1:prod(bintree,bintree))))))))))
      #|bintree_RECURSION =  |- (#forall:fun(fun('Z0,bool),bool) (\f0:'Z0. (#forall:fun(fun(fun(prod(bintree,bintree),fun('Z1,'Z0)),bool),bool) (\f1:fun(prod(bintree,bintree),fun('Z1,'Z0)). (#forall:fun(fun(fun(bintree,fun(bintree,fun('Z0,fun('Z0,'Z1)))),bool),bool) (\f2:fun(bintree,fun(bintree,fun('Z0,fun('Z0,'Z1)))). (#?:fun(fun(fun(bintree,'Z0),bool),bool) (\fn0:fun(bintree,'Z0). (#?:fun(fun(fun(prod(bintree,bintree),'Z1),bool),bool) (\fn1:fun(prod(bintree,bintree),'Z1). ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('Z0,fun('Z0,bool)) (fn0:fun(bintree,'Z0) #Leafb:bintree)) f0:'Z0)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(prod(bintree,bintree),bool),bool) (\a:prod(bintree,bintree). ((#=:fun('Z0,fun('Z0,bool)) (fn0:fun(bintree,'Z0) (#Branchb:fun(prod(bintree,bintree),bintree) a:prod(bintree,bintree)))) ((f1:fun(prod(bintree,bintree),fun('Z1,'Z0)) a:prod(bintree,bintree)) (fn1:fun(prod(bintree,bintree),'Z1) a:prod(bintree,bintree))))))) (#forall:fun(fun(bintree,bool),bool) (\a0:bintree. (#forall:fun(fun(bintree,bool),bool) (\a1:bintree. ((#=:fun('Z1,fun('Z1,bool)) (fn1:fun(prod(bintree,bintree),'Z1) ((#,:fun(bintree,fun(bintree,prod(bintree,bintree))) a0:bintree) a1:bintree))) ((((f2:fun(bintree,fun(bintree,fun('Z0,fun('Z0,'Z1)))) a0:bintree) a1:bintree) (fn0:fun(bintree,'Z0) a0:bintree)) (fn0:fun(bintree,'Z0) a1:bintree)))))))))))))))))))
      #|etree_INDUCTION =  |- (#forall:fun(fun(fun(etree,bool),bool),bool) (\P0:fun(etree,bool). (#forall:fun(fun(fun(sum(num,etree),bool),bool),bool) (\P1:fun(sum(num,etree),bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P0:fun(etree,bool) #Terminal:etree)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(sum(num,etree),bool),bool) (\a:sum(num,etree). ((#==>:fun(bool,fun(bool,bool)) (P1:fun(sum(num,etree),bool) a:sum(num,etree))) (P0:fun(etree,bool) (#Nonterminal:fun(sum(num,etree),etree) a:sum(num,etree))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\a:num. (P1:fun(sum(num,etree),bool) (#INL:fun(num,sum(num,etree)) a:num))))) (#forall:fun(fun(etree,bool),bool) (\a:etree. ((#==>:fun(bool,fun(bool,bool)) (P0:fun(etree,bool) a:etree)) (P1:fun(sum(num,etree),bool) (#INR:fun(etree,sum(num,etree)) a:etree))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(etree,bool),bool) (\x0:etree. (P0:fun(etree,bool) x0:etree)))) (#forall:fun(fun(sum(num,etree),bool),bool) (\x1:sum(num,etree). (P1:fun(sum(num,etree),bool) x1:sum(num,etree))))))))))
      #|etree_RECURSION =  |- (#forall:fun(fun('Z0,bool),bool) (\f0:'Z0. (#forall:fun(fun(fun(sum(num,etree),fun('Z1,'Z0)),bool),bool) (\f1:fun(sum(num,etree),fun('Z1,'Z0)). (#forall:fun(fun(fun(num,'Z1),bool),bool) (\f2:fun(num,'Z1). (#forall:fun(fun(fun(etree,fun('Z0,'Z1)),bool),bool) (\f3:fun(etree,fun('Z0,'Z1)). (#?:fun(fun(fun(etree,'Z0),bool),bool) (\fn0:fun(etree,'Z0). (#?:fun(fun(fun(sum(num,etree),'Z1),bool),bool) (\fn1:fun(sum(num,etree),'Z1). ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('Z0,fun('Z0,bool)) (fn0:fun(etree,'Z0) #Terminal:etree)) f0:'Z0)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(sum(num,etree),bool),bool) (\a:sum(num,etree). ((#=:fun('Z0,fun('Z0,bool)) (fn0:fun(etree,'Z0) (#Nonterminal:fun(sum(num,etree),etree) a:sum(num,etree)))) ((f1:fun(sum(num,etree),fun('Z1,'Z0)) a:sum(num,etree)) (fn1:fun(sum(num,etree),'Z1) a:sum(num,etree))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\a:num. ((#=:fun('Z1,fun('Z1,bool)) (fn1:fun(sum(num,etree),'Z1) (#INL:fun(num,sum(num,etree)) a:num))) (f2:fun(num,'Z1) a:num))))) (#forall:fun(fun(etree,bool),bool) (\a:etree. ((#=:fun('Z1,fun('Z1,bool)) (fn1:fun(sum(num,etree),'Z1) (#INR:fun(etree,sum(num,etree)) a:etree))) ((f3:fun(etree,fun('Z0,'Z1)) a:etree) (fn0:fun(etree,'Z0) a:etree))))))))))))))))))))
      #|ptree_INDUCTION =  |- (#forall:fun(fun(fun(ptree,bool),bool),bool) (\P0:fun(ptree,bool). (#forall:fun(fun(fun(option(ptree),bool),bool),bool) (\P1:fun(option(ptree),bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(option(ptree),bool),bool) (\a:option(ptree). ((#==>:fun(bool,fun(bool,bool)) (P1:fun(option(ptree),bool) a:option(ptree))) (P0:fun(ptree,bool) (#Only:fun(option(ptree),ptree) a:option(ptree))))))) ((#/\:fun(bool,fun(bool,bool)) (P1:fun(option(ptree),bool) #NONE:option(ptree))) (#forall:fun(fun(ptree,bool),bool) (\a:ptree. ((#==>:fun(bool,fun(bool,bool)) (P0:fun(ptree,bool) a:ptree)) (P1:fun(option(ptree),bool) (#SOME:fun(ptree,option(ptree)) a:ptree)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(ptree,bool),bool) (\x0:ptree. (P0:fun(ptree,bool) x0:ptree)))) (#forall:fun(fun(option(ptree),bool),bool) (\x1:option(ptree). (P1:fun(option(ptree),bool) x1:option(ptree))))))))))
      #|ptree_RECURSION =  |- (#forall:fun(fun(fun(option(ptree),fun('Z0,'Z1)),bool),bool) (\f0:fun(option(ptree),fun('Z0,'Z1)). (#forall:fun(fun('Z0,bool),bool) (\f1:'Z0. (#forall:fun(fun(fun(ptree,fun('Z1,'Z0)),bool),bool) (\f2:fun(ptree,fun('Z1,'Z0)). (#?:fun(fun(fun(option(ptree),'Z0),bool),bool) (\fn0:fun(option(ptree),'Z0). (#?:fun(fun(fun(ptree,'Z1),bool),bool) (\fn1:fun(ptree,'Z1). ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(option(ptree),bool),bool) (\a:option(ptree). ((#=:fun('Z1,fun('Z1,bool)) (fn1:fun(ptree,'Z1) (#Only:fun(option(ptree),ptree) a:option(ptree)))) ((f0:fun(option(ptree),fun('Z0,'Z1)) a:option(ptree)) (fn0:fun(option(ptree),'Z0) a:option(ptree))))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('Z0,fun('Z0,bool)) (fn0:fun(option(ptree),'Z0) #NONE:option(ptree))) f1:'Z0)) (#forall:fun(fun(ptree,bool),bool) (\a:ptree. ((#=:fun('Z0,fun('Z0,bool)) (fn0:fun(option(ptree),'Z0) (#SOME:fun(ptree,option(ptree)) a:ptree))) ((f2:fun(ptree,fun('Z1,'Z0)) a:ptree) (fn1:fun(ptree,'Z1) a:ptree)))))))))))))))))
      #|mut_INDUCTION =  |- (#forall:fun(fun(fun(mutual('A,'C,'D),bool),bool),bool) (\P0:fun(mutual('A,'C,'D),bool). (#forall:fun(fun(fun(otherone('A,'C,'D),bool),bool),bool) (\P1:fun(otherone('A,'C,'D),bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\a0:'A. (#forall:fun(fun(mutual('A,'C,'D),bool),bool) (\a1:mutual('A,'C,'D). (#forall:fun(fun('D,bool),bool) (\a2:'D. (#forall:fun(fun(otherone('A,'C,'D),bool),bool) (\a3:otherone('A,'C,'D). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P0:fun(mutual('A,'C,'D),bool) a1:mutual('A,'C,'D))) (P1:fun(otherone('A,'C,'D),bool) a3:otherone('A,'C,'D)))) (P0:fun(mutual('A,'C,'D),bool) ((((#Mutual:fun('A,fun(mutual('A,'C,'D),fun('D,fun(otherone('A,'C,'D),mutual('A,'C,'D))))) a0:'A) a1:mutual('A,'C,'D)) a2:'D) a3:otherone('A,'C,'D))))))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('D,bool),bool) (\a0:'D. (#forall:fun(fun(otherone('A,'C,'D),bool),bool) (\a1:otherone('A,'C,'D). ((#==>:fun(bool,fun(bool,bool)) (P1:fun(otherone('A,'C,'D),bool) a1:otherone('A,'C,'D))) (P0:fun(mutual('A,'C,'D),bool) ((#Friend:fun('D,fun(otherone('A,'C,'D),mutual('A,'C,'D))) a0:'D) a1:otherone('A,'C,'D))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('C,bool),bool) (\a:'C. (P1:fun(otherone('A,'C,'D),bool) (#Great:fun('C,otherone('A,'C,'D)) a:'C))))) (#forall:fun(fun(mutual('A,'C,'D),bool),bool) (\a0:mutual('A,'C,'D). (#forall:fun(fun(otherone('A,'C,'D),bool),bool) (\a1:otherone('A,'C,'D). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P0:fun(mutual('A,'C,'D),bool) a0:mutual('A,'C,'D))) (P1:fun(otherone('A,'C,'D),bool) a1:otherone('A,'C,'D)))) (P1:fun(otherone('A,'C,'D),bool) ((#Expectations:fun(mutual('A,'C,'D),fun(otherone('A,'C,'D),otherone('A,'C,'D))) a0:mutual('A,'C,'D)) a1:otherone('A,'C,'D)))))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(mutual('A,'C,'D),bool),bool) (\x0:mutual('A,'C,'D). (P0:fun(mutual('A,'C,'D),bool) x0:mutual('A,'C,'D))))) (#forall:fun(fun(otherone('A,'C,'D),bool),bool) (\x1:otherone('A,'C,'D). (P1:fun(otherone('A,'C,'D),bool) x1:otherone('A,'C,'D))))))))))
      #|mut_RECURSION =  |- (#forall:fun(fun(fun('A,fun('D,fun(mutual('A,'C,'D),fun(otherone('A,'C,'D),fun('Z0,fun('Z1,'Z0)))))),bool),bool) (\f0:fun('A,fun('D,fun(mutual('A,'C,'D),fun(otherone('A,'C,'D),fun('Z0,fun('Z1,'Z0)))))). (#forall:fun(fun(fun('D,fun(otherone('A,'C,'D),fun('Z1,'Z0))),bool),bool) (\f1:fun('D,fun(otherone('A,'C,'D),fun('Z1,'Z0))). (#forall:fun(fun(fun('C,'Z1),bool),bool) (\f2:fun('C,'Z1). (#forall:fun(fun(fun(mutual('A,'C,'D),fun(otherone('A,'C,'D),fun('Z0,fun('Z1,'Z1)))),bool),bool) (\f3:fun(mutual('A,'C,'D),fun(otherone('A,'C,'D),fun('Z0,fun('Z1,'Z1)))). (#?:fun(fun(fun(mutual('A,'C,'D),'Z0),bool),bool) (\fn0:fun(mutual('A,'C,'D),'Z0). (#?:fun(fun(fun(otherone('A,'C,'D),'Z1),bool),bool) (\fn1:fun(otherone('A,'C,'D),'Z1). ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\a0:'A. (#forall:fun(fun(mutual('A,'C,'D),bool),bool) (\a1:mutual('A,'C,'D). (#forall:fun(fun('D,bool),bool) (\a2:'D. (#forall:fun(fun(otherone('A,'C,'D),bool),bool) (\a3:otherone('A,'C,'D). ((#=:fun('Z0,fun('Z0,bool)) (fn0:fun(mutual('A,'C,'D),'Z0) ((((#Mutual:fun('A,fun(mutual('A,'C,'D),fun('D,fun(otherone('A,'C,'D),mutual('A,'C,'D))))) a0:'A) a1:mutual('A,'C,'D)) a2:'D) a3:otherone('A,'C,'D)))) ((((((f0:fun('A,fun('D,fun(mutual('A,'C,'D),fun(otherone('A,'C,'D),fun('Z0,fun('Z1,'Z0)))))) a0:'A) a2:'D) a1:mutual('A,'C,'D)) a3:otherone('A,'C,'D)) (fn0:fun(mutual('A,'C,'D),'Z0) a1:mutual('A,'C,'D))) (fn1:fun(otherone('A,'C,'D),'Z1) a3:otherone('A,'C,'D))))))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('D,bool),bool) (\a0:'D. (#forall:fun(fun(otherone('A,'C,'D),bool),bool) (\a1:otherone('A,'C,'D). ((#=:fun('Z0,fun('Z0,bool)) (fn0:fun(mutual('A,'C,'D),'Z0) ((#Friend:fun('D,fun(otherone('A,'C,'D),mutual('A,'C,'D))) a0:'D) a1:otherone('A,'C,'D)))) (((f1:fun('D,fun(otherone('A,'C,'D),fun('Z1,'Z0))) a0:'D) a1:otherone('A,'C,'D)) (fn1:fun(otherone('A,'C,'D),'Z1) a1:otherone('A,'C,'D))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('C,bool),bool) (\a:'C. ((#=:fun('Z1,fun('Z1,bool)) (fn1:fun(otherone('A,'C,'D),'Z1) (#Great:fun('C,otherone('A,'C,'D)) a:'C))) (f2:fun('C,'Z1) a:'C))))) (#forall:fun(fun(mutual('A,'C,'D),bool),bool) (\a0:mutual('A,'C,'D). (#forall:fun(fun(otherone('A,'C,'D),bool),bool) (\a1:otherone('A,'C,'D). ((#=:fun('Z1,fun('Z1,bool)) (fn1:fun(otherone('A,'C,'D),'Z1) ((#Expectations:fun(mutual('A,'C,'D),fun(otherone('A,'C,'D),otherone('A,'C,'D))) a0:mutual('A,'C,'D)) a1:otherone('A,'C,'D)))) ((((f3:fun(mutual('A,'C,'D),fun(otherone('A,'C,'D),fun('Z0,fun('Z1,'Z1)))) a0:mutual('A,'C,'D)) a1:otherone('A,'C,'D)) (fn0:fun(mutual('A,'C,'D),'Z0) a0:mutual('A,'C,'D))) (fn1:fun(otherone('A,'C,'D),'Z1) a1:otherone('A,'C,'D)))))))))))))))))))))))
      #|groof_INDUCTION =  |- (#forall:fun(fun(fun(groof('A,'L),bool),bool),bool) (\P0:fun(groof('A,'L),bool). (#forall:fun(fun(fun(mutual('A,groof('A,'L),'L),bool),bool),bool) (\P1:fun(mutual('A,groof('A,'L),'L),bool). (#forall:fun(fun(fun(otherone('A,groof('A,'L),'L),bool),bool),bool) (\P2:fun(otherone('A,groof('A,'L),'L),bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(bool,bool),bool) (\a:bool. (P0:fun(groof('A,'L),bool) (#Wu:fun(bool,groof('A,'L)) a:bool))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(mutual('A,groof('A,'L),'L),bool),bool) (\a:mutual('A,groof('A,'L),'L). ((#==>:fun(bool,fun(bool,bool)) (P1:fun(mutual('A,groof('A,'L),'L),bool) a:mutual('A,groof('A,'L),'L))) (P0:fun(groof('A,'L),bool) (#Wibble:fun(mutual('A,groof('A,'L),'L),groof('A,'L)) a:mutual('A,groof('A,'L),'L))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(groof('A,'L),bool),bool) (\a0:groof('A,'L). (#forall:fun(fun(groof('A,'L),bool),bool) (\a1:groof('A,'L). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P0:fun(groof('A,'L),bool) a0:groof('A,'L))) (P0:fun(groof('A,'L),bool) a1:groof('A,'L)))) (P0:fun(groof('A,'L),bool) ((#Wobble:fun(groof('A,'L),fun(groof('A,'L),groof('A,'L))) a0:groof('A,'L)) a1:groof('A,'L))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\a0:'A. (#forall:fun(fun(mutual('A,groof('A,'L),'L),bool),bool) (\a1:mutual('A,groof('A,'L),'L). (#forall:fun(fun('L,bool),bool) (\a2:'L. (#forall:fun(fun(otherone('A,groof('A,'L),'L),bool),bool) (\a3:otherone('A,groof('A,'L),'L). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P1:fun(mutual('A,groof('A,'L),'L),bool) a1:mutual('A,groof('A,'L),'L))) (P2:fun(otherone('A,groof('A,'L),'L),bool) a3:otherone('A,groof('A,'L),'L)))) (P1:fun(mutual('A,groof('A,'L),'L),bool) ((((#Mutual:fun('A,fun(mutual('A,groof('A,'L),'L),fun('L,fun(otherone('A,groof('A,'L),'L),mutual('A,groof('A,'L),'L))))) a0:'A) a1:mutual('A,groof('A,'L),'L)) a2:'L) a3:otherone('A,groof('A,'L),'L))))))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('L,bool),bool) (\a0:'L. (#forall:fun(fun(otherone('A,groof('A,'L),'L),bool),bool) (\a1:otherone('A,groof('A,'L),'L). ((#==>:fun(bool,fun(bool,bool)) (P2:fun(otherone('A,groof('A,'L),'L),bool) a1:otherone('A,groof('A,'L),'L))) (P1:fun(mutual('A,groof('A,'L),'L),bool) ((#Friend:fun('L,fun(otherone('A,groof('A,'L),'L),mutual('A,groof('A,'L),'L))) a0:'L) a1:otherone('A,groof('A,'L),'L))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(groof('A,'L),bool),bool) (\a:groof('A,'L). ((#==>:fun(bool,fun(bool,bool)) (P0:fun(groof('A,'L),bool) a:groof('A,'L))) (P2:fun(otherone('A,groof('A,'L),'L),bool) (#Great:fun(groof('A,'L),otherone('A,groof('A,'L),'L)) a:groof('A,'L))))))) (#forall:fun(fun(mutual('A,groof('A,'L),'L),bool),bool) (\a0:mutual('A,groof('A,'L),'L). (#forall:fun(fun(otherone('A,groof('A,'L),'L),bool),bool) (\a1:otherone('A,groof('A,'L),'L). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P1:fun(mutual('A,groof('A,'L),'L),bool) a0:mutual('A,groof('A,'L),'L))) (P2:fun(otherone('A,groof('A,'L),'L),bool) a1:otherone('A,groof('A,'L),'L)))) (P2:fun(otherone('A,groof('A,'L),'L),bool) ((#Expectations:fun(mutual('A,groof('A,'L),'L),fun(otherone('A,groof('A,'L),'L),otherone('A,groof('A,'L),'L))) a0:mutual('A,groof('A,'L),'L)) a1:otherone('A,groof('A,'L),'L))))))))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(groof('A,'L),bool),bool) (\x0:groof('A,'L). (P0:fun(groof('A,'L),bool) x0:groof('A,'L))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(mutual('A,groof('A,'L),'L),bool),bool) (\x1:mutual('A,groof('A,'L),'L). (P1:fun(mutual('A,groof('A,'L),'L),bool) x1:mutual('A,groof('A,'L),'L))))) (#forall:fun(fun(otherone('A,groof('A,'L),'L),bool),bool) (\x2:otherone('A,groof('A,'L),'L). (P2:fun(otherone('A,groof('A,'L),'L),bool) x2:otherone('A,groof('A,'L),'L)))))))))))))
      #|groof_RECURSION =  |- (#forall:fun(fun(fun(bool,'Z0),bool),bool) (\f0:fun(bool,'Z0). (#forall:fun(fun(fun(mutual('A,groof('A,'L),'L),fun('Z1,'Z0)),bool),bool) (\f1:fun(mutual('A,groof('A,'L),'L),fun('Z1,'Z0)). (#forall:fun(fun(fun(groof('A,'L),fun(groof('A,'L),fun('Z0,fun('Z0,'Z0)))),bool),bool) (\f2:fun(groof('A,'L),fun(groof('A,'L),fun('Z0,fun('Z0,'Z0)))). (#forall:fun(fun(fun('A,fun('L,fun(mutual('A,groof('A,'L),'L),fun(otherone('A,groof('A,'L),'L),fun('Z1,fun('Z2,'Z1)))))),bool),bool) (\f3:fun('A,fun('L,fun(mutual('A,groof('A,'L),'L),fun(otherone('A,groof('A,'L),'L),fun('Z1,fun('Z2,'Z1)))))). (#forall:fun(fun(fun('L,fun(otherone('A,groof('A,'L),'L),fun('Z2,'Z1))),bool),bool) (\f4:fun('L,fun(otherone('A,groof('A,'L),'L),fun('Z2,'Z1))). (#forall:fun(fun(fun(groof('A,'L),fun('Z0,'Z2)),bool),bool) (\f5:fun(groof('A,'L),fun('Z0,'Z2)). (#forall:fun(fun(fun(mutual('A,groof('A,'L),'L),fun(otherone('A,groof('A,'L),'L),fun('Z1,fun('Z2,'Z2)))),bool),bool) (\f6:fun(mutual('A,groof('A,'L),'L),fun(otherone('A,groof('A,'L),'L),fun('Z1,fun('Z2,'Z2)))). (#?:fun(fun(fun(groof('A,'L),'Z0),bool),bool) (\fn0:fun(groof('A,'L),'Z0). (#?:fun(fun(fun(mutual('A,groof('A,'L),'L),'Z1),bool),bool) (\fn1:fun(mutual('A,groof('A,'L),'L),'Z1). (#?:fun(fun(fun(otherone('A,groof('A,'L),'L),'Z2),bool),bool) (\fn2:fun(otherone('A,groof('A,'L),'L),'Z2). ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(bool,bool),bool) (\a:bool. ((#=:fun('Z0,fun('Z0,bool)) (fn0:fun(groof('A,'L),'Z0) (#Wu:fun(bool,groof('A,'L)) a:bool))) (f0:fun(bool,'Z0) a:bool))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(mutual('A,groof('A,'L),'L),bool),bool) (\a:mutual('A,groof('A,'L),'L). ((#=:fun('Z0,fun('Z0,bool)) (fn0:fun(groof('A,'L),'Z0) (#Wibble:fun(mutual('A,groof('A,'L),'L),groof('A,'L)) a:mutual('A,groof('A,'L),'L)))) ((f1:fun(mutual('A,groof('A,'L),'L),fun('Z1,'Z0)) a:mutual('A,groof('A,'L),'L)) (fn1:fun(mutual('A,groof('A,'L),'L),'Z1) a:mutual('A,groof('A,'L),'L))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(groof('A,'L),bool),bool) (\a0:groof('A,'L). (#forall:fun(fun(groof('A,'L),bool),bool) (\a1:groof('A,'L). ((#=:fun('Z0,fun('Z0,bool)) (fn0:fun(groof('A,'L),'Z0) ((#Wobble:fun(groof('A,'L),fun(groof('A,'L),groof('A,'L))) a0:groof('A,'L)) a1:groof('A,'L)))) ((((f2:fun(groof('A,'L),fun(groof('A,'L),fun('Z0,fun('Z0,'Z0)))) a0:groof('A,'L)) a1:groof('A,'L)) (fn0:fun(groof('A,'L),'Z0) a0:groof('A,'L))) (fn0:fun(groof('A,'L),'Z0) a1:groof('A,'L))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\a0:'A. (#forall:fun(fun(mutual('A,groof('A,'L),'L),bool),bool) (\a1:mutual('A,groof('A,'L),'L). (#forall:fun(fun('L,bool),bool) (\a2:'L. (#forall:fun(fun(otherone('A,groof('A,'L),'L),bool),bool) (\a3:otherone('A,groof('A,'L),'L). ((#=:fun('Z1,fun('Z1,bool)) (fn1:fun(mutual('A,groof('A,'L),'L),'Z1) ((((#Mutual:fun('A,fun(mutual('A,groof('A,'L),'L),fun('L,fun(otherone('A,groof('A,'L),'L),mutual('A,groof('A,'L),'L))))) a0:'A) a1:mutual('A,groof('A,'L),'L)) a2:'L) a3:otherone('A,groof('A,'L),'L)))) ((((((f3:fun('A,fun('L,fun(mutual('A,groof('A,'L),'L),fun(otherone('A,groof('A,'L),'L),fun('Z1,fun('Z2,'Z1)))))) a0:'A) a2:'L) a1:mutual('A,groof('A,'L),'L)) a3:otherone('A,groof('A,'L),'L)) (fn1:fun(mutual('A,groof('A,'L),'L),'Z1) a1:mutual('A,groof('A,'L),'L))) (fn2:fun(otherone('A,groof('A,'L),'L),'Z2) a3:otherone('A,groof('A,'L),'L))))))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('L,bool),bool) (\a0:'L. (#forall:fun(fun(otherone('A,groof('A,'L),'L),bool),bool) (\a1:otherone('A,groof('A,'L),'L). ((#=:fun('Z1,fun('Z1,bool)) (fn1:fun(mutual('A,groof('A,'L),'L),'Z1) ((#Friend:fun('L,fun(otherone('A,groof('A,'L),'L),mutual('A,groof('A,'L),'L))) a0:'L) a1:otherone('A,groof('A,'L),'L)))) (((f4:fun('L,fun(otherone('A,groof('A,'L),'L),fun('Z2,'Z1))) a0:'L) a1:otherone('A,groof('A,'L),'L)) (fn2:fun(otherone('A,groof('A,'L),'L),'Z2) a1:otherone('A,groof('A,'L),'L))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(groof('A,'L),bool),bool) (\a:groof('A,'L). ((#=:fun('Z2,fun('Z2,bool)) (fn2:fun(otherone('A,groof('A,'L),'L),'Z2) (#Great:fun(groof('A,'L),otherone('A,groof('A,'L),'L)) a:groof('A,'L)))) ((f5:fun(groof('A,'L),fun('Z0,'Z2)) a:groof('A,'L)) (fn0:fun(groof('A,'L),'Z0) a:groof('A,'L))))))) (#forall:fun(fun(mutual('A,groof('A,'L),'L),bool),bool) (\a0:mutual('A,groof('A,'L),'L). (#forall:fun(fun(otherone('A,groof('A,'L),'L),bool),bool) (\a1:otherone('A,groof('A,'L),'L). ((#=:fun('Z2,fun('Z2,bool)) (fn2:fun(otherone('A,groof('A,'L),'L),'Z2) ((#Expectations:fun(mutual('A,groof('A,'L),'L),fun(otherone('A,groof('A,'L),'L),otherone('A,groof('A,'L),'L))) a0:mutual('A,groof('A,'L),'L)) a1:otherone('A,groof('A,'L),'L)))) ((((f6:fun(mutual('A,groof('A,'L),'L),fun(otherone('A,groof('A,'L),'L),fun('Z1,fun('Z2,'Z2)))) a0:mutual('A,groof('A,'L),'L)) a1:otherone('A,groof('A,'L),'L)) (fn1:fun(mutual('A,groof('A,'L),'L),'Z1) a0:mutual('A,groof('A,'L),'L))) (fn2:fun(otherone('A,groof('A,'L),'L),'Z2) a1:otherone('A,groof('A,'L),'L))))))))))))))))))))))))))))))))))
      #|biterm_INDUCTION =  |- (#forall:fun(fun(fun(biterm,bool),bool),bool) (\P0:fun(biterm,bool). (#forall:fun(fun(fun(sum(list(biterm),list(biterm)),bool),bool),bool) (\P1:fun(sum(list(biterm),list(biterm)),bool). (#forall:fun(fun(fun(list(biterm),bool),bool),bool) (\P2:fun(list(biterm),bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\a:int. (P0:fun(biterm,bool) (#Variab:fun(int,biterm) a:int))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(sum(list(biterm),list(biterm)),bool),bool) (\a:sum(list(biterm),list(biterm)). ((#==>:fun(bool,fun(bool,bool)) (P1:fun(sum(list(biterm),list(biterm)),bool) a:sum(list(biterm),list(biterm)))) (P0:fun(biterm,bool) (#Fnapp:fun(sum(list(biterm),list(biterm)),biterm) a:sum(list(biterm),list(biterm)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(biterm),bool),bool) (\a:list(biterm). ((#==>:fun(bool,fun(bool,bool)) (P2:fun(list(biterm),bool) a:list(biterm))) (P1:fun(sum(list(biterm),list(biterm)),bool) (#INL:fun(list(biterm),sum(list(biterm),list(biterm))) a:list(biterm))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(biterm),bool),bool) (\a:list(biterm). ((#==>:fun(bool,fun(bool,bool)) (P2:fun(list(biterm),bool) a:list(biterm))) (P1:fun(sum(list(biterm),list(biterm)),bool) (#INR:fun(list(biterm),sum(list(biterm),list(biterm))) a:list(biterm))))))) ((#/\:fun(bool,fun(bool,bool)) (P2:fun(list(biterm),bool) #NIL:list(biterm))) (#forall:fun(fun(biterm,bool),bool) (\a0:biterm. (#forall:fun(fun(list(biterm),bool),bool) (\a1:list(biterm). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P0:fun(biterm,bool) a0:biterm)) (P2:fun(list(biterm),bool) a1:list(biterm)))) (P2:fun(list(biterm),bool) ((#CONS:fun(biterm,fun(list(biterm),list(biterm))) a0:biterm) a1:list(biterm)))))))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(biterm,bool),bool) (\x0:biterm. (P0:fun(biterm,bool) x0:biterm)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(sum(list(biterm),list(biterm)),bool),bool) (\x1:sum(list(biterm),list(biterm)). (P1:fun(sum(list(biterm),list(biterm)),bool) x1:sum(list(biterm),list(biterm)))))) (#forall:fun(fun(list(biterm),bool),bool) (\x2:list(biterm). (P2:fun(list(biterm),bool) x2:list(biterm)))))))))))))
      #|biterm_RECURSION =  |- (#forall:fun(fun(fun(int,'Z0),bool),bool) (\f0:fun(int,'Z0). (#forall:fun(fun(fun(sum(list(biterm),list(biterm)),fun('Z2,'Z0)),bool),bool) (\f1:fun(sum(list(biterm),list(biterm)),fun('Z2,'Z0)). (#forall:fun(fun(fun(list(biterm),fun('Z1,'Z2)),bool),bool) (\f2:fun(list(biterm),fun('Z1,'Z2)). (#forall:fun(fun(fun(list(biterm),fun('Z1,'Z2)),bool),bool) (\f3:fun(list(biterm),fun('Z1,'Z2)). (#forall:fun(fun('Z1,bool),bool) (\f4:'Z1. (#forall:fun(fun(fun(biterm,fun(list(biterm),fun('Z0,fun('Z1,'Z1)))),bool),bool) (\f5:fun(biterm,fun(list(biterm),fun('Z0,fun('Z1,'Z1)))). (#?:fun(fun(fun(biterm,'Z0),bool),bool) (\fn0:fun(biterm,'Z0). (#?:fun(fun(fun(list(biterm),'Z1),bool),bool) (\fn1:fun(list(biterm),'Z1). (#?:fun(fun(fun(sum(list(biterm),list(biterm)),'Z2),bool),bool) (\fn2:fun(sum(list(biterm),list(biterm)),'Z2). ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\a:int. ((#=:fun('Z0,fun('Z0,bool)) (fn0:fun(biterm,'Z0) (#Variab:fun(int,biterm) a:int))) (f0:fun(int,'Z0) a:int))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(sum(list(biterm),list(biterm)),bool),bool) (\a:sum(list(biterm),list(biterm)). ((#=:fun('Z0,fun('Z0,bool)) (fn0:fun(biterm,'Z0) (#Fnapp:fun(sum(list(biterm),list(biterm)),biterm) a:sum(list(biterm),list(biterm))))) ((f1:fun(sum(list(biterm),list(biterm)),fun('Z2,'Z0)) a:sum(list(biterm),list(biterm))) (fn2:fun(sum(list(biterm),list(biterm)),'Z2) a:sum(list(biterm),list(biterm)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(biterm),bool),bool) (\a:list(biterm). ((#=:fun('Z2,fun('Z2,bool)) (fn2:fun(sum(list(biterm),list(biterm)),'Z2) (#INL:fun(list(biterm),sum(list(biterm),list(biterm))) a:list(biterm)))) ((f2:fun(list(biterm),fun('Z1,'Z2)) a:list(biterm)) (fn1:fun(list(biterm),'Z1) a:list(biterm))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(biterm),bool),bool) (\a:list(biterm). ((#=:fun('Z2,fun('Z2,bool)) (fn2:fun(sum(list(biterm),list(biterm)),'Z2) (#INR:fun(list(biterm),sum(list(biterm),list(biterm))) a:list(biterm)))) ((f3:fun(list(biterm),fun('Z1,'Z2)) a:list(biterm)) (fn1:fun(list(biterm),'Z1) a:list(biterm))))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('Z1,fun('Z1,bool)) (fn1:fun(list(biterm),'Z1) #NIL:list(biterm))) f4:'Z1)) (#forall:fun(fun(biterm,bool),bool) (\a0:biterm. (#forall:fun(fun(list(biterm),bool),bool) (\a1:list(biterm). ((#=:fun('Z1,fun('Z1,bool)) (fn1:fun(list(biterm),'Z1) ((#CONS:fun(biterm,fun(list(biterm),list(biterm))) a0:biterm) a1:list(biterm)))) ((((f5:fun(biterm,fun(list(biterm),fun('Z0,fun('Z1,'Z1)))) a0:biterm) a1:list(biterm)) (fn0:fun(biterm,'Z0) a0:biterm)) (fn1:fun(list(biterm),'Z1) a1:list(biterm)))))))))))))))))))))))))))))))
      #|triterm_INDUCTION =  |- (#forall:fun(fun(fun(triterm,bool),bool),bool) (\P0:fun(triterm,bool). (#forall:fun(fun(fun(sum(list(triterm),list(triterm)),bool),bool),bool) (\P1:fun(sum(list(triterm),list(triterm)),bool). (#forall:fun(fun(fun(list(triterm),bool),bool),bool) (\P2:fun(list(triterm),bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\a:int. (P0:fun(triterm,bool) (#Var0:fun(int,triterm) a:int))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(sum(list(triterm),list(triterm)),bool),bool) (\a:sum(list(triterm),list(triterm)). ((#==>:fun(bool,fun(bool,bool)) (P1:fun(sum(list(triterm),list(triterm)),bool) a:sum(list(triterm),list(triterm)))) (P0:fun(triterm,bool) (#Fun2:fun(sum(list(triterm),list(triterm)),triterm) a:sum(list(triterm),list(triterm)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(triterm),bool),bool) (\a:list(triterm). ((#==>:fun(bool,fun(bool,bool)) (P2:fun(list(triterm),bool) a:list(triterm))) (P0:fun(triterm,bool) (#Fun1:fun(list(triterm),triterm) a:list(triterm))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(triterm),bool),bool) (\a:list(triterm). ((#==>:fun(bool,fun(bool,bool)) (P2:fun(list(triterm),bool) a:list(triterm))) (P1:fun(sum(list(triterm),list(triterm)),bool) (#INL:fun(list(triterm),sum(list(triterm),list(triterm))) a:list(triterm))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(triterm),bool),bool) (\a:list(triterm). ((#==>:fun(bool,fun(bool,bool)) (P2:fun(list(triterm),bool) a:list(triterm))) (P1:fun(sum(list(triterm),list(triterm)),bool) (#INR:fun(list(triterm),sum(list(triterm),list(triterm))) a:list(triterm))))))) ((#/\:fun(bool,fun(bool,bool)) (P2:fun(list(triterm),bool) #NIL:list(triterm))) (#forall:fun(fun(triterm,bool),bool) (\a0:triterm. (#forall:fun(fun(list(triterm),bool),bool) (\a1:list(triterm). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P0:fun(triterm,bool) a0:triterm)) (P2:fun(list(triterm),bool) a1:list(triterm)))) (P2:fun(list(triterm),bool) ((#CONS:fun(triterm,fun(list(triterm),list(triterm))) a0:triterm) a1:list(triterm))))))))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(triterm,bool),bool) (\x0:triterm. (P0:fun(triterm,bool) x0:triterm)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(sum(list(triterm),list(triterm)),bool),bool) (\x1:sum(list(triterm),list(triterm)). (P1:fun(sum(list(triterm),list(triterm)),bool) x1:sum(list(triterm),list(triterm)))))) (#forall:fun(fun(list(triterm),bool),bool) (\x2:list(triterm). (P2:fun(list(triterm),bool) x2:list(triterm)))))))))))))
      #|triterm_RECURSION =  |- (#forall:fun(fun(fun(int,'Z2),bool),bool) (\f0:fun(int,'Z2). (#forall:fun(fun(fun(sum(list(triterm),list(triterm)),fun('Z1,'Z2)),bool),bool) (\f1:fun(sum(list(triterm),list(triterm)),fun('Z1,'Z2)). (#forall:fun(fun(fun(list(triterm),fun('Z0,'Z2)),bool),bool) (\f2:fun(list(triterm),fun('Z0,'Z2)). (#forall:fun(fun(fun(list(triterm),fun('Z0,'Z1)),bool),bool) (\f3:fun(list(triterm),fun('Z0,'Z1)). (#forall:fun(fun(fun(list(triterm),fun('Z0,'Z1)),bool),bool) (\f4:fun(list(triterm),fun('Z0,'Z1)). (#forall:fun(fun('Z0,bool),bool) (\f5:'Z0. (#forall:fun(fun(fun(triterm,fun(list(triterm),fun('Z2,fun('Z0,'Z0)))),bool),bool) (\f6:fun(triterm,fun(list(triterm),fun('Z2,fun('Z0,'Z0)))). (#?:fun(fun(fun(list(triterm),'Z0),bool),bool) (\fn0:fun(list(triterm),'Z0). (#?:fun(fun(fun(sum(list(triterm),list(triterm)),'Z1),bool),bool) (\fn1:fun(sum(list(triterm),list(triterm)),'Z1). (#?:fun(fun(fun(triterm,'Z2),bool),bool) (\fn2:fun(triterm,'Z2). ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\a:int. ((#=:fun('Z2,fun('Z2,bool)) (fn2:fun(triterm,'Z2) (#Var0:fun(int,triterm) a:int))) (f0:fun(int,'Z2) a:int))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(sum(list(triterm),list(triterm)),bool),bool) (\a:sum(list(triterm),list(triterm)). ((#=:fun('Z2,fun('Z2,bool)) (fn2:fun(triterm,'Z2) (#Fun2:fun(sum(list(triterm),list(triterm)),triterm) a:sum(list(triterm),list(triterm))))) ((f1:fun(sum(list(triterm),list(triterm)),fun('Z1,'Z2)) a:sum(list(triterm),list(triterm))) (fn1:fun(sum(list(triterm),list(triterm)),'Z1) a:sum(list(triterm),list(triterm)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(triterm),bool),bool) (\a:list(triterm). ((#=:fun('Z2,fun('Z2,bool)) (fn2:fun(triterm,'Z2) (#Fun1:fun(list(triterm),triterm) a:list(triterm)))) ((f2:fun(list(triterm),fun('Z0,'Z2)) a:list(triterm)) (fn0:fun(list(triterm),'Z0) a:list(triterm))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(triterm),bool),bool) (\a:list(triterm). ((#=:fun('Z1,fun('Z1,bool)) (fn1:fun(sum(list(triterm),list(triterm)),'Z1) (#INL:fun(list(triterm),sum(list(triterm),list(triterm))) a:list(triterm)))) ((f3:fun(list(triterm),fun('Z0,'Z1)) a:list(triterm)) (fn0:fun(list(triterm),'Z0) a:list(triterm))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(triterm),bool),bool) (\a:list(triterm). ((#=:fun('Z1,fun('Z1,bool)) (fn1:fun(sum(list(triterm),list(triterm)),'Z1) (#INR:fun(list(triterm),sum(list(triterm),list(triterm))) a:list(triterm)))) ((f4:fun(list(triterm),fun('Z0,'Z1)) a:list(triterm)) (fn0:fun(list(triterm),'Z0) a:list(triterm))))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('Z0,fun('Z0,bool)) (fn0:fun(list(triterm),'Z0) #NIL:list(triterm))) f5:'Z0)) (#forall:fun(fun(triterm,bool),bool) (\a0:triterm. (#forall:fun(fun(list(triterm),bool),bool) (\a1:list(triterm). ((#=:fun('Z0,fun('Z0,bool)) (fn0:fun(list(triterm),'Z0) ((#CONS:fun(triterm,fun(list(triterm),list(triterm))) a0:triterm) a1:list(triterm)))) ((((f6:fun(triterm,fun(list(triterm),fun('Z2,fun('Z0,'Z0)))) a0:triterm) a1:list(triterm)) (fn2:fun(triterm,'Z2) a0:triterm)) (fn0:fun(list(triterm),'Z0) a1:list(triterm))))))))))))))))))))))))))))))))))
      #|xtree_INDUCTION =  |- (#forall:fun(fun(fun(xtree('A),bool),bool),bool) (\P0:fun(xtree('A),bool). (#forall:fun(fun(fun(list(xtree('A)),bool),bool),bool) (\P1:fun(list(xtree('A)),bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\a:'A. (P0:fun(xtree('A),bool) (#Leafx:fun('A,xtree('A)) a:'A))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(xtree('A)),bool),bool) (\a:list(xtree('A)). ((#==>:fun(bool,fun(bool,bool)) (P1:fun(list(xtree('A)),bool) a:list(xtree('A)))) (P0:fun(xtree('A),bool) (#Branchx:fun(list(xtree('A)),xtree('A)) a:list(xtree('A)))))))) ((#/\:fun(bool,fun(bool,bool)) (P1:fun(list(xtree('A)),bool) #NIL:list(xtree('A)))) (#forall:fun(fun(xtree('A),bool),bool) (\a0:xtree('A). (#forall:fun(fun(list(xtree('A)),bool),bool) (\a1:list(xtree('A)). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P0:fun(xtree('A),bool) a0:xtree('A))) (P1:fun(list(xtree('A)),bool) a1:list(xtree('A))))) (P1:fun(list(xtree('A)),bool) ((#CONS:fun(xtree('A),fun(list(xtree('A)),list(xtree('A)))) a0:xtree('A)) a1:list(xtree('A))))))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(xtree('A),bool),bool) (\x0:xtree('A). (P0:fun(xtree('A),bool) x0:xtree('A))))) (#forall:fun(fun(list(xtree('A)),bool),bool) (\x1:list(xtree('A)). (P1:fun(list(xtree('A)),bool) x1:list(xtree('A)))))))))))
      #|xtree_RECURSION =  |- (#forall:fun(fun(fun('A,'Z1),bool),bool) (\f0:fun('A,'Z1). (#forall:fun(fun(fun(list(xtree('A)),fun('Z0,'Z1)),bool),bool) (\f1:fun(list(xtree('A)),fun('Z0,'Z1)). (#forall:fun(fun('Z0,bool),bool) (\f2:'Z0. (#forall:fun(fun(fun(xtree('A),fun(list(xtree('A)),fun('Z1,fun('Z0,'Z0)))),bool),bool) (\f3:fun(xtree('A),fun(list(xtree('A)),fun('Z1,fun('Z0,'Z0)))). (#?:fun(fun(fun(list(xtree('A)),'Z0),bool),bool) (\fn0:fun(list(xtree('A)),'Z0). (#?:fun(fun(fun(xtree('A),'Z1),bool),bool) (\fn1:fun(xtree('A),'Z1). ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\a:'A. ((#=:fun('Z1,fun('Z1,bool)) (fn1:fun(xtree('A),'Z1) (#Leafx:fun('A,xtree('A)) a:'A))) (f0:fun('A,'Z1) a:'A))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(xtree('A)),bool),bool) (\a:list(xtree('A)). ((#=:fun('Z1,fun('Z1,bool)) (fn1:fun(xtree('A),'Z1) (#Branchx:fun(list(xtree('A)),xtree('A)) a:list(xtree('A))))) ((f1:fun(list(xtree('A)),fun('Z0,'Z1)) a:list(xtree('A))) (fn0:fun(list(xtree('A)),'Z0) a:list(xtree('A)))))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('Z0,fun('Z0,bool)) (fn0:fun(list(xtree('A)),'Z0) #NIL:list(xtree('A)))) f2:'Z0)) (#forall:fun(fun(xtree('A),bool),bool) (\a0:xtree('A). (#forall:fun(fun(list(xtree('A)),bool),bool) (\a1:list(xtree('A)). ((#=:fun('Z0,fun('Z0,bool)) (fn0:fun(list(xtree('A)),'Z0) ((#CONS:fun(xtree('A),fun(list(xtree('A)),list(xtree('A)))) a0:xtree('A)) a1:list(xtree('A))))) ((((f3:fun(xtree('A),fun(list(xtree('A)),fun('Z1,fun('Z0,'Z0)))) a0:xtree('A)) a1:list(xtree('A))) (fn1:fun(xtree('A),'Z1) a0:xtree('A))) (fn0:fun(list(xtree('A)),'Z0) a1:list(xtree('A))))))))))))))))))))))))
      #|simper_INDUCTION =  |- (#forall:fun(fun(fun(simper('A,'B),bool),bool),bool) (\P0:fun(simper('A,'B),bool). (#forall:fun(fun(fun(xtree(simper('A,'B)),bool),bool),bool) (\P1:fun(xtree(simper('A,'B)),bool). (#forall:fun(fun(fun(list(xtree(simper('A,'B))),bool),bool),bool) (\P2:fun(list(xtree(simper('A,'B))),bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\a0:'A. (#forall:fun(fun('B,bool),bool) (\a1:'B. (P0:fun(simper('A,'B),bool) ((#Leaves:fun('A,fun('B,simper('A,'B))) a0:'A) a1:'B))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(xtree(simper('A,'B)),bool),bool) (\a:xtree(simper('A,'B)). ((#==>:fun(bool,fun(bool,bool)) (P1:fun(xtree(simper('A,'B)),bool) a:xtree(simper('A,'B)))) (P0:fun(simper('A,'B),bool) (#Bough:fun(xtree(simper('A,'B)),simper('A,'B)) a:xtree(simper('A,'B)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(simper('A,'B),bool),bool) (\a:simper('A,'B). ((#==>:fun(bool,fun(bool,bool)) (P0:fun(simper('A,'B),bool) a:simper('A,'B))) (P1:fun(xtree(simper('A,'B)),bool) (#Leafx:fun(simper('A,'B),xtree(simper('A,'B))) a:simper('A,'B))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(xtree(simper('A,'B))),bool),bool) (\a:list(xtree(simper('A,'B))). ((#==>:fun(bool,fun(bool,bool)) (P2:fun(list(xtree(simper('A,'B))),bool) a:list(xtree(simper('A,'B))))) (P1:fun(xtree(simper('A,'B)),bool) (#Branchx:fun(list(xtree(simper('A,'B))),xtree(simper('A,'B))) a:list(xtree(simper('A,'B))))))))) ((#/\:fun(bool,fun(bool,bool)) (P2:fun(list(xtree(simper('A,'B))),bool) #NIL:list(xtree(simper('A,'B))))) (#forall:fun(fun(xtree(simper('A,'B)),bool),bool) (\a0:xtree(simper('A,'B)). (#forall:fun(fun(list(xtree(simper('A,'B))),bool),bool) (\a1:list(xtree(simper('A,'B))). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P1:fun(xtree(simper('A,'B)),bool) a0:xtree(simper('A,'B)))) (P2:fun(list(xtree(simper('A,'B))),bool) a1:list(xtree(simper('A,'B)))))) (P2:fun(list(xtree(simper('A,'B))),bool) ((#CONS:fun(xtree(simper('A,'B)),fun(list(xtree(simper('A,'B))),list(xtree(simper('A,'B))))) a0:xtree(simper('A,'B))) a1:list(xtree(simper('A,'B)))))))))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(simper('A,'B),bool),bool) (\x0:simper('A,'B). (P0:fun(simper('A,'B),bool) x0:simper('A,'B))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(xtree(simper('A,'B)),bool),bool) (\x1:xtree(simper('A,'B)). (P1:fun(xtree(simper('A,'B)),bool) x1:xtree(simper('A,'B)))))) (#forall:fun(fun(list(xtree(simper('A,'B))),bool),bool) (\x2:list(xtree(simper('A,'B))). (P2:fun(list(xtree(simper('A,'B))),bool) x2:list(xtree(simper('A,'B)))))))))))))))
      #|simper_RECURSION =  |- (#forall:fun(fun(fun('A,fun('B,'Z1)),bool),bool) (\f0:fun('A,fun('B,'Z1)). (#forall:fun(fun(fun(xtree(simper('A,'B)),fun('Z2,'Z1)),bool),bool) (\f1:fun(xtree(simper('A,'B)),fun('Z2,'Z1)). (#forall:fun(fun(fun(simper('A,'B),fun('Z1,'Z2)),bool),bool) (\f2:fun(simper('A,'B),fun('Z1,'Z2)). (#forall:fun(fun(fun(list(xtree(simper('A,'B))),fun('Z0,'Z2)),bool),bool) (\f3:fun(list(xtree(simper('A,'B))),fun('Z0,'Z2)). (#forall:fun(fun('Z0,bool),bool) (\f4:'Z0. (#forall:fun(fun(fun(xtree(simper('A,'B)),fun(list(xtree(simper('A,'B))),fun('Z2,fun('Z0,'Z0)))),bool),bool) (\f5:fun(xtree(simper('A,'B)),fun(list(xtree(simper('A,'B))),fun('Z2,fun('Z0,'Z0)))). (#?:fun(fun(fun(list(xtree(simper('A,'B))),'Z0),bool),bool) (\fn0:fun(list(xtree(simper('A,'B))),'Z0). (#?:fun(fun(fun(simper('A,'B),'Z1),bool),bool) (\fn1:fun(simper('A,'B),'Z1). (#?:fun(fun(fun(xtree(simper('A,'B)),'Z2),bool),bool) (\fn2:fun(xtree(simper('A,'B)),'Z2). ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\a0:'A. (#forall:fun(fun('B,bool),bool) (\a1:'B. ((#=:fun('Z1,fun('Z1,bool)) (fn1:fun(simper('A,'B),'Z1) ((#Leaves:fun('A,fun('B,simper('A,'B))) a0:'A) a1:'B))) ((f0:fun('A,fun('B,'Z1)) a0:'A) a1:'B))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(xtree(simper('A,'B)),bool),bool) (\a:xtree(simper('A,'B)). ((#=:fun('Z1,fun('Z1,bool)) (fn1:fun(simper('A,'B),'Z1) (#Bough:fun(xtree(simper('A,'B)),simper('A,'B)) a:xtree(simper('A,'B))))) ((f1:fun(xtree(simper('A,'B)),fun('Z2,'Z1)) a:xtree(simper('A,'B))) (fn2:fun(xtree(simper('A,'B)),'Z2) a:xtree(simper('A,'B)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(simper('A,'B),bool),bool) (\a:simper('A,'B). ((#=:fun('Z2,fun('Z2,bool)) (fn2:fun(xtree(simper('A,'B)),'Z2) (#Leafx:fun(simper('A,'B),xtree(simper('A,'B))) a:simper('A,'B)))) ((f2:fun(simper('A,'B),fun('Z1,'Z2)) a:simper('A,'B)) (fn1:fun(simper('A,'B),'Z1) a:simper('A,'B))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(xtree(simper('A,'B))),bool),bool) (\a:list(xtree(simper('A,'B))). ((#=:fun('Z2,fun('Z2,bool)) (fn2:fun(xtree(simper('A,'B)),'Z2) (#Branchx:fun(list(xtree(simper('A,'B))),xtree(simper('A,'B))) a:list(xtree(simper('A,'B)))))) ((f3:fun(list(xtree(simper('A,'B))),fun('Z0,'Z2)) a:list(xtree(simper('A,'B)))) (fn0:fun(list(xtree(simper('A,'B))),'Z0) a:list(xtree(simper('A,'B))))))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('Z0,fun('Z0,bool)) (fn0:fun(list(xtree(simper('A,'B))),'Z0) #NIL:list(xtree(simper('A,'B))))) f4:'Z0)) (#forall:fun(fun(xtree(simper('A,'B)),bool),bool) (\a0:xtree(simper('A,'B)). (#forall:fun(fun(list(xtree(simper('A,'B))),bool),bool) (\a1:list(xtree(simper('A,'B))). ((#=:fun('Z0,fun('Z0,bool)) (fn0:fun(list(xtree(simper('A,'B))),'Z0) ((#CONS:fun(xtree(simper('A,'B)),fun(list(xtree(simper('A,'B))),list(xtree(simper('A,'B))))) a0:xtree(simper('A,'B))) a1:list(xtree(simper('A,'B)))))) ((((f5:fun(xtree(simper('A,'B)),fun(list(xtree(simper('A,'B))),fun('Z2,fun('Z0,'Z0)))) a0:xtree(simper('A,'B))) a1:list(xtree(simper('A,'B)))) (fn2:fun(xtree(simper('A,'B)),'Z2) a0:xtree(simper('A,'B)))) (fn0:fun(list(xtree(simper('A,'B))),'Z0) a1:list(xtree(simper('A,'B)))))))))))))))))))))))))))))))))
      #|array_INDUCTION =  |- (#forall:fun(fun(fun(array('A),bool),bool),bool) (\P:fun(array('A),bool). ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\a0:num. (#forall:fun(fun(list('A),bool),bool) (\a1:list('A). (P:fun(array('A),bool) ((#Array:fun(num,fun(list('A),array('A))) a0:num) a1:list('A)))))))) (#forall:fun(fun(array('A),bool),bool) (\x:array('A). (P:fun(array('A),bool) x:array('A)))))))
      #|array_RECURSION =  |- (#forall:fun(fun(fun(num,fun(list('A),'Z)),bool),bool) (\f:fun(num,fun(list('A),'Z)). (#?:fun(fun(fun(array('A),'Z),bool),bool) (\fn_:fun(array('A),'Z). (#forall:fun(fun(num,bool),bool) (\a0:num. (#forall:fun(fun(list('A),bool),bool) (\a1:list('A). ((#=:fun('Z,fun('Z,bool)) (fn_:fun(array('A),'Z) ((#Array:fun(num,fun(list('A),array('A))) a0:num) a1:list('A)))) ((f:fun(num,fun(list('A),'Z)) a0:num) a1:list('A)))))))))))
      #|value_INDUCTION =  |- (#forall:fun(fun(fun(value,bool),bool),bool) (\P0:fun(value,bool). (#forall:fun(fun(fun(array(value),bool),bool),bool) (\P1:fun(array(value),bool). (#forall:fun(fun(fun(list(value),bool),bool),bool) (\P2:fun(list(value),bool). (#forall:fun(fun(fun(xtree(value),bool),bool),bool) (\P3:fun(xtree(value),bool). (#forall:fun(fun(fun(list(xtree(value)),bool),bool),bool) (\P4:fun(list(xtree(value)),bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\a:num. (P0:fun(value,bool) (#Integer:fun(num,value) a:num))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(bool,bool),bool) (\a:bool. (P0:fun(value,bool) (#Boolean:fun(bool,value) a:bool))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(value),bool),bool) (\a:list(value). ((#==>:fun(bool,fun(bool,bool)) (P2:fun(list(value),bool) a:list(value))) (P0:fun(value,bool) (#List_of:fun(list(value),value) a:list(value))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(xtree(value),bool),bool) (\a:xtree(value). ((#==>:fun(bool,fun(bool,bool)) (P3:fun(xtree(value),bool) a:xtree(value))) (P0:fun(value,bool) (#Tree_of:fun(xtree(value),value) a:xtree(value))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(array(value),bool),bool) (\a:array(value). ((#==>:fun(bool,fun(bool,bool)) (P1:fun(array(value),bool) a:array(value))) (P0:fun(value,bool) (#Array_of:fun(array(value),value) a:array(value))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\a0:num. (#forall:fun(fun(list(value),bool),bool) (\a1:list(value). ((#==>:fun(bool,fun(bool,bool)) (P2:fun(list(value),bool) a1:list(value))) (P1:fun(array(value),bool) ((#Array:fun(num,fun(list(value),array(value))) a0:num) a1:list(value))))))))) ((#/\:fun(bool,fun(bool,bool)) (P2:fun(list(value),bool) #NIL:list(value))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(value,bool),bool) (\a0:value. (#forall:fun(fun(list(value),bool),bool) (\a1:list(value). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P0:fun(value,bool) a0:value)) (P2:fun(list(value),bool) a1:list(value)))) (P2:fun(list(value),bool) ((#CONS:fun(value,fun(list(value),list(value))) a0:value) a1:list(value))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(value,bool),bool) (\a:value. ((#==>:fun(bool,fun(bool,bool)) (P0:fun(value,bool) a:value)) (P3:fun(xtree(value),bool) (#Leafx:fun(value,xtree(value)) a:value)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(xtree(value)),bool),bool) (\a:list(xtree(value)). ((#==>:fun(bool,fun(bool,bool)) (P4:fun(list(xtree(value)),bool) a:list(xtree(value)))) (P3:fun(xtree(value),bool) (#Branchx:fun(list(xtree(value)),xtree(value)) a:list(xtree(value)))))))) ((#/\:fun(bool,fun(bool,bool)) (P4:fun(list(xtree(value)),bool) #NIL:list(xtree(value)))) (#forall:fun(fun(xtree(value),bool),bool) (\a0:xtree(value). (#forall:fun(fun(list(xtree(value)),bool),bool) (\a1:list(xtree(value)). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P3:fun(xtree(value),bool) a0:xtree(value))) (P4:fun(list(xtree(value)),bool) a1:list(xtree(value))))) (P4:fun(list(xtree(value)),bool) ((#CONS:fun(xtree(value),fun(list(xtree(value)),list(xtree(value)))) a0:xtree(value)) a1:list(xtree(value))))))))))))))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(value,bool),bool) (\x0:value. (P0:fun(value,bool) x0:value)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(array(value),bool),bool) (\x1:array(value). (P1:fun(array(value),bool) x1:array(value))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(value),bool),bool) (\x2:list(value). (P2:fun(list(value),bool) x2:list(value))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(xtree(value),bool),bool) (\x3:xtree(value). (P3:fun(xtree(value),bool) x3:xtree(value))))) (#forall:fun(fun(list(xtree(value)),bool),bool) (\x4:list(xtree(value)). (P4:fun(list(xtree(value)),bool) x4:list(xtree(value))))))))))))))))))))
      #|value_RECURSION =  |- (#forall:fun(fun(fun(num,'Z3),bool),bool) (\f0:fun(num,'Z3). (#forall:fun(fun(fun(bool,'Z3),bool),bool) (\f1:fun(bool,'Z3). (#forall:fun(fun(fun(list(value),fun('Z1,'Z3)),bool),bool) (\f2:fun(list(value),fun('Z1,'Z3)). (#forall:fun(fun(fun(xtree(value),fun('Z4,'Z3)),bool),bool) (\f3:fun(xtree(value),fun('Z4,'Z3)). (#forall:fun(fun(fun(array(value),fun('Z0,'Z3)),bool),bool) (\f4:fun(array(value),fun('Z0,'Z3)). (#forall:fun(fun(fun(num,fun(list(value),fun('Z1,'Z0))),bool),bool) (\f5:fun(num,fun(list(value),fun('Z1,'Z0))). (#forall:fun(fun('Z1,bool),bool) (\f6:'Z1. (#forall:fun(fun(fun(value,fun(list(value),fun('Z3,fun('Z1,'Z1)))),bool),bool) (\f7:fun(value,fun(list(value),fun('Z3,fun('Z1,'Z1)))). (#forall:fun(fun(fun(value,fun('Z3,'Z4)),bool),bool) (\f8:fun(value,fun('Z3,'Z4)). (#forall:fun(fun(fun(list(xtree(value)),fun('Z2,'Z4)),bool),bool) (\f9:fun(list(xtree(value)),fun('Z2,'Z4)). (#forall:fun(fun('Z2,bool),bool) (\f10:'Z2. (#forall:fun(fun(fun(xtree(value),fun(list(xtree(value)),fun('Z4,fun('Z2,'Z2)))),bool),bool) (\f11:fun(xtree(value),fun(list(xtree(value)),fun('Z4,fun('Z2,'Z2)))). (#?:fun(fun(fun(array(value),'Z0),bool),bool) (\fn0:fun(array(value),'Z0). (#?:fun(fun(fun(list(value),'Z1),bool),bool) (\fn1:fun(list(value),'Z1). (#?:fun(fun(fun(list(xtree(value)),'Z2),bool),bool) (\fn2:fun(list(xtree(value)),'Z2). (#?:fun(fun(fun(value,'Z3),bool),bool) (\fn3:fun(value,'Z3). (#?:fun(fun(fun(xtree(value),'Z4),bool),bool) (\fn4:fun(xtree(value),'Z4). ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\a:num. ((#=:fun('Z3,fun('Z3,bool)) (fn3:fun(value,'Z3) (#Integer:fun(num,value) a:num))) (f0:fun(num,'Z3) a:num))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(bool,bool),bool) (\a:bool. ((#=:fun('Z3,fun('Z3,bool)) (fn3:fun(value,'Z3) (#Boolean:fun(bool,value) a:bool))) (f1:fun(bool,'Z3) a:bool))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(value),bool),bool) (\a:list(value). ((#=:fun('Z3,fun('Z3,bool)) (fn3:fun(value,'Z3) (#List_of:fun(list(value),value) a:list(value)))) ((f2:fun(list(value),fun('Z1,'Z3)) a:list(value)) (fn1:fun(list(value),'Z1) a:list(value))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(xtree(value),bool),bool) (\a:xtree(value). ((#=:fun('Z3,fun('Z3,bool)) (fn3:fun(value,'Z3) (#Tree_of:fun(xtree(value),value) a:xtree(value)))) ((f3:fun(xtree(value),fun('Z4,'Z3)) a:xtree(value)) (fn4:fun(xtree(value),'Z4) a:xtree(value))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(array(value),bool),bool) (\a:array(value). ((#=:fun('Z3,fun('Z3,bool)) (fn3:fun(value,'Z3) (#Array_of:fun(array(value),value) a:array(value)))) ((f4:fun(array(value),fun('Z0,'Z3)) a:array(value)) (fn0:fun(array(value),'Z0) a:array(value))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\a0:num. (#forall:fun(fun(list(value),bool),bool) (\a1:list(value). ((#=:fun('Z0,fun('Z0,bool)) (fn0:fun(array(value),'Z0) ((#Array:fun(num,fun(list(value),array(value))) a0:num) a1:list(value)))) (((f5:fun(num,fun(list(value),fun('Z1,'Z0))) a0:num) a1:list(value)) (fn1:fun(list(value),'Z1) a1:list(value))))))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('Z1,fun('Z1,bool)) (fn1:fun(list(value),'Z1) #NIL:list(value))) f6:'Z1)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(value,bool),bool) (\a0:value. (#forall:fun(fun(list(value),bool),bool) (\a1:list(value). ((#=:fun('Z1,fun('Z1,bool)) (fn1:fun(list(value),'Z1) ((#CONS:fun(value,fun(list(value),list(value))) a0:value) a1:list(value)))) ((((f7:fun(value,fun(list(value),fun('Z3,fun('Z1,'Z1)))) a0:value) a1:list(value)) (fn3:fun(value,'Z3) a0:value)) (fn1:fun(list(value),'Z1) a1:list(value))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(value,bool),bool) (\a:value. ((#=:fun('Z4,fun('Z4,bool)) (fn4:fun(xtree(value),'Z4) (#Leafx:fun(value,xtree(value)) a:value))) ((f8:fun(value,fun('Z3,'Z4)) a:value) (fn3:fun(value,'Z3) a:value)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(xtree(value)),bool),bool) (\a:list(xtree(value)). ((#=:fun('Z4,fun('Z4,bool)) (fn4:fun(xtree(value),'Z4) (#Branchx:fun(list(xtree(value)),xtree(value)) a:list(xtree(value))))) ((f9:fun(list(xtree(value)),fun('Z2,'Z4)) a:list(xtree(value))) (fn2:fun(list(xtree(value)),'Z2) a:list(xtree(value)))))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('Z2,fun('Z2,bool)) (fn2:fun(list(xtree(value)),'Z2) #NIL:list(xtree(value)))) f10:'Z2)) (#forall:fun(fun(xtree(value),bool),bool) (\a0:xtree(value). (#forall:fun(fun(list(xtree(value)),bool),bool) (\a1:list(xtree(value)). ((#=:fun('Z2,fun('Z2,bool)) (fn2:fun(list(xtree(value)),'Z2) ((#CONS:fun(xtree(value),fun(list(xtree(value)),list(xtree(value)))) a0:xtree(value)) a1:list(xtree(value))))) ((((f11:fun(xtree(value),fun(list(xtree(value)),fun('Z4,fun('Z2,'Z2)))) a0:xtree(value)) a1:list(xtree(value))) (fn4:fun(xtree(value),'Z4) a0:xtree(value))) (fn2:fun(list(xtree(value)),'Z2) a1:list(xtree(value))))))))))))))))))))))))))))))))))))))))))))))))))))))
      #|example_INDUCTION =  |- (#forall:fun(fun(fun(command,bool),bool),bool) (\P0:fun(command,bool). (#forall:fun(fun(fun(expression,bool),bool),bool) (\P1:fun(expression,bool). (#forall:fun(fun(fun(prod(expression,expression),bool),bool),bool) (\P2:fun(prod(expression,expression),bool). (#forall:fun(fun(fun(list(command),bool),bool),bool) (\P3:fun(list(command),bool). (#forall:fun(fun(fun(prod(list(num),list(expression)),bool),bool),bool) (\P4:fun(prod(list(num),list(expression)),bool). (#forall:fun(fun(fun(list(expression),bool),bool),bool) (\P5:fun(list(expression),bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(prod(list(num),list(expression)),bool),bool) (\a:prod(list(num),list(expression)). ((#==>:fun(bool,fun(bool,bool)) (P4:fun(prod(list(num),list(expression)),bool) a:prod(list(num),list(expression)))) (P0:fun(command,bool) (#Assignment:fun(prod(list(num),list(expression)),command) a:prod(list(num),list(expression)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(command),bool),bool) (\a:list(command). ((#==>:fun(bool,fun(bool,bool)) (P3:fun(list(command),bool) a:list(command))) (P0:fun(command,bool) (#Sequence:fun(list(command),command) a:list(command))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\a:num. (P1:fun(expression,bool) (#Numeral:fun(num,expression) a:num))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(prod(expression,expression),bool),bool) (\a:prod(expression,expression). ((#==>:fun(bool,fun(bool,bool)) (P2:fun(prod(expression,expression),bool) a:prod(expression,expression))) (P1:fun(expression,bool) (#Plus:fun(prod(expression,expression),expression) a:prod(expression,expression))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(command,bool),bool) (\a:command. ((#==>:fun(bool,fun(bool,bool)) (P0:fun(command,bool) a:command)) (P1:fun(expression,bool) (#Valof:fun(command,expression) a:command)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(expression,bool),bool) (\a0:expression. (#forall:fun(fun(expression,bool),bool) (\a1:expression. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P1:fun(expression,bool) a0:expression)) (P1:fun(expression,bool) a1:expression))) (P2:fun(prod(expression,expression),bool) ((#,:fun(expression,fun(expression,prod(expression,expression))) a0:expression) a1:expression)))))))) ((#/\:fun(bool,fun(bool,bool)) (P3:fun(list(command),bool) #NIL:list(command))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(command,bool),bool) (\a0:command. (#forall:fun(fun(list(command),bool),bool) (\a1:list(command). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P0:fun(command,bool) a0:command)) (P3:fun(list(command),bool) a1:list(command)))) (P3:fun(list(command),bool) ((#CONS:fun(command,fun(list(command),list(command))) a0:command) a1:list(command))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(num),bool),bool) (\a0:list(num). (#forall:fun(fun(list(expression),bool),bool) (\a1:list(expression). ((#==>:fun(bool,fun(bool,bool)) (P5:fun(list(expression),bool) a1:list(expression))) (P4:fun(prod(list(num),list(expression)),bool) ((#,:fun(list(num),fun(list(expression),prod(list(num),list(expression)))) a0:list(num)) a1:list(expression))))))))) ((#/\:fun(bool,fun(bool,bool)) (P5:fun(list(expression),bool) #NIL:list(expression))) (#forall:fun(fun(expression,bool),bool) (\a0:expression. (#forall:fun(fun(list(expression),bool),bool) (\a1:list(expression). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P1:fun(expression,bool) a0:expression)) (P5:fun(list(expression),bool) a1:list(expression)))) (P5:fun(list(expression),bool) ((#CONS:fun(expression,fun(list(expression),list(expression))) a0:expression) a1:list(expression))))))))))))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(command,bool),bool) (\x0:command. (P0:fun(command,bool) x0:command)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(expression,bool),bool) (\x1:expression. (P1:fun(expression,bool) x1:expression)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(prod(expression,expression),bool),bool) (\x2:prod(expression,expression). (P2:fun(prod(expression,expression),bool) x2:prod(expression,expression))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(command),bool),bool) (\x3:list(command). (P3:fun(list(command),bool) x3:list(command))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(prod(list(num),list(expression)),bool),bool) (\x4:prod(list(num),list(expression)). (P4:fun(prod(list(num),list(expression)),bool) x4:prod(list(num),list(expression)))))) (#forall:fun(fun(list(expression),bool),bool) (\x5:list(expression). (P5:fun(list(expression),bool) x5:list(expression))))))))))))))))))))))
      #|example_RECURSION =  |- (#forall:fun(fun(fun(prod(list(num),list(expression)),fun('Z5,'Z0)),bool),bool) (\f0:fun(prod(list(num),list(expression)),fun('Z5,'Z0)). (#forall:fun(fun(fun(list(command),fun('Z2,'Z0)),bool),bool) (\f1:fun(list(command),fun('Z2,'Z0)). (#forall:fun(fun(fun(num,'Z1),bool),bool) (\f2:fun(num,'Z1). (#forall:fun(fun(fun(prod(expression,expression),fun('Z4,'Z1)),bool),bool) (\f3:fun(prod(expression,expression),fun('Z4,'Z1)). (#forall:fun(fun(fun(command,fun('Z0,'Z1)),bool),bool) (\f4:fun(command,fun('Z0,'Z1)). (#forall:fun(fun(fun(expression,fun(expression,fun('Z1,fun('Z1,'Z4)))),bool),bool) (\f5:fun(expression,fun(expression,fun('Z1,fun('Z1,'Z4)))). (#forall:fun(fun('Z2,bool),bool) (\f6:'Z2. (#forall:fun(fun(fun(command,fun(list(command),fun('Z0,fun('Z2,'Z2)))),bool),bool) (\f7:fun(command,fun(list(command),fun('Z0,fun('Z2,'Z2)))). (#forall:fun(fun(fun(list(num),fun(list(expression),fun('Z3,'Z5))),bool),bool) (\f8:fun(list(num),fun(list(expression),fun('Z3,'Z5))). (#forall:fun(fun('Z3,bool),bool) (\f9:'Z3. (#forall:fun(fun(fun(expression,fun(list(expression),fun('Z1,fun('Z3,'Z3)))),bool),bool) (\f10:fun(expression,fun(list(expression),fun('Z1,fun('Z3,'Z3)))). (#?:fun(fun(fun(command,'Z0),bool),bool) (\fn0:fun(command,'Z0). (#?:fun(fun(fun(expression,'Z1),bool),bool) (\fn1:fun(expression,'Z1). (#?:fun(fun(fun(list(command),'Z2),bool),bool) (\fn2:fun(list(command),'Z2). (#?:fun(fun(fun(list(expression),'Z3),bool),bool) (\fn3:fun(list(expression),'Z3). (#?:fun(fun(fun(prod(expression,expression),'Z4),bool),bool) (\fn4:fun(prod(expression,expression),'Z4). (#?:fun(fun(fun(prod(list(num),list(expression)),'Z5),bool),bool) (\fn5:fun(prod(list(num),list(expression)),'Z5). ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(prod(list(num),list(expression)),bool),bool) (\a:prod(list(num),list(expression)). ((#=:fun('Z0,fun('Z0,bool)) (fn0:fun(command,'Z0) (#Assignment:fun(prod(list(num),list(expression)),command) a:prod(list(num),list(expression))))) ((f0:fun(prod(list(num),list(expression)),fun('Z5,'Z0)) a:prod(list(num),list(expression))) (fn5:fun(prod(list(num),list(expression)),'Z5) a:prod(list(num),list(expression)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(command),bool),bool) (\a:list(command). ((#=:fun('Z0,fun('Z0,bool)) (fn0:fun(command,'Z0) (#Sequence:fun(list(command),command) a:list(command)))) ((f1:fun(list(command),fun('Z2,'Z0)) a:list(command)) (fn2:fun(list(command),'Z2) a:list(command))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\a:num. ((#=:fun('Z1,fun('Z1,bool)) (fn1:fun(expression,'Z1) (#Numeral:fun(num,expression) a:num))) (f2:fun(num,'Z1) a:num))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(prod(expression,expression),bool),bool) (\a:prod(expression,expression). ((#=:fun('Z1,fun('Z1,bool)) (fn1:fun(expression,'Z1) (#Plus:fun(prod(expression,expression),expression) a:prod(expression,expression)))) ((f3:fun(prod(expression,expression),fun('Z4,'Z1)) a:prod(expression,expression)) (fn4:fun(prod(expression,expression),'Z4) a:prod(expression,expression))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(command,bool),bool) (\a:command. ((#=:fun('Z1,fun('Z1,bool)) (fn1:fun(expression,'Z1) (#Valof:fun(command,expression) a:command))) ((f4:fun(command,fun('Z0,'Z1)) a:command) (fn0:fun(command,'Z0) a:command)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(expression,bool),bool) (\a0:expression. (#forall:fun(fun(expression,bool),bool) (\a1:expression. ((#=:fun('Z4,fun('Z4,bool)) (fn4:fun(prod(expression,expression),'Z4) ((#,:fun(expression,fun(expression,prod(expression,expression))) a0:expression) a1:expression))) ((((f5:fun(expression,fun(expression,fun('Z1,fun('Z1,'Z4)))) a0:expression) a1:expression) (fn1:fun(expression,'Z1) a0:expression)) (fn1:fun(expression,'Z1) a1:expression)))))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('Z2,fun('Z2,bool)) (fn2:fun(list(command),'Z2) #NIL:list(command))) f6:'Z2)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(command,bool),bool) (\a0:command. (#forall:fun(fun(list(command),bool),bool) (\a1:list(command). ((#=:fun('Z2,fun('Z2,bool)) (fn2:fun(list(command),'Z2) ((#CONS:fun(command,fun(list(command),list(command))) a0:command) a1:list(command)))) ((((f7:fun(command,fun(list(command),fun('Z0,fun('Z2,'Z2)))) a0:command) a1:list(command)) (fn0:fun(command,'Z0) a0:command)) (fn2:fun(list(command),'Z2) a1:list(command))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(num),bool),bool) (\a0:list(num). (#forall:fun(fun(list(expression),bool),bool) (\a1:list(expression). ((#=:fun('Z5,fun('Z5,bool)) (fn5:fun(prod(list(num),list(expression)),'Z5) ((#,:fun(list(num),fun(list(expression),prod(list(num),list(expression)))) a0:list(num)) a1:list(expression)))) (((f8:fun(list(num),fun(list(expression),fun('Z3,'Z5))) a0:list(num)) a1:list(expression)) (fn3:fun(list(expression),'Z3) a1:list(expression))))))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('Z3,fun('Z3,bool)) (fn3:fun(list(expression),'Z3) #NIL:list(expression))) f9:'Z3)) (#forall:fun(fun(expression,bool),bool) (\a0:expression. (#forall:fun(fun(list(expression),bool),bool) (\a1:list(expression). ((#=:fun('Z3,fun('Z3,bool)) (fn3:fun(list(expression),'Z3) ((#CONS:fun(expression,fun(list(expression),list(expression))) a0:expression) a1:list(expression)))) ((((f10:fun(expression,fun(list(expression),fun('Z1,fun('Z3,'Z3)))) a0:expression) a1:list(expression)) (fn1:fun(expression,'Z1) a0:expression)) (fn3:fun(list(expression),'Z3) a1:list(expression))))))))))))))))))))))))))))))))))))))))))))))))))))
      #|zonk_INDUCTION =  |- (#forall:fun(fun(fun(zonk('A),bool),bool),bool) (\P0:fun(zonk('A),bool). (#forall:fun(fun(fun(pink('A),bool),bool),bool) (\P1:fun(pink('A),bool). (#forall:fun(fun(fun(prod('A,pink('A)),bool),bool),bool) (\P2:fun(prod('A,pink('A)),bool). (#forall:fun(fun(fun(prod(zonk('A),pink('A)),bool),bool),bool) (\P3:fun(prod(zonk('A),pink('A)),bool). (#forall:fun(fun(fun(list(pink('A)),bool),bool),bool) (\P4:fun(list(pink('A)),bool). (#forall:fun(fun(fun(prod(list(mutual(zonk('A),pink('A),'A)),expression),bool),bool),bool) (\P5:fun(prod(list(mutual(zonk('A),pink('A),'A)),expression),bool). (#forall:fun(fun(fun(list(mutual(zonk('A),pink('A),'A)),bool),bool),bool) (\P6:fun(list(mutual(zonk('A),pink('A),'A)),bool). (#forall:fun(fun(fun(mutual(zonk('A),pink('A),'A),bool),bool),bool) (\P7:fun(mutual(zonk('A),pink('A),'A),bool). (#forall:fun(fun(fun(otherone(zonk('A),pink('A),'A),bool),bool),bool) (\P8:fun(otherone(zonk('A),pink('A),'A),bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(prod(list(mutual(zonk('A),pink('A),'A)),expression),bool),bool) (\a:prod(list(mutual(zonk('A),pink('A),'A)),expression). ((#==>:fun(bool,fun(bool,bool)) (P5:fun(prod(list(mutual(zonk('A),pink('A),'A)),expression),bool) a:prod(list(mutual(zonk('A),pink('A),'A)),expression))) (P0:fun(zonk('A),bool) (#Stonk:fun(prod(list(mutual(zonk('A),pink('A),'A)),expression),zonk('A)) a:prod(list(mutual(zonk('A),pink('A),'A)),expression))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(zonk('A),bool),bool) (\a0:zonk('A). (#forall:fun(fun(list(pink('A)),bool),bool) (\a1:list(pink('A)). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P0:fun(zonk('A),bool) a0:zonk('A))) (P4:fun(list(pink('A)),bool) a1:list(pink('A))))) (P0:fun(zonk('A),bool) ((#Tonk:fun(zonk('A),fun(list(pink('A)),zonk('A))) a0:zonk('A)) a1:list(pink('A)))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\a:num. (P0:fun(zonk('A),bool) (#Honk:fun(num,zonk('A)) a:num))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(prod(zonk('A),pink('A)),bool),bool) (\a:prod(zonk('A),pink('A)). ((#==>:fun(bool,fun(bool,bool)) (P3:fun(prod(zonk('A),pink('A)),bool) a:prod(zonk('A),pink('A)))) (P1:fun(pink('A),bool) (#Floyd:fun(prod(zonk('A),pink('A)),pink('A)) a:prod(zonk('A),pink('A)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\a:num. (P1:fun(pink('A),bool) (#Purple:fun(num,pink('A)) a:num))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(prod('A,pink('A)),bool),bool) (\a:prod('A,pink('A)). ((#==>:fun(bool,fun(bool,bool)) (P2:fun(prod('A,pink('A)),bool) a:prod('A,pink('A)))) (P1:fun(pink('A),bool) (#Rain:fun(prod('A,pink('A)),pink('A)) a:prod('A,pink('A)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\a0:'A. (#forall:fun(fun(pink('A),bool),bool) (\a1:pink('A). ((#==>:fun(bool,fun(bool,bool)) (P1:fun(pink('A),bool) a1:pink('A))) (P2:fun(prod('A,pink('A)),bool) ((#,:fun('A,fun(pink('A),prod('A,pink('A)))) a0:'A) a1:pink('A))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(zonk('A),bool),bool) (\a0:zonk('A). (#forall:fun(fun(pink('A),bool),bool) (\a1:pink('A). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P0:fun(zonk('A),bool) a0:zonk('A))) (P1:fun(pink('A),bool) a1:pink('A)))) (P3:fun(prod(zonk('A),pink('A)),bool) ((#,:fun(zonk('A),fun(pink('A),prod(zonk('A),pink('A)))) a0:zonk('A)) a1:pink('A))))))))) ((#/\:fun(bool,fun(bool,bool)) (P4:fun(list(pink('A)),bool) #NIL:list(pink('A)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(pink('A),bool),bool) (\a0:pink('A). (#forall:fun(fun(list(pink('A)),bool),bool) (\a1:list(pink('A)). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P1:fun(pink('A),bool) a0:pink('A))) (P4:fun(list(pink('A)),bool) a1:list(pink('A))))) (P4:fun(list(pink('A)),bool) ((#CONS:fun(pink('A),fun(list(pink('A)),list(pink('A)))) a0:pink('A)) a1:list(pink('A)))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(mutual(zonk('A),pink('A),'A)),bool),bool) (\a0:list(mutual(zonk('A),pink('A),'A)). (#forall:fun(fun(expression,bool),bool) (\a1:expression. ((#==>:fun(bool,fun(bool,bool)) (P6:fun(list(mutual(zonk('A),pink('A),'A)),bool) a0:list(mutual(zonk('A),pink('A),'A)))) (P5:fun(prod(list(mutual(zonk('A),pink('A),'A)),expression),bool) ((#,:fun(list(mutual(zonk('A),pink('A),'A)),fun(expression,prod(list(mutual(zonk('A),pink('A),'A)),expression))) a0:list(mutual(zonk('A),pink('A),'A))) a1:expression)))))))) ((#/\:fun(bool,fun(bool,bool)) (P6:fun(list(mutual(zonk('A),pink('A),'A)),bool) #NIL:list(mutual(zonk('A),pink('A),'A)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(mutual(zonk('A),pink('A),'A),bool),bool) (\a0:mutual(zonk('A),pink('A),'A). (#forall:fun(fun(list(mutual(zonk('A),pink('A),'A)),bool),bool) (\a1:list(mutual(zonk('A),pink('A),'A)). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P7:fun(mutual(zonk('A),pink('A),'A),bool) a0:mutual(zonk('A),pink('A),'A))) (P6:fun(list(mutual(zonk('A),pink('A),'A)),bool) a1:list(mutual(zonk('A),pink('A),'A))))) (P6:fun(list(mutual(zonk('A),pink('A),'A)),bool) ((#CONS:fun(mutual(zonk('A),pink('A),'A),fun(list(mutual(zonk('A),pink('A),'A)),list(mutual(zonk('A),pink('A),'A)))) a0:mutual(zonk('A),pink('A),'A)) a1:list(mutual(zonk('A),pink('A),'A)))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(zonk('A),bool),bool) (\a0:zonk('A). (#forall:fun(fun(mutual(zonk('A),pink('A),'A),bool),bool) (\a1:mutual(zonk('A),pink('A),'A). (#forall:fun(fun('A,bool),bool) (\a2:'A. (#forall:fun(fun(otherone(zonk('A),pink('A),'A),bool),bool) (\a3:otherone(zonk('A),pink('A),'A). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P0:fun(zonk('A),bool) a0:zonk('A))) ((#/\:fun(bool,fun(bool,bool)) (P7:fun(mutual(zonk('A),pink('A),'A),bool) a1:mutual(zonk('A),pink('A),'A))) (P8:fun(otherone(zonk('A),pink('A),'A),bool) a3:otherone(zonk('A),pink('A),'A))))) (P7:fun(mutual(zonk('A),pink('A),'A),bool) ((((#Mutual:fun(zonk('A),fun(mutual(zonk('A),pink('A),'A),fun('A,fun(otherone(zonk('A),pink('A),'A),mutual(zonk('A),pink('A),'A))))) a0:zonk('A)) a1:mutual(zonk('A),pink('A),'A)) a2:'A) a3:otherone(zonk('A),pink('A),'A))))))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\a0:'A. (#forall:fun(fun(otherone(zonk('A),pink('A),'A),bool),bool) (\a1:otherone(zonk('A),pink('A),'A). ((#==>:fun(bool,fun(bool,bool)) (P8:fun(otherone(zonk('A),pink('A),'A),bool) a1:otherone(zonk('A),pink('A),'A))) (P7:fun(mutual(zonk('A),pink('A),'A),bool) ((#Friend:fun('A,fun(otherone(zonk('A),pink('A),'A),mutual(zonk('A),pink('A),'A))) a0:'A) a1:otherone(zonk('A),pink('A),'A))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(pink('A),bool),bool) (\a:pink('A). ((#==>:fun(bool,fun(bool,bool)) (P1:fun(pink('A),bool) a:pink('A))) (P8:fun(otherone(zonk('A),pink('A),'A),bool) (#Great:fun(pink('A),otherone(zonk('A),pink('A),'A)) a:pink('A))))))) (#forall:fun(fun(mutual(zonk('A),pink('A),'A),bool),bool) (\a0:mutual(zonk('A),pink('A),'A). (#forall:fun(fun(otherone(zonk('A),pink('A),'A),bool),bool) (\a1:otherone(zonk('A),pink('A),'A). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P7:fun(mutual(zonk('A),pink('A),'A),bool) a0:mutual(zonk('A),pink('A),'A))) (P8:fun(otherone(zonk('A),pink('A),'A),bool) a1:otherone(zonk('A),pink('A),'A)))) (P8:fun(otherone(zonk('A),pink('A),'A),bool) ((#Expectations:fun(mutual(zonk('A),pink('A),'A),fun(otherone(zonk('A),pink('A),'A),otherone(zonk('A),pink('A),'A))) a0:mutual(zonk('A),pink('A),'A)) a1:otherone(zonk('A),pink('A),'A))))))))))))))))))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(zonk('A),bool),bool) (\x0:zonk('A). (P0:fun(zonk('A),bool) x0:zonk('A))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(pink('A),bool),bool) (\x1:pink('A). (P1:fun(pink('A),bool) x1:pink('A))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(prod('A,pink('A)),bool),bool) (\x2:prod('A,pink('A)). (P2:fun(prod('A,pink('A)),bool) x2:prod('A,pink('A)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(prod(zonk('A),pink('A)),bool),bool) (\x3:prod(zonk('A),pink('A)). (P3:fun(prod(zonk('A),pink('A)),bool) x3:prod(zonk('A),pink('A)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(pink('A)),bool),bool) (\x4:list(pink('A)). (P4:fun(list(pink('A)),bool) x4:list(pink('A)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(prod(list(mutual(zonk('A),pink('A),'A)),expression),bool),bool) (\x5:prod(list(mutual(zonk('A),pink('A),'A)),expression). (P5:fun(prod(list(mutual(zonk('A),pink('A),'A)),expression),bool) x5:prod(list(mutual(zonk('A),pink('A),'A)),expression))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(mutual(zonk('A),pink('A),'A)),bool),bool) (\x6:list(mutual(zonk('A),pink('A),'A)). (P6:fun(list(mutual(zonk('A),pink('A),'A)),bool) x6:list(mutual(zonk('A),pink('A),'A)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(mutual(zonk('A),pink('A),'A),bool),bool) (\x7:mutual(zonk('A),pink('A),'A). (P7:fun(mutual(zonk('A),pink('A),'A),bool) x7:mutual(zonk('A),pink('A),'A))))) (#forall:fun(fun(otherone(zonk('A),pink('A),'A),bool),bool) (\x8:otherone(zonk('A),pink('A),'A). (P8:fun(otherone(zonk('A),pink('A),'A),bool) x8:otherone(zonk('A),pink('A),'A)))))))))))))))))))))))))))))))
      #|zonk_RECURSION =  |- (#forall:fun(fun(fun(prod(list(mutual(zonk('A),pink('A),'A)),expression),fun('Z7,'Z8)),bool),bool) (\f0:fun(prod(list(mutual(zonk('A),pink('A),'A)),expression),fun('Z7,'Z8)). (#forall:fun(fun(fun(zonk('A),fun(list(pink('A)),fun('Z8,fun('Z0,'Z8)))),bool),bool) (\f1:fun(zonk('A),fun(list(pink('A)),fun('Z8,fun('Z0,'Z8)))). (#forall:fun(fun(fun(num,'Z8),bool),bool) (\f2:fun(num,'Z8). (#forall:fun(fun(fun(prod(zonk('A),pink('A)),fun('Z6,'Z4)),bool),bool) (\f3:fun(prod(zonk('A),pink('A)),fun('Z6,'Z4)). (#forall:fun(fun(fun(num,'Z4),bool),bool) (\f4:fun(num,'Z4). (#forall:fun(fun(fun(prod('A,pink('A)),fun('Z5,'Z4)),bool),bool) (\f5:fun(prod('A,pink('A)),fun('Z5,'Z4)). (#forall:fun(fun(fun('A,fun(pink('A),fun('Z4,'Z5))),bool),bool) (\f6:fun('A,fun(pink('A),fun('Z4,'Z5))). (#forall:fun(fun(fun(zonk('A),fun(pink('A),fun('Z8,fun('Z4,'Z6)))),bool),bool) (\f7:fun(zonk('A),fun(pink('A),fun('Z8,fun('Z4,'Z6)))). (#forall:fun(fun('Z0,bool),bool) (\f8:'Z0. (#forall:fun(fun(fun(pink('A),fun(list(pink('A)),fun('Z4,fun('Z0,'Z0)))),bool),bool) (\f9:fun(pink('A),fun(list(pink('A)),fun('Z4,fun('Z0,'Z0)))). (#forall:fun(fun(fun(expression,fun(list(mutual(zonk('A),pink('A),'A)),fun('Z1,'Z7))),bool),bool) (\f10:fun(expression,fun(list(mutual(zonk('A),pink('A),'A)),fun('Z1,'Z7))). (#forall:fun(fun('Z1,bool),bool) (\f11:'Z1. (#forall:fun(fun(fun(mutual(zonk('A),pink('A),'A),fun(list(mutual(zonk('A),pink('A),'A)),fun('Z2,fun('Z1,'Z1)))),bool),bool) (\f12:fun(mutual(zonk('A),pink('A),'A),fun(list(mutual(zonk('A),pink('A),'A)),fun('Z2,fun('Z1,'Z1)))). (#forall:fun(fun(fun('A,fun(zonk('A),fun(mutual(zonk('A),pink('A),'A),fun(otherone(zonk('A),pink('A),'A),fun('Z8,fun('Z2,fun('Z3,'Z2))))))),bool),bool) (\f13:fun('A,fun(zonk('A),fun(mutual(zonk('A),pink('A),'A),fun(otherone(zonk('A),pink('A),'A),fun('Z8,fun('Z2,fun('Z3,'Z2))))))). (#forall:fun(fun(fun('A,fun(otherone(zonk('A),pink('A),'A),fun('Z3,'Z2))),bool),bool) (\f14:fun('A,fun(otherone(zonk('A),pink('A),'A),fun('Z3,'Z2))). (#forall:fun(fun(fun(pink('A),fun('Z4,'Z3)),bool),bool) (\f15:fun(pink('A),fun('Z4,'Z3)). (#forall:fun(fun(fun(mutual(zonk('A),pink('A),'A),fun(otherone(zonk('A),pink('A),'A),fun('Z2,fun('Z3,'Z3)))),bool),bool) (\f16:fun(mutual(zonk('A),pink('A),'A),fun(otherone(zonk('A),pink('A),'A),fun('Z2,fun('Z3,'Z3)))). (#?:fun(fun(fun(list(pink('A)),'Z0),bool),bool) (\fn0:fun(list(pink('A)),'Z0). (#?:fun(fun(fun(list(mutual(zonk('A),pink('A),'A)),'Z1),bool),bool) (\fn1:fun(list(mutual(zonk('A),pink('A),'A)),'Z1). (#?:fun(fun(fun(mutual(zonk('A),pink('A),'A),'Z2),bool),bool) (\fn2:fun(mutual(zonk('A),pink('A),'A),'Z2). (#?:fun(fun(fun(otherone(zonk('A),pink('A),'A),'Z3),bool),bool) (\fn3:fun(otherone(zonk('A),pink('A),'A),'Z3). (#?:fun(fun(fun(pink('A),'Z4),bool),bool) (\fn4:fun(pink('A),'Z4). (#?:fun(fun(fun(prod('A,pink('A)),'Z5),bool),bool) (\fn5:fun(prod('A,pink('A)),'Z5). (#?:fun(fun(fun(prod(zonk('A),pink('A)),'Z6),bool),bool) (\fn6:fun(prod(zonk('A),pink('A)),'Z6). (#?:fun(fun(fun(prod(list(mutual(zonk('A),pink('A),'A)),expression),'Z7),bool),bool) (\fn7:fun(prod(list(mutual(zonk('A),pink('A),'A)),expression),'Z7). (#?:fun(fun(fun(zonk('A),'Z8),bool),bool) (\fn8:fun(zonk('A),'Z8). ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(prod(list(mutual(zonk('A),pink('A),'A)),expression),bool),bool) (\a:prod(list(mutual(zonk('A),pink('A),'A)),expression). ((#=:fun('Z8,fun('Z8,bool)) (fn8:fun(zonk('A),'Z8) (#Stonk:fun(prod(list(mutual(zonk('A),pink('A),'A)),expression),zonk('A)) a:prod(list(mutual(zonk('A),pink('A),'A)),expression)))) ((f0:fun(prod(list(mutual(zonk('A),pink('A),'A)),expression),fun('Z7,'Z8)) a:prod(list(mutual(zonk('A),pink('A),'A)),expression)) (fn7:fun(prod(list(mutual(zonk('A),pink('A),'A)),expression),'Z7) a:prod(list(mutual(zonk('A),pink('A),'A)),expression))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(zonk('A),bool),bool) (\a0:zonk('A). (#forall:fun(fun(list(pink('A)),bool),bool) (\a1:list(pink('A)). ((#=:fun('Z8,fun('Z8,bool)) (fn8:fun(zonk('A),'Z8) ((#Tonk:fun(zonk('A),fun(list(pink('A)),zonk('A))) a0:zonk('A)) a1:list(pink('A))))) ((((f1:fun(zonk('A),fun(list(pink('A)),fun('Z8,fun('Z0,'Z8)))) a0:zonk('A)) a1:list(pink('A))) (fn8:fun(zonk('A),'Z8) a0:zonk('A))) (fn0:fun(list(pink('A)),'Z0) a1:list(pink('A)))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\a:num. ((#=:fun('Z8,fun('Z8,bool)) (fn8:fun(zonk('A),'Z8) (#Honk:fun(num,zonk('A)) a:num))) (f2:fun(num,'Z8) a:num))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(prod(zonk('A),pink('A)),bool),bool) (\a:prod(zonk('A),pink('A)). ((#=:fun('Z4,fun('Z4,bool)) (fn4:fun(pink('A),'Z4) (#Floyd:fun(prod(zonk('A),pink('A)),pink('A)) a:prod(zonk('A),pink('A))))) ((f3:fun(prod(zonk('A),pink('A)),fun('Z6,'Z4)) a:prod(zonk('A),pink('A))) (fn6:fun(prod(zonk('A),pink('A)),'Z6) a:prod(zonk('A),pink('A)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\a:num. ((#=:fun('Z4,fun('Z4,bool)) (fn4:fun(pink('A),'Z4) (#Purple:fun(num,pink('A)) a:num))) (f4:fun(num,'Z4) a:num))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(prod('A,pink('A)),bool),bool) (\a:prod('A,pink('A)). ((#=:fun('Z4,fun('Z4,bool)) (fn4:fun(pink('A),'Z4) (#Rain:fun(prod('A,pink('A)),pink('A)) a:prod('A,pink('A))))) ((f5:fun(prod('A,pink('A)),fun('Z5,'Z4)) a:prod('A,pink('A))) (fn5:fun(prod('A,pink('A)),'Z5) a:prod('A,pink('A)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\a0:'A. (#forall:fun(fun(pink('A),bool),bool) (\a1:pink('A). ((#=:fun('Z5,fun('Z5,bool)) (fn5:fun(prod('A,pink('A)),'Z5) ((#,:fun('A,fun(pink('A),prod('A,pink('A)))) a0:'A) a1:pink('A)))) (((f6:fun('A,fun(pink('A),fun('Z4,'Z5))) a0:'A) a1:pink('A)) (fn4:fun(pink('A),'Z4) a1:pink('A))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(zonk('A),bool),bool) (\a0:zonk('A). (#forall:fun(fun(pink('A),bool),bool) (\a1:pink('A). ((#=:fun('Z6,fun('Z6,bool)) (fn6:fun(prod(zonk('A),pink('A)),'Z6) ((#,:fun(zonk('A),fun(pink('A),prod(zonk('A),pink('A)))) a0:zonk('A)) a1:pink('A)))) ((((f7:fun(zonk('A),fun(pink('A),fun('Z8,fun('Z4,'Z6)))) a0:zonk('A)) a1:pink('A)) (fn8:fun(zonk('A),'Z8) a0:zonk('A))) (fn4:fun(pink('A),'Z4) a1:pink('A))))))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('Z0,fun('Z0,bool)) (fn0:fun(list(pink('A)),'Z0) #NIL:list(pink('A)))) f8:'Z0)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(pink('A),bool),bool) (\a0:pink('A). (#forall:fun(fun(list(pink('A)),bool),bool) (\a1:list(pink('A)). ((#=:fun('Z0,fun('Z0,bool)) (fn0:fun(list(pink('A)),'Z0) ((#CONS:fun(pink('A),fun(list(pink('A)),list(pink('A)))) a0:pink('A)) a1:list(pink('A))))) ((((f9:fun(pink('A),fun(list(pink('A)),fun('Z4,fun('Z0,'Z0)))) a0:pink('A)) a1:list(pink('A))) (fn4:fun(pink('A),'Z4) a0:pink('A))) (fn0:fun(list(pink('A)),'Z0) a1:list(pink('A)))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(mutual(zonk('A),pink('A),'A)),bool),bool) (\a0:list(mutual(zonk('A),pink('A),'A)). (#forall:fun(fun(expression,bool),bool) (\a1:expression. ((#=:fun('Z7,fun('Z7,bool)) (fn7:fun(prod(list(mutual(zonk('A),pink('A),'A)),expression),'Z7) ((#,:fun(list(mutual(zonk('A),pink('A),'A)),fun(expression,prod(list(mutual(zonk('A),pink('A),'A)),expression))) a0:list(mutual(zonk('A),pink('A),'A))) a1:expression))) (((f10:fun(expression,fun(list(mutual(zonk('A),pink('A),'A)),fun('Z1,'Z7))) a1:expression) a0:list(mutual(zonk('A),pink('A),'A))) (fn1:fun(list(mutual(zonk('A),pink('A),'A)),'Z1) a0:list(mutual(zonk('A),pink('A),'A)))))))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('Z1,fun('Z1,bool)) (fn1:fun(list(mutual(zonk('A),pink('A),'A)),'Z1) #NIL:list(mutual(zonk('A),pink('A),'A)))) f11:'Z1)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(mutual(zonk('A),pink('A),'A),bool),bool) (\a0:mutual(zonk('A),pink('A),'A). (#forall:fun(fun(list(mutual(zonk('A),pink('A),'A)),bool),bool) (\a1:list(mutual(zonk('A),pink('A),'A)). ((#=:fun('Z1,fun('Z1,bool)) (fn1:fun(list(mutual(zonk('A),pink('A),'A)),'Z1) ((#CONS:fun(mutual(zonk('A),pink('A),'A),fun(list(mutual(zonk('A),pink('A),'A)),list(mutual(zonk('A),pink('A),'A)))) a0:mutual(zonk('A),pink('A),'A)) a1:list(mutual(zonk('A),pink('A),'A))))) ((((f12:fun(mutual(zonk('A),pink('A),'A),fun(list(mutual(zonk('A),pink('A),'A)),fun('Z2,fun('Z1,'Z1)))) a0:mutual(zonk('A),pink('A),'A)) a1:list(mutual(zonk('A),pink('A),'A))) (fn2:fun(mutual(zonk('A),pink('A),'A),'Z2) a0:mutual(zonk('A),pink('A),'A))) (fn1:fun(list(mutual(zonk('A),pink('A),'A)),'Z1) a1:list(mutual(zonk('A),pink('A),'A)))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(zonk('A),bool),bool) (\a0:zonk('A). (#forall:fun(fun(mutual(zonk('A),pink('A),'A),bool),bool) (\a1:mutual(zonk('A),pink('A),'A). (#forall:fun(fun('A,bool),bool) (\a2:'A. (#forall:fun(fun(otherone(zonk('A),pink('A),'A),bool),bool) (\a3:otherone(zonk('A),pink('A),'A). ((#=:fun('Z2,fun('Z2,bool)) (fn2:fun(mutual(zonk('A),pink('A),'A),'Z2) ((((#Mutual:fun(zonk('A),fun(mutual(zonk('A),pink('A),'A),fun('A,fun(otherone(zonk('A),pink('A),'A),mutual(zonk('A),pink('A),'A))))) a0:zonk('A)) a1:mutual(zonk('A),pink('A),'A)) a2:'A) a3:otherone(zonk('A),pink('A),'A)))) (((((((f13:fun('A,fun(zonk('A),fun(mutual(zonk('A),pink('A),'A),fun(otherone(zonk('A),pink('A),'A),fun('Z8,fun('Z2,fun('Z3,'Z2))))))) a2:'A) a0:zonk('A)) a1:mutual(zonk('A),pink('A),'A)) a3:otherone(zonk('A),pink('A),'A)) (fn8:fun(zonk('A),'Z8) a0:zonk('A))) (fn2:fun(mutual(zonk('A),pink('A),'A),'Z2) a1:mutual(zonk('A),pink('A),'A))) (fn3:fun(otherone(zonk('A),pink('A),'A),'Z3) a3:otherone(zonk('A),pink('A),'A))))))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\a0:'A. (#forall:fun(fun(otherone(zonk('A),pink('A),'A),bool),bool) (\a1:otherone(zonk('A),pink('A),'A). ((#=:fun('Z2,fun('Z2,bool)) (fn2:fun(mutual(zonk('A),pink('A),'A),'Z2) ((#Friend:fun('A,fun(otherone(zonk('A),pink('A),'A),mutual(zonk('A),pink('A),'A))) a0:'A) a1:otherone(zonk('A),pink('A),'A)))) (((f14:fun('A,fun(otherone(zonk('A),pink('A),'A),fun('Z3,'Z2))) a0:'A) a1:otherone(zonk('A),pink('A),'A)) (fn3:fun(otherone(zonk('A),pink('A),'A),'Z3) a1:otherone(zonk('A),pink('A),'A))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(pink('A),bool),bool) (\a:pink('A). ((#=:fun('Z3,fun('Z3,bool)) (fn3:fun(otherone(zonk('A),pink('A),'A),'Z3) (#Great:fun(pink('A),otherone(zonk('A),pink('A),'A)) a:pink('A)))) ((f15:fun(pink('A),fun('Z4,'Z3)) a:pink('A)) (fn4:fun(pink('A),'Z4) a:pink('A))))))) (#forall:fun(fun(mutual(zonk('A),pink('A),'A),bool),bool) (\a0:mutual(zonk('A),pink('A),'A). (#forall:fun(fun(otherone(zonk('A),pink('A),'A),bool),bool) (\a1:otherone(zonk('A),pink('A),'A). ((#=:fun('Z3,fun('Z3,bool)) (fn3:fun(otherone(zonk('A),pink('A),'A),'Z3) ((#Expectations:fun(mutual(zonk('A),pink('A),'A),fun(otherone(zonk('A),pink('A),'A),otherone(zonk('A),pink('A),'A))) a0:mutual(zonk('A),pink('A),'A)) a1:otherone(zonk('A),pink('A),'A)))) ((((f16:fun(mutual(zonk('A),pink('A),'A),fun(otherone(zonk('A),pink('A),'A),fun('Z2,fun('Z3,'Z3)))) a0:mutual(zonk('A),pink('A),'A)) a1:otherone(zonk('A),pink('A),'A)) (fn2:fun(mutual(zonk('A),pink('A),'A),'Z2) a0:mutual(zonk('A),pink('A),'A))) (fn3:fun(otherone(zonk('A),pink('A),'A),'Z3) a1:otherone(zonk('A),pink('A),'A))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
      #|string_INDUCTION =  |- (#forall:fun(fun(fun(string,bool),bool),bool) (\P:fun(string,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P:fun(string,bool) #EMPTY_STRING:string)) (#forall:fun(fun(num,bool),bool) (\a0:num. (#forall:fun(fun(list(char),bool),bool) (\a1:list(char). (P:fun(string,bool) ((#CONS_STRING:fun(num,fun(list(char),string)) a0:num) a1:list(char))))))))) (#forall:fun(fun(string,bool),bool) (\x:string. (P:fun(string,bool) x:string))))))
      #|string_RECURSION =  |- (#forall:fun(fun('Z,bool),bool) (\f0:'Z. (#forall:fun(fun(fun(num,fun(list(char),'Z)),bool),bool) (\f1:fun(num,fun(list(char),'Z)). (#?:fun(fun(fun(string,'Z),bool),bool) (\fn_:fun(string,'Z). ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('Z,fun('Z,bool)) (fn_:fun(string,'Z) #EMPTY_STRING:string)) f0:'Z)) (#forall:fun(fun(num,bool),bool) (\a0:num. (#forall:fun(fun(list(char),bool),bool) (\a1:list(char). ((#=:fun('Z,fun('Z,bool)) (fn_:fun(string,'Z) ((#CONS_STRING:fun(num,fun(list(char),string)) a0:num) a1:list(char)))) ((f1:fun(num,fun(list(char),'Z)) a0:num) a1:list(char))))))))))))))
      #|strid_INDUCTION =  |- (#forall:fun(fun(fun(strid,bool),bool),bool) (\P0:fun(strid,bool). (#forall:fun(fun(fun(var,bool),bool),bool) (\P1:fun(var,bool). (#forall:fun(fun(fun(con,bool),bool),bool) (\P2:fun(con,bool). (#forall:fun(fun(fun(scon,bool),bool),bool) (\P3:fun(scon,bool). (#forall:fun(fun(fun(excon,bool),bool),bool) (\P4:fun(excon,bool). (#forall:fun(fun(fun(label,bool),bool),bool) (\P5:fun(label,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a:list(char). (P0:fun(strid,bool) (#STRID:fun(list(char),strid) a:list(char)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a:list(char). (P1:fun(var,bool) (#VAR:fun(list(char),var) a:list(char)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a:list(char). (P2:fun(con,bool) (#CON:fun(list(char),con) a:list(char)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\a:int. (P3:fun(scon,bool) (#SCINT:fun(int,scon) a:int))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a:list(char). (P3:fun(scon,bool) (#SCSTR:fun(list(char),scon) a:list(char)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a:list(char). (P4:fun(excon,bool) (#EXCON:fun(list(char),excon) a:list(char)))))) (#forall:fun(fun(list(char),bool),bool) (\a:list(char). (P5:fun(label,bool) (#LABEL:fun(list(char),label) a:list(char)))))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(strid,bool),bool) (\x0:strid. (P0:fun(strid,bool) x0:strid)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(var,bool),bool) (\x1:var. (P1:fun(var,bool) x1:var)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(con,bool),bool) (\x2:con. (P2:fun(con,bool) x2:con)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(scon,bool),bool) (\x3:scon. (P3:fun(scon,bool) x3:scon)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(excon,bool),bool) (\x4:excon. (P4:fun(excon,bool) x4:excon)))) (#forall:fun(fun(label,bool),bool) (\x5:label. (P5:fun(label,bool) x5:label)))))))))))))))))))))
      #|strid_RECURSION =  |- (#forall:fun(fun(fun(list(char),'Z4),bool),bool) (\f0:fun(list(char),'Z4). (#forall:fun(fun(fun(list(char),'Z5),bool),bool) (\f1:fun(list(char),'Z5). (#forall:fun(fun(fun(list(char),'Z0),bool),bool) (\f2:fun(list(char),'Z0). (#forall:fun(fun(fun(int,'Z3),bool),bool) (\f3:fun(int,'Z3). (#forall:fun(fun(fun(list(char),'Z3),bool),bool) (\f4:fun(list(char),'Z3). (#forall:fun(fun(fun(list(char),'Z1),bool),bool) (\f5:fun(list(char),'Z1). (#forall:fun(fun(fun(list(char),'Z2),bool),bool) (\f6:fun(list(char),'Z2). (#?:fun(fun(fun(con,'Z0),bool),bool) (\fn0:fun(con,'Z0). (#?:fun(fun(fun(excon,'Z1),bool),bool) (\fn1:fun(excon,'Z1). (#?:fun(fun(fun(label,'Z2),bool),bool) (\fn2:fun(label,'Z2). (#?:fun(fun(fun(scon,'Z3),bool),bool) (\fn3:fun(scon,'Z3). (#?:fun(fun(fun(strid,'Z4),bool),bool) (\fn4:fun(strid,'Z4). (#?:fun(fun(fun(var,'Z5),bool),bool) (\fn5:fun(var,'Z5). ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a:list(char). ((#=:fun('Z4,fun('Z4,bool)) (fn4:fun(strid,'Z4) (#STRID:fun(list(char),strid) a:list(char)))) (f0:fun(list(char),'Z4) a:list(char)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a:list(char). ((#=:fun('Z5,fun('Z5,bool)) (fn5:fun(var,'Z5) (#VAR:fun(list(char),var) a:list(char)))) (f1:fun(list(char),'Z5) a:list(char)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a:list(char). ((#=:fun('Z0,fun('Z0,bool)) (fn0:fun(con,'Z0) (#CON:fun(list(char),con) a:list(char)))) (f2:fun(list(char),'Z0) a:list(char)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(int,bool),bool) (\a:int. ((#=:fun('Z3,fun('Z3,bool)) (fn3:fun(scon,'Z3) (#SCINT:fun(int,scon) a:int))) (f3:fun(int,'Z3) a:int))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a:list(char). ((#=:fun('Z3,fun('Z3,bool)) (fn3:fun(scon,'Z3) (#SCSTR:fun(list(char),scon) a:list(char)))) (f4:fun(list(char),'Z3) a:list(char)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a:list(char). ((#=:fun('Z1,fun('Z1,bool)) (fn1:fun(excon,'Z1) (#EXCON:fun(list(char),excon) a:list(char)))) (f5:fun(list(char),'Z1) a:list(char)))))) (#forall:fun(fun(list(char),bool),bool) (\a:list(char). ((#=:fun('Z2,fun('Z2,bool)) (fn2:fun(label,'Z2) (#LABEL:fun(list(char),label) a:list(char)))) (f6:fun(list(char),'Z2) a:list(char)))))))))))))))))))))))))))))))))))))
      #|nonemptylist_INDUCTION =  |- (#forall:fun(fun(fun(nonemptylist('A),bool),bool),bool) (\P:fun(nonemptylist('A),bool). ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\a0:'A. (#forall:fun(fun(list('A),bool),bool) (\a1:list('A). (P:fun(nonemptylist('A),bool) ((#Head_and_tail:fun('A,fun(list('A),nonemptylist('A))) a0:'A) a1:list('A)))))))) (#forall:fun(fun(nonemptylist('A),bool),bool) (\x:nonemptylist('A). (P:fun(nonemptylist('A),bool) x:nonemptylist('A)))))))
      #|nonemptylist_RECURSION =  |- (#forall:fun(fun(fun('A,fun(list('A),'Z)),bool),bool) (\f:fun('A,fun(list('A),'Z)). (#?:fun(fun(fun(nonemptylist('A),'Z),bool),bool) (\fn_:fun(nonemptylist('A),'Z). (#forall:fun(fun('A,bool),bool) (\a0:'A. (#forall:fun(fun(list('A),bool),bool) (\a1:list('A). ((#=:fun('Z,fun('Z,bool)) (fn_:fun(nonemptylist('A),'Z) ((#Head_and_tail:fun('A,fun(list('A),nonemptylist('A))) a0:'A) a1:list('A)))) ((f:fun('A,fun(list('A),'Z)) a0:'A) a1:list('A)))))))))))
      #|long_INDUCTION =  |- (#forall:fun(fun(fun(long('A),bool),bool),bool) (\P:fun(long('A),bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\a:'A. (P:fun(long('A),bool) (#BASE:fun('A,long('A)) a:'A))))) (#forall:fun(fun(strid,bool),bool) (\a0:strid. (#forall:fun(fun(long('A),bool),bool) (\a1:long('A). ((#==>:fun(bool,fun(bool,bool)) (P:fun(long('A),bool) a1:long('A))) (P:fun(long('A),bool) ((#QUALIFIED:fun(strid,fun(long('A),long('A))) a0:strid) a1:long('A)))))))))) (#forall:fun(fun(long('A),bool),bool) (\x:long('A). (P:fun(long('A),bool) x:long('A)))))))
      #|long_RECURSION =  |- (#forall:fun(fun(fun('A,'Z),bool),bool) (\f0:fun('A,'Z). (#forall:fun(fun(fun(strid,fun(long('A),fun('Z,'Z))),bool),bool) (\f1:fun(strid,fun(long('A),fun('Z,'Z))). (#?:fun(fun(fun(long('A),'Z),bool),bool) (\fn_:fun(long('A),'Z). ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\a:'A. ((#=:fun('Z,fun('Z,bool)) (fn_:fun(long('A),'Z) (#BASE:fun('A,long('A)) a:'A))) (f0:fun('A,'Z) a:'A))))) (#forall:fun(fun(strid,bool),bool) (\a0:strid. (#forall:fun(fun(long('A),bool),bool) (\a1:long('A). ((#=:fun('Z,fun('Z,bool)) (fn_:fun(long('A),'Z) ((#QUALIFIED:fun(strid,fun(long('A),long('A))) a0:strid) a1:long('A)))) (((f1:fun(strid,fun(long('A),fun('Z,'Z))) a0:strid) a1:long('A)) (fn_:fun(long('A),'Z) a1:long('A)))))))))))))))
      #|myra_INDUCTION =  |- (#forall:fun(fun(fun(atpat_e,bool),bool),bool) (\P0:fun(atpat_e,bool). (#forall:fun(fun(fun(patrow_e,bool),bool),bool) (\P1:fun(patrow_e,bool). (#forall:fun(fun(fun(pat_e,bool),bool),bool) (\P2:fun(pat_e,bool). (#forall:fun(fun(fun(conbind_e,bool),bool),bool) (\P3:fun(conbind_e,bool). (#forall:fun(fun(fun(datbind_e,bool),bool),bool) (\P4:fun(datbind_e,bool). (#forall:fun(fun(fun(exbind_e,bool),bool),bool) (\P5:fun(exbind_e,bool). (#forall:fun(fun(fun(atexp_e,bool),bool),bool) (\P6:fun(atexp_e,bool). (#forall:fun(fun(fun(exprow_e,bool),bool),bool) (\P7:fun(exprow_e,bool). (#forall:fun(fun(fun(exp_e,bool),bool),bool) (\P8:fun(exp_e,bool). (#forall:fun(fun(fun(match_e,bool),bool),bool) (\P9:fun(match_e,bool). (#forall:fun(fun(fun(mrule_e,bool),bool),bool) (\P10:fun(mrule_e,bool). (#forall:fun(fun(fun(dec_e,bool),bool),bool) (\P11:fun(dec_e,bool). (#forall:fun(fun(fun(valbind_e,bool),bool),bool) (\P12:fun(valbind_e,bool). (#forall:fun(fun(fun(option(valbind_e),bool),bool),bool) (\P13:fun(option(valbind_e),bool). (#forall:fun(fun(fun(option(match_e),bool),bool),bool) (\P14:fun(option(match_e),bool). (#forall:fun(fun(fun(option(exprow_e),bool),bool),bool) (\P15:fun(option(exprow_e),bool). (#forall:fun(fun(fun(option(exbind_e),bool),bool),bool) (\P16:fun(option(exbind_e),bool). (#forall:fun(fun(fun(option(datbind_e),bool),bool),bool) (\P17:fun(option(datbind_e),bool). (#forall:fun(fun(fun(option(conbind_e),bool),bool),bool) (\P18:fun(option(conbind_e),bool). (#forall:fun(fun(fun(option(patrow_e),bool),bool),bool) (\P19:fun(option(patrow_e),bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P0:fun(atpat_e,bool) #WILDCARDatpat_e:atpat_e)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(scon,bool),bool) (\a:scon. (P0:fun(atpat_e,bool) (#SCONatpat_e:fun(scon,atpat_e) a:scon))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(var,bool),bool) (\a:var. (P0:fun(atpat_e,bool) (#VARatpat_e:fun(var,atpat_e) a:var))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(long(con),bool),bool) (\a:long(con). (P0:fun(atpat_e,bool) (#CONatpat_e:fun(long(con),atpat_e) a:long(con)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(long(excon),bool),bool) (\a:long(excon). (P0:fun(atpat_e,bool) (#EXCONatpat_e:fun(long(excon),atpat_e) a:long(excon)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(option(patrow_e),bool),bool) (\a:option(patrow_e). ((#==>:fun(bool,fun(bool,bool)) (P19:fun(option(patrow_e),bool) a:option(patrow_e))) (P0:fun(atpat_e,bool) (#RECORDatpat_e:fun(option(patrow_e),atpat_e) a:option(patrow_e))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(pat_e,bool),bool) (\a:pat_e. ((#==>:fun(bool,fun(bool,bool)) (P2:fun(pat_e,bool) a:pat_e)) (P0:fun(atpat_e,bool) (#PARatpat_e:fun(pat_e,atpat_e) a:pat_e)))))) ((#/\:fun(bool,fun(bool,bool)) (P1:fun(patrow_e,bool) #DOTDOTDOT_e:patrow_e)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(label,bool),bool) (\a0:label. (#forall:fun(fun(pat_e,bool),bool) (\a1:pat_e. (#forall:fun(fun(option(patrow_e),bool),bool) (\a2:option(patrow_e). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P2:fun(pat_e,bool) a1:pat_e)) (P19:fun(option(patrow_e),bool) a2:option(patrow_e)))) (P1:fun(patrow_e,bool) (((#PATROW_e:fun(label,fun(pat_e,fun(option(patrow_e),patrow_e))) a0:label) a1:pat_e) a2:option(patrow_e))))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(atpat_e,bool),bool) (\a:atpat_e. ((#==>:fun(bool,fun(bool,bool)) (P0:fun(atpat_e,bool) a:atpat_e)) (P2:fun(pat_e,bool) (#ATPATpat_e:fun(atpat_e,pat_e) a:atpat_e)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(long(con),bool),bool) (\a0:long(con). (#forall:fun(fun(atpat_e,bool),bool) (\a1:atpat_e. ((#==>:fun(bool,fun(bool,bool)) (P0:fun(atpat_e,bool) a1:atpat_e)) (P2:fun(pat_e,bool) ((#CONpat_e:fun(long(con),fun(atpat_e,pat_e)) a0:long(con)) a1:atpat_e)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(long(excon),bool),bool) (\a0:long(excon). (#forall:fun(fun(atpat_e,bool),bool) (\a1:atpat_e. ((#==>:fun(bool,fun(bool,bool)) (P0:fun(atpat_e,bool) a1:atpat_e)) (P2:fun(pat_e,bool) ((#EXCONpat_e:fun(long(excon),fun(atpat_e,pat_e)) a0:long(excon)) a1:atpat_e)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(var,bool),bool) (\a0:var. (#forall:fun(fun(pat_e,bool),bool) (\a1:pat_e. ((#==>:fun(bool,fun(bool,bool)) (P2:fun(pat_e,bool) a1:pat_e)) (P2:fun(pat_e,bool) ((#LAYEREDpat_e:fun(var,fun(pat_e,pat_e)) a0:var) a1:pat_e)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(con,bool),bool) (\a0:con. (#forall:fun(fun(option(conbind_e),bool),bool) (\a1:option(conbind_e). ((#==>:fun(bool,fun(bool,bool)) (P18:fun(option(conbind_e),bool) a1:option(conbind_e))) (P3:fun(conbind_e,bool) ((#CONBIND_e:fun(con,fun(option(conbind_e),conbind_e)) a0:con) a1:option(conbind_e))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(conbind_e,bool),bool) (\a0:conbind_e. (#forall:fun(fun(option(datbind_e),bool),bool) (\a1:option(datbind_e). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P3:fun(conbind_e,bool) a0:conbind_e)) (P17:fun(option(datbind_e),bool) a1:option(datbind_e)))) (P4:fun(datbind_e,bool) ((#DATBIND_e:fun(conbind_e,fun(option(datbind_e),datbind_e)) a0:conbind_e) a1:option(datbind_e))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(excon,bool),bool) (\a0:excon. (#forall:fun(fun(option(exbind_e),bool),bool) (\a1:option(exbind_e). ((#==>:fun(bool,fun(bool,bool)) (P16:fun(option(exbind_e),bool) a1:option(exbind_e))) (P5:fun(exbind_e,bool) ((#EXBIND1_e:fun(excon,fun(option(exbind_e),exbind_e)) a0:excon) a1:option(exbind_e))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(excon,bool),bool) (\a0:excon. (#forall:fun(fun(long(excon),bool),bool) (\a1:long(excon). (#forall:fun(fun(option(exbind_e),bool),bool) (\a2:option(exbind_e). ((#==>:fun(bool,fun(bool,bool)) (P16:fun(option(exbind_e),bool) a2:option(exbind_e))) (P5:fun(exbind_e,bool) (((#EXBIND2_e:fun(excon,fun(long(excon),fun(option(exbind_e),exbind_e))) a0:excon) a1:long(excon)) a2:option(exbind_e))))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(scon,bool),bool) (\a:scon. (P6:fun(atexp_e,bool) (#SCONatexp_e:fun(scon,atexp_e) a:scon))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(long(var),bool),bool) (\a:long(var). (P6:fun(atexp_e,bool) (#VARatexp_e:fun(long(var),atexp_e) a:long(var)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(long(con),bool),bool) (\a:long(con). (P6:fun(atexp_e,bool) (#CONatexp_e:fun(long(con),atexp_e) a:long(con)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(long(excon),bool),bool) (\a:long(excon). (P6:fun(atexp_e,bool) (#EXCONatexp_e:fun(long(excon),atexp_e) a:long(excon)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(option(exprow_e),bool),bool) (\a:option(exprow_e). ((#==>:fun(bool,fun(bool,bool)) (P15:fun(option(exprow_e),bool) a:option(exprow_e))) (P6:fun(atexp_e,bool) (#RECORDatexp_e:fun(option(exprow_e),atexp_e) a:option(exprow_e))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(dec_e,bool),bool) (\a0:dec_e. (#forall:fun(fun(exp_e,bool),bool) (\a1:exp_e. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P11:fun(dec_e,bool) a0:dec_e)) (P8:fun(exp_e,bool) a1:exp_e))) (P6:fun(atexp_e,bool) ((#LETatexp_e:fun(dec_e,fun(exp_e,atexp_e)) a0:dec_e) a1:exp_e)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(exp_e,bool),bool) (\a:exp_e. ((#==>:fun(bool,fun(bool,bool)) (P8:fun(exp_e,bool) a:exp_e)) (P6:fun(atexp_e,bool) (#PARatexp_e:fun(exp_e,atexp_e) a:exp_e)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(label,bool),bool) (\a0:label. (#forall:fun(fun(exp_e,bool),bool) (\a1:exp_e. (#forall:fun(fun(option(exprow_e),bool),bool) (\a2:option(exprow_e). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P8:fun(exp_e,bool) a1:exp_e)) (P15:fun(option(exprow_e),bool) a2:option(exprow_e)))) (P7:fun(exprow_e,bool) (((#EXPROW_e:fun(label,fun(exp_e,fun(option(exprow_e),exprow_e))) a0:label) a1:exp_e) a2:option(exprow_e))))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(atexp_e,bool),bool) (\a:atexp_e. ((#==>:fun(bool,fun(bool,bool)) (P6:fun(atexp_e,bool) a:atexp_e)) (P8:fun(exp_e,bool) (#ATEXPexp_e:fun(atexp_e,exp_e) a:atexp_e)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(exp_e,bool),bool) (\a0:exp_e. (#forall:fun(fun(atexp_e,bool),bool) (\a1:atexp_e. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P8:fun(exp_e,bool) a0:exp_e)) (P6:fun(atexp_e,bool) a1:atexp_e))) (P8:fun(exp_e,bool) ((#APPexp_e:fun(exp_e,fun(atexp_e,exp_e)) a0:exp_e) a1:atexp_e)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(exp_e,bool),bool) (\a0:exp_e. (#forall:fun(fun(match_e,bool),bool) (\a1:match_e. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P8:fun(exp_e,bool) a0:exp_e)) (P9:fun(match_e,bool) a1:match_e))) (P8:fun(exp_e,bool) ((#HANDLEexp_e:fun(exp_e,fun(match_e,exp_e)) a0:exp_e) a1:match_e)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(exp_e,bool),bool) (\a:exp_e. ((#==>:fun(bool,fun(bool,bool)) (P8:fun(exp_e,bool) a:exp_e)) (P8:fun(exp_e,bool) (#RAISEexp_e:fun(exp_e,exp_e) a:exp_e)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(match_e,bool),bool) (\a:match_e. ((#==>:fun(bool,fun(bool,bool)) (P9:fun(match_e,bool) a:match_e)) (P8:fun(exp_e,bool) (#FNexp_e:fun(match_e,exp_e) a:match_e)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(mrule_e,bool),bool) (\a0:mrule_e. (#forall:fun(fun(option(match_e),bool),bool) (\a1:option(match_e). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P10:fun(mrule_e,bool) a0:mrule_e)) (P14:fun(option(match_e),bool) a1:option(match_e)))) (P9:fun(match_e,bool) ((#MATCH_e:fun(mrule_e,fun(option(match_e),match_e)) a0:mrule_e) a1:option(match_e))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(pat_e,bool),bool) (\a0:pat_e. (#forall:fun(fun(exp_e,bool),bool) (\a1:exp_e. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P2:fun(pat_e,bool) a0:pat_e)) (P8:fun(exp_e,bool) a1:exp_e))) (P10:fun(mrule_e,bool) ((#MRULE_e:fun(pat_e,fun(exp_e,mrule_e)) a0:pat_e) a1:exp_e)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(valbind_e,bool),bool) (\a:valbind_e. ((#==>:fun(bool,fun(bool,bool)) (P12:fun(valbind_e,bool) a:valbind_e)) (P11:fun(dec_e,bool) (#VALdec_e:fun(valbind_e,dec_e) a:valbind_e)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(datbind_e,bool),bool) (\a:datbind_e. ((#==>:fun(bool,fun(bool,bool)) (P4:fun(datbind_e,bool) a:datbind_e)) (P11:fun(dec_e,bool) (#DATATYPEdec_e:fun(datbind_e,dec_e) a:datbind_e)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(datbind_e,bool),bool) (\a0:datbind_e. (#forall:fun(fun(dec_e,bool),bool) (\a1:dec_e. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P4:fun(datbind_e,bool) a0:datbind_e)) (P11:fun(dec_e,bool) a1:dec_e))) (P11:fun(dec_e,bool) ((#ABSTYPEdec_e:fun(datbind_e,fun(dec_e,dec_e)) a0:datbind_e) a1:dec_e)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(exbind_e,bool),bool) (\a:exbind_e. ((#==>:fun(bool,fun(bool,bool)) (P5:fun(exbind_e,bool) a:exbind_e)) (P11:fun(dec_e,bool) (#EXCEPTdec_e:fun(exbind_e,dec_e) a:exbind_e)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(dec_e,bool),bool) (\a0:dec_e. (#forall:fun(fun(dec_e,bool),bool) (\a1:dec_e. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P11:fun(dec_e,bool) a0:dec_e)) (P11:fun(dec_e,bool) a1:dec_e))) (P11:fun(dec_e,bool) ((#LOCALdec_e:fun(dec_e,fun(dec_e,dec_e)) a0:dec_e) a1:dec_e)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(nonemptylist(long(strid)),bool),bool) (\a:nonemptylist(long(strid)). (P11:fun(dec_e,bool) (#OPENdec_e:fun(nonemptylist(long(strid)),dec_e) a:nonemptylist(long(strid))))))) ((#/\:fun(bool,fun(bool,bool)) (P11:fun(dec_e,bool) #EMPTYdec_e:dec_e)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(dec_e,bool),bool) (\a0:dec_e. (#forall:fun(fun(dec_e,bool),bool) (\a1:dec_e. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P11:fun(dec_e,bool) a0:dec_e)) (P11:fun(dec_e,bool) a1:dec_e))) (P11:fun(dec_e,bool) ((#SEQdec_e:fun(dec_e,fun(dec_e,dec_e)) a0:dec_e) a1:dec_e)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(pat_e,bool),bool) (\a0:pat_e. (#forall:fun(fun(exp_e,bool),bool) (\a1:exp_e. (#forall:fun(fun(option(valbind_e),bool),bool) (\a2:option(valbind_e). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P2:fun(pat_e,bool) a0:pat_e)) ((#/\:fun(bool,fun(bool,bool)) (P8:fun(exp_e,bool) a1:exp_e)) (P13:fun(option(valbind_e),bool) a2:option(valbind_e))))) (P12:fun(valbind_e,bool) (((#PLAINvalbind_e:fun(pat_e,fun(exp_e,fun(option(valbind_e),valbind_e))) a0:pat_e) a1:exp_e) a2:option(valbind_e))))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(valbind_e,bool),bool) (\a:valbind_e. ((#==>:fun(bool,fun(bool,bool)) (P12:fun(valbind_e,bool) a:valbind_e)) (P12:fun(valbind_e,bool) (#RECvalbind_e:fun(valbind_e,valbind_e) a:valbind_e)))))) ((#/\:fun(bool,fun(bool,bool)) (P13:fun(option(valbind_e),bool) #NONE:option(valbind_e))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(valbind_e,bool),bool) (\a:valbind_e. ((#==>:fun(bool,fun(bool,bool)) (P12:fun(valbind_e,bool) a:valbind_e)) (P13:fun(option(valbind_e),bool) (#SOME:fun(valbind_e,option(valbind_e)) a:valbind_e)))))) ((#/\:fun(bool,fun(bool,bool)) (P14:fun(option(match_e),bool) #NONE:option(match_e))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(match_e,bool),bool) (\a:match_e. ((#==>:fun(bool,fun(bool,bool)) (P9:fun(match_e,bool) a:match_e)) (P14:fun(option(match_e),bool) (#SOME:fun(match_e,option(match_e)) a:match_e)))))) ((#/\:fun(bool,fun(bool,bool)) (P15:fun(option(exprow_e),bool) #NONE:option(exprow_e))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(exprow_e,bool),bool) (\a:exprow_e. ((#==>:fun(bool,fun(bool,bool)) (P7:fun(exprow_e,bool) a:exprow_e)) (P15:fun(option(exprow_e),bool) (#SOME:fun(exprow_e,option(exprow_e)) a:exprow_e)))))) ((#/\:fun(bool,fun(bool,bool)) (P16:fun(option(exbind_e),bool) #NONE:option(exbind_e))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(exbind_e,bool),bool) (\a:exbind_e. ((#==>:fun(bool,fun(bool,bool)) (P5:fun(exbind_e,bool) a:exbind_e)) (P16:fun(option(exbind_e),bool) (#SOME:fun(exbind_e,option(exbind_e)) a:exbind_e)))))) ((#/\:fun(bool,fun(bool,bool)) (P17:fun(option(datbind_e),bool) #NONE:option(datbind_e))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(datbind_e,bool),bool) (\a:datbind_e. ((#==>:fun(bool,fun(bool,bool)) (P4:fun(datbind_e,bool) a:datbind_e)) (P17:fun(option(datbind_e),bool) (#SOME:fun(datbind_e,option(datbind_e)) a:datbind_e)))))) ((#/\:fun(bool,fun(bool,bool)) (P18:fun(option(conbind_e),bool) #NONE:option(conbind_e))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(conbind_e,bool),bool) (\a:conbind_e. ((#==>:fun(bool,fun(bool,bool)) (P3:fun(conbind_e,bool) a:conbind_e)) (P18:fun(option(conbind_e),bool) (#SOME:fun(conbind_e,option(conbind_e)) a:conbind_e)))))) ((#/\:fun(bool,fun(bool,bool)) (P19:fun(option(patrow_e),bool) #NONE:option(patrow_e))) (#forall:fun(fun(patrow_e,bool),bool) (\a:patrow_e. ((#==>:fun(bool,fun(bool,bool)) (P1:fun(patrow_e,bool) a:patrow_e)) (P19:fun(option(patrow_e),bool) (#SOME:fun(patrow_e,option(patrow_e)) a:patrow_e))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(atpat_e,bool),bool) (\x0:atpat_e. (P0:fun(atpat_e,bool) x0:atpat_e)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(patrow_e,bool),bool) (\x1:patrow_e. (P1:fun(patrow_e,bool) x1:patrow_e)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(pat_e,bool),bool) (\x2:pat_e. (P2:fun(pat_e,bool) x2:pat_e)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(conbind_e,bool),bool) (\x3:conbind_e. (P3:fun(conbind_e,bool) x3:conbind_e)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(datbind_e,bool),bool) (\x4:datbind_e. (P4:fun(datbind_e,bool) x4:datbind_e)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(exbind_e,bool),bool) (\x5:exbind_e. (P5:fun(exbind_e,bool) x5:exbind_e)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(atexp_e,bool),bool) (\x6:atexp_e. (P6:fun(atexp_e,bool) x6:atexp_e)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(exprow_e,bool),bool) (\x7:exprow_e. (P7:fun(exprow_e,bool) x7:exprow_e)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(exp_e,bool),bool) (\x8:exp_e. (P8:fun(exp_e,bool) x8:exp_e)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(match_e,bool),bool) (\x9:match_e. (P9:fun(match_e,bool) x9:match_e)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(mrule_e,bool),bool) (\x10:mrule_e. (P10:fun(mrule_e,bool) x10:mrule_e)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(dec_e,bool),bool) (\x11:dec_e. (P11:fun(dec_e,bool) x11:dec_e)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(valbind_e,bool),bool) (\x12:valbind_e. (P12:fun(valbind_e,bool) x12:valbind_e)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(option(valbind_e),bool),bool) (\x13:option(valbind_e). (P13:fun(option(valbind_e),bool) x13:option(valbind_e))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(option(match_e),bool),bool) (\x14:option(match_e). (P14:fun(option(match_e),bool) x14:option(match_e))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(option(exprow_e),bool),bool) (\x15:option(exprow_e). (P15:fun(option(exprow_e),bool) x15:option(exprow_e))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(option(exbind_e),bool),bool) (\x16:option(exbind_e). (P16:fun(option(exbind_e),bool) x16:option(exbind_e))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(option(datbind_e),bool),bool) (\x17:option(datbind_e). (P17:fun(option(datbind_e),bool) x17:option(datbind_e))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(option(conbind_e),bool),bool) (\x18:option(conbind_e). (P18:fun(option(conbind_e),bool) x18:option(conbind_e))))) (#forall:fun(fun(option(patrow_e),bool),bool) (\x19:option(patrow_e). (P19:fun(option(patrow_e),bool) x19:option(patrow_e))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
      #|myra_RECURSION =  |- (#forall:fun(fun('Z1,bool),bool) (\f0:'Z1. (#forall:fun(fun(fun(scon,'Z1),bool),bool) (\f1:fun(scon,'Z1). (#forall:fun(fun(fun(var,'Z1),bool),bool) (\f2:fun(var,'Z1). (#forall:fun(fun(fun(long(con),'Z1),bool),bool) (\f3:fun(long(con),'Z1). (#forall:fun(fun(fun(long(excon),'Z1),bool),bool) (\f4:fun(long(excon),'Z1). (#forall:fun(fun(fun(option(patrow_e),fun('Z16,'Z1)),bool),bool) (\f5:fun(option(patrow_e),fun('Z16,'Z1)). (#forall:fun(fun(fun(pat_e,fun('Z17,'Z1)),bool),bool) (\f6:fun(pat_e,fun('Z17,'Z1)). (#forall:fun(fun('Z18,bool),bool) (\f7:'Z18. (#forall:fun(fun(fun(label,fun(pat_e,fun(option(patrow_e),fun('Z17,fun('Z16,'Z18))))),bool),bool) (\f8:fun(label,fun(pat_e,fun(option(patrow_e),fun('Z17,fun('Z16,'Z18))))). (#forall:fun(fun(fun(atpat_e,fun('Z1,'Z17)),bool),bool) (\f9:fun(atpat_e,fun('Z1,'Z17)). (#forall:fun(fun(fun(long(con),fun(atpat_e,fun('Z1,'Z17))),bool),bool) (\f10:fun(long(con),fun(atpat_e,fun('Z1,'Z17))). (#forall:fun(fun(fun(long(excon),fun(atpat_e,fun('Z1,'Z17))),bool),bool) (\f11:fun(long(excon),fun(atpat_e,fun('Z1,'Z17))). (#forall:fun(fun(fun(var,fun(pat_e,fun('Z17,'Z17))),bool),bool) (\f12:fun(var,fun(pat_e,fun('Z17,'Z17))). (#forall:fun(fun(fun(con,fun(option(conbind_e),fun('Z15,'Z2))),bool),bool) (\f13:fun(con,fun(option(conbind_e),fun('Z15,'Z2))). (#forall:fun(fun(fun(conbind_e,fun(option(datbind_e),fun('Z2,fun('Z14,'Z3)))),bool),bool) (\f14:fun(conbind_e,fun(option(datbind_e),fun('Z2,fun('Z14,'Z3)))). (#forall:fun(fun(fun(excon,fun(option(exbind_e),fun('Z13,'Z5))),bool),bool) (\f15:fun(excon,fun(option(exbind_e),fun('Z13,'Z5))). (#forall:fun(fun(fun(excon,fun(long(excon),fun(option(exbind_e),fun('Z13,'Z5)))),bool),bool) (\f16:fun(excon,fun(long(excon),fun(option(exbind_e),fun('Z13,'Z5)))). (#forall:fun(fun(fun(scon,'Z0),bool),bool) (\f17:fun(scon,'Z0). (#forall:fun(fun(fun(long(var),'Z0),bool),bool) (\f18:fun(long(var),'Z0). (#forall:fun(fun(fun(long(con),'Z0),bool),bool) (\f19:fun(long(con),'Z0). (#forall:fun(fun(fun(long(excon),'Z0),bool),bool) (\f20:fun(long(excon),'Z0). (#forall:fun(fun(fun(option(exprow_e),fun('Z12,'Z0)),bool),bool) (\f21:fun(option(exprow_e),fun('Z12,'Z0)). (#forall:fun(fun(fun(dec_e,fun(exp_e,fun('Z4,fun('Z6,'Z0)))),bool),bool) (\f22:fun(dec_e,fun(exp_e,fun('Z4,fun('Z6,'Z0)))). (#forall:fun(fun(fun(exp_e,fun('Z6,'Z0)),bool),bool) (\f23:fun(exp_e,fun('Z6,'Z0)). (#forall:fun(fun(fun(label,fun(exp_e,fun(option(exprow_e),fun('Z6,fun('Z12,'Z7))))),bool),bool) (\f24:fun(label,fun(exp_e,fun(option(exprow_e),fun('Z6,fun('Z12,'Z7))))). (#forall:fun(fun(fun(atexp_e,fun('Z0,'Z6)),bool),bool) (\f25:fun(atexp_e,fun('Z0,'Z6)). (#forall:fun(fun(fun(exp_e,fun(atexp_e,fun('Z6,fun('Z0,'Z6)))),bool),bool) (\f26:fun(exp_e,fun(atexp_e,fun('Z6,fun('Z0,'Z6)))). (#forall:fun(fun(fun(exp_e,fun(match_e,fun('Z6,fun('Z8,'Z6)))),bool),bool) (\f27:fun(exp_e,fun(match_e,fun('Z6,fun('Z8,'Z6)))). (#forall:fun(fun(fun(exp_e,fun('Z6,'Z6)),bool),bool) (\f28:fun(exp_e,fun('Z6,'Z6)). (#forall:fun(fun(fun(match_e,fun('Z8,'Z6)),bool),bool) (\f29:fun(match_e,fun('Z8,'Z6)). (#forall:fun(fun(fun(mrule_e,fun(option(match_e),fun('Z9,fun('Z11,'Z8)))),bool),bool) (\f30:fun(mrule_e,fun(option(match_e),fun('Z9,fun('Z11,'Z8)))). (#forall:fun(fun(fun(pat_e,fun(exp_e,fun('Z17,fun('Z6,'Z9)))),bool),bool) (\f31:fun(pat_e,fun(exp_e,fun('Z17,fun('Z6,'Z9)))). (#forall:fun(fun(fun(valbind_e,fun('Z19,'Z4)),bool),bool) (\f32:fun(valbind_e,fun('Z19,'Z4)). (#forall:fun(fun(fun(datbind_e,fun('Z3,'Z4)),bool),bool) (\f33:fun(datbind_e,fun('Z3,'Z4)). (#forall:fun(fun(fun(datbind_e,fun(dec_e,fun('Z3,fun('Z4,'Z4)))),bool),bool) (\f34:fun(datbind_e,fun(dec_e,fun('Z3,fun('Z4,'Z4)))). (#forall:fun(fun(fun(exbind_e,fun('Z5,'Z4)),bool),bool) (\f35:fun(exbind_e,fun('Z5,'Z4)). (#forall:fun(fun(fun(dec_e,fun(dec_e,fun('Z4,fun('Z4,'Z4)))),bool),bool) (\f36:fun(dec_e,fun(dec_e,fun('Z4,fun('Z4,'Z4)))). (#forall:fun(fun(fun(nonemptylist(long(strid)),'Z4),bool),bool) (\f37:fun(nonemptylist(long(strid)),'Z4). (#forall:fun(fun('Z4,bool),bool) (\f38:'Z4. (#forall:fun(fun(fun(dec_e,fun(dec_e,fun('Z4,fun('Z4,'Z4)))),bool),bool) (\f39:fun(dec_e,fun(dec_e,fun('Z4,fun('Z4,'Z4)))). (#forall:fun(fun(fun(pat_e,fun(exp_e,fun(option(valbind_e),fun('Z17,fun('Z6,fun('Z10,'Z19)))))),bool),bool) (\f40:fun(pat_e,fun(exp_e,fun(option(valbind_e),fun('Z17,fun('Z6,fun('Z10,'Z19)))))). (#forall:fun(fun(fun(valbind_e,fun('Z19,'Z19)),bool),bool) (\f41:fun(valbind_e,fun('Z19,'Z19)). (#forall:fun(fun('Z10,bool),bool) (\f42:'Z10. (#forall:fun(fun(fun(valbind_e,fun('Z19,'Z10)),bool),bool) (\f43:fun(valbind_e,fun('Z19,'Z10)). (#forall:fun(fun('Z11,bool),bool) (\f44:'Z11. (#forall:fun(fun(fun(match_e,fun('Z8,'Z11)),bool),bool) (\f45:fun(match_e,fun('Z8,'Z11)). (#forall:fun(fun('Z12,bool),bool) (\f46:'Z12. (#forall:fun(fun(fun(exprow_e,fun('Z7,'Z12)),bool),bool) (\f47:fun(exprow_e,fun('Z7,'Z12)). (#forall:fun(fun('Z13,bool),bool) (\f48:'Z13. (#forall:fun(fun(fun(exbind_e,fun('Z5,'Z13)),bool),bool) (\f49:fun(exbind_e,fun('Z5,'Z13)). (#forall:fun(fun('Z14,bool),bool) (\f50:'Z14. (#forall:fun(fun(fun(datbind_e,fun('Z3,'Z14)),bool),bool) (\f51:fun(datbind_e,fun('Z3,'Z14)). (#forall:fun(fun('Z15,bool),bool) (\f52:'Z15. (#forall:fun(fun(fun(conbind_e,fun('Z2,'Z15)),bool),bool) (\f53:fun(conbind_e,fun('Z2,'Z15)). (#forall:fun(fun('Z16,bool),bool) (\f54:'Z16. (#forall:fun(fun(fun(patrow_e,fun('Z18,'Z16)),bool),bool) (\f55:fun(patrow_e,fun('Z18,'Z16)). (#?:fun(fun(fun(atexp_e,'Z0),bool),bool) (\fn0:fun(atexp_e,'Z0). (#?:fun(fun(fun(atpat_e,'Z1),bool),bool) (\fn1:fun(atpat_e,'Z1). (#?:fun(fun(fun(conbind_e,'Z2),bool),bool) (\fn2:fun(conbind_e,'Z2). (#?:fun(fun(fun(datbind_e,'Z3),bool),bool) (\fn3:fun(datbind_e,'Z3). (#?:fun(fun(fun(dec_e,'Z4),bool),bool) (\fn4:fun(dec_e,'Z4). (#?:fun(fun(fun(exbind_e,'Z5),bool),bool) (\fn5:fun(exbind_e,'Z5). (#?:fun(fun(fun(exp_e,'Z6),bool),bool) (\fn6:fun(exp_e,'Z6). (#?:fun(fun(fun(exprow_e,'Z7),bool),bool) (\fn7:fun(exprow_e,'Z7). (#?:fun(fun(fun(match_e,'Z8),bool),bool) (\fn8:fun(match_e,'Z8). (#?:fun(fun(fun(mrule_e,'Z9),bool),bool) (\fn9:fun(mrule_e,'Z9). (#?:fun(fun(fun(option(valbind_e),'Z10),bool),bool) (\fn10:fun(option(valbind_e),'Z10). (#?:fun(fun(fun(option(match_e),'Z11),bool),bool) (\fn11:fun(option(match_e),'Z11). (#?:fun(fun(fun(option(exprow_e),'Z12),bool),bool) (\fn12:fun(option(exprow_e),'Z12). (#?:fun(fun(fun(option(exbind_e),'Z13),bool),bool) (\fn13:fun(option(exbind_e),'Z13). (#?:fun(fun(fun(option(datbind_e),'Z14),bool),bool) (\fn14:fun(option(datbind_e),'Z14). (#?:fun(fun(fun(option(conbind_e),'Z15),bool),bool) (\fn15:fun(option(conbind_e),'Z15). (#?:fun(fun(fun(option(patrow_e),'Z16),bool),bool) (\fn16:fun(option(patrow_e),'Z16). (#?:fun(fun(fun(pat_e,'Z17),bool),bool) (\fn17:fun(pat_e,'Z17). (#?:fun(fun(fun(patrow_e,'Z18),bool),bool) (\fn18:fun(patrow_e,'Z18). (#?:fun(fun(fun(valbind_e,'Z19),bool),bool) (\fn19:fun(valbind_e,'Z19). ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('Z1,fun('Z1,bool)) (fn1:fun(atpat_e,'Z1) #WILDCARDatpat_e:atpat_e)) f0:'Z1)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(scon,bool),bool) (\a:scon. ((#=:fun('Z1,fun('Z1,bool)) (fn1:fun(atpat_e,'Z1) (#SCONatpat_e:fun(scon,atpat_e) a:scon))) (f1:fun(scon,'Z1) a:scon))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(var,bool),bool) (\a:var. ((#=:fun('Z1,fun('Z1,bool)) (fn1:fun(atpat_e,'Z1) (#VARatpat_e:fun(var,atpat_e) a:var))) (f2:fun(var,'Z1) a:var))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(long(con),bool),bool) (\a:long(con). ((#=:fun('Z1,fun('Z1,bool)) (fn1:fun(atpat_e,'Z1) (#CONatpat_e:fun(long(con),atpat_e) a:long(con)))) (f3:fun(long(con),'Z1) a:long(con)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(long(excon),bool),bool) (\a:long(excon). ((#=:fun('Z1,fun('Z1,bool)) (fn1:fun(atpat_e,'Z1) (#EXCONatpat_e:fun(long(excon),atpat_e) a:long(excon)))) (f4:fun(long(excon),'Z1) a:long(excon)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(option(patrow_e),bool),bool) (\a:option(patrow_e). ((#=:fun('Z1,fun('Z1,bool)) (fn1:fun(atpat_e,'Z1) (#RECORDatpat_e:fun(option(patrow_e),atpat_e) a:option(patrow_e)))) ((f5:fun(option(patrow_e),fun('Z16,'Z1)) a:option(patrow_e)) (fn16:fun(option(patrow_e),'Z16) a:option(patrow_e))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(pat_e,bool),bool) (\a:pat_e. ((#=:fun('Z1,fun('Z1,bool)) (fn1:fun(atpat_e,'Z1) (#PARatpat_e:fun(pat_e,atpat_e) a:pat_e))) ((f6:fun(pat_e,fun('Z17,'Z1)) a:pat_e) (fn17:fun(pat_e,'Z17) a:pat_e)))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('Z18,fun('Z18,bool)) (fn18:fun(patrow_e,'Z18) #DOTDOTDOT_e:patrow_e)) f7:'Z18)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(label,bool),bool) (\a0:label. (#forall:fun(fun(pat_e,bool),bool) (\a1:pat_e. (#forall:fun(fun(option(patrow_e),bool),bool) (\a2:option(patrow_e). ((#=:fun('Z18,fun('Z18,bool)) (fn18:fun(patrow_e,'Z18) (((#PATROW_e:fun(label,fun(pat_e,fun(option(patrow_e),patrow_e))) a0:label) a1:pat_e) a2:option(patrow_e)))) (((((f8:fun(label,fun(pat_e,fun(option(patrow_e),fun('Z17,fun('Z16,'Z18))))) a0:label) a1:pat_e) a2:option(patrow_e)) (fn17:fun(pat_e,'Z17) a1:pat_e)) (fn16:fun(option(patrow_e),'Z16) a2:option(patrow_e))))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(atpat_e,bool),bool) (\a:atpat_e. ((#=:fun('Z17,fun('Z17,bool)) (fn17:fun(pat_e,'Z17) (#ATPATpat_e:fun(atpat_e,pat_e) a:atpat_e))) ((f9:fun(atpat_e,fun('Z1,'Z17)) a:atpat_e) (fn1:fun(atpat_e,'Z1) a:atpat_e)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(long(con),bool),bool) (\a0:long(con). (#forall:fun(fun(atpat_e,bool),bool) (\a1:atpat_e. ((#=:fun('Z17,fun('Z17,bool)) (fn17:fun(pat_e,'Z17) ((#CONpat_e:fun(long(con),fun(atpat_e,pat_e)) a0:long(con)) a1:atpat_e))) (((f10:fun(long(con),fun(atpat_e,fun('Z1,'Z17))) a0:long(con)) a1:atpat_e) (fn1:fun(atpat_e,'Z1) a1:atpat_e)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(long(excon),bool),bool) (\a0:long(excon). (#forall:fun(fun(atpat_e,bool),bool) (\a1:atpat_e. ((#=:fun('Z17,fun('Z17,bool)) (fn17:fun(pat_e,'Z17) ((#EXCONpat_e:fun(long(excon),fun(atpat_e,pat_e)) a0:long(excon)) a1:atpat_e))) (((f11:fun(long(excon),fun(atpat_e,fun('Z1,'Z17))) a0:long(excon)) a1:atpat_e) (fn1:fun(atpat_e,'Z1) a1:atpat_e)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(var,bool),bool) (\a0:var. (#forall:fun(fun(pat_e,bool),bool) (\a1:pat_e. ((#=:fun('Z17,fun('Z17,bool)) (fn17:fun(pat_e,'Z17) ((#LAYEREDpat_e:fun(var,fun(pat_e,pat_e)) a0:var) a1:pat_e))) (((f12:fun(var,fun(pat_e,fun('Z17,'Z17))) a0:var) a1:pat_e) (fn17:fun(pat_e,'Z17) a1:pat_e)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(con,bool),bool) (\a0:con. (#forall:fun(fun(option(conbind_e),bool),bool) (\a1:option(conbind_e). ((#=:fun('Z2,fun('Z2,bool)) (fn2:fun(conbind_e,'Z2) ((#CONBIND_e:fun(con,fun(option(conbind_e),conbind_e)) a0:con) a1:option(conbind_e)))) (((f13:fun(con,fun(option(conbind_e),fun('Z15,'Z2))) a0:con) a1:option(conbind_e)) (fn15:fun(option(conbind_e),'Z15) a1:option(conbind_e))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(conbind_e,bool),bool) (\a0:conbind_e. (#forall:fun(fun(option(datbind_e),bool),bool) (\a1:option(datbind_e). ((#=:fun('Z3,fun('Z3,bool)) (fn3:fun(datbind_e,'Z3) ((#DATBIND_e:fun(conbind_e,fun(option(datbind_e),datbind_e)) a0:conbind_e) a1:option(datbind_e)))) ((((f14:fun(conbind_e,fun(option(datbind_e),fun('Z2,fun('Z14,'Z3)))) a0:conbind_e) a1:option(datbind_e)) (fn2:fun(conbind_e,'Z2) a0:conbind_e)) (fn14:fun(option(datbind_e),'Z14) a1:option(datbind_e))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(excon,bool),bool) (\a0:excon. (#forall:fun(fun(option(exbind_e),bool),bool) (\a1:option(exbind_e). ((#=:fun('Z5,fun('Z5,bool)) (fn5:fun(exbind_e,'Z5) ((#EXBIND1_e:fun(excon,fun(option(exbind_e),exbind_e)) a0:excon) a1:option(exbind_e)))) (((f15:fun(excon,fun(option(exbind_e),fun('Z13,'Z5))) a0:excon) a1:option(exbind_e)) (fn13:fun(option(exbind_e),'Z13) a1:option(exbind_e))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(excon,bool),bool) (\a0:excon. (#forall:fun(fun(long(excon),bool),bool) (\a1:long(excon). (#forall:fun(fun(option(exbind_e),bool),bool) (\a2:option(exbind_e). ((#=:fun('Z5,fun('Z5,bool)) (fn5:fun(exbind_e,'Z5) (((#EXBIND2_e:fun(excon,fun(long(excon),fun(option(exbind_e),exbind_e))) a0:excon) a1:long(excon)) a2:option(exbind_e)))) ((((f16:fun(excon,fun(long(excon),fun(option(exbind_e),fun('Z13,'Z5)))) a0:excon) a1:long(excon)) a2:option(exbind_e)) (fn13:fun(option(exbind_e),'Z13) a2:option(exbind_e))))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(scon,bool),bool) (\a:scon. ((#=:fun('Z0,fun('Z0,bool)) (fn0:fun(atexp_e,'Z0) (#SCONatexp_e:fun(scon,atexp_e) a:scon))) (f17:fun(scon,'Z0) a:scon))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(long(var),bool),bool) (\a:long(var). ((#=:fun('Z0,fun('Z0,bool)) (fn0:fun(atexp_e,'Z0) (#VARatexp_e:fun(long(var),atexp_e) a:long(var)))) (f18:fun(long(var),'Z0) a:long(var)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(long(con),bool),bool) (\a:long(con). ((#=:fun('Z0,fun('Z0,bool)) (fn0:fun(atexp_e,'Z0) (#CONatexp_e:fun(long(con),atexp_e) a:long(con)))) (f19:fun(long(con),'Z0) a:long(con)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(long(excon),bool),bool) (\a:long(excon). ((#=:fun('Z0,fun('Z0,bool)) (fn0:fun(atexp_e,'Z0) (#EXCONatexp_e:fun(long(excon),atexp_e) a:long(excon)))) (f20:fun(long(excon),'Z0) a:long(excon)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(option(exprow_e),bool),bool) (\a:option(exprow_e). ((#=:fun('Z0,fun('Z0,bool)) (fn0:fun(atexp_e,'Z0) (#RECORDatexp_e:fun(option(exprow_e),atexp_e) a:option(exprow_e)))) ((f21:fun(option(exprow_e),fun('Z12,'Z0)) a:option(exprow_e)) (fn12:fun(option(exprow_e),'Z12) a:option(exprow_e))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(dec_e,bool),bool) (\a0:dec_e. (#forall:fun(fun(exp_e,bool),bool) (\a1:exp_e. ((#=:fun('Z0,fun('Z0,bool)) (fn0:fun(atexp_e,'Z0) ((#LETatexp_e:fun(dec_e,fun(exp_e,atexp_e)) a0:dec_e) a1:exp_e))) ((((f22:fun(dec_e,fun(exp_e,fun('Z4,fun('Z6,'Z0)))) a0:dec_e) a1:exp_e) (fn4:fun(dec_e,'Z4) a0:dec_e)) (fn6:fun(exp_e,'Z6) a1:exp_e)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(exp_e,bool),bool) (\a:exp_e. ((#=:fun('Z0,fun('Z0,bool)) (fn0:fun(atexp_e,'Z0) (#PARatexp_e:fun(exp_e,atexp_e) a:exp_e))) ((f23:fun(exp_e,fun('Z6,'Z0)) a:exp_e) (fn6:fun(exp_e,'Z6) a:exp_e)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(label,bool),bool) (\a0:label. (#forall:fun(fun(exp_e,bool),bool) (\a1:exp_e. (#forall:fun(fun(option(exprow_e),bool),bool) (\a2:option(exprow_e). ((#=:fun('Z7,fun('Z7,bool)) (fn7:fun(exprow_e,'Z7) (((#EXPROW_e:fun(label,fun(exp_e,fun(option(exprow_e),exprow_e))) a0:label) a1:exp_e) a2:option(exprow_e)))) (((((f24:fun(label,fun(exp_e,fun(option(exprow_e),fun('Z6,fun('Z12,'Z7))))) a0:label) a1:exp_e) a2:option(exprow_e)) (fn6:fun(exp_e,'Z6) a1:exp_e)) (fn12:fun(option(exprow_e),'Z12) a2:option(exprow_e))))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(atexp_e,bool),bool) (\a:atexp_e. ((#=:fun('Z6,fun('Z6,bool)) (fn6:fun(exp_e,'Z6) (#ATEXPexp_e:fun(atexp_e,exp_e) a:atexp_e))) ((f25:fun(atexp_e,fun('Z0,'Z6)) a:atexp_e) (fn0:fun(atexp_e,'Z0) a:atexp_e)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(exp_e,bool),bool) (\a0:exp_e. (#forall:fun(fun(atexp_e,bool),bool) (\a1:atexp_e. ((#=:fun('Z6,fun('Z6,bool)) (fn6:fun(exp_e,'Z6) ((#APPexp_e:fun(exp_e,fun(atexp_e,exp_e)) a0:exp_e) a1:atexp_e))) ((((f26:fun(exp_e,fun(atexp_e,fun('Z6,fun('Z0,'Z6)))) a0:exp_e) a1:atexp_e) (fn6:fun(exp_e,'Z6) a0:exp_e)) (fn0:fun(atexp_e,'Z0) a1:atexp_e)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(exp_e,bool),bool) (\a0:exp_e. (#forall:fun(fun(match_e,bool),bool) (\a1:match_e. ((#=:fun('Z6,fun('Z6,bool)) (fn6:fun(exp_e,'Z6) ((#HANDLEexp_e:fun(exp_e,fun(match_e,exp_e)) a0:exp_e) a1:match_e))) ((((f27:fun(exp_e,fun(match_e,fun('Z6,fun('Z8,'Z6)))) a0:exp_e) a1:match_e) (fn6:fun(exp_e,'Z6) a0:exp_e)) (fn8:fun(match_e,'Z8) a1:match_e)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(exp_e,bool),bool) (\a:exp_e. ((#=:fun('Z6,fun('Z6,bool)) (fn6:fun(exp_e,'Z6) (#RAISEexp_e:fun(exp_e,exp_e) a:exp_e))) ((f28:fun(exp_e,fun('Z6,'Z6)) a:exp_e) (fn6:fun(exp_e,'Z6) a:exp_e)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(match_e,bool),bool) (\a:match_e. ((#=:fun('Z6,fun('Z6,bool)) (fn6:fun(exp_e,'Z6) (#FNexp_e:fun(match_e,exp_e) a:match_e))) ((f29:fun(match_e,fun('Z8,'Z6)) a:match_e) (fn8:fun(match_e,'Z8) a:match_e)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(mrule_e,bool),bool) (\a0:mrule_e. (#forall:fun(fun(option(match_e),bool),bool) (\a1:option(match_e). ((#=:fun('Z8,fun('Z8,bool)) (fn8:fun(match_e,'Z8) ((#MATCH_e:fun(mrule_e,fun(option(match_e),match_e)) a0:mrule_e) a1:option(match_e)))) ((((f30:fun(mrule_e,fun(option(match_e),fun('Z9,fun('Z11,'Z8)))) a0:mrule_e) a1:option(match_e)) (fn9:fun(mrule_e,'Z9) a0:mrule_e)) (fn11:fun(option(match_e),'Z11) a1:option(match_e))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(pat_e,bool),bool) (\a0:pat_e. (#forall:fun(fun(exp_e,bool),bool) (\a1:exp_e. ((#=:fun('Z9,fun('Z9,bool)) (fn9:fun(mrule_e,'Z9) ((#MRULE_e:fun(pat_e,fun(exp_e,mrule_e)) a0:pat_e) a1:exp_e))) ((((f31:fun(pat_e,fun(exp_e,fun('Z17,fun('Z6,'Z9)))) a0:pat_e) a1:exp_e) (fn17:fun(pat_e,'Z17) a0:pat_e)) (fn6:fun(exp_e,'Z6) a1:exp_e)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(valbind_e,bool),bool) (\a:valbind_e. ((#=:fun('Z4,fun('Z4,bool)) (fn4:fun(dec_e,'Z4) (#VALdec_e:fun(valbind_e,dec_e) a:valbind_e))) ((f32:fun(valbind_e,fun('Z19,'Z4)) a:valbind_e) (fn19:fun(valbind_e,'Z19) a:valbind_e)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(datbind_e,bool),bool) (\a:datbind_e. ((#=:fun('Z4,fun('Z4,bool)) (fn4:fun(dec_e,'Z4) (#DATATYPEdec_e:fun(datbind_e,dec_e) a:datbind_e))) ((f33:fun(datbind_e,fun('Z3,'Z4)) a:datbind_e) (fn3:fun(datbind_e,'Z3) a:datbind_e)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(datbind_e,bool),bool) (\a0:datbind_e. (#forall:fun(fun(dec_e,bool),bool) (\a1:dec_e. ((#=:fun('Z4,fun('Z4,bool)) (fn4:fun(dec_e,'Z4) ((#ABSTYPEdec_e:fun(datbind_e,fun(dec_e,dec_e)) a0:datbind_e) a1:dec_e))) ((((f34:fun(datbind_e,fun(dec_e,fun('Z3,fun('Z4,'Z4)))) a0:datbind_e) a1:dec_e) (fn3:fun(datbind_e,'Z3) a0:datbind_e)) (fn4:fun(dec_e,'Z4) a1:dec_e)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(exbind_e,bool),bool) (\a:exbind_e. ((#=:fun('Z4,fun('Z4,bool)) (fn4:fun(dec_e,'Z4) (#EXCEPTdec_e:fun(exbind_e,dec_e) a:exbind_e))) ((f35:fun(exbind_e,fun('Z5,'Z4)) a:exbind_e) (fn5:fun(exbind_e,'Z5) a:exbind_e)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(dec_e,bool),bool) (\a0:dec_e. (#forall:fun(fun(dec_e,bool),bool) (\a1:dec_e. ((#=:fun('Z4,fun('Z4,bool)) (fn4:fun(dec_e,'Z4) ((#LOCALdec_e:fun(dec_e,fun(dec_e,dec_e)) a0:dec_e) a1:dec_e))) ((((f36:fun(dec_e,fun(dec_e,fun('Z4,fun('Z4,'Z4)))) a0:dec_e) a1:dec_e) (fn4:fun(dec_e,'Z4) a0:dec_e)) (fn4:fun(dec_e,'Z4) a1:dec_e)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(nonemptylist(long(strid)),bool),bool) (\a:nonemptylist(long(strid)). ((#=:fun('Z4,fun('Z4,bool)) (fn4:fun(dec_e,'Z4) (#OPENdec_e:fun(nonemptylist(long(strid)),dec_e) a:nonemptylist(long(strid))))) (f37:fun(nonemptylist(long(strid)),'Z4) a:nonemptylist(long(strid))))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('Z4,fun('Z4,bool)) (fn4:fun(dec_e,'Z4) #EMPTYdec_e:dec_e)) f38:'Z4)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(dec_e,bool),bool) (\a0:dec_e. (#forall:fun(fun(dec_e,bool),bool) (\a1:dec_e. ((#=:fun('Z4,fun('Z4,bool)) (fn4:fun(dec_e,'Z4) ((#SEQdec_e:fun(dec_e,fun(dec_e,dec_e)) a0:dec_e) a1:dec_e))) ((((f39:fun(dec_e,fun(dec_e,fun('Z4,fun('Z4,'Z4)))) a0:dec_e) a1:dec_e) (fn4:fun(dec_e,'Z4) a0:dec_e)) (fn4:fun(dec_e,'Z4) a1:dec_e)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(pat_e,bool),bool) (\a0:pat_e. (#forall:fun(fun(exp_e,bool),bool) (\a1:exp_e. (#forall:fun(fun(option(valbind_e),bool),bool) (\a2:option(valbind_e). ((#=:fun('Z19,fun('Z19,bool)) (fn19:fun(valbind_e,'Z19) (((#PLAINvalbind_e:fun(pat_e,fun(exp_e,fun(option(valbind_e),valbind_e))) a0:pat_e) a1:exp_e) a2:option(valbind_e)))) ((((((f40:fun(pat_e,fun(exp_e,fun(option(valbind_e),fun('Z17,fun('Z6,fun('Z10,'Z19)))))) a0:pat_e) a1:exp_e) a2:option(valbind_e)) (fn17:fun(pat_e,'Z17) a0:pat_e)) (fn6:fun(exp_e,'Z6) a1:exp_e)) (fn10:fun(option(valbind_e),'Z10) a2:option(valbind_e))))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(valbind_e,bool),bool) (\a:valbind_e. ((#=:fun('Z19,fun('Z19,bool)) (fn19:fun(valbind_e,'Z19) (#RECvalbind_e:fun(valbind_e,valbind_e) a:valbind_e))) ((f41:fun(valbind_e,fun('Z19,'Z19)) a:valbind_e) (fn19:fun(valbind_e,'Z19) a:valbind_e)))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('Z10,fun('Z10,bool)) (fn10:fun(option(valbind_e),'Z10) #NONE:option(valbind_e))) f42:'Z10)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(valbind_e,bool),bool) (\a:valbind_e. ((#=:fun('Z10,fun('Z10,bool)) (fn10:fun(option(valbind_e),'Z10) (#SOME:fun(valbind_e,option(valbind_e)) a:valbind_e))) ((f43:fun(valbind_e,fun('Z19,'Z10)) a:valbind_e) (fn19:fun(valbind_e,'Z19) a:valbind_e)))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('Z11,fun('Z11,bool)) (fn11:fun(option(match_e),'Z11) #NONE:option(match_e))) f44:'Z11)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(match_e,bool),bool) (\a:match_e. ((#=:fun('Z11,fun('Z11,bool)) (fn11:fun(option(match_e),'Z11) (#SOME:fun(match_e,option(match_e)) a:match_e))) ((f45:fun(match_e,fun('Z8,'Z11)) a:match_e) (fn8:fun(match_e,'Z8) a:match_e)))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('Z12,fun('Z12,bool)) (fn12:fun(option(exprow_e),'Z12) #NONE:option(exprow_e))) f46:'Z12)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(exprow_e,bool),bool) (\a:exprow_e. ((#=:fun('Z12,fun('Z12,bool)) (fn12:fun(option(exprow_e),'Z12) (#SOME:fun(exprow_e,option(exprow_e)) a:exprow_e))) ((f47:fun(exprow_e,fun('Z7,'Z12)) a:exprow_e) (fn7:fun(exprow_e,'Z7) a:exprow_e)))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('Z13,fun('Z13,bool)) (fn13:fun(option(exbind_e),'Z13) #NONE:option(exbind_e))) f48:'Z13)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(exbind_e,bool),bool) (\a:exbind_e. ((#=:fun('Z13,fun('Z13,bool)) (fn13:fun(option(exbind_e),'Z13) (#SOME:fun(exbind_e,option(exbind_e)) a:exbind_e))) ((f49:fun(exbind_e,fun('Z5,'Z13)) a:exbind_e) (fn5:fun(exbind_e,'Z5) a:exbind_e)))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('Z14,fun('Z14,bool)) (fn14:fun(option(datbind_e),'Z14) #NONE:option(datbind_e))) f50:'Z14)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(datbind_e,bool),bool) (\a:datbind_e. ((#=:fun('Z14,fun('Z14,bool)) (fn14:fun(option(datbind_e),'Z14) (#SOME:fun(datbind_e,option(datbind_e)) a:datbind_e))) ((f51:fun(datbind_e,fun('Z3,'Z14)) a:datbind_e) (fn3:fun(datbind_e,'Z3) a:datbind_e)))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('Z15,fun('Z15,bool)) (fn15:fun(option(conbind_e),'Z15) #NONE:option(conbind_e))) f52:'Z15)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(conbind_e,bool),bool) (\a:conbind_e. ((#=:fun('Z15,fun('Z15,bool)) (fn15:fun(option(conbind_e),'Z15) (#SOME:fun(conbind_e,option(conbind_e)) a:conbind_e))) ((f53:fun(conbind_e,fun('Z2,'Z15)) a:conbind_e) (fn2:fun(conbind_e,'Z2) a:conbind_e)))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('Z16,fun('Z16,bool)) (fn16:fun(option(patrow_e),'Z16) #NONE:option(patrow_e))) f54:'Z16)) (#forall:fun(fun(patrow_e,bool),bool) (\a:patrow_e. ((#=:fun('Z16,fun('Z16,bool)) (fn16:fun(option(patrow_e),'Z16) (#SOME:fun(patrow_e,option(patrow_e)) a:patrow_e))) ((f55:fun(patrow_e,fun('Z18,'Z16)) a:patrow_e) (fn18:fun(patrow_e,'Z18) a:patrow_e))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
      #|daryl_INDUCTION =  |- (#forall:fun(fun(fun(Source_text,bool),bool),bool) (\P0:fun(Source_text,bool). (#forall:fun(fun(fun(Module_item,bool),bool),bool) (\P1:fun(Module_item,bool). (#forall:fun(fun(fun(Declaration,bool),bool),bool) (\P2:fun(Declaration,bool). (#forall:fun(fun(fun(Range,bool),bool),bool) (\P3:fun(Range,bool). (#forall:fun(fun(fun(Statement,bool),bool),bool) (\P4:fun(Statement,bool). (#forall:fun(fun(fun(Statement_or_null,bool),bool),bool) (\P5:fun(Statement_or_null,bool). (#forall:fun(fun(fun(Clock,bool),bool),bool) (\P6:fun(Clock,bool). (#forall:fun(fun(fun(Case_item,bool),bool),bool) (\P7:fun(Case_item,bool). (#forall:fun(fun(fun(Exprn,bool),bool),bool) (\P8:fun(Exprn,bool). (#forall:fun(fun(fun(Primary,bool),bool),bool) (\P9:fun(Primary,bool). (#forall:fun(fun(fun(Lvalue,bool),bool),bool) (\P10:fun(Lvalue,bool). (#forall:fun(fun(fun(Number,bool),bool),bool) (\P11:fun(Number,bool). (#forall:fun(fun(fun(Concatenation,bool),bool),bool) (\P12:fun(Concatenation,bool). (#forall:fun(fun(fun(Multiple_concatenation,bool),bool),bool) (\P13:fun(Multiple_concatenation,bool). (#forall:fun(fun(fun(meta,bool),bool),bool) (\P14:fun(meta,bool). (#forall:fun(fun(fun(list(Exprn),bool),bool),bool) (\P15:fun(list(Exprn),bool). (#forall:fun(fun(fun(list(Statement),bool),bool),bool) (\P16:fun(list(Statement),bool). (#forall:fun(fun(fun(list(Case_item),bool),bool),bool) (\P17:fun(list(Case_item),bool). (#forall:fun(fun(fun(option(Statement_or_null),bool),bool),bool) (\P18:fun(option(Statement_or_null),bool). (#forall:fun(fun(fun(option(Range),bool),bool),bool) (\P19:fun(option(Range),bool). (#forall:fun(fun(fun(list(Module_item),bool),bool),bool) (\P20:fun(list(Module_item),bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a0:list(char). (#forall:fun(fun(list(list(char)),bool),bool) (\a1:list(list(char)). (#forall:fun(fun(list(Module_item),bool),bool) (\a2:list(Module_item). ((#==>:fun(bool,fun(bool,bool)) (P20:fun(list(Module_item),bool) a2:list(Module_item))) (P0:fun(Source_text,bool) (((#module:fun(list(char),fun(list(list(char)),fun(list(Module_item),Source_text))) a0:list(char)) a1:list(list(char))) a2:list(Module_item))))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a:list(char). (P0:fun(Source_text,bool) (#Source_textMeta:fun(list(char),Source_text) a:list(char)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Declaration,bool),bool) (\a:Declaration. ((#==>:fun(bool,fun(bool,bool)) (P2:fun(Declaration,bool) a:Declaration)) (P1:fun(Module_item,bool) (#declaration:fun(Declaration,Module_item) a:Declaration)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Statement,bool),bool) (\a:Statement. ((#==>:fun(bool,fun(bool,bool)) (P4:fun(Statement,bool) a:Statement)) (P1:fun(Module_item,bool) (#initial:fun(Statement,Module_item) a:Statement)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Statement,bool),bool) (\a:Statement. ((#==>:fun(bool,fun(bool,bool)) (P4:fun(Statement,bool) a:Statement)) (P1:fun(Module_item,bool) (#always:fun(Statement,Module_item) a:Statement)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Lvalue,bool),bool) (\a0:Lvalue. (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P10:fun(Lvalue,bool) a0:Lvalue)) (P8:fun(Exprn,bool) a1:Exprn))) (P1:fun(Module_item,bool) ((#assign:fun(Lvalue,fun(Exprn,Module_item)) a0:Lvalue) a1:Exprn)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a:list(char). (P1:fun(Module_item,bool) (#Module_itemMeta:fun(list(char),Module_item) a:list(char)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(option(Range),bool),bool) (\a0:option(Range). (#forall:fun(fun(list(list(char)),bool),bool) (\a1:list(list(char)). ((#==>:fun(bool,fun(bool,bool)) (P19:fun(option(Range),bool) a0:option(Range))) (P2:fun(Declaration,bool) ((#reg_declaration:fun(option(Range),fun(list(list(char)),Declaration)) a0:option(Range)) a1:list(list(char)))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(option(Range),bool),bool) (\a0:option(Range). (#forall:fun(fun(list(list(char)),bool),bool) (\a1:list(list(char)). ((#==>:fun(bool,fun(bool,bool)) (P19:fun(option(Range),bool) a0:option(Range))) (P2:fun(Declaration,bool) ((#net_declaration:fun(option(Range),fun(list(list(char)),Declaration)) a0:option(Range)) a1:list(list(char)))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(option(Range),bool),bool) (\a0:option(Range). (#forall:fun(fun(list(list(char)),bool),bool) (\a1:list(list(char)). ((#==>:fun(bool,fun(bool,bool)) (P19:fun(option(Range),bool) a0:option(Range))) (P2:fun(Declaration,bool) ((#input_declaration:fun(option(Range),fun(list(list(char)),Declaration)) a0:option(Range)) a1:list(list(char)))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(option(Range),bool),bool) (\a0:option(Range). (#forall:fun(fun(list(list(char)),bool),bool) (\a1:list(list(char)). ((#==>:fun(bool,fun(bool,bool)) (P19:fun(option(Range),bool) a0:option(Range))) (P2:fun(Declaration,bool) ((#output_declaration:fun(option(Range),fun(list(list(char)),Declaration)) a0:option(Range)) a1:list(list(char)))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a:list(char). (P2:fun(Declaration,bool) (#DeclarationMeta:fun(list(char),Declaration) a:list(char)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a0:Exprn. (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P8:fun(Exprn,bool) a0:Exprn)) (P8:fun(Exprn,bool) a1:Exprn))) (P3:fun(Range,bool) ((#range:fun(Exprn,fun(Exprn,Range)) a0:Exprn) a1:Exprn)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a:list(char). (P3:fun(Range,bool) (#RangeMeta:fun(list(char),Range) a:list(char)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Clock,bool),bool) (\a0:Clock. (#forall:fun(fun(Statement_or_null,bool),bool) (\a1:Statement_or_null. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P6:fun(Clock,bool) a0:Clock)) (P5:fun(Statement_or_null,bool) a1:Statement_or_null))) (P4:fun(Statement,bool) ((#clock_statement:fun(Clock,fun(Statement_or_null,Statement)) a0:Clock) a1:Statement_or_null)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Lvalue,bool),bool) (\a0:Lvalue. (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P10:fun(Lvalue,bool) a0:Lvalue)) (P8:fun(Exprn,bool) a1:Exprn))) (P4:fun(Statement,bool) ((#blocking_assignment:fun(Lvalue,fun(Exprn,Statement)) a0:Lvalue) a1:Exprn)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Lvalue,bool),bool) (\a0:Lvalue. (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P10:fun(Lvalue,bool) a0:Lvalue)) (P8:fun(Exprn,bool) a1:Exprn))) (P4:fun(Statement,bool) ((#non_blocking_assignment:fun(Lvalue,fun(Exprn,Statement)) a0:Lvalue) a1:Exprn)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a0:Exprn. (#forall:fun(fun(Statement_or_null,bool),bool) (\a1:Statement_or_null. (#forall:fun(fun(option(Statement_or_null),bool),bool) (\a2:option(Statement_or_null). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P8:fun(Exprn,bool) a0:Exprn)) ((#/\:fun(bool,fun(bool,bool)) (P5:fun(Statement_or_null,bool) a1:Statement_or_null)) (P18:fun(option(Statement_or_null),bool) a2:option(Statement_or_null))))) (P4:fun(Statement,bool) (((#conditional_statement:fun(Exprn,fun(Statement_or_null,fun(option(Statement_or_null),Statement))) a0:Exprn) a1:Statement_or_null) a2:option(Statement_or_null))))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a0:Exprn. (#forall:fun(fun(list(Case_item),bool),bool) (\a1:list(Case_item). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P8:fun(Exprn,bool) a0:Exprn)) (P17:fun(list(Case_item),bool) a1:list(Case_item)))) (P4:fun(Statement,bool) ((#case_statement:fun(Exprn,fun(list(Case_item),Statement)) a0:Exprn) a1:list(Case_item))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a0:Exprn. (#forall:fun(fun(Statement,bool),bool) (\a1:Statement. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P8:fun(Exprn,bool) a0:Exprn)) (P4:fun(Statement,bool) a1:Statement))) (P4:fun(Statement,bool) ((#while_loop:fun(Exprn,fun(Statement,Statement)) a0:Exprn) a1:Statement)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a0:Exprn. (#forall:fun(fun(Statement,bool),bool) (\a1:Statement. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P8:fun(Exprn,bool) a0:Exprn)) (P4:fun(Statement,bool) a1:Statement))) (P4:fun(Statement,bool) ((#repeat_loop:fun(Exprn,fun(Statement,Statement)) a0:Exprn) a1:Statement)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Lvalue,bool),bool) (\a0:Lvalue. (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. (#forall:fun(fun(Exprn,bool),bool) (\a2:Exprn. (#forall:fun(fun(Lvalue,bool),bool) (\a3:Lvalue. (#forall:fun(fun(Exprn,bool),bool) (\a4:Exprn. (#forall:fun(fun(Statement,bool),bool) (\a5:Statement. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P10:fun(Lvalue,bool) a0:Lvalue)) ((#/\:fun(bool,fun(bool,bool)) (P8:fun(Exprn,bool) a1:Exprn)) ((#/\:fun(bool,fun(bool,bool)) (P8:fun(Exprn,bool) a2:Exprn)) ((#/\:fun(bool,fun(bool,bool)) (P10:fun(Lvalue,bool) a3:Lvalue)) ((#/\:fun(bool,fun(bool,bool)) (P8:fun(Exprn,bool) a4:Exprn)) (P4:fun(Statement,bool) a5:Statement))))))) (P4:fun(Statement,bool) ((((((#for_loop:fun(Lvalue,fun(Exprn,fun(Exprn,fun(Lvalue,fun(Exprn,fun(Statement,Statement)))))) a0:Lvalue) a1:Exprn) a2:Exprn) a3:Lvalue) a4:Exprn) a5:Statement)))))))))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Statement,bool),bool) (\a:Statement. ((#==>:fun(bool,fun(bool,bool)) (P4:fun(Statement,bool) a:Statement)) (P4:fun(Statement,bool) (#forever_loop:fun(Statement,Statement) a:Statement)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a:list(char). (P4:fun(Statement,bool) (#disable:fun(list(char),Statement) a:list(char)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(option(list(char)),bool),bool) (\a0:option(list(char)). (#forall:fun(fun(list(Statement),bool),bool) (\a1:list(Statement). ((#==>:fun(bool,fun(bool,bool)) (P16:fun(list(Statement),bool) a1:list(Statement))) (P4:fun(Statement,bool) ((#seq_block:fun(option(list(char)),fun(list(Statement),Statement)) a0:option(list(char))) a1:list(Statement))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a:list(char). (P4:fun(Statement,bool) (#StatementMeta:fun(list(char),Statement) a:list(char)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Statement,bool),bool) (\a:Statement. ((#==>:fun(bool,fun(bool,bool)) (P4:fun(Statement,bool) a:Statement)) (P5:fun(Statement_or_null,bool) (#statement:fun(Statement,Statement_or_null) a:Statement)))))) ((#/\:fun(bool,fun(bool,bool)) (P5:fun(Statement_or_null,bool) #null_statement:Statement_or_null)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a:list(char). (P5:fun(Statement_or_null,bool) (#Statement_or_nullMeta:fun(list(char),Statement_or_null) a:list(char)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a:list(char). (P6:fun(Clock,bool) (#posedge:fun(list(char),Clock) a:list(char)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a:list(char). (P6:fun(Clock,bool) (#negedge:fun(list(char),Clock) a:list(char)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a:list(char). (P6:fun(Clock,bool) (#clock:fun(list(char),Clock) a:list(char)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a:list(char). (P6:fun(Clock,bool) (#ClockMeta:fun(list(char),Clock) a:list(char)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(Exprn),bool),bool) (\a0:list(Exprn). (#forall:fun(fun(Statement_or_null,bool),bool) (\a1:Statement_or_null. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P15:fun(list(Exprn),bool) a0:list(Exprn))) (P5:fun(Statement_or_null,bool) a1:Statement_or_null))) (P7:fun(Case_item,bool) ((#case_item:fun(list(Exprn),fun(Statement_or_null,Case_item)) a0:list(Exprn)) a1:Statement_or_null)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Statement_or_null,bool),bool) (\a:Statement_or_null. ((#==>:fun(bool,fun(bool,bool)) (P5:fun(Statement_or_null,bool) a:Statement_or_null)) (P7:fun(Case_item,bool) (#default_case_item:fun(Statement_or_null,Case_item) a:Statement_or_null)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a:list(char). (P7:fun(Case_item,bool) (#Case_itemMeta:fun(list(char),Case_item) a:list(char)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a0:Exprn. (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P8:fun(Exprn,bool) a0:Exprn)) (P8:fun(Exprn,bool) a1:Exprn))) (P8:fun(Exprn,bool) ((#plus:fun(Exprn,fun(Exprn,Exprn)) a0:Exprn) a1:Exprn)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a0:Exprn. (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P8:fun(Exprn,bool) a0:Exprn)) (P8:fun(Exprn,bool) a1:Exprn))) (P8:fun(Exprn,bool) ((#minus:fun(Exprn,fun(Exprn,Exprn)) a0:Exprn) a1:Exprn)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a0:Exprn. (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P8:fun(Exprn,bool) a0:Exprn)) (P8:fun(Exprn,bool) a1:Exprn))) (P8:fun(Exprn,bool) ((#lshift:fun(Exprn,fun(Exprn,Exprn)) a0:Exprn) a1:Exprn)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a0:Exprn. (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P8:fun(Exprn,bool) a0:Exprn)) (P8:fun(Exprn,bool) a1:Exprn))) (P8:fun(Exprn,bool) ((#rshift:fun(Exprn,fun(Exprn,Exprn)) a0:Exprn) a1:Exprn)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a0:Exprn. (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P8:fun(Exprn,bool) a0:Exprn)) (P8:fun(Exprn,bool) a1:Exprn))) (P8:fun(Exprn,bool) ((#lt:fun(Exprn,fun(Exprn,Exprn)) a0:Exprn) a1:Exprn)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a0:Exprn. (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P8:fun(Exprn,bool) a0:Exprn)) (P8:fun(Exprn,bool) a1:Exprn))) (P8:fun(Exprn,bool) ((#leq:fun(Exprn,fun(Exprn,Exprn)) a0:Exprn) a1:Exprn)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a0:Exprn. (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P8:fun(Exprn,bool) a0:Exprn)) (P8:fun(Exprn,bool) a1:Exprn))) (P8:fun(Exprn,bool) ((#gt:fun(Exprn,fun(Exprn,Exprn)) a0:Exprn) a1:Exprn)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a0:Exprn. (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P8:fun(Exprn,bool) a0:Exprn)) (P8:fun(Exprn,bool) a1:Exprn))) (P8:fun(Exprn,bool) ((#geq:fun(Exprn,fun(Exprn,Exprn)) a0:Exprn) a1:Exprn)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a0:Exprn. (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P8:fun(Exprn,bool) a0:Exprn)) (P8:fun(Exprn,bool) a1:Exprn))) (P8:fun(Exprn,bool) ((#logeq:fun(Exprn,fun(Exprn,Exprn)) a0:Exprn) a1:Exprn)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a0:Exprn. (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P8:fun(Exprn,bool) a0:Exprn)) (P8:fun(Exprn,bool) a1:Exprn))) (P8:fun(Exprn,bool) ((#logneq:fun(Exprn,fun(Exprn,Exprn)) a0:Exprn) a1:Exprn)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a0:Exprn. (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P8:fun(Exprn,bool) a0:Exprn)) (P8:fun(Exprn,bool) a1:Exprn))) (P8:fun(Exprn,bool) ((#caseeq:fun(Exprn,fun(Exprn,Exprn)) a0:Exprn) a1:Exprn)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a0:Exprn. (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P8:fun(Exprn,bool) a0:Exprn)) (P8:fun(Exprn,bool) a1:Exprn))) (P8:fun(Exprn,bool) ((#caseneq:fun(Exprn,fun(Exprn,Exprn)) a0:Exprn) a1:Exprn)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a0:Exprn. (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P8:fun(Exprn,bool) a0:Exprn)) (P8:fun(Exprn,bool) a1:Exprn))) (P8:fun(Exprn,bool) ((#bitand:fun(Exprn,fun(Exprn,Exprn)) a0:Exprn) a1:Exprn)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a0:Exprn. (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P8:fun(Exprn,bool) a0:Exprn)) (P8:fun(Exprn,bool) a1:Exprn))) (P8:fun(Exprn,bool) ((#bitxor:fun(Exprn,fun(Exprn,Exprn)) a0:Exprn) a1:Exprn)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a0:Exprn. (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P8:fun(Exprn,bool) a0:Exprn)) (P8:fun(Exprn,bool) a1:Exprn))) (P8:fun(Exprn,bool) ((#bitor:fun(Exprn,fun(Exprn,Exprn)) a0:Exprn) a1:Exprn)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a0:Exprn. (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P8:fun(Exprn,bool) a0:Exprn)) (P8:fun(Exprn,bool) a1:Exprn))) (P8:fun(Exprn,bool) ((#logand:fun(Exprn,fun(Exprn,Exprn)) a0:Exprn) a1:Exprn)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a0:Exprn. (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P8:fun(Exprn,bool) a0:Exprn)) (P8:fun(Exprn,bool) a1:Exprn))) (P8:fun(Exprn,bool) ((#logor:fun(Exprn,fun(Exprn,Exprn)) a0:Exprn) a1:Exprn)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a0:Exprn. (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. (#forall:fun(fun(Exprn,bool),bool) (\a2:Exprn. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P8:fun(Exprn,bool) a0:Exprn)) ((#/\:fun(bool,fun(bool,bool)) (P8:fun(Exprn,bool) a1:Exprn)) (P8:fun(Exprn,bool) a2:Exprn)))) (P8:fun(Exprn,bool) (((#conditional:fun(Exprn,fun(Exprn,fun(Exprn,Exprn))) a0:Exprn) a1:Exprn) a2:Exprn)))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Primary,bool),bool) (\a:Primary. ((#==>:fun(bool,fun(bool,bool)) (P9:fun(Primary,bool) a:Primary)) (P8:fun(Exprn,bool) (#positive:fun(Primary,Exprn) a:Primary)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Primary,bool),bool) (\a:Primary. ((#==>:fun(bool,fun(bool,bool)) (P9:fun(Primary,bool) a:Primary)) (P8:fun(Exprn,bool) (#negative:fun(Primary,Exprn) a:Primary)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Primary,bool),bool) (\a:Primary. ((#==>:fun(bool,fun(bool,bool)) (P9:fun(Primary,bool) a:Primary)) (P8:fun(Exprn,bool) (#lognot:fun(Primary,Exprn) a:Primary)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Primary,bool),bool) (\a:Primary. ((#==>:fun(bool,fun(bool,bool)) (P9:fun(Primary,bool) a:Primary)) (P8:fun(Exprn,bool) (#bitnot:fun(Primary,Exprn) a:Primary)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Primary,bool),bool) (\a:Primary. ((#==>:fun(bool,fun(bool,bool)) (P9:fun(Primary,bool) a:Primary)) (P8:fun(Exprn,bool) (#reducand:fun(Primary,Exprn) a:Primary)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Primary,bool),bool) (\a:Primary. ((#==>:fun(bool,fun(bool,bool)) (P9:fun(Primary,bool) a:Primary)) (P8:fun(Exprn,bool) (#reducxor:fun(Primary,Exprn) a:Primary)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Primary,bool),bool) (\a:Primary. ((#==>:fun(bool,fun(bool,bool)) (P9:fun(Primary,bool) a:Primary)) (P8:fun(Exprn,bool) (#reducor:fun(Primary,Exprn) a:Primary)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Primary,bool),bool) (\a:Primary. ((#==>:fun(bool,fun(bool,bool)) (P9:fun(Primary,bool) a:Primary)) (P8:fun(Exprn,bool) (#reducnand:fun(Primary,Exprn) a:Primary)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Primary,bool),bool) (\a:Primary. ((#==>:fun(bool,fun(bool,bool)) (P9:fun(Primary,bool) a:Primary)) (P8:fun(Exprn,bool) (#reducxnor:fun(Primary,Exprn) a:Primary)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Primary,bool),bool) (\a:Primary. ((#==>:fun(bool,fun(bool,bool)) (P9:fun(Primary,bool) a:Primary)) (P8:fun(Exprn,bool) (#reducnor:fun(Primary,Exprn) a:Primary)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Primary,bool),bool) (\a:Primary. ((#==>:fun(bool,fun(bool,bool)) (P9:fun(Primary,bool) a:Primary)) (P8:fun(Exprn,bool) (#primary:fun(Primary,Exprn) a:Primary)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a:list(char). (P8:fun(Exprn,bool) (#ExpressionMeta:fun(list(char),Exprn) a:list(char)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Number,bool),bool) (\a:Number. ((#==>:fun(bool,fun(bool,bool)) (P11:fun(Number,bool) a:Number)) (P9:fun(Primary,bool) (#primary_number:fun(Number,Primary) a:Number)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a:list(char). (P9:fun(Primary,bool) (#primary_IDENTIFIER:fun(list(char),Primary) a:list(char)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a0:list(char). (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. ((#==>:fun(bool,fun(bool,bool)) (P8:fun(Exprn,bool) a1:Exprn)) (P9:fun(Primary,bool) ((#primary_bit_select:fun(list(char),fun(Exprn,Primary)) a0:list(char)) a1:Exprn)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a0:list(char). (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. (#forall:fun(fun(Exprn,bool),bool) (\a2:Exprn. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P8:fun(Exprn,bool) a1:Exprn)) (P8:fun(Exprn,bool) a2:Exprn))) (P9:fun(Primary,bool) (((#primary_part_select:fun(list(char),fun(Exprn,fun(Exprn,Primary))) a0:list(char)) a1:Exprn) a2:Exprn)))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a0:Exprn. (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P8:fun(Exprn,bool) a0:Exprn)) (P8:fun(Exprn,bool) a1:Exprn))) (P9:fun(Primary,bool) ((#primary_gen_bit_select:fun(Exprn,fun(Exprn,Primary)) a0:Exprn) a1:Exprn)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a0:Exprn. (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. (#forall:fun(fun(Exprn,bool),bool) (\a2:Exprn. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P8:fun(Exprn,bool) a0:Exprn)) ((#/\:fun(bool,fun(bool,bool)) (P8:fun(Exprn,bool) a1:Exprn)) (P8:fun(Exprn,bool) a2:Exprn)))) (P9:fun(Primary,bool) (((#primary_gen_part_select:fun(Exprn,fun(Exprn,fun(Exprn,Primary))) a0:Exprn) a1:Exprn) a2:Exprn)))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Concatenation,bool),bool) (\a:Concatenation. ((#==>:fun(bool,fun(bool,bool)) (P12:fun(Concatenation,bool) a:Concatenation)) (P9:fun(Primary,bool) (#primary_concatenation:fun(Concatenation,Primary) a:Concatenation)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Multiple_concatenation,bool),bool) (\a:Multiple_concatenation. ((#==>:fun(bool,fun(bool,bool)) (P13:fun(Multiple_concatenation,bool) a:Multiple_concatenation)) (P9:fun(Primary,bool) (#primary_multiple_concatenation:fun(Multiple_concatenation,Primary) a:Multiple_concatenation)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a:Exprn. ((#==>:fun(bool,fun(bool,bool)) (P8:fun(Exprn,bool) a:Exprn)) (P9:fun(Primary,bool) (#brackets:fun(Exprn,Primary) a:Exprn)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a:list(char). (P9:fun(Primary,bool) (#PrimaryMeta:fun(list(char),Primary) a:list(char)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a:list(char). (P10:fun(Lvalue,bool) (#lvalue:fun(list(char),Lvalue) a:list(char)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a0:list(char). (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. ((#==>:fun(bool,fun(bool,bool)) (P8:fun(Exprn,bool) a1:Exprn)) (P10:fun(Lvalue,bool) ((#lvalue_bit_select:fun(list(char),fun(Exprn,Lvalue)) a0:list(char)) a1:Exprn)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a0:list(char). (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. (#forall:fun(fun(Exprn,bool),bool) (\a2:Exprn. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P8:fun(Exprn,bool) a1:Exprn)) (P8:fun(Exprn,bool) a2:Exprn))) (P10:fun(Lvalue,bool) (((#lvalue_part_select:fun(list(char),fun(Exprn,fun(Exprn,Lvalue))) a0:list(char)) a1:Exprn) a2:Exprn)))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Concatenation,bool),bool) (\a:Concatenation. ((#==>:fun(bool,fun(bool,bool)) (P12:fun(Concatenation,bool) a:Concatenation)) (P10:fun(Lvalue,bool) (#lvalue_concatenation:fun(Concatenation,Lvalue) a:Concatenation)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a:list(char). (P10:fun(Lvalue,bool) (#LvalueMeta:fun(list(char),Lvalue) a:list(char)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a:list(char). (P11:fun(Number,bool) (#decimal:fun(list(char),Number) a:list(char)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(option(list(char)),bool),bool) (\a0:option(list(char)). (#forall:fun(fun(list(char),bool),bool) (\a1:list(char). (P11:fun(Number,bool) ((#based:fun(option(list(char)),fun(list(char),Number)) a0:option(list(char))) a1:list(char)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a:list(char). (P11:fun(Number,bool) (#NumberMeta:fun(list(char),Number) a:list(char)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(Exprn),bool),bool) (\a:list(Exprn). ((#==>:fun(bool,fun(bool,bool)) (P15:fun(list(Exprn),bool) a:list(Exprn))) (P12:fun(Concatenation,bool) (#concatenation:fun(list(Exprn),Concatenation) a:list(Exprn))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a:list(char). (P12:fun(Concatenation,bool) (#ConcatenationMeta:fun(list(char),Concatenation) a:list(char)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a0:Exprn. (#forall:fun(fun(list(Exprn),bool),bool) (\a1:list(Exprn). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P8:fun(Exprn,bool) a0:Exprn)) (P15:fun(list(Exprn),bool) a1:list(Exprn)))) (P13:fun(Multiple_concatenation,bool) ((#multiple_concatenation:fun(Exprn,fun(list(Exprn),Multiple_concatenation)) a0:Exprn) a1:list(Exprn))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a:list(char). (P13:fun(Multiple_concatenation,bool) (#Multiple_concatenationMeta:fun(list(char),Multiple_concatenation) a:list(char)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Source_text,bool),bool) (\a:Source_text. ((#==>:fun(bool,fun(bool,bool)) (P0:fun(Source_text,bool) a:Source_text)) (P14:fun(meta,bool) (#Meta_Source_text:fun(Source_text,meta) a:Source_text)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Module_item,bool),bool) (\a:Module_item. ((#==>:fun(bool,fun(bool,bool)) (P1:fun(Module_item,bool) a:Module_item)) (P14:fun(meta,bool) (#Meta_Module_item:fun(Module_item,meta) a:Module_item)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Declaration,bool),bool) (\a:Declaration. ((#==>:fun(bool,fun(bool,bool)) (P2:fun(Declaration,bool) a:Declaration)) (P14:fun(meta,bool) (#Meta_Declaration:fun(Declaration,meta) a:Declaration)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Range,bool),bool) (\a:Range. ((#==>:fun(bool,fun(bool,bool)) (P3:fun(Range,bool) a:Range)) (P14:fun(meta,bool) (#Meta_Range:fun(Range,meta) a:Range)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Statement,bool),bool) (\a:Statement. ((#==>:fun(bool,fun(bool,bool)) (P4:fun(Statement,bool) a:Statement)) (P14:fun(meta,bool) (#Meta_Statement:fun(Statement,meta) a:Statement)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Statement_or_null,bool),bool) (\a:Statement_or_null. ((#==>:fun(bool,fun(bool,bool)) (P5:fun(Statement_or_null,bool) a:Statement_or_null)) (P14:fun(meta,bool) (#Meta_Statement_or_null:fun(Statement_or_null,meta) a:Statement_or_null)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Clock,bool),bool) (\a:Clock. ((#==>:fun(bool,fun(bool,bool)) (P6:fun(Clock,bool) a:Clock)) (P14:fun(meta,bool) (#Meta_Clock:fun(Clock,meta) a:Clock)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Case_item,bool),bool) (\a:Case_item. ((#==>:fun(bool,fun(bool,bool)) (P7:fun(Case_item,bool) a:Case_item)) (P14:fun(meta,bool) (#Meta_Case_item:fun(Case_item,meta) a:Case_item)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a:Exprn. ((#==>:fun(bool,fun(bool,bool)) (P8:fun(Exprn,bool) a:Exprn)) (P14:fun(meta,bool) (#Meta_Expression:fun(Exprn,meta) a:Exprn)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Primary,bool),bool) (\a:Primary. ((#==>:fun(bool,fun(bool,bool)) (P9:fun(Primary,bool) a:Primary)) (P14:fun(meta,bool) (#Meta_Primary:fun(Primary,meta) a:Primary)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Lvalue,bool),bool) (\a:Lvalue. ((#==>:fun(bool,fun(bool,bool)) (P10:fun(Lvalue,bool) a:Lvalue)) (P14:fun(meta,bool) (#Meta_Lvalue:fun(Lvalue,meta) a:Lvalue)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Number,bool),bool) (\a:Number. ((#==>:fun(bool,fun(bool,bool)) (P11:fun(Number,bool) a:Number)) (P14:fun(meta,bool) (#Meta_Number:fun(Number,meta) a:Number)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Concatenation,bool),bool) (\a:Concatenation. ((#==>:fun(bool,fun(bool,bool)) (P12:fun(Concatenation,bool) a:Concatenation)) (P14:fun(meta,bool) (#Meta_Concatenation:fun(Concatenation,meta) a:Concatenation)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Multiple_concatenation,bool),bool) (\a:Multiple_concatenation. ((#==>:fun(bool,fun(bool,bool)) (P13:fun(Multiple_concatenation,bool) a:Multiple_concatenation)) (P14:fun(meta,bool) (#Meta_Multiple_concatenation:fun(Multiple_concatenation,meta) a:Multiple_concatenation)))))) ((#/\:fun(bool,fun(bool,bool)) (P15:fun(list(Exprn),bool) #NIL:list(Exprn))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a0:Exprn. (#forall:fun(fun(list(Exprn),bool),bool) (\a1:list(Exprn). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P8:fun(Exprn,bool) a0:Exprn)) (P15:fun(list(Exprn),bool) a1:list(Exprn)))) (P15:fun(list(Exprn),bool) ((#CONS:fun(Exprn,fun(list(Exprn),list(Exprn))) a0:Exprn) a1:list(Exprn))))))))) ((#/\:fun(bool,fun(bool,bool)) (P16:fun(list(Statement),bool) #NIL:list(Statement))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Statement,bool),bool) (\a0:Statement. (#forall:fun(fun(list(Statement),bool),bool) (\a1:list(Statement). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P4:fun(Statement,bool) a0:Statement)) (P16:fun(list(Statement),bool) a1:list(Statement)))) (P16:fun(list(Statement),bool) ((#CONS:fun(Statement,fun(list(Statement),list(Statement))) a0:Statement) a1:list(Statement))))))))) ((#/\:fun(bool,fun(bool,bool)) (P17:fun(list(Case_item),bool) #NIL:list(Case_item))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Case_item,bool),bool) (\a0:Case_item. (#forall:fun(fun(list(Case_item),bool),bool) (\a1:list(Case_item). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P7:fun(Case_item,bool) a0:Case_item)) (P17:fun(list(Case_item),bool) a1:list(Case_item)))) (P17:fun(list(Case_item),bool) ((#CONS:fun(Case_item,fun(list(Case_item),list(Case_item))) a0:Case_item) a1:list(Case_item))))))))) ((#/\:fun(bool,fun(bool,bool)) (P18:fun(option(Statement_or_null),bool) #NONE:option(Statement_or_null))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Statement_or_null,bool),bool) (\a:Statement_or_null. ((#==>:fun(bool,fun(bool,bool)) (P5:fun(Statement_or_null,bool) a:Statement_or_null)) (P18:fun(option(Statement_or_null),bool) (#SOME:fun(Statement_or_null,option(Statement_or_null)) a:Statement_or_null)))))) ((#/\:fun(bool,fun(bool,bool)) (P19:fun(option(Range),bool) #NONE:option(Range))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Range,bool),bool) (\a:Range. ((#==>:fun(bool,fun(bool,bool)) (P3:fun(Range,bool) a:Range)) (P19:fun(option(Range),bool) (#SOME:fun(Range,option(Range)) a:Range)))))) ((#/\:fun(bool,fun(bool,bool)) (P20:fun(list(Module_item),bool) #NIL:list(Module_item))) (#forall:fun(fun(Module_item,bool),bool) (\a0:Module_item. (#forall:fun(fun(list(Module_item),bool),bool) (\a1:list(Module_item). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P1:fun(Module_item,bool) a0:Module_item)) (P20:fun(list(Module_item),bool) a1:list(Module_item)))) (P20:fun(list(Module_item),bool) ((#CONS:fun(Module_item,fun(list(Module_item),list(Module_item))) a0:Module_item) a1:list(Module_item)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Source_text,bool),bool) (\x0:Source_text. (P0:fun(Source_text,bool) x0:Source_text)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Module_item,bool),bool) (\x1:Module_item. (P1:fun(Module_item,bool) x1:Module_item)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Declaration,bool),bool) (\x2:Declaration. (P2:fun(Declaration,bool) x2:Declaration)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Range,bool),bool) (\x3:Range. (P3:fun(Range,bool) x3:Range)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Statement,bool),bool) (\x4:Statement. (P4:fun(Statement,bool) x4:Statement)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Statement_or_null,bool),bool) (\x5:Statement_or_null. (P5:fun(Statement_or_null,bool) x5:Statement_or_null)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Clock,bool),bool) (\x6:Clock. (P6:fun(Clock,bool) x6:Clock)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Case_item,bool),bool) (\x7:Case_item. (P7:fun(Case_item,bool) x7:Case_item)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\x8:Exprn. (P8:fun(Exprn,bool) x8:Exprn)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Primary,bool),bool) (\x9:Primary. (P9:fun(Primary,bool) x9:Primary)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Lvalue,bool),bool) (\x10:Lvalue. (P10:fun(Lvalue,bool) x10:Lvalue)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Number,bool),bool) (\x11:Number. (P11:fun(Number,bool) x11:Number)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Concatenation,bool),bool) (\x12:Concatenation. (P12:fun(Concatenation,bool) x12:Concatenation)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Multiple_concatenation,bool),bool) (\x13:Multiple_concatenation. (P13:fun(Multiple_concatenation,bool) x13:Multiple_concatenation)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(meta,bool),bool) (\x14:meta. (P14:fun(meta,bool) x14:meta)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(Exprn),bool),bool) (\x15:list(Exprn). (P15:fun(list(Exprn),bool) x15:list(Exprn))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(Statement),bool),bool) (\x16:list(Statement). (P16:fun(list(Statement),bool) x16:list(Statement))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(Case_item),bool),bool) (\x17:list(Case_item). (P17:fun(list(Case_item),bool) x17:list(Case_item))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(option(Statement_or_null),bool),bool) (\x18:option(Statement_or_null). (P18:fun(option(Statement_or_null),bool) x18:option(Statement_or_null))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(option(Range),bool),bool) (\x19:option(Range). (P19:fun(option(Range),bool) x19:option(Range))))) (#forall:fun(fun(list(Module_item),bool),bool) (\x20:list(Module_item). (P20:fun(list(Module_item),bool) x20:list(Module_item)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
      #|daryl_RECURSION =  |- (#forall:fun(fun(fun(list(char),fun(list(list(char)),fun(list(Module_item),fun('Z17,'Z11)))),bool),bool) (\f0:fun(list(char),fun(list(list(char)),fun(list(Module_item),fun('Z17,'Z11)))). (#forall:fun(fun(fun(list(char),'Z11),bool),bool) (\f1:fun(list(char),'Z11). (#forall:fun(fun(fun(Declaration,fun('Z3,'Z6)),bool),bool) (\f2:fun(Declaration,fun('Z3,'Z6)). (#forall:fun(fun(fun(Statement,fun('Z12,'Z6)),bool),bool) (\f3:fun(Statement,fun('Z12,'Z6)). (#forall:fun(fun(fun(Statement,fun('Z12,'Z6)),bool),bool) (\f4:fun(Statement,fun('Z12,'Z6)). (#forall:fun(fun(fun(Lvalue,fun(Exprn,fun('Z5,fun('Z4,'Z6)))),bool),bool) (\f5:fun(Lvalue,fun(Exprn,fun('Z5,fun('Z4,'Z6)))). (#forall:fun(fun(fun(list(char),'Z6),bool),bool) (\f6:fun(list(char),'Z6). (#forall:fun(fun(fun(list(list(char)),fun(option(Range),fun('Z20,'Z3))),bool),bool) (\f7:fun(list(list(char)),fun(option(Range),fun('Z20,'Z3))). (#forall:fun(fun(fun(list(list(char)),fun(option(Range),fun('Z20,'Z3))),bool),bool) (\f8:fun(list(list(char)),fun(option(Range),fun('Z20,'Z3))). (#forall:fun(fun(fun(list(list(char)),fun(option(Range),fun('Z20,'Z3))),bool),bool) (\f9:fun(list(list(char)),fun(option(Range),fun('Z20,'Z3))). (#forall:fun(fun(fun(list(list(char)),fun(option(Range),fun('Z20,'Z3))),bool),bool) (\f10:fun(list(list(char)),fun(option(Range),fun('Z20,'Z3))). (#forall:fun(fun(fun(list(char),'Z3),bool),bool) (\f11:fun(list(char),'Z3). (#forall:fun(fun(fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z10)))),bool),bool) (\f12:fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z10)))). (#forall:fun(fun(fun(list(char),'Z10),bool),bool) (\f13:fun(list(char),'Z10). (#forall:fun(fun(fun(Clock,fun(Statement_or_null,fun('Z1,fun('Z13,'Z12)))),bool),bool) (\f14:fun(Clock,fun(Statement_or_null,fun('Z1,fun('Z13,'Z12)))). (#forall:fun(fun(fun(Lvalue,fun(Exprn,fun('Z5,fun('Z4,'Z12)))),bool),bool) (\f15:fun(Lvalue,fun(Exprn,fun('Z5,fun('Z4,'Z12)))). (#forall:fun(fun(fun(Lvalue,fun(Exprn,fun('Z5,fun('Z4,'Z12)))),bool),bool) (\f16:fun(Lvalue,fun(Exprn,fun('Z5,fun('Z4,'Z12)))). (#forall:fun(fun(fun(Exprn,fun(Statement_or_null,fun(option(Statement_or_null),fun('Z4,fun('Z13,fun('Z19,'Z12)))))),bool),bool) (\f17:fun(Exprn,fun(Statement_or_null,fun(option(Statement_or_null),fun('Z4,fun('Z13,fun('Z19,'Z12)))))). (#forall:fun(fun(fun(Exprn,fun(list(Case_item),fun('Z4,fun('Z16,'Z12)))),bool),bool) (\f18:fun(Exprn,fun(list(Case_item),fun('Z4,fun('Z16,'Z12)))). (#forall:fun(fun(fun(Exprn,fun(Statement,fun('Z4,fun('Z12,'Z12)))),bool),bool) (\f19:fun(Exprn,fun(Statement,fun('Z4,fun('Z12,'Z12)))). (#forall:fun(fun(fun(Exprn,fun(Statement,fun('Z4,fun('Z12,'Z12)))),bool),bool) (\f20:fun(Exprn,fun(Statement,fun('Z4,fun('Z12,'Z12)))). (#forall:fun(fun(fun(Lvalue,fun(Exprn,fun(Exprn,fun(Lvalue,fun(Exprn,fun(Statement,fun('Z5,fun('Z4,fun('Z4,fun('Z5,fun('Z4,fun('Z12,'Z12)))))))))))),bool),bool) (\f21:fun(Lvalue,fun(Exprn,fun(Exprn,fun(Lvalue,fun(Exprn,fun(Statement,fun('Z5,fun('Z4,fun('Z4,fun('Z5,fun('Z4,fun('Z12,'Z12)))))))))))). (#forall:fun(fun(fun(Statement,fun('Z12,'Z12)),bool),bool) (\f22:fun(Statement,fun('Z12,'Z12)). (#forall:fun(fun(fun(list(char),'Z12),bool),bool) (\f23:fun(list(char),'Z12). (#forall:fun(fun(fun(option(list(char)),fun(list(Statement),fun('Z15,'Z12))),bool),bool) (\f24:fun(option(list(char)),fun(list(Statement),fun('Z15,'Z12))). (#forall:fun(fun(fun(list(char),'Z12),bool),bool) (\f25:fun(list(char),'Z12). (#forall:fun(fun(fun(Statement,fun('Z12,'Z13)),bool),bool) (\f26:fun(Statement,fun('Z12,'Z13)). (#forall:fun(fun('Z13,bool),bool) (\f27:'Z13. (#forall:fun(fun(fun(list(char),'Z13),bool),bool) (\f28:fun(list(char),'Z13). (#forall:fun(fun(fun(list(char),'Z1),bool),bool) (\f29:fun(list(char),'Z1). (#forall:fun(fun(fun(list(char),'Z1),bool),bool) (\f30:fun(list(char),'Z1). (#forall:fun(fun(fun(list(char),'Z1),bool),bool) (\f31:fun(list(char),'Z1). (#forall:fun(fun(fun(list(char),'Z1),bool),bool) (\f32:fun(list(char),'Z1). (#forall:fun(fun(fun(list(Exprn),fun(Statement_or_null,fun('Z14,fun('Z13,'Z0)))),bool),bool) (\f33:fun(list(Exprn),fun(Statement_or_null,fun('Z14,fun('Z13,'Z0)))). (#forall:fun(fun(fun(Statement_or_null,fun('Z13,'Z0)),bool),bool) (\f34:fun(Statement_or_null,fun('Z13,'Z0)). (#forall:fun(fun(fun(list(char),'Z0),bool),bool) (\f35:fun(list(char),'Z0). (#forall:fun(fun(fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z4)))),bool),bool) (\f36:fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z4)))). (#forall:fun(fun(fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z4)))),bool),bool) (\f37:fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z4)))). (#forall:fun(fun(fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z4)))),bool),bool) (\f38:fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z4)))). (#forall:fun(fun(fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z4)))),bool),bool) (\f39:fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z4)))). (#forall:fun(fun(fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z4)))),bool),bool) (\f40:fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z4)))). (#forall:fun(fun(fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z4)))),bool),bool) (\f41:fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z4)))). (#forall:fun(fun(fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z4)))),bool),bool) (\f42:fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z4)))). (#forall:fun(fun(fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z4)))),bool),bool) (\f43:fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z4)))). (#forall:fun(fun(fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z4)))),bool),bool) (\f44:fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z4)))). (#forall:fun(fun(fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z4)))),bool),bool) (\f45:fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z4)))). (#forall:fun(fun(fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z4)))),bool),bool) (\f46:fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z4)))). (#forall:fun(fun(fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z4)))),bool),bool) (\f47:fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z4)))). (#forall:fun(fun(fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z4)))),bool),bool) (\f48:fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z4)))). (#forall:fun(fun(fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z4)))),bool),bool) (\f49:fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z4)))). (#forall:fun(fun(fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z4)))),bool),bool) (\f50:fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z4)))). (#forall:fun(fun(fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z4)))),bool),bool) (\f51:fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z4)))). (#forall:fun(fun(fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z4)))),bool),bool) (\f52:fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z4)))). (#forall:fun(fun(fun(Exprn,fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,fun('Z4,'Z4)))))),bool),bool) (\f53:fun(Exprn,fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,fun('Z4,'Z4)))))). (#forall:fun(fun(fun(Primary,fun('Z9,'Z4)),bool),bool) (\f54:fun(Primary,fun('Z9,'Z4)). (#forall:fun(fun(fun(Primary,fun('Z9,'Z4)),bool),bool) (\f55:fun(Primary,fun('Z9,'Z4)). (#forall:fun(fun(fun(Primary,fun('Z9,'Z4)),bool),bool) (\f56:fun(Primary,fun('Z9,'Z4)). (#forall:fun(fun(fun(Primary,fun('Z9,'Z4)),bool),bool) (\f57:fun(Primary,fun('Z9,'Z4)). (#forall:fun(fun(fun(Primary,fun('Z9,'Z4)),bool),bool) (\f58:fun(Primary,fun('Z9,'Z4)). (#forall:fun(fun(fun(Primary,fun('Z9,'Z4)),bool),bool) (\f59:fun(Primary,fun('Z9,'Z4)). (#forall:fun(fun(fun(Primary,fun('Z9,'Z4)),bool),bool) (\f60:fun(Primary,fun('Z9,'Z4)). (#forall:fun(fun(fun(Primary,fun('Z9,'Z4)),bool),bool) (\f61:fun(Primary,fun('Z9,'Z4)). (#forall:fun(fun(fun(Primary,fun('Z9,'Z4)),bool),bool) (\f62:fun(Primary,fun('Z9,'Z4)). (#forall:fun(fun(fun(Primary,fun('Z9,'Z4)),bool),bool) (\f63:fun(Primary,fun('Z9,'Z4)). (#forall:fun(fun(fun(Primary,fun('Z9,'Z4)),bool),bool) (\f64:fun(Primary,fun('Z9,'Z4)). (#forall:fun(fun(fun(list(char),'Z4),bool),bool) (\f65:fun(list(char),'Z4). (#forall:fun(fun(fun(Number,fun('Z8,'Z9)),bool),bool) (\f66:fun(Number,fun('Z8,'Z9)). (#forall:fun(fun(fun(list(char),'Z9),bool),bool) (\f67:fun(list(char),'Z9). (#forall:fun(fun(fun(list(char),fun(Exprn,fun('Z4,'Z9))),bool),bool) (\f68:fun(list(char),fun(Exprn,fun('Z4,'Z9))). (#forall:fun(fun(fun(list(char),fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z9))))),bool),bool) (\f69:fun(list(char),fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z9))))). (#forall:fun(fun(fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z9)))),bool),bool) (\f70:fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z9)))). (#forall:fun(fun(fun(Exprn,fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,fun('Z4,'Z9)))))),bool),bool) (\f71:fun(Exprn,fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,fun('Z4,'Z9)))))). (#forall:fun(fun(fun(Concatenation,fun('Z2,'Z9)),bool),bool) (\f72:fun(Concatenation,fun('Z2,'Z9)). (#forall:fun(fun(fun(Multiple_concatenation,fun('Z7,'Z9)),bool),bool) (\f73:fun(Multiple_concatenation,fun('Z7,'Z9)). (#forall:fun(fun(fun(Exprn,fun('Z4,'Z9)),bool),bool) (\f74:fun(Exprn,fun('Z4,'Z9)). (#forall:fun(fun(fun(list(char),'Z9),bool),bool) (\f75:fun(list(char),'Z9). (#forall:fun(fun(fun(list(char),'Z5),bool),bool) (\f76:fun(list(char),'Z5). (#forall:fun(fun(fun(list(char),fun(Exprn,fun('Z4,'Z5))),bool),bool) (\f77:fun(list(char),fun(Exprn,fun('Z4,'Z5))). (#forall:fun(fun(fun(list(char),fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z5))))),bool),bool) (\f78:fun(list(char),fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z5))))). (#forall:fun(fun(fun(Concatenation,fun('Z2,'Z5)),bool),bool) (\f79:fun(Concatenation,fun('Z2,'Z5)). (#forall:fun(fun(fun(list(char),'Z5),bool),bool) (\f80:fun(list(char),'Z5). (#forall:fun(fun(fun(list(char),'Z8),bool),bool) (\f81:fun(list(char),'Z8). (#forall:fun(fun(fun(option(list(char)),fun(list(char),'Z8)),bool),bool) (\f82:fun(option(list(char)),fun(list(char),'Z8)). (#forall:fun(fun(fun(list(char),'Z8),bool),bool) (\f83:fun(list(char),'Z8). (#forall:fun(fun(fun(list(Exprn),fun('Z14,'Z2)),bool),bool) (\f84:fun(list(Exprn),fun('Z14,'Z2)). (#forall:fun(fun(fun(list(char),'Z2),bool),bool) (\f85:fun(list(char),'Z2). (#forall:fun(fun(fun(Exprn,fun(list(Exprn),fun('Z4,fun('Z14,'Z7)))),bool),bool) (\f86:fun(Exprn,fun(list(Exprn),fun('Z4,fun('Z14,'Z7)))). (#forall:fun(fun(fun(list(char),'Z7),bool),bool) (\f87:fun(list(char),'Z7). (#forall:fun(fun(fun(Source_text,fun('Z11,'Z18)),bool),bool) (\f88:fun(Source_text,fun('Z11,'Z18)). (#forall:fun(fun(fun(Module_item,fun('Z6,'Z18)),bool),bool) (\f89:fun(Module_item,fun('Z6,'Z18)). (#forall:fun(fun(fun(Declaration,fun('Z3,'Z18)),bool),bool) (\f90:fun(Declaration,fun('Z3,'Z18)). (#forall:fun(fun(fun(Range,fun('Z10,'Z18)),bool),bool) (\f91:fun(Range,fun('Z10,'Z18)). (#forall:fun(fun(fun(Statement,fun('Z12,'Z18)),bool),bool) (\f92:fun(Statement,fun('Z12,'Z18)). (#forall:fun(fun(fun(Statement_or_null,fun('Z13,'Z18)),bool),bool) (\f93:fun(Statement_or_null,fun('Z13,'Z18)). (#forall:fun(fun(fun(Clock,fun('Z1,'Z18)),bool),bool) (\f94:fun(Clock,fun('Z1,'Z18)). (#forall:fun(fun(fun(Case_item,fun('Z0,'Z18)),bool),bool) (\f95:fun(Case_item,fun('Z0,'Z18)). (#forall:fun(fun(fun(Exprn,fun('Z4,'Z18)),bool),bool) (\f96:fun(Exprn,fun('Z4,'Z18)). (#forall:fun(fun(fun(Primary,fun('Z9,'Z18)),bool),bool) (\f97:fun(Primary,fun('Z9,'Z18)). (#forall:fun(fun(fun(Lvalue,fun('Z5,'Z18)),bool),bool) (\f98:fun(Lvalue,fun('Z5,'Z18)). (#forall:fun(fun(fun(Number,fun('Z8,'Z18)),bool),bool) (\f99:fun(Number,fun('Z8,'Z18)). (#forall:fun(fun(fun(Concatenation,fun('Z2,'Z18)),bool),bool) (\f100:fun(Concatenation,fun('Z2,'Z18)). (#forall:fun(fun(fun(Multiple_concatenation,fun('Z7,'Z18)),bool),bool) (\f101:fun(Multiple_concatenation,fun('Z7,'Z18)). (#forall:fun(fun('Z14,bool),bool) (\f102:'Z14. (#forall:fun(fun(fun(Exprn,fun(list(Exprn),fun('Z4,fun('Z14,'Z14)))),bool),bool) (\f103:fun(Exprn,fun(list(Exprn),fun('Z4,fun('Z14,'Z14)))). (#forall:fun(fun('Z15,bool),bool) (\f104:'Z15. (#forall:fun(fun(fun(Statement,fun(list(Statement),fun('Z12,fun('Z15,'Z15)))),bool),bool) (\f105:fun(Statement,fun(list(Statement),fun('Z12,fun('Z15,'Z15)))). (#forall:fun(fun('Z16,bool),bool) (\f106:'Z16. (#forall:fun(fun(fun(Case_item,fun(list(Case_item),fun('Z0,fun('Z16,'Z16)))),bool),bool) (\f107:fun(Case_item,fun(list(Case_item),fun('Z0,fun('Z16,'Z16)))). (#forall:fun(fun('Z19,bool),bool) (\f108:'Z19. (#forall:fun(fun(fun(Statement_or_null,fun('Z13,'Z19)),bool),bool) (\f109:fun(Statement_or_null,fun('Z13,'Z19)). (#forall:fun(fun('Z20,bool),bool) (\f110:'Z20. (#forall:fun(fun(fun(Range,fun('Z10,'Z20)),bool),bool) (\f111:fun(Range,fun('Z10,'Z20)). (#forall:fun(fun('Z17,bool),bool) (\f112:'Z17. (#forall:fun(fun(fun(Module_item,fun(list(Module_item),fun('Z6,fun('Z17,'Z17)))),bool),bool) (\f113:fun(Module_item,fun(list(Module_item),fun('Z6,fun('Z17,'Z17)))). (#?:fun(fun(fun(Case_item,'Z0),bool),bool) (\fn0:fun(Case_item,'Z0). (#?:fun(fun(fun(Clock,'Z1),bool),bool) (\fn1:fun(Clock,'Z1). (#?:fun(fun(fun(Concatenation,'Z2),bool),bool) (\fn2:fun(Concatenation,'Z2). (#?:fun(fun(fun(Declaration,'Z3),bool),bool) (\fn3:fun(Declaration,'Z3). (#?:fun(fun(fun(Exprn,'Z4),bool),bool) (\fn4:fun(Exprn,'Z4). (#?:fun(fun(fun(Lvalue,'Z5),bool),bool) (\fn5:fun(Lvalue,'Z5). (#?:fun(fun(fun(Module_item,'Z6),bool),bool) (\fn6:fun(Module_item,'Z6). (#?:fun(fun(fun(Multiple_concatenation,'Z7),bool),bool) (\fn7:fun(Multiple_concatenation,'Z7). (#?:fun(fun(fun(Number,'Z8),bool),bool) (\fn8:fun(Number,'Z8). (#?:fun(fun(fun(Primary,'Z9),bool),bool) (\fn9:fun(Primary,'Z9). (#?:fun(fun(fun(Range,'Z10),bool),bool) (\fn10:fun(Range,'Z10). (#?:fun(fun(fun(Source_text,'Z11),bool),bool) (\fn11:fun(Source_text,'Z11). (#?:fun(fun(fun(Statement,'Z12),bool),bool) (\fn12:fun(Statement,'Z12). (#?:fun(fun(fun(Statement_or_null,'Z13),bool),bool) (\fn13:fun(Statement_or_null,'Z13). (#?:fun(fun(fun(list(Exprn),'Z14),bool),bool) (\fn14:fun(list(Exprn),'Z14). (#?:fun(fun(fun(list(Statement),'Z15),bool),bool) (\fn15:fun(list(Statement),'Z15). (#?:fun(fun(fun(list(Case_item),'Z16),bool),bool) (\fn16:fun(list(Case_item),'Z16). (#?:fun(fun(fun(list(Module_item),'Z17),bool),bool) (\fn17:fun(list(Module_item),'Z17). (#?:fun(fun(fun(meta,'Z18),bool),bool) (\fn18:fun(meta,'Z18). (#?:fun(fun(fun(option(Statement_or_null),'Z19),bool),bool) (\fn19:fun(option(Statement_or_null),'Z19). (#?:fun(fun(fun(option(Range),'Z20),bool),bool) (\fn20:fun(option(Range),'Z20). ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a0:list(char). (#forall:fun(fun(list(list(char)),bool),bool) (\a1:list(list(char)). (#forall:fun(fun(list(Module_item),bool),bool) (\a2:list(Module_item). ((#=:fun('Z11,fun('Z11,bool)) (fn11:fun(Source_text,'Z11) (((#module:fun(list(char),fun(list(list(char)),fun(list(Module_item),Source_text))) a0:list(char)) a1:list(list(char))) a2:list(Module_item)))) ((((f0:fun(list(char),fun(list(list(char)),fun(list(Module_item),fun('Z17,'Z11)))) a0:list(char)) a1:list(list(char))) a2:list(Module_item)) (fn17:fun(list(Module_item),'Z17) a2:list(Module_item))))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a:list(char). ((#=:fun('Z11,fun('Z11,bool)) (fn11:fun(Source_text,'Z11) (#Source_textMeta:fun(list(char),Source_text) a:list(char)))) (f1:fun(list(char),'Z11) a:list(char)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Declaration,bool),bool) (\a:Declaration. ((#=:fun('Z6,fun('Z6,bool)) (fn6:fun(Module_item,'Z6) (#declaration:fun(Declaration,Module_item) a:Declaration))) ((f2:fun(Declaration,fun('Z3,'Z6)) a:Declaration) (fn3:fun(Declaration,'Z3) a:Declaration)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Statement,bool),bool) (\a:Statement. ((#=:fun('Z6,fun('Z6,bool)) (fn6:fun(Module_item,'Z6) (#initial:fun(Statement,Module_item) a:Statement))) ((f3:fun(Statement,fun('Z12,'Z6)) a:Statement) (fn12:fun(Statement,'Z12) a:Statement)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Statement,bool),bool) (\a:Statement. ((#=:fun('Z6,fun('Z6,bool)) (fn6:fun(Module_item,'Z6) (#always:fun(Statement,Module_item) a:Statement))) ((f4:fun(Statement,fun('Z12,'Z6)) a:Statement) (fn12:fun(Statement,'Z12) a:Statement)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Lvalue,bool),bool) (\a0:Lvalue. (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. ((#=:fun('Z6,fun('Z6,bool)) (fn6:fun(Module_item,'Z6) ((#assign:fun(Lvalue,fun(Exprn,Module_item)) a0:Lvalue) a1:Exprn))) ((((f5:fun(Lvalue,fun(Exprn,fun('Z5,fun('Z4,'Z6)))) a0:Lvalue) a1:Exprn) (fn5:fun(Lvalue,'Z5) a0:Lvalue)) (fn4:fun(Exprn,'Z4) a1:Exprn)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a:list(char). ((#=:fun('Z6,fun('Z6,bool)) (fn6:fun(Module_item,'Z6) (#Module_itemMeta:fun(list(char),Module_item) a:list(char)))) (f6:fun(list(char),'Z6) a:list(char)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(option(Range),bool),bool) (\a0:option(Range). (#forall:fun(fun(list(list(char)),bool),bool) (\a1:list(list(char)). ((#=:fun('Z3,fun('Z3,bool)) (fn3:fun(Declaration,'Z3) ((#reg_declaration:fun(option(Range),fun(list(list(char)),Declaration)) a0:option(Range)) a1:list(list(char))))) (((f7:fun(list(list(char)),fun(option(Range),fun('Z20,'Z3))) a1:list(list(char))) a0:option(Range)) (fn20:fun(option(Range),'Z20) a0:option(Range))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(option(Range),bool),bool) (\a0:option(Range). (#forall:fun(fun(list(list(char)),bool),bool) (\a1:list(list(char)). ((#=:fun('Z3,fun('Z3,bool)) (fn3:fun(Declaration,'Z3) ((#net_declaration:fun(option(Range),fun(list(list(char)),Declaration)) a0:option(Range)) a1:list(list(char))))) (((f8:fun(list(list(char)),fun(option(Range),fun('Z20,'Z3))) a1:list(list(char))) a0:option(Range)) (fn20:fun(option(Range),'Z20) a0:option(Range))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(option(Range),bool),bool) (\a0:option(Range). (#forall:fun(fun(list(list(char)),bool),bool) (\a1:list(list(char)). ((#=:fun('Z3,fun('Z3,bool)) (fn3:fun(Declaration,'Z3) ((#input_declaration:fun(option(Range),fun(list(list(char)),Declaration)) a0:option(Range)) a1:list(list(char))))) (((f9:fun(list(list(char)),fun(option(Range),fun('Z20,'Z3))) a1:list(list(char))) a0:option(Range)) (fn20:fun(option(Range),'Z20) a0:option(Range))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(option(Range),bool),bool) (\a0:option(Range). (#forall:fun(fun(list(list(char)),bool),bool) (\a1:list(list(char)). ((#=:fun('Z3,fun('Z3,bool)) (fn3:fun(Declaration,'Z3) ((#output_declaration:fun(option(Range),fun(list(list(char)),Declaration)) a0:option(Range)) a1:list(list(char))))) (((f10:fun(list(list(char)),fun(option(Range),fun('Z20,'Z3))) a1:list(list(char))) a0:option(Range)) (fn20:fun(option(Range),'Z20) a0:option(Range))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a:list(char). ((#=:fun('Z3,fun('Z3,bool)) (fn3:fun(Declaration,'Z3) (#DeclarationMeta:fun(list(char),Declaration) a:list(char)))) (f11:fun(list(char),'Z3) a:list(char)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a0:Exprn. (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. ((#=:fun('Z10,fun('Z10,bool)) (fn10:fun(Range,'Z10) ((#range:fun(Exprn,fun(Exprn,Range)) a0:Exprn) a1:Exprn))) ((((f12:fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z10)))) a0:Exprn) a1:Exprn) (fn4:fun(Exprn,'Z4) a0:Exprn)) (fn4:fun(Exprn,'Z4) a1:Exprn)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a:list(char). ((#=:fun('Z10,fun('Z10,bool)) (fn10:fun(Range,'Z10) (#RangeMeta:fun(list(char),Range) a:list(char)))) (f13:fun(list(char),'Z10) a:list(char)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Clock,bool),bool) (\a0:Clock. (#forall:fun(fun(Statement_or_null,bool),bool) (\a1:Statement_or_null. ((#=:fun('Z12,fun('Z12,bool)) (fn12:fun(Statement,'Z12) ((#clock_statement:fun(Clock,fun(Statement_or_null,Statement)) a0:Clock) a1:Statement_or_null))) ((((f14:fun(Clock,fun(Statement_or_null,fun('Z1,fun('Z13,'Z12)))) a0:Clock) a1:Statement_or_null) (fn1:fun(Clock,'Z1) a0:Clock)) (fn13:fun(Statement_or_null,'Z13) a1:Statement_or_null)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Lvalue,bool),bool) (\a0:Lvalue. (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. ((#=:fun('Z12,fun('Z12,bool)) (fn12:fun(Statement,'Z12) ((#blocking_assignment:fun(Lvalue,fun(Exprn,Statement)) a0:Lvalue) a1:Exprn))) ((((f15:fun(Lvalue,fun(Exprn,fun('Z5,fun('Z4,'Z12)))) a0:Lvalue) a1:Exprn) (fn5:fun(Lvalue,'Z5) a0:Lvalue)) (fn4:fun(Exprn,'Z4) a1:Exprn)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Lvalue,bool),bool) (\a0:Lvalue. (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. ((#=:fun('Z12,fun('Z12,bool)) (fn12:fun(Statement,'Z12) ((#non_blocking_assignment:fun(Lvalue,fun(Exprn,Statement)) a0:Lvalue) a1:Exprn))) ((((f16:fun(Lvalue,fun(Exprn,fun('Z5,fun('Z4,'Z12)))) a0:Lvalue) a1:Exprn) (fn5:fun(Lvalue,'Z5) a0:Lvalue)) (fn4:fun(Exprn,'Z4) a1:Exprn)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a0:Exprn. (#forall:fun(fun(Statement_or_null,bool),bool) (\a1:Statement_or_null. (#forall:fun(fun(option(Statement_or_null),bool),bool) (\a2:option(Statement_or_null). ((#=:fun('Z12,fun('Z12,bool)) (fn12:fun(Statement,'Z12) (((#conditional_statement:fun(Exprn,fun(Statement_or_null,fun(option(Statement_or_null),Statement))) a0:Exprn) a1:Statement_or_null) a2:option(Statement_or_null)))) ((((((f17:fun(Exprn,fun(Statement_or_null,fun(option(Statement_or_null),fun('Z4,fun('Z13,fun('Z19,'Z12)))))) a0:Exprn) a1:Statement_or_null) a2:option(Statement_or_null)) (fn4:fun(Exprn,'Z4) a0:Exprn)) (fn13:fun(Statement_or_null,'Z13) a1:Statement_or_null)) (fn19:fun(option(Statement_or_null),'Z19) a2:option(Statement_or_null))))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a0:Exprn. (#forall:fun(fun(list(Case_item),bool),bool) (\a1:list(Case_item). ((#=:fun('Z12,fun('Z12,bool)) (fn12:fun(Statement,'Z12) ((#case_statement:fun(Exprn,fun(list(Case_item),Statement)) a0:Exprn) a1:list(Case_item)))) ((((f18:fun(Exprn,fun(list(Case_item),fun('Z4,fun('Z16,'Z12)))) a0:Exprn) a1:list(Case_item)) (fn4:fun(Exprn,'Z4) a0:Exprn)) (fn16:fun(list(Case_item),'Z16) a1:list(Case_item))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a0:Exprn. (#forall:fun(fun(Statement,bool),bool) (\a1:Statement. ((#=:fun('Z12,fun('Z12,bool)) (fn12:fun(Statement,'Z12) ((#while_loop:fun(Exprn,fun(Statement,Statement)) a0:Exprn) a1:Statement))) ((((f19:fun(Exprn,fun(Statement,fun('Z4,fun('Z12,'Z12)))) a0:Exprn) a1:Statement) (fn4:fun(Exprn,'Z4) a0:Exprn)) (fn12:fun(Statement,'Z12) a1:Statement)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a0:Exprn. (#forall:fun(fun(Statement,bool),bool) (\a1:Statement. ((#=:fun('Z12,fun('Z12,bool)) (fn12:fun(Statement,'Z12) ((#repeat_loop:fun(Exprn,fun(Statement,Statement)) a0:Exprn) a1:Statement))) ((((f20:fun(Exprn,fun(Statement,fun('Z4,fun('Z12,'Z12)))) a0:Exprn) a1:Statement) (fn4:fun(Exprn,'Z4) a0:Exprn)) (fn12:fun(Statement,'Z12) a1:Statement)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Lvalue,bool),bool) (\a0:Lvalue. (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. (#forall:fun(fun(Exprn,bool),bool) (\a2:Exprn. (#forall:fun(fun(Lvalue,bool),bool) (\a3:Lvalue. (#forall:fun(fun(Exprn,bool),bool) (\a4:Exprn. (#forall:fun(fun(Statement,bool),bool) (\a5:Statement. ((#=:fun('Z12,fun('Z12,bool)) (fn12:fun(Statement,'Z12) ((((((#for_loop:fun(Lvalue,fun(Exprn,fun(Exprn,fun(Lvalue,fun(Exprn,fun(Statement,Statement)))))) a0:Lvalue) a1:Exprn) a2:Exprn) a3:Lvalue) a4:Exprn) a5:Statement))) ((((((((((((f21:fun(Lvalue,fun(Exprn,fun(Exprn,fun(Lvalue,fun(Exprn,fun(Statement,fun('Z5,fun('Z4,fun('Z4,fun('Z5,fun('Z4,fun('Z12,'Z12)))))))))))) a0:Lvalue) a1:Exprn) a2:Exprn) a3:Lvalue) a4:Exprn) a5:Statement) (fn5:fun(Lvalue,'Z5) a0:Lvalue)) (fn4:fun(Exprn,'Z4) a1:Exprn)) (fn4:fun(Exprn,'Z4) a2:Exprn)) (fn5:fun(Lvalue,'Z5) a3:Lvalue)) (fn4:fun(Exprn,'Z4) a4:Exprn)) (fn12:fun(Statement,'Z12) a5:Statement)))))))))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Statement,bool),bool) (\a:Statement. ((#=:fun('Z12,fun('Z12,bool)) (fn12:fun(Statement,'Z12) (#forever_loop:fun(Statement,Statement) a:Statement))) ((f22:fun(Statement,fun('Z12,'Z12)) a:Statement) (fn12:fun(Statement,'Z12) a:Statement)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a:list(char). ((#=:fun('Z12,fun('Z12,bool)) (fn12:fun(Statement,'Z12) (#disable:fun(list(char),Statement) a:list(char)))) (f23:fun(list(char),'Z12) a:list(char)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(option(list(char)),bool),bool) (\a0:option(list(char)). (#forall:fun(fun(list(Statement),bool),bool) (\a1:list(Statement). ((#=:fun('Z12,fun('Z12,bool)) (fn12:fun(Statement,'Z12) ((#seq_block:fun(option(list(char)),fun(list(Statement),Statement)) a0:option(list(char))) a1:list(Statement)))) (((f24:fun(option(list(char)),fun(list(Statement),fun('Z15,'Z12))) a0:option(list(char))) a1:list(Statement)) (fn15:fun(list(Statement),'Z15) a1:list(Statement))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a:list(char). ((#=:fun('Z12,fun('Z12,bool)) (fn12:fun(Statement,'Z12) (#StatementMeta:fun(list(char),Statement) a:list(char)))) (f25:fun(list(char),'Z12) a:list(char)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Statement,bool),bool) (\a:Statement. ((#=:fun('Z13,fun('Z13,bool)) (fn13:fun(Statement_or_null,'Z13) (#statement:fun(Statement,Statement_or_null) a:Statement))) ((f26:fun(Statement,fun('Z12,'Z13)) a:Statement) (fn12:fun(Statement,'Z12) a:Statement)))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('Z13,fun('Z13,bool)) (fn13:fun(Statement_or_null,'Z13) #null_statement:Statement_or_null)) f27:'Z13)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a:list(char). ((#=:fun('Z13,fun('Z13,bool)) (fn13:fun(Statement_or_null,'Z13) (#Statement_or_nullMeta:fun(list(char),Statement_or_null) a:list(char)))) (f28:fun(list(char),'Z13) a:list(char)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a:list(char). ((#=:fun('Z1,fun('Z1,bool)) (fn1:fun(Clock,'Z1) (#posedge:fun(list(char),Clock) a:list(char)))) (f29:fun(list(char),'Z1) a:list(char)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a:list(char). ((#=:fun('Z1,fun('Z1,bool)) (fn1:fun(Clock,'Z1) (#negedge:fun(list(char),Clock) a:list(char)))) (f30:fun(list(char),'Z1) a:list(char)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a:list(char). ((#=:fun('Z1,fun('Z1,bool)) (fn1:fun(Clock,'Z1) (#clock:fun(list(char),Clock) a:list(char)))) (f31:fun(list(char),'Z1) a:list(char)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a:list(char). ((#=:fun('Z1,fun('Z1,bool)) (fn1:fun(Clock,'Z1) (#ClockMeta:fun(list(char),Clock) a:list(char)))) (f32:fun(list(char),'Z1) a:list(char)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(Exprn),bool),bool) (\a0:list(Exprn). (#forall:fun(fun(Statement_or_null,bool),bool) (\a1:Statement_or_null. ((#=:fun('Z0,fun('Z0,bool)) (fn0:fun(Case_item,'Z0) ((#case_item:fun(list(Exprn),fun(Statement_or_null,Case_item)) a0:list(Exprn)) a1:Statement_or_null))) ((((f33:fun(list(Exprn),fun(Statement_or_null,fun('Z14,fun('Z13,'Z0)))) a0:list(Exprn)) a1:Statement_or_null) (fn14:fun(list(Exprn),'Z14) a0:list(Exprn))) (fn13:fun(Statement_or_null,'Z13) a1:Statement_or_null)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Statement_or_null,bool),bool) (\a:Statement_or_null. ((#=:fun('Z0,fun('Z0,bool)) (fn0:fun(Case_item,'Z0) (#default_case_item:fun(Statement_or_null,Case_item) a:Statement_or_null))) ((f34:fun(Statement_or_null,fun('Z13,'Z0)) a:Statement_or_null) (fn13:fun(Statement_or_null,'Z13) a:Statement_or_null)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a:list(char). ((#=:fun('Z0,fun('Z0,bool)) (fn0:fun(Case_item,'Z0) (#Case_itemMeta:fun(list(char),Case_item) a:list(char)))) (f35:fun(list(char),'Z0) a:list(char)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a0:Exprn. (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. ((#=:fun('Z4,fun('Z4,bool)) (fn4:fun(Exprn,'Z4) ((#plus:fun(Exprn,fun(Exprn,Exprn)) a0:Exprn) a1:Exprn))) ((((f36:fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z4)))) a0:Exprn) a1:Exprn) (fn4:fun(Exprn,'Z4) a0:Exprn)) (fn4:fun(Exprn,'Z4) a1:Exprn)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a0:Exprn. (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. ((#=:fun('Z4,fun('Z4,bool)) (fn4:fun(Exprn,'Z4) ((#minus:fun(Exprn,fun(Exprn,Exprn)) a0:Exprn) a1:Exprn))) ((((f37:fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z4)))) a0:Exprn) a1:Exprn) (fn4:fun(Exprn,'Z4) a0:Exprn)) (fn4:fun(Exprn,'Z4) a1:Exprn)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a0:Exprn. (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. ((#=:fun('Z4,fun('Z4,bool)) (fn4:fun(Exprn,'Z4) ((#lshift:fun(Exprn,fun(Exprn,Exprn)) a0:Exprn) a1:Exprn))) ((((f38:fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z4)))) a0:Exprn) a1:Exprn) (fn4:fun(Exprn,'Z4) a0:Exprn)) (fn4:fun(Exprn,'Z4) a1:Exprn)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a0:Exprn. (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. ((#=:fun('Z4,fun('Z4,bool)) (fn4:fun(Exprn,'Z4) ((#rshift:fun(Exprn,fun(Exprn,Exprn)) a0:Exprn) a1:Exprn))) ((((f39:fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z4)))) a0:Exprn) a1:Exprn) (fn4:fun(Exprn,'Z4) a0:Exprn)) (fn4:fun(Exprn,'Z4) a1:Exprn)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a0:Exprn. (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. ((#=:fun('Z4,fun('Z4,bool)) (fn4:fun(Exprn,'Z4) ((#lt:fun(Exprn,fun(Exprn,Exprn)) a0:Exprn) a1:Exprn))) ((((f40:fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z4)))) a0:Exprn) a1:Exprn) (fn4:fun(Exprn,'Z4) a0:Exprn)) (fn4:fun(Exprn,'Z4) a1:Exprn)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a0:Exprn. (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. ((#=:fun('Z4,fun('Z4,bool)) (fn4:fun(Exprn,'Z4) ((#leq:fun(Exprn,fun(Exprn,Exprn)) a0:Exprn) a1:Exprn))) ((((f41:fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z4)))) a0:Exprn) a1:Exprn) (fn4:fun(Exprn,'Z4) a0:Exprn)) (fn4:fun(Exprn,'Z4) a1:Exprn)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a0:Exprn. (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. ((#=:fun('Z4,fun('Z4,bool)) (fn4:fun(Exprn,'Z4) ((#gt:fun(Exprn,fun(Exprn,Exprn)) a0:Exprn) a1:Exprn))) ((((f42:fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z4)))) a0:Exprn) a1:Exprn) (fn4:fun(Exprn,'Z4) a0:Exprn)) (fn4:fun(Exprn,'Z4) a1:Exprn)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a0:Exprn. (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. ((#=:fun('Z4,fun('Z4,bool)) (fn4:fun(Exprn,'Z4) ((#geq:fun(Exprn,fun(Exprn,Exprn)) a0:Exprn) a1:Exprn))) ((((f43:fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z4)))) a0:Exprn) a1:Exprn) (fn4:fun(Exprn,'Z4) a0:Exprn)) (fn4:fun(Exprn,'Z4) a1:Exprn)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a0:Exprn. (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. ((#=:fun('Z4,fun('Z4,bool)) (fn4:fun(Exprn,'Z4) ((#logeq:fun(Exprn,fun(Exprn,Exprn)) a0:Exprn) a1:Exprn))) ((((f44:fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z4)))) a0:Exprn) a1:Exprn) (fn4:fun(Exprn,'Z4) a0:Exprn)) (fn4:fun(Exprn,'Z4) a1:Exprn)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a0:Exprn. (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. ((#=:fun('Z4,fun('Z4,bool)) (fn4:fun(Exprn,'Z4) ((#logneq:fun(Exprn,fun(Exprn,Exprn)) a0:Exprn) a1:Exprn))) ((((f45:fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z4)))) a0:Exprn) a1:Exprn) (fn4:fun(Exprn,'Z4) a0:Exprn)) (fn4:fun(Exprn,'Z4) a1:Exprn)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a0:Exprn. (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. ((#=:fun('Z4,fun('Z4,bool)) (fn4:fun(Exprn,'Z4) ((#caseeq:fun(Exprn,fun(Exprn,Exprn)) a0:Exprn) a1:Exprn))) ((((f46:fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z4)))) a0:Exprn) a1:Exprn) (fn4:fun(Exprn,'Z4) a0:Exprn)) (fn4:fun(Exprn,'Z4) a1:Exprn)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a0:Exprn. (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. ((#=:fun('Z4,fun('Z4,bool)) (fn4:fun(Exprn,'Z4) ((#caseneq:fun(Exprn,fun(Exprn,Exprn)) a0:Exprn) a1:Exprn))) ((((f47:fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z4)))) a0:Exprn) a1:Exprn) (fn4:fun(Exprn,'Z4) a0:Exprn)) (fn4:fun(Exprn,'Z4) a1:Exprn)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a0:Exprn. (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. ((#=:fun('Z4,fun('Z4,bool)) (fn4:fun(Exprn,'Z4) ((#bitand:fun(Exprn,fun(Exprn,Exprn)) a0:Exprn) a1:Exprn))) ((((f48:fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z4)))) a0:Exprn) a1:Exprn) (fn4:fun(Exprn,'Z4) a0:Exprn)) (fn4:fun(Exprn,'Z4) a1:Exprn)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a0:Exprn. (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. ((#=:fun('Z4,fun('Z4,bool)) (fn4:fun(Exprn,'Z4) ((#bitxor:fun(Exprn,fun(Exprn,Exprn)) a0:Exprn) a1:Exprn))) ((((f49:fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z4)))) a0:Exprn) a1:Exprn) (fn4:fun(Exprn,'Z4) a0:Exprn)) (fn4:fun(Exprn,'Z4) a1:Exprn)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a0:Exprn. (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. ((#=:fun('Z4,fun('Z4,bool)) (fn4:fun(Exprn,'Z4) ((#bitor:fun(Exprn,fun(Exprn,Exprn)) a0:Exprn) a1:Exprn))) ((((f50:fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z4)))) a0:Exprn) a1:Exprn) (fn4:fun(Exprn,'Z4) a0:Exprn)) (fn4:fun(Exprn,'Z4) a1:Exprn)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a0:Exprn. (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. ((#=:fun('Z4,fun('Z4,bool)) (fn4:fun(Exprn,'Z4) ((#logand:fun(Exprn,fun(Exprn,Exprn)) a0:Exprn) a1:Exprn))) ((((f51:fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z4)))) a0:Exprn) a1:Exprn) (fn4:fun(Exprn,'Z4) a0:Exprn)) (fn4:fun(Exprn,'Z4) a1:Exprn)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a0:Exprn. (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. ((#=:fun('Z4,fun('Z4,bool)) (fn4:fun(Exprn,'Z4) ((#logor:fun(Exprn,fun(Exprn,Exprn)) a0:Exprn) a1:Exprn))) ((((f52:fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z4)))) a0:Exprn) a1:Exprn) (fn4:fun(Exprn,'Z4) a0:Exprn)) (fn4:fun(Exprn,'Z4) a1:Exprn)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a0:Exprn. (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. (#forall:fun(fun(Exprn,bool),bool) (\a2:Exprn. ((#=:fun('Z4,fun('Z4,bool)) (fn4:fun(Exprn,'Z4) (((#conditional:fun(Exprn,fun(Exprn,fun(Exprn,Exprn))) a0:Exprn) a1:Exprn) a2:Exprn))) ((((((f53:fun(Exprn,fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,fun('Z4,'Z4)))))) a0:Exprn) a1:Exprn) a2:Exprn) (fn4:fun(Exprn,'Z4) a0:Exprn)) (fn4:fun(Exprn,'Z4) a1:Exprn)) (fn4:fun(Exprn,'Z4) a2:Exprn)))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Primary,bool),bool) (\a:Primary. ((#=:fun('Z4,fun('Z4,bool)) (fn4:fun(Exprn,'Z4) (#positive:fun(Primary,Exprn) a:Primary))) ((f54:fun(Primary,fun('Z9,'Z4)) a:Primary) (fn9:fun(Primary,'Z9) a:Primary)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Primary,bool),bool) (\a:Primary. ((#=:fun('Z4,fun('Z4,bool)) (fn4:fun(Exprn,'Z4) (#negative:fun(Primary,Exprn) a:Primary))) ((f55:fun(Primary,fun('Z9,'Z4)) a:Primary) (fn9:fun(Primary,'Z9) a:Primary)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Primary,bool),bool) (\a:Primary. ((#=:fun('Z4,fun('Z4,bool)) (fn4:fun(Exprn,'Z4) (#lognot:fun(Primary,Exprn) a:Primary))) ((f56:fun(Primary,fun('Z9,'Z4)) a:Primary) (fn9:fun(Primary,'Z9) a:Primary)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Primary,bool),bool) (\a:Primary. ((#=:fun('Z4,fun('Z4,bool)) (fn4:fun(Exprn,'Z4) (#bitnot:fun(Primary,Exprn) a:Primary))) ((f57:fun(Primary,fun('Z9,'Z4)) a:Primary) (fn9:fun(Primary,'Z9) a:Primary)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Primary,bool),bool) (\a:Primary. ((#=:fun('Z4,fun('Z4,bool)) (fn4:fun(Exprn,'Z4) (#reducand:fun(Primary,Exprn) a:Primary))) ((f58:fun(Primary,fun('Z9,'Z4)) a:Primary) (fn9:fun(Primary,'Z9) a:Primary)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Primary,bool),bool) (\a:Primary. ((#=:fun('Z4,fun('Z4,bool)) (fn4:fun(Exprn,'Z4) (#reducxor:fun(Primary,Exprn) a:Primary))) ((f59:fun(Primary,fun('Z9,'Z4)) a:Primary) (fn9:fun(Primary,'Z9) a:Primary)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Primary,bool),bool) (\a:Primary. ((#=:fun('Z4,fun('Z4,bool)) (fn4:fun(Exprn,'Z4) (#reducor:fun(Primary,Exprn) a:Primary))) ((f60:fun(Primary,fun('Z9,'Z4)) a:Primary) (fn9:fun(Primary,'Z9) a:Primary)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Primary,bool),bool) (\a:Primary. ((#=:fun('Z4,fun('Z4,bool)) (fn4:fun(Exprn,'Z4) (#reducnand:fun(Primary,Exprn) a:Primary))) ((f61:fun(Primary,fun('Z9,'Z4)) a:Primary) (fn9:fun(Primary,'Z9) a:Primary)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Primary,bool),bool) (\a:Primary. ((#=:fun('Z4,fun('Z4,bool)) (fn4:fun(Exprn,'Z4) (#reducxnor:fun(Primary,Exprn) a:Primary))) ((f62:fun(Primary,fun('Z9,'Z4)) a:Primary) (fn9:fun(Primary,'Z9) a:Primary)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Primary,bool),bool) (\a:Primary. ((#=:fun('Z4,fun('Z4,bool)) (fn4:fun(Exprn,'Z4) (#reducnor:fun(Primary,Exprn) a:Primary))) ((f63:fun(Primary,fun('Z9,'Z4)) a:Primary) (fn9:fun(Primary,'Z9) a:Primary)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Primary,bool),bool) (\a:Primary. ((#=:fun('Z4,fun('Z4,bool)) (fn4:fun(Exprn,'Z4) (#primary:fun(Primary,Exprn) a:Primary))) ((f64:fun(Primary,fun('Z9,'Z4)) a:Primary) (fn9:fun(Primary,'Z9) a:Primary)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a:list(char). ((#=:fun('Z4,fun('Z4,bool)) (fn4:fun(Exprn,'Z4) (#ExpressionMeta:fun(list(char),Exprn) a:list(char)))) (f65:fun(list(char),'Z4) a:list(char)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Number,bool),bool) (\a:Number. ((#=:fun('Z9,fun('Z9,bool)) (fn9:fun(Primary,'Z9) (#primary_number:fun(Number,Primary) a:Number))) ((f66:fun(Number,fun('Z8,'Z9)) a:Number) (fn8:fun(Number,'Z8) a:Number)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a:list(char). ((#=:fun('Z9,fun('Z9,bool)) (fn9:fun(Primary,'Z9) (#primary_IDENTIFIER:fun(list(char),Primary) a:list(char)))) (f67:fun(list(char),'Z9) a:list(char)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a0:list(char). (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. ((#=:fun('Z9,fun('Z9,bool)) (fn9:fun(Primary,'Z9) ((#primary_bit_select:fun(list(char),fun(Exprn,Primary)) a0:list(char)) a1:Exprn))) (((f68:fun(list(char),fun(Exprn,fun('Z4,'Z9))) a0:list(char)) a1:Exprn) (fn4:fun(Exprn,'Z4) a1:Exprn)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a0:list(char). (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. (#forall:fun(fun(Exprn,bool),bool) (\a2:Exprn. ((#=:fun('Z9,fun('Z9,bool)) (fn9:fun(Primary,'Z9) (((#primary_part_select:fun(list(char),fun(Exprn,fun(Exprn,Primary))) a0:list(char)) a1:Exprn) a2:Exprn))) (((((f69:fun(list(char),fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z9))))) a0:list(char)) a1:Exprn) a2:Exprn) (fn4:fun(Exprn,'Z4) a1:Exprn)) (fn4:fun(Exprn,'Z4) a2:Exprn)))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a0:Exprn. (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. ((#=:fun('Z9,fun('Z9,bool)) (fn9:fun(Primary,'Z9) ((#primary_gen_bit_select:fun(Exprn,fun(Exprn,Primary)) a0:Exprn) a1:Exprn))) ((((f70:fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z9)))) a0:Exprn) a1:Exprn) (fn4:fun(Exprn,'Z4) a0:Exprn)) (fn4:fun(Exprn,'Z4) a1:Exprn)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a0:Exprn. (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. (#forall:fun(fun(Exprn,bool),bool) (\a2:Exprn. ((#=:fun('Z9,fun('Z9,bool)) (fn9:fun(Primary,'Z9) (((#primary_gen_part_select:fun(Exprn,fun(Exprn,fun(Exprn,Primary))) a0:Exprn) a1:Exprn) a2:Exprn))) ((((((f71:fun(Exprn,fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,fun('Z4,'Z9)))))) a0:Exprn) a1:Exprn) a2:Exprn) (fn4:fun(Exprn,'Z4) a0:Exprn)) (fn4:fun(Exprn,'Z4) a1:Exprn)) (fn4:fun(Exprn,'Z4) a2:Exprn)))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Concatenation,bool),bool) (\a:Concatenation. ((#=:fun('Z9,fun('Z9,bool)) (fn9:fun(Primary,'Z9) (#primary_concatenation:fun(Concatenation,Primary) a:Concatenation))) ((f72:fun(Concatenation,fun('Z2,'Z9)) a:Concatenation) (fn2:fun(Concatenation,'Z2) a:Concatenation)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Multiple_concatenation,bool),bool) (\a:Multiple_concatenation. ((#=:fun('Z9,fun('Z9,bool)) (fn9:fun(Primary,'Z9) (#primary_multiple_concatenation:fun(Multiple_concatenation,Primary) a:Multiple_concatenation))) ((f73:fun(Multiple_concatenation,fun('Z7,'Z9)) a:Multiple_concatenation) (fn7:fun(Multiple_concatenation,'Z7) a:Multiple_concatenation)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a:Exprn. ((#=:fun('Z9,fun('Z9,bool)) (fn9:fun(Primary,'Z9) (#brackets:fun(Exprn,Primary) a:Exprn))) ((f74:fun(Exprn,fun('Z4,'Z9)) a:Exprn) (fn4:fun(Exprn,'Z4) a:Exprn)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a:list(char). ((#=:fun('Z9,fun('Z9,bool)) (fn9:fun(Primary,'Z9) (#PrimaryMeta:fun(list(char),Primary) a:list(char)))) (f75:fun(list(char),'Z9) a:list(char)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a:list(char). ((#=:fun('Z5,fun('Z5,bool)) (fn5:fun(Lvalue,'Z5) (#lvalue:fun(list(char),Lvalue) a:list(char)))) (f76:fun(list(char),'Z5) a:list(char)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a0:list(char). (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. ((#=:fun('Z5,fun('Z5,bool)) (fn5:fun(Lvalue,'Z5) ((#lvalue_bit_select:fun(list(char),fun(Exprn,Lvalue)) a0:list(char)) a1:Exprn))) (((f77:fun(list(char),fun(Exprn,fun('Z4,'Z5))) a0:list(char)) a1:Exprn) (fn4:fun(Exprn,'Z4) a1:Exprn)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a0:list(char). (#forall:fun(fun(Exprn,bool),bool) (\a1:Exprn. (#forall:fun(fun(Exprn,bool),bool) (\a2:Exprn. ((#=:fun('Z5,fun('Z5,bool)) (fn5:fun(Lvalue,'Z5) (((#lvalue_part_select:fun(list(char),fun(Exprn,fun(Exprn,Lvalue))) a0:list(char)) a1:Exprn) a2:Exprn))) (((((f78:fun(list(char),fun(Exprn,fun(Exprn,fun('Z4,fun('Z4,'Z5))))) a0:list(char)) a1:Exprn) a2:Exprn) (fn4:fun(Exprn,'Z4) a1:Exprn)) (fn4:fun(Exprn,'Z4) a2:Exprn)))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Concatenation,bool),bool) (\a:Concatenation. ((#=:fun('Z5,fun('Z5,bool)) (fn5:fun(Lvalue,'Z5) (#lvalue_concatenation:fun(Concatenation,Lvalue) a:Concatenation))) ((f79:fun(Concatenation,fun('Z2,'Z5)) a:Concatenation) (fn2:fun(Concatenation,'Z2) a:Concatenation)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a:list(char). ((#=:fun('Z5,fun('Z5,bool)) (fn5:fun(Lvalue,'Z5) (#LvalueMeta:fun(list(char),Lvalue) a:list(char)))) (f80:fun(list(char),'Z5) a:list(char)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a:list(char). ((#=:fun('Z8,fun('Z8,bool)) (fn8:fun(Number,'Z8) (#decimal:fun(list(char),Number) a:list(char)))) (f81:fun(list(char),'Z8) a:list(char)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(option(list(char)),bool),bool) (\a0:option(list(char)). (#forall:fun(fun(list(char),bool),bool) (\a1:list(char). ((#=:fun('Z8,fun('Z8,bool)) (fn8:fun(Number,'Z8) ((#based:fun(option(list(char)),fun(list(char),Number)) a0:option(list(char))) a1:list(char)))) ((f82:fun(option(list(char)),fun(list(char),'Z8)) a0:option(list(char))) a1:list(char)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a:list(char). ((#=:fun('Z8,fun('Z8,bool)) (fn8:fun(Number,'Z8) (#NumberMeta:fun(list(char),Number) a:list(char)))) (f83:fun(list(char),'Z8) a:list(char)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(Exprn),bool),bool) (\a:list(Exprn). ((#=:fun('Z2,fun('Z2,bool)) (fn2:fun(Concatenation,'Z2) (#concatenation:fun(list(Exprn),Concatenation) a:list(Exprn)))) ((f84:fun(list(Exprn),fun('Z14,'Z2)) a:list(Exprn)) (fn14:fun(list(Exprn),'Z14) a:list(Exprn))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a:list(char). ((#=:fun('Z2,fun('Z2,bool)) (fn2:fun(Concatenation,'Z2) (#ConcatenationMeta:fun(list(char),Concatenation) a:list(char)))) (f85:fun(list(char),'Z2) a:list(char)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a0:Exprn. (#forall:fun(fun(list(Exprn),bool),bool) (\a1:list(Exprn). ((#=:fun('Z7,fun('Z7,bool)) (fn7:fun(Multiple_concatenation,'Z7) ((#multiple_concatenation:fun(Exprn,fun(list(Exprn),Multiple_concatenation)) a0:Exprn) a1:list(Exprn)))) ((((f86:fun(Exprn,fun(list(Exprn),fun('Z4,fun('Z14,'Z7)))) a0:Exprn) a1:list(Exprn)) (fn4:fun(Exprn,'Z4) a0:Exprn)) (fn14:fun(list(Exprn),'Z14) a1:list(Exprn))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(char),bool),bool) (\a:list(char). ((#=:fun('Z7,fun('Z7,bool)) (fn7:fun(Multiple_concatenation,'Z7) (#Multiple_concatenationMeta:fun(list(char),Multiple_concatenation) a:list(char)))) (f87:fun(list(char),'Z7) a:list(char)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Source_text,bool),bool) (\a:Source_text. ((#=:fun('Z18,fun('Z18,bool)) (fn18:fun(meta,'Z18) (#Meta_Source_text:fun(Source_text,meta) a:Source_text))) ((f88:fun(Source_text,fun('Z11,'Z18)) a:Source_text) (fn11:fun(Source_text,'Z11) a:Source_text)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Module_item,bool),bool) (\a:Module_item. ((#=:fun('Z18,fun('Z18,bool)) (fn18:fun(meta,'Z18) (#Meta_Module_item:fun(Module_item,meta) a:Module_item))) ((f89:fun(Module_item,fun('Z6,'Z18)) a:Module_item) (fn6:fun(Module_item,'Z6) a:Module_item)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Declaration,bool),bool) (\a:Declaration. ((#=:fun('Z18,fun('Z18,bool)) (fn18:fun(meta,'Z18) (#Meta_Declaration:fun(Declaration,meta) a:Declaration))) ((f90:fun(Declaration,fun('Z3,'Z18)) a:Declaration) (fn3:fun(Declaration,'Z3) a:Declaration)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Range,bool),bool) (\a:Range. ((#=:fun('Z18,fun('Z18,bool)) (fn18:fun(meta,'Z18) (#Meta_Range:fun(Range,meta) a:Range))) ((f91:fun(Range,fun('Z10,'Z18)) a:Range) (fn10:fun(Range,'Z10) a:Range)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Statement,bool),bool) (\a:Statement. ((#=:fun('Z18,fun('Z18,bool)) (fn18:fun(meta,'Z18) (#Meta_Statement:fun(Statement,meta) a:Statement))) ((f92:fun(Statement,fun('Z12,'Z18)) a:Statement) (fn12:fun(Statement,'Z12) a:Statement)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Statement_or_null,bool),bool) (\a:Statement_or_null. ((#=:fun('Z18,fun('Z18,bool)) (fn18:fun(meta,'Z18) (#Meta_Statement_or_null:fun(Statement_or_null,meta) a:Statement_or_null))) ((f93:fun(Statement_or_null,fun('Z13,'Z18)) a:Statement_or_null) (fn13:fun(Statement_or_null,'Z13) a:Statement_or_null)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Clock,bool),bool) (\a:Clock. ((#=:fun('Z18,fun('Z18,bool)) (fn18:fun(meta,'Z18) (#Meta_Clock:fun(Clock,meta) a:Clock))) ((f94:fun(Clock,fun('Z1,'Z18)) a:Clock) (fn1:fun(Clock,'Z1) a:Clock)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Case_item,bool),bool) (\a:Case_item. ((#=:fun('Z18,fun('Z18,bool)) (fn18:fun(meta,'Z18) (#Meta_Case_item:fun(Case_item,meta) a:Case_item))) ((f95:fun(Case_item,fun('Z0,'Z18)) a:Case_item) (fn0:fun(Case_item,'Z0) a:Case_item)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a:Exprn. ((#=:fun('Z18,fun('Z18,bool)) (fn18:fun(meta,'Z18) (#Meta_Expression:fun(Exprn,meta) a:Exprn))) ((f96:fun(Exprn,fun('Z4,'Z18)) a:Exprn) (fn4:fun(Exprn,'Z4) a:Exprn)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Primary,bool),bool) (\a:Primary. ((#=:fun('Z18,fun('Z18,bool)) (fn18:fun(meta,'Z18) (#Meta_Primary:fun(Primary,meta) a:Primary))) ((f97:fun(Primary,fun('Z9,'Z18)) a:Primary) (fn9:fun(Primary,'Z9) a:Primary)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Lvalue,bool),bool) (\a:Lvalue. ((#=:fun('Z18,fun('Z18,bool)) (fn18:fun(meta,'Z18) (#Meta_Lvalue:fun(Lvalue,meta) a:Lvalue))) ((f98:fun(Lvalue,fun('Z5,'Z18)) a:Lvalue) (fn5:fun(Lvalue,'Z5) a:Lvalue)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Number,bool),bool) (\a:Number. ((#=:fun('Z18,fun('Z18,bool)) (fn18:fun(meta,'Z18) (#Meta_Number:fun(Number,meta) a:Number))) ((f99:fun(Number,fun('Z8,'Z18)) a:Number) (fn8:fun(Number,'Z8) a:Number)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Concatenation,bool),bool) (\a:Concatenation. ((#=:fun('Z18,fun('Z18,bool)) (fn18:fun(meta,'Z18) (#Meta_Concatenation:fun(Concatenation,meta) a:Concatenation))) ((f100:fun(Concatenation,fun('Z2,'Z18)) a:Concatenation) (fn2:fun(Concatenation,'Z2) a:Concatenation)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Multiple_concatenation,bool),bool) (\a:Multiple_concatenation. ((#=:fun('Z18,fun('Z18,bool)) (fn18:fun(meta,'Z18) (#Meta_Multiple_concatenation:fun(Multiple_concatenation,meta) a:Multiple_concatenation))) ((f101:fun(Multiple_concatenation,fun('Z7,'Z18)) a:Multiple_concatenation) (fn7:fun(Multiple_concatenation,'Z7) a:Multiple_concatenation)))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('Z14,fun('Z14,bool)) (fn14:fun(list(Exprn),'Z14) #NIL:list(Exprn))) f102:'Z14)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Exprn,bool),bool) (\a0:Exprn. (#forall:fun(fun(list(Exprn),bool),bool) (\a1:list(Exprn). ((#=:fun('Z14,fun('Z14,bool)) (fn14:fun(list(Exprn),'Z14) ((#CONS:fun(Exprn,fun(list(Exprn),list(Exprn))) a0:Exprn) a1:list(Exprn)))) ((((f103:fun(Exprn,fun(list(Exprn),fun('Z4,fun('Z14,'Z14)))) a0:Exprn) a1:list(Exprn)) (fn4:fun(Exprn,'Z4) a0:Exprn)) (fn14:fun(list(Exprn),'Z14) a1:list(Exprn))))))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('Z15,fun('Z15,bool)) (fn15:fun(list(Statement),'Z15) #NIL:list(Statement))) f104:'Z15)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Statement,bool),bool) (\a0:Statement. (#forall:fun(fun(list(Statement),bool),bool) (\a1:list(Statement). ((#=:fun('Z15,fun('Z15,bool)) (fn15:fun(list(Statement),'Z15) ((#CONS:fun(Statement,fun(list(Statement),list(Statement))) a0:Statement) a1:list(Statement)))) ((((f105:fun(Statement,fun(list(Statement),fun('Z12,fun('Z15,'Z15)))) a0:Statement) a1:list(Statement)) (fn12:fun(Statement,'Z12) a0:Statement)) (fn15:fun(list(Statement),'Z15) a1:list(Statement))))))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('Z16,fun('Z16,bool)) (fn16:fun(list(Case_item),'Z16) #NIL:list(Case_item))) f106:'Z16)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Case_item,bool),bool) (\a0:Case_item. (#forall:fun(fun(list(Case_item),bool),bool) (\a1:list(Case_item). ((#=:fun('Z16,fun('Z16,bool)) (fn16:fun(list(Case_item),'Z16) ((#CONS:fun(Case_item,fun(list(Case_item),list(Case_item))) a0:Case_item) a1:list(Case_item)))) ((((f107:fun(Case_item,fun(list(Case_item),fun('Z0,fun('Z16,'Z16)))) a0:Case_item) a1:list(Case_item)) (fn0:fun(Case_item,'Z0) a0:Case_item)) (fn16:fun(list(Case_item),'Z16) a1:list(Case_item))))))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('Z19,fun('Z19,bool)) (fn19:fun(option(Statement_or_null),'Z19) #NONE:option(Statement_or_null))) f108:'Z19)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Statement_or_null,bool),bool) (\a:Statement_or_null. ((#=:fun('Z19,fun('Z19,bool)) (fn19:fun(option(Statement_or_null),'Z19) (#SOME:fun(Statement_or_null,option(Statement_or_null)) a:Statement_or_null))) ((f109:fun(Statement_or_null,fun('Z13,'Z19)) a:Statement_or_null) (fn13:fun(Statement_or_null,'Z13) a:Statement_or_null)))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('Z20,fun('Z20,bool)) (fn20:fun(option(Range),'Z20) #NONE:option(Range))) f110:'Z20)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(Range,bool),bool) (\a:Range. ((#=:fun('Z20,fun('Z20,bool)) (fn20:fun(option(Range),'Z20) (#SOME:fun(Range,option(Range)) a:Range))) ((f111:fun(Range,fun('Z10,'Z20)) a:Range) (fn10:fun(Range,'Z10) a:Range)))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('Z17,fun('Z17,bool)) (fn17:fun(list(Module_item),'Z17) #NIL:list(Module_item))) f112:'Z17)) (#forall:fun(fun(Module_item,bool),bool) (\a0:Module_item. (#forall:fun(fun(list(Module_item),bool),bool) (\a1:list(Module_item). ((#=:fun('Z17,fun('Z17,bool)) (fn17:fun(list(Module_item),'Z17) ((#CONS:fun(Module_item,fun(list(Module_item),list(Module_item))) a0:Module_item) a1:list(Module_item)))) ((((f113:fun(Module_item,fun(list(Module_item),fun('Z6,fun('Z17,'Z17)))) a0:Module_item) a1:list(Module_item)) (fn6:fun(Module_item,'Z6) a0:Module_item)) (fn17:fun(list(Module_item),'Z17) a1:list(Module_item)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
      #|types = option_219857/0 option_219856/0 meta/0 list_219858/0 list_219855/0 list_219854/0 list_219853/0 Statement_or_null/0 Statement/0 Source_text/0 Range/0 Primary/0 Number/0 Multiple_concatenation/0 Module_item/0 Lvalue/0 Exprn/0 Declaration/0 Concatenation/0 Clock/0 Case_item/0 valbind_e/0 patrow_e/0 pat_e/0 option_151166/0 option_151165/0 option_151164/0 option_151163/0 option_151162/0 option_151161/0 option_151160/0 mrule_e/0 match_e/0 exprow_e/0 exp_e/0 exbind_e/0 dec_e/0 datbind_e/0 conbind_e/0 atpat_e/0 atexp_e/0 long/1 nonemptylist/1 var/0 strid/0 scon/0 label/0 excon/0 con/0 string/0 M68kInstruction/0 AddressingMode/0 Condition/0 DataOrAddressRegister/0 AddressRegister/0 DataRegister/0 Size/0 zonk/1 prod_128178/1 prod_128176/1 prod_128175/1 pink/1 otherone_128180/1 mutual_128180/1 list_128179/1 list_128177/1 prod_126678/0 prod_126676/0 list_126679/0 list_126677/0 expression/0 command/0 xtree_125386/0 value/0 list_125387/0 list_125385/0 array_125384/0 array/1 xtree_125012/2 simper/2 list_125013/2 xtree/1 list_124863/1 triterm/0 sum_124470/0 list_124471/0 sum_124141/0 list_124142/0 biterm/0 otherone_123682/2 mutual_123682/2 groof/2 otherone/3 mutual/3 ptree/0 option_123376/0 sum_123242/0 etree/0 prod_123125/0 bintree/0 term/0 list_122974/0 TY3/3 TY2/3 TY1/3 T/0 tri/0 valbind/0 rule/0 pat/0 matching/0 exp/0 dec/0 atexp/0 testc/2 testb/2 testa/2 Expression/0 Command/0 Btree/2 List/1 Termlist/2 Term/2 tybit1/1 tybit0/1 finite_prod/2 finite_diff/2 finite_sum/2 cart/2 finite_image/1 int/0 real/0 hreal/0 nadd/0 char/0 list/1 option/1 sum/2 recspace/1 num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = Meta_Multiple_concatenation Meta_Concatenation Meta_Number Meta_Lvalue Meta_Primary Meta_Expression Meta_Case_item Meta_Clock Meta_Statement_or_null Meta_Statement Meta_Range Meta_Declaration Meta_Module_item Meta_Source_text Multiple_concatenationMeta multiple_concatenation ConcatenationMeta concatenation NumberMeta based decimal LvalueMeta lvalue_concatenation lvalue_part_select lvalue_bit_select lvalue PrimaryMeta brackets primary_multiple_concatenation primary_concatenation primary_gen_part_select primary_gen_bit_select primary_part_select primary_bit_select primary_IDENTIFIER primary_number ExpressionMeta primary reducnor reducxnor reducnand reducor reducxor reducand bitnot lognot negative positive conditional logor logand bitor bitxor bitand caseneq caseeq logneq logeq geq gt leq lt rshift lshift minus plus Case_itemMeta default_case_item case_item ClockMeta clock negedge posedge Statement_or_nullMeta null_statement statement StatementMeta seq_block disable forever_loop for_loop repeat_loop while_loop case_statement conditional_statement non_blocking_assignment blocking_assignment clock_statement RangeMeta range DeclarationMeta output_declaration input_declaration net_declaration reg_declaration Module_itemMeta assign always initial declaration Source_textMeta module _430504 _430503 _430502 _430468 _430434 _430400 _430374 _430373 _430372 _430371 _430345 _219972 _219971 _219970 _219969 _219968 _219967 _219966 _219965 _219964 _219963 _219962 _219961 _219960 _219959 _219958 _219957 _219956 _219955 _219954 _219953 _219952 _219951 _219950 _219949 _219948 _219947 _219946 _219945 _219944 _219943 _219942 _219941 _219940 _219939 _219938 _219937 _219936 _219935 _219934 _219933 _219932 _219931 _219930 _219929 _219928 _219927 _219926 _219925 _219924 _219923 _219922 _219921 _219920 _219919 _219918 _219917 _219916 _219915 _219914 _219913 _219912 _219911 _219910 _219909 _219908 _219907 _219906 _219905 _219904 _219903 _219902 _219901 _219900 _219899 _219898 _219897 _219896 _219895 _219894 _219893 _219892 _219891 _219890 _219889 _219888 _219887 _219886 _219885 _219884 _219883 _219882 _219881 _219880 _219879 _219878 _219877 _219876 _219875 _219874 _219873 _219872 _219871 _219870 _219869 _219868 _219867 _219866 _219865 _219864 _219863 _219862 _219861 _219860 _219859 _dest_option_219857 _mk_option_219857 _dest_option_219856 _mk_option_219856 _dest_meta _mk_meta _dest_list_219858 _mk_list_219858 _dest_list_219855 _mk_list_219855 _dest_list_219854 _mk_list_219854 _dest_list_219853 _mk_list_219853 _dest_Statement_or_null _mk_Statement_or_null _dest_Statement _mk_Statement _dest_Source_text _mk_Source_text _dest_Range _mk_Range _dest_Primary _mk_Primary _dest_Number _mk_Number _dest_Multiple_concatenation _mk_Multiple_concatenation _dest_Module_item _mk_Module_item _dest_Lvalue _mk_Lvalue _dest_Exprn _mk_Exprn _dest_Declaration _mk_Declaration _dest_Concatenation _mk_Concatenation _dest_Clock _mk_Clock _dest_Case_item _mk_Case_item RECvalbind_e PLAINvalbind_e SEQdec_e EMPTYdec_e OPENdec_e LOCALdec_e EXCEPTdec_e ABSTYPEdec_e DATATYPEdec_e VALdec_e MRULE_e MATCH_e FNexp_e RAISEexp_e HANDLEexp_e APPexp_e ATEXPexp_e EXPROW_e PARatexp_e LETatexp_e RECORDatexp_e EXCONatexp_e CONatexp_e VARatexp_e SCONatexp_e EXBIND2_e EXBIND1_e DATBIND_e CONBIND_e LAYEREDpat_e EXCONpat_e CONpat_e ATPATpat_e PATROW_e DOTDOTDOT_e PARatpat_e RECORDatpat_e EXCONatpat_e CONatpat_e VARatpat_e SCONatpat_e WILDCARDatpat_e _215836 _215811 _215786 _215785 _215760 _215759 _215734 _215709 _215684 _215683 _151222 _151221 _151220 _151219 _151218 _151217 _151216 _151215 _151214 _151213 _151212 _151211 _151210 _151209 _151208 _151207 _151206 _151205 _151204 _151203 _151202 _151201 _151200 _151199 _151198 _151197 _151196 _151195 _151194 _151193 _151192 _151191 _151190 _151189 _151188 _151187 _151186 _151185 _151184 _151183 _151182 _151181 _151180 _151179 _151178 _151177 _151176 _151175 _151174 _151173 _151172 _151171 _151170 _151169 _151168 _151167 _dest_valbind_e _mk_valbind_e _dest_patrow_e _mk_patrow_e _dest_pat_e _mk_pat_e _dest_option_151166 _mk_option_151166 _dest_option_151165 _mk_option_151165 _dest_option_151164 _mk_option_151164 _dest_option_151163 _mk_option_151163 _dest_option_151162 _mk_option_151162 _dest_option_151161 _mk_option_151161 _dest_option_151160 _mk_option_151160 _dest_mrule_e _mk_mrule_e _dest_match_e _mk_match_e _dest_exprow_e _mk_exprow_e _dest_exp_e _mk_exp_e _dest_exbind_e _mk_exbind_e _dest_dec_e _mk_dec_e _dest_datbind_e _mk_datbind_e _dest_conbind_e _mk_conbind_e _dest_atpat_e _mk_atpat_e _dest_atexp_e _mk_atexp_e QUALIFIED BASE _151119 _151118 _dest_long _mk_long Head_and_tail _151098 _dest_nonemptylist _mk_nonemptylist LABEL EXCON SCSTR SCINT CON VAR STRID _150147 _150146 _150145 _150144 _150143 _150142 _150141 _dest_var _mk_var _dest_strid _mk_strid _dest_scon _mk_scon _dest_label _mk_label _dest_excon _mk_excon _dest_con _mk_con CONS_STRING EMPTY_STRING _150109 _150108 _dest_string _mk_string UNLK TST TRAPV TRAP TAS SWAP SUBX SUBQ SUBI SUBA SUB STOP Scc SF ST SBCD RTS RTR RTE ROXRW ROXR ROXLW ROXL RORW ROR ROLW ROL RESET PEA ORItoSR ORItoCCR ORI OR NOT NOP NEGX NEG NBCD MULU MULS MOVEQ MOVEP MOVEMfrom MOVEMto MOVEA MOVEfromUSP MOVEtoUSP MOVEfromSR MOVEtoSR MOVEtoCCR MOVE LSRW LSR LSLW LSL LINK LEA JSR JMP ILLEGAL EXT EXG EORItoSR EORItoCCR EORI EOR DIVU DIVS DBcc DBF DBT CMPM CMPI CMPA CMP CLR CHK BSR BRA BSET BCLR BCHG BTST Bcc ASRW ASR ASLW ASL ANDItoSR ANDItoCCR ANDI AND ADDX ADDQ ADDI ADDA ADD ABCD _133809 _133808 _133807 _133806 _133805 _133804 _133803 _133802 _133801 _133800 _133799 _133798 _133797 _133796 _133795 _133794 _133793 _133792 _133791 _133790 _133789 _133788 _133787 _133786 _133785 _133784 _133783 _133782 _133781 _133780 _133779 _133778 _133777 _133776 _133775 _133774 _133773 _133772 _133771 _133770 _133769 _133768 _133767 _133766 _133765 _133764 _133763 _133762 _133761 _133760 _133759 _133758 _133757 _133756 _133755 _133754 _133753 _133752 _133751 _133750 _133749 _133748 _133747 _133746 _133745 _133744 _133743 _133742 _133741 _133740 _133739 _133738 _133737 _133736 _133735 _133734 _133733 _133732 _133731 _133730 _133729 _133728 _133727 _133726 _133725 _133724 _133723 _133722 _133721 _133720 _133719 _133718 _133717 _133716 _133715 _133714 _133713 _133712 _dest_M68kInstruction _mk_M68kInstruction pcindex pcdisp absolute indirectindex indirectdisp predec postinc indirect direct immediate _133410 _133409 _133408 _133407 _133406 _133405 _133404 _133403 _133402 _133401 _dest_AddressingMode _mk_AddressingMode Le Gt Lt Ge Mi Pl Vs Vc Eq Ne Cs Cc Ls Hi _132995 _132994 _132993 _132992 _132991 _132990 _132989 _132988 _132987 _132986 _132985 _132984 _132983 _132982 _dest_Condition _mk_Condition address data _132948 _132947 _dest_DataOrAddressRegister _mk_DataOrAddressRegister RegA7 RegA6 RegA5 RegA4 RegA3 RegA2 RegA1 RegA0 _132784 _132783 _132782 _132781 _132780 _132779 _132778 _132777 _dest_AddressRegister _mk_AddressRegister RegD7 RegD6 RegD5 RegD4 RegD3 RegD2 RegD1 RegD0 _132614 _132613 _132612 _132611 _132610 _132609 _132608 _132607 _dest_DataRegister _mk_DataRegister Long Word Byte _132564 _132563 _132562 _dest_Size _mk_Size Rain Purple Floyd Honk Tonk Stonk _132333 _132317 _132300 _132278 _132262 _132240 _128197 _128196 _128195 _128194 _128193 _128192 _128191 _128190 _128189 _128188 _128187 _128186 _128185 _128184 _128183 _128182 _128181 _dest_zonk _mk_zonk _dest_prod_128178 _mk_prod_128178 _dest_prod_128176 _mk_prod_128176 _dest_prod_128175 _mk_prod_128175 _dest_pink _mk_pink _dest_otherone_128180 _mk_otherone_128180 _dest_mutual_128180 _mk_mutual_128180 _dest_list_128179 _mk_list_128179 _dest_list_128177 _mk_list_128177 Valof Plus Numeral Sequence Assignment _128038 _128024 _128005 _127992 _126690 _126689 _126688 _126687 _126686 _126685 _126684 _126683 _126682 _126681 _126680 _dest_prod_126678 _mk_prod_126678 _dest_prod_126676 _mk_prod_126676 _dest_list_126679 _mk_list_126679 _dest_list_126677 _mk_list_126677 _dest_expression _mk_expression _dest_command _mk_command Array_of Tree_of List_of Boolean Integer _126595 _126583 _126582 _126564 _126529 _125399 _125398 _125397 _125396 _125395 _125394 _125393 _125392 _125391 _125390 _125389 _125388 _dest_xtree_125386 _mk_xtree_125386 _dest_value _mk_value _dest_list_125387 _mk_list_125387 _dest_list_125385 _mk_list_125385 _dest_array_125384 _mk_array_125384 Array _125364 _dest_array _mk_array Bough Leaves _125319 _125286 _125019 _125018 _125017 _125016 _125015 _125014 _dest_xtree_125012 _mk_xtree_125012 _dest_simper _mk_simper _dest_list_125013 _mk_list_125013 Branchx Leafx _124981 _124867 _124866 _124865 _124864 _dest_xtree _mk_xtree _dest_list_124863 _mk_list_124863 Fun1 Fun2 Var0 _124808 _124797 _124796 _124795 _124478 _124477 _124476 _124475 _124474 _124473 _124472 _dest_triterm _mk_triterm _dest_sum_124470 _mk_sum_124470 _dest_list_124471 _mk_list_124471 Fnapp Variab _124425 _124414 _124413 _124148 _124147 _124146 _124145 _124144 _124143 _dest_sum_124141 _mk_sum_124141 _dest_list_124142 _mk_list_124142 _dest_biterm _mk_biterm Wobble Wibble Wu _124072 _123689 _123688 _123687 _123686 _123685 _123684 _123683 _dest_otherone_123682 _mk_otherone_123682 _dest_mutual_123682 _mk_mutual_123682 _dest_groof _mk_groof Expectations Great Friend Mutual _123480 _123479 _123478 _123477 _dest_otherone _mk_otherone _dest_mutual _mk_mutual Only _123456 _123379 _123378 _123377 _dest_ptree _mk_ptree _dest_option_123376 _mk_option_123376 Nonterminal Terminal _123349 _123246 _123245 _123244 _123243 _dest_sum_123242 _mk_sum_123242 _dest_etree _mk_etree Branchb Leafb _123213 _123128 _123127 _123126 _dest_prod_123125 _mk_prod_123125 _dest_bintree _mk_bintree Fni Vari _123094 _122978 _122977 _122976 _122975 _dest_term _mk_term _dest_list_122974 _mk_list_122974 And__ Believes__ SharedSecret__ Sends__ NeverMalFromSelf__ Recognizes__ Received__ Possesses__ Conveyed__ PublicKey__ PrivateKey__ Trustworthy__ Fresh__ NoS__ Pair__ App__ Tp__ Tk__ Tf__ Td__ Ta__ Fk__ NoF__ _120646 _120645 _120644 _120643 _120642 _120641 _120640 _120639 _120638 _120637 _120636 _120635 _120634 _120633 _120632 _120631 _120630 _120629 _120628 _120627 _120626 _120625 _120624 _dest_TY3 _mk_TY3 _dest_TY2 _mk_TY2 _dest_TY1 _mk_TY1 X34 X33 X32 X31 X30 X29 X28 X27 X26 X25 X24 X23 X22 X21 X20 X19 X18 X17 X16 X15 X14 X13 X12 X11 X10 X9 X8 X7 X6 X5 X4 X3 X2 X1 _118628 _118627 _118626 _118625 _118624 _118623 _118622 _118621 _118620 _118619 _118618 _118617 _118616 _118615 _118614 _118613 _118612 _118611 _118610 _118609 _118608 _118607 _118606 _118605 _118604 _118603 _118602 _118601 _118600 _118599 _118598 _118597 _118596 _118595 _dest_T _mk_T THREE TWO ONE _118552 _118551 _118550 _dest_tri _mk_tri Varpat Wild Rec Multi Single Decs Local Val Rule Matches Match1 Exp3 Exp2 Exp1 Let Varb _114984 _114983 _114982 _114981 _114980 _114979 _114978 _114977 _114976 _114975 _114974 _114973 _114972 _114971 _114970 _114969 _dest_valbind _mk_valbind _dest_rule _mk_rule _dest_pat _mk_pat _dest_matching _mk_matching _dest_exp _mk_exp _dest_dec _mk_dec _dest_atexp _mk_atexp connection contentb cons_testa empty_testa _114701 _114700 _114699 _114698 _dest_testc _mk_testc _dest_testb _mk_testb _dest_testa _mk_testa Product Summ Variable Constant Do While Ite If Assign _114177 _114176 _114175 _114174 _114173 _114172 _114171 _114170 _114169 _dest_Expression _mk_Expression _dest_Command _mk_Command Node Leaf _114121 _114120 _dest_Btree _mk_Btree Cons Nil _114082 _114081 _dest_List _mk_List Consp Empty App Var _113913 _113912 _113911 _113910 _dest_Termlist _mk_Termlist _dest_Term _mk_Term superadmissible tailadmissible admissible CASEWISE PCROSS vector mktybit1 _100531 _dest_tybit1 _mk_tybit1 mktybit0 _100512 _dest_tybit0 _mk_tybit0 dest_finite_prod mk_finite_prod dest_finite_diff mk_finite_diff sndcart fstcart pastecart dest_finite_sum mk_finite_sum lambda $ dest_cart mk_cart dest_finite_image finite_index dimindex polynomial_function sum nsum isum product iproduct nproduct iterato iterate support monoidal neutral .. has_sup has_inf inf sup COUNTABLE >_c >=_c =_c <_c <=_c ARBITRARY INTERSECTION_OF UNION_OF pairwise list_of_set set_of_list disjoint_union product_map cartesian_product RESTRICTION EXTENSIONAL ARB CROSS HAS_SIZE CARD ITSET FINREC REST CHOICE BIJ SURJ INJ IMAGE INFINITE FINITE SING DISJOINT PSUBSET SUBSET DELETE DIFF INTERS INTER UNIONS UNION UNIV INSERT EMPTY SETSPEC GSPEC IN real_zpow prime num_lcm num_gcd num_coprime num_mod num_divides num_of_int int_lcm int_gcd int_coprime int_mod int_divides real_mod == rem div int_pow int_min int_max int_sgn int_abs int_mul int_sub int_add int_neg int_of_num int_gt int_ge int_lt int_le real_of_int int_of_real integer DECIMAL sqrt real_sgn real_min real_max real_div real_pow real_abs real_gt real_ge real_lt real_sub real_inv real_le real_mul real_add real_neg real_of_num dest_real mk_real treal_eq treal_inv treal_le treal_mul treal_add treal_neg treal_of_num hreal_inv hreal_le hreal_mul hreal_add hreal_of_num dest_hreal mk_hreal nadd_inv nadd_rinv nadd_mul nadd_add nadd_le nadd_of_num nadd_eq dest_nadd mk_nadd is_nadd dist ASCII _22943 _dest_char _mk_char list_of_seq PAIRWISE ALLPAIRS ZIP ITLIST2 ASSOC FILTER EL MAP2 ALL2 MEM ITLIST EX ALL NULL REPLICATE BUTLAST LAST MAP LENGTH REVERSE APPEND TL HD ISO CONS NIL _dest_list _mk_list SOME NONE _dest_option _mk_option OUTR OUTL INR INL _dest_sum _mk_sum FNIL FCONS CONSTR BOTTOM _dest_rec _mk_rec ZRECSPACE ZBOT ZCONSTR INJP INJF INJA INJN NUMRIGHT NUMLEFT NUMSUM NUMSND NUMFST NUMPAIR MEASURE WF minimal MOD DIV FACT - ODD EVEN MIN MAX > >= < <= EXP * + PRE BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 1261
      #|Warning: inventing type variables
      #|counter_tyvar = zz_counter:'?1
      #|counter_genvar = _442013:bool
      #|
    ),
  )
}

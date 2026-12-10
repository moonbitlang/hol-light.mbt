// Load-fidelity test for wf.ml: replays tools/ocaml_ref/wf_ref.ml
// (keep in sync; refresh with tools/ocaml_ref/refresh_ref.py).

///|
using @testkit {stm, sthm}

///|
test "wf matches wf.ml" {
  let log = @testkit.Log::new()
  log.capture_reports()
  for
    th in [
      "simp", "theorems", "ind_defs", "class", "trivia", "canon", "meson", "firstorder",
      "metis", "thecops", "quot", "impconv", "pair", "compute", "nums", "recursion",
      "arith", "wf",
    ] {
    log.show_theory_output(th)
  }
  log.show_theory_trace("wf")
  log.capture_stdout()
  // BEGIN generated theorem list
  log.attempt("WF", () => sthm(@wf.thm("WF")))
  log.attempt("WF_EQ", () => sthm(@wf.thm("WF_EQ")))
  log.attempt("WF_IND", () => sthm(@wf.thm("WF_IND")))
  log.attempt("WF_DCHAIN", () => sthm(@wf.thm("WF_DCHAIN")))
  log.attempt("WF_DHAIN_TRANSITIVE", () => sthm(@wf.thm("WF_DHAIN_TRANSITIVE")))
  log.attempt("WF_UREC", () => sthm(@wf.thm("WF_UREC")))
  log.attempt("WF_UREC_WF", () => sthm(@wf.thm("WF_UREC_WF")))
  log.attempt("WF_REC_INVARIANT", () => sthm(@wf.thm("WF_REC_INVARIANT")))
  log.attempt("WF_REC", () => sthm(@wf.thm("WF_REC")))
  log.attempt("WF_REC_WF", () => sthm(@wf.thm("WF_REC_WF")))
  log.attempt("WF_EREC", () => sthm(@wf.thm("WF_EREC")))
  log.attempt("WF_REC_EXISTS", () => sthm(@wf.thm("WF_REC_EXISTS")))
  log.attempt("WF_SUBSET", () => sthm(@wf.thm("WF_SUBSET")))
  log.attempt("WF_RESTRICT", () => sthm(@wf.thm("WF_RESTRICT")))
  log.attempt("WF_MEASURE_GEN", () => sthm(@wf.thm("WF_MEASURE_GEN")))
  log.attempt("WF_LEX_DEPENDENT", () => sthm(@wf.thm("WF_LEX_DEPENDENT")))
  log.attempt("WF_LEX", () => sthm(@wf.thm("WF_LEX")))
  log.attempt("WF_POINTWISE", () => sthm(@wf.thm("WF_POINTWISE")))
  log.attempt("WF_num", () => sthm(@wf.thm("WF_num")))
  log.attempt("WF_REC_num", () => sthm(@wf.thm("WF_REC_num")))
  log.attempt("MEASURE", () => sthm(@wf.thm("MEASURE")))
  log.attempt("WF_MEASURE", () => sthm(@wf.thm("WF_MEASURE")))
  log.attempt("MEASURE_LE", () => sthm(@wf.thm("MEASURE_LE")))
  log.attempt("WF_ANTISYM", () => sthm(@wf.thm("WF_ANTISYM")))
  log.attempt("WF_REFL", () => sthm(@wf.thm("WF_REFL")))
  log.attempt("WF_FALSE", () => sthm(@wf.thm("WF_FALSE")))
  log.attempt("MINIMAL_BAD_SEQUENCE", () => {
    sthm(@wf.thm("MINIMAL_BAD_SEQUENCE"))
  })
  log.attempt("WF_REC_TAIL", () => sthm(@wf.thm("WF_REC_TAIL")))
  log.attempt("WF_REC_TAIL_GENERAL", () => sthm(@wf.thm("WF_REC_TAIL_GENERAL")))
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
    log.contents(),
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
      #|wf quotations (110):
      #|  (WF : ((A, A) -> Bool) -> Bool)((op_lt_lt : (A, A) -> Bool)) == (\226\136\128 P : (A) -> Bool, (\226\136\131 x : A, P(x)) \226\134\146 (\226\136\131 x : A, P(x) && (\226\136\128 y : A, op_lt_lt(y, x) \226\134\146 !P(y))))
      #|  WF((op_lt_lt : (A, A) -> Bool)) == (\226\136\128 P : (A) -> Bool, (\226\136\131 x : A, P(x)) == (\226\136\131 x : A, P(x) && (\226\136\128 y : A, op_lt_lt(y, x) \226\134\146 !P(y))))
      #|  (x : A) => !(P : (A) -> Bool)(x)
      #|  WF((op_lt_lt : (A, A) -> Bool)) == (\226\136\128 P : (A) -> Bool, (\226\136\128 x : A, (\226\136\128 y : A, op_lt_lt(y, x) \226\134\146 P(y)) \226\134\146 P(x)) \226\134\146 (\226\136\128 x : A, P(x)))
      #|  (y : A) => \226\136\131 n : Num, y == (s : (Num) -> A)(n)
      #|  \226\136\128 n : Num, (P : (A) -> Bool)((s : (Num) -> A)(n)) && (op_lt_lt : (A, A) -> Bool)(s(SUC(n)), s(n))
      #|  (s : (Num) -> A)
      #|  (s : (Num) -> A)(0) == (a : A) && (\226\136\128 n : Num, s(SUC(n)) == (f : (A) -> A)(s(n)))
      #|  (f : (A) -> A)
      #|  \226\136\128 x : A, \226\136\131 y : A, (P : (A) -> Bool)(x) \226\134\146 P(y) && (op_lt_lt : (A, A) -> Bool)(y, x)
      #|  (a : A)
      #|  ((a : Bool) == !(b : Bool)) == (!a == b)
      #|  WF((op_lt_lt : (A, A) -> Bool)) == !(\226\136\131 s : (Num) -> A, \226\136\128 n : Num, op_lt_lt(s(SUC(n)), s(n)))
      #|  (s : (Num) -> A)
      #|  \226\136\128 `<<` : (A, A) -> Bool, (\226\136\128 x : A, \226\136\128 y : A, \226\136\128 z : A, `<<`(x, y) && `<<`(y, z) \226\134\146 `<<`(x, z)) \226\134\146 WF(`<<`) == !(\226\136\131 s : (Num) -> A, \226\136\128 i : Num, \226\136\128 j : Num, i < j \226\134\146 `<<`(s(j), s(i)))
      #|  WF((op_lt_lt : (A, A) -> Bool)) \226\134\146 (\226\136\128 H : ((A) -> B, A) -> B, (\226\136\128 f : (A) -> B, \226\136\128 g : (A) -> B, \226\136\128 x : A, (\226\136\128 z : A, op_lt_lt(z, x) \226\134\146 f(z) == g(z)) \226\134\146 H(f, x) == H(g, x)) \226\134\146 (\226\136\128 f : (A) -> B, \226\136\128 g : (A) -> B, (\226\136\128 x : A, f(x) == H(f, x)) && (\226\136\128 x : A, g(x) == H(g, x)) \226\134\146 f == g))
      #|  (x : A) => true
      #|  (P : (A) -> Bool)
      #|  (f : (A) -> Bool) => (x : A) => (P : (A) -> Bool)(x) || (\226\136\128 z : A, (op_lt_lt : (A, A) -> Bool)(z, x) \226\134\146 f(z))
      #|  (\226\136\128 H : ((A) -> Bool, A) -> Bool, (\226\136\128 f : (A) -> Bool, \226\136\128 g : (A) -> Bool, \226\136\128 x : A, (\226\136\128 z : A, (op_lt_lt : (A, A) -> Bool)(z, x) \226\134\146 f(z) == g(z)) \226\134\146 H(f, x) == H(g, x)) \226\134\146 (\226\136\128 f : (A) -> Bool, \226\136\128 g : (A) -> Bool, (\226\136\128 x : A, f(x) == H(f, x)) && (\226\136\128 x : A, g(x) == H(g, x)) \226\134\146 f == g)) \226\134\146 WF(op_lt_lt)
      #|  \226\136\128 f : (A) -> B, \226\136\128 x : A, (\226\136\128 z : A, (op_lt_lt : (A, A) -> Bool)(z, x) \226\134\146 (R : (A, B) -> Bool)(z, f(z))) \226\134\146 R(x, (H : ((A) -> B, A) -> B)(f, x))
      #|  \226\136\128 x : A, \226\136\128 y : B, (R : (A, B) -> Bool)(x, y) \226\134\146 (S : (A, B) -> Bool)(x, y)
      #|  \226\136\128 x : A, existsunique((y : B) => (R : (A, B) -> Bool)(x, y))
      #|  (R : (A, B) -> Bool)
      #|  WF((op_lt_lt : (A, A) -> Bool)) \226\134\146 (\226\136\128 H : ((A) -> B, A) -> B, \226\136\128 S : (A, B) -> Bool, (\226\136\128 f : (A) -> B, \226\136\128 g : (A) -> B, \226\136\128 x : A, (\226\136\128 z : A, op_lt_lt(z, x) \226\134\146 f(z) == g(z) && S(z, f(z))) \226\134\146 H(f, x) == H(g, x) && S(x, H(f, x))) \226\134\146 (\226\136\131 f : (A) -> B, \226\136\128 x : A, f(x) == H(f, x)))
      #|  (x : A) => (y : B) => true
      #|  WF((op_lt_lt : (A, A) -> Bool)) \226\134\146 (\226\136\128 H : ((A) -> B, A) -> B, (\226\136\128 f : (A) -> B, \226\136\128 g : (A) -> B, \226\136\128 x : A, (\226\136\128 z : A, op_lt_lt(z, x) \226\134\146 f(z) == g(z)) \226\134\146 H(f, x) == H(g, x)) \226\134\146 (\226\136\131 f : (A) -> B, \226\136\128 x : A, f(x) == H(f, x)))
      #|  (n : Num) => \226\136\131 i : Num, n == (f : (A) -> Num)((x : (Num) -> A)(i))
      #|  select((m : Num) => (op_lt_lt : (A, A) -> Bool)((x : (Num) -> A)(m), x((n : Num))))
      #|  \226\136\128 n : Num, \226\136\131 k : Num, (f : (A) -> Num)((x : (Num) -> A)(k)) < f(x(n))
      #|  \226\136\128 n : Num, \226\136\131 p : Num, (x : (Num) -> A)(n) == x(p)
      #|  (x : (Num) -> A)((n : Num))
      #|  (n : Num)
      #|  (f : (A) -> Num)
      #|  (p : Num)
      #|  (f : (A) -> Num) => (y : A) => if (\226\136\131 p : Num, y == (x : (Num) -> A)(p)) { SUC(f(x(select((m : Num) => (op_lt_lt : (A, A) -> Bool)(x(m), y))))) } else { 0 }
      #|  \226\136\128 n : Num, (op_lt_lt : (A, A) -> Bool)((x : (Num) -> A)(select((m : Num) => op_lt_lt(x(m), x(n)))), x(n))
      #|  (x : (Num) -> A)
      #|  (\226\136\128 H : ((A) -> Num, A) -> Num, (\226\136\128 f : (A) -> Num, \226\136\128 g : (A) -> Num, \226\136\128 x : A, (\226\136\128 z : A, (op_lt_lt : (A, A) -> Bool)(z, x) \226\134\146 f(z) == g(z)) \226\134\146 H(f, x) == H(g, x)) \226\134\146 (\226\136\131 f : (A) -> Num, \226\136\128 x : A, f(x) == H(f, x))) \226\134\146 WF(op_lt_lt)
      #|  WF((op_lt_lt : (A, A) -> Bool)) \226\134\146 (\226\136\128 H : ((A) -> B, A) -> B, (\226\136\128 f : (A) -> B, \226\136\128 g : (A) -> B, \226\136\128 x : A, (\226\136\128 z : A, op_lt_lt(z, x) \226\134\146 f(z) == g(z)) \226\134\146 H(f, x) == H(g, x)) \226\134\146 existsunique((f : (A) -> B) => \226\136\128 x : A, f(x) == H(f, x)))
      #|  (f : (A) -> B)
      #|  \226\136\131 f : (A) -> B, \226\136\128 x : A, f(x) == select((y : B) => (P : ((A) -> B, A, B) -> Bool)(f, x, y))
      #|  WF((op_lt_lt : (A, A) -> Bool)) \226\134\146 (\226\136\128 P : ((A) -> B, A, B) -> Bool, (\226\136\128 f : (A) -> B, \226\136\128 g : (A) -> B, \226\136\128 x : A, \226\136\128 y : B, (\226\136\128 z : A, op_lt_lt(z, x) \226\134\146 f(z) == g(z)) \226\134\146 P(f, x, y) == P(g, x, y)) && (\226\136\128 f : (A) -> B, \226\136\128 x : A, (\226\136\128 z : A, op_lt_lt(z, x) \226\134\146 P(f, z, f(z))) \226\134\146 (\226\136\131 y : B, P(f, x, y))) \226\134\146 (\226\136\131 f : (A) -> B, \226\136\128 x : A, P(f, x, f(x))))
      #|  \226\136\128 x : A, \226\136\128 y : A, (op_lt_lt : (A, A) -> Bool)(x, y) \226\134\146 (op_lt_lt_lt : (A, A) -> Bool)(x, y)
      #|  \226\136\128 `<<` : (A, A) -> Bool, \226\136\128 `<<<` : (A, A) -> Bool, (\226\136\128 x : A, \226\136\128 y : A, `<<`(x, y) \226\134\146 `<<<`(x, y)) && WF(`<<<`) \226\134\146 WF(`<<`)
      #|  \226\136\128 `<<` : (A, A) -> Bool, \226\136\128 P : (A) -> Bool, WF(`<<`) \226\134\146 WF((x : A) => (y : A) => P(x) && P(y) && `<<`(x, y))
      #|  \226\136\128 x : A, (\226\136\128 y : A, (op_lt_lt : (B, B) -> Bool)((m : (A) -> B)(y), m(x)) \226\134\146 (P : (A) -> Bool)(y)) \226\134\146 P(x)
      #|  (y : B) => \226\136\128 x : A, (m : (A) -> B)(x) == y \226\134\146 (P : (A) -> Bool)(x)
      #|  \226\136\128 `<<` : (B, B) -> Bool, \226\136\128 m : (A) -> B, WF(`<<`) \226\134\146 WF((x : A) => (x' : A) => `<<`(m(x), m(x')))
      #|  ((a : A), (b : B))
      #|  (b : B)
      #|  (b1 : B)
      #|  (b : B) => (P : ((A, B)) -> Bool)(((a : A), b))
      #|  (a : A)
      #|  (b1 : B)
      #|  (a : A)
      #|  (b0 : B)
      #|  (a0 : A)
      #|  (a : A) => \226\136\131 b : B, (P : ((A, B)) -> Bool)((a, b))
      #|  (b0 : B)
      #|  (a0 : A)
      #|  (P : ((A, B)) -> Bool)
      #|  \226\136\128 R : (A, A) -> Bool, \226\136\128 S : (A, B, B) -> Bool, WF(R) && (\226\136\128 a : A, WF(S(a))) \226\134\146 WF(fn { (r1, s1) => fn { (r2, s2) => R(r1, r2) || r1 == r2 && S(r1, s1, s2) } })
      #|  \226\136\128 R : (A, A) -> Bool, \226\136\128 S : (B, B) -> Bool, WF(R) && WF(S) \226\134\146 WF(fn { (r1, s1) => fn { (r2, s2) => R(r1, r2) || r1 == r2 && S(s1, s2) } })
      #|  fn { (x1, y1) => fn { (x2, y2) => (op_lt_lt : (A, A) -> Bool)(x1, x2) || x1 == x2 && (op_lt_lt_lt : (B, B) -> Bool)(y1, y2) } }
      #|  WF((op_lt_lt : (A, A) -> Bool)) && WF((op_lt_lt_lt : (B, B) -> Bool)) \226\134\146 WF(fn { (x1, y1) => fn { (x2, y2) => op_lt_lt(x1, x2) && op_lt_lt_lt(y1, y2) } })
      #|  WF(op_lt)
      #|  \226\136\128 H : ((Num) -> A, Num) -> A, (\226\136\128 f : (Num) -> A, \226\136\128 g : (Num) -> A, \226\136\128 n : Num, (\226\136\128 m : Num, m < n \226\134\146 f(m) == g(m)) \226\134\146 H(f, n) == H(g, n)) \226\134\146 (\226\136\131 f : (Num) -> A, \226\136\128 n : Num, f(n) == H(f, n))
      #|  (MEASURE : ((A) -> Num, A, A) -> Bool)((m : (A) -> Num)) == ((x : A) => (y : A) => m(x) < m(y))
      #|  \226\136\128 m : (A) -> Num, WF(MEASURE(m))
      #|  \226\136\128 m : (A) -> Num, (\226\136\128 y : A, MEASURE(m, y, (a : A)) \226\134\146 MEASURE(m, y, (b : A))) == (m(a) <= m(b))
      #|  (z : A) => z == (x : A) || z == (y : A)
      #|  \226\136\128 `<<` : (A, A) -> Bool, \226\136\128 x : A, \226\136\128 y : A, WF(`<<`) \226\134\146 !(`<<`(x, y) && `<<`(y, x))
      #|  \226\136\128 x : A, WF((op_lt_lt : (A, A) -> Bool)) \226\134\146 !op_lt_lt(x, x)
      #|  WF((x : A) => (y : A) => false)
      #|  (n : Num)
      #|  (n : Num)
      #|  (x : (Num) -> A) => x((n : Num))
      #|  (op_lt_lt : (A, A) -> Bool)
      #|  (\226\136\131 a : _, (\226\136\131 y : _, (P : (_) -> Bool)(y) && (Q : (_) -> Bool)(y) && (f : (_) -> _)(y) == a) && (\226\136\128 z : _, (A : (_) -> Bool)(z) \226\134\146 !(B : (_, _) -> Bool)(a, z))) == (\226\136\131 y : _, (P(y) && Q(y)) && (\226\136\128 z : _, B(f(y), z) \226\134\146 !A(z)))
      #|  (n : Num)
      #|  (x : (Num) -> A)
      #|  \226\136\131 x : (Num) -> A, \226\136\128 n : Num, (\226\136\131 y : (Num) -> A, (bad : ((Num) -> A) -> Bool)(y) && (\226\136\128 k : Num, k < n \226\134\146 y(k) == x(k)) && y(n) == x(n)) && (\226\136\128 z : (Num) -> A, bad(z) && (\226\136\128 k : Num, k < n \226\134\146 z(k) == x(k)) \226\134\146 !(op_lt_lt : (A, A) -> Bool)(z(n), x(n)))
      #|  \226\136\128 `<<` : (A, A) -> Bool, \226\136\128 bad : ((Num) -> A) -> Bool, WF(`<<`) && (\226\136\128 x : (Num) -> A, !bad(x) \226\134\146 (\226\136\131 n : Num, \226\136\128 y : (Num) -> A, (\226\136\128 k : Num, k < n \226\134\146 y(k) == x(k)) \226\134\146 !bad(y))) && (\226\136\131 x : (Num) -> A, bad(x)) \226\134\146 (\226\136\131 y : (Num) -> A, bad(y) && (\226\136\128 z : (Num) -> A, \226\136\128 n : Num, bad(z) && (\226\136\128 k : Num, k < n \226\134\146 z(k) == y(k)) \226\134\146 !`<<`(z(n), y(n))))
      #|  !(P : (Num) -> Bool)(0) \226\134\146 (\226\136\131 n : Num, P(SUC(n))) == (\226\136\131 n : Num, P(n))
      #|  (P : (Num) -> Bool)(0) \226\134\146 (\226\136\128 m : Num, m < (n : Num) \226\134\146 P(SUC(m))) == (\226\136\128 m : Num, m < SUC(n) \226\134\146 P(m))
      #|  (y : A)
      #|  (P : (A) -> Bool)((x : A))
      #|  \226\136\128 x : A, \226\136\128 n : Num, (s : (A, Num) -> A)(x, SUC(n)) == (g : (A) -> A)(s(x, n))
      #|  \226\136\128 n : Num, \226\136\128 x : A, (s : (A, Num) -> A)((g : (A) -> A)(x), n) == s(x, SUC(n))
      #|  (x : A)
      #|  (x : A) => if (\226\136\131 n : Num, !(P : (A) -> Bool)((s : (A, Num) -> A)(x, n))) { (h : (A) -> B)(select((y : A) => \226\136\131 n : Num, y == s(x, n) && !P(s(x, n)) && (\226\136\128 m : Num, m < n \226\134\146 P(s(x, m))))) } else { (something_arbitrary : B) }
      #|  (s : (A, Num) -> A)
      #|  (y : A) => (n : Num) => (g : (A) -> A)(y)
      #|  (x : A)
      #|  (x : A)
      #|  \226\136\128 P : (A) -> Bool, \226\136\128 g : (A) -> A, \226\136\128 h : (A) -> B, \226\136\131 f : (A) -> B, \226\136\128 x : A, f(x) == (if P(x) { f(g(x)) } else { h(x) })
      #|  (P : ((A) -> B, A) -> Bool)((f : (A) -> B), (x : A))
      #|  (x : A)
      #|  \226\136\128 f : (A) -> B, (\226\136\128 x : A, \226\136\128 y : A, (P : ((A) -> B, A) -> Bool)(f, x) && (op_lt_lt : (A, A) -> Bool)(y, (G : ((A) -> B, A) -> A)(f, x)) \226\134\146 op_lt_lt(y, x)) \226\134\146 (\226\136\128 x : A, (terminates : ((A) -> B, A) -> Bool)(f, x) \226\134\146 (\226\136\128 y : A, op_lt_lt(y, (while_ : ((A) -> B, A) -> A)(f, x)) \226\134\146 op_lt_lt(y, x)))
      #|  \226\136\128 x : A, (terminates : ((A) -> B, A) -> Bool)((f : (A) -> B), x) && (\226\136\128 y : A, (\226\136\128 z : A, (op_lt_lt : (A, A) -> Bool)(z, y) \226\134\146 op_lt_lt(z, x)) \226\134\146 (P : ((A) -> B, A) -> Bool)(f, y) == P((g : (A) -> B), y) && (G : ((A) -> B, A) -> A)(f, y) == G(g, y)) \226\134\146 (while_ : ((A) -> B, A) -> A)(f, x) == while_(g, x)
      #|  ((a : Bool) \226\134\146 (b : Bool) \226\134\146 (c : Bool)) == (b \226\134\146 a \226\134\146 c)
      #|  \226\136\128 f : (A) -> B, \226\136\128 g : (A) -> B, \226\136\128 x : A, (\226\136\128 x : A, \226\136\128 y : A, (P : ((A) -> B, A) -> Bool)(f, x) && (op_lt_lt : (A, A) -> Bool)(y, (G : ((A) -> B, A) -> A)(f, x)) \226\134\146 op_lt_lt(y, x)) && (\226\136\128 y : A, (\226\136\128 z : A, op_lt_lt(z, y) \226\134\146 op_lt_lt(z, x)) \226\134\146 P(f, y) == P(g, y) && G(f, y) == G(g, y)) \226\134\146 (terminates : ((A) -> B, A) -> Bool)(f, x) \226\134\146 terminates(g, x)
      #|  (a : Bool) == (b : Bool) && (a && b \226\134\146 (x : _) == (y : _) && (f : (_) -> _)(x) == (g : (_) -> _)(x)) \226\134\146 (if a { f(x) } else { (d : _) }) == (if b { g(y) } else { d })
      #|  \226\136\131 f : (A) -> B, \226\136\128 x : A, f(x) == (if (terminates : ((A) -> B, A) -> Bool)(f, x) { (H : ((A) -> B, A) -> B)(f, (while_ : ((A) -> B, A) -> A)(f, x)) } else { (anything : B) })
      #|  \226\136\131 while_ : ((A) -> B, A) -> A, \226\136\128 f : (A) -> B, \226\136\128 x : A, while_(f, x) == (if (P : ((A) -> B, A) -> Bool)(f, x) { while_(f, (G : ((A) -> B, A) -> A)(f, x)) } else { x })
      #|  (\226\136\128 x : A, !(P : ((A) -> B, A) -> Bool)((f : (A) -> B), x) \226\134\146 (terminates : ((A) -> B, A) -> Bool)(f, x)) && (\226\136\128 x : A, P(f, x) && terminates(f, (G : ((A) -> B, A) -> A)(f, x)) \226\134\146 terminates(f, x))
      #|  \226\136\128 P : ((A) -> B, A) -> Bool, \226\136\128 G : ((A) -> B, A) -> A, \226\136\128 H : ((A) -> B, A) -> B, WF((op_lt_lt : (A, A) -> Bool)) && (\226\136\128 f : (A) -> B, \226\136\128 g : (A) -> B, \226\136\128 x : A, (\226\136\128 z : A, op_lt_lt(z, x) \226\134\146 f(z) == g(z)) \226\134\146 P(f, x) == P(g, x) && G(f, x) == G(g, x) && H(f, x) == H(g, x)) && (\226\136\128 f : (A) -> B, \226\136\128 g : (A) -> B, \226\136\128 x : A, (\226\136\128 z : A, op_lt_lt(z, x) \226\134\146 f(z) == g(z)) \226\134\146 H(f, x) == H(g, x)) && (\226\136\128 f : (A) -> B, \226\136\128 x : A, \226\136\128 y : A, P(f, x) && op_lt_lt(y, G(f, x)) \226\134\146 op_lt_lt(y, x)) \226\134\146 (\226\136\131 f : (A) -> B, \226\136\128 x : A, f(x) == (if P(f, x) { f(G(f, x)) } else { H(f, x) }))
      #|  (\226\136\128 x : _, (P : (_) -> Bool)(x) \226\134\146 (\226\136\128 y : _, (Q : (_, _) -> Bool)(x, y))) == (\226\136\128 y : _, \226\136\128 x : _, P(x) \226\134\146 Q(x, y))
      #|  (\226\136\128 m : _, (P : (_) -> Bool)(m) \226\134\146 m == (e : _) \226\134\146 (Q : Bool)) == (P(e) \226\134\146 Q)
      #|WF =  |- (#forall:fun(fun(fun('A,fun('A,bool)),bool),bool) (\<<:fun('A,fun('A,bool)). ((#=:fun(bool,fun(bool,bool)) (#WF:fun(fun('A,fun('A,bool)),bool) <<:fun('A,fun('A,bool)))) (#forall:fun(fun(fun('A,bool),bool),bool) (\P:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) (#?:fun(fun('A,bool),bool) (\x:'A. (P:fun('A,bool) x:'A)))) (#?:fun(fun('A,bool),bool) (\x:'A. ((#/\:fun(bool,fun(bool,bool)) (P:fun('A,bool) x:'A)) (#forall:fun(fun('A,bool),bool) (\y:'A. ((#==>:fun(bool,fun(bool,bool)) ((<<:fun('A,fun('A,bool)) y:'A) x:'A)) (#~:fun(bool,bool) (P:fun('A,bool) y:'A))))))))))))))
      #|WF_EQ =  |- ((#=:fun(bool,fun(bool,bool)) (#WF:fun(fun('A,fun('A,bool)),bool) <<:fun('A,fun('A,bool)))) (#forall:fun(fun(fun('A,bool),bool),bool) (\P:fun('A,bool). ((#=:fun(bool,fun(bool,bool)) (#?:fun(fun('A,bool),bool) (\x:'A. (P:fun('A,bool) x:'A)))) (#?:fun(fun('A,bool),bool) (\x:'A. ((#/\:fun(bool,fun(bool,bool)) (P:fun('A,bool) x:'A)) (#forall:fun(fun('A,bool),bool) (\y:'A. ((#==>:fun(bool,fun(bool,bool)) ((<<:fun('A,fun('A,bool)) y:'A) x:'A)) (#~:fun(bool,bool) (P:fun('A,bool) y:'A))))))))))))
      #|WF_IND =  |- ((#=:fun(bool,fun(bool,bool)) (#WF:fun(fun('A,fun('A,bool)),bool) <<:fun('A,fun('A,bool)))) (#forall:fun(fun(fun('A,bool),bool),bool) (\P:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\y:'A. ((#==>:fun(bool,fun(bool,bool)) ((<<:fun('A,fun('A,bool)) y:'A) x:'A)) (P:fun('A,bool) y:'A))))) (P:fun('A,bool) x:'A))))) (#forall:fun(fun('A,bool),bool) (\x:'A. (P:fun('A,bool) x:'A)))))))
      #|WF_DCHAIN =  |- ((#=:fun(bool,fun(bool,bool)) (#WF:fun(fun('A,fun('A,bool)),bool) <<:fun('A,fun('A,bool)))) (#~:fun(bool,bool) (#?:fun(fun(fun(num,'A),bool),bool) (\s:fun(num,'A). (#forall:fun(fun(num,bool),bool) (\n:num. ((<<:fun('A,fun('A,bool)) (s:fun(num,'A) (#SUC:fun(num,num) n:num))) (s:fun(num,'A) n:num))))))))
      #|WF_DHAIN_TRANSITIVE =  |- (#forall:fun(fun(fun('A,fun('A,bool)),bool),bool) (\<<:fun('A,fun('A,bool)). ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('A,bool),bool) (\y:'A. (#forall:fun(fun('A,bool),bool) (\z:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((<<:fun('A,fun('A,bool)) x:'A) y:'A)) ((<<:fun('A,fun('A,bool)) y:'A) z:'A))) ((<<:fun('A,fun('A,bool)) x:'A) z:'A))))))))) ((#=:fun(bool,fun(bool,bool)) (#WF:fun(fun('A,fun('A,bool)),bool) <<:fun('A,fun('A,bool)))) (#~:fun(bool,bool) (#?:fun(fun(fun(num,'A),bool),bool) (\s:fun(num,'A). (#forall:fun(fun(num,bool),bool) (\i:num. (#forall:fun(fun(num,bool),bool) (\j:num. ((#==>:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) i:num) j:num)) ((<<:fun('A,fun('A,bool)) (s:fun(num,'A) j:num)) (s:fun(num,'A) i:num))))))))))))))
      #|WF_UREC =  |- ((#==>:fun(bool,fun(bool,bool)) (#WF:fun(fun('A,fun('A,bool)),bool) <<:fun('A,fun('A,bool)))) (#forall:fun(fun(fun(fun('A,'B),fun('A,'B)),bool),bool) (\H:fun(fun('A,'B),fun('A,'B)). ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun(fun('A,'B),bool),bool) (\g:fun('A,'B). (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\z:'A. ((#==>:fun(bool,fun(bool,bool)) ((<<:fun('A,fun('A,bool)) z:'A) x:'A)) ((#=:fun('B,fun('B,bool)) (f:fun('A,'B) z:'A)) (g:fun('A,'B) z:'A)))))) ((#=:fun('B,fun('B,bool)) ((H:fun(fun('A,'B),fun('A,'B)) f:fun('A,'B)) x:'A)) ((H:fun(fun('A,'B),fun('A,'B)) g:fun('A,'B)) x:'A)))))))))) (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun(fun('A,'B),bool),bool) (\g:fun('A,'B). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#=:fun('B,fun('B,bool)) (f:fun('A,'B) x:'A)) ((H:fun(fun('A,'B),fun('A,'B)) f:fun('A,'B)) x:'A))))) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#=:fun('B,fun('B,bool)) (g:fun('A,'B) x:'A)) ((H:fun(fun('A,'B),fun('A,'B)) g:fun('A,'B)) x:'A)))))) ((#=:fun(fun('A,'B),fun(fun('A,'B),bool)) f:fun('A,'B)) g:fun('A,'B)))))))))))
      #|WF_UREC_WF =  |- ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(fun('A,bool),fun('A,bool)),bool),bool) (\H:fun(fun('A,bool),fun('A,bool)). ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,bool),bool),bool) (\f:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\g:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\z:'A. ((#==>:fun(bool,fun(bool,bool)) ((<<:fun('A,fun('A,bool)) z:'A) x:'A)) ((#=:fun(bool,fun(bool,bool)) (f:fun('A,bool) z:'A)) (g:fun('A,bool) z:'A)))))) ((#=:fun(bool,fun(bool,bool)) ((H:fun(fun('A,bool),fun('A,bool)) f:fun('A,bool)) x:'A)) ((H:fun(fun('A,bool),fun('A,bool)) g:fun('A,bool)) x:'A)))))))))) (#forall:fun(fun(fun('A,bool),bool),bool) (\f:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\g:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#=:fun(bool,fun(bool,bool)) (f:fun('A,bool) x:'A)) ((H:fun(fun('A,bool),fun('A,bool)) f:fun('A,bool)) x:'A))))) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#=:fun(bool,fun(bool,bool)) (g:fun('A,bool) x:'A)) ((H:fun(fun('A,bool),fun('A,bool)) g:fun('A,bool)) x:'A)))))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) f:fun('A,bool)) g:fun('A,bool))))))))))) (#WF:fun(fun('A,fun('A,bool)),bool) <<:fun('A,fun('A,bool))))
      #|WF_REC_INVARIANT =  |- ((#==>:fun(bool,fun(bool,bool)) (#WF:fun(fun('A,fun('A,bool)),bool) <<:fun('A,fun('A,bool)))) (#forall:fun(fun(fun(fun('A,'B),fun('A,'B)),bool),bool) (\H:fun(fun('A,'B),fun('A,'B)). (#forall:fun(fun(fun('A,fun('B,bool)),bool),bool) (\S:fun('A,fun('B,bool)). ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun(fun('A,'B),bool),bool) (\g:fun('A,'B). (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\z:'A. ((#==>:fun(bool,fun(bool,bool)) ((<<:fun('A,fun('A,bool)) z:'A) x:'A)) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('B,fun('B,bool)) (f:fun('A,'B) z:'A)) (g:fun('A,'B) z:'A))) ((S:fun('A,fun('B,bool)) z:'A) (f:fun('A,'B) z:'A))))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('B,fun('B,bool)) ((H:fun(fun('A,'B),fun('A,'B)) f:fun('A,'B)) x:'A)) ((H:fun(fun('A,'B),fun('A,'B)) g:fun('A,'B)) x:'A))) ((S:fun('A,fun('B,bool)) x:'A) ((H:fun(fun('A,'B),fun('A,'B)) f:fun('A,'B)) x:'A))))))))))) (#?:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun('A,bool),bool) (\x:'A. ((#=:fun('B,fun('B,bool)) (f:fun('A,'B) x:'A)) ((H:fun(fun('A,'B),fun('A,'B)) f:fun('A,'B)) x:'A))))))))))))
      #|WF_REC =  |- ((#==>:fun(bool,fun(bool,bool)) (#WF:fun(fun('A,fun('A,bool)),bool) <<:fun('A,fun('A,bool)))) (#forall:fun(fun(fun(fun('A,'B),fun('A,'B)),bool),bool) (\H:fun(fun('A,'B),fun('A,'B)). ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun(fun('A,'B),bool),bool) (\g:fun('A,'B). (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\z:'A. ((#==>:fun(bool,fun(bool,bool)) ((<<:fun('A,fun('A,bool)) z:'A) x:'A)) ((#=:fun('B,fun('B,bool)) (f:fun('A,'B) z:'A)) (g:fun('A,'B) z:'A)))))) ((#=:fun('B,fun('B,bool)) ((H:fun(fun('A,'B),fun('A,'B)) f:fun('A,'B)) x:'A)) ((H:fun(fun('A,'B),fun('A,'B)) g:fun('A,'B)) x:'A)))))))))) (#?:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun('A,bool),bool) (\x:'A. ((#=:fun('B,fun('B,bool)) (f:fun('A,'B) x:'A)) ((H:fun(fun('A,'B),fun('A,'B)) f:fun('A,'B)) x:'A))))))))))
      #|WF_REC_WF =  |- ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(fun('A,num),fun('A,num)),bool),bool) (\H:fun(fun('A,num),fun('A,num)). ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,num),bool),bool) (\f:fun('A,num). (#forall:fun(fun(fun('A,num),bool),bool) (\g:fun('A,num). (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\z:'A. ((#==>:fun(bool,fun(bool,bool)) ((<<:fun('A,fun('A,bool)) z:'A) x:'A)) ((#=:fun(num,fun(num,bool)) (f:fun('A,num) z:'A)) (g:fun('A,num) z:'A)))))) ((#=:fun(num,fun(num,bool)) ((H:fun(fun('A,num),fun('A,num)) f:fun('A,num)) x:'A)) ((H:fun(fun('A,num),fun('A,num)) g:fun('A,num)) x:'A)))))))))) (#?:fun(fun(fun('A,num),bool),bool) (\f:fun('A,num). (#forall:fun(fun('A,bool),bool) (\x:'A. ((#=:fun(num,fun(num,bool)) (f:fun('A,num) x:'A)) ((H:fun(fun('A,num),fun('A,num)) f:fun('A,num)) x:'A)))))))))) (#WF:fun(fun('A,fun('A,bool)),bool) <<:fun('A,fun('A,bool))))
      #|WF_EREC =  |- ((#==>:fun(bool,fun(bool,bool)) (#WF:fun(fun('A,fun('A,bool)),bool) <<:fun('A,fun('A,bool)))) (#forall:fun(fun(fun(fun('A,'B),fun('A,'B)),bool),bool) (\H:fun(fun('A,'B),fun('A,'B)). ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun(fun('A,'B),bool),bool) (\g:fun('A,'B). (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\z:'A. ((#==>:fun(bool,fun(bool,bool)) ((<<:fun('A,fun('A,bool)) z:'A) x:'A)) ((#=:fun('B,fun('B,bool)) (f:fun('A,'B) z:'A)) (g:fun('A,'B) z:'A)))))) ((#=:fun('B,fun('B,bool)) ((H:fun(fun('A,'B),fun('A,'B)) f:fun('A,'B)) x:'A)) ((H:fun(fun('A,'B),fun('A,'B)) g:fun('A,'B)) x:'A)))))))))) (#?!:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun('A,bool),bool) (\x:'A. ((#=:fun('B,fun('B,bool)) (f:fun('A,'B) x:'A)) ((H:fun(fun('A,'B),fun('A,'B)) f:fun('A,'B)) x:'A))))))))))
      #|WF_REC_EXISTS =  |- ((#==>:fun(bool,fun(bool,bool)) (#WF:fun(fun('A,fun('A,bool)),bool) <<:fun('A,fun('A,bool)))) (#forall:fun(fun(fun(fun('A,'B),fun('A,fun('B,bool))),bool),bool) (\P:fun(fun('A,'B),fun('A,fun('B,bool))). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun(fun('A,'B),bool),bool) (\g:fun('A,'B). (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('B,bool),bool) (\y:'B. ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\z:'A. ((#==>:fun(bool,fun(bool,bool)) ((<<:fun('A,fun('A,bool)) z:'A) x:'A)) ((#=:fun('B,fun('B,bool)) (f:fun('A,'B) z:'A)) (g:fun('A,'B) z:'A)))))) ((#=:fun(bool,fun(bool,bool)) (((P:fun(fun('A,'B),fun('A,fun('B,bool))) f:fun('A,'B)) x:'A) y:'B)) (((P:fun(fun('A,'B),fun('A,fun('B,bool))) g:fun('A,'B)) x:'A) y:'B)))))))))))) (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\z:'A. ((#==>:fun(bool,fun(bool,bool)) ((<<:fun('A,fun('A,bool)) z:'A) x:'A)) (((P:fun(fun('A,'B),fun('A,fun('B,bool))) f:fun('A,'B)) z:'A) (f:fun('A,'B) z:'A)))))) (#?:fun(fun('B,bool),bool) (\y:'B. (((P:fun(fun('A,'B),fun('A,fun('B,bool))) f:fun('A,'B)) x:'A) y:'B)))))))))) (#?:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun('A,bool),bool) (\x:'A. (((P:fun(fun('A,'B),fun('A,fun('B,bool))) f:fun('A,'B)) x:'A) (f:fun('A,'B) x:'A))))))))))
      #|WF_SUBSET =  |- (#forall:fun(fun(fun('A,fun('A,bool)),bool),bool) (\<<:fun('A,fun('A,bool)). (#forall:fun(fun(fun('A,fun('A,bool)),bool),bool) (\<<<:fun('A,fun('A,bool)). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('A,bool),bool) (\y:'A. ((#==>:fun(bool,fun(bool,bool)) ((<<:fun('A,fun('A,bool)) x:'A) y:'A)) ((<<<:fun('A,fun('A,bool)) x:'A) y:'A))))))) (#WF:fun(fun('A,fun('A,bool)),bool) <<<:fun('A,fun('A,bool))))) (#WF:fun(fun('A,fun('A,bool)),bool) <<:fun('A,fun('A,bool))))))))
      #|WF_RESTRICT =  |- (#forall:fun(fun(fun('A,fun('A,bool)),bool),bool) (\<<:fun('A,fun('A,bool)). (#forall:fun(fun(fun('A,bool),bool),bool) (\P:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) (#WF:fun(fun('A,fun('A,bool)),bool) <<:fun('A,fun('A,bool)))) (#WF:fun(fun('A,fun('A,bool)),bool) (\x:'A. (\y:'A. ((#/\:fun(bool,fun(bool,bool)) (P:fun('A,bool) x:'A)) ((#/\:fun(bool,fun(bool,bool)) (P:fun('A,bool) y:'A)) ((<<:fun('A,fun('A,bool)) x:'A) y:'A)))))))))))
      #|WF_MEASURE_GEN =  |- (#forall:fun(fun(fun('B,fun('B,bool)),bool),bool) (\<<:fun('B,fun('B,bool)). (#forall:fun(fun(fun('A,'B),bool),bool) (\m:fun('A,'B). ((#==>:fun(bool,fun(bool,bool)) (#WF:fun(fun('B,fun('B,bool)),bool) <<:fun('B,fun('B,bool)))) (#WF:fun(fun('A,fun('A,bool)),bool) (\x:'A. (\x':'A. ((<<:fun('B,fun('B,bool)) (m:fun('A,'B) x:'A)) (m:fun('A,'B) x':'A))))))))))
      #|WF_LEX_DEPENDENT =  |- (#forall:fun(fun(fun('A,fun('A,bool)),bool),bool) (\R:fun('A,fun('A,bool)). (#forall:fun(fun(fun('A,fun('B,fun('B,bool))),bool),bool) (\S:fun('A,fun('B,fun('B,bool))). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#WF:fun(fun('A,fun('A,bool)),bool) R:fun('A,fun('A,bool)))) (#forall:fun(fun('A,bool),bool) (\a:'A. (#WF:fun(fun('B,fun('B,bool)),bool) (S:fun('A,fun('B,fun('B,bool))) a:'A)))))) (#WF:fun(fun(prod('A,'B),fun(prod('A,'B),bool)),bool) (#GABS:fun(fun(fun(prod('A,'B),fun(prod('A,'B),bool)),bool),fun(prod('A,'B),fun(prod('A,'B),bool))) (\f:fun(prod('A,'B),fun(prod('A,'B),bool)). (#forall:fun(fun('A,bool),bool) (\r1:'A. (#forall:fun(fun('B,bool),bool) (\s1:'B. ((#GEQ:fun(fun(prod('A,'B),bool),fun(fun(prod('A,'B),bool),bool)) (f:fun(prod('A,'B),fun(prod('A,'B),bool)) ((#,:fun('A,fun('B,prod('A,'B))) r1:'A) s1:'B))) (#GABS:fun(fun(fun(prod('A,'B),bool),bool),fun(prod('A,'B),bool)) (\f:fun(prod('A,'B),bool). (#forall:fun(fun('A,bool),bool) (\r2:'A. (#forall:fun(fun('B,bool),bool) (\s2:'B. ((#GEQ:fun(bool,fun(bool,bool)) (f:fun(prod('A,'B),bool) ((#,:fun('A,fun('B,prod('A,'B))) r2:'A) s2:'B))) ((#\/:fun(bool,fun(bool,bool)) ((R:fun('A,fun('A,bool)) r1:'A) r2:'A)) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('A,fun('A,bool)) r1:'A) r2:'A)) (((S:fun('A,fun('B,fun('B,bool))) r1:'A) s1:'B) s2:'B)))))))))))))))))))))))
      #|WF_LEX =  |- (#forall:fun(fun(fun('A,fun('A,bool)),bool),bool) (\R:fun('A,fun('A,bool)). (#forall:fun(fun(fun('B,fun('B,bool)),bool),bool) (\S:fun('B,fun('B,bool)). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#WF:fun(fun('A,fun('A,bool)),bool) R:fun('A,fun('A,bool)))) (#WF:fun(fun('B,fun('B,bool)),bool) S:fun('B,fun('B,bool))))) (#WF:fun(fun(prod('A,'B),fun(prod('A,'B),bool)),bool) (#GABS:fun(fun(fun(prod('A,'B),fun(prod('A,'B),bool)),bool),fun(prod('A,'B),fun(prod('A,'B),bool))) (\f:fun(prod('A,'B),fun(prod('A,'B),bool)). (#forall:fun(fun('A,bool),bool) (\r1:'A. (#forall:fun(fun('B,bool),bool) (\s1:'B. ((#GEQ:fun(fun(prod('A,'B),bool),fun(fun(prod('A,'B),bool),bool)) (f:fun(prod('A,'B),fun(prod('A,'B),bool)) ((#,:fun('A,fun('B,prod('A,'B))) r1:'A) s1:'B))) (#GABS:fun(fun(fun(prod('A,'B),bool),bool),fun(prod('A,'B),bool)) (\f:fun(prod('A,'B),bool). (#forall:fun(fun('A,bool),bool) (\r2:'A. (#forall:fun(fun('B,bool),bool) (\s2:'B. ((#GEQ:fun(bool,fun(bool,bool)) (f:fun(prod('A,'B),bool) ((#,:fun('A,fun('B,prod('A,'B))) r2:'A) s2:'B))) ((#\/:fun(bool,fun(bool,bool)) ((R:fun('A,fun('A,bool)) r1:'A) r2:'A)) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('A,fun('A,bool)) r1:'A) r2:'A)) ((S:fun('B,fun('B,bool)) s1:'B) s2:'B)))))))))))))))))))))))
      #|WF_POINTWISE =  |- ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#WF:fun(fun('A,fun('A,bool)),bool) <<:fun('A,fun('A,bool)))) (#WF:fun(fun('B,fun('B,bool)),bool) <<<:fun('B,fun('B,bool))))) (#WF:fun(fun(prod('A,'B),fun(prod('A,'B),bool)),bool) (#GABS:fun(fun(fun(prod('A,'B),fun(prod('A,'B),bool)),bool),fun(prod('A,'B),fun(prod('A,'B),bool))) (\f:fun(prod('A,'B),fun(prod('A,'B),bool)). (#forall:fun(fun('A,bool),bool) (\x1:'A. (#forall:fun(fun('B,bool),bool) (\y1:'B. ((#GEQ:fun(fun(prod('A,'B),bool),fun(fun(prod('A,'B),bool),bool)) (f:fun(prod('A,'B),fun(prod('A,'B),bool)) ((#,:fun('A,fun('B,prod('A,'B))) x1:'A) y1:'B))) (#GABS:fun(fun(fun(prod('A,'B),bool),bool),fun(prod('A,'B),bool)) (\f:fun(prod('A,'B),bool). (#forall:fun(fun('A,bool),bool) (\x2:'A. (#forall:fun(fun('B,bool),bool) (\y2:'B. ((#GEQ:fun(bool,fun(bool,bool)) (f:fun(prod('A,'B),bool) ((#,:fun('A,fun('B,prod('A,'B))) x2:'A) y2:'B))) ((#/\:fun(bool,fun(bool,bool)) ((<<:fun('A,fun('A,bool)) x1:'A) x2:'A)) ((<<<:fun('B,fun('B,bool)) y1:'B) y2:'B))))))))))))))))))
      #|WF_num =  |- (#WF:fun(fun(num,fun(num,bool)),bool) #<:fun(num,fun(num,bool)))
      #|WF_REC_num =  |- (#forall:fun(fun(fun(fun(num,'A),fun(num,'A)),bool),bool) (\H:fun(fun(num,'A),fun(num,'A)). ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(num,'A),bool),bool) (\f:fun(num,'A). (#forall:fun(fun(fun(num,'A),bool),bool) (\g:fun(num,'A). (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. ((#==>:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) m:num) n:num)) ((#=:fun('A,fun('A,bool)) (f:fun(num,'A) m:num)) (g:fun(num,'A) m:num)))))) ((#=:fun('A,fun('A,bool)) ((H:fun(fun(num,'A),fun(num,'A)) f:fun(num,'A)) n:num)) ((H:fun(fun(num,'A),fun(num,'A)) g:fun(num,'A)) n:num)))))))))) (#?:fun(fun(fun(num,'A),bool),bool) (\f:fun(num,'A). (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun('A,fun('A,bool)) (f:fun(num,'A) n:num)) ((H:fun(fun(num,'A),fun(num,'A)) f:fun(num,'A)) n:num)))))))))
      #|MEASURE =  |- (#forall:fun(fun(fun('A,num),bool),bool) (\m:fun('A,num). ((#=:fun(fun('A,fun('A,bool)),fun(fun('A,fun('A,bool)),bool)) (#MEASURE:fun(fun('A,num),fun('A,fun('A,bool))) m:fun('A,num))) (\x:'A. (\y:'A. ((#<:fun(num,fun(num,bool)) (m:fun('A,num) x:'A)) (m:fun('A,num) y:'A)))))))
      #|WF_MEASURE =  |- (#forall:fun(fun(fun('A,num),bool),bool) (\m:fun('A,num). (#WF:fun(fun('A,fun('A,bool)),bool) (#MEASURE:fun(fun('A,num),fun('A,fun('A,bool))) m:fun('A,num)))))
      #|MEASURE_LE =  |- (#forall:fun(fun(fun('A,num),bool),bool) (\m:fun('A,num). ((#=:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\y:'A. ((#==>:fun(bool,fun(bool,bool)) (((#MEASURE:fun(fun('A,num),fun('A,fun('A,bool))) m:fun('A,num)) y:'A) a:'A)) (((#MEASURE:fun(fun('A,num),fun('A,fun('A,bool))) m:fun('A,num)) y:'A) b:'A))))) ((#<=:fun(num,fun(num,bool)) (m:fun('A,num) a:'A)) (m:fun('A,num) b:'A)))))
      #|WF_ANTISYM =  |- (#forall:fun(fun(fun('A,fun('A,bool)),bool),bool) (\<<:fun('A,fun('A,bool)). (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('A,bool),bool) (\y:'A. ((#==>:fun(bool,fun(bool,bool)) (#WF:fun(fun('A,fun('A,bool)),bool) <<:fun('A,fun('A,bool)))) (#~:fun(bool,bool) ((#/\:fun(bool,fun(bool,bool)) ((<<:fun('A,fun('A,bool)) x:'A) y:'A)) ((<<:fun('A,fun('A,bool)) y:'A) x:'A))))))))))
      #|WF_REFL =  |- (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) (#WF:fun(fun('A,fun('A,bool)),bool) <<:fun('A,fun('A,bool)))) (#~:fun(bool,bool) ((<<:fun('A,fun('A,bool)) x:'A) x:'A)))))
      #|WF_FALSE =  |- (#WF:fun(fun('A,fun('A,bool)),bool) (\x:'A. (\y:'A. #F:bool)))
      #|MINIMAL_BAD_SEQUENCE =  |- (#forall:fun(fun(fun('A,fun('A,bool)),bool),bool) (\<<:fun('A,fun('A,bool)). (#forall:fun(fun(fun(fun(num,'A),bool),bool),bool) (\bad:fun(fun(num,'A),bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#WF:fun(fun('A,fun('A,bool)),bool) <<:fun('A,fun('A,bool)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(num,'A),bool),bool) (\x:fun(num,'A). ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (bad:fun(fun(num,'A),bool) x:fun(num,'A)))) (#?:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(fun(num,'A),bool),bool) (\y:fun(num,'A). ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\k:num. ((#==>:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) k:num) n:num)) ((#=:fun('A,fun('A,bool)) (y:fun(num,'A) k:num)) (x:fun(num,'A) k:num)))))) (#~:fun(bool,bool) (bad:fun(fun(num,'A),bool) y:fun(num,'A)))))))))))) (#?:fun(fun(fun(num,'A),bool),bool) (\x:fun(num,'A). (bad:fun(fun(num,'A),bool) x:fun(num,'A))))))) (#?:fun(fun(fun(num,'A),bool),bool) (\y:fun(num,'A). ((#/\:fun(bool,fun(bool,bool)) (bad:fun(fun(num,'A),bool) y:fun(num,'A))) (#forall:fun(fun(fun(num,'A),bool),bool) (\z:fun(num,'A). (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (bad:fun(fun(num,'A),bool) z:fun(num,'A))) (#forall:fun(fun(num,bool),bool) (\k:num. ((#==>:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) k:num) n:num)) ((#=:fun('A,fun('A,bool)) (z:fun(num,'A) k:num)) (y:fun(num,'A) k:num))))))) (#~:fun(bool,bool) ((<<:fun('A,fun('A,bool)) (z:fun(num,'A) n:num)) (y:fun(num,'A) n:num))))))))))))))))
      #|WF_REC_TAIL =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\P:fun('A,bool). (#forall:fun(fun(fun('A,'A),bool),bool) (\g:fun('A,'A). (#forall:fun(fun(fun('A,'B),bool),bool) (\h:fun('A,'B). (#?:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun('A,bool),bool) (\x:'A. ((#=:fun('B,fun('B,bool)) (f:fun('A,'B) x:'A)) (((#COND:fun(bool,fun('B,fun('B,'B))) (P:fun('A,bool) x:'A)) (f:fun('A,'B) (g:fun('A,'A) x:'A))) (h:fun('A,'B) x:'A)))))))))))))
      #|WF_REC_TAIL_GENERAL =  |- (#forall:fun(fun(fun(fun('A,'B),fun('A,bool)),bool),bool) (\P:fun(fun('A,'B),fun('A,bool)). (#forall:fun(fun(fun(fun('A,'B),fun('A,'A)),bool),bool) (\G:fun(fun('A,'B),fun('A,'A)). (#forall:fun(fun(fun(fun('A,'B),fun('A,'B)),bool),bool) (\H:fun(fun('A,'B),fun('A,'B)). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#WF:fun(fun('A,fun('A,bool)),bool) <<:fun('A,fun('A,bool)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun(fun('A,'B),bool),bool) (\g:fun('A,'B). (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\z:'A. ((#==>:fun(bool,fun(bool,bool)) ((<<:fun('A,fun('A,bool)) z:'A) x:'A)) ((#=:fun('B,fun('B,bool)) (f:fun('A,'B) z:'A)) (g:fun('A,'B) z:'A)))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(bool,fun(bool,bool)) ((P:fun(fun('A,'B),fun('A,bool)) f:fun('A,'B)) x:'A)) ((P:fun(fun('A,'B),fun('A,bool)) g:fun('A,'B)) x:'A))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('A,fun('A,bool)) ((G:fun(fun('A,'B),fun('A,'A)) f:fun('A,'B)) x:'A)) ((G:fun(fun('A,'B),fun('A,'A)) g:fun('A,'B)) x:'A))) ((#=:fun('B,fun('B,bool)) ((H:fun(fun('A,'B),fun('A,'B)) f:fun('A,'B)) x:'A)) ((H:fun(fun('A,'B),fun('A,'B)) g:fun('A,'B)) x:'A)))))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun(fun('A,'B),bool),bool) (\g:fun('A,'B). (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\z:'A. ((#==>:fun(bool,fun(bool,bool)) ((<<:fun('A,fun('A,bool)) z:'A) x:'A)) ((#=:fun('B,fun('B,bool)) (f:fun('A,'B) z:'A)) (g:fun('A,'B) z:'A)))))) ((#=:fun('B,fun('B,bool)) ((H:fun(fun('A,'B),fun('A,'B)) f:fun('A,'B)) x:'A)) ((H:fun(fun('A,'B),fun('A,'B)) g:fun('A,'B)) x:'A)))))))))) (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('A,bool),bool) (\y:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((P:fun(fun('A,'B),fun('A,bool)) f:fun('A,'B)) x:'A)) ((<<:fun('A,fun('A,bool)) y:'A) ((G:fun(fun('A,'B),fun('A,'A)) f:fun('A,'B)) x:'A)))) ((<<:fun('A,fun('A,bool)) y:'A) x:'A)))))))))))) (#?:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun('A,bool),bool) (\x:'A. ((#=:fun('B,fun('B,bool)) (f:fun('A,'B) x:'A)) (((#COND:fun(bool,fun('B,fun('B,'B))) ((P:fun(fun('A,'B),fun('A,bool)) f:fun('A,'B)) x:'A)) (f:fun('A,'B) ((G:fun(fun('A,'B),fun('A,'A)) f:fun('A,'B)) x:'A))) ((H:fun(fun('A,'B),fun('A,'B)) f:fun('A,'B)) x:'A))))))))))))))
      #|types = num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = MEASURE WF minimal MOD DIV FACT - ODD EVEN MIN MAX > >= < <= EXP * + PRE BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 60
      #|Warning: inventing type variables
      #|counter_tyvar = zz_counter:'?1
      #|counter_genvar = _10852:bool
      #|
    ),
  )
}

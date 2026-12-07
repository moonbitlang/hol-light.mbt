// Load-fidelity test for calc_num.ml: replays tools/ocaml_ref/calc_num_ref.ml
// (keep in sync; refresh with tools/ocaml_ref/refresh_ref.py).

///|
using @testkit {stm, sthm}

///|
test "calc_num matches calc_num.ml" {
  let log = @testkit.Log::new()
  log.capture_reports()
  for
    th in [
      "simp", "theorems", "ind_defs", "class", "trivia", "canon", "meson", "firstorder",
      "metis", "thecops", "quot", "impconv", "pair", "compute", "nums", "recursion",
      "arith", "wf", "calc_num",
    ] {
    log.show_theory_output(th)
  }
  log.show_theory_trace("calc_num")
  log.capture_stdout()
  // BEGIN generated theorem list
  log.attempt("ARITH_ZERO", () => sthm(@calc_num.thm("ARITH_ZERO")))
  log.attempt("BIT0_0", () => sthm(@calc_num.thm("BIT0_0")))
  log.attempt("BIT1_0", () => sthm(@calc_num.thm("BIT1_0")))
  log.attempt("ARITH_SUC", () => sthm(@calc_num.thm("ARITH_SUC")))
  log.attempt("ARITH_PRE", () => sthm(@calc_num.thm("ARITH_PRE")))
  log.attempt("ARITH_ADD", () => sthm(@calc_num.thm("ARITH_ADD")))
  log.attempt("ARITH_MULT", () => sthm(@calc_num.thm("ARITH_MULT")))
  log.attempt("ARITH_EXP", () => sthm(@calc_num.thm("ARITH_EXP")))
  log.attempt("ARITH_EVEN", () => sthm(@calc_num.thm("ARITH_EVEN")))
  log.attempt("ARITH_ODD", () => sthm(@calc_num.thm("ARITH_ODD")))
  log.attempt("ARITH_LE", () => sthm(@calc_num.thm("ARITH_LE")))
  log.attempt("ARITH_LT", () => sthm(@calc_num.thm("ARITH_LT")))
  log.attempt("ARITH_GE", () => sthm(@calc_num.thm("ARITH_GE")))
  log.attempt("ARITH_GT", () => sthm(@calc_num.thm("ARITH_GT")))
  log.attempt("ARITH_EQ", () => sthm(@calc_num.thm("ARITH_EQ")))
  log.attempt("ARITH_SUB", () => sthm(@calc_num.thm("ARITH_SUB")))
  log.attempt("ARITH", () => sthm(@calc_num.thm("ARITH")))
  log.attempt("EXP_2_NE_0", () => sthm(@calc_num.thm("EXP_2_NE_0")))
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
  log.attempt("reduce_add", () => {
    sthm(@calc_num.num_reduce_conv(tm("2 + 3 * EXP(4, 2)")))
  })
  log.attempt("reduce_div", () => {
    sthm(@calc_num.num_reduce_conv(tm("DIV(17, 5)")))
  })
  log.attempt("reduce_mod", () => {
    sthm(@calc_num.num_reduce_conv(tm("MOD(100, 7)")))
  })
  log.attempt("reduce_big", () => {
    sthm(@calc_num.num_reduce_conv(tm("EXP(2, 100)")))
  })
  log.attempt("reduce_sub", () => sthm(@calc_num.num_reduce_conv(tm("10 - 13"))))
  log.attempt("reduce_le", () => {
    sthm(@calc_num.num_reduce_conv(tm("123456789 <= 987654321")))
  })
  log.attempt("reduce_fact", () => {
    sthm(@calc_num.num_reduce_conv(tm("FACT(10)")))
  })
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
      #|calc_num quotations (189):
      #|  NUMERAL(0) == 0 && BIT0(_0) == _0
      #|  BIT0(0) == 0
      #|  BIT1(0) == 1
      #|  (\226\136\128 n : Num, SUC(NUMERAL(n)) == NUMERAL(SUC(n))) && SUC(_0) == BIT1(_0) && (\226\136\128 n : Num, SUC(BIT0(n)) == BIT1(n)) && (\226\136\128 n : Num, SUC(BIT1(n)) == BIT0(SUC(n)))
      #|  (\226\136\128 n : Num, PRE(NUMERAL(n)) == NUMERAL(PRE(n))) && PRE(_0) == _0 && (\226\136\128 n : Num, PRE(BIT0(n)) == (if n == _0 { _0 } else { BIT1(PRE(n)) })) && (\226\136\128 n : Num, PRE(BIT1(n)) == BIT0(n))
      #|  (\226\136\128 m : Num, \226\136\128 n : Num, NUMERAL(m) + NUMERAL(n) == NUMERAL(m + n)) && _0 + _0 == _0 && (\226\136\128 n : Num, _0 + BIT0(n) == BIT0(n)) && (\226\136\128 n : Num, _0 + BIT1(n) == BIT1(n)) && (\226\136\128 n : Num, BIT0(n) + _0 == BIT0(n)) && (\226\136\128 n : Num, BIT1(n) + _0 == BIT1(n)) && (\226\136\128 m : Num, \226\136\128 n : Num, BIT0(m) + BIT0(n) == BIT0(m + n)) && (\226\136\128 m : Num, \226\136\128 n : Num, BIT0(m) + BIT1(n) == BIT1(m + n)) && (\226\136\128 m : Num, \226\136\128 n : Num, BIT1(m) + BIT0(n) == BIT1(m + n)) && (\226\136\128 m : Num, \226\136\128 n : Num, BIT1(m) + BIT1(n) == BIT0(SUC(m + n)))
      #|  (\226\136\128 m : Num, \226\136\128 n : Num, NUMERAL(m) * NUMERAL(n) == NUMERAL(m * n)) && _0 * _0 == _0 && (\226\136\128 n : Num, _0 * BIT0(n) == _0) && (\226\136\128 n : Num, _0 * BIT1(n) == _0) && (\226\136\128 n : Num, BIT0(n) * _0 == _0) && (\226\136\128 n : Num, BIT1(n) * _0 == _0) && (\226\136\128 m : Num, \226\136\128 n : Num, BIT0(m) * BIT0(n) == BIT0(BIT0(m * n))) && (\226\136\128 m : Num, \226\136\128 n : Num, BIT0(m) * BIT1(n) == BIT0(m) + BIT0(BIT0(m * n))) && (\226\136\128 m : Num, \226\136\128 n : Num, BIT1(m) * BIT0(n) == BIT0(n) + BIT0(BIT0(m * n))) && (\226\136\128 m : Num, \226\136\128 n : Num, BIT1(m) * BIT1(n) == BIT1(m) + (BIT0(n) + BIT0(BIT0(m * n))))
      #|  (\226\136\128 m : Num, \226\136\128 n : Num, EXP(NUMERAL(m), NUMERAL(n)) == NUMERAL(EXP(m, n))) && EXP(_0, _0) == BIT1(_0) && (\226\136\128 m : Num, EXP(BIT0(m), _0) == BIT1(_0)) && (\226\136\128 m : Num, EXP(BIT1(m), _0) == BIT1(_0)) && (\226\136\128 n : Num, EXP(_0, BIT0(n)) == EXP(_0, n) * EXP(_0, n)) && (\226\136\128 m : Num, \226\136\128 n : Num, EXP(BIT0(m), BIT0(n)) == EXP(BIT0(m), n) * EXP(BIT0(m), n)) && (\226\136\128 m : Num, \226\136\128 n : Num, EXP(BIT1(m), BIT0(n)) == EXP(BIT1(m), n) * EXP(BIT1(m), n)) && (\226\136\128 n : Num, EXP(_0, BIT1(n)) == _0) && (\226\136\128 m : Num, \226\136\128 n : Num, EXP(BIT0(m), BIT1(n)) == BIT0(m) * (EXP(BIT0(m), n) * EXP(BIT0(m), n))) && (\226\136\128 m : Num, \226\136\128 n : Num, EXP(BIT1(m), BIT1(n)) == BIT1(m) * (EXP(BIT1(m), n) * EXP(BIT1(m), n)))
      #|  (\226\136\128 n : Num, EVEN(NUMERAL(n)) == EVEN(n)) && EVEN(_0) == true && (\226\136\128 n : Num, EVEN(BIT0(n)) == true) && (\226\136\128 n : Num, EVEN(BIT1(n)) == false)
      #|  (\226\136\128 n : Num, ODD(NUMERAL(n)) == ODD(n)) && ODD(_0) == false && (\226\136\128 n : Num, ODD(BIT0(n)) == false) && (\226\136\128 n : Num, ODD(BIT1(n)) == true)
      #|  EVEN
      #|  !(SUC(1) * (m : Num) == SUC(SUC(1) * (n : Num)))
      #|  (n : Num)
      #|  (m : Num)
      #|  2 == SUC(1)
      #|  (\226\136\128 m : Num, \226\136\128 n : Num, (NUMERAL(m) <= NUMERAL(n)) == (m <= n)) && (_0 <= _0) == true && (\226\136\128 n : Num, (BIT0(n) <= _0) == (n <= _0)) && (\226\136\128 n : Num, (BIT1(n) <= _0) == false) && (\226\136\128 n : Num, (_0 <= BIT0(n)) == true) && (\226\136\128 n : Num, (_0 <= BIT1(n)) == true) && (\226\136\128 m : Num, \226\136\128 n : Num, (BIT0(m) <= BIT0(n)) == (m <= n)) && (\226\136\128 m : Num, \226\136\128 n : Num, (BIT0(m) <= BIT1(n)) == (m <= n)) && (\226\136\128 m : Num, \226\136\128 n : Num, (BIT1(m) <= BIT0(n)) == (m < n)) && (\226\136\128 m : Num, \226\136\128 n : Num, (BIT1(m) <= BIT1(n)) == (m <= n))
      #|  (\226\136\128 m : Num, \226\136\128 n : Num, (NUMERAL(m) < NUMERAL(n)) == (m < n)) && (_0 < _0) == false && (\226\136\128 n : Num, (BIT0(n) < _0) == false) && (\226\136\128 n : Num, (BIT1(n) < _0) == false) && (\226\136\128 n : Num, (_0 < BIT0(n)) == (_0 < n)) && (\226\136\128 n : Num, (_0 < BIT1(n)) == true) && (\226\136\128 m : Num, \226\136\128 n : Num, (BIT0(m) < BIT0(n)) == (m < n)) && (\226\136\128 m : Num, \226\136\128 n : Num, (BIT0(m) < BIT1(n)) == (m <= n)) && (\226\136\128 m : Num, \226\136\128 n : Num, (BIT1(m) < BIT0(n)) == (m < n)) && (\226\136\128 m : Num, \226\136\128 n : Num, (BIT1(m) < BIT1(n)) == (m < n))
      #|  (\226\136\128 m : Num, \226\136\128 n : Num, (NUMERAL(m) == NUMERAL(n)) == (m == n)) && (_0 == _0) == true && (\226\136\128 n : Num, (BIT0(n) == _0) == (n == _0)) && (\226\136\128 n : Num, (BIT1(n) == _0) == false) && (\226\136\128 n : Num, (_0 == BIT0(n)) == (_0 == n)) && (\226\136\128 n : Num, (_0 == BIT1(n)) == false) && (\226\136\128 m : Num, \226\136\128 n : Num, (BIT0(m) == BIT0(n)) == (m == n)) && (\226\136\128 m : Num, \226\136\128 n : Num, (BIT0(m) == BIT1(n)) == false) && (\226\136\128 m : Num, \226\136\128 n : Num, (BIT1(m) == BIT0(n)) == false) && (\226\136\128 m : Num, \226\136\128 n : Num, (BIT1(m) == BIT1(n)) == (m == n))
      #|  (\226\136\128 m : Num, \226\136\128 n : Num, NUMERAL(m) - NUMERAL(n) == NUMERAL(m - n)) && _0 - _0 == _0 && (\226\136\128 n : Num, _0 - BIT0(n) == _0) && (\226\136\128 n : Num, _0 - BIT1(n) == _0) && (\226\136\128 n : Num, BIT0(n) - _0 == BIT0(n)) && (\226\136\128 n : Num, BIT1(n) - _0 == BIT1(n)) && (\226\136\128 m : Num, \226\136\128 n : Num, BIT0(m) - BIT0(n) == BIT0(m - n)) && (\226\136\128 m : Num, \226\136\128 n : Num, BIT0(m) - BIT1(n) == PRE(BIT0(m - n))) && (\226\136\128 m : Num, \226\136\128 n : Num, BIT1(m) - BIT0(n) == (if n <= m { BIT1(m - n) } else { _0 })) && (\226\136\128 m : Num, \226\136\128 n : Num, BIT1(m) - BIT1(n) == BIT0(m - n))
      #|  \226\136\128 n : Num, !(EXP(2, n) == 0)
      #|  (BIT0((m : Num)) == BIT0((n : Num))) == (m == n) && (BIT1(m) == BIT1(n)) == (m == n)
      #|  (m : Num) + _0 == m && _0 + (n : Num) == n
      #|  SUC((n : Num))
      #|  SUC(_0 + (n : Num))
      #|  SUC((m : Num))
      #|  SUC((m : Num) + _0)
      #|  ((n : Num) == (a : Num) + (p : Num) * (b : Num)) == (BIT0(n) == BIT0(a) + BIT0(p) * b)
      #|  _0
      #|  ((n : Num) == _0 + (p : Num) * (b : Num)) == (BIT0(n) == _0 + BIT0(p) * b)
      #|  ((n : Num) == (a : Num) + (p : Num) * (b : Num)) == (BIT1(n) == BIT1(a) + BIT0(p) * b)
      #|  (n : Num) == _0 + BIT1(_0) * n
      #|  _0
      #|  (_0 == (a : Num) + (p : Num) * (b : Num)) == (_0 == a + BIT0(p) * b)
      #|  (two : Num) == 2
      #|  ((n : Num) == (a : Num) + (p : Num) * (b : Num)) == (BIT0(BIT0(BIT0(BIT0(n)))) == BIT0(BIT0(BIT0(BIT0(a)))) + BIT0(BIT0(BIT0(BIT0(p)))) * b) && (n == a + p * b) == (BIT1(BIT0(BIT0(BIT0(n)))) == BIT1(BIT0(BIT0(BIT0(a)))) + BIT0(BIT0(BIT0(BIT0(p)))) * b) && (n == a + p * b) == (BIT0(BIT1(BIT0(BIT0(n)))) == BIT0(BIT1(BIT0(BIT0(a)))) + BIT0(BIT0(BIT0(BIT0(p)))) * b) && (n == a + p * b) == (BIT1(BIT1(BIT0(BIT0(n)))) == BIT1(BIT1(BIT0(BIT0(a)))) + BIT0(BIT0(BIT0(BIT0(p)))) * b) && (n == a + p * b) == (BIT0(BIT0(BIT1(BIT0(n)))) == BIT0(BIT0(BIT1(BIT0(a)))) + BIT0(BIT0(BIT0(BIT0(p)))) * b) && (n == a + p * b) == (BIT1(BIT0(BIT1(BIT0(n)))) == BIT1(BIT0(BIT1(BIT0(a)))) + BIT0(BIT0(BIT0(BIT0(p)))) * b) && (n == a + p * b) == (BIT0(BIT1(BIT1(BIT0(n)))) == BIT0(BIT1(BIT1(BIT0(a)))) + BIT0(BIT0(BIT0(BIT0(p)))) * b) && (n == a + p * b) == (BIT1(BIT1(BIT1(BIT0(n)))) == BIT1(BIT1(BIT1(BIT0(a)))) + BIT0(BIT0(BIT0(BIT0(p)))) * b) && (n == a + p * b) == (BIT0(BIT0(BIT0(BIT1(n)))) == BIT0(BIT0(BIT0(BIT1(a)))) + BIT0(BIT0(BIT0(BIT0(p)))) * b) && (n == a + p * b) == (BIT1(BIT0(BIT0(BIT1(n)))) == BIT1(BIT0(BIT0(BIT1(a)))) + BIT0(BIT0(BIT0(BIT0(p)))) * b) && (n == a + p * b) == (BIT0(BIT1(BIT0(BIT1(n)))) == BIT0(BIT1(BIT0(BIT1(a)))) + BIT0(BIT0(BIT0(BIT0(p)))) * b) && (n == a + p * b) == (BIT1(BIT1(BIT0(BIT1(n)))) == BIT1(BIT1(BIT0(BIT1(a)))) + BIT0(BIT0(BIT0(BIT0(p)))) * b) && (n == a + p * b) == (BIT0(BIT0(BIT1(BIT1(n)))) == BIT0(BIT0(BIT1(BIT1(a)))) + BIT0(BIT0(BIT0(BIT0(p)))) * b) && (n == a + p * b) == (BIT1(BIT0(BIT1(BIT1(n)))) == BIT1(BIT0(BIT1(BIT1(a)))) + BIT0(BIT0(BIT0(BIT0(p)))) * b) && (n == a + p * b) == (BIT0(BIT1(BIT1(BIT1(n)))) == BIT0(BIT1(BIT1(BIT1(a)))) + BIT0(BIT0(BIT0(BIT0(p)))) * b) && (n == a + p * b) == (BIT1(BIT1(BIT1(BIT1(n)))) == BIT1(BIT1(BIT1(BIT1(a)))) + BIT0(BIT0(BIT0(BIT0(p)))) * b)
      #|  (two : Num) == 2
      #|  _0 == 0
      #|  ((n : Num) == _0 + (p : Num) * (b : Num)) == (BIT0(BIT0(BIT0(BIT0(n)))) == _0 + BIT0(BIT0(BIT0(BIT0(p)))) * b) && (n == _0 + p * b) == (BIT1(BIT0(BIT0(BIT0(n)))) == BIT1(_0) + BIT0(BIT0(BIT0(BIT0(p)))) * b) && (n == _0 + p * b) == (BIT0(BIT1(BIT0(BIT0(n)))) == BIT0(BIT1(_0)) + BIT0(BIT0(BIT0(BIT0(p)))) * b) && (n == _0 + p * b) == (BIT1(BIT1(BIT0(BIT0(n)))) == BIT1(BIT1(_0)) + BIT0(BIT0(BIT0(BIT0(p)))) * b) && (n == _0 + p * b) == (BIT0(BIT0(BIT1(BIT0(n)))) == BIT0(BIT0(BIT1(_0))) + BIT0(BIT0(BIT0(BIT0(p)))) * b) && (n == _0 + p * b) == (BIT1(BIT0(BIT1(BIT0(n)))) == BIT1(BIT0(BIT1(_0))) + BIT0(BIT0(BIT0(BIT0(p)))) * b) && (n == _0 + p * b) == (BIT0(BIT1(BIT1(BIT0(n)))) == BIT0(BIT1(BIT1(_0))) + BIT0(BIT0(BIT0(BIT0(p)))) * b) && (n == _0 + p * b) == (BIT1(BIT1(BIT1(BIT0(n)))) == BIT1(BIT1(BIT1(_0))) + BIT0(BIT0(BIT0(BIT0(p)))) * b) && (n == _0 + p * b) == (BIT0(BIT0(BIT0(BIT1(n)))) == BIT0(BIT0(BIT0(BIT1(_0)))) + BIT0(BIT0(BIT0(BIT0(p)))) * b) && (n == _0 + p * b) == (BIT1(BIT0(BIT0(BIT1(n)))) == BIT1(BIT0(BIT0(BIT1(_0)))) + BIT0(BIT0(BIT0(BIT0(p)))) * b) && (n == _0 + p * b) == (BIT0(BIT1(BIT0(BIT1(n)))) == BIT0(BIT1(BIT0(BIT1(_0)))) + BIT0(BIT0(BIT0(BIT0(p)))) * b) && (n == _0 + p * b) == (BIT1(BIT1(BIT0(BIT1(n)))) == BIT1(BIT1(BIT0(BIT1(_0)))) + BIT0(BIT0(BIT0(BIT0(p)))) * b) && (n == _0 + p * b) == (BIT0(BIT0(BIT1(BIT1(n)))) == BIT0(BIT0(BIT1(BIT1(_0)))) + BIT0(BIT0(BIT0(BIT0(p)))) * b) && (n == _0 + p * b) == (BIT1(BIT0(BIT1(BIT1(n)))) == BIT1(BIT0(BIT1(BIT1(_0)))) + BIT0(BIT0(BIT0(BIT0(p)))) * b) && (n == _0 + p * b) == (BIT0(BIT1(BIT1(BIT1(n)))) == BIT0(BIT1(BIT1(BIT1(_0)))) + BIT0(BIT0(BIT0(BIT0(p)))) * b) && (n == _0 + p * b) == (BIT1(BIT1(BIT1(BIT1(n)))) == BIT1(BIT1(BIT1(BIT1(_0)))) + BIT0(BIT0(BIT0(BIT0(p)))) * b)
      #|  _0
      #|  (a : Num) + (p : Num) * _0 == a
      #|  BIT1(_0)
      #|  (a : Num) + BIT1(_0) * (b : Num) == a + b
      #|  BIT0((a : Num)) + BIT0((p : Num)) * (b : Num) == BIT0(a + p * b)
      #|  BIT1((a : Num)) + BIT0((p : Num)) * (b : Num) == BIT1(a + p * b)
      #|  _0
      #|  _0 + BIT0((p : Num)) * (b : Num) == BIT0(_0 + p * b)
      #|  (two : Num) == 2
      #|  _0 == 0
      #|  ((a : Num) + (p : Num) * (b : Num) == (n : Num)) == (BIT0(BIT0(BIT0(BIT0(a)))) + BIT0(BIT0(BIT0(BIT0(p)))) * b == BIT0(BIT0(BIT0(BIT0(n))))) && (a + p * b == n) == (BIT1(BIT0(BIT0(BIT0(a)))) + BIT0(BIT0(BIT0(BIT0(p)))) * b == BIT1(BIT0(BIT0(BIT0(n))))) && (a + p * b == n) == (BIT0(BIT1(BIT0(BIT0(a)))) + BIT0(BIT0(BIT0(BIT0(p)))) * b == BIT0(BIT1(BIT0(BIT0(n))))) && (a + p * b == n) == (BIT1(BIT1(BIT0(BIT0(a)))) + BIT0(BIT0(BIT0(BIT0(p)))) * b == BIT1(BIT1(BIT0(BIT0(n))))) && (a + p * b == n) == (BIT0(BIT0(BIT1(BIT0(a)))) + BIT0(BIT0(BIT0(BIT0(p)))) * b == BIT0(BIT0(BIT1(BIT0(n))))) && (a + p * b == n) == (BIT1(BIT0(BIT1(BIT0(a)))) + BIT0(BIT0(BIT0(BIT0(p)))) * b == BIT1(BIT0(BIT1(BIT0(n))))) && (a + p * b == n) == (BIT0(BIT1(BIT1(BIT0(a)))) + BIT0(BIT0(BIT0(BIT0(p)))) * b == BIT0(BIT1(BIT1(BIT0(n))))) && (a + p * b == n) == (BIT1(BIT1(BIT1(BIT0(a)))) + BIT0(BIT0(BIT0(BIT0(p)))) * b == BIT1(BIT1(BIT1(BIT0(n))))) && (a + p * b == n) == (BIT0(BIT0(BIT0(BIT1(a)))) + BIT0(BIT0(BIT0(BIT0(p)))) * b == BIT0(BIT0(BIT0(BIT1(n))))) && (a + p * b == n) == (BIT1(BIT0(BIT0(BIT1(a)))) + BIT0(BIT0(BIT0(BIT0(p)))) * b == BIT1(BIT0(BIT0(BIT1(n))))) && (a + p * b == n) == (BIT0(BIT1(BIT0(BIT1(a)))) + BIT0(BIT0(BIT0(BIT0(p)))) * b == BIT0(BIT1(BIT0(BIT1(n))))) && (a + p * b == n) == (BIT1(BIT1(BIT0(BIT1(a)))) + BIT0(BIT0(BIT0(BIT0(p)))) * b == BIT1(BIT1(BIT0(BIT1(n))))) && (a + p * b == n) == (BIT0(BIT0(BIT1(BIT1(a)))) + BIT0(BIT0(BIT0(BIT0(p)))) * b == BIT0(BIT0(BIT1(BIT1(n))))) && (a + p * b == n) == (BIT1(BIT0(BIT1(BIT1(a)))) + BIT0(BIT0(BIT0(BIT0(p)))) * b == BIT1(BIT0(BIT1(BIT1(n))))) && (a + p * b == n) == (BIT0(BIT1(BIT1(BIT1(a)))) + BIT0(BIT0(BIT0(BIT0(p)))) * b == BIT0(BIT1(BIT1(BIT1(n))))) && (a + p * b == n) == (BIT1(BIT1(BIT1(BIT1(a)))) + BIT0(BIT0(BIT0(BIT0(p)))) * b == BIT1(BIT1(BIT1(BIT1(n)))))
      #|  EXP(0, 2)
      #|  EXP(_0, 2) == _0
      #|  EXP(1, 2)
      #|  EXP(BIT1(_0), 2) == BIT1(_0)
      #|  2 * (m : Num) * (2 * (n : Num)) == 2 * (2 * (m * n))
      #|  (two : Num) == 2
      #|  (EXP((m : Num), 2) == (n : Num)) == (EXP(BIT0(m), 2) == BIT0(BIT0(n)))
      #|  (m : Num) * (2 * m) == 2 * (m * m)
      #|  (m : Num) + m * (2 * m) + m == m * (2 * m) + (m + m)
      #|  (two : Num) == 2
      #|  (EXP((m : Num), 2) == (n : Num)) == (EXP(BIT1(m), 2) == BIT1(BIT0(m + n)))
      #|  (a : Num) + ((b : Num) + (c : Num)) == b + (a + c)
      #|  (n : Num) + 16 + ((p : Num) + ((q : Num) + 49)) == n + (p + q) + (16 + 49)
      #|  8 * (n : Num) * NUMERAL((p : Num)) == 8 * NUMERAL(p) * n
      #|  16 * ((n : Num) + 1)
      #|  \226\136\128 m : Num, m + (n : Num) == m + (p : Num) \226\134\146 n == p
      #|  _0 == 0
      #|  (two : Num) == 2
      #|  (n : Num) + BIT1(_0) == (m : Num) && EXP(m, 2) == (p : Num) && m + (a : Num) == BIT0(BIT0(p)) \226\134\146 EXP(BIT1(BIT1(BIT1(n))), 2) == BIT1(BIT0(BIT0(BIT0(a))))
      #|  (n : Num) == (l : Num) + (p : Num) * (h : Num) && h + l == (m : Num) && EXP(h, 2) == (a : Num) && EXP(l, 2) == (c : Num) && EXP(m, 2) == (d : Num) && a + c == (e : Num) && e + (b : Num) == d \226\134\146 EXP(n, 2) == c + p * (b + p * a)
      #|  op_plus
      #|  op_plus
      #|  op_plus
      #|  op_plus
      #|  (b : Num) == (b' : Num) && (c : _) == (c' : _) && (d : Num) == (d' : Num) \226\134\146 b + d' == b' + d && 4 * b + d' == 4 * b' + d
      #|  (b : Num) == (b' : Num) && (c : Num) == (c' : Num) && (d : Num) == (d' : Num) \226\134\146 5 * b + (c' + d') == 5 * b' + (c + d)
      #|  (e' : Num) == (e : Num)
      #|  (a' : Num) == (a : Num)
      #|  2 * ((h : Num) * (m : Num)) == 2 * (m * h)
      #|  2 * ((h : Num) * (l : Num)) == 2 * (l * h)
      #|  2 * ((m : Num) * (l : Num)) == 2 * (l * m)
      #|  (e' : Num) == (h : Num) * h
      #|  (d' : Num) == 2 * ((m : Num) * (h : Num))
      #|  (c' : Num) == 2 * ((l : Num) * (h : Num)) + (m : Num) * m
      #|  (b' : Num) == 2 * ((l : Num) * (m : Num))
      #|  (a' : Num) == (l : Num) * l
      #|  \226\136\128 p : Num, \226\136\128 x : Num, \226\136\128 y : Num, \226\136\128 z : Num, EXP(x + p * (y + p * z), 2) == x * x + p * (2 * (x * y) + p * (2 * (x * z) + y * y + p * (2 * (y * z) + p * (z * z))))
      #|  _0 == 0
      #|  (two : Num) == 2
      #|  EXP((h : Num), 2) == (e : Num) && EXP((l : Num), 2) == (a : Num) && EXP(l + BIT1(_0) * ((m : Num) + BIT1(_0) * h), 2) == a + BIT1(_0) * ((b : Num) + BIT1(_0) * ((c : Num) + BIT1(_0) * ((d : Num) + BIT1(_0) * e))) && EXP(l + BIT0(BIT1(_0)) * (m + BIT0(BIT1(_0)) * h), 2) == a + BIT0(BIT1(_0)) * (b + BIT0(BIT1(_0)) * (c + BIT0(BIT1(_0)) * (d + BIT0(BIT1(_0)) * e))) && EXP(h + BIT0(BIT1(_0)) * (m + BIT0(BIT1(_0)) * l), 2) == e + BIT0(BIT1(_0)) * (d + BIT0(BIT1(_0)) * (c + BIT0(BIT1(_0)) * (b + BIT0(BIT1(_0)) * a))) \226\134\146 EXP(l + (p : Num) * (m + p * h), 2) == a + p * (b + p * (c + p * (d + p * e)))
      #|  op_plus
      #|  op_plus
      #|  op_plus
      #|  op_plus
      #|  op_plus
      #|  op_plus
      #|  2 * (2 * (2 * (m : Num))) * (2 * (2 * (2 * m))) == 2 * (2 * (2 * (2 * (2 * (2 * (m * m))))))
      #|  (two : Num) == 2
      #|  (EXP((m : Num), 2) == (n : Num)) == (EXP(BIT0(BIT0(BIT0(m))), 2) == BIT0(BIT0(BIT0(BIT0(BIT0(BIT0(n)))))))
      #|  _0 * (n : Num) == _0 && (m : Num) * _0 == _0
      #|  BIT1(_0) * (n : Num) == n && (m : Num) * BIT1(_0) == m
      #|  (m : Num) * (2 * (n : Num)) == 2 * (m * n)
      #|  ((m : Num) * (n : Num) == (p : Num)) == (BIT0(m) * n == BIT0(p)) && (m * n == p) == (m * BIT0(n) == BIT0(p))
      #|  (m : Num) + m * (2 * (n : Num)) == 2 * (m * n) + m
      #|  ((m : Num) * (n : Num) == (p : Num)) == (BIT1(m) * n == BIT0(p) + n) && (m * n == p) == (m * BIT1(n) == BIT0(p) + m)
      #|  (n : Num) + (p : Num) + n + 1 == p + (n + n) + 1
      #|  (two : Num) == 2
      #|  (n : Num) + (p : Num) == (m : Num) && SUC(m + n) == (a : Num) && EXP(p, 2) == (b : Num) && EXP(a, 2) == (c : Num) && b + (d : Num) == c \226\134\146 BIT1(m) * BIT1(n) == d
      #|  _0 == 0
      #|  SUC(_0 + (m : Num)) == (p : Num) \226\134\146 (p * (n : Num) == (a : Num) + n) == (m * n == a)
      #|  _0 == 0
      #|  SUC(_0 + (n : Num)) == (p : Num) \226\134\146 ((m : Num) * p == (a : Num) + m) == (m * n == a)
      #|  (EXP((m : Num), 2) == (p : Num)) == (m * m == p)
      #|  (SUC(_0 + (m : Num)) == (n : Num)) == (SUC(NUMERAL(m)) == NUMERAL(n))
      #|  ((m : Num) + (n : Num) == (p : Num)) == (NUMERAL(m) + NUMERAL(n) == NUMERAL(p))
      #|  ((m : Num) * (n : Num) == (p : Num)) == (NUMERAL(m) * NUMERAL(n) == NUMERAL(p))
      #|  (EXP((m : Num), 2) == (p : Num)) == (NUMERAL(m) * NUMERAL(m) == NUMERAL(p))
      #|  EXP((m : Num), (n : Num)) == (p : Num) \226\134\146 p * p == (a : Num) \226\134\146 EXP(m, BIT0(n)) == a
      #|  EXP((m : Num), (n : Num)) == (p : Num) \226\134\146 p * p == (b : Num) \226\134\146 m * b == (a : Num) \226\134\146 EXP(m, BIT1(n)) == a
      #|  EXP((m : Num), _0) == BIT1(_0)
      #|  EXP(NUMERAL((m : Num)), NUMERAL((n : Num))) == EXP(m, n)
      #|  (m : Num) == NUMERAL(m)
      #|  SUC((m : Num) + (n : Num)) == (p : Num) \226\134\146 (NUMERAL(n) < NUMERAL(p)) == true
      #|  (m : Num) + (p : Num) == (n : Num) \226\134\146 (NUMERAL(n) < NUMERAL(p)) == false
      #|  (NUMERAL((n : Num)) < NUMERAL(n)) == false
      #|  (m : Num) + (n : Num) == (p : Num) \226\134\146 (NUMERAL(n) <= NUMERAL(p)) == true
      #|  SUC((m : Num) + (p : Num)) == (n : Num) \226\134\146 (NUMERAL(n) <= NUMERAL(p)) == false
      #|  (NUMERAL((n : Num)) <= NUMERAL(n)) == true
      #|  SUC((m : Num) + (n : Num)) == (p : Num) \226\134\146 (NUMERAL(n) == NUMERAL(p)) == false
      #|  SUC((m : Num) + (p : Num)) == (n : Num) \226\134\146 (NUMERAL(n) == NUMERAL(p)) == false
      #|  (NUMERAL((n : Num)) == NUMERAL(n)) == true
      #|  PRE(0) == 0
      #|  SUC((m : Num)) == (n : Num) \226\134\146 PRE(n) == m
      #|  (m : Num)
      #|  (n : Num)
      #|  SUC
      #|  PRE
      #|  (p : Num) <= (n : Num) \226\134\146 p - n == 0
      #|  (m : Num) + (n : Num) == (p : Num) \226\134\146 p - n == m
      #|  (m : Num)
      #|  (n : Num)
      #|  (p : Num)
      #|  op_minus
      #|  op_plus
      #|  op_lt_eq
      #|  (q : Num) * (n : Num) + (r : Num) == (m : Num) \226\134\146 r < n \226\134\146 DIV(m, n) == q && MOD(m, n) == r
      #|  \226\136\128 m : Num, DIV(m, 0) == 0 && MOD(m, 0) == m
      #|  (m : Num)
      #|  (n : Num)
      #|  (q : Num)
      #|  (r : Num)
      #|  DIV
      #|  MOD
      #|  SUC
      #|  op_star
      #|  FACT(0) == 1
      #|  SUC((x : Num)) == (y : Num) \226\134\146 FACT(x) == (w : Num) \226\134\146 y * w == (z : Num) \226\134\146 FACT(y) == z
      #|  (w : Num)
      #|  (x : Num)
      #|  (y : Num)
      #|  (z : Num)
      #|  NUMERAL((m : Num)) == NUMERAL((n : Num))
      #|  NUMERAL((m : Num)) >= NUMERAL((n : Num))
      #|  NUMERAL((m : Num)) > NUMERAL((n : Num))
      #|  NUMERAL((m : Num)) <= NUMERAL((n : Num))
      #|  NUMERAL((m : Num)) < NUMERAL((n : Num))
      #|  MIN(NUMERAL((m : Num)), NUMERAL((n : Num)))
      #|  MAX(NUMERAL((m : Num)), NUMERAL((n : Num)))
      #|  MOD(NUMERAL((m : Num)), NUMERAL((n : Num)))
      #|  DIV(NUMERAL((m : Num)), NUMERAL((n : Num)))
      #|  EXP(NUMERAL((m : Num)), NUMERAL((n : Num)))
      #|  NUMERAL((m : Num)) * NUMERAL((n : Num))
      #|  NUMERAL((m : Num)) - NUMERAL((n : Num))
      #|  NUMERAL((m : Num)) + NUMERAL((n : Num))
      #|  ODD(NUMERAL((n : Num)))
      #|  EVEN(NUMERAL((n : Num)))
      #|  NUMERAL((m : Num)) == NUMERAL((n : Num))
      #|  NUMERAL((m : Num)) >= NUMERAL((n : Num))
      #|  NUMERAL((m : Num)) > NUMERAL((n : Num))
      #|  NUMERAL((m : Num)) <= NUMERAL((n : Num))
      #|  NUMERAL((m : Num)) < NUMERAL((n : Num))
      #|  FACT(NUMERAL((n : Num)))
      #|  PRE(NUMERAL((n : Num)))
      #|  SUC(NUMERAL((n : Num)))
      #|  (COND : (Bool, A, A) -> A)
      #|  (COND : (Bool, A, A) -> A)
      #|  SUC
      #|  (\226\136\128 n : Num, n < 0 \226\134\146 (P : (Num) -> Bool)(n)) == true
      #|  (\226\136\128 n : Num, n < SUC((k : Num)) \226\134\146 (P : (Num) -> Bool)(n)) == ((\226\136\128 n : Num, n < k \226\134\146 P(n)) && P(k))
      #|  MOD(EXP((a : Num), 0), (n : Num)) == MOD(1, n) && MOD(EXP(a, NUMERAL(BIT0((k : Num)))), n) == MOD(EXP(MOD(EXP(a, NUMERAL(k)), n), 2), n) && MOD(EXP(a, NUMERAL(BIT1(k))), n) == MOD(a * MOD(EXP(MOD(EXP(a, NUMERAL(k)), n), 2), n), n)
      #|ARITH_ZERO =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#NUMERAL:fun(num,num) #_0:num))) (#NUMERAL:fun(num,num) #_0:num))) ((#=:fun(num,fun(num,bool)) (#BIT0:fun(num,num) #_0:num)) #_0:num))
      #|BIT0_0 =  |- ((#=:fun(num,fun(num,bool)) (#BIT0:fun(num,num) (#NUMERAL:fun(num,num) #_0:num))) (#NUMERAL:fun(num,num) #_0:num))
      #|BIT1_0 =  |- ((#=:fun(num,fun(num,bool)) (#BIT1:fun(num,num) (#NUMERAL:fun(num,num) #_0:num))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))
      #|ARITH_SUC =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) (#SUC:fun(num,num) (#NUMERAL:fun(num,num) n:num))) (#NUMERAL:fun(num,num) (#SUC:fun(num,num) n:num)))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) (#SUC:fun(num,num) #_0:num)) (#BIT1:fun(num,num) #_0:num))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) (#SUC:fun(num,num) (#BIT0:fun(num,num) n:num))) (#BIT1:fun(num,num) n:num))))) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) (#SUC:fun(num,num) (#BIT1:fun(num,num) n:num))) (#BIT0:fun(num,num) (#SUC:fun(num,num) n:num))))))))
      #|ARITH_PRE =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) (#PRE:fun(num,num) (#NUMERAL:fun(num,num) n:num))) (#NUMERAL:fun(num,num) (#PRE:fun(num,num) n:num)))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) (#PRE:fun(num,num) #_0:num)) #_0:num)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) (#PRE:fun(num,num) (#BIT0:fun(num,num) n:num))) (((#COND:fun(bool,fun(num,fun(num,num))) ((#=:fun(num,fun(num,bool)) n:num) #_0:num)) #_0:num) (#BIT1:fun(num,num) (#PRE:fun(num,num) n:num))))))) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) (#PRE:fun(num,num) (#BIT1:fun(num,num) n:num))) (#BIT0:fun(num,num) n:num)))))))
      #|ARITH_ADD =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#+:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) m:num)) (#NUMERAL:fun(num,num) n:num))) (#NUMERAL:fun(num,num) ((#+:fun(num,fun(num,num)) m:num) n:num)))))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) ((#+:fun(num,fun(num,num)) #_0:num) #_0:num)) #_0:num)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#+:fun(num,fun(num,num)) #_0:num) (#BIT0:fun(num,num) n:num))) (#BIT0:fun(num,num) n:num))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#+:fun(num,fun(num,num)) #_0:num) (#BIT1:fun(num,num) n:num))) (#BIT1:fun(num,num) n:num))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#+:fun(num,fun(num,num)) (#BIT0:fun(num,num) n:num)) #_0:num)) (#BIT0:fun(num,num) n:num))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#+:fun(num,fun(num,num)) (#BIT1:fun(num,num) n:num)) #_0:num)) (#BIT1:fun(num,num) n:num))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#+:fun(num,fun(num,num)) (#BIT0:fun(num,num) m:num)) (#BIT0:fun(num,num) n:num))) (#BIT0:fun(num,num) ((#+:fun(num,fun(num,num)) m:num) n:num)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#+:fun(num,fun(num,num)) (#BIT0:fun(num,num) m:num)) (#BIT1:fun(num,num) n:num))) (#BIT1:fun(num,num) ((#+:fun(num,fun(num,num)) m:num) n:num)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#+:fun(num,fun(num,num)) (#BIT1:fun(num,num) m:num)) (#BIT0:fun(num,num) n:num))) (#BIT1:fun(num,num) ((#+:fun(num,fun(num,num)) m:num) n:num)))))))) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#+:fun(num,fun(num,num)) (#BIT1:fun(num,num) m:num)) (#BIT1:fun(num,num) n:num))) (#BIT0:fun(num,num) (#SUC:fun(num,num) ((#+:fun(num,fun(num,num)) m:num) n:num)))))))))))))))))
      #|ARITH_MULT =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#*:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) m:num)) (#NUMERAL:fun(num,num) n:num))) (#NUMERAL:fun(num,num) ((#*:fun(num,fun(num,num)) m:num) n:num)))))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) ((#*:fun(num,fun(num,num)) #_0:num) #_0:num)) #_0:num)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#*:fun(num,fun(num,num)) #_0:num) (#BIT0:fun(num,num) n:num))) #_0:num)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#*:fun(num,fun(num,num)) #_0:num) (#BIT1:fun(num,num) n:num))) #_0:num)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#*:fun(num,fun(num,num)) (#BIT0:fun(num,num) n:num)) #_0:num)) #_0:num)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#*:fun(num,fun(num,num)) (#BIT1:fun(num,num) n:num)) #_0:num)) #_0:num)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#*:fun(num,fun(num,num)) (#BIT0:fun(num,num) m:num)) (#BIT0:fun(num,num) n:num))) (#BIT0:fun(num,num) (#BIT0:fun(num,num) ((#*:fun(num,fun(num,num)) m:num) n:num))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#*:fun(num,fun(num,num)) (#BIT0:fun(num,num) m:num)) (#BIT1:fun(num,num) n:num))) ((#+:fun(num,fun(num,num)) (#BIT0:fun(num,num) m:num)) (#BIT0:fun(num,num) (#BIT0:fun(num,num) ((#*:fun(num,fun(num,num)) m:num) n:num)))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#*:fun(num,fun(num,num)) (#BIT1:fun(num,num) m:num)) (#BIT0:fun(num,num) n:num))) ((#+:fun(num,fun(num,num)) (#BIT0:fun(num,num) n:num)) (#BIT0:fun(num,num) (#BIT0:fun(num,num) ((#*:fun(num,fun(num,num)) m:num) n:num)))))))))) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#*:fun(num,fun(num,num)) (#BIT1:fun(num,num) m:num)) (#BIT1:fun(num,num) n:num))) ((#+:fun(num,fun(num,num)) (#BIT1:fun(num,num) m:num)) ((#+:fun(num,fun(num,num)) (#BIT0:fun(num,num) n:num)) (#BIT0:fun(num,num) (#BIT0:fun(num,num) ((#*:fun(num,fun(num,num)) m:num) n:num)))))))))))))))))))
      #|ARITH_EXP =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#EXP:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) m:num)) (#NUMERAL:fun(num,num) n:num))) (#NUMERAL:fun(num,num) ((#EXP:fun(num,fun(num,num)) m:num) n:num)))))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) ((#EXP:fun(num,fun(num,num)) #_0:num) #_0:num)) (#BIT1:fun(num,num) #_0:num))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. ((#=:fun(num,fun(num,bool)) ((#EXP:fun(num,fun(num,num)) (#BIT0:fun(num,num) m:num)) #_0:num)) (#BIT1:fun(num,num) #_0:num))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. ((#=:fun(num,fun(num,bool)) ((#EXP:fun(num,fun(num,num)) (#BIT1:fun(num,num) m:num)) #_0:num)) (#BIT1:fun(num,num) #_0:num))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#EXP:fun(num,fun(num,num)) #_0:num) (#BIT0:fun(num,num) n:num))) ((#*:fun(num,fun(num,num)) ((#EXP:fun(num,fun(num,num)) #_0:num) n:num)) ((#EXP:fun(num,fun(num,num)) #_0:num) n:num)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#EXP:fun(num,fun(num,num)) (#BIT0:fun(num,num) m:num)) (#BIT0:fun(num,num) n:num))) ((#*:fun(num,fun(num,num)) ((#EXP:fun(num,fun(num,num)) (#BIT0:fun(num,num) m:num)) n:num)) ((#EXP:fun(num,fun(num,num)) (#BIT0:fun(num,num) m:num)) n:num)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#EXP:fun(num,fun(num,num)) (#BIT1:fun(num,num) m:num)) (#BIT0:fun(num,num) n:num))) ((#*:fun(num,fun(num,num)) ((#EXP:fun(num,fun(num,num)) (#BIT1:fun(num,num) m:num)) n:num)) ((#EXP:fun(num,fun(num,num)) (#BIT1:fun(num,num) m:num)) n:num)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#EXP:fun(num,fun(num,num)) #_0:num) (#BIT1:fun(num,num) n:num))) #_0:num)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#EXP:fun(num,fun(num,num)) (#BIT0:fun(num,num) m:num)) (#BIT1:fun(num,num) n:num))) ((#*:fun(num,fun(num,num)) (#BIT0:fun(num,num) m:num)) ((#*:fun(num,fun(num,num)) ((#EXP:fun(num,fun(num,num)) (#BIT0:fun(num,num) m:num)) n:num)) ((#EXP:fun(num,fun(num,num)) (#BIT0:fun(num,num) m:num)) n:num))))))))) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#EXP:fun(num,fun(num,num)) (#BIT1:fun(num,num) m:num)) (#BIT1:fun(num,num) n:num))) ((#*:fun(num,fun(num,num)) (#BIT1:fun(num,num) m:num)) ((#*:fun(num,fun(num,num)) ((#EXP:fun(num,fun(num,num)) (#BIT1:fun(num,num) m:num)) n:num)) ((#EXP:fun(num,fun(num,num)) (#BIT1:fun(num,num) m:num)) n:num)))))))))))))))))
      #|ARITH_EVEN =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) (#EVEN:fun(num,bool) (#NUMERAL:fun(num,num) n:num))) (#EVEN:fun(num,bool) n:num))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(bool,fun(bool,bool)) (#EVEN:fun(num,bool) #_0:num)) #T:bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) (#EVEN:fun(num,bool) (#BIT0:fun(num,num) n:num))) #T:bool)))) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) (#EVEN:fun(num,bool) (#BIT1:fun(num,num) n:num))) #F:bool))))))
      #|ARITH_ODD =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) (#ODD:fun(num,bool) (#NUMERAL:fun(num,num) n:num))) (#ODD:fun(num,bool) n:num))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(bool,fun(bool,bool)) (#ODD:fun(num,bool) #_0:num)) #F:bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) (#ODD:fun(num,bool) (#BIT0:fun(num,num) n:num))) #F:bool)))) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) (#ODD:fun(num,bool) (#BIT1:fun(num,num) n:num))) #T:bool))))))
      #|ARITH_LE =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) m:num)) (#NUMERAL:fun(num,num) n:num))) ((#<=:fun(num,fun(num,bool)) m:num) n:num))))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) #_0:num) #_0:num)) #T:bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#BIT0:fun(num,num) n:num)) #_0:num)) ((#<=:fun(num,fun(num,bool)) n:num) #_0:num))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#BIT1:fun(num,num) n:num)) #_0:num)) #F:bool)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) #_0:num) (#BIT0:fun(num,num) n:num))) #T:bool)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) #_0:num) (#BIT1:fun(num,num) n:num))) #T:bool)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#BIT0:fun(num,num) m:num)) (#BIT0:fun(num,num) n:num))) ((#<=:fun(num,fun(num,bool)) m:num) n:num))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#BIT0:fun(num,num) m:num)) (#BIT1:fun(num,num) n:num))) ((#<=:fun(num,fun(num,bool)) m:num) n:num))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#BIT1:fun(num,num) m:num)) (#BIT0:fun(num,num) n:num))) ((#<:fun(num,fun(num,bool)) m:num) n:num))))))) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#BIT1:fun(num,num) m:num)) (#BIT1:fun(num,num) n:num))) ((#<=:fun(num,fun(num,bool)) m:num) n:num)))))))))))))))
      #|ARITH_LT =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) m:num)) (#NUMERAL:fun(num,num) n:num))) ((#<:fun(num,fun(num,bool)) m:num) n:num))))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) #_0:num) #_0:num)) #F:bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) (#BIT0:fun(num,num) n:num)) #_0:num)) #F:bool)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) (#BIT1:fun(num,num) n:num)) #_0:num)) #F:bool)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) #_0:num) (#BIT0:fun(num,num) n:num))) ((#<:fun(num,fun(num,bool)) #_0:num) n:num))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) #_0:num) (#BIT1:fun(num,num) n:num))) #T:bool)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) (#BIT0:fun(num,num) m:num)) (#BIT0:fun(num,num) n:num))) ((#<:fun(num,fun(num,bool)) m:num) n:num))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) (#BIT0:fun(num,num) m:num)) (#BIT1:fun(num,num) n:num))) ((#<=:fun(num,fun(num,bool)) m:num) n:num))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) (#BIT1:fun(num,num) m:num)) (#BIT0:fun(num,num) n:num))) ((#<:fun(num,fun(num,bool)) m:num) n:num))))))) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) (#BIT1:fun(num,num) m:num)) (#BIT1:fun(num,num) n:num))) ((#<:fun(num,fun(num,bool)) m:num) n:num)))))))))))))))
      #|ARITH_GE =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#>=:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) n:num)) (#NUMERAL:fun(num,num) m:num))) ((#>=:fun(num,fun(num,bool)) n:num) m:num))))))) ((#/\:fun(bool,fun(bool,bool)) ((#>=:fun(num,fun(num,bool)) #_0:num) #_0:num)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#>=:fun(num,fun(num,bool)) #_0:num) (#BIT0:fun(num,num) n:num))) ((#>=:fun(num,fun(num,bool)) #_0:num) n:num))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. (#~:fun(bool,bool) ((#>=:fun(num,fun(num,bool)) #_0:num) (#BIT1:fun(num,num) n:num)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#>=:fun(num,fun(num,bool)) (#BIT0:fun(num,num) n:num)) #_0:num)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#>=:fun(num,fun(num,bool)) (#BIT1:fun(num,num) n:num)) #_0:num)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#>=:fun(num,fun(num,bool)) (#BIT0:fun(num,num) n:num)) (#BIT0:fun(num,num) m:num))) ((#>=:fun(num,fun(num,bool)) n:num) m:num))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#>=:fun(num,fun(num,bool)) (#BIT1:fun(num,num) n:num)) (#BIT0:fun(num,num) m:num))) ((#>=:fun(num,fun(num,bool)) n:num) m:num))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#>=:fun(num,fun(num,bool)) (#BIT0:fun(num,num) n:num)) (#BIT1:fun(num,num) m:num))) ((#>:fun(num,fun(num,bool)) n:num) m:num))))))) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#>=:fun(num,fun(num,bool)) (#BIT1:fun(num,num) n:num)) (#BIT1:fun(num,num) m:num))) ((#>=:fun(num,fun(num,bool)) n:num) m:num)))))))))))))))
      #|ARITH_GT =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#>:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) n:num)) (#NUMERAL:fun(num,num) m:num))) ((#>:fun(num,fun(num,bool)) n:num) m:num))))))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#>:fun(num,fun(num,bool)) #_0:num) #_0:num))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. (#~:fun(bool,bool) ((#>:fun(num,fun(num,bool)) #_0:num) (#BIT0:fun(num,num) n:num)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. (#~:fun(bool,bool) ((#>:fun(num,fun(num,bool)) #_0:num) (#BIT1:fun(num,num) n:num)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#>:fun(num,fun(num,bool)) (#BIT0:fun(num,num) n:num)) #_0:num)) ((#>:fun(num,fun(num,bool)) n:num) #_0:num))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#>:fun(num,fun(num,bool)) (#BIT1:fun(num,num) n:num)) #_0:num)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#>:fun(num,fun(num,bool)) (#BIT0:fun(num,num) n:num)) (#BIT0:fun(num,num) m:num))) ((#>:fun(num,fun(num,bool)) n:num) m:num))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#>:fun(num,fun(num,bool)) (#BIT1:fun(num,num) n:num)) (#BIT0:fun(num,num) m:num))) ((#>=:fun(num,fun(num,bool)) n:num) m:num))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#>:fun(num,fun(num,bool)) (#BIT0:fun(num,num) n:num)) (#BIT1:fun(num,num) m:num))) ((#>:fun(num,fun(num,bool)) n:num) m:num))))))) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#>:fun(num,fun(num,bool)) (#BIT1:fun(num,num) n:num)) (#BIT1:fun(num,num) m:num))) ((#>:fun(num,fun(num,bool)) n:num) m:num)))))))))))))))
      #|ARITH_EQ =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) m:num)) (#NUMERAL:fun(num,num) n:num))) ((#=:fun(num,fun(num,bool)) m:num) n:num))))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) #_0:num) #_0:num)) #T:bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) (#BIT0:fun(num,num) n:num)) #_0:num)) ((#=:fun(num,fun(num,bool)) n:num) #_0:num))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) (#BIT1:fun(num,num) n:num)) #_0:num)) #F:bool)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) #_0:num) (#BIT0:fun(num,num) n:num))) ((#=:fun(num,fun(num,bool)) #_0:num) n:num))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) #_0:num) (#BIT1:fun(num,num) n:num))) #F:bool)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) (#BIT0:fun(num,num) m:num)) (#BIT0:fun(num,num) n:num))) ((#=:fun(num,fun(num,bool)) m:num) n:num))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) (#BIT0:fun(num,num) m:num)) (#BIT1:fun(num,num) n:num))) #F:bool)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) (#BIT1:fun(num,num) m:num)) (#BIT0:fun(num,num) n:num))) #F:bool)))))) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) (#BIT1:fun(num,num) m:num)) (#BIT1:fun(num,num) n:num))) ((#=:fun(num,fun(num,bool)) m:num) n:num)))))))))))))))
      #|ARITH_SUB =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#-:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) m:num)) (#NUMERAL:fun(num,num) n:num))) (#NUMERAL:fun(num,num) ((#-:fun(num,fun(num,num)) m:num) n:num)))))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) ((#-:fun(num,fun(num,num)) #_0:num) #_0:num)) #_0:num)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#-:fun(num,fun(num,num)) #_0:num) (#BIT0:fun(num,num) n:num))) #_0:num)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#-:fun(num,fun(num,num)) #_0:num) (#BIT1:fun(num,num) n:num))) #_0:num)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#-:fun(num,fun(num,num)) (#BIT0:fun(num,num) n:num)) #_0:num)) (#BIT0:fun(num,num) n:num))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#-:fun(num,fun(num,num)) (#BIT1:fun(num,num) n:num)) #_0:num)) (#BIT1:fun(num,num) n:num))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#-:fun(num,fun(num,num)) (#BIT0:fun(num,num) m:num)) (#BIT0:fun(num,num) n:num))) (#BIT0:fun(num,num) ((#-:fun(num,fun(num,num)) m:num) n:num)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#-:fun(num,fun(num,num)) (#BIT0:fun(num,num) m:num)) (#BIT1:fun(num,num) n:num))) (#PRE:fun(num,num) (#BIT0:fun(num,num) ((#-:fun(num,fun(num,num)) m:num) n:num))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#-:fun(num,fun(num,num)) (#BIT1:fun(num,num) m:num)) (#BIT0:fun(num,num) n:num))) (((#COND:fun(bool,fun(num,fun(num,num))) ((#<=:fun(num,fun(num,bool)) n:num) m:num)) (#BIT1:fun(num,num) ((#-:fun(num,fun(num,num)) m:num) n:num))) #_0:num))))))) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#-:fun(num,fun(num,num)) (#BIT1:fun(num,num) m:num)) (#BIT1:fun(num,num) n:num))) (#BIT0:fun(num,num) ((#-:fun(num,fun(num,num)) m:num) n:num))))))))))))))))
      #|ARITH =  |- ((#/\:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#NUMERAL:fun(num,num) #_0:num))) (#NUMERAL:fun(num,num) #_0:num))) ((#=:fun(num,fun(num,bool)) (#BIT0:fun(num,num) #_0:num)) #_0:num))) ((#/\:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) (#SUC:fun(num,num) (#NUMERAL:fun(num,num) n:num))) (#NUMERAL:fun(num,num) (#SUC:fun(num,num) n:num)))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) (#SUC:fun(num,num) #_0:num)) (#BIT1:fun(num,num) #_0:num))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) (#SUC:fun(num,num) (#BIT0:fun(num,num) n:num))) (#BIT1:fun(num,num) n:num))))) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) (#SUC:fun(num,num) (#BIT1:fun(num,num) n:num))) (#BIT0:fun(num,num) (#SUC:fun(num,num) n:num))))))))) ((#/\:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) (#PRE:fun(num,num) (#NUMERAL:fun(num,num) n:num))) (#NUMERAL:fun(num,num) (#PRE:fun(num,num) n:num)))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) (#PRE:fun(num,num) #_0:num)) #_0:num)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) (#PRE:fun(num,num) (#BIT0:fun(num,num) n:num))) (((#COND:fun(bool,fun(num,fun(num,num))) ((#=:fun(num,fun(num,bool)) n:num) #_0:num)) #_0:num) (#BIT1:fun(num,num) (#PRE:fun(num,num) n:num))))))) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) (#PRE:fun(num,num) (#BIT1:fun(num,num) n:num))) (#BIT0:fun(num,num) n:num)))))))) ((#/\:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#+:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) m:num)) (#NUMERAL:fun(num,num) n:num))) (#NUMERAL:fun(num,num) ((#+:fun(num,fun(num,num)) m:num) n:num)))))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) ((#+:fun(num,fun(num,num)) #_0:num) #_0:num)) #_0:num)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#+:fun(num,fun(num,num)) #_0:num) (#BIT0:fun(num,num) n:num))) (#BIT0:fun(num,num) n:num))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#+:fun(num,fun(num,num)) #_0:num) (#BIT1:fun(num,num) n:num))) (#BIT1:fun(num,num) n:num))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#+:fun(num,fun(num,num)) (#BIT0:fun(num,num) n:num)) #_0:num)) (#BIT0:fun(num,num) n:num))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#+:fun(num,fun(num,num)) (#BIT1:fun(num,num) n:num)) #_0:num)) (#BIT1:fun(num,num) n:num))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#+:fun(num,fun(num,num)) (#BIT0:fun(num,num) m:num)) (#BIT0:fun(num,num) n:num))) (#BIT0:fun(num,num) ((#+:fun(num,fun(num,num)) m:num) n:num)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#+:fun(num,fun(num,num)) (#BIT0:fun(num,num) m:num)) (#BIT1:fun(num,num) n:num))) (#BIT1:fun(num,num) ((#+:fun(num,fun(num,num)) m:num) n:num)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#+:fun(num,fun(num,num)) (#BIT1:fun(num,num) m:num)) (#BIT0:fun(num,num) n:num))) (#BIT1:fun(num,num) ((#+:fun(num,fun(num,num)) m:num) n:num)))))))) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#+:fun(num,fun(num,num)) (#BIT1:fun(num,num) m:num)) (#BIT1:fun(num,num) n:num))) (#BIT0:fun(num,num) (#SUC:fun(num,num) ((#+:fun(num,fun(num,num)) m:num) n:num)))))))))))))))))) ((#/\:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#*:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) m:num)) (#NUMERAL:fun(num,num) n:num))) (#NUMERAL:fun(num,num) ((#*:fun(num,fun(num,num)) m:num) n:num)))))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) ((#*:fun(num,fun(num,num)) #_0:num) #_0:num)) #_0:num)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#*:fun(num,fun(num,num)) #_0:num) (#BIT0:fun(num,num) n:num))) #_0:num)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#*:fun(num,fun(num,num)) #_0:num) (#BIT1:fun(num,num) n:num))) #_0:num)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#*:fun(num,fun(num,num)) (#BIT0:fun(num,num) n:num)) #_0:num)) #_0:num)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#*:fun(num,fun(num,num)) (#BIT1:fun(num,num) n:num)) #_0:num)) #_0:num)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#*:fun(num,fun(num,num)) (#BIT0:fun(num,num) m:num)) (#BIT0:fun(num,num) n:num))) (#BIT0:fun(num,num) (#BIT0:fun(num,num) ((#*:fun(num,fun(num,num)) m:num) n:num))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#*:fun(num,fun(num,num)) (#BIT0:fun(num,num) m:num)) (#BIT1:fun(num,num) n:num))) ((#+:fun(num,fun(num,num)) (#BIT0:fun(num,num) m:num)) (#BIT0:fun(num,num) (#BIT0:fun(num,num) ((#*:fun(num,fun(num,num)) m:num) n:num)))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#*:fun(num,fun(num,num)) (#BIT1:fun(num,num) m:num)) (#BIT0:fun(num,num) n:num))) ((#+:fun(num,fun(num,num)) (#BIT0:fun(num,num) n:num)) (#BIT0:fun(num,num) (#BIT0:fun(num,num) ((#*:fun(num,fun(num,num)) m:num) n:num)))))))))) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#*:fun(num,fun(num,num)) (#BIT1:fun(num,num) m:num)) (#BIT1:fun(num,num) n:num))) ((#+:fun(num,fun(num,num)) (#BIT1:fun(num,num) m:num)) ((#+:fun(num,fun(num,num)) (#BIT0:fun(num,num) n:num)) (#BIT0:fun(num,num) (#BIT0:fun(num,num) ((#*:fun(num,fun(num,num)) m:num) n:num)))))))))))))))))))) ((#/\:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#EXP:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) m:num)) (#NUMERAL:fun(num,num) n:num))) (#NUMERAL:fun(num,num) ((#EXP:fun(num,fun(num,num)) m:num) n:num)))))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) ((#EXP:fun(num,fun(num,num)) #_0:num) #_0:num)) (#BIT1:fun(num,num) #_0:num))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. ((#=:fun(num,fun(num,bool)) ((#EXP:fun(num,fun(num,num)) (#BIT0:fun(num,num) m:num)) #_0:num)) (#BIT1:fun(num,num) #_0:num))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. ((#=:fun(num,fun(num,bool)) ((#EXP:fun(num,fun(num,num)) (#BIT1:fun(num,num) m:num)) #_0:num)) (#BIT1:fun(num,num) #_0:num))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#EXP:fun(num,fun(num,num)) #_0:num) (#BIT0:fun(num,num) n:num))) ((#*:fun(num,fun(num,num)) ((#EXP:fun(num,fun(num,num)) #_0:num) n:num)) ((#EXP:fun(num,fun(num,num)) #_0:num) n:num)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#EXP:fun(num,fun(num,num)) (#BIT0:fun(num,num) m:num)) (#BIT0:fun(num,num) n:num))) ((#*:fun(num,fun(num,num)) ((#EXP:fun(num,fun(num,num)) (#BIT0:fun(num,num) m:num)) n:num)) ((#EXP:fun(num,fun(num,num)) (#BIT0:fun(num,num) m:num)) n:num)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#EXP:fun(num,fun(num,num)) (#BIT1:fun(num,num) m:num)) (#BIT0:fun(num,num) n:num))) ((#*:fun(num,fun(num,num)) ((#EXP:fun(num,fun(num,num)) (#BIT1:fun(num,num) m:num)) n:num)) ((#EXP:fun(num,fun(num,num)) (#BIT1:fun(num,num) m:num)) n:num)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#EXP:fun(num,fun(num,num)) #_0:num) (#BIT1:fun(num,num) n:num))) #_0:num)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#EXP:fun(num,fun(num,num)) (#BIT0:fun(num,num) m:num)) (#BIT1:fun(num,num) n:num))) ((#*:fun(num,fun(num,num)) (#BIT0:fun(num,num) m:num)) ((#*:fun(num,fun(num,num)) ((#EXP:fun(num,fun(num,num)) (#BIT0:fun(num,num) m:num)) n:num)) ((#EXP:fun(num,fun(num,num)) (#BIT0:fun(num,num) m:num)) n:num))))))))) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#EXP:fun(num,fun(num,num)) (#BIT1:fun(num,num) m:num)) (#BIT1:fun(num,num) n:num))) ((#*:fun(num,fun(num,num)) (#BIT1:fun(num,num) m:num)) ((#*:fun(num,fun(num,num)) ((#EXP:fun(num,fun(num,num)) (#BIT1:fun(num,num) m:num)) n:num)) ((#EXP:fun(num,fun(num,num)) (#BIT1:fun(num,num) m:num)) n:num)))))))))))))))))) ((#/\:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) (#EVEN:fun(num,bool) (#NUMERAL:fun(num,num) n:num))) (#EVEN:fun(num,bool) n:num))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(bool,fun(bool,bool)) (#EVEN:fun(num,bool) #_0:num)) #T:bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) (#EVEN:fun(num,bool) (#BIT0:fun(num,num) n:num))) #T:bool)))) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) (#EVEN:fun(num,bool) (#BIT1:fun(num,num) n:num))) #F:bool))))))) ((#/\:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) (#ODD:fun(num,bool) (#NUMERAL:fun(num,num) n:num))) (#ODD:fun(num,bool) n:num))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(bool,fun(bool,bool)) (#ODD:fun(num,bool) #_0:num)) #F:bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) (#ODD:fun(num,bool) (#BIT0:fun(num,num) n:num))) #F:bool)))) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) (#ODD:fun(num,bool) (#BIT1:fun(num,num) n:num))) #T:bool))))))) ((#/\:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) m:num)) (#NUMERAL:fun(num,num) n:num))) ((#=:fun(num,fun(num,bool)) m:num) n:num))))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) #_0:num) #_0:num)) #T:bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) (#BIT0:fun(num,num) n:num)) #_0:num)) ((#=:fun(num,fun(num,bool)) n:num) #_0:num))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) (#BIT1:fun(num,num) n:num)) #_0:num)) #F:bool)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) #_0:num) (#BIT0:fun(num,num) n:num))) ((#=:fun(num,fun(num,bool)) #_0:num) n:num))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) #_0:num) (#BIT1:fun(num,num) n:num))) #F:bool)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) (#BIT0:fun(num,num) m:num)) (#BIT0:fun(num,num) n:num))) ((#=:fun(num,fun(num,bool)) m:num) n:num))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) (#BIT0:fun(num,num) m:num)) (#BIT1:fun(num,num) n:num))) #F:bool)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) (#BIT1:fun(num,num) m:num)) (#BIT0:fun(num,num) n:num))) #F:bool)))))) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) (#BIT1:fun(num,num) m:num)) (#BIT1:fun(num,num) n:num))) ((#=:fun(num,fun(num,bool)) m:num) n:num)))))))))))))))) ((#/\:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) m:num)) (#NUMERAL:fun(num,num) n:num))) ((#<=:fun(num,fun(num,bool)) m:num) n:num))))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) #_0:num) #_0:num)) #T:bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#BIT0:fun(num,num) n:num)) #_0:num)) ((#<=:fun(num,fun(num,bool)) n:num) #_0:num))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#BIT1:fun(num,num) n:num)) #_0:num)) #F:bool)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) #_0:num) (#BIT0:fun(num,num) n:num))) #T:bool)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) #_0:num) (#BIT1:fun(num,num) n:num))) #T:bool)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#BIT0:fun(num,num) m:num)) (#BIT0:fun(num,num) n:num))) ((#<=:fun(num,fun(num,bool)) m:num) n:num))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#BIT0:fun(num,num) m:num)) (#BIT1:fun(num,num) n:num))) ((#<=:fun(num,fun(num,bool)) m:num) n:num))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#BIT1:fun(num,num) m:num)) (#BIT0:fun(num,num) n:num))) ((#<:fun(num,fun(num,bool)) m:num) n:num))))))) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#BIT1:fun(num,num) m:num)) (#BIT1:fun(num,num) n:num))) ((#<=:fun(num,fun(num,bool)) m:num) n:num)))))))))))))))) ((#/\:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) m:num)) (#NUMERAL:fun(num,num) n:num))) ((#<:fun(num,fun(num,bool)) m:num) n:num))))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) #_0:num) #_0:num)) #F:bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) (#BIT0:fun(num,num) n:num)) #_0:num)) #F:bool)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) (#BIT1:fun(num,num) n:num)) #_0:num)) #F:bool)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) #_0:num) (#BIT0:fun(num,num) n:num))) ((#<:fun(num,fun(num,bool)) #_0:num) n:num))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) #_0:num) (#BIT1:fun(num,num) n:num))) #T:bool)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) (#BIT0:fun(num,num) m:num)) (#BIT0:fun(num,num) n:num))) ((#<:fun(num,fun(num,bool)) m:num) n:num))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) (#BIT0:fun(num,num) m:num)) (#BIT1:fun(num,num) n:num))) ((#<=:fun(num,fun(num,bool)) m:num) n:num))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) (#BIT1:fun(num,num) m:num)) (#BIT0:fun(num,num) n:num))) ((#<:fun(num,fun(num,bool)) m:num) n:num))))))) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) (#BIT1:fun(num,num) m:num)) (#BIT1:fun(num,num) n:num))) ((#<:fun(num,fun(num,bool)) m:num) n:num)))))))))))))))) ((#/\:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#>=:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) n:num)) (#NUMERAL:fun(num,num) m:num))) ((#>=:fun(num,fun(num,bool)) n:num) m:num))))))) ((#/\:fun(bool,fun(bool,bool)) ((#>=:fun(num,fun(num,bool)) #_0:num) #_0:num)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#>=:fun(num,fun(num,bool)) #_0:num) (#BIT0:fun(num,num) n:num))) ((#>=:fun(num,fun(num,bool)) #_0:num) n:num))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. (#~:fun(bool,bool) ((#>=:fun(num,fun(num,bool)) #_0:num) (#BIT1:fun(num,num) n:num)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#>=:fun(num,fun(num,bool)) (#BIT0:fun(num,num) n:num)) #_0:num)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#>=:fun(num,fun(num,bool)) (#BIT1:fun(num,num) n:num)) #_0:num)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#>=:fun(num,fun(num,bool)) (#BIT0:fun(num,num) n:num)) (#BIT0:fun(num,num) m:num))) ((#>=:fun(num,fun(num,bool)) n:num) m:num))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#>=:fun(num,fun(num,bool)) (#BIT1:fun(num,num) n:num)) (#BIT0:fun(num,num) m:num))) ((#>=:fun(num,fun(num,bool)) n:num) m:num))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#>=:fun(num,fun(num,bool)) (#BIT0:fun(num,num) n:num)) (#BIT1:fun(num,num) m:num))) ((#>:fun(num,fun(num,bool)) n:num) m:num))))))) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#>=:fun(num,fun(num,bool)) (#BIT1:fun(num,num) n:num)) (#BIT1:fun(num,num) m:num))) ((#>=:fun(num,fun(num,bool)) n:num) m:num)))))))))))))))) ((#/\:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#>:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) n:num)) (#NUMERAL:fun(num,num) m:num))) ((#>:fun(num,fun(num,bool)) n:num) m:num))))))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#>:fun(num,fun(num,bool)) #_0:num) #_0:num))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. (#~:fun(bool,bool) ((#>:fun(num,fun(num,bool)) #_0:num) (#BIT0:fun(num,num) n:num)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. (#~:fun(bool,bool) ((#>:fun(num,fun(num,bool)) #_0:num) (#BIT1:fun(num,num) n:num)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#>:fun(num,fun(num,bool)) (#BIT0:fun(num,num) n:num)) #_0:num)) ((#>:fun(num,fun(num,bool)) n:num) #_0:num))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#>:fun(num,fun(num,bool)) (#BIT1:fun(num,num) n:num)) #_0:num)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#>:fun(num,fun(num,bool)) (#BIT0:fun(num,num) n:num)) (#BIT0:fun(num,num) m:num))) ((#>:fun(num,fun(num,bool)) n:num) m:num))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#>:fun(num,fun(num,bool)) (#BIT1:fun(num,num) n:num)) (#BIT0:fun(num,num) m:num))) ((#>=:fun(num,fun(num,bool)) n:num) m:num))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#>:fun(num,fun(num,bool)) (#BIT0:fun(num,num) n:num)) (#BIT1:fun(num,num) m:num))) ((#>:fun(num,fun(num,bool)) n:num) m:num))))))) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#>:fun(num,fun(num,bool)) (#BIT1:fun(num,num) n:num)) (#BIT1:fun(num,num) m:num))) ((#>:fun(num,fun(num,bool)) n:num) m:num)))))))))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#-:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) m:num)) (#NUMERAL:fun(num,num) n:num))) (#NUMERAL:fun(num,num) ((#-:fun(num,fun(num,num)) m:num) n:num)))))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) ((#-:fun(num,fun(num,num)) #_0:num) #_0:num)) #_0:num)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#-:fun(num,fun(num,num)) #_0:num) (#BIT0:fun(num,num) n:num))) #_0:num)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#-:fun(num,fun(num,num)) #_0:num) (#BIT1:fun(num,num) n:num))) #_0:num)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#-:fun(num,fun(num,num)) (#BIT0:fun(num,num) n:num)) #_0:num)) (#BIT0:fun(num,num) n:num))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#-:fun(num,fun(num,num)) (#BIT1:fun(num,num) n:num)) #_0:num)) (#BIT1:fun(num,num) n:num))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#-:fun(num,fun(num,num)) (#BIT0:fun(num,num) m:num)) (#BIT0:fun(num,num) n:num))) (#BIT0:fun(num,num) ((#-:fun(num,fun(num,num)) m:num) n:num)))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#-:fun(num,fun(num,num)) (#BIT0:fun(num,num) m:num)) (#BIT1:fun(num,num) n:num))) (#PRE:fun(num,num) (#BIT0:fun(num,num) ((#-:fun(num,fun(num,num)) m:num) n:num))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#-:fun(num,fun(num,num)) (#BIT1:fun(num,num) m:num)) (#BIT0:fun(num,num) n:num))) (((#COND:fun(bool,fun(num,fun(num,num))) ((#<=:fun(num,fun(num,bool)) n:num) m:num)) (#BIT1:fun(num,num) ((#-:fun(num,fun(num,num)) m:num) n:num))) #_0:num))))))) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#-:fun(num,fun(num,num)) (#BIT1:fun(num,num) m:num)) (#BIT1:fun(num,num) n:num))) (#BIT0:fun(num,num) ((#-:fun(num,fun(num,num)) m:num) n:num)))))))))))))))))))))))))))))
      #|EXP_2_NE_0 =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) ((#EXP:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) n:num)) (#NUMERAL:fun(num,num) #_0:num)))))
      #|types = num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = MEASURE WF minimal MOD DIV FACT - ODD EVEN MIN MAX > >= < <= EXP * + PRE BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 60
      #|reduce_add =  |- ((#=:fun(num,fun(num,bool)) ((#+:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) ((#*:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) ((#EXP:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))
      #|reduce_div =  |- ((#=:fun(num,fun(num,bool)) ((#DIV:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num))))
      #|reduce_mod =  |- ((#=:fun(num,fun(num,bool)) ((#MOD:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))
      #|reduce_big =  |- ((#=:fun(num,fun(num,bool)) ((#EXP:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
      #|reduce_sub =  |- ((#=:fun(num,fun(num,bool)) ((#-:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) (#NUMERAL:fun(num,num) #_0:num))
      #|reduce_le =  |- ((#=:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))))))))))))))))))))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))))))))))))))))))))))))) #T:bool)
      #|reduce_fact =  |- ((#=:fun(num,fun(num,bool)) (#FACT:fun(num,num) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))))))))))))))))
      #|Warning: inventing type variables
      #|counter_tyvar = zz_counter:'?1
      #|counter_genvar = _16736:bool
      #|
    ),
  )
}

// Load-fidelity test for define.ml: replays tools/ocaml_ref/define_ref.ml
// (keep in sync; refresh with tools/ocaml_ref/refresh_ref.py).

///|
using @testkit {stm, sthm}

///|
test "define matches define.ml" {
  let log = @testkit.Log::new()
  log.capture_reports()
  for
    th in [
      "simp", "theorems", "ind_defs", "class", "trivia", "canon", "meson", "firstorder",
      "metis", "thecops", "quot", "impconv", "pair", "compute", "nums", "recursion",
      "arith", "wf", "calc_num", "normalizer", "grobner", "ind_types", "lists", "realax",
      "calc_int", "realarith", "real", "calc_rat", "int", "sets", "iterate", "cart",
      "define",
    ] {
    log.show_theory_output(th)
  }
  log.show_theory_trace("define")
  log.capture_stdout()
  // BEGIN generated theorem list
  log.attempt("CASEWISE_DEF", () => sthm(@define.thm("CASEWISE_DEF")))
  log.attempt("CASEWISE", () => sthm(@define.thm("CASEWISE")))
  log.attempt("CASEWISE_CASES", () => sthm(@define.thm("CASEWISE_CASES")))
  log.attempt("CASEWISE_WORKS", () => sthm(@define.thm("CASEWISE_WORKS")))
  log.attempt("admissible", () => sthm(@define.thm("admissible")))
  log.attempt("tailadmissible", () => sthm(@define.thm("tailadmissible")))
  log.attempt("superadmissible", () => sthm(@define.thm("superadmissible")))
  log.attempt("MATCH_SEQPATTERN", () => sthm(@define.thm("MATCH_SEQPATTERN")))
  log.attempt("ADMISSIBLE_CONST", () => sthm(@define.thm("ADMISSIBLE_CONST")))
  log.attempt("ADMISSIBLE_BASE", () => sthm(@define.thm("ADMISSIBLE_BASE")))
  log.attempt("ADMISSIBLE_COMB", () => sthm(@define.thm("ADMISSIBLE_COMB")))
  log.attempt("ADMISSIBLE_RAND", () => sthm(@define.thm("ADMISSIBLE_RAND")))
  log.attempt("ADMISSIBLE_LAMBDA", () => sthm(@define.thm("ADMISSIBLE_LAMBDA")))
  log.attempt("ADMISSIBLE_NEST", () => sthm(@define.thm("ADMISSIBLE_NEST")))
  log.attempt("ADMISSIBLE_COND", () => sthm(@define.thm("ADMISSIBLE_COND")))
  log.attempt("ADMISSIBLE_MATCH", () => sthm(@define.thm("ADMISSIBLE_MATCH")))
  log.attempt("ADMISSIBLE_SEQPATTERN", () => {
    sthm(@define.thm("ADMISSIBLE_SEQPATTERN"))
  })
  log.attempt("ADMISSIBLE_UNGUARDED_PATTERN", () => {
    sthm(@define.thm("ADMISSIBLE_UNGUARDED_PATTERN"))
  })
  log.attempt("ADMISSIBLE_GUARDED_PATTERN", () => {
    sthm(@define.thm("ADMISSIBLE_GUARDED_PATTERN"))
  })
  log.attempt("ADMISSIBLE_NSUM", () => sthm(@define.thm("ADMISSIBLE_NSUM")))
  log.attempt("ADMISSIBLE_SUM", () => sthm(@define.thm("ADMISSIBLE_SUM")))
  log.attempt("ADMISSIBLE_MAP", () => sthm(@define.thm("ADMISSIBLE_MAP")))
  log.attempt("ADMISSIBLE_MATCH_SEQPATTERN", () => {
    sthm(@define.thm("ADMISSIBLE_MATCH_SEQPATTERN"))
  })
  log.attempt("ADMISSIBLE_IMP_SUPERADMISSIBLE", () => {
    sthm(@define.thm("ADMISSIBLE_IMP_SUPERADMISSIBLE"))
  })
  log.attempt("SUPERADMISSIBLE_CONST", () => {
    sthm(@define.thm("SUPERADMISSIBLE_CONST"))
  })
  log.attempt("SUPERADMISSIBLE_TAIL", () => {
    sthm(@define.thm("SUPERADMISSIBLE_TAIL"))
  })
  log.attempt("SUPERADMISSIBLE_COND", () => {
    sthm(@define.thm("SUPERADMISSIBLE_COND"))
  })
  log.attempt("SUPERADMISSIBLE_MATCH_SEQPATTERN", () => {
    sthm(@define.thm("SUPERADMISSIBLE_MATCH_SEQPATTERN"))
  })
  log.attempt("SUPERADMISSIBLE_MATCH_UNGUARDED_PATTERN", () => {
    sthm(@define.thm("SUPERADMISSIBLE_MATCH_UNGUARDED_PATTERN"))
  })
  log.attempt("SUPERADMISSIBLE_MATCH_GUARDED_PATTERN", () => {
    sthm(@define.thm("SUPERADMISSIBLE_MATCH_GUARDED_PATTERN"))
  })
  log.attempt("WF_REC_TAIL_GENERAL'", () => {
    sthm(@define.thm("WF_REC_TAIL_GENERAL'"))
  })
  log.attempt("WF_REC_CASES", () => sthm(@define.thm("WF_REC_CASES")))
  log.attempt("WF_REC_CASES'", () => sthm(@define.thm("WF_REC_CASES'")))
  log.attempt("RECURSION_CASEWISE", () => {
    sthm(@define.thm("RECURSION_CASEWISE"))
  })
  log.attempt("RECURSION_CASEWISE_PAIRWISE", () => {
    sthm(@define.thm("RECURSION_CASEWISE_PAIRWISE"))
  })
  log.attempt("SUPERADMISSIBLE_T", () => sthm(@define.thm("SUPERADMISSIBLE_T")))
  log.attempt("RECURSION_SUPERADMISSIBLE", () => {
    sthm(@define.thm("RECURSION_SUPERADMISSIBLE"))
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
  log.attempt("define_fib", () => {
    sthm(
      @define.define_(
        tm(
          "(fib : (Num) -> Num)((n : Num)) == (if n < 2 { 1 } else { fib(n - 1) + fib(n - 2) })",
        ),
      ),
    )
  })
  log.attempt("define_gcd", () => {
    sthm(
      @define.define_(
        tm(
          "(gcdx : (Num, Num) -> Num)((m : Num), (n : Num)) == (if n == 0 { m } else { gcdx(n, MOD(m, n)) })",
        ),
      ),
    )
  })
  log.attempt("define_pat", () => {
    sthm(
      @define.define_(
        tm(
          "(sumlist : (List[Num]) -> Num)(NIL) == 0 && sumlist(CONS((h : Num), (t : List[Num]))) == h + sumlist(t)",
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
      #|define quotations (111):
      #|  (CASEWISE : (List[((_) -> _, (_, _) -> _)], _, _) -> _)(NIL, (f : _), (x : _)) == select((y : _) => true) && CASEWISE(CONS((h : ((_) -> _, (_, _) -> _)), (t : List[((_) -> _, (_, _) -> _)])), f, x) == (if (\226\136\131 y : _, FST(h, y) == x) { SND(h, f, select((y : _) => FST(h, y) == x)) } else { CASEWISE(t, f, x) })
      #|  (CASEWISE : (List[((_) -> _, (_, _) -> _)], _, _) -> _)((NIL : List[((_) -> _, (_, _) -> _)]), (f : _), (x : _)) == select((y : _) => true) && CASEWISE(CONS(((s : (_) -> _), (t : (_, _) -> _)), (clauses : List[((_) -> _, (_, _) -> _)])), f, x) == (if (\226\136\131 y : _, s(y) == x) { t(f, select((y : _) => s(y) == x)) } else { CASEWISE(clauses, f, x) })
      #|  \226\136\128 clauses : List[((_) -> _, (_, _) -> _)], \226\136\128 c : _, \226\136\128 x : _, (\226\136\131 s : (_) -> _, \226\136\131 t : (_, _) -> _, \226\136\131 a : _, MEM((s, t), clauses) && s(a) == x && CASEWISE(clauses, c, x) == t(c, a)) || !(\226\136\131 s : (_) -> _, \226\136\131 t : (_, _) -> _, \226\136\131 a : _, MEM((s, t), clauses) && s(a) == x) && CASEWISE(clauses, c, x) == select((y : _) => true)
      #|  \226\136\128 clauses : List[((P) -> A, (C, P) -> B)], \226\136\128 c : C, (\226\136\128 s : (P) -> A, \226\136\128 t : (C, P) -> B, \226\136\128 s' : (P) -> A, \226\136\128 t' : (C, P) -> B, \226\136\128 x : P, \226\136\128 y : P, MEM((s, t), clauses) && MEM((s', t'), clauses) && s(x) == s'(y) \226\134\146 t(c, x) == t'(c, y)) \226\134\146 ALL(fn { (s, t) => \226\136\128 x : P, CASEWISE(clauses, c, s(x)) == t(c, x) }, clauses)
      #|  (admissible : ((_, _) -> Bool, ((_) -> _, _) -> Bool, (_) -> _, ((_) -> _, _) -> _) -> Bool)((op_lt_lt : (_, _) -> Bool), (p : ((_) -> _, _) -> Bool), (s : (_) -> _), (t : ((_) -> _, _) -> _)) == (\226\136\128 f : (_) -> _, \226\136\128 g : (_) -> _, \226\136\128 a : _, p(f, a) && p(g, a) && (\226\136\128 z : _, op_lt_lt(z, s(a)) \226\134\146 f(z) == g(z)) \226\134\146 t(f, a) == t(g, a))
      #|  (tailadmissible : ((A, A) -> Bool, ((A) -> B, P) -> Bool, (P) -> A, ((A) -> B, P) -> B) -> Bool)((op_lt_lt : (A, A) -> Bool), (p : ((A) -> B, P) -> Bool), (s : (P) -> A), (t : ((A) -> B, P) -> B)) == (\226\136\131 P : ((A) -> B, P) -> Bool, \226\136\131 G : ((A) -> B, P) -> A, \226\136\131 H : ((A) -> B, P) -> B, (\226\136\128 f : (A) -> B, \226\136\128 a : P, \226\136\128 y : A, P(f, a) && op_lt_lt(y, G(f, a)) \226\134\146 op_lt_lt(y, s(a))) && (\226\136\128 f : (A) -> B, \226\136\128 g : (A) -> B, \226\136\128 a : P, (\226\136\128 z : A, op_lt_lt(z, s(a)) \226\134\146 f(z) == g(z)) \226\134\146 P(f, a) == P(g, a) && G(f, a) == G(g, a) && H(f, a) == H(g, a)) && (\226\136\128 f : (A) -> B, \226\136\128 a : P, p(f, a) \226\134\146 t(f, a) == (if P(f, a) { f(G(f, a)) } else { H(f, a) })))
      #|  (superadmissible : ((_, _) -> Bool, ((_) -> _, _) -> Bool, (_) -> _, ((_) -> _, _) -> _) -> Bool)((op_lt_lt : (_, _) -> Bool), (p : ((_) -> _, _) -> Bool), (s : (_) -> _), (t : ((_) -> _, _) -> _)) == (admissible(op_lt_lt, (f : (_) -> _) => (a : _) => true, s, p) \226\134\146 tailadmissible(op_lt_lt, p, s, t))
      #|  _MATCH((x : _), _SEQPATTERN((r : (_, _) -> Bool), (s : (_, _) -> Bool))) == (if (\226\136\131 y : _, r(x, y)) { _MATCH(x, r) } else { _MATCH(x, s) })
      #|  \226\136\128 p : ((_) -> _, _) -> Bool, \226\136\128 s : (_) -> _, \226\136\128 c : (_) -> _, admissible((op_lt_lt : (_, _) -> Bool), p, s, (f : (_) -> _) => c)
      #|  \226\136\128 `<<` : (A, A) -> Bool, \226\136\128 p : ((A) -> B, P) -> Bool, \226\136\128 s : (P) -> A, \226\136\128 t : (P) -> A, (\226\136\128 f : (A) -> B, \226\136\128 a : P, p(f, a) \226\134\146 `<<`(t(a), s(a))) \226\134\146 admissible(`<<`, p, s, (f : (A) -> B) => (x : P) => f(t(x)))
      #|  \226\136\128 `<<` : (A, A) -> Bool, \226\136\128 p : ((A) -> B, P) -> Bool, \226\136\128 s : (P) -> A, \226\136\128 g : ((A) -> B, P, C) -> D, \226\136\128 y : ((A) -> B, P) -> C, admissible(`<<`, p, s, g) && admissible(`<<`, p, s, y) \226\134\146 admissible(`<<`, p, s, (f : (A) -> B) => (x : P) => g(f, x, y(f, x)))
      #|  \226\136\128 `<<` : (A, A) -> Bool, \226\136\128 p : ((A) -> B, P) -> Bool, \226\136\128 s : (P) -> A, \226\136\128 g : (P, C) -> D, \226\136\128 y : ((A) -> B, P) -> C, admissible(`<<`, p, s, y) \226\134\146 admissible(`<<`, p, s, (f : (A) -> B) => (x : P) => g(x, y(f, x)))
      #|  \226\136\128 `<<` : (A, A) -> Bool, \226\136\128 p : ((A) -> B, P) -> Bool, \226\136\128 s : (P) -> A, \226\136\128 t : ((A) -> B, C, P) -> Bool, admissible(`<<`, (f : (A) -> B) => fn { (u, x) => p(f, x) }, fn { (u, x) => s(x) }, (f : (A) -> B) => fn { (u, x) => t(f, u, x) }) \226\134\146 admissible(`<<`, p, s, (f : (A) -> B) => (x : P) => (u : C) => t(f, u, x))
      #|  \226\136\128 `<<` : (A, A) -> Bool, \226\136\128 p : ((A) -> B, P) -> Bool, \226\136\128 s : (P) -> A, \226\136\128 t : ((A) -> B, P) -> A, admissible(`<<`, p, s, t) && (\226\136\128 f : (A) -> B, \226\136\128 a : P, p(f, a) \226\134\146 `<<`(t(f, a), s(a))) \226\134\146 admissible(`<<`, p, s, (f : (A) -> B) => (x : P) => f(t(f, x)))
      #|  \226\136\128 `<<` : (_, _) -> Bool, \226\136\128 p : ((_) -> _, P) -> Bool, \226\136\128 P : ((_) -> _, P) -> Bool, \226\136\128 s : (P) -> _, \226\136\128 h : ((_) -> _, P) -> _, \226\136\128 k : ((_) -> _, P) -> _, admissible(`<<`, p, s, P) && admissible(`<<`, (f : (_) -> _) => (x : P) => p(f, x) && P(f, x), s, h) && admissible(`<<`, (f : (_) -> _) => (x : P) => p(f, x) && !P(f, x), s, k) \226\134\146 admissible(`<<`, p, s, (f : (_) -> _) => (x : P) => if P(f, x) { h(f, x) } else { k(f, x) })
      #|  \226\136\128 `<<` : (_, _) -> Bool, \226\136\128 p : ((_) -> _, P) -> Bool, \226\136\128 s : (P) -> _, \226\136\128 e : ((_) -> _, P) -> _, \226\136\128 c : ((_) -> _, P, _, _) -> Bool, admissible(`<<`, p, s, e) && admissible(`<<`, p, s, (f : (_) -> _) => (x : P) => c(f, x, e(f, x))) \226\134\146 admissible(`<<`, p, s, (f : (_) -> _) => (x : P) => _MATCH(e(f, x), c(f, x)))
      #|  \226\136\128 `<<` : (_, _) -> Bool, \226\136\128 p : ((_) -> _, P) -> Bool, \226\136\128 s : (P) -> _, \226\136\128 c1 : ((_) -> _, P, _, _) -> Bool, \226\136\128 c2 : ((_) -> _, P, _, _) -> Bool, \226\136\128 e : ((_) -> _, P) -> _, admissible(`<<`, p, s, (f : (_) -> _) => (x : P) => \226\136\131 y : _, c1(f, x, e(f, x), y)) && admissible(`<<`, (f : (_) -> _) => (x : P) => p(f, x) && (\226\136\131 y : _, c1(f, x, e(f, x), y)), s, (f : (_) -> _) => (x : P) => c1(f, x, e(f, x))) && admissible(`<<`, (f : (_) -> _) => (x : P) => p(f, x) && !(\226\136\131 y : _, c1(f, x, e(f, x), y)), s, (f : (_) -> _) => (x : P) => c2(f, x, e(f, x))) \226\134\146 admissible(`<<`, p, s, (f : (_) -> _) => (x : P) => _SEQPATTERN(c1(f, x), c2(f, x), e(f, x)))
      #|  (a : Bool) == (a' : Bool) && (a && a' \226\134\146 (b : Bool) == (b' : Bool)) \226\134\146 (a && b) == (a' && b')
      #|  \226\136\128 `<<` : (_, _) -> Bool, \226\136\128 p : ((_) -> _, P) -> Bool, \226\136\128 s : (P) -> _, \226\136\128 pat : ((_) -> _, P) -> _, \226\136\128 e : ((_) -> _, P) -> _, \226\136\128 t : ((_) -> _, P) -> _, \226\136\128 y : ((_) -> _, P) -> _, admissible(`<<`, p, s, pat) && admissible(`<<`, p, s, e) && admissible(`<<`, (f : (_) -> _) => (x : P) => p(f, x) && pat(f, x) == e(f, x), s, t) && admissible(`<<`, (f : (_) -> _) => (x : P) => p(f, x) && pat(f, x) == e(f, x), s, y) \226\134\146 admissible(`<<`, p, s, (f : (_) -> _) => (x : P) => _UNGUARDED_PATTERN(GEQ(pat(f, x), e(f, x)), GEQ(t(f, x), y(f, x))))
      #|  (x : _) == (x' : _) && (y : _) == (y' : _) \226\134\146 (x == y) == (x' == y')
      #|  (a : Bool) == (a' : Bool) && (a && a' \226\134\146 (b : Bool) == (b' : Bool)) \226\134\146 (a && b) == (a' && b')
      #|  \226\136\128 `<<` : (_, _) -> Bool, \226\136\128 p : ((_) -> _, P) -> Bool, \226\136\128 s : (P) -> _, \226\136\128 pat : ((_) -> _, P) -> _, \226\136\128 q : ((_) -> _, P) -> Bool, \226\136\128 e : ((_) -> _, P) -> _, \226\136\128 t : ((_) -> _, P) -> _, \226\136\128 y : ((_) -> _, P) -> _, admissible(`<<`, p, s, pat) && admissible(`<<`, p, s, e) && admissible(`<<`, (f : (_) -> _) => (x : P) => p(f, x) && pat(f, x) == e(f, x) && q(f, x), s, t) && admissible(`<<`, (f : (_) -> _) => (x : P) => p(f, x) && pat(f, x) == e(f, x), s, q) && admissible(`<<`, (f : (_) -> _) => (x : P) => p(f, x) && pat(f, x) == e(f, x) && q(f, x), s, y) \226\134\146 admissible(`<<`, p, s, (f : (_) -> _) => (x : P) => _GUARDED_PATTERN(GEQ(pat(f, x), e(f, x)), q(f, x), GEQ(t(f, x), y(f, x))))
      #|  \226\136\128 `<<` : (B, A) -> Bool, \226\136\128 p : ((B) -> C, P) -> Bool, \226\136\128 s : (P) -> A, \226\136\128 h : ((B) -> C, P, Num) -> Num, \226\136\128 a : (P) -> Num, \226\136\128 b : (P) -> Num, admissible(`<<`, (f : (B) -> C) => fn { (k, x) => a(x) <= k && k <= b(x) && p(f, x) }, fn { (k, x) => s(x) }, (f : (B) -> C) => fn { (k, x) => h(f, x, k) }) \226\134\146 admissible(`<<`, p, s, (f : (B) -> C) => (x : P) => nsum(op_dot_dot(a(x), b(x)), h(f, x)))
      #|  \226\136\128 `<<` : (B, A) -> Bool, \226\136\128 p : ((B) -> C, P) -> Bool, \226\136\128 s : (P) -> A, \226\136\128 h : ((B) -> C, P, Num) -> Real, \226\136\128 a : (P) -> Num, \226\136\128 b : (P) -> Num, admissible(`<<`, (f : (B) -> C) => fn { (k, x) => a(x) <= k && k <= b(x) && p(f, x) }, fn { (k, x) => s(x) }, (f : (B) -> C) => fn { (k, x) => h(f, x, k) }) \226\134\146 admissible(`<<`, p, s, (f : (B) -> C) => (x : P) => sum(op_dot_dot(a(x), b(x)), h(f, x)))
      #|  (x : List[_]) == (y : List[_]) && MAP((f : (_) -> _), x) == MAP((g : (_) -> _), x) \226\134\146 MAP(f, x) == MAP(g, y)
      #|  \226\136\128 `<<` : (A, _) -> Bool, \226\136\128 p : ((A) -> B, P) -> Bool, \226\136\128 s : (P) -> _, \226\136\128 h : ((A) -> B, P, _) -> _, \226\136\128 l : ((A) -> B, P) -> List[_], admissible(`<<`, p, s, l) && admissible(`<<`, (f : (A) -> B) => fn { (y, x) => p(f, x) && MEM(y, l(f, x)) }, fn { (y, x) => s(x) }, (f : (A) -> B) => fn { (y, x) => h(f, x, y) }) \226\134\146 admissible(`<<`, p, s, (f : (A) -> B) => (x : P) => MAP(h(f, x), l(f, x)))
      #|  \226\136\128 `<<` : (_, _) -> Bool, \226\136\128 p : ((_) -> _, P) -> Bool, \226\136\128 s : (P) -> _, \226\136\128 c1 : ((_) -> _, P, _, _) -> Bool, \226\136\128 c2 : ((_) -> _, P, _, _) -> Bool, \226\136\128 e : ((_) -> _, P) -> _, admissible(`<<`, p, s, (f : (_) -> _) => (x : P) => \226\136\131 y : _, c1(f, x, e(f, x), y)) && admissible(`<<`, (f : (_) -> _) => (x : P) => p(f, x) && (\226\136\131 y : _, c1(f, x, e(f, x), y)), s, (f : (_) -> _) => (x : P) => _MATCH(e(f, x), c1(f, x))) && admissible(`<<`, (f : (_) -> _) => (x : P) => p(f, x) && !(\226\136\131 y : _, c1(f, x, e(f, x), y)), s, (f : (_) -> _) => (x : P) => _MATCH(e(f, x), c2(f, x))) \226\134\146 admissible(`<<`, p, s, (f : (_) -> _) => (x : P) => _MATCH(e(f, x), _SEQPATTERN(c1(f, x), c2(f, x))))
      #|  (f : (A) -> B) => (a : P) => if (p : ((A) -> B, P) -> Bool)(f, a) { (t : ((A) -> B, P) -> B)(f, a) } else { (fixed : B) }
      #|  (f : (A) -> B) => (anything : (P) -> A)
      #|  (f : (A) -> B) => (x : P) => false
      #|  \226\136\128 `<<` : (A, A) -> Bool, \226\136\128 p : ((A) -> B, P) -> Bool, \226\136\128 s : (P) -> A, \226\136\128 t : ((A) -> B, P) -> B, admissible(`<<`, p, s, t) \226\134\146 superadmissible(`<<`, p, s, t)
      #|  \226\136\128 p : ((_) -> _, _) -> Bool, \226\136\128 s : (_) -> _, \226\136\128 c : (_) -> _, superadmissible((op_lt_lt : (_, _) -> Bool), p, s, (f : (_) -> _) => c)
      #|  (f : (A) -> B) => (anything : (P) -> B)
      #|  (f : (A) -> B) => (a : P) => if (p : ((A) -> B, P) -> Bool)(f, a) { (t : ((A) -> B, P) -> A)(f, a) } else { (s : (P) -> A)(a) }
      #|  (f : (A) -> B) => (x : P) => true
      #|  \226\136\128 `<<` : (A, A) -> Bool, \226\136\128 p : ((A) -> B, P) -> Bool, \226\136\128 s : (P) -> A, \226\136\128 t : ((A) -> B, P) -> A, admissible(`<<`, p, s, t) && (\226\136\128 f : (A) -> B, \226\136\128 a : P, p(f, a) \226\134\146 (\226\136\128 y : A, `<<`(y, t(f, a)) \226\134\146 `<<`(y, s(a)))) \226\134\146 superadmissible(`<<`, p, s, (f : (A) -> B) => (x : P) => f(t(f, x)))
      #|  ((a1 : Bool) && (b1 : Bool) && (c1 : Bool) \226\134\146 (a2 : Bool) && (b2 : Bool) && (c2 : Bool) \226\134\146 (x : Bool)) == ((a1 && a2) && (b1 && b2) && c1 && c2 \226\134\146 x)
      #|  (H2 : ((A) -> B, P) -> B)
      #|  (G2 : ((A) -> B, P) -> A)
      #|  (P2 : ((A) -> B, P) -> Bool)
      #|  (H1 : ((A) -> B, P) -> B)
      #|  (G1 : ((A) -> B, P) -> A)
      #|  (P1 : ((A) -> B, P) -> Bool)
      #|  \226\136\128 `<<` : (A, A) -> Bool, \226\136\128 p : ((A) -> B, P) -> Bool, \226\136\128 P : ((A) -> B, P) -> Bool, \226\136\128 s : (P) -> A, \226\136\128 h : ((A) -> B, P) -> B, \226\136\128 k : ((A) -> B, P) -> B, admissible(`<<`, p, s, P) && superadmissible(`<<`, (f : (A) -> B) => (x : P) => p(f, x) && P(f, x), s, h) && superadmissible(`<<`, (f : (A) -> B) => (x : P) => p(f, x) && !P(f, x), s, k) \226\134\146 superadmissible(`<<`, p, s, (f : (A) -> B) => (x : P) => if P(f, x) { h(f, x) } else { k(f, x) })
      #|  (f : (A) -> B) => (a : P) => if (p : ((A) -> B, P) -> Bool)(f, a) { if (P : ((A) -> B, P) -> Bool)(f, a) { (H2 : ((A) -> B, P) -> B)(f, a) } else { (H1 : ((A) -> B, P) -> B)(f, a) } } else { (w : B) }
      #|  (f : (A) -> B) => (a : P) => if (p : ((A) -> B, P) -> Bool)(f, a) { if (P : ((A) -> B, P) -> Bool)(f, a) { (G2 : ((A) -> B, P) -> A)(f, a) } else { (G1 : ((A) -> B, P) -> A)(f, a) } } else { (z : A) }
      #|  (f : (A) -> B) => (a : P) => if (p : ((A) -> B, P) -> Bool)(f, a) { if (P : ((A) -> B, P) -> Bool)(f, a) { (P2 : ((A) -> B, P) -> Bool)(f, a) } else { (P1 : ((A) -> B, P) -> Bool)(f, a) } } else { false }
      #|  \226\136\128 `<<` : (_, _) -> Bool, \226\136\128 p : ((_) -> _, P) -> Bool, \226\136\128 s : (P) -> _, \226\136\128 c1 : ((_) -> _, P, _, _) -> Bool, \226\136\128 c2 : ((_) -> _, P, _, _) -> Bool, \226\136\128 e : ((_) -> _, P) -> _, admissible(`<<`, p, s, (f : (_) -> _) => (x : P) => \226\136\131 y : _, c1(f, x, e(f, x), y)) && superadmissible(`<<`, (f : (_) -> _) => (x : P) => p(f, x) && (\226\136\131 y : _, c1(f, x, e(f, x), y)), s, (f : (_) -> _) => (x : P) => _MATCH(e(f, x), c1(f, x))) && superadmissible(`<<`, (f : (_) -> _) => (x : P) => p(f, x) && !(\226\136\131 y : _, c1(f, x, e(f, x), y)), s, (f : (_) -> _) => (x : P) => _MATCH(e(f, x), c2(f, x))) \226\134\146 superadmissible(`<<`, p, s, (f : (_) -> _) => (x : P) => _MATCH(e(f, x), _SEQPATTERN(c1(f, x), c2(f, x))))
      #|  (f : (A) -> B) => (x : P) => select((z : B) => false)
      #|  (f : (A) -> B) => (x : P) => (arg : (P, Q) -> A)(x, select((t : Q) => (pat : (Q) -> D)(t) == (e : (P) -> D)(x)))
      #|  (f : (A) -> B) => (x : P) => (p : ((A) -> B, P) -> Bool)(f, x) && (\226\136\131 t : Q, (pat : (Q) -> D)(t) == (e : (P) -> D)(x))
      #|  \226\136\128 f : (A) -> B, \226\136\128 x : P, (p : ((A) -> B, P) -> Bool)(f, x) \226\134\146 existsunique((v : B) => \226\136\131 t : Q, (pat : (Q) -> D)(t) == (e : (P) -> D)(x) && f((arg : (P, Q) -> A)(x, t)) == v) == (\226\136\131 t : Q, pat(t) == e(x))
      #|  \226\136\128 `<<` : (A, A) -> Bool, \226\136\128 p : ((A) -> B, P) -> Bool, \226\136\128 s : (P) -> A, \226\136\128 e : (P) -> D, \226\136\128 pat : (Q) -> D, \226\136\128 arg : (P, Q) -> A, (\226\136\128 f : (A) -> B, \226\136\128 a : P, \226\136\128 t : Q, \226\136\128 u : Q, p(f, a) && pat(t) == e(a) && pat(u) == e(a) \226\134\146 arg(a, t) == arg(a, u)) && (\226\136\128 f : (A) -> B, \226\136\128 a : P, \226\136\128 t : Q, p(f, a) && pat(t) == e(a) \226\134\146 (\226\136\128 y : A, `<<`(y, arg(a, t)) \226\134\146 `<<`(y, s(a)))) \226\134\146 superadmissible(`<<`, p, s, (f : (A) -> B) => (x : P) => _MATCH(e(x), (u : D) => (v : B) => \226\136\131 t : Q, _UNGUARDED_PATTERN(GEQ(pat(t), u), GEQ(f(arg(x, t)), v))))
      #|  (f : (A) -> B) => (x : P) => select((z : B) => false)
      #|  (f : (A) -> B) => (x : P) => (arg : (P, Q) -> A)(x, select((t : Q) => (pat : (Q) -> D)(t) == (e : (P) -> D)(x) && (q : (P, Q) -> Bool)(x, t)))
      #|  (f : (A) -> B) => (x : P) => (p : ((A) -> B, P) -> Bool)(f, x) && (\226\136\131 t : Q, (pat : (Q) -> D)(t) == (e : (P) -> D)(x) && (q : (P, Q) -> Bool)(x, t))
      #|  \226\136\128 f : (A) -> B, \226\136\128 x : P, (p : ((A) -> B, P) -> Bool)(f, x) \226\134\146 existsunique((v : B) => \226\136\131 t : Q, (pat : (Q) -> D)(t) == (e : (P) -> D)(x) && (q : (P, Q) -> Bool)(x, t) && f((arg : (P, Q) -> A)(x, t)) == v) == (\226\136\131 t : Q, pat(t) == e(x) && q(x, t))
      #|  \226\136\128 `<<` : (A, A) -> Bool, \226\136\128 p : ((A) -> B, P) -> Bool, \226\136\128 s : (P) -> A, \226\136\128 e : (P) -> D, \226\136\128 pat : (Q) -> D, \226\136\128 q : (P, Q) -> Bool, \226\136\128 arg : (P, Q) -> A, (\226\136\128 f : (A) -> B, \226\136\128 a : P, \226\136\128 t : Q, \226\136\128 u : Q, p(f, a) && pat(t) == e(a) && q(a, t) && pat(u) == e(a) && q(a, u) \226\134\146 arg(a, t) == arg(a, u)) && (\226\136\128 f : (A) -> B, \226\136\128 a : P, \226\136\128 t : Q, p(f, a) && q(a, t) && pat(t) == e(a) \226\134\146 (\226\136\128 y : A, `<<`(y, arg(a, t)) \226\134\146 `<<`(y, s(a)))) \226\134\146 superadmissible(`<<`, p, s, (f : (A) -> B) => (x : P) => _MATCH(e(x), (u : D) => (v : B) => \226\136\131 t : Q, _GUARDED_PATTERN(GEQ(pat(t), u), q(x, t), GEQ(f(arg(x, t)), v))))
      #|  \226\136\128 P : ((_) -> _, _) -> Bool, \226\136\128 G : ((_) -> _, _) -> _, \226\136\128 H : ((_) -> _, _) -> _, \226\136\128 H' : ((_) -> _, _) -> _, WF((op_lt_lt : (_, _) -> Bool)) && (\226\136\128 f : (_) -> _, \226\136\128 g : (_) -> _, \226\136\128 x : _, (\226\136\128 z : _, op_lt_lt(z, x) \226\134\146 f(z) == g(z)) \226\134\146 P(f, x) == P(g, x) && G(f, x) == G(g, x) && H'(f, x) == H'(g, x)) && (\226\136\128 f : (_) -> _, \226\136\128 x : _, \226\136\128 y : _, P(f, x) && op_lt_lt(y, G(f, x)) \226\134\146 op_lt_lt(y, x)) && (\226\136\128 f : (_) -> _, \226\136\128 x : _, H(f, x) == (if P(f, x) { f(G(f, x)) } else { H'(f, x) })) \226\134\146 (\226\136\131 f : (_) -> _, \226\136\128 x : _, f(x) == H(f, x))
      #|  (f : (A) -> B) => (x : A) => if (\226\136\131 y : P, (s : (P) -> A)(y) == x) { (H2 : ((A) -> B, P) -> B)(f, select((y : P) => s(y) == x)) } else { (H1 : ((A) -> B, A) -> B)(f, x) }
      #|  (f : (A) -> B) => (x : A) => if (\226\136\131 y : P, (s : (P) -> A)(y) == x) { (G2 : ((A) -> B, P) -> A)(f, select((y : P) => s(y) == x)) } else { (G1 : ((A) -> B, A) -> A)(f, x) }
      #|  (f : (A) -> B) => (x : A) => if (\226\136\131 y : P, (s : (P) -> A)(y) == x) { (P2 : ((A) -> B, P) -> Bool)(f, select((y : P) => s(y) == x)) } else { (P1 : ((A) -> B, A) -> Bool)(f, x) }
      #|  (H2 : ((A) -> B, P) -> B)
      #|  (G2 : ((A) -> B, P) -> A)
      #|  (P2 : ((A) -> B, P) -> Bool)
      #|  (H1 : ((A) -> B, A) -> B)
      #|  (G1 : ((A) -> B, A) -> A)
      #|  (P1 : ((A) -> B, A) -> Bool)
      #|  (clauses : List[((P) -> A, ((A) -> B, P) -> B)])
      #|  (t : ((A) -> B, P) -> B)
      #|  (s : (P) -> A)
      #|  (f : (A) -> B) => (x : A) => select((y : B) => true)
      #|  (f : (A) -> B) => (anything : (A) -> A)
      #|  (f : (A) -> B) => (x : A) => false
      #|  (clauses : List[((P) -> A, ((A) -> B, P) -> B)])
      #|  (clauses : List[((P) -> A, ((A) -> B, P) -> B)])
      #|  \226\136\128 `<<` : (A, A) -> Bool, \226\136\128 clauses : List[((P) -> A, ((A) -> B, P) -> B)], WF(`<<`) && ALL(fn { (s, t) => \226\136\131 P : ((A) -> B, P) -> Bool, \226\136\131 G : ((A) -> B, P) -> A, \226\136\131 H : ((A) -> B, P) -> B, (\226\136\128 f : (A) -> B, \226\136\128 a : P, \226\136\128 y : A, P(f, a) && `<<`(y, G(f, a)) \226\134\146 `<<`(y, s(a))) && (\226\136\128 f : (A) -> B, \226\136\128 g : (A) -> B, \226\136\128 a : P, (\226\136\128 z : A, `<<`(z, s(a)) \226\134\146 f(z) == g(z)) \226\134\146 P(f, a) == P(g, a) && G(f, a) == G(g, a) && H(f, a) == H(g, a)) && (\226\136\128 f : (A) -> B, \226\136\128 a : P, t(f, a) == (if P(f, a) { f(G(f, a)) } else { H(f, a) })) }, clauses) \226\134\146 (\226\136\131 f : (A) -> B, \226\136\128 x : A, f(x) == CASEWISE(clauses, f, x))
      #|  \226\136\128 `<<` : (A, A) -> Bool, \226\136\128 clauses : List[((_) -> A, ((A) -> B, _) -> B)], WF(`<<`) && ALL(fn { (s, t) => tailadmissible(`<<`, (f : (A) -> B) => (a : _) => true, s, t) }, clauses) \226\134\146 (\226\136\131 f : (A) -> B, \226\136\128 x : A, f(x) == CASEWISE(clauses, f, x))
      #|  \226\136\128 clauses : List[((P) -> A, ((A) -> B, P) -> B)], (\226\136\131 `<<` : (A, A) -> Bool, WF(`<<`) && ALL(fn { (s, t) => tailadmissible(`<<`, (f : (A) -> B) => (a : P) => true, s, t) }, clauses)) && (\226\136\128 s : (P) -> A, \226\136\128 t : ((A) -> B, P) -> B, \226\136\128 s' : (P) -> A, \226\136\128 t' : ((A) -> B, P) -> B, \226\136\128 f : (A) -> B, \226\136\128 x : P, \226\136\128 y : P, MEM((s, t), clauses) && MEM((s', t'), clauses) \226\134\146 s(x) == s'(y) \226\134\146 t(f, x) == t'(f, y)) \226\134\146 (\226\136\131 f : (A) -> B, ALL(fn { (s, t) => \226\136\128 x : P, f(s(x)) == t(f, x) }, clauses))
      #|  \226\136\128 P : (_, _) -> Bool, (\226\136\128 x : _, \226\136\128 y : _, P(x, y) \226\134\146 P(y, x)) \226\134\146 (\226\136\128 l : List[_], (\226\136\128 x : _, \226\136\128 y : _, MEM(x, l) && MEM(y, l) \226\134\146 P(x, y)) == (ALL((x : _) => P(x, x), l) && PAIRWISE(P, l)))
      #|  ((x : (_, _)) => (P : ((_, _)) -> _)(x)) == GABS((f : ((_, _)) -> _) => \226\136\128 a : _, \226\136\128 b : _, GEQ(f((a, b)), P((a, b))))
      #|  fn { (s, t) => fn { (s', t') => \226\136\128 c : _, \226\136\128 x : A, \226\136\128 y : A, s(x) == s'(y) \226\134\146 t(c, x) == t'(c, y) } }
      #|  \226\136\128 clauses : List[((_) -> _, ((_) -> _, _) -> _)], (\226\136\131 `<<` : (_, _) -> Bool, WF(`<<`) && ALL(fn { (s, t) => tailadmissible(`<<`, (f : (_) -> _) => (a : _) => true, s, t) }, clauses)) && ALL(fn { (s, t) => \226\136\128 f : (_) -> _, \226\136\128 x : _, \226\136\128 y : _, s(x) == s(y) \226\134\146 t(f, x) == t(f, y) }, clauses) && PAIRWISE(fn { (s, t) => fn { (s', t') => \226\136\128 f : (_) -> _, \226\136\128 x : _, \226\136\128 y : _, s(x) == s'(y) \226\134\146 t(f, x) == t'(f, y) } }, clauses) \226\134\146 (\226\136\131 f : (_) -> _, ALL(fn { (s, t) => \226\136\128 x : _, f(s(x)) == t(f, x) }, clauses))
      #|  superadmissible((op_lt_lt : (_, _) -> Bool), (f : (_) -> _) => (x : _) => true, (s : (_) -> _), (t : ((_) -> _, _) -> _)) == tailadmissible(op_lt_lt, (f : (_) -> _) => (x : _) => true, s, t)
      #|  EVEN
      #|  (2 * (m : Num) + 2 == 2 * (n : Num) + 1) == false && (2 * m + 1 == 2 * n + 2) == false && (2 * m == 2 * n + 1) == false && (2 * m + 1 == 2 * n) == false && (2 * m == SUC(2 * n)) == false && (SUC(2 * m) == 2 * n) == false
      #|  (1 == (m : Num) + (n : Num)) == (m == 1 && n == 0 || m == 0 && n == 1)
      #|  ((m : Num) + (n : Num) == 1) == (m == 1 && n == 0 || m == 0 && n == 1)
      #|  ((a : Bool) == false && (b : Bool) == b \226\134\146 (a \226\134\146 b) == true) && (a == (a' : Bool) && (a' \226\134\146 b == true) \226\134\146 (a \226\134\146 b) == true) && (a == a' && (a' \226\134\146 b == (b' : Bool)) \226\134\146 (a \226\134\146 b) == (a' \226\134\146 b'))
      #|  false
      #|  op_slash_bslash
      #|  (\226\136\131 y : _, _UNGUARDED_PATTERN(GEQ((s : _), (t : _)), GEQ((z : _), y))) == (s == t) && (\226\136\131 y : _, _GUARDED_PATTERN(GEQ(s, t), (g : Bool), GEQ(z, y))) == (g && s == t)
      #|  (\226\136\128 z : (_, _), GEQ((f : ((_, _)) -> _)(z), (g : ((_, _)) -> _)(z))) == (\226\136\128 x : _, \226\136\128 y : _, GEQ(f((x, y)), g((x, y)))) && ((p : (_, _)) => (P : ((_, _)) -> _)(p)) == fn { (x, y) => P((x, y)) }
      #|  (d : D) => (c : C) => (t : ((C, D)) -> E)((c, d))
      #|  (b : B) => (d : D) => (c : C) => (t : (B, (C, D)) -> E)(b, (c, d))
      #|  (a : A) => (b : B) => (d : D) => (c : C) => (t : (A, B, (C, D)) -> E)(a, b, (c, d))
      #|  (\226\136\128 P : ((A, B, (C, D)) -> E) -> Bool, (\226\136\128 t : (A, B, (C, D)) -> E, P(t)) == (\226\136\128 t : (A, B, D, C) -> E, P((a : A) => (b : B) => fn { (c, d) => t(a, b, d, c) }))) && (\226\136\128 P : ((B, (C, D)) -> E) -> Bool, (\226\136\128 t : (B, (C, D)) -> E, P(t)) == (\226\136\128 t : (B, D, C) -> E, P((b : B) => fn { (c, d) => t(b, d, c) }))) && (\226\136\128 P : (((C, D)) -> E) -> Bool, (\226\136\128 t : ((C, D)) -> E, P(t)) == (\226\136\128 t : (D, C) -> E, P(fn { (c, d) => t(d, c) })))
      #|  ((a : Bool) && (x : _) == (k : _) \226\134\146 x == (y : _) \226\134\146 (d : Bool)) \226\134\146 a && x == k && y == k \226\134\146 d
      #|  ((a : Bool) && (b : Bool) && (c : Bool) && (x : _) == (k : _) \226\134\146 x == (y : _) \226\134\146 (d : Bool)) \226\134\146 a && x == k && b && y == k && c \226\134\146 d
      #|  ALL(fn { (s, t) => (P : (_, _) -> Bool)(s, t) }, [((a : _), (b : _))]) == P(a, b) && ALL(fn { (s, t) => P(s, t) }, CONS((a, b), (l : List[(_, _)]))) == (P(a, b) && ALL(fn { (s, t) => P(s, t) }, l))
      #|  :Num
      #|  1
      #|  fn { (x1, y1) => fn { (x2, y2) => (r : (A, A) -> Bool)(x1, x2) || x1 == x2 && (s : (B, B) -> Bool)(y1, y2) } }
      #|  (\226\136\131 r : (A, A) -> Bool, WF(r) && (\226\136\131 s : (B, B) -> Bool, WF(s) && (P : (((A, B), (A, B)) -> Bool) -> Bool)(fn { (x1, y1) => fn { (x2, y2) => r(x1, x2) || x1 == x2 && s(y1, y2) } }))) \226\134\146 (\226\136\131 t : ((A, B), (A, B)) -> Bool, WF(t) && P(t))
      #|  GABS((f : ((B, A)) -> (A, B)) => \226\136\128 b : B, \226\136\128 a : A, GEQ(f((b, a)), (a, b)))
      #|  (R : ((A, B), (A, B)) -> Bool)
      #|  (u : (A, B)) => (v : (A, B)) => fn { (x1, y1) => fn { (x2, y2) => (r : (B, B) -> Bool)(x1, x2) || x1 == x2 && (s : (A, A) -> Bool)(y1, y2) } }(fn { (a, b) => (b, a) }(u), fn { (a, b) => (b, a) }(v))
      #|  (\226\136\131 r : (B, B) -> Bool, WF(r) && (\226\136\131 s : (A, A) -> Bool, WF(s) && (P : (((A, B), (A, B)) -> Bool) -> Bool)(fn { (x1, y1) => fn { (x2, y2) => r(y1, y2) || y1 == y2 && s(x1, x2) } }))) \226\134\146 (\226\136\131 t : ((A, B), (A, B)) -> Bool, WF(t) && P(t))
      #|  (\226\136\131 m : (A) -> Num, (P : ((A, A) -> Bool) -> Bool)(MEASURE(m))) \226\134\146 (\226\136\131 r : (A, A) -> Bool, WF(r) && P(r))
      #|  op_slash_bslash
      #|  (x : A) => (y : A) => false
      #|CASEWISE_DEF =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('?1,fun('?1,bool)) (((#CASEWISE:fun(list(prod(fun('?2,'?3),fun('?4,fun('?2,'?1)))),fun('?4,fun('?3,'?1))) #NIL:list(prod(fun('?2,'?3),fun('?4,fun('?2,'?1))))) f:'?4) x:'?3)) (#@:fun(fun('?1,bool),'?1) (\y:'?1. #T:bool)))) ((#=:fun('?1,fun('?1,bool)) (((#CASEWISE:fun(list(prod(fun('?2,'?3),fun('?4,fun('?2,'?1)))),fun('?4,fun('?3,'?1))) ((#CONS:fun(prod(fun('?2,'?3),fun('?4,fun('?2,'?1))),fun(list(prod(fun('?2,'?3),fun('?4,fun('?2,'?1)))),list(prod(fun('?2,'?3),fun('?4,fun('?2,'?1)))))) h:prod(fun('?2,'?3),fun('?4,fun('?2,'?1)))) t:list(prod(fun('?2,'?3),fun('?4,fun('?2,'?1)))))) f:'?4) x:'?3)) (((#COND:fun(bool,fun('?1,fun('?1,'?1))) (#?:fun(fun('?2,bool),bool) (\y:'?2. ((#=:fun('?3,fun('?3,bool)) ((#FST:fun(prod(fun('?2,'?3),fun('?4,fun('?2,'?1))),fun('?2,'?3)) h:prod(fun('?2,'?3),fun('?4,fun('?2,'?1)))) y:'?2)) x:'?3)))) (((#SND:fun(prod(fun('?2,'?3),fun('?4,fun('?2,'?1))),fun('?4,fun('?2,'?1))) h:prod(fun('?2,'?3),fun('?4,fun('?2,'?1)))) f:'?4) (#@:fun(fun('?2,bool),'?2) (\y:'?2. ((#=:fun('?3,fun('?3,bool)) ((#FST:fun(prod(fun('?2,'?3),fun('?4,fun('?2,'?1))),fun('?2,'?3)) h:prod(fun('?2,'?3),fun('?4,fun('?2,'?1)))) y:'?2)) x:'?3))))) (((#CASEWISE:fun(list(prod(fun('?2,'?3),fun('?4,fun('?2,'?1)))),fun('?4,fun('?3,'?1))) t:list(prod(fun('?2,'?3),fun('?4,fun('?2,'?1))))) f:'?4) x:'?3))))
      #|CASEWISE =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('?5,fun('?5,bool)) (((#CASEWISE:fun(list(prod(fun('?6,'?7),fun('?8,fun('?6,'?5)))),fun('?8,fun('?7,'?5))) #NIL:list(prod(fun('?6,'?7),fun('?8,fun('?6,'?5))))) f:'?8) x:'?7)) (#@:fun(fun('?5,bool),'?5) (\y:'?5. #T:bool)))) ((#=:fun('?9,fun('?9,bool)) (((#CASEWISE:fun(list(prod(fun('?10,'?7),fun('?8,fun('?10,'?9)))),fun('?8,fun('?7,'?9))) ((#CONS:fun(prod(fun('?10,'?7),fun('?8,fun('?10,'?9))),fun(list(prod(fun('?10,'?7),fun('?8,fun('?10,'?9)))),list(prod(fun('?10,'?7),fun('?8,fun('?10,'?9)))))) ((#,:fun(fun('?10,'?7),fun(fun('?8,fun('?10,'?9)),prod(fun('?10,'?7),fun('?8,fun('?10,'?9))))) s:fun('?10,'?7)) t:fun('?8,fun('?10,'?9)))) clauses:list(prod(fun('?10,'?7),fun('?8,fun('?10,'?9)))))) f:'?8) x:'?7)) (((#COND:fun(bool,fun('?9,fun('?9,'?9))) (#?:fun(fun('?10,bool),bool) (\y:'?10. ((#=:fun('?7,fun('?7,bool)) (s:fun('?10,'?7) y:'?10)) x:'?7)))) ((t:fun('?8,fun('?10,'?9)) f:'?8) (#@:fun(fun('?10,bool),'?10) (\y:'?10. ((#=:fun('?7,fun('?7,bool)) (s:fun('?10,'?7) y:'?10)) x:'?7))))) (((#CASEWISE:fun(list(prod(fun('?10,'?7),fun('?8,fun('?10,'?9)))),fun('?8,fun('?7,'?9))) clauses:list(prod(fun('?10,'?7),fun('?8,fun('?10,'?9))))) f:'?8) x:'?7))))
      #|CASEWISE_CASES =  |- (#forall:fun(fun(list(prod(fun('?11,'?12),fun('?13,fun('?11,'?14)))),bool),bool) (\clauses:list(prod(fun('?11,'?12),fun('?13,fun('?11,'?14)))). (#forall:fun(fun('?13,bool),bool) (\c:'?13. (#forall:fun(fun('?12,bool),bool) (\x:'?12. ((#\/:fun(bool,fun(bool,bool)) (#?:fun(fun(fun('?11,'?12),bool),bool) (\s:fun('?11,'?12). (#?:fun(fun(fun('?13,fun('?11,'?14)),bool),bool) (\t:fun('?13,fun('?11,'?14)). (#?:fun(fun('?11,bool),bool) (\a:'?11. ((#/\:fun(bool,fun(bool,bool)) ((#MEM:fun(prod(fun('?11,'?12),fun('?13,fun('?11,'?14))),fun(list(prod(fun('?11,'?12),fun('?13,fun('?11,'?14)))),bool)) ((#,:fun(fun('?11,'?12),fun(fun('?13,fun('?11,'?14)),prod(fun('?11,'?12),fun('?13,fun('?11,'?14))))) s:fun('?11,'?12)) t:fun('?13,fun('?11,'?14)))) clauses:list(prod(fun('?11,'?12),fun('?13,fun('?11,'?14)))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('?12,fun('?12,bool)) (s:fun('?11,'?12) a:'?11)) x:'?12)) ((#=:fun('?14,fun('?14,bool)) (((#CASEWISE:fun(list(prod(fun('?11,'?12),fun('?13,fun('?11,'?14)))),fun('?13,fun('?12,'?14))) clauses:list(prod(fun('?11,'?12),fun('?13,fun('?11,'?14))))) c:'?13) x:'?12)) ((t:fun('?13,fun('?11,'?14)) c:'?13) a:'?11))))))))))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (#?:fun(fun(fun('?11,'?12),bool),bool) (\s:fun('?11,'?12). (#?:fun(fun(fun('?13,fun('?11,'?14)),bool),bool) (\t:fun('?13,fun('?11,'?14)). (#?:fun(fun('?11,bool),bool) (\a:'?11. ((#/\:fun(bool,fun(bool,bool)) ((#MEM:fun(prod(fun('?11,'?12),fun('?13,fun('?11,'?14))),fun(list(prod(fun('?11,'?12),fun('?13,fun('?11,'?14)))),bool)) ((#,:fun(fun('?11,'?12),fun(fun('?13,fun('?11,'?14)),prod(fun('?11,'?12),fun('?13,fun('?11,'?14))))) s:fun('?11,'?12)) t:fun('?13,fun('?11,'?14)))) clauses:list(prod(fun('?11,'?12),fun('?13,fun('?11,'?14)))))) ((#=:fun('?12,fun('?12,bool)) (s:fun('?11,'?12) a:'?11)) x:'?12)))))))))) ((#=:fun('?14,fun('?14,bool)) (((#CASEWISE:fun(list(prod(fun('?11,'?12),fun('?13,fun('?11,'?14)))),fun('?13,fun('?12,'?14))) clauses:list(prod(fun('?11,'?12),fun('?13,fun('?11,'?14))))) c:'?13) x:'?12)) (#@:fun(fun('?14,bool),'?14) (\y:'?14. #T:bool)))))))))))
      #|CASEWISE_WORKS =  |- (#forall:fun(fun(list(prod(fun('P,'A),fun('C,fun('P,'B)))),bool),bool) (\clauses:list(prod(fun('P,'A),fun('C,fun('P,'B)))). (#forall:fun(fun('C,bool),bool) (\c:'C. ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('P,'A),bool),bool) (\s:fun('P,'A). (#forall:fun(fun(fun('C,fun('P,'B)),bool),bool) (\t:fun('C,fun('P,'B)). (#forall:fun(fun(fun('P,'A),bool),bool) (\s':fun('P,'A). (#forall:fun(fun(fun('C,fun('P,'B)),bool),bool) (\t':fun('C,fun('P,'B)). (#forall:fun(fun('P,bool),bool) (\x:'P. (#forall:fun(fun('P,bool),bool) (\y:'P. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#MEM:fun(prod(fun('P,'A),fun('C,fun('P,'B))),fun(list(prod(fun('P,'A),fun('C,fun('P,'B)))),bool)) ((#,:fun(fun('P,'A),fun(fun('C,fun('P,'B)),prod(fun('P,'A),fun('C,fun('P,'B))))) s:fun('P,'A)) t:fun('C,fun('P,'B)))) clauses:list(prod(fun('P,'A),fun('C,fun('P,'B)))))) ((#/\:fun(bool,fun(bool,bool)) ((#MEM:fun(prod(fun('P,'A),fun('C,fun('P,'B))),fun(list(prod(fun('P,'A),fun('C,fun('P,'B)))),bool)) ((#,:fun(fun('P,'A),fun(fun('C,fun('P,'B)),prod(fun('P,'A),fun('C,fun('P,'B))))) s':fun('P,'A)) t':fun('C,fun('P,'B)))) clauses:list(prod(fun('P,'A),fun('C,fun('P,'B)))))) ((#=:fun('A,fun('A,bool)) (s:fun('P,'A) x:'P)) (s':fun('P,'A) y:'P))))) ((#=:fun('B,fun('B,bool)) ((t:fun('C,fun('P,'B)) c:'C) x:'P)) ((t':fun('C,fun('P,'B)) c:'C) y:'P)))))))))))))))) ((#ALL:fun(fun(prod(fun('P,'A),fun('C,fun('P,'B))),bool),fun(list(prod(fun('P,'A),fun('C,fun('P,'B)))),bool)) (#GABS:fun(fun(fun(prod(fun('P,'A),fun('C,fun('P,'B))),bool),bool),fun(prod(fun('P,'A),fun('C,fun('P,'B))),bool)) (\f:fun(prod(fun('P,'A),fun('C,fun('P,'B))),bool). (#forall:fun(fun(fun('P,'A),bool),bool) (\s:fun('P,'A). (#forall:fun(fun(fun('C,fun('P,'B)),bool),bool) (\t:fun('C,fun('P,'B)). ((#GEQ:fun(bool,fun(bool,bool)) (f:fun(prod(fun('P,'A),fun('C,fun('P,'B))),bool) ((#,:fun(fun('P,'A),fun(fun('C,fun('P,'B)),prod(fun('P,'A),fun('C,fun('P,'B))))) s:fun('P,'A)) t:fun('C,fun('P,'B))))) (#forall:fun(fun('P,bool),bool) (\x:'P. ((#=:fun('B,fun('B,bool)) (((#CASEWISE:fun(list(prod(fun('P,'A),fun('C,fun('P,'B)))),fun('C,fun('A,'B))) clauses:list(prod(fun('P,'A),fun('C,fun('P,'B))))) c:'C) (s:fun('P,'A) x:'P))) ((t:fun('C,fun('P,'B)) c:'C) x:'P)))))))))))) clauses:list(prod(fun('P,'A),fun('C,fun('P,'B))))))))))
      #|admissible =  |- (#forall:fun(fun(fun(fun('?15,'?16),fun('?17,bool)),bool),bool) (\p:fun(fun('?15,'?16),fun('?17,bool)). (#forall:fun(fun(fun('?15,fun('?18,bool)),bool),bool) (\<<:fun('?15,fun('?18,bool)). (#forall:fun(fun(fun('?17,'?18),bool),bool) (\s:fun('?17,'?18). (#forall:fun(fun(fun(fun('?15,'?16),fun('?17,'?19)),bool),bool) (\t:fun(fun('?15,'?16),fun('?17,'?19)). ((#=:fun(bool,fun(bool,bool)) ((((#admissible:fun(fun('?15,fun('?18,bool)),fun(fun(fun('?15,'?16),fun('?17,bool)),fun(fun('?17,'?18),fun(fun(fun('?15,'?16),fun('?17,'?19)),bool)))) <<:fun('?15,fun('?18,bool))) p:fun(fun('?15,'?16),fun('?17,bool))) s:fun('?17,'?18)) t:fun(fun('?15,'?16),fun('?17,'?19)))) (#forall:fun(fun(fun('?15,'?16),bool),bool) (\f:fun('?15,'?16). (#forall:fun(fun(fun('?15,'?16),bool),bool) (\g:fun('?15,'?16). (#forall:fun(fun('?17,bool),bool) (\a:'?17. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((p:fun(fun('?15,'?16),fun('?17,bool)) f:fun('?15,'?16)) a:'?17)) ((#/\:fun(bool,fun(bool,bool)) ((p:fun(fun('?15,'?16),fun('?17,bool)) g:fun('?15,'?16)) a:'?17)) (#forall:fun(fun('?15,bool),bool) (\z:'?15. ((#==>:fun(bool,fun(bool,bool)) ((<<:fun('?15,fun('?18,bool)) z:'?15) (s:fun('?17,'?18) a:'?17))) ((#=:fun('?16,fun('?16,bool)) (f:fun('?15,'?16) z:'?15)) (g:fun('?15,'?16) z:'?15)))))))) ((#=:fun('?19,fun('?19,bool)) ((t:fun(fun('?15,'?16),fun('?17,'?19)) f:fun('?15,'?16)) a:'?17)) ((t:fun(fun('?15,'?16),fun('?17,'?19)) g:fun('?15,'?16)) a:'?17))))))))))))))))))
      #|tailadmissible =  |- (#forall:fun(fun(fun('A,fun('A,bool)),bool),bool) (\<<:fun('A,fun('A,bool)). (#forall:fun(fun(fun('P,'A),bool),bool) (\s:fun('P,'A). (#forall:fun(fun(fun(fun('A,'B),fun('P,bool)),bool),bool) (\p:fun(fun('A,'B),fun('P,bool)). (#forall:fun(fun(fun(fun('A,'B),fun('P,'B)),bool),bool) (\t:fun(fun('A,'B),fun('P,'B)). ((#=:fun(bool,fun(bool,bool)) ((((#tailadmissible:fun(fun('A,fun('A,bool)),fun(fun(fun('A,'B),fun('P,bool)),fun(fun('P,'A),fun(fun(fun('A,'B),fun('P,'B)),bool)))) <<:fun('A,fun('A,bool))) p:fun(fun('A,'B),fun('P,bool))) s:fun('P,'A)) t:fun(fun('A,'B),fun('P,'B)))) (#?:fun(fun(fun(fun('A,'B),fun('P,bool)),bool),bool) (\P:fun(fun('A,'B),fun('P,bool)). (#?:fun(fun(fun(fun('A,'B),fun('P,'A)),bool),bool) (\G:fun(fun('A,'B),fun('P,'A)). (#?:fun(fun(fun(fun('A,'B),fun('P,'B)),bool),bool) (\H:fun(fun('A,'B),fun('P,'B)). ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun('P,bool),bool) (\a:'P. (#forall:fun(fun('A,bool),bool) (\y:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((P:fun(fun('A,'B),fun('P,bool)) f:fun('A,'B)) a:'P)) ((<<:fun('A,fun('A,bool)) y:'A) ((G:fun(fun('A,'B),fun('P,'A)) f:fun('A,'B)) a:'P)))) ((<<:fun('A,fun('A,bool)) y:'A) (s:fun('P,'A) a:'P)))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun(fun('A,'B),bool),bool) (\g:fun('A,'B). (#forall:fun(fun('P,bool),bool) (\a:'P. ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\z:'A. ((#==>:fun(bool,fun(bool,bool)) ((<<:fun('A,fun('A,bool)) z:'A) (s:fun('P,'A) a:'P))) ((#=:fun('B,fun('B,bool)) (f:fun('A,'B) z:'A)) (g:fun('A,'B) z:'A)))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(bool,fun(bool,bool)) ((P:fun(fun('A,'B),fun('P,bool)) f:fun('A,'B)) a:'P)) ((P:fun(fun('A,'B),fun('P,bool)) g:fun('A,'B)) a:'P))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('A,fun('A,bool)) ((G:fun(fun('A,'B),fun('P,'A)) f:fun('A,'B)) a:'P)) ((G:fun(fun('A,'B),fun('P,'A)) g:fun('A,'B)) a:'P))) ((#=:fun('B,fun('B,bool)) ((H:fun(fun('A,'B),fun('P,'B)) f:fun('A,'B)) a:'P)) ((H:fun(fun('A,'B),fun('P,'B)) g:fun('A,'B)) a:'P)))))))))))) (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun('P,bool),bool) (\a:'P. ((#==>:fun(bool,fun(bool,bool)) ((p:fun(fun('A,'B),fun('P,bool)) f:fun('A,'B)) a:'P)) ((#=:fun('B,fun('B,bool)) ((t:fun(fun('A,'B),fun('P,'B)) f:fun('A,'B)) a:'P)) (((#COND:fun(bool,fun('B,fun('B,'B))) ((P:fun(fun('A,'B),fun('P,bool)) f:fun('A,'B)) a:'P)) (f:fun('A,'B) ((G:fun(fun('A,'B),fun('P,'A)) f:fun('A,'B)) a:'P))) ((H:fun(fun('A,'B),fun('P,'B)) f:fun('A,'B)) a:'P)))))))))))))))))))))))))
      #|superadmissible =  |- (#forall:fun(fun(fun('?20,fun('?20,bool)),bool),bool) (\<<:fun('?20,fun('?20,bool)). (#forall:fun(fun(fun(fun('?20,'?21),fun('?22,bool)),bool),bool) (\p:fun(fun('?20,'?21),fun('?22,bool)). (#forall:fun(fun(fun('?22,'?20),bool),bool) (\s:fun('?22,'?20). (#forall:fun(fun(fun(fun('?20,'?21),fun('?22,'?21)),bool),bool) (\t:fun(fun('?20,'?21),fun('?22,'?21)). ((#=:fun(bool,fun(bool,bool)) ((((#superadmissible:fun(fun('?20,fun('?20,bool)),fun(fun(fun('?20,'?21),fun('?22,bool)),fun(fun('?22,'?20),fun(fun(fun('?20,'?21),fun('?22,'?21)),bool)))) <<:fun('?20,fun('?20,bool))) p:fun(fun('?20,'?21),fun('?22,bool))) s:fun('?22,'?20)) t:fun(fun('?20,'?21),fun('?22,'?21)))) ((#==>:fun(bool,fun(bool,bool)) ((((#admissible:fun(fun('?20,fun('?20,bool)),fun(fun(fun('?20,'?21),fun('?22,bool)),fun(fun('?22,'?20),fun(fun(fun('?20,'?21),fun('?22,bool)),bool)))) <<:fun('?20,fun('?20,bool))) (\f:fun('?20,'?21). (\a:'?22. #T:bool))) s:fun('?22,'?20)) p:fun(fun('?20,'?21),fun('?22,bool)))) ((((#tailadmissible:fun(fun('?20,fun('?20,bool)),fun(fun(fun('?20,'?21),fun('?22,bool)),fun(fun('?22,'?20),fun(fun(fun('?20,'?21),fun('?22,'?21)),bool)))) <<:fun('?20,fun('?20,bool))) p:fun(fun('?20,'?21),fun('?22,bool))) s:fun('?22,'?20)) t:fun(fun('?20,'?21),fun('?22,'?21)))))))))))))
      #|MATCH_SEQPATTERN =  |- ((#=:fun('?23,fun('?23,bool)) ((#_MATCH:fun('?24,fun(fun('?24,fun('?23,bool)),'?23)) x:'?24) ((#_SEQPATTERN:fun(fun('?24,fun('?23,bool)),fun(fun('?24,fun('?23,bool)),fun('?24,fun('?23,bool)))) r:fun('?24,fun('?23,bool))) s:fun('?24,fun('?23,bool))))) (((#COND:fun(bool,fun('?23,fun('?23,'?23))) (#?:fun(fun('?23,bool),bool) (\y:'?23. ((r:fun('?24,fun('?23,bool)) x:'?24) y:'?23)))) ((#_MATCH:fun('?24,fun(fun('?24,fun('?23,bool)),'?23)) x:'?24) r:fun('?24,fun('?23,bool)))) ((#_MATCH:fun('?24,fun(fun('?24,fun('?23,bool)),'?23)) x:'?24) s:fun('?24,fun('?23,bool)))))
      #|ADMISSIBLE_CONST =  |- (#forall:fun(fun(fun(fun('?25,'?26),fun('?27,bool)),bool),bool) (\p:fun(fun('?25,'?26),fun('?27,bool)). (#forall:fun(fun(fun('?27,'?28),bool),bool) (\s:fun('?27,'?28). (#forall:fun(fun(fun('?27,'?29),bool),bool) (\c:fun('?27,'?29). ((((#admissible:fun(fun('?25,fun('?28,bool)),fun(fun(fun('?25,'?26),fun('?27,bool)),fun(fun('?27,'?28),fun(fun(fun('?25,'?26),fun('?27,'?29)),bool)))) <<:fun('?25,fun('?28,bool))) p:fun(fun('?25,'?26),fun('?27,bool))) s:fun('?27,'?28)) (\f:fun('?25,'?26). c:fun('?27,'?29)))))))))
      #|ADMISSIBLE_BASE =  |- (#forall:fun(fun(fun('A,fun('A,bool)),bool),bool) (\<<:fun('A,fun('A,bool)). (#forall:fun(fun(fun(fun('A,'B),fun('P,bool)),bool),bool) (\p:fun(fun('A,'B),fun('P,bool)). (#forall:fun(fun(fun('P,'A),bool),bool) (\s:fun('P,'A). (#forall:fun(fun(fun('P,'A),bool),bool) (\t:fun('P,'A). ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun('P,bool),bool) (\a:'P. ((#==>:fun(bool,fun(bool,bool)) ((p:fun(fun('A,'B),fun('P,bool)) f:fun('A,'B)) a:'P)) ((<<:fun('A,fun('A,bool)) (t:fun('P,'A) a:'P)) (s:fun('P,'A) a:'P)))))))) ((((#admissible:fun(fun('A,fun('A,bool)),fun(fun(fun('A,'B),fun('P,bool)),fun(fun('P,'A),fun(fun(fun('A,'B),fun('P,'B)),bool)))) <<:fun('A,fun('A,bool))) p:fun(fun('A,'B),fun('P,bool))) s:fun('P,'A)) (\f:fun('A,'B). (\x:'P. (f:fun('A,'B) (t:fun('P,'A) x:'P))))))))))))))
      #|ADMISSIBLE_COMB =  |- (#forall:fun(fun(fun('A,fun('A,bool)),bool),bool) (\<<:fun('A,fun('A,bool)). (#forall:fun(fun(fun(fun('A,'B),fun('P,bool)),bool),bool) (\p:fun(fun('A,'B),fun('P,bool)). (#forall:fun(fun(fun('P,'A),bool),bool) (\s:fun('P,'A). (#forall:fun(fun(fun(fun('A,'B),fun('P,fun('C,'D))),bool),bool) (\g:fun(fun('A,'B),fun('P,fun('C,'D))). (#forall:fun(fun(fun(fun('A,'B),fun('P,'C)),bool),bool) (\y:fun(fun('A,'B),fun('P,'C)). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((((#admissible:fun(fun('A,fun('A,bool)),fun(fun(fun('A,'B),fun('P,bool)),fun(fun('P,'A),fun(fun(fun('A,'B),fun('P,fun('C,'D))),bool)))) <<:fun('A,fun('A,bool))) p:fun(fun('A,'B),fun('P,bool))) s:fun('P,'A)) g:fun(fun('A,'B),fun('P,fun('C,'D))))) ((((#admissible:fun(fun('A,fun('A,bool)),fun(fun(fun('A,'B),fun('P,bool)),fun(fun('P,'A),fun(fun(fun('A,'B),fun('P,'C)),bool)))) <<:fun('A,fun('A,bool))) p:fun(fun('A,'B),fun('P,bool))) s:fun('P,'A)) y:fun(fun('A,'B),fun('P,'C))))) ((((#admissible:fun(fun('A,fun('A,bool)),fun(fun(fun('A,'B),fun('P,bool)),fun(fun('P,'A),fun(fun(fun('A,'B),fun('P,'D)),bool)))) <<:fun('A,fun('A,bool))) p:fun(fun('A,'B),fun('P,bool))) s:fun('P,'A)) (\f:fun('A,'B). (\x:'P. (((g:fun(fun('A,'B),fun('P,fun('C,'D))) f:fun('A,'B)) x:'P) ((y:fun(fun('A,'B),fun('P,'C)) f:fun('A,'B)) x:'P))))))))))))))))
      #|ADMISSIBLE_RAND =  |- (#forall:fun(fun(fun('A,fun('A,bool)),bool),bool) (\<<:fun('A,fun('A,bool)). (#forall:fun(fun(fun(fun('A,'B),fun('P,bool)),bool),bool) (\p:fun(fun('A,'B),fun('P,bool)). (#forall:fun(fun(fun('P,'A),bool),bool) (\s:fun('P,'A). (#forall:fun(fun(fun('P,fun('C,'D)),bool),bool) (\g:fun('P,fun('C,'D)). (#forall:fun(fun(fun(fun('A,'B),fun('P,'C)),bool),bool) (\y:fun(fun('A,'B),fun('P,'C)). ((#==>:fun(bool,fun(bool,bool)) ((((#admissible:fun(fun('A,fun('A,bool)),fun(fun(fun('A,'B),fun('P,bool)),fun(fun('P,'A),fun(fun(fun('A,'B),fun('P,'C)),bool)))) <<:fun('A,fun('A,bool))) p:fun(fun('A,'B),fun('P,bool))) s:fun('P,'A)) y:fun(fun('A,'B),fun('P,'C)))) ((((#admissible:fun(fun('A,fun('A,bool)),fun(fun(fun('A,'B),fun('P,bool)),fun(fun('P,'A),fun(fun(fun('A,'B),fun('P,'D)),bool)))) <<:fun('A,fun('A,bool))) p:fun(fun('A,'B),fun('P,bool))) s:fun('P,'A)) (\f:fun('A,'B). (\x:'P. ((g:fun('P,fun('C,'D)) x:'P) ((y:fun(fun('A,'B),fun('P,'C)) f:fun('A,'B)) x:'P))))))))))))))))
      #|ADMISSIBLE_LAMBDA =  |- (#forall:fun(fun(fun('A,fun('A,bool)),bool),bool) (\<<:fun('A,fun('A,bool)). (#forall:fun(fun(fun(fun('A,'B),fun('P,bool)),bool),bool) (\p:fun(fun('A,'B),fun('P,bool)). (#forall:fun(fun(fun('P,'A),bool),bool) (\s:fun('P,'A). (#forall:fun(fun(fun(fun('A,'B),fun('C,fun('P,bool))),bool),bool) (\t:fun(fun('A,'B),fun('C,fun('P,bool))). ((#==>:fun(bool,fun(bool,bool)) ((((#admissible:fun(fun('A,fun('A,bool)),fun(fun(fun('A,'B),fun(prod('C,'P),bool)),fun(fun(prod('C,'P),'A),fun(fun(fun('A,'B),fun(prod('C,'P),bool)),bool)))) <<:fun('A,fun('A,bool))) (\f:fun('A,'B). (#GABS:fun(fun(fun(prod('C,'P),bool),bool),fun(prod('C,'P),bool)) (\f:fun(prod('C,'P),bool). (#forall:fun(fun('C,bool),bool) (\u:'C. (#forall:fun(fun('P,bool),bool) (\x:'P. ((#GEQ:fun(bool,fun(bool,bool)) (f:fun(prod('C,'P),bool) ((#,:fun('C,fun('P,prod('C,'P))) u:'C) x:'P))) ((p:fun(fun('A,'B),fun('P,bool)) f:fun('A,'B)) x:'P)))))))))) (#GABS:fun(fun(fun(prod('C,'P),'A),bool),fun(prod('C,'P),'A)) (\f:fun(prod('C,'P),'A). (#forall:fun(fun('C,bool),bool) (\u:'C. (#forall:fun(fun('P,bool),bool) (\x:'P. ((#GEQ:fun('A,fun('A,bool)) (f:fun(prod('C,'P),'A) ((#,:fun('C,fun('P,prod('C,'P))) u:'C) x:'P))) (s:fun('P,'A) x:'P))))))))) (\f:fun('A,'B). (#GABS:fun(fun(fun(prod('C,'P),bool),bool),fun(prod('C,'P),bool)) (\f:fun(prod('C,'P),bool). (#forall:fun(fun('C,bool),bool) (\u:'C. (#forall:fun(fun('P,bool),bool) (\x:'P. ((#GEQ:fun(bool,fun(bool,bool)) (f:fun(prod('C,'P),bool) ((#,:fun('C,fun('P,prod('C,'P))) u:'C) x:'P))) (((t:fun(fun('A,'B),fun('C,fun('P,bool))) f:fun('A,'B)) u:'C) x:'P))))))))))) ((((#admissible:fun(fun('A,fun('A,bool)),fun(fun(fun('A,'B),fun('P,bool)),fun(fun('P,'A),fun(fun(fun('A,'B),fun('P,fun('C,bool))),bool)))) <<:fun('A,fun('A,bool))) p:fun(fun('A,'B),fun('P,bool))) s:fun('P,'A)) (\f:fun('A,'B). (\x:'P. (\u:'C. (((t:fun(fun('A,'B),fun('C,fun('P,bool))) f:fun('A,'B)) u:'C) x:'P))))))))))))))
      #|ADMISSIBLE_NEST =  |- (#forall:fun(fun(fun('A,fun('A,bool)),bool),bool) (\<<:fun('A,fun('A,bool)). (#forall:fun(fun(fun(fun('A,'B),fun('P,bool)),bool),bool) (\p:fun(fun('A,'B),fun('P,bool)). (#forall:fun(fun(fun('P,'A),bool),bool) (\s:fun('P,'A). (#forall:fun(fun(fun(fun('A,'B),fun('P,'A)),bool),bool) (\t:fun(fun('A,'B),fun('P,'A)). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((((#admissible:fun(fun('A,fun('A,bool)),fun(fun(fun('A,'B),fun('P,bool)),fun(fun('P,'A),fun(fun(fun('A,'B),fun('P,'A)),bool)))) <<:fun('A,fun('A,bool))) p:fun(fun('A,'B),fun('P,bool))) s:fun('P,'A)) t:fun(fun('A,'B),fun('P,'A)))) (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun('P,bool),bool) (\a:'P. ((#==>:fun(bool,fun(bool,bool)) ((p:fun(fun('A,'B),fun('P,bool)) f:fun('A,'B)) a:'P)) ((<<:fun('A,fun('A,bool)) ((t:fun(fun('A,'B),fun('P,'A)) f:fun('A,'B)) a:'P)) (s:fun('P,'A) a:'P))))))))) ((((#admissible:fun(fun('A,fun('A,bool)),fun(fun(fun('A,'B),fun('P,bool)),fun(fun('P,'A),fun(fun(fun('A,'B),fun('P,'B)),bool)))) <<:fun('A,fun('A,bool))) p:fun(fun('A,'B),fun('P,bool))) s:fun('P,'A)) (\f:fun('A,'B). (\x:'P. (f:fun('A,'B) ((t:fun(fun('A,'B),fun('P,'A)) f:fun('A,'B)) x:'P))))))))))))))
      #|ADMISSIBLE_COND =  |- (#forall:fun(fun(fun('?30,fun('?31,bool)),bool),bool) (\<<:fun('?30,fun('?31,bool)). (#forall:fun(fun(fun(fun('?30,'?32),fun('P,bool)),bool),bool) (\p:fun(fun('?30,'?32),fun('P,bool)). (#forall:fun(fun(fun(fun('?30,'?32),fun('P,bool)),bool),bool) (\P:fun(fun('?30,'?32),fun('P,bool)). (#forall:fun(fun(fun('P,'?31),bool),bool) (\s:fun('P,'?31). (#forall:fun(fun(fun(fun('?30,'?32),fun('P,'?33)),bool),bool) (\h:fun(fun('?30,'?32),fun('P,'?33)). (#forall:fun(fun(fun(fun('?30,'?32),fun('P,'?33)),bool),bool) (\k:fun(fun('?30,'?32),fun('P,'?33)). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((((#admissible:fun(fun('?30,fun('?31,bool)),fun(fun(fun('?30,'?32),fun('P,bool)),fun(fun('P,'?31),fun(fun(fun('?30,'?32),fun('P,bool)),bool)))) <<:fun('?30,fun('?31,bool))) p:fun(fun('?30,'?32),fun('P,bool))) s:fun('P,'?31)) P:fun(fun('?30,'?32),fun('P,bool)))) ((#/\:fun(bool,fun(bool,bool)) ((((#admissible:fun(fun('?30,fun('?31,bool)),fun(fun(fun('?30,'?32),fun('P,bool)),fun(fun('P,'?31),fun(fun(fun('?30,'?32),fun('P,'?33)),bool)))) <<:fun('?30,fun('?31,bool))) (\f:fun('?30,'?32). (\x:'P. ((#/\:fun(bool,fun(bool,bool)) ((p:fun(fun('?30,'?32),fun('P,bool)) f:fun('?30,'?32)) x:'P)) ((P:fun(fun('?30,'?32),fun('P,bool)) f:fun('?30,'?32)) x:'P))))) s:fun('P,'?31)) h:fun(fun('?30,'?32),fun('P,'?33)))) ((((#admissible:fun(fun('?30,fun('?31,bool)),fun(fun(fun('?30,'?32),fun('P,bool)),fun(fun('P,'?31),fun(fun(fun('?30,'?32),fun('P,'?33)),bool)))) <<:fun('?30,fun('?31,bool))) (\f:fun('?30,'?32). (\x:'P. ((#/\:fun(bool,fun(bool,bool)) ((p:fun(fun('?30,'?32),fun('P,bool)) f:fun('?30,'?32)) x:'P)) (#~:fun(bool,bool) ((P:fun(fun('?30,'?32),fun('P,bool)) f:fun('?30,'?32)) x:'P)))))) s:fun('P,'?31)) k:fun(fun('?30,'?32),fun('P,'?33)))))) ((((#admissible:fun(fun('?30,fun('?31,bool)),fun(fun(fun('?30,'?32),fun('P,bool)),fun(fun('P,'?31),fun(fun(fun('?30,'?32),fun('P,'?33)),bool)))) <<:fun('?30,fun('?31,bool))) p:fun(fun('?30,'?32),fun('P,bool))) s:fun('P,'?31)) (\f:fun('?30,'?32). (\x:'P. (((#COND:fun(bool,fun('?33,fun('?33,'?33))) ((P:fun(fun('?30,'?32),fun('P,bool)) f:fun('?30,'?32)) x:'P)) ((h:fun(fun('?30,'?32),fun('P,'?33)) f:fun('?30,'?32)) x:'P)) ((k:fun(fun('?30,'?32),fun('P,'?33)) f:fun('?30,'?32)) x:'P))))))))))))))))))
      #|ADMISSIBLE_MATCH =  |- (#forall:fun(fun(fun('?34,fun('?35,bool)),bool),bool) (\<<:fun('?34,fun('?35,bool)). (#forall:fun(fun(fun(fun('?34,'?36),fun('P,bool)),bool),bool) (\p:fun(fun('?34,'?36),fun('P,bool)). (#forall:fun(fun(fun('P,'?35),bool),bool) (\s:fun('P,'?35). (#forall:fun(fun(fun(fun('?34,'?36),fun('P,'?37)),bool),bool) (\e:fun(fun('?34,'?36),fun('P,'?37)). (#forall:fun(fun(fun(fun('?34,'?36),fun('P,fun('?37,fun('?38,bool)))),bool),bool) (\c:fun(fun('?34,'?36),fun('P,fun('?37,fun('?38,bool)))). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((((#admissible:fun(fun('?34,fun('?35,bool)),fun(fun(fun('?34,'?36),fun('P,bool)),fun(fun('P,'?35),fun(fun(fun('?34,'?36),fun('P,'?37)),bool)))) <<:fun('?34,fun('?35,bool))) p:fun(fun('?34,'?36),fun('P,bool))) s:fun('P,'?35)) e:fun(fun('?34,'?36),fun('P,'?37)))) ((((#admissible:fun(fun('?34,fun('?35,bool)),fun(fun(fun('?34,'?36),fun('P,bool)),fun(fun('P,'?35),fun(fun(fun('?34,'?36),fun('P,fun('?38,bool))),bool)))) <<:fun('?34,fun('?35,bool))) p:fun(fun('?34,'?36),fun('P,bool))) s:fun('P,'?35)) (\f:fun('?34,'?36). (\x:'P. (((c:fun(fun('?34,'?36),fun('P,fun('?37,fun('?38,bool)))) f:fun('?34,'?36)) x:'P) ((e:fun(fun('?34,'?36),fun('P,'?37)) f:fun('?34,'?36)) x:'P))))))) ((((#admissible:fun(fun('?34,fun('?35,bool)),fun(fun(fun('?34,'?36),fun('P,bool)),fun(fun('P,'?35),fun(fun(fun('?34,'?36),fun('P,'?38)),bool)))) <<:fun('?34,fun('?35,bool))) p:fun(fun('?34,'?36),fun('P,bool))) s:fun('P,'?35)) (\f:fun('?34,'?36). (\x:'P. ((#_MATCH:fun('?37,fun(fun('?37,fun('?38,bool)),'?38)) ((e:fun(fun('?34,'?36),fun('P,'?37)) f:fun('?34,'?36)) x:'P)) ((c:fun(fun('?34,'?36),fun('P,fun('?37,fun('?38,bool)))) f:fun('?34,'?36)) x:'P))))))))))))))))
      #|ADMISSIBLE_SEQPATTERN =  |- (#forall:fun(fun(fun('?39,fun('?40,bool)),bool),bool) (\<<:fun('?39,fun('?40,bool)). (#forall:fun(fun(fun(fun('?39,'?41),fun('P,bool)),bool),bool) (\p:fun(fun('?39,'?41),fun('P,bool)). (#forall:fun(fun(fun('P,'?40),bool),bool) (\s:fun('P,'?40). (#forall:fun(fun(fun(fun('?39,'?41),fun('P,fun('?42,fun('?43,bool)))),bool),bool) (\c1:fun(fun('?39,'?41),fun('P,fun('?42,fun('?43,bool)))). (#forall:fun(fun(fun(fun('?39,'?41),fun('P,fun('?42,fun('?43,bool)))),bool),bool) (\c2:fun(fun('?39,'?41),fun('P,fun('?42,fun('?43,bool)))). (#forall:fun(fun(fun(fun('?39,'?41),fun('P,'?42)),bool),bool) (\e:fun(fun('?39,'?41),fun('P,'?42)). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((((#admissible:fun(fun('?39,fun('?40,bool)),fun(fun(fun('?39,'?41),fun('P,bool)),fun(fun('P,'?40),fun(fun(fun('?39,'?41),fun('P,bool)),bool)))) <<:fun('?39,fun('?40,bool))) p:fun(fun('?39,'?41),fun('P,bool))) s:fun('P,'?40)) (\f:fun('?39,'?41). (\x:'P. (#?:fun(fun('?43,bool),bool) (\y:'?43. ((((c1:fun(fun('?39,'?41),fun('P,fun('?42,fun('?43,bool)))) f:fun('?39,'?41)) x:'P) ((e:fun(fun('?39,'?41),fun('P,'?42)) f:fun('?39,'?41)) x:'P)) y:'?43))))))) ((#/\:fun(bool,fun(bool,bool)) ((((#admissible:fun(fun('?39,fun('?40,bool)),fun(fun(fun('?39,'?41),fun('P,bool)),fun(fun('P,'?40),fun(fun(fun('?39,'?41),fun('P,fun('?43,bool))),bool)))) <<:fun('?39,fun('?40,bool))) (\f:fun('?39,'?41). (\x:'P. ((#/\:fun(bool,fun(bool,bool)) ((p:fun(fun('?39,'?41),fun('P,bool)) f:fun('?39,'?41)) x:'P)) (#?:fun(fun('?43,bool),bool) (\y:'?43. ((((c1:fun(fun('?39,'?41),fun('P,fun('?42,fun('?43,bool)))) f:fun('?39,'?41)) x:'P) ((e:fun(fun('?39,'?41),fun('P,'?42)) f:fun('?39,'?41)) x:'P)) y:'?43))))))) s:fun('P,'?40)) (\f:fun('?39,'?41). (\x:'P. (((c1:fun(fun('?39,'?41),fun('P,fun('?42,fun('?43,bool)))) f:fun('?39,'?41)) x:'P) ((e:fun(fun('?39,'?41),fun('P,'?42)) f:fun('?39,'?41)) x:'P)))))) ((((#admissible:fun(fun('?39,fun('?40,bool)),fun(fun(fun('?39,'?41),fun('P,bool)),fun(fun('P,'?40),fun(fun(fun('?39,'?41),fun('P,fun('?43,bool))),bool)))) <<:fun('?39,fun('?40,bool))) (\f:fun('?39,'?41). (\x:'P. ((#/\:fun(bool,fun(bool,bool)) ((p:fun(fun('?39,'?41),fun('P,bool)) f:fun('?39,'?41)) x:'P)) (#~:fun(bool,bool) (#?:fun(fun('?43,bool),bool) (\y:'?43. ((((c1:fun(fun('?39,'?41),fun('P,fun('?42,fun('?43,bool)))) f:fun('?39,'?41)) x:'P) ((e:fun(fun('?39,'?41),fun('P,'?42)) f:fun('?39,'?41)) x:'P)) y:'?43)))))))) s:fun('P,'?40)) (\f:fun('?39,'?41). (\x:'P. (((c2:fun(fun('?39,'?41),fun('P,fun('?42,fun('?43,bool)))) f:fun('?39,'?41)) x:'P) ((e:fun(fun('?39,'?41),fun('P,'?42)) f:fun('?39,'?41)) x:'P)))))))) ((((#admissible:fun(fun('?39,fun('?40,bool)),fun(fun(fun('?39,'?41),fun('P,bool)),fun(fun('P,'?40),fun(fun(fun('?39,'?41),fun('P,fun('?43,bool))),bool)))) <<:fun('?39,fun('?40,bool))) p:fun(fun('?39,'?41),fun('P,bool))) s:fun('P,'?40)) (\f:fun('?39,'?41). (\x:'P. (((#_SEQPATTERN:fun(fun('?42,fun('?43,bool)),fun(fun('?42,fun('?43,bool)),fun('?42,fun('?43,bool)))) ((c1:fun(fun('?39,'?41),fun('P,fun('?42,fun('?43,bool)))) f:fun('?39,'?41)) x:'P)) ((c2:fun(fun('?39,'?41),fun('P,fun('?42,fun('?43,bool)))) f:fun('?39,'?41)) x:'P)) ((e:fun(fun('?39,'?41),fun('P,'?42)) f:fun('?39,'?41)) x:'P))))))))))))))))))
      #|ADMISSIBLE_UNGUARDED_PATTERN =  |- (#forall:fun(fun(fun('?44,fun('?45,bool)),bool),bool) (\<<:fun('?44,fun('?45,bool)). (#forall:fun(fun(fun(fun('?44,'?46),fun('P,bool)),bool),bool) (\p:fun(fun('?44,'?46),fun('P,bool)). (#forall:fun(fun(fun('P,'?45),bool),bool) (\s:fun('P,'?45). (#forall:fun(fun(fun(fun('?44,'?46),fun('P,'?47)),bool),bool) (\pat:fun(fun('?44,'?46),fun('P,'?47)). (#forall:fun(fun(fun(fun('?44,'?46),fun('P,'?47)),bool),bool) (\e:fun(fun('?44,'?46),fun('P,'?47)). (#forall:fun(fun(fun(fun('?44,'?46),fun('P,'?48)),bool),bool) (\t:fun(fun('?44,'?46),fun('P,'?48)). (#forall:fun(fun(fun(fun('?44,'?46),fun('P,'?48)),bool),bool) (\y:fun(fun('?44,'?46),fun('P,'?48)). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((((#admissible:fun(fun('?44,fun('?45,bool)),fun(fun(fun('?44,'?46),fun('P,bool)),fun(fun('P,'?45),fun(fun(fun('?44,'?46),fun('P,'?47)),bool)))) <<:fun('?44,fun('?45,bool))) p:fun(fun('?44,'?46),fun('P,bool))) s:fun('P,'?45)) pat:fun(fun('?44,'?46),fun('P,'?47)))) ((#/\:fun(bool,fun(bool,bool)) ((((#admissible:fun(fun('?44,fun('?45,bool)),fun(fun(fun('?44,'?46),fun('P,bool)),fun(fun('P,'?45),fun(fun(fun('?44,'?46),fun('P,'?47)),bool)))) <<:fun('?44,fun('?45,bool))) p:fun(fun('?44,'?46),fun('P,bool))) s:fun('P,'?45)) e:fun(fun('?44,'?46),fun('P,'?47)))) ((#/\:fun(bool,fun(bool,bool)) ((((#admissible:fun(fun('?44,fun('?45,bool)),fun(fun(fun('?44,'?46),fun('P,bool)),fun(fun('P,'?45),fun(fun(fun('?44,'?46),fun('P,'?48)),bool)))) <<:fun('?44,fun('?45,bool))) (\f:fun('?44,'?46). (\x:'P. ((#/\:fun(bool,fun(bool,bool)) ((p:fun(fun('?44,'?46),fun('P,bool)) f:fun('?44,'?46)) x:'P)) ((#=:fun('?47,fun('?47,bool)) ((pat:fun(fun('?44,'?46),fun('P,'?47)) f:fun('?44,'?46)) x:'P)) ((e:fun(fun('?44,'?46),fun('P,'?47)) f:fun('?44,'?46)) x:'P)))))) s:fun('P,'?45)) t:fun(fun('?44,'?46),fun('P,'?48)))) ((((#admissible:fun(fun('?44,fun('?45,bool)),fun(fun(fun('?44,'?46),fun('P,bool)),fun(fun('P,'?45),fun(fun(fun('?44,'?46),fun('P,'?48)),bool)))) <<:fun('?44,fun('?45,bool))) (\f:fun('?44,'?46). (\x:'P. ((#/\:fun(bool,fun(bool,bool)) ((p:fun(fun('?44,'?46),fun('P,bool)) f:fun('?44,'?46)) x:'P)) ((#=:fun('?47,fun('?47,bool)) ((pat:fun(fun('?44,'?46),fun('P,'?47)) f:fun('?44,'?46)) x:'P)) ((e:fun(fun('?44,'?46),fun('P,'?47)) f:fun('?44,'?46)) x:'P)))))) s:fun('P,'?45)) y:fun(fun('?44,'?46),fun('P,'?48))))))) ((((#admissible:fun(fun('?44,fun('?45,bool)),fun(fun(fun('?44,'?46),fun('P,bool)),fun(fun('P,'?45),fun(fun(fun('?44,'?46),fun('P,bool)),bool)))) <<:fun('?44,fun('?45,bool))) p:fun(fun('?44,'?46),fun('P,bool))) s:fun('P,'?45)) (\f:fun('?44,'?46). (\x:'P. ((#_UNGUARDED_PATTERN:fun(bool,fun(bool,bool)) ((#GEQ:fun('?47,fun('?47,bool)) ((pat:fun(fun('?44,'?46),fun('P,'?47)) f:fun('?44,'?46)) x:'P)) ((e:fun(fun('?44,'?46),fun('P,'?47)) f:fun('?44,'?46)) x:'P))) ((#GEQ:fun('?48,fun('?48,bool)) ((t:fun(fun('?44,'?46),fun('P,'?48)) f:fun('?44,'?46)) x:'P)) ((y:fun(fun('?44,'?46),fun('P,'?48)) f:fun('?44,'?46)) x:'P)))))))))))))))))))))
      #|ADMISSIBLE_GUARDED_PATTERN =  |- (#forall:fun(fun(fun('?49,fun('?50,bool)),bool),bool) (\<<:fun('?49,fun('?50,bool)). (#forall:fun(fun(fun(fun('?49,'?51),fun('P,bool)),bool),bool) (\p:fun(fun('?49,'?51),fun('P,bool)). (#forall:fun(fun(fun('P,'?50),bool),bool) (\s:fun('P,'?50). (#forall:fun(fun(fun(fun('?49,'?51),fun('P,'?52)),bool),bool) (\pat:fun(fun('?49,'?51),fun('P,'?52)). (#forall:fun(fun(fun(fun('?49,'?51),fun('P,bool)),bool),bool) (\q:fun(fun('?49,'?51),fun('P,bool)). (#forall:fun(fun(fun(fun('?49,'?51),fun('P,'?52)),bool),bool) (\e:fun(fun('?49,'?51),fun('P,'?52)). (#forall:fun(fun(fun(fun('?49,'?51),fun('P,'?53)),bool),bool) (\t:fun(fun('?49,'?51),fun('P,'?53)). (#forall:fun(fun(fun(fun('?49,'?51),fun('P,'?53)),bool),bool) (\y:fun(fun('?49,'?51),fun('P,'?53)). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((((#admissible:fun(fun('?49,fun('?50,bool)),fun(fun(fun('?49,'?51),fun('P,bool)),fun(fun('P,'?50),fun(fun(fun('?49,'?51),fun('P,'?52)),bool)))) <<:fun('?49,fun('?50,bool))) p:fun(fun('?49,'?51),fun('P,bool))) s:fun('P,'?50)) pat:fun(fun('?49,'?51),fun('P,'?52)))) ((#/\:fun(bool,fun(bool,bool)) ((((#admissible:fun(fun('?49,fun('?50,bool)),fun(fun(fun('?49,'?51),fun('P,bool)),fun(fun('P,'?50),fun(fun(fun('?49,'?51),fun('P,'?52)),bool)))) <<:fun('?49,fun('?50,bool))) p:fun(fun('?49,'?51),fun('P,bool))) s:fun('P,'?50)) e:fun(fun('?49,'?51),fun('P,'?52)))) ((#/\:fun(bool,fun(bool,bool)) ((((#admissible:fun(fun('?49,fun('?50,bool)),fun(fun(fun('?49,'?51),fun('P,bool)),fun(fun('P,'?50),fun(fun(fun('?49,'?51),fun('P,'?53)),bool)))) <<:fun('?49,fun('?50,bool))) (\f:fun('?49,'?51). (\x:'P. ((#/\:fun(bool,fun(bool,bool)) ((p:fun(fun('?49,'?51),fun('P,bool)) f:fun('?49,'?51)) x:'P)) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('?52,fun('?52,bool)) ((pat:fun(fun('?49,'?51),fun('P,'?52)) f:fun('?49,'?51)) x:'P)) ((e:fun(fun('?49,'?51),fun('P,'?52)) f:fun('?49,'?51)) x:'P))) ((q:fun(fun('?49,'?51),fun('P,bool)) f:fun('?49,'?51)) x:'P)))))) s:fun('P,'?50)) t:fun(fun('?49,'?51),fun('P,'?53)))) ((#/\:fun(bool,fun(bool,bool)) ((((#admissible:fun(fun('?49,fun('?50,bool)),fun(fun(fun('?49,'?51),fun('P,bool)),fun(fun('P,'?50),fun(fun(fun('?49,'?51),fun('P,bool)),bool)))) <<:fun('?49,fun('?50,bool))) (\f:fun('?49,'?51). (\x:'P. ((#/\:fun(bool,fun(bool,bool)) ((p:fun(fun('?49,'?51),fun('P,bool)) f:fun('?49,'?51)) x:'P)) ((#=:fun('?52,fun('?52,bool)) ((pat:fun(fun('?49,'?51),fun('P,'?52)) f:fun('?49,'?51)) x:'P)) ((e:fun(fun('?49,'?51),fun('P,'?52)) f:fun('?49,'?51)) x:'P)))))) s:fun('P,'?50)) q:fun(fun('?49,'?51),fun('P,bool)))) ((((#admissible:fun(fun('?49,fun('?50,bool)),fun(fun(fun('?49,'?51),fun('P,bool)),fun(fun('P,'?50),fun(fun(fun('?49,'?51),fun('P,'?53)),bool)))) <<:fun('?49,fun('?50,bool))) (\f:fun('?49,'?51). (\x:'P. ((#/\:fun(bool,fun(bool,bool)) ((p:fun(fun('?49,'?51),fun('P,bool)) f:fun('?49,'?51)) x:'P)) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('?52,fun('?52,bool)) ((pat:fun(fun('?49,'?51),fun('P,'?52)) f:fun('?49,'?51)) x:'P)) ((e:fun(fun('?49,'?51),fun('P,'?52)) f:fun('?49,'?51)) x:'P))) ((q:fun(fun('?49,'?51),fun('P,bool)) f:fun('?49,'?51)) x:'P)))))) s:fun('P,'?50)) y:fun(fun('?49,'?51),fun('P,'?53)))))))) ((((#admissible:fun(fun('?49,fun('?50,bool)),fun(fun(fun('?49,'?51),fun('P,bool)),fun(fun('P,'?50),fun(fun(fun('?49,'?51),fun('P,bool)),bool)))) <<:fun('?49,fun('?50,bool))) p:fun(fun('?49,'?51),fun('P,bool))) s:fun('P,'?50)) (\f:fun('?49,'?51). (\x:'P. (((#_GUARDED_PATTERN:fun(bool,fun(bool,fun(bool,bool))) ((#GEQ:fun('?52,fun('?52,bool)) ((pat:fun(fun('?49,'?51),fun('P,'?52)) f:fun('?49,'?51)) x:'P)) ((e:fun(fun('?49,'?51),fun('P,'?52)) f:fun('?49,'?51)) x:'P))) ((q:fun(fun('?49,'?51),fun('P,bool)) f:fun('?49,'?51)) x:'P)) ((#GEQ:fun('?53,fun('?53,bool)) ((t:fun(fun('?49,'?51),fun('P,'?53)) f:fun('?49,'?51)) x:'P)) ((y:fun(fun('?49,'?51),fun('P,'?53)) f:fun('?49,'?51)) x:'P)))))))))))))))))))))))
      #|ADMISSIBLE_NSUM =  |- (#forall:fun(fun(fun('B,fun('A,bool)),bool),bool) (\<<:fun('B,fun('A,bool)). (#forall:fun(fun(fun(fun('B,'C),fun('P,bool)),bool),bool) (\p:fun(fun('B,'C),fun('P,bool)). (#forall:fun(fun(fun('P,'A),bool),bool) (\s:fun('P,'A). (#forall:fun(fun(fun(fun('B,'C),fun('P,fun(num,num))),bool),bool) (\h:fun(fun('B,'C),fun('P,fun(num,num))). (#forall:fun(fun(fun('P,num),bool),bool) (\a:fun('P,num). (#forall:fun(fun(fun('P,num),bool),bool) (\b:fun('P,num). ((#==>:fun(bool,fun(bool,bool)) ((((#admissible:fun(fun('B,fun('A,bool)),fun(fun(fun('B,'C),fun(prod(num,'P),bool)),fun(fun(prod(num,'P),'A),fun(fun(fun('B,'C),fun(prod(num,'P),num)),bool)))) <<:fun('B,fun('A,bool))) (\f:fun('B,'C). (#GABS:fun(fun(fun(prod(num,'P),bool),bool),fun(prod(num,'P),bool)) (\f:fun(prod(num,'P),bool). (#forall:fun(fun(num,bool),bool) (\k:num. (#forall:fun(fun('P,bool),bool) (\x:'P. ((#GEQ:fun(bool,fun(bool,bool)) (f:fun(prod(num,'P),bool) ((#,:fun(num,fun('P,prod(num,'P))) k:num) x:'P))) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (a:fun('P,num) x:'P)) k:num)) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) k:num) (b:fun('P,num) x:'P))) ((p:fun(fun('B,'C),fun('P,bool)) f:fun('B,'C)) x:'P)))))))))))) (#GABS:fun(fun(fun(prod(num,'P),'A),bool),fun(prod(num,'P),'A)) (\f:fun(prod(num,'P),'A). (#forall:fun(fun(num,bool),bool) (\k:num. (#forall:fun(fun('P,bool),bool) (\x:'P. ((#GEQ:fun('A,fun('A,bool)) (f:fun(prod(num,'P),'A) ((#,:fun(num,fun('P,prod(num,'P))) k:num) x:'P))) (s:fun('P,'A) x:'P))))))))) (\f:fun('B,'C). (#GABS:fun(fun(fun(prod(num,'P),num),bool),fun(prod(num,'P),num)) (\f:fun(prod(num,'P),num). (#forall:fun(fun(num,bool),bool) (\k:num. (#forall:fun(fun('P,bool),bool) (\x:'P. ((#GEQ:fun(num,fun(num,bool)) (f:fun(prod(num,'P),num) ((#,:fun(num,fun('P,prod(num,'P))) k:num) x:'P))) (((h:fun(fun('B,'C),fun('P,fun(num,num))) f:fun('B,'C)) x:'P) k:num))))))))))) ((((#admissible:fun(fun('B,fun('A,bool)),fun(fun(fun('B,'C),fun('P,bool)),fun(fun('P,'A),fun(fun(fun('B,'C),fun('P,num)),bool)))) <<:fun('B,fun('A,bool))) p:fun(fun('B,'C),fun('P,bool))) s:fun('P,'A)) (\f:fun('B,'C). (\x:'P. ((#nsum:fun(fun(num,bool),fun(fun(num,num),num)) ((#..:fun(num,fun(num,fun(num,bool))) (a:fun('P,num) x:'P)) (b:fun('P,num) x:'P))) ((h:fun(fun('B,'C),fun('P,fun(num,num))) f:fun('B,'C)) x:'P))))))))))))))))))
      #|ADMISSIBLE_SUM =  |- (#forall:fun(fun(fun('B,fun('A,bool)),bool),bool) (\<<:fun('B,fun('A,bool)). (#forall:fun(fun(fun(fun('B,'C),fun('P,bool)),bool),bool) (\p:fun(fun('B,'C),fun('P,bool)). (#forall:fun(fun(fun('P,'A),bool),bool) (\s:fun('P,'A). (#forall:fun(fun(fun(fun('B,'C),fun('P,fun(num,real))),bool),bool) (\h:fun(fun('B,'C),fun('P,fun(num,real))). (#forall:fun(fun(fun('P,num),bool),bool) (\a:fun('P,num). (#forall:fun(fun(fun('P,num),bool),bool) (\b:fun('P,num). ((#==>:fun(bool,fun(bool,bool)) ((((#admissible:fun(fun('B,fun('A,bool)),fun(fun(fun('B,'C),fun(prod(num,'P),bool)),fun(fun(prod(num,'P),'A),fun(fun(fun('B,'C),fun(prod(num,'P),real)),bool)))) <<:fun('B,fun('A,bool))) (\f:fun('B,'C). (#GABS:fun(fun(fun(prod(num,'P),bool),bool),fun(prod(num,'P),bool)) (\f:fun(prod(num,'P),bool). (#forall:fun(fun(num,bool),bool) (\k:num. (#forall:fun(fun('P,bool),bool) (\x:'P. ((#GEQ:fun(bool,fun(bool,bool)) (f:fun(prod(num,'P),bool) ((#,:fun(num,fun('P,prod(num,'P))) k:num) x:'P))) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (a:fun('P,num) x:'P)) k:num)) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) k:num) (b:fun('P,num) x:'P))) ((p:fun(fun('B,'C),fun('P,bool)) f:fun('B,'C)) x:'P)))))))))))) (#GABS:fun(fun(fun(prod(num,'P),'A),bool),fun(prod(num,'P),'A)) (\f:fun(prod(num,'P),'A). (#forall:fun(fun(num,bool),bool) (\k:num. (#forall:fun(fun('P,bool),bool) (\x:'P. ((#GEQ:fun('A,fun('A,bool)) (f:fun(prod(num,'P),'A) ((#,:fun(num,fun('P,prod(num,'P))) k:num) x:'P))) (s:fun('P,'A) x:'P))))))))) (\f:fun('B,'C). (#GABS:fun(fun(fun(prod(num,'P),real),bool),fun(prod(num,'P),real)) (\f:fun(prod(num,'P),real). (#forall:fun(fun(num,bool),bool) (\k:num. (#forall:fun(fun('P,bool),bool) (\x:'P. ((#GEQ:fun(real,fun(real,bool)) (f:fun(prod(num,'P),real) ((#,:fun(num,fun('P,prod(num,'P))) k:num) x:'P))) (((h:fun(fun('B,'C),fun('P,fun(num,real))) f:fun('B,'C)) x:'P) k:num))))))))))) ((((#admissible:fun(fun('B,fun('A,bool)),fun(fun(fun('B,'C),fun('P,bool)),fun(fun('P,'A),fun(fun(fun('B,'C),fun('P,real)),bool)))) <<:fun('B,fun('A,bool))) p:fun(fun('B,'C),fun('P,bool))) s:fun('P,'A)) (\f:fun('B,'C). (\x:'P. ((#sum:fun(fun(num,bool),fun(fun(num,real),real)) ((#..:fun(num,fun(num,fun(num,bool))) (a:fun('P,num) x:'P)) (b:fun('P,num) x:'P))) ((h:fun(fun('B,'C),fun('P,fun(num,real))) f:fun('B,'C)) x:'P))))))))))))))))))
      #|ADMISSIBLE_MAP =  |- (#forall:fun(fun(fun('A,fun('?54,bool)),bool),bool) (\<<:fun('A,fun('?54,bool)). (#forall:fun(fun(fun(fun('A,'B),fun('P,bool)),bool),bool) (\p:fun(fun('A,'B),fun('P,bool)). (#forall:fun(fun(fun('P,'?54),bool),bool) (\s:fun('P,'?54). (#forall:fun(fun(fun(fun('A,'B),fun('P,fun('?55,'?56))),bool),bool) (\h:fun(fun('A,'B),fun('P,fun('?55,'?56))). (#forall:fun(fun(fun(fun('A,'B),fun('P,list('?55))),bool),bool) (\l:fun(fun('A,'B),fun('P,list('?55))). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((((#admissible:fun(fun('A,fun('?54,bool)),fun(fun(fun('A,'B),fun('P,bool)),fun(fun('P,'?54),fun(fun(fun('A,'B),fun('P,list('?55))),bool)))) <<:fun('A,fun('?54,bool))) p:fun(fun('A,'B),fun('P,bool))) s:fun('P,'?54)) l:fun(fun('A,'B),fun('P,list('?55))))) ((((#admissible:fun(fun('A,fun('?54,bool)),fun(fun(fun('A,'B),fun(prod('?55,'P),bool)),fun(fun(prod('?55,'P),'?54),fun(fun(fun('A,'B),fun(prod('?55,'P),'?56)),bool)))) <<:fun('A,fun('?54,bool))) (\f:fun('A,'B). (#GABS:fun(fun(fun(prod('?55,'P),bool),bool),fun(prod('?55,'P),bool)) (\f:fun(prod('?55,'P),bool). (#forall:fun(fun('?55,bool),bool) (\y:'?55. (#forall:fun(fun('P,bool),bool) (\x:'P. ((#GEQ:fun(bool,fun(bool,bool)) (f:fun(prod('?55,'P),bool) ((#,:fun('?55,fun('P,prod('?55,'P))) y:'?55) x:'P))) ((#/\:fun(bool,fun(bool,bool)) ((p:fun(fun('A,'B),fun('P,bool)) f:fun('A,'B)) x:'P)) ((#MEM:fun('?55,fun(list('?55),bool)) y:'?55) ((l:fun(fun('A,'B),fun('P,list('?55))) f:fun('A,'B)) x:'P)))))))))))) (#GABS:fun(fun(fun(prod('?55,'P),'?54),bool),fun(prod('?55,'P),'?54)) (\f:fun(prod('?55,'P),'?54). (#forall:fun(fun('?55,bool),bool) (\y:'?55. (#forall:fun(fun('P,bool),bool) (\x:'P. ((#GEQ:fun('?54,fun('?54,bool)) (f:fun(prod('?55,'P),'?54) ((#,:fun('?55,fun('P,prod('?55,'P))) y:'?55) x:'P))) (s:fun('P,'?54) x:'P))))))))) (\f:fun('A,'B). (#GABS:fun(fun(fun(prod('?55,'P),'?56),bool),fun(prod('?55,'P),'?56)) (\f:fun(prod('?55,'P),'?56). (#forall:fun(fun('?55,bool),bool) (\y:'?55. (#forall:fun(fun('P,bool),bool) (\x:'P. ((#GEQ:fun('?56,fun('?56,bool)) (f:fun(prod('?55,'P),'?56) ((#,:fun('?55,fun('P,prod('?55,'P))) y:'?55) x:'P))) (((h:fun(fun('A,'B),fun('P,fun('?55,'?56))) f:fun('A,'B)) x:'P) y:'?55)))))))))))) ((((#admissible:fun(fun('A,fun('?54,bool)),fun(fun(fun('A,'B),fun('P,bool)),fun(fun('P,'?54),fun(fun(fun('A,'B),fun('P,list('?56))),bool)))) <<:fun('A,fun('?54,bool))) p:fun(fun('A,'B),fun('P,bool))) s:fun('P,'?54)) (\f:fun('A,'B). (\x:'P. ((#MAP:fun(fun('?55,'?56),fun(list('?55),list('?56))) ((h:fun(fun('A,'B),fun('P,fun('?55,'?56))) f:fun('A,'B)) x:'P)) ((l:fun(fun('A,'B),fun('P,list('?55))) f:fun('A,'B)) x:'P))))))))))))))))
      #|ADMISSIBLE_MATCH_SEQPATTERN =  |- (#forall:fun(fun(fun('?57,fun('?58,bool)),bool),bool) (\<<:fun('?57,fun('?58,bool)). (#forall:fun(fun(fun(fun('?57,'?59),fun('P,bool)),bool),bool) (\p:fun(fun('?57,'?59),fun('P,bool)). (#forall:fun(fun(fun('P,'?58),bool),bool) (\s:fun('P,'?58). (#forall:fun(fun(fun(fun('?57,'?59),fun('P,fun('?60,fun('?61,bool)))),bool),bool) (\c1:fun(fun('?57,'?59),fun('P,fun('?60,fun('?61,bool)))). (#forall:fun(fun(fun(fun('?57,'?59),fun('P,fun('?60,fun('?61,bool)))),bool),bool) (\c2:fun(fun('?57,'?59),fun('P,fun('?60,fun('?61,bool)))). (#forall:fun(fun(fun(fun('?57,'?59),fun('P,'?60)),bool),bool) (\e:fun(fun('?57,'?59),fun('P,'?60)). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((((#admissible:fun(fun('?57,fun('?58,bool)),fun(fun(fun('?57,'?59),fun('P,bool)),fun(fun('P,'?58),fun(fun(fun('?57,'?59),fun('P,bool)),bool)))) <<:fun('?57,fun('?58,bool))) p:fun(fun('?57,'?59),fun('P,bool))) s:fun('P,'?58)) (\f:fun('?57,'?59). (\x:'P. (#?:fun(fun('?61,bool),bool) (\y:'?61. ((((c1:fun(fun('?57,'?59),fun('P,fun('?60,fun('?61,bool)))) f:fun('?57,'?59)) x:'P) ((e:fun(fun('?57,'?59),fun('P,'?60)) f:fun('?57,'?59)) x:'P)) y:'?61))))))) ((#/\:fun(bool,fun(bool,bool)) ((((#admissible:fun(fun('?57,fun('?58,bool)),fun(fun(fun('?57,'?59),fun('P,bool)),fun(fun('P,'?58),fun(fun(fun('?57,'?59),fun('P,'?61)),bool)))) <<:fun('?57,fun('?58,bool))) (\f:fun('?57,'?59). (\x:'P. ((#/\:fun(bool,fun(bool,bool)) ((p:fun(fun('?57,'?59),fun('P,bool)) f:fun('?57,'?59)) x:'P)) (#?:fun(fun('?61,bool),bool) (\y:'?61. ((((c1:fun(fun('?57,'?59),fun('P,fun('?60,fun('?61,bool)))) f:fun('?57,'?59)) x:'P) ((e:fun(fun('?57,'?59),fun('P,'?60)) f:fun('?57,'?59)) x:'P)) y:'?61))))))) s:fun('P,'?58)) (\f:fun('?57,'?59). (\x:'P. ((#_MATCH:fun('?60,fun(fun('?60,fun('?61,bool)),'?61)) ((e:fun(fun('?57,'?59),fun('P,'?60)) f:fun('?57,'?59)) x:'P)) ((c1:fun(fun('?57,'?59),fun('P,fun('?60,fun('?61,bool)))) f:fun('?57,'?59)) x:'P)))))) ((((#admissible:fun(fun('?57,fun('?58,bool)),fun(fun(fun('?57,'?59),fun('P,bool)),fun(fun('P,'?58),fun(fun(fun('?57,'?59),fun('P,'?61)),bool)))) <<:fun('?57,fun('?58,bool))) (\f:fun('?57,'?59). (\x:'P. ((#/\:fun(bool,fun(bool,bool)) ((p:fun(fun('?57,'?59),fun('P,bool)) f:fun('?57,'?59)) x:'P)) (#~:fun(bool,bool) (#?:fun(fun('?61,bool),bool) (\y:'?61. ((((c1:fun(fun('?57,'?59),fun('P,fun('?60,fun('?61,bool)))) f:fun('?57,'?59)) x:'P) ((e:fun(fun('?57,'?59),fun('P,'?60)) f:fun('?57,'?59)) x:'P)) y:'?61)))))))) s:fun('P,'?58)) (\f:fun('?57,'?59). (\x:'P. ((#_MATCH:fun('?60,fun(fun('?60,fun('?61,bool)),'?61)) ((e:fun(fun('?57,'?59),fun('P,'?60)) f:fun('?57,'?59)) x:'P)) ((c2:fun(fun('?57,'?59),fun('P,fun('?60,fun('?61,bool)))) f:fun('?57,'?59)) x:'P)))))))) ((((#admissible:fun(fun('?57,fun('?58,bool)),fun(fun(fun('?57,'?59),fun('P,bool)),fun(fun('P,'?58),fun(fun(fun('?57,'?59),fun('P,'?61)),bool)))) <<:fun('?57,fun('?58,bool))) p:fun(fun('?57,'?59),fun('P,bool))) s:fun('P,'?58)) (\f:fun('?57,'?59). (\x:'P. ((#_MATCH:fun('?60,fun(fun('?60,fun('?61,bool)),'?61)) ((e:fun(fun('?57,'?59),fun('P,'?60)) f:fun('?57,'?59)) x:'P)) ((#_SEQPATTERN:fun(fun('?60,fun('?61,bool)),fun(fun('?60,fun('?61,bool)),fun('?60,fun('?61,bool)))) ((c1:fun(fun('?57,'?59),fun('P,fun('?60,fun('?61,bool)))) f:fun('?57,'?59)) x:'P)) ((c2:fun(fun('?57,'?59),fun('P,fun('?60,fun('?61,bool)))) f:fun('?57,'?59)) x:'P)))))))))))))))))))
      #|ADMISSIBLE_IMP_SUPERADMISSIBLE =  |- (#forall:fun(fun(fun('A,fun('A,bool)),bool),bool) (\<<:fun('A,fun('A,bool)). (#forall:fun(fun(fun(fun('A,'B),fun('P,bool)),bool),bool) (\p:fun(fun('A,'B),fun('P,bool)). (#forall:fun(fun(fun('P,'A),bool),bool) (\s:fun('P,'A). (#forall:fun(fun(fun(fun('A,'B),fun('P,'B)),bool),bool) (\t:fun(fun('A,'B),fun('P,'B)). ((#==>:fun(bool,fun(bool,bool)) ((((#admissible:fun(fun('A,fun('A,bool)),fun(fun(fun('A,'B),fun('P,bool)),fun(fun('P,'A),fun(fun(fun('A,'B),fun('P,'B)),bool)))) <<:fun('A,fun('A,bool))) p:fun(fun('A,'B),fun('P,bool))) s:fun('P,'A)) t:fun(fun('A,'B),fun('P,'B)))) ((((#superadmissible:fun(fun('A,fun('A,bool)),fun(fun(fun('A,'B),fun('P,bool)),fun(fun('P,'A),fun(fun(fun('A,'B),fun('P,'B)),bool)))) <<:fun('A,fun('A,bool))) p:fun(fun('A,'B),fun('P,bool))) s:fun('P,'A)) t:fun(fun('A,'B),fun('P,'B))))))))))))
      #|SUPERADMISSIBLE_CONST =  |- (#forall:fun(fun(fun(fun('?62,'?63),fun('?64,bool)),bool),bool) (\p:fun(fun('?62,'?63),fun('?64,bool)). (#forall:fun(fun(fun('?64,'?62),bool),bool) (\s:fun('?64,'?62). (#forall:fun(fun(fun('?64,'?63),bool),bool) (\c:fun('?64,'?63). ((((#superadmissible:fun(fun('?62,fun('?62,bool)),fun(fun(fun('?62,'?63),fun('?64,bool)),fun(fun('?64,'?62),fun(fun(fun('?62,'?63),fun('?64,'?63)),bool)))) <<:fun('?62,fun('?62,bool))) p:fun(fun('?62,'?63),fun('?64,bool))) s:fun('?64,'?62)) (\f:fun('?62,'?63). c:fun('?64,'?63)))))))))
      #|SUPERADMISSIBLE_TAIL =  |- (#forall:fun(fun(fun('A,fun('A,bool)),bool),bool) (\<<:fun('A,fun('A,bool)). (#forall:fun(fun(fun(fun('A,'B),fun('P,bool)),bool),bool) (\p:fun(fun('A,'B),fun('P,bool)). (#forall:fun(fun(fun('P,'A),bool),bool) (\s:fun('P,'A). (#forall:fun(fun(fun(fun('A,'B),fun('P,'A)),bool),bool) (\t:fun(fun('A,'B),fun('P,'A)). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((((#admissible:fun(fun('A,fun('A,bool)),fun(fun(fun('A,'B),fun('P,bool)),fun(fun('P,'A),fun(fun(fun('A,'B),fun('P,'A)),bool)))) <<:fun('A,fun('A,bool))) p:fun(fun('A,'B),fun('P,bool))) s:fun('P,'A)) t:fun(fun('A,'B),fun('P,'A)))) (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun('P,bool),bool) (\a:'P. ((#==>:fun(bool,fun(bool,bool)) ((p:fun(fun('A,'B),fun('P,bool)) f:fun('A,'B)) a:'P)) (#forall:fun(fun('A,bool),bool) (\y:'A. ((#==>:fun(bool,fun(bool,bool)) ((<<:fun('A,fun('A,bool)) y:'A) ((t:fun(fun('A,'B),fun('P,'A)) f:fun('A,'B)) a:'P))) ((<<:fun('A,fun('A,bool)) y:'A) (s:fun('P,'A) a:'P)))))))))))) ((((#superadmissible:fun(fun('A,fun('A,bool)),fun(fun(fun('A,'B),fun('P,bool)),fun(fun('P,'A),fun(fun(fun('A,'B),fun('P,'B)),bool)))) <<:fun('A,fun('A,bool))) p:fun(fun('A,'B),fun('P,bool))) s:fun('P,'A)) (\f:fun('A,'B). (\x:'P. (f:fun('A,'B) ((t:fun(fun('A,'B),fun('P,'A)) f:fun('A,'B)) x:'P))))))))))))))
      #|SUPERADMISSIBLE_COND =  |- (#forall:fun(fun(fun('A,fun('A,bool)),bool),bool) (\<<:fun('A,fun('A,bool)). (#forall:fun(fun(fun(fun('A,'B),fun('P,bool)),bool),bool) (\p:fun(fun('A,'B),fun('P,bool)). (#forall:fun(fun(fun(fun('A,'B),fun('P,bool)),bool),bool) (\P:fun(fun('A,'B),fun('P,bool)). (#forall:fun(fun(fun('P,'A),bool),bool) (\s:fun('P,'A). (#forall:fun(fun(fun(fun('A,'B),fun('P,'B)),bool),bool) (\h:fun(fun('A,'B),fun('P,'B)). (#forall:fun(fun(fun(fun('A,'B),fun('P,'B)),bool),bool) (\k:fun(fun('A,'B),fun('P,'B)). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((((#admissible:fun(fun('A,fun('A,bool)),fun(fun(fun('A,'B),fun('P,bool)),fun(fun('P,'A),fun(fun(fun('A,'B),fun('P,bool)),bool)))) <<:fun('A,fun('A,bool))) p:fun(fun('A,'B),fun('P,bool))) s:fun('P,'A)) P:fun(fun('A,'B),fun('P,bool)))) ((#/\:fun(bool,fun(bool,bool)) ((((#superadmissible:fun(fun('A,fun('A,bool)),fun(fun(fun('A,'B),fun('P,bool)),fun(fun('P,'A),fun(fun(fun('A,'B),fun('P,'B)),bool)))) <<:fun('A,fun('A,bool))) (\f:fun('A,'B). (\x:'P. ((#/\:fun(bool,fun(bool,bool)) ((p:fun(fun('A,'B),fun('P,bool)) f:fun('A,'B)) x:'P)) ((P:fun(fun('A,'B),fun('P,bool)) f:fun('A,'B)) x:'P))))) s:fun('P,'A)) h:fun(fun('A,'B),fun('P,'B)))) ((((#superadmissible:fun(fun('A,fun('A,bool)),fun(fun(fun('A,'B),fun('P,bool)),fun(fun('P,'A),fun(fun(fun('A,'B),fun('P,'B)),bool)))) <<:fun('A,fun('A,bool))) (\f:fun('A,'B). (\x:'P. ((#/\:fun(bool,fun(bool,bool)) ((p:fun(fun('A,'B),fun('P,bool)) f:fun('A,'B)) x:'P)) (#~:fun(bool,bool) ((P:fun(fun('A,'B),fun('P,bool)) f:fun('A,'B)) x:'P)))))) s:fun('P,'A)) k:fun(fun('A,'B),fun('P,'B)))))) ((((#superadmissible:fun(fun('A,fun('A,bool)),fun(fun(fun('A,'B),fun('P,bool)),fun(fun('P,'A),fun(fun(fun('A,'B),fun('P,'B)),bool)))) <<:fun('A,fun('A,bool))) p:fun(fun('A,'B),fun('P,bool))) s:fun('P,'A)) (\f:fun('A,'B). (\x:'P. (((#COND:fun(bool,fun('B,fun('B,'B))) ((P:fun(fun('A,'B),fun('P,bool)) f:fun('A,'B)) x:'P)) ((h:fun(fun('A,'B),fun('P,'B)) f:fun('A,'B)) x:'P)) ((k:fun(fun('A,'B),fun('P,'B)) f:fun('A,'B)) x:'P))))))))))))))))))
      #|SUPERADMISSIBLE_MATCH_SEQPATTERN =  |- (#forall:fun(fun(fun('?65,fun('?65,bool)),bool),bool) (\<<:fun('?65,fun('?65,bool)). (#forall:fun(fun(fun(fun('?65,'?66),fun('P,bool)),bool),bool) (\p:fun(fun('?65,'?66),fun('P,bool)). (#forall:fun(fun(fun('P,'?65),bool),bool) (\s:fun('P,'?65). (#forall:fun(fun(fun(fun('?65,'?66),fun('P,fun('?67,fun('?66,bool)))),bool),bool) (\c1:fun(fun('?65,'?66),fun('P,fun('?67,fun('?66,bool)))). (#forall:fun(fun(fun(fun('?65,'?66),fun('P,fun('?67,fun('?66,bool)))),bool),bool) (\c2:fun(fun('?65,'?66),fun('P,fun('?67,fun('?66,bool)))). (#forall:fun(fun(fun(fun('?65,'?66),fun('P,'?67)),bool),bool) (\e:fun(fun('?65,'?66),fun('P,'?67)). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((((#admissible:fun(fun('?65,fun('?65,bool)),fun(fun(fun('?65,'?66),fun('P,bool)),fun(fun('P,'?65),fun(fun(fun('?65,'?66),fun('P,bool)),bool)))) <<:fun('?65,fun('?65,bool))) p:fun(fun('?65,'?66),fun('P,bool))) s:fun('P,'?65)) (\f:fun('?65,'?66). (\x:'P. (#?:fun(fun('?66,bool),bool) (\y:'?66. ((((c1:fun(fun('?65,'?66),fun('P,fun('?67,fun('?66,bool)))) f:fun('?65,'?66)) x:'P) ((e:fun(fun('?65,'?66),fun('P,'?67)) f:fun('?65,'?66)) x:'P)) y:'?66))))))) ((#/\:fun(bool,fun(bool,bool)) ((((#superadmissible:fun(fun('?65,fun('?65,bool)),fun(fun(fun('?65,'?66),fun('P,bool)),fun(fun('P,'?65),fun(fun(fun('?65,'?66),fun('P,'?66)),bool)))) <<:fun('?65,fun('?65,bool))) (\f:fun('?65,'?66). (\x:'P. ((#/\:fun(bool,fun(bool,bool)) ((p:fun(fun('?65,'?66),fun('P,bool)) f:fun('?65,'?66)) x:'P)) (#?:fun(fun('?66,bool),bool) (\y:'?66. ((((c1:fun(fun('?65,'?66),fun('P,fun('?67,fun('?66,bool)))) f:fun('?65,'?66)) x:'P) ((e:fun(fun('?65,'?66),fun('P,'?67)) f:fun('?65,'?66)) x:'P)) y:'?66))))))) s:fun('P,'?65)) (\f:fun('?65,'?66). (\x:'P. ((#_MATCH:fun('?67,fun(fun('?67,fun('?66,bool)),'?66)) ((e:fun(fun('?65,'?66),fun('P,'?67)) f:fun('?65,'?66)) x:'P)) ((c1:fun(fun('?65,'?66),fun('P,fun('?67,fun('?66,bool)))) f:fun('?65,'?66)) x:'P)))))) ((((#superadmissible:fun(fun('?65,fun('?65,bool)),fun(fun(fun('?65,'?66),fun('P,bool)),fun(fun('P,'?65),fun(fun(fun('?65,'?66),fun('P,'?66)),bool)))) <<:fun('?65,fun('?65,bool))) (\f:fun('?65,'?66). (\x:'P. ((#/\:fun(bool,fun(bool,bool)) ((p:fun(fun('?65,'?66),fun('P,bool)) f:fun('?65,'?66)) x:'P)) (#~:fun(bool,bool) (#?:fun(fun('?66,bool),bool) (\y:'?66. ((((c1:fun(fun('?65,'?66),fun('P,fun('?67,fun('?66,bool)))) f:fun('?65,'?66)) x:'P) ((e:fun(fun('?65,'?66),fun('P,'?67)) f:fun('?65,'?66)) x:'P)) y:'?66)))))))) s:fun('P,'?65)) (\f:fun('?65,'?66). (\x:'P. ((#_MATCH:fun('?67,fun(fun('?67,fun('?66,bool)),'?66)) ((e:fun(fun('?65,'?66),fun('P,'?67)) f:fun('?65,'?66)) x:'P)) ((c2:fun(fun('?65,'?66),fun('P,fun('?67,fun('?66,bool)))) f:fun('?65,'?66)) x:'P)))))))) ((((#superadmissible:fun(fun('?65,fun('?65,bool)),fun(fun(fun('?65,'?66),fun('P,bool)),fun(fun('P,'?65),fun(fun(fun('?65,'?66),fun('P,'?66)),bool)))) <<:fun('?65,fun('?65,bool))) p:fun(fun('?65,'?66),fun('P,bool))) s:fun('P,'?65)) (\f:fun('?65,'?66). (\x:'P. ((#_MATCH:fun('?67,fun(fun('?67,fun('?66,bool)),'?66)) ((e:fun(fun('?65,'?66),fun('P,'?67)) f:fun('?65,'?66)) x:'P)) ((#_SEQPATTERN:fun(fun('?67,fun('?66,bool)),fun(fun('?67,fun('?66,bool)),fun('?67,fun('?66,bool)))) ((c1:fun(fun('?65,'?66),fun('P,fun('?67,fun('?66,bool)))) f:fun('?65,'?66)) x:'P)) ((c2:fun(fun('?65,'?66),fun('P,fun('?67,fun('?66,bool)))) f:fun('?65,'?66)) x:'P)))))))))))))))))))
      #|SUPERADMISSIBLE_MATCH_UNGUARDED_PATTERN =  |- (#forall:fun(fun(fun('A,fun('A,bool)),bool),bool) (\<<:fun('A,fun('A,bool)). (#forall:fun(fun(fun(fun('A,'B),fun('P,bool)),bool),bool) (\p:fun(fun('A,'B),fun('P,bool)). (#forall:fun(fun(fun('P,'A),bool),bool) (\s:fun('P,'A). (#forall:fun(fun(fun('P,'D),bool),bool) (\e:fun('P,'D). (#forall:fun(fun(fun('Q,'D),bool),bool) (\pat:fun('Q,'D). (#forall:fun(fun(fun('P,fun('Q,'A)),bool),bool) (\arg:fun('P,fun('Q,'A)). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun('P,bool),bool) (\a:'P. (#forall:fun(fun('Q,bool),bool) (\t:'Q. (#forall:fun(fun('Q,bool),bool) (\u:'Q. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((p:fun(fun('A,'B),fun('P,bool)) f:fun('A,'B)) a:'P)) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('D,fun('D,bool)) (pat:fun('Q,'D) t:'Q)) (e:fun('P,'D) a:'P))) ((#=:fun('D,fun('D,bool)) (pat:fun('Q,'D) u:'Q)) (e:fun('P,'D) a:'P))))) ((#=:fun('A,fun('A,bool)) ((arg:fun('P,fun('Q,'A)) a:'P) t:'Q)) ((arg:fun('P,fun('Q,'A)) a:'P) u:'Q)))))))))))) (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun('P,bool),bool) (\a:'P. (#forall:fun(fun('Q,bool),bool) (\t:'Q. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((p:fun(fun('A,'B),fun('P,bool)) f:fun('A,'B)) a:'P)) ((#=:fun('D,fun('D,bool)) (pat:fun('Q,'D) t:'Q)) (e:fun('P,'D) a:'P)))) (#forall:fun(fun('A,bool),bool) (\y:'A. ((#==>:fun(bool,fun(bool,bool)) ((<<:fun('A,fun('A,bool)) y:'A) ((arg:fun('P,fun('Q,'A)) a:'P) t:'Q))) ((<<:fun('A,fun('A,bool)) y:'A) (s:fun('P,'A) a:'P)))))))))))))) ((((#superadmissible:fun(fun('A,fun('A,bool)),fun(fun(fun('A,'B),fun('P,bool)),fun(fun('P,'A),fun(fun(fun('A,'B),fun('P,'B)),bool)))) <<:fun('A,fun('A,bool))) p:fun(fun('A,'B),fun('P,bool))) s:fun('P,'A)) (\f:fun('A,'B). (\x:'P. ((#_MATCH:fun('D,fun(fun('D,fun('B,bool)),'B)) (e:fun('P,'D) x:'P)) (\u:'D. (\v:'B. (#?:fun(fun('Q,bool),bool) (\t:'Q. ((#_UNGUARDED_PATTERN:fun(bool,fun(bool,bool)) ((#GEQ:fun('D,fun('D,bool)) (pat:fun('Q,'D) t:'Q)) u:'D)) ((#GEQ:fun('B,fun('B,bool)) (f:fun('A,'B) ((arg:fun('P,fun('Q,'A)) x:'P) t:'Q))) v:'B)))))))))))))))))))))))
      #|SUPERADMISSIBLE_MATCH_GUARDED_PATTERN =  |- (#forall:fun(fun(fun('A,fun('A,bool)),bool),bool) (\<<:fun('A,fun('A,bool)). (#forall:fun(fun(fun(fun('A,'B),fun('P,bool)),bool),bool) (\p:fun(fun('A,'B),fun('P,bool)). (#forall:fun(fun(fun('P,'A),bool),bool) (\s:fun('P,'A). (#forall:fun(fun(fun('P,'D),bool),bool) (\e:fun('P,'D). (#forall:fun(fun(fun('Q,'D),bool),bool) (\pat:fun('Q,'D). (#forall:fun(fun(fun('P,fun('Q,bool)),bool),bool) (\q:fun('P,fun('Q,bool)). (#forall:fun(fun(fun('P,fun('Q,'A)),bool),bool) (\arg:fun('P,fun('Q,'A)). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun('P,bool),bool) (\a:'P. (#forall:fun(fun('Q,bool),bool) (\t:'Q. (#forall:fun(fun('Q,bool),bool) (\u:'Q. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((p:fun(fun('A,'B),fun('P,bool)) f:fun('A,'B)) a:'P)) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('D,fun('D,bool)) (pat:fun('Q,'D) t:'Q)) (e:fun('P,'D) a:'P))) ((#/\:fun(bool,fun(bool,bool)) ((q:fun('P,fun('Q,bool)) a:'P) t:'Q)) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('D,fun('D,bool)) (pat:fun('Q,'D) u:'Q)) (e:fun('P,'D) a:'P))) ((q:fun('P,fun('Q,bool)) a:'P) u:'Q)))))) ((#=:fun('A,fun('A,bool)) ((arg:fun('P,fun('Q,'A)) a:'P) t:'Q)) ((arg:fun('P,fun('Q,'A)) a:'P) u:'Q)))))))))))) (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun('P,bool),bool) (\a:'P. (#forall:fun(fun('Q,bool),bool) (\t:'Q. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((p:fun(fun('A,'B),fun('P,bool)) f:fun('A,'B)) a:'P)) ((#/\:fun(bool,fun(bool,bool)) ((q:fun('P,fun('Q,bool)) a:'P) t:'Q)) ((#=:fun('D,fun('D,bool)) (pat:fun('Q,'D) t:'Q)) (e:fun('P,'D) a:'P))))) (#forall:fun(fun('A,bool),bool) (\y:'A. ((#==>:fun(bool,fun(bool,bool)) ((<<:fun('A,fun('A,bool)) y:'A) ((arg:fun('P,fun('Q,'A)) a:'P) t:'Q))) ((<<:fun('A,fun('A,bool)) y:'A) (s:fun('P,'A) a:'P)))))))))))))) ((((#superadmissible:fun(fun('A,fun('A,bool)),fun(fun(fun('A,'B),fun('P,bool)),fun(fun('P,'A),fun(fun(fun('A,'B),fun('P,'B)),bool)))) <<:fun('A,fun('A,bool))) p:fun(fun('A,'B),fun('P,bool))) s:fun('P,'A)) (\f:fun('A,'B). (\x:'P. ((#_MATCH:fun('D,fun(fun('D,fun('B,bool)),'B)) (e:fun('P,'D) x:'P)) (\u:'D. (\v:'B. (#?:fun(fun('Q,bool),bool) (\t:'Q. (((#_GUARDED_PATTERN:fun(bool,fun(bool,fun(bool,bool))) ((#GEQ:fun('D,fun('D,bool)) (pat:fun('Q,'D) t:'Q)) u:'D)) ((q:fun('P,fun('Q,bool)) x:'P) t:'Q)) ((#GEQ:fun('B,fun('B,bool)) (f:fun('A,'B) ((arg:fun('P,fun('Q,'A)) x:'P) t:'Q))) v:'B)))))))))))))))))))))))))
      #|WF_REC_TAIL_GENERAL' =  |- (#forall:fun(fun(fun(fun('?68,'?69),fun('?68,bool)),bool),bool) (\P:fun(fun('?68,'?69),fun('?68,bool)). (#forall:fun(fun(fun(fun('?68,'?69),fun('?68,'?68)),bool),bool) (\G:fun(fun('?68,'?69),fun('?68,'?68)). (#forall:fun(fun(fun(fun('?68,'?69),fun('?68,'?69)),bool),bool) (\H:fun(fun('?68,'?69),fun('?68,'?69)). (#forall:fun(fun(fun(fun('?68,'?69),fun('?68,'?69)),bool),bool) (\H':fun(fun('?68,'?69),fun('?68,'?69)). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#WF:fun(fun('?68,fun('?68,bool)),bool) <<:fun('?68,fun('?68,bool)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('?68,'?69),bool),bool) (\f:fun('?68,'?69). (#forall:fun(fun(fun('?68,'?69),bool),bool) (\g:fun('?68,'?69). (#forall:fun(fun('?68,bool),bool) (\x:'?68. ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun('?68,bool),bool) (\z:'?68. ((#==>:fun(bool,fun(bool,bool)) ((<<:fun('?68,fun('?68,bool)) z:'?68) x:'?68)) ((#=:fun('?69,fun('?69,bool)) (f:fun('?68,'?69) z:'?68)) (g:fun('?68,'?69) z:'?68)))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(bool,fun(bool,bool)) ((P:fun(fun('?68,'?69),fun('?68,bool)) f:fun('?68,'?69)) x:'?68)) ((P:fun(fun('?68,'?69),fun('?68,bool)) g:fun('?68,'?69)) x:'?68))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('?68,fun('?68,bool)) ((G:fun(fun('?68,'?69),fun('?68,'?68)) f:fun('?68,'?69)) x:'?68)) ((G:fun(fun('?68,'?69),fun('?68,'?68)) g:fun('?68,'?69)) x:'?68))) ((#=:fun('?69,fun('?69,bool)) ((H':fun(fun('?68,'?69),fun('?68,'?69)) f:fun('?68,'?69)) x:'?68)) ((H':fun(fun('?68,'?69),fun('?68,'?69)) g:fun('?68,'?69)) x:'?68)))))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('?68,'?69),bool),bool) (\f:fun('?68,'?69). (#forall:fun(fun('?68,bool),bool) (\x:'?68. (#forall:fun(fun('?68,bool),bool) (\y:'?68. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((P:fun(fun('?68,'?69),fun('?68,bool)) f:fun('?68,'?69)) x:'?68)) ((<<:fun('?68,fun('?68,bool)) y:'?68) ((G:fun(fun('?68,'?69),fun('?68,'?68)) f:fun('?68,'?69)) x:'?68)))) ((<<:fun('?68,fun('?68,bool)) y:'?68) x:'?68))))))))) (#forall:fun(fun(fun('?68,'?69),bool),bool) (\f:fun('?68,'?69). (#forall:fun(fun('?68,bool),bool) (\x:'?68. ((#=:fun('?69,fun('?69,bool)) ((H:fun(fun('?68,'?69),fun('?68,'?69)) f:fun('?68,'?69)) x:'?68)) (((#COND:fun(bool,fun('?69,fun('?69,'?69))) ((P:fun(fun('?68,'?69),fun('?68,bool)) f:fun('?68,'?69)) x:'?68)) (f:fun('?68,'?69) ((G:fun(fun('?68,'?69),fun('?68,'?68)) f:fun('?68,'?69)) x:'?68))) ((H':fun(fun('?68,'?69),fun('?68,'?69)) f:fun('?68,'?69)) x:'?68))))))))))) (#?:fun(fun(fun('?68,'?69),bool),bool) (\f:fun('?68,'?69). (#forall:fun(fun('?68,bool),bool) (\x:'?68. ((#=:fun('?69,fun('?69,bool)) (f:fun('?68,'?69) x:'?68)) ((H:fun(fun('?68,'?69),fun('?68,'?69)) f:fun('?68,'?69)) x:'?68)))))))))))))))
      #|WF_REC_CASES =  |- (#forall:fun(fun(fun('A,fun('A,bool)),bool),bool) (\<<:fun('A,fun('A,bool)). (#forall:fun(fun(list(prod(fun('P,'A),fun(fun('A,'B),fun('P,'B)))),bool),bool) (\clauses:list(prod(fun('P,'A),fun(fun('A,'B),fun('P,'B)))). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#WF:fun(fun('A,fun('A,bool)),bool) <<:fun('A,fun('A,bool)))) ((#ALL:fun(fun(prod(fun('P,'A),fun(fun('A,'B),fun('P,'B))),bool),fun(list(prod(fun('P,'A),fun(fun('A,'B),fun('P,'B)))),bool)) (#GABS:fun(fun(fun(prod(fun('P,'A),fun(fun('A,'B),fun('P,'B))),bool),bool),fun(prod(fun('P,'A),fun(fun('A,'B),fun('P,'B))),bool)) (\f:fun(prod(fun('P,'A),fun(fun('A,'B),fun('P,'B))),bool). (#forall:fun(fun(fun('P,'A),bool),bool) (\s:fun('P,'A). (#forall:fun(fun(fun(fun('A,'B),fun('P,'B)),bool),bool) (\t:fun(fun('A,'B),fun('P,'B)). ((#GEQ:fun(bool,fun(bool,bool)) (f:fun(prod(fun('P,'A),fun(fun('A,'B),fun('P,'B))),bool) ((#,:fun(fun('P,'A),fun(fun(fun('A,'B),fun('P,'B)),prod(fun('P,'A),fun(fun('A,'B),fun('P,'B))))) s:fun('P,'A)) t:fun(fun('A,'B),fun('P,'B))))) (#?:fun(fun(fun(fun('A,'B),fun('P,bool)),bool),bool) (\P:fun(fun('A,'B),fun('P,bool)). (#?:fun(fun(fun(fun('A,'B),fun('P,'A)),bool),bool) (\G:fun(fun('A,'B),fun('P,'A)). (#?:fun(fun(fun(fun('A,'B),fun('P,'B)),bool),bool) (\H:fun(fun('A,'B),fun('P,'B)). ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun('P,bool),bool) (\a:'P. (#forall:fun(fun('A,bool),bool) (\y:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((P:fun(fun('A,'B),fun('P,bool)) f:fun('A,'B)) a:'P)) ((<<:fun('A,fun('A,bool)) y:'A) ((G:fun(fun('A,'B),fun('P,'A)) f:fun('A,'B)) a:'P)))) ((<<:fun('A,fun('A,bool)) y:'A) (s:fun('P,'A) a:'P)))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun(fun('A,'B),bool),bool) (\g:fun('A,'B). (#forall:fun(fun('P,bool),bool) (\a:'P. ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\z:'A. ((#==>:fun(bool,fun(bool,bool)) ((<<:fun('A,fun('A,bool)) z:'A) (s:fun('P,'A) a:'P))) ((#=:fun('B,fun('B,bool)) (f:fun('A,'B) z:'A)) (g:fun('A,'B) z:'A)))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(bool,fun(bool,bool)) ((P:fun(fun('A,'B),fun('P,bool)) f:fun('A,'B)) a:'P)) ((P:fun(fun('A,'B),fun('P,bool)) g:fun('A,'B)) a:'P))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('A,fun('A,bool)) ((G:fun(fun('A,'B),fun('P,'A)) f:fun('A,'B)) a:'P)) ((G:fun(fun('A,'B),fun('P,'A)) g:fun('A,'B)) a:'P))) ((#=:fun('B,fun('B,bool)) ((H:fun(fun('A,'B),fun('P,'B)) f:fun('A,'B)) a:'P)) ((H:fun(fun('A,'B),fun('P,'B)) g:fun('A,'B)) a:'P)))))))))))) (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun('P,bool),bool) (\a:'P. ((#=:fun('B,fun('B,bool)) ((t:fun(fun('A,'B),fun('P,'B)) f:fun('A,'B)) a:'P)) (((#COND:fun(bool,fun('B,fun('B,'B))) ((P:fun(fun('A,'B),fun('P,bool)) f:fun('A,'B)) a:'P)) (f:fun('A,'B) ((G:fun(fun('A,'B),fun('P,'A)) f:fun('A,'B)) a:'P))) ((H:fun(fun('A,'B),fun('P,'B)) f:fun('A,'B)) a:'P))))))))))))))))))))))) clauses:list(prod(fun('P,'A),fun(fun('A,'B),fun('P,'B))))))) (#?:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun('A,bool),bool) (\x:'A. ((#=:fun('B,fun('B,bool)) (f:fun('A,'B) x:'A)) (((#CASEWISE:fun(list(prod(fun('P,'A),fun(fun('A,'B),fun('P,'B)))),fun(fun('A,'B),fun('A,'B))) clauses:list(prod(fun('P,'A),fun(fun('A,'B),fun('P,'B))))) f:fun('A,'B)) x:'A)))))))))))
      #|WF_REC_CASES' =  |- (#forall:fun(fun(fun('A,fun('A,bool)),bool),bool) (\<<:fun('A,fun('A,bool)). (#forall:fun(fun(list(prod(fun('?70,'A),fun(fun('A,'B),fun('?70,'B)))),bool),bool) (\clauses:list(prod(fun('?70,'A),fun(fun('A,'B),fun('?70,'B)))). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#WF:fun(fun('A,fun('A,bool)),bool) <<:fun('A,fun('A,bool)))) ((#ALL:fun(fun(prod(fun('?70,'A),fun(fun('A,'B),fun('?70,'B))),bool),fun(list(prod(fun('?70,'A),fun(fun('A,'B),fun('?70,'B)))),bool)) (#GABS:fun(fun(fun(prod(fun('?70,'A),fun(fun('A,'B),fun('?70,'B))),bool),bool),fun(prod(fun('?70,'A),fun(fun('A,'B),fun('?70,'B))),bool)) (\f:fun(prod(fun('?70,'A),fun(fun('A,'B),fun('?70,'B))),bool). (#forall:fun(fun(fun('?70,'A),bool),bool) (\s:fun('?70,'A). (#forall:fun(fun(fun(fun('A,'B),fun('?70,'B)),bool),bool) (\t:fun(fun('A,'B),fun('?70,'B)). ((#GEQ:fun(bool,fun(bool,bool)) (f:fun(prod(fun('?70,'A),fun(fun('A,'B),fun('?70,'B))),bool) ((#,:fun(fun('?70,'A),fun(fun(fun('A,'B),fun('?70,'B)),prod(fun('?70,'A),fun(fun('A,'B),fun('?70,'B))))) s:fun('?70,'A)) t:fun(fun('A,'B),fun('?70,'B))))) ((((#tailadmissible:fun(fun('A,fun('A,bool)),fun(fun(fun('A,'B),fun('?70,bool)),fun(fun('?70,'A),fun(fun(fun('A,'B),fun('?70,'B)),bool)))) <<:fun('A,fun('A,bool))) (\f:fun('A,'B). (\a:'?70. #T:bool))) s:fun('?70,'A)) t:fun(fun('A,'B),fun('?70,'B))))))))))) clauses:list(prod(fun('?70,'A),fun(fun('A,'B),fun('?70,'B))))))) (#?:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun('A,bool),bool) (\x:'A. ((#=:fun('B,fun('B,bool)) (f:fun('A,'B) x:'A)) (((#CASEWISE:fun(list(prod(fun('?70,'A),fun(fun('A,'B),fun('?70,'B)))),fun(fun('A,'B),fun('A,'B))) clauses:list(prod(fun('?70,'A),fun(fun('A,'B),fun('?70,'B))))) f:fun('A,'B)) x:'A)))))))))))
      #|RECURSION_CASEWISE =  |- (#forall:fun(fun(list(prod(fun('P,'A),fun(fun('A,'B),fun('P,'B)))),bool),bool) (\clauses:list(prod(fun('P,'A),fun(fun('A,'B),fun('P,'B)))). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#?:fun(fun(fun('A,fun('A,bool)),bool),bool) (\<<:fun('A,fun('A,bool)). ((#/\:fun(bool,fun(bool,bool)) (#WF:fun(fun('A,fun('A,bool)),bool) <<:fun('A,fun('A,bool)))) ((#ALL:fun(fun(prod(fun('P,'A),fun(fun('A,'B),fun('P,'B))),bool),fun(list(prod(fun('P,'A),fun(fun('A,'B),fun('P,'B)))),bool)) (#GABS:fun(fun(fun(prod(fun('P,'A),fun(fun('A,'B),fun('P,'B))),bool),bool),fun(prod(fun('P,'A),fun(fun('A,'B),fun('P,'B))),bool)) (\f:fun(prod(fun('P,'A),fun(fun('A,'B),fun('P,'B))),bool). (#forall:fun(fun(fun('P,'A),bool),bool) (\s:fun('P,'A). (#forall:fun(fun(fun(fun('A,'B),fun('P,'B)),bool),bool) (\t:fun(fun('A,'B),fun('P,'B)). ((#GEQ:fun(bool,fun(bool,bool)) (f:fun(prod(fun('P,'A),fun(fun('A,'B),fun('P,'B))),bool) ((#,:fun(fun('P,'A),fun(fun(fun('A,'B),fun('P,'B)),prod(fun('P,'A),fun(fun('A,'B),fun('P,'B))))) s:fun('P,'A)) t:fun(fun('A,'B),fun('P,'B))))) ((((#tailadmissible:fun(fun('A,fun('A,bool)),fun(fun(fun('A,'B),fun('P,bool)),fun(fun('P,'A),fun(fun(fun('A,'B),fun('P,'B)),bool)))) <<:fun('A,fun('A,bool))) (\f:fun('A,'B). (\a:'P. #T:bool))) s:fun('P,'A)) t:fun(fun('A,'B),fun('P,'B))))))))))) clauses:list(prod(fun('P,'A),fun(fun('A,'B),fun('P,'B))))))))) (#forall:fun(fun(fun('P,'A),bool),bool) (\s:fun('P,'A). (#forall:fun(fun(fun(fun('A,'B),fun('P,'B)),bool),bool) (\t:fun(fun('A,'B),fun('P,'B)). (#forall:fun(fun(fun('P,'A),bool),bool) (\s':fun('P,'A). (#forall:fun(fun(fun(fun('A,'B),fun('P,'B)),bool),bool) (\t':fun(fun('A,'B),fun('P,'B)). (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun('P,bool),bool) (\x:'P. (#forall:fun(fun('P,bool),bool) (\y:'P. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#MEM:fun(prod(fun('P,'A),fun(fun('A,'B),fun('P,'B))),fun(list(prod(fun('P,'A),fun(fun('A,'B),fun('P,'B)))),bool)) ((#,:fun(fun('P,'A),fun(fun(fun('A,'B),fun('P,'B)),prod(fun('P,'A),fun(fun('A,'B),fun('P,'B))))) s:fun('P,'A)) t:fun(fun('A,'B),fun('P,'B)))) clauses:list(prod(fun('P,'A),fun(fun('A,'B),fun('P,'B)))))) ((#MEM:fun(prod(fun('P,'A),fun(fun('A,'B),fun('P,'B))),fun(list(prod(fun('P,'A),fun(fun('A,'B),fun('P,'B)))),bool)) ((#,:fun(fun('P,'A),fun(fun(fun('A,'B),fun('P,'B)),prod(fun('P,'A),fun(fun('A,'B),fun('P,'B))))) s':fun('P,'A)) t':fun(fun('A,'B),fun('P,'B)))) clauses:list(prod(fun('P,'A),fun(fun('A,'B),fun('P,'B))))))) ((#==>:fun(bool,fun(bool,bool)) ((#=:fun('A,fun('A,bool)) (s:fun('P,'A) x:'P)) (s':fun('P,'A) y:'P))) ((#=:fun('B,fun('B,bool)) ((t:fun(fun('A,'B),fun('P,'B)) f:fun('A,'B)) x:'P)) ((t':fun(fun('A,'B),fun('P,'B)) f:fun('A,'B)) y:'P)))))))))))))))))))) (#?:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). ((#ALL:fun(fun(prod(fun('P,'A),fun(fun('A,'B),fun('P,'B))),bool),fun(list(prod(fun('P,'A),fun(fun('A,'B),fun('P,'B)))),bool)) (#GABS:fun(fun(fun(prod(fun('P,'A),fun(fun('A,'B),fun('P,'B))),bool),bool),fun(prod(fun('P,'A),fun(fun('A,'B),fun('P,'B))),bool)) (\f:fun(prod(fun('P,'A),fun(fun('A,'B),fun('P,'B))),bool). (#forall:fun(fun(fun('P,'A),bool),bool) (\s:fun('P,'A). (#forall:fun(fun(fun(fun('A,'B),fun('P,'B)),bool),bool) (\t:fun(fun('A,'B),fun('P,'B)). ((#GEQ:fun(bool,fun(bool,bool)) (f:fun(prod(fun('P,'A),fun(fun('A,'B),fun('P,'B))),bool) ((#,:fun(fun('P,'A),fun(fun(fun('A,'B),fun('P,'B)),prod(fun('P,'A),fun(fun('A,'B),fun('P,'B))))) s:fun('P,'A)) t:fun(fun('A,'B),fun('P,'B))))) (#forall:fun(fun('P,bool),bool) (\x:'P. ((#=:fun('B,fun('B,bool)) (f:fun('A,'B) (s:fun('P,'A) x:'P))) ((t:fun(fun('A,'B),fun('P,'B)) f:fun('A,'B)) x:'P)))))))))))) clauses:list(prod(fun('P,'A),fun(fun('A,'B),fun('P,'B))))))))))
      #|RECURSION_CASEWISE_PAIRWISE =  |- (#forall:fun(fun(list(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73)))),bool),bool) (\clauses:list(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73)))). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#?:fun(fun(fun('?72,fun('?72,bool)),bool),bool) (\<<:fun('?72,fun('?72,bool)). ((#/\:fun(bool,fun(bool,bool)) (#WF:fun(fun('?72,fun('?72,bool)),bool) <<:fun('?72,fun('?72,bool)))) ((#ALL:fun(fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),bool),fun(list(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73)))),bool)) (#GABS:fun(fun(fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),bool),bool),fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),bool)) (\f:fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),bool). (#forall:fun(fun(fun('?71,'?72),bool),bool) (\s:fun('?71,'?72). (#forall:fun(fun(fun(fun('?72,'?73),fun('?71,'?73)),bool),bool) (\t:fun(fun('?72,'?73),fun('?71,'?73)). ((#GEQ:fun(bool,fun(bool,bool)) (f:fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),bool) ((#,:fun(fun('?71,'?72),fun(fun(fun('?72,'?73),fun('?71,'?73)),prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))))) s:fun('?71,'?72)) t:fun(fun('?72,'?73),fun('?71,'?73))))) ((((#tailadmissible:fun(fun('?72,fun('?72,bool)),fun(fun(fun('?72,'?73),fun('?71,bool)),fun(fun('?71,'?72),fun(fun(fun('?72,'?73),fun('?71,'?73)),bool)))) <<:fun('?72,fun('?72,bool))) (\f:fun('?72,'?73). (\a:'?71. #T:bool))) s:fun('?71,'?72)) t:fun(fun('?72,'?73),fun('?71,'?73))))))))))) clauses:list(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))))))))) ((#/\:fun(bool,fun(bool,bool)) ((#ALL:fun(fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),bool),fun(list(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73)))),bool)) (#GABS:fun(fun(fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),bool),bool),fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),bool)) (\f:fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),bool). (#forall:fun(fun(fun('?71,'?72),bool),bool) (\s:fun('?71,'?72). (#forall:fun(fun(fun(fun('?72,'?73),fun('?71,'?73)),bool),bool) (\t:fun(fun('?72,'?73),fun('?71,'?73)). ((#GEQ:fun(bool,fun(bool,bool)) (f:fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),bool) ((#,:fun(fun('?71,'?72),fun(fun(fun('?72,'?73),fun('?71,'?73)),prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))))) s:fun('?71,'?72)) t:fun(fun('?72,'?73),fun('?71,'?73))))) (#forall:fun(fun(fun('?72,'?73),bool),bool) (\f:fun('?72,'?73). (#forall:fun(fun('?71,bool),bool) (\x:'?71. (#forall:fun(fun('?71,bool),bool) (\y:'?71. ((#==>:fun(bool,fun(bool,bool)) ((#=:fun('?72,fun('?72,bool)) (s:fun('?71,'?72) x:'?71)) (s:fun('?71,'?72) y:'?71))) ((#=:fun('?73,fun('?73,bool)) ((t:fun(fun('?72,'?73),fun('?71,'?73)) f:fun('?72,'?73)) x:'?71)) ((t:fun(fun('?72,'?73),fun('?71,'?73)) f:fun('?72,'?73)) y:'?71))))))))))))))))) clauses:list(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73)))))) ((#PAIRWISE:fun(fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),bool)),fun(list(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73)))),bool)) (#GABS:fun(fun(fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),bool)),bool),fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),bool))) (\f:fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),bool)). (#forall:fun(fun(fun('?71,'?72),bool),bool) (\s:fun('?71,'?72). (#forall:fun(fun(fun(fun('?72,'?73),fun('?71,'?73)),bool),bool) (\t:fun(fun('?72,'?73),fun('?71,'?73)). ((#GEQ:fun(fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),bool),fun(fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),bool),bool)) (f:fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),bool)) ((#,:fun(fun('?71,'?72),fun(fun(fun('?72,'?73),fun('?71,'?73)),prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))))) s:fun('?71,'?72)) t:fun(fun('?72,'?73),fun('?71,'?73))))) (#GABS:fun(fun(fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),bool),bool),fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),bool)) (\f:fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),bool). (#forall:fun(fun(fun('?71,'?72),bool),bool) (\s':fun('?71,'?72). (#forall:fun(fun(fun(fun('?72,'?73),fun('?71,'?73)),bool),bool) (\t':fun(fun('?72,'?73),fun('?71,'?73)). ((#GEQ:fun(bool,fun(bool,bool)) (f:fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),bool) ((#,:fun(fun('?71,'?72),fun(fun(fun('?72,'?73),fun('?71,'?73)),prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))))) s':fun('?71,'?72)) t':fun(fun('?72,'?73),fun('?71,'?73))))) (#forall:fun(fun(fun('?72,'?73),bool),bool) (\f:fun('?72,'?73). (#forall:fun(fun('?71,bool),bool) (\x:'?71. (#forall:fun(fun('?71,bool),bool) (\y:'?71. ((#==>:fun(bool,fun(bool,bool)) ((#=:fun('?72,fun('?72,bool)) (s:fun('?71,'?72) x:'?71)) (s':fun('?71,'?72) y:'?71))) ((#=:fun('?73,fun('?73,bool)) ((t:fun(fun('?72,'?73),fun('?71,'?73)) f:fun('?72,'?73)) x:'?71)) ((t':fun(fun('?72,'?73),fun('?71,'?73)) f:fun('?72,'?73)) y:'?71)))))))))))))))))))))))) clauses:list(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73)))))))) (#?:fun(fun(fun('?72,'?73),bool),bool) (\f:fun('?72,'?73). ((#ALL:fun(fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),bool),fun(list(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73)))),bool)) (#GABS:fun(fun(fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),bool),bool),fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),bool)) (\f:fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),bool). (#forall:fun(fun(fun('?71,'?72),bool),bool) (\s:fun('?71,'?72). (#forall:fun(fun(fun(fun('?72,'?73),fun('?71,'?73)),bool),bool) (\t:fun(fun('?72,'?73),fun('?71,'?73)). ((#GEQ:fun(bool,fun(bool,bool)) (f:fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),bool) ((#,:fun(fun('?71,'?72),fun(fun(fun('?72,'?73),fun('?71,'?73)),prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))))) s:fun('?71,'?72)) t:fun(fun('?72,'?73),fun('?71,'?73))))) (#forall:fun(fun('?71,bool),bool) (\x:'?71. ((#=:fun('?73,fun('?73,bool)) (f:fun('?72,'?73) (s:fun('?71,'?72) x:'?71))) ((t:fun(fun('?72,'?73),fun('?71,'?73)) f:fun('?72,'?73)) x:'?71)))))))))))) clauses:list(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))))))))))
      #|SUPERADMISSIBLE_T =  |- ((#=:fun(bool,fun(bool,bool)) ((((#superadmissible:fun(fun('?74,fun('?74,bool)),fun(fun(fun('?74,'?75),fun('?76,bool)),fun(fun('?76,'?74),fun(fun(fun('?74,'?75),fun('?76,'?75)),bool)))) <<:fun('?74,fun('?74,bool))) (\f:fun('?74,'?75). (\x:'?76. #T:bool))) s:fun('?76,'?74)) t:fun(fun('?74,'?75),fun('?76,'?75)))) ((((#tailadmissible:fun(fun('?74,fun('?74,bool)),fun(fun(fun('?74,'?75),fun('?76,bool)),fun(fun('?76,'?74),fun(fun(fun('?74,'?75),fun('?76,'?75)),bool)))) <<:fun('?74,fun('?74,bool))) (\f:fun('?74,'?75). (\x:'?76. #T:bool))) s:fun('?76,'?74)) t:fun(fun('?74,'?75),fun('?76,'?75))))
      #|RECURSION_SUPERADMISSIBLE =  |- (#forall:fun(fun(list(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73)))),bool),bool) (\clauses:list(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73)))). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#?:fun(fun(fun('?72,fun('?72,bool)),bool),bool) (\<<:fun('?72,fun('?72,bool)). ((#/\:fun(bool,fun(bool,bool)) (#WF:fun(fun('?72,fun('?72,bool)),bool) <<:fun('?72,fun('?72,bool)))) ((#ALL:fun(fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),bool),fun(list(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73)))),bool)) (#GABS:fun(fun(fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),bool),bool),fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),bool)) (\f:fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),bool). (#forall:fun(fun(fun('?71,'?72),bool),bool) (\s:fun('?71,'?72). (#forall:fun(fun(fun(fun('?72,'?73),fun('?71,'?73)),bool),bool) (\t:fun(fun('?72,'?73),fun('?71,'?73)). ((#GEQ:fun(bool,fun(bool,bool)) (f:fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),bool) ((#,:fun(fun('?71,'?72),fun(fun(fun('?72,'?73),fun('?71,'?73)),prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))))) s:fun('?71,'?72)) t:fun(fun('?72,'?73),fun('?71,'?73))))) ((((#superadmissible:fun(fun('?72,fun('?72,bool)),fun(fun(fun('?72,'?73),fun('?71,bool)),fun(fun('?71,'?72),fun(fun(fun('?72,'?73),fun('?71,'?73)),bool)))) <<:fun('?72,fun('?72,bool))) (\f:fun('?72,'?73). (\a:'?71. #T:bool))) s:fun('?71,'?72)) t:fun(fun('?72,'?73),fun('?71,'?73))))))))))) clauses:list(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))))))))) ((#/\:fun(bool,fun(bool,bool)) ((#ALL:fun(fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),bool),fun(list(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73)))),bool)) (#GABS:fun(fun(fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),bool),bool),fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),bool)) (\f:fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),bool). (#forall:fun(fun(fun('?71,'?72),bool),bool) (\s:fun('?71,'?72). (#forall:fun(fun(fun(fun('?72,'?73),fun('?71,'?73)),bool),bool) (\t:fun(fun('?72,'?73),fun('?71,'?73)). ((#GEQ:fun(bool,fun(bool,bool)) (f:fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),bool) ((#,:fun(fun('?71,'?72),fun(fun(fun('?72,'?73),fun('?71,'?73)),prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))))) s:fun('?71,'?72)) t:fun(fun('?72,'?73),fun('?71,'?73))))) (#forall:fun(fun(fun('?72,'?73),bool),bool) (\f:fun('?72,'?73). (#forall:fun(fun('?71,bool),bool) (\x:'?71. (#forall:fun(fun('?71,bool),bool) (\y:'?71. ((#==>:fun(bool,fun(bool,bool)) ((#=:fun('?72,fun('?72,bool)) (s:fun('?71,'?72) x:'?71)) (s:fun('?71,'?72) y:'?71))) ((#=:fun('?73,fun('?73,bool)) ((t:fun(fun('?72,'?73),fun('?71,'?73)) f:fun('?72,'?73)) x:'?71)) ((t:fun(fun('?72,'?73),fun('?71,'?73)) f:fun('?72,'?73)) y:'?71))))))))))))))))) clauses:list(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73)))))) ((#PAIRWISE:fun(fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),bool)),fun(list(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73)))),bool)) (#GABS:fun(fun(fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),bool)),bool),fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),bool))) (\f:fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),bool)). (#forall:fun(fun(fun('?71,'?72),bool),bool) (\s:fun('?71,'?72). (#forall:fun(fun(fun(fun('?72,'?73),fun('?71,'?73)),bool),bool) (\t:fun(fun('?72,'?73),fun('?71,'?73)). ((#GEQ:fun(fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),bool),fun(fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),bool),bool)) (f:fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),bool)) ((#,:fun(fun('?71,'?72),fun(fun(fun('?72,'?73),fun('?71,'?73)),prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))))) s:fun('?71,'?72)) t:fun(fun('?72,'?73),fun('?71,'?73))))) (#GABS:fun(fun(fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),bool),bool),fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),bool)) (\f:fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),bool). (#forall:fun(fun(fun('?71,'?72),bool),bool) (\s':fun('?71,'?72). (#forall:fun(fun(fun(fun('?72,'?73),fun('?71,'?73)),bool),bool) (\t':fun(fun('?72,'?73),fun('?71,'?73)). ((#GEQ:fun(bool,fun(bool,bool)) (f:fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),bool) ((#,:fun(fun('?71,'?72),fun(fun(fun('?72,'?73),fun('?71,'?73)),prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))))) s':fun('?71,'?72)) t':fun(fun('?72,'?73),fun('?71,'?73))))) (#forall:fun(fun(fun('?72,'?73),bool),bool) (\f:fun('?72,'?73). (#forall:fun(fun('?71,bool),bool) (\x:'?71. (#forall:fun(fun('?71,bool),bool) (\y:'?71. ((#==>:fun(bool,fun(bool,bool)) ((#=:fun('?72,fun('?72,bool)) (s:fun('?71,'?72) x:'?71)) (s':fun('?71,'?72) y:'?71))) ((#=:fun('?73,fun('?73,bool)) ((t:fun(fun('?72,'?73),fun('?71,'?73)) f:fun('?72,'?73)) x:'?71)) ((t':fun(fun('?72,'?73),fun('?71,'?73)) f:fun('?72,'?73)) y:'?71)))))))))))))))))))))))) clauses:list(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73)))))))) (#?:fun(fun(fun('?72,'?73),bool),bool) (\f:fun('?72,'?73). ((#ALL:fun(fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),bool),fun(list(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73)))),bool)) (#GABS:fun(fun(fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),bool),bool),fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),bool)) (\f:fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),bool). (#forall:fun(fun(fun('?71,'?72),bool),bool) (\s:fun('?71,'?72). (#forall:fun(fun(fun(fun('?72,'?73),fun('?71,'?73)),bool),bool) (\t:fun(fun('?72,'?73),fun('?71,'?73)). ((#GEQ:fun(bool,fun(bool,bool)) (f:fun(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))),bool) ((#,:fun(fun('?71,'?72),fun(fun(fun('?72,'?73),fun('?71,'?73)),prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))))) s:fun('?71,'?72)) t:fun(fun('?72,'?73),fun('?71,'?73))))) (#forall:fun(fun('?71,bool),bool) (\x:'?71. ((#=:fun('?73,fun('?73,bool)) (f:fun('?72,'?73) (s:fun('?71,'?72) x:'?71))) ((t:fun(fun('?72,'?73),fun('?71,'?73)) f:fun('?72,'?73)) x:'?71)))))))))))) clauses:list(prod(fun('?71,'?72),fun(fun('?72,'?73),fun('?71,'?73))))))))))
      #|types = tybit1/1 tybit0/1 finite_prod/2 finite_diff/2 finite_sum/2 cart/2 finite_image/1 int/0 real/0 hreal/0 nadd/0 char/0 list/1 option/1 sum/2 recspace/1 num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = superadmissible tailadmissible admissible CASEWISE PCROSS vector mktybit1 _100531 _dest_tybit1 _mk_tybit1 mktybit0 _100512 _dest_tybit0 _mk_tybit0 dest_finite_prod mk_finite_prod dest_finite_diff mk_finite_diff sndcart fstcart pastecart dest_finite_sum mk_finite_sum lambda $ dest_cart mk_cart dest_finite_image finite_index dimindex polynomial_function sum nsum isum product iproduct nproduct iterato iterate support monoidal neutral .. has_sup has_inf inf sup COUNTABLE >_c >=_c =_c <_c <=_c ARBITRARY INTERSECTION_OF UNION_OF pairwise list_of_set set_of_list disjoint_union product_map cartesian_product RESTRICTION EXTENSIONAL ARB CROSS HAS_SIZE CARD ITSET FINREC REST CHOICE BIJ SURJ INJ IMAGE INFINITE FINITE SING DISJOINT PSUBSET SUBSET DELETE DIFF INTERS INTER UNIONS UNION UNIV INSERT EMPTY SETSPEC GSPEC IN real_zpow prime num_lcm num_gcd num_coprime num_mod num_divides num_of_int int_lcm int_gcd int_coprime int_mod int_divides real_mod == rem div int_pow int_min int_max int_sgn int_abs int_mul int_sub int_add int_neg int_of_num int_gt int_ge int_lt int_le real_of_int int_of_real integer DECIMAL sqrt real_sgn real_min real_max real_div real_pow real_abs real_gt real_ge real_lt real_sub real_inv real_le real_mul real_add real_neg real_of_num dest_real mk_real treal_eq treal_inv treal_le treal_mul treal_add treal_neg treal_of_num hreal_inv hreal_le hreal_mul hreal_add hreal_of_num dest_hreal mk_hreal nadd_inv nadd_rinv nadd_mul nadd_add nadd_le nadd_of_num nadd_eq dest_nadd mk_nadd is_nadd dist ASCII _22943 _dest_char _mk_char list_of_seq PAIRWISE ALLPAIRS ZIP ITLIST2 ASSOC FILTER EL MAP2 ALL2 MEM ITLIST EX ALL NULL REPLICATE BUTLAST LAST MAP LENGTH REVERSE APPEND TL HD ISO CONS NIL _dest_list _mk_list SOME NONE _dest_option _mk_option OUTR OUTL INR INL _dest_sum _mk_sum FNIL FCONS CONSTR BOTTOM _dest_rec _mk_rec ZRECSPACE ZBOT ZCONSTR INJP INJF INJA INJN NUMRIGHT NUMLEFT NUMSUM NUMSND NUMFST NUMPAIR MEASURE WF minimal MOD DIV FACT - ODD EVEN MIN MAX > >= < <= EXP * + PRE BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 263
      #|define_fib =  |- ((#=:fun(num,fun(num,bool)) (#fib:fun(num,num) n:num)) (((#COND:fun(bool,fun(num,fun(num,num))) ((#<:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) ((#+:fun(num,fun(num,num)) (#fib:fun(num,num) ((#-:fun(num,fun(num,num)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) (#fib:fun(num,num) ((#-:fun(num,fun(num,num)) n:num) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))
      #|define_gcd =  |- ((#=:fun(num,fun(num,bool)) ((#gcdx:fun(num,fun(num,num)) m:num) n:num)) (((#COND:fun(bool,fun(num,fun(num,num))) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) #_0:num))) m:num) ((#gcdx:fun(num,fun(num,num)) n:num) ((#MOD:fun(num,fun(num,num)) m:num) n:num))))
      #|define_pat =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) (#sumlist:fun(list(num),num) #NIL:list(num))) (#NUMERAL:fun(num,num) #_0:num))) ((#=:fun(num,fun(num,bool)) (#sumlist:fun(list(num),num) ((#CONS:fun(num,fun(list(num),list(num))) h:num) t:list(num)))) ((#+:fun(num,fun(num,num)) h:num) (#sumlist:fun(list(num),num) t:list(num)))))
      #|Warning: inventing type variables
      #|counter_tyvar = zz_counter:'?77
      #|counter_genvar = _114554:bool
      #|
    ),
  )
}

// Logic/given.ml in its directory's load order: the test block of
// logic/given/given_ref_test.mbt (tools/ocaml_ref/chain_test.py), with the same golden
// (tools/ocaml_ref/Logic_given_ref.expected).

///|
test "Logic/given matches Logic/given.ml" {
  @testkit.release_output()
  @given.load()
  let log = @testkit.Log::new()
  log.capture_reports()
  for
    th in [
      "simp", "theorems", "ind_defs", "class", "trivia", "canon", "meson", "firstorder",
      "metis", "thecops", "quot", "impconv", "pair", "compute", "nums", "recursion",
      "arith", "wf", "calc_num", "normalizer", "grobner", "ind_types", "lists", "realax",
      "calc_int", "realarith", "real", "calc_rat", "int", "sets", "iterate", "cart",
      "define", "Library/analysis", "Library/wo", "Library/rstc", "Examples/reduct",
      "Examples/multiwf", "Logic/fol", "Logic/prenex", "Logic/skolem", "Logic/fol_prop",
      "Logic/canon", "Logic/herbrand", "Logic/fole", "Logic/unif", "Logic/resolution",
      "Logic/given",
    ] {
    log.show_theory_output(th)
  }
  log.show_theory_trace("Logic/given")
  log.capture_stdout()
  // BEGIN generated theorem list
  log.attempt("FIRSTN", () => sthm(@given.thm("FIRSTN")))
  log.attempt("FIRSTN_TRIVIAL", () => sthm(@given.thm("FIRSTN_TRIVIAL")))
  log.attempt("FIRSTN_EMPTY", () => sthm(@given.thm("FIRSTN_EMPTY")))
  log.attempt("FIRSTN_SUBLIST", () => sthm(@given.thm("FIRSTN_SUBLIST")))
  log.attempt("FIRSTN_SUC", () => sthm(@given.thm("FIRSTN_SUC")))
  log.attempt("FIRSTN_SHORT", () => sthm(@given.thm("FIRSTN_SHORT")))
  log.attempt("tautologous", () => sthm(@given.thm("tautologous")))
  log.attempt("subsumes", () => sthm(@given.thm("subsumes")))
  log.attempt("subsumes_REFL", () => sthm(@given.thm("subsumes_REFL")))
  log.attempt("subsumes_TRANS", () => sthm(@given.thm("subsumes_TRANS")))
  log.attempt("SUBSUMES", () => sthm(@given.thm("SUBSUMES")))
  log.attempt("SUBSUMES_REFL", () => sthm(@given.thm("SUBSUMES_REFL")))
  log.attempt("SUBSUMES_UNION", () => sthm(@given.thm("SUBSUMES_UNION")))
  log.attempt("SUBSUMES_TRANS", () => sthm(@given.thm("SUBSUMES_TRANS")))
  log.attempt("SUBSUMES_SUBSET", () => sthm(@given.thm("SUBSUMES_SUBSET")))
  log.attempt("SUBSUMES_CLAUSES", () => sthm(@given.thm("SUBSUMES_CLAUSES")))
  log.attempt("SUBSUMES_SUBSET_REFL", () => sthm(@given.thm("SUBSUMES_SUBSET_REFL")))
  log.attempt("allresolvents", () => sthm(@given.thm("allresolvents")))
  log.attempt("allntresolvents", () => sthm(@given.thm("allntresolvents")))
  log.attempt("TERMSUBST_TERMSUBST_o", () => {
    sthm(@given.thm("TERMSUBST_TERMSUBST_o"))
  })
  log.attempt("FORMSUBST_FORMSUBST", () => sthm(@given.thm("FORMSUBST_FORMSUBST")))
  log.attempt("ISARESOLVENT_SYM", () => sthm(@given.thm("ISARESOLVENT_SYM")))
  log.attempt("ALLRESOLVENTS_SYM", () => sthm(@given.thm("ALLRESOLVENTS_SYM")))
  log.attempt("ALLRESOLVENTS_UNION", () => sthm(@given.thm("ALLRESOLVENTS_UNION")))
  log.attempt("ALLRESOLVENTS_STEP", () => sthm(@given.thm("ALLRESOLVENTS_STEP")))
  log.attempt("resolvents", () => sthm(@given.thm("resolvents")))
  log.attempt("CLAUSE_UNION", () => sthm(@given.thm("CLAUSE_UNION")))
  log.attempt("CLAUSE_SUBSET", () => sthm(@given.thm("CLAUSE_SUBSET")))
  log.attempt("CLAUSE_DIFF", () => sthm(@given.thm("CLAUSE_DIFF")))
  log.attempt("ISARESOLVENT_CLAUSE", () => sthm(@given.thm("ISARESOLVENT_CLAUSE")))
  log.attempt("ALLRESOLVENTS_CLAUSE", () => sthm(@given.thm("ALLRESOLVENTS_CLAUSE")))
  log.attempt("ISARESOLVENT_FINITE", () => sthm(@given.thm("ISARESOLVENT_FINITE")))
  log.attempt("ALLRESOLVENTS_FINITE", () => sthm(@given.thm("ALLRESOLVENTS_FINITE")))
  log.attempt("replace", () => sthm(@given.thm("replace")))
  log.attempt("REPLACE", () => sthm(@given.thm("REPLACE")))
  log.attempt("incorporate", () => sthm(@given.thm("incorporate")))
  log.attempt("INCORPORATE", () => sthm(@given.thm("INCORPORATE")))
  log.attempt("insert_def", () => sthm(@given.thm("insert_def")))
  log.attempt("step", () => sthm(@given.thm("step")))
  log.attempt("STEP", () => sthm(@given.thm("STEP")))
  log.attempt("given", () => sthm(@given.thm("given")))
  log.attempt("Used_DEF", () => sthm(@given.thm("Used_DEF")))
  log.attempt("Unused_DEF", () => sthm(@given.thm("Unused_DEF")))
  log.attempt("Sub_DEF", () => sthm(@given.thm("Sub_DEF")))
  log.attempt("TAUTOLOGOUS_INSTANCE", () => sthm(@given.thm("TAUTOLOGOUS_INSTANCE")))
  log.attempt("NONTAUTOLOGOUS_SUBSUMES", () => {
    sthm(@given.thm("NONTAUTOLOGOUS_SUBSUMES"))
  })
  log.attempt("ALLNTRESOLVENTS_STEP", () => sthm(@given.thm("ALLNTRESOLVENTS_STEP")))
  log.attempt("ALLNTRESOLVENTS_UNION", () => {
    sthm(@given.thm("ALLNTRESOLVENTS_UNION"))
  })
  log.attempt("SET_OF_LIST_INSERT", () => sthm(@given.thm("SET_OF_LIST_INSERT")))
  log.attempt("SET_OF_LIST_FILTER", () => sthm(@given.thm("SET_OF_LIST_FILTER")))
  log.attempt("USED_SUB", () => sthm(@given.thm("USED_SUB")))
  log.attempt("GIVEN_INVARIANT", () => sthm(@given.thm("GIVEN_INVARIANT")))
  log.attempt("SUB_MONO_SUBSET", () => sthm(@given.thm("SUB_MONO_SUBSET")))
  log.attempt("SUB_MONO", () => sthm(@given.thm("SUB_MONO")))
  log.attempt("LENGTH_REPLACE", () => sthm(@given.thm("LENGTH_REPLACE")))
  log.attempt("LENGTH_INCORPORATE", () => sthm(@given.thm("LENGTH_INCORPORATE")))
  log.attempt("LENGTH_UNUSED_CHANGE", () => sthm(@given.thm("LENGTH_UNUSED_CHANGE")))
  log.attempt("LENGTH_UNUSED_ZERO", () => sthm(@given.thm("LENGTH_UNUSED_ZERO")))
  log.attempt("REPLACE_SUBSUMES_SELF", () => {
    sthm(@given.thm("REPLACE_SUBSUMES_SELF"))
  })
  log.attempt("INCORPORATE_SUBSUMES_SELF", () => {
    sthm(@given.thm("INCORPORATE_SUBSUMES_SELF"))
  })
  log.attempt("REPLACE_CLAUSE", () => sthm(@given.thm("REPLACE_CLAUSE")))
  log.attempt("INCORPORATE_CLAUSE", () => sthm(@given.thm("INCORPORATE_CLAUSE")))
  log.attempt("INCORPORATE_CLAUSE_EL", () => {
    sthm(@given.thm("INCORPORATE_CLAUSE_EL"))
  })
  log.attempt("UNUSED_SUBSUMES_SELF", () => sthm(@given.thm("UNUSED_SUBSUMES_SELF")))
  log.attempt("SUB_SUBSUMES_UNUSED", () => sthm(@given.thm("SUB_SUBSUMES_UNUSED")))
  log.attempt("break", () => sthm(@given.thm("break")))
  log.attempt("level", () => sthm(@given.thm("level")))
  log.attempt("LEVEL_0", () => sthm(@given.thm("LEVEL_0")))
  log.attempt("LEVEL_STEP", () => sthm(@given.thm("LEVEL_STEP")))
  log.attempt("level_CLAUSE", () => sthm(@given.thm("level_CLAUSE")))
  log.attempt("BREAK_MONO", () => sthm(@given.thm("BREAK_MONO")))
  log.attempt("level_MONO_SUBSET", () => sthm(@given.thm("level_MONO_SUBSET")))
  log.attempt("level_MONO", () => sthm(@given.thm("level_MONO")))
  log.attempt("IMAGE_CLAUSE_EQ", () => sthm(@given.thm("IMAGE_CLAUSE_EQ")))
  log.attempt("FORMSUBST_TERMSUBST_EQ", () => {
    sthm(@given.thm("FORMSUBST_TERMSUBST_EQ"))
  })
  log.attempt("ISARESOLVENT_SUBSUME_L", () => {
    sthm(@given.thm("ISARESOLVENT_SUBSUME_L"))
  })
  log.attempt("ISARESOLVENT_SUBSUME_R", () => {
    sthm(@given.thm("ISARESOLVENT_SUBSUME_R"))
  })
  log.attempt("ISARESOLVENT_SUBSUME", () => sthm(@given.thm("ISARESOLVENT_SUBSUME")))
  log.attempt("ALLRESOLVENTS_SUBSUME_L", () => {
    sthm(@given.thm("ALLRESOLVENTS_SUBSUME_L"))
  })
  log.attempt("ALLRESOLVENTS_SUBSUME_R", () => {
    sthm(@given.thm("ALLRESOLVENTS_SUBSUME_R"))
  })
  log.attempt("ALLRESOLVENTS_SUBSUME", () => {
    sthm(@given.thm("ALLRESOLVENTS_SUBSUME"))
  })
  log.attempt("ISARESOLVENT_TAUTOLOGY_L", () => {
    sthm(@given.thm("ISARESOLVENT_TAUTOLOGY_L"))
  })
  log.attempt("TAUTOLOGOUS_SUBSUMES", () => sthm(@given.thm("TAUTOLOGOUS_SUBSUMES")))
  log.attempt("ISARESOLVENT_TAUTOLOGY_R", () => {
    sthm(@given.thm("ISARESOLVENT_TAUTOLOGY_R"))
  })
  log.attempt("REPLACE_FROMNEW", () => sthm(@given.thm("REPLACE_FROMNEW")))
  log.attempt("INCORPORATE_FROMNEW", () => sthm(@given.thm("INCORPORATE_FROMNEW")))
  log.attempt("ITLIST_INCORPORATE_FROMNEW", () => {
    sthm(@given.thm("ITLIST_INCORPORATE_FROMNEW"))
  })
  log.attempt("UNUSED_FROMNEW", () => sthm(@given.thm("UNUSED_FROMNEW")))
  log.attempt("SUB_FROMNEW", () => sthm(@given.thm("SUB_FROMNEW")))
  log.attempt("LEVEL_FROMNEW", () => sthm(@given.thm("LEVEL_FROMNEW")))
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
      #|0..0..1..4..9..21..45..solved at 54
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..4..9..20..40..76..154..solved at 181
      #|0..0..2..4..solved at 11
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..1..solved at 5
      #|0..0..1..4..solved at 8
      #|0..0..1..4..11..20..35..62..solved at 77
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..3..solved at 7
      #|0..0..1..3..solved at 9
      #|0..0..1..3..5..8..11..14..solved at 21
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..3..solved at 7
      #|0..0..1..3..solved at 9
      #|0..0..solved at 3
      #|0..0..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..1..3..9..20..35..solved at 45
      #|0..0..1..solved at 4
      #|0..0..1..2..5..15..27..solved at 35
      #|0..0..1..2..5..11..26..50..89..134..211..309..421..590..799..1042..solved at 1258
      #|0..0..1..2..7..17..30..solved at 41
      #|0..0..1..2..7..18..33..solved at 49
      #|0..0..1..3..7..solved at 13
      #|0..0..1..3..6..solved at 12
      #|0..0..solved at 2
      #|0..0..1..3..solved at 8
      #|0..0..1..4..9..16..solved at 26
      #|0..0..1..3..7..12..solved at 22
      #|0..0..1..4..9..16..27..41..solved at 54
      #|0..0..1..solved at 4
      #|0..0..1..3..7..solved at 13
      #|0..0..solved at 2
      #|0..0..1..4..solved at 9
      #|0..0..1..4..8..14..solved at 22
      #|0..0..1..4..9..15..solved at 23
      #|0..0..1..4..9..16..27..41..solved at 52
      #|0..0..1..solved at 4
      #|0..0..1..3..6..solved at 12
      #|0..0..1..3..solved at 8
      #|0..0..1..4..solved at 8
      #|0..0..1..3..10..22..41..77..130..206..solved at 241
      #|0..0..1..3..solved at 8
      #|0..0..1..4..solved at 8
      #|0..0..1..3..10..22..41..77..130..206..solved at 241
      #|0..0..1..2..5..12..20..solved at 28
      #|0..0..0..2..5..12..solved at 23
      #|0..0..0..0..1..5..11..21..31..43..71..99..144..solved at 222
      #|0..0..1..3..solved at 7
      #|0..0..1..solved at 5
      #|0..0..1..4..solved at 8
      #|0..0..solved at 2
      #|0..0..1..2..5..10..19..29..39..53..79..105..173..solved at 197
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..3..solved at 7
      #|0..0..1..2..5..solved at 10
      #|0..0..1..2..4..solved at 9
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..solved at 11
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..6..13..27..55..99..solved at 128
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..5..solved at 13
      #|0..0..2..solved at 6
      #|0..0..1..4..11..25..53..96..solved at 119
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..5..solved at 13
      #|0..0..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..3..solved at 8
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..2..5..10..19..29..39..53..79..105..173..solved at 193
      #|0..0..1..solved at 4
      #|0..0..1..4..7..17..40..80..solved at 95
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..1..2..5..13..26..48..94..157..254..428..643..solved at 739
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..10..19..28..37..50..67..84..123..solved at 139
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..0..4..8..18..43..87..solved at 112
      #|0..0..1..4..solved at 10
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..0..2..6..16..41..84..solved at 102
      #|0..0..1..4..solved at 10
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..2..solved at 5
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..6..solved at 12
      #|0..0..1..3..solved at 7
      #|0..0..1..2..5..12..19..solved at 27
      #|0..0..1..2..5..solved at 10
      #|0..0..1..2..4..solved at 9
      #|0..0..2..7..20..46..85..solved at 99
      #|0..0..1..3..solved at 8
      #|0..0..1..3..10..25..48..solved at 62
      #|0..0..1..3..solved at 12
      #|0..0..2..7..17..35..62..solved at 76
      #|0..0..1..3..solved at 8
      #|0..0..1..3..10..25..48..solved at 62
      #|0..0..1..3..11..21..solved at 34
      #|0..0..2..6..16..34..61..solved at 75
      #|0..0..1..3..solved at 8
      #|0..0..1..3..10..25..48..solved at 62
      #|0..0..1..3..10..20..solved at 33
      #|0..0..1..4..11..24..45..solved at 54
      #|0..0..1..4..solved at 13
      #|0..0..1..2..5..10..19..29..39..53..79..105..173..solved at 197
      #|0..0..1..2..6..14..22..solved at 30
      #|0..0..1..2..solved at 8
      #|0..0..1..2..5..12..27..solved at 38
      #|0..0..1..solved at 4
      #|0..0..1..3..6..solved at 11
      #|0..0..1..2..5..10..19..28..37..50..67..84..123..solved at 139
      #|0..0..1..2..5..9..solved at 15
      #|0..0..1..2..4..8..solved at 14
      #|0..0..3..solved at 6
      #|0..0..1..3..solved at 7
      #|0..0..1..4..solved at 11
      #|0..0..1..solved at 4
      #|0..0..1..4..solved at 13
      #|0..0..3..solved at 6
      #|0..0..1..3..solved at 7
      #|0..0..1..4..solved at 11
      #|0..0..1..solved at 4
      #|0..0..1..4..13..solved at 29
      #|0..0..3..solved at 6
      #|0..0..1..3..solved at 7
      #|0..0..1..4..solved at 11
      #|0..0..1..solved at 4
      #|0..0..1..4..12..solved at 28
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..4..solved at 11
      #|0..0..1..2..5..10..19..29..39..51..77..103..177..269..361..467..657..847..1037..1258..1479..1724..solved at 1767
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..12..20..solved at 28
      #|0..0..1..2..5..12..20..solved at 28
      #|0..0..1..2..5..12..20..solved at 28
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..4..solved at 8
      #|0..0..1..4..solved at 12
      #|0..0..1..4..solved at 9
      #|0..0..1..4..solved at 13
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..0..1..2..3..7..14..23..38..66..104..163..250..solved at 301
      #|0..0..1..2..4..9..16..30..66..solved at 79
      #|0..0..0..1..2..3..6..9..12..27..solved at 39
      #|0..0..1..2..4..9..16..32..solved at 42
      #|0..0..0..0..solved at 4
      #|0..0..0..0..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..3..solved at 9
      #|0..0..solved at 2
      #|0..0..1..3..7..solved at 14
      #|0..0..0..solved at 3
      #|0..0..0..solved at 5
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|Warning: inventing type variables
      #|Warning: Benign redefinition
      #|0..0..0..0..2..5..8..26..61..96..solved at 107
      #|0..0..0..0..2..5..8..26..55..84..solved at 129
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 8
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..1..4..7..15..solved at 22
      #|0..0..0..6..14..26..46..74..108..solved at 160
      #|0..0..0..solved at 9
      #|0..0..0..solved at 3
      #|0..0..0..solved at 6
      #|0..0..0..1..2..3..5..7..9..solved at 17
      #|0..0..0..1..2..3..9..15..21..33..solved at 44
      #|0..0..1..3..solved at 7
      #|0..0..0..2..solved at 8
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..0..3..12..33..72..131..218..401..626..1039..1576..3021..4866..solved at 6996
      #|0..0..0..1..2..3..8..13..18..33..48..63..92..121..150..197..244..291..362..433..504..solved at 555
      #|0..0..1..2..7..13..23..34..49..68..104..152..217..303..467..655..solved at 771
      #|0..0..0..2..5..12..21..46..89..200..395..780..1425..2664..4619..8478..14417..solved at 17340
      #|0..0..solved at 2
      #|0..0..1..solved at 6
      #|0..0..1..solved at 7
      #|0..0..1..2..5..9..15..27..44..72..119..194..301..508..794..1414..2340..4217..7056..12478..20534..35672..57813..97656..solved at 124465
      #|0..0..0..0..0..2..4..6..10..14..18..22..26..30..solved at 42
      #|0..0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..3..7..solved at 14
      #|0..0..1..2..solved at 6
      #|0..0..2..solved at 5
      #|0..0..1..4..solved at 9
      #|0..0..2..5..9..solved at 14
      #|0..0..solved at 2
      #|0..0..1..solved at 6
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..3..6..12..24..solved at 52
      #|0..0..2..4..9..15..solved at 35
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..0..1..4..solved at 10
      #|0..0..0..1..2..3..solved at 9
      #|0..0..1..4..9..15..21..solved at 33
      #|Warning: inventing type variables
      #|0..0..0..3..8..33..66..135..216..425..656..1135..1662..3355..5214..solved at 7668
      #|0..0..0..2..5..16..31..54..83..120..157..224..305..406..539..solved at 710
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..2..6..12..27..48..solved at 81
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
      #|0..0..2..4..11..26..60..131..234..485..solved at 612
      #|Warning: inventing type variables
      #|0..0..1..5..14..solved at 24
      #|0..0..1..3..7..11..15..28..41..54..79..104..129..solved at 156
      #|0..0..1..5..16..44..112..solved at 212
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..4..12..31..solved at 50
      #|0..0..1..solved at 4
      #|0..0..1..3..8..23..66..212..687..solved at 1815
      #|0..0..1..3..solved at 7
      #|0..0..1..3..5..11..23..37..solved at 62
      #|0..0..1..3..7..16..31..54..97..161..269..447..solved at 463
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..2..7..16..35..54..77..100..133..166..solved at 225
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..0..0..0..2..4..6..9..12..15..18..21..24..solved at 35
      #|0..0..solved at 2
      #|0..0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..0..0..solved at 4
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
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
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..solved at 4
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
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 3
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
      #|0..0..solved at 5
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..2..4..solved at 8
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..4..14..34..70..solved at 77
      #|0..0..2..solved at 5
      #|0..0..1..2..6..12..24..41..67..solved at 96
      #|0..0..2..4..18..46..84..solved at 95
      #|0..0..1..2..9..27..54..solved at 85
      #|0..0..2..4..18..46..84..solved at 116
      #|0..0..1..2..9..27..54..solved at 64
      #|0..0..2..4..solved at 8
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..3..6..solved at 12
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..3..14..solved at 33
      #|0..0..4..solved at 10
      #|0..0..3..14..solved at 34
      #|0..0..4..solved at 10
      #|0..0..4..16..solved at 20
      #|0..0..5..solved at 11
      #|0..0..2..solved at 7
      #|0..0..3..11..21..39..solved at 48
      #|0..0..solved at 2
      #|0..0..2..4..solved at 11
      #|Warning: inventing type variables
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..1..2..6..11..18..solved at 27
      #|0..0..1..2..solved at 6
      #|0..0..2..solved at 5
      #|0..0..1..2..6..12..25..42..69..solved at 96
      #|0..0..1..2..6..11..19..30..41..54..87..120..171..solved at 252
      #|0..0..3..6..solved at 15
      #|0..0..3..6..solved at 15
      #|0..0..3..6..solved at 15
      #|0..0..2..4..solved at 8
      #|Warning: inventing type variables
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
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
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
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
      #|0..0..2..4..solved at 8
      #|0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..4..8..solved at 14
      #|0..0..4..8..solved at 12
      #|0..0..2..solved at 9
      #|0..0..2..solved at 6
      #|0..0..2..solved at 8
      #|0..0..2..solved at 5
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..6..solved at 11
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
      #|0..0..0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..4..8..solved at 14
      #|0..0..3..6..solved at 11
      #|0..0..4..8..solved at 14
      #|0..0..3..6..solved at 11
      #|0..0..4..8..solved at 14
      #|0..0..3..6..solved at 11
      #|0..0..4..8..solved at 14
      #|0..0..3..6..solved at 11
      #|0..0..3..7..solved at 15
      #|0..0..2..solved at 5
      #|0..0..3..7..solved at 15
      #|0..0..2..solved at 5
      #|0..0..4..8..solved at 14
      #|0..0..3..6..solved at 11
      #|0..0..4..8..solved at 14
      #|0..0..3..6..solved at 11
      #|0..0..4..8..solved at 14
      #|0..0..3..6..solved at 11
      #|0..0..4..8..solved at 14
      #|0..0..3..6..solved at 11
      #|0..0..3..7..solved at 15
      #|0..0..2..solved at 5
      #|0..0..3..7..solved at 15
      #|0..0..2..solved at 5
      #|0..0..3..solved at 6
      #|0..0..2..4..solved at 9
      #|0..0..3..solved at 6
      #|0..0..2..4..solved at 9
      #|0..0..3..solved at 6
      #|0..0..2..4..solved at 9
      #|0..0..3..solved at 6
      #|0..0..2..4..solved at 9
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..2..4..9..19..39..65..116..183..333..solved at 346
      #|0..0..2..5..12..solved at 18
      #|0..0..2..solved at 5
      #|0..0..2..5..12..25..solved at 35
      #|0..0..2..4..14..27..48..85..127..solved at 146
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..2..5..14..25..45..84..solved at 93
      #|0..0..4..solved at 10
      #|0..0..3..solved at 8
      #|0..0..4..solved at 10
      #|0..0..3..solved at 8
      #|0..0..3..solved at 6
      #|0..0..2..solved at 6
      #|0..0..3..solved at 6
      #|0..0..2..solved at 6
      #|0..0..3..solved at 10
      #|0..0..2..solved at 5
      #|0..0..3..solved at 10
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..2..4..8..16..27..39..54..69..91..123..162..207..324..457..664..solved at 848
      #|0..0..2..solved at 5
      #|0..0..2..4..8..solved at 13
      #|0..0..2..5..13..solved at 19
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..4..9..solved at 14
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..1..2..solved at 9
      #|0..0..solved at 2
      #|0..0..1..2..solved at 9
      #|0..0..solved at 2
      #|0..0..1..2..solved at 9
      #|0..0..solved at 2
      #|0..0..1..2..solved at 9
      #|0..0..solved at 2
      #|0..0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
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
      #|0..0..1..solved at 4
      #|0..0..1..3..solved at 7
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..3..solved at 8
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|Warning: inventing type variables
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
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 3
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
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|Warning: inventing type variables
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
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 3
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
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|Warning: inventing type variables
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
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..2..4..6..solved at 16
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..2..3..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|Warning: inventing type variables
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
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..2..4..6..solved at 16
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..2..3..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..1..2..5..solved at 13
      #|0..0..1..3..7..solved at 19
      #|0..0..1..3..7..solved at 20
      #|0..0..2..4..8..13..24..solved at 38
      #|0..0..2..4..8..13..24..solved at 38
      #|0..0..1..2..5..solved at 14
      #|0..0..1..3..7..solved at 19
      #|0..0..1..3..7..solved at 20
      #|0..0..2..4..8..13..24..solved at 38
      #|0..0..2..4..8..13..24..solved at 38
      #|0..0..1..2..solved at 6
      #|0..0..1..2..5..9..15..24..33..44..solved at 73
      #|0..0..1..2..5..9..15..24..33..44..solved at 77
      #|0..0..1..2..5..9..15..24..33..44..solved at 77
      #|0..0..2..4..14..27..65..123..218..379..629..solved at 674
      #|0..0..3..6..17..30..81..156..solved at 166
      #|0..0..2..4..12..22..65..129..solved at 137
      #|0..0..solved at 2
      #|0..0..1..2..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..12..solved at 17
      #|0..0..2..4..13..solved at 18
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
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
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..0..0..solved at 4
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..3..solved at 8
      #|0..0..2..5..11..solved at 16
      #|0..0..2..4..8..19..48..81..114..solved at 123
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..2..solved at 5
      #|0..0..1..2..solved at 6
      #|0..0..1..2..7..16..31..61..108..169..355..772..1813..6513..27758..113592..solved at 176771
      #|0..0..2..4..11..36..solved at 43
      #|0..0..0..1..solved at 5
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..0..2..4..6..solved at 16
      #|0..0..0..2..4..6..solved at 12
      #|0..0..0..2..4..6..solved at 11
      #|0..0..0..2..solved at 8
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 6
      #|0..0..1..solved at 7
      #|0..0..solved at 2
      #|0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..2..3..7..12..17..30..45..67..148..253..465..solved at 975
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..2..4..solved at 9
      #|0..0..2..4..solved at 13
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..1..solved at 7
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..0..2..solved at 8
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 6
      #|0..0..1..solved at 7
      #|0..0..solved at 2
      #|0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 4
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..0..0..solved at 4
      #|0..0..1..2..solved at 9
      #|0..0..2..solved at 5
      #|0..0..4..8..solved at 12
      #|0..0..1..2..solved at 9
      #|0..0..1..2..5..solved at 14
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..0..0..0..4..solved at 10
      #|0..0..3..6..solved at 11
      #|0..0..2..4..solved at 8
      #|0..0..2..4..solved at 9
      #|0..0..1..2..solved at 8
      #|0..0..3..6..solved at 11
      #|0..0..2..4..solved at 8
      #|0..0..2..4..solved at 9
      #|0..0..1..2..solved at 9
      #|0..0..3..solved at 6
      #|0..0..solved at 3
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
      #|0..0..0..0..0..solved at 5
      #|0..0..0..0..solved at 4
      #|0..0..1..2..11..22..53..85..solved at 110
      #|0..0..1..2..7..15..36..67..107..solved at 120
      #|0..63..126..189..268..347..426..582..738..894..solved at 962
      #|0..42..120..198..276..379..482..585..746..907..1068..1309..1550..1791..solved at 2098
      #|0..63..126..189..268..347..426..582..738..894..solved at 962
      #|0..42..120..198..276..379..482..585..746..907..1068..1309..1550..1791..solved at 2094
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..1..3..5..solved at 10
      #|0..0..1..2..4..7..solved at 13
      #|0..0..1..3..5..solved at 10
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..0..0..3..7..13..20..29..43..64..87..114..148..186..solved at 221
      #|0..0..1..3..9..17..38..75..145..solved at 203
      #|0..0..2..solved at 5
      #|0..0..2..9..22..52..113..solved at 125
      #|0..0..2..5..solved at 10
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..2..solved at 5
      #|0..0..2..4..10..solved at 17
      #|0..0..2..7..14..solved at 33
      #|0..0..1..solved at 5
      #|0..0..4..8..solved at 12
      #|0..0..4..8..solved at 12
      #|0..0..3..6..17..37..solved at 60
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..6..32..66..114..184..260..350..491..636..835..1174..1523..solved at 1670
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..3..7..solved at 11
      #|0..0..1..3..7..14..29..50..84..134..202..286..solved at 346
      #|0..0..1..solved at 8
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..4..9..14..19..35..51..67..89..111..133..solved at 160
      #|0..0..1..4..9..solved at 16
      #|0..0..1..5..11..solved at 16
      #|0..0..1..2..3..solved at 8
      #|0..0..1..3..6..solved at 12
      #|0..0..1..3..9..23..solved at 46
      #|0..0..solved at 2
      #|0..0..1..5..15..32..81..165..312..637..1195..2124..3872..6641..solved at 7478
      #|0..0..solved at 2
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..1..3..solved at 8
      #|Warning: inventing type variables
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..0..0..solved at 7
      #|0..0..0..0..8..17..30..60..solved at 79
      #|Warning: inventing type variables
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 6
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..0..0..0..solved at 5
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..2..4..solved at 9
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 6
      #|0..0..1..2..5..solved at 10
      #|Warning: inventing type variables
      #|0..0..1..2..4..6..8..solved at 15
      #|0..0..1..2..4..10..solved at 20
      #|0..0..1..3..5..12..27..44..74..solved at 123
      #|0..0..2..5..10..solved at 15
      #|0..0..2..5..10..solved at 15
      #|Warning: inventing type variables
      #|0..0..0..0..1..solved at 6
      #|0..0..2..4..solved at 14
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..7..16..27..49..86..134..209..312..solved at 361
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..2..5..9..15..29..44..68..124..210..solved at 225
      #|0..0..2..4..solved at 8
      #|0..0..1..2..solved at 6
      #|0..0..2..4..solved at 8
      #|0..0..1..2..solved at 6
      #|0..0..0..solved at 4
      #|0..0..1..solved at 5
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..0..solved at 4
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..0..solved at 4
      #|0..0..2..4..6..15..29..solved at 48
      #|0..0..solved at 2
      #|0..0..1..2..3..8..17..solved at 30
      #|0..0..1..2..3..8..16..solved at 25
      #|0..0..1..2..3..8..16..27..50..85..solved at 109
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..5..13..solved at 23
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..0..0..2..5..8..16..26..40..64..96..130..solved at 161
      #|0..0..1..2..4..solved at 9
      #|0..0..1..2..4..10..solved at 20
      #|Warning: inventing type variables
      #|0..0..1..2..5..solved at 10
      #|0..0..0..0..2..solved at 7
      #|0..0..1..4..9..19..37..66..108..162..238..395..641..986..solved at 1180
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 8
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 8
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..6..13..solved at 23
      #|0..0..5..11..27..62..114..solved at 129
      #|0..0..5..13..solved at 23
      #|0..0..4..10..20..44..solved at 67
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..2..6..11..19..28..37..46..102..164..289..solved at 407
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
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
      #|0..0..solved at 4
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
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..solved at 9
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..7..15..28..solved at 48
      #|0..0..2..solved at 5
      #|0..0..2..5..10..19..37..solved at 66
      #|0..0..2..4..9..20..38..69..118..solved at 130
      #|0..0..2..5..11..22..40..solved at 55
      #|0..0..2..5..12..solved at 19
      #|0..0..1..6..13..26..solved at 35
      #|0..0..1..solved at 4
      #|0..0..3..10..23..44..solved at 56
      #|0..0..3..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..10..23..44..100..solved at 112
      #|0..0..3..7..solved at 11
      #|0..0..5..14..29..58..125..solved at 137
      #|0..0..5..11..solved at 15
      #|0..0..solved at 2
      #|0..0..4..solved at 9
      #|0..0..3..solved at 6
      #|0..0..2..4..6..8..solved at 14
      #|0..0..1..2..3..4..solved at 10
      #|0..0..2..4..6..8..solved at 14
      #|0..0..1..2..3..4..solved at 10
      #|0..0..3..6..14..29..49..77..121..167..290..solved at 312
      #|0..0..3..6..13..25..42..61..solved at 77
      #|0..0..5..14..29..58..125..solved at 137
      #|0..0..5..11..solved at 15
      #|0..0..3..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..3..10..23..44..101..solved at 113
      #|0..0..3..10..23..44..101..solved at 113
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..solved at 6
      #|0..0..3..7..16..31..54..97..193..solved at 291
      #|0..0..3..7..16..31..54..97..solved at 136
      #|0..0..3..7..16..33..61..102..182..309..solved at 387
      #|0..0..1..2..solved at 6
      #|0..0..0..0..solved at 4
      #|0..0..0..0..solved at 4
      #|0..0..0..0..1..solved at 6
      #|0..0..2..4..11..solved at 24
      #|0..0..2..4..9..22..42..77..solved at 98
      #|0..0..1..solved at 4
      #|0..0..1..2..3..6..9..12..19..26..33..40..47..54..76..98..120..solved at 136
      #|0..0..0..0..0..3..6..9..14..19..24..29..34..39..solved at 83
      #|0..0..0..0..0..4..8..12..24..36..48..60..72..84..146..208..270..solved at 288
      #|0..0..0..0..0..3..6..9..18..27..36..45..54..63..95..127..159..solved at 174
      #|0..0..0..0..0..3..6..9..18..27..36..45..54..63..95..127..159..solved at 188
      #|0..0..0..0..0..3..6..9..18..27..36..45..54..63..100..137..174..solved at 225
      #|0..0..0..0..0..3..6..9..18..27..36..45..54..63..100..137..174..solved at 189
      #|0..0..0..0..0..3..6..9..18..27..36..45..54..63..95..127..159..solved at 174
      #|0..0..0..0..0..3..6..9..18..27..36..45..54..63..95..127..159..solved at 188
      #|0..0..0..0..0..3..6..9..18..27..36..45..54..63..100..137..174..solved at 225
      #|0..0..0..0..0..3..6..9..18..27..36..45..54..63..100..137..174..solved at 189
      #|0..0..0..solved at 3
      #|0..0..0..0..0..solved at 5
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..0..0..2..5..solved at 11
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..solved at 8
      #|0..0..2..solved at 10
      #|0..0..2..solved at 7
      #|0..0..2..solved at 9
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..solved at 8
      #|0..0..2..solved at 10
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..solved at 7
      #|0..0..2..solved at 9
      #|0..0..0..solved at 5
      #|0..0..0..solved at 3
      #|0..0..0..6..12..26..solved at 57
      #|0..0..0..6..12..26..solved at 50
      #|Warning: inventing type variables
      #|0..0..1..2..5..solved at 10
      #|0..0..2..4..9..solved at 16
      #|0..0..2..4..9..22..solved at 32
      #|0..0..2..4..9..22..solved at 32
      #|Warning: inventing type variables
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..6..solved at 15
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..4..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..4..solved at 9
      #|0..0..1..2..11..21..37..62..95..137..199..269..solved at 318
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..6..12..solved at 19
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..6..12..solved at 19
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 7
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..2..5..11..22..54..106..206..398..774..1362..2463..4120..solved at 6806
      #|0..0..2..5..9..solved at 15
      #|0..0..2..8..22..47..95..203..406..770..1440..solved at 1489
      #|0..0..1..2..solved at 6
      #|0..0..1..3..solved at 9
      #|0..0..0..2..7..15..31..68..123..213..solved at 256
      #|0..0..0..0..3..16..31..86..172..296..543..887..1338..2177..3297..4751..solved at 6253
      #|0..0..solved at 2
      #|0..0..1..7..23..70..190..444..1146..solved at 1667
      #|0..0..1..solved at 5
      #|0..0..1..solved at 6
      #|0..0..solved at 2
      #|0..0..0..solved at 6
      #|0..0..0..solved at 7
      #|0..0..0..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 6
      #|0..0..0..solved at 8
      #|0..0..0..solved at 9
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..0..solved at 4
      #|0..0..0..solved at 9
      #|0..0..1..solved at 8
      #|0..0..1..solved at 8
      #|0..0..1..solved at 10
      #|0..0..1..solved at 10
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..6..solved at 10
      #|0..0..0..2..8..14..30..49..solved at 60
      #|0..0..0..2..solved at 6
      #|0..0..0..1..8..solved at 13
      #|0..0..0..1..9..26..49..solved at 79
      #|0..0..2..solved at 5
      #|0..0..1..4..solved at 9
      #|0..0..1..solved at 5
      #|0..0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..1..solved at 5
      #|0..0..solved at 3
      #|0..0..1..solved at 6
      #|0..0..0..0..solved at 4
      #|0..0..0..0..solved at 4
      #|0..0..2..solved at 7
      #|0..0..2..6..11..24..49..solved at 76
      #|0..0..1..6..14..30..58..107..204..335..582..932..1417..2103..3081..4275..6066..solved at 7183
      #|0..0..0..solved at 3
      #|0..0..3..6..solved at 12
      #|0..0..3..6..solved at 10
      #|0..0..0..solved at 3
      #|0..0..0..2..8..17..32..solved at 54
      #|0..0..0..solved at 3
      #|0..0..0..2..8..17..32..solved at 54
      #|Warning: inventing type variables
      #|0..0..3..7..solved at 17
      #|0..0..3..7..solved at 18
      #|0..0..4..10..solved at 27
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..3..6..16..42..solved at 81
      #|0..0..5..10..26..66..128..378..963..solved at 2355
      #|Warning: inventing type variables
      #|0..0..1..2..3..solved at 8
      #|0..0..1..solved at 4
      #|0..0..0..0..solved at 7
      #|0..0..2..4..15..29..54..84..122..164..251..0..0..5..12..27..49..82..127..178..245..solved at 266
      #|0..0..5..12..27..49..82..127..178..245..solved at 254
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..12..solved at 23
      #|0..0..1..3..solved at 7
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..0..2..4..7..13..20..46..solved at 92
      #|0..0..1..solved at 5
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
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
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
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
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..2..4..solved at 9
      #|0..0..1..solved at 5
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..solved at 9
      #|0..0..4..10..23..50..86..solved at 94
      #|0..0..1..solved at 7
      #|0..0..0..solved at 3
      #|0..0..0..0..0..solved at 5
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..0..2..4..solved at 9
      #|0..0..0..2..4..solved at 11
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..0..1..solved at 7
      #|0..0..0..0..solved at 4
      #|0..0..2..4..10..solved at 19
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..0..solved at 3
      #|0..0..2..4..solved at 9
      #|0..0..2..4..solved at 8
      #|0..0..1..2..5..12..19..solved at 27
      #|0..0..1..2..5..12..19..solved at 27
      #|0..0..2..5..11..24..63..108..233..388..740..1186..2531..solved at 3905
      #|0..0..2..4..10..22..41..67..103..147..solved at 179
      #|0..0..1..2..solved at 6
      #|0..0..0..solved at 3
      #|0..0..1..2..solved at 6
      #|0..0..0..solved at 3
      #|0..0..1..2..6..11..22..solved at 36
      #|0..0..solved at 2
      #|0..0..1..3..7..17..solved at 29
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..4..solved at 8
      #|0..0..2..4..10..22..41..67..103..147..solved at 179
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 5
      #|0..0..2..4..solved at 8
      #|0..0..1..solved at 5
      #|0..0..2..4..6..14..25..39..59..86..116..solved at 136
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 5
      #|0..0..2..4..solved at 8
      #|0..0..1..solved at 5
      #|0..0..0..0..solved at 4
      #|0..0..2..4..10..21..solved at 33
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..6..21..42..solved at 49
      #|0..0..2..4..solved at 9
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..10..solved at 19
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..2..9..19..54..106..solved at 182
      #|0..0..0..0..solved at 4
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..7..17..27..solved at 40
      #|0..0..2..4..25..54..101..solved at 185
      #|0..0..1..2..solved at 9
      #|0..0..1..3..solved at 9
      #|0..0..1..2..solved at 10
      #|0..0..1..3..solved at 10
      #|0..0..1..2..6..solved at 17
      #|0..0..1..5..11..23..61..110..193..311..469..676..1100..solved at 1147
      #|0..0..2..7..17..46..107..236..solved at 254
      #|0..0..1..2..solved at 6
      #|0..0..1..2..6..12..solved at 31
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..2..6..18..61..129..390..828..solved at 953
      #|0..0..1..4..9..22..42..90..165..solved at 213
      #|0..0..4..solved at 7
      #|0..0..4..9..solved at 14
      #|0..0..4..8..20..40..74..122..190..267..423..622..891..solved at 1601
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..0..1..2..3..8..13..18..27..36..45..66..87..108..solved at 199
      #|0..0..1..2..6..13..29..65..solved at 104
      #|0..0..1..2..6..13..29..77..solved at 152
      #|0..0..1..2..7..17..35..57..80..103..136..172..278..409..544..solved at 558
      #|0..0..1..3..5..solved at 10
      #|0..0..1..3..5..9..14..22..32..solved at 46
      #|0..0..1..solved at 4
      #|0..0..1..4..7..10..14..20..26..42..58..74..98..122..146..solved at 168
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|Warning: inventing type variables
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..2..4..8..15..35..63..95..165..250..solved at 275
      #|0..0..4..9..26..51..84..137..solved at 156
      #|0..0..3..6..solved at 17
      #|0..0..4..8..16..31..53..82..solved at 105
      #|0..0..4..9..solved at 13
      #|0..0..6..12..47..126..390..solved at 616
      #|0..0..4..8..19..solved at 24
      #|0..0..4..8..solved at 12
      #|0..0..3..6..13..24..40..65..100..143..202..267..355..458..601..solved at 734
      #|0..0..3..solved at 8
      #|0..0..3..7..11..15..20..27..34..solved at 45
      #|0..0..2..4..6..solved at 22
      #|0..0..6..13..solved at 17
      #|0..0..6..13..solved at 17
      #|0..0..7..14..30..solved at 39
      #|0..0..7..14..30..solved at 39
      #|0..0..2..solved at 7
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..7..19..48..solved at 80
      #|0..0..2..4..solved at 8
      #|0..0..2..4..solved at 13
      #|0..0..4..16..45..113..309..solved at 427
      #|0..0..5..10..solved at 14
      #|0..0..5..10..solved at 14
      #|0..0..6..18..77..solved at 313
      #|0..0..5..10..solved at 14
      #|0..0..solved at 2
      #|0..0..6..12..solved at 16
      #|0..0..6..18..75..solved at 315
      #|0..0..6..13..solved at 17
      #|0..0..7..15..solved at 19
      #|0..0..6..19..83..solved at 292
      #|0..0..7..21..87..solved at 344
      #|0..0..6..13..solved at 17
      #|0..0..7..15..solved at 19
      #|0..0..5..11..20..46..90..155..solved at 172
      #|0..0..7..21..84..solved at 344
      #|0..0..4..10..18..36..67..115..solved at 146
      #|0..0..4..solved at 12
      #|0..0..4..solved at 11
      #|0..0..3..7..11..solved at 16
      #|0..0..0..2..solved at 7
      #|0..0..0..2..solved at 8
      #|0..0..1..solved at 5
      #|0..0..1..5..solved at 12
      #|0..0..0..0..solved at 4
      #|0..0..0..0..0..0..0..solved at 7
      #|0..0..1..2..5..10..21..solved at 36
      #|0..0..1..3..11..solved at 22
      #|0..0..0..solved at 3
      #|0..0..0..2..4..solved at 9
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..1..2..solved at 6
      #|0..0..4..9..22..solved at 32
      #|0..0..4..9..22..solved at 31
      #|0..0..0..1..3..8..solved at 15
      #|0..0..0..1..solved at 5
      #|0..0..0..0..2..4..6..10..14..18..26..34..42..solved at 52
      #|0..0..0..0..1..2..3..7..11..15..21..27..33..solved at 45
      #|Warning: inventing type variables
      #|0..0..0..0..solved at 4
      #|0..0..0..0..solved at 4
      #|0..0..1..4..10..25..73..228..777..2950..solved at 4656
      #|0..0..1..2..solved at 7
      #|0..0..1..solved at 5
      #|0..0..2..solved at 11
      #|0..0..3..solved at 12
      #|0..0..1..3..6..9..solved at 15
      #|0..0..2..solved at 6
      #|0..0..2..solved at 8
      #|0..0..2..solved at 8
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..2..4..7..12..solved at 19
      #|0..0..0..0..3..7..12..22..solved at 30
      #|0..0..1..5..solved at 13
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..solved at 3
      #|0..0..3..8..24..solved at 36
      #|0..0..3..8..24..52..solved at 69
      #|0..0..1..3..solved at 7
      #|0..0..1..2..3..solved at 8
      #|0..0..1..2..3..7..solved at 15
      #|0..0..0..1..solved at 5
      #|0..0..2..5..9..21..42..72..solved at 87
      #|0..0..2..5..10..25..50..solved at 63
      #|0..0..2..5..10..25..49..solved at 63
      #|0..0..2..6..13..28..55..94..solved at 108
      #|0..0..1..3..7..18..32..53..90..137..196..314..solved at 382
      #|0..0..1..3..6..15..27..43..69..104..146..240..350..489..solved at 595
      #|0..0..4..9..20..43..77..123..206..319..solved at 364
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..4..10..23..48..90..149..253..397..587..908..solved at 1060
      #|0..0..4..10..22..45..85..142..238..362..522..833..solved at 1052
      #|0..0..4..11..25..50..94..157..261..401..579..870..1297..1823..solved at 2169
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..3..solved at 6
      #|0..0..1..3..solved at 7
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..4..solved at 7
      #|0..0..2..5..solved at 9
      #|Warning: inventing type variables
      #|0..0..1..3..7..12..22..37..solved at 47
      #|Warning: inventing type variables
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..3..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..4..solved at 9
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..3..solved at 7
      #|0..0..2..solved at 5
      #|Warning: inventing type variables
      #|0..0..1..2..7..13..25..41..61..87..129..176..241..solved at 342
      #|0..0..solved at 2
      #|0..0..1..2..4..9..15..solved at 22
      #|0..0..1..3..9..solved at 14
      #|0..0..0..solved at 3
      #|0..0..0..2..4..6..solved at 16
      #|0..0..0..2..4..6..solved at 11
      #|0..0..0..1..2..3..8..13..18..26..34..43..53..63..74..85..96..solved at 110
      #|0..0..0..1..2..3..solved at 10
      #|0..0..0..1..2..3..solved at 10
      #|0..0..0..1..2..3..solved at 8
      #|0..0..0..1..2..3..solved at 8
      #|0..0..0..1..2..3..solved at 10
      #|0..0..1..2..solved at 6
      #|0..0..1..2..3..7..12..17..27..38..51..77..103..132..199..solved at 240
      #|0..0..3..6..16..31..61..104..solved at 131
      #|0..0..0..2..solved at 6
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..2..4..10..solved at 23
      #|0..0..3..6..15..solved at 21
      #|0..0..3..6..solved at 11
      #|0..0..2..4..10..20..37..solved at 59
      #|0..0..0..0..1..4..7..24..51..84..136..208..291..430..631..solved at 702
      #|0..0..3..7..18..34..solved at 41
      #|0..0..3..7..17..34..56..solved at 63
      #|0..0..3..solved at 6
      #|0..0..solved at 2
      #|0..0..0..1..2..3..6..12..solved at 22
      #|0..0..0..0..1..2..3..6..11..19..solved at 31
      #|0..0..solved at 2
      #|0..0..1..2..3..7..13..21..solved at 32
      #|0..0..0..1..3..7..solved at 14
      #|0..0..4..9..23..43..76..116..solved at 127
      #|0..0..0..0..solved at 4
      #|0..0..0..0..solved at 4
      #|0..0..4..9..23..solved at 31
      #|0..0..4..9..23..solved at 31
      #|0..0..4..9..22..43..71..solved at 81
      #|0..0..4..9..22..43..71..solved at 78
      #|0..0..0..0..solved at 4
      #|0..0..0..0..solved at 4
      #|0..0..4..9..23..solved at 31
      #|0..0..4..9..23..solved at 31
      #|0..0..4..9..22..43..71..solved at 78
      #|0..0..4..9..22..43..71..solved at 81
      #|0..0..3..6..16..31..solved at 55
      #|0..0..4..8..20..solved at 26
      #|0..0..4..8..23..42..solved at 51
      #|0..0..4..9..22..43..71..solved at 81
      #|0..0..4..solved at 7
      #|0..0..0..0..0..2..solved at 9
      #|0..0..4..9..22..43..71..solved at 78
      #|0..0..3..8..20..39..68..108..153..218..311..solved at 400
      #|0..0..3..7..18..36..61..95..131..175..242..solved at 324
      #|0..0..5..11..23..solved at 29
      #|0..0..4..11..24..solved at 29
      #|0..0..4..12..29..61..solved at 69
      #|0..0..3..9..27..solved at 62
      #|0..0..4..solved at 11
      #|0..0..4..8..18..34..59..92..140..196..272..solved at 307
      #|0..0..5..11..27..53..solved at 60
      #|0..0..5..11..27..53..96..164..solved at 175
      #|0..0..4..11..28..58..solved at 82
      #|0..0..3..9..27..solved at 62
      #|0..0..4..8..18..34..60..96..146..solved at 159
      #|0..0..4..9..20..solved at 25
      #|0..0..4..10..24..49..92..156..solved at 189
      #|0..0..0..0..solved at 5
      #|0..0..0..0..solved at 4
      #|0..0..0..0..solved at 5
      #|0..0..0..0..solved at 4
      #|0..0..0..0..solved at 6
      #|0..0..0..0..solved at 4
      #|0..0..0..0..solved at 6
      #|0..0..0..0..solved at 4
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|0..0..1..2..solved at 6
      #|0..0..1..3..5..solved at 10
      #|0..0..1..3..7..13..27..solved at 34
      #|0..0..2..4..11..20..33..51..69..87..119..151..191..256..321..394..497..600..711..875..1039..1223..solved at 1386
      #|0..0..0..0..3..solved at 8
      #|0..0..0..0..0..0..1..5..9..18..27..36..50..64..78..110..142..174..solved at 210
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..0..solved at 4
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..2..solved at 7
      #|0..0..2..solved at 5
      #|0..0..1..5..11..22..solved at 36
      #|0..0..1..solved at 6
      #|0..0..1..5..11..22..solved at 34
      #|0..0..2..solved at 7
      #|0..0..1..solved at 5
      #|0..0..0..1..2..3..solved at 8
      #|0..0..0..3..6..9..solved at 16
      #|0..0..0..3..6..9..solved at 14
      #|Warning: inventing type variables
      #|0..0..0..0..0..4..12..solved at 28
      #|0..0..0..1..2..3..4..5..6..solved at 31
      #|0..0..1..2..6..10..14..23..32..41..62..83..108..solved at 125
      #|0..0..1..2..solved at 7
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 8
      #|0..0..solved at 2
      #|0..0..1..2..solved at 7
      #|0..0..solved at 2
      #|0..0..1..2..solved at 7
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 9
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 9
      #|0..0..solved at 2
      #|0..0..1..2..solved at 7
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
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
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..2..solved at 7
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 6
      #|0..0..solved at 2
      #|0..0..1..solved at 6
      #|0..0..1..solved at 4
      #|0..0..2..solved at 5
      #|0..0..1..10..21..35..75..142..221..363..538..759..1080..solved at 1316
      #|0..0..solved at 2
      #|0..0..1..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..solved at 6
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 8
      #|0..0..1..solved at 4
      #|0..0..2..solved at 5
      #|0..0..solved at 3
      #|0..0..1..solved at 7
      #|0..0..solved at 2
      #|0..0..3..solved at 6
      #|0..0..2..15..solved at 24
      #|0..0..2..6..18..41..88..solved at 96
      #|0..0..1..3..solved at 7
      #|0..0..1..2..solved at 7
      #|0..0..1..2..solved at 7
      #|0..0..solved at 3
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..3..solved at 6
      #|0..0..3..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..2..solved at 7
      #|0..0..3..7..11..17..29..41..61..solved at 74
      #|0..0..1..3..5..9..15..21..31..41..51..61..71..81..128..solved at 149
      #|0..0..1..4..7..22..37..52..101..150..199..248..297..346..633..920..1207..1848..2489..3130..solved at 4066
      #|0..0..2..6..14..35..64..100..170..242..322..418..538..695..1142..1656..2222..3226..4286..5444..solved at 7016
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..6..14..36..68..108..184..265..354..461..598..776..1258..1815..2428..3503..4649..5903..solved at 7133
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..6..14..36..68..108..184..265..354..461..598..776..1258..1815..2428..3503..4649..5903..solved at 7133
      #|0..0..2..6..14..35..64..102..174..252..340..444..576..749..1212..1750..2351..3390..4507..5744..solved at 7411
      #|0..0..2..6..14..35..64..102..174..252..340..444..576..749..1212..1750..2351..3390..4507..5744..solved at 7411
      #|0..0..3..10..solved at 21
      #|0..0..4..16..solved at 20
      #|0..0..4..12..solved at 24
      #|0..0..3..10..solved at 21
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..2..8..solved at 17
      #|0..0..solved at 2
      #|0..0..2..4..solved at 10
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..3..10..solved at 22
      #|0..0..4..16..solved at 20
      #|0..0..4..12..solved at 25
      #|0..0..3..10..solved at 22
      #|0..0..1..2..solved at 6
      #|0..0..2..8..solved at 17
      #|0..0..2..4..solved at 10
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 7
      #|0..0..2..8..solved at 18
      #|0..0..2..4..solved at 10
      #|0..0..1..2..solved at 7
      #|0..0..solved at 3
      #|0..0..3..10..solved at 17
      #|0..0..4..16..solved at 20
      #|0..0..4..16..solved at 23
      #|0..0..4..12..solved at 16
      #|0..0..4..12..solved at 19
      #|0..0..3..10..solved at 14
      #|0..0..3..10..solved at 17
      #|0..0..2..solved at 7
      #|0..0..2..solved at 5
      #|0..0..1..6..13..24..45..81..151..238..353..solved at 450
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..2..3..7..13..23..35..53..73..113..157..217..300..solved at 388
      #|0..0..1..2..7..13..25..49..79..129..239..393..646..solved at 1229
      #|0..0..2..solved at 6
      #|0..0..3..8..19..44..79..126..207..296..399..518..669..872..1365..1944..2594..3682..4856..6178..solved at 7845
      #|0..0..3..8..19..44..79..124..203..286..381..492..631..818..1295..1850..2465..3518..4639..5894..solved at 8024
      #|0..0..4..10..22..51..91..141..227..317..419..543..695..895..1399..1981..2623..3720..4881..6168..solved at 7740
      #|0..0..4..10..22..51..91..143..231..327..437..569..733..949..1469..2075..2752..3884..5102..6468..solved at 8135
      #|0..0..0..solved at 3
      #|0..0..1..4..7..22..37..52..101..150..199..248..297..346..633..920..1207..1848..2489..3130..solved at 4431
      #|0..0..1..2..7..12..17..34..51..68..85..102..119..204..289..374..solved at 562
      #|0..0..1..4..7..22..37..52..101..150..199..248..297..346..633..920..1207..1848..2489..3130..solved at 4431
      #|0..0..1..3..5..12..22..37..67..105..solved at 144
      #|0..0..1..2..solved at 7
      #|0..0..1..3..solved at 7
      #|0..0..1..3..solved at 7
      #|Warning: inventing type variables
      #|0..0..0..1..4..10..solved at 17
      #|0..0..0..1..3..7..13..22..solved at 34
      #|Warning: inventing type variables
      #|0..0..2..solved at 7
      #|0..0..2..solved at 5
      #|0..0..2..5..13..26..45..70..100..solved at 129
      #|0..0..2..5..14..29..52..solved at 75
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..5..11..28..solved at 36
      #|0..0..5..12..31..59..103..solved at 128
      #|0..0..5..11..27..53..88..solved at 100
      #|0..0..5..11..27..53..88..139..solved at 174
      #|0..0..5..11..27..solved at 33
      #|0..0..4..8..solved at 24
      #|0..0..4..solved at 11
      #|0..0..5..11..27..53..88..139..solved at 174
      #|0..0..4..8..solved at 24
      #|0..0..5..10..solved at 14
      #|0..0..5..11..27..solved at 32
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..5..12..30..59..111..solved at 141
      #|0..0..5..11..26..solved at 32
      #|0..0..5..11..25..solved at 31
      #|0..0..5..11..25..50..88..138..solved at 172
      #|0..0..0..solved at 3
      #|0..0..0..2..5..11..24..solved at 39
      #|0..0..6..13..28..solved at 38
      #|0..0..6..13..28..57..solved at 72
      #|0..0..1..2..4..solved at 9
      #|0..0..1..2..4..10..22..solved at 30
      #|0..0..4..8..solved at 24
      #|0..0..5..10..24..46..81..124..186..252..solved at 268
      #|0..0..5..10..24..47..84..129..solved at 139
      #|0..0..solved at 2
      #|0..0..1..2..5..11..solved at 17
      #|0..0..1..2..4..solved at 9
      #|0..0..1..2..4..10..22..solved at 30
      #|0..0..4..8..solved at 24
      #|0..0..0..1..4..solved at 9
      #|0..0..0..1..3..9..17..solved at 25
      #|0..0..5..14..34..71..154..296..solved at 339
      #|0..0..5..11..25..solved at 30
      #|0..0..4..solved at 11
      #|0..0..5..11..25..solved at 30
      #|0..0..0..2..5..8..12..17..22..28..34..40..51..62..73..solved at 98
      #|0..0..2..5..9..solved at 18
      #|0..0..2..6..11..22..38..56..86..solved at 135
      #|0..0..0..1..3..6..15..24..39..55..73..93..113..135..161..187..213..239..265..310..355..403..558..719..894..1075..1260..1455..1715..1983..solved at 2047
      #|0..0..0..1..3..7..17..27..42..58..76..96..116..138..164..190..216..242..268..313..358..406..561..724..904..1088..1274..1471..1728..1993..solved at 2083
      #|0..0..1..solved at 7
      #|0..0..1..solved at 5
      #|0..0..1..6..11..20..29..38..77..116..155..194..233..272..351..430..509..670..831..992..solved at 1364
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..2..7..26..solved at 46
      #|0..0..2..7..26..solved at 41
      #|0..0..4..13..40..solved at 74
      #|0..0..4..13..40..solved at 68
      #|0..0..4..14..43..115..303..solved at 515
      #|0..0..4..14..43..109..277..solved at 423
      #|0..0..4..9..19..46..85..solved at 132
      #|0..0..4..9..19..43..78..solved at 110
      #|0..0..4..9..19..46..85..156..solved at 266
      #|0..0..4..9..19..43..78..134..solved at 213
      #|0..0..5..12..29..solved at 45
      #|0..0..5..12..29..solved at 45
      #|0..0..4..10..22..45..85..142..223..solved at 296
      #|0..0..4..10..22..45..84..138..217..solved at 286
      #|0..0..4..10..23..48..92..solved at 136
      #|0..0..4..10..23..48..91..solved at 132
      #|0..0..5..12..31..76..161..307..566..954..1650..2925..solved at 4249
      #|0..0..5..12..31..73..154..283..510..828..1335..2188..solved at 2502
      #|0..0..4..9..20..42..82..solved at 101
      #|0..0..4..9..20..42..81..solved at 97
      #|0..0..5..14..solved at 21
      #|0..0..5..14..solved at 21
      #|0..0..5..16..solved at 23
      #|0..0..5..16..48..solved at 82
      #|0..0..5..17..solved at 24
      #|0..0..5..17..51..140..367..solved at 579
      #|0..0..5..11..23..55..102..solved at 134
      #|0..0..5..11..23..58..109..solved at 156
      #|0..0..5..11..23..55..101..184..solved at 263
      #|0..0..5..11..23..58..108..206..solved at 316
      #|0..0..5..12..27..solved at 44
      #|0..0..5..12..27..solved at 44
      #|0..0..4..10..21..43..76..121..183..solved at 248
      #|0..0..4..10..21..43..77..125..193..solved at 266
      #|0..0..4..10..22..46..83..solved at 124
      #|0..0..4..10..22..46..84..solved at 128
      #|0..0..1..2..6..12..23..39..59..91..141..212..326..solved at 440
      #|0..0..5..12..solved at 19
      #|0..0..5..12..solved at 19
      #|0..0..5..12..30..65..118..solved at 163
      #|0..0..5..12..30..68..125..solved at 187
      #|0..0..4..9..19..39..71..solved at 87
      #|0..0..4..9..19..39..72..solved at 91
      #|0..0..1..2..4..6..8..11..14..17..22..27..32..38..44..50..57..64..71..solved at 117
      #|0..0..2..4..7..13..19..42..70..104..159..215..281..384..537..703..931..1189..1471..1795..2175..solved at 2338
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..4..8..solved at 12
      #|0..0..solved at 3
      #|0..0..2..4..solved at 8
      #|0..0..3..6..17..41..solved at 50
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..3..solved at 8
      #|0..0..4..9..solved at 21
      #|0..0..solved at 2
      #|0..0..3..7..solved at 17
      #|0..0..solved at 2
      #|0..0..1..3..solved at 8
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..3..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..5..solved at 13
      #|0..0..solved at 2
      #|0..0..1..3..solved at 8
      #|0..0..2..4..solved at 8
      #|Logic/given quotations (610):
      #|  (FIRSTN : (Num, List[_]) -> List[_])(0, (l : List[_])) == NIL && FIRSTN(SUC((n : Num)), l) == (if l == NIL { NIL } else { CONS(HD(l), FIRSTN(n, TL(l))) })
      #|  SUC((x : Num)) <= (y : Num) \226\134\146 x <= y
      #|  \226\136\128 n : Num, \226\136\128 l : List[_], LENGTH(l) <= n \226\134\146 FIRSTN(n, l) == l
      #|  \226\136\128 n : Num, (FIRSTN : (Num, List[_]) -> List[_])(n, (NIL : List[_])) == (NIL : List[_])
      #|  \226\136\128 x : _, \226\136\128 n : Num, \226\136\128 l : List[_], MEM(x, FIRSTN(n, l)) \226\134\146 MEM(x, l)
      #|  \226\136\128 x : _, \226\136\128 n : Num, \226\136\128 l : List[_], MEM(x, FIRSTN(SUC(n), l)) \226\134\146 MEM(x, APPEND(FIRSTN(n, l), [EL(n, l)]))
      #|  (x : Num) <= (n : Num) \226\134\146 x <= SUC(n)
      #|  \226\136\128 n : Num, \226\136\128 l : List[_], LENGTH(l) <= n \226\134\146 FIRSTN(SUC(n), l) == FIRSTN(n, l)
      #|  (tautologous : ((Form) -> Bool) -> Bool)((cl : (Form) -> Bool)) == (\226\136\131 p : Form, IN(p, cl) && IN(op_tilde_tilde(p), cl))
      #|  (subsumes : ((Form) -> Bool, (Form) -> Bool) -> Bool)((cl : (Form) -> Bool), (cl' : (Form) -> Bool)) == (\226\136\131 i : (Num) -> Term, SUBSET(IMAGE(formsubst(i), cl), cl'))
      #|  V
      #|  \226\136\128 cl : (Form) -> Bool, subsumes(cl, cl)
      #|  \226\136\128 p : Form, qfree(p) \226\134\146 formsubst(o(termsubst((j : (Num) -> Term)), (i : (Num) -> Term)), p) == formsubst(j, formsubst(i, p))
      #|  \226\136\128 p : Form, IN(p, (cl1 : (Form) -> Bool)) \226\134\146 formsubst(o(termsubst((j : (Num) -> Term)), (i : (Num) -> Term)), p) == formsubst(j, formsubst(i, p))
      #|  SUBSET(IMAGE(formsubst((j : (Num) -> Term)), (cl2 : (Form) -> Bool)), (cl3 : (Form) -> Bool))
      #|  SUBSET(IMAGE(formsubst((i : (Num) -> Term)), (cl1 : (Form) -> Bool)), (cl2 : (Form) -> Bool))
      #|  o(termsubst((j : (Num) -> Term)), (i : (Num) -> Term))
      #|  (j : (Num) -> Term)
      #|  (i : (Num) -> Term)
      #|  \226\136\128 cl1 : (Form) -> Bool, \226\136\128 cl2 : (Form) -> Bool, \226\136\128 cl3 : (Form) -> Bool, clause(cl1) && subsumes(cl1, cl2) && subsumes(cl2, cl3) \226\134\146 subsumes(cl1, cl3)
      #|  (SUBSUMES : (((Form) -> Bool) -> Bool, ((Form) -> Bool) -> Bool) -> Bool)((s : ((Form) -> Bool) -> Bool), (s' : ((Form) -> Bool) -> Bool)) == (\226\136\128 cl' : (Form) -> Bool, IN(cl', s') \226\134\146 (\226\136\131 cl : (Form) -> Bool, IN(cl, s) && subsumes(cl, cl')))
      #|  \226\136\128 s : ((Form) -> Bool) -> Bool, SUBSUMES(s, s)
      #|  SUBSUMES((s : ((Form) -> Bool) -> Bool), (s' : ((Form) -> Bool) -> Bool)) && SUBSUMES((t : ((Form) -> Bool) -> Bool), (t' : ((Form) -> Bool) -> Bool)) \226\134\146 SUBSUMES(UNION(s, t), UNION(s', t'))
      #|  \226\136\128 s : ((Form) -> Bool) -> Bool, \226\136\128 t : ((Form) -> Bool) -> Bool, \226\136\128 u : ((Form) -> Bool) -> Bool, (\226\136\128 c : (Form) -> Bool, IN(c, s) \226\134\146 clause(c)) && SUBSUMES(s, t) && SUBSUMES(t, u) \226\134\146 SUBSUMES(s, u)
      #|  \226\136\128 s : ((Form) -> Bool) -> Bool, \226\136\128 t : ((Form) -> Bool) -> Bool, \226\136\128 u : ((Form) -> Bool) -> Bool, SUBSUMES(s, t) && SUBSET(s, u) \226\134\146 SUBSUMES(u, t)
      #|  (\226\136\128 s : ((Form) -> Bool) -> Bool, SUBSUMES(s, {})) && (\226\136\128 s : ((Form) -> Bool) -> Bool, SUBSUMES(s, INSERT((x : (Form) -> Bool), (t : ((Form) -> Bool) -> Bool))) == (SUBSUMES(s, {x}) && SUBSUMES(s, t)))
      #|  \226\136\128 s : ((Form) -> Bool) -> Bool, \226\136\128 t : ((Form) -> Bool) -> Bool, SUBSET(s, t) \226\134\146 SUBSUMES(t, s)
      #|  (allresolvents : (((Form) -> Bool) -> Bool, ((Form) -> Bool) -> Bool, (Form) -> Bool) -> Bool)((s1 : ((Form) -> Bool) -> Bool), (s2 : ((Form) -> Bool) -> Bool)) == {(c : (Form) -> Bool) | \226\136\131 c1 : (Form) -> Bool, \226\136\131 c2 : (Form) -> Bool, IN(c1, s1) && IN(c2, s2) && isaresolvent(c, (c1, c2))}
      #|  (allntresolvents : (((Form) -> Bool) -> Bool, ((Form) -> Bool) -> Bool, (Form) -> Bool) -> Bool)((s1 : ((Form) -> Bool) -> Bool), (s2 : ((Form) -> Bool) -> Bool)) == {(r : (Form) -> Bool) | IN(r, allresolvents(s1, s2)) && !tautologous(r)}
      #|  termsubst(o(termsubst((j : (Num) -> Term)), (i : (Num) -> Term))) == o(termsubst(j), termsubst(i))
      #|  (p : Form)
      #|  (p : Form)
      #|  \226\136\128 p : Form, \226\136\128 i : (Num) -> Term, \226\136\128 j : (Num) -> Term, qfree(p) \226\134\146 formsubst(j, formsubst(i, p)) == formsubst(o(termsubst(j), i), p)
      #|  (q : Form)
      #|  (q : Form)
      #|  qfree((q : Form))
      #|  formsubst((s2 : (Num) -> Term), (q : Form))
      #|  (!(a : Bool) \226\134\146 !(b : Bool)) == (b \226\134\146 a)
      #|  (r : Form)
      #|  (r : Form)
      #|  qfree((r : Form))
      #|  formsubst((s2 : (Num) -> Term), formsubst((r2 : (Num) -> Term), (r : Form))) == r
      #|  (r : Form)
      #|  ((a : Bool) \226\134\146 (a' : Bool)) && ((b : Bool) \226\134\146 (b' : Bool)) \226\134\146 a && b \226\134\146 a' && b'
      #|  IN((q : Form), DIFF((c2' : (Form) -> Bool), IMAGE(formsubst((r2 : (Num) -> Term)), (ps2 : (Form) -> Bool))))
      #|  (a : Bool) \226\134\146 !(a && (b : Bool)) \226\134\146 !b
      #|  (x : Num)
      #|  INTER(FVS((c2' : (Form) -> Bool)), FVS((c1 : (Form) -> Bool))) == {}
      #|  !IN((x : Num), FVS((c1 : (Form) -> Bool)))
      #|  (x : Num)
      #|  IN((q : Form), DIFF((c2' : (Form) -> Bool), IMAGE(formsubst((r2 : (Num) -> Term)), (ps2 : (Form) -> Bool))))
      #|  qfree((q : Form))
      #|  formsubst((s2 : (Num) -> Term), (q : Form))
      #|  \226\136\128 p : Form, qfree(p) \226\134\146 formsubst((s1 : (Num) -> Term), formsubst((r1 : (Num) -> Term), p)) == p
      #|  formsubst((s1 : (Num) -> Term), formsubst((r1 : (Num) -> Term), (q : Form))) == q && formsubst(s1, formsubst(r1, (r : Form))) == r
      #|  formsubst((s1 : (Num) -> Term))
      #|  (r : Form)
      #|  IN((q : Form), DIFF((c1 : (Form) -> Bool), (ps0 : (Form) -> Bool)))
      #|  IN((x : Num), FVS((c1 : (Form) -> Bool)))
      #|  (x : Num)
      #|  qfree((q : Form))
      #|  formsubst((r1 : (Num) -> Term), (q : Form))
      #|  (q : Form)
      #|  (p : Form)
      #|  IN((p : Form), (c2' : (Form) -> Bool))
      #|  \226\136\128 p : Form, IN(p, UNION(DIFF((c1 : (Form) -> Bool), (ps0 : (Form) -> Bool)), DIFF((c2' : (Form) -> Bool), IMAGE(formsubst((r2 : (Num) -> Term)), (ps2 : (Form) -> Bool))))) \226\134\146 qfree(p)
      #|  IMAGE(o(formsubst((k : (Num) -> Term)), formsubst((i : (Num) -> Term))), UNION(DIFF((c1 : (Form) -> Bool), (ps0 : (Form) -> Bool)), DIFF((c2' : (Form) -> Bool), IMAGE(formsubst((r2 : (Num) -> Term)), (ps2 : (Form) -> Bool))))) == IMAGE(formsubst(k), UNION(DIFF(c1, ps0), DIFF(c2', IMAGE(formsubst(r2), ps2))))
      #|  (k : (Num) -> Term)
      #|  (k : (Num) -> Term) == ((x : Num) => if IN(x, FVS((c1 : (Form) -> Bool))) { termsubst((j : (Num) -> Term), (r1 : (Num) -> Term)(x)) } else { termsubst(j, (s2 : (Num) -> Term)(x)) })
      #|  (q : Form)
      #|  (q : Form)
      #|  qfree((q : Form))
      #|  SUBSET((ps2 : (Form) -> Bool), (c2 : (Form) -> Bool))
      #|  IN((q : Form), (ps2 : (Form) -> Bool))
      #|  IN((x : Num), FV(formsubst((r2 : (Num) -> Term), (q : Form))))
      #|  (a : Bool) \226\134\146 !(a && (b : Bool)) \226\134\146 !b
      #|  (x : Num)
      #|  INTER(FVS((c2' : (Form) -> Bool)), FVS((c1 : (Form) -> Bool))) == {}
      #|  !IN((x : Num), FVS((c1 : (Form) -> Bool)))
      #|  (x : Num)
      #|  formsubst(o(termsubst((j : (Num) -> Term)), (s2 : (Num) -> Term)), formsubst((r2 : (Num) -> Term), (q : Form)))
      #|  formsubst((j : (Num) -> Term), (q : Form)) == (P : Form)
      #|  (q : Form)
      #|  (p : Form)
      #|  (rrr : Form)
      #|  op_tilde_tilde(op_tilde_tilde(formsubst((j : (Num) -> Term), formsubst((r1 : (Num) -> Term), (p : Form))))) == formsubst(j, formsubst(r1, p))
      #|  (P : Form) == op_tilde_tilde(formsubst((j : (Num) -> Term), formsubst((r1 : (Num) -> Term), (p : Form))))
      #|  IN((x : Num), FVS((c1 : (Form) -> Bool)))
      #|  (x : Num)
      #|  formsubst(o(termsubst((j : (Num) -> Term)), (r1 : (Num) -> Term)), (p : Form))
      #|  (p : Form)
      #|  op_tilde_tilde((P : Form))
      #|  (p : Form)
      #|  formsubst((r1 : (Num) -> Term), (p : Form))
      #|  (p : Form)
      #|  (p : Form)
      #|  op_tilde_tilde((p : Form))
      #|  (p : Form)
      #|  ((a : Bool) || (b : Bool) \226\134\146 (c : Bool)) == ((a \226\134\146 c) && (b \226\134\146 c))
      #|  (P : Form)
      #|  Unifies((j : (Num) -> Term), UNION((ps2 : (Form) -> Bool), {op_tilde_tilde((p : Form)) | IN(p, IMAGE(formsubst((r1 : (Num) -> Term)), (ps0 : (Form) -> Bool)))}))
      #|  (x : Num) => if IN(x, FVS((c1 : (Form) -> Bool))) { termsubst((j : (Num) -> Term), (r1 : (Num) -> Term)(x)) } else { termsubst(j, (s2 : (Num) -> Term)(x)) }
      #|  \226\136\128 i' : (Num) -> Term, Unifies(i', UNION((ps0 : (Form) -> Bool), {op_tilde_tilde((p : Form)) | IN(p, IMAGE(formsubst((r2 : (Num) -> Term)), (ps2 : (Form) -> Bool)))})) \226\134\146 (\226\136\128 p : Form, qfree(p) \226\134\146 formsubst(i', p) == formsubst(i', formsubst((i : (Num) -> Term), p)))
      #|  {op_tilde_tilde((p : Form)) | IN(p, IMAGE(formsubst((r1 : (Num) -> Term)), (ps0 : (Form) -> Bool)))} == IMAGE(op_tilde_tilde, IMAGE(formsubst(r1), ps0))
      #|  UNION((ps2 : (Form) -> Bool), {op_tilde_tilde((p : Form)) | IN(p, IMAGE(formsubst((r1 : (Num) -> Term)), (ps0 : (Form) -> Bool)))})
      #|  {op_tilde_tilde((p : Form)) | IN(p, IMAGE(formsubst((r2 : (Num) -> Term)), (ps2 : (Form) -> Bool)))} == IMAGE(op_tilde_tilde, IMAGE(formsubst(r2), ps2))
      #|  UNION((ps0 : (Form) -> Bool), {op_tilde_tilde((p : Form)) | IN(p, IMAGE(formsubst((r2 : (Num) -> Term)), (ps2 : (Form) -> Bool)))})
      #|  (j : (Num) -> Term) == mgu(UNION((ps2 : (Form) -> Bool), {op_tilde_tilde((p : Form)) | IN(p, IMAGE(formsubst((r1 : (Num) -> Term)), (ps0 : (Form) -> Bool)))}))
      #|  (i : (Num) -> Term) == mgu(UNION((ps0 : (Form) -> Bool), {op_tilde_tilde((p : Form)) | IN(p, IMAGE(formsubst((r2 : (Num) -> Term)), (ps2 : (Form) -> Bool)))}))
      #|  \226\136\128 p : Form, qfree(p) \226\134\146 formsubst((s1 : (Num) -> Term), formsubst((r1 : (Num) -> Term), p)) == p
      #|  \226\136\128 p : Form, IN(p, (ps0 : (Form) -> Bool)) \226\134\146 formsubst((s1 : (Num) -> Term), formsubst((r1 : (Num) -> Term), p)) == p
      #|  (p : Form)
      #|  IMAGE(o(formsubst((s1 : (Num) -> Term)), formsubst((r1 : (Num) -> Term))), (ps0 : (Form) -> Bool)) == ps0
      #|  (ps0 : (Form) -> Bool)
      #|  SUBSET((ps1 : (Form) -> Bool), (c1' : (Form) -> Bool))
      #|  !((ps1 : (Form) -> Bool) == {})
      #|  {(p : Form) | IN(p, (c1 : (Form) -> Bool)) && IN(formsubst((r1 : (Num) -> Term), p), (ps1 : (Form) -> Bool))}
      #|  \226\136\131 ps0 : (Form) -> Bool, SUBSET(ps0, (c1 : (Form) -> Bool)) && !(ps0 == {}) && (ps1 : (Form) -> Bool) == IMAGE(formsubst((r1 : (Num) -> Term)), ps0)
      #|  (q : Form)
      #|  (q : Form)
      #|  formsubst((i : (Num) -> Term), (q : Form)) == (P : Form)
      #|  qfree((q : Form))
      #|  \226\136\128 p : Form, qfree(p) \226\134\146 formsubst((s1 : (Num) -> Term), formsubst((r1 : (Num) -> Term), p)) == p
      #|  \226\136\128 p : Form, IN(p, (c1 : (Form) -> Bool)) \226\134\146 formsubst((s1 : (Num) -> Term), formsubst((r1 : (Num) -> Term), p)) == p
      #|  SUBSET((ps1 : (Form) -> Bool), (c1' : (Form) -> Bool))
      #|  ((a : Bool) \226\134\146 (a' : Bool)) && ((b : Bool) \226\134\146 (b' : Bool)) \226\134\146 a \226\134\146 !(a' && b') \226\134\146 !b
      #|  IN((x : Num), FV(formsubst((r2 : (Num) -> Term), (q : Form))))
      #|  (x : Num)
      #|  INTER(FVS((c2' : (Form) -> Bool)), FVS((c1 : (Form) -> Bool))) == {}
      #|  !IN((x : Num), FVS(IMAGE(formsubst((s1 : (Num) -> Term)), (ps1 : (Form) -> Bool))))
      #|  (x : Num)
      #|  formsubst((x : Num) => termsubst((i : (Num) -> Term), (s2 : (Num) -> Term)(x)), formsubst((r2 : (Num) -> Term), (q : Form)))
      #|  (q : Form)
      #|  (p : Form)
      #|  (rrr : Form)
      #|  (q : Form)
      #|  (q : Form)
      #|  (q : Form)
      #|  (p : Form)
      #|  SUBSET((ps1 : (Form) -> Bool), (c1' : (Form) -> Bool))
      #|  (p : Form)
      #|  SUBSET((ps1 : (Form) -> Bool), (c1' : (Form) -> Bool))
      #|  literal((p : Form))
      #|  (P : Form) == formsubst((i : (Num) -> Term), op_tilde_tilde((p : Form)))
      #|  IN((x : Num), FVS(IMAGE(formsubst((s1 : (Num) -> Term)), (ps1 : (Form) -> Bool))))
      #|  (x : Num)
      #|  formsubst((x : Num) => termsubst((i : (Num) -> Term), (r1 : (Num) -> Term)(x)), formsubst((s1 : (Num) -> Term), (p : Form)))
      #|  (p : Form)
      #|  (rrr : Form)
      #|  op_tilde_tilde((P : Form))
      #|  (x : Num) => if IN(x, FVS(IMAGE(formsubst((s1 : (Num) -> Term)), (ps1 : (Form) -> Bool)))) { termsubst((i : (Num) -> Term), (r1 : (Num) -> Term)(x)) } else { termsubst(i, (s2 : (Num) -> Term)(x)) }
      #|  (p : Form)
      #|  op_tilde_tilde((p : Form))
      #|  (p : Form)
      #|  (P : Form)
      #|  ((a : Bool) || (b : Bool) \226\134\146 (c : Bool)) == ((a \226\134\146 c) && (b \226\134\146 c))
      #|  (i : (Num) -> Term)
      #|  !((ps2 : (Form) -> Bool) == {})
      #|  !((ps1 : (Form) -> Bool) == {})
      #|  SUBSET((ps2 : (Form) -> Bool), (c2 : (Form) -> Bool))
      #|  \226\136\128 p : Form, qfree(p) \226\134\146 formsubst(V, p) == formsubst((s1 : (Num) -> Term), formsubst((r1 : (Num) -> Term), p))
      #|  \226\136\128 p : Form, IN(p, (c1 : (Form) -> Bool)) \226\134\146 formsubst((s1 : (Num) -> Term), formsubst((r1 : (Num) -> Term), p)) == p
      #|  SUBSET((ps1 : (Form) -> Bool), (c1' : (Form) -> Bool))
      #|  ((a : Bool) && (b : Bool) && (c : Bool) && (d : Bool) && (e : Bool)) && (e \226\134\146 (f : Bool)) \226\134\146 (a && b && c && d && e) && f
      #|  IMAGE(formsubst((r2 : (Num) -> Term)), (ps2 : (Form) -> Bool))
      #|  IMAGE(formsubst((s1 : (Num) -> Term)), (ps1 : (Form) -> Bool))
      #|  (s2 : (Num) -> Term)
      #|  FVS((c1 : (Form) -> Bool))
      #|  (c2 : (Form) -> Bool)
      #|  (s1 : (Num) -> Term)
      #|  FVS((c2 : (Form) -> Bool))
      #|  (c1 : (Form) -> Bool)
      #|  (c2' : (Form) -> Bool) == IMAGE(formsubst((r2 : (Num) -> Term)), (c2 : (Form) -> Bool))
      #|  (r2 : (Num) -> Term) == rename((c2 : (Form) -> Bool), FVS((c1 : (Form) -> Bool)))
      #|  (ps1 : (Form) -> Bool)
      #|  (ps2 : (Form) -> Bool)
      #|  (c1' : (Form) -> Bool) == IMAGE(formsubst((r1 : (Num) -> Term)), (c1 : (Form) -> Bool))
      #|  (r1 : (Num) -> Term) == rename((c1 : (Form) -> Bool), FVS((c2 : (Form) -> Bool)))
      #|  isaresolvent((cl : (Form) -> Bool), ((c2 : (Form) -> Bool), (c1 : (Form) -> Bool)))
      #|  \226\136\128 c1 : (Form) -> Bool, \226\136\128 c2 : (Form) -> Bool, \226\136\128 cl : (Form) -> Bool, clause(c1) && clause(c2) && isaresolvent(cl, (c2, c1)) \226\134\146 (\226\136\131 cl' : (Form) -> Bool, isaresolvent(cl', (c1, c2)) && subsumes(cl', cl))
      #|  (c2 : (Form) -> Bool)
      #|  (c1 : (Form) -> Bool)
      #|  (c1 : (Form) -> Bool)
      #|  (c2 : (Form) -> Bool)
      #|  (cl : (Form) -> Bool)
      #|  (\226\136\128 c : (Form) -> Bool, IN(c, (A : ((Form) -> Bool) -> Bool)) \226\134\146 clause(c)) && (\226\136\128 c : (Form) -> Bool, IN(c, (B : ((Form) -> Bool) -> Bool)) \226\134\146 clause(c)) \226\134\146 SUBSUMES(allresolvents(A, B), allresolvents(B, A))
      #|  allresolvents(UNION((A : ((Form) -> Bool) -> Bool), (B : ((Form) -> Bool) -> Bool)), (C : ((Form) -> Bool) -> Bool)) == UNION(allresolvents(A, C), allresolvents(B, C)) && allresolvents(A, UNION(B, C)) == UNION(allresolvents(A, B), allresolvents(A, C))
      #|  UNION((A : (_) -> Bool), (B : (_) -> Bool)) == UNION(UNION(A, A), B)
      #|  UNION((a : (_) -> Bool), UNION((b : (_) -> Bool), UNION((c : (_) -> Bool), UNION((d : (_) -> Bool), UNION((e : (_) -> Bool), (f : (_) -> Bool)))))) == UNION(a, UNION(b, UNION(d, UNION(UNION(c, e), f))))
      #|  (\226\136\128 c : (Form) -> Bool, IN(c, (B : ((Form) -> Bool) -> Bool)) \226\134\146 clause(c)) && (\226\136\128 c : (Form) -> Bool, IN(c, (C : ((Form) -> Bool) -> Bool)) \226\134\146 clause(c)) \226\134\146 SUBSUMES(UNION(allresolvents(B, UNION((A : ((Form) -> Bool) -> Bool), B)), allresolvents(C, UNION(A, UNION(B, C)))), allresolvents(UNION(B, C), UNION(A, UNION(B, C))))
      #|  (resolvents : ((Form) -> Bool, List[(Form) -> Bool]) -> List[(Form) -> Bool])((cl : (Form) -> Bool), (cls : List[(Form) -> Bool])) == list_of_set(allresolvents({cl}, set_of_list(cls)))
      #|  \226\136\128 c1 : (Form) -> Bool, \226\136\128 c2 : (Form) -> Bool, clause(UNION(c1, c2)) == (clause(c1) && clause(c2))
      #|  \226\136\128 c1 : (Form) -> Bool, \226\136\128 c2 : (Form) -> Bool, clause(c2) && SUBSET(c1, c2) \226\134\146 clause(c1)
      #|  \226\136\128 c1 : (Form) -> Bool, \226\136\128 c2 : (Form) -> Bool, clause(c1) \226\134\146 clause(DIFF(c1, c2))
      #|  \226\136\128 p : (Form) -> Bool, \226\136\128 q : (Form) -> Bool, \226\136\128 r : (Form) -> Bool, clause(p) && clause(q) && isaresolvent(r, (p, q)) \226\134\146 clause(r)
      #|  (\226\136\128 c : (Form) -> Bool, IN(c, (s : ((Form) -> Bool) -> Bool)) \226\134\146 clause(c)) && (\226\136\128 c : (Form) -> Bool, IN(c, (t : ((Form) -> Bool) -> Bool)) \226\134\146 clause(c)) \226\134\146 (\226\136\128 c : (Form) -> Bool, IN(c, allresolvents(s, t)) \226\134\146 clause(c))
      #|  ((ps1 : (Form) -> Bool), (ps2 : (Form) -> Bool))
      #|  (ps2 : (Form) -> Bool)
      #|  (ps1 : (Form) -> Bool)
      #|  (c : (Form) -> Bool)
      #|  IMAGE((pss : ((Form) -> Bool, (Form) -> Bool)) => LET((i : (Num) -> Term) => LET_END(IMAGE(formsubst(i), UNION(DIFF((c1 : (Form) -> Bool), FST(pss)), DIFF((cl2' : (Form) -> Bool), SND(pss))))), mgu(UNION(FST(pss), {op_tilde_tilde((p : Form)) | IN(p, SND(pss))}))), {((ps1 : (Form) -> Bool), (ps2 : (Form) -> Bool)) | IN(ps1, {(ps1 : (Form) -> Bool) | SUBSET(ps1, c1)}) && IN(ps2, {(ps2 : (Form) -> Bool) | SUBSET(ps2, cl2')})})
      #|  clause((cl2' : (Form) -> Bool))
      #|  \226\136\128 c1 : (Form) -> Bool, \226\136\128 c2 : (Form) -> Bool, clause(c1) && clause(c2) \226\134\146 FINITE({(c : (Form) -> Bool) | isaresolvent(c, (c1, c2))})
      #|  (u : ((Form) -> Bool) -> Bool)
      #|  {(c : (Form) -> Bool) | isaresolvent(c, ((c1 : (Form) -> Bool), (c2 : (Form) -> Bool)))}
      #|  (c : (Form) -> Bool)
      #|  allresolvents((s : ((Form) -> Bool) -> Bool), (t : ((Form) -> Bool) -> Bool)) == UNIONS(IMAGE((cs : ((Form) -> Bool, (Form) -> Bool)) => {(c : (Form) -> Bool) | isaresolvent(c, cs)}, {((c1 : (Form) -> Bool), (c2 : (Form) -> Bool)) | IN(c1, s) && IN(c2, t)}))
      #|  \226\136\128 s : ((Form) -> Bool) -> Bool, \226\136\128 t : ((Form) -> Bool) -> Bool, FINITE(s) && FINITE(t) && (\226\136\128 c : (Form) -> Bool, IN(c, s) \226\134\146 clause(c)) && (\226\136\128 c : (Form) -> Bool, IN(c, t) \226\134\146 clause(c)) \226\134\146 FINITE(allresolvents(s, t))
      #|  (replace : ((Form) -> Bool, List[(Form) -> Bool]) -> List[(Form) -> Bool])((cl : (Form) -> Bool), NIL) == [cl] && replace(cl, CONS((c : (Form) -> Bool), (cls : List[(Form) -> Bool]))) == (if subsumes(cl, c) { CONS(cl, cls) } else { CONS(c, replace(cl, cls)) })
      #|  SUBSUMES(set_of_list(replace((cl : (Form) -> Bool), (t : List[(Form) -> Bool]))), set_of_list(CONS(cl, t)))
      #|  SUBSUMES(set_of_list(replace((cl : (Form) -> Bool), (t : List[(Form) -> Bool]))), set_of_list(CONS(cl, t)))
      #|  ((a : Bool) || (b : Bool) \226\134\146 (c : Bool)) == ((a \226\134\146 c) && (b \226\134\146 c))
      #|  \226\136\128 cl : (Form) -> Bool, \226\136\128 lis : List[(Form) -> Bool], (\226\136\128 c : (Form) -> Bool, MEM(c, lis) \226\134\146 clause(c)) && clause(cl) \226\134\146 (\226\136\128 c : (Form) -> Bool, MEM(c, replace(cl, lis)) \226\134\146 clause(c)) && SUBSUMES(set_of_list(replace(cl, lis)), set_of_list(CONS(cl, lis)))
      #|  (incorporate : ((Form) -> Bool, (Form) -> Bool, List[(Form) -> Bool]) -> List[(Form) -> Bool])((gcl : (Form) -> Bool), (cl : (Form) -> Bool), (current : List[(Form) -> Bool])) == (if tautologous(cl) || EX((c : (Form) -> Bool) => subsumes(c, cl), CONS(gcl, current)) { current } else { replace(cl, current) })
      #|  SUBSUMES(set_of_list(replace((cl : (Form) -> Bool), (current : List[(Form) -> Bool]))), set_of_list(CONS(cl, current)))
      #|  (current : List[(Form) -> Bool])
      #|  (cl : (Form) -> Bool)
      #|  set_of_list((t : List[(Form) -> Bool]))
      #|  {(h : (Form) -> Bool)}
      #|  (l : List[(Form) -> Bool])
      #|  CONS((gcl : (Form) -> Bool), (current : List[(Form) -> Bool]))
      #|  EX((c : (Form) -> Bool) => subsumes(c, (cl : (Form) -> Bool)), CONS((gcl : (Form) -> Bool), (current : List[(Form) -> Bool])))
      #|  set_of_list((current : List[(Form) -> Bool]))
      #|  EX((c : (Form) -> Bool) => subsumes(c, (cl : (Form) -> Bool)), CONS((gcl : (Form) -> Bool), (current : List[(Form) -> Bool])))
      #|  tautologous((cl : (Form) -> Bool))
      #|  \226\136\128 gcl : (Form) -> Bool, \226\136\128 cl : (Form) -> Bool, \226\136\128 current : List[(Form) -> Bool], (\226\136\128 c : (Form) -> Bool, MEM(c, current) \226\134\146 clause(c)) && clause(gcl) && clause(cl) \226\134\146 (\226\136\128 c : (Form) -> Bool, MEM(c, incorporate(gcl, cl, current)) \226\134\146 clause(c)) && SUBSUMES(set_of_list(incorporate(gcl, cl, current)), set_of_list(current)) && (tautologous(cl) || SUBSUMES(INSERT(gcl, set_of_list(incorporate(gcl, cl, current))), set_of_list(CONS(cl, current))))
      #|  (insert : (_, List[_]) -> List[_])((x : _), (l : List[_])) == (if MEM(x, l) { l } else { CONS(x, l) })
      #|  (step : ((List[(Form) -> Bool], List[(Form) -> Bool])) -> (List[(Form) -> Bool], List[(Form) -> Bool]))(((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool]))) == (if unused == NIL { (used, unused) } else { LET((new : List[(Form) -> Bool]) => LET_END((insert(HD(unused), used), ITLIST(incorporate(HD(unused)), new, TL(unused)))), resolvents(HD(unused), CONS(HD(unused), used))) })
      #|  step(((used : List[(Form) -> Bool]), NIL)) == (used, NIL) && step((used, CONS((cl : (Form) -> Bool), (cls : List[(Form) -> Bool])))) == LET((new : List[(Form) -> Bool]) => LET_END((insert(cl, used), ITLIST(incorporate(cl), new, cls))), resolvents(cl, CONS(cl, used)))
      #|  (given : (Num, (List[(Form) -> Bool], List[(Form) -> Bool])) -> (List[(Form) -> Bool], List[(Form) -> Bool]))(0, (p : (List[(Form) -> Bool], List[(Form) -> Bool]))) == p && given(SUC((n : Num)), p) == step(given(n, p))
      #|  (Used : ((List[(Form) -> Bool], List[(Form) -> Bool]), Num, (Form) -> Bool) -> Bool)((init : (List[(Form) -> Bool], List[(Form) -> Bool])), (n : Num)) == set_of_list(FST(given(n, init)))
      #|  (Unused : ((List[(Form) -> Bool], List[(Form) -> Bool]), Num, (Form) -> Bool) -> Bool)((init : (List[(Form) -> Bool], List[(Form) -> Bool])), (n : Num)) == set_of_list(SND(given(n, init)))
      #|  (Sub : ((List[(Form) -> Bool], List[(Form) -> Bool]), Num, (Form) -> Bool) -> Bool)((init : (List[(Form) -> Bool], List[(Form) -> Bool])), 0) == {} && Sub(init, SUC((n : Num))) == (if SND(given(n, init)) == NIL { Sub(init, n) } else { INSERT(HD(SND(given(n, init))), Sub(init, n)) })
      #|  \226\136\128 i : (Num) -> Term, \226\136\128 cl : (Form) -> Bool, tautologous(cl) \226\134\146 tautologous(IMAGE(formsubst(i), cl))
      #|  subsumes((cl : (Form) -> Bool), (cl' : (Form) -> Bool)) && !tautologous(cl') \226\134\146 !tautologous(cl)
      #|  (\226\136\128 c : (Form) -> Bool, IN(c, (B : ((Form) -> Bool) -> Bool)) \226\134\146 clause(c)) && (\226\136\128 c : (Form) -> Bool, IN(c, (C : ((Form) -> Bool) -> Bool)) \226\134\146 clause(c)) \226\134\146 SUBSUMES(UNION(allntresolvents(B, UNION((A : ((Form) -> Bool) -> Bool), B)), allntresolvents(C, UNION(A, UNION(B, C)))), allntresolvents(UNION(B, C), UNION(A, UNION(B, C))))
      #|  allntresolvents(UNION((A : ((Form) -> Bool) -> Bool), (B : ((Form) -> Bool) -> Bool)), (C : ((Form) -> Bool) -> Bool)) == UNION(allntresolvents(A, C), allntresolvents(B, C)) && allntresolvents(A, UNION(B, C)) == UNION(allntresolvents(A, B), allntresolvents(A, C))
      #|  \226\136\128 x : _, \226\136\128 s : List[_], set_of_list(insert(x, s)) == INSERT(x, set_of_list(s))
      #|  \226\136\128 P : (_) -> Bool, \226\136\128 l : List[_], set_of_list(FILTER(P, l)) == {(x : _) | IN(x, set_of_list(l)) && P(x)}
      #|  (ppp : (List[(Form) -> Bool], List[(Form) -> Bool]))
      #|  (ppp : (List[(Form) -> Bool], List[(Form) -> Bool])) == given((n : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])))
      #|  \226\136\128 used : List[(Form) -> Bool], \226\136\128 unused : List[(Form) -> Bool], \226\136\128 n : Num, Used((used, unused), n) == UNION(set_of_list(used), Sub((used, unused), n))
      #|  INSERT((x : _), (s : (_) -> Bool)) == UNION(s, {x})
      #|  UNION(INSERT((x : _), (s : (_) -> Bool)), (t : (_) -> Bool)) == UNION(UNION(s, UNION(t, {x})), UNION(t, {x}))
      #|  UNION((s : (_) -> Bool), (t : (_) -> Bool)) == UNION(UNION(s, t), t)
      #|  UNION((s : (_) -> Bool), {(x : _)}) == UNION(INSERT(x, s), {x})
      #|  UNION(INSERT((h : _), (s : (_) -> Bool)), (t : (_) -> Bool)) == UNION(UNION(s, t), {h})
      #|  UNION(set_of_list(CONS((h : (Form) -> Bool), ITLIST(incorporate((cl : (Form) -> Bool)), (t : List[(Form) -> Bool]), (cls : List[(Form) -> Bool])))), {cl})
      #|  ITLIST(incorporate((cl : (Form) -> Bool)), (t : List[(Form) -> Bool]), (cls : List[(Form) -> Bool]))
      #|  (h : (Form) -> Bool)
      #|  (cl : (Form) -> Bool)
      #|  UNION(set_of_list(ITLIST(incorporate((cl : (Form) -> Bool)), (t : List[(Form) -> Bool]), (cls : List[(Form) -> Bool]))), {cl})
      #|  ITLIST(incorporate((cl : (Form) -> Bool)), (t : List[(Form) -> Bool]), (cls : List[(Form) -> Bool]))
      #|  (h : (Form) -> Bool)
      #|  (cl : (Form) -> Bool)
      #|  tautologous((h : (Form) -> Bool))
      #|  \226\136\128 c : (Form) -> Bool, IN(c, set_of_list(CONS((cl : (Form) -> Bool), (cls : List[(Form) -> Bool])))) \226\134\146 clause(c)
      #|  (added : List[(Form) -> Bool])
      #|  (new : List[(Form) -> Bool])
      #|  ((b : Bool) \226\134\146 (a : Bool) && (c : Bool)) \226\134\146 a \226\134\146 b \226\134\146 c
      #|  \226\136\128 c : (Form) -> Bool, IN(c, set_of_list(ITLIST(incorporate((cl : (Form) -> Bool)), (new : List[(Form) -> Bool]), (cls : List[(Form) -> Bool])))) \226\134\146 clause(c)
      #|  \226\136\128 c : (Form) -> Bool, MEM(c, (new : List[(Form) -> Bool])) \226\134\146 clause(c)
      #|  set_of_list(list_of_set(allresolvents({(cl : (Form) -> Bool)}, set_of_list(CONS(cl, (used0 : List[(Form) -> Bool])))))) == allresolvents({cl}, set_of_list(CONS(cl, used0)))
      #|  allntresolvents({(cl : (Form) -> Bool)}, UNION(set_of_list((used0 : List[(Form) -> Bool])), {cl})) == set_of_list(FILTER((c : (Form) -> Bool) => !tautologous(c), (new : List[(Form) -> Bool])))
      #|  UNION(set_of_list((used : List[(Form) -> Bool])), (sub0 : ((Form) -> Bool) -> Bool)) == set_of_list((used0 : List[(Form) -> Bool]))
      #|  set_of_list(ITLIST(incorporate((cl : (Form) -> Bool)), (t : List[(Form) -> Bool]), (cls : List[(Form) -> Bool])))
      #|  ITLIST(incorporate((cl : (Form) -> Bool)), (t : List[(Form) -> Bool]), (cls : List[(Form) -> Bool]))
      #|  (h : (Form) -> Bool)
      #|  (cl : (Form) -> Bool)
      #|  \226\136\128 c : (Form) -> Bool, IN(c, set_of_list(CONS((cl : (Form) -> Bool), (cls : List[(Form) -> Bool])))) \226\134\146 clause(c)
      #|  (added : List[(Form) -> Bool])
      #|  (new : List[(Form) -> Bool])
      #|  ((b : Bool) \226\134\146 (a : Bool) && (c : Bool)) \226\134\146 a \226\134\146 b \226\134\146 c
      #|  \226\136\128 c : (Form) -> Bool, IN(c, set_of_list(ITLIST(incorporate((cl : (Form) -> Bool)), (new : List[(Form) -> Bool]), (cls : List[(Form) -> Bool])))) \226\134\146 clause(c)
      #|  \226\136\128 c : (Form) -> Bool, MEM(c, (new : List[(Form) -> Bool])) \226\134\146 clause(c)
      #|  UNION((sub0 : ((Form) -> Bool) -> Bool), set_of_list(CONS((cl : (Form) -> Bool), (cls : List[(Form) -> Bool]))))
      #|  UNION(allntresolvents((sub0 : ((Form) -> Bool) -> Bool), UNION(set_of_list((used : List[(Form) -> Bool])), sub0)), allntresolvents({(cl : (Form) -> Bool)}, UNION(set_of_list(used), UNION(sub0, {cl}))))
      #|  \226\136\128 c : (Form) -> Bool, IN(c, set_of_list(CONS((cl : (Form) -> Bool), (cls : List[(Form) -> Bool])))) \226\134\146 clause(c)
      #|  (more : List[(Form) -> Bool])
      #|  (new : List[(Form) -> Bool])
      #|  \226\136\128 c : (Form) -> Bool, MEM(c, (new : List[(Form) -> Bool])) \226\134\146 clause(c)
      #|  (a : Bool) && (a \226\134\146 (b : Bool)) \226\134\146 a && b
      #|  \226\136\128 c : (Form) -> Bool, MEM(c, list_of_set(allresolvents({(cl : (Form) -> Bool)}, INSERT(cl, set_of_list((used0 : List[(Form) -> Bool])))))) == IN(c, allresolvents({cl}, INSERT(cl, set_of_list(used0))))
      #|  \226\136\128 c : (Form) -> Bool, MEM(c, (new : List[(Form) -> Bool])) \226\134\146 clause(c)
      #|  (b : Bool) && (a : Bool) && (c : Bool) \226\134\146 a && b && c
      #|  \226\136\128 c : (Form) -> Bool, IN(c, set_of_list(CONS((cl : (Form) -> Bool), (cls : List[(Form) -> Bool])))) \226\134\146 clause(c)
      #|  clause((cl : (Form) -> Bool))
      #|  (cls : List[(Form) -> Bool])
      #|  (cl : (Form) -> Bool)
      #|  (unused0 : List[(Form) -> Bool])
      #|  (sub0 : ((Form) -> Bool) -> Bool) == Sub(((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])), (n : Num))
      #|  (unused0 : List[(Form) -> Bool]) == SND((ppp : (List[(Form) -> Bool], List[(Form) -> Bool])))
      #|  (used0 : List[(Form) -> Bool]) == FST((ppp : (List[(Form) -> Bool], List[(Form) -> Bool])))
      #|  (ppp : (List[(Form) -> Bool], List[(Form) -> Bool]))
      #|  (ppp : (List[(Form) -> Bool], List[(Form) -> Bool])) == given((n : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])))
      #|  allntresolvents({}, set_of_list((used : List[(Form) -> Bool])))
      #|  allresolvents({}, set_of_list((used : List[(Form) -> Bool]))) == {}
      #|  allresolvents({}, Used(((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])), 0))
      #|  \226\136\128 used : List[(Form) -> Bool], \226\136\128 unused : List[(Form) -> Bool], (\226\136\128 c : (Form) -> Bool, MEM(c, used) \226\134\146 clause(c)) && (\226\136\128 c : (Form) -> Bool, MEM(c, unused) \226\134\146 clause(c)) \226\134\146 (\226\136\128 n : Num, (\226\136\128 c : (Form) -> Bool, IN(c, Used((used, unused), n)) \226\134\146 clause(c)) && (\226\136\128 c : (Form) -> Bool, IN(c, Unused((used, unused), n)) \226\134\146 clause(c)) && (\226\136\128 c : (Form) -> Bool, IN(c, Sub((used, unused), n)) \226\134\146 clause(c)) && SUBSUMES(UNION(Sub((used, unused), n), Unused((used, unused), n)), allntresolvents(Sub((used, unused), n), UNION(set_of_list(used), Sub((used, unused), n)))))
      #|  (d : Num)
      #|  (d : Num)
      #|  (d : Num)
      #|  \226\136\128 init : (List[(Form) -> Bool], List[(Form) -> Bool]), \226\136\128 m : Num, \226\136\128 n : Num, m <= n \226\134\146 SUBSET(Sub(init, m), Sub(init, n))
      #|  \226\136\128 init : (List[(Form) -> Bool], List[(Form) -> Bool]), \226\136\128 m : Num, \226\136\128 n : Num, m <= n \226\134\146 SUBSUMES(Sub(init, n), Sub(init, m))
      #|  \226\136\128 cl : (Form) -> Bool, \226\136\128 current : List[(Form) -> Bool], LENGTH(current) <= LENGTH(replace(cl, current))
      #|  \226\136\128 gcl : (Form) -> Bool, \226\136\128 cl : (Form) -> Bool, \226\136\128 current : List[(Form) -> Bool], LENGTH(current) <= LENGTH(incorporate(gcl, cl, current))
      #|  (k : List[(Form) -> Bool])
      #|  resolvents(HD(CONS((h : (Form) -> Bool), (t : List[(Form) -> Bool]))), CONS(HD(CONS(h, t)), FST(given((m : Num) + (n : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool]))))))
      #|  (x : Num) <= (y : Num) \226\134\146 SUC(x) + (n : Num) <= SUC(y + n)
      #|  (l : List[(Form) -> Bool])
      #|  SND(given((m : Num) + (n : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool]))))
      #|  !(SND(given((m : Num) + (n : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])))) == NIL)
      #|  LENGTH(SND(given((m : Num) + (n : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool]))))) + n
      #|  (m : Num) <= (n : Num) \226\134\146 m <= SUC(n)
      #|  given((m : Num) + (n : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])))
      #|  (unused : List[(Form) -> Bool])
      #|  (used : List[(Form) -> Bool])
      #|  \226\136\128 init : (List[(Form) -> Bool], List[(Form) -> Bool]), \226\136\128 m : Num, \226\136\128 n : Num, LENGTH(SND(given(m, init))) <= LENGTH(SND(given(m + n, init))) + n
      #|  given((m : Num) + (n : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])))
      #|  \226\136\128 used : List[(Form) -> Bool], \226\136\128 unused : List[(Form) -> Bool], \226\136\128 m : Num, \226\136\128 n : Num, SND(given(m, (used, unused))) == NIL \226\134\146 SND(given(m + n, (used, unused))) == NIL
      #|  \226\136\128 cl : (Form) -> Bool, \226\136\128 current : List[(Form) -> Bool], \226\136\128 n : Num, n < LENGTH(current) \226\134\146 subsumes(EL(n, replace(cl, current)), EL(n, current))
      #|  \226\136\128 gcl : (Form) -> Bool, \226\136\128 cl : (Form) -> Bool, \226\136\128 current : List[(Form) -> Bool], \226\136\128 n : Num, n < LENGTH(current) \226\134\146 subsumes(EL(n, incorporate(gcl, cl, current)), EL(n, current))
      #|  \226\136\128 cl : (Form) -> Bool, \226\136\128 current : List[(Form) -> Bool], (\226\136\128 c : (Form) -> Bool, MEM(c, current) \226\134\146 clause(c)) && clause(cl) \226\134\146 (\226\136\128 c : (Form) -> Bool, MEM(c, replace(cl, current)) \226\134\146 clause(c))
      #|  (\226\136\128 c : (Form) -> Bool, MEM(c, (current : List[(Form) -> Bool])) \226\134\146 clause(c)) && clause((cl : (Form) -> Bool)) \226\134\146 (\226\136\128 c : (Form) -> Bool, MEM(c, incorporate((gcl : (Form) -> Bool), cl, current)) \226\134\146 clause(c))
      #|  (\226\136\128 c : (Form) -> Bool, MEM(c, (current : List[(Form) -> Bool])) \226\134\146 clause(c)) && clause((cl : (Form) -> Bool)) && (p : Num) < LENGTH(current) \226\134\146 clause(EL(p, incorporate((gcl : (Form) -> Bool), cl, current)))
      #|  \226\136\128 current : List[(Form) -> Bool], \226\136\128 gcl : (Form) -> Bool, \226\136\128 new : List[(Form) -> Bool], (\226\136\128 c : (Form) -> Bool, MEM(c, current) \226\134\146 clause(c)) && (\226\136\128 c : (Form) -> Bool, MEM(c, new) \226\134\146 clause(c)) \226\134\146 (\226\136\128 c : (Form) -> Bool, MEM(c, ITLIST(incorporate(gcl), new, current)) \226\134\146 clause(c))
      #|  \226\136\128 gcl : (Form) -> Bool, \226\136\128 current : List[(Form) -> Bool], \226\136\128 lis : List[(Form) -> Bool], LENGTH(current) <= LENGTH(ITLIST(incorporate(gcl), lis, current))
      #|  (k : List[(Form) -> Bool])
      #|  (t' : List[(Form) -> Bool])
      #|  (p : Num) < LENGTH((t : List[(Form) -> Bool]))
      #|  ((a : Bool) && (b : Bool) && (c : Bool) \226\134\146 (d : Bool)) == (a && b \226\134\146 c \226\134\146 d)
      #|  (p : Num)
      #|  (p : Num)
      #|  (new : List[(Form) -> Bool])
      #|  (new : List[(Form) -> Bool])
      #|  (p : Num)
      #|  (n : Num) + (k : Num)
      #|  \226\136\128 c : (Form) -> Bool, MEM(c, (new : List[(Form) -> Bool])) \226\134\146 clause(c)
      #|  (l : List[(Form) -> Bool])
      #|  SND(given((m : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool]))))
      #|  !(SND(given((m : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])))) == NIL)
      #|  (l : List[(Form) -> Bool])
      #|  SND(given((m : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool]))))
      #|  !(SND(given((m : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])))) == NIL)
      #|  IN((gcl : (Form) -> Bool), Unused(((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])), (m : Num)))
      #|  clause((gcl : (Form) -> Bool))
      #|  \226\136\128 c : (Form) -> Bool, MEM(c, list_of_set(allresolvents({(gcl : (Form) -> Bool)}, INSERT(gcl, Used(((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])), (m : Num)))))) == IN(c, allresolvents({gcl}, INSERT(gcl, Used((used, unused), m))))
      #|  (gcl : (Form) -> Bool) == HD(SND(given((m : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])))))
      #|  \226\136\128 c : (Form) -> Bool, MEM(c, (new : List[(Form) -> Bool])) \226\134\146 clause(c)
      #|  \226\136\128 c : (Form) -> Bool, MEM(c, SND(given((m : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool]))))) \226\134\146 clause(c)
      #|  SUC((n : Num) + (k : Num)) < LENGTH(SND(given((m : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])))))
      #|  SUC((n : Num) + (k : Num)) < LENGTH(SND(given((m : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])))))
      #|  given((m : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])))
      #|  SUC((n : Num) + (k : Num)) < LENGTH(SND(given((m : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])))))
      #|  SUC((k : Num))
      #|  (m : Num)
      #|  ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool]))
      #|  IN(EL((n : Num), SND(given(SUC((m : Num) + (k : Num)), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool]))))), Unused((used, unused), SUC(m + k)))
      #|  ((a : Bool) && (b : Bool) && (c : Bool) \226\134\146 (d : Bool)) == (a && c \226\134\146 b \226\134\146 d)
      #|  SUC((x : Num)) < (lm : Num) \226\134\146 lm <= (lm1 : Num) + 1 \226\134\146 x < lm1
      #|  1
      #|  (m : Num)
      #|  ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool]))
      #|  (n : Num)
      #|  SUC((m : Num))
      #|  \226\136\128 used : List[(Form) -> Bool], \226\136\128 unused : List[(Form) -> Bool], (\226\136\128 c : (Form) -> Bool, MEM(c, used) \226\134\146 clause(c)) && (\226\136\128 c : (Form) -> Bool, MEM(c, unused) \226\134\146 clause(c)) \226\134\146 (\226\136\128 k : Num, \226\136\128 m : Num, \226\136\128 n : Num, n + k < LENGTH(SND(given(m, (used, unused)))) \226\134\146 subsumes(EL(n, SND(given(m + k, (used, unused)))), EL(n + k, SND(given(m, (used, unused))))))
      #|  INSERT((x : _), (s : (_) -> Bool)) == UNION({x}, s)
      #|  !(LENGTH(SND(given((m : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool]))))) <= (n : Num))
      #|  (unused : List[(Form) -> Bool])
      #|  (used : List[(Form) -> Bool])
      #|  (n : Num) == 0 + n
      #|  subsumes(HD(SND(given((m : Num) + (n : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool]))))), EL(n, SND(given(m, (used, unused)))))
      #|  SND(given((m : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool]))))
      #|  (n : Num)
      #|  (x : (Form) -> Bool)
      #|  (x : (Form) -> Bool)
      #|  set_of_list(FIRSTN(SUC((n : Num)), SND(given((m : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool]))))))
      #|  (l : List[(Form) -> Bool])
      #|  SND(given((m : Num) + (n : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool]))))
      #|  !(SND(given((m : Num) + (n : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])))) == NIL)
      #|  IN(HD(SND(given((m : Num) + (n : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool]))))), Unused((used, unused), m + n))
      #|  (c : (Form) -> Bool)
      #|  UNION(set_of_list(FIRSTN((n : Num), SND(given((m : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])))))), {EL(n, SND(given(m, (used, unused))))})
      #|  set_of_list(FIRSTN((n : Num), SND(given((m : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool]))))))
      #|  LENGTH(SND(given((m : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool]))))) <= (n : Num)
      #|  !(SND(given((m : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])))) == NIL)
      #|  UNION({HD(SND(given((m : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])))))}, set_of_list(FIRSTN((n : Num), TL(SND(given(m, (used, unused))))))) == set_of_list(FIRSTN(SUC(n), SND(given(m, (used, unused)))))
      #|  UNION((s : (_) -> Bool), UNION((t : (_) -> Bool), (u : (_) -> Bool))) == UNION(t, UNION(u, s))
      #|  (l : List[(Form) -> Bool])
      #|  SND(given((m : Num) + (n : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool]))))
      #|  !(SND(given((m : Num) + (n : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])))) == NIL)
      #|  IN(HD(SND(given((m : Num) + (n : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool]))))), Unused((used, unused), m + n))
      #|  INSERT(HD(SND(given((m : Num) + (n : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool]))))), UNION(Sub((used, unused), m), set_of_list(FIRSTN(n, SND(given(m, (used, unused)))))))
      #|  LENGTH(SND(given((m : Num) + (n : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool]))))) + n
      #|  LENGTH(SND(given((m : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool]))))) <= (n : Num)
      #|  FIRSTN(SUC((n : Num)), SND(given((m : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool]))))) == FIRSTN(n, SND(given(m, (used, unused))))
      #|  \226\136\128 m : Num, \226\136\128 n : Num, SUBSUMES(Sub(((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])), m + n), UNION(Sub((used, unused), m), set_of_list(FIRSTN(n, SND(given(m, (used, unused)))))))
      #|  (\226\136\128 c : (Form) -> Bool, MEM(c, (used : List[(Form) -> Bool])) \226\134\146 clause(c)) && (\226\136\128 c : (Form) -> Bool, MEM(c, (unused : List[(Form) -> Bool])) \226\134\146 clause(c)) \226\134\146 (\226\136\128 n : Num, SUBSUMES(Sub((used, unused), n + LENGTH(SND(given(n, (used, unused))))), UNION(Sub((used, unused), n), Unused((used, unused), n))))
      #|  (x : Num) <= (n : Num) \226\134\146 x <= SUC(n)
      #|  (break_ : ((List[(Form) -> Bool], List[(Form) -> Bool]), Num) -> Num)((init : (List[(Form) -> Bool], List[(Form) -> Bool])), 0) == LENGTH(SND(given(0, init))) && break_(init, SUC((n : Num))) == break_(init, n) + LENGTH(SND(given(break_(init, n), init)))
      #|  (level : ((List[(Form) -> Bool], List[(Form) -> Bool]), Num, (Form) -> Bool) -> Bool)((init : (List[(Form) -> Bool], List[(Form) -> Bool])), (n : Num)) == Sub(init, break_(init, n))
      #|  0
      #|  \226\136\128 used : List[(Form) -> Bool], \226\136\128 unused : List[(Form) -> Bool], (\226\136\128 c : (Form) -> Bool, MEM(c, used) \226\134\146 clause(c)) && (\226\136\128 c : (Form) -> Bool, MEM(c, unused) \226\134\146 clause(c)) \226\134\146 SUBSUMES(level((used, unused), 0), set_of_list(unused))
      #|  UNION(Sub(((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])), break_((used, unused), (n : Num))), Unused((used, unused), break_((used, unused), n)))
      #|  \226\136\128 used : List[(Form) -> Bool], \226\136\128 unused : List[(Form) -> Bool], (\226\136\128 c : (Form) -> Bool, MEM(c, used) \226\134\146 clause(c)) && (\226\136\128 c : (Form) -> Bool, MEM(c, unused) \226\134\146 clause(c)) \226\134\146 (\226\136\128 n : Num, SUBSUMES(level((used, unused), SUC(n)), allntresolvents(level((used, unused), n), UNION(set_of_list(used), level((used, unused), n)))))
      #|  \226\136\128 used : List[(Form) -> Bool], \226\136\128 unused : List[(Form) -> Bool], (\226\136\128 c : (Form) -> Bool, MEM(c, used) \226\134\146 clause(c)) && (\226\136\128 c : (Form) -> Bool, MEM(c, unused) \226\134\146 clause(c)) \226\134\146 (\226\136\128 n : Num, \226\136\128 c : (Form) -> Bool, IN(c, level((used, unused), n)) \226\134\146 clause(c))
      #|  \226\136\128 init : (List[(Form) -> Bool], List[(Form) -> Bool]), \226\136\128 m : Num, \226\136\128 d : Num, break_(init, m) <= break_(init, m + d)
      #|  \226\136\128 init : (List[(Form) -> Bool], List[(Form) -> Bool]), \226\136\128 m : Num, \226\136\128 n : Num, m <= n \226\134\146 break_(init, m) <= break_(init, n)
      #|  \226\136\128 used : List[(Form) -> Bool], \226\136\128 unused : List[(Form) -> Bool], (\226\136\128 c : (Form) -> Bool, MEM(c, used) \226\134\146 clause(c)) && (\226\136\128 c : (Form) -> Bool, MEM(c, unused) \226\134\146 clause(c)) \226\134\146 (\226\136\128 m : Num, \226\136\128 n : Num, m <= n \226\134\146 SUBSET(level((used, unused), m), level((used, unused), n)))
      #|  \226\136\128 used : List[(Form) -> Bool], \226\136\128 unused : List[(Form) -> Bool], (\226\136\128 c : (Form) -> Bool, MEM(c, used) \226\134\146 clause(c)) && (\226\136\128 c : (Form) -> Bool, MEM(c, unused) \226\134\146 clause(c)) \226\134\146 (\226\136\128 m : Num, \226\136\128 n : Num, m <= n \226\134\146 SUBSUMES(level((used, unused), n), level((used, unused), m)))
      #|  clause((p : (Form) -> Bool)) && (\226\136\128 q : Form, qfree(q) \226\134\146 (f : (Form) -> _)(q) == (g : (Form) -> _)(q)) \226\134\146 IMAGE(f, p) == IMAGE(g, p)
      #|  Atom((p : Num), [(t : Term)])
      #|  (t : Term)
      #|  (\226\136\128 p : Form, qfree(p) \226\134\146 formsubst((i : (Num) -> Term), p) == formsubst((j : (Num) -> Term), p)) == (termsubst(i) == termsubst(j))
      #|  SUBSET((a : (_) -> Bool), (a' : (_) -> Bool)) && SUBSET((b : (_) -> Bool), (b' : (_) -> Bool)) \226\134\146 SUBSET(UNION(a, b), UNION(a', b'))
      #|  (w : Form)
      #|  (w : Form)
      #|  qfree((w : Form))
      #|  formsubst((ri : (Num) -> Term), (w : Form))
      #|  (b : Bool) && ((c : Bool) \226\134\146 (a : Bool)) \226\134\146 !a \226\134\146 b && !c
      #|  (w : Form)
      #|  (w : Form)
      #|  qfree((w : Form))
      #|  formsubst((si' : (Num) -> Term), formsubst((si : (Num) -> Term), (w : Form))) == formsubst(V, w)
      #|  (w : Form)
      #|  (v : Form)
      #|  (u : Form)
      #|  (\226\136\128 q : Form, qfree(q) \226\134\146 formsubst(o(termsubst((i : (Num) -> Term)), o(termsubst((ri : (Num) -> Term)), (si' : (Num) -> Term))), q) == o(formsubst(i), o(formsubst(ri), formsubst(si')), q)) && (\226\136\128 q : Form, IN(q, DIFF((q'' : (Form) -> Bool), (q1'' : (Form) -> Bool))) \226\134\146 qfree(q))
      #|  IMAGE(formsubst(o(termsubst((i : (Num) -> Term)), o(termsubst((ri : (Num) -> Term)), (si' : (Num) -> Term)))), DIFF((q'' : (Form) -> Bool), (q1'' : (Form) -> Bool))) == IMAGE(o(formsubst(i), o(formsubst(ri), formsubst(si'))), DIFF(q'', q1''))
      #|  IN((z : Num), FVS((q'' : (Form) -> Bool)))
      #|  (z : Num)
      #|  (x : Form)
      #|  \226\136\128 x : Form, IN(x, (q'' : (Form) -> Bool)) \226\134\146 formsubst((i' : (Num) -> Term), x) == formsubst(o(termsubst((i : (Num) -> Term)), o(termsubst((ri : (Num) -> Term)), (si' : (Num) -> Term))), x)
      #|  IMAGE(formsubst((i' : (Num) -> Term)), DIFF((q'' : (Form) -> Bool), (q1'' : (Form) -> Bool))) == IMAGE(formsubst(o(termsubst((i : (Num) -> Term)), o(termsubst((ri : (Num) -> Term)), (si' : (Num) -> Term)))), DIFF(q'', q1''))
      #|  SUBSET(IMAGE(formsubst((j : (Num) -> Term)), (p' : (Form) -> Bool)), (p : (Form) -> Bool))
      #|  IMAGE(formsubst(o(termsubst((i : (Num) -> Term)), (j : (Num) -> Term))), DIFF((p' : (Form) -> Bool), (p1' : (Form) -> Bool))) == IMAGE(o(formsubst(i), formsubst(j)), DIFF(p', p1'))
      #|  (b : Bool) \226\134\146 !((a : Bool) && b) \226\134\146 !a
      #|  (z : Num)
      #|  INTER(FVS((q'' : (Form) -> Bool)), FVS((p' : (Form) -> Bool))) == {}
      #|  !IN((z : Num), FVS((q'' : (Form) -> Bool)))
      #|  (z : Num)
      #|  (x : Form)
      #|  \226\136\128 x : Form, IN(x, (p' : (Form) -> Bool)) \226\134\146 formsubst((i' : (Num) -> Term), x) == formsubst(o(termsubst((i : (Num) -> Term)), (j : (Num) -> Term)), x)
      #|  IMAGE(formsubst((i' : (Num) -> Term)), DIFF((p' : (Form) -> Bool), (p1' : (Form) -> Bool))) == IMAGE(formsubst(o(termsubst((i : (Num) -> Term)), (j : (Num) -> Term))), DIFF(p', p1'))
      #|  \226\136\128 x : Form, IN(x, UNION(DIFF((p' : (Form) -> Bool), (p1' : (Form) -> Bool)), DIFF((q'' : (Form) -> Bool), (q1'' : (Form) -> Bool)))) \226\134\146 qfree(x)
      #|  (i' : (Num) -> Term)
      #|  IMAGE(formsubst((i' : (Num) -> Term)), UNION(DIFF((p' : (Form) -> Bool), (p1' : (Form) -> Bool)), DIFF((q'' : (Form) -> Bool), (q1'' : (Form) -> Bool))))
      #|  (i' : (Num) -> Term)
      #|  (i' : (Num) -> Term)
      #|  !((q1' : (Form) -> Bool) == {})
      #|  (q1'' : (Form) -> Bool)
      #|  (p1' : (Form) -> Bool)
      #|  IMAGE(formsubst((k : (Num) -> Term)), UNION(DIFF((p' : (Form) -> Bool), (p1' : (Form) -> Bool)), DIFF((q'' : (Form) -> Bool), (q1'' : (Form) -> Bool))))
      #|  (k : (Num) -> Term) == mgu(UNION((p1' : (Form) -> Bool), {op_tilde_tilde((p : Form)) | IN(p, (q1'' : (Form) -> Bool))}))
      #|  SUBSET((p1' : (Form) -> Bool), (p' : (Form) -> Bool))
      #|  {op_tilde_tilde((p : Form)) | IN(p, (q1'' : (Form) -> Bool))} == IMAGE(op_tilde_tilde, q1'')
      #|  (i' : (Num) -> Term)
      #|  UNION((p1' : (Form) -> Bool), {op_tilde_tilde((p : Form)) | IN(p, (q1'' : (Form) -> Bool))})
      #|  (x : Form)
      #|  (x : Form)
      #|  qfree((x : Form))
      #|  formsubst((ri' : (Num) -> Term), formsubst((ri : (Num) -> Term), (x : Form))) == formsubst(V, x)
      #|  (x : Form)
      #|  IN((u : Form), (q' : (Form) -> Bool))
      #|  formsubst((ri' : (Num) -> Term), (u : Form))
      #|  IN(formsubst((si : (Num) -> Term), formsubst((ri' : (Num) -> Term), (u : Form))), (q'' : (Form) -> Bool))
      #|  IN((z : Num), FVS((q'' : (Form) -> Bool)))
      #|  (z : Num)
      #|  (u : Form)
      #|  (u : Form)
      #|  qfree((u : Form))
      #|  formsubst(o(termsubst((i : (Num) -> Term)), o(termsubst((ri : (Num) -> Term)), (si' : (Num) -> Term))), formsubst((si : (Num) -> Term), formsubst((ri' : (Num) -> Term), (u : Form))))
      #|  qfree((u : Form))
      #|  formsubst((i : (Num) -> Term), op_tilde_tilde((u : Form))) == (P : Form)
      #|  (u : Form)
      #|  (y : Form)
      #|  (x : Form)
      #|  (b : Bool) \226\134\146 !((a : Bool) && b) \226\134\146 !a
      #|  (z : Num)
      #|  INTER(FVS((q'' : (Form) -> Bool)), FVS((p' : (Form) -> Bool))) == {}
      #|  !IN((z : Num), FVS((q'' : (Form) -> Bool)))
      #|  (z : Num)
      #|  qfree((x : Form))
      #|  formsubst(o(termsubst((i : (Num) -> Term)), (j : (Num) -> Term)), (x : Form))
      #|  (x : Form)
      #|  ((a : Bool) \226\134\146 (a' : Bool)) && ((b : Bool) \226\134\146 (b' : Bool)) \226\134\146 a && b \226\134\146 a' && b'
      #|  ((a : Bool) || (b : Bool) \226\134\146 (c : Bool)) == ((a \226\134\146 c) && (b \226\134\146 c))
      #|  (P : Form)
      #|  {op_tilde_tilde((p : Form)) | IN(p, (q1' : (Form) -> Bool))} == IMAGE(op_tilde_tilde, q1')
      #|  UNION((p1 : (Form) -> Bool), {op_tilde_tilde((p : Form)) | IN(p, (q1' : (Form) -> Bool))})
      #|  ((x : Num) => if IN(x, FVS((q'' : (Form) -> Bool))) { termsubst((i : (Num) -> Term), termsubst((ri : (Num) -> Term), (si' : (Num) -> Term)(x))) } else { termsubst(i, (j : (Num) -> Term)(x)) }) == (i' : (Num) -> Term)
      #|  Unifies((i' : (Num) -> Term), UNION((p1' : (Form) -> Bool), {op_tilde_tilde((p : Form)) | IN(p, (q1'' : (Form) -> Bool))}))
      #|  (i' : (Num) -> Term) == ((x : Num) => if IN(x, FVS((q'' : (Form) -> Bool))) { termsubst((i : (Num) -> Term), termsubst((ri : (Num) -> Term), (si' : (Num) -> Term)(x))) } else { termsubst(i, (j : (Num) -> Term)(x)) })
      #|  o(formsubst((si : (Num) -> Term)), formsubst((ri' : (Num) -> Term)))
      #|  SUBSET((q1' : (Form) -> Bool), (q' : (Form) -> Bool))
      #|  SUBSET((q1'' : (Form) -> Bool), (q'' : (Form) -> Bool))
      #|  (q1'' : (Form) -> Bool) == IMAGE(o(formsubst((si : (Num) -> Term)), formsubst((ri' : (Num) -> Term))), (q1' : (Form) -> Bool))
      #|  (si' : (Num) -> Term)
      #|  FVS((p' : (Form) -> Bool))
      #|  (q : (Form) -> Bool)
      #|  (ri' : (Num) -> Term)
      #|  FVS((p : (Form) -> Bool))
      #|  (q : (Form) -> Bool)
      #|  (q'' : (Form) -> Bool) == IMAGE(formsubst((si : (Num) -> Term)), (q : (Form) -> Bool))
      #|  (si : (Num) -> Term) == rename((q : (Form) -> Bool), FVS((p' : (Form) -> Bool)))
      #|  !(INTER(IMAGE(formsubst((j : (Num) -> Term)), (p' : (Form) -> Bool)), (p1 : (Form) -> Bool)) == {})
      #|  SUBSET(IMAGE(formsubst((j : (Num) -> Term)), (p' : (Form) -> Bool)), (p : (Form) -> Bool))
      #|  !((p1 : (Form) -> Bool) == {})
      #|  SUBSET(IMAGE(formsubst((j : (Num) -> Term)), (p1' : (Form) -> Bool)), (p1 : (Form) -> Bool)) && !(p1' == {})
      #|  (p1' : (Form) -> Bool) == {(x : Form) | IN(x, (p' : (Form) -> Bool)) && IN(formsubst((j : (Num) -> Term), x), (p1 : (Form) -> Bool))}
      #|  INTER(IMAGE(formsubst((j : (Num) -> Term)), (p' : (Form) -> Bool)), (p1 : (Form) -> Bool)) == {}
      #|  SUBSET(IMAGE(formsubst((j : (Num) -> Term)), (p' : (Form) -> Bool)), (p : (Form) -> Bool))
      #|  DIFF((p : (Form) -> Bool), (p1 : (Form) -> Bool))
      #|  IMAGE(formsubst(o(termsubst((i : (Num) -> Term)), (j : (Num) -> Term))), (p' : (Form) -> Bool)) == IMAGE(o(formsubst(i), formsubst(j)), p')
      #|  o(termsubst((i : (Num) -> Term)), (j : (Num) -> Term))
      #|  INTER(IMAGE(formsubst((j : (Num) -> Term)), (p' : (Form) -> Bool)), (p1 : (Form) -> Bool)) == {}
      #|  (j : (Num) -> Term)
      #|  subsumes((p' : (Form) -> Bool), (p : (Form) -> Bool))
      #|  (ri : (Num) -> Term) == rename((q : (Form) -> Bool), FVS((p : (Form) -> Bool)))
      #|  (q1' : (Form) -> Bool)
      #|  (p1 : (Form) -> Bool)
      #|  (q' : (Form) -> Bool) == IMAGE(formsubst(rename((q : (Form) -> Bool), FVS((p : (Form) -> Bool)))), q)
      #|  isaresolvent((r : (Form) -> Bool), ((p : (Form) -> Bool), (q : (Form) -> Bool)))
      #|  \226\136\128 p : (Form) -> Bool, \226\136\128 p' : (Form) -> Bool, \226\136\128 q : (Form) -> Bool, \226\136\128 r : (Form) -> Bool, clause(p) && clause(p') && clause(q) && subsumes(p', p) && isaresolvent(r, (p, q)) \226\134\146 subsumes(p', r) || (\226\136\131 r' : (Form) -> Bool, isaresolvent(r', (p', q)) && subsumes(r', r))
      #|  (r'' : (Form) -> Bool)
      #|  (q' : (Form) -> Bool)
      #|  (p : (Form) -> Bool)
      #|  (r'' : (Form) -> Bool)
      #|  (r' : (Form) -> Bool)
      #|  (r' : (Form) -> Bool)
      #|  (p : (Form) -> Bool)
      #|  (q' : (Form) -> Bool)
      #|  (q : (Form) -> Bool)
      #|  (r' : (Form) -> Bool)
      #|  (r : (Form) -> Bool)
      #|  (p : (Form) -> Bool)
      #|  (q : (Form) -> Bool)
      #|  \226\136\128 p : (Form) -> Bool, \226\136\128 q : (Form) -> Bool, \226\136\128 q' : (Form) -> Bool, \226\136\128 r : (Form) -> Bool, clause(p) && clause(q) && clause(q') && subsumes(q', q) && isaresolvent(r, (p, q)) \226\134\146 subsumes(q', r) || (\226\136\131 r' : (Form) -> Bool, isaresolvent(r', (p, q')) && subsumes(r', r))
      #|  (r' : (Form) -> Bool)
      #|  (q' : (Form) -> Bool)
      #|  (p' : (Form) -> Bool)
      #|  (p : (Form) -> Bool)
      #|  (r' : (Form) -> Bool)
      #|  (r : (Form) -> Bool)
      #|  (q' : (Form) -> Bool)
      #|  (q : (Form) -> Bool)
      #|  (p : (Form) -> Bool)
      #|  \226\136\128 p : (Form) -> Bool, \226\136\128 p' : (Form) -> Bool, \226\136\128 q : (Form) -> Bool, \226\136\128 q' : (Form) -> Bool, \226\136\128 r : (Form) -> Bool, clause(p) && clause(p') && clause(q) && clause(q') && subsumes(p', p) && subsumes(q', q) && isaresolvent(r, (p, q)) \226\134\146 subsumes(p', r) || subsumes(q', r) || (\226\136\131 r' : (Form) -> Bool, isaresolvent(r', (p', q')) && subsumes(r', r))
      #|  \226\136\128 s : ((Form) -> Bool) -> Bool, \226\136\128 t : ((Form) -> Bool) -> Bool, \226\136\128 u : ((Form) -> Bool) -> Bool, (\226\136\128 c : (Form) -> Bool, IN(c, s) \226\134\146 clause(c)) && (\226\136\128 c : (Form) -> Bool, IN(c, t) \226\134\146 clause(c)) && (\226\136\128 c : (Form) -> Bool, IN(c, u) \226\134\146 clause(c)) && SUBSUMES(s, t) \226\134\146 SUBSUMES(UNION(s, allresolvents(s, u)), allresolvents(t, u))
      #|  \226\136\128 s : ((Form) -> Bool) -> Bool, \226\136\128 t : ((Form) -> Bool) -> Bool, \226\136\128 u : ((Form) -> Bool) -> Bool, (\226\136\128 c : (Form) -> Bool, IN(c, s) \226\134\146 clause(c)) && (\226\136\128 c : (Form) -> Bool, IN(c, t) \226\134\146 clause(c)) && (\226\136\128 c : (Form) -> Bool, IN(c, u) \226\134\146 clause(c)) && SUBSUMES(t, u) \226\134\146 SUBSUMES(UNION(t, allresolvents(s, t)), allresolvents(s, u))
      #|  UNION((s : ((Form) -> Bool) -> Bool), allresolvents(s, (t' : ((Form) -> Bool) -> Bool)))
      #|  \226\136\128 s : ((Form) -> Bool) -> Bool, \226\136\128 t : ((Form) -> Bool) -> Bool, \226\136\128 s' : ((Form) -> Bool) -> Bool, \226\136\128 t' : ((Form) -> Bool) -> Bool, (\226\136\128 c : (Form) -> Bool, IN(c, s) \226\134\146 clause(c)) && (\226\136\128 c : (Form) -> Bool, IN(c, s') \226\134\146 clause(c)) && (\226\136\128 c : (Form) -> Bool, IN(c, t) \226\134\146 clause(c)) && (\226\136\128 c : (Form) -> Bool, IN(c, t') \226\134\146 clause(c)) && SUBSUMES(s, s') && SUBSUMES(t, t') \226\134\146 SUBSUMES(UNION(s, UNION(t, allresolvents(s, t))), allresolvents(s', t'))
      #|  {op_tilde_tilde((p : Form)) | IN(p, (s : (Form) -> Bool))} == IMAGE(op_tilde_tilde, s)
      #|  literal((x : Form)) && literal((y : Form))
      #|  op_tilde_tilde
      #|  (y : Form)
      #|  \226\136\128 y : Form, IN(y, (q1' : (Form) -> Bool)) \226\134\146 formsubst((i : (Num) -> Term), op_tilde_tilde(y)) == formsubst(i, op_tilde_tilde((x : Form)))
      #|  \226\136\128 y : Form, IN(y, (q1' : (Form) -> Bool)) \226\134\146 formsubst((i : (Num) -> Term), y) == formsubst(i, (x : Form))
      #|  IMAGE(formsubst(o(termsubst((i : (Num) -> Term)), (k : (Num) -> Term))), (q : (Form) -> Bool)) == IMAGE(o(formsubst(i), formsubst(k)), q)
      #|  \226\136\128 y : Form, IN(y, (q1' : (Form) -> Bool)) \226\134\146 formsubst((i : (Num) -> Term), op_tilde_tilde(y)) == formsubst(i, op_tilde_tilde((x : Form)))
      #|  IN(op_tilde_tilde((x : Form)), (p1 : (Form) -> Bool))
      #|  UNION((p1 : (Form) -> Bool), {op_tilde_tilde((p : Form)) | IN(p, (q1' : (Form) -> Bool))})
      #|  o(termsubst((i : (Num) -> Term)), (k : (Num) -> Term))
      #|  IN(op_tilde_tilde((x : Form)), (p1 : (Form) -> Bool))
      #|  op_tilde_tilde
      #|  (y : Form)
      #|  \226\136\128 y : Form, IN(y, (q1' : (Form) -> Bool)) \226\134\146 formsubst((i : (Num) -> Term), op_tilde_tilde(y)) == formsubst(i, (x : Form))
      #|  \226\136\128 y : Form, IN(y, (q1' : (Form) -> Bool)) \226\134\146 formsubst((i : (Num) -> Term), y) == formsubst(i, op_tilde_tilde((x : Form)))
      #|  IMAGE(formsubst(o(termsubst((i : (Num) -> Term)), (k : (Num) -> Term))), (q : (Form) -> Bool)) == IMAGE(o(formsubst(i), formsubst(k)), q)
      #|  \226\136\128 y : Form, IN(y, (q1' : (Form) -> Bool)) \226\134\146 formsubst((i : (Num) -> Term), op_tilde_tilde(y)) == formsubst(i, (x : Form))
      #|  IN((x : Form), (p1 : (Form) -> Bool))
      #|  UNION((p1 : (Form) -> Bool), {op_tilde_tilde((p : Form)) | IN(p, (q1' : (Form) -> Bool))})
      #|  o(termsubst((i : (Num) -> Term)), (k : (Num) -> Term))
      #|  IN((x : Form), (p1 : (Form) -> Bool))
      #|  (k : (Num) -> Term) == rename((q : (Form) -> Bool), FVS((p : (Form) -> Bool)))
      #|  formsubst((i : (Num) -> Term), (x : Form))
      #|  IN((x : Form), DIFF((p : (Form) -> Bool), (p1 : (Form) -> Bool))) && IN(op_tilde_tilde(x), DIFF(p, p1))
      #|  (q1' : (Form) -> Bool)
      #|  (p1 : (Form) -> Bool)
      #|  (q' : (Form) -> Bool) == IMAGE(formsubst(rename((q : (Form) -> Bool), FVS((p : (Form) -> Bool)))), q)
      #|  (x : Form)
      #|  \226\136\128 p : (Form) -> Bool, \226\136\128 q : (Form) -> Bool, \226\136\128 r : (Form) -> Bool, clause(p) && clause(q) && tautologous(p) && isaresolvent(r, (p, q)) \226\134\146 tautologous(r) || subsumes(q, r)
      #|  op_tilde_tilde((x : Form))
      #|  (x : Form)
      #|  (x : Form)
      #|  op_tilde_tilde((x : Form))
      #|  \226\136\128 p : (Form) -> Bool, \226\136\128 q : (Form) -> Bool, subsumes(p, q) && tautologous(p) \226\134\146 tautologous(q)
      #|  \226\136\128 p : (Form) -> Bool, \226\136\128 q : (Form) -> Bool, \226\136\128 r : (Form) -> Bool, clause(p) && clause(q) && tautologous(p) && isaresolvent(r, (q, p)) \226\134\146 tautologous(r) || subsumes(q, r)
      #|  \226\136\128 cl : (Form) -> Bool, \226\136\128 lis : List[(Form) -> Bool], \226\136\128 c : (Form) -> Bool, MEM(c, replace(cl, lis)) \226\134\146 MEM(c, lis) || c == cl
      #|  \226\136\128 gcl : (Form) -> Bool, \226\136\128 cl : (Form) -> Bool, \226\136\128 lis : List[(Form) -> Bool], \226\136\128 c : (Form) -> Bool, MEM(c, incorporate(gcl, cl, lis)) \226\134\146 MEM(c, lis) || c == cl
      #|  \226\136\128 gcl : (Form) -> Bool, \226\136\128 lis : List[(Form) -> Bool], \226\136\128 new : List[(Form) -> Bool], \226\136\128 c : (Form) -> Bool, MEM(c, ITLIST(incorporate(gcl), new, lis)) \226\134\146 MEM(c, new) || MEM(c, lis)
      #|  (x : Num) < (n : Num) \226\134\146 x < SUC(n)
      #|  (l : List[(Form) -> Bool])
      #|  SND(given((n : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool]))))
      #|  !(SND(given((n : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])))) == NIL)
      #|  MEM((c : (Form) -> Bool), TL(SND(given((n : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool]))))))
      #|  MEM((c : (Form) -> Bool), SND(given((n : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])))))
      #|  (x : Num) < (n : Num) \226\134\146 x < SUC(n)
      #|  given((n : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])))
      #|  \226\136\128 used : List[(Form) -> Bool], \226\136\128 unused : List[(Form) -> Bool], \226\136\128 c : (Form) -> Bool, \226\136\128 n : Num, MEM(c, SND(given(n, (used, unused)))) \226\134\146 MEM(c, unused) || (\226\136\131 m : Num, m < n && MEM(c, resolvents(HD(SND(given(m, (used, unused)))), CONS(HD(SND(given(m, (used, unused)))), FST(given(m, (used, unused)))))))
      #|  \226\136\128 l : List[_], !(l == NIL) \226\134\146 MEM(HD(l), l)
      #|  (l : List[(Form) -> Bool])
      #|  SND(given((n : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool]))))
      #|  !(SND(given((n : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])))) == NIL)
      #|  (x : Num) < (n : Num) \226\134\146 x < SUC(n)
      #|  MEM((c : (Form) -> Bool), SND(given((n : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])))))
      #|  (x : Num) < (n : Num) \226\134\146 x < SUC(n)
      #|  (x : Num) < (n : Num) \226\134\146 x < SUC(n)
      #|  \226\136\128 used : List[(Form) -> Bool], \226\136\128 unused : List[(Form) -> Bool], \226\136\128 c : (Form) -> Bool, \226\136\128 n : Num, IN(c, Sub((used, unused), n)) \226\134\146 MEM(c, unused) || (\226\136\131 m : Num, m < n && MEM(c, resolvents(HD(SND(given(m, (used, unused)))), CONS(HD(SND(given(m, (used, unused)))), FST(given(m, (used, unused)))))))
      #|  \226\136\128 used : List[(Form) -> Bool], \226\136\128 unused : List[(Form) -> Bool], \226\136\128 c : (Form) -> Bool, \226\136\128 n : Num, IN(c, level((used, unused), n)) \226\134\146 MEM(c, unused) || (\226\136\131 m : Num, MEM(c, resolvents(HD(SND(given(m, (used, unused)))), CONS(HD(SND(given(m, (used, unused)))), FST(given(m, (used, unused)))))))
      #|FIRSTN =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(list('?1),fun(list('?1),bool)) ((#FIRSTN:fun(num,fun(list('?1),list('?1))) (#NUMERAL:fun(num,num) #_0:num)) l:list('?1))) #NIL:list('?1))) ((#=:fun(list('?1),fun(list('?1),bool)) ((#FIRSTN:fun(num,fun(list('?1),list('?1))) (#SUC:fun(num,num) n:num)) l:list('?1))) (((#COND:fun(bool,fun(list('?1),fun(list('?1),list('?1)))) ((#=:fun(list('?1),fun(list('?1),bool)) l:list('?1)) #NIL:list('?1))) #NIL:list('?1)) ((#CONS:fun('?1,fun(list('?1),list('?1))) (#HD:fun(list('?1),'?1) l:list('?1))) ((#FIRSTN:fun(num,fun(list('?1),list('?1))) n:num) (#TL:fun(list('?1),list('?1)) l:list('?1)))))))
      #|FIRSTN_TRIVIAL =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(list('?2),bool),bool) (\l:list('?2). ((#==>:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#LENGTH:fun(list('?2),num) l:list('?2))) n:num)) ((#=:fun(list('?2),fun(list('?2),bool)) ((#FIRSTN:fun(num,fun(list('?2),list('?2))) n:num) l:list('?2))) l:list('?2)))))))
      #|FIRSTN_EMPTY =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(list('?3),fun(list('?3),bool)) ((#FIRSTN:fun(num,fun(list('?3),list('?3))) n:num) #NIL:list('?3))) #NIL:list('?3))))
      #|FIRSTN_SUBLIST =  |- (#forall:fun(fun('?4,bool),bool) (\x:'?4. (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(list('?4),bool),bool) (\l:list('?4). ((#==>:fun(bool,fun(bool,bool)) ((#MEM:fun('?4,fun(list('?4),bool)) x:'?4) ((#FIRSTN:fun(num,fun(list('?4),list('?4))) n:num) l:list('?4)))) ((#MEM:fun('?4,fun(list('?4),bool)) x:'?4) l:list('?4)))))))))
      #|FIRSTN_SUC =  |- (#forall:fun(fun('?5,bool),bool) (\x:'?5. (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(list('?5),bool),bool) (\l:list('?5). ((#==>:fun(bool,fun(bool,bool)) ((#MEM:fun('?5,fun(list('?5),bool)) x:'?5) ((#FIRSTN:fun(num,fun(list('?5),list('?5))) (#SUC:fun(num,num) n:num)) l:list('?5)))) ((#MEM:fun('?5,fun(list('?5),bool)) x:'?5) ((#APPEND:fun(list('?5),fun(list('?5),list('?5))) ((#FIRSTN:fun(num,fun(list('?5),list('?5))) n:num) l:list('?5))) ((#CONS:fun('?5,fun(list('?5),list('?5))) ((#EL:fun(num,fun(list('?5),'?5)) n:num) l:list('?5))) #NIL:list('?5)))))))))))
      #|FIRSTN_SHORT =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(list('?6),bool),bool) (\l:list('?6). ((#==>:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#LENGTH:fun(list('?6),num) l:list('?6))) n:num)) ((#=:fun(list('?6),fun(list('?6),bool)) ((#FIRSTN:fun(num,fun(list('?6),list('?6))) (#SUC:fun(num,num) n:num)) l:list('?6))) ((#FIRSTN:fun(num,fun(list('?6),list('?6))) n:num) l:list('?6))))))))
      #|tautologous =  |- (#forall:fun(fun(fun(form,bool),bool),bool) (\cl:fun(form,bool). ((#=:fun(bool,fun(bool,bool)) (#tautologous:fun(fun(form,bool),bool) cl:fun(form,bool))) (#?:fun(fun(form,bool),bool) (\p:form. ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(form,fun(fun(form,bool),bool)) p:form) cl:fun(form,bool))) ((#IN:fun(form,fun(fun(form,bool),bool)) (#~~:fun(form,form) p:form)) cl:fun(form,bool))))))))
      #|subsumes =  |- (#forall:fun(fun(fun(form,bool),bool),bool) (\cl:fun(form,bool). (#forall:fun(fun(fun(form,bool),bool),bool) (\cl':fun(form,bool). ((#=:fun(bool,fun(bool,bool)) ((#subsumes:fun(fun(form,bool),fun(fun(form,bool),bool)) cl:fun(form,bool)) cl':fun(form,bool))) (#?:fun(fun(fun(num,term),bool),bool) (\i:fun(num,term). ((#SUBSET:fun(fun(form,bool),fun(fun(form,bool),bool)) ((#IMAGE:fun(fun(form,form),fun(fun(form,bool),fun(form,bool))) (#formsubst:fun(fun(num,term),fun(form,form)) i:fun(num,term))) cl:fun(form,bool))) cl':fun(form,bool)))))))))
      #|subsumes_REFL =  |- (#forall:fun(fun(fun(form,bool),bool),bool) (\cl:fun(form,bool). ((#subsumes:fun(fun(form,bool),fun(fun(form,bool),bool)) cl:fun(form,bool)) cl:fun(form,bool))))
      #|subsumes_TRANS =  |- (#forall:fun(fun(fun(form,bool),bool),bool) (\cl1:fun(form,bool). (#forall:fun(fun(fun(form,bool),bool),bool) (\cl2:fun(form,bool). (#forall:fun(fun(fun(form,bool),bool),bool) (\cl3:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#clause:fun(fun(form,bool),bool) cl1:fun(form,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#subsumes:fun(fun(form,bool),fun(fun(form,bool),bool)) cl1:fun(form,bool)) cl2:fun(form,bool))) ((#subsumes:fun(fun(form,bool),fun(fun(form,bool),bool)) cl2:fun(form,bool)) cl3:fun(form,bool))))) ((#subsumes:fun(fun(form,bool),fun(fun(form,bool),bool)) cl1:fun(form,bool)) cl3:fun(form,bool)))))))))
      #|SUBSUMES =  |- (#forall:fun(fun(fun(fun(form,bool),bool),bool),bool) (\s':fun(fun(form,bool),bool). (#forall:fun(fun(fun(fun(form,bool),bool),bool),bool) (\s:fun(fun(form,bool),bool). ((#=:fun(bool,fun(bool,bool)) ((#SUBSUMES:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),bool)) s:fun(fun(form,bool),bool)) s':fun(fun(form,bool),bool))) (#forall:fun(fun(fun(form,bool),bool),bool) (\cl':fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun(form,bool),fun(fun(fun(form,bool),bool),bool)) cl':fun(form,bool)) s':fun(fun(form,bool),bool))) (#?:fun(fun(fun(form,bool),bool),bool) (\cl:fun(form,bool). ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(fun(form,bool),fun(fun(fun(form,bool),bool),bool)) cl:fun(form,bool)) s:fun(fun(form,bool),bool))) ((#subsumes:fun(fun(form,bool),fun(fun(form,bool),bool)) cl:fun(form,bool)) cl':fun(form,bool)))))))))))))
      #|SUBSUMES_REFL =  |- (#forall:fun(fun(fun(fun(form,bool),bool),bool),bool) (\s:fun(fun(form,bool),bool). ((#SUBSUMES:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),bool)) s:fun(fun(form,bool),bool)) s:fun(fun(form,bool),bool))))
      #|SUBSUMES_UNION =  |- ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSUMES:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),bool)) s:fun(fun(form,bool),bool)) s':fun(fun(form,bool),bool))) ((#SUBSUMES:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),bool)) t:fun(fun(form,bool),bool)) t':fun(fun(form,bool),bool)))) ((#SUBSUMES:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),bool)) ((#UNION:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) s:fun(fun(form,bool),bool)) t:fun(fun(form,bool),bool))) ((#UNION:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) s':fun(fun(form,bool),bool)) t':fun(fun(form,bool),bool))))
      #|SUBSUMES_TRANS =  |- (#forall:fun(fun(fun(fun(form,bool),bool),bool),bool) (\s:fun(fun(form,bool),bool). (#forall:fun(fun(fun(fun(form,bool),bool),bool),bool) (\t:fun(fun(form,bool),bool). (#forall:fun(fun(fun(fun(form,bool),bool),bool),bool) (\u:fun(fun(form,bool),bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun(form,bool),fun(fun(fun(form,bool),bool),bool)) c:fun(form,bool)) s:fun(fun(form,bool),bool))) (#clause:fun(fun(form,bool),bool) c:fun(form,bool)))))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSUMES:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),bool)) s:fun(fun(form,bool),bool)) t:fun(fun(form,bool),bool))) ((#SUBSUMES:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),bool)) t:fun(fun(form,bool),bool)) u:fun(fun(form,bool),bool))))) ((#SUBSUMES:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),bool)) s:fun(fun(form,bool),bool)) u:fun(fun(form,bool),bool)))))))))
      #|SUBSUMES_SUBSET =  |- (#forall:fun(fun(fun(fun(form,bool),bool),bool),bool) (\s:fun(fun(form,bool),bool). (#forall:fun(fun(fun(fun(form,bool),bool),bool),bool) (\t:fun(fun(form,bool),bool). (#forall:fun(fun(fun(fun(form,bool),bool),bool),bool) (\u:fun(fun(form,bool),bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSUMES:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),bool)) s:fun(fun(form,bool),bool)) t:fun(fun(form,bool),bool))) ((#SUBSET:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),bool)) s:fun(fun(form,bool),bool)) u:fun(fun(form,bool),bool)))) ((#SUBSUMES:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),bool)) u:fun(fun(form,bool),bool)) t:fun(fun(form,bool),bool)))))))))
      #|SUBSUMES_CLAUSES =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(fun(form,bool),bool),bool),bool) (\s:fun(fun(form,bool),bool). ((#SUBSUMES:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),bool)) s:fun(fun(form,bool),bool)) #EMPTY:fun(fun(form,bool),bool))))) (#forall:fun(fun(fun(fun(form,bool),bool),bool),bool) (\s:fun(fun(form,bool),bool). ((#=:fun(bool,fun(bool,bool)) ((#SUBSUMES:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),bool)) s:fun(fun(form,bool),bool)) ((#INSERT:fun(fun(form,bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) x:fun(form,bool)) t:fun(fun(form,bool),bool)))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSUMES:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),bool)) s:fun(fun(form,bool),bool)) ((#INSERT:fun(fun(form,bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) x:fun(form,bool)) #EMPTY:fun(fun(form,bool),bool)))) ((#SUBSUMES:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),bool)) s:fun(fun(form,bool),bool)) t:fun(fun(form,bool),bool)))))))
      #|SUBSUMES_SUBSET_REFL =  |- (#forall:fun(fun(fun(fun(form,bool),bool),bool),bool) (\s:fun(fun(form,bool),bool). (#forall:fun(fun(fun(fun(form,bool),bool),bool),bool) (\t:fun(fun(form,bool),bool). ((#==>:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),bool)) s:fun(fun(form,bool),bool)) t:fun(fun(form,bool),bool))) ((#SUBSUMES:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),bool)) t:fun(fun(form,bool),bool)) s:fun(fun(form,bool),bool)))))))
      #|allresolvents =  |- (#forall:fun(fun(fun(fun(form,bool),bool),bool),bool) (\s1:fun(fun(form,bool),bool). (#forall:fun(fun(fun(fun(form,bool),bool),bool),bool) (\s2:fun(fun(form,bool),bool). ((#=:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),bool)) ((#allresolvents:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) s1:fun(fun(form,bool),bool)) s2:fun(fun(form,bool),bool))) (#GSPEC:fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool)) (\GEN%PVAR%1:fun(form,bool). (#?:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). (((#SETSPEC:fun(fun(form,bool),fun(bool,fun(fun(form,bool),bool))) GEN%PVAR%1:fun(form,bool)) (#?:fun(fun(fun(form,bool),bool),bool) (\c1:fun(form,bool). (#?:fun(fun(fun(form,bool),bool),bool) (\c2:fun(form,bool). ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(fun(form,bool),fun(fun(fun(form,bool),bool),bool)) c1:fun(form,bool)) s1:fun(fun(form,bool),bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(fun(form,bool),fun(fun(fun(form,bool),bool),bool)) c2:fun(form,bool)) s2:fun(fun(form,bool),bool))) ((#isaresolvent:fun(fun(form,bool),fun(prod(fun(form,bool),fun(form,bool)),bool)) c:fun(form,bool)) ((#,:fun(fun(form,bool),fun(fun(form,bool),prod(fun(form,bool),fun(form,bool)))) c1:fun(form,bool)) c2:fun(form,bool)))))))))) c:fun(form,bool)))))))))))
      #|allntresolvents =  |- (#forall:fun(fun(fun(fun(form,bool),bool),bool),bool) (\s1:fun(fun(form,bool),bool). (#forall:fun(fun(fun(fun(form,bool),bool),bool),bool) (\s2:fun(fun(form,bool),bool). ((#=:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),bool)) ((#allntresolvents:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) s1:fun(fun(form,bool),bool)) s2:fun(fun(form,bool),bool))) (#GSPEC:fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool)) (\GEN%PVAR%2:fun(form,bool). (#?:fun(fun(fun(form,bool),bool),bool) (\r:fun(form,bool). (((#SETSPEC:fun(fun(form,bool),fun(bool,fun(fun(form,bool),bool))) GEN%PVAR%2:fun(form,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(fun(form,bool),fun(fun(fun(form,bool),bool),bool)) r:fun(form,bool)) ((#allresolvents:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) s1:fun(fun(form,bool),bool)) s2:fun(fun(form,bool),bool)))) (#~:fun(bool,bool) (#tautologous:fun(fun(form,bool),bool) r:fun(form,bool))))) r:fun(form,bool)))))))))))
      #|TERMSUBST_TERMSUBST_o =  |- ((#=:fun(fun(term,term),fun(fun(term,term),bool)) (#termsubst:fun(fun(num,term),fun(term,term)) ((#o:fun(fun(term,term),fun(fun(num,term),fun(num,term))) (#termsubst:fun(fun(num,term),fun(term,term)) j:fun(num,term))) i:fun(num,term)))) ((#o:fun(fun(term,term),fun(fun(term,term),fun(term,term))) (#termsubst:fun(fun(num,term),fun(term,term)) j:fun(num,term))) (#termsubst:fun(fun(num,term),fun(term,term)) i:fun(num,term))))
      #|FORMSUBST_FORMSUBST =  |- (#forall:fun(fun(form,bool),bool) (\p:form. (#forall:fun(fun(fun(num,term),bool),bool) (\i:fun(num,term). (#forall:fun(fun(fun(num,term),bool),bool) (\j:fun(num,term). ((#==>:fun(bool,fun(bool,bool)) (#qfree:fun(form,bool) p:form)) ((#=:fun(form,fun(form,bool)) ((#formsubst:fun(fun(num,term),fun(form,form)) j:fun(num,term)) ((#formsubst:fun(fun(num,term),fun(form,form)) i:fun(num,term)) p:form))) ((#formsubst:fun(fun(num,term),fun(form,form)) ((#o:fun(fun(term,term),fun(fun(num,term),fun(num,term))) (#termsubst:fun(fun(num,term),fun(term,term)) j:fun(num,term))) i:fun(num,term))) p:form)))))))))
      #|ISARESOLVENT_SYM =  |- (#forall:fun(fun(fun(form,bool),bool),bool) (\c1:fun(form,bool). (#forall:fun(fun(fun(form,bool),bool),bool) (\c2:fun(form,bool). (#forall:fun(fun(fun(form,bool),bool),bool) (\cl:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#clause:fun(fun(form,bool),bool) c1:fun(form,bool))) ((#/\:fun(bool,fun(bool,bool)) (#clause:fun(fun(form,bool),bool) c2:fun(form,bool))) ((#isaresolvent:fun(fun(form,bool),fun(prod(fun(form,bool),fun(form,bool)),bool)) cl:fun(form,bool)) ((#,:fun(fun(form,bool),fun(fun(form,bool),prod(fun(form,bool),fun(form,bool)))) c2:fun(form,bool)) c1:fun(form,bool)))))) (#?:fun(fun(fun(form,bool),bool),bool) (\cl':fun(form,bool). ((#/\:fun(bool,fun(bool,bool)) ((#isaresolvent:fun(fun(form,bool),fun(prod(fun(form,bool),fun(form,bool)),bool)) cl':fun(form,bool)) ((#,:fun(fun(form,bool),fun(fun(form,bool),prod(fun(form,bool),fun(form,bool)))) c1:fun(form,bool)) c2:fun(form,bool)))) ((#subsumes:fun(fun(form,bool),fun(fun(form,bool),bool)) cl':fun(form,bool)) cl:fun(form,bool))))))))))))
      #|ALLRESOLVENTS_SYM =  |- ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun(form,bool),fun(fun(fun(form,bool),bool),bool)) c:fun(form,bool)) A:fun(fun(form,bool),bool))) (#clause:fun(fun(form,bool),bool) c:fun(form,bool)))))) (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun(form,bool),fun(fun(fun(form,bool),bool),bool)) c:fun(form,bool)) B:fun(fun(form,bool),bool))) (#clause:fun(fun(form,bool),bool) c:fun(form,bool))))))) ((#SUBSUMES:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),bool)) ((#allresolvents:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) A:fun(fun(form,bool),bool)) B:fun(fun(form,bool),bool))) ((#allresolvents:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) B:fun(fun(form,bool),bool)) A:fun(fun(form,bool),bool))))
      #|ALLRESOLVENTS_UNION =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),bool)) ((#allresolvents:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) ((#UNION:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) A:fun(fun(form,bool),bool)) B:fun(fun(form,bool),bool))) C:fun(fun(form,bool),bool))) ((#UNION:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) ((#allresolvents:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) A:fun(fun(form,bool),bool)) C:fun(fun(form,bool),bool))) ((#allresolvents:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) B:fun(fun(form,bool),bool)) C:fun(fun(form,bool),bool))))) ((#=:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),bool)) ((#allresolvents:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) A:fun(fun(form,bool),bool)) ((#UNION:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) B:fun(fun(form,bool),bool)) C:fun(fun(form,bool),bool)))) ((#UNION:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) ((#allresolvents:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) A:fun(fun(form,bool),bool)) B:fun(fun(form,bool),bool))) ((#allresolvents:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) A:fun(fun(form,bool),bool)) C:fun(fun(form,bool),bool)))))
      #|ALLRESOLVENTS_STEP =  |- ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun(form,bool),fun(fun(fun(form,bool),bool),bool)) c:fun(form,bool)) B:fun(fun(form,bool),bool))) (#clause:fun(fun(form,bool),bool) c:fun(form,bool)))))) (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun(form,bool),fun(fun(fun(form,bool),bool),bool)) c:fun(form,bool)) C:fun(fun(form,bool),bool))) (#clause:fun(fun(form,bool),bool) c:fun(form,bool))))))) ((#SUBSUMES:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),bool)) ((#UNION:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) ((#allresolvents:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) B:fun(fun(form,bool),bool)) ((#UNION:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) A:fun(fun(form,bool),bool)) B:fun(fun(form,bool),bool)))) ((#allresolvents:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) C:fun(fun(form,bool),bool)) ((#UNION:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) A:fun(fun(form,bool),bool)) ((#UNION:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) B:fun(fun(form,bool),bool)) C:fun(fun(form,bool),bool)))))) ((#allresolvents:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) ((#UNION:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) B:fun(fun(form,bool),bool)) C:fun(fun(form,bool),bool))) ((#UNION:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) A:fun(fun(form,bool),bool)) ((#UNION:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) B:fun(fun(form,bool),bool)) C:fun(fun(form,bool),bool))))))
      #|resolvents =  |- (#forall:fun(fun(fun(form,bool),bool),bool) (\cl:fun(form,bool). (#forall:fun(fun(list(fun(form,bool)),bool),bool) (\cls:list(fun(form,bool)). ((#=:fun(list(fun(form,bool)),fun(list(fun(form,bool)),bool)) ((#resolvents:fun(fun(form,bool),fun(list(fun(form,bool)),list(fun(form,bool)))) cl:fun(form,bool)) cls:list(fun(form,bool)))) (#list_of_set:fun(fun(fun(form,bool),bool),list(fun(form,bool))) ((#allresolvents:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) ((#INSERT:fun(fun(form,bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) cl:fun(form,bool)) #EMPTY:fun(fun(form,bool),bool))) (#set_of_list:fun(list(fun(form,bool)),fun(fun(form,bool),bool)) cls:list(fun(form,bool))))))))))
      #|CLAUSE_UNION =  |- (#forall:fun(fun(fun(form,bool),bool),bool) (\c1:fun(form,bool). (#forall:fun(fun(fun(form,bool),bool),bool) (\c2:fun(form,bool). ((#=:fun(bool,fun(bool,bool)) (#clause:fun(fun(form,bool),bool) ((#UNION:fun(fun(form,bool),fun(fun(form,bool),fun(form,bool))) c1:fun(form,bool)) c2:fun(form,bool)))) ((#/\:fun(bool,fun(bool,bool)) (#clause:fun(fun(form,bool),bool) c1:fun(form,bool))) (#clause:fun(fun(form,bool),bool) c2:fun(form,bool))))))))
      #|CLAUSE_SUBSET =  |- (#forall:fun(fun(fun(form,bool),bool),bool) (\c1:fun(form,bool). (#forall:fun(fun(fun(form,bool),bool),bool) (\c2:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#clause:fun(fun(form,bool),bool) c2:fun(form,bool))) ((#SUBSET:fun(fun(form,bool),fun(fun(form,bool),bool)) c1:fun(form,bool)) c2:fun(form,bool)))) (#clause:fun(fun(form,bool),bool) c1:fun(form,bool)))))))
      #|CLAUSE_DIFF =  |- (#forall:fun(fun(fun(form,bool),bool),bool) (\c1:fun(form,bool). (#forall:fun(fun(fun(form,bool),bool),bool) (\c2:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) (#clause:fun(fun(form,bool),bool) c1:fun(form,bool))) (#clause:fun(fun(form,bool),bool) ((#DIFF:fun(fun(form,bool),fun(fun(form,bool),fun(form,bool))) c1:fun(form,bool)) c2:fun(form,bool))))))))
      #|ISARESOLVENT_CLAUSE =  |- (#forall:fun(fun(fun(form,bool),bool),bool) (\p:fun(form,bool). (#forall:fun(fun(fun(form,bool),bool),bool) (\q:fun(form,bool). (#forall:fun(fun(fun(form,bool),bool),bool) (\r:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#clause:fun(fun(form,bool),bool) p:fun(form,bool))) ((#/\:fun(bool,fun(bool,bool)) (#clause:fun(fun(form,bool),bool) q:fun(form,bool))) ((#isaresolvent:fun(fun(form,bool),fun(prod(fun(form,bool),fun(form,bool)),bool)) r:fun(form,bool)) ((#,:fun(fun(form,bool),fun(fun(form,bool),prod(fun(form,bool),fun(form,bool)))) p:fun(form,bool)) q:fun(form,bool)))))) (#clause:fun(fun(form,bool),bool) r:fun(form,bool)))))))))
      #|ALLRESOLVENTS_CLAUSE =  |- ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun(form,bool),fun(fun(fun(form,bool),bool),bool)) c:fun(form,bool)) s:fun(fun(form,bool),bool))) (#clause:fun(fun(form,bool),bool) c:fun(form,bool)))))) (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun(form,bool),fun(fun(fun(form,bool),bool),bool)) c:fun(form,bool)) t:fun(fun(form,bool),bool))) (#clause:fun(fun(form,bool),bool) c:fun(form,bool))))))) (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun(form,bool),fun(fun(fun(form,bool),bool),bool)) c:fun(form,bool)) ((#allresolvents:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) s:fun(fun(form,bool),bool)) t:fun(fun(form,bool),bool)))) (#clause:fun(fun(form,bool),bool) c:fun(form,bool))))))
      #|ISARESOLVENT_FINITE =  |- (#forall:fun(fun(fun(form,bool),bool),bool) (\c1:fun(form,bool). (#forall:fun(fun(fun(form,bool),bool),bool) (\c2:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#clause:fun(fun(form,bool),bool) c1:fun(form,bool))) (#clause:fun(fun(form,bool),bool) c2:fun(form,bool)))) (#FINITE:fun(fun(fun(form,bool),bool),bool) (#GSPEC:fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool)) (\GEN%PVAR%3:fun(form,bool). (#?:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). (((#SETSPEC:fun(fun(form,bool),fun(bool,fun(fun(form,bool),bool))) GEN%PVAR%3:fun(form,bool)) ((#isaresolvent:fun(fun(form,bool),fun(prod(fun(form,bool),fun(form,bool)),bool)) c:fun(form,bool)) ((#,:fun(fun(form,bool),fun(fun(form,bool),prod(fun(form,bool),fun(form,bool)))) c1:fun(form,bool)) c2:fun(form,bool)))) c:fun(form,bool))))))))))))
      #|ALLRESOLVENTS_FINITE =  |- (#forall:fun(fun(fun(fun(form,bool),bool),bool),bool) (\s:fun(fun(form,bool),bool). (#forall:fun(fun(fun(fun(form,bool),bool),bool),bool) (\t:fun(fun(form,bool),bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun(fun(form,bool),bool),bool) s:fun(fun(form,bool),bool))) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun(fun(form,bool),bool),bool) t:fun(fun(form,bool),bool))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun(form,bool),fun(fun(fun(form,bool),bool),bool)) c:fun(form,bool)) s:fun(fun(form,bool),bool))) (#clause:fun(fun(form,bool),bool) c:fun(form,bool)))))) (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun(form,bool),fun(fun(fun(form,bool),bool),bool)) c:fun(form,bool)) t:fun(fun(form,bool),bool))) (#clause:fun(fun(form,bool),bool) c:fun(form,bool))))))))) (#FINITE:fun(fun(fun(form,bool),bool),bool) ((#allresolvents:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) s:fun(fun(form,bool),bool)) t:fun(fun(form,bool),bool))))))))
      #|replace =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(list(fun(form,bool)),fun(list(fun(form,bool)),bool)) ((#replace:fun(fun(form,bool),fun(list(fun(form,bool)),list(fun(form,bool)))) cl:fun(form,bool)) #NIL:list(fun(form,bool)))) ((#CONS:fun(fun(form,bool),fun(list(fun(form,bool)),list(fun(form,bool)))) cl:fun(form,bool)) #NIL:list(fun(form,bool))))) ((#=:fun(list(fun(form,bool)),fun(list(fun(form,bool)),bool)) ((#replace:fun(fun(form,bool),fun(list(fun(form,bool)),list(fun(form,bool)))) cl:fun(form,bool)) ((#CONS:fun(fun(form,bool),fun(list(fun(form,bool)),list(fun(form,bool)))) c:fun(form,bool)) cls:list(fun(form,bool))))) (((#COND:fun(bool,fun(list(fun(form,bool)),fun(list(fun(form,bool)),list(fun(form,bool))))) ((#subsumes:fun(fun(form,bool),fun(fun(form,bool),bool)) cl:fun(form,bool)) c:fun(form,bool))) ((#CONS:fun(fun(form,bool),fun(list(fun(form,bool)),list(fun(form,bool)))) cl:fun(form,bool)) cls:list(fun(form,bool)))) ((#CONS:fun(fun(form,bool),fun(list(fun(form,bool)),list(fun(form,bool)))) c:fun(form,bool)) ((#replace:fun(fun(form,bool),fun(list(fun(form,bool)),list(fun(form,bool)))) cl:fun(form,bool)) cls:list(fun(form,bool)))))))
      #|REPLACE =  |- (#forall:fun(fun(fun(form,bool),bool),bool) (\cl:fun(form,bool). (#forall:fun(fun(list(fun(form,bool)),bool),bool) (\lis:list(fun(form,bool)). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#MEM:fun(fun(form,bool),fun(list(fun(form,bool)),bool)) c:fun(form,bool)) lis:list(fun(form,bool)))) (#clause:fun(fun(form,bool),bool) c:fun(form,bool)))))) (#clause:fun(fun(form,bool),bool) cl:fun(form,bool)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#MEM:fun(fun(form,bool),fun(list(fun(form,bool)),bool)) c:fun(form,bool)) ((#replace:fun(fun(form,bool),fun(list(fun(form,bool)),list(fun(form,bool)))) cl:fun(form,bool)) lis:list(fun(form,bool))))) (#clause:fun(fun(form,bool),bool) c:fun(form,bool)))))) ((#SUBSUMES:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),bool)) (#set_of_list:fun(list(fun(form,bool)),fun(fun(form,bool),bool)) ((#replace:fun(fun(form,bool),fun(list(fun(form,bool)),list(fun(form,bool)))) cl:fun(form,bool)) lis:list(fun(form,bool))))) (#set_of_list:fun(list(fun(form,bool)),fun(fun(form,bool),bool)) ((#CONS:fun(fun(form,bool),fun(list(fun(form,bool)),list(fun(form,bool)))) cl:fun(form,bool)) lis:list(fun(form,bool)))))))))))
      #|incorporate =  |- (#forall:fun(fun(fun(form,bool),bool),bool) (\gcl:fun(form,bool). (#forall:fun(fun(fun(form,bool),bool),bool) (\cl:fun(form,bool). (#forall:fun(fun(list(fun(form,bool)),bool),bool) (\current:list(fun(form,bool)). ((#=:fun(list(fun(form,bool)),fun(list(fun(form,bool)),bool)) (((#incorporate:fun(fun(form,bool),fun(fun(form,bool),fun(list(fun(form,bool)),list(fun(form,bool))))) gcl:fun(form,bool)) cl:fun(form,bool)) current:list(fun(form,bool)))) (((#COND:fun(bool,fun(list(fun(form,bool)),fun(list(fun(form,bool)),list(fun(form,bool))))) ((#\/:fun(bool,fun(bool,bool)) (#tautologous:fun(fun(form,bool),bool) cl:fun(form,bool))) ((#EX:fun(fun(fun(form,bool),bool),fun(list(fun(form,bool)),bool)) (\c:fun(form,bool). ((#subsumes:fun(fun(form,bool),fun(fun(form,bool),bool)) c:fun(form,bool)) cl:fun(form,bool)))) ((#CONS:fun(fun(form,bool),fun(list(fun(form,bool)),list(fun(form,bool)))) gcl:fun(form,bool)) current:list(fun(form,bool)))))) current:list(fun(form,bool))) ((#replace:fun(fun(form,bool),fun(list(fun(form,bool)),list(fun(form,bool)))) cl:fun(form,bool)) current:list(fun(form,bool)))))))))))
      #|INCORPORATE =  |- (#forall:fun(fun(fun(form,bool),bool),bool) (\gcl:fun(form,bool). (#forall:fun(fun(fun(form,bool),bool),bool) (\cl:fun(form,bool). (#forall:fun(fun(list(fun(form,bool)),bool),bool) (\current:list(fun(form,bool)). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#MEM:fun(fun(form,bool),fun(list(fun(form,bool)),bool)) c:fun(form,bool)) current:list(fun(form,bool)))) (#clause:fun(fun(form,bool),bool) c:fun(form,bool)))))) ((#/\:fun(bool,fun(bool,bool)) (#clause:fun(fun(form,bool),bool) gcl:fun(form,bool))) (#clause:fun(fun(form,bool),bool) cl:fun(form,bool))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#MEM:fun(fun(form,bool),fun(list(fun(form,bool)),bool)) c:fun(form,bool)) (((#incorporate:fun(fun(form,bool),fun(fun(form,bool),fun(list(fun(form,bool)),list(fun(form,bool))))) gcl:fun(form,bool)) cl:fun(form,bool)) current:list(fun(form,bool))))) (#clause:fun(fun(form,bool),bool) c:fun(form,bool)))))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSUMES:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),bool)) (#set_of_list:fun(list(fun(form,bool)),fun(fun(form,bool),bool)) (((#incorporate:fun(fun(form,bool),fun(fun(form,bool),fun(list(fun(form,bool)),list(fun(form,bool))))) gcl:fun(form,bool)) cl:fun(form,bool)) current:list(fun(form,bool))))) (#set_of_list:fun(list(fun(form,bool)),fun(fun(form,bool),bool)) current:list(fun(form,bool))))) ((#\/:fun(bool,fun(bool,bool)) (#tautologous:fun(fun(form,bool),bool) cl:fun(form,bool))) ((#SUBSUMES:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),bool)) ((#INSERT:fun(fun(form,bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) gcl:fun(form,bool)) (#set_of_list:fun(list(fun(form,bool)),fun(fun(form,bool),bool)) (((#incorporate:fun(fun(form,bool),fun(fun(form,bool),fun(list(fun(form,bool)),list(fun(form,bool))))) gcl:fun(form,bool)) cl:fun(form,bool)) current:list(fun(form,bool)))))) (#set_of_list:fun(list(fun(form,bool)),fun(fun(form,bool),bool)) ((#CONS:fun(fun(form,bool),fun(list(fun(form,bool)),list(fun(form,bool)))) cl:fun(form,bool)) current:list(fun(form,bool)))))))))))))))
      #|insert_def =  |- (#forall:fun(fun('?7,bool),bool) (\x:'?7. (#forall:fun(fun(list('?7),bool),bool) (\l:list('?7). ((#=:fun(list('?7),fun(list('?7),bool)) ((#insert:fun('?7,fun(list('?7),list('?7))) x:'?7) l:list('?7))) (((#COND:fun(bool,fun(list('?7),fun(list('?7),list('?7)))) ((#MEM:fun('?7,fun(list('?7),bool)) x:'?7) l:list('?7))) l:list('?7)) ((#CONS:fun('?7,fun(list('?7),list('?7))) x:'?7) l:list('?7))))))))
      #|step =  |- (#forall:fun(fun(list(fun(form,bool)),bool),bool) (\unused:list(fun(form,bool)). (#forall:fun(fun(list(fun(form,bool)),bool),bool) (\used:list(fun(form,bool)). ((#=:fun(prod(list(fun(form,bool)),list(fun(form,bool))),fun(prod(list(fun(form,bool)),list(fun(form,bool))),bool)) (#step:fun(prod(list(fun(form,bool)),list(fun(form,bool))),prod(list(fun(form,bool)),list(fun(form,bool)))) ((#,:fun(list(fun(form,bool)),fun(list(fun(form,bool)),prod(list(fun(form,bool)),list(fun(form,bool))))) used:list(fun(form,bool))) unused:list(fun(form,bool))))) (((#COND:fun(bool,fun(prod(list(fun(form,bool)),list(fun(form,bool))),fun(prod(list(fun(form,bool)),list(fun(form,bool))),prod(list(fun(form,bool)),list(fun(form,bool)))))) ((#=:fun(list(fun(form,bool)),fun(list(fun(form,bool)),bool)) unused:list(fun(form,bool))) #NIL:list(fun(form,bool)))) ((#,:fun(list(fun(form,bool)),fun(list(fun(form,bool)),prod(list(fun(form,bool)),list(fun(form,bool))))) used:list(fun(form,bool))) unused:list(fun(form,bool)))) ((#LET:fun(fun(list(fun(form,bool)),prod(list(fun(form,bool)),list(fun(form,bool)))),fun(list(fun(form,bool)),prod(list(fun(form,bool)),list(fun(form,bool))))) (\new:list(fun(form,bool)). (#LET_END:fun(prod(list(fun(form,bool)),list(fun(form,bool))),prod(list(fun(form,bool)),list(fun(form,bool)))) ((#,:fun(list(fun(form,bool)),fun(list(fun(form,bool)),prod(list(fun(form,bool)),list(fun(form,bool))))) ((#insert:fun(fun(form,bool),fun(list(fun(form,bool)),list(fun(form,bool)))) (#HD:fun(list(fun(form,bool)),fun(form,bool)) unused:list(fun(form,bool)))) used:list(fun(form,bool)))) (((#ITLIST:fun(fun(fun(form,bool),fun(list(fun(form,bool)),list(fun(form,bool)))),fun(list(fun(form,bool)),fun(list(fun(form,bool)),list(fun(form,bool))))) (#incorporate:fun(fun(form,bool),fun(fun(form,bool),fun(list(fun(form,bool)),list(fun(form,bool))))) (#HD:fun(list(fun(form,bool)),fun(form,bool)) unused:list(fun(form,bool))))) new:list(fun(form,bool))) (#TL:fun(list(fun(form,bool)),list(fun(form,bool))) unused:list(fun(form,bool)))))))) ((#resolvents:fun(fun(form,bool),fun(list(fun(form,bool)),list(fun(form,bool)))) (#HD:fun(list(fun(form,bool)),fun(form,bool)) unused:list(fun(form,bool)))) ((#CONS:fun(fun(form,bool),fun(list(fun(form,bool)),list(fun(form,bool)))) (#HD:fun(list(fun(form,bool)),fun(form,bool)) unused:list(fun(form,bool)))) used:list(fun(form,bool)))))))))))
      #|STEP =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(prod(list(fun(form,bool)),list(fun(form,bool))),fun(prod(list(fun(form,bool)),list(fun(form,bool))),bool)) (#step:fun(prod(list(fun(form,bool)),list(fun(form,bool))),prod(list(fun(form,bool)),list(fun(form,bool)))) ((#,:fun(list(fun(form,bool)),fun(list(fun(form,bool)),prod(list(fun(form,bool)),list(fun(form,bool))))) used:list(fun(form,bool))) #NIL:list(fun(form,bool))))) ((#,:fun(list(fun(form,bool)),fun(list(fun(form,bool)),prod(list(fun(form,bool)),list(fun(form,bool))))) used:list(fun(form,bool))) #NIL:list(fun(form,bool))))) ((#=:fun(prod(list(fun(form,bool)),list(fun(form,bool))),fun(prod(list(fun(form,bool)),list(fun(form,bool))),bool)) (#step:fun(prod(list(fun(form,bool)),list(fun(form,bool))),prod(list(fun(form,bool)),list(fun(form,bool)))) ((#,:fun(list(fun(form,bool)),fun(list(fun(form,bool)),prod(list(fun(form,bool)),list(fun(form,bool))))) used:list(fun(form,bool))) ((#CONS:fun(fun(form,bool),fun(list(fun(form,bool)),list(fun(form,bool)))) cl:fun(form,bool)) cls:list(fun(form,bool)))))) ((#LET:fun(fun(list(fun(form,bool)),prod(list(fun(form,bool)),list(fun(form,bool)))),fun(list(fun(form,bool)),prod(list(fun(form,bool)),list(fun(form,bool))))) (\new:list(fun(form,bool)). (#LET_END:fun(prod(list(fun(form,bool)),list(fun(form,bool))),prod(list(fun(form,bool)),list(fun(form,bool)))) ((#,:fun(list(fun(form,bool)),fun(list(fun(form,bool)),prod(list(fun(form,bool)),list(fun(form,bool))))) ((#insert:fun(fun(form,bool),fun(list(fun(form,bool)),list(fun(form,bool)))) cl:fun(form,bool)) used:list(fun(form,bool)))) (((#ITLIST:fun(fun(fun(form,bool),fun(list(fun(form,bool)),list(fun(form,bool)))),fun(list(fun(form,bool)),fun(list(fun(form,bool)),list(fun(form,bool))))) (#incorporate:fun(fun(form,bool),fun(fun(form,bool),fun(list(fun(form,bool)),list(fun(form,bool))))) cl:fun(form,bool))) new:list(fun(form,bool))) cls:list(fun(form,bool))))))) ((#resolvents:fun(fun(form,bool),fun(list(fun(form,bool)),list(fun(form,bool)))) cl:fun(form,bool)) ((#CONS:fun(fun(form,bool),fun(list(fun(form,bool)),list(fun(form,bool)))) cl:fun(form,bool)) used:list(fun(form,bool)))))))
      #|given =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(prod(list(fun(form,bool)),list(fun(form,bool))),fun(prod(list(fun(form,bool)),list(fun(form,bool))),bool)) ((#given:fun(num,fun(prod(list(fun(form,bool)),list(fun(form,bool))),prod(list(fun(form,bool)),list(fun(form,bool))))) (#NUMERAL:fun(num,num) #_0:num)) p:prod(list(fun(form,bool)),list(fun(form,bool))))) p:prod(list(fun(form,bool)),list(fun(form,bool))))) ((#=:fun(prod(list(fun(form,bool)),list(fun(form,bool))),fun(prod(list(fun(form,bool)),list(fun(form,bool))),bool)) ((#given:fun(num,fun(prod(list(fun(form,bool)),list(fun(form,bool))),prod(list(fun(form,bool)),list(fun(form,bool))))) (#SUC:fun(num,num) n:num)) p:prod(list(fun(form,bool)),list(fun(form,bool))))) (#step:fun(prod(list(fun(form,bool)),list(fun(form,bool))),prod(list(fun(form,bool)),list(fun(form,bool)))) ((#given:fun(num,fun(prod(list(fun(form,bool)),list(fun(form,bool))),prod(list(fun(form,bool)),list(fun(form,bool))))) n:num) p:prod(list(fun(form,bool)),list(fun(form,bool)))))))
      #|Used_DEF =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(prod(list(fun(form,bool)),list(fun(form,bool))),bool),bool) (\init:prod(list(fun(form,bool)),list(fun(form,bool))). ((#=:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),bool)) ((#Used:fun(prod(list(fun(form,bool)),list(fun(form,bool))),fun(num,fun(fun(form,bool),bool))) init:prod(list(fun(form,bool)),list(fun(form,bool)))) n:num)) (#set_of_list:fun(list(fun(form,bool)),fun(fun(form,bool),bool)) (#FST:fun(prod(list(fun(form,bool)),list(fun(form,bool))),list(fun(form,bool))) ((#given:fun(num,fun(prod(list(fun(form,bool)),list(fun(form,bool))),prod(list(fun(form,bool)),list(fun(form,bool))))) n:num) init:prod(list(fun(form,bool)),list(fun(form,bool)))))))))))
      #|Unused_DEF =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(prod(list(fun(form,bool)),list(fun(form,bool))),bool),bool) (\init:prod(list(fun(form,bool)),list(fun(form,bool))). ((#=:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),bool)) ((#Unused:fun(prod(list(fun(form,bool)),list(fun(form,bool))),fun(num,fun(fun(form,bool),bool))) init:prod(list(fun(form,bool)),list(fun(form,bool)))) n:num)) (#set_of_list:fun(list(fun(form,bool)),fun(fun(form,bool),bool)) (#SND:fun(prod(list(fun(form,bool)),list(fun(form,bool))),list(fun(form,bool))) ((#given:fun(num,fun(prod(list(fun(form,bool)),list(fun(form,bool))),prod(list(fun(form,bool)),list(fun(form,bool))))) n:num) init:prod(list(fun(form,bool)),list(fun(form,bool)))))))))))
      #|Sub_DEF =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),bool)) ((#Sub:fun(prod(list(fun(form,bool)),list(fun(form,bool))),fun(num,fun(fun(form,bool),bool))) init:prod(list(fun(form,bool)),list(fun(form,bool)))) (#NUMERAL:fun(num,num) #_0:num))) #EMPTY:fun(fun(form,bool),bool))) ((#=:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),bool)) ((#Sub:fun(prod(list(fun(form,bool)),list(fun(form,bool))),fun(num,fun(fun(form,bool),bool))) init:prod(list(fun(form,bool)),list(fun(form,bool)))) (#SUC:fun(num,num) n:num))) (((#COND:fun(bool,fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool)))) ((#=:fun(list(fun(form,bool)),fun(list(fun(form,bool)),bool)) (#SND:fun(prod(list(fun(form,bool)),list(fun(form,bool))),list(fun(form,bool))) ((#given:fun(num,fun(prod(list(fun(form,bool)),list(fun(form,bool))),prod(list(fun(form,bool)),list(fun(form,bool))))) n:num) init:prod(list(fun(form,bool)),list(fun(form,bool)))))) #NIL:list(fun(form,bool)))) ((#Sub:fun(prod(list(fun(form,bool)),list(fun(form,bool))),fun(num,fun(fun(form,bool),bool))) init:prod(list(fun(form,bool)),list(fun(form,bool)))) n:num)) ((#INSERT:fun(fun(form,bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) (#HD:fun(list(fun(form,bool)),fun(form,bool)) (#SND:fun(prod(list(fun(form,bool)),list(fun(form,bool))),list(fun(form,bool))) ((#given:fun(num,fun(prod(list(fun(form,bool)),list(fun(form,bool))),prod(list(fun(form,bool)),list(fun(form,bool))))) n:num) init:prod(list(fun(form,bool)),list(fun(form,bool))))))) ((#Sub:fun(prod(list(fun(form,bool)),list(fun(form,bool))),fun(num,fun(fun(form,bool),bool))) init:prod(list(fun(form,bool)),list(fun(form,bool)))) n:num)))))
      #|TAUTOLOGOUS_INSTANCE =  |- (#forall:fun(fun(fun(num,term),bool),bool) (\i:fun(num,term). (#forall:fun(fun(fun(form,bool),bool),bool) (\cl:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) (#tautologous:fun(fun(form,bool),bool) cl:fun(form,bool))) (#tautologous:fun(fun(form,bool),bool) ((#IMAGE:fun(fun(form,form),fun(fun(form,bool),fun(form,bool))) (#formsubst:fun(fun(num,term),fun(form,form)) i:fun(num,term))) cl:fun(form,bool))))))))
      #|NONTAUTOLOGOUS_SUBSUMES =  |- ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#subsumes:fun(fun(form,bool),fun(fun(form,bool),bool)) cl:fun(form,bool)) cl':fun(form,bool))) (#~:fun(bool,bool) (#tautologous:fun(fun(form,bool),bool) cl':fun(form,bool))))) (#~:fun(bool,bool) (#tautologous:fun(fun(form,bool),bool) cl:fun(form,bool))))
      #|ALLNTRESOLVENTS_STEP =  |- ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun(form,bool),fun(fun(fun(form,bool),bool),bool)) c:fun(form,bool)) B:fun(fun(form,bool),bool))) (#clause:fun(fun(form,bool),bool) c:fun(form,bool)))))) (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun(form,bool),fun(fun(fun(form,bool),bool),bool)) c:fun(form,bool)) C:fun(fun(form,bool),bool))) (#clause:fun(fun(form,bool),bool) c:fun(form,bool))))))) ((#SUBSUMES:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),bool)) ((#UNION:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) ((#allntresolvents:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) B:fun(fun(form,bool),bool)) ((#UNION:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) A:fun(fun(form,bool),bool)) B:fun(fun(form,bool),bool)))) ((#allntresolvents:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) C:fun(fun(form,bool),bool)) ((#UNION:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) A:fun(fun(form,bool),bool)) ((#UNION:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) B:fun(fun(form,bool),bool)) C:fun(fun(form,bool),bool)))))) ((#allntresolvents:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) ((#UNION:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) B:fun(fun(form,bool),bool)) C:fun(fun(form,bool),bool))) ((#UNION:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) A:fun(fun(form,bool),bool)) ((#UNION:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) B:fun(fun(form,bool),bool)) C:fun(fun(form,bool),bool))))))
      #|ALLNTRESOLVENTS_UNION =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),bool)) ((#allntresolvents:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) ((#UNION:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) A:fun(fun(form,bool),bool)) B:fun(fun(form,bool),bool))) C:fun(fun(form,bool),bool))) ((#UNION:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) ((#allntresolvents:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) A:fun(fun(form,bool),bool)) C:fun(fun(form,bool),bool))) ((#allntresolvents:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) B:fun(fun(form,bool),bool)) C:fun(fun(form,bool),bool))))) ((#=:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),bool)) ((#allntresolvents:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) A:fun(fun(form,bool),bool)) ((#UNION:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) B:fun(fun(form,bool),bool)) C:fun(fun(form,bool),bool)))) ((#UNION:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) ((#allntresolvents:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) A:fun(fun(form,bool),bool)) B:fun(fun(form,bool),bool))) ((#allntresolvents:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) A:fun(fun(form,bool),bool)) C:fun(fun(form,bool),bool)))))
      #|SET_OF_LIST_INSERT =  |- (#forall:fun(fun('?8,bool),bool) (\x:'?8. (#forall:fun(fun(list('?8),bool),bool) (\s:list('?8). ((#=:fun(fun('?8,bool),fun(fun('?8,bool),bool)) (#set_of_list:fun(list('?8),fun('?8,bool)) ((#insert:fun('?8,fun(list('?8),list('?8))) x:'?8) s:list('?8)))) ((#INSERT:fun('?8,fun(fun('?8,bool),fun('?8,bool))) x:'?8) (#set_of_list:fun(list('?8),fun('?8,bool)) s:list('?8))))))))
      #|SET_OF_LIST_FILTER =  |- (#forall:fun(fun(fun('?9,bool),bool),bool) (\P:fun('?9,bool). (#forall:fun(fun(list('?9),bool),bool) (\l:list('?9). ((#=:fun(fun('?9,bool),fun(fun('?9,bool),bool)) (#set_of_list:fun(list('?9),fun('?9,bool)) ((#FILTER:fun(fun('?9,bool),fun(list('?9),list('?9))) P:fun('?9,bool)) l:list('?9)))) (#GSPEC:fun(fun('?9,bool),fun('?9,bool)) (\GEN%PVAR%4:'?9. (#?:fun(fun('?9,bool),bool) (\x:'?9. (((#SETSPEC:fun('?9,fun(bool,fun('?9,bool))) GEN%PVAR%4:'?9) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('?9,fun(fun('?9,bool),bool)) x:'?9) (#set_of_list:fun(list('?9),fun('?9,bool)) l:list('?9)))) (P:fun('?9,bool) x:'?9))) x:'?9))))))))))
      #|USED_SUB =  |- (#forall:fun(fun(list(fun(form,bool)),bool),bool) (\used:list(fun(form,bool)). (#forall:fun(fun(list(fun(form,bool)),bool),bool) (\unused:list(fun(form,bool)). (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),bool)) ((#Used:fun(prod(list(fun(form,bool)),list(fun(form,bool))),fun(num,fun(fun(form,bool),bool))) ((#,:fun(list(fun(form,bool)),fun(list(fun(form,bool)),prod(list(fun(form,bool)),list(fun(form,bool))))) used:list(fun(form,bool))) unused:list(fun(form,bool)))) n:num)) ((#UNION:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) (#set_of_list:fun(list(fun(form,bool)),fun(fun(form,bool),bool)) used:list(fun(form,bool)))) ((#Sub:fun(prod(list(fun(form,bool)),list(fun(form,bool))),fun(num,fun(fun(form,bool),bool))) ((#,:fun(list(fun(form,bool)),fun(list(fun(form,bool)),prod(list(fun(form,bool)),list(fun(form,bool))))) used:list(fun(form,bool))) unused:list(fun(form,bool)))) n:num)))))))))
      #|GIVEN_INVARIANT =  |- (#forall:fun(fun(list(fun(form,bool)),bool),bool) (\used:list(fun(form,bool)). (#forall:fun(fun(list(fun(form,bool)),bool),bool) (\unused:list(fun(form,bool)). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#MEM:fun(fun(form,bool),fun(list(fun(form,bool)),bool)) c:fun(form,bool)) used:list(fun(form,bool)))) (#clause:fun(fun(form,bool),bool) c:fun(form,bool)))))) (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#MEM:fun(fun(form,bool),fun(list(fun(form,bool)),bool)) c:fun(form,bool)) unused:list(fun(form,bool)))) (#clause:fun(fun(form,bool),bool) c:fun(form,bool))))))) (#forall:fun(fun(num,bool),bool) (\n:num. ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun(form,bool),fun(fun(fun(form,bool),bool),bool)) c:fun(form,bool)) ((#Used:fun(prod(list(fun(form,bool)),list(fun(form,bool))),fun(num,fun(fun(form,bool),bool))) ((#,:fun(list(fun(form,bool)),fun(list(fun(form,bool)),prod(list(fun(form,bool)),list(fun(form,bool))))) used:list(fun(form,bool))) unused:list(fun(form,bool)))) n:num))) (#clause:fun(fun(form,bool),bool) c:fun(form,bool)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun(form,bool),fun(fun(fun(form,bool),bool),bool)) c:fun(form,bool)) ((#Unused:fun(prod(list(fun(form,bool)),list(fun(form,bool))),fun(num,fun(fun(form,bool),bool))) ((#,:fun(list(fun(form,bool)),fun(list(fun(form,bool)),prod(list(fun(form,bool)),list(fun(form,bool))))) used:list(fun(form,bool))) unused:list(fun(form,bool)))) n:num))) (#clause:fun(fun(form,bool),bool) c:fun(form,bool)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun(form,bool),fun(fun(fun(form,bool),bool),bool)) c:fun(form,bool)) ((#Sub:fun(prod(list(fun(form,bool)),list(fun(form,bool))),fun(num,fun(fun(form,bool),bool))) ((#,:fun(list(fun(form,bool)),fun(list(fun(form,bool)),prod(list(fun(form,bool)),list(fun(form,bool))))) used:list(fun(form,bool))) unused:list(fun(form,bool)))) n:num))) (#clause:fun(fun(form,bool),bool) c:fun(form,bool)))))) ((#SUBSUMES:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),bool)) ((#UNION:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) ((#Sub:fun(prod(list(fun(form,bool)),list(fun(form,bool))),fun(num,fun(fun(form,bool),bool))) ((#,:fun(list(fun(form,bool)),fun(list(fun(form,bool)),prod(list(fun(form,bool)),list(fun(form,bool))))) used:list(fun(form,bool))) unused:list(fun(form,bool)))) n:num)) ((#Unused:fun(prod(list(fun(form,bool)),list(fun(form,bool))),fun(num,fun(fun(form,bool),bool))) ((#,:fun(list(fun(form,bool)),fun(list(fun(form,bool)),prod(list(fun(form,bool)),list(fun(form,bool))))) used:list(fun(form,bool))) unused:list(fun(form,bool)))) n:num))) ((#allntresolvents:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) ((#Sub:fun(prod(list(fun(form,bool)),list(fun(form,bool))),fun(num,fun(fun(form,bool),bool))) ((#,:fun(list(fun(form,bool)),fun(list(fun(form,bool)),prod(list(fun(form,bool)),list(fun(form,bool))))) used:list(fun(form,bool))) unused:list(fun(form,bool)))) n:num)) ((#UNION:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) (#set_of_list:fun(list(fun(form,bool)),fun(fun(form,bool),bool)) used:list(fun(form,bool)))) ((#Sub:fun(prod(list(fun(form,bool)),list(fun(form,bool))),fun(num,fun(fun(form,bool),bool))) ((#,:fun(list(fun(form,bool)),fun(list(fun(form,bool)),prod(list(fun(form,bool)),list(fun(form,bool))))) used:list(fun(form,bool))) unused:list(fun(form,bool)))) n:num))))))))))))))
      #|SUB_MONO_SUBSET =  |- (#forall:fun(fun(prod(list(fun(form,bool)),list(fun(form,bool))),bool),bool) (\init:prod(list(fun(form,bool)),list(fun(form,bool))). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) m:num) n:num)) ((#SUBSET:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),bool)) ((#Sub:fun(prod(list(fun(form,bool)),list(fun(form,bool))),fun(num,fun(fun(form,bool),bool))) init:prod(list(fun(form,bool)),list(fun(form,bool)))) m:num)) ((#Sub:fun(prod(list(fun(form,bool)),list(fun(form,bool))),fun(num,fun(fun(form,bool),bool))) init:prod(list(fun(form,bool)),list(fun(form,bool)))) n:num)))))))))
      #|SUB_MONO =  |- (#forall:fun(fun(prod(list(fun(form,bool)),list(fun(form,bool))),bool),bool) (\init:prod(list(fun(form,bool)),list(fun(form,bool))). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) m:num) n:num)) ((#SUBSUMES:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),bool)) ((#Sub:fun(prod(list(fun(form,bool)),list(fun(form,bool))),fun(num,fun(fun(form,bool),bool))) init:prod(list(fun(form,bool)),list(fun(form,bool)))) n:num)) ((#Sub:fun(prod(list(fun(form,bool)),list(fun(form,bool))),fun(num,fun(fun(form,bool),bool))) init:prod(list(fun(form,bool)),list(fun(form,bool)))) m:num)))))))))
      #|LENGTH_REPLACE =  |- (#forall:fun(fun(fun(form,bool),bool),bool) (\cl:fun(form,bool). (#forall:fun(fun(list(fun(form,bool)),bool),bool) (\current:list(fun(form,bool)). ((#<=:fun(num,fun(num,bool)) (#LENGTH:fun(list(fun(form,bool)),num) current:list(fun(form,bool)))) (#LENGTH:fun(list(fun(form,bool)),num) ((#replace:fun(fun(form,bool),fun(list(fun(form,bool)),list(fun(form,bool)))) cl:fun(form,bool)) current:list(fun(form,bool)))))))))
      #|LENGTH_INCORPORATE =  |- (#forall:fun(fun(fun(form,bool),bool),bool) (\gcl:fun(form,bool). (#forall:fun(fun(fun(form,bool),bool),bool) (\cl:fun(form,bool). (#forall:fun(fun(list(fun(form,bool)),bool),bool) (\current:list(fun(form,bool)). ((#<=:fun(num,fun(num,bool)) (#LENGTH:fun(list(fun(form,bool)),num) current:list(fun(form,bool)))) (#LENGTH:fun(list(fun(form,bool)),num) (((#incorporate:fun(fun(form,bool),fun(fun(form,bool),fun(list(fun(form,bool)),list(fun(form,bool))))) gcl:fun(form,bool)) cl:fun(form,bool)) current:list(fun(form,bool)))))))))))
      #|LENGTH_UNUSED_CHANGE =  |- (#forall:fun(fun(prod(list(fun(form,bool)),list(fun(form,bool))),bool),bool) (\init:prod(list(fun(form,bool)),list(fun(form,bool))). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#<=:fun(num,fun(num,bool)) (#LENGTH:fun(list(fun(form,bool)),num) (#SND:fun(prod(list(fun(form,bool)),list(fun(form,bool))),list(fun(form,bool))) ((#given:fun(num,fun(prod(list(fun(form,bool)),list(fun(form,bool))),prod(list(fun(form,bool)),list(fun(form,bool))))) m:num) init:prod(list(fun(form,bool)),list(fun(form,bool))))))) ((#+:fun(num,fun(num,num)) (#LENGTH:fun(list(fun(form,bool)),num) (#SND:fun(prod(list(fun(form,bool)),list(fun(form,bool))),list(fun(form,bool))) ((#given:fun(num,fun(prod(list(fun(form,bool)),list(fun(form,bool))),prod(list(fun(form,bool)),list(fun(form,bool))))) ((#+:fun(num,fun(num,num)) m:num) n:num)) init:prod(list(fun(form,bool)),list(fun(form,bool))))))) n:num))))))))
      #|LENGTH_UNUSED_ZERO =  |- (#forall:fun(fun(list(fun(form,bool)),bool),bool) (\used:list(fun(form,bool)). (#forall:fun(fun(list(fun(form,bool)),bool),bool) (\unused:list(fun(form,bool)). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#=:fun(list(fun(form,bool)),fun(list(fun(form,bool)),bool)) (#SND:fun(prod(list(fun(form,bool)),list(fun(form,bool))),list(fun(form,bool))) ((#given:fun(num,fun(prod(list(fun(form,bool)),list(fun(form,bool))),prod(list(fun(form,bool)),list(fun(form,bool))))) m:num) ((#,:fun(list(fun(form,bool)),fun(list(fun(form,bool)),prod(list(fun(form,bool)),list(fun(form,bool))))) used:list(fun(form,bool))) unused:list(fun(form,bool)))))) #NIL:list(fun(form,bool)))) ((#=:fun(list(fun(form,bool)),fun(list(fun(form,bool)),bool)) (#SND:fun(prod(list(fun(form,bool)),list(fun(form,bool))),list(fun(form,bool))) ((#given:fun(num,fun(prod(list(fun(form,bool)),list(fun(form,bool))),prod(list(fun(form,bool)),list(fun(form,bool))))) ((#+:fun(num,fun(num,num)) m:num) n:num)) ((#,:fun(list(fun(form,bool)),fun(list(fun(form,bool)),prod(list(fun(form,bool)),list(fun(form,bool))))) used:list(fun(form,bool))) unused:list(fun(form,bool)))))) #NIL:list(fun(form,bool))))))))))))
      #|REPLACE_SUBSUMES_SELF =  |- (#forall:fun(fun(fun(form,bool),bool),bool) (\cl:fun(form,bool). (#forall:fun(fun(list(fun(form,bool)),bool),bool) (\current:list(fun(form,bool)). (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) n:num) (#LENGTH:fun(list(fun(form,bool)),num) current:list(fun(form,bool))))) ((#subsumes:fun(fun(form,bool),fun(fun(form,bool),bool)) ((#EL:fun(num,fun(list(fun(form,bool)),fun(form,bool))) n:num) ((#replace:fun(fun(form,bool),fun(list(fun(form,bool)),list(fun(form,bool)))) cl:fun(form,bool)) current:list(fun(form,bool))))) ((#EL:fun(num,fun(list(fun(form,bool)),fun(form,bool))) n:num) current:list(fun(form,bool)))))))))))
      #|INCORPORATE_SUBSUMES_SELF =  |- (#forall:fun(fun(fun(form,bool),bool),bool) (\gcl:fun(form,bool). (#forall:fun(fun(fun(form,bool),bool),bool) (\cl:fun(form,bool). (#forall:fun(fun(list(fun(form,bool)),bool),bool) (\current:list(fun(form,bool)). (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) n:num) (#LENGTH:fun(list(fun(form,bool)),num) current:list(fun(form,bool))))) ((#subsumes:fun(fun(form,bool),fun(fun(form,bool),bool)) ((#EL:fun(num,fun(list(fun(form,bool)),fun(form,bool))) n:num) (((#incorporate:fun(fun(form,bool),fun(fun(form,bool),fun(list(fun(form,bool)),list(fun(form,bool))))) gcl:fun(form,bool)) cl:fun(form,bool)) current:list(fun(form,bool))))) ((#EL:fun(num,fun(list(fun(form,bool)),fun(form,bool))) n:num) current:list(fun(form,bool)))))))))))))
      #|REPLACE_CLAUSE =  |- (#forall:fun(fun(fun(form,bool),bool),bool) (\cl:fun(form,bool). (#forall:fun(fun(list(fun(form,bool)),bool),bool) (\current:list(fun(form,bool)). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#MEM:fun(fun(form,bool),fun(list(fun(form,bool)),bool)) c:fun(form,bool)) current:list(fun(form,bool)))) (#clause:fun(fun(form,bool),bool) c:fun(form,bool)))))) (#clause:fun(fun(form,bool),bool) cl:fun(form,bool)))) (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#MEM:fun(fun(form,bool),fun(list(fun(form,bool)),bool)) c:fun(form,bool)) ((#replace:fun(fun(form,bool),fun(list(fun(form,bool)),list(fun(form,bool)))) cl:fun(form,bool)) current:list(fun(form,bool))))) (#clause:fun(fun(form,bool),bool) c:fun(form,bool))))))))))
      #|INCORPORATE_CLAUSE =  |- ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#MEM:fun(fun(form,bool),fun(list(fun(form,bool)),bool)) c:fun(form,bool)) current:list(fun(form,bool)))) (#clause:fun(fun(form,bool),bool) c:fun(form,bool)))))) (#clause:fun(fun(form,bool),bool) cl:fun(form,bool)))) (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#MEM:fun(fun(form,bool),fun(list(fun(form,bool)),bool)) c:fun(form,bool)) (((#incorporate:fun(fun(form,bool),fun(fun(form,bool),fun(list(fun(form,bool)),list(fun(form,bool))))) gcl:fun(form,bool)) cl:fun(form,bool)) current:list(fun(form,bool))))) (#clause:fun(fun(form,bool),bool) c:fun(form,bool))))))
      #|INCORPORATE_CLAUSE_EL =  |- ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#MEM:fun(fun(form,bool),fun(list(fun(form,bool)),bool)) c:fun(form,bool)) current:list(fun(form,bool)))) (#clause:fun(fun(form,bool),bool) c:fun(form,bool)))))) ((#/\:fun(bool,fun(bool,bool)) (#clause:fun(fun(form,bool),bool) cl:fun(form,bool))) ((#<:fun(num,fun(num,bool)) p:num) (#LENGTH:fun(list(fun(form,bool)),num) current:list(fun(form,bool))))))) (#clause:fun(fun(form,bool),bool) ((#EL:fun(num,fun(list(fun(form,bool)),fun(form,bool))) p:num) (((#incorporate:fun(fun(form,bool),fun(fun(form,bool),fun(list(fun(form,bool)),list(fun(form,bool))))) gcl:fun(form,bool)) cl:fun(form,bool)) current:list(fun(form,bool))))))
      #|UNUSED_SUBSUMES_SELF =  |- (#forall:fun(fun(list(fun(form,bool)),bool),bool) (\used:list(fun(form,bool)). (#forall:fun(fun(list(fun(form,bool)),bool),bool) (\unused:list(fun(form,bool)). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#MEM:fun(fun(form,bool),fun(list(fun(form,bool)),bool)) c:fun(form,bool)) used:list(fun(form,bool)))) (#clause:fun(fun(form,bool),bool) c:fun(form,bool)))))) (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#MEM:fun(fun(form,bool),fun(list(fun(form,bool)),bool)) c:fun(form,bool)) unused:list(fun(form,bool)))) (#clause:fun(fun(form,bool),bool) c:fun(form,bool))))))) (#forall:fun(fun(num,bool),bool) (\k:num. (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) ((#+:fun(num,fun(num,num)) n:num) k:num)) (#LENGTH:fun(list(fun(form,bool)),num) (#SND:fun(prod(list(fun(form,bool)),list(fun(form,bool))),list(fun(form,bool))) ((#given:fun(num,fun(prod(list(fun(form,bool)),list(fun(form,bool))),prod(list(fun(form,bool)),list(fun(form,bool))))) m:num) ((#,:fun(list(fun(form,bool)),fun(list(fun(form,bool)),prod(list(fun(form,bool)),list(fun(form,bool))))) used:list(fun(form,bool))) unused:list(fun(form,bool)))))))) ((#subsumes:fun(fun(form,bool),fun(fun(form,bool),bool)) ((#EL:fun(num,fun(list(fun(form,bool)),fun(form,bool))) n:num) (#SND:fun(prod(list(fun(form,bool)),list(fun(form,bool))),list(fun(form,bool))) ((#given:fun(num,fun(prod(list(fun(form,bool)),list(fun(form,bool))),prod(list(fun(form,bool)),list(fun(form,bool))))) ((#+:fun(num,fun(num,num)) m:num) k:num)) ((#,:fun(list(fun(form,bool)),fun(list(fun(form,bool)),prod(list(fun(form,bool)),list(fun(form,bool))))) used:list(fun(form,bool))) unused:list(fun(form,bool))))))) ((#EL:fun(num,fun(list(fun(form,bool)),fun(form,bool))) ((#+:fun(num,fun(num,num)) n:num) k:num)) (#SND:fun(prod(list(fun(form,bool)),list(fun(form,bool))),list(fun(form,bool))) ((#given:fun(num,fun(prod(list(fun(form,bool)),list(fun(form,bool))),prod(list(fun(form,bool)),list(fun(form,bool))))) m:num) ((#,:fun(list(fun(form,bool)),fun(list(fun(form,bool)),prod(list(fun(form,bool)),list(fun(form,bool))))) used:list(fun(form,bool))) unused:list(fun(form,bool)))))))))))))))))))
      #|SUB_SUBSUMES_UNUSED =  |- ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#MEM:fun(fun(form,bool),fun(list(fun(form,bool)),bool)) c:fun(form,bool)) used:list(fun(form,bool)))) (#clause:fun(fun(form,bool),bool) c:fun(form,bool)))))) (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#MEM:fun(fun(form,bool),fun(list(fun(form,bool)),bool)) c:fun(form,bool)) unused:list(fun(form,bool)))) (#clause:fun(fun(form,bool),bool) c:fun(form,bool))))))) (#forall:fun(fun(num,bool),bool) (\n:num. ((#SUBSUMES:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),bool)) ((#Sub:fun(prod(list(fun(form,bool)),list(fun(form,bool))),fun(num,fun(fun(form,bool),bool))) ((#,:fun(list(fun(form,bool)),fun(list(fun(form,bool)),prod(list(fun(form,bool)),list(fun(form,bool))))) used:list(fun(form,bool))) unused:list(fun(form,bool)))) ((#+:fun(num,fun(num,num)) n:num) (#LENGTH:fun(list(fun(form,bool)),num) (#SND:fun(prod(list(fun(form,bool)),list(fun(form,bool))),list(fun(form,bool))) ((#given:fun(num,fun(prod(list(fun(form,bool)),list(fun(form,bool))),prod(list(fun(form,bool)),list(fun(form,bool))))) n:num) ((#,:fun(list(fun(form,bool)),fun(list(fun(form,bool)),prod(list(fun(form,bool)),list(fun(form,bool))))) used:list(fun(form,bool))) unused:list(fun(form,bool))))))))) ((#UNION:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) ((#Sub:fun(prod(list(fun(form,bool)),list(fun(form,bool))),fun(num,fun(fun(form,bool),bool))) ((#,:fun(list(fun(form,bool)),fun(list(fun(form,bool)),prod(list(fun(form,bool)),list(fun(form,bool))))) used:list(fun(form,bool))) unused:list(fun(form,bool)))) n:num)) ((#Unused:fun(prod(list(fun(form,bool)),list(fun(form,bool))),fun(num,fun(fun(form,bool),bool))) ((#,:fun(list(fun(form,bool)),fun(list(fun(form,bool)),prod(list(fun(form,bool)),list(fun(form,bool))))) used:list(fun(form,bool))) unused:list(fun(form,bool)))) n:num))))))
      #|break =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) ((#break_:fun(prod(list(fun(form,bool)),list(fun(form,bool))),fun(num,num)) init:prod(list(fun(form,bool)),list(fun(form,bool)))) (#NUMERAL:fun(num,num) #_0:num))) (#LENGTH:fun(list(fun(form,bool)),num) (#SND:fun(prod(list(fun(form,bool)),list(fun(form,bool))),list(fun(form,bool))) ((#given:fun(num,fun(prod(list(fun(form,bool)),list(fun(form,bool))),prod(list(fun(form,bool)),list(fun(form,bool))))) (#NUMERAL:fun(num,num) #_0:num)) init:prod(list(fun(form,bool)),list(fun(form,bool)))))))) ((#=:fun(num,fun(num,bool)) ((#break_:fun(prod(list(fun(form,bool)),list(fun(form,bool))),fun(num,num)) init:prod(list(fun(form,bool)),list(fun(form,bool)))) (#SUC:fun(num,num) n:num))) ((#+:fun(num,fun(num,num)) ((#break_:fun(prod(list(fun(form,bool)),list(fun(form,bool))),fun(num,num)) init:prod(list(fun(form,bool)),list(fun(form,bool)))) n:num)) (#LENGTH:fun(list(fun(form,bool)),num) (#SND:fun(prod(list(fun(form,bool)),list(fun(form,bool))),list(fun(form,bool))) ((#given:fun(num,fun(prod(list(fun(form,bool)),list(fun(form,bool))),prod(list(fun(form,bool)),list(fun(form,bool))))) ((#break_:fun(prod(list(fun(form,bool)),list(fun(form,bool))),fun(num,num)) init:prod(list(fun(form,bool)),list(fun(form,bool)))) n:num)) init:prod(list(fun(form,bool)),list(fun(form,bool)))))))))
      #|level =  |- (#forall:fun(fun(prod(list(fun(form,bool)),list(fun(form,bool))),bool),bool) (\init:prod(list(fun(form,bool)),list(fun(form,bool))). (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),bool)) ((#level:fun(prod(list(fun(form,bool)),list(fun(form,bool))),fun(num,fun(fun(form,bool),bool))) init:prod(list(fun(form,bool)),list(fun(form,bool)))) n:num)) ((#Sub:fun(prod(list(fun(form,bool)),list(fun(form,bool))),fun(num,fun(fun(form,bool),bool))) init:prod(list(fun(form,bool)),list(fun(form,bool)))) ((#break_:fun(prod(list(fun(form,bool)),list(fun(form,bool))),fun(num,num)) init:prod(list(fun(form,bool)),list(fun(form,bool)))) n:num)))))))
      #|LEVEL_0 =  |- (#forall:fun(fun(list(fun(form,bool)),bool),bool) (\used:list(fun(form,bool)). (#forall:fun(fun(list(fun(form,bool)),bool),bool) (\unused:list(fun(form,bool)). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#MEM:fun(fun(form,bool),fun(list(fun(form,bool)),bool)) c:fun(form,bool)) used:list(fun(form,bool)))) (#clause:fun(fun(form,bool),bool) c:fun(form,bool)))))) (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#MEM:fun(fun(form,bool),fun(list(fun(form,bool)),bool)) c:fun(form,bool)) unused:list(fun(form,bool)))) (#clause:fun(fun(form,bool),bool) c:fun(form,bool))))))) ((#SUBSUMES:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),bool)) ((#level:fun(prod(list(fun(form,bool)),list(fun(form,bool))),fun(num,fun(fun(form,bool),bool))) ((#,:fun(list(fun(form,bool)),fun(list(fun(form,bool)),prod(list(fun(form,bool)),list(fun(form,bool))))) used:list(fun(form,bool))) unused:list(fun(form,bool)))) (#NUMERAL:fun(num,num) #_0:num))) (#set_of_list:fun(list(fun(form,bool)),fun(fun(form,bool),bool)) unused:list(fun(form,bool)))))))))
      #|LEVEL_STEP =  |- (#forall:fun(fun(list(fun(form,bool)),bool),bool) (\used:list(fun(form,bool)). (#forall:fun(fun(list(fun(form,bool)),bool),bool) (\unused:list(fun(form,bool)). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#MEM:fun(fun(form,bool),fun(list(fun(form,bool)),bool)) c:fun(form,bool)) used:list(fun(form,bool)))) (#clause:fun(fun(form,bool),bool) c:fun(form,bool)))))) (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#MEM:fun(fun(form,bool),fun(list(fun(form,bool)),bool)) c:fun(form,bool)) unused:list(fun(form,bool)))) (#clause:fun(fun(form,bool),bool) c:fun(form,bool))))))) (#forall:fun(fun(num,bool),bool) (\n:num. ((#SUBSUMES:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),bool)) ((#level:fun(prod(list(fun(form,bool)),list(fun(form,bool))),fun(num,fun(fun(form,bool),bool))) ((#,:fun(list(fun(form,bool)),fun(list(fun(form,bool)),prod(list(fun(form,bool)),list(fun(form,bool))))) used:list(fun(form,bool))) unused:list(fun(form,bool)))) (#SUC:fun(num,num) n:num))) ((#allntresolvents:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) ((#level:fun(prod(list(fun(form,bool)),list(fun(form,bool))),fun(num,fun(fun(form,bool),bool))) ((#,:fun(list(fun(form,bool)),fun(list(fun(form,bool)),prod(list(fun(form,bool)),list(fun(form,bool))))) used:list(fun(form,bool))) unused:list(fun(form,bool)))) n:num)) ((#UNION:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) (#set_of_list:fun(list(fun(form,bool)),fun(fun(form,bool),bool)) used:list(fun(form,bool)))) ((#level:fun(prod(list(fun(form,bool)),list(fun(form,bool))),fun(num,fun(fun(form,bool),bool))) ((#,:fun(list(fun(form,bool)),fun(list(fun(form,bool)),prod(list(fun(form,bool)),list(fun(form,bool))))) used:list(fun(form,bool))) unused:list(fun(form,bool)))) n:num)))))))))))
      #|level_CLAUSE =  |- (#forall:fun(fun(list(fun(form,bool)),bool),bool) (\used:list(fun(form,bool)). (#forall:fun(fun(list(fun(form,bool)),bool),bool) (\unused:list(fun(form,bool)). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#MEM:fun(fun(form,bool),fun(list(fun(form,bool)),bool)) c:fun(form,bool)) used:list(fun(form,bool)))) (#clause:fun(fun(form,bool),bool) c:fun(form,bool)))))) (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#MEM:fun(fun(form,bool),fun(list(fun(form,bool)),bool)) c:fun(form,bool)) unused:list(fun(form,bool)))) (#clause:fun(fun(form,bool),bool) c:fun(form,bool))))))) (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun(form,bool),fun(fun(fun(form,bool),bool),bool)) c:fun(form,bool)) ((#level:fun(prod(list(fun(form,bool)),list(fun(form,bool))),fun(num,fun(fun(form,bool),bool))) ((#,:fun(list(fun(form,bool)),fun(list(fun(form,bool)),prod(list(fun(form,bool)),list(fun(form,bool))))) used:list(fun(form,bool))) unused:list(fun(form,bool)))) n:num))) (#clause:fun(fun(form,bool),bool) c:fun(form,bool))))))))))))
      #|BREAK_MONO =  |- (#forall:fun(fun(prod(list(fun(form,bool)),list(fun(form,bool))),bool),bool) (\init:prod(list(fun(form,bool)),list(fun(form,bool))). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) m:num) n:num)) ((#<=:fun(num,fun(num,bool)) ((#break_:fun(prod(list(fun(form,bool)),list(fun(form,bool))),fun(num,num)) init:prod(list(fun(form,bool)),list(fun(form,bool)))) m:num)) ((#break_:fun(prod(list(fun(form,bool)),list(fun(form,bool))),fun(num,num)) init:prod(list(fun(form,bool)),list(fun(form,bool)))) n:num)))))))))
      #|level_MONO_SUBSET =  |- (#forall:fun(fun(list(fun(form,bool)),bool),bool) (\used:list(fun(form,bool)). (#forall:fun(fun(list(fun(form,bool)),bool),bool) (\unused:list(fun(form,bool)). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#MEM:fun(fun(form,bool),fun(list(fun(form,bool)),bool)) c:fun(form,bool)) used:list(fun(form,bool)))) (#clause:fun(fun(form,bool),bool) c:fun(form,bool)))))) (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#MEM:fun(fun(form,bool),fun(list(fun(form,bool)),bool)) c:fun(form,bool)) unused:list(fun(form,bool)))) (#clause:fun(fun(form,bool),bool) c:fun(form,bool))))))) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) m:num) n:num)) ((#SUBSET:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),bool)) ((#level:fun(prod(list(fun(form,bool)),list(fun(form,bool))),fun(num,fun(fun(form,bool),bool))) ((#,:fun(list(fun(form,bool)),fun(list(fun(form,bool)),prod(list(fun(form,bool)),list(fun(form,bool))))) used:list(fun(form,bool))) unused:list(fun(form,bool)))) m:num)) ((#level:fun(prod(list(fun(form,bool)),list(fun(form,bool))),fun(num,fun(fun(form,bool),bool))) ((#,:fun(list(fun(form,bool)),fun(list(fun(form,bool)),prod(list(fun(form,bool)),list(fun(form,bool))))) used:list(fun(form,bool))) unused:list(fun(form,bool)))) n:num))))))))))))
      #|level_MONO =  |- (#forall:fun(fun(list(fun(form,bool)),bool),bool) (\used:list(fun(form,bool)). (#forall:fun(fun(list(fun(form,bool)),bool),bool) (\unused:list(fun(form,bool)). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#MEM:fun(fun(form,bool),fun(list(fun(form,bool)),bool)) c:fun(form,bool)) used:list(fun(form,bool)))) (#clause:fun(fun(form,bool),bool) c:fun(form,bool)))))) (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#MEM:fun(fun(form,bool),fun(list(fun(form,bool)),bool)) c:fun(form,bool)) unused:list(fun(form,bool)))) (#clause:fun(fun(form,bool),bool) c:fun(form,bool))))))) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) m:num) n:num)) ((#SUBSUMES:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),bool)) ((#level:fun(prod(list(fun(form,bool)),list(fun(form,bool))),fun(num,fun(fun(form,bool),bool))) ((#,:fun(list(fun(form,bool)),fun(list(fun(form,bool)),prod(list(fun(form,bool)),list(fun(form,bool))))) used:list(fun(form,bool))) unused:list(fun(form,bool)))) n:num)) ((#level:fun(prod(list(fun(form,bool)),list(fun(form,bool))),fun(num,fun(fun(form,bool),bool))) ((#,:fun(list(fun(form,bool)),fun(list(fun(form,bool)),prod(list(fun(form,bool)),list(fun(form,bool))))) used:list(fun(form,bool))) unused:list(fun(form,bool)))) m:num))))))))))))
      #|IMAGE_CLAUSE_EQ =  |- ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#clause:fun(fun(form,bool),bool) p:fun(form,bool))) (#forall:fun(fun(form,bool),bool) (\q:form. ((#==>:fun(bool,fun(bool,bool)) (#qfree:fun(form,bool) q:form)) ((#=:fun('?10,fun('?10,bool)) (f:fun(form,'?10) q:form)) (g:fun(form,'?10) q:form))))))) ((#=:fun(fun('?10,bool),fun(fun('?10,bool),bool)) ((#IMAGE:fun(fun(form,'?10),fun(fun(form,bool),fun('?10,bool))) f:fun(form,'?10)) p:fun(form,bool))) ((#IMAGE:fun(fun(form,'?10),fun(fun(form,bool),fun('?10,bool))) g:fun(form,'?10)) p:fun(form,bool))))
      #|FORMSUBST_TERMSUBST_EQ =  |- ((#=:fun(bool,fun(bool,bool)) (#forall:fun(fun(form,bool),bool) (\p:form. ((#==>:fun(bool,fun(bool,bool)) (#qfree:fun(form,bool) p:form)) ((#=:fun(form,fun(form,bool)) ((#formsubst:fun(fun(num,term),fun(form,form)) i:fun(num,term)) p:form)) ((#formsubst:fun(fun(num,term),fun(form,form)) j:fun(num,term)) p:form)))))) ((#=:fun(fun(term,term),fun(fun(term,term),bool)) (#termsubst:fun(fun(num,term),fun(term,term)) i:fun(num,term))) (#termsubst:fun(fun(num,term),fun(term,term)) j:fun(num,term))))
      #|ISARESOLVENT_SUBSUME_L =  |- (#forall:fun(fun(fun(form,bool),bool),bool) (\p:fun(form,bool). (#forall:fun(fun(fun(form,bool),bool),bool) (\p':fun(form,bool). (#forall:fun(fun(fun(form,bool),bool),bool) (\q:fun(form,bool). (#forall:fun(fun(fun(form,bool),bool),bool) (\r:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#clause:fun(fun(form,bool),bool) p:fun(form,bool))) ((#/\:fun(bool,fun(bool,bool)) (#clause:fun(fun(form,bool),bool) p':fun(form,bool))) ((#/\:fun(bool,fun(bool,bool)) (#clause:fun(fun(form,bool),bool) q:fun(form,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#subsumes:fun(fun(form,bool),fun(fun(form,bool),bool)) p':fun(form,bool)) p:fun(form,bool))) ((#isaresolvent:fun(fun(form,bool),fun(prod(fun(form,bool),fun(form,bool)),bool)) r:fun(form,bool)) ((#,:fun(fun(form,bool),fun(fun(form,bool),prod(fun(form,bool),fun(form,bool)))) p:fun(form,bool)) q:fun(form,bool)))))))) ((#\/:fun(bool,fun(bool,bool)) ((#subsumes:fun(fun(form,bool),fun(fun(form,bool),bool)) p':fun(form,bool)) r:fun(form,bool))) (#?:fun(fun(fun(form,bool),bool),bool) (\r':fun(form,bool). ((#/\:fun(bool,fun(bool,bool)) ((#isaresolvent:fun(fun(form,bool),fun(prod(fun(form,bool),fun(form,bool)),bool)) r':fun(form,bool)) ((#,:fun(fun(form,bool),fun(fun(form,bool),prod(fun(form,bool),fun(form,bool)))) p':fun(form,bool)) q:fun(form,bool)))) ((#subsumes:fun(fun(form,bool),fun(fun(form,bool),bool)) r':fun(form,bool)) r:fun(form,bool)))))))))))))))
      #|ISARESOLVENT_SUBSUME_R =  |- (#forall:fun(fun(fun(form,bool),bool),bool) (\p:fun(form,bool). (#forall:fun(fun(fun(form,bool),bool),bool) (\q:fun(form,bool). (#forall:fun(fun(fun(form,bool),bool),bool) (\q':fun(form,bool). (#forall:fun(fun(fun(form,bool),bool),bool) (\r:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#clause:fun(fun(form,bool),bool) p:fun(form,bool))) ((#/\:fun(bool,fun(bool,bool)) (#clause:fun(fun(form,bool),bool) q:fun(form,bool))) ((#/\:fun(bool,fun(bool,bool)) (#clause:fun(fun(form,bool),bool) q':fun(form,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#subsumes:fun(fun(form,bool),fun(fun(form,bool),bool)) q':fun(form,bool)) q:fun(form,bool))) ((#isaresolvent:fun(fun(form,bool),fun(prod(fun(form,bool),fun(form,bool)),bool)) r:fun(form,bool)) ((#,:fun(fun(form,bool),fun(fun(form,bool),prod(fun(form,bool),fun(form,bool)))) p:fun(form,bool)) q:fun(form,bool)))))))) ((#\/:fun(bool,fun(bool,bool)) ((#subsumes:fun(fun(form,bool),fun(fun(form,bool),bool)) q':fun(form,bool)) r:fun(form,bool))) (#?:fun(fun(fun(form,bool),bool),bool) (\r':fun(form,bool). ((#/\:fun(bool,fun(bool,bool)) ((#isaresolvent:fun(fun(form,bool),fun(prod(fun(form,bool),fun(form,bool)),bool)) r':fun(form,bool)) ((#,:fun(fun(form,bool),fun(fun(form,bool),prod(fun(form,bool),fun(form,bool)))) p:fun(form,bool)) q':fun(form,bool)))) ((#subsumes:fun(fun(form,bool),fun(fun(form,bool),bool)) r':fun(form,bool)) r:fun(form,bool)))))))))))))))
      #|ISARESOLVENT_SUBSUME =  |- (#forall:fun(fun(fun(form,bool),bool),bool) (\p:fun(form,bool). (#forall:fun(fun(fun(form,bool),bool),bool) (\p':fun(form,bool). (#forall:fun(fun(fun(form,bool),bool),bool) (\q:fun(form,bool). (#forall:fun(fun(fun(form,bool),bool),bool) (\q':fun(form,bool). (#forall:fun(fun(fun(form,bool),bool),bool) (\r:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#clause:fun(fun(form,bool),bool) p:fun(form,bool))) ((#/\:fun(bool,fun(bool,bool)) (#clause:fun(fun(form,bool),bool) p':fun(form,bool))) ((#/\:fun(bool,fun(bool,bool)) (#clause:fun(fun(form,bool),bool) q:fun(form,bool))) ((#/\:fun(bool,fun(bool,bool)) (#clause:fun(fun(form,bool),bool) q':fun(form,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#subsumes:fun(fun(form,bool),fun(fun(form,bool),bool)) p':fun(form,bool)) p:fun(form,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#subsumes:fun(fun(form,bool),fun(fun(form,bool),bool)) q':fun(form,bool)) q:fun(form,bool))) ((#isaresolvent:fun(fun(form,bool),fun(prod(fun(form,bool),fun(form,bool)),bool)) r:fun(form,bool)) ((#,:fun(fun(form,bool),fun(fun(form,bool),prod(fun(form,bool),fun(form,bool)))) p:fun(form,bool)) q:fun(form,bool)))))))))) ((#\/:fun(bool,fun(bool,bool)) ((#subsumes:fun(fun(form,bool),fun(fun(form,bool),bool)) p':fun(form,bool)) r:fun(form,bool))) ((#\/:fun(bool,fun(bool,bool)) ((#subsumes:fun(fun(form,bool),fun(fun(form,bool),bool)) q':fun(form,bool)) r:fun(form,bool))) (#?:fun(fun(fun(form,bool),bool),bool) (\r':fun(form,bool). ((#/\:fun(bool,fun(bool,bool)) ((#isaresolvent:fun(fun(form,bool),fun(prod(fun(form,bool),fun(form,bool)),bool)) r':fun(form,bool)) ((#,:fun(fun(form,bool),fun(fun(form,bool),prod(fun(form,bool),fun(form,bool)))) p':fun(form,bool)) q':fun(form,bool)))) ((#subsumes:fun(fun(form,bool),fun(fun(form,bool),bool)) r':fun(form,bool)) r:fun(form,bool))))))))))))))))))
      #|ALLRESOLVENTS_SUBSUME_L =  |- (#forall:fun(fun(fun(fun(form,bool),bool),bool),bool) (\s:fun(fun(form,bool),bool). (#forall:fun(fun(fun(fun(form,bool),bool),bool),bool) (\t:fun(fun(form,bool),bool). (#forall:fun(fun(fun(fun(form,bool),bool),bool),bool) (\u:fun(fun(form,bool),bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun(form,bool),fun(fun(fun(form,bool),bool),bool)) c:fun(form,bool)) s:fun(fun(form,bool),bool))) (#clause:fun(fun(form,bool),bool) c:fun(form,bool)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun(form,bool),fun(fun(fun(form,bool),bool),bool)) c:fun(form,bool)) t:fun(fun(form,bool),bool))) (#clause:fun(fun(form,bool),bool) c:fun(form,bool)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun(form,bool),fun(fun(fun(form,bool),bool),bool)) c:fun(form,bool)) u:fun(fun(form,bool),bool))) (#clause:fun(fun(form,bool),bool) c:fun(form,bool)))))) ((#SUBSUMES:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),bool)) s:fun(fun(form,bool),bool)) t:fun(fun(form,bool),bool)))))) ((#SUBSUMES:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),bool)) ((#UNION:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) s:fun(fun(form,bool),bool)) ((#allresolvents:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) s:fun(fun(form,bool),bool)) u:fun(fun(form,bool),bool)))) ((#allresolvents:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) t:fun(fun(form,bool),bool)) u:fun(fun(form,bool),bool))))))))))
      #|ALLRESOLVENTS_SUBSUME_R =  |- (#forall:fun(fun(fun(fun(form,bool),bool),bool),bool) (\s:fun(fun(form,bool),bool). (#forall:fun(fun(fun(fun(form,bool),bool),bool),bool) (\t:fun(fun(form,bool),bool). (#forall:fun(fun(fun(fun(form,bool),bool),bool),bool) (\u:fun(fun(form,bool),bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun(form,bool),fun(fun(fun(form,bool),bool),bool)) c:fun(form,bool)) s:fun(fun(form,bool),bool))) (#clause:fun(fun(form,bool),bool) c:fun(form,bool)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun(form,bool),fun(fun(fun(form,bool),bool),bool)) c:fun(form,bool)) t:fun(fun(form,bool),bool))) (#clause:fun(fun(form,bool),bool) c:fun(form,bool)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun(form,bool),fun(fun(fun(form,bool),bool),bool)) c:fun(form,bool)) u:fun(fun(form,bool),bool))) (#clause:fun(fun(form,bool),bool) c:fun(form,bool)))))) ((#SUBSUMES:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),bool)) t:fun(fun(form,bool),bool)) u:fun(fun(form,bool),bool)))))) ((#SUBSUMES:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),bool)) ((#UNION:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) t:fun(fun(form,bool),bool)) ((#allresolvents:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) s:fun(fun(form,bool),bool)) t:fun(fun(form,bool),bool)))) ((#allresolvents:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) s:fun(fun(form,bool),bool)) u:fun(fun(form,bool),bool))))))))))
      #|ALLRESOLVENTS_SUBSUME =  |- (#forall:fun(fun(fun(fun(form,bool),bool),bool),bool) (\s:fun(fun(form,bool),bool). (#forall:fun(fun(fun(fun(form,bool),bool),bool),bool) (\t:fun(fun(form,bool),bool). (#forall:fun(fun(fun(fun(form,bool),bool),bool),bool) (\s':fun(fun(form,bool),bool). (#forall:fun(fun(fun(fun(form,bool),bool),bool),bool) (\t':fun(fun(form,bool),bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun(form,bool),fun(fun(fun(form,bool),bool),bool)) c:fun(form,bool)) s:fun(fun(form,bool),bool))) (#clause:fun(fun(form,bool),bool) c:fun(form,bool)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun(form,bool),fun(fun(fun(form,bool),bool),bool)) c:fun(form,bool)) s':fun(fun(form,bool),bool))) (#clause:fun(fun(form,bool),bool) c:fun(form,bool)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun(form,bool),fun(fun(fun(form,bool),bool),bool)) c:fun(form,bool)) t:fun(fun(form,bool),bool))) (#clause:fun(fun(form,bool),bool) c:fun(form,bool)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun(form,bool),fun(fun(fun(form,bool),bool),bool)) c:fun(form,bool)) t':fun(fun(form,bool),bool))) (#clause:fun(fun(form,bool),bool) c:fun(form,bool)))))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSUMES:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),bool)) s:fun(fun(form,bool),bool)) s':fun(fun(form,bool),bool))) ((#SUBSUMES:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),bool)) t:fun(fun(form,bool),bool)) t':fun(fun(form,bool),bool)))))))) ((#SUBSUMES:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),bool)) ((#UNION:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) s:fun(fun(form,bool),bool)) ((#UNION:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) t:fun(fun(form,bool),bool)) ((#allresolvents:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) s:fun(fun(form,bool),bool)) t:fun(fun(form,bool),bool))))) ((#allresolvents:fun(fun(fun(form,bool),bool),fun(fun(fun(form,bool),bool),fun(fun(form,bool),bool))) s':fun(fun(form,bool),bool)) t':fun(fun(form,bool),bool))))))))))))
      #|ISARESOLVENT_TAUTOLOGY_L =  |- (#forall:fun(fun(fun(form,bool),bool),bool) (\p:fun(form,bool). (#forall:fun(fun(fun(form,bool),bool),bool) (\q:fun(form,bool). (#forall:fun(fun(fun(form,bool),bool),bool) (\r:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#clause:fun(fun(form,bool),bool) p:fun(form,bool))) ((#/\:fun(bool,fun(bool,bool)) (#clause:fun(fun(form,bool),bool) q:fun(form,bool))) ((#/\:fun(bool,fun(bool,bool)) (#tautologous:fun(fun(form,bool),bool) p:fun(form,bool))) ((#isaresolvent:fun(fun(form,bool),fun(prod(fun(form,bool),fun(form,bool)),bool)) r:fun(form,bool)) ((#,:fun(fun(form,bool),fun(fun(form,bool),prod(fun(form,bool),fun(form,bool)))) p:fun(form,bool)) q:fun(form,bool))))))) ((#\/:fun(bool,fun(bool,bool)) (#tautologous:fun(fun(form,bool),bool) r:fun(form,bool))) ((#subsumes:fun(fun(form,bool),fun(fun(form,bool),bool)) q:fun(form,bool)) r:fun(form,bool))))))))))
      #|TAUTOLOGOUS_SUBSUMES =  |- (#forall:fun(fun(fun(form,bool),bool),bool) (\p:fun(form,bool). (#forall:fun(fun(fun(form,bool),bool),bool) (\q:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#subsumes:fun(fun(form,bool),fun(fun(form,bool),bool)) p:fun(form,bool)) q:fun(form,bool))) (#tautologous:fun(fun(form,bool),bool) p:fun(form,bool)))) (#tautologous:fun(fun(form,bool),bool) q:fun(form,bool)))))))
      #|ISARESOLVENT_TAUTOLOGY_R =  |- (#forall:fun(fun(fun(form,bool),bool),bool) (\p:fun(form,bool). (#forall:fun(fun(fun(form,bool),bool),bool) (\q:fun(form,bool). (#forall:fun(fun(fun(form,bool),bool),bool) (\r:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#clause:fun(fun(form,bool),bool) p:fun(form,bool))) ((#/\:fun(bool,fun(bool,bool)) (#clause:fun(fun(form,bool),bool) q:fun(form,bool))) ((#/\:fun(bool,fun(bool,bool)) (#tautologous:fun(fun(form,bool),bool) p:fun(form,bool))) ((#isaresolvent:fun(fun(form,bool),fun(prod(fun(form,bool),fun(form,bool)),bool)) r:fun(form,bool)) ((#,:fun(fun(form,bool),fun(fun(form,bool),prod(fun(form,bool),fun(form,bool)))) q:fun(form,bool)) p:fun(form,bool))))))) ((#\/:fun(bool,fun(bool,bool)) (#tautologous:fun(fun(form,bool),bool) r:fun(form,bool))) ((#subsumes:fun(fun(form,bool),fun(fun(form,bool),bool)) q:fun(form,bool)) r:fun(form,bool))))))))))
      #|REPLACE_FROMNEW =  |- (#forall:fun(fun(fun(form,bool),bool),bool) (\cl:fun(form,bool). (#forall:fun(fun(list(fun(form,bool)),bool),bool) (\lis:list(fun(form,bool)). (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#MEM:fun(fun(form,bool),fun(list(fun(form,bool)),bool)) c:fun(form,bool)) ((#replace:fun(fun(form,bool),fun(list(fun(form,bool)),list(fun(form,bool)))) cl:fun(form,bool)) lis:list(fun(form,bool))))) ((#\/:fun(bool,fun(bool,bool)) ((#MEM:fun(fun(form,bool),fun(list(fun(form,bool)),bool)) c:fun(form,bool)) lis:list(fun(form,bool)))) ((#=:fun(fun(form,bool),fun(fun(form,bool),bool)) c:fun(form,bool)) cl:fun(form,bool))))))))))
      #|INCORPORATE_FROMNEW =  |- (#forall:fun(fun(fun(form,bool),bool),bool) (\gcl:fun(form,bool). (#forall:fun(fun(fun(form,bool),bool),bool) (\cl:fun(form,bool). (#forall:fun(fun(list(fun(form,bool)),bool),bool) (\lis:list(fun(form,bool)). (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#MEM:fun(fun(form,bool),fun(list(fun(form,bool)),bool)) c:fun(form,bool)) (((#incorporate:fun(fun(form,bool),fun(fun(form,bool),fun(list(fun(form,bool)),list(fun(form,bool))))) gcl:fun(form,bool)) cl:fun(form,bool)) lis:list(fun(form,bool))))) ((#\/:fun(bool,fun(bool,bool)) ((#MEM:fun(fun(form,bool),fun(list(fun(form,bool)),bool)) c:fun(form,bool)) lis:list(fun(form,bool)))) ((#=:fun(fun(form,bool),fun(fun(form,bool),bool)) c:fun(form,bool)) cl:fun(form,bool))))))))))))
      #|ITLIST_INCORPORATE_FROMNEW =  |- (#forall:fun(fun(fun(form,bool),bool),bool) (\gcl:fun(form,bool). (#forall:fun(fun(list(fun(form,bool)),bool),bool) (\lis:list(fun(form,bool)). (#forall:fun(fun(list(fun(form,bool)),bool),bool) (\new:list(fun(form,bool)). (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#MEM:fun(fun(form,bool),fun(list(fun(form,bool)),bool)) c:fun(form,bool)) (((#ITLIST:fun(fun(fun(form,bool),fun(list(fun(form,bool)),list(fun(form,bool)))),fun(list(fun(form,bool)),fun(list(fun(form,bool)),list(fun(form,bool))))) (#incorporate:fun(fun(form,bool),fun(fun(form,bool),fun(list(fun(form,bool)),list(fun(form,bool))))) gcl:fun(form,bool))) new:list(fun(form,bool))) lis:list(fun(form,bool))))) ((#\/:fun(bool,fun(bool,bool)) ((#MEM:fun(fun(form,bool),fun(list(fun(form,bool)),bool)) c:fun(form,bool)) new:list(fun(form,bool)))) ((#MEM:fun(fun(form,bool),fun(list(fun(form,bool)),bool)) c:fun(form,bool)) lis:list(fun(form,bool)))))))))))))
      #|UNUSED_FROMNEW =  |- (#forall:fun(fun(list(fun(form,bool)),bool),bool) (\used:list(fun(form,bool)). (#forall:fun(fun(list(fun(form,bool)),bool),bool) (\unused:list(fun(form,bool)). (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#MEM:fun(fun(form,bool),fun(list(fun(form,bool)),bool)) c:fun(form,bool)) (#SND:fun(prod(list(fun(form,bool)),list(fun(form,bool))),list(fun(form,bool))) ((#given:fun(num,fun(prod(list(fun(form,bool)),list(fun(form,bool))),prod(list(fun(form,bool)),list(fun(form,bool))))) n:num) ((#,:fun(list(fun(form,bool)),fun(list(fun(form,bool)),prod(list(fun(form,bool)),list(fun(form,bool))))) used:list(fun(form,bool))) unused:list(fun(form,bool))))))) ((#\/:fun(bool,fun(bool,bool)) ((#MEM:fun(fun(form,bool),fun(list(fun(form,bool)),bool)) c:fun(form,bool)) unused:list(fun(form,bool)))) (#?:fun(fun(num,bool),bool) (\m:num. ((#/\:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) m:num) n:num)) ((#MEM:fun(fun(form,bool),fun(list(fun(form,bool)),bool)) c:fun(form,bool)) ((#resolvents:fun(fun(form,bool),fun(list(fun(form,bool)),list(fun(form,bool)))) (#HD:fun(list(fun(form,bool)),fun(form,bool)) (#SND:fun(prod(list(fun(form,bool)),list(fun(form,bool))),list(fun(form,bool))) ((#given:fun(num,fun(prod(list(fun(form,bool)),list(fun(form,bool))),prod(list(fun(form,bool)),list(fun(form,bool))))) m:num) ((#,:fun(list(fun(form,bool)),fun(list(fun(form,bool)),prod(list(fun(form,bool)),list(fun(form,bool))))) used:list(fun(form,bool))) unused:list(fun(form,bool))))))) ((#CONS:fun(fun(form,bool),fun(list(fun(form,bool)),list(fun(form,bool)))) (#HD:fun(list(fun(form,bool)),fun(form,bool)) (#SND:fun(prod(list(fun(form,bool)),list(fun(form,bool))),list(fun(form,bool))) ((#given:fun(num,fun(prod(list(fun(form,bool)),list(fun(form,bool))),prod(list(fun(form,bool)),list(fun(form,bool))))) m:num) ((#,:fun(list(fun(form,bool)),fun(list(fun(form,bool)),prod(list(fun(form,bool)),list(fun(form,bool))))) used:list(fun(form,bool))) unused:list(fun(form,bool))))))) (#FST:fun(prod(list(fun(form,bool)),list(fun(form,bool))),list(fun(form,bool))) ((#given:fun(num,fun(prod(list(fun(form,bool)),list(fun(form,bool))),prod(list(fun(form,bool)),list(fun(form,bool))))) m:num) ((#,:fun(list(fun(form,bool)),fun(list(fun(form,bool)),prod(list(fun(form,bool)),list(fun(form,bool))))) used:list(fun(form,bool))) unused:list(fun(form,bool)))))))))))))))))))))
      #|SUB_FROMNEW =  |- (#forall:fun(fun(list(fun(form,bool)),bool),bool) (\used:list(fun(form,bool)). (#forall:fun(fun(list(fun(form,bool)),bool),bool) (\unused:list(fun(form,bool)). (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun(form,bool),fun(fun(fun(form,bool),bool),bool)) c:fun(form,bool)) ((#Sub:fun(prod(list(fun(form,bool)),list(fun(form,bool))),fun(num,fun(fun(form,bool),bool))) ((#,:fun(list(fun(form,bool)),fun(list(fun(form,bool)),prod(list(fun(form,bool)),list(fun(form,bool))))) used:list(fun(form,bool))) unused:list(fun(form,bool)))) n:num))) ((#\/:fun(bool,fun(bool,bool)) ((#MEM:fun(fun(form,bool),fun(list(fun(form,bool)),bool)) c:fun(form,bool)) unused:list(fun(form,bool)))) (#?:fun(fun(num,bool),bool) (\m:num. ((#/\:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) m:num) n:num)) ((#MEM:fun(fun(form,bool),fun(list(fun(form,bool)),bool)) c:fun(form,bool)) ((#resolvents:fun(fun(form,bool),fun(list(fun(form,bool)),list(fun(form,bool)))) (#HD:fun(list(fun(form,bool)),fun(form,bool)) (#SND:fun(prod(list(fun(form,bool)),list(fun(form,bool))),list(fun(form,bool))) ((#given:fun(num,fun(prod(list(fun(form,bool)),list(fun(form,bool))),prod(list(fun(form,bool)),list(fun(form,bool))))) m:num) ((#,:fun(list(fun(form,bool)),fun(list(fun(form,bool)),prod(list(fun(form,bool)),list(fun(form,bool))))) used:list(fun(form,bool))) unused:list(fun(form,bool))))))) ((#CONS:fun(fun(form,bool),fun(list(fun(form,bool)),list(fun(form,bool)))) (#HD:fun(list(fun(form,bool)),fun(form,bool)) (#SND:fun(prod(list(fun(form,bool)),list(fun(form,bool))),list(fun(form,bool))) ((#given:fun(num,fun(prod(list(fun(form,bool)),list(fun(form,bool))),prod(list(fun(form,bool)),list(fun(form,bool))))) m:num) ((#,:fun(list(fun(form,bool)),fun(list(fun(form,bool)),prod(list(fun(form,bool)),list(fun(form,bool))))) used:list(fun(form,bool))) unused:list(fun(form,bool))))))) (#FST:fun(prod(list(fun(form,bool)),list(fun(form,bool))),list(fun(form,bool))) ((#given:fun(num,fun(prod(list(fun(form,bool)),list(fun(form,bool))),prod(list(fun(form,bool)),list(fun(form,bool))))) m:num) ((#,:fun(list(fun(form,bool)),fun(list(fun(form,bool)),prod(list(fun(form,bool)),list(fun(form,bool))))) used:list(fun(form,bool))) unused:list(fun(form,bool)))))))))))))))))))))
      #|LEVEL_FROMNEW =  |- (#forall:fun(fun(list(fun(form,bool)),bool),bool) (\used:list(fun(form,bool)). (#forall:fun(fun(list(fun(form,bool)),bool),bool) (\unused:list(fun(form,bool)). (#forall:fun(fun(fun(form,bool),bool),bool) (\c:fun(form,bool). (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(fun(form,bool),fun(fun(fun(form,bool),bool),bool)) c:fun(form,bool)) ((#level:fun(prod(list(fun(form,bool)),list(fun(form,bool))),fun(num,fun(fun(form,bool),bool))) ((#,:fun(list(fun(form,bool)),fun(list(fun(form,bool)),prod(list(fun(form,bool)),list(fun(form,bool))))) used:list(fun(form,bool))) unused:list(fun(form,bool)))) n:num))) ((#\/:fun(bool,fun(bool,bool)) ((#MEM:fun(fun(form,bool),fun(list(fun(form,bool)),bool)) c:fun(form,bool)) unused:list(fun(form,bool)))) (#?:fun(fun(num,bool),bool) (\m:num. ((#MEM:fun(fun(form,bool),fun(list(fun(form,bool)),bool)) c:fun(form,bool)) ((#resolvents:fun(fun(form,bool),fun(list(fun(form,bool)),list(fun(form,bool)))) (#HD:fun(list(fun(form,bool)),fun(form,bool)) (#SND:fun(prod(list(fun(form,bool)),list(fun(form,bool))),list(fun(form,bool))) ((#given:fun(num,fun(prod(list(fun(form,bool)),list(fun(form,bool))),prod(list(fun(form,bool)),list(fun(form,bool))))) m:num) ((#,:fun(list(fun(form,bool)),fun(list(fun(form,bool)),prod(list(fun(form,bool)),list(fun(form,bool))))) used:list(fun(form,bool))) unused:list(fun(form,bool))))))) ((#CONS:fun(fun(form,bool),fun(list(fun(form,bool)),list(fun(form,bool)))) (#HD:fun(list(fun(form,bool)),fun(form,bool)) (#SND:fun(prod(list(fun(form,bool)),list(fun(form,bool))),list(fun(form,bool))) ((#given:fun(num,fun(prod(list(fun(form,bool)),list(fun(form,bool))),prod(list(fun(form,bool)),list(fun(form,bool))))) m:num) ((#,:fun(list(fun(form,bool)),fun(list(fun(form,bool)),prod(list(fun(form,bool)),list(fun(form,bool))))) used:list(fun(form,bool))) unused:list(fun(form,bool))))))) (#FST:fun(prod(list(fun(form,bool)),list(fun(form,bool))),list(fun(form,bool))) ((#given:fun(num,fun(prod(list(fun(form,bool)),list(fun(form,bool))),prod(list(fun(form,bool)),list(fun(form,bool))))) m:num) ((#,:fun(list(fun(form,bool)),fun(list(fun(form,bool)),prod(list(fun(form,bool)),list(fun(form,bool))))) used:list(fun(form,bool))) unused:list(fun(form,bool))))))))))))))))))))
      #|types = retval/0 form/0 term/0 list_204827/0 multiset/1 metric/1 topology/1 tybit1/1 tybit0/1 finite_prod/2 finite_diff/2 finite_sum/2 cart/2 finite_image/1 int/0 real/0 hreal/0 nadd/0 char/0 list/1 option/1 sum/2 recspace/1 num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = level break_ Sub Unused Used given step insert incorporate replace resolvents allntresolvents allresolvents SUBSUMES subsumes tautologous FIRSTN isaresolvent resproof rename FVS instance_of interp presproof resolve ~~ positive negative clause literal atom renaming ismgu mgu Unifies unifier THE unifies unify CALLORDER CRIGHT MLEFT tpcases termcases SUB1 EQV istriv Exception FF TT _261822 _261821 _261820 _dest_retval _mk_retval CONFLICTFREE SOLVE SOLVEC rightsubst loopcheck LOOPFREE OCC DOWNFROM Eqaxioms Eqaxiom_Pred Eqaxiom_Func Varpairs normal uclose === herbrand_of_prop herbrand herbase LOWMOD term_of_num canon_of_prop prop_of_model canonical terms finsat psatisfiable psatisfies pholds SKOLEM specialize SKOMOD SKOMOD1 SKOLEMIZE form_of_num num_of_form num_of_term NUMLIST unbumpmod unbumpform unbumpterm bumpform bumpterm bumpmod Skopre Skolems Skolem1 Prenex Prenex_left Prenex_right PPAT size universal prenex qfree formsubst VARIANT SETMAX termsubst interpretation equivalent entails valid satisfiable satisfies hold holds termval valuation valmod BV FV FVT Pred Fun Dom language predicates functions predicates_form functions_form functions_term ?? <-> && || True Not !! --> Atom False _204991 _204990 _204989 _204988 _dest_form _mk_form Fn V _204947 _204831 _204830 _204829 _204828 _dest_term _mk_term _dest_list_204827 _mk_list_204827 LIST_UNION morder WFP mdiff munion msing mmember mempty multiplicity multiset JOINABLE LF TREE SN WN WCR CR NORMAL RELPOW INV RSTC STC RTC RSC TC SC RC ordinal linseg inseg properly strictly antichain chain wqoset woset toset poset qoset fld differentiable contl diffl tends_real_real suminf summable sums mono subseq lim cauchy convergent tends_num_real tendsto bounded tends dorder mr1 ball mtop mdist metric ismet limpt closed neigh open topology istopology re_compl re_subset re_universe re_null re_intersect re_union re_Union psum superadmissible tailadmissible admissible CASEWISE PCROSS vector mktybit1 _100531 _dest_tybit1 _mk_tybit1 mktybit0 _100512 _dest_tybit0 _mk_tybit0 dest_finite_prod mk_finite_prod dest_finite_diff mk_finite_diff sndcart fstcart pastecart dest_finite_sum mk_finite_sum lambda $ dest_cart mk_cart dest_finite_image finite_index dimindex polynomial_function sum nsum isum product iproduct nproduct iterato iterate support monoidal neutral .. has_sup has_inf inf sup COUNTABLE >_c >=_c =_c <_c <=_c ARBITRARY INTERSECTION_OF UNION_OF pairwise list_of_set set_of_list disjoint_union product_map cartesian_product RESTRICTION EXTENSIONAL ARB CROSS HAS_SIZE CARD ITSET FINREC REST CHOICE BIJ SURJ INJ IMAGE INFINITE FINITE SING DISJOINT PSUBSET SUBSET DELETE DIFF INTERS INTER UNIONS UNION UNIV INSERT EMPTY SETSPEC GSPEC IN real_zpow prime num_lcm num_gcd num_coprime num_mod num_divides num_of_int int_lcm int_gcd int_coprime int_mod int_divides real_mod == rem div int_pow int_min int_max int_sgn int_abs int_mul int_sub int_add int_neg int_of_num int_gt int_ge int_lt int_le real_of_int int_of_real integer DECIMAL sqrt real_sgn real_min real_max real_div real_pow real_abs real_gt real_ge real_lt real_sub real_inv real_le real_mul real_add real_neg real_of_num dest_real mk_real treal_eq treal_inv treal_le treal_mul treal_add treal_neg treal_of_num hreal_inv hreal_le hreal_mul hreal_add hreal_of_num dest_hreal mk_hreal nadd_inv nadd_rinv nadd_mul nadd_add nadd_le nadd_of_num nadd_eq dest_nadd mk_nadd is_nadd dist ASCII _22943 _dest_char _mk_char list_of_seq PAIRWISE ALLPAIRS ZIP ITLIST2 ASSOC FILTER EL MAP2 ALL2 MEM ITLIST EX ALL NULL REPLICATE BUTLAST LAST MAP LENGTH REVERSE APPEND TL HD ISO CONS NIL _dest_list _mk_list SOME NONE _dest_option _mk_option OUTR OUTL INR INL _dest_sum _mk_sum FNIL FCONS CONSTR BOTTOM _dest_rec _mk_rec ZRECSPACE ZBOT ZCONSTR INJP INJF INJA INJN NUMRIGHT NUMLEFT NUMSUM NUMSND NUMFST NUMPAIR MEASURE WF minimal MOD DIV FACT - ODD EVEN MIN MAX > >= < <= EXP * + PRE BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 489
      #|Warning: inventing type variables
      #|counter_tyvar = zz_counter:'?11
      #|counter_genvar = _373539:bool
      #|
    ),
  )
}

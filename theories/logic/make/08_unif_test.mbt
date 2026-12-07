// Logic/unif.ml in its directory's load order: the test block of
// logic/unif/unif_ref_test.mbt (tools/ocaml_ref/chain_test.py), with the same golden
// (tools/ocaml_ref/Logic_unif_ref.expected).

///|
test "Logic/unif matches Logic/unif.ml" {
  @testkit.release_output()
  @unif.load()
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
      "Logic/canon", "Logic/herbrand", "Logic/fole", "Logic/unif",
    ] {
    log.show_theory_output(th)
  }
  log.show_theory_trace("Logic/unif")
  log.capture_stdout()
  // BEGIN generated theorem list
  log.attempt("LEFT_AND_EX_THM", () => sthm(@unif.thm("LEFT_AND_EX_THM")))
  log.attempt("EX_ADHOC", () => sthm(@unif.thm("EX_ADHOC")))
  log.attempt("ALL_ADHOC", () => sthm(@unif.thm("ALL_ADHOC")))
  log.attempt("WF_FINITE_LEMMA", () => sthm(@unif.thm("WF_FINITE_LEMMA")))
  log.attempt("TC_REV", () => sthm(@unif.thm("TC_REV")))
  log.attempt("WF_DISJ", () => sthm(@unif.thm("WF_DISJ")))
  log.attempt("WF_ALTERNATION", () => sthm(@unif.thm("WF_ALTERNATION")))
  log.attempt("MULTISET_FILTEREQ", () => sthm(@unif.thm("MULTISET_FILTEREQ")))
  log.attempt("WF_MULTIZIP", () => sthm(@unif.thm("WF_MULTIZIP")))
  log.attempt("WF_MEASURE_OR_NONINC", () => sthm(@unif.thm("WF_MEASURE_OR_NONINC")))
  log.attempt("WF_PROJ_EQ", () => sthm(@unif.thm("WF_PROJ_EQ")))
  log.attempt("OCC", () => sthm(@unif.thm("OCC")))
  log.attempt("LOOPFREE", () => sthm(@unif.thm("LOOPFREE")))
  log.attempt("LOOP_BREAK", () => sthm(@unif.thm("LOOP_BREAK")))
  log.attempt("LOOPFREE_PRESERVE", () => sthm(@unif.thm("LOOPFREE_PRESERVE")))
  log.attempt("LOOPFREE_PRESERVE_EQ", () => sthm(@unif.thm("LOOPFREE_PRESERVE_EQ")))
  log.attempt("LOOPFREE_WF", () => sthm(@unif.thm("LOOPFREE_WF")))
  log.attempt("LOOPFREE_WF_TERM", () => sthm(@unif.thm("LOOPFREE_WF_TERM")))
  log.attempt("LOOPCHECK_EXISTS", () => sthm(@unif.thm("LOOPCHECK_EXISTS")))
  log.attempt("loopcheck_raw", () => sthm(@unif.thm("loopcheck_raw")))
  log.attempt("loopcheck", () => sthm(@unif.thm("loopcheck")))
  log.attempt("LOOPCHECK", () => sthm(@unif.thm("LOOPCHECK")))
  log.attempt("rightsubst", () => sthm(@unif.thm("rightsubst")))
  log.attempt("SOLVE_EXISTS", () => sthm(@unif.thm("SOLVE_EXISTS")))
  log.attempt("SOLVEC_RAW", () => sthm(@unif.thm("SOLVEC_RAW")))
  log.attempt("SOLVE", () => sthm(@unif.thm("SOLVE")))
  log.attempt("CONFLICTFREE", () => sthm(@unif.thm("CONFLICTFREE")))
  log.attempt("SOLVE_PRESERVES_LOOPFREE_LEMMA", () => {
    sthm(@unif.thm("SOLVE_PRESERVES_LOOPFREE_LEMMA"))
  })
  log.attempt("SOLVE_PRESERVES_LOOPFREE", () => {
    sthm(@unif.thm("SOLVE_PRESERVES_LOOPFREE"))
  })
  log.attempt("SOLVE_PRESERVES_CONFLICTFREE_LEMMA", () => {
    sthm(@unif.thm("SOLVE_PRESERVES_CONFLICTFREE_LEMMA"))
  })
  log.attempt("SOLVE_PRESERVES_CONFLICTFREE", () => {
    sthm(@unif.thm("SOLVE_PRESERVES_CONFLICTFREE"))
  })
  log.attempt("SOLVE_PRESERVES_DEFREE", () => {
    sthm(@unif.thm("SOLVE_PRESERVES_DEFREE"))
  })
  log.attempt("SOLVE_PRESERVES_UNIFIERS", () => {
    sthm(@unif.thm("SOLVE_PRESERVES_UNIFIERS"))
  })
  log.attempt("SOLVE_WORKS_GENERAL", () => sthm(@unif.thm("SOLVE_WORKS_GENERAL")))
  log.attempt("SOLVE_WORKS", () => sthm(@unif.thm("SOLVE_WORKS")))
  log.attempt("retval_INDUCT", () => sthm(@unif.thm("retval_INDUCT")))
  log.attempt("retval_RECURSION", () => sthm(@unif.thm("retval_RECURSION")))
  log.attempt("retval_DISTINCT", () => sthm(@unif.thm("retval_DISTINCT")))
  log.attempt("ISTRIV_EXISTS", () => sthm(@unif.thm("ISTRIV_EXISTS")))
  log.attempt("istriv_raw", () => sthm(@unif.thm("istriv_raw")))
  log.attempt("istriv", () => sthm(@unif.thm("istriv")))
  log.attempt("EQV", () => sthm(@unif.thm("EQV")))
  log.attempt("EQV_IMP_OCC", () => sthm(@unif.thm("EQV_IMP_OCC")))
  log.attempt("ISTRIV_WORKS", () => sthm(@unif.thm("ISTRIV_WORKS")))
  log.attempt("SUB1", () => sthm(@unif.thm("SUB1")))
  log.attempt("WF_SUB1", () => sthm(@unif.thm("WF_SUB1")))
  log.attempt("RTC_SUB1", () => sthm(@unif.thm("RTC_SUB1")))
  log.attempt("WF_SUBCOMPONENT", () => sthm(@unif.thm("WF_SUBCOMPONENT")))
  log.attempt("WF_DESCENT", () => sthm(@unif.thm("WF_DESCENT")))
  log.attempt("termcases", () => sthm(@unif.thm("termcases")))
  log.attempt("tpcases_def", () => sthm(@unif.thm("tpcases_def")))
  log.attempt("tpcases", () => sthm(@unif.thm("tpcases")))
  log.attempt("MLEFT", () => sthm(@unif.thm("MLEFT")))
  log.attempt("CRIGHT", () => sthm(@unif.thm("CRIGHT")))
  log.attempt("CALLORDER", () => sthm(@unif.thm("CALLORDER")))
  log.attempt("PAIRED_ETA_THM", () => sthm(@unif.thm("PAIRED_ETA_THM")))
  log.attempt("WF_CRIGHT", () => sthm(@unif.thm("WF_CRIGHT")))
  log.attempt("WF_CALLORDER", () => sthm(@unif.thm("WF_CALLORDER")))
  log.attempt("UNIFY_EXISTS_RAW", () => sthm(@unif.thm("UNIFY_EXISTS_RAW")))
  log.attempt("unify_raw", () => sthm(@unif.thm("unify_raw")))
  log.attempt("unify", () => sthm(@unif.thm("unify")))
  log.attempt("unifies", () => sthm(@unif.thm("unifies")))
  log.attempt("OPTION_DISTINCT", () => sthm(@unif.thm("OPTION_DISTINCT")))
  log.attempt("OPTION_INJ", () => sthm(@unif.thm("OPTION_INJ")))
  log.attempt("TC_SUB1_IRREFL", () => sthm(@unif.thm("TC_SUB1_IRREFL")))
  log.attempt("UNIFY_OCCURS", () => sthm(@unif.thm("UNIFY_OCCURS")))
  log.attempt("UNIFY_OCCURS_PROPER", () => sthm(@unif.thm("UNIFY_OCCURS_PROPER")))
  log.attempt("GOODLOOP_UNIFIABLE", () => sthm(@unif.thm("GOODLOOP_UNIFIABLE")))
  log.attempt("BADLOOP_UNUNIFIABLE", () => sthm(@unif.thm("BADLOOP_UNUNIFIABLE")))
  log.attempt("UNIFY_WORKS_RAW", () => sthm(@unif.thm("UNIFY_WORKS_RAW")))
  log.attempt("THE", () => sthm(@unif.thm("THE")))
  log.attempt("unifier", () => sthm(@unif.thm("unifier")))
  log.attempt("ITLIST_VALMOD_LEMMA", () => sthm(@unif.thm("ITLIST_VALMOD_LEMMA")))
  log.attempt("UNIFIER_WORKS", () => sthm(@unif.thm("UNIFIER_WORKS")))
  log.attempt("UNIFIER_MGU", () => sthm(@unif.thm("UNIFIER_MGU")))
  log.attempt("UNIFY_WORKS", () => sthm(@unif.thm("UNIFY_WORKS")))
  log.attempt("UNIFY_WORKS_SIMPLE", () => sthm(@unif.thm("UNIFY_WORKS_SIMPLE")))
  log.attempt("Unifies_DEF", () => sthm(@unif.thm("Unifies_DEF")))
  log.attempt("UNIFIES", () => sthm(@unif.thm("UNIFIES")))
  log.attempt("UNIFIER_FORMPAIR_TERMLIST", () => {
    sthm(@unif.thm("UNIFIER_FORMPAIR_TERMLIST"))
  })
  log.attempt("UNIFIER_SUBTERMS", () => sthm(@unif.thm("UNIFIER_SUBTERMS")))
  log.attempt("MGU_EXISTS", () => sthm(@unif.thm("MGU_EXISTS")))
  log.attempt("mgu", () => sthm(@unif.thm("mgu")))
  log.attempt("MGU", () => sthm(@unif.thm("MGU")))
  log.attempt("FORMSUBST_TERMSUBST_LEMMA", () => {
    sthm(@unif.thm("FORMSUBST_TERMSUBST_LEMMA"))
  })
  log.attempt("ismgu", () => sthm(@unif.thm("ismgu")))
  log.attempt("ISMGU", () => sthm(@unif.thm("ISMGU")))
  log.attempt("ISMGU_MGU", () => sthm(@unif.thm("ISMGU_MGU")))
  log.attempt("renaming", () => sthm(@unif.thm("renaming")))
  log.attempt("RENAMING", () => sthm(@unif.thm("RENAMING")))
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
      #|Logic/unif quotations (666):
      #|  \226\136\128 P : (_) -> Bool, \226\136\128 Q : Bool, \226\136\128 l : List[_], (EX(P, l) && Q) == EX((x : _) => P(x) && Q, l)
      #|  \226\136\128 l : List[_], (\226\136\128 x : _, !(P : (_) -> Bool)(x) \226\134\146 (Q : (_) -> Bool)(x) == (R : (_) -> Bool)(x)) \226\134\146 !EX(P, l) \226\134\146 EX(Q, l) == EX(R, l)
      #|  \226\136\128 l : List[_], ALL((x : _) => (f : (_) -> Bool)(x) == (g : (_) -> Bool)(x), l) \226\134\146 EX(f, l) == EX(g, l)
      #|  \226\136\128 d : Num, RTC((op_lt_lt : (A, A) -> Bool), (u : (Num) -> A)((n : Num) + d), u(n))
      #|  (d : Num)
      #|  (n : Num)
      #|  \226\136\128 m : Num, \226\136\128 n : Num, m < n \226\134\146 TC((op_lt_lt : (A, A) -> Bool), (u : (Num) -> A)(n), u(m))
      #|  {(n : Num) | IN((u : (Num) -> A)(n), (s : (A) -> Bool))} == UNIV
      #|  FINITE((s : (A) -> Bool))
      #|  (s : (A) -> Bool)
      #|  (u : (Num) -> A)
      #|  \226\136\128 n : Num, IN((u : (Num) -> A)(n), (s : (A) -> Bool))
      #|  (u : (Num) -> A)
      #|  \226\136\128 `<<` : (A, A) -> Bool, \226\136\128 s : (A) -> Bool, FINITE(s) && (\226\136\128 x : A, !TC(`<<`, x, x)) && (\226\136\128 x : A, \226\136\128 y : A, `<<`(x, y) \226\134\146 IN(y, s)) \226\134\146 WF(`<<`)
      #|  ((a : Bool) == (b : Bool)) == ((a \226\134\146 b) && (b \226\134\146 a))
      #|  \226\136\128 x : A, \226\136\128 y : A, TC((u : A) => (v : A) => (R : (A, A) -> Bool)(v, u), x, y) == TC(R, y, x)
      #|  (y : A) => (P : (A) -> Bool)(y) && TC((R : (A, A) -> Bool), y, (a : A))
      #|  (a : A)
      #|  ((b : Bool) \226\134\146 (c : Bool)) \226\134\146 ((a : Bool) \226\134\146 b) \226\134\146 a \226\134\146 c
      #|  (P : (A) -> Bool)
      #|  WF((R : (A, A) -> Bool)) && WF((x : A) => (y : A) => \226\136\131 z : A, (S : (A, A) -> Bool)(x, z) && RTC(R, z, y)) \226\134\146 WF((x : A) => (y : A) => R(x, y) || S(x, y))
      #|  (a : A)
      #|  (b : A)
      #|  (b : A)
      #|  (a : A)
      #|  (P : (A, A) -> Bool)((b : A), (a : A)) && (s : ((A, A)) -> Bool)((a, b))
      #|  (b : A)
      #|  (y : A) => (s : ((A, A)) -> Bool)((y, (a : A)))
      #|  (a : A)
      #|  (b : A)
      #|  (b : A)
      #|  (y : A) => (s : ((A, A)) -> Bool)((y, (a : A)))
      #|  (a : A)
      #|  (b0 : A)
      #|  \226\136\131 y : A, (R : (A, A) -> Bool)(y, (b0 : A)) && (s : ((A, A)) -> Bool)((y, (a : A)))
      #|  (b0 : A)
      #|  (a : A)
      #|  (s : ((A, A)) -> Bool)(((b0 : A), (a : A)))
      #|  (P : (A, A) -> Bool)((a : A), (b0 : A))
      #|  (b0 : A)
      #|  (a : A)
      #|  (x : A) => \226\136\131 y : A, (s : ((A, A)) -> Bool)((x, y)) || s((y, x))
      #|  (s : ((A, A)) -> Bool)
      #|  WF((x : A) => (y : A) => (R : (A, A) -> Bool)(x, y) || (S : (A, A) -> Bool)(x, y)) && (\226\136\128 x : A, \226\136\128 y : A, \226\136\128 z : A, !((P : (A, A) -> Bool)(x, y) && P(y, z))) \226\134\146 WF(GABS((f : ((A, A), (A, A)) -> Bool) => \226\136\128 x1 : A, \226\136\128 y1 : A, GEQ(f((x1, y1)), GABS((f : ((A, A)) -> Bool) => \226\136\128 x2 : A, \226\136\128 y2 : A, GEQ(f((x2, y2)), S(x1, x2) && S(y1, y2) || R(x1, x2) && y1 == y2 || P(x2, y2) && x1 == y2 && x2 == y1)))))
      #|  (l : List[A])
      #|  (l : List[A])
      #|  {(a : A) | MEM(a, CONS((h : A), (t : List[A])))} == INSERT(h, {(a : A) | MEM(a, t)})
      #|  {(a : A) | MEM(a, NIL)} == {}
      #|  (l : List[A])
      #|  (l : List[A])
      #|  {(a : A) | MEM(a, (l : List[A]))}
      #|  ((b : Bool) \226\134\146 (c : Bool)) && (a : Bool) \226\134\146 a == b \226\134\146 c
      #|  (x : A) => LENGTH(FILTER(op_eq(x), (l : List[A])))
      #|  multiplicity(multiset((x : A) => LENGTH(FILTER(op_eq(x), (l : List[A])))), (a : A)) == LENGTH(FILTER(op_eq(a), l))
      #|  :A
      #|  :List[A]
      #|  \226\136\128 a : A, \226\136\128 l : List[A], !(LENGTH(FILTER(op_eq(a), l)) == 0) \226\134\146 MEM(a, l)
      #|  multiset((x : A) => LENGTH(FILTER(op_eq(x), (m : List[A]))))
      #|  (a : A)
      #|  multiset((x : A) => LENGTH(FILTER(op_eq(x), (l : List[A]))))
      #|  (m : List[A])
      #|  (l : List[A])
      #|  (a : A)
      #|  (l : List[A]) => multiset((x : A) => LENGTH(FILTER(op_eq(x), l)))
      #|  WF((R : (A, A) -> Bool)) \226\134\146 WF((l1 : List[A]) => (l2 : List[A]) => \226\136\131 h : A, \226\136\131 t : List[A], \226\136\131 l0 : List[A], l2 == CONS(h, t) && l1 == APPEND(l0, t) && (\226\136\128 k : A, MEM(k, l0) \226\134\146 R(k, h)))
      #|  (b : A)
      #|  (b : A)
      #|  (a : A)
      #|  (a : A)
      #|  TC((R : (A, A) -> Bool), (b : A), (a : A))
      #|  (m : (A) -> Num)((b : A)) <= m((a : A))
      #|  (b : A)
      #|  (y : A) => TC((R : (A, A) -> Bool), y, (a : A)) && (P : (A) -> Bool)(y)
      #|  \226\136\131 y : A, (R : (A, A) -> Bool)(y, (a : A)) && (P : (A) -> Bool)(y)
      #|  (a : A)
      #|  (P : (A) -> Bool)
      #|  (m : (A) -> Num)
      #|  (P : (A) -> Bool)
      #|  \226\136\128 R : (A, A) -> Bool, \226\136\128 m : (A) -> Num, WF(R) && (\226\136\128 x : A, \226\136\128 y : A, R(x, y) \226\134\146 m(x) <= m(y)) \226\134\146 WF((x : A) => (y : A) => MEASURE(m, x, y) || R(x, y))
      #|  (s : (Num) -> (A, B))(SUC((n : Num)))
      #|  (s : (Num) -> (A, B))((n : Num))
      #|  (n : Num)
      #|  FST((s : (Num) -> (A, B))((n : Num)))
      #|  (n : Num)
      #|  (n : Num)
      #|  FST((s : (Num) -> (A, B))(0)) == FST(s((n : Num)))
      #|  (n : Num)
      #|  o(SND, (s : (Num) -> (A, B)))
      #|  (s : (Num) -> (A, B))(SUC(0))
      #|  (s : (Num) -> (A, B))(0)
      #|  0
      #|  FST((s : (Num) -> (A, B))(0))
      #|  (s : (Num) -> (A, B))
      #|  (\226\136\128 x : A, (P : (A) -> Bool)(x) \226\134\146 WF((R : (A, B, B) -> Bool)(x))) \226\134\146 WF(GABS((f : ((A, B), (A, B)) -> Bool) => \226\136\128 x' : A, \226\136\128 y' : B, GEQ(f((x', y')), GABS((f : ((A, B)) -> Bool) => \226\136\128 x : A, \226\136\128 y : B, GEQ(f((x, y)), P(x) && x' == x && R(x, y', y))))))
      #|  (OCC : (List[(Num, Term)], Num, Num) -> Bool)((env : List[(Num, Term)]), (x : Num), (y : Num)) == (\226\136\131 t : Term, MEM((x, t), env) && IN(y, FVT(t)))
      #|  (LOOPFREE : (List[(Num, Term)]) -> Bool)((env : List[(Num, Term)])) == (\226\136\128 z : Num, !TC(OCC(env), z, z))
      #|  (s : Term)
      #|  OCC(CONS(((x : Num), (t : Term)), (env : List[(Num, Term)])), (v : Num), (z : Num))
      #|  (y : Num)
      #|  (a : Bool) \226\134\146 !a \226\134\146 (b : Bool)
      #|  !TC(OCC((env : List[(Num, Term)])), (u : Num), (z : Num))
      #|  (s : Term)
      #|  OCC(CONS(((x : Num), (t : Term)), (env : List[(Num, Term)])), (v : Num), (z : Num))
      #|  TC(OCC((env : List[(Num, Term)])), (u : Num), (v : Num))
      #|  !TC(OCC((env : List[(Num, Term)])), (u : Num), (v : Num))
      #|  (s : Term)
      #|  OCC(CONS(((x : Num), (t : Term)), (env : List[(Num, Term)])), (u : Num), (v : Num))
      #|  ((a : Bool) && !(b : Bool) \226\134\146 (c : Bool)) == (a \226\134\146 !b \226\134\146 c)
      #|  \226\136\128 env : List[(Num, Term)], \226\136\128 x : Num, \226\136\128 t : Term, \226\136\128 u : Num, \226\136\128 v : Num, TC(OCC(CONS((x, t), env)), u, v) && !TC(OCC(env), u, v) \226\134\146 (\226\136\131 y : Num, RTC(OCC(env), u, x) && IN(y, FVT(t)) && RTC(OCC(env), y, v))
      #|  LOOPFREE((env : List[(Num, Term)])) && !(\226\136\131 y : Num, IN(y, FVT((t : Term))) && RTC(OCC(env), y, (x : Num))) \226\134\146 LOOPFREE(CONS((x, t), env))
      #|  RTC(OCC((env : List[(Num, Term)])), (y : Num), (x : Num))
      #|  (t : Term)
      #|  (y : Num)
      #|  (x : Num)
      #|  (y : Num)
      #|  ((a : Bool) && !(c : Bool) \226\134\146 (b : Bool)) && (c \226\134\146 !b) \226\134\146 a \226\134\146 b == !c
      #|  LOOPFREE((env : List[(Num, Term)])) \226\134\146 LOOPFREE(CONS(((x : Num), (t : Term)), env)) == !(\226\136\131 y : Num, IN(y, FVT(t)) && RTC(OCC(env), y, x))
      #|  (env : List[(Num, Term)])
      #|  (env : List[(Num, Term)])
      #|  set_of_list(MAP(FST, (env : List[(Num, Term)])))
      #|  \226\136\128 env : List[(Num, Term)], LOOPFREE(env) \226\134\146 WF((x : Num) => (y : Num) => OCC(env, y, x))
      #|  (n : Num) => (s : (Num) -> Term)(SUC(n))
      #|  (x : (Num) -> Num)
      #|  (x : (Num) -> Num)
      #|  (s : (Num) -> Term)
      #|  (!(a : Bool) \226\134\146 !(b : Bool)) == (b \226\134\146 a)
      #|  \226\136\128 env : List[(Num, Term)], LOOPFREE(env) \226\134\146 WF((s : Term) => (t : Term) => \226\136\131 y : Num, IN(y, FVT(t)) && MEM((y, s), env))
      #|  \226\136\128 env : List[(Num, Term)], \226\136\128 x : Num, LOOPFREE(env) \226\134\146 (\226\136\131 loopcheck : (Term) -> Bool, \226\136\128 t : Term, loopcheck(t) == (\226\136\131 y : Num, IN(y, FVT(t)) && (y == x || (\226\136\131 s : Term, MEM((y, s), env) && loopcheck(s)))))
      #|  \226\136\128 env : List[(Num, Term)], \226\136\128 x : Num, LOOPFREE(env) \226\134\146 (\226\136\128 x : Num, \226\136\128 y : Num, loopcheck(env, x, V(y)) == (y == x || (\226\136\131 s : Term, MEM((y, s), env) && loopcheck(env, x, s)))) && (\226\136\128 f : Num, \226\136\128 args : List[Term], loopcheck(env, x, Fn(f, args)) == EX(loopcheck(env, x), args))
      #|  (y : Num)
      #|  ((a : Bool) \226\134\146 (b : Bool) == (c : Bool)) \226\134\146 (a && b) == (a && c)
      #|  (x : Num) == (y : Num)
      #|  ((a : Bool) \226\134\146 (b : Bool) == (c : Bool)) \226\134\146 (a && b) == (a && c)
      #|  (t : Term)
      #|  (t : Term)
      #|  (t : Term)
      #|  \226\136\131 y : Num, IN(y, FVT((t : Term))) && RTC(OCC((env : List[(Num, Term)])), y, (x : Num))
      #|  \226\136\128 env : List[(Num, Term)], \226\136\128 x : Num, \226\136\128 t : Term, LOOPFREE(env) \226\134\146 loopcheck(env, x, t) == !LOOPFREE(CONS((x, t), env))
      #|  (rightsubst : ((Num, Term), (Num, Term)) -> (Num, Term))(((x : Num), (t : Term)), ((y : Num), (s : Term))) == (y, termsubst((z : Num) => if z == x { t } else { V(z) }, s))
      #|  (b : Bool)
      #|  (if (b : Bool) { (x : _) } else { (y : _) }) == (if !b { y } else { x })
      #|  \226\136\131 SOLVE : ((List[(Num, Term)], List[(Num, Term)])) -> List[(Num, Term)], \226\136\128 pr : (List[(Num, Term)], List[(Num, Term)]), SOLVE(pr) == (if SND(pr) == NIL { FST(pr) } else { SOLVE((CONS(HD(SND(pr)), MAP(rightsubst(HD(SND(pr))), FST(pr))), MAP(rightsubst(HD(SND(pr))), TL(SND(pr))))) })
      #|  (SOLVE : (List[(Num, Term)], List[(Num, Term)]) -> List[(Num, Term)])((sol : List[(Num, Term)]), (uns : List[(Num, Term)])) == SOLVEC((sol, uns))
      #|  (\226\136\128 sol : List[(Num, Term)], SOLVE(sol, NIL) == sol) && (\226\136\128 sol : List[(Num, Term)], \226\136\128 p : (Num, Term), \226\136\128 oth : List[(Num, Term)], SOLVE(sol, CONS(p, oth)) == SOLVE(CONS(p, MAP(rightsubst(p), sol)), MAP(rightsubst(p), oth)))
      #|  (CONFLICTFREE : (List[(Num, Term)]) -> Bool)((l : List[(Num, Term)])) == (\226\136\128 x : Num, LENGTH(FILTER(GABS((f : ((Num, Term)) -> Bool) => \226\136\128 y : Num, \226\136\128 s : Term, GEQ(f((y, s)), y == x)), l)) <= 1)
      #|  (x : Num)
      #|  (z : Num)
      #|  IN((v : Num), FVT((p : Term)))
      #|  (s : Term)
      #|  (y : Num)
      #|  (p : Term)
      #|  (v : Num)
      #|  (u : Num)
      #|  (oth : List[(Num, Term)])
      #|  (t : Term)
      #|  (x : Num)
      #|  \226\136\128 p : (Num, Term), \226\136\128 oth : List[(Num, Term)], \226\136\128 x : Num, \226\136\128 y : Num, TC(OCC(MAP(rightsubst(p), oth)), x, y) \226\134\146 TC(OCC(CONS(p, oth)), x, y)
      #|  \226\136\128 p : (Num, Term), \226\136\128 oth : List[(Num, Term)], LOOPFREE(CONS(p, oth)) \226\134\146 LOOPFREE(MAP(rightsubst(p), oth))
      #|  \226\136\128 p : (Num, Term), \226\136\128 x : Num, o(GABS((f : ((Num, Term)) -> Bool) => \226\136\128 y : Num, \226\136\128 s : Term, GEQ(f((y, s)), y == x)), rightsubst(p)) == GABS((f : ((Num, Term)) -> Bool) => \226\136\128 y : Num, \226\136\128 s : Term, GEQ(f((y, s)), y == x))
      #|  CONFLICTFREE(APPEND((sol : List[(Num, Term)]), CONS((p : (Num, Term)), (oth : List[(Num, Term)])))) \226\134\146 CONFLICTFREE(APPEND(CONS(p, MAP(rightsubst(p), sol)), MAP(rightsubst(p), oth)))
      #|  (w : Num)
      #|  (r : Term) == SND((p : (Num, Term)))
      #|  (z : Num) == FST((p : (Num, Term)))
      #|  (u : Term)
      #|  (p : (Num, Term))
      #|  MEM(((y : Num), (s : Term)), APPEND(CONS((p : (Num, Term)), MAP(rightsubst(p), (sol : List[(Num, Term)]))), MAP(rightsubst(p), (oth : List[(Num, Term)]))))
      #|  (t : Term)
      #|  (!(a : Bool) \226\134\146 !(b : Bool)) == (b \226\134\146 a)
      #|  (x : Num)
      #|  LOOPFREE(CONS(((x : Num), (t : Term)), (oth : List[(Num, Term)])))
      #|  (z : Num)
      #|  MEM(((y : Num), (s : Term)), APPEND(CONS(((x : Num), (t : Term)), MAP(rightsubst((x, t)), (sol : List[(Num, Term)]))), MAP(rightsubst((x, t)), (oth : List[(Num, Term)]))))
      #|  (p : (Num, Term))
      #|  \226\136\128 x : Num, (\226\136\131 t : Term, MEM((x, t), CONS((p : (Num, Term)), MAP(rightsubst(p), (sol : List[(Num, Term)]))))) == (\226\136\131 t : Term, MEM((x, t), CONS(p, sol)))
      #|  LOOPFREE(CONS((p : (Num, Term)), (oth : List[(Num, Term)]))) && (\226\136\128 x : Num, \226\136\128 y : Num, \226\136\128 s : Term, \226\136\128 t : Term, MEM((x, t), (sol : List[(Num, Term)])) && MEM((y, s), APPEND(sol, CONS(p, oth))) \226\134\146 !IN(x, FVT(s))) \226\134\146 (\226\136\128 x : Num, \226\136\128 y : Num, \226\136\128 s : Term, \226\136\128 t : Term, MEM((x, t), CONS(p, MAP(rightsubst(p), sol))) && MEM((y, s), APPEND(CONS(p, MAP(rightsubst(p), sol)), MAP(rightsubst(p), oth))) \226\134\146 !IN(x, FVT(s)))
      #|  (\226\136\128 x : _, \226\136\128 t : _, \226\136\128 y : _, \226\136\128 s : _, (P : (_, _) -> Bool)(y, s) && x == y && t == (f : (_) -> _)(s) \226\134\146 (Q : (_, _) -> Bool)(x, t)) == (\226\136\128 x : _, \226\136\128 t : _, \226\136\128 s : _, P(x, s) \226\134\146 Q(x, f(s)))
      #|  ((x : Num) => termsubst((i : (Num) -> Term), if x == (y : Num) { (s : Term) } else { V(x) })) == i
      #|  (s : Term)
      #|  (y : Num)
      #|  (p : (Num, Term))
      #|  (p : (Num, Term))
      #|  ((a : Bool) \226\134\146 (b : Bool) == (c : Bool)) \226\134\146 (a && b) == (a && c)
      #|  ((a : Bool) || (b : Bool) \226\134\146 (c : Bool)) == ((a \226\134\146 c) && (b \226\134\146 c))
      #|  (l : List[(Num, Term)])
      #|  APPEND((sol : List[(Num, Term)]), (oth : List[(Num, Term)]))
      #|  ((a : Bool) || (b : Bool) || (c : Bool)) == (b || a || c)
      #|  (\226\136\128 x : Num, \226\136\128 t : Term, MEM((x, t), APPEND((sol : List[(Num, Term)]), CONS((p : (Num, Term)), (oth : List[(Num, Term)])))) \226\134\146 (i : (Num) -> Term)(x) == termsubst(i, t)) == (\226\136\128 x : Num, \226\136\128 t : Term, MEM((x, t), APPEND(CONS(p, MAP(rightsubst(p), sol)), MAP(rightsubst(p), oth))) \226\134\146 i(x) == termsubst(i, t))
      #|  (sol : List[(Num, Term)])
      #|  \226\136\128 n : Num, \226\136\128 env : List[(Num, Term)], \226\136\128 sol : List[(Num, Term)], LENGTH(env) == n && LOOPFREE(env) && CONFLICTFREE(APPEND(sol, env)) && (\226\136\128 x : Num, \226\136\128 y : Num, \226\136\128 s : Term, \226\136\128 t : Term, MEM((x, t), sol) && MEM((y, s), APPEND(sol, env)) \226\134\146 !IN(x, FVT(s))) \226\134\146 CONFLICTFREE(SOLVE(sol, env)) && (\226\136\128 i : (Num) -> Term, (\226\136\128 x : Num, \226\136\128 t : Term, MEM((x, t), APPEND(sol, env)) \226\134\146 i(x) == termsubst(i, t)) == (\226\136\128 x : Num, \226\136\128 t : Term, MEM((x, t), SOLVE(sol, env)) \226\134\146 i(x) == termsubst(i, t))) && (\226\136\128 x : Num, \226\136\128 y : Num, \226\136\128 s : Term, \226\136\128 t : Term, MEM((x, t), SOLVE(sol, env)) && MEM((y, s), SOLVE(sol, env)) \226\134\146 !IN(x, FVT(s)))
      #|  \226\136\128 x : Num, \226\136\128 t : Term, MEM((x, t), (env : List[(Num, Term)])) == MEM((x, t), APPEND(NIL, env))
      #|  \226\136\128 env : List[(Num, Term)], LOOPFREE(env) && CONFLICTFREE(env) \226\134\146 CONFLICTFREE(SOLVE(NIL, env)) && (\226\136\128 i : (Num) -> Term, (\226\136\128 x : Num, \226\136\128 t : Term, MEM((x, t), env) \226\134\146 i(x) == termsubst(i, t)) == (\226\136\128 x : Num, \226\136\128 t : Term, MEM((x, t), SOLVE(NIL, env)) \226\134\146 i(x) == termsubst(i, t))) && (\226\136\128 x : Num, \226\136\128 y : Num, \226\136\128 s : Term, \226\136\128 t : Term, MEM((x, t), SOLVE(NIL, env)) && MEM((y, s), SOLVE(NIL, env)) \226\134\146 !IN(x, FVT(s)))
      #|  (y : Num) == (z : Num)
      #|  (s : Term)
      #|  (y : Num)
      #|  (h : (Num, Term))
      #|  (h : (Num, Term))
      #|  (env : List[(Num, Term)])
      #|  (env : List[(Num, Term)])
      #|  (z : Num)
      #|  \226\136\128 x : Num, LENGTH(FILTER(GABS((f : ((Num, Term)) -> Bool) => \226\136\128 y : Num, \226\136\128 s : Term, GEQ(f((y, s)), y == x)), (env : List[(Num, Term)]))) <= 1
      #|  MEM((z : Num), MAP(FST, (env : List[(Num, Term)])))
      #|  (w : Num)
      #|  select((y : Num) => (z : Num) == y && MEM(y, MAP(FST, (env : List[(Num, Term)])))) == z
      #|  (z : Num)
      #|  (z : Num)
      #|  \226\136\128 env : List[(Num, Term)], \226\136\128 x : Num, LOOPFREE(env) && CONFLICTFREE(env) \226\134\146 (\226\136\131 istriv : (Term) -> Retval, \226\136\128 t : Term, istriv(t) == (if t == V(x) { TT } else { if (\226\136\131 y : Num, t == V(y) && MEM(y, MAP(FST, env))) { istriv(ASSOC(select((y : Num) => t == V(y) && MEM(y, MAP(FST, env))), env)) } else { if IN(x, FVT(t)) { Exception } else { if (\226\136\131 y : Num, \226\136\131 s : Term, IN(y, FVT(t)) && MEM((y, s), env) && !(istriv(s) == FF)) { Exception } else { FF } } } }))
      #|  CONFLICTFREE((t : List[(Num, Term)]))
      #|  MEM(((y : Num), (s : Term)))
      #|  !(SUC((n : Num)) <= 1) == !(n == 0)
      #|  (y : Num)
      #|  ((b : Bool) \226\134\146 !(a : Bool)) \226\134\146 a \226\134\146 ((c : Bool) || b) == c
      #|  (x : Num) == (y : Num)
      #|  (t : Term)
      #|  (x : Num)
      #|  (h : (Num, Term))
      #|  (h : (Num, Term))
      #|  (env : List[(Num, Term)])
      #|  (env : List[(Num, Term)])
      #|  MEM((y : Num), MAP(FST, (env : List[(Num, Term)])))
      #|  \226\136\128 s : Term, MEM(((y : Num), s), (env : List[(Num, Term)])) == (s == ASSOC(y, env))
      #|  (w : Num)
      #|  select((z : Num) => (y : Num) == z && MEM(z, MAP(FST, (env : List[(Num, Term)])))) == y
      #|  (y : Num)
      #|  \226\136\131 y : Num, (t : Term) == V(y) && MEM(y, MAP(FST, (env : List[(Num, Term)])))
      #|  !IN((x : Num), FVT((t : Term)))
      #|  (t : Term)
      #|  !IN((x : Num), FVT(Fn((f : Num), (args : List[Term]))))
      #|  IN((x : Num), FVT(Fn((f : Num), (args : List[Term]))))
      #|  (a : Bool) \226\134\146 !a \226\134\146 (b : Bool)
      #|  !EX((a : Term) => !(istriv((env : List[(Num, Term)]), (x : Num), a) == FF), (args : List[Term]))
      #|  IN((x : Num), FVT(Fn((f : Num), (args : List[Term]))))
      #|  (env : List[(Num, Term)])
      #|  (env : List[(Num, Term)])
      #|  (a : Bool) \226\134\146 !a \226\134\146 (b : Bool)
      #|  !MEM((y : Num), MAP(FST, (env : List[(Num, Term)])))
      #|  (w : Num)
      #|  \226\136\128 env : List[(Num, Term)], \226\136\128 x : Num, LOOPFREE(env) && CONFLICTFREE(env) \226\134\146 (\226\136\128 x : Num, \226\136\128 y : Num, istriv(env, x, V(y)) == (if y == x { TT } else { if MEM(y, MAP(FST, env)) { istriv(env, x, ASSOC(y, env)) } else { FF } })) && (\226\136\128 f : Num, \226\136\128 args : List[Term], istriv(env, x, Fn(f, args)) == (if EX((a : Term) => !(istriv(env, x, a) == FF), args) { Exception } else { FF }))
      #|  (EQV : (List[(_, Term)], _, Num) -> Bool)((env : List[(_, Term)]), (x : _), (y : Num)) == MEM((x, V(y)), env)
      #|  \226\136\128 env : List[(Num, Term)], \226\136\128 x : Num, \226\136\128 y : Num, EQV(env, x, y) \226\134\146 OCC(env, x, y)
      #|  (z : Num)
      #|  (z : Num)
      #|  \226\136\131 y : Num, (s : Term) == V(y) && RTC(EQV((env : List[(Num, Term)])), y, (x : Num))
      #|  (s : Term)
      #|  ((a : Bool) \226\134\146 (b : Bool) == (c : Bool)) \226\134\146 (a && b) == (a && c)
      #|  (s : Term)
      #|  (y : Num) == (x : Num)
      #|  ((a : Bool) \226\134\146 (b : Bool) == (c : Bool)) \226\134\146 (a && b) == (a && c)
      #|  (y : Num)
      #|  \226\136\131 y : Num, IN(y, FVT((t : Term))) && RTC(OCC((env : List[(Num, Term)])), y, (x : Num))
      #|  IN((x : Num), FVT((t : Term)))
      #|  (y : Num) == (x : Num)
      #|  (y : Num)
      #|  (!(a : Bool) \226\134\146 !(b : Bool)) == (b \226\134\146 a)
      #|  !(\226\136\131 y : Num, (t : Term) == V(y) && MEM(y, MAP(FST, (env : List[(Num, Term)]))))
      #|  !(\226\136\131 y : Num, (t : Term) == V(y) && RTC(EQV((env : List[(Num, Term)])), y, (x : Num)))
      #|  CONFLICTFREE((t : List[(Num, Term)]))
      #|  MEM(((z : Num), (s : Term)))
      #|  !(SUC((n : Num)) <= 1) == !(n == 0)
      #|  (z : Num)
      #|  ((b : Bool) \226\134\146 !(a : Bool)) \226\134\146 a \226\134\146 ((c : Bool) || b) == c
      #|  (x : Num) == (z : Num)
      #|  (t : Term)
      #|  (x : Num)
      #|  (h : (Num, Term))
      #|  (h : (Num, Term))
      #|  (env : List[(Num, Term)])
      #|  (env : List[(Num, Term)])
      #|  MEM((z : Num), MAP(FST, (env : List[(Num, Term)])))
      #|  \226\136\128 s : Term, MEM(((z : Num), s), (env : List[(Num, Term)])) == (s == ASSOC(z, env))
      #|  (x : Num) == (z : Num)
      #|  (y : Num) == (z : Num)
      #|  (s : Term)
      #|  (y : Num)
      #|  (h : (Num, Term))
      #|  (h : (Num, Term))
      #|  (env : List[(Num, Term)])
      #|  (env : List[(Num, Term)])
      #|  (z : Num)
      #|  MEM((z : Num), MAP(FST, (env : List[(Num, Term)])))
      #|  (z : Num)
      #|  ASSOC((z : Num), (env : List[(Num, Term)]))
      #|  (w : Num)
      #|  select((y : Num) => (z : Num) == y && MEM(y, MAP(FST, (env : List[(Num, Term)])))) == z
      #|  (z : Num)
      #|  \226\136\131 y : Num, (t : Term) == V(y) && MEM(y, MAP(FST, (env : List[(Num, Term)])))
      #|  (t : Term) == V((x : Num))
      #|  (t : Term)
      #|  \226\136\128 env : List[(Num, Term)], \226\136\128 x : Num, \226\136\128 t : Term, LOOPFREE(env) && CONFLICTFREE(env) \226\134\146 istriv(env, x, t) == (if (\226\136\131 y : Num, t == V(y) && RTC(EQV(env), y, x)) { TT } else { if (\226\136\131 y : Num, IN(y, FVT(t)) && RTC(OCC(env), y, x)) { Exception } else { FF } })
      #|  (SUB1 : (Term, Term) -> Bool)((s : Term), (t : Term)) == (\226\136\131 f : Num, \226\136\131 args : List[Term], t == Fn(f, args) && MEM(s, args))
      #|  WF(SUB1)
      #|  \226\136\131 y : Term, RTC(SUB1, V((x : Num)), y) && MEM(y, (l : List[Term]))
      #|  \226\136\128 x : Num, \226\136\128 t : Term, RTC(SUB1, V(x), t) == IN(x, FVT(t))
      #|  LOOPFREE((env : List[(Num, Term)])) \226\134\146 WF((s : Term) => (t : Term) => \226\136\131 x : Num, MEM((x, s), env) && RTC(SUB1, V(x), t))
      #|  LOOPFREE((env : List[(Num, Term)])) \226\134\146 WF((s : Term) => (t : Term) => (\226\136\131 x : Num, t == V(x) && MEM((x, s), env)) || (\226\136\131 f : Num, \226\136\131 args : List[Term], t == Fn(f, args) && MEM(s, args)))
      #|  (termcases : ((Num) -> _, (Num, List[Term]) -> _, Term) -> _)((cv : (Num) -> _), (cf : (Num, List[Term]) -> _), V((v : Num))) == cv(v) && termcases(cv, cf, Fn((f : Num), (args : List[Term]))) == cf(f, args)
      #|  (tpcases : ((Num, List[Term], Num, List[Term]) -> _, (Num, Term) -> _, (Num, List[Term], Num) -> _, (Term, Term)) -> _)((c1 : (Num, List[Term], Num, List[Term]) -> _), (c2 : (Num, Term) -> _), (c3 : (Num, List[Term], Num) -> _), ((t1 : Term), (t2 : Term))) == termcases((v1 : Num) => termcases((v2 : Num) => c2(v1, V(v2)), (f2 : Num) => (args2 : List[Term]) => c2(v1, Fn(f2, args2)), t2), (f1 : Num) => (args1 : List[Term]) => termcases((v2 : Num) => c3(f1, args1, v2), (f2 : Num) => (args2 : List[Term]) => c1(f1, args1, f2, args2), t2), t1)
      #|  (t2 : Term)
      #|  (t2 : Term)
      #|  tpcases((c1 : (Num, List[Term], Num, List[Term]) -> _), (c2 : (Num, Term) -> _), (c3 : (Num, List[Term], Num) -> _), (Fn((f1 : Num), (args1 : List[Term])), Fn((f2 : Num), (args2 : List[Term])))) == c1(f1, args1, f2, args2) && tpcases(c1, c2, c3, (V((v1 : Num)), (t2 : Term))) == c2(v1, t2) && tpcases(c1, c2, c3, (Fn(f1, args1), V((v2 : Num)))) == c3(f1, args1, v2)
      #|  (MLEFT : ((List[(Num, Term)], List[(Term, Term)])) -> Num)(((env : List[(Num, Term)]), (eqs : List[(Term, Term)]))) == CARD(UNION(FVT(Fn(0, MAP(FST, eqs))), UNION(FVT(Fn(0, MAP(SND, eqs))), UNION(FVT(Fn(0, MAP(SND, env))), FVT(Fn(0, MAP(o(V, FST), env))))))) - CARD(FVT(Fn(0, MAP(o(V, FST), env))))
      #|  (CRIGHT : ((List[(Num, Term)], List[(Term, Term)]), (List[(Num, Term)], List[(Term, Term)])) -> Bool)(((env' : List[(Num, Term)]), (eqs' : List[(Term, Term)])), ((env : List[(Num, Term)]), (eqs : List[(Term, Term)]))) == (LOOPFREE(env) && env' == env && ((\226\136\131 f : Num, \226\136\131 args1 : List[Term], \226\136\131 args2 : List[Term], \226\136\131 oth : List[(Term, Term)], LENGTH(args1) == LENGTH(args2) && eqs == CONS((Fn(f, args1), Fn(f, args2)), oth) && eqs' == APPEND(ZIP(args1, args2), oth)) || (\226\136\131 x : Num, \226\136\131 t : Term, \226\136\131 oth : List[(Term, Term)], eqs == CONS((V(x), t), oth) && (MEM(x, MAP(FST, env)) && eqs' == CONS((ASSOC(x, env), t), oth) || !MEM(x, MAP(FST, env)) && istriv(env, x, t) == TT && eqs' == oth)) || (\226\136\131 x : Num, \226\136\131 f : Num, \226\136\131 args : List[Term], \226\136\131 oth : List[(Term, Term)], eqs == CONS((Fn(f, args), V(x)), oth) && eqs' == CONS((V(x), Fn(f, args)), oth))))
      #|  (CALLORDER : ((List[(Num, Term)], List[(Term, Term)]), (List[(Num, Term)], List[(Term, Term)])) -> Bool)(((env' : List[(Num, Term)]), (eqs' : List[(Term, Term)])), ((env : List[(Num, Term)]), (eqs : List[(Term, Term)]))) == (MEASURE(MLEFT, (env', eqs'), (env, eqs)) || CRIGHT((env', eqs'), (env, eqs)))
      #|  \226\136\128 g : ((A, B)) -> C, GABS((f : ((A, B)) -> C) => \226\136\128 p1 : A, \226\136\128 p2 : B, GEQ(f((p1, p2)), g((p1, p2)))) == g
      #|  (u : Term)
      #|  (s : Term)
      #|  [(V((x : Num)), Fn((f : Num), (args : List[Term])))]
      #|  (oth : List[(Term, Term)])
      #|  (Fn((f : Num), (args : List[Term])), V((x : Num)))
      #|  (NIL : List[(Term, Term)])
      #|  (oth : List[(Term, Term)])
      #|  (V((x : Num)), (t : Term))
      #|  (x : Num)
      #|  (u : Term)
      #|  (s : Term)
      #|  [(ASSOC((x : Num), (env : List[(Num, Term)])), (t : Term))]
      #|  (oth : List[(Term, Term)])
      #|  (V((x : Num)), (t : Term))
      #|  (args2 : List[Term])
      #|  (f : Num)
      #|  (args1 : List[Term])
      #|  (f : Num)
      #|  (t : Term)
      #|  (s : Term)
      #|  ZIP((args1 : List[Term]), (args2 : List[Term]))
      #|  (oth : List[(Term, Term)])
      #|  (Fn((f : Num), (args1 : List[Term])), Fn(f, (args2 : List[Term])))
      #|  (eqs1 : List[(Term, Term)])
      #|  (eqs2 : List[(Term, Term)])
      #|  (s : Term) => (t : Term) => (\226\136\131 f : Num, \226\136\131 args : List[Term], s == Fn(f, args)) && (\226\136\131 x : Num, t == V(x))
      #|  (env : List[(Num, Term)])
      #|  CRIGHT == GABS((f : ((List[(Num, Term)], List[(Term, Term)]), (List[(Num, Term)], List[(Term, Term)])) -> Bool) => \226\136\128 env' : List[(Num, Term)], \226\136\128 eqs' : List[(Term, Term)], GEQ(f((env', eqs')), GABS((f : ((List[(Num, Term)], List[(Term, Term)])) -> Bool) => \226\136\128 env : List[(Num, Term)], \226\136\128 eqs : List[(Term, Term)], GEQ(f((env, eqs)), CRIGHT((env', eqs'), (env, eqs))))))
      #|  WF(CRIGHT)
      #|  (env : List[(Num, Term)])
      #|  (env : List[(Num, Term)])
      #|  MEM((x' : Num), MAP(FST, (env : List[(Num, Term)])))
      #|  ((a : Bool) \226\134\146 (e : Bool)) \226\134\146 a || (b : Bool) || (c : Bool) || (d : Bool) || e || (f : Bool) \226\134\146 (a' : Bool) || b || c || d || e || f
      #|  (a' : Bool) == (a : Bool) && (c' : Bool) == (c : Bool) \226\134\146 a || (b : Bool) || c || (d : Bool) \226\134\146 a' || b || c' || d
      #|  (x : Num)
      #|  (a : Num) <= (c : Num) \226\134\146 a - (b : Num) <= c - b
      #|  (eqs : List[(Term, Term)])
      #|  (env : List[(Num, Term)])
      #|  (eqs' : List[(Term, Term)])
      #|  (env' : List[(Num, Term)])
      #|  CALLORDER == GABS((f : ((List[(Num, Term)], List[(Term, Term)]), (List[(Num, Term)], List[(Term, Term)])) -> Bool) => \226\136\128 env' : List[(Num, Term)], \226\136\128 eqs' : List[(Term, Term)], GEQ(f((env', eqs')), GABS((f : ((List[(Num, Term)], List[(Term, Term)])) -> Bool) => \226\136\128 env : List[(Num, Term)], \226\136\128 eqs : List[(Term, Term)], GEQ(f((env, eqs)), CALLORDER((env', eqs'), (env, eqs))))))
      #|  WF(CALLORDER)
      #|  (env1 : List[(Num, Term)])
      #|  (env1 : List[(Num, Term)])
      #|  ((b : Bool) \226\134\146 (a : Bool)) \226\134\146 !a \226\134\146 b \226\134\146 (c : Bool)
      #|  !MEM((x : Num), MAP(FST, (env1 : List[(Num, Term)])))
      #|  IN((x : Num), FVT(Fn(0, MAP(o(V, FST), (env1 : List[(Num, Term)])))))
      #|  FVT(Fn(0, CONS((t : Term), MAP(SND, (oth : List[(Term, Term)]))))) == UNION(FVT(t), FVT(Fn(0, MAP(SND, oth))))
      #|  FVT(Fn(0, CONS((t : Term), MAP(SND, (env1 : List[(Num, Term)]))))) == UNION(FVT(t), FVT(Fn(0, MAP(SND, env1))))
      #|  FVT(Fn(0, CONS(V((x : Num)), MAP(FST, (oth : List[(Term, Term)]))))) == INSERT(x, FVT(Fn(0, MAP(FST, oth))))
      #|  FVT(Fn(0, CONS(o(V, FST, ((x : Num), (t : Term))), MAP(o(V, FST), (env1 : List[(Num, Term)]))))) == INSERT(x, FVT(Fn(0, MAP(o(V, FST), env1))))
      #|  (a' : Num) == (a : Num) && (b' : Num) == (b : Num) + 1 && b' <= a' \226\134\146 a' - b' < a - b
      #|  istriv((env1 : List[(Num, Term)]), (x : Num), (t : Term)) == TT
      #|  istriv((env1 : List[(Num, Term)]), (x : Num), (t : Term)) == Exception
      #|  MEM((x : Num), MAP(FST, (env1 : List[(Num, Term)])))
      #|  (gargs : List[Term])
      #|  (g : Num)
      #|  (x : Num)
      #|  SND((hpr : (Term, Term)))
      #|  (t : Term) == SND((hpr : (Term, Term)))
      #|  (fargs : List[Term])
      #|  (f : Num)
      #|  (x : Num)
      #|  FST((hpr : (Term, Term)))
      #|  (hpr : (Term, Term))
      #|  (oth : List[(Term, Term)])
      #|  (hpr : (Term, Term))
      #|  (eqs1 : List[(Term, Term)])
      #|  LOOPFREE((env1 : List[(Num, Term)]))
      #|  ((env2 : List[(Num, Term)]), (eqs2 : List[(Term, Term)]))
      #|  (eqs2 : List[(Term, Term)])
      #|  (env2 : List[(Num, Term)])
      #|  (eqs1 : List[(Term, Term)])
      #|  (env1 : List[(Num, Term)])
      #|  (unify2 : ((List[(Num, Term)], List[(Term, Term)])) -> Option[List[(Num, Term)]])
      #|  (unify1 : ((List[(Num, Term)], List[(Term, Term)])) -> Option[List[(Num, Term)]])
      #|  \226\136\131 unify : ((List[(Num, Term)], List[(Term, Term)])) -> Option[List[(Num, Term)]], \226\136\128 pr : (List[(Num, Term)], List[(Term, Term)]), unify(pr) == (if !LOOPFREE(FST(pr)) { NONE } else { if SND(pr) == NIL { SOME(FST(pr)) } else { tpcases((f : Num) => (fargs : List[Term]) => (g : Num) => (gargs : List[Term]) => if f == g && LENGTH(fargs) == LENGTH(gargs) { unify((FST(pr), APPEND(ZIP(fargs, gargs), TL(SND(pr))))) } else { NONE }, (x : Num) => (t : Term) => if MEM(x, MAP(FST, FST(pr))) { unify((FST(pr), CONS((ASSOC(x, FST(pr)), t), TL(SND(pr))))) } else { if istriv(FST(pr), x, t) == Exception { NONE } else { if istriv(FST(pr), x, t) == TT { unify((FST(pr), TL(SND(pr)))) } else { unify((CONS((x, t), FST(pr)), TL(SND(pr)))) } } }, (f : Num) => (args : List[Term]) => (x : Num) => unify((FST(pr), CONS((V(x), Fn(f, args)), TL(SND(pr))))), HD(SND(pr))) } })
      #|  LOOPFREE((env : List[(Num, Term)])) \226\134\146 unify((env, CONS((Fn((f : Num), (fargs : List[Term])), Fn((g : Num), (gargs : List[Term]))), (oth : List[(Term, Term)])))) == (if f == g && LENGTH(fargs) == LENGTH(gargs) { unify((env, APPEND(ZIP(fargs, gargs), oth))) } else { NONE }) && unify((env, CONS((V((x : Num)), (t : Term)), oth))) == (if MEM(x, MAP(FST, env)) { unify((env, CONS((ASSOC(x, env), t), oth))) } else { if istriv(env, x, t) == Exception { NONE } else { if istriv(env, x, t) == TT { unify((env, oth)) } else { unify((CONS((x, t), env), oth)) } } }) && unify((env, CONS((Fn(f, fargs), V(x)), oth))) == unify((env, CONS((V(x), Fn(f, fargs)), oth)))
      #|  (unifies : ((Num) -> Term, List[(Term, Term)]) -> Bool)((i : (Num) -> Term), (l : List[(Term, Term)])) == ALL(GABS((f : ((Term, Term)) -> Bool) => \226\136\128 s : Term, \226\136\128 t : Term, GEQ(f((s, t)), termsubst(i, s) == termsubst(i, t))), l)
      #|  ((a : Bool) \226\134\146 !(b : Bool)) == (b \226\134\146 !a)
      #|  \226\136\128 s : Term, \226\136\128 t : Term, TC(SUB1, s, t) \226\134\146 !(s == t)
      #|  MAP(termsubst((i : (Num) -> Term)), (args : List[Term]))
      #|  (f : Num)
      #|  ALL((t : Term) => \226\136\128 y : Num, IN(y, FVT(t)) \226\134\146 RTC(SUB1, (i : (Num) -> Term)(y), termsubst(i, t)), (args : List[Term]))
      #|  termsubst((i : (Num) -> Term), (s : Term))
      #|  (s : Term)
      #|  (z : Num)
      #|  (args : List[Term])
      #|  (f : Num)
      #|  (t : Term)
      #|  (t : Term)
      #|  (y : Num)
      #|  (y : Num)
      #|  IN((y : Num), FVT((t : Term)))
      #|  ((x : Num), (t : Term))
      #|  (t : Term)
      #|  \226\136\128 env : List[(Num, Term)], \226\136\128 i : (Num) -> Term, ALL(GABS((f : ((Num, Term)) -> Bool) => \226\136\128 x : Num, \226\136\128 t : Term, GEQ(f((x, t)), i(x) == termsubst(i, t))), env) \226\134\146 (\226\136\128 x : Num, \226\136\128 y : Num, RTC(OCC(env), x, y) \226\134\146 RTC(SUB1, i(y), i(x)))
      #|  ALL((t : Term) => \226\136\128 y : Num, IN(y, FVT(t)) \226\134\146 RTC(SUB1, V(y), t), (args : List[Term]))
      #|  (s : Term)
      #|  (s : Term)
      #|  (z : Num)
      #|  (args : List[Term])
      #|  (f : Num)
      #|  MAP(termsubst((i : (Num) -> Term)), (args : List[Term]))
      #|  (f : Num)
      #|  (args : List[Term])
      #|  (f : Num)
      #|  (u : Term)
      #|  (s : Term)
      #|  \226\136\128 s : Term, \226\136\128 t : Term, TC(SUB1, s, t) \226\134\146 TC(SUB1, termsubst((i : (Num) -> Term), s), termsubst(i, t))
      #|  \226\136\128 t : Term, \226\136\128 y : Num, IN(y, FVT(t)) \226\134\146 RTC(SUB1, V(y), t)
      #|  \226\136\128 t : Term, \226\136\128 y : Num, IN(y, FVT(t)) \226\134\146 t == V(y) || TC(SUB1, (i : (Num) -> Term)(y), termsubst(i, t))
      #|  ((x : Num), (t : Term))
      #|  (t : Term)
      #|  (i : (Num) -> Term)((y : Num))
      #|  \226\136\128 env : List[(Num, Term)], \226\136\128 i : (Num) -> Term, ALL(GABS((f : ((Num, Term)) -> Bool) => \226\136\128 x : Num, \226\136\128 t : Term, GEQ(f((x, t)), i(x) == termsubst(i, t))), env) \226\134\146 (\226\136\128 x : Num, \226\136\128 y : Num, RTC(OCC(env), x, y) \226\134\146 RTC(EQV(env), x, y) || TC(SUB1, i(y), i(x)))
      #|  (env : List[(Num, Term)])
      #|  (env : List[(Num, Term)])
      #|  ALL(GABS((f : ((Num, Term)) -> Bool) => \226\136\128 p1 : Num, \226\136\128 p2 : Term, GEQ(f((p1, p2)), (i : (Num) -> Term)(p1) == termsubst(i, p2))), (env : List[(Num, Term)]))
      #|  (v : Num)
      #|  (u : Num)
      #|  \226\136\128 x : Num, \226\136\128 y : Num, RTC(EQV((env : List[(Num, Term)])), x, y) \226\134\146 (i : (Num) -> Term)(x) == i(y)
      #|  (x : Num)
      #|  (x : Num)
      #|  \226\136\131 y : Num, (t : Term) == V(y) && RTC(EQV((env : List[(Num, Term)])), y, (x : Num))
      #|  (((a : Bool) && (b : Bool)) == b) == (b \226\134\146 a)
      #|  (i : (Num) -> Term)
      #|  \226\136\128 env : List[(Num, Term)], \226\136\128 x : Num, \226\136\128 t : Term, LOOPFREE(env) && CONFLICTFREE(env) && istriv(env, x, t) == TT \226\134\146 (\226\136\128 i : (Num) -> Term, unifies(i, CONS((V(x), t), MAP(GABS((f : ((Num, Term)) -> (Term, Term)) => \226\136\128 x : Num, \226\136\128 t : Term, GEQ(f((x, t)), (V(x), t))), env))) == unifies(i, MAP(GABS((f : ((Num, Term)) -> (Term, Term)) => \226\136\128 x : Num, \226\136\128 t : Term, GEQ(f((x, t)), (V(x), t))), env)))
      #|  ALL((t : Term) => \226\136\128 y : Num, IN(y, FVT(t)) \226\134\146 RTC(SUB1, V(y), t), (args : List[Term]))
      #|  (s : Term)
      #|  (s : Term)
      #|  (z : Num)
      #|  (args : List[Term])
      #|  (f : Num)
      #|  MAP(termsubst((i : (Num) -> Term)), (args : List[Term]))
      #|  (f : Num)
      #|  (args : List[Term])
      #|  (f : Num)
      #|  (u : Term)
      #|  (s : Term)
      #|  \226\136\128 s : Term, \226\136\128 t : Term, RTC(SUB1, s, t) \226\134\146 RTC(SUB1, termsubst((i : (Num) -> Term), s), termsubst(i, t))
      #|  \226\136\128 t : Term, \226\136\128 y : Num, IN(y, FVT(t)) \226\134\146 RTC(SUB1, V(y), t)
      #|  (x : Num)
      #|  (y : Num)
      #|  (i : (Num) -> Term)((y : Num))
      #|  ALL((t : Term) => \226\136\128 y : Num, IN(y, FVT(t)) \226\134\146 RTC(SUB1, V(y), t), (args : List[Term]))
      #|  (s : Term)
      #|  (s : Term)
      #|  (z : Num)
      #|  (args : List[Term])
      #|  (f : Num)
      #|  MAP(termsubst((i : (Num) -> Term)), (args : List[Term]))
      #|  (f : Num)
      #|  (args : List[Term])
      #|  (f : Num)
      #|  (u : Term)
      #|  (s : Term)
      #|  \226\136\128 s : Term, \226\136\128 t : Term, TC(SUB1, s, t) \226\134\146 TC(SUB1, termsubst((i : (Num) -> Term), s), termsubst(i, t))
      #|  \226\136\128 t : Term, \226\136\128 y : Num, IN(y, FVT(t)) \226\134\146 RTC(SUB1, V(y), t)
      #|  \226\136\128 t : Term, \226\136\128 y : Num, IN(y, FVT(t)) \226\134\146 t == V(y) || TC(SUB1, (i : (Num) -> Term)(y), termsubst(i, t))
      #|  (i : (Num) -> Term)((y : Num))
      #|  RTC(EQV((env : List[(Num, Term)])), (y : Num), (x : Num))
      #|  (y : Num)
      #|  (y : Num)
      #|  \226\136\131 y : Num, IN(y, FVT((t : Term))) && RTC(OCC((env : List[(Num, Term)])), y, (x : Num))
      #|  ((b : Bool) \226\134\146 !(a : Bool)) \226\134\146 !(a && b)
      #|  (i : (Num) -> Term)
      #|  \226\136\128 env : List[(Num, Term)], \226\136\128 x : Num, \226\136\128 t : Term, LOOPFREE(env) && CONFLICTFREE(env) && istriv(env, x, t) == Exception \226\134\146 (\226\136\128 i : (Num) -> Term, !unifies(i, CONS((V(x), t), MAP(GABS((f : ((Num, Term)) -> (Term, Term)) => \226\136\128 x : Num, \226\136\128 t : Term, GEQ(f((x, t)), (V(x), t))), env))))
      #|  (fargs : List[Term])
      #|  (fargs : List[Term])
      #|  (gargs : List[Term])
      #|  (gargs : List[Term])
      #|  (i : (Num) -> Term)
      #|  \226\136\128 i : (Num) -> Term, unifies(i, APPEND(MAP(GABS((f : ((Num, Term)) -> (Term, Term)) => \226\136\128 x : Num, \226\136\128 t : Term, GEQ(f((x, t)), (V(x), t))), (env : List[(Num, Term)])), APPEND(ZIP((fargs : List[Term]), (gargs : List[Term])), (oth : List[(Term, Term)])))) == unifies(i, APPEND(MAP(GABS((f : ((Num, Term)) -> (Term, Term)) => \226\136\128 x : Num, \226\136\128 t : Term, GEQ(f((x, t)), (V(x), t))), env), CONS((Fn((g : Num), fargs), Fn(g, gargs)), oth)))
      #|  APPEND(ZIP((fargs : List[Term]), (gargs : List[Term])), (oth : List[(Term, Term)]))
      #|  (env : List[(Num, Term)])
      #|  CONS((V((x : Num)), Fn((f : Num), (fargs : List[Term]))), (oth : List[(Term, Term)]))
      #|  (env : List[(Num, Term)])
      #|  \226\136\128 i : (Num) -> Term, unifies(i, APPEND(MAP(GABS((f : ((Num, Term)) -> (Term, Term)) => \226\136\128 x : Num, \226\136\128 t : Term, GEQ(f((x, t)), (V(x), t))), CONS(((x : Num), (t : Term)), (env : List[(Num, Term)]))), (oth : List[(Term, Term)]))) == unifies(i, APPEND(MAP(GABS((f : ((Num, Term)) -> (Term, Term)) => \226\136\128 x : Num, \226\136\128 t : Term, GEQ(f((x, t)), (V(x), t))), env), CONS((V(x), t), oth)))
      #|  (h : (Num, Term))
      #|  (env : List[(Num, Term)])
      #|  (env : List[(Num, Term)])
      #|  !MEM((x : Num), MAP(FST, (env : List[(Num, Term)])))
      #|  (x : Num) == (y : Num)
      #|  (x : Num) == 0 \226\134\146 (y : Num) <= (z : Num) \226\134\146 SUC(x) <= 1
      #|  (x : Num) == (y : Num)
      #|  (y : Num)
      #|  CONFLICTFREE((env : List[(Num, Term)]))
      #|  (t : Term)
      #|  (x : Num)
      #|  (env : List[(Num, Term)])
      #|  (env : List[(Num, Term)])
      #|  (env : List[(Num, Term)])
      #|  ((b : Bool) \226\134\146 (a : Bool)) \226\134\146 !a \226\134\146 b \226\134\146 (c : Bool)
      #|  !MEM((x : Num), MAP(FST, (env : List[(Num, Term)])))
      #|  IN((x : Num), FVT(Fn(0, MAP(o(V, FST), (env : List[(Num, Term)])))))
      #|  FVT(Fn(0, CONS((t : Term), MAP(SND, (oth : List[(Term, Term)]))))) == UNION(FVT(t), FVT(Fn(0, MAP(SND, oth))))
      #|  FVT(Fn(0, CONS((t : Term), MAP(SND, (env : List[(Num, Term)]))))) == UNION(FVT(t), FVT(Fn(0, MAP(SND, env))))
      #|  FVT(Fn(0, CONS(V((x : Num)), MAP(FST, (oth : List[(Term, Term)]))))) == INSERT(x, FVT(Fn(0, MAP(FST, oth))))
      #|  FVT(Fn(0, CONS(o(V, FST, ((x : Num), (t : Term))), MAP(o(V, FST), (env : List[(Num, Term)]))))) == INSERT(x, FVT(Fn(0, MAP(o(V, FST), env))))
      #|  (a' : Num) == (a : Num) && (b' : Num) == (b : Num) + 1 && b' <= a' \226\134\146 a' - b' < a - b
      #|  (oth : List[(Term, Term)])
      #|  CONS(((x : Num), (t : Term)), (env : List[(Num, Term)]))
      #|  (t : Term)
      #|  (x : Num)
      #|  (env : List[(Num, Term)])
      #|  \226\136\128 i : (Num) -> Term, unifies(i, APPEND(MAP(GABS((f : ((Num, Term)) -> (Term, Term)) => \226\136\128 x : Num, \226\136\128 t : Term, GEQ(f((x, t)), (V(x), t))), (env : List[(Num, Term)])), CONS((V((x : Num)), (t : Term)), (oth : List[(Term, Term)])))) == unifies(i, APPEND(MAP(GABS((f : ((Num, Term)) -> (Term, Term)) => \226\136\128 x : Num, \226\136\128 t : Term, GEQ(f((x, t)), (V(x), t))), env), oth))
      #|  (oth : List[(Term, Term)])
      #|  (env : List[(Num, Term)])
      #|  istriv((env : List[(Num, Term)]), (x : Num), (t : Term)) == TT
      #|  (t : Term)
      #|  (x : Num)
      #|  (env : List[(Num, Term)])
      #|  istriv((env : List[(Num, Term)]), (x : Num), (t : Term)) == Exception
      #|  (x : Num) == (y : Num)
      #|  (eev : List[(Num, Term)])
      #|  (s : Term)
      #|  (y : Num)
      #|  (env : List[(Num, Term)])
      #|  (env : List[(Num, Term)])
      #|  MEM((x : Num), MAP(FST, (env : List[(Num, Term)])))
      #|  ((a : Bool) \226\134\146 (b : Bool) == (b' : Bool)) \226\134\146 (a && b && (c : Bool)) == (a && b' && c)
      #|  (i : (Num) -> Term)
      #|  \226\136\128 i : (Num) -> Term, unifies(i, APPEND(MAP(GABS((f : ((Num, Term)) -> (Term, Term)) => \226\136\128 x : Num, \226\136\128 t : Term, GEQ(f((x, t)), (V(x), t))), (env : List[(Num, Term)])), CONS((ASSOC((x : Num), env), (t : Term)), (oth : List[(Term, Term)])))) == unifies(i, APPEND(MAP(GABS((f : ((Num, Term)) -> (Term, Term)) => \226\136\128 x : Num, \226\136\128 t : Term, GEQ(f((x, t)), (V(x), t))), env), CONS((V(x), t), oth)))
      #|  CONS((ASSOC((x : Num), (env : List[(Num, Term)])), (t : Term)), (oth : List[(Term, Term)]))
      #|  (env : List[(Num, Term)])
      #|  MEM((x : Num), MAP(FST, (env : List[(Num, Term)])))
      #|  (gargs : List[Term])
      #|  (g : Num)
      #|  (x : Num)
      #|  (t : Term)
      #|  (fargs : List[Term])
      #|  (f : Num)
      #|  (x : Num)
      #|  (s : Term)
      #|  (oth : List[(Term, Term)])
      #|  (t : Term)
      #|  (s : Term)
      #|  (eqs : List[(Term, Term)])
      #|  ((env' : List[(Num, Term)]), (eqs' : List[(Term, Term)]))
      #|  (eqs' : List[(Term, Term)])
      #|  (env' : List[(Num, Term)])
      #|  (eqs : List[(Term, Term)])
      #|  (env : List[(Num, Term)])
      #|  \226\136\128 pr : (List[(Num, Term)], List[(Term, Term)]), LOOPFREE(FST(pr)) && CONFLICTFREE(FST(pr)) \226\134\146 (unify(pr) == NONE \226\134\146 (\226\136\128 i : (Num) -> Term, !unifies(i, APPEND(MAP(GABS((f : ((Num, Term)) -> (Term, Term)) => \226\136\128 x : Num, \226\136\128 t : Term, GEQ(f((x, t)), (V(x), t))), FST(pr)), SND(pr))))) && (\226\136\128 ans : List[(Num, Term)], unify(pr) == SOME(ans) \226\134\146 LOOPFREE(ans) && CONFLICTFREE(ans) && (\226\136\128 i : (Num) -> Term, unifies(i, APPEND(MAP(GABS((f : ((Num, Term)) -> (Term, Term)) => \226\136\128 x : Num, \226\136\128 t : Term, GEQ(f((x, t)), (V(x), t))), FST(pr)), SND(pr))) == unifies(i, MAP(GABS((f : ((Num, Term)) -> (Term, Term)) => \226\136\128 x : Num, \226\136\128 t : Term, GEQ(f((x, t)), (V(x), t))), ans))))
      #|  (THE : (Option[_]) -> _)(SOME((x : _))) == x
      #|  (unifier : (List[(Num, Term)], Num) -> Term)((env : List[(Num, Term)])) == LET((sol : List[(Num, Term)]) => LET_END(ITLIST(valmod, sol, V)), SOLVE(NIL, env))
      #|  MEM(((x : Num), (t' : Term)))
      #|  ((a : Bool) \226\134\146 !(c : Bool)) && (b : Bool) == (b' : Bool) \226\134\146 a \226\134\146 b == (b' || c)
      #|  (SUC((n : Num)) <= 1) == (n == 0)
      #|  (z : Num) == (x : Num)
      #|  (s : Term)
      #|  (z : Num)
      #|  (h : (Num, Term))
      #|  (h : (Num, Term))
      #|  (env : List[(Num, Term)])
      #|  (env : List[(Num, Term)])
      #|  (x : Num)
      #|  \226\136\128 env : List[(Num, Term)], \226\136\128 x : Num, CONFLICTFREE(env) \226\134\146 (\226\136\128 t : Term, (ITLIST(valmod, env, V, x) == t) == (MEM((x, t), env) || t == V(x) && !MEM(x, MAP(FST, env))))
      #|  (z : Num)
      #|  termsubst((i : (Num) -> Term), (t : Term)) == t
      #|  (t : Term)
      #|  (x : Num)
      #|  (i : (Num) -> Term)
      #|  (i : (Num) -> Term) == ITLIST(valmod, (sol : List[(Num, Term)]), V)
      #|  (env : List[(Num, Term)])
      #|  \226\136\128 env : List[(Num, Term)], LOOPFREE(env) && CONFLICTFREE(env) \226\134\146 unifies(unifier(env), MAP(GABS((f : ((Num, Term)) -> (Term, Term)) => \226\136\128 x : Num, \226\136\128 t : Term, GEQ(f((x, t)), (V(x), t))), env))
      #|  (y : Num) == (z : Num)
      #|  (s : Term)
      #|  (z : Num)
      #|  (h : (Num, Term))
      #|  (h : (Num, Term))
      #|  (env : List[(Num, Term)])
      #|  (env : List[(Num, Term)])
      #|  unifies((i : (Num) -> Term), MAP(GABS((f : ((Num, Term)) -> (Term, Term)) => \226\136\128 x : Num, \226\136\128 t : Term, GEQ(f((x, t)), (V(x), t))), (env : List[(Num, Term)])))
      #|  (y : Num)
      #|  (s : Term)
      #|  \226\136\128 env : List[(Num, Term)], LOOPFREE(env) && CONFLICTFREE(env) \226\134\146 (\226\136\128 i : (Num) -> Term, unifies(i, MAP(GABS((f : ((Num, Term)) -> (Term, Term)) => \226\136\128 x : Num, \226\136\128 t : Term, GEQ(f((x, t)), (V(x), t))), env)) \226\134\146 termsubst(i) == o(termsubst(i), termsubst(ITLIST(valmod, env, V))))
      #|  \226\136\128 i : (Num) -> Term, unifies(i, MAP(GABS((f : ((Num, Term)) -> (Term, Term)) => \226\136\128 x : Num, \226\136\128 t : Term, GEQ(f((x, t)), (V(x), t))), (ans : List[(Num, Term)]))) == unifies(i, MAP(GABS((f : ((Num, Term)) -> (Term, Term)) => \226\136\128 x : Num, \226\136\128 t : Term, GEQ(f((x, t)), (V(x), t))), (sol : List[(Num, Term)])))
      #|  (z : Num)
      #|  LOOPFREE((sol : List[(Num, Term)]))
      #|  (sol : List[(Num, Term)])
      #|  (ans : List[(Num, Term)])
      #|  (ans : List[(Num, Term)])
      #|  (ans : List[(Num, Term)])
      #|  ((env : List[(Num, Term)]), (eqs : List[(Term, Term)]))
      #|  \226\136\128 env : List[(Num, Term)], \226\136\128 eqs : List[(Term, Term)], LOOPFREE(env) && CONFLICTFREE(env) \226\134\146 (unify((env, eqs)) == NONE \226\134\146 (\226\136\128 i : (Num) -> Term, !unifies(i, APPEND(MAP(GABS((f : ((Num, Term)) -> (Term, Term)) => \226\136\128 x : Num, \226\136\128 t : Term, GEQ(f((x, t)), (V(x), t))), env), eqs)))) && (unify((env, eqs)) == SOME((ans : List[(Num, Term)])) \226\134\146 LOOPFREE(ans) && CONFLICTFREE(ans) && unifies(unifier(ans), APPEND(MAP(GABS((f : ((Num, Term)) -> (Term, Term)) => \226\136\128 x : Num, \226\136\128 t : Term, GEQ(f((x, t)), (V(x), t))), env), eqs)) && (\226\136\128 i : (Num) -> Term, unifies(i, APPEND(MAP(GABS((f : ((Num, Term)) -> (Term, Term)) => \226\136\128 x : Num, \226\136\128 t : Term, GEQ(f((x, t)), (V(x), t))), env), eqs)) \226\134\146 termsubst(i) == o(termsubst(i), termsubst(unifier(ans)))))
      #|  (NIL : List[(Num, Term)])
      #|  \226\136\128 eqs : List[(Term, Term)], (unify((NIL, eqs)) == NONE \226\134\146 (\226\136\128 i : (Num) -> Term, !unifies(i, eqs))) && (unify((NIL, eqs)) == SOME((ans : List[(Num, Term)])) \226\134\146 LOOPFREE(ans) && CONFLICTFREE(ans) && unifies(unifier(ans), eqs) && (\226\136\128 i : (Num) -> Term, unifies(i, eqs) \226\134\146 termsubst(i) == o(termsubst(i), termsubst(unifier(ans)))))
      #|  (Unifies : ((Num) -> Term, (Form) -> Bool) -> Bool)((i : (Num) -> Term), (s : (Form) -> Bool)) == (\226\136\128 p : Form, \226\136\128 q : Form, IN(p, s) && IN(q, s) \226\134\146 formsubst(i, p) == formsubst(i, q))
      #|  Unifies((i : (Num) -> Term), (s : (Form) -> Bool)) == (\226\136\131 q : Form, \226\136\128 p : Form, IN(p, s) \226\134\146 formsubst(i, p) == q)
      #|  [(Fn(0, NIL), Fn(1, NIL))]
      #|  \226\136\131 l : List[(Term, Term)], \226\136\128 i : (Num) -> Term, !unifies(i, l)
      #|  APPEND((l1 : List[(Term, Term)]), (l2 : List[(Term, Term)]))
      #|  (l2 : List[(Term, Term)])
      #|  (s : Form)
      #|  (l1 : List[(Term, Term)])
      #|  (r : Form)
      #|  \226\136\128 q : Form, qfree(q) \226\134\146 (\226\136\131 l : List[(Term, Term)], \226\136\128 i : (Num) -> Term, (formsubst(i, (p : Form)) == formsubst(i, q)) == unifies(i, l))
      #|  (s : Form)
      #|  (r : Form)
      #|  (fargs : List[Term])
      #|  (fargs : List[Term])
      #|  (gargs : List[Term])
      #|  (gargs : List[Term])
      #|  LENGTH((fargs : List[Term])) == LENGTH((gargs : List[Term]))
      #|  (i : (Num) -> Term)
      #|  ZIP((fargs : List[Term]), (gargs : List[Term]))
      #|  LENGTH((fargs : List[Term])) == LENGTH((gargs : List[Term]))
      #|  (f : Num) == (g : Num)
      #|  (gargs : List[Term])
      #|  (g : Num)
      #|  (NIL : List[(Term, Term)])
      #|  (q : Form)
      #|  (p : Form)
      #|  (fargs : List[Term])
      #|  (f : Num)
      #|  \226\136\128 p : Form, \226\136\128 q : Form, qfree(p) && qfree(q) \226\134\146 (\226\136\131 l : List[(Term, Term)], \226\136\128 i : (Num) -> Term, (formsubst(i, p) == formsubst(i, q)) == unifies(i, l))
      #|  APPEND((l : List[(Term, Term)]), (m : List[(Term, Term)]))
      #|  (m : List[(Term, Term)])
      #|  (q : Form)
      #|  (p : Form)
      #|  (l : List[(Term, Term)])
      #|  ((a : Bool) || (b : Bool) \226\134\146 (c : Bool)) == ((a \226\134\146 c) && (b \226\134\146 c))
      #|  (B : ((Form, Form)) -> Bool)
      #|  (q : Form)
      #|  (p : Form)
      #|  (NIL : List[(Term, Term)])
      #|  (B : ((Form, Form)) -> Bool)
      #|  (B : ((Form, Form)) -> Bool)
      #|  FINITE((B : ((Form, Form)) -> Bool))
      #|  \226\136\128 p : Form, \226\136\128 q : Form, IN((p, q), (B : ((Form, Form)) -> Bool)) \226\134\146 qfree(p) && qfree(q)
      #|  \226\136\128 i : (Num) -> Term, Unifies(i, (A : (Form) -> Bool)) == (\226\136\128 p : Form, \226\136\128 q : Form, IN((p, q), (B : ((Form, Form)) -> Bool)) \226\134\146 formsubst(i, p) == formsubst(i, q))
      #|  (B : ((Form, Form)) -> Bool) == {((x : Form), (y : Form)) | IN(x, (A : (Form) -> Bool)) && IN(y, A)}
      #|  \226\136\128 A : (Form) -> Bool, FINITE(A) && (\226\136\128 p : Form, IN(p, A) \226\134\146 qfree(p)) \226\134\146 (\226\136\131 l : List[(Term, Term)], \226\136\128 i : (Num) -> Term, Unifies(i, A) == unifies(i, l))
      #|  (j : (Num) -> Term)
      #|  (u : List[(Num, Term)])
      #|  (u : List[(Num, Term)])
      #|  (u : Option[List[(Num, Term)]])
      #|  unify((NIL, (l : List[(Term, Term)])))
      #|  (l : List[(Term, Term)])
      #|  (ans : List[(Num, Term)])
      #|  unifier(THE(unify((NIL, (l : List[(Term, Term)])))))
      #|  (i : (Num) -> Term)
      #|  (l : List[(Term, Term)])
      #|  FINITE((s : (Form) -> Bool)) && (\226\136\128 p : Form, IN(p, s) \226\134\146 qfree(p)) \226\134\146 (\226\136\131 i : (Num) -> Term, Unifies(i, s)) == (\226\136\131 i : (Num) -> Term, Unifies(i, s) && (\226\136\128 j : (Num) -> Term, Unifies(j, s) \226\134\146 (\226\136\128 p : Form, qfree(p) \226\134\146 formsubst(j, p) == formsubst(j, formsubst(i, p)))))
      #|  (mgu : ((Form) -> Bool, Num) -> Term)((s : (Form) -> Bool)) == select((i : (Num) -> Term) => Unifies(i, s) && (\226\136\128 j : (Num) -> Term, Unifies(j, s) \226\134\146 (\226\136\128 p : Form, qfree(p) \226\134\146 formsubst(j, p) == formsubst(j, formsubst(i, p)))))
      #|  \226\136\128 s : (Form) -> Bool, FINITE(s) && (\226\136\128 p : Form, IN(p, s) \226\134\146 qfree(p)) && (\226\136\131 i : (Num) -> Term, Unifies(i, s)) \226\134\146 Unifies(mgu(s), s) && (\226\136\128 i : (Num) -> Term, Unifies(i, s) \226\134\146 (\226\136\128 p : Form, qfree(p) \226\134\146 formsubst(i, p) == formsubst(i, formsubst(mgu(s), p))))
      #|  Atom((p : Num), [(t : Term)])
      #|  (t : Term)
      #|  (\226\136\128 p : Form, qfree(p) \226\134\146 formsubst((i : (Num) -> Term), p) == formsubst((j : (Num) -> Term), formsubst((k : (Num) -> Term), p))) == (termsubst(i) == o(termsubst(j), termsubst(k)))
      #|  (ismgu : ((Form) -> Bool, (Num) -> Term) -> Bool)((s : (Form) -> Bool), (i : (Num) -> Term)) == (Unifies(i, s) && (\226\136\128 j : (Num) -> Term, Unifies(j, s) \226\134\146 (\226\136\131 k : (Num) -> Term, termsubst(j) == o(termsubst(k), termsubst(i)))))
      #|  ismgu((s : (Form) -> Bool), (i : (Num) -> Term)) == (Unifies(i, s) && (\226\136\128 j : (Num) -> Term, Unifies(j, s) \226\134\146 (\226\136\131 k : (Num) -> Term, \226\136\128 p : Form, qfree(p) \226\134\146 formsubst(j, p) == formsubst(k, formsubst(i, p)))))
      #|  \226\136\128 s : (Form) -> Bool, FINITE(s) && (\226\136\128 p : Form, IN(p, s) \226\134\146 qfree(p)) && (\226\136\131 i : (Num) -> Term, Unifies(i, s)) \226\134\146 ismgu(s, mgu(s))
      #|  (renaming : ((Num) -> Term) -> Bool)((i : (Num) -> Term)) == (\226\136\131 j : (Num) -> Term, o(termsubst(j), termsubst(i)) == I && o(termsubst(i), termsubst(j)) == I)
      #|  (x2 : Num)
      #|  (x1 : Num)
      #|  V((x : Num))
      #|  (x : Num)
      #|  (j : (Num) -> Term)
      #|  renaming((i : (Num) -> Term)) \226\134\146 (\226\136\128 x : Num, \226\136\131 y : Num, i(x) == V(y)) && (\226\136\128 x : Num, \226\136\128 x' : Num, i(x') == i(x) \226\134\146 x' == x)
      #|  V((x2 : Num))
      #|  V((x1 : Num))
      #|LEFT_AND_EX_THM =  |- (#forall:fun(fun(fun('?1,bool),bool),bool) (\P:fun('?1,bool). (#forall:fun(fun(bool,bool),bool) (\Q:bool. (#forall:fun(fun(list('?1),bool),bool) (\l:list('?1). ((#=:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#EX:fun(fun('?1,bool),fun(list('?1),bool)) P:fun('?1,bool)) l:list('?1))) Q:bool)) ((#EX:fun(fun('?1,bool),fun(list('?1),bool)) (\x:'?1. ((#/\:fun(bool,fun(bool,bool)) (P:fun('?1,bool) x:'?1)) Q:bool))) l:list('?1)))))))))
      #|EX_ADHOC =  |- (#forall:fun(fun(list('?2),bool),bool) (\l:list('?2). ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun('?2,bool),bool) (\x:'?2. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (P:fun('?2,bool) x:'?2))) ((#=:fun(bool,fun(bool,bool)) (Q:fun('?2,bool) x:'?2)) (R:fun('?2,bool) x:'?2)))))) ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#EX:fun(fun('?2,bool),fun(list('?2),bool)) P:fun('?2,bool)) l:list('?2)))) ((#=:fun(bool,fun(bool,bool)) ((#EX:fun(fun('?2,bool),fun(list('?2),bool)) Q:fun('?2,bool)) l:list('?2))) ((#EX:fun(fun('?2,bool),fun(list('?2),bool)) R:fun('?2,bool)) l:list('?2)))))))
      #|ALL_ADHOC =  |- (#forall:fun(fun(list('?3),bool),bool) (\l:list('?3). ((#==>:fun(bool,fun(bool,bool)) ((#ALL:fun(fun('?3,bool),fun(list('?3),bool)) (\x:'?3. ((#=:fun(bool,fun(bool,bool)) (f:fun('?3,bool) x:'?3)) (g:fun('?3,bool) x:'?3)))) l:list('?3))) ((#=:fun(bool,fun(bool,bool)) ((#EX:fun(fun('?3,bool),fun(list('?3),bool)) f:fun('?3,bool)) l:list('?3))) ((#EX:fun(fun('?3,bool),fun(list('?3),bool)) g:fun('?3,bool)) l:list('?3))))))
      #|WF_FINITE_LEMMA =  |- (#forall:fun(fun(fun('A,fun('A,bool)),bool),bool) (\<<:fun('A,fun('A,bool)). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. (#~:fun(bool,bool) (((#TC:fun(fun('A,fun('A,bool)),fun('A,fun('A,bool))) <<:fun('A,fun('A,bool))) x:'A) x:'A))))) (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('A,bool),bool) (\y:'A. ((#==>:fun(bool,fun(bool,bool)) ((<<:fun('A,fun('A,bool)) x:'A) y:'A)) ((#IN:fun('A,fun(fun('A,bool),bool)) y:'A) s:fun('A,bool)))))))))) (#WF:fun(fun('A,fun('A,bool)),bool) <<:fun('A,fun('A,bool))))))))
      #|TC_REV =  |- (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('A,bool),bool) (\y:'A. ((#=:fun(bool,fun(bool,bool)) (((#TC:fun(fun('A,fun('A,bool)),fun('A,fun('A,bool))) (\u:'A. (\v:'A. ((R:fun('A,fun('A,bool)) v:'A) u:'A)))) x:'A) y:'A)) (((#TC:fun(fun('A,fun('A,bool)),fun('A,fun('A,bool))) R:fun('A,fun('A,bool))) y:'A) x:'A))))))
      #|WF_DISJ =  |- ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#WF:fun(fun('A,fun('A,bool)),bool) R:fun('A,fun('A,bool)))) (#WF:fun(fun('A,fun('A,bool)),bool) (\x:'A. (\y:'A. (#?:fun(fun('A,bool),bool) (\z:'A. ((#/\:fun(bool,fun(bool,bool)) ((S:fun('A,fun('A,bool)) x:'A) z:'A)) (((#RTC:fun(fun('A,fun('A,bool)),fun('A,fun('A,bool))) R:fun('A,fun('A,bool))) z:'A) y:'A))))))))) (#WF:fun(fun('A,fun('A,bool)),bool) (\x:'A. (\y:'A. ((#\/:fun(bool,fun(bool,bool)) ((R:fun('A,fun('A,bool)) x:'A) y:'A)) ((S:fun('A,fun('A,bool)) x:'A) y:'A))))))
      #|WF_ALTERNATION =  |- ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#WF:fun(fun('A,fun('A,bool)),bool) (\x:'A. (\y:'A. ((#\/:fun(bool,fun(bool,bool)) ((R:fun('A,fun('A,bool)) x:'A) y:'A)) ((S:fun('A,fun('A,bool)) x:'A) y:'A)))))) (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('A,bool),bool) (\y:'A. (#forall:fun(fun('A,bool),bool) (\z:'A. (#~:fun(bool,bool) ((#/\:fun(bool,fun(bool,bool)) ((P:fun('A,fun('A,bool)) x:'A) y:'A)) ((P:fun('A,fun('A,bool)) y:'A) z:'A))))))))))) (#WF:fun(fun(prod('A,'A),fun(prod('A,'A),bool)),bool) (#GABS:fun(fun(fun(prod('A,'A),fun(prod('A,'A),bool)),bool),fun(prod('A,'A),fun(prod('A,'A),bool))) (\f:fun(prod('A,'A),fun(prod('A,'A),bool)). (#forall:fun(fun('A,bool),bool) (\x1:'A. (#forall:fun(fun('A,bool),bool) (\y1:'A. ((#GEQ:fun(fun(prod('A,'A),bool),fun(fun(prod('A,'A),bool),bool)) (f:fun(prod('A,'A),fun(prod('A,'A),bool)) ((#,:fun('A,fun('A,prod('A,'A))) x1:'A) y1:'A))) (#GABS:fun(fun(fun(prod('A,'A),bool),bool),fun(prod('A,'A),bool)) (\f:fun(prod('A,'A),bool). (#forall:fun(fun('A,bool),bool) (\x2:'A. (#forall:fun(fun('A,bool),bool) (\y2:'A. ((#GEQ:fun(bool,fun(bool,bool)) (f:fun(prod('A,'A),bool) ((#,:fun('A,fun('A,prod('A,'A))) x2:'A) y2:'A))) ((#\/:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((S:fun('A,fun('A,bool)) x1:'A) x2:'A)) ((S:fun('A,fun('A,bool)) y1:'A) y2:'A))) ((#\/:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((R:fun('A,fun('A,bool)) x1:'A) x2:'A)) ((#=:fun('A,fun('A,bool)) y1:'A) y2:'A))) ((#/\:fun(bool,fun(bool,bool)) ((P:fun('A,fun('A,bool)) x2:'A) y2:'A)) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('A,fun('A,bool)) x1:'A) y2:'A)) ((#=:fun('A,fun('A,bool)) x2:'A) y1:'A)))))))))))))))))))))
      #|MULTISET_FILTEREQ =  |- ((#=:fun(num,fun(num,bool)) ((#multiplicity:fun(multiset('A),fun('A,num)) (#multiset:fun(fun('A,num),multiset('A)) (\x:'A. (#LENGTH:fun(list('A),num) ((#FILTER:fun(fun('A,bool),fun(list('A),list('A))) (#=:fun('A,fun('A,bool)) x:'A)) l:list('A)))))) a:'A)) (#LENGTH:fun(list('A),num) ((#FILTER:fun(fun('A,bool),fun(list('A),list('A))) (#=:fun('A,fun('A,bool)) a:'A)) l:list('A))))
      #|WF_MULTIZIP =  |- ((#==>:fun(bool,fun(bool,bool)) (#WF:fun(fun('A,fun('A,bool)),bool) R:fun('A,fun('A,bool)))) (#WF:fun(fun(list('A),fun(list('A),bool)),bool) (\l1:list('A). (\l2:list('A). (#?:fun(fun('A,bool),bool) (\h:'A. (#?:fun(fun(list('A),bool),bool) (\t:list('A). (#?:fun(fun(list('A),bool),bool) (\l0:list('A). ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(list('A),fun(list('A),bool)) l2:list('A)) ((#CONS:fun('A,fun(list('A),list('A))) h:'A) t:list('A)))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(list('A),fun(list('A),bool)) l1:list('A)) ((#APPEND:fun(list('A),fun(list('A),list('A))) l0:list('A)) t:list('A)))) (#forall:fun(fun('A,bool),bool) (\k:'A. ((#==>:fun(bool,fun(bool,bool)) ((#MEM:fun('A,fun(list('A),bool)) k:'A) l0:list('A))) ((R:fun('A,fun('A,bool)) k:'A) h:'A))))))))))))))))
      #|WF_MEASURE_OR_NONINC =  |- (#forall:fun(fun(fun('A,fun('A,bool)),bool),bool) (\R:fun('A,fun('A,bool)). (#forall:fun(fun(fun('A,num),bool),bool) (\m:fun('A,num). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#WF:fun(fun('A,fun('A,bool)),bool) R:fun('A,fun('A,bool)))) (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('A,bool),bool) (\y:'A. ((#==>:fun(bool,fun(bool,bool)) ((R:fun('A,fun('A,bool)) x:'A) y:'A)) ((#<=:fun(num,fun(num,bool)) (m:fun('A,num) x:'A)) (m:fun('A,num) y:'A))))))))) (#WF:fun(fun('A,fun('A,bool)),bool) (\x:'A. (\y:'A. ((#\/:fun(bool,fun(bool,bool)) (((#MEASURE:fun(fun('A,num),fun('A,fun('A,bool))) m:fun('A,num)) x:'A) y:'A)) ((R:fun('A,fun('A,bool)) x:'A) y:'A))))))))))
      #|WF_PROJ_EQ =  |- ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) (P:fun('A,bool) x:'A)) (#WF:fun(fun('B,fun('B,bool)),bool) (R:fun('A,fun('B,fun('B,bool))) x:'A)))))) (#WF:fun(fun(prod('A,'B),fun(prod('A,'B),bool)),bool) (#GABS:fun(fun(fun(prod('A,'B),fun(prod('A,'B),bool)),bool),fun(prod('A,'B),fun(prod('A,'B),bool))) (\f:fun(prod('A,'B),fun(prod('A,'B),bool)). (#forall:fun(fun('A,bool),bool) (\x':'A. (#forall:fun(fun('B,bool),bool) (\y':'B. ((#GEQ:fun(fun(prod('A,'B),bool),fun(fun(prod('A,'B),bool),bool)) (f:fun(prod('A,'B),fun(prod('A,'B),bool)) ((#,:fun('A,fun('B,prod('A,'B))) x':'A) y':'B))) (#GABS:fun(fun(fun(prod('A,'B),bool),bool),fun(prod('A,'B),bool)) (\f:fun(prod('A,'B),bool). (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('B,bool),bool) (\y:'B. ((#GEQ:fun(bool,fun(bool,bool)) (f:fun(prod('A,'B),bool) ((#,:fun('A,fun('B,prod('A,'B))) x:'A) y:'B))) ((#/\:fun(bool,fun(bool,bool)) (P:fun('A,bool) x:'A)) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('A,fun('A,bool)) x':'A) x:'A)) (((R:fun('A,fun('B,fun('B,bool))) x:'A) y':'B) y:'B)))))))))))))))))))
      #|OCC =  |- (#forall:fun(fun(num,bool),bool) (\x:num. (#forall:fun(fun(list(prod(num,term)),bool),bool) (\env:list(prod(num,term)). (#forall:fun(fun(num,bool),bool) (\y:num. ((#=:fun(bool,fun(bool,bool)) (((#OCC:fun(list(prod(num,term)),fun(num,fun(num,bool))) env:list(prod(num,term))) x:num) y:num)) (#?:fun(fun(term,bool),bool) (\t:term. ((#/\:fun(bool,fun(bool,bool)) ((#MEM:fun(prod(num,term),fun(list(prod(num,term)),bool)) ((#,:fun(num,fun(term,prod(num,term))) x:num) t:term)) env:list(prod(num,term)))) ((#IN:fun(num,fun(fun(num,bool),bool)) y:num) (#FVT:fun(term,fun(num,bool)) t:term))))))))))))
      #|LOOPFREE =  |- (#forall:fun(fun(list(prod(num,term)),bool),bool) (\env:list(prod(num,term)). ((#=:fun(bool,fun(bool,bool)) (#LOOPFREE:fun(list(prod(num,term)),bool) env:list(prod(num,term)))) (#forall:fun(fun(num,bool),bool) (\z:num. (#~:fun(bool,bool) (((#TC:fun(fun(num,fun(num,bool)),fun(num,fun(num,bool))) (#OCC:fun(list(prod(num,term)),fun(num,fun(num,bool))) env:list(prod(num,term)))) z:num) z:num)))))))
      #|LOOP_BREAK =  |- (#forall:fun(fun(list(prod(num,term)),bool),bool) (\env:list(prod(num,term)). (#forall:fun(fun(num,bool),bool) (\x:num. (#forall:fun(fun(term,bool),bool) (\t:term. (#forall:fun(fun(num,bool),bool) (\u:num. (#forall:fun(fun(num,bool),bool) (\v:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (((#TC:fun(fun(num,fun(num,bool)),fun(num,fun(num,bool))) (#OCC:fun(list(prod(num,term)),fun(num,fun(num,bool))) ((#CONS:fun(prod(num,term),fun(list(prod(num,term)),list(prod(num,term)))) ((#,:fun(num,fun(term,prod(num,term))) x:num) t:term)) env:list(prod(num,term))))) u:num) v:num)) (#~:fun(bool,bool) (((#TC:fun(fun(num,fun(num,bool)),fun(num,fun(num,bool))) (#OCC:fun(list(prod(num,term)),fun(num,fun(num,bool))) env:list(prod(num,term)))) u:num) v:num)))) (#?:fun(fun(num,bool),bool) (\y:num. ((#/\:fun(bool,fun(bool,bool)) (((#RTC:fun(fun(num,fun(num,bool)),fun(num,fun(num,bool))) (#OCC:fun(list(prod(num,term)),fun(num,fun(num,bool))) env:list(prod(num,term)))) u:num) x:num)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(num,fun(fun(num,bool),bool)) y:num) (#FVT:fun(term,fun(num,bool)) t:term))) (((#RTC:fun(fun(num,fun(num,bool)),fun(num,fun(num,bool))) (#OCC:fun(list(prod(num,term)),fun(num,fun(num,bool))) env:list(prod(num,term)))) y:num) v:num))))))))))))))))
      #|LOOPFREE_PRESERVE =  |- ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#LOOPFREE:fun(list(prod(num,term)),bool) env:list(prod(num,term)))) (#~:fun(bool,bool) (#?:fun(fun(num,bool),bool) (\y:num. ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(num,fun(fun(num,bool),bool)) y:num) (#FVT:fun(term,fun(num,bool)) t:term))) (((#RTC:fun(fun(num,fun(num,bool)),fun(num,fun(num,bool))) (#OCC:fun(list(prod(num,term)),fun(num,fun(num,bool))) env:list(prod(num,term)))) y:num) x:num))))))) (#LOOPFREE:fun(list(prod(num,term)),bool) ((#CONS:fun(prod(num,term),fun(list(prod(num,term)),list(prod(num,term)))) ((#,:fun(num,fun(term,prod(num,term))) x:num) t:term)) env:list(prod(num,term)))))
      #|LOOPFREE_PRESERVE_EQ =  |- ((#==>:fun(bool,fun(bool,bool)) (#LOOPFREE:fun(list(prod(num,term)),bool) env:list(prod(num,term)))) ((#=:fun(bool,fun(bool,bool)) (#LOOPFREE:fun(list(prod(num,term)),bool) ((#CONS:fun(prod(num,term),fun(list(prod(num,term)),list(prod(num,term)))) ((#,:fun(num,fun(term,prod(num,term))) x:num) t:term)) env:list(prod(num,term))))) (#~:fun(bool,bool) (#?:fun(fun(num,bool),bool) (\y:num. ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(num,fun(fun(num,bool),bool)) y:num) (#FVT:fun(term,fun(num,bool)) t:term))) (((#RTC:fun(fun(num,fun(num,bool)),fun(num,fun(num,bool))) (#OCC:fun(list(prod(num,term)),fun(num,fun(num,bool))) env:list(prod(num,term)))) y:num) x:num)))))))
      #|LOOPFREE_WF =  |- (#forall:fun(fun(list(prod(num,term)),bool),bool) (\env:list(prod(num,term)). ((#==>:fun(bool,fun(bool,bool)) (#LOOPFREE:fun(list(prod(num,term)),bool) env:list(prod(num,term)))) (#WF:fun(fun(num,fun(num,bool)),bool) (\x:num. (\y:num. (((#OCC:fun(list(prod(num,term)),fun(num,fun(num,bool))) env:list(prod(num,term))) y:num) x:num)))))))
      #|LOOPFREE_WF_TERM =  |- (#forall:fun(fun(list(prod(num,term)),bool),bool) (\env:list(prod(num,term)). ((#==>:fun(bool,fun(bool,bool)) (#LOOPFREE:fun(list(prod(num,term)),bool) env:list(prod(num,term)))) (#WF:fun(fun(term,fun(term,bool)),bool) (\s:term. (\t:term. (#?:fun(fun(num,bool),bool) (\y:num. ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(num,fun(fun(num,bool),bool)) y:num) (#FVT:fun(term,fun(num,bool)) t:term))) ((#MEM:fun(prod(num,term),fun(list(prod(num,term)),bool)) ((#,:fun(num,fun(term,prod(num,term))) y:num) s:term)) env:list(prod(num,term))))))))))))
      #|LOOPCHECK_EXISTS =  |- (#forall:fun(fun(list(prod(num,term)),bool),bool) (\env:list(prod(num,term)). (#forall:fun(fun(num,bool),bool) (\x:num. ((#==>:fun(bool,fun(bool,bool)) (#LOOPFREE:fun(list(prod(num,term)),bool) env:list(prod(num,term)))) (#?:fun(fun(fun(term,bool),bool),bool) (\loopcheck:fun(term,bool). (#forall:fun(fun(term,bool),bool) (\t:term. ((#=:fun(bool,fun(bool,bool)) (loopcheck:fun(term,bool) t:term)) (#?:fun(fun(num,bool),bool) (\y:num. ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(num,fun(fun(num,bool),bool)) y:num) (#FVT:fun(term,fun(num,bool)) t:term))) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) y:num) x:num)) (#?:fun(fun(term,bool),bool) (\s:term. ((#/\:fun(bool,fun(bool,bool)) ((#MEM:fun(prod(num,term),fun(list(prod(num,term)),bool)) ((#,:fun(num,fun(term,prod(num,term))) y:num) s:term)) env:list(prod(num,term)))) (loopcheck:fun(term,bool) s:term))))))))))))))))))
      #|loopcheck_raw =  |- (#forall:fun(fun(list(prod(num,term)),bool),bool) (\env:list(prod(num,term)). (#forall:fun(fun(num,bool),bool) (\x:num. ((#==>:fun(bool,fun(bool,bool)) (#LOOPFREE:fun(list(prod(num,term)),bool) env:list(prod(num,term)))) (#forall:fun(fun(term,bool),bool) (\t:term. ((#=:fun(bool,fun(bool,bool)) (((#loopcheck:fun(list(prod(num,term)),fun(num,fun(term,bool))) env:list(prod(num,term))) x:num) t:term)) (#?:fun(fun(num,bool),bool) (\y:num. ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(num,fun(fun(num,bool),bool)) y:num) (#FVT:fun(term,fun(num,bool)) t:term))) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) y:num) x:num)) (#?:fun(fun(term,bool),bool) (\s:term. ((#/\:fun(bool,fun(bool,bool)) ((#MEM:fun(prod(num,term),fun(list(prod(num,term)),bool)) ((#,:fun(num,fun(term,prod(num,term))) y:num) s:term)) env:list(prod(num,term)))) (((#loopcheck:fun(list(prod(num,term)),fun(num,fun(term,bool))) env:list(prod(num,term))) x:num) s:term))))))))))))))))
      #|loopcheck =  |- (#forall:fun(fun(list(prod(num,term)),bool),bool) (\env:list(prod(num,term)). (#forall:fun(fun(num,bool),bool) (\x:num. ((#==>:fun(bool,fun(bool,bool)) (#LOOPFREE:fun(list(prod(num,term)),bool) env:list(prod(num,term)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\x:num. (#forall:fun(fun(num,bool),bool) (\y:num. ((#=:fun(bool,fun(bool,bool)) (((#loopcheck:fun(list(prod(num,term)),fun(num,fun(term,bool))) env:list(prod(num,term))) x:num) (#V:fun(num,term) y:num))) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) y:num) x:num)) (#?:fun(fun(term,bool),bool) (\s:term. ((#/\:fun(bool,fun(bool,bool)) ((#MEM:fun(prod(num,term),fun(list(prod(num,term)),bool)) ((#,:fun(num,fun(term,prod(num,term))) y:num) s:term)) env:list(prod(num,term)))) (((#loopcheck:fun(list(prod(num,term)),fun(num,fun(term,bool))) env:list(prod(num,term))) x:num) s:term))))))))))) (#forall:fun(fun(num,bool),bool) (\f:num. (#forall:fun(fun(list(term),bool),bool) (\args:list(term). ((#=:fun(bool,fun(bool,bool)) (((#loopcheck:fun(list(prod(num,term)),fun(num,fun(term,bool))) env:list(prod(num,term))) x:num) ((#Fn:fun(num,fun(list(term),term)) f:num) args:list(term)))) ((#EX:fun(fun(term,bool),fun(list(term),bool)) ((#loopcheck:fun(list(prod(num,term)),fun(num,fun(term,bool))) env:list(prod(num,term))) x:num)) args:list(term)))))))))))))
      #|LOOPCHECK =  |- (#forall:fun(fun(list(prod(num,term)),bool),bool) (\env:list(prod(num,term)). (#forall:fun(fun(num,bool),bool) (\x:num. (#forall:fun(fun(term,bool),bool) (\t:term. ((#==>:fun(bool,fun(bool,bool)) (#LOOPFREE:fun(list(prod(num,term)),bool) env:list(prod(num,term)))) ((#=:fun(bool,fun(bool,bool)) (((#loopcheck:fun(list(prod(num,term)),fun(num,fun(term,bool))) env:list(prod(num,term))) x:num) t:term)) (#~:fun(bool,bool) (#LOOPFREE:fun(list(prod(num,term)),bool) ((#CONS:fun(prod(num,term),fun(list(prod(num,term)),list(prod(num,term)))) ((#,:fun(num,fun(term,prod(num,term))) x:num) t:term)) env:list(prod(num,term)))))))))))))
      #|rightsubst =  |- (#forall:fun(fun(num,bool),bool) (\y:num. (#forall:fun(fun(num,bool),bool) (\x:num. (#forall:fun(fun(term,bool),bool) (\t:term. (#forall:fun(fun(term,bool),bool) (\s:term. ((#=:fun(prod(num,term),fun(prod(num,term),bool)) ((#rightsubst:fun(prod(num,term),fun(prod(num,term),prod(num,term))) ((#,:fun(num,fun(term,prod(num,term))) x:num) t:term)) ((#,:fun(num,fun(term,prod(num,term))) y:num) s:term))) ((#,:fun(num,fun(term,prod(num,term))) y:num) ((#termsubst:fun(fun(num,term),fun(term,term)) (\z:num. (((#COND:fun(bool,fun(term,fun(term,term))) ((#=:fun(num,fun(num,bool)) z:num) x:num)) t:term) (#V:fun(num,term) z:num)))) s:term)))))))))))
      #|SOLVE_EXISTS =  |- (#?:fun(fun(fun(prod(list(prod(num,term)),list(prod(num,term))),list(prod(num,term))),bool),bool) (\SOLVE:fun(prod(list(prod(num,term)),list(prod(num,term))),list(prod(num,term))). (#forall:fun(fun(prod(list(prod(num,term)),list(prod(num,term))),bool),bool) (\pr:prod(list(prod(num,term)),list(prod(num,term))). ((#=:fun(list(prod(num,term)),fun(list(prod(num,term)),bool)) (SOLVE:fun(prod(list(prod(num,term)),list(prod(num,term))),list(prod(num,term))) pr:prod(list(prod(num,term)),list(prod(num,term))))) (((#COND:fun(bool,fun(list(prod(num,term)),fun(list(prod(num,term)),list(prod(num,term))))) ((#=:fun(list(prod(num,term)),fun(list(prod(num,term)),bool)) (#SND:fun(prod(list(prod(num,term)),list(prod(num,term))),list(prod(num,term))) pr:prod(list(prod(num,term)),list(prod(num,term))))) #NIL:list(prod(num,term)))) (#FST:fun(prod(list(prod(num,term)),list(prod(num,term))),list(prod(num,term))) pr:prod(list(prod(num,term)),list(prod(num,term))))) (SOLVE:fun(prod(list(prod(num,term)),list(prod(num,term))),list(prod(num,term))) ((#,:fun(list(prod(num,term)),fun(list(prod(num,term)),prod(list(prod(num,term)),list(prod(num,term))))) ((#CONS:fun(prod(num,term),fun(list(prod(num,term)),list(prod(num,term)))) (#HD:fun(list(prod(num,term)),prod(num,term)) (#SND:fun(prod(list(prod(num,term)),list(prod(num,term))),list(prod(num,term))) pr:prod(list(prod(num,term)),list(prod(num,term)))))) ((#MAP:fun(fun(prod(num,term),prod(num,term)),fun(list(prod(num,term)),list(prod(num,term)))) (#rightsubst:fun(prod(num,term),fun(prod(num,term),prod(num,term))) (#HD:fun(list(prod(num,term)),prod(num,term)) (#SND:fun(prod(list(prod(num,term)),list(prod(num,term))),list(prod(num,term))) pr:prod(list(prod(num,term)),list(prod(num,term))))))) (#FST:fun(prod(list(prod(num,term)),list(prod(num,term))),list(prod(num,term))) pr:prod(list(prod(num,term)),list(prod(num,term))))))) ((#MAP:fun(fun(prod(num,term),prod(num,term)),fun(list(prod(num,term)),list(prod(num,term)))) (#rightsubst:fun(prod(num,term),fun(prod(num,term),prod(num,term))) (#HD:fun(list(prod(num,term)),prod(num,term)) (#SND:fun(prod(list(prod(num,term)),list(prod(num,term))),list(prod(num,term))) pr:prod(list(prod(num,term)),list(prod(num,term))))))) (#TL:fun(list(prod(num,term)),list(prod(num,term))) (#SND:fun(prod(list(prod(num,term)),list(prod(num,term))),list(prod(num,term))) pr:prod(list(prod(num,term)),list(prod(num,term))))))))))))))
      #|SOLVEC_RAW =  |- (#forall:fun(fun(prod(list(prod(num,term)),list(prod(num,term))),bool),bool) (\pr:prod(list(prod(num,term)),list(prod(num,term))). ((#=:fun(list(prod(num,term)),fun(list(prod(num,term)),bool)) (#SOLVEC:fun(prod(list(prod(num,term)),list(prod(num,term))),list(prod(num,term))) pr:prod(list(prod(num,term)),list(prod(num,term))))) (((#COND:fun(bool,fun(list(prod(num,term)),fun(list(prod(num,term)),list(prod(num,term))))) ((#=:fun(list(prod(num,term)),fun(list(prod(num,term)),bool)) (#SND:fun(prod(list(prod(num,term)),list(prod(num,term))),list(prod(num,term))) pr:prod(list(prod(num,term)),list(prod(num,term))))) #NIL:list(prod(num,term)))) (#FST:fun(prod(list(prod(num,term)),list(prod(num,term))),list(prod(num,term))) pr:prod(list(prod(num,term)),list(prod(num,term))))) (#SOLVEC:fun(prod(list(prod(num,term)),list(prod(num,term))),list(prod(num,term))) ((#,:fun(list(prod(num,term)),fun(list(prod(num,term)),prod(list(prod(num,term)),list(prod(num,term))))) ((#CONS:fun(prod(num,term),fun(list(prod(num,term)),list(prod(num,term)))) (#HD:fun(list(prod(num,term)),prod(num,term)) (#SND:fun(prod(list(prod(num,term)),list(prod(num,term))),list(prod(num,term))) pr:prod(list(prod(num,term)),list(prod(num,term)))))) ((#MAP:fun(fun(prod(num,term),prod(num,term)),fun(list(prod(num,term)),list(prod(num,term)))) (#rightsubst:fun(prod(num,term),fun(prod(num,term),prod(num,term))) (#HD:fun(list(prod(num,term)),prod(num,term)) (#SND:fun(prod(list(prod(num,term)),list(prod(num,term))),list(prod(num,term))) pr:prod(list(prod(num,term)),list(prod(num,term))))))) (#FST:fun(prod(list(prod(num,term)),list(prod(num,term))),list(prod(num,term))) pr:prod(list(prod(num,term)),list(prod(num,term))))))) ((#MAP:fun(fun(prod(num,term),prod(num,term)),fun(list(prod(num,term)),list(prod(num,term)))) (#rightsubst:fun(prod(num,term),fun(prod(num,term),prod(num,term))) (#HD:fun(list(prod(num,term)),prod(num,term)) (#SND:fun(prod(list(prod(num,term)),list(prod(num,term))),list(prod(num,term))) pr:prod(list(prod(num,term)),list(prod(num,term))))))) (#TL:fun(list(prod(num,term)),list(prod(num,term))) (#SND:fun(prod(list(prod(num,term)),list(prod(num,term))),list(prod(num,term))) pr:prod(list(prod(num,term)),list(prod(num,term))))))))))))
      #|SOLVE =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list(prod(num,term)),bool),bool) (\sol:list(prod(num,term)). ((#=:fun(list(prod(num,term)),fun(list(prod(num,term)),bool)) ((#SOLVE:fun(list(prod(num,term)),fun(list(prod(num,term)),list(prod(num,term)))) sol:list(prod(num,term))) #NIL:list(prod(num,term)))) sol:list(prod(num,term)))))) (#forall:fun(fun(list(prod(num,term)),bool),bool) (\sol:list(prod(num,term)). (#forall:fun(fun(prod(num,term),bool),bool) (\p:prod(num,term). (#forall:fun(fun(list(prod(num,term)),bool),bool) (\oth:list(prod(num,term)). ((#=:fun(list(prod(num,term)),fun(list(prod(num,term)),bool)) ((#SOLVE:fun(list(prod(num,term)),fun(list(prod(num,term)),list(prod(num,term)))) sol:list(prod(num,term))) ((#CONS:fun(prod(num,term),fun(list(prod(num,term)),list(prod(num,term)))) p:prod(num,term)) oth:list(prod(num,term))))) ((#SOLVE:fun(list(prod(num,term)),fun(list(prod(num,term)),list(prod(num,term)))) ((#CONS:fun(prod(num,term),fun(list(prod(num,term)),list(prod(num,term)))) p:prod(num,term)) ((#MAP:fun(fun(prod(num,term),prod(num,term)),fun(list(prod(num,term)),list(prod(num,term)))) (#rightsubst:fun(prod(num,term),fun(prod(num,term),prod(num,term))) p:prod(num,term))) sol:list(prod(num,term))))) ((#MAP:fun(fun(prod(num,term),prod(num,term)),fun(list(prod(num,term)),list(prod(num,term)))) (#rightsubst:fun(prod(num,term),fun(prod(num,term),prod(num,term))) p:prod(num,term))) oth:list(prod(num,term))))))))))))
      #|CONFLICTFREE =  |- (#forall:fun(fun(list(prod(num,term)),bool),bool) (\l:list(prod(num,term)). ((#=:fun(bool,fun(bool,bool)) (#CONFLICTFREE:fun(list(prod(num,term)),bool) l:list(prod(num,term)))) (#forall:fun(fun(num,bool),bool) (\x:num. ((#<=:fun(num,fun(num,bool)) (#LENGTH:fun(list(prod(num,term)),num) ((#FILTER:fun(fun(prod(num,term),bool),fun(list(prod(num,term)),list(prod(num,term)))) (#GABS:fun(fun(fun(prod(num,term),bool),bool),fun(prod(num,term),bool)) (\f:fun(prod(num,term),bool). (#forall:fun(fun(num,bool),bool) (\y:num. (#forall:fun(fun(term,bool),bool) (\s:term. ((#GEQ:fun(bool,fun(bool,bool)) (f:fun(prod(num,term),bool) ((#,:fun(num,fun(term,prod(num,term))) y:num) s:term))) ((#=:fun(num,fun(num,bool)) y:num) x:num))))))))) l:list(prod(num,term))))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))
      #|SOLVE_PRESERVES_LOOPFREE_LEMMA =  |- (#forall:fun(fun(prod(num,term),bool),bool) (\p:prod(num,term). (#forall:fun(fun(list(prod(num,term)),bool),bool) (\oth:list(prod(num,term)). (#forall:fun(fun(num,bool),bool) (\x:num. (#forall:fun(fun(num,bool),bool) (\y:num. ((#==>:fun(bool,fun(bool,bool)) (((#TC:fun(fun(num,fun(num,bool)),fun(num,fun(num,bool))) (#OCC:fun(list(prod(num,term)),fun(num,fun(num,bool))) ((#MAP:fun(fun(prod(num,term),prod(num,term)),fun(list(prod(num,term)),list(prod(num,term)))) (#rightsubst:fun(prod(num,term),fun(prod(num,term),prod(num,term))) p:prod(num,term))) oth:list(prod(num,term))))) x:num) y:num)) (((#TC:fun(fun(num,fun(num,bool)),fun(num,fun(num,bool))) (#OCC:fun(list(prod(num,term)),fun(num,fun(num,bool))) ((#CONS:fun(prod(num,term),fun(list(prod(num,term)),list(prod(num,term)))) p:prod(num,term)) oth:list(prod(num,term))))) x:num) y:num))))))))))
      #|SOLVE_PRESERVES_LOOPFREE =  |- (#forall:fun(fun(prod(num,term),bool),bool) (\p:prod(num,term). (#forall:fun(fun(list(prod(num,term)),bool),bool) (\oth:list(prod(num,term)). ((#==>:fun(bool,fun(bool,bool)) (#LOOPFREE:fun(list(prod(num,term)),bool) ((#CONS:fun(prod(num,term),fun(list(prod(num,term)),list(prod(num,term)))) p:prod(num,term)) oth:list(prod(num,term))))) (#LOOPFREE:fun(list(prod(num,term)),bool) ((#MAP:fun(fun(prod(num,term),prod(num,term)),fun(list(prod(num,term)),list(prod(num,term)))) (#rightsubst:fun(prod(num,term),fun(prod(num,term),prod(num,term))) p:prod(num,term))) oth:list(prod(num,term)))))))))
      #|SOLVE_PRESERVES_CONFLICTFREE_LEMMA =  |- (#forall:fun(fun(prod(num,term),bool),bool) (\p:prod(num,term). (#forall:fun(fun(num,bool),bool) (\x:num. ((#=:fun(fun(prod(num,term),bool),fun(fun(prod(num,term),bool),bool)) ((#o:fun(fun(prod(num,term),bool),fun(fun(prod(num,term),prod(num,term)),fun(prod(num,term),bool))) (#GABS:fun(fun(fun(prod(num,term),bool),bool),fun(prod(num,term),bool)) (\f:fun(prod(num,term),bool). (#forall:fun(fun(num,bool),bool) (\y:num. (#forall:fun(fun(term,bool),bool) (\s:term. ((#GEQ:fun(bool,fun(bool,bool)) (f:fun(prod(num,term),bool) ((#,:fun(num,fun(term,prod(num,term))) y:num) s:term))) ((#=:fun(num,fun(num,bool)) y:num) x:num))))))))) (#rightsubst:fun(prod(num,term),fun(prod(num,term),prod(num,term))) p:prod(num,term)))) (#GABS:fun(fun(fun(prod(num,term),bool),bool),fun(prod(num,term),bool)) (\f:fun(prod(num,term),bool). (#forall:fun(fun(num,bool),bool) (\y:num. (#forall:fun(fun(term,bool),bool) (\s:term. ((#GEQ:fun(bool,fun(bool,bool)) (f:fun(prod(num,term),bool) ((#,:fun(num,fun(term,prod(num,term))) y:num) s:term))) ((#=:fun(num,fun(num,bool)) y:num) x:num)))))))))))))
      #|SOLVE_PRESERVES_CONFLICTFREE =  |- ((#==>:fun(bool,fun(bool,bool)) (#CONFLICTFREE:fun(list(prod(num,term)),bool) ((#APPEND:fun(list(prod(num,term)),fun(list(prod(num,term)),list(prod(num,term)))) sol:list(prod(num,term))) ((#CONS:fun(prod(num,term),fun(list(prod(num,term)),list(prod(num,term)))) p:prod(num,term)) oth:list(prod(num,term)))))) (#CONFLICTFREE:fun(list(prod(num,term)),bool) ((#APPEND:fun(list(prod(num,term)),fun(list(prod(num,term)),list(prod(num,term)))) ((#CONS:fun(prod(num,term),fun(list(prod(num,term)),list(prod(num,term)))) p:prod(num,term)) ((#MAP:fun(fun(prod(num,term),prod(num,term)),fun(list(prod(num,term)),list(prod(num,term)))) (#rightsubst:fun(prod(num,term),fun(prod(num,term),prod(num,term))) p:prod(num,term))) sol:list(prod(num,term))))) ((#MAP:fun(fun(prod(num,term),prod(num,term)),fun(list(prod(num,term)),list(prod(num,term)))) (#rightsubst:fun(prod(num,term),fun(prod(num,term),prod(num,term))) p:prod(num,term))) oth:list(prod(num,term))))))
      #|SOLVE_PRESERVES_DEFREE =  |- ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#LOOPFREE:fun(list(prod(num,term)),bool) ((#CONS:fun(prod(num,term),fun(list(prod(num,term)),list(prod(num,term)))) p:prod(num,term)) oth:list(prod(num,term))))) (#forall:fun(fun(num,bool),bool) (\x:num. (#forall:fun(fun(num,bool),bool) (\y:num. (#forall:fun(fun(term,bool),bool) (\s:term. (#forall:fun(fun(term,bool),bool) (\t:term. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#MEM:fun(prod(num,term),fun(list(prod(num,term)),bool)) ((#,:fun(num,fun(term,prod(num,term))) x:num) t:term)) sol:list(prod(num,term)))) ((#MEM:fun(prod(num,term),fun(list(prod(num,term)),bool)) ((#,:fun(num,fun(term,prod(num,term))) y:num) s:term)) ((#APPEND:fun(list(prod(num,term)),fun(list(prod(num,term)),list(prod(num,term)))) sol:list(prod(num,term))) ((#CONS:fun(prod(num,term),fun(list(prod(num,term)),list(prod(num,term)))) p:prod(num,term)) oth:list(prod(num,term))))))) (#~:fun(bool,bool) ((#IN:fun(num,fun(fun(num,bool),bool)) x:num) (#FVT:fun(term,fun(num,bool)) s:term)))))))))))))) (#forall:fun(fun(num,bool),bool) (\x:num. (#forall:fun(fun(num,bool),bool) (\y:num. (#forall:fun(fun(term,bool),bool) (\s:term. (#forall:fun(fun(term,bool),bool) (\t:term. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#MEM:fun(prod(num,term),fun(list(prod(num,term)),bool)) ((#,:fun(num,fun(term,prod(num,term))) x:num) t:term)) ((#CONS:fun(prod(num,term),fun(list(prod(num,term)),list(prod(num,term)))) p:prod(num,term)) ((#MAP:fun(fun(prod(num,term),prod(num,term)),fun(list(prod(num,term)),list(prod(num,term)))) (#rightsubst:fun(prod(num,term),fun(prod(num,term),prod(num,term))) p:prod(num,term))) sol:list(prod(num,term)))))) ((#MEM:fun(prod(num,term),fun(list(prod(num,term)),bool)) ((#,:fun(num,fun(term,prod(num,term))) y:num) s:term)) ((#APPEND:fun(list(prod(num,term)),fun(list(prod(num,term)),list(prod(num,term)))) ((#CONS:fun(prod(num,term),fun(list(prod(num,term)),list(prod(num,term)))) p:prod(num,term)) ((#MAP:fun(fun(prod(num,term),prod(num,term)),fun(list(prod(num,term)),list(prod(num,term)))) (#rightsubst:fun(prod(num,term),fun(prod(num,term),prod(num,term))) p:prod(num,term))) sol:list(prod(num,term))))) ((#MAP:fun(fun(prod(num,term),prod(num,term)),fun(list(prod(num,term)),list(prod(num,term)))) (#rightsubst:fun(prod(num,term),fun(prod(num,term),prod(num,term))) p:prod(num,term))) oth:list(prod(num,term))))))) (#~:fun(bool,bool) ((#IN:fun(num,fun(fun(num,bool),bool)) x:num) (#FVT:fun(term,fun(num,bool)) s:term)))))))))))))
      #|SOLVE_PRESERVES_UNIFIERS =  |- ((#=:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\x:num. (#forall:fun(fun(term,bool),bool) (\t:term. ((#==>:fun(bool,fun(bool,bool)) ((#MEM:fun(prod(num,term),fun(list(prod(num,term)),bool)) ((#,:fun(num,fun(term,prod(num,term))) x:num) t:term)) ((#APPEND:fun(list(prod(num,term)),fun(list(prod(num,term)),list(prod(num,term)))) sol:list(prod(num,term))) ((#CONS:fun(prod(num,term),fun(list(prod(num,term)),list(prod(num,term)))) p:prod(num,term)) oth:list(prod(num,term)))))) ((#=:fun(term,fun(term,bool)) (i:fun(num,term) x:num)) ((#termsubst:fun(fun(num,term),fun(term,term)) i:fun(num,term)) t:term)))))))) (#forall:fun(fun(num,bool),bool) (\x:num. (#forall:fun(fun(term,bool),bool) (\t:term. ((#==>:fun(bool,fun(bool,bool)) ((#MEM:fun(prod(num,term),fun(list(prod(num,term)),bool)) ((#,:fun(num,fun(term,prod(num,term))) x:num) t:term)) ((#APPEND:fun(list(prod(num,term)),fun(list(prod(num,term)),list(prod(num,term)))) ((#CONS:fun(prod(num,term),fun(list(prod(num,term)),list(prod(num,term)))) p:prod(num,term)) ((#MAP:fun(fun(prod(num,term),prod(num,term)),fun(list(prod(num,term)),list(prod(num,term)))) (#rightsubst:fun(prod(num,term),fun(prod(num,term),prod(num,term))) p:prod(num,term))) sol:list(prod(num,term))))) ((#MAP:fun(fun(prod(num,term),prod(num,term)),fun(list(prod(num,term)),list(prod(num,term)))) (#rightsubst:fun(prod(num,term),fun(prod(num,term),prod(num,term))) p:prod(num,term))) oth:list(prod(num,term)))))) ((#=:fun(term,fun(term,bool)) (i:fun(num,term) x:num)) ((#termsubst:fun(fun(num,term),fun(term,term)) i:fun(num,term)) t:term))))))))
      #|SOLVE_WORKS_GENERAL =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(list(prod(num,term)),bool),bool) (\env:list(prod(num,term)). (#forall:fun(fun(list(prod(num,term)),bool),bool) (\sol:list(prod(num,term)). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) (#LENGTH:fun(list(prod(num,term)),num) env:list(prod(num,term)))) n:num)) ((#/\:fun(bool,fun(bool,bool)) (#LOOPFREE:fun(list(prod(num,term)),bool) env:list(prod(num,term)))) ((#/\:fun(bool,fun(bool,bool)) (#CONFLICTFREE:fun(list(prod(num,term)),bool) ((#APPEND:fun(list(prod(num,term)),fun(list(prod(num,term)),list(prod(num,term)))) sol:list(prod(num,term))) env:list(prod(num,term))))) (#forall:fun(fun(num,bool),bool) (\x:num. (#forall:fun(fun(num,bool),bool) (\y:num. (#forall:fun(fun(term,bool),bool) (\s:term. (#forall:fun(fun(term,bool),bool) (\t:term. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#MEM:fun(prod(num,term),fun(list(prod(num,term)),bool)) ((#,:fun(num,fun(term,prod(num,term))) x:num) t:term)) sol:list(prod(num,term)))) ((#MEM:fun(prod(num,term),fun(list(prod(num,term)),bool)) ((#,:fun(num,fun(term,prod(num,term))) y:num) s:term)) ((#APPEND:fun(list(prod(num,term)),fun(list(prod(num,term)),list(prod(num,term)))) sol:list(prod(num,term))) env:list(prod(num,term)))))) (#~:fun(bool,bool) ((#IN:fun(num,fun(fun(num,bool),bool)) x:num) (#FVT:fun(term,fun(num,bool)) s:term)))))))))))))))) ((#/\:fun(bool,fun(bool,bool)) (#CONFLICTFREE:fun(list(prod(num,term)),bool) ((#SOLVE:fun(list(prod(num,term)),fun(list(prod(num,term)),list(prod(num,term)))) sol:list(prod(num,term))) env:list(prod(num,term))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(num,term),bool),bool) (\i:fun(num,term). ((#=:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\x:num. (#forall:fun(fun(term,bool),bool) (\t:term. ((#==>:fun(bool,fun(bool,bool)) ((#MEM:fun(prod(num,term),fun(list(prod(num,term)),bool)) ((#,:fun(num,fun(term,prod(num,term))) x:num) t:term)) ((#APPEND:fun(list(prod(num,term)),fun(list(prod(num,term)),list(prod(num,term)))) sol:list(prod(num,term))) env:list(prod(num,term))))) ((#=:fun(term,fun(term,bool)) (i:fun(num,term) x:num)) ((#termsubst:fun(fun(num,term),fun(term,term)) i:fun(num,term)) t:term)))))))) (#forall:fun(fun(num,bool),bool) (\x:num. (#forall:fun(fun(term,bool),bool) (\t:term. ((#==>:fun(bool,fun(bool,bool)) ((#MEM:fun(prod(num,term),fun(list(prod(num,term)),bool)) ((#,:fun(num,fun(term,prod(num,term))) x:num) t:term)) ((#SOLVE:fun(list(prod(num,term)),fun(list(prod(num,term)),list(prod(num,term)))) sol:list(prod(num,term))) env:list(prod(num,term))))) ((#=:fun(term,fun(term,bool)) (i:fun(num,term) x:num)) ((#termsubst:fun(fun(num,term),fun(term,term)) i:fun(num,term)) t:term))))))))))) (#forall:fun(fun(num,bool),bool) (\x:num. (#forall:fun(fun(num,bool),bool) (\y:num. (#forall:fun(fun(term,bool),bool) (\s:term. (#forall:fun(fun(term,bool),bool) (\t:term. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#MEM:fun(prod(num,term),fun(list(prod(num,term)),bool)) ((#,:fun(num,fun(term,prod(num,term))) x:num) t:term)) ((#SOLVE:fun(list(prod(num,term)),fun(list(prod(num,term)),list(prod(num,term)))) sol:list(prod(num,term))) env:list(prod(num,term))))) ((#MEM:fun(prod(num,term),fun(list(prod(num,term)),bool)) ((#,:fun(num,fun(term,prod(num,term))) y:num) s:term)) ((#SOLVE:fun(list(prod(num,term)),fun(list(prod(num,term)),list(prod(num,term)))) sol:list(prod(num,term))) env:list(prod(num,term)))))) (#~:fun(bool,bool) ((#IN:fun(num,fun(fun(num,bool),bool)) x:num) (#FVT:fun(term,fun(num,bool)) s:term)))))))))))))))))))))
      #|SOLVE_WORKS =  |- (#forall:fun(fun(list(prod(num,term)),bool),bool) (\env:list(prod(num,term)). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#LOOPFREE:fun(list(prod(num,term)),bool) env:list(prod(num,term)))) (#CONFLICTFREE:fun(list(prod(num,term)),bool) env:list(prod(num,term))))) ((#/\:fun(bool,fun(bool,bool)) (#CONFLICTFREE:fun(list(prod(num,term)),bool) ((#SOLVE:fun(list(prod(num,term)),fun(list(prod(num,term)),list(prod(num,term)))) #NIL:list(prod(num,term))) env:list(prod(num,term))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(num,term),bool),bool) (\i:fun(num,term). ((#=:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\x:num. (#forall:fun(fun(term,bool),bool) (\t:term. ((#==>:fun(bool,fun(bool,bool)) ((#MEM:fun(prod(num,term),fun(list(prod(num,term)),bool)) ((#,:fun(num,fun(term,prod(num,term))) x:num) t:term)) env:list(prod(num,term)))) ((#=:fun(term,fun(term,bool)) (i:fun(num,term) x:num)) ((#termsubst:fun(fun(num,term),fun(term,term)) i:fun(num,term)) t:term)))))))) (#forall:fun(fun(num,bool),bool) (\x:num. (#forall:fun(fun(term,bool),bool) (\t:term. ((#==>:fun(bool,fun(bool,bool)) ((#MEM:fun(prod(num,term),fun(list(prod(num,term)),bool)) ((#,:fun(num,fun(term,prod(num,term))) x:num) t:term)) ((#SOLVE:fun(list(prod(num,term)),fun(list(prod(num,term)),list(prod(num,term)))) #NIL:list(prod(num,term))) env:list(prod(num,term))))) ((#=:fun(term,fun(term,bool)) (i:fun(num,term) x:num)) ((#termsubst:fun(fun(num,term),fun(term,term)) i:fun(num,term)) t:term))))))))))) (#forall:fun(fun(num,bool),bool) (\x:num. (#forall:fun(fun(num,bool),bool) (\y:num. (#forall:fun(fun(term,bool),bool) (\s:term. (#forall:fun(fun(term,bool),bool) (\t:term. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#MEM:fun(prod(num,term),fun(list(prod(num,term)),bool)) ((#,:fun(num,fun(term,prod(num,term))) x:num) t:term)) ((#SOLVE:fun(list(prod(num,term)),fun(list(prod(num,term)),list(prod(num,term)))) #NIL:list(prod(num,term))) env:list(prod(num,term))))) ((#MEM:fun(prod(num,term),fun(list(prod(num,term)),bool)) ((#,:fun(num,fun(term,prod(num,term))) y:num) s:term)) ((#SOLVE:fun(list(prod(num,term)),fun(list(prod(num,term)),list(prod(num,term)))) #NIL:list(prod(num,term))) env:list(prod(num,term)))))) (#~:fun(bool,bool) ((#IN:fun(num,fun(fun(num,bool),bool)) x:num) (#FVT:fun(term,fun(num,bool)) s:term)))))))))))))))))
      #|retval_INDUCT =  |- (#forall:fun(fun(fun(retval,bool),bool),bool) (\P:fun(retval,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P:fun(retval,bool) #TT:retval)) ((#/\:fun(bool,fun(bool,bool)) (P:fun(retval,bool) #FF:retval)) (P:fun(retval,bool) #Exception:retval)))) (#forall:fun(fun(retval,bool),bool) (\x:retval. (P:fun(retval,bool) x:retval))))))
      #|retval_RECURSION =  |- (#forall:fun(fun('Z,bool),bool) (\f0:'Z. (#forall:fun(fun('Z,bool),bool) (\f1:'Z. (#forall:fun(fun('Z,bool),bool) (\f2:'Z. (#?:fun(fun(fun(retval,'Z),bool),bool) (\fn_:fun(retval,'Z). ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('Z,fun('Z,bool)) (fn_:fun(retval,'Z) #TT:retval)) f0:'Z)) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('Z,fun('Z,bool)) (fn_:fun(retval,'Z) #FF:retval)) f1:'Z)) ((#=:fun('Z,fun('Z,bool)) (fn_:fun(retval,'Z) #Exception:retval)) f2:'Z)))))))))))
      #|retval_DISTINCT =  |- ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(retval,fun(retval,bool)) #TT:retval) #FF:retval))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(retval,fun(retval,bool)) #TT:retval) #Exception:retval))) (#~:fun(bool,bool) ((#=:fun(retval,fun(retval,bool)) #FF:retval) #Exception:retval))))
      #|ISTRIV_EXISTS =  |- (#forall:fun(fun(list(prod(num,term)),bool),bool) (\env:list(prod(num,term)). (#forall:fun(fun(num,bool),bool) (\x:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#LOOPFREE:fun(list(prod(num,term)),bool) env:list(prod(num,term)))) (#CONFLICTFREE:fun(list(prod(num,term)),bool) env:list(prod(num,term))))) (#?:fun(fun(fun(term,retval),bool),bool) (\istriv:fun(term,retval). (#forall:fun(fun(term,bool),bool) (\t:term. ((#=:fun(retval,fun(retval,bool)) (istriv:fun(term,retval) t:term)) (((#COND:fun(bool,fun(retval,fun(retval,retval))) ((#=:fun(term,fun(term,bool)) t:term) (#V:fun(num,term) x:num))) #TT:retval) (((#COND:fun(bool,fun(retval,fun(retval,retval))) (#?:fun(fun(num,bool),bool) (\y:num. ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(term,fun(term,bool)) t:term) (#V:fun(num,term) y:num))) ((#MEM:fun(num,fun(list(num),bool)) y:num) ((#MAP:fun(fun(prod(num,term),num),fun(list(prod(num,term)),list(num))) #FST:fun(prod(num,term),num)) env:list(prod(num,term)))))))) (istriv:fun(term,retval) ((#ASSOC:fun(num,fun(list(prod(num,term)),term)) (#@:fun(fun(num,bool),num) (\y:num. ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(term,fun(term,bool)) t:term) (#V:fun(num,term) y:num))) ((#MEM:fun(num,fun(list(num),bool)) y:num) ((#MAP:fun(fun(prod(num,term),num),fun(list(prod(num,term)),list(num))) #FST:fun(prod(num,term),num)) env:list(prod(num,term)))))))) env:list(prod(num,term))))) (((#COND:fun(bool,fun(retval,fun(retval,retval))) ((#IN:fun(num,fun(fun(num,bool),bool)) x:num) (#FVT:fun(term,fun(num,bool)) t:term))) #Exception:retval) (((#COND:fun(bool,fun(retval,fun(retval,retval))) (#?:fun(fun(num,bool),bool) (\y:num. (#?:fun(fun(term,bool),bool) (\s:term. ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(num,fun(fun(num,bool),bool)) y:num) (#FVT:fun(term,fun(num,bool)) t:term))) ((#/\:fun(bool,fun(bool,bool)) ((#MEM:fun(prod(num,term),fun(list(prod(num,term)),bool)) ((#,:fun(num,fun(term,prod(num,term))) y:num) s:term)) env:list(prod(num,term)))) (#~:fun(bool,bool) ((#=:fun(retval,fun(retval,bool)) (istriv:fun(term,retval) s:term)) #FF:retval))))))))) #Exception:retval) #FF:retval))))))))))))))
      #|istriv_raw =  |- (#forall:fun(fun(list(prod(num,term)),bool),bool) (\env:list(prod(num,term)). (#forall:fun(fun(num,bool),bool) (\x:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#LOOPFREE:fun(list(prod(num,term)),bool) env:list(prod(num,term)))) (#CONFLICTFREE:fun(list(prod(num,term)),bool) env:list(prod(num,term))))) (#forall:fun(fun(term,bool),bool) (\t:term. ((#=:fun(retval,fun(retval,bool)) (((#istriv:fun(list(prod(num,term)),fun(num,fun(term,retval))) env:list(prod(num,term))) x:num) t:term)) (((#COND:fun(bool,fun(retval,fun(retval,retval))) ((#=:fun(term,fun(term,bool)) t:term) (#V:fun(num,term) x:num))) #TT:retval) (((#COND:fun(bool,fun(retval,fun(retval,retval))) (#?:fun(fun(num,bool),bool) (\y:num. ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(term,fun(term,bool)) t:term) (#V:fun(num,term) y:num))) ((#MEM:fun(num,fun(list(num),bool)) y:num) ((#MAP:fun(fun(prod(num,term),num),fun(list(prod(num,term)),list(num))) #FST:fun(prod(num,term),num)) env:list(prod(num,term)))))))) (((#istriv:fun(list(prod(num,term)),fun(num,fun(term,retval))) env:list(prod(num,term))) x:num) ((#ASSOC:fun(num,fun(list(prod(num,term)),term)) (#@:fun(fun(num,bool),num) (\y:num. ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(term,fun(term,bool)) t:term) (#V:fun(num,term) y:num))) ((#MEM:fun(num,fun(list(num),bool)) y:num) ((#MAP:fun(fun(prod(num,term),num),fun(list(prod(num,term)),list(num))) #FST:fun(prod(num,term),num)) env:list(prod(num,term)))))))) env:list(prod(num,term))))) (((#COND:fun(bool,fun(retval,fun(retval,retval))) ((#IN:fun(num,fun(fun(num,bool),bool)) x:num) (#FVT:fun(term,fun(num,bool)) t:term))) #Exception:retval) (((#COND:fun(bool,fun(retval,fun(retval,retval))) (#?:fun(fun(num,bool),bool) (\y:num. (#?:fun(fun(term,bool),bool) (\s:term. ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(num,fun(fun(num,bool),bool)) y:num) (#FVT:fun(term,fun(num,bool)) t:term))) ((#/\:fun(bool,fun(bool,bool)) ((#MEM:fun(prod(num,term),fun(list(prod(num,term)),bool)) ((#,:fun(num,fun(term,prod(num,term))) y:num) s:term)) env:list(prod(num,term)))) (#~:fun(bool,bool) ((#=:fun(retval,fun(retval,bool)) (((#istriv:fun(list(prod(num,term)),fun(num,fun(term,retval))) env:list(prod(num,term))) x:num) s:term)) #FF:retval))))))))) #Exception:retval) #FF:retval))))))))))))
      #|istriv =  |- (#forall:fun(fun(list(prod(num,term)),bool),bool) (\env:list(prod(num,term)). (#forall:fun(fun(num,bool),bool) (\x:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#LOOPFREE:fun(list(prod(num,term)),bool) env:list(prod(num,term)))) (#CONFLICTFREE:fun(list(prod(num,term)),bool) env:list(prod(num,term))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\x:num. (#forall:fun(fun(num,bool),bool) (\y:num. ((#=:fun(retval,fun(retval,bool)) (((#istriv:fun(list(prod(num,term)),fun(num,fun(term,retval))) env:list(prod(num,term))) x:num) (#V:fun(num,term) y:num))) (((#COND:fun(bool,fun(retval,fun(retval,retval))) ((#=:fun(num,fun(num,bool)) y:num) x:num)) #TT:retval) (((#COND:fun(bool,fun(retval,fun(retval,retval))) ((#MEM:fun(num,fun(list(num),bool)) y:num) ((#MAP:fun(fun(prod(num,term),num),fun(list(prod(num,term)),list(num))) #FST:fun(prod(num,term),num)) env:list(prod(num,term))))) (((#istriv:fun(list(prod(num,term)),fun(num,fun(term,retval))) env:list(prod(num,term))) x:num) ((#ASSOC:fun(num,fun(list(prod(num,term)),term)) y:num) env:list(prod(num,term))))) #FF:retval)))))))) (#forall:fun(fun(num,bool),bool) (\f:num. (#forall:fun(fun(list(term),bool),bool) (\args:list(term). ((#=:fun(retval,fun(retval,bool)) (((#istriv:fun(list(prod(num,term)),fun(num,fun(term,retval))) env:list(prod(num,term))) x:num) ((#Fn:fun(num,fun(list(term),term)) f:num) args:list(term)))) (((#COND:fun(bool,fun(retval,fun(retval,retval))) ((#EX:fun(fun(term,bool),fun(list(term),bool)) (\a:term. (#~:fun(bool,bool) ((#=:fun(retval,fun(retval,bool)) (((#istriv:fun(list(prod(num,term)),fun(num,fun(term,retval))) env:list(prod(num,term))) x:num) a:term)) #FF:retval)))) args:list(term))) #Exception:retval) #FF:retval))))))))))))
      #|EQV =  |- (#forall:fun(fun('?4,bool),bool) (\x:'?4. (#forall:fun(fun(num,bool),bool) (\y:num. (#forall:fun(fun(list(prod('?4,term)),bool),bool) (\env:list(prod('?4,term)). ((#=:fun(bool,fun(bool,bool)) (((#EQV:fun(list(prod('?4,term)),fun('?4,fun(num,bool))) env:list(prod('?4,term))) x:'?4) y:num)) ((#MEM:fun(prod('?4,term),fun(list(prod('?4,term)),bool)) ((#,:fun('?4,fun(term,prod('?4,term))) x:'?4) (#V:fun(num,term) y:num))) env:list(prod('?4,term))))))))))
      #|EQV_IMP_OCC =  |- (#forall:fun(fun(list(prod(num,term)),bool),bool) (\env:list(prod(num,term)). (#forall:fun(fun(num,bool),bool) (\x:num. (#forall:fun(fun(num,bool),bool) (\y:num. ((#==>:fun(bool,fun(bool,bool)) (((#EQV:fun(list(prod(num,term)),fun(num,fun(num,bool))) env:list(prod(num,term))) x:num) y:num)) (((#OCC:fun(list(prod(num,term)),fun(num,fun(num,bool))) env:list(prod(num,term))) x:num) y:num))))))))
      #|ISTRIV_WORKS =  |- (#forall:fun(fun(list(prod(num,term)),bool),bool) (\env:list(prod(num,term)). (#forall:fun(fun(num,bool),bool) (\x:num. (#forall:fun(fun(term,bool),bool) (\t:term. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#LOOPFREE:fun(list(prod(num,term)),bool) env:list(prod(num,term)))) (#CONFLICTFREE:fun(list(prod(num,term)),bool) env:list(prod(num,term))))) ((#=:fun(retval,fun(retval,bool)) (((#istriv:fun(list(prod(num,term)),fun(num,fun(term,retval))) env:list(prod(num,term))) x:num) t:term)) (((#COND:fun(bool,fun(retval,fun(retval,retval))) (#?:fun(fun(num,bool),bool) (\y:num. ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(term,fun(term,bool)) t:term) (#V:fun(num,term) y:num))) (((#RTC:fun(fun(num,fun(num,bool)),fun(num,fun(num,bool))) (#EQV:fun(list(prod(num,term)),fun(num,fun(num,bool))) env:list(prod(num,term)))) y:num) x:num))))) #TT:retval) (((#COND:fun(bool,fun(retval,fun(retval,retval))) (#?:fun(fun(num,bool),bool) (\y:num. ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(num,fun(fun(num,bool),bool)) y:num) (#FVT:fun(term,fun(num,bool)) t:term))) (((#RTC:fun(fun(num,fun(num,bool)),fun(num,fun(num,bool))) (#OCC:fun(list(prod(num,term)),fun(num,fun(num,bool))) env:list(prod(num,term)))) y:num) x:num))))) #Exception:retval) #FF:retval))))))))))
      #|SUB1 =  |- (#forall:fun(fun(term,bool),bool) (\t:term. (#forall:fun(fun(term,bool),bool) (\s:term. ((#=:fun(bool,fun(bool,bool)) ((#SUB1:fun(term,fun(term,bool)) s:term) t:term)) (#?:fun(fun(num,bool),bool) (\f:num. (#?:fun(fun(list(term),bool),bool) (\args:list(term). ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(term,fun(term,bool)) t:term) ((#Fn:fun(num,fun(list(term),term)) f:num) args:list(term)))) ((#MEM:fun(term,fun(list(term),bool)) s:term) args:list(term))))))))))))
      #|WF_SUB1 =  |- (#WF:fun(fun(term,fun(term,bool)),bool) #SUB1:fun(term,fun(term,bool)))
      #|RTC_SUB1 =  |- (#forall:fun(fun(num,bool),bool) (\x:num. (#forall:fun(fun(term,bool),bool) (\t:term. ((#=:fun(bool,fun(bool,bool)) (((#RTC:fun(fun(term,fun(term,bool)),fun(term,fun(term,bool))) #SUB1:fun(term,fun(term,bool))) (#V:fun(num,term) x:num)) t:term)) ((#IN:fun(num,fun(fun(num,bool),bool)) x:num) (#FVT:fun(term,fun(num,bool)) t:term)))))))
      #|WF_SUBCOMPONENT =  |- ((#==>:fun(bool,fun(bool,bool)) (#LOOPFREE:fun(list(prod(num,term)),bool) env:list(prod(num,term)))) (#WF:fun(fun(term,fun(term,bool)),bool) (\s:term. (\t:term. (#?:fun(fun(num,bool),bool) (\x:num. ((#/\:fun(bool,fun(bool,bool)) ((#MEM:fun(prod(num,term),fun(list(prod(num,term)),bool)) ((#,:fun(num,fun(term,prod(num,term))) x:num) s:term)) env:list(prod(num,term)))) (((#RTC:fun(fun(term,fun(term,bool)),fun(term,fun(term,bool))) #SUB1:fun(term,fun(term,bool))) (#V:fun(num,term) x:num)) t:term))))))))
      #|WF_DESCENT =  |- ((#==>:fun(bool,fun(bool,bool)) (#LOOPFREE:fun(list(prod(num,term)),bool) env:list(prod(num,term)))) (#WF:fun(fun(term,fun(term,bool)),bool) (\s:term. (\t:term. ((#\/:fun(bool,fun(bool,bool)) (#?:fun(fun(num,bool),bool) (\x:num. ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(term,fun(term,bool)) t:term) (#V:fun(num,term) x:num))) ((#MEM:fun(prod(num,term),fun(list(prod(num,term)),bool)) ((#,:fun(num,fun(term,prod(num,term))) x:num) s:term)) env:list(prod(num,term))))))) (#?:fun(fun(num,bool),bool) (\f:num. (#?:fun(fun(list(term),bool),bool) (\args:list(term). ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(term,fun(term,bool)) t:term) ((#Fn:fun(num,fun(list(term),term)) f:num) args:list(term)))) ((#MEM:fun(term,fun(list(term),bool)) s:term) args:list(term))))))))))))
      #|termcases =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('?5,fun('?5,bool)) (((#termcases:fun(fun(num,'?5),fun(fun(num,fun(list(term),'?5)),fun(term,'?5))) cv:fun(num,'?5)) cf:fun(num,fun(list(term),'?5))) (#V:fun(num,term) v:num))) (cv:fun(num,'?5) v:num))) ((#=:fun('?5,fun('?5,bool)) (((#termcases:fun(fun(num,'?5),fun(fun(num,fun(list(term),'?5)),fun(term,'?5))) cv:fun(num,'?5)) cf:fun(num,fun(list(term),'?5))) ((#Fn:fun(num,fun(list(term),term)) f:num) args:list(term)))) ((cf:fun(num,fun(list(term),'?5)) f:num) args:list(term))))
      #|tpcases_def =  |- (#forall:fun(fun(fun(num,fun(term,'?6)),bool),bool) (\c2:fun(num,fun(term,'?6)). (#forall:fun(fun(fun(num,fun(list(term),fun(num,'?6))),bool),bool) (\c3:fun(num,fun(list(term),fun(num,'?6))). (#forall:fun(fun(fun(num,fun(list(term),fun(num,fun(list(term),'?6)))),bool),bool) (\c1:fun(num,fun(list(term),fun(num,fun(list(term),'?6)))). (#forall:fun(fun(term,bool),bool) (\t2:term. (#forall:fun(fun(term,bool),bool) (\t1:term. ((#=:fun('?6,fun('?6,bool)) ((((#tpcases:fun(fun(num,fun(list(term),fun(num,fun(list(term),'?6)))),fun(fun(num,fun(term,'?6)),fun(fun(num,fun(list(term),fun(num,'?6))),fun(prod(term,term),'?6)))) c1:fun(num,fun(list(term),fun(num,fun(list(term),'?6))))) c2:fun(num,fun(term,'?6))) c3:fun(num,fun(list(term),fun(num,'?6)))) ((#,:fun(term,fun(term,prod(term,term))) t1:term) t2:term))) (((#termcases:fun(fun(num,'?6),fun(fun(num,fun(list(term),'?6)),fun(term,'?6))) (\v1:num. (((#termcases:fun(fun(num,'?6),fun(fun(num,fun(list(term),'?6)),fun(term,'?6))) (\v2:num. ((c2:fun(num,fun(term,'?6)) v1:num) (#V:fun(num,term) v2:num)))) (\f2:num. (\args2:list(term). ((c2:fun(num,fun(term,'?6)) v1:num) ((#Fn:fun(num,fun(list(term),term)) f2:num) args2:list(term)))))) t2:term))) (\f1:num. (\args1:list(term). (((#termcases:fun(fun(num,'?6),fun(fun(num,fun(list(term),'?6)),fun(term,'?6))) (\v2:num. (((c3:fun(num,fun(list(term),fun(num,'?6))) f1:num) args1:list(term)) v2:num))) (\f2:num. (\args2:list(term). ((((c1:fun(num,fun(list(term),fun(num,fun(list(term),'?6)))) f1:num) args1:list(term)) f2:num) args2:list(term))))) t2:term)))) t1:term))))))))))))
      #|tpcases =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('?7,fun('?7,bool)) ((((#tpcases:fun(fun(num,fun(list(term),fun(num,fun(list(term),'?7)))),fun(fun(num,fun(term,'?7)),fun(fun(num,fun(list(term),fun(num,'?7))),fun(prod(term,term),'?7)))) c1:fun(num,fun(list(term),fun(num,fun(list(term),'?7))))) c2:fun(num,fun(term,'?7))) c3:fun(num,fun(list(term),fun(num,'?7)))) ((#,:fun(term,fun(term,prod(term,term))) ((#Fn:fun(num,fun(list(term),term)) f1:num) args1:list(term))) ((#Fn:fun(num,fun(list(term),term)) f2:num) args2:list(term))))) ((((c1:fun(num,fun(list(term),fun(num,fun(list(term),'?7)))) f1:num) args1:list(term)) f2:num) args2:list(term)))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('?7,fun('?7,bool)) ((((#tpcases:fun(fun(num,fun(list(term),fun(num,fun(list(term),'?7)))),fun(fun(num,fun(term,'?7)),fun(fun(num,fun(list(term),fun(num,'?7))),fun(prod(term,term),'?7)))) c1:fun(num,fun(list(term),fun(num,fun(list(term),'?7))))) c2:fun(num,fun(term,'?7))) c3:fun(num,fun(list(term),fun(num,'?7)))) ((#,:fun(term,fun(term,prod(term,term))) (#V:fun(num,term) v1:num)) t2:term))) ((c2:fun(num,fun(term,'?7)) v1:num) t2:term))) ((#=:fun('?7,fun('?7,bool)) ((((#tpcases:fun(fun(num,fun(list(term),fun(num,fun(list(term),'?7)))),fun(fun(num,fun(term,'?7)),fun(fun(num,fun(list(term),fun(num,'?7))),fun(prod(term,term),'?7)))) c1:fun(num,fun(list(term),fun(num,fun(list(term),'?7))))) c2:fun(num,fun(term,'?7))) c3:fun(num,fun(list(term),fun(num,'?7)))) ((#,:fun(term,fun(term,prod(term,term))) ((#Fn:fun(num,fun(list(term),term)) f1:num) args1:list(term))) (#V:fun(num,term) v2:num)))) (((c3:fun(num,fun(list(term),fun(num,'?7))) f1:num) args1:list(term)) v2:num))))
      #|MLEFT =  |- (#forall:fun(fun(list(prod(term,term)),bool),bool) (\eqs:list(prod(term,term)). (#forall:fun(fun(list(prod(num,term)),bool),bool) (\env:list(prod(num,term)). ((#=:fun(num,fun(num,bool)) (#MLEFT:fun(prod(list(prod(num,term)),list(prod(term,term))),num) ((#,:fun(list(prod(num,term)),fun(list(prod(term,term)),prod(list(prod(num,term)),list(prod(term,term))))) env:list(prod(num,term))) eqs:list(prod(term,term))))) ((#-:fun(num,fun(num,num)) (#CARD:fun(fun(num,bool),num) ((#UNION:fun(fun(num,bool),fun(fun(num,bool),fun(num,bool))) (#FVT:fun(term,fun(num,bool)) ((#Fn:fun(num,fun(list(term),term)) (#NUMERAL:fun(num,num) #_0:num)) ((#MAP:fun(fun(prod(term,term),term),fun(list(prod(term,term)),list(term))) #FST:fun(prod(term,term),term)) eqs:list(prod(term,term)))))) ((#UNION:fun(fun(num,bool),fun(fun(num,bool),fun(num,bool))) (#FVT:fun(term,fun(num,bool)) ((#Fn:fun(num,fun(list(term),term)) (#NUMERAL:fun(num,num) #_0:num)) ((#MAP:fun(fun(prod(term,term),term),fun(list(prod(term,term)),list(term))) #SND:fun(prod(term,term),term)) eqs:list(prod(term,term)))))) ((#UNION:fun(fun(num,bool),fun(fun(num,bool),fun(num,bool))) (#FVT:fun(term,fun(num,bool)) ((#Fn:fun(num,fun(list(term),term)) (#NUMERAL:fun(num,num) #_0:num)) ((#MAP:fun(fun(prod(num,term),term),fun(list(prod(num,term)),list(term))) #SND:fun(prod(num,term),term)) env:list(prod(num,term)))))) (#FVT:fun(term,fun(num,bool)) ((#Fn:fun(num,fun(list(term),term)) (#NUMERAL:fun(num,num) #_0:num)) ((#MAP:fun(fun(prod(num,term),term),fun(list(prod(num,term)),list(term))) ((#o:fun(fun(num,term),fun(fun(prod(num,term),num),fun(prod(num,term),term))) #V:fun(num,term)) #FST:fun(prod(num,term),num))) env:list(prod(num,term)))))))))) (#CARD:fun(fun(num,bool),num) (#FVT:fun(term,fun(num,bool)) ((#Fn:fun(num,fun(list(term),term)) (#NUMERAL:fun(num,num) #_0:num)) ((#MAP:fun(fun(prod(num,term),term),fun(list(prod(num,term)),list(term))) ((#o:fun(fun(num,term),fun(fun(prod(num,term),num),fun(prod(num,term),term))) #V:fun(num,term)) #FST:fun(prod(num,term),num))) env:list(prod(num,term))))))))))))
      #|CRIGHT =  |- (#forall:fun(fun(list(prod(num,term)),bool),bool) (\env':list(prod(num,term)). (#forall:fun(fun(list(prod(num,term)),bool),bool) (\env:list(prod(num,term)). (#forall:fun(fun(list(prod(term,term)),bool),bool) (\eqs:list(prod(term,term)). (#forall:fun(fun(list(prod(term,term)),bool),bool) (\eqs':list(prod(term,term)). ((#=:fun(bool,fun(bool,bool)) ((#CRIGHT:fun(prod(list(prod(num,term)),list(prod(term,term))),fun(prod(list(prod(num,term)),list(prod(term,term))),bool)) ((#,:fun(list(prod(num,term)),fun(list(prod(term,term)),prod(list(prod(num,term)),list(prod(term,term))))) env':list(prod(num,term))) eqs':list(prod(term,term)))) ((#,:fun(list(prod(num,term)),fun(list(prod(term,term)),prod(list(prod(num,term)),list(prod(term,term))))) env:list(prod(num,term))) eqs:list(prod(term,term))))) ((#/\:fun(bool,fun(bool,bool)) (#LOOPFREE:fun(list(prod(num,term)),bool) env:list(prod(num,term)))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(list(prod(num,term)),fun(list(prod(num,term)),bool)) env':list(prod(num,term))) env:list(prod(num,term)))) ((#\/:fun(bool,fun(bool,bool)) (#?:fun(fun(num,bool),bool) (\f:num. (#?:fun(fun(list(term),bool),bool) (\args1:list(term). (#?:fun(fun(list(term),bool),bool) (\args2:list(term). (#?:fun(fun(list(prod(term,term)),bool),bool) (\oth:list(prod(term,term)). ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) (#LENGTH:fun(list(term),num) args1:list(term))) (#LENGTH:fun(list(term),num) args2:list(term)))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(list(prod(term,term)),fun(list(prod(term,term)),bool)) eqs:list(prod(term,term))) ((#CONS:fun(prod(term,term),fun(list(prod(term,term)),list(prod(term,term)))) ((#,:fun(term,fun(term,prod(term,term))) ((#Fn:fun(num,fun(list(term),term)) f:num) args1:list(term))) ((#Fn:fun(num,fun(list(term),term)) f:num) args2:list(term)))) oth:list(prod(term,term))))) ((#=:fun(list(prod(term,term)),fun(list(prod(term,term)),bool)) eqs':list(prod(term,term))) ((#APPEND:fun(list(prod(term,term)),fun(list(prod(term,term)),list(prod(term,term)))) ((#ZIP:fun(list(term),fun(list(term),list(prod(term,term)))) args1:list(term)) args2:list(term))) oth:list(prod(term,term))))))))))))))) ((#\/:fun(bool,fun(bool,bool)) (#?:fun(fun(num,bool),bool) (\x:num. (#?:fun(fun(term,bool),bool) (\t:term. (#?:fun(fun(list(prod(term,term)),bool),bool) (\oth:list(prod(term,term)). ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(list(prod(term,term)),fun(list(prod(term,term)),bool)) eqs:list(prod(term,term))) ((#CONS:fun(prod(term,term),fun(list(prod(term,term)),list(prod(term,term)))) ((#,:fun(term,fun(term,prod(term,term))) (#V:fun(num,term) x:num)) t:term)) oth:list(prod(term,term))))) ((#\/:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#MEM:fun(num,fun(list(num),bool)) x:num) ((#MAP:fun(fun(prod(num,term),num),fun(list(prod(num,term)),list(num))) #FST:fun(prod(num,term),num)) env:list(prod(num,term))))) ((#=:fun(list(prod(term,term)),fun(list(prod(term,term)),bool)) eqs':list(prod(term,term))) ((#CONS:fun(prod(term,term),fun(list(prod(term,term)),list(prod(term,term)))) ((#,:fun(term,fun(term,prod(term,term))) ((#ASSOC:fun(num,fun(list(prod(num,term)),term)) x:num) env:list(prod(num,term)))) t:term)) oth:list(prod(term,term)))))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#MEM:fun(num,fun(list(num),bool)) x:num) ((#MAP:fun(fun(prod(num,term),num),fun(list(prod(num,term)),list(num))) #FST:fun(prod(num,term),num)) env:list(prod(num,term)))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(retval,fun(retval,bool)) (((#istriv:fun(list(prod(num,term)),fun(num,fun(term,retval))) env:list(prod(num,term))) x:num) t:term)) #TT:retval)) ((#=:fun(list(prod(term,term)),fun(list(prod(term,term)),bool)) eqs':list(prod(term,term))) oth:list(prod(term,term)))))))))))))) (#?:fun(fun(num,bool),bool) (\x:num. (#?:fun(fun(num,bool),bool) (\f:num. (#?:fun(fun(list(term),bool),bool) (\args:list(term). (#?:fun(fun(list(prod(term,term)),bool),bool) (\oth:list(prod(term,term)). ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(list(prod(term,term)),fun(list(prod(term,term)),bool)) eqs:list(prod(term,term))) ((#CONS:fun(prod(term,term),fun(list(prod(term,term)),list(prod(term,term)))) ((#,:fun(term,fun(term,prod(term,term))) ((#Fn:fun(num,fun(list(term),term)) f:num) args:list(term))) (#V:fun(num,term) x:num))) oth:list(prod(term,term))))) ((#=:fun(list(prod(term,term)),fun(list(prod(term,term)),bool)) eqs':list(prod(term,term))) ((#CONS:fun(prod(term,term),fun(list(prod(term,term)),list(prod(term,term)))) ((#,:fun(term,fun(term,prod(term,term))) (#V:fun(num,term) x:num)) ((#Fn:fun(num,fun(list(term),term)) f:num) args:list(term)))) oth:list(prod(term,term))))))))))))))))))))))))))
      #|CALLORDER =  |- (#forall:fun(fun(list(prod(num,term)),bool),bool) (\env':list(prod(num,term)). (#forall:fun(fun(list(prod(term,term)),bool),bool) (\eqs':list(prod(term,term)). (#forall:fun(fun(list(prod(num,term)),bool),bool) (\env:list(prod(num,term)). (#forall:fun(fun(list(prod(term,term)),bool),bool) (\eqs:list(prod(term,term)). ((#=:fun(bool,fun(bool,bool)) ((#CALLORDER:fun(prod(list(prod(num,term)),list(prod(term,term))),fun(prod(list(prod(num,term)),list(prod(term,term))),bool)) ((#,:fun(list(prod(num,term)),fun(list(prod(term,term)),prod(list(prod(num,term)),list(prod(term,term))))) env':list(prod(num,term))) eqs':list(prod(term,term)))) ((#,:fun(list(prod(num,term)),fun(list(prod(term,term)),prod(list(prod(num,term)),list(prod(term,term))))) env:list(prod(num,term))) eqs:list(prod(term,term))))) ((#\/:fun(bool,fun(bool,bool)) (((#MEASURE:fun(fun(prod(list(prod(num,term)),list(prod(term,term))),num),fun(prod(list(prod(num,term)),list(prod(term,term))),fun(prod(list(prod(num,term)),list(prod(term,term))),bool))) #MLEFT:fun(prod(list(prod(num,term)),list(prod(term,term))),num)) ((#,:fun(list(prod(num,term)),fun(list(prod(term,term)),prod(list(prod(num,term)),list(prod(term,term))))) env':list(prod(num,term))) eqs':list(prod(term,term)))) ((#,:fun(list(prod(num,term)),fun(list(prod(term,term)),prod(list(prod(num,term)),list(prod(term,term))))) env:list(prod(num,term))) eqs:list(prod(term,term))))) ((#CRIGHT:fun(prod(list(prod(num,term)),list(prod(term,term))),fun(prod(list(prod(num,term)),list(prod(term,term))),bool)) ((#,:fun(list(prod(num,term)),fun(list(prod(term,term)),prod(list(prod(num,term)),list(prod(term,term))))) env':list(prod(num,term))) eqs':list(prod(term,term)))) ((#,:fun(list(prod(num,term)),fun(list(prod(term,term)),prod(list(prod(num,term)),list(prod(term,term))))) env:list(prod(num,term))) eqs:list(prod(term,term))))))))))))))
      #|PAIRED_ETA_THM =  |- (#forall:fun(fun(fun(prod('A,'B),'C),bool),bool) (\g:fun(prod('A,'B),'C). ((#=:fun(fun(prod('A,'B),'C),fun(fun(prod('A,'B),'C),bool)) (#GABS:fun(fun(fun(prod('A,'B),'C),bool),fun(prod('A,'B),'C)) (\f:fun(prod('A,'B),'C). (#forall:fun(fun('A,bool),bool) (\p1:'A. (#forall:fun(fun('B,bool),bool) (\p2:'B. ((#GEQ:fun('C,fun('C,bool)) (f:fun(prod('A,'B),'C) ((#,:fun('A,fun('B,prod('A,'B))) p1:'A) p2:'B))) (g:fun(prod('A,'B),'C) ((#,:fun('A,fun('B,prod('A,'B))) p1:'A) p2:'B)))))))))) g:fun(prod('A,'B),'C))))
      #|WF_CRIGHT =  |- (#WF:fun(fun(prod(list(prod(num,term)),list(prod(term,term))),fun(prod(list(prod(num,term)),list(prod(term,term))),bool)),bool) #CRIGHT:fun(prod(list(prod(num,term)),list(prod(term,term))),fun(prod(list(prod(num,term)),list(prod(term,term))),bool)))
      #|WF_CALLORDER =  |- (#WF:fun(fun(prod(list(prod(num,term)),list(prod(term,term))),fun(prod(list(prod(num,term)),list(prod(term,term))),bool)),bool) #CALLORDER:fun(prod(list(prod(num,term)),list(prod(term,term))),fun(prod(list(prod(num,term)),list(prod(term,term))),bool)))
      #|UNIFY_EXISTS_RAW =  |- (#?:fun(fun(fun(prod(list(prod(num,term)),list(prod(term,term))),option(list(prod(num,term)))),bool),bool) (\unify:fun(prod(list(prod(num,term)),list(prod(term,term))),option(list(prod(num,term)))). (#forall:fun(fun(prod(list(prod(num,term)),list(prod(term,term))),bool),bool) (\pr:prod(list(prod(num,term)),list(prod(term,term))). ((#=:fun(option(list(prod(num,term))),fun(option(list(prod(num,term))),bool)) (unify:fun(prod(list(prod(num,term)),list(prod(term,term))),option(list(prod(num,term)))) pr:prod(list(prod(num,term)),list(prod(term,term))))) (((#COND:fun(bool,fun(option(list(prod(num,term))),fun(option(list(prod(num,term))),option(list(prod(num,term)))))) (#~:fun(bool,bool) (#LOOPFREE:fun(list(prod(num,term)),bool) (#FST:fun(prod(list(prod(num,term)),list(prod(term,term))),list(prod(num,term))) pr:prod(list(prod(num,term)),list(prod(term,term))))))) #NONE:option(list(prod(num,term)))) (((#COND:fun(bool,fun(option(list(prod(num,term))),fun(option(list(prod(num,term))),option(list(prod(num,term)))))) ((#=:fun(list(prod(term,term)),fun(list(prod(term,term)),bool)) (#SND:fun(prod(list(prod(num,term)),list(prod(term,term))),list(prod(term,term))) pr:prod(list(prod(num,term)),list(prod(term,term))))) #NIL:list(prod(term,term)))) (#SOME:fun(list(prod(num,term)),option(list(prod(num,term)))) (#FST:fun(prod(list(prod(num,term)),list(prod(term,term))),list(prod(num,term))) pr:prod(list(prod(num,term)),list(prod(term,term)))))) ((((#tpcases:fun(fun(num,fun(list(term),fun(num,fun(list(term),option(list(prod(num,term))))))),fun(fun(num,fun(term,option(list(prod(num,term))))),fun(fun(num,fun(list(term),fun(num,option(list(prod(num,term)))))),fun(prod(term,term),option(list(prod(num,term))))))) (\f:num. (\fargs:list(term). (\g:num. (\gargs:list(term). (((#COND:fun(bool,fun(option(list(prod(num,term))),fun(option(list(prod(num,term))),option(list(prod(num,term)))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) f:num) g:num)) ((#=:fun(num,fun(num,bool)) (#LENGTH:fun(list(term),num) fargs:list(term))) (#LENGTH:fun(list(term),num) gargs:list(term))))) (unify:fun(prod(list(prod(num,term)),list(prod(term,term))),option(list(prod(num,term)))) ((#,:fun(list(prod(num,term)),fun(list(prod(term,term)),prod(list(prod(num,term)),list(prod(term,term))))) (#FST:fun(prod(list(prod(num,term)),list(prod(term,term))),list(prod(num,term))) pr:prod(list(prod(num,term)),list(prod(term,term))))) ((#APPEND:fun(list(prod(term,term)),fun(list(prod(term,term)),list(prod(term,term)))) ((#ZIP:fun(list(term),fun(list(term),list(prod(term,term)))) fargs:list(term)) gargs:list(term))) (#TL:fun(list(prod(term,term)),list(prod(term,term))) (#SND:fun(prod(list(prod(num,term)),list(prod(term,term))),list(prod(term,term))) pr:prod(list(prod(num,term)),list(prod(term,term))))))))) #NONE:option(list(prod(num,term))))))))) (\x:num. (\t:term. (((#COND:fun(bool,fun(option(list(prod(num,term))),fun(option(list(prod(num,term))),option(list(prod(num,term)))))) ((#MEM:fun(num,fun(list(num),bool)) x:num) ((#MAP:fun(fun(prod(num,term),num),fun(list(prod(num,term)),list(num))) #FST:fun(prod(num,term),num)) (#FST:fun(prod(list(prod(num,term)),list(prod(term,term))),list(prod(num,term))) pr:prod(list(prod(num,term)),list(prod(term,term))))))) (unify:fun(prod(list(prod(num,term)),list(prod(term,term))),option(list(prod(num,term)))) ((#,:fun(list(prod(num,term)),fun(list(prod(term,term)),prod(list(prod(num,term)),list(prod(term,term))))) (#FST:fun(prod(list(prod(num,term)),list(prod(term,term))),list(prod(num,term))) pr:prod(list(prod(num,term)),list(prod(term,term))))) ((#CONS:fun(prod(term,term),fun(list(prod(term,term)),list(prod(term,term)))) ((#,:fun(term,fun(term,prod(term,term))) ((#ASSOC:fun(num,fun(list(prod(num,term)),term)) x:num) (#FST:fun(prod(list(prod(num,term)),list(prod(term,term))),list(prod(num,term))) pr:prod(list(prod(num,term)),list(prod(term,term)))))) t:term)) (#TL:fun(list(prod(term,term)),list(prod(term,term))) (#SND:fun(prod(list(prod(num,term)),list(prod(term,term))),list(prod(term,term))) pr:prod(list(prod(num,term)),list(prod(term,term))))))))) (((#COND:fun(bool,fun(option(list(prod(num,term))),fun(option(list(prod(num,term))),option(list(prod(num,term)))))) ((#=:fun(retval,fun(retval,bool)) (((#istriv:fun(list(prod(num,term)),fun(num,fun(term,retval))) (#FST:fun(prod(list(prod(num,term)),list(prod(term,term))),list(prod(num,term))) pr:prod(list(prod(num,term)),list(prod(term,term))))) x:num) t:term)) #Exception:retval)) #NONE:option(list(prod(num,term)))) (((#COND:fun(bool,fun(option(list(prod(num,term))),fun(option(list(prod(num,term))),option(list(prod(num,term)))))) ((#=:fun(retval,fun(retval,bool)) (((#istriv:fun(list(prod(num,term)),fun(num,fun(term,retval))) (#FST:fun(prod(list(prod(num,term)),list(prod(term,term))),list(prod(num,term))) pr:prod(list(prod(num,term)),list(prod(term,term))))) x:num) t:term)) #TT:retval)) (unify:fun(prod(list(prod(num,term)),list(prod(term,term))),option(list(prod(num,term)))) ((#,:fun(list(prod(num,term)),fun(list(prod(term,term)),prod(list(prod(num,term)),list(prod(term,term))))) (#FST:fun(prod(list(prod(num,term)),list(prod(term,term))),list(prod(num,term))) pr:prod(list(prod(num,term)),list(prod(term,term))))) (#TL:fun(list(prod(term,term)),list(prod(term,term))) (#SND:fun(prod(list(prod(num,term)),list(prod(term,term))),list(prod(term,term))) pr:prod(list(prod(num,term)),list(prod(term,term)))))))) (unify:fun(prod(list(prod(num,term)),list(prod(term,term))),option(list(prod(num,term)))) ((#,:fun(list(prod(num,term)),fun(list(prod(term,term)),prod(list(prod(num,term)),list(prod(term,term))))) ((#CONS:fun(prod(num,term),fun(list(prod(num,term)),list(prod(num,term)))) ((#,:fun(num,fun(term,prod(num,term))) x:num) t:term)) (#FST:fun(prod(list(prod(num,term)),list(prod(term,term))),list(prod(num,term))) pr:prod(list(prod(num,term)),list(prod(term,term)))))) (#TL:fun(list(prod(term,term)),list(prod(term,term))) (#SND:fun(prod(list(prod(num,term)),list(prod(term,term))),list(prod(term,term))) pr:prod(list(prod(num,term)),list(prod(term,term))))))))))))) (\f:num. (\args:list(term). (\x:num. (unify:fun(prod(list(prod(num,term)),list(prod(term,term))),option(list(prod(num,term)))) ((#,:fun(list(prod(num,term)),fun(list(prod(term,term)),prod(list(prod(num,term)),list(prod(term,term))))) (#FST:fun(prod(list(prod(num,term)),list(prod(term,term))),list(prod(num,term))) pr:prod(list(prod(num,term)),list(prod(term,term))))) ((#CONS:fun(prod(term,term),fun(list(prod(term,term)),list(prod(term,term)))) ((#,:fun(term,fun(term,prod(term,term))) (#V:fun(num,term) x:num)) ((#Fn:fun(num,fun(list(term),term)) f:num) args:list(term)))) (#TL:fun(list(prod(term,term)),list(prod(term,term))) (#SND:fun(prod(list(prod(num,term)),list(prod(term,term))),list(prod(term,term))) pr:prod(list(prod(num,term)),list(prod(term,term)))))))))))) (#HD:fun(list(prod(term,term)),prod(term,term)) (#SND:fun(prod(list(prod(num,term)),list(prod(term,term))),list(prod(term,term))) pr:prod(list(prod(num,term)),list(prod(term,term)))))))))))))
      #|unify_raw =  |- (#forall:fun(fun(prod(list(prod(num,term)),list(prod(term,term))),bool),bool) (\pr:prod(list(prod(num,term)),list(prod(term,term))). ((#=:fun(option(list(prod(num,term))),fun(option(list(prod(num,term))),bool)) (#unify:fun(prod(list(prod(num,term)),list(prod(term,term))),option(list(prod(num,term)))) pr:prod(list(prod(num,term)),list(prod(term,term))))) (((#COND:fun(bool,fun(option(list(prod(num,term))),fun(option(list(prod(num,term))),option(list(prod(num,term)))))) (#~:fun(bool,bool) (#LOOPFREE:fun(list(prod(num,term)),bool) (#FST:fun(prod(list(prod(num,term)),list(prod(term,term))),list(prod(num,term))) pr:prod(list(prod(num,term)),list(prod(term,term))))))) #NONE:option(list(prod(num,term)))) (((#COND:fun(bool,fun(option(list(prod(num,term))),fun(option(list(prod(num,term))),option(list(prod(num,term)))))) ((#=:fun(list(prod(term,term)),fun(list(prod(term,term)),bool)) (#SND:fun(prod(list(prod(num,term)),list(prod(term,term))),list(prod(term,term))) pr:prod(list(prod(num,term)),list(prod(term,term))))) #NIL:list(prod(term,term)))) (#SOME:fun(list(prod(num,term)),option(list(prod(num,term)))) (#FST:fun(prod(list(prod(num,term)),list(prod(term,term))),list(prod(num,term))) pr:prod(list(prod(num,term)),list(prod(term,term)))))) ((((#tpcases:fun(fun(num,fun(list(term),fun(num,fun(list(term),option(list(prod(num,term))))))),fun(fun(num,fun(term,option(list(prod(num,term))))),fun(fun(num,fun(list(term),fun(num,option(list(prod(num,term)))))),fun(prod(term,term),option(list(prod(num,term))))))) (\f:num. (\fargs:list(term). (\g:num. (\gargs:list(term). (((#COND:fun(bool,fun(option(list(prod(num,term))),fun(option(list(prod(num,term))),option(list(prod(num,term)))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) f:num) g:num)) ((#=:fun(num,fun(num,bool)) (#LENGTH:fun(list(term),num) fargs:list(term))) (#LENGTH:fun(list(term),num) gargs:list(term))))) (#unify:fun(prod(list(prod(num,term)),list(prod(term,term))),option(list(prod(num,term)))) ((#,:fun(list(prod(num,term)),fun(list(prod(term,term)),prod(list(prod(num,term)),list(prod(term,term))))) (#FST:fun(prod(list(prod(num,term)),list(prod(term,term))),list(prod(num,term))) pr:prod(list(prod(num,term)),list(prod(term,term))))) ((#APPEND:fun(list(prod(term,term)),fun(list(prod(term,term)),list(prod(term,term)))) ((#ZIP:fun(list(term),fun(list(term),list(prod(term,term)))) fargs:list(term)) gargs:list(term))) (#TL:fun(list(prod(term,term)),list(prod(term,term))) (#SND:fun(prod(list(prod(num,term)),list(prod(term,term))),list(prod(term,term))) pr:prod(list(prod(num,term)),list(prod(term,term))))))))) #NONE:option(list(prod(num,term))))))))) (\x:num. (\t:term. (((#COND:fun(bool,fun(option(list(prod(num,term))),fun(option(list(prod(num,term))),option(list(prod(num,term)))))) ((#MEM:fun(num,fun(list(num),bool)) x:num) ((#MAP:fun(fun(prod(num,term),num),fun(list(prod(num,term)),list(num))) #FST:fun(prod(num,term),num)) (#FST:fun(prod(list(prod(num,term)),list(prod(term,term))),list(prod(num,term))) pr:prod(list(prod(num,term)),list(prod(term,term))))))) (#unify:fun(prod(list(prod(num,term)),list(prod(term,term))),option(list(prod(num,term)))) ((#,:fun(list(prod(num,term)),fun(list(prod(term,term)),prod(list(prod(num,term)),list(prod(term,term))))) (#FST:fun(prod(list(prod(num,term)),list(prod(term,term))),list(prod(num,term))) pr:prod(list(prod(num,term)),list(prod(term,term))))) ((#CONS:fun(prod(term,term),fun(list(prod(term,term)),list(prod(term,term)))) ((#,:fun(term,fun(term,prod(term,term))) ((#ASSOC:fun(num,fun(list(prod(num,term)),term)) x:num) (#FST:fun(prod(list(prod(num,term)),list(prod(term,term))),list(prod(num,term))) pr:prod(list(prod(num,term)),list(prod(term,term)))))) t:term)) (#TL:fun(list(prod(term,term)),list(prod(term,term))) (#SND:fun(prod(list(prod(num,term)),list(prod(term,term))),list(prod(term,term))) pr:prod(list(prod(num,term)),list(prod(term,term))))))))) (((#COND:fun(bool,fun(option(list(prod(num,term))),fun(option(list(prod(num,term))),option(list(prod(num,term)))))) ((#=:fun(retval,fun(retval,bool)) (((#istriv:fun(list(prod(num,term)),fun(num,fun(term,retval))) (#FST:fun(prod(list(prod(num,term)),list(prod(term,term))),list(prod(num,term))) pr:prod(list(prod(num,term)),list(prod(term,term))))) x:num) t:term)) #Exception:retval)) #NONE:option(list(prod(num,term)))) (((#COND:fun(bool,fun(option(list(prod(num,term))),fun(option(list(prod(num,term))),option(list(prod(num,term)))))) ((#=:fun(retval,fun(retval,bool)) (((#istriv:fun(list(prod(num,term)),fun(num,fun(term,retval))) (#FST:fun(prod(list(prod(num,term)),list(prod(term,term))),list(prod(num,term))) pr:prod(list(prod(num,term)),list(prod(term,term))))) x:num) t:term)) #TT:retval)) (#unify:fun(prod(list(prod(num,term)),list(prod(term,term))),option(list(prod(num,term)))) ((#,:fun(list(prod(num,term)),fun(list(prod(term,term)),prod(list(prod(num,term)),list(prod(term,term))))) (#FST:fun(prod(list(prod(num,term)),list(prod(term,term))),list(prod(num,term))) pr:prod(list(prod(num,term)),list(prod(term,term))))) (#TL:fun(list(prod(term,term)),list(prod(term,term))) (#SND:fun(prod(list(prod(num,term)),list(prod(term,term))),list(prod(term,term))) pr:prod(list(prod(num,term)),list(prod(term,term)))))))) (#unify:fun(prod(list(prod(num,term)),list(prod(term,term))),option(list(prod(num,term)))) ((#,:fun(list(prod(num,term)),fun(list(prod(term,term)),prod(list(prod(num,term)),list(prod(term,term))))) ((#CONS:fun(prod(num,term),fun(list(prod(num,term)),list(prod(num,term)))) ((#,:fun(num,fun(term,prod(num,term))) x:num) t:term)) (#FST:fun(prod(list(prod(num,term)),list(prod(term,term))),list(prod(num,term))) pr:prod(list(prod(num,term)),list(prod(term,term)))))) (#TL:fun(list(prod(term,term)),list(prod(term,term))) (#SND:fun(prod(list(prod(num,term)),list(prod(term,term))),list(prod(term,term))) pr:prod(list(prod(num,term)),list(prod(term,term))))))))))))) (\f:num. (\args:list(term). (\x:num. (#unify:fun(prod(list(prod(num,term)),list(prod(term,term))),option(list(prod(num,term)))) ((#,:fun(list(prod(num,term)),fun(list(prod(term,term)),prod(list(prod(num,term)),list(prod(term,term))))) (#FST:fun(prod(list(prod(num,term)),list(prod(term,term))),list(prod(num,term))) pr:prod(list(prod(num,term)),list(prod(term,term))))) ((#CONS:fun(prod(term,term),fun(list(prod(term,term)),list(prod(term,term)))) ((#,:fun(term,fun(term,prod(term,term))) (#V:fun(num,term) x:num)) ((#Fn:fun(num,fun(list(term),term)) f:num) args:list(term)))) (#TL:fun(list(prod(term,term)),list(prod(term,term))) (#SND:fun(prod(list(prod(num,term)),list(prod(term,term))),list(prod(term,term))) pr:prod(list(prod(num,term)),list(prod(term,term)))))))))))) (#HD:fun(list(prod(term,term)),prod(term,term)) (#SND:fun(prod(list(prod(num,term)),list(prod(term,term))),list(prod(term,term))) pr:prod(list(prod(num,term)),list(prod(term,term)))))))))))
      #|unify =  |- ((#==>:fun(bool,fun(bool,bool)) (#LOOPFREE:fun(list(prod(num,term)),bool) env:list(prod(num,term)))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(option(list(prod(num,term))),fun(option(list(prod(num,term))),bool)) (#unify:fun(prod(list(prod(num,term)),list(prod(term,term))),option(list(prod(num,term)))) ((#,:fun(list(prod(num,term)),fun(list(prod(term,term)),prod(list(prod(num,term)),list(prod(term,term))))) env:list(prod(num,term))) ((#CONS:fun(prod(term,term),fun(list(prod(term,term)),list(prod(term,term)))) ((#,:fun(term,fun(term,prod(term,term))) ((#Fn:fun(num,fun(list(term),term)) f:num) fargs:list(term))) ((#Fn:fun(num,fun(list(term),term)) g:num) gargs:list(term)))) oth:list(prod(term,term)))))) (((#COND:fun(bool,fun(option(list(prod(num,term))),fun(option(list(prod(num,term))),option(list(prod(num,term)))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) f:num) g:num)) ((#=:fun(num,fun(num,bool)) (#LENGTH:fun(list(term),num) fargs:list(term))) (#LENGTH:fun(list(term),num) gargs:list(term))))) (#unify:fun(prod(list(prod(num,term)),list(prod(term,term))),option(list(prod(num,term)))) ((#,:fun(list(prod(num,term)),fun(list(prod(term,term)),prod(list(prod(num,term)),list(prod(term,term))))) env:list(prod(num,term))) ((#APPEND:fun(list(prod(term,term)),fun(list(prod(term,term)),list(prod(term,term)))) ((#ZIP:fun(list(term),fun(list(term),list(prod(term,term)))) fargs:list(term)) gargs:list(term))) oth:list(prod(term,term)))))) #NONE:option(list(prod(num,term)))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(option(list(prod(num,term))),fun(option(list(prod(num,term))),bool)) (#unify:fun(prod(list(prod(num,term)),list(prod(term,term))),option(list(prod(num,term)))) ((#,:fun(list(prod(num,term)),fun(list(prod(term,term)),prod(list(prod(num,term)),list(prod(term,term))))) env:list(prod(num,term))) ((#CONS:fun(prod(term,term),fun(list(prod(term,term)),list(prod(term,term)))) ((#,:fun(term,fun(term,prod(term,term))) (#V:fun(num,term) x:num)) t:term)) oth:list(prod(term,term)))))) (((#COND:fun(bool,fun(option(list(prod(num,term))),fun(option(list(prod(num,term))),option(list(prod(num,term)))))) ((#MEM:fun(num,fun(list(num),bool)) x:num) ((#MAP:fun(fun(prod(num,term),num),fun(list(prod(num,term)),list(num))) #FST:fun(prod(num,term),num)) env:list(prod(num,term))))) (#unify:fun(prod(list(prod(num,term)),list(prod(term,term))),option(list(prod(num,term)))) ((#,:fun(list(prod(num,term)),fun(list(prod(term,term)),prod(list(prod(num,term)),list(prod(term,term))))) env:list(prod(num,term))) ((#CONS:fun(prod(term,term),fun(list(prod(term,term)),list(prod(term,term)))) ((#,:fun(term,fun(term,prod(term,term))) ((#ASSOC:fun(num,fun(list(prod(num,term)),term)) x:num) env:list(prod(num,term)))) t:term)) oth:list(prod(term,term)))))) (((#COND:fun(bool,fun(option(list(prod(num,term))),fun(option(list(prod(num,term))),option(list(prod(num,term)))))) ((#=:fun(retval,fun(retval,bool)) (((#istriv:fun(list(prod(num,term)),fun(num,fun(term,retval))) env:list(prod(num,term))) x:num) t:term)) #Exception:retval)) #NONE:option(list(prod(num,term)))) (((#COND:fun(bool,fun(option(list(prod(num,term))),fun(option(list(prod(num,term))),option(list(prod(num,term)))))) ((#=:fun(retval,fun(retval,bool)) (((#istriv:fun(list(prod(num,term)),fun(num,fun(term,retval))) env:list(prod(num,term))) x:num) t:term)) #TT:retval)) (#unify:fun(prod(list(prod(num,term)),list(prod(term,term))),option(list(prod(num,term)))) ((#,:fun(list(prod(num,term)),fun(list(prod(term,term)),prod(list(prod(num,term)),list(prod(term,term))))) env:list(prod(num,term))) oth:list(prod(term,term))))) (#unify:fun(prod(list(prod(num,term)),list(prod(term,term))),option(list(prod(num,term)))) ((#,:fun(list(prod(num,term)),fun(list(prod(term,term)),prod(list(prod(num,term)),list(prod(term,term))))) ((#CONS:fun(prod(num,term),fun(list(prod(num,term)),list(prod(num,term)))) ((#,:fun(num,fun(term,prod(num,term))) x:num) t:term)) env:list(prod(num,term)))) oth:list(prod(term,term))))))))) ((#=:fun(option(list(prod(num,term))),fun(option(list(prod(num,term))),bool)) (#unify:fun(prod(list(prod(num,term)),list(prod(term,term))),option(list(prod(num,term)))) ((#,:fun(list(prod(num,term)),fun(list(prod(term,term)),prod(list(prod(num,term)),list(prod(term,term))))) env:list(prod(num,term))) ((#CONS:fun(prod(term,term),fun(list(prod(term,term)),list(prod(term,term)))) ((#,:fun(term,fun(term,prod(term,term))) ((#Fn:fun(num,fun(list(term),term)) f:num) fargs:list(term))) (#V:fun(num,term) x:num))) oth:list(prod(term,term)))))) (#unify:fun(prod(list(prod(num,term)),list(prod(term,term))),option(list(prod(num,term)))) ((#,:fun(list(prod(num,term)),fun(list(prod(term,term)),prod(list(prod(num,term)),list(prod(term,term))))) env:list(prod(num,term))) ((#CONS:fun(prod(term,term),fun(list(prod(term,term)),list(prod(term,term)))) ((#,:fun(term,fun(term,prod(term,term))) (#V:fun(num,term) x:num)) ((#Fn:fun(num,fun(list(term),term)) f:num) fargs:list(term)))) oth:list(prod(term,term)))))))))
      #|unifies =  |- (#forall:fun(fun(fun(num,term),bool),bool) (\i:fun(num,term). (#forall:fun(fun(list(prod(term,term)),bool),bool) (\l:list(prod(term,term)). ((#=:fun(bool,fun(bool,bool)) ((#unifies:fun(fun(num,term),fun(list(prod(term,term)),bool)) i:fun(num,term)) l:list(prod(term,term)))) ((#ALL:fun(fun(prod(term,term),bool),fun(list(prod(term,term)),bool)) (#GABS:fun(fun(fun(prod(term,term),bool),bool),fun(prod(term,term),bool)) (\f:fun(prod(term,term),bool). (#forall:fun(fun(term,bool),bool) (\s:term. (#forall:fun(fun(term,bool),bool) (\t:term. ((#GEQ:fun(bool,fun(bool,bool)) (f:fun(prod(term,term),bool) ((#,:fun(term,fun(term,prod(term,term))) s:term) t:term))) ((#=:fun(term,fun(term,bool)) ((#termsubst:fun(fun(num,term),fun(term,term)) i:fun(num,term)) s:term)) ((#termsubst:fun(fun(num,term),fun(term,term)) i:fun(num,term)) t:term)))))))))) l:list(prod(term,term))))))))
      #|OPTION_DISTINCT =  |- (#forall:fun(fun('A,bool),bool) (\a':'A. (#~:fun(bool,bool) ((#=:fun(option('A),fun(option('A),bool)) #NONE:option('A)) (#SOME:fun('A,option('A)) a':'A)))))
      #|OPTION_INJ =  |- (#forall:fun(fun('A,bool),bool) (\a:'A. (#forall:fun(fun('A,bool),bool) (\a':'A. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(option('A),fun(option('A),bool)) (#SOME:fun('A,option('A)) a:'A)) (#SOME:fun('A,option('A)) a':'A))) ((#=:fun('A,fun('A,bool)) a:'A) a':'A))))))
      #|TC_SUB1_IRREFL =  |- (#forall:fun(fun(term,bool),bool) (\s:term. (#forall:fun(fun(term,bool),bool) (\t:term. ((#==>:fun(bool,fun(bool,bool)) (((#TC:fun(fun(term,fun(term,bool)),fun(term,fun(term,bool))) #SUB1:fun(term,fun(term,bool))) s:term) t:term)) (#~:fun(bool,bool) ((#=:fun(term,fun(term,bool)) s:term) t:term)))))))
      #|UNIFY_OCCURS =  |- (#forall:fun(fun(list(prod(num,term)),bool),bool) (\env:list(prod(num,term)). (#forall:fun(fun(fun(num,term),bool),bool) (\i:fun(num,term). ((#==>:fun(bool,fun(bool,bool)) ((#ALL:fun(fun(prod(num,term),bool),fun(list(prod(num,term)),bool)) (#GABS:fun(fun(fun(prod(num,term),bool),bool),fun(prod(num,term),bool)) (\f:fun(prod(num,term),bool). (#forall:fun(fun(num,bool),bool) (\x:num. (#forall:fun(fun(term,bool),bool) (\t:term. ((#GEQ:fun(bool,fun(bool,bool)) (f:fun(prod(num,term),bool) ((#,:fun(num,fun(term,prod(num,term))) x:num) t:term))) ((#=:fun(term,fun(term,bool)) (i:fun(num,term) x:num)) ((#termsubst:fun(fun(num,term),fun(term,term)) i:fun(num,term)) t:term)))))))))) env:list(prod(num,term)))) (#forall:fun(fun(num,bool),bool) (\x:num. (#forall:fun(fun(num,bool),bool) (\y:num. ((#==>:fun(bool,fun(bool,bool)) (((#RTC:fun(fun(num,fun(num,bool)),fun(num,fun(num,bool))) (#OCC:fun(list(prod(num,term)),fun(num,fun(num,bool))) env:list(prod(num,term)))) x:num) y:num)) (((#RTC:fun(fun(term,fun(term,bool)),fun(term,fun(term,bool))) #SUB1:fun(term,fun(term,bool))) (i:fun(num,term) y:num)) (i:fun(num,term) x:num))))))))))))
      #|UNIFY_OCCURS_PROPER =  |- (#forall:fun(fun(list(prod(num,term)),bool),bool) (\env:list(prod(num,term)). (#forall:fun(fun(fun(num,term),bool),bool) (\i:fun(num,term). ((#==>:fun(bool,fun(bool,bool)) ((#ALL:fun(fun(prod(num,term),bool),fun(list(prod(num,term)),bool)) (#GABS:fun(fun(fun(prod(num,term),bool),bool),fun(prod(num,term),bool)) (\f:fun(prod(num,term),bool). (#forall:fun(fun(num,bool),bool) (\x:num. (#forall:fun(fun(term,bool),bool) (\t:term. ((#GEQ:fun(bool,fun(bool,bool)) (f:fun(prod(num,term),bool) ((#,:fun(num,fun(term,prod(num,term))) x:num) t:term))) ((#=:fun(term,fun(term,bool)) (i:fun(num,term) x:num)) ((#termsubst:fun(fun(num,term),fun(term,term)) i:fun(num,term)) t:term)))))))))) env:list(prod(num,term)))) (#forall:fun(fun(num,bool),bool) (\x:num. (#forall:fun(fun(num,bool),bool) (\y:num. ((#==>:fun(bool,fun(bool,bool)) (((#RTC:fun(fun(num,fun(num,bool)),fun(num,fun(num,bool))) (#OCC:fun(list(prod(num,term)),fun(num,fun(num,bool))) env:list(prod(num,term)))) x:num) y:num)) ((#\/:fun(bool,fun(bool,bool)) (((#RTC:fun(fun(num,fun(num,bool)),fun(num,fun(num,bool))) (#EQV:fun(list(prod(num,term)),fun(num,fun(num,bool))) env:list(prod(num,term)))) x:num) y:num)) (((#TC:fun(fun(term,fun(term,bool)),fun(term,fun(term,bool))) #SUB1:fun(term,fun(term,bool))) (i:fun(num,term) y:num)) (i:fun(num,term) x:num)))))))))))))
      #|GOODLOOP_UNIFIABLE =  |- (#forall:fun(fun(list(prod(num,term)),bool),bool) (\env:list(prod(num,term)). (#forall:fun(fun(num,bool),bool) (\x:num. (#forall:fun(fun(term,bool),bool) (\t:term. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#LOOPFREE:fun(list(prod(num,term)),bool) env:list(prod(num,term)))) ((#/\:fun(bool,fun(bool,bool)) (#CONFLICTFREE:fun(list(prod(num,term)),bool) env:list(prod(num,term)))) ((#=:fun(retval,fun(retval,bool)) (((#istriv:fun(list(prod(num,term)),fun(num,fun(term,retval))) env:list(prod(num,term))) x:num) t:term)) #TT:retval)))) (#forall:fun(fun(fun(num,term),bool),bool) (\i:fun(num,term). ((#=:fun(bool,fun(bool,bool)) ((#unifies:fun(fun(num,term),fun(list(prod(term,term)),bool)) i:fun(num,term)) ((#CONS:fun(prod(term,term),fun(list(prod(term,term)),list(prod(term,term)))) ((#,:fun(term,fun(term,prod(term,term))) (#V:fun(num,term) x:num)) t:term)) ((#MAP:fun(fun(prod(num,term),prod(term,term)),fun(list(prod(num,term)),list(prod(term,term)))) (#GABS:fun(fun(fun(prod(num,term),prod(term,term)),bool),fun(prod(num,term),prod(term,term))) (\f:fun(prod(num,term),prod(term,term)). (#forall:fun(fun(num,bool),bool) (\x:num. (#forall:fun(fun(term,bool),bool) (\t:term. ((#GEQ:fun(prod(term,term),fun(prod(term,term),bool)) (f:fun(prod(num,term),prod(term,term)) ((#,:fun(num,fun(term,prod(num,term))) x:num) t:term))) ((#,:fun(term,fun(term,prod(term,term))) (#V:fun(num,term) x:num)) t:term))))))))) env:list(prod(num,term)))))) ((#unifies:fun(fun(num,term),fun(list(prod(term,term)),bool)) i:fun(num,term)) ((#MAP:fun(fun(prod(num,term),prod(term,term)),fun(list(prod(num,term)),list(prod(term,term)))) (#GABS:fun(fun(fun(prod(num,term),prod(term,term)),bool),fun(prod(num,term),prod(term,term))) (\f:fun(prod(num,term),prod(term,term)). (#forall:fun(fun(num,bool),bool) (\x:num. (#forall:fun(fun(term,bool),bool) (\t:term. ((#GEQ:fun(prod(term,term),fun(prod(term,term),bool)) (f:fun(prod(num,term),prod(term,term)) ((#,:fun(num,fun(term,prod(num,term))) x:num) t:term))) ((#,:fun(term,fun(term,prod(term,term))) (#V:fun(num,term) x:num)) t:term))))))))) env:list(prod(num,term))))))))))))))
      #|BADLOOP_UNUNIFIABLE =  |- (#forall:fun(fun(list(prod(num,term)),bool),bool) (\env:list(prod(num,term)). (#forall:fun(fun(num,bool),bool) (\x:num. (#forall:fun(fun(term,bool),bool) (\t:term. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#LOOPFREE:fun(list(prod(num,term)),bool) env:list(prod(num,term)))) ((#/\:fun(bool,fun(bool,bool)) (#CONFLICTFREE:fun(list(prod(num,term)),bool) env:list(prod(num,term)))) ((#=:fun(retval,fun(retval,bool)) (((#istriv:fun(list(prod(num,term)),fun(num,fun(term,retval))) env:list(prod(num,term))) x:num) t:term)) #Exception:retval)))) (#forall:fun(fun(fun(num,term),bool),bool) (\i:fun(num,term). (#~:fun(bool,bool) ((#unifies:fun(fun(num,term),fun(list(prod(term,term)),bool)) i:fun(num,term)) ((#CONS:fun(prod(term,term),fun(list(prod(term,term)),list(prod(term,term)))) ((#,:fun(term,fun(term,prod(term,term))) (#V:fun(num,term) x:num)) t:term)) ((#MAP:fun(fun(prod(num,term),prod(term,term)),fun(list(prod(num,term)),list(prod(term,term)))) (#GABS:fun(fun(fun(prod(num,term),prod(term,term)),bool),fun(prod(num,term),prod(term,term))) (\f:fun(prod(num,term),prod(term,term)). (#forall:fun(fun(num,bool),bool) (\x:num. (#forall:fun(fun(term,bool),bool) (\t:term. ((#GEQ:fun(prod(term,term),fun(prod(term,term),bool)) (f:fun(prod(num,term),prod(term,term)) ((#,:fun(num,fun(term,prod(num,term))) x:num) t:term))) ((#,:fun(term,fun(term,prod(term,term))) (#V:fun(num,term) x:num)) t:term))))))))) env:list(prod(num,term)))))))))))))))
      #|UNIFY_WORKS_RAW =  |- (#forall:fun(fun(prod(list(prod(num,term)),list(prod(term,term))),bool),bool) (\pr:prod(list(prod(num,term)),list(prod(term,term))). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#LOOPFREE:fun(list(prod(num,term)),bool) (#FST:fun(prod(list(prod(num,term)),list(prod(term,term))),list(prod(num,term))) pr:prod(list(prod(num,term)),list(prod(term,term)))))) (#CONFLICTFREE:fun(list(prod(num,term)),bool) (#FST:fun(prod(list(prod(num,term)),list(prod(term,term))),list(prod(num,term))) pr:prod(list(prod(num,term)),list(prod(term,term))))))) ((#/\:fun(bool,fun(bool,bool)) ((#==>:fun(bool,fun(bool,bool)) ((#=:fun(option(list(prod(num,term))),fun(option(list(prod(num,term))),bool)) (#unify:fun(prod(list(prod(num,term)),list(prod(term,term))),option(list(prod(num,term)))) pr:prod(list(prod(num,term)),list(prod(term,term))))) #NONE:option(list(prod(num,term))))) (#forall:fun(fun(fun(num,term),bool),bool) (\i:fun(num,term). (#~:fun(bool,bool) ((#unifies:fun(fun(num,term),fun(list(prod(term,term)),bool)) i:fun(num,term)) ((#APPEND:fun(list(prod(term,term)),fun(list(prod(term,term)),list(prod(term,term)))) ((#MAP:fun(fun(prod(num,term),prod(term,term)),fun(list(prod(num,term)),list(prod(term,term)))) (#GABS:fun(fun(fun(prod(num,term),prod(term,term)),bool),fun(prod(num,term),prod(term,term))) (\f:fun(prod(num,term),prod(term,term)). (#forall:fun(fun(num,bool),bool) (\x:num. (#forall:fun(fun(term,bool),bool) (\t:term. ((#GEQ:fun(prod(term,term),fun(prod(term,term),bool)) (f:fun(prod(num,term),prod(term,term)) ((#,:fun(num,fun(term,prod(num,term))) x:num) t:term))) ((#,:fun(term,fun(term,prod(term,term))) (#V:fun(num,term) x:num)) t:term))))))))) (#FST:fun(prod(list(prod(num,term)),list(prod(term,term))),list(prod(num,term))) pr:prod(list(prod(num,term)),list(prod(term,term)))))) (#SND:fun(prod(list(prod(num,term)),list(prod(term,term))),list(prod(term,term))) pr:prod(list(prod(num,term)),list(prod(term,term))))))))))) (#forall:fun(fun(list(prod(num,term)),bool),bool) (\ans:list(prod(num,term)). ((#==>:fun(bool,fun(bool,bool)) ((#=:fun(option(list(prod(num,term))),fun(option(list(prod(num,term))),bool)) (#unify:fun(prod(list(prod(num,term)),list(prod(term,term))),option(list(prod(num,term)))) pr:prod(list(prod(num,term)),list(prod(term,term))))) (#SOME:fun(list(prod(num,term)),option(list(prod(num,term)))) ans:list(prod(num,term))))) ((#/\:fun(bool,fun(bool,bool)) (#LOOPFREE:fun(list(prod(num,term)),bool) ans:list(prod(num,term)))) ((#/\:fun(bool,fun(bool,bool)) (#CONFLICTFREE:fun(list(prod(num,term)),bool) ans:list(prod(num,term)))) (#forall:fun(fun(fun(num,term),bool),bool) (\i:fun(num,term). ((#=:fun(bool,fun(bool,bool)) ((#unifies:fun(fun(num,term),fun(list(prod(term,term)),bool)) i:fun(num,term)) ((#APPEND:fun(list(prod(term,term)),fun(list(prod(term,term)),list(prod(term,term)))) ((#MAP:fun(fun(prod(num,term),prod(term,term)),fun(list(prod(num,term)),list(prod(term,term)))) (#GABS:fun(fun(fun(prod(num,term),prod(term,term)),bool),fun(prod(num,term),prod(term,term))) (\f:fun(prod(num,term),prod(term,term)). (#forall:fun(fun(num,bool),bool) (\x:num. (#forall:fun(fun(term,bool),bool) (\t:term. ((#GEQ:fun(prod(term,term),fun(prod(term,term),bool)) (f:fun(prod(num,term),prod(term,term)) ((#,:fun(num,fun(term,prod(num,term))) x:num) t:term))) ((#,:fun(term,fun(term,prod(term,term))) (#V:fun(num,term) x:num)) t:term))))))))) (#FST:fun(prod(list(prod(num,term)),list(prod(term,term))),list(prod(num,term))) pr:prod(list(prod(num,term)),list(prod(term,term)))))) (#SND:fun(prod(list(prod(num,term)),list(prod(term,term))),list(prod(term,term))) pr:prod(list(prod(num,term)),list(prod(term,term))))))) ((#unifies:fun(fun(num,term),fun(list(prod(term,term)),bool)) i:fun(num,term)) ((#MAP:fun(fun(prod(num,term),prod(term,term)),fun(list(prod(num,term)),list(prod(term,term)))) (#GABS:fun(fun(fun(prod(num,term),prod(term,term)),bool),fun(prod(num,term),prod(term,term))) (\f:fun(prod(num,term),prod(term,term)). (#forall:fun(fun(num,bool),bool) (\x:num. (#forall:fun(fun(term,bool),bool) (\t:term. ((#GEQ:fun(prod(term,term),fun(prod(term,term),bool)) (f:fun(prod(num,term),prod(term,term)) ((#,:fun(num,fun(term,prod(num,term))) x:num) t:term))) ((#,:fun(term,fun(term,prod(term,term))) (#V:fun(num,term) x:num)) t:term))))))))) ans:list(prod(num,term))))))))))))))))
      #|THE =  |- ((#=:fun('?8,fun('?8,bool)) (#THE:fun(option('?8),'?8) (#SOME:fun('?8,option('?8)) x:'?8))) x:'?8)
      #|unifier =  |- (#forall:fun(fun(list(prod(num,term)),bool),bool) (\env:list(prod(num,term)). ((#=:fun(fun(num,term),fun(fun(num,term),bool)) (#unifier:fun(list(prod(num,term)),fun(num,term)) env:list(prod(num,term)))) ((#LET:fun(fun(list(prod(num,term)),fun(num,term)),fun(list(prod(num,term)),fun(num,term))) (\sol:list(prod(num,term)). (#LET_END:fun(fun(num,term),fun(num,term)) (((#ITLIST:fun(fun(prod(num,term),fun(fun(num,term),fun(num,term))),fun(list(prod(num,term)),fun(fun(num,term),fun(num,term)))) #valmod:fun(prod(num,term),fun(fun(num,term),fun(num,term)))) sol:list(prod(num,term))) #V:fun(num,term))))) ((#SOLVE:fun(list(prod(num,term)),fun(list(prod(num,term)),list(prod(num,term)))) #NIL:list(prod(num,term))) env:list(prod(num,term)))))))
      #|ITLIST_VALMOD_LEMMA =  |- (#forall:fun(fun(list(prod(num,term)),bool),bool) (\env:list(prod(num,term)). (#forall:fun(fun(num,bool),bool) (\x:num. ((#==>:fun(bool,fun(bool,bool)) (#CONFLICTFREE:fun(list(prod(num,term)),bool) env:list(prod(num,term)))) (#forall:fun(fun(term,bool),bool) (\t:term. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(term,fun(term,bool)) ((((#ITLIST:fun(fun(prod(num,term),fun(fun(num,term),fun(num,term))),fun(list(prod(num,term)),fun(fun(num,term),fun(num,term)))) #valmod:fun(prod(num,term),fun(fun(num,term),fun(num,term)))) env:list(prod(num,term))) #V:fun(num,term)) x:num)) t:term)) ((#\/:fun(bool,fun(bool,bool)) ((#MEM:fun(prod(num,term),fun(list(prod(num,term)),bool)) ((#,:fun(num,fun(term,prod(num,term))) x:num) t:term)) env:list(prod(num,term)))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(term,fun(term,bool)) t:term) (#V:fun(num,term) x:num))) (#~:fun(bool,bool) ((#MEM:fun(num,fun(list(num),bool)) x:num) ((#MAP:fun(fun(prod(num,term),num),fun(list(prod(num,term)),list(num))) #FST:fun(prod(num,term),num)) env:list(prod(num,term)))))))))))))))
      #|UNIFIER_WORKS =  |- (#forall:fun(fun(list(prod(num,term)),bool),bool) (\env:list(prod(num,term)). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#LOOPFREE:fun(list(prod(num,term)),bool) env:list(prod(num,term)))) (#CONFLICTFREE:fun(list(prod(num,term)),bool) env:list(prod(num,term))))) ((#unifies:fun(fun(num,term),fun(list(prod(term,term)),bool)) (#unifier:fun(list(prod(num,term)),fun(num,term)) env:list(prod(num,term)))) ((#MAP:fun(fun(prod(num,term),prod(term,term)),fun(list(prod(num,term)),list(prod(term,term)))) (#GABS:fun(fun(fun(prod(num,term),prod(term,term)),bool),fun(prod(num,term),prod(term,term))) (\f:fun(prod(num,term),prod(term,term)). (#forall:fun(fun(num,bool),bool) (\x:num. (#forall:fun(fun(term,bool),bool) (\t:term. ((#GEQ:fun(prod(term,term),fun(prod(term,term),bool)) (f:fun(prod(num,term),prod(term,term)) ((#,:fun(num,fun(term,prod(num,term))) x:num) t:term))) ((#,:fun(term,fun(term,prod(term,term))) (#V:fun(num,term) x:num)) t:term))))))))) env:list(prod(num,term)))))))
      #|UNIFIER_MGU =  |- (#forall:fun(fun(list(prod(num,term)),bool),bool) (\env:list(prod(num,term)). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#LOOPFREE:fun(list(prod(num,term)),bool) env:list(prod(num,term)))) (#CONFLICTFREE:fun(list(prod(num,term)),bool) env:list(prod(num,term))))) (#forall:fun(fun(fun(num,term),bool),bool) (\i:fun(num,term). ((#==>:fun(bool,fun(bool,bool)) ((#unifies:fun(fun(num,term),fun(list(prod(term,term)),bool)) i:fun(num,term)) ((#MAP:fun(fun(prod(num,term),prod(term,term)),fun(list(prod(num,term)),list(prod(term,term)))) (#GABS:fun(fun(fun(prod(num,term),prod(term,term)),bool),fun(prod(num,term),prod(term,term))) (\f:fun(prod(num,term),prod(term,term)). (#forall:fun(fun(num,bool),bool) (\x:num. (#forall:fun(fun(term,bool),bool) (\t:term. ((#GEQ:fun(prod(term,term),fun(prod(term,term),bool)) (f:fun(prod(num,term),prod(term,term)) ((#,:fun(num,fun(term,prod(num,term))) x:num) t:term))) ((#,:fun(term,fun(term,prod(term,term))) (#V:fun(num,term) x:num)) t:term))))))))) env:list(prod(num,term))))) ((#=:fun(fun(term,term),fun(fun(term,term),bool)) (#termsubst:fun(fun(num,term),fun(term,term)) i:fun(num,term))) ((#o:fun(fun(term,term),fun(fun(term,term),fun(term,term))) (#termsubst:fun(fun(num,term),fun(term,term)) i:fun(num,term))) (#termsubst:fun(fun(num,term),fun(term,term)) (((#ITLIST:fun(fun(prod(num,term),fun(fun(num,term),fun(num,term))),fun(list(prod(num,term)),fun(fun(num,term),fun(num,term)))) #valmod:fun(prod(num,term),fun(fun(num,term),fun(num,term)))) env:list(prod(num,term))) #V:fun(num,term)))))))))))
      #|UNIFY_WORKS =  |- (#forall:fun(fun(list(prod(num,term)),bool),bool) (\env:list(prod(num,term)). (#forall:fun(fun(list(prod(term,term)),bool),bool) (\eqs:list(prod(term,term)). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#LOOPFREE:fun(list(prod(num,term)),bool) env:list(prod(num,term)))) (#CONFLICTFREE:fun(list(prod(num,term)),bool) env:list(prod(num,term))))) ((#/\:fun(bool,fun(bool,bool)) ((#==>:fun(bool,fun(bool,bool)) ((#=:fun(option(list(prod(num,term))),fun(option(list(prod(num,term))),bool)) (#unify:fun(prod(list(prod(num,term)),list(prod(term,term))),option(list(prod(num,term)))) ((#,:fun(list(prod(num,term)),fun(list(prod(term,term)),prod(list(prod(num,term)),list(prod(term,term))))) env:list(prod(num,term))) eqs:list(prod(term,term))))) #NONE:option(list(prod(num,term))))) (#forall:fun(fun(fun(num,term),bool),bool) (\i:fun(num,term). (#~:fun(bool,bool) ((#unifies:fun(fun(num,term),fun(list(prod(term,term)),bool)) i:fun(num,term)) ((#APPEND:fun(list(prod(term,term)),fun(list(prod(term,term)),list(prod(term,term)))) ((#MAP:fun(fun(prod(num,term),prod(term,term)),fun(list(prod(num,term)),list(prod(term,term)))) (#GABS:fun(fun(fun(prod(num,term),prod(term,term)),bool),fun(prod(num,term),prod(term,term))) (\f:fun(prod(num,term),prod(term,term)). (#forall:fun(fun(num,bool),bool) (\x:num. (#forall:fun(fun(term,bool),bool) (\t:term. ((#GEQ:fun(prod(term,term),fun(prod(term,term),bool)) (f:fun(prod(num,term),prod(term,term)) ((#,:fun(num,fun(term,prod(num,term))) x:num) t:term))) ((#,:fun(term,fun(term,prod(term,term))) (#V:fun(num,term) x:num)) t:term))))))))) env:list(prod(num,term)))) eqs:list(prod(term,term))))))))) ((#==>:fun(bool,fun(bool,bool)) ((#=:fun(option(list(prod(num,term))),fun(option(list(prod(num,term))),bool)) (#unify:fun(prod(list(prod(num,term)),list(prod(term,term))),option(list(prod(num,term)))) ((#,:fun(list(prod(num,term)),fun(list(prod(term,term)),prod(list(prod(num,term)),list(prod(term,term))))) env:list(prod(num,term))) eqs:list(prod(term,term))))) (#SOME:fun(list(prod(num,term)),option(list(prod(num,term)))) ans:list(prod(num,term))))) ((#/\:fun(bool,fun(bool,bool)) (#LOOPFREE:fun(list(prod(num,term)),bool) ans:list(prod(num,term)))) ((#/\:fun(bool,fun(bool,bool)) (#CONFLICTFREE:fun(list(prod(num,term)),bool) ans:list(prod(num,term)))) ((#/\:fun(bool,fun(bool,bool)) ((#unifies:fun(fun(num,term),fun(list(prod(term,term)),bool)) (#unifier:fun(list(prod(num,term)),fun(num,term)) ans:list(prod(num,term)))) ((#APPEND:fun(list(prod(term,term)),fun(list(prod(term,term)),list(prod(term,term)))) ((#MAP:fun(fun(prod(num,term),prod(term,term)),fun(list(prod(num,term)),list(prod(term,term)))) (#GABS:fun(fun(fun(prod(num,term),prod(term,term)),bool),fun(prod(num,term),prod(term,term))) (\f:fun(prod(num,term),prod(term,term)). (#forall:fun(fun(num,bool),bool) (\x:num. (#forall:fun(fun(term,bool),bool) (\t:term. ((#GEQ:fun(prod(term,term),fun(prod(term,term),bool)) (f:fun(prod(num,term),prod(term,term)) ((#,:fun(num,fun(term,prod(num,term))) x:num) t:term))) ((#,:fun(term,fun(term,prod(term,term))) (#V:fun(num,term) x:num)) t:term))))))))) env:list(prod(num,term)))) eqs:list(prod(term,term))))) (#forall:fun(fun(fun(num,term),bool),bool) (\i:fun(num,term). ((#==>:fun(bool,fun(bool,bool)) ((#unifies:fun(fun(num,term),fun(list(prod(term,term)),bool)) i:fun(num,term)) ((#APPEND:fun(list(prod(term,term)),fun(list(prod(term,term)),list(prod(term,term)))) ((#MAP:fun(fun(prod(num,term),prod(term,term)),fun(list(prod(num,term)),list(prod(term,term)))) (#GABS:fun(fun(fun(prod(num,term),prod(term,term)),bool),fun(prod(num,term),prod(term,term))) (\f:fun(prod(num,term),prod(term,term)). (#forall:fun(fun(num,bool),bool) (\x:num. (#forall:fun(fun(term,bool),bool) (\t:term. ((#GEQ:fun(prod(term,term),fun(prod(term,term),bool)) (f:fun(prod(num,term),prod(term,term)) ((#,:fun(num,fun(term,prod(num,term))) x:num) t:term))) ((#,:fun(term,fun(term,prod(term,term))) (#V:fun(num,term) x:num)) t:term))))))))) env:list(prod(num,term)))) eqs:list(prod(term,term))))) ((#=:fun(fun(term,term),fun(fun(term,term),bool)) (#termsubst:fun(fun(num,term),fun(term,term)) i:fun(num,term))) ((#o:fun(fun(term,term),fun(fun(term,term),fun(term,term))) (#termsubst:fun(fun(num,term),fun(term,term)) i:fun(num,term))) (#termsubst:fun(fun(num,term),fun(term,term)) (#unifier:fun(list(prod(num,term)),fun(num,term)) ans:list(prod(num,term)))))))))))))))))))
      #|UNIFY_WORKS_SIMPLE =  |- (#forall:fun(fun(list(prod(term,term)),bool),bool) (\eqs:list(prod(term,term)). ((#/\:fun(bool,fun(bool,bool)) ((#==>:fun(bool,fun(bool,bool)) ((#=:fun(option(list(prod(num,term))),fun(option(list(prod(num,term))),bool)) (#unify:fun(prod(list(prod(num,term)),list(prod(term,term))),option(list(prod(num,term)))) ((#,:fun(list(prod(num,term)),fun(list(prod(term,term)),prod(list(prod(num,term)),list(prod(term,term))))) #NIL:list(prod(num,term))) eqs:list(prod(term,term))))) #NONE:option(list(prod(num,term))))) (#forall:fun(fun(fun(num,term),bool),bool) (\i:fun(num,term). (#~:fun(bool,bool) ((#unifies:fun(fun(num,term),fun(list(prod(term,term)),bool)) i:fun(num,term)) eqs:list(prod(term,term)))))))) ((#==>:fun(bool,fun(bool,bool)) ((#=:fun(option(list(prod(num,term))),fun(option(list(prod(num,term))),bool)) (#unify:fun(prod(list(prod(num,term)),list(prod(term,term))),option(list(prod(num,term)))) ((#,:fun(list(prod(num,term)),fun(list(prod(term,term)),prod(list(prod(num,term)),list(prod(term,term))))) #NIL:list(prod(num,term))) eqs:list(prod(term,term))))) (#SOME:fun(list(prod(num,term)),option(list(prod(num,term)))) ans:list(prod(num,term))))) ((#/\:fun(bool,fun(bool,bool)) (#LOOPFREE:fun(list(prod(num,term)),bool) ans:list(prod(num,term)))) ((#/\:fun(bool,fun(bool,bool)) (#CONFLICTFREE:fun(list(prod(num,term)),bool) ans:list(prod(num,term)))) ((#/\:fun(bool,fun(bool,bool)) ((#unifies:fun(fun(num,term),fun(list(prod(term,term)),bool)) (#unifier:fun(list(prod(num,term)),fun(num,term)) ans:list(prod(num,term)))) eqs:list(prod(term,term)))) (#forall:fun(fun(fun(num,term),bool),bool) (\i:fun(num,term). ((#==>:fun(bool,fun(bool,bool)) ((#unifies:fun(fun(num,term),fun(list(prod(term,term)),bool)) i:fun(num,term)) eqs:list(prod(term,term)))) ((#=:fun(fun(term,term),fun(fun(term,term),bool)) (#termsubst:fun(fun(num,term),fun(term,term)) i:fun(num,term))) ((#o:fun(fun(term,term),fun(fun(term,term),fun(term,term))) (#termsubst:fun(fun(num,term),fun(term,term)) i:fun(num,term))) (#termsubst:fun(fun(num,term),fun(term,term)) (#unifier:fun(list(prod(num,term)),fun(num,term)) ans:list(prod(num,term))))))))))))))))
      #|Unifies_DEF =  |- (#forall:fun(fun(fun(form,bool),bool),bool) (\s:fun(form,bool). (#forall:fun(fun(fun(num,term),bool),bool) (\i:fun(num,term). ((#=:fun(bool,fun(bool,bool)) ((#Unifies:fun(fun(num,term),fun(fun(form,bool),bool)) i:fun(num,term)) s:fun(form,bool))) (#forall:fun(fun(form,bool),bool) (\p:form. (#forall:fun(fun(form,bool),bool) (\q:form. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(form,fun(fun(form,bool),bool)) p:form) s:fun(form,bool))) ((#IN:fun(form,fun(fun(form,bool),bool)) q:form) s:fun(form,bool)))) ((#=:fun(form,fun(form,bool)) ((#formsubst:fun(fun(num,term),fun(form,form)) i:fun(num,term)) p:form)) ((#formsubst:fun(fun(num,term),fun(form,form)) i:fun(num,term)) q:form))))))))))))
      #|UNIFIES =  |- ((#=:fun(bool,fun(bool,bool)) ((#Unifies:fun(fun(num,term),fun(fun(form,bool),bool)) i:fun(num,term)) s:fun(form,bool))) (#?:fun(fun(form,bool),bool) (\q:form. (#forall:fun(fun(form,bool),bool) (\p:form. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(form,fun(fun(form,bool),bool)) p:form) s:fun(form,bool))) ((#=:fun(form,fun(form,bool)) ((#formsubst:fun(fun(num,term),fun(form,form)) i:fun(num,term)) p:form)) q:form)))))))
      #|UNIFIER_FORMPAIR_TERMLIST =  |- (#forall:fun(fun(form,bool),bool) (\p:form. (#forall:fun(fun(form,bool),bool) (\q:form. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#qfree:fun(form,bool) p:form)) (#qfree:fun(form,bool) q:form))) (#?:fun(fun(list(prod(term,term)),bool),bool) (\l:list(prod(term,term)). (#forall:fun(fun(fun(num,term),bool),bool) (\i:fun(num,term). ((#=:fun(bool,fun(bool,bool)) ((#=:fun(form,fun(form,bool)) ((#formsubst:fun(fun(num,term),fun(form,form)) i:fun(num,term)) p:form)) ((#formsubst:fun(fun(num,term),fun(form,form)) i:fun(num,term)) q:form))) ((#unifies:fun(fun(num,term),fun(list(prod(term,term)),bool)) i:fun(num,term)) l:list(prod(term,term)))))))))))))
      #|UNIFIER_SUBTERMS =  |- (#forall:fun(fun(fun(form,bool),bool),bool) (\A:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun(form,bool),bool) A:fun(form,bool))) (#forall:fun(fun(form,bool),bool) (\p:form. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(form,fun(fun(form,bool),bool)) p:form) A:fun(form,bool))) (#qfree:fun(form,bool) p:form)))))) (#?:fun(fun(list(prod(term,term)),bool),bool) (\l:list(prod(term,term)). (#forall:fun(fun(fun(num,term),bool),bool) (\i:fun(num,term). ((#=:fun(bool,fun(bool,bool)) ((#Unifies:fun(fun(num,term),fun(fun(form,bool),bool)) i:fun(num,term)) A:fun(form,bool))) ((#unifies:fun(fun(num,term),fun(list(prod(term,term)),bool)) i:fun(num,term)) l:list(prod(term,term)))))))))))
      #|MGU_EXISTS =  |- ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun(form,bool),bool) s:fun(form,bool))) (#forall:fun(fun(form,bool),bool) (\p:form. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(form,fun(fun(form,bool),bool)) p:form) s:fun(form,bool))) (#qfree:fun(form,bool) p:form)))))) ((#=:fun(bool,fun(bool,bool)) (#?:fun(fun(fun(num,term),bool),bool) (\i:fun(num,term). ((#Unifies:fun(fun(num,term),fun(fun(form,bool),bool)) i:fun(num,term)) s:fun(form,bool))))) (#?:fun(fun(fun(num,term),bool),bool) (\i:fun(num,term). ((#/\:fun(bool,fun(bool,bool)) ((#Unifies:fun(fun(num,term),fun(fun(form,bool),bool)) i:fun(num,term)) s:fun(form,bool))) (#forall:fun(fun(fun(num,term),bool),bool) (\j:fun(num,term). ((#==>:fun(bool,fun(bool,bool)) ((#Unifies:fun(fun(num,term),fun(fun(form,bool),bool)) j:fun(num,term)) s:fun(form,bool))) (#forall:fun(fun(form,bool),bool) (\p:form. ((#==>:fun(bool,fun(bool,bool)) (#qfree:fun(form,bool) p:form)) ((#=:fun(form,fun(form,bool)) ((#formsubst:fun(fun(num,term),fun(form,form)) j:fun(num,term)) p:form)) ((#formsubst:fun(fun(num,term),fun(form,form)) j:fun(num,term)) ((#formsubst:fun(fun(num,term),fun(form,form)) i:fun(num,term)) p:form))))))))))))))
      #|mgu =  |- (#forall:fun(fun(fun(form,bool),bool),bool) (\s:fun(form,bool). ((#=:fun(fun(num,term),fun(fun(num,term),bool)) (#mgu:fun(fun(form,bool),fun(num,term)) s:fun(form,bool))) (#@:fun(fun(fun(num,term),bool),fun(num,term)) (\i:fun(num,term). ((#/\:fun(bool,fun(bool,bool)) ((#Unifies:fun(fun(num,term),fun(fun(form,bool),bool)) i:fun(num,term)) s:fun(form,bool))) (#forall:fun(fun(fun(num,term),bool),bool) (\j:fun(num,term). ((#==>:fun(bool,fun(bool,bool)) ((#Unifies:fun(fun(num,term),fun(fun(form,bool),bool)) j:fun(num,term)) s:fun(form,bool))) (#forall:fun(fun(form,bool),bool) (\p:form. ((#==>:fun(bool,fun(bool,bool)) (#qfree:fun(form,bool) p:form)) ((#=:fun(form,fun(form,bool)) ((#formsubst:fun(fun(num,term),fun(form,form)) j:fun(num,term)) p:form)) ((#formsubst:fun(fun(num,term),fun(form,form)) j:fun(num,term)) ((#formsubst:fun(fun(num,term),fun(form,form)) i:fun(num,term)) p:form)))))))))))))))
      #|MGU =  |- (#forall:fun(fun(fun(form,bool),bool),bool) (\s:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun(form,bool),bool) s:fun(form,bool))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(form,bool),bool) (\p:form. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(form,fun(fun(form,bool),bool)) p:form) s:fun(form,bool))) (#qfree:fun(form,bool) p:form))))) (#?:fun(fun(fun(num,term),bool),bool) (\i:fun(num,term). ((#Unifies:fun(fun(num,term),fun(fun(form,bool),bool)) i:fun(num,term)) s:fun(form,bool))))))) ((#/\:fun(bool,fun(bool,bool)) ((#Unifies:fun(fun(num,term),fun(fun(form,bool),bool)) (#mgu:fun(fun(form,bool),fun(num,term)) s:fun(form,bool))) s:fun(form,bool))) (#forall:fun(fun(fun(num,term),bool),bool) (\i:fun(num,term). ((#==>:fun(bool,fun(bool,bool)) ((#Unifies:fun(fun(num,term),fun(fun(form,bool),bool)) i:fun(num,term)) s:fun(form,bool))) (#forall:fun(fun(form,bool),bool) (\p:form. ((#==>:fun(bool,fun(bool,bool)) (#qfree:fun(form,bool) p:form)) ((#=:fun(form,fun(form,bool)) ((#formsubst:fun(fun(num,term),fun(form,form)) i:fun(num,term)) p:form)) ((#formsubst:fun(fun(num,term),fun(form,form)) i:fun(num,term)) ((#formsubst:fun(fun(num,term),fun(form,form)) (#mgu:fun(fun(form,bool),fun(num,term)) s:fun(form,bool))) p:form)))))))))))))
      #|FORMSUBST_TERMSUBST_LEMMA =  |- ((#=:fun(bool,fun(bool,bool)) (#forall:fun(fun(form,bool),bool) (\p:form. ((#==>:fun(bool,fun(bool,bool)) (#qfree:fun(form,bool) p:form)) ((#=:fun(form,fun(form,bool)) ((#formsubst:fun(fun(num,term),fun(form,form)) i:fun(num,term)) p:form)) ((#formsubst:fun(fun(num,term),fun(form,form)) j:fun(num,term)) ((#formsubst:fun(fun(num,term),fun(form,form)) k:fun(num,term)) p:form))))))) ((#=:fun(fun(term,term),fun(fun(term,term),bool)) (#termsubst:fun(fun(num,term),fun(term,term)) i:fun(num,term))) ((#o:fun(fun(term,term),fun(fun(term,term),fun(term,term))) (#termsubst:fun(fun(num,term),fun(term,term)) j:fun(num,term))) (#termsubst:fun(fun(num,term),fun(term,term)) k:fun(num,term)))))
      #|ismgu =  |- (#forall:fun(fun(fun(form,bool),bool),bool) (\s:fun(form,bool). (#forall:fun(fun(fun(num,term),bool),bool) (\i:fun(num,term). ((#=:fun(bool,fun(bool,bool)) ((#ismgu:fun(fun(form,bool),fun(fun(num,term),bool)) s:fun(form,bool)) i:fun(num,term))) ((#/\:fun(bool,fun(bool,bool)) ((#Unifies:fun(fun(num,term),fun(fun(form,bool),bool)) i:fun(num,term)) s:fun(form,bool))) (#forall:fun(fun(fun(num,term),bool),bool) (\j:fun(num,term). ((#==>:fun(bool,fun(bool,bool)) ((#Unifies:fun(fun(num,term),fun(fun(form,bool),bool)) j:fun(num,term)) s:fun(form,bool))) (#?:fun(fun(fun(num,term),bool),bool) (\k:fun(num,term). ((#=:fun(fun(term,term),fun(fun(term,term),bool)) (#termsubst:fun(fun(num,term),fun(term,term)) j:fun(num,term))) ((#o:fun(fun(term,term),fun(fun(term,term),fun(term,term))) (#termsubst:fun(fun(num,term),fun(term,term)) k:fun(num,term))) (#termsubst:fun(fun(num,term),fun(term,term)) i:fun(num,term)))))))))))))))
      #|ISMGU =  |- ((#=:fun(bool,fun(bool,bool)) ((#ismgu:fun(fun(form,bool),fun(fun(num,term),bool)) s:fun(form,bool)) i:fun(num,term))) ((#/\:fun(bool,fun(bool,bool)) ((#Unifies:fun(fun(num,term),fun(fun(form,bool),bool)) i:fun(num,term)) s:fun(form,bool))) (#forall:fun(fun(fun(num,term),bool),bool) (\j:fun(num,term). ((#==>:fun(bool,fun(bool,bool)) ((#Unifies:fun(fun(num,term),fun(fun(form,bool),bool)) j:fun(num,term)) s:fun(form,bool))) (#?:fun(fun(fun(num,term),bool),bool) (\k:fun(num,term). (#forall:fun(fun(form,bool),bool) (\p:form. ((#==>:fun(bool,fun(bool,bool)) (#qfree:fun(form,bool) p:form)) ((#=:fun(form,fun(form,bool)) ((#formsubst:fun(fun(num,term),fun(form,form)) j:fun(num,term)) p:form)) ((#formsubst:fun(fun(num,term),fun(form,form)) k:fun(num,term)) ((#formsubst:fun(fun(num,term),fun(form,form)) i:fun(num,term)) p:form)))))))))))))
      #|ISMGU_MGU =  |- (#forall:fun(fun(fun(form,bool),bool),bool) (\s:fun(form,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun(form,bool),bool) s:fun(form,bool))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(form,bool),bool) (\p:form. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(form,fun(fun(form,bool),bool)) p:form) s:fun(form,bool))) (#qfree:fun(form,bool) p:form))))) (#?:fun(fun(fun(num,term),bool),bool) (\i:fun(num,term). ((#Unifies:fun(fun(num,term),fun(fun(form,bool),bool)) i:fun(num,term)) s:fun(form,bool))))))) ((#ismgu:fun(fun(form,bool),fun(fun(num,term),bool)) s:fun(form,bool)) (#mgu:fun(fun(form,bool),fun(num,term)) s:fun(form,bool))))))
      #|renaming =  |- (#forall:fun(fun(fun(num,term),bool),bool) (\i:fun(num,term). ((#=:fun(bool,fun(bool,bool)) (#renaming:fun(fun(num,term),bool) i:fun(num,term))) (#?:fun(fun(fun(num,term),bool),bool) (\j:fun(num,term). ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(fun(term,term),fun(fun(term,term),bool)) ((#o:fun(fun(term,term),fun(fun(term,term),fun(term,term))) (#termsubst:fun(fun(num,term),fun(term,term)) j:fun(num,term))) (#termsubst:fun(fun(num,term),fun(term,term)) i:fun(num,term)))) #I:fun(term,term))) ((#=:fun(fun(term,term),fun(fun(term,term),bool)) ((#o:fun(fun(term,term),fun(fun(term,term),fun(term,term))) (#termsubst:fun(fun(num,term),fun(term,term)) i:fun(num,term))) (#termsubst:fun(fun(num,term),fun(term,term)) j:fun(num,term)))) #I:fun(term,term))))))))
      #|RENAMING =  |- ((#==>:fun(bool,fun(bool,bool)) (#renaming:fun(fun(num,term),bool) i:fun(num,term))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\x:num. (#?:fun(fun(num,bool),bool) (\y:num. ((#=:fun(term,fun(term,bool)) (i:fun(num,term) x:num)) (#V:fun(num,term) y:num))))))) (#forall:fun(fun(num,bool),bool) (\x:num. (#forall:fun(fun(num,bool),bool) (\x':num. ((#==>:fun(bool,fun(bool,bool)) ((#=:fun(term,fun(term,bool)) (i:fun(num,term) x':num)) (i:fun(num,term) x:num))) ((#=:fun(num,fun(num,bool)) x':num) x:num))))))))
      #|types = retval/0 form/0 term/0 list_204827/0 multiset/1 metric/1 topology/1 tybit1/1 tybit0/1 finite_prod/2 finite_diff/2 finite_sum/2 cart/2 finite_image/1 int/0 real/0 hreal/0 nadd/0 char/0 list/1 option/1 sum/2 recspace/1 num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = renaming ismgu mgu Unifies unifier THE unifies unify CALLORDER CRIGHT MLEFT tpcases termcases SUB1 EQV istriv Exception FF TT _261822 _261821 _261820 _dest_retval _mk_retval CONFLICTFREE SOLVE SOLVEC rightsubst loopcheck LOOPFREE OCC DOWNFROM Eqaxioms Eqaxiom_Pred Eqaxiom_Func Varpairs normal uclose === herbrand_of_prop herbrand herbase LOWMOD term_of_num canon_of_prop prop_of_model canonical terms finsat psatisfiable psatisfies pholds SKOLEM specialize SKOMOD SKOMOD1 SKOLEMIZE form_of_num num_of_form num_of_term NUMLIST unbumpmod unbumpform unbumpterm bumpform bumpterm bumpmod Skopre Skolems Skolem1 Prenex Prenex_left Prenex_right PPAT size universal prenex qfree formsubst VARIANT SETMAX termsubst interpretation equivalent entails valid satisfiable satisfies hold holds termval valuation valmod BV FV FVT Pred Fun Dom language predicates functions predicates_form functions_form functions_term ?? <-> && || True Not !! --> Atom False _204991 _204990 _204989 _204988 _dest_form _mk_form Fn V _204947 _204831 _204830 _204829 _204828 _dest_term _mk_term _dest_list_204827 _mk_list_204827 LIST_UNION morder WFP mdiff munion msing mmember mempty multiplicity multiset JOINABLE LF TREE SN WN WCR CR NORMAL RELPOW INV RSTC STC RTC RSC TC SC RC ordinal linseg inseg properly strictly antichain chain wqoset woset toset poset qoset fld differentiable contl diffl tends_real_real suminf summable sums mono subseq lim cauchy convergent tends_num_real tendsto bounded tends dorder mr1 ball mtop mdist metric ismet limpt closed neigh open topology istopology re_compl re_subset re_universe re_null re_intersect re_union re_Union psum superadmissible tailadmissible admissible CASEWISE PCROSS vector mktybit1 _100531 _dest_tybit1 _mk_tybit1 mktybit0 _100512 _dest_tybit0 _mk_tybit0 dest_finite_prod mk_finite_prod dest_finite_diff mk_finite_diff sndcart fstcart pastecart dest_finite_sum mk_finite_sum lambda $ dest_cart mk_cart dest_finite_image finite_index dimindex polynomial_function sum nsum isum product iproduct nproduct iterato iterate support monoidal neutral .. has_sup has_inf inf sup COUNTABLE >_c >=_c =_c <_c <=_c ARBITRARY INTERSECTION_OF UNION_OF pairwise list_of_set set_of_list disjoint_union product_map cartesian_product RESTRICTION EXTENSIONAL ARB CROSS HAS_SIZE CARD ITSET FINREC REST CHOICE BIJ SURJ INJ IMAGE INFINITE FINITE SING DISJOINT PSUBSET SUBSET DELETE DIFF INTERS INTER UNIONS UNION UNIV INSERT EMPTY SETSPEC GSPEC IN real_zpow prime num_lcm num_gcd num_coprime num_mod num_divides num_of_int int_lcm int_gcd int_coprime int_mod int_divides real_mod == rem div int_pow int_min int_max int_sgn int_abs int_mul int_sub int_add int_neg int_of_num int_gt int_ge int_lt int_le real_of_int int_of_real integer DECIMAL sqrt real_sgn real_min real_max real_div real_pow real_abs real_gt real_ge real_lt real_sub real_inv real_le real_mul real_add real_neg real_of_num dest_real mk_real treal_eq treal_inv treal_le treal_mul treal_add treal_neg treal_of_num hreal_inv hreal_le hreal_mul hreal_add hreal_of_num dest_hreal mk_hreal nadd_inv nadd_rinv nadd_mul nadd_add nadd_le nadd_of_num nadd_eq dest_nadd mk_nadd is_nadd dist ASCII _22943 _dest_char _mk_char list_of_seq PAIRWISE ALLPAIRS ZIP ITLIST2 ASSOC FILTER EL MAP2 ALL2 MEM ITLIST EX ALL NULL REPLICATE BUTLAST LAST MAP LENGTH REVERSE APPEND TL HD ISO CONS NIL _dest_list _mk_list SOME NONE _dest_option _mk_option OUTR OUTL INR INL _dest_sum _mk_sum FNIL FCONS CONSTR BOTTOM _dest_rec _mk_rec ZRECSPACE ZBOT ZCONSTR INJP INJF INJA INJN NUMRIGHT NUMLEFT NUMSUM NUMSND NUMFST NUMPAIR MEASURE WF minimal MOD DIV FACT - ODD EVEN MIN MAX > >= < <= EXP * + PRE BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 458
      #|Warning: inventing type variables
      #|counter_tyvar = zz_counter:'?9
      #|counter_genvar = _276586:bool
      #|
    ),
  )
}

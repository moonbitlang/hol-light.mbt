// Load-fidelity test for lists.ml: replays tools/ocaml_ref/lists_ref.ml
// (keep in sync; refresh with tools/ocaml_ref/refresh_ref.py).

///|
using @testkit {stm, sthm}

///|
test "lists matches lists.ml" {
  let log = @testkit.Log::new()
  log.capture_reports()
  for
    th in [
      "simp", "theorems", "ind_defs", "class", "trivia", "canon", "meson", "firstorder",
      "metis", "thecops", "quot", "impconv", "pair", "compute", "nums", "recursion",
      "arith", "wf", "calc_num", "normalizer", "grobner", "ind_types", "lists",
    ] {
    log.show_theory_output(th)
  }
  log.show_theory_trace("lists")
  log.capture_stdout()
  // BEGIN generated theorem list
  log.attempt("HD", () => sthm(@lists.thm("HD")))
  log.attempt("TL", () => sthm(@lists.thm("TL")))
  log.attempt("APPEND", () => sthm(@lists.thm("APPEND")))
  log.attempt("REVERSE", () => sthm(@lists.thm("REVERSE")))
  log.attempt("LENGTH", () => sthm(@lists.thm("LENGTH")))
  log.attempt("MAP", () => sthm(@lists.thm("MAP")))
  log.attempt("LAST", () => sthm(@lists.thm("LAST")))
  log.attempt("BUTLAST", () => sthm(@lists.thm("BUTLAST")))
  log.attempt("REPLICATE", () => sthm(@lists.thm("REPLICATE")))
  log.attempt("NULL", () => sthm(@lists.thm("NULL")))
  log.attempt("ALL", () => sthm(@lists.thm("ALL")))
  log.attempt("EX", () => sthm(@lists.thm("EX")))
  log.attempt("ITLIST", () => sthm(@lists.thm("ITLIST")))
  log.attempt("MEM", () => sthm(@lists.thm("MEM")))
  log.attempt("ALL2_DEF", () => sthm(@lists.thm("ALL2_DEF")))
  log.attempt("ALL2", () => sthm(@lists.thm("ALL2")))
  log.attempt("MAP2_DEF", () => sthm(@lists.thm("MAP2_DEF")))
  log.attempt("MAP2", () => sthm(@lists.thm("MAP2")))
  log.attempt("EL", () => sthm(@lists.thm("EL")))
  log.attempt("FILTER", () => sthm(@lists.thm("FILTER")))
  log.attempt("ASSOC", () => sthm(@lists.thm("ASSOC")))
  log.attempt("ITLIST2_DEF", () => sthm(@lists.thm("ITLIST2_DEF")))
  log.attempt("ITLIST2", () => sthm(@lists.thm("ITLIST2")))
  log.attempt("ZIP_DEF", () => sthm(@lists.thm("ZIP_DEF")))
  log.attempt("ZIP", () => sthm(@lists.thm("ZIP")))
  log.attempt("ALLPAIRS", () => sthm(@lists.thm("ALLPAIRS")))
  log.attempt("PAIRWISE", () => sthm(@lists.thm("PAIRWISE")))
  log.attempt("list_of_seq", () => sthm(@lists.thm("list_of_seq")))
  log.attempt("NOT_CONS_NIL", () => sthm(@lists.thm("NOT_CONS_NIL")))
  log.attempt("LAST_CLAUSES", () => sthm(@lists.thm("LAST_CLAUSES")))
  log.attempt("APPEND_NIL", () => sthm(@lists.thm("APPEND_NIL")))
  log.attempt("APPEND_ASSOC", () => sthm(@lists.thm("APPEND_ASSOC")))
  log.attempt("REVERSE_APPEND", () => sthm(@lists.thm("REVERSE_APPEND")))
  log.attempt("REVERSE_REVERSE", () => sthm(@lists.thm("REVERSE_REVERSE")))
  log.attempt("REVERSE_EQ_EMPTY", () => sthm(@lists.thm("REVERSE_EQ_EMPTY")))
  log.attempt("CONS_11", () => sthm(@lists.thm("CONS_11")))
  log.attempt("list_CASES", () => sthm(@lists.thm("list_CASES")))
  log.attempt("LIST_EQ", () => sthm(@lists.thm("LIST_EQ")))
  log.attempt("LENGTH_APPEND", () => sthm(@lists.thm("LENGTH_APPEND")))
  log.attempt("MAP_APPEND", () => sthm(@lists.thm("MAP_APPEND")))
  log.attempt("LENGTH_MAP", () => sthm(@lists.thm("LENGTH_MAP")))
  log.attempt("LENGTH_EQ_NIL", () => sthm(@lists.thm("LENGTH_EQ_NIL")))
  log.attempt("LENGTH_EQ_CONS", () => sthm(@lists.thm("LENGTH_EQ_CONS")))
  log.attempt("LENGTH_REVERSE", () => sthm(@lists.thm("LENGTH_REVERSE")))
  log.attempt("MAP_o", () => sthm(@lists.thm("MAP_o")))
  log.attempt("MAP_EQ", () => sthm(@lists.thm("MAP_EQ")))
  log.attempt("ALL_IMP", () => sthm(@lists.thm("ALL_IMP")))
  log.attempt("NOT_EX", () => sthm(@lists.thm("NOT_EX")))
  log.attempt("NOT_ALL", () => sthm(@lists.thm("NOT_ALL")))
  log.attempt("ALL_MAP", () => sthm(@lists.thm("ALL_MAP")))
  log.attempt("ALL_EQ", () => sthm(@lists.thm("ALL_EQ")))
  log.attempt("ALL_T", () => sthm(@lists.thm("ALL_T")))
  log.attempt("MAP_EQ_ALL2", () => sthm(@lists.thm("MAP_EQ_ALL2")))
  log.attempt("ALL2_MAP", () => sthm(@lists.thm("ALL2_MAP")))
  log.attempt("MAP_EQ_DEGEN", () => sthm(@lists.thm("MAP_EQ_DEGEN")))
  log.attempt("ALL2_AND_RIGHT", () => sthm(@lists.thm("ALL2_AND_RIGHT")))
  log.attempt("ITLIST_APPEND", () => sthm(@lists.thm("ITLIST_APPEND")))
  log.attempt("ITLIST_EXTRA", () => sthm(@lists.thm("ITLIST_EXTRA")))
  log.attempt("ALL_MP", () => sthm(@lists.thm("ALL_MP")))
  log.attempt("AND_ALL", () => sthm(@lists.thm("AND_ALL")))
  log.attempt("EX_IMP", () => sthm(@lists.thm("EX_IMP")))
  log.attempt("ALL_MEM", () => sthm(@lists.thm("ALL_MEM")))
  log.attempt("LENGTH_REPLICATE", () => sthm(@lists.thm("LENGTH_REPLICATE")))
  log.attempt("MEM_REPLICATE", () => sthm(@lists.thm("MEM_REPLICATE")))
  log.attempt("EX_MAP", () => sthm(@lists.thm("EX_MAP")))
  log.attempt("EXISTS_EX", () => sthm(@lists.thm("EXISTS_EX")))
  log.attempt("FORALL_ALL", () => sthm(@lists.thm("FORALL_ALL")))
  log.attempt("MEM_APPEND", () => sthm(@lists.thm("MEM_APPEND")))
  log.attempt("MEM_MAP", () => sthm(@lists.thm("MEM_MAP")))
  log.attempt("FILTER_APPEND", () => sthm(@lists.thm("FILTER_APPEND")))
  log.attempt("FILTER_MAP", () => sthm(@lists.thm("FILTER_MAP")))
  log.attempt("MEM_FILTER", () => sthm(@lists.thm("MEM_FILTER")))
  log.attempt("LENGTH_FILTER", () => sthm(@lists.thm("LENGTH_FILTER")))
  log.attempt("EX_MEM", () => sthm(@lists.thm("EX_MEM")))
  log.attempt("MAP_FST_ZIP", () => sthm(@lists.thm("MAP_FST_ZIP")))
  log.attempt("MAP_SND_ZIP", () => sthm(@lists.thm("MAP_SND_ZIP")))
  log.attempt("LENGTH_ZIP", () => sthm(@lists.thm("LENGTH_ZIP")))
  log.attempt("MEM_ASSOC", () => sthm(@lists.thm("MEM_ASSOC")))
  log.attempt("ALL_APPEND", () => sthm(@lists.thm("ALL_APPEND")))
  log.attempt("MEM_EL", () => sthm(@lists.thm("MEM_EL")))
  log.attempt("MEM_EXISTS_EL", () => sthm(@lists.thm("MEM_EXISTS_EL")))
  log.attempt("ALL_EL", () => sthm(@lists.thm("ALL_EL")))
  log.attempt("ALL2_MAP2", () => sthm(@lists.thm("ALL2_MAP2")))
  log.attempt("AND_ALL2", () => sthm(@lists.thm("AND_ALL2")))
  log.attempt("ALLPAIRS_SYM", () => sthm(@lists.thm("ALLPAIRS_SYM")))
  log.attempt("ALLPAIRS_MEM", () => sthm(@lists.thm("ALLPAIRS_MEM")))
  log.attempt("ALLPAIRS_MAP", () => sthm(@lists.thm("ALLPAIRS_MAP")))
  log.attempt("ALLPAIRS_EQ", () => sthm(@lists.thm("ALLPAIRS_EQ")))
  log.attempt("ALL2_ALL", () => sthm(@lists.thm("ALL2_ALL")))
  log.attempt("APPEND_EQ_NIL", () => sthm(@lists.thm("APPEND_EQ_NIL")))
  log.attempt("APPEND_LCANCEL", () => sthm(@lists.thm("APPEND_LCANCEL")))
  log.attempt("APPEND_RCANCEL", () => sthm(@lists.thm("APPEND_RCANCEL")))
  log.attempt("LENGTH_MAP2", () => sthm(@lists.thm("LENGTH_MAP2")))
  log.attempt("EL_MAP2", () => sthm(@lists.thm("EL_MAP2")))
  log.attempt("MAP_EQ_NIL", () => sthm(@lists.thm("MAP_EQ_NIL")))
  log.attempt("INJECTIVE_MAP", () => sthm(@lists.thm("INJECTIVE_MAP")))
  log.attempt("SURJECTIVE_MAP", () => sthm(@lists.thm("SURJECTIVE_MAP")))
  log.attempt("MAP_ID", () => sthm(@lists.thm("MAP_ID")))
  log.attempt("MAP_I", () => sthm(@lists.thm("MAP_I")))
  log.attempt("BUTLAST_CLAUSES", () => sthm(@lists.thm("BUTLAST_CLAUSES")))
  log.attempt("BUTLAST_APPEND", () => sthm(@lists.thm("BUTLAST_APPEND")))
  log.attempt("APPEND_BUTLAST_LAST", () => {
    sthm(@lists.thm("APPEND_BUTLAST_LAST"))
  })
  log.attempt("LAST_APPEND", () => sthm(@lists.thm("LAST_APPEND")))
  log.attempt("LENGTH_TL", () => sthm(@lists.thm("LENGTH_TL")))
  log.attempt("LAST_REVERSE", () => sthm(@lists.thm("LAST_REVERSE")))
  log.attempt("HD_REVERSE", () => sthm(@lists.thm("HD_REVERSE")))
  log.attempt("EL_APPEND", () => sthm(@lists.thm("EL_APPEND")))
  log.attempt("EL_TL", () => sthm(@lists.thm("EL_TL")))
  log.attempt("EL_CONS", () => sthm(@lists.thm("EL_CONS")))
  log.attempt("LAST_EL", () => sthm(@lists.thm("LAST_EL")))
  log.attempt("HD_APPEND", () => sthm(@lists.thm("HD_APPEND")))
  log.attempt("CONS_HD_TL", () => sthm(@lists.thm("CONS_HD_TL")))
  log.attempt("EL_MAP", () => sthm(@lists.thm("EL_MAP")))
  log.attempt("MAP_REVERSE", () => sthm(@lists.thm("MAP_REVERSE")))
  log.attempt("ALL_FILTER", () => sthm(@lists.thm("ALL_FILTER")))
  log.attempt("APPEND_SING", () => sthm(@lists.thm("APPEND_SING")))
  log.attempt("MEM_APPEND_DECOMPOSE_LEFT", () => {
    sthm(@lists.thm("MEM_APPEND_DECOMPOSE_LEFT"))
  })
  log.attempt("MEM_APPEND_DECOMPOSE", () => {
    sthm(@lists.thm("MEM_APPEND_DECOMPOSE"))
  })
  log.attempt("PAIRWISE_APPEND", () => sthm(@lists.thm("PAIRWISE_APPEND")))
  log.attempt("PAIRWISE_MAP", () => sthm(@lists.thm("PAIRWISE_MAP")))
  log.attempt("PAIRWISE_IMPLIES", () => sthm(@lists.thm("PAIRWISE_IMPLIES")))
  log.attempt("PAIRWISE_TRANSITIVE", () => {
    sthm(@lists.thm("PAIRWISE_TRANSITIVE"))
  })
  log.attempt("LENGTH_LIST_OF_SEQ", () => sthm(@lists.thm("LENGTH_LIST_OF_SEQ")))
  log.attempt("EL_LIST_OF_SEQ", () => sthm(@lists.thm("EL_LIST_OF_SEQ")))
  log.attempt("LIST_OF_SEQ_EQ_NIL", () => sthm(@lists.thm("LIST_OF_SEQ_EQ_NIL")))
  log.attempt("LIST_OF_SEQ_EQ_SELF", () => {
    sthm(@lists.thm("LIST_OF_SEQ_EQ_SELF"))
  })
  log.attempt("LENGTH_EQ_LIST_OF_SEQ", () => {
    sthm(@lists.thm("LENGTH_EQ_LIST_OF_SEQ"))
  })
  log.attempt("MAP_LIST_OF_SEQ", () => sthm(@lists.thm("MAP_LIST_OF_SEQ")))
  log.attempt("LIST_OF_SEQ", () => sthm(@lists.thm("LIST_OF_SEQ")))
  log.attempt("MONO_ALL", () => sthm(@lists.thm("MONO_ALL")))
  log.attempt("MONO_ALL2", () => sthm(@lists.thm("MONO_ALL2")))
  log.attempt("char_INDUCT", () => sthm(@lists.thm("char_INDUCT")))
  log.attempt("char_RECURSION", () => sthm(@lists.thm("char_RECURSION")))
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
      #|lists quotations (4286):
      #|  \226\136\128 P : (List[A]) -> Bool, P(NIL) && (\226\136\128 h : A, \226\136\128 t : List[A], P(t) \226\134\146 P(CONS(h, t))) \226\134\146 (\226\136\128 l : List[A], P(l))
      #|  (HD : (List[A]) -> A)(CONS((h : A), (t : List[A]))) == h
      #|  (TL : (List[A]) -> List[A])(CONS((h : A), (t : List[A]))) == t
      #|  (\226\136\128 l : List[A], (APPEND : (List[A], List[A]) -> List[A])(NIL, l) == l) && (\226\136\128 h : A, \226\136\128 t : List[A], \226\136\128 l : List[A], APPEND(CONS(h, t), l) == CONS(h, APPEND(t, l)))
      #|  (REVERSE : (List[A]) -> List[A])(NIL) == NIL && REVERSE(CONS((x : A), (l : List[A]))) == APPEND(REVERSE(l), [x])
      #|  (LENGTH : (List[A]) -> Num)(NIL) == 0 && (\226\136\128 h : A, \226\136\128 t : List[A], LENGTH(CONS(h, t)) == SUC(LENGTH(t)))
      #|  (\226\136\128 f : (A) -> B, (MAP : ((A) -> B, List[A]) -> List[B])(f, NIL) == NIL) && (\226\136\128 f : (A) -> B, \226\136\128 h : A, \226\136\128 t : List[A], MAP(f, CONS(h, t)) == CONS(f(h), MAP(f, t)))
      #|  (LAST : (List[A]) -> A)(CONS((h : A), (t : List[A]))) == (if t == NIL { h } else { LAST(t) })
      #|  (BUTLAST : (List[A]) -> List[A])(NIL) == NIL && BUTLAST(CONS((h : A), (t : List[A]))) == (if t == NIL { NIL } else { CONS(h, BUTLAST(t)) })
      #|  (REPLICATE : (Num, A) -> List[A])(0, (x : A)) == NIL && REPLICATE(SUC((n : Num)), x) == CONS(x, REPLICATE(n, x))
      #|  (NULL : (List[A]) -> Bool)(NIL) == true && NULL(CONS((h : A), (t : List[A]))) == false
      #|  (ALL : ((A) -> Bool, List[A]) -> Bool)((P : (A) -> Bool), NIL) == true && ALL(P, CONS((h : A), (t : List[A]))) == (P(h) && ALL(P, t))
      #|  (EX : ((A) -> Bool, List[A]) -> Bool)((P : (A) -> Bool), NIL) == false && EX(P, CONS((h : A), (t : List[A]))) == (P(h) || EX(P, t))
      #|  (ITLIST : ((A, B) -> B, List[A], B) -> B)((f : (A, B) -> B), NIL, (b : B)) == b && ITLIST(f, CONS((h : A), (t : List[A])), b) == f(h, ITLIST(f, t, b))
      #|  (MEM : (A, List[A]) -> Bool)((x : A), NIL) == false && MEM(x, CONS((h : A), (t : List[A]))) == (x == h || MEM(x, t))
      #|  (ALL2 : ((A, B) -> Bool, List[A], List[B]) -> Bool)((P : (A, B) -> Bool), NIL, (l2 : List[B])) == (l2 == NIL) && ALL2(P, CONS((h1 : A), (t1 : List[A])), l2) == (if l2 == NIL { false } else { P(h1, HD(l2)) && ALL2(P, t1, TL(l2)) })
      #|  ALL2((P : (A, B) -> Bool), NIL, NIL) == true && ALL2(P, CONS((h1 : A), (t1 : List[A])), NIL) == false && ALL2(P, NIL, CONS((h2 : B), (t2 : List[B]))) == false && ALL2(P, CONS(h1, t1), CONS(h2, t2)) == (P(h1, h2) && ALL2(P, t1, t2))
      #|  (MAP2 : ((A, B) -> C, List[A], List[B]) -> List[C])((f : (A, B) -> C), NIL, (l : List[B])) == NIL && MAP2(f, CONS((h1 : A), (t1 : List[A])), l) == CONS(f(h1, HD(l)), MAP2(f, t1, TL(l)))
      #|  MAP2((f : (A, B) -> C), NIL, NIL) == NIL && MAP2(f, CONS((h1 : A), (t1 : List[A])), CONS((h2 : B), (t2 : List[B]))) == CONS(f(h1, h2), MAP2(f, t1, t2))
      #|  (EL : (Num, List[A]) -> A)(0, (l : List[A])) == HD(l) && EL(SUC((n : Num)), l) == EL(n, TL(l))
      #|  (FILTER : ((A) -> Bool, List[A]) -> List[A])((P : (A) -> Bool), NIL) == NIL && FILTER(P, CONS((h : A), (t : List[A]))) == (if P(h) { CONS(h, FILTER(P, t)) } else { FILTER(P, t) })
      #|  (ASSOC : (A, List[(A, B)]) -> B)((a : A), CONS((h : (A, B)), (t : List[(A, B)]))) == (if FST(h) == a { SND(h) } else { ASSOC(a, t) })
      #|  (ITLIST2 : ((A, B, C) -> C, List[A], List[B], C) -> C)((f : (A, B, C) -> C), NIL, (l2 : List[B]), (b : C)) == b && ITLIST2(f, CONS((h1 : A), (t1 : List[A])), l2, b) == f(h1, HD(l2), ITLIST2(f, t1, TL(l2), b))
      #|  ITLIST2((f : (A, B, C) -> C), NIL, NIL, (b : C)) == b && ITLIST2(f, CONS((h1 : A), (t1 : List[A])), CONS((h2 : B), (t2 : List[B])), b) == f(h1, h2, ITLIST2(f, t1, t2, b))
      #|  (ZIP : (List[A], List[B]) -> List[(A, B)])(NIL, (l2 : List[B])) == NIL && ZIP(CONS((h1 : A), (t1 : List[A])), l2) == CONS((h1, HD(l2)), ZIP(t1, TL(l2)))
      #|  (ZIP : (List[A], List[B]) -> List[(A, B)])((NIL : List[A]), (NIL : List[B])) == (NIL : List[(A, B)]) && (ZIP : (List[A], List[B]) -> List[(A, B)])((CONS : (A, List[A]) -> List[A])((h1 : A), (t1 : List[A])), (CONS : (B, List[B]) -> List[B])((h2 : B), (t2 : List[B]))) == (CONS : ((A, B), List[(A, B)]) -> List[(A, B)])((h1, h2), (ZIP : (List[A], List[B]) -> List[(A, B)])(t1, t2))
      #|  (ALLPAIRS : ((A, B) -> Bool, List[A], List[B]) -> Bool)((f : (A, B) -> Bool), NIL, (l : List[B])) == true && ALLPAIRS(f, CONS((h : A), (t : List[A])), l) == (ALL(f(h), l) && ALLPAIRS(f, t, l))
      #|  (PAIRWISE : ((A, A) -> Bool, List[A]) -> Bool)((r : (A, A) -> Bool), NIL) == true && PAIRWISE(r, CONS((h : A), (t : List[A]))) == (ALL(r(h), t) && PAIRWISE(r, t))
      #|  (list_of_seq : ((Num) -> A, Num) -> List[A])((s : (Num) -> A), 0) == NIL && list_of_seq(s, SUC((n : Num))) == APPEND(list_of_seq(s, n), [s(n)])
      #|  \226\136\128 h : A, \226\136\128 t : List[A], !(CONS(h, t) == NIL)
      #|  LAST([(h : A)]) == h && LAST(CONS(h, CONS((k : A), (t : List[A])))) == LAST(CONS(k, t))
      #|  \226\136\128 l : List[A], APPEND(l, NIL) == l
      #|  \226\136\128 l : List[A], \226\136\128 m : List[A], \226\136\128 n : List[A], APPEND(l, APPEND(m, n)) == APPEND(APPEND(l, m), n)
      #|  \226\136\128 l : List[A], \226\136\128 m : List[A], REVERSE(APPEND(l, m)) == APPEND(REVERSE(m), REVERSE(l))
      #|  \226\136\128 l : List[A], REVERSE(REVERSE(l)) == l
      #|  \226\136\128 l : List[A], (REVERSE(l) == NIL) == (l == NIL)
      #|  \226\136\128 h1 : A, \226\136\128 h2 : A, \226\136\128 t1 : List[A], \226\136\128 t2 : List[A], (CONS(h1, t1) == CONS(h2, t2)) == (h1 == h2 && t1 == t2)
      #|  \226\136\128 l : List[A], l == NIL || (\226\136\131 h : A, \226\136\131 t : List[A], l == CONS(h, t))
      #|  (\226\136\128 n : Num, (P : (Num) -> Bool)(n)) == (P(0) && (\226\136\128 n : Num, P(SUC(n))))
      #|  \226\136\128 l1 : List[A], \226\136\128 l2 : List[A], (l1 == l2) == (LENGTH(l1) == LENGTH(l2) && (\226\136\128 n : Num, n < LENGTH(l2) \226\134\146 EL(n, l1) == EL(n, l2)))
      #|  \226\136\128 l : List[A], \226\136\128 m : List[A], LENGTH(APPEND(l, m)) == LENGTH(l) + LENGTH(m)
      #|  \226\136\128 f : (A) -> B, \226\136\128 l1 : List[A], \226\136\128 l2 : List[A], MAP(f, APPEND(l1, l2)) == APPEND(MAP(f, l1), MAP(f, l2))
      #|  \226\136\128 l : List[A], \226\136\128 f : (A) -> B, LENGTH(MAP(f, l)) == LENGTH(l)
      #|  \226\136\128 l : List[A], (LENGTH(l) == 0) == (l == NIL)
      #|  \226\136\128 l : List[A], \226\136\128 n : Num, (LENGTH(l) == SUC(n)) == (\226\136\131 h : A, \226\136\131 t : List[A], l == CONS(h, t) && LENGTH(t) == n)
      #|  \226\136\128 l : List[A], LENGTH(REVERSE(l)) == LENGTH(l)
      #|  \226\136\128 f : (A) -> B, \226\136\128 g : (B) -> C, \226\136\128 l : List[A], MAP(o(g, f), l) == MAP(g, MAP(f, l))
      #|  \226\136\128 f : (A) -> B, \226\136\128 g : (A) -> B, \226\136\128 l : List[A], ALL((x : A) => f(x) == g(x), l) \226\134\146 MAP(f, l) == MAP(g, l)
      #|  \226\136\128 P : (A) -> Bool, \226\136\128 Q : (A) -> Bool, \226\136\128 l : List[A], (\226\136\128 x : A, MEM(x, l) && P(x) \226\134\146 Q(x)) && ALL(P, l) \226\134\146 ALL(Q, l)
      #|  \226\136\128 P : (A) -> Bool, \226\136\128 l : List[A], !EX(P, l) == ALL((x : A) => !P(x), l)
      #|  \226\136\128 P : (A) -> Bool, \226\136\128 l : List[A], !ALL(P, l) == EX((x : A) => !P(x), l)
      #|  \226\136\128 P : (B) -> Bool, \226\136\128 f : (A) -> B, \226\136\128 l : List[A], ALL(P, MAP(f, l)) == ALL(o(P, f), l)
      #|  \226\136\128 l : List[A], ALL((R : (A) -> Bool), l) && (\226\136\128 x : A, R(x) \226\134\146 (P : (A) -> Bool)(x) == (Q : (A) -> Bool)(x)) \226\134\146 ALL(P, l) == ALL(Q, l)
      #|  \226\136\128 l : List[A], ALL((x : A) => true, l)
      #|  \226\136\128 f : (A) -> B, \226\136\128 l : List[A], \226\136\128 m : List[A], ALL2((x : A) => (y : A) => f(x) == f(y), l, m) \226\134\146 MAP(f, l) == MAP(f, m)
      #|  \226\136\128 P : (B, A) -> Bool, \226\136\128 f : (A) -> B, \226\136\128 l : List[A], ALL2(P, MAP(f, l), l) == ALL((a : A) => P(f(a), a), l)
      #|  \226\136\128 l : List[A], \226\136\128 f : (A) -> A, ALL((x : A) => f(x) == x, l) \226\134\146 MAP(f, l) == l
      #|  \226\136\128 l : List[A], \226\136\128 m : List[B], \226\136\128 P : (A) -> Bool, \226\136\128 Q : (A, B) -> Bool, ALL2((x : A) => (y : B) => P(x) && Q(x, y), l, m) == (ALL(P, l) && ALL2(Q, l, m))
      #|  \226\136\128 f : (A, B) -> B, \226\136\128 a : B, \226\136\128 l1 : List[A], \226\136\128 l2 : List[A], ITLIST(f, APPEND(l1, l2), a) == ITLIST(f, l1, ITLIST(f, l2, a))
      #|  \226\136\128 f : (A, B) -> B, \226\136\128 l : List[A], ITLIST(f, APPEND(l, [(a : A)]), (b : B)) == ITLIST(f, l, f(a, b))
      #|  \226\136\128 P : (A) -> Bool, \226\136\128 Q : (A) -> Bool, \226\136\128 l : List[A], ALL((x : A) => P(x) \226\134\146 Q(x), l) && ALL(P, l) \226\134\146 ALL(Q, l)
      #|  \226\136\128 l : List[A], (ALL((P : (A) -> Bool), l) && ALL((Q : (A) -> Bool), l)) == ALL((x : A) => P(x) && Q(x), l)
      #|  \226\136\128 P : (A) -> Bool, \226\136\128 Q : (A) -> Bool, \226\136\128 l : List[A], (\226\136\128 x : A, MEM(x, l) && P(x) \226\134\146 Q(x)) && EX(P, l) \226\134\146 EX(Q, l)
      #|  \226\136\128 P : (A) -> Bool, \226\136\128 l : List[A], (\226\136\128 x : A, MEM(x, l) \226\134\146 P(x)) == ALL(P, l)
      #|  \226\136\128 n : Num, \226\136\128 x : A, LENGTH(REPLICATE(n, x)) == n
      #|  \226\136\128 n : Num, \226\136\128 x : A, \226\136\128 y : A, MEM(x, REPLICATE(n, y)) == (x == y && !(n == 0))
      #|  \226\136\128 P : (B) -> Bool, \226\136\128 f : (A) -> B, \226\136\128 l : List[A], EX(P, MAP(f, l)) == EX(o(P, f), l)
      #|  \226\136\128 P : (A, B) -> Bool, \226\136\128 l : List[B], (\226\136\131 x : A, EX(P(x), l)) == EX((s : B) => \226\136\131 x : A, P(x, s), l)
      #|  \226\136\128 P : (A, B) -> Bool, \226\136\128 l : List[B], (\226\136\128 x : A, ALL(P(x), l)) == ALL((s : B) => \226\136\128 x : A, P(x, s), l)
      #|  \226\136\128 x : A, \226\136\128 l1 : List[A], \226\136\128 l2 : List[A], MEM(x, APPEND(l1, l2)) == (MEM(x, l1) || MEM(x, l2))
      #|  \226\136\128 f : (A) -> B, \226\136\128 y : B, \226\136\128 l : List[A], MEM(y, MAP(f, l)) == (\226\136\131 x : A, MEM(x, l) && y == f(x))
      #|  \226\136\128 P : (A) -> Bool, \226\136\128 l1 : List[A], \226\136\128 l2 : List[A], FILTER(P, APPEND(l1, l2)) == APPEND(FILTER(P, l1), FILTER(P, l2))
      #|  \226\136\128 P : (B) -> Bool, \226\136\128 f : (A) -> B, \226\136\128 l : List[A], FILTER(P, MAP(f, l)) == MAP(f, FILTER(o(P, f), l))
      #|  \226\136\128 P : (A) -> Bool, \226\136\128 l : List[A], \226\136\128 x : A, MEM(x, FILTER(P, l)) == (P(x) && MEM(x, l))
      #|  \226\136\128 P : (A) -> Bool, \226\136\128 l : List[A], LENGTH(FILTER(P, l)) <= LENGTH(l)
      #|  \226\136\128 P : (A) -> Bool, \226\136\128 l : List[A], (\226\136\131 x : A, P(x) && MEM(x, l)) == EX(P, l)
      #|  \226\136\128 l1 : List[A], \226\136\128 l2 : List[B], LENGTH(l1) == LENGTH(l2) \226\134\146 MAP(FST, ZIP(l1, l2)) == l1
      #|  \226\136\128 l1 : List[A], \226\136\128 l2 : List[B], LENGTH(l1) == LENGTH(l2) \226\134\146 MAP(SND, ZIP(l1, l2)) == l2
      #|  \226\136\128 l1 : List[A], \226\136\128 l2 : List[B], LENGTH(l1) == LENGTH(l2) \226\134\146 LENGTH(ZIP(l1, l2)) == LENGTH(l2)
      #|  \226\136\128 l : List[(A, B)], \226\136\128 x : A, MEM((x, ASSOC(x, l)), l) == MEM(x, MAP(FST, l))
      #|  \226\136\128 P : (A) -> Bool, \226\136\128 l1 : List[A], \226\136\128 l2 : List[A], ALL(P, APPEND(l1, l2)) == (ALL(P, l1) && ALL(P, l2))
      #|  \226\136\128 l : List[A], \226\136\128 n : Num, n < LENGTH(l) \226\134\146 MEM(EL(n, l), l)
      #|  (\226\136\131 i : Num, (P : (Num) -> Bool)(i)) == (P(0) || (\226\136\131 i : Num, P(SUC(i))))
      #|  \226\136\128 l : List[A], \226\136\128 x : A, MEM(x, l) == (\226\136\131 i : Num, i < LENGTH(l) && x == EL(i, l))
      #|  \226\136\128 P : (A) -> Bool, \226\136\128 l : List[A], (\226\136\128 i : Num, i < LENGTH(l) \226\134\146 P(EL(i, l))) == ALL(P, l)
      #|  \226\136\128 f : (A) -> B, \226\136\128 g : (C) -> D, \226\136\128 l : List[A], \226\136\128 m : List[C], ALL2((P : (B, D) -> Bool), MAP(f, l), MAP(g, m)) == ALL2((x : A) => (y : C) => P(f(x), g(y)), l, m)
      #|  \226\136\128 P : (A, B) -> Bool, \226\136\128 Q : (A, B) -> Bool, \226\136\128 l : List[A], \226\136\128 m : List[B], (ALL2(P, l, m) && ALL2(Q, l, m)) == ALL2((x : A) => (y : B) => P(x, y) && Q(x, y), l, m)
      #|  \226\136\128 P : (A, B) -> Bool, \226\136\128 l : List[A], \226\136\128 m : List[B], ALLPAIRS(P, l, m) == ALLPAIRS((x : B) => (y : A) => P(y, x), m, l)
      #|  \226\136\128 P : (A, B) -> Bool, \226\136\128 l : List[A], \226\136\128 m : List[B], (\226\136\128 x : A, \226\136\128 y : B, MEM(x, l) && MEM(y, m) \226\134\146 P(x, y)) == ALLPAIRS(P, l, m)
      #|  \226\136\128 P : (B, D) -> Bool, \226\136\128 f : (A) -> B, \226\136\128 g : (C) -> D, \226\136\128 l : List[A], \226\136\128 m : List[C], ALLPAIRS(P, MAP(f, l), MAP(g, m)) == ALLPAIRS((x : A) => (y : C) => P(f(x), g(y)), l, m)
      #|  \226\136\128 l : List[A], \226\136\128 m : List[B], \226\136\128 P : (A) -> Bool, \226\136\128 Q : (B) -> Bool, ALL(P, l) && ALL(Q, m) && (\226\136\128 p : A, \226\136\128 q : B, P(p) && Q(q) \226\134\146 (R : (A, B) -> Bool)(p, q) == (R' : (A, B) -> Bool)(p, q)) \226\134\146 ALLPAIRS(R, l, m) == ALLPAIRS(R', l, m)
      #|  \226\136\128 P : (A, A) -> Bool, \226\136\128 l : List[A], ALL2(P, l, l) == ALL((x : A) => P(x, x), l)
      #|  \226\136\128 l : List[A], \226\136\128 m : List[A], (APPEND(l, m) == NIL) == (l == NIL && m == NIL)
      #|  \226\136\128 l1 : List[A], \226\136\128 l2 : List[A], \226\136\128 l3 : List[A], (APPEND(l1, l2) == APPEND(l1, l3)) == (l2 == l3)
      #|  ((l : List[_]) == (l' : List[_])) == (REVERSE(l) == REVERSE(l'))
      #|  \226\136\128 l1 : List[A], \226\136\128 l2 : List[A], \226\136\128 l3 : List[A], (APPEND(l1, l3) == APPEND(l2, l3)) == (l1 == l2)
      #|  \226\136\128 f : (A, B) -> C, \226\136\128 l : List[A], \226\136\128 m : List[B], LENGTH(l) == LENGTH(m) \226\134\146 LENGTH(MAP2(f, l, m)) == LENGTH(m)
      #|  \226\136\128 f : (A, B) -> C, \226\136\128 l : List[A], \226\136\128 m : List[B], \226\136\128 k : Num, k < LENGTH(l) && k < LENGTH(m) \226\134\146 EL(k, MAP2(f, l, m)) == f(EL(k, l), EL(k, m))
      #|  \226\136\128 f : (A) -> B, \226\136\128 l : List[A], (MAP(f, l) == NIL) == (l == NIL)
      #|  [(y : A)]
      #|  [(x : A)]
      #|  (y : A)
      #|  (x : A)
      #|  \226\136\128 f : (A) -> B, (\226\136\128 l : List[A], \226\136\128 m : List[A], MAP(f, l) == MAP(f, m) \226\134\146 l == m) == (\226\136\128 x : A, \226\136\128 y : A, f(x) == f(y) \226\134\146 x == y)
      #|  [(y : B)]
      #|  (y : B)
      #|  \226\136\128 f : (A) -> B, (\226\136\128 m : List[B], \226\136\131 l : List[A], MAP(f, l) == m) == (\226\136\128 y : B, \226\136\131 x : A, f(x) == y)
      #|  \226\136\128 l : List[A], MAP((x : A) => x, l) == l
      #|  (MAP : ((A) -> A, List[A]) -> List[A])((I : (A) -> A)) == (I : (List[A]) -> List[A])
      #|  (BUTLAST : (List[A]) -> List[A])((NIL : List[A])) == (NIL : List[A]) && (\226\136\128 a : A, (BUTLAST : (List[A]) -> List[A])([a]) == (NIL : List[A])) && (\226\136\128 a : A, \226\136\128 h : A, \226\136\128 t : List[A], (BUTLAST : (List[A]) -> List[A])((CONS : (A, List[A]) -> List[A])(a, (CONS : (A, List[A]) -> List[A])(h, t))) == (CONS : (A, List[A]) -> List[A])(a, (BUTLAST : (List[A]) -> List[A])((CONS : (A, List[A]) -> List[A])(h, t))))
      #|  (if (p : Bool) { true } else { (q : Bool) }) == (!p \226\134\146 q)
      #|  \226\136\128 l : List[A], \226\136\128 m : List[A], BUTLAST(APPEND(l, m)) == (if m == NIL { BUTLAST(l) } else { APPEND(l, BUTLAST(m)) })
      #|  \226\136\128 l : List[A], !(l == NIL) \226\134\146 APPEND(BUTLAST(l), [LAST(l)]) == l
      #|  \226\136\128 p : List[A], \226\136\128 q : List[A], LAST(APPEND(p, q)) == (if q == NIL { LAST(p) } else { LAST(q) })
      #|  \226\136\128 l : List[A], !(l == NIL) \226\134\146 LENGTH(TL(l)) == LENGTH(l) - 1
      #|  \226\136\128 l : List[A], !(l == NIL) \226\134\146 LAST(REVERSE(l)) == HD(l)
      #|  \226\136\128 l : List[A], !(l == NIL) \226\134\146 HD(REVERSE(l)) == LAST(l)
      #|  \226\136\128 k : Num, \226\136\128 l : List[A], \226\136\128 m : List[A], EL(k, APPEND(l, m)) == (if k < LENGTH(l) { EL(k, l) } else { EL(k - LENGTH(l), m) })
      #|  \226\136\128 n : Num, EL(n, TL((l : List[A]))) == EL(n + 1, l)
      #|  \226\136\128 n : Num, \226\136\128 h : A, \226\136\128 t : List[A], EL(n, CONS(h, t)) == (if n == 0 { h } else { EL(n - 1, t) })
      #|  \226\136\128 l : List[A], !(l == NIL) \226\134\146 LAST(l) == EL(LENGTH(l) - 1, l)
      #|  \226\136\128 l : List[A], \226\136\128 m : List[A], HD(APPEND(l, m)) == (if l == NIL { HD(m) } else { HD(l) })
      #|  \226\136\128 l : List[A], !(l == NIL) \226\134\146 l == CONS(HD(l), TL(l))
      #|  \226\136\128 f : (A) -> B, \226\136\128 n : Num, \226\136\128 l : List[A], n < LENGTH(l) \226\134\146 EL(n, MAP(f, l)) == f(EL(n, l))
      #|  \226\136\128 f : (A) -> B, \226\136\128 l : List[A], REVERSE(MAP(f, l)) == MAP(f, REVERSE(l))
      #|  \226\136\128 P : (A) -> Bool, \226\136\128 Q : (A) -> Bool, \226\136\128 l : List[A], ALL(P, FILTER(Q, l)) == ALL((x : A) => Q(x) \226\134\146 P(x), l)
      #|  \226\136\128 h : A, \226\136\128 t : List[A], APPEND([h], t) == CONS(h, t)
      #|  (x : A) == (y : A)
      #|  (l : List[A])
      #|  (y : A)
      #|  (x : A)
      #|  ((p : Bool) == (q : Bool)) == ((p \226\134\146 q) && (q \226\134\146 p))
      #|  \226\136\128 x : A, \226\136\128 l : List[A], MEM(x, l) == (\226\136\131 l1 : List[A], \226\136\131 l2 : List[A], !MEM(x, l1) && l == APPEND(l1, CONS(x, l2)))
      #|  ((p : Bool) == (q : Bool)) == ((p \226\134\146 q) && (q \226\134\146 p))
      #|  \226\136\128 x : A, \226\136\128 l : List[A], MEM(x, l) == (\226\136\131 l1 : List[A], \226\136\131 l2 : List[A], l == APPEND(l1, CONS(x, l2)))
      #|  \226\136\128 R : (A, A) -> Bool, \226\136\128 l : List[A], \226\136\128 m : List[A], PAIRWISE(R, APPEND(l, m)) == (PAIRWISE(R, l) && PAIRWISE(R, m) && (\226\136\128 x : A, \226\136\128 y : A, MEM(x, l) && MEM(y, m) \226\134\146 R(x, y)))
      #|  \226\136\128 R : (B, B) -> Bool, \226\136\128 f : (A) -> B, \226\136\128 l : List[A], PAIRWISE(R, MAP(f, l)) == PAIRWISE((x : A) => (y : A) => R(f(x), f(y)), l)
      #|  \226\136\128 R : (A, A) -> Bool, \226\136\128 R' : (A, A) -> Bool, \226\136\128 l : List[A], PAIRWISE(R, l) && (\226\136\128 x : A, \226\136\128 y : A, MEM(x, l) && MEM(y, l) && R(x, y) \226\134\146 R'(x, y)) \226\134\146 PAIRWISE(R', l)
      #|  (((p : Bool) && (q : Bool) && (r : Bool) && (s : Bool)) == (p && r && s)) == (p && s \226\134\146 r \226\134\146 q)
      #|  \226\136\128 R : (A, A) -> Bool, \226\136\128 x : A, \226\136\128 y : A, \226\136\128 l : List[A], (\226\136\128 x : A, \226\136\128 y : A, \226\136\128 z : A, R(x, y) && R(y, z) \226\134\146 R(x, z)) \226\134\146 PAIRWISE(R, CONS(x, CONS(y, l))) == (R(x, y) && PAIRWISE(R, CONS(y, l)))
      #|  \226\136\128 s : (Num) -> A, \226\136\128 n : Num, LENGTH(list_of_seq(s, n)) == n
      #|  \226\136\128 s : (Num) -> A, \226\136\128 m : Num, \226\136\128 n : Num, m < n \226\134\146 EL(m, list_of_seq(s, n)) == s(m)
      #|  \226\136\128 s : (Num) -> A, \226\136\128 n : Num, (list_of_seq(s, n) == NIL) == (n == 0)
      #|  \226\136\128 l : List[A], list_of_seq((i : Num) => EL(i, l), LENGTH(l)) == l
      #|  \226\136\128 l : List[A], \226\136\128 n : Num, (LENGTH(l) == n) == (l == list_of_seq((i : Num) => EL(i, l), n))
      #|  \226\136\128 f : (Num) -> A, \226\136\128 g : (A) -> B, \226\136\128 n : Num, MAP(g, list_of_seq(f, n)) == list_of_seq(o(g, f), n)
      #|  (\226\136\128 f : (Num) -> A, list_of_seq(f, 0) == NIL) && (\226\136\128 f : (Num) -> A, \226\136\128 n : Num, list_of_seq(f, SUC(n)) == CONS(f(0), list_of_seq(o(f, SUC), n)))
      #|  (l : List[A])
      #|  (l : List[A])
      #|  (\226\136\128 x : A, (P : (A) -> Bool)(x) \226\134\146 (Q : (A) -> Bool)(x)) \226\134\146 ALL(P, (l : List[A])) \226\134\146 ALL(Q, l)
      #|  (l : List[A])
      #|  (l : List[A])
      #|  (l' : List[B])
      #|  (l' : List[B])
      #|  (\226\136\128 x : A, \226\136\128 y : B, (P : (A, B) -> Bool)(x, y) \226\134\146 (Q : (A, B) -> Bool)(x, y)) \226\134\146 ALL2(P, (l : List[A]), (l' : List[B])) \226\134\146 ALL2(Q, l, l')
      #|  (LENGTH : (List[A]) -> Num)((t : List[A])) == (LENGTH : (List[A]) -> Num)(t) + 0 && (LENGTH : (List[A]) -> Num)((NIL : List[A])) + (n : Num) == n && (LENGTH : (List[A]) -> Num)((CONS : (A, List[A]) -> List[A])((h : A), t)) + n == (LENGTH : (List[A]) -> Num)(t) + SUC(n)
      #|  EL(0, CONS((h : A), (t : List[A]))) == h && ((n : Num) == SUC((m : Num)) \226\134\146 EL(n, CONS(h, t)) == EL(m, t))
      #|  (l : List[A]) == APPEND(l, NIL) && APPEND(REVERSE(NIL), l) == l && APPEND(REVERSE(CONS((h : A), (t : List[A]))), l) == APPEND(REVERSE(t), CONS(h, l))
      #|  (l : List[A]) == APPEND(l, NIL) && APPEND(list_of_seq((f : (Num) -> A), 0), l) == l && ((n : Num) == SUC((m : Num)) \226\134\146 APPEND(list_of_seq(f, n), l) == APPEND(list_of_seq(f, m), CONS(f(m), l)))
      #|  :List[Char]
      #|  ASCII
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  false
      #|  true
      #|  (c7 : Bool)
      #|  (c6 : Bool)
      #|  (c5 : Bool)
      #|  (c4 : Bool)
      #|  (c3 : Bool)
      #|  (c2 : Bool)
      #|  (c1 : Bool)
      #|  (b7 : Bool)
      #|  (b6 : Bool)
      #|  (b5 : Bool)
      #|  (b4 : Bool)
      #|  (b3 : Bool)
      #|  (b2 : Bool)
      #|  (b1 : Bool)
      #|  (a6 : Bool)
      #|  (a5 : Bool)
      #|  (a4 : Bool)
      #|  (a3 : Bool)
      #|  (a2 : Bool)
      #|  (a1 : Bool)
      #|  (a0 : Bool)
      #|  !(ASCII(false, (b1 : Bool), (b2 : Bool), (b3 : Bool), (b4 : Bool), (b5 : Bool), (b6 : Bool), (b7 : Bool)) == ASCII(true, (c1 : Bool), (c2 : Bool), (c3 : Bool), (c4 : Bool), (c5 : Bool), (c6 : Bool), (c7 : Bool))) && !(ASCII((a0 : Bool), false, b2, b3, b4, b5, b6, b7) == ASCII(a0, true, c2, c3, c4, c5, c6, c7)) && !(ASCII(a0, (a1 : Bool), false, b3, b4, b5, b6, b7) == ASCII(a0, a1, true, c3, c4, c5, c6, c7)) && !(ASCII(a0, a1, (a2 : Bool), false, b4, b5, b6, b7) == ASCII(a0, a1, a2, true, c4, c5, c6, c7)) && !(ASCII(a0, a1, a2, (a3 : Bool), false, b5, b6, b7) == ASCII(a0, a1, a2, a3, true, c5, c6, c7)) && !(ASCII(a0, a1, a2, a3, (a4 : Bool), false, b6, b7) == ASCII(a0, a1, a2, a3, a4, true, c6, c7)) && !(ASCII(a0, a1, a2, a3, a4, (a5 : Bool), false, b7) == ASCII(a0, a1, a2, a3, a4, a5, true, c7)) && !(ASCII(a0, a1, a2, a3, a4, a5, (a6 : Bool), false) == ASCII(a0, a1, a2, a3, a4, a5, a6, true))
      #|  (xs : List[Char])
      #|  (x : Char)
      #|  (ys : List[Char])
      #|  (y : Char)
      #|  (NIL : List[Char])
      #|  (CONS((x : Char), (xs : List[Char])) == CONS(x, (ys : List[Char]))) == (xs == ys) && ((x == (y : Char)) == false \226\134\146 (CONS(x, xs) == CONS(y, ys)) == false)
      #|  (NIL == CONS((x : Char), (xs : List[Char]))) == false && (CONS(x, xs) == NIL) == false
      #|HD =  |- ((#=:fun('A,fun('A,bool)) (#HD:fun(list('A),'A) ((#CONS:fun('A,fun(list('A),list('A))) h:'A) t:list('A)))) h:'A)
      #|TL =  |- ((#=:fun(list('A),fun(list('A),bool)) (#TL:fun(list('A),list('A)) ((#CONS:fun('A,fun(list('A),list('A))) h:'A) t:list('A)))) t:list('A))
      #|APPEND =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#=:fun(list('A),fun(list('A),bool)) ((#APPEND:fun(list('A),fun(list('A),list('A))) #NIL:list('A)) l:list('A))) l:list('A))))) (#forall:fun(fun('A,bool),bool) (\h:'A. (#forall:fun(fun(list('A),bool),bool) (\t:list('A). (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#=:fun(list('A),fun(list('A),bool)) ((#APPEND:fun(list('A),fun(list('A),list('A))) ((#CONS:fun('A,fun(list('A),list('A))) h:'A) t:list('A))) l:list('A))) ((#CONS:fun('A,fun(list('A),list('A))) h:'A) ((#APPEND:fun(list('A),fun(list('A),list('A))) t:list('A)) l:list('A)))))))))))
      #|REVERSE =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(list('A),fun(list('A),bool)) (#REVERSE:fun(list('A),list('A)) #NIL:list('A))) #NIL:list('A))) ((#=:fun(list('A),fun(list('A),bool)) (#REVERSE:fun(list('A),list('A)) ((#CONS:fun('A,fun(list('A),list('A))) x:'A) l:list('A)))) ((#APPEND:fun(list('A),fun(list('A),list('A))) (#REVERSE:fun(list('A),list('A)) l:list('A))) ((#CONS:fun('A,fun(list('A),list('A))) x:'A) #NIL:list('A)))))
      #|LENGTH =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) (#LENGTH:fun(list('A),num) #NIL:list('A))) (#NUMERAL:fun(num,num) #_0:num))) (#forall:fun(fun('A,bool),bool) (\h:'A. (#forall:fun(fun(list('A),bool),bool) (\t:list('A). ((#=:fun(num,fun(num,bool)) (#LENGTH:fun(list('A),num) ((#CONS:fun('A,fun(list('A),list('A))) h:'A) t:list('A)))) (#SUC:fun(num,num) (#LENGTH:fun(list('A),num) t:list('A)))))))))
      #|MAP =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). ((#=:fun(list('B),fun(list('B),bool)) ((#MAP:fun(fun('A,'B),fun(list('A),list('B))) f:fun('A,'B)) #NIL:list('A))) #NIL:list('B))))) (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun('A,bool),bool) (\h:'A. (#forall:fun(fun(list('A),bool),bool) (\t:list('A). ((#=:fun(list('B),fun(list('B),bool)) ((#MAP:fun(fun('A,'B),fun(list('A),list('B))) f:fun('A,'B)) ((#CONS:fun('A,fun(list('A),list('A))) h:'A) t:list('A)))) ((#CONS:fun('B,fun(list('B),list('B))) (f:fun('A,'B) h:'A)) ((#MAP:fun(fun('A,'B),fun(list('A),list('B))) f:fun('A,'B)) t:list('A)))))))))))
      #|LAST =  |- ((#=:fun('A,fun('A,bool)) (#LAST:fun(list('A),'A) ((#CONS:fun('A,fun(list('A),list('A))) h:'A) t:list('A)))) (((#COND:fun(bool,fun('A,fun('A,'A))) ((#=:fun(list('A),fun(list('A),bool)) t:list('A)) #NIL:list('A))) h:'A) (#LAST:fun(list('A),'A) t:list('A))))
      #|BUTLAST =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(list('A),fun(list('A),bool)) (#BUTLAST:fun(list('A),list('A)) #NIL:list('A))) #NIL:list('A))) ((#=:fun(list('A),fun(list('A),bool)) (#BUTLAST:fun(list('A),list('A)) ((#CONS:fun('A,fun(list('A),list('A))) h:'A) t:list('A)))) (((#COND:fun(bool,fun(list('A),fun(list('A),list('A)))) ((#=:fun(list('A),fun(list('A),bool)) t:list('A)) #NIL:list('A))) #NIL:list('A)) ((#CONS:fun('A,fun(list('A),list('A))) h:'A) (#BUTLAST:fun(list('A),list('A)) t:list('A))))))
      #|REPLICATE =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(list('A),fun(list('A),bool)) ((#REPLICATE:fun(num,fun('A,list('A))) (#NUMERAL:fun(num,num) #_0:num)) x:'A)) #NIL:list('A))) ((#=:fun(list('A),fun(list('A),bool)) ((#REPLICATE:fun(num,fun('A,list('A))) (#SUC:fun(num,num) n:num)) x:'A)) ((#CONS:fun('A,fun(list('A),list('A))) x:'A) ((#REPLICATE:fun(num,fun('A,list('A))) n:num) x:'A))))
      #|NULL =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(bool,fun(bool,bool)) (#NULL:fun(list('A),bool) #NIL:list('A))) #T:bool)) ((#=:fun(bool,fun(bool,bool)) (#NULL:fun(list('A),bool) ((#CONS:fun('A,fun(list('A),list('A))) h:'A) t:list('A)))) #F:bool))
      #|ALL =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(bool,fun(bool,bool)) ((#ALL:fun(fun('A,bool),fun(list('A),bool)) P:fun('A,bool)) #NIL:list('A))) #T:bool)) ((#=:fun(bool,fun(bool,bool)) ((#ALL:fun(fun('A,bool),fun(list('A),bool)) P:fun('A,bool)) ((#CONS:fun('A,fun(list('A),list('A))) h:'A) t:list('A)))) ((#/\:fun(bool,fun(bool,bool)) (P:fun('A,bool) h:'A)) ((#ALL:fun(fun('A,bool),fun(list('A),bool)) P:fun('A,bool)) t:list('A)))))
      #|EX =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(bool,fun(bool,bool)) ((#EX:fun(fun('A,bool),fun(list('A),bool)) P:fun('A,bool)) #NIL:list('A))) #F:bool)) ((#=:fun(bool,fun(bool,bool)) ((#EX:fun(fun('A,bool),fun(list('A),bool)) P:fun('A,bool)) ((#CONS:fun('A,fun(list('A),list('A))) h:'A) t:list('A)))) ((#\/:fun(bool,fun(bool,bool)) (P:fun('A,bool) h:'A)) ((#EX:fun(fun('A,bool),fun(list('A),bool)) P:fun('A,bool)) t:list('A)))))
      #|ITLIST =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('B,fun('B,bool)) (((#ITLIST:fun(fun('A,fun('B,'B)),fun(list('A),fun('B,'B))) f:fun('A,fun('B,'B))) #NIL:list('A)) b:'B)) b:'B)) ((#=:fun('B,fun('B,bool)) (((#ITLIST:fun(fun('A,fun('B,'B)),fun(list('A),fun('B,'B))) f:fun('A,fun('B,'B))) ((#CONS:fun('A,fun(list('A),list('A))) h:'A) t:list('A))) b:'B)) ((f:fun('A,fun('B,'B)) h:'A) (((#ITLIST:fun(fun('A,fun('B,'B)),fun(list('A),fun('B,'B))) f:fun('A,fun('B,'B))) t:list('A)) b:'B))))
      #|MEM =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(bool,fun(bool,bool)) ((#MEM:fun('A,fun(list('A),bool)) x:'A) #NIL:list('A))) #F:bool)) ((#=:fun(bool,fun(bool,bool)) ((#MEM:fun('A,fun(list('A),bool)) x:'A) ((#CONS:fun('A,fun(list('A),list('A))) h:'A) t:list('A)))) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun('A,fun('A,bool)) x:'A) h:'A)) ((#MEM:fun('A,fun(list('A),bool)) x:'A) t:list('A)))))
      #|ALL2_DEF =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(bool,fun(bool,bool)) (((#ALL2:fun(fun('A,fun('B,bool)),fun(list('A),fun(list('B),bool))) P:fun('A,fun('B,bool))) #NIL:list('A)) l2:list('B))) ((#=:fun(list('B),fun(list('B),bool)) l2:list('B)) #NIL:list('B)))) ((#=:fun(bool,fun(bool,bool)) (((#ALL2:fun(fun('A,fun('B,bool)),fun(list('A),fun(list('B),bool))) P:fun('A,fun('B,bool))) ((#CONS:fun('A,fun(list('A),list('A))) h1:'A) t1:list('A))) l2:list('B))) (((#COND:fun(bool,fun(bool,fun(bool,bool))) ((#=:fun(list('B),fun(list('B),bool)) l2:list('B)) #NIL:list('B))) #F:bool) ((#/\:fun(bool,fun(bool,bool)) ((P:fun('A,fun('B,bool)) h1:'A) (#HD:fun(list('B),'B) l2:list('B)))) (((#ALL2:fun(fun('A,fun('B,bool)),fun(list('A),fun(list('B),bool))) P:fun('A,fun('B,bool))) t1:list('A)) (#TL:fun(list('B),list('B)) l2:list('B)))))))
      #|ALL2 =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(bool,fun(bool,bool)) (((#ALL2:fun(fun('A,fun('B,bool)),fun(list('A),fun(list('B),bool))) P:fun('A,fun('B,bool))) #NIL:list('A)) #NIL:list('B))) #T:bool)) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(bool,fun(bool,bool)) (((#ALL2:fun(fun('A,fun('B,bool)),fun(list('A),fun(list('B),bool))) P:fun('A,fun('B,bool))) ((#CONS:fun('A,fun(list('A),list('A))) h1:'A) t1:list('A))) #NIL:list('B))) #F:bool)) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(bool,fun(bool,bool)) (((#ALL2:fun(fun('A,fun('B,bool)),fun(list('A),fun(list('B),bool))) P:fun('A,fun('B,bool))) #NIL:list('A)) ((#CONS:fun('B,fun(list('B),list('B))) h2:'B) t2:list('B)))) #F:bool)) ((#=:fun(bool,fun(bool,bool)) (((#ALL2:fun(fun('A,fun('B,bool)),fun(list('A),fun(list('B),bool))) P:fun('A,fun('B,bool))) ((#CONS:fun('A,fun(list('A),list('A))) h1:'A) t1:list('A))) ((#CONS:fun('B,fun(list('B),list('B))) h2:'B) t2:list('B)))) ((#/\:fun(bool,fun(bool,bool)) ((P:fun('A,fun('B,bool)) h1:'A) h2:'B)) (((#ALL2:fun(fun('A,fun('B,bool)),fun(list('A),fun(list('B),bool))) P:fun('A,fun('B,bool))) t1:list('A)) t2:list('B)))))))
      #|MAP2_DEF =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(list('C),fun(list('C),bool)) (((#MAP2:fun(fun('A,fun('B,'C)),fun(list('A),fun(list('B),list('C)))) f:fun('A,fun('B,'C))) #NIL:list('A)) l:list('B))) #NIL:list('C))) ((#=:fun(list('C),fun(list('C),bool)) (((#MAP2:fun(fun('A,fun('B,'C)),fun(list('A),fun(list('B),list('C)))) f:fun('A,fun('B,'C))) ((#CONS:fun('A,fun(list('A),list('A))) h1:'A) t1:list('A))) l:list('B))) ((#CONS:fun('C,fun(list('C),list('C))) ((f:fun('A,fun('B,'C)) h1:'A) (#HD:fun(list('B),'B) l:list('B)))) (((#MAP2:fun(fun('A,fun('B,'C)),fun(list('A),fun(list('B),list('C)))) f:fun('A,fun('B,'C))) t1:list('A)) (#TL:fun(list('B),list('B)) l:list('B))))))
      #|MAP2 =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(list('C),fun(list('C),bool)) (((#MAP2:fun(fun('A,fun('B,'C)),fun(list('A),fun(list('B),list('C)))) f:fun('A,fun('B,'C))) #NIL:list('A)) #NIL:list('B))) #NIL:list('C))) ((#=:fun(list('C),fun(list('C),bool)) (((#MAP2:fun(fun('A,fun('B,'C)),fun(list('A),fun(list('B),list('C)))) f:fun('A,fun('B,'C))) ((#CONS:fun('A,fun(list('A),list('A))) h1:'A) t1:list('A))) ((#CONS:fun('B,fun(list('B),list('B))) h2:'B) t2:list('B)))) ((#CONS:fun('C,fun(list('C),list('C))) ((f:fun('A,fun('B,'C)) h1:'A) h2:'B)) (((#MAP2:fun(fun('A,fun('B,'C)),fun(list('A),fun(list('B),list('C)))) f:fun('A,fun('B,'C))) t1:list('A)) t2:list('B)))))
      #|EL =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('A,fun('A,bool)) ((#EL:fun(num,fun(list('A),'A)) (#NUMERAL:fun(num,num) #_0:num)) l:list('A))) (#HD:fun(list('A),'A) l:list('A)))) ((#=:fun('A,fun('A,bool)) ((#EL:fun(num,fun(list('A),'A)) (#SUC:fun(num,num) n:num)) l:list('A))) ((#EL:fun(num,fun(list('A),'A)) n:num) (#TL:fun(list('A),list('A)) l:list('A)))))
      #|FILTER =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(list('A),fun(list('A),bool)) ((#FILTER:fun(fun('A,bool),fun(list('A),list('A))) P:fun('A,bool)) #NIL:list('A))) #NIL:list('A))) ((#=:fun(list('A),fun(list('A),bool)) ((#FILTER:fun(fun('A,bool),fun(list('A),list('A))) P:fun('A,bool)) ((#CONS:fun('A,fun(list('A),list('A))) h:'A) t:list('A)))) (((#COND:fun(bool,fun(list('A),fun(list('A),list('A)))) (P:fun('A,bool) h:'A)) ((#CONS:fun('A,fun(list('A),list('A))) h:'A) ((#FILTER:fun(fun('A,bool),fun(list('A),list('A))) P:fun('A,bool)) t:list('A)))) ((#FILTER:fun(fun('A,bool),fun(list('A),list('A))) P:fun('A,bool)) t:list('A)))))
      #|ASSOC =  |- ((#=:fun('B,fun('B,bool)) ((#ASSOC:fun('A,fun(list(prod('A,'B)),'B)) a:'A) ((#CONS:fun(prod('A,'B),fun(list(prod('A,'B)),list(prod('A,'B)))) h:prod('A,'B)) t:list(prod('A,'B))))) (((#COND:fun(bool,fun('B,fun('B,'B))) ((#=:fun('A,fun('A,bool)) (#FST:fun(prod('A,'B),'A) h:prod('A,'B))) a:'A)) (#SND:fun(prod('A,'B),'B) h:prod('A,'B))) ((#ASSOC:fun('A,fun(list(prod('A,'B)),'B)) a:'A) t:list(prod('A,'B)))))
      #|ITLIST2_DEF =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('C,fun('C,bool)) ((((#ITLIST2:fun(fun('A,fun('B,fun('C,'C))),fun(list('A),fun(list('B),fun('C,'C)))) f:fun('A,fun('B,fun('C,'C)))) #NIL:list('A)) l2:list('B)) b:'C)) b:'C)) ((#=:fun('C,fun('C,bool)) ((((#ITLIST2:fun(fun('A,fun('B,fun('C,'C))),fun(list('A),fun(list('B),fun('C,'C)))) f:fun('A,fun('B,fun('C,'C)))) ((#CONS:fun('A,fun(list('A),list('A))) h1:'A) t1:list('A))) l2:list('B)) b:'C)) (((f:fun('A,fun('B,fun('C,'C))) h1:'A) (#HD:fun(list('B),'B) l2:list('B))) ((((#ITLIST2:fun(fun('A,fun('B,fun('C,'C))),fun(list('A),fun(list('B),fun('C,'C)))) f:fun('A,fun('B,fun('C,'C)))) t1:list('A)) (#TL:fun(list('B),list('B)) l2:list('B))) b:'C))))
      #|ITLIST2 =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('C,fun('C,bool)) ((((#ITLIST2:fun(fun('A,fun('B,fun('C,'C))),fun(list('A),fun(list('B),fun('C,'C)))) f:fun('A,fun('B,fun('C,'C)))) #NIL:list('A)) #NIL:list('B)) b:'C)) b:'C)) ((#=:fun('C,fun('C,bool)) ((((#ITLIST2:fun(fun('A,fun('B,fun('C,'C))),fun(list('A),fun(list('B),fun('C,'C)))) f:fun('A,fun('B,fun('C,'C)))) ((#CONS:fun('A,fun(list('A),list('A))) h1:'A) t1:list('A))) ((#CONS:fun('B,fun(list('B),list('B))) h2:'B) t2:list('B))) b:'C)) (((f:fun('A,fun('B,fun('C,'C))) h1:'A) h2:'B) ((((#ITLIST2:fun(fun('A,fun('B,fun('C,'C))),fun(list('A),fun(list('B),fun('C,'C)))) f:fun('A,fun('B,fun('C,'C)))) t1:list('A)) t2:list('B)) b:'C))))
      #|ZIP_DEF =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(list(prod('A,'B)),fun(list(prod('A,'B)),bool)) ((#ZIP:fun(list('A),fun(list('B),list(prod('A,'B)))) #NIL:list('A)) l2:list('B))) #NIL:list(prod('A,'B)))) ((#=:fun(list(prod('A,'B)),fun(list(prod('A,'B)),bool)) ((#ZIP:fun(list('A),fun(list('B),list(prod('A,'B)))) ((#CONS:fun('A,fun(list('A),list('A))) h1:'A) t1:list('A))) l2:list('B))) ((#CONS:fun(prod('A,'B),fun(list(prod('A,'B)),list(prod('A,'B)))) ((#,:fun('A,fun('B,prod('A,'B))) h1:'A) (#HD:fun(list('B),'B) l2:list('B)))) ((#ZIP:fun(list('A),fun(list('B),list(prod('A,'B)))) t1:list('A)) (#TL:fun(list('B),list('B)) l2:list('B))))))
      #|ZIP =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(list(prod('A,'B)),fun(list(prod('A,'B)),bool)) ((#ZIP:fun(list('A),fun(list('B),list(prod('A,'B)))) #NIL:list('A)) #NIL:list('B))) #NIL:list(prod('A,'B)))) ((#=:fun(list(prod('A,'B)),fun(list(prod('A,'B)),bool)) ((#ZIP:fun(list('A),fun(list('B),list(prod('A,'B)))) ((#CONS:fun('A,fun(list('A),list('A))) h1:'A) t1:list('A))) ((#CONS:fun('B,fun(list('B),list('B))) h2:'B) t2:list('B)))) ((#CONS:fun(prod('A,'B),fun(list(prod('A,'B)),list(prod('A,'B)))) ((#,:fun('A,fun('B,prod('A,'B))) h1:'A) h2:'B)) ((#ZIP:fun(list('A),fun(list('B),list(prod('A,'B)))) t1:list('A)) t2:list('B)))))
      #|ALLPAIRS =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(bool,fun(bool,bool)) (((#ALLPAIRS:fun(fun('A,fun('B,bool)),fun(list('A),fun(list('B),bool))) f:fun('A,fun('B,bool))) #NIL:list('A)) l:list('B))) #T:bool)) ((#=:fun(bool,fun(bool,bool)) (((#ALLPAIRS:fun(fun('A,fun('B,bool)),fun(list('A),fun(list('B),bool))) f:fun('A,fun('B,bool))) ((#CONS:fun('A,fun(list('A),list('A))) h:'A) t:list('A))) l:list('B))) ((#/\:fun(bool,fun(bool,bool)) ((#ALL:fun(fun('B,bool),fun(list('B),bool)) (f:fun('A,fun('B,bool)) h:'A)) l:list('B))) (((#ALLPAIRS:fun(fun('A,fun('B,bool)),fun(list('A),fun(list('B),bool))) f:fun('A,fun('B,bool))) t:list('A)) l:list('B)))))
      #|PAIRWISE =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(bool,fun(bool,bool)) ((#PAIRWISE:fun(fun('A,fun('A,bool)),fun(list('A),bool)) r:fun('A,fun('A,bool))) #NIL:list('A))) #T:bool)) ((#=:fun(bool,fun(bool,bool)) ((#PAIRWISE:fun(fun('A,fun('A,bool)),fun(list('A),bool)) r:fun('A,fun('A,bool))) ((#CONS:fun('A,fun(list('A),list('A))) h:'A) t:list('A)))) ((#/\:fun(bool,fun(bool,bool)) ((#ALL:fun(fun('A,bool),fun(list('A),bool)) (r:fun('A,fun('A,bool)) h:'A)) t:list('A))) ((#PAIRWISE:fun(fun('A,fun('A,bool)),fun(list('A),bool)) r:fun('A,fun('A,bool))) t:list('A)))))
      #|list_of_seq =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(list('A),fun(list('A),bool)) ((#list_of_seq:fun(fun(num,'A),fun(num,list('A))) s:fun(num,'A)) (#NUMERAL:fun(num,num) #_0:num))) #NIL:list('A))) ((#=:fun(list('A),fun(list('A),bool)) ((#list_of_seq:fun(fun(num,'A),fun(num,list('A))) s:fun(num,'A)) (#SUC:fun(num,num) n:num))) ((#APPEND:fun(list('A),fun(list('A),list('A))) ((#list_of_seq:fun(fun(num,'A),fun(num,list('A))) s:fun(num,'A)) n:num)) ((#CONS:fun('A,fun(list('A),list('A))) (s:fun(num,'A) n:num)) #NIL:list('A)))))
      #|NOT_CONS_NIL =  |- (#forall:fun(fun('A,bool),bool) (\h:'A. (#forall:fun(fun(list('A),bool),bool) (\t:list('A). (#~:fun(bool,bool) ((#=:fun(list('A),fun(list('A),bool)) ((#CONS:fun('A,fun(list('A),list('A))) h:'A) t:list('A))) #NIL:list('A)))))))
      #|LAST_CLAUSES =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('A,fun('A,bool)) (#LAST:fun(list('A),'A) ((#CONS:fun('A,fun(list('A),list('A))) h:'A) #NIL:list('A)))) h:'A)) ((#=:fun('A,fun('A,bool)) (#LAST:fun(list('A),'A) ((#CONS:fun('A,fun(list('A),list('A))) h:'A) ((#CONS:fun('A,fun(list('A),list('A))) k:'A) t:list('A))))) (#LAST:fun(list('A),'A) ((#CONS:fun('A,fun(list('A),list('A))) k:'A) t:list('A)))))
      #|APPEND_NIL =  |- (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#=:fun(list('A),fun(list('A),bool)) ((#APPEND:fun(list('A),fun(list('A),list('A))) l:list('A)) #NIL:list('A))) l:list('A))))
      #|APPEND_ASSOC =  |- (#forall:fun(fun(list('A),bool),bool) (\l:list('A). (#forall:fun(fun(list('A),bool),bool) (\m:list('A). (#forall:fun(fun(list('A),bool),bool) (\n:list('A). ((#=:fun(list('A),fun(list('A),bool)) ((#APPEND:fun(list('A),fun(list('A),list('A))) l:list('A)) ((#APPEND:fun(list('A),fun(list('A),list('A))) m:list('A)) n:list('A)))) ((#APPEND:fun(list('A),fun(list('A),list('A))) ((#APPEND:fun(list('A),fun(list('A),list('A))) l:list('A)) m:list('A))) n:list('A)))))))))
      #|REVERSE_APPEND =  |- (#forall:fun(fun(list('A),bool),bool) (\l:list('A). (#forall:fun(fun(list('A),bool),bool) (\m:list('A). ((#=:fun(list('A),fun(list('A),bool)) (#REVERSE:fun(list('A),list('A)) ((#APPEND:fun(list('A),fun(list('A),list('A))) l:list('A)) m:list('A)))) ((#APPEND:fun(list('A),fun(list('A),list('A))) (#REVERSE:fun(list('A),list('A)) m:list('A))) (#REVERSE:fun(list('A),list('A)) l:list('A))))))))
      #|REVERSE_REVERSE =  |- (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#=:fun(list('A),fun(list('A),bool)) (#REVERSE:fun(list('A),list('A)) (#REVERSE:fun(list('A),list('A)) l:list('A)))) l:list('A))))
      #|REVERSE_EQ_EMPTY =  |- (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#=:fun(bool,fun(bool,bool)) ((#=:fun(list('A),fun(list('A),bool)) (#REVERSE:fun(list('A),list('A)) l:list('A))) #NIL:list('A))) ((#=:fun(list('A),fun(list('A),bool)) l:list('A)) #NIL:list('A)))))
      #|CONS_11 =  |- (#forall:fun(fun('A,bool),bool) (\h1:'A. (#forall:fun(fun('A,bool),bool) (\h2:'A. (#forall:fun(fun(list('A),bool),bool) (\t1:list('A). (#forall:fun(fun(list('A),bool),bool) (\t2:list('A). ((#=:fun(bool,fun(bool,bool)) ((#=:fun(list('A),fun(list('A),bool)) ((#CONS:fun('A,fun(list('A),list('A))) h1:'A) t1:list('A))) ((#CONS:fun('A,fun(list('A),list('A))) h2:'A) t2:list('A)))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('A,fun('A,bool)) h1:'A) h2:'A)) ((#=:fun(list('A),fun(list('A),bool)) t1:list('A)) t2:list('A))))))))))))
      #|list_CASES =  |- (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(list('A),fun(list('A),bool)) l:list('A)) #NIL:list('A))) (#?:fun(fun('A,bool),bool) (\h:'A. (#?:fun(fun(list('A),bool),bool) (\t:list('A). ((#=:fun(list('A),fun(list('A),bool)) l:list('A)) ((#CONS:fun('A,fun(list('A),list('A))) h:'A) t:list('A))))))))))
      #|LIST_EQ =  |- (#forall:fun(fun(list('A),bool),bool) (\l1:list('A). (#forall:fun(fun(list('A),bool),bool) (\l2:list('A). ((#=:fun(bool,fun(bool,bool)) ((#=:fun(list('A),fun(list('A),bool)) l1:list('A)) l2:list('A))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) (#LENGTH:fun(list('A),num) l1:list('A))) (#LENGTH:fun(list('A),num) l2:list('A)))) (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) n:num) (#LENGTH:fun(list('A),num) l2:list('A)))) ((#=:fun('A,fun('A,bool)) ((#EL:fun(num,fun(list('A),'A)) n:num) l1:list('A))) ((#EL:fun(num,fun(list('A),'A)) n:num) l2:list('A))))))))))))
      #|LENGTH_APPEND =  |- (#forall:fun(fun(list('A),bool),bool) (\l:list('A). (#forall:fun(fun(list('A),bool),bool) (\m:list('A). ((#=:fun(num,fun(num,bool)) (#LENGTH:fun(list('A),num) ((#APPEND:fun(list('A),fun(list('A),list('A))) l:list('A)) m:list('A)))) ((#+:fun(num,fun(num,num)) (#LENGTH:fun(list('A),num) l:list('A))) (#LENGTH:fun(list('A),num) m:list('A))))))))
      #|MAP_APPEND =  |- (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun(list('A),bool),bool) (\l1:list('A). (#forall:fun(fun(list('A),bool),bool) (\l2:list('A). ((#=:fun(list('B),fun(list('B),bool)) ((#MAP:fun(fun('A,'B),fun(list('A),list('B))) f:fun('A,'B)) ((#APPEND:fun(list('A),fun(list('A),list('A))) l1:list('A)) l2:list('A)))) ((#APPEND:fun(list('B),fun(list('B),list('B))) ((#MAP:fun(fun('A,'B),fun(list('A),list('B))) f:fun('A,'B)) l1:list('A))) ((#MAP:fun(fun('A,'B),fun(list('A),list('B))) f:fun('A,'B)) l2:list('A))))))))))
      #|LENGTH_MAP =  |- (#forall:fun(fun(list('A),bool),bool) (\l:list('A). (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). ((#=:fun(num,fun(num,bool)) (#LENGTH:fun(list('B),num) ((#MAP:fun(fun('A,'B),fun(list('A),list('B))) f:fun('A,'B)) l:list('A)))) (#LENGTH:fun(list('A),num) l:list('A)))))))
      #|LENGTH_EQ_NIL =  |- (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#=:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) (#LENGTH:fun(list('A),num) l:list('A))) (#NUMERAL:fun(num,num) #_0:num))) ((#=:fun(list('A),fun(list('A),bool)) l:list('A)) #NIL:list('A)))))
      #|LENGTH_EQ_CONS =  |- (#forall:fun(fun(list('A),bool),bool) (\l:list('A). (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) (#LENGTH:fun(list('A),num) l:list('A))) (#SUC:fun(num,num) n:num))) (#?:fun(fun('A,bool),bool) (\h:'A. (#?:fun(fun(list('A),bool),bool) (\t:list('A). ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(list('A),fun(list('A),bool)) l:list('A)) ((#CONS:fun('A,fun(list('A),list('A))) h:'A) t:list('A)))) ((#=:fun(num,fun(num,bool)) (#LENGTH:fun(list('A),num) t:list('A))) n:num)))))))))))
      #|LENGTH_REVERSE =  |- (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#=:fun(num,fun(num,bool)) (#LENGTH:fun(list('A),num) (#REVERSE:fun(list('A),list('A)) l:list('A)))) (#LENGTH:fun(list('A),num) l:list('A)))))
      #|MAP_o =  |- (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun(fun('B,'C),bool),bool) (\g:fun('B,'C). (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#=:fun(list('C),fun(list('C),bool)) ((#MAP:fun(fun('A,'C),fun(list('A),list('C))) ((#o:fun(fun('B,'C),fun(fun('A,'B),fun('A,'C))) g:fun('B,'C)) f:fun('A,'B))) l:list('A))) ((#MAP:fun(fun('B,'C),fun(list('B),list('C))) g:fun('B,'C)) ((#MAP:fun(fun('A,'B),fun(list('A),list('B))) f:fun('A,'B)) l:list('A))))))))))
      #|MAP_EQ =  |- (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun(fun('A,'B),bool),bool) (\g:fun('A,'B). (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#==>:fun(bool,fun(bool,bool)) ((#ALL:fun(fun('A,bool),fun(list('A),bool)) (\x:'A. ((#=:fun('B,fun('B,bool)) (f:fun('A,'B) x:'A)) (g:fun('A,'B) x:'A)))) l:list('A))) ((#=:fun(list('B),fun(list('B),bool)) ((#MAP:fun(fun('A,'B),fun(list('A),list('B))) f:fun('A,'B)) l:list('A))) ((#MAP:fun(fun('A,'B),fun(list('A),list('B))) g:fun('A,'B)) l:list('A))))))))))
      #|ALL_IMP =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\P:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\Q:fun('A,bool). (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#MEM:fun('A,fun(list('A),bool)) x:'A) l:list('A))) (P:fun('A,bool) x:'A))) (Q:fun('A,bool) x:'A))))) ((#ALL:fun(fun('A,bool),fun(list('A),bool)) P:fun('A,bool)) l:list('A)))) ((#ALL:fun(fun('A,bool),fun(list('A),bool)) Q:fun('A,bool)) l:list('A)))))))))
      #|NOT_EX =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\P:fun('A,bool). (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#=:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#EX:fun(fun('A,bool),fun(list('A),bool)) P:fun('A,bool)) l:list('A)))) ((#ALL:fun(fun('A,bool),fun(list('A),bool)) (\x:'A. (#~:fun(bool,bool) (P:fun('A,bool) x:'A)))) l:list('A)))))))
      #|NOT_ALL =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\P:fun('A,bool). (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#=:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#ALL:fun(fun('A,bool),fun(list('A),bool)) P:fun('A,bool)) l:list('A)))) ((#EX:fun(fun('A,bool),fun(list('A),bool)) (\x:'A. (#~:fun(bool,bool) (P:fun('A,bool) x:'A)))) l:list('A)))))))
      #|ALL_MAP =  |- (#forall:fun(fun(fun('B,bool),bool),bool) (\P:fun('B,bool). (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#=:fun(bool,fun(bool,bool)) ((#ALL:fun(fun('B,bool),fun(list('B),bool)) P:fun('B,bool)) ((#MAP:fun(fun('A,'B),fun(list('A),list('B))) f:fun('A,'B)) l:list('A)))) ((#ALL:fun(fun('A,bool),fun(list('A),bool)) ((#o:fun(fun('B,bool),fun(fun('A,'B),fun('A,bool))) P:fun('B,bool)) f:fun('A,'B))) l:list('A)))))))))
      #|ALL_EQ =  |- (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#ALL:fun(fun('A,bool),fun(list('A),bool)) R:fun('A,bool)) l:list('A))) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) (R:fun('A,bool) x:'A)) ((#=:fun(bool,fun(bool,bool)) (P:fun('A,bool) x:'A)) (Q:fun('A,bool) x:'A))))))) ((#=:fun(bool,fun(bool,bool)) ((#ALL:fun(fun('A,bool),fun(list('A),bool)) P:fun('A,bool)) l:list('A))) ((#ALL:fun(fun('A,bool),fun(list('A),bool)) Q:fun('A,bool)) l:list('A))))))
      #|ALL_T =  |- (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#ALL:fun(fun('A,bool),fun(list('A),bool)) (\x:'A. #T:bool)) l:list('A))))
      #|MAP_EQ_ALL2 =  |- (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun(list('A),bool),bool) (\l:list('A). (#forall:fun(fun(list('A),bool),bool) (\m:list('A). ((#==>:fun(bool,fun(bool,bool)) (((#ALL2:fun(fun('A,fun('A,bool)),fun(list('A),fun(list('A),bool))) (\x:'A. (\y:'A. ((#=:fun('B,fun('B,bool)) (f:fun('A,'B) x:'A)) (f:fun('A,'B) y:'A))))) l:list('A)) m:list('A))) ((#=:fun(list('B),fun(list('B),bool)) ((#MAP:fun(fun('A,'B),fun(list('A),list('B))) f:fun('A,'B)) l:list('A))) ((#MAP:fun(fun('A,'B),fun(list('A),list('B))) f:fun('A,'B)) m:list('A))))))))))
      #|ALL2_MAP =  |- (#forall:fun(fun(fun('B,fun('A,bool)),bool),bool) (\P:fun('B,fun('A,bool)). (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#=:fun(bool,fun(bool,bool)) (((#ALL2:fun(fun('B,fun('A,bool)),fun(list('B),fun(list('A),bool))) P:fun('B,fun('A,bool))) ((#MAP:fun(fun('A,'B),fun(list('A),list('B))) f:fun('A,'B)) l:list('A))) l:list('A))) ((#ALL:fun(fun('A,bool),fun(list('A),bool)) (\a:'A. ((P:fun('B,fun('A,bool)) (f:fun('A,'B) a:'A)) a:'A))) l:list('A)))))))))
      #|MAP_EQ_DEGEN =  |- (#forall:fun(fun(list('A),bool),bool) (\l:list('A). (#forall:fun(fun(fun('A,'A),bool),bool) (\f:fun('A,'A). ((#==>:fun(bool,fun(bool,bool)) ((#ALL:fun(fun('A,bool),fun(list('A),bool)) (\x:'A. ((#=:fun('A,fun('A,bool)) (f:fun('A,'A) x:'A)) x:'A))) l:list('A))) ((#=:fun(list('A),fun(list('A),bool)) ((#MAP:fun(fun('A,'A),fun(list('A),list('A))) f:fun('A,'A)) l:list('A))) l:list('A)))))))
      #|ALL2_AND_RIGHT =  |- (#forall:fun(fun(list('A),bool),bool) (\l:list('A). (#forall:fun(fun(list('B),bool),bool) (\m:list('B). (#forall:fun(fun(fun('A,bool),bool),bool) (\P:fun('A,bool). (#forall:fun(fun(fun('A,fun('B,bool)),bool),bool) (\Q:fun('A,fun('B,bool)). ((#=:fun(bool,fun(bool,bool)) (((#ALL2:fun(fun('A,fun('B,bool)),fun(list('A),fun(list('B),bool))) (\x:'A. (\y:'B. ((#/\:fun(bool,fun(bool,bool)) (P:fun('A,bool) x:'A)) ((Q:fun('A,fun('B,bool)) x:'A) y:'B))))) l:list('A)) m:list('B))) ((#/\:fun(bool,fun(bool,bool)) ((#ALL:fun(fun('A,bool),fun(list('A),bool)) P:fun('A,bool)) l:list('A))) (((#ALL2:fun(fun('A,fun('B,bool)),fun(list('A),fun(list('B),bool))) Q:fun('A,fun('B,bool))) l:list('A)) m:list('B))))))))))))
      #|ITLIST_APPEND =  |- (#forall:fun(fun(fun('A,fun('B,'B)),bool),bool) (\f:fun('A,fun('B,'B)). (#forall:fun(fun('B,bool),bool) (\a:'B. (#forall:fun(fun(list('A),bool),bool) (\l1:list('A). (#forall:fun(fun(list('A),bool),bool) (\l2:list('A). ((#=:fun('B,fun('B,bool)) (((#ITLIST:fun(fun('A,fun('B,'B)),fun(list('A),fun('B,'B))) f:fun('A,fun('B,'B))) ((#APPEND:fun(list('A),fun(list('A),list('A))) l1:list('A)) l2:list('A))) a:'B)) (((#ITLIST:fun(fun('A,fun('B,'B)),fun(list('A),fun('B,'B))) f:fun('A,fun('B,'B))) l1:list('A)) (((#ITLIST:fun(fun('A,fun('B,'B)),fun(list('A),fun('B,'B))) f:fun('A,fun('B,'B))) l2:list('A)) a:'B)))))))))))
      #|ITLIST_EXTRA =  |- (#forall:fun(fun(fun('A,fun('B,'B)),bool),bool) (\f:fun('A,fun('B,'B)). (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#=:fun('B,fun('B,bool)) (((#ITLIST:fun(fun('A,fun('B,'B)),fun(list('A),fun('B,'B))) f:fun('A,fun('B,'B))) ((#APPEND:fun(list('A),fun(list('A),list('A))) l:list('A)) ((#CONS:fun('A,fun(list('A),list('A))) a:'A) #NIL:list('A)))) b:'B)) (((#ITLIST:fun(fun('A,fun('B,'B)),fun(list('A),fun('B,'B))) f:fun('A,fun('B,'B))) l:list('A)) ((f:fun('A,fun('B,'B)) a:'A) b:'B)))))))
      #|ALL_MP =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\P:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\Q:fun('A,bool). (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#ALL:fun(fun('A,bool),fun(list('A),bool)) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) (P:fun('A,bool) x:'A)) (Q:fun('A,bool) x:'A)))) l:list('A))) ((#ALL:fun(fun('A,bool),fun(list('A),bool)) P:fun('A,bool)) l:list('A)))) ((#ALL:fun(fun('A,bool),fun(list('A),bool)) Q:fun('A,bool)) l:list('A)))))))))
      #|AND_ALL =  |- (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#=:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#ALL:fun(fun('A,bool),fun(list('A),bool)) P:fun('A,bool)) l:list('A))) ((#ALL:fun(fun('A,bool),fun(list('A),bool)) Q:fun('A,bool)) l:list('A)))) ((#ALL:fun(fun('A,bool),fun(list('A),bool)) (\x:'A. ((#/\:fun(bool,fun(bool,bool)) (P:fun('A,bool) x:'A)) (Q:fun('A,bool) x:'A)))) l:list('A)))))
      #|EX_IMP =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\P:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\Q:fun('A,bool). (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#MEM:fun('A,fun(list('A),bool)) x:'A) l:list('A))) (P:fun('A,bool) x:'A))) (Q:fun('A,bool) x:'A))))) ((#EX:fun(fun('A,bool),fun(list('A),bool)) P:fun('A,bool)) l:list('A)))) ((#EX:fun(fun('A,bool),fun(list('A),bool)) Q:fun('A,bool)) l:list('A)))))))))
      #|ALL_MEM =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\P:fun('A,bool). (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#=:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#MEM:fun('A,fun(list('A),bool)) x:'A) l:list('A))) (P:fun('A,bool) x:'A))))) ((#ALL:fun(fun('A,bool),fun(list('A),bool)) P:fun('A,bool)) l:list('A)))))))
      #|LENGTH_REPLICATE =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun('A,bool),bool) (\x:'A. ((#=:fun(num,fun(num,bool)) (#LENGTH:fun(list('A),num) ((#REPLICATE:fun(num,fun('A,list('A))) n:num) x:'A))) n:num)))))
      #|MEM_REPLICATE =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('A,bool),bool) (\y:'A. ((#=:fun(bool,fun(bool,bool)) ((#MEM:fun('A,fun(list('A),bool)) x:'A) ((#REPLICATE:fun(num,fun('A,list('A))) n:num) y:'A))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('A,fun('A,bool)) x:'A) y:'A)) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) #_0:num)))))))))))
      #|EX_MAP =  |- (#forall:fun(fun(fun('B,bool),bool),bool) (\P:fun('B,bool). (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#=:fun(bool,fun(bool,bool)) ((#EX:fun(fun('B,bool),fun(list('B),bool)) P:fun('B,bool)) ((#MAP:fun(fun('A,'B),fun(list('A),list('B))) f:fun('A,'B)) l:list('A)))) ((#EX:fun(fun('A,bool),fun(list('A),bool)) ((#o:fun(fun('B,bool),fun(fun('A,'B),fun('A,bool))) P:fun('B,bool)) f:fun('A,'B))) l:list('A)))))))))
      #|EXISTS_EX =  |- (#forall:fun(fun(fun('A,fun('B,bool)),bool),bool) (\P:fun('A,fun('B,bool)). (#forall:fun(fun(list('B),bool),bool) (\l:list('B). ((#=:fun(bool,fun(bool,bool)) (#?:fun(fun('A,bool),bool) (\x:'A. ((#EX:fun(fun('B,bool),fun(list('B),bool)) (P:fun('A,fun('B,bool)) x:'A)) l:list('B))))) ((#EX:fun(fun('B,bool),fun(list('B),bool)) (\s:'B. (#?:fun(fun('A,bool),bool) (\x:'A. ((P:fun('A,fun('B,bool)) x:'A) s:'B))))) l:list('B)))))))
      #|FORALL_ALL =  |- (#forall:fun(fun(fun('A,fun('B,bool)),bool),bool) (\P:fun('A,fun('B,bool)). (#forall:fun(fun(list('B),bool),bool) (\l:list('B). ((#=:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#ALL:fun(fun('B,bool),fun(list('B),bool)) (P:fun('A,fun('B,bool)) x:'A)) l:list('B))))) ((#ALL:fun(fun('B,bool),fun(list('B),bool)) (\s:'B. (#forall:fun(fun('A,bool),bool) (\x:'A. ((P:fun('A,fun('B,bool)) x:'A) s:'B))))) l:list('B)))))))
      #|MEM_APPEND =  |- (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun(list('A),bool),bool) (\l1:list('A). (#forall:fun(fun(list('A),bool),bool) (\l2:list('A). ((#=:fun(bool,fun(bool,bool)) ((#MEM:fun('A,fun(list('A),bool)) x:'A) ((#APPEND:fun(list('A),fun(list('A),list('A))) l1:list('A)) l2:list('A)))) ((#\/:fun(bool,fun(bool,bool)) ((#MEM:fun('A,fun(list('A),bool)) x:'A) l1:list('A))) ((#MEM:fun('A,fun(list('A),bool)) x:'A) l2:list('A))))))))))
      #|MEM_MAP =  |- (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun('B,bool),bool) (\y:'B. (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#=:fun(bool,fun(bool,bool)) ((#MEM:fun('B,fun(list('B),bool)) y:'B) ((#MAP:fun(fun('A,'B),fun(list('A),list('B))) f:fun('A,'B)) l:list('A)))) (#?:fun(fun('A,bool),bool) (\x:'A. ((#/\:fun(bool,fun(bool,bool)) ((#MEM:fun('A,fun(list('A),bool)) x:'A) l:list('A))) ((#=:fun('B,fun('B,bool)) y:'B) (f:fun('A,'B) x:'A))))))))))))
      #|FILTER_APPEND =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\P:fun('A,bool). (#forall:fun(fun(list('A),bool),bool) (\l1:list('A). (#forall:fun(fun(list('A),bool),bool) (\l2:list('A). ((#=:fun(list('A),fun(list('A),bool)) ((#FILTER:fun(fun('A,bool),fun(list('A),list('A))) P:fun('A,bool)) ((#APPEND:fun(list('A),fun(list('A),list('A))) l1:list('A)) l2:list('A)))) ((#APPEND:fun(list('A),fun(list('A),list('A))) ((#FILTER:fun(fun('A,bool),fun(list('A),list('A))) P:fun('A,bool)) l1:list('A))) ((#FILTER:fun(fun('A,bool),fun(list('A),list('A))) P:fun('A,bool)) l2:list('A))))))))))
      #|FILTER_MAP =  |- (#forall:fun(fun(fun('B,bool),bool),bool) (\P:fun('B,bool). (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#=:fun(list('B),fun(list('B),bool)) ((#FILTER:fun(fun('B,bool),fun(list('B),list('B))) P:fun('B,bool)) ((#MAP:fun(fun('A,'B),fun(list('A),list('B))) f:fun('A,'B)) l:list('A)))) ((#MAP:fun(fun('A,'B),fun(list('A),list('B))) f:fun('A,'B)) ((#FILTER:fun(fun('A,bool),fun(list('A),list('A))) ((#o:fun(fun('B,bool),fun(fun('A,'B),fun('A,bool))) P:fun('B,bool)) f:fun('A,'B))) l:list('A))))))))))
      #|MEM_FILTER =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\P:fun('A,bool). (#forall:fun(fun(list('A),bool),bool) (\l:list('A). (#forall:fun(fun('A,bool),bool) (\x:'A. ((#=:fun(bool,fun(bool,bool)) ((#MEM:fun('A,fun(list('A),bool)) x:'A) ((#FILTER:fun(fun('A,bool),fun(list('A),list('A))) P:fun('A,bool)) l:list('A)))) ((#/\:fun(bool,fun(bool,bool)) (P:fun('A,bool) x:'A)) ((#MEM:fun('A,fun(list('A),bool)) x:'A) l:list('A))))))))))
      #|LENGTH_FILTER =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\P:fun('A,bool). (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#<=:fun(num,fun(num,bool)) (#LENGTH:fun(list('A),num) ((#FILTER:fun(fun('A,bool),fun(list('A),list('A))) P:fun('A,bool)) l:list('A)))) (#LENGTH:fun(list('A),num) l:list('A)))))))
      #|EX_MEM =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\P:fun('A,bool). (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#=:fun(bool,fun(bool,bool)) (#?:fun(fun('A,bool),bool) (\x:'A. ((#/\:fun(bool,fun(bool,bool)) (P:fun('A,bool) x:'A)) ((#MEM:fun('A,fun(list('A),bool)) x:'A) l:list('A)))))) ((#EX:fun(fun('A,bool),fun(list('A),bool)) P:fun('A,bool)) l:list('A)))))))
      #|MAP_FST_ZIP =  |- (#forall:fun(fun(list('A),bool),bool) (\l1:list('A). (#forall:fun(fun(list('B),bool),bool) (\l2:list('B). ((#==>:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) (#LENGTH:fun(list('A),num) l1:list('A))) (#LENGTH:fun(list('B),num) l2:list('B)))) ((#=:fun(list('A),fun(list('A),bool)) ((#MAP:fun(fun(prod('A,'B),'A),fun(list(prod('A,'B)),list('A))) #FST:fun(prod('A,'B),'A)) ((#ZIP:fun(list('A),fun(list('B),list(prod('A,'B)))) l1:list('A)) l2:list('B)))) l1:list('A)))))))
      #|MAP_SND_ZIP =  |- (#forall:fun(fun(list('A),bool),bool) (\l1:list('A). (#forall:fun(fun(list('B),bool),bool) (\l2:list('B). ((#==>:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) (#LENGTH:fun(list('A),num) l1:list('A))) (#LENGTH:fun(list('B),num) l2:list('B)))) ((#=:fun(list('B),fun(list('B),bool)) ((#MAP:fun(fun(prod('A,'B),'B),fun(list(prod('A,'B)),list('B))) #SND:fun(prod('A,'B),'B)) ((#ZIP:fun(list('A),fun(list('B),list(prod('A,'B)))) l1:list('A)) l2:list('B)))) l2:list('B)))))))
      #|LENGTH_ZIP =  |- (#forall:fun(fun(list('A),bool),bool) (\l1:list('A). (#forall:fun(fun(list('B),bool),bool) (\l2:list('B). ((#==>:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) (#LENGTH:fun(list('A),num) l1:list('A))) (#LENGTH:fun(list('B),num) l2:list('B)))) ((#=:fun(num,fun(num,bool)) (#LENGTH:fun(list(prod('A,'B)),num) ((#ZIP:fun(list('A),fun(list('B),list(prod('A,'B)))) l1:list('A)) l2:list('B)))) (#LENGTH:fun(list('B),num) l2:list('B))))))))
      #|MEM_ASSOC =  |- (#forall:fun(fun(list(prod('A,'B)),bool),bool) (\l:list(prod('A,'B)). (#forall:fun(fun('A,bool),bool) (\x:'A. ((#=:fun(bool,fun(bool,bool)) ((#MEM:fun(prod('A,'B),fun(list(prod('A,'B)),bool)) ((#,:fun('A,fun('B,prod('A,'B))) x:'A) ((#ASSOC:fun('A,fun(list(prod('A,'B)),'B)) x:'A) l:list(prod('A,'B))))) l:list(prod('A,'B)))) ((#MEM:fun('A,fun(list('A),bool)) x:'A) ((#MAP:fun(fun(prod('A,'B),'A),fun(list(prod('A,'B)),list('A))) #FST:fun(prod('A,'B),'A)) l:list(prod('A,'B)))))))))
      #|ALL_APPEND =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\P:fun('A,bool). (#forall:fun(fun(list('A),bool),bool) (\l1:list('A). (#forall:fun(fun(list('A),bool),bool) (\l2:list('A). ((#=:fun(bool,fun(bool,bool)) ((#ALL:fun(fun('A,bool),fun(list('A),bool)) P:fun('A,bool)) ((#APPEND:fun(list('A),fun(list('A),list('A))) l1:list('A)) l2:list('A)))) ((#/\:fun(bool,fun(bool,bool)) ((#ALL:fun(fun('A,bool),fun(list('A),bool)) P:fun('A,bool)) l1:list('A))) ((#ALL:fun(fun('A,bool),fun(list('A),bool)) P:fun('A,bool)) l2:list('A))))))))))
      #|MEM_EL =  |- (#forall:fun(fun(list('A),bool),bool) (\l:list('A). (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) n:num) (#LENGTH:fun(list('A),num) l:list('A)))) ((#MEM:fun('A,fun(list('A),bool)) ((#EL:fun(num,fun(list('A),'A)) n:num) l:list('A))) l:list('A)))))))
      #|MEM_EXISTS_EL =  |- (#forall:fun(fun(list('A),bool),bool) (\l:list('A). (#forall:fun(fun('A,bool),bool) (\x:'A. ((#=:fun(bool,fun(bool,bool)) ((#MEM:fun('A,fun(list('A),bool)) x:'A) l:list('A))) (#?:fun(fun(num,bool),bool) (\i:num. ((#/\:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) i:num) (#LENGTH:fun(list('A),num) l:list('A)))) ((#=:fun('A,fun('A,bool)) x:'A) ((#EL:fun(num,fun(list('A),'A)) i:num) l:list('A)))))))))))
      #|ALL_EL =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\P:fun('A,bool). (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#=:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\i:num. ((#==>:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) i:num) (#LENGTH:fun(list('A),num) l:list('A)))) (P:fun('A,bool) ((#EL:fun(num,fun(list('A),'A)) i:num) l:list('A))))))) ((#ALL:fun(fun('A,bool),fun(list('A),bool)) P:fun('A,bool)) l:list('A)))))))
      #|ALL2_MAP2 =  |- (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun(fun('C,'D),bool),bool) (\g:fun('C,'D). (#forall:fun(fun(list('A),bool),bool) (\l:list('A). (#forall:fun(fun(list('C),bool),bool) (\m:list('C). ((#=:fun(bool,fun(bool,bool)) (((#ALL2:fun(fun('B,fun('D,bool)),fun(list('B),fun(list('D),bool))) P:fun('B,fun('D,bool))) ((#MAP:fun(fun('A,'B),fun(list('A),list('B))) f:fun('A,'B)) l:list('A))) ((#MAP:fun(fun('C,'D),fun(list('C),list('D))) g:fun('C,'D)) m:list('C)))) (((#ALL2:fun(fun('A,fun('C,bool)),fun(list('A),fun(list('C),bool))) (\x:'A. (\y:'C. ((P:fun('B,fun('D,bool)) (f:fun('A,'B) x:'A)) (g:fun('C,'D) y:'C))))) l:list('A)) m:list('C)))))))))))
      #|AND_ALL2 =  |- (#forall:fun(fun(fun('A,fun('B,bool)),bool),bool) (\P:fun('A,fun('B,bool)). (#forall:fun(fun(fun('A,fun('B,bool)),bool),bool) (\Q:fun('A,fun('B,bool)). (#forall:fun(fun(list('A),bool),bool) (\l:list('A). (#forall:fun(fun(list('B),bool),bool) (\m:list('B). ((#=:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (((#ALL2:fun(fun('A,fun('B,bool)),fun(list('A),fun(list('B),bool))) P:fun('A,fun('B,bool))) l:list('A)) m:list('B))) (((#ALL2:fun(fun('A,fun('B,bool)),fun(list('A),fun(list('B),bool))) Q:fun('A,fun('B,bool))) l:list('A)) m:list('B)))) (((#ALL2:fun(fun('A,fun('B,bool)),fun(list('A),fun(list('B),bool))) (\x:'A. (\y:'B. ((#/\:fun(bool,fun(bool,bool)) ((P:fun('A,fun('B,bool)) x:'A) y:'B)) ((Q:fun('A,fun('B,bool)) x:'A) y:'B))))) l:list('A)) m:list('B)))))))))))
      #|ALLPAIRS_SYM =  |- (#forall:fun(fun(fun('A,fun('B,bool)),bool),bool) (\P:fun('A,fun('B,bool)). (#forall:fun(fun(list('A),bool),bool) (\l:list('A). (#forall:fun(fun(list('B),bool),bool) (\m:list('B). ((#=:fun(bool,fun(bool,bool)) (((#ALLPAIRS:fun(fun('A,fun('B,bool)),fun(list('A),fun(list('B),bool))) P:fun('A,fun('B,bool))) l:list('A)) m:list('B))) (((#ALLPAIRS:fun(fun('B,fun('A,bool)),fun(list('B),fun(list('A),bool))) (\x:'B. (\y:'A. ((P:fun('A,fun('B,bool)) y:'A) x:'B)))) m:list('B)) l:list('A)))))))))
      #|ALLPAIRS_MEM =  |- (#forall:fun(fun(fun('A,fun('B,bool)),bool),bool) (\P:fun('A,fun('B,bool)). (#forall:fun(fun(list('A),bool),bool) (\l:list('A). (#forall:fun(fun(list('B),bool),bool) (\m:list('B). ((#=:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('B,bool),bool) (\y:'B. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#MEM:fun('A,fun(list('A),bool)) x:'A) l:list('A))) ((#MEM:fun('B,fun(list('B),bool)) y:'B) m:list('B)))) ((P:fun('A,fun('B,bool)) x:'A) y:'B))))))) (((#ALLPAIRS:fun(fun('A,fun('B,bool)),fun(list('A),fun(list('B),bool))) P:fun('A,fun('B,bool))) l:list('A)) m:list('B)))))))))
      #|ALLPAIRS_MAP =  |- (#forall:fun(fun(fun('B,fun('D,bool)),bool),bool) (\P:fun('B,fun('D,bool)). (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun(fun('C,'D),bool),bool) (\g:fun('C,'D). (#forall:fun(fun(list('A),bool),bool) (\l:list('A). (#forall:fun(fun(list('C),bool),bool) (\m:list('C). ((#=:fun(bool,fun(bool,bool)) (((#ALLPAIRS:fun(fun('B,fun('D,bool)),fun(list('B),fun(list('D),bool))) P:fun('B,fun('D,bool))) ((#MAP:fun(fun('A,'B),fun(list('A),list('B))) f:fun('A,'B)) l:list('A))) ((#MAP:fun(fun('C,'D),fun(list('C),list('D))) g:fun('C,'D)) m:list('C)))) (((#ALLPAIRS:fun(fun('A,fun('C,bool)),fun(list('A),fun(list('C),bool))) (\x:'A. (\y:'C. ((P:fun('B,fun('D,bool)) (f:fun('A,'B) x:'A)) (g:fun('C,'D) y:'C))))) l:list('A)) m:list('C)))))))))))))
      #|ALLPAIRS_EQ =  |- (#forall:fun(fun(list('A),bool),bool) (\l:list('A). (#forall:fun(fun(list('B),bool),bool) (\m:list('B). (#forall:fun(fun(fun('A,bool),bool),bool) (\P:fun('A,bool). (#forall:fun(fun(fun('B,bool),bool),bool) (\Q:fun('B,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#ALL:fun(fun('A,bool),fun(list('A),bool)) P:fun('A,bool)) l:list('A))) ((#/\:fun(bool,fun(bool,bool)) ((#ALL:fun(fun('B,bool),fun(list('B),bool)) Q:fun('B,bool)) m:list('B))) (#forall:fun(fun('A,bool),bool) (\p:'A. (#forall:fun(fun('B,bool),bool) (\q:'B. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P:fun('A,bool) p:'A)) (Q:fun('B,bool) q:'B))) ((#=:fun(bool,fun(bool,bool)) ((R:fun('A,fun('B,bool)) p:'A) q:'B)) ((R':fun('A,fun('B,bool)) p:'A) q:'B)))))))))) ((#=:fun(bool,fun(bool,bool)) (((#ALLPAIRS:fun(fun('A,fun('B,bool)),fun(list('A),fun(list('B),bool))) R:fun('A,fun('B,bool))) l:list('A)) m:list('B))) (((#ALLPAIRS:fun(fun('A,fun('B,bool)),fun(list('A),fun(list('B),bool))) R':fun('A,fun('B,bool))) l:list('A)) m:list('B))))))))))))
      #|ALL2_ALL =  |- (#forall:fun(fun(fun('A,fun('A,bool)),bool),bool) (\P:fun('A,fun('A,bool)). (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#=:fun(bool,fun(bool,bool)) (((#ALL2:fun(fun('A,fun('A,bool)),fun(list('A),fun(list('A),bool))) P:fun('A,fun('A,bool))) l:list('A)) l:list('A))) ((#ALL:fun(fun('A,bool),fun(list('A),bool)) (\x:'A. ((P:fun('A,fun('A,bool)) x:'A) x:'A))) l:list('A)))))))
      #|APPEND_EQ_NIL =  |- (#forall:fun(fun(list('A),bool),bool) (\l:list('A). (#forall:fun(fun(list('A),bool),bool) (\m:list('A). ((#=:fun(bool,fun(bool,bool)) ((#=:fun(list('A),fun(list('A),bool)) ((#APPEND:fun(list('A),fun(list('A),list('A))) l:list('A)) m:list('A))) #NIL:list('A))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(list('A),fun(list('A),bool)) l:list('A)) #NIL:list('A))) ((#=:fun(list('A),fun(list('A),bool)) m:list('A)) #NIL:list('A))))))))
      #|APPEND_LCANCEL =  |- (#forall:fun(fun(list('A),bool),bool) (\l1:list('A). (#forall:fun(fun(list('A),bool),bool) (\l2:list('A). (#forall:fun(fun(list('A),bool),bool) (\l3:list('A). ((#=:fun(bool,fun(bool,bool)) ((#=:fun(list('A),fun(list('A),bool)) ((#APPEND:fun(list('A),fun(list('A),list('A))) l1:list('A)) l2:list('A))) ((#APPEND:fun(list('A),fun(list('A),list('A))) l1:list('A)) l3:list('A)))) ((#=:fun(list('A),fun(list('A),bool)) l2:list('A)) l3:list('A)))))))))
      #|APPEND_RCANCEL =  |- (#forall:fun(fun(list('A),bool),bool) (\l1:list('A). (#forall:fun(fun(list('A),bool),bool) (\l2:list('A). (#forall:fun(fun(list('A),bool),bool) (\l3:list('A). ((#=:fun(bool,fun(bool,bool)) ((#=:fun(list('A),fun(list('A),bool)) ((#APPEND:fun(list('A),fun(list('A),list('A))) l1:list('A)) l3:list('A))) ((#APPEND:fun(list('A),fun(list('A),list('A))) l2:list('A)) l3:list('A)))) ((#=:fun(list('A),fun(list('A),bool)) l1:list('A)) l2:list('A)))))))))
      #|LENGTH_MAP2 =  |- (#forall:fun(fun(fun('A,fun('B,'C)),bool),bool) (\f:fun('A,fun('B,'C)). (#forall:fun(fun(list('A),bool),bool) (\l:list('A). (#forall:fun(fun(list('B),bool),bool) (\m:list('B). ((#==>:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) (#LENGTH:fun(list('A),num) l:list('A))) (#LENGTH:fun(list('B),num) m:list('B)))) ((#=:fun(num,fun(num,bool)) (#LENGTH:fun(list('C),num) (((#MAP2:fun(fun('A,fun('B,'C)),fun(list('A),fun(list('B),list('C)))) f:fun('A,fun('B,'C))) l:list('A)) m:list('B)))) (#LENGTH:fun(list('B),num) m:list('B))))))))))
      #|EL_MAP2 =  |- (#forall:fun(fun(fun('A,fun('B,'C)),bool),bool) (\f:fun('A,fun('B,'C)). (#forall:fun(fun(list('A),bool),bool) (\l:list('A). (#forall:fun(fun(list('B),bool),bool) (\m:list('B). (#forall:fun(fun(num,bool),bool) (\k:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) k:num) (#LENGTH:fun(list('A),num) l:list('A)))) ((#<:fun(num,fun(num,bool)) k:num) (#LENGTH:fun(list('B),num) m:list('B))))) ((#=:fun('C,fun('C,bool)) ((#EL:fun(num,fun(list('C),'C)) k:num) (((#MAP2:fun(fun('A,fun('B,'C)),fun(list('A),fun(list('B),list('C)))) f:fun('A,fun('B,'C))) l:list('A)) m:list('B)))) ((f:fun('A,fun('B,'C)) ((#EL:fun(num,fun(list('A),'A)) k:num) l:list('A))) ((#EL:fun(num,fun(list('B),'B)) k:num) m:list('B)))))))))))))
      #|MAP_EQ_NIL =  |- (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#=:fun(bool,fun(bool,bool)) ((#=:fun(list('B),fun(list('B),bool)) ((#MAP:fun(fun('A,'B),fun(list('A),list('B))) f:fun('A,'B)) l:list('A))) #NIL:list('B))) ((#=:fun(list('A),fun(list('A),bool)) l:list('A)) #NIL:list('A)))))))
      #|INJECTIVE_MAP =  |- (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). ((#=:fun(bool,fun(bool,bool)) (#forall:fun(fun(list('A),bool),bool) (\l:list('A). (#forall:fun(fun(list('A),bool),bool) (\m:list('A). ((#==>:fun(bool,fun(bool,bool)) ((#=:fun(list('B),fun(list('B),bool)) ((#MAP:fun(fun('A,'B),fun(list('A),list('B))) f:fun('A,'B)) l:list('A))) ((#MAP:fun(fun('A,'B),fun(list('A),list('B))) f:fun('A,'B)) m:list('A)))) ((#=:fun(list('A),fun(list('A),bool)) l:list('A)) m:list('A)))))))) (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('A,bool),bool) (\y:'A. ((#==>:fun(bool,fun(bool,bool)) ((#=:fun('B,fun('B,bool)) (f:fun('A,'B) x:'A)) (f:fun('A,'B) y:'A))) ((#=:fun('A,fun('A,bool)) x:'A) y:'A)))))))))
      #|SURJECTIVE_MAP =  |- (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). ((#=:fun(bool,fun(bool,bool)) (#forall:fun(fun(list('B),bool),bool) (\m:list('B). (#?:fun(fun(list('A),bool),bool) (\l:list('A). ((#=:fun(list('B),fun(list('B),bool)) ((#MAP:fun(fun('A,'B),fun(list('A),list('B))) f:fun('A,'B)) l:list('A))) m:list('B))))))) (#forall:fun(fun('B,bool),bool) (\y:'B. (#?:fun(fun('A,bool),bool) (\x:'A. ((#=:fun('B,fun('B,bool)) (f:fun('A,'B) x:'A)) y:'B))))))))
      #|MAP_ID =  |- (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#=:fun(list('A),fun(list('A),bool)) ((#MAP:fun(fun('A,'A),fun(list('A),list('A))) (\x:'A. x:'A)) l:list('A))) l:list('A))))
      #|MAP_I =  |- ((#=:fun(fun(list('A),list('A)),fun(fun(list('A),list('A)),bool)) (#MAP:fun(fun('A,'A),fun(list('A),list('A))) #I:fun('A,'A))) #I:fun(list('A),list('A)))
      #|BUTLAST_CLAUSES =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(list('A),fun(list('A),bool)) (#BUTLAST:fun(list('A),list('A)) #NIL:list('A))) #NIL:list('A))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\a:'A. ((#=:fun(list('A),fun(list('A),bool)) (#BUTLAST:fun(list('A),list('A)) ((#CONS:fun('A,fun(list('A),list('A))) a:'A) #NIL:list('A)))) #NIL:list('A))))) (#forall:fun(fun('A,bool),bool) (\a:'A. (#forall:fun(fun('A,bool),bool) (\h:'A. (#forall:fun(fun(list('A),bool),bool) (\t:list('A). ((#=:fun(list('A),fun(list('A),bool)) (#BUTLAST:fun(list('A),list('A)) ((#CONS:fun('A,fun(list('A),list('A))) a:'A) ((#CONS:fun('A,fun(list('A),list('A))) h:'A) t:list('A))))) ((#CONS:fun('A,fun(list('A),list('A))) a:'A) (#BUTLAST:fun(list('A),list('A)) ((#CONS:fun('A,fun(list('A),list('A))) h:'A) t:list('A)))))))))))))
      #|BUTLAST_APPEND =  |- (#forall:fun(fun(list('A),bool),bool) (\l:list('A). (#forall:fun(fun(list('A),bool),bool) (\m:list('A). ((#=:fun(list('A),fun(list('A),bool)) (#BUTLAST:fun(list('A),list('A)) ((#APPEND:fun(list('A),fun(list('A),list('A))) l:list('A)) m:list('A)))) (((#COND:fun(bool,fun(list('A),fun(list('A),list('A)))) ((#=:fun(list('A),fun(list('A),bool)) m:list('A)) #NIL:list('A))) (#BUTLAST:fun(list('A),list('A)) l:list('A))) ((#APPEND:fun(list('A),fun(list('A),list('A))) l:list('A)) (#BUTLAST:fun(list('A),list('A)) m:list('A)))))))))
      #|APPEND_BUTLAST_LAST =  |- (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(list('A),fun(list('A),bool)) l:list('A)) #NIL:list('A)))) ((#=:fun(list('A),fun(list('A),bool)) ((#APPEND:fun(list('A),fun(list('A),list('A))) (#BUTLAST:fun(list('A),list('A)) l:list('A))) ((#CONS:fun('A,fun(list('A),list('A))) (#LAST:fun(list('A),'A) l:list('A))) #NIL:list('A)))) l:list('A)))))
      #|LAST_APPEND =  |- (#forall:fun(fun(list('A),bool),bool) (\p:list('A). (#forall:fun(fun(list('A),bool),bool) (\q:list('A). ((#=:fun('A,fun('A,bool)) (#LAST:fun(list('A),'A) ((#APPEND:fun(list('A),fun(list('A),list('A))) p:list('A)) q:list('A)))) (((#COND:fun(bool,fun('A,fun('A,'A))) ((#=:fun(list('A),fun(list('A),bool)) q:list('A)) #NIL:list('A))) (#LAST:fun(list('A),'A) p:list('A))) (#LAST:fun(list('A),'A) q:list('A))))))))
      #|LENGTH_TL =  |- (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(list('A),fun(list('A),bool)) l:list('A)) #NIL:list('A)))) ((#=:fun(num,fun(num,bool)) (#LENGTH:fun(list('A),num) (#TL:fun(list('A),list('A)) l:list('A)))) ((#-:fun(num,fun(num,num)) (#LENGTH:fun(list('A),num) l:list('A))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))
      #|LAST_REVERSE =  |- (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(list('A),fun(list('A),bool)) l:list('A)) #NIL:list('A)))) ((#=:fun('A,fun('A,bool)) (#LAST:fun(list('A),'A) (#REVERSE:fun(list('A),list('A)) l:list('A)))) (#HD:fun(list('A),'A) l:list('A))))))
      #|HD_REVERSE =  |- (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(list('A),fun(list('A),bool)) l:list('A)) #NIL:list('A)))) ((#=:fun('A,fun('A,bool)) (#HD:fun(list('A),'A) (#REVERSE:fun(list('A),list('A)) l:list('A)))) (#LAST:fun(list('A),'A) l:list('A))))))
      #|EL_APPEND =  |- (#forall:fun(fun(num,bool),bool) (\k:num. (#forall:fun(fun(list('A),bool),bool) (\l:list('A). (#forall:fun(fun(list('A),bool),bool) (\m:list('A). ((#=:fun('A,fun('A,bool)) ((#EL:fun(num,fun(list('A),'A)) k:num) ((#APPEND:fun(list('A),fun(list('A),list('A))) l:list('A)) m:list('A)))) (((#COND:fun(bool,fun('A,fun('A,'A))) ((#<:fun(num,fun(num,bool)) k:num) (#LENGTH:fun(list('A),num) l:list('A)))) ((#EL:fun(num,fun(list('A),'A)) k:num) l:list('A))) ((#EL:fun(num,fun(list('A),'A)) ((#-:fun(num,fun(num,num)) k:num) (#LENGTH:fun(list('A),num) l:list('A)))) m:list('A))))))))))
      #|EL_TL =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun('A,fun('A,bool)) ((#EL:fun(num,fun(list('A),'A)) n:num) (#TL:fun(list('A),list('A)) l:list('A)))) ((#EL:fun(num,fun(list('A),'A)) ((#+:fun(num,fun(num,num)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) l:list('A)))))
      #|EL_CONS =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun('A,bool),bool) (\h:'A. (#forall:fun(fun(list('A),bool),bool) (\t:list('A). ((#=:fun('A,fun('A,bool)) ((#EL:fun(num,fun(list('A),'A)) n:num) ((#CONS:fun('A,fun(list('A),list('A))) h:'A) t:list('A)))) (((#COND:fun(bool,fun('A,fun('A,'A))) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) #_0:num))) h:'A) ((#EL:fun(num,fun(list('A),'A)) ((#-:fun(num,fun(num,num)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) t:list('A))))))))))
      #|LAST_EL =  |- (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(list('A),fun(list('A),bool)) l:list('A)) #NIL:list('A)))) ((#=:fun('A,fun('A,bool)) (#LAST:fun(list('A),'A) l:list('A))) ((#EL:fun(num,fun(list('A),'A)) ((#-:fun(num,fun(num,num)) (#LENGTH:fun(list('A),num) l:list('A))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) l:list('A))))))
      #|HD_APPEND =  |- (#forall:fun(fun(list('A),bool),bool) (\l:list('A). (#forall:fun(fun(list('A),bool),bool) (\m:list('A). ((#=:fun('A,fun('A,bool)) (#HD:fun(list('A),'A) ((#APPEND:fun(list('A),fun(list('A),list('A))) l:list('A)) m:list('A)))) (((#COND:fun(bool,fun('A,fun('A,'A))) ((#=:fun(list('A),fun(list('A),bool)) l:list('A)) #NIL:list('A))) (#HD:fun(list('A),'A) m:list('A))) (#HD:fun(list('A),'A) l:list('A))))))))
      #|CONS_HD_TL =  |- (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(list('A),fun(list('A),bool)) l:list('A)) #NIL:list('A)))) ((#=:fun(list('A),fun(list('A),bool)) l:list('A)) ((#CONS:fun('A,fun(list('A),list('A))) (#HD:fun(list('A),'A) l:list('A))) (#TL:fun(list('A),list('A)) l:list('A)))))))
      #|EL_MAP =  |- (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#==>:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) n:num) (#LENGTH:fun(list('A),num) l:list('A)))) ((#=:fun('B,fun('B,bool)) ((#EL:fun(num,fun(list('B),'B)) n:num) ((#MAP:fun(fun('A,'B),fun(list('A),list('B))) f:fun('A,'B)) l:list('A)))) (f:fun('A,'B) ((#EL:fun(num,fun(list('A),'A)) n:num) l:list('A)))))))))))
      #|MAP_REVERSE =  |- (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#=:fun(list('B),fun(list('B),bool)) (#REVERSE:fun(list('B),list('B)) ((#MAP:fun(fun('A,'B),fun(list('A),list('B))) f:fun('A,'B)) l:list('A)))) ((#MAP:fun(fun('A,'B),fun(list('A),list('B))) f:fun('A,'B)) (#REVERSE:fun(list('A),list('A)) l:list('A))))))))
      #|ALL_FILTER =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\P:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\Q:fun('A,bool). (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#=:fun(bool,fun(bool,bool)) ((#ALL:fun(fun('A,bool),fun(list('A),bool)) P:fun('A,bool)) ((#FILTER:fun(fun('A,bool),fun(list('A),list('A))) Q:fun('A,bool)) l:list('A)))) ((#ALL:fun(fun('A,bool),fun(list('A),bool)) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) (Q:fun('A,bool) x:'A)) (P:fun('A,bool) x:'A)))) l:list('A)))))))))
      #|APPEND_SING =  |- (#forall:fun(fun('A,bool),bool) (\h:'A. (#forall:fun(fun(list('A),bool),bool) (\t:list('A). ((#=:fun(list('A),fun(list('A),bool)) ((#APPEND:fun(list('A),fun(list('A),list('A))) ((#CONS:fun('A,fun(list('A),list('A))) h:'A) #NIL:list('A))) t:list('A))) ((#CONS:fun('A,fun(list('A),list('A))) h:'A) t:list('A)))))))
      #|MEM_APPEND_DECOMPOSE_LEFT =  |- (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#=:fun(bool,fun(bool,bool)) ((#MEM:fun('A,fun(list('A),bool)) x:'A) l:list('A))) (#?:fun(fun(list('A),bool),bool) (\l1:list('A). (#?:fun(fun(list('A),bool),bool) (\l2:list('A). ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#MEM:fun('A,fun(list('A),bool)) x:'A) l1:list('A)))) ((#=:fun(list('A),fun(list('A),bool)) l:list('A)) ((#APPEND:fun(list('A),fun(list('A),list('A))) l1:list('A)) ((#CONS:fun('A,fun(list('A),list('A))) x:'A) l2:list('A))))))))))))))
      #|MEM_APPEND_DECOMPOSE =  |- (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#=:fun(bool,fun(bool,bool)) ((#MEM:fun('A,fun(list('A),bool)) x:'A) l:list('A))) (#?:fun(fun(list('A),bool),bool) (\l1:list('A). (#?:fun(fun(list('A),bool),bool) (\l2:list('A). ((#=:fun(list('A),fun(list('A),bool)) l:list('A)) ((#APPEND:fun(list('A),fun(list('A),list('A))) l1:list('A)) ((#CONS:fun('A,fun(list('A),list('A))) x:'A) l2:list('A)))))))))))))
      #|PAIRWISE_APPEND =  |- (#forall:fun(fun(fun('A,fun('A,bool)),bool),bool) (\R:fun('A,fun('A,bool)). (#forall:fun(fun(list('A),bool),bool) (\l:list('A). (#forall:fun(fun(list('A),bool),bool) (\m:list('A). ((#=:fun(bool,fun(bool,bool)) ((#PAIRWISE:fun(fun('A,fun('A,bool)),fun(list('A),bool)) R:fun('A,fun('A,bool))) ((#APPEND:fun(list('A),fun(list('A),list('A))) l:list('A)) m:list('A)))) ((#/\:fun(bool,fun(bool,bool)) ((#PAIRWISE:fun(fun('A,fun('A,bool)),fun(list('A),bool)) R:fun('A,fun('A,bool))) l:list('A))) ((#/\:fun(bool,fun(bool,bool)) ((#PAIRWISE:fun(fun('A,fun('A,bool)),fun(list('A),bool)) R:fun('A,fun('A,bool))) m:list('A))) (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('A,bool),bool) (\y:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#MEM:fun('A,fun(list('A),bool)) x:'A) l:list('A))) ((#MEM:fun('A,fun(list('A),bool)) y:'A) m:list('A)))) ((R:fun('A,fun('A,bool)) x:'A) y:'A)))))))))))))))
      #|PAIRWISE_MAP =  |- (#forall:fun(fun(fun('B,fun('B,bool)),bool),bool) (\R:fun('B,fun('B,bool)). (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#=:fun(bool,fun(bool,bool)) ((#PAIRWISE:fun(fun('B,fun('B,bool)),fun(list('B),bool)) R:fun('B,fun('B,bool))) ((#MAP:fun(fun('A,'B),fun(list('A),list('B))) f:fun('A,'B)) l:list('A)))) ((#PAIRWISE:fun(fun('A,fun('A,bool)),fun(list('A),bool)) (\x:'A. (\y:'A. ((R:fun('B,fun('B,bool)) (f:fun('A,'B) x:'A)) (f:fun('A,'B) y:'A))))) l:list('A)))))))))
      #|PAIRWISE_IMPLIES =  |- (#forall:fun(fun(fun('A,fun('A,bool)),bool),bool) (\R:fun('A,fun('A,bool)). (#forall:fun(fun(fun('A,fun('A,bool)),bool),bool) (\R':fun('A,fun('A,bool)). (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#PAIRWISE:fun(fun('A,fun('A,bool)),fun(list('A),bool)) R:fun('A,fun('A,bool))) l:list('A))) (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('A,bool),bool) (\y:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#MEM:fun('A,fun(list('A),bool)) x:'A) l:list('A))) ((#/\:fun(bool,fun(bool,bool)) ((#MEM:fun('A,fun(list('A),bool)) y:'A) l:list('A))) ((R:fun('A,fun('A,bool)) x:'A) y:'A)))) ((R':fun('A,fun('A,bool)) x:'A) y:'A)))))))) ((#PAIRWISE:fun(fun('A,fun('A,bool)),fun(list('A),bool)) R':fun('A,fun('A,bool))) l:list('A)))))))))
      #|PAIRWISE_TRANSITIVE =  |- (#forall:fun(fun(fun('A,fun('A,bool)),bool),bool) (\R:fun('A,fun('A,bool)). (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('A,bool),bool) (\y:'A. (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('A,bool),bool) (\y:'A. (#forall:fun(fun('A,bool),bool) (\z:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((R:fun('A,fun('A,bool)) x:'A) y:'A)) ((R:fun('A,fun('A,bool)) y:'A) z:'A))) ((R:fun('A,fun('A,bool)) x:'A) z:'A))))))))) ((#=:fun(bool,fun(bool,bool)) ((#PAIRWISE:fun(fun('A,fun('A,bool)),fun(list('A),bool)) R:fun('A,fun('A,bool))) ((#CONS:fun('A,fun(list('A),list('A))) x:'A) ((#CONS:fun('A,fun(list('A),list('A))) y:'A) l:list('A))))) ((#/\:fun(bool,fun(bool,bool)) ((R:fun('A,fun('A,bool)) x:'A) y:'A)) ((#PAIRWISE:fun(fun('A,fun('A,bool)),fun(list('A),bool)) R:fun('A,fun('A,bool))) ((#CONS:fun('A,fun(list('A),list('A))) y:'A) l:list('A))))))))))))))
      #|LENGTH_LIST_OF_SEQ =  |- (#forall:fun(fun(fun(num,'A),bool),bool) (\s:fun(num,'A). (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) (#LENGTH:fun(list('A),num) ((#list_of_seq:fun(fun(num,'A),fun(num,list('A))) s:fun(num,'A)) n:num))) n:num)))))
      #|EL_LIST_OF_SEQ =  |- (#forall:fun(fun(fun(num,'A),bool),bool) (\s:fun(num,'A). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) m:num) n:num)) ((#=:fun('A,fun('A,bool)) ((#EL:fun(num,fun(list('A),'A)) m:num) ((#list_of_seq:fun(fun(num,'A),fun(num,list('A))) s:fun(num,'A)) n:num))) (s:fun(num,'A) m:num)))))))))
      #|LIST_OF_SEQ_EQ_NIL =  |- (#forall:fun(fun(fun(num,'A),bool),bool) (\s:fun(num,'A). (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(list('A),fun(list('A),bool)) ((#list_of_seq:fun(fun(num,'A),fun(num,list('A))) s:fun(num,'A)) n:num)) #NIL:list('A))) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) #_0:num)))))))
      #|LIST_OF_SEQ_EQ_SELF =  |- (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#=:fun(list('A),fun(list('A),bool)) ((#list_of_seq:fun(fun(num,'A),fun(num,list('A))) (\i:num. ((#EL:fun(num,fun(list('A),'A)) i:num) l:list('A)))) (#LENGTH:fun(list('A),num) l:list('A)))) l:list('A))))
      #|LENGTH_EQ_LIST_OF_SEQ =  |- (#forall:fun(fun(list('A),bool),bool) (\l:list('A). (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) (#LENGTH:fun(list('A),num) l:list('A))) n:num)) ((#=:fun(list('A),fun(list('A),bool)) l:list('A)) ((#list_of_seq:fun(fun(num,'A),fun(num,list('A))) (\i:num. ((#EL:fun(num,fun(list('A),'A)) i:num) l:list('A)))) n:num)))))))
      #|MAP_LIST_OF_SEQ =  |- (#forall:fun(fun(fun(num,'A),bool),bool) (\f:fun(num,'A). (#forall:fun(fun(fun('A,'B),bool),bool) (\g:fun('A,'B). (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(list('B),fun(list('B),bool)) ((#MAP:fun(fun('A,'B),fun(list('A),list('B))) g:fun('A,'B)) ((#list_of_seq:fun(fun(num,'A),fun(num,list('A))) f:fun(num,'A)) n:num))) ((#list_of_seq:fun(fun(num,'B),fun(num,list('B))) ((#o:fun(fun('A,'B),fun(fun(num,'A),fun(num,'B))) g:fun('A,'B)) f:fun(num,'A))) n:num))))))))
      #|LIST_OF_SEQ =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(num,'A),bool),bool) (\f:fun(num,'A). ((#=:fun(list('A),fun(list('A),bool)) ((#list_of_seq:fun(fun(num,'A),fun(num,list('A))) f:fun(num,'A)) (#NUMERAL:fun(num,num) #_0:num))) #NIL:list('A))))) (#forall:fun(fun(fun(num,'A),bool),bool) (\f:fun(num,'A). (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(list('A),fun(list('A),bool)) ((#list_of_seq:fun(fun(num,'A),fun(num,list('A))) f:fun(num,'A)) (#SUC:fun(num,num) n:num))) ((#CONS:fun('A,fun(list('A),list('A))) (f:fun(num,'A) (#NUMERAL:fun(num,num) #_0:num))) ((#list_of_seq:fun(fun(num,'A),fun(num,list('A))) ((#o:fun(fun(num,'A),fun(fun(num,num),fun(num,'A))) f:fun(num,'A)) #SUC:fun(num,num))) n:num))))))))
      #|MONO_ALL =  |- ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) (P:fun('A,bool) x:'A)) (Q:fun('A,bool) x:'A))))) ((#==>:fun(bool,fun(bool,bool)) ((#ALL:fun(fun('A,bool),fun(list('A),bool)) P:fun('A,bool)) l:list('A))) ((#ALL:fun(fun('A,bool),fun(list('A),bool)) Q:fun('A,bool)) l:list('A))))
      #|MONO_ALL2 =  |- ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('B,bool),bool) (\y:'B. ((#==>:fun(bool,fun(bool,bool)) ((P:fun('A,fun('B,bool)) x:'A) y:'B)) ((Q:fun('A,fun('B,bool)) x:'A) y:'B))))))) ((#==>:fun(bool,fun(bool,bool)) (((#ALL2:fun(fun('A,fun('B,bool)),fun(list('A),fun(list('B),bool))) P:fun('A,fun('B,bool))) l:list('A)) l':list('B))) (((#ALL2:fun(fun('A,fun('B,bool)),fun(list('A),fun(list('B),bool))) Q:fun('A,fun('B,bool))) l:list('A)) l':list('B))))
      #|char_INDUCT =  |- (#forall:fun(fun(fun(char,bool),bool),bool) (\P:fun(char,bool). ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(bool,bool),bool) (\a0:bool. (#forall:fun(fun(bool,bool),bool) (\a1:bool. (#forall:fun(fun(bool,bool),bool) (\a2:bool. (#forall:fun(fun(bool,bool),bool) (\a3:bool. (#forall:fun(fun(bool,bool),bool) (\a4:bool. (#forall:fun(fun(bool,bool),bool) (\a5:bool. (#forall:fun(fun(bool,bool),bool) (\a6:bool. (#forall:fun(fun(bool,bool),bool) (\a7:bool. (P:fun(char,bool) ((((((((#ASCII:fun(bool,fun(bool,fun(bool,fun(bool,fun(bool,fun(bool,fun(bool,fun(bool,char)))))))) a0:bool) a1:bool) a2:bool) a3:bool) a4:bool) a5:bool) a6:bool) a7:bool))))))))))))))))))) (#forall:fun(fun(char,bool),bool) (\x:char. (P:fun(char,bool) x:char))))))
      #|char_RECURSION =  |- (#forall:fun(fun(fun(bool,fun(bool,fun(bool,fun(bool,fun(bool,fun(bool,fun(bool,fun(bool,'Z)))))))),bool),bool) (\f:fun(bool,fun(bool,fun(bool,fun(bool,fun(bool,fun(bool,fun(bool,fun(bool,'Z)))))))). (#?:fun(fun(fun(char,'Z),bool),bool) (\fn_:fun(char,'Z). (#forall:fun(fun(bool,bool),bool) (\a0:bool. (#forall:fun(fun(bool,bool),bool) (\a1:bool. (#forall:fun(fun(bool,bool),bool) (\a2:bool. (#forall:fun(fun(bool,bool),bool) (\a3:bool. (#forall:fun(fun(bool,bool),bool) (\a4:bool. (#forall:fun(fun(bool,bool),bool) (\a5:bool. (#forall:fun(fun(bool,bool),bool) (\a6:bool. (#forall:fun(fun(bool,bool),bool) (\a7:bool. ((#=:fun('Z,fun('Z,bool)) (fn_:fun(char,'Z) ((((((((#ASCII:fun(bool,fun(bool,fun(bool,fun(bool,fun(bool,fun(bool,fun(bool,fun(bool,char)))))))) a0:bool) a1:bool) a2:bool) a3:bool) a4:bool) a5:bool) a6:bool) a7:bool))) ((((((((f:fun(bool,fun(bool,fun(bool,fun(bool,fun(bool,fun(bool,fun(bool,fun(bool,'Z)))))))) a0:bool) a1:bool) a2:bool) a3:bool) a4:bool) a5:bool) a6:bool) a7:bool))))))))))))))))))))))
      #|types = char/0 list/1 option/1 sum/2 recspace/1 num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = ASCII _22943 _dest_char _mk_char list_of_seq PAIRWISE ALLPAIRS ZIP ITLIST2 ASSOC FILTER EL MAP2 ALL2 MEM ITLIST EX ALL NULL REPLICATE BUTLAST LAST MAP LENGTH REVERSE APPEND TL HD ISO CONS NIL _dest_list _mk_list SOME NONE _dest_option _mk_option OUTR OUTL INR INL _dest_sum _mk_sum FNIL FCONS CONSTR BOTTOM _dest_rec _mk_rec ZRECSPACE ZBOT ZCONSTR INJP INJF INJA INJN NUMRIGHT NUMLEFT NUMSUM NUMSND NUMFST NUMPAIR MEASURE WF minimal MOD DIV FACT - ODD EVEN MIN MAX > >= < <= EXP * + PRE BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 112
      #|Warning: inventing type variables
      #|counter_tyvar = zz_counter:'?1
      #|counter_genvar = _23033:bool
      #|
    ),
  )
}

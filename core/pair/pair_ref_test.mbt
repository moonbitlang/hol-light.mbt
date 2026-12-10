// Load-fidelity and behaviour test for pair.ml: replays
// tools/ocaml_ref/pair_ref.ml (keep in sync; refresh with tools/ocaml_ref/refresh_ref.py).

///|
using @testkit {stm, sthm}

///|
test "pair matches pair.ml" {
  let log = @testkit.Log::new()
  log.capture_reports()
  for
    th in [
      "simp", "theorems", "ind_defs", "class", "trivia", "canon", "meson", "firstorder",
      "metis", "thecops", "quot", "impconv", "pair",
    ] {
    log.show_theory_output(th)
  }
  log.show_theory_trace("pair")
  // BEGIN generated theorem list
  log.attempt("LET_DEF", () => sthm(@pair.thm("LET_DEF")))
  log.attempt("LET_END_DEF", () => sthm(@pair.thm("LET_END_DEF")))
  log.attempt("GABS_DEF", () => sthm(@pair.thm("GABS_DEF")))
  log.attempt("GEQ_DEF", () => sthm(@pair.thm("GEQ_DEF")))
  log.attempt("_SEQPATTERN", () => sthm(@pair.thm("_SEQPATTERN")))
  log.attempt("_UNGUARDED_PATTERN", () => sthm(@pair.thm("_UNGUARDED_PATTERN")))
  log.attempt("_GUARDED_PATTERN", () => sthm(@pair.thm("_GUARDED_PATTERN")))
  log.attempt("_MATCH", () => sthm(@pair.thm("_MATCH")))
  log.attempt("_FUNCTION", () => sthm(@pair.thm("_FUNCTION")))
  log.attempt("mk_pair_def", () => sthm(@pair.thm("mk_pair_def")))
  log.attempt("PAIR_EXISTS_THM", () => sthm(@pair.thm("PAIR_EXISTS_THM")))
  log.attempt("prod_tybij", () => sthm(@pair.thm("prod_tybij")))
  log.attempt("REP_ABS_PAIR", () => sthm(@pair.thm("REP_ABS_PAIR")))
  log.attempt("COMMA_DEF", () => sthm(@pair.thm("COMMA_DEF")))
  log.attempt("FST_DEF", () => sthm(@pair.thm("FST_DEF")))
  log.attempt("SND_DEF", () => sthm(@pair.thm("SND_DEF")))
  log.attempt("PAIR_EQ", () => sthm(@pair.thm("PAIR_EQ")))
  log.attempt("PAIR_SURJECTIVE", () => sthm(@pair.thm("PAIR_SURJECTIVE")))
  log.attempt("FST", () => sthm(@pair.thm("FST")))
  log.attempt("SND", () => sthm(@pair.thm("SND")))
  log.attempt("PAIR", () => sthm(@pair.thm("PAIR")))
  log.attempt("pair_INDUCT", () => sthm(@pair.thm("pair_INDUCT")))
  log.attempt("pair_RECURSION", () => sthm(@pair.thm("pair_RECURSION")))
  log.attempt("CURRY_DEF", () => sthm(@pair.thm("CURRY_DEF")))
  log.attempt("UNCURRY_DEF", () => sthm(@pair.thm("UNCURRY_DEF")))
  log.attempt("PASSOC_DEF", () => sthm(@pair.thm("PASSOC_DEF")))
  log.attempt("FORALL_PAIR_THM", () => sthm(@pair.thm("FORALL_PAIR_THM")))
  log.attempt("EXISTS_PAIR_THM", () => sthm(@pair.thm("EXISTS_PAIR_THM")))
  log.attempt("LAMBDA_PAIR_THM", () => sthm(@pair.thm("LAMBDA_PAIR_THM")))
  log.attempt("LAMBDA_PAIR", () => sthm(@pair.thm("LAMBDA_PAIR")))
  log.attempt("LAMBDA_TRIPLE_THM", () => sthm(@pair.thm("LAMBDA_TRIPLE_THM")))
  log.attempt("LAMBDA_TRIPLE", () => sthm(@pair.thm("LAMBDA_TRIPLE")))
  log.attempt("PAIRED_ETA_THM", () => sthm(@pair.thm("PAIRED_ETA_THM")))
  log.attempt("FORALL_UNCURRY", () => sthm(@pair.thm("FORALL_UNCURRY")))
  log.attempt("EXISTS_UNCURRY", () => sthm(@pair.thm("EXISTS_UNCURRY")))
  log.attempt("EXISTS_CURRY", () => sthm(@pair.thm("EXISTS_CURRY")))
  log.attempt("FORALL_CURRY", () => sthm(@pair.thm("FORALL_CURRY")))
  log.attempt("FORALL_UNPAIR_THM", () => sthm(@pair.thm("FORALL_UNPAIR_THM")))
  log.attempt("EXISTS_UNPAIR_THM", () => sthm(@pair.thm("EXISTS_UNPAIR_THM")))
  log.attempt("FORALL_PAIR_FUN_THM", () => {
    sthm(@pair.thm("FORALL_PAIR_FUN_THM"))
  })
  log.attempt("EXISTS_PAIR_FUN_THM", () => {
    sthm(@pair.thm("EXISTS_PAIR_FUN_THM"))
  })
  log.attempt("FORALL_UNPAIR_FUN_THM", () => {
    sthm(@pair.thm("FORALL_UNPAIR_FUN_THM"))
  })
  log.attempt("EXISTS_UNPAIR_FUN_THM", () => {
    sthm(@pair.thm("EXISTS_UNPAIR_FUN_THM"))
  })
  log.attempt("EXISTS_SWAP_FUN_THM", () => {
    sthm(@pair.thm("EXISTS_SWAP_FUN_THM"))
  })
  log.attempt("FORALL_PAIRED_THM", () => sthm(@pair.thm("FORALL_PAIRED_THM")))
  log.attempt("EXISTS_PAIRED_THM", () => sthm(@pair.thm("EXISTS_PAIRED_THM")))
  log.attempt("FORALL_TRIPLED_THM", () => sthm(@pair.thm("FORALL_TRIPLED_THM")))
  log.attempt("EXISTS_TRIPLED_THM", () => sthm(@pair.thm("EXISTS_TRIPLED_THM")))
  log.attempt("CHOICE_UNPAIR_THM", () => sthm(@pair.thm("CHOICE_UNPAIR_THM")))
  log.attempt("CHOICE_PAIRED_THM", () => sthm(@pair.thm("CHOICE_PAIRED_THM")))
  // END generated theorem list
  let tm = @term_syntax.parse_term
  log.attempt("types", () => {
    @kernel.types().map(p => p.0 + "/" + p.1.to_string()).to_array().join(" ")
  })
  log.attempt("constants", () => {
    @kernel.constants().map(c => c.0).to_array().join(" ")
  })
  log.attempt("definitions", () => @kernel.definitions().length().to_string())
  log.attempt("print_gabs", () => {
    @printer.string_of_term(tm("fn { ((x : A), (y : B)) => (y, x) }"))
  })
  log.attempt("print_let", () => {
    @printer.string_of_term(
      tm("LET(fn { (x, y) => LET_END((y, x)) }, (p : (A, B)))"),
    )
  })
  log.attempt("gen_beta", () => {
    sthm(@pair.gen_beta_conv(tm("fn { (x, y) => (y, x) }(((a : A), (b : B)))")))
  })
  log.attempt("let_conv", () => {
    sthm(
      @pair.let_conv(
        tm("LET(fn { (x, y) => LET_END((y, x)) }, ((a : A), (b : B)))"),
      ),
    )
  })
  log.attempt("pair_def", () => {
    sthm(
      @pair.new_definition(
        tm("(swapit : ((A, B)) -> (B, A))(((x : A), (y : B))) == (y, x)"),
      ),
    )
  })
  log.attempt("pair_tac", () => {
    sthm(
      @tactics.prove(
        tm("∀ p : (A, B), (FST(p), SND(p)) == p"),
        @tactics.then_tac(
          @tactics.gen_tac,
          @simp.rewrite_tac(@list.singleton(@pair.thm("PAIR"))),
        ),
      ),
    )
  })
  log.attempt("counter_tyvar", () => stm(tm("(zz_counter : _)")))
  log.attempt("counter_genvar", () => stm(@basics.genvar(@kernel.bool_ty)))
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
      #|pair quotations (78):
      #|  (LET : ((A) -> B, A) -> B)((f : (A) -> B), (x : A)) == f(x)
      #|  (LET_END : (A) -> A)((t : A)) == t
      #|  (GABS : ((A) -> Bool) -> A)((P : (A) -> Bool)) == select(P)
      #|  (GEQ : (A, A) -> Bool)((a : A), (b : A)) == (a == b)
      #|  (_SEQPATTERN : ((A, B) -> Bool, (A, B) -> Bool, A, B) -> Bool) == ((r : (A, B) -> Bool) => (s : (A, B) -> Bool) => (x : A) => if (\226\136\131 y : B, r(x, y)) { r(x) } else { s(x) })
      #|  (_UNGUARDED_PATTERN : (Bool, Bool) -> Bool) == ((p : Bool) => (r : Bool) => p && r)
      #|  (_GUARDED_PATTERN : (Bool, Bool, Bool) -> Bool) == ((p : Bool) => (g : Bool) => (r : Bool) => p && g && r)
      #|  (_MATCH : (A, (A, B) -> Bool) -> B) == ((e : A) => (r : (A, B) -> Bool) => if existsunique(r(e)) { select(r(e)) } else { select((z : B) => false) })
      #|  (_FUNCTION : ((A, B) -> Bool, A) -> B) == ((r : (A, B) -> Bool) => (x : A) => if existsunique(r(x)) { select(r(x)) } else { select((z : B) => false) })
      #|  (mk_pair : (A, B, A, B) -> Bool)((x : A), (y : B)) == ((a : A) => (b : B) => a == x && b == y)
      #|  \226\136\131 x : (A, B) -> Bool, \226\136\131 a : A, \226\136\131 b : B, x == mk_pair(a, b)
      #|  \226\136\128 x : A, \226\136\128 y : B, REP_prod(ABS_prod(mk_pair(x, y))) == mk_pair(x, y)
      #|  (op_comma : (A, B) -> (A, B))((x : A), (y : B)) == ABS_prod(mk_pair(x, y))
      #|  (FST : ((A, B)) -> A)((p : (A, B))) == select((x : A) => \226\136\131 y : B, p == (x, y))
      #|  (SND : ((A, B)) -> B)((p : (A, B))) == select((y : B) => \226\136\131 x : A, p == (x, y))
      #|  (REP_prod : ((A, B), A, B) -> Bool)
      #|  \226\136\128 x : A, \226\136\128 y : B, \226\136\128 a : A, \226\136\128 b : B, ((x, y) == (a, b)) == (x == a && y == b)
      #|  (b : B)
      #|  (a : A)
      #|  (ABS_prod : ((A, B) -> Bool) -> (A, B))
      #|  (b : B)
      #|  (a : A)
      #|  REP_prod((p : (A, B)))
      #|  \226\136\128 p : (A, B), \226\136\131 x : A, \226\136\131 y : B, p == (x, y)
      #|  (y : B)
      #|  \226\136\128 x : A, \226\136\128 y : B, FST((x, y)) == x
      #|  (x : A)
      #|  \226\136\128 x : A, \226\136\128 y : B, SND((x, y)) == y
      #|  (x : (A, B))
      #|  (b : B)
      #|  (a : A)
      #|  \226\136\128 x : (A, B), (FST(x), SND(x)) == x
      #|  \226\136\128 P : ((A, B)) -> Bool, (\226\136\128 x : A, \226\136\128 y : B, P((x, y))) \226\134\146 (\226\136\128 p : (A, B), P(p))
      #|  (p : (A, B)) => (PAIR' : (A, B) -> C)(FST(p), SND(p))
      #|  \226\136\128 PAIR' : (A, B) -> C, \226\136\131 fn_ : ((A, B)) -> C, \226\136\128 a0 : A, \226\136\128 a1 : B, fn_((a0, a1)) == PAIR'(a0, a1)
      #|  (CURRY : (((A, B)) -> C, A, B) -> C)((f : ((A, B)) -> C), (x : A), (y : B)) == f((x, y))
      #|  \226\136\128 f : (A, B) -> C, \226\136\128 x : A, \226\136\128 y : B, (UNCURRY : ((A, B) -> C, (A, B)) -> C)(f, (x, y)) == f(x, y)
      #|  \226\136\128 f : (((A, B), C)) -> D, \226\136\128 x : A, \226\136\128 y : B, \226\136\128 z : C, (PASSOC : ((((A, B), C)) -> D, (A, B, C)) -> D)(f, (x, y, z)) == f(((x, y), z))
      #|  op_q((P : (_) -> Bool)) \226\134\146 P(GABS(P))
      #|  GABS((a : (_) -> _) => (b : Bool), (c : _))
      #|  \226\136\128 P : ((A, B)) -> Bool, (\226\136\128 p : (A, B), P(p)) == (\226\136\128 p1 : A, \226\136\128 p2 : B, P((p1, p2)))
      #|  \226\136\128 P : ((A, B)) -> Bool, (\226\136\131 p : (A, B), P(p)) == (\226\136\131 p1 : A, \226\136\131 p2 : B, P((p1, p2)))
      #|  \226\136\128 t : ((A, B)) -> C, ((p : (A, B)) => t(p)) == GABS((f : ((A, B)) -> C) => \226\136\128 x : A, \226\136\128 y : B, GEQ(f((x, y)), t((x, y))))
      #|  \226\136\128 f : (A, B) -> C, fn { (x, y) => f(x, y) } == ((p : (A, B)) => f(FST(p), SND(p)))
      #|  \226\136\128 f : ((A, B, C)) -> D, ((t : (A, B, C)) => f(t)) == GABS((f' : ((A, B, C)) -> D) => \226\136\128 x : A, \226\136\128 y : B, \226\136\128 z : C, GEQ(f'((x, y, z)), f((x, y, z))))
      #|  \226\136\128 f : (A, B, C) -> D, fn { (x, y, z) => f(x, y, z) } == ((t : (A, B, C)) => f(FST(t), FST(SND(t)), SND(SND(t))))
      #|  (\226\136\128 f : ((A, B)) -> C, fn { (x, y) => f((x, y)) } == f) && (\226\136\128 f : ((A, B, C)) -> D, fn { (x, y, z) => f((x, y, z)) } == f) && (\226\136\128 f : ((A, B, C, D)) -> E, fn { (w, x, y, z) => f((w, x, y, z)) } == f)
      #|  fn { (a, b) => (f : (A, B) -> C)(a, b) }
      #|  (f : (A, B) -> C)
      #|  \226\136\128 P : ((A, B) -> C) -> Bool, (\226\136\128 f : (A, B) -> C, P(f)) == (\226\136\128 f : ((A, B)) -> C, P((a : A) => (b : B) => f((a, b))))
      #|  (\226\136\131 x : _, (P : (_) -> Bool)(x)) == !(\226\136\128 x : _, !P(x))
      #|  \226\136\128 P : ((A, B) -> C) -> Bool, (\226\136\131 f : (A, B) -> C, P(f)) == (\226\136\131 f : ((A, B)) -> C, P((a : A) => (b : B) => f((a, b))))
      #|  \226\136\128 P : (((A, B)) -> C) -> Bool, (\226\136\131 f : ((A, B)) -> C, P(f)) == (\226\136\131 f : (A, B) -> C, P(fn { (a, b) => f(a, b) }))
      #|  \226\136\128 P : (((A, B)) -> C) -> Bool, (\226\136\128 f : ((A, B)) -> C, P(f)) == (\226\136\128 f : (A, B) -> C, P(fn { (a, b) => f(a, b) }))
      #|  \226\136\128 P : (A, B) -> Bool, (\226\136\128 x : A, \226\136\128 y : B, P(x, y)) == (\226\136\128 z : (A, B), P(FST(z), SND(z)))
      #|  \226\136\128 P : (A, B) -> Bool, (\226\136\131 x : A, \226\136\131 y : B, P(x, y)) == (\226\136\131 z : (A, B), P(FST(z), SND(z)))
      #|  \226\136\128 P : ((A) -> (B, C)) -> Bool, (\226\136\128 f : (A) -> (B, C), P(f)) == (\226\136\128 g : (A) -> B, \226\136\128 h : (A) -> C, P((a : A) => (g(a), h(a))))
      #|  (\226\136\131 x : _, (P : (_) -> Bool)(x)) == !(\226\136\128 x : _, !P(x))
      #|  \226\136\128 P : ((A) -> (B, C)) -> Bool, (\226\136\131 f : (A) -> (B, C), P(f)) == (\226\136\131 g : (A) -> B, \226\136\131 h : (A) -> C, P((a : A) => (g(a), h(a))))
      #|  \226\136\128 P : ((A) -> B, (A) -> C) -> Bool, (\226\136\128 f : (A) -> B, \226\136\128 g : (A) -> C, P(f, g)) == (\226\136\128 h : (A) -> (B, C), P(o(FST, h), o(SND, h)))
      #|  \226\136\128 P : ((A) -> B, (A) -> C) -> Bool, (\226\136\131 f : (A) -> B, \226\136\131 g : (A) -> C, P(f, g)) == (\226\136\131 h : (A) -> (B, C), P(o(FST, h), o(SND, h)))
      #|  (b : A) => (a : B) => (f : (B, A) -> C)(a, b)
      #|  (f : (B, A) -> C)
      #|  (b : B) => (a : A) => (f : (A, B) -> C)(a, b)
      #|  (f : (A, B) -> C)
      #|  \226\136\128 P : ((A, B) -> C) -> Bool, (\226\136\131 f : (A, B) -> C, P(f)) == (\226\136\131 f : (B, A) -> C, P((a : A) => (b : B) => f(b, a)))
      #|  \226\136\128 P : (A, B) -> Bool, forall(GABS((f : ((A, B)) -> Bool) => \226\136\128 x : A, \226\136\128 y : B, GEQ(f((x, y)), P(x, y)))) == (\226\136\128 x : A, \226\136\128 y : B, P(x, y))
      #|  !(p : Bool) == !(q : Bool) \226\134\146 p == q
      #|  \226\136\128 P : (A, B) -> Bool, op_q(GABS((f : ((A, B)) -> Bool) => \226\136\128 x : A, \226\136\128 y : B, GEQ(f((x, y)), P(x, y)))) == (\226\136\131 x : A, \226\136\131 y : B, P(x, y))
      #|  \226\136\128 P : (A, B, C) -> Bool, (\226\136\128 (x, y, z) : (A, B, C), P(x, y, z)) == (\226\136\128 x : A, \226\136\128 y : B, \226\136\128 z : C, P(x, y, z))
      #|  !(p : Bool) == !(q : Bool) \226\134\146 p == q
      #|  \226\136\128 P : (A, B, C) -> Bool, (\226\136\131 (x, y, z) : (A, B, C), P(x, y, z)) == (\226\136\131 x : A, \226\136\131 y : B, \226\136\131 z : C, P(x, y, z))
      #|  \226\136\128 P : (A, B) -> Bool, select(GABS((f : ((A, B)) -> Bool) => \226\136\128 x : A, \226\136\128 y : B, GEQ(f((x, y)), P(x, y)))) == select((p : (A, B)) => P(FST(p), SND(p)))
      #|  GABS((f : ((A, B)) -> Bool) => \226\136\128 x : A, \226\136\128 y : B, GEQ(f((x, y)), (P : (A, B) -> Bool)(x, y))) == ((p : (A, B)) => P(FST(p), SND(p)))
      #|  \226\136\128 P : (A, B) -> Bool, \226\136\128 Q : ((A, B)) -> Bool, (\226\136\131 x : A, \226\136\131 y : B, P(x, y)) && (\226\136\128 x : A, \226\136\128 y : B, P(x, y) \226\134\146 Q((x, y))) \226\134\146 Q(select(fn { (x, y) => P(x, y) }))
      #|  (((x : _), (y : _)) == (a : (_, _))) == (x == FST(a) && y == SND(a))
      #|  ((a : Bool) && true) == a
      #|  ((x : _) == x) == true
      #|LET_DEF =  |- (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun('A,bool),bool) (\x:'A. ((#=:fun('B,fun('B,bool)) ((#LET:fun(fun('A,'B),fun('A,'B)) f:fun('A,'B)) x:'A)) (f:fun('A,'B) x:'A))))))
      #|LET_END_DEF =  |- (#forall:fun(fun('A,bool),bool) (\t:'A. ((#=:fun('A,fun('A,bool)) (#LET_END:fun('A,'A) t:'A)) t:'A)))
      #|GABS_DEF =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\P:fun('A,bool). ((#=:fun('A,fun('A,bool)) (#GABS:fun(fun('A,bool),'A) P:fun('A,bool))) (#@:fun(fun('A,bool),'A) P:fun('A,bool)))))
      #|GEQ_DEF =  |- (#forall:fun(fun('A,bool),bool) (\a:'A. (#forall:fun(fun('A,bool),bool) (\b:'A. ((#=:fun(bool,fun(bool,bool)) ((#GEQ:fun('A,fun('A,bool)) a:'A) b:'A)) ((#=:fun('A,fun('A,bool)) a:'A) b:'A))))))
      #|_SEQPATTERN =  |- ((#=:fun(fun(fun('A,fun('B,bool)),fun(fun('A,fun('B,bool)),fun('A,fun('B,bool)))),fun(fun(fun('A,fun('B,bool)),fun(fun('A,fun('B,bool)),fun('A,fun('B,bool)))),bool)) #_SEQPATTERN:fun(fun('A,fun('B,bool)),fun(fun('A,fun('B,bool)),fun('A,fun('B,bool))))) (\r:fun('A,fun('B,bool)). (\s:fun('A,fun('B,bool)). (\x:'A. (((#COND:fun(bool,fun(fun('B,bool),fun(fun('B,bool),fun('B,bool)))) (#?:fun(fun('B,bool),bool) (\y:'B. ((r:fun('A,fun('B,bool)) x:'A) y:'B)))) (r:fun('A,fun('B,bool)) x:'A)) (s:fun('A,fun('B,bool)) x:'A))))))
      #|_UNGUARDED_PATTERN =  |- ((#=:fun(fun(bool,fun(bool,bool)),fun(fun(bool,fun(bool,bool)),bool)) #_UNGUARDED_PATTERN:fun(bool,fun(bool,bool))) (\p:bool. (\r:bool. ((#/\:fun(bool,fun(bool,bool)) p:bool) r:bool))))
      #|_GUARDED_PATTERN =  |- ((#=:fun(fun(bool,fun(bool,fun(bool,bool))),fun(fun(bool,fun(bool,fun(bool,bool))),bool)) #_GUARDED_PATTERN:fun(bool,fun(bool,fun(bool,bool)))) (\p:bool. (\g:bool. (\r:bool. ((#/\:fun(bool,fun(bool,bool)) p:bool) ((#/\:fun(bool,fun(bool,bool)) g:bool) r:bool))))))
      #|_MATCH =  |- ((#=:fun(fun('A,fun(fun('A,fun('B,bool)),'B)),fun(fun('A,fun(fun('A,fun('B,bool)),'B)),bool)) #_MATCH:fun('A,fun(fun('A,fun('B,bool)),'B))) (\e:'A. (\r:fun('A,fun('B,bool)). (((#COND:fun(bool,fun('B,fun('B,'B))) (#?!:fun(fun('B,bool),bool) (r:fun('A,fun('B,bool)) e:'A))) (#@:fun(fun('B,bool),'B) (r:fun('A,fun('B,bool)) e:'A))) (#@:fun(fun('B,bool),'B) (\z:'B. #F:bool))))))
      #|_FUNCTION =  |- ((#=:fun(fun(fun('A,fun('B,bool)),fun('A,'B)),fun(fun(fun('A,fun('B,bool)),fun('A,'B)),bool)) #_FUNCTION:fun(fun('A,fun('B,bool)),fun('A,'B))) (\r:fun('A,fun('B,bool)). (\x:'A. (((#COND:fun(bool,fun('B,fun('B,'B))) (#?!:fun(fun('B,bool),bool) (r:fun('A,fun('B,bool)) x:'A))) (#@:fun(fun('B,bool),'B) (r:fun('A,fun('B,bool)) x:'A))) (#@:fun(fun('B,bool),'B) (\z:'B. #F:bool))))))
      #|mk_pair_def =  |- (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('B,bool),bool) (\y:'B. ((#=:fun(fun('A,fun('B,bool)),fun(fun('A,fun('B,bool)),bool)) ((#mk_pair:fun('A,fun('B,fun('A,fun('B,bool)))) x:'A) y:'B)) (\a:'A. (\b:'B. ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('A,fun('A,bool)) a:'A) x:'A)) ((#=:fun('B,fun('B,bool)) b:'B) y:'B)))))))))
      #|PAIR_EXISTS_THM =  |- (#?:fun(fun(fun('A,fun('B,bool)),bool),bool) (\x:fun('A,fun('B,bool)). (#?:fun(fun('A,bool),bool) (\a:'A. (#?:fun(fun('B,bool),bool) (\b:'B. ((#=:fun(fun('A,fun('B,bool)),fun(fun('A,fun('B,bool)),bool)) x:fun('A,fun('B,bool))) ((#mk_pair:fun('A,fun('B,fun('A,fun('B,bool)))) a:'A) b:'B))))))))
      #|prod_tybij =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(prod('A,'B),bool),bool) (\a:prod('A,'B). ((#=:fun(prod('A,'B),fun(prod('A,'B),bool)) (#ABS_prod:fun(fun('A,fun('B,bool)),prod('A,'B)) (#REP_prod:fun(prod('A,'B),fun('A,fun('B,bool))) a:prod('A,'B)))) a:prod('A,'B))))) (#forall:fun(fun(fun('A,fun('B,bool)),bool),bool) (\r:fun('A,fun('B,bool)). ((#=:fun(bool,fun(bool,bool)) (#?:fun(fun('A,bool),bool) (\a:'A. (#?:fun(fun('B,bool),bool) (\b:'B. ((#=:fun(fun('A,fun('B,bool)),fun(fun('A,fun('B,bool)),bool)) r:fun('A,fun('B,bool))) ((#mk_pair:fun('A,fun('B,fun('A,fun('B,bool)))) a:'A) b:'B))))))) ((#=:fun(fun('A,fun('B,bool)),fun(fun('A,fun('B,bool)),bool)) (#REP_prod:fun(prod('A,'B),fun('A,fun('B,bool))) (#ABS_prod:fun(fun('A,fun('B,bool)),prod('A,'B)) r:fun('A,fun('B,bool))))) r:fun('A,fun('B,bool)))))))
      #|REP_ABS_PAIR =  |- (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('B,bool),bool) (\y:'B. ((#=:fun(fun('A,fun('B,bool)),fun(fun('A,fun('B,bool)),bool)) (#REP_prod:fun(prod('A,'B),fun('A,fun('B,bool))) (#ABS_prod:fun(fun('A,fun('B,bool)),prod('A,'B)) ((#mk_pair:fun('A,fun('B,fun('A,fun('B,bool)))) x:'A) y:'B)))) ((#mk_pair:fun('A,fun('B,fun('A,fun('B,bool)))) x:'A) y:'B))))))
      #|COMMA_DEF =  |- (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('B,bool),bool) (\y:'B. ((#=:fun(prod('A,'B),fun(prod('A,'B),bool)) ((#,:fun('A,fun('B,prod('A,'B))) x:'A) y:'B)) (#ABS_prod:fun(fun('A,fun('B,bool)),prod('A,'B)) ((#mk_pair:fun('A,fun('B,fun('A,fun('B,bool)))) x:'A) y:'B)))))))
      #|FST_DEF =  |- (#forall:fun(fun(prod('A,'B),bool),bool) (\p:prod('A,'B). ((#=:fun('A,fun('A,bool)) (#FST:fun(prod('A,'B),'A) p:prod('A,'B))) (#@:fun(fun('A,bool),'A) (\x:'A. (#?:fun(fun('B,bool),bool) (\y:'B. ((#=:fun(prod('A,'B),fun(prod('A,'B),bool)) p:prod('A,'B)) ((#,:fun('A,fun('B,prod('A,'B))) x:'A) y:'B)))))))))
      #|SND_DEF =  |- (#forall:fun(fun(prod('A,'B),bool),bool) (\p:prod('A,'B). ((#=:fun('B,fun('B,bool)) (#SND:fun(prod('A,'B),'B) p:prod('A,'B))) (#@:fun(fun('B,bool),'B) (\y:'B. (#?:fun(fun('A,bool),bool) (\x:'A. ((#=:fun(prod('A,'B),fun(prod('A,'B),bool)) p:prod('A,'B)) ((#,:fun('A,fun('B,prod('A,'B))) x:'A) y:'B)))))))))
      #|PAIR_EQ =  |- (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('B,bool),bool) (\y:'B. (#forall:fun(fun('A,bool),bool) (\a:'A. (#forall:fun(fun('B,bool),bool) (\b:'B. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(prod('A,'B),fun(prod('A,'B),bool)) ((#,:fun('A,fun('B,prod('A,'B))) x:'A) y:'B)) ((#,:fun('A,fun('B,prod('A,'B))) a:'A) b:'B))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('A,fun('A,bool)) x:'A) a:'A)) ((#=:fun('B,fun('B,bool)) y:'B) b:'B)))))))))))
      #|PAIR_SURJECTIVE =  |- (#forall:fun(fun(prod('A,'B),bool),bool) (\p:prod('A,'B). (#?:fun(fun('A,bool),bool) (\x:'A. (#?:fun(fun('B,bool),bool) (\y:'B. ((#=:fun(prod('A,'B),fun(prod('A,'B),bool)) p:prod('A,'B)) ((#,:fun('A,fun('B,prod('A,'B))) x:'A) y:'B))))))))
      #|FST =  |- (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('B,bool),bool) (\y:'B. ((#=:fun('A,fun('A,bool)) (#FST:fun(prod('A,'B),'A) ((#,:fun('A,fun('B,prod('A,'B))) x:'A) y:'B))) x:'A)))))
      #|SND =  |- (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('B,bool),bool) (\y:'B. ((#=:fun('B,fun('B,bool)) (#SND:fun(prod('A,'B),'B) ((#,:fun('A,fun('B,prod('A,'B))) x:'A) y:'B))) y:'B)))))
      #|PAIR =  |- (#forall:fun(fun(prod('A,'B),bool),bool) (\x:prod('A,'B). ((#=:fun(prod('A,'B),fun(prod('A,'B),bool)) ((#,:fun('A,fun('B,prod('A,'B))) (#FST:fun(prod('A,'B),'A) x:prod('A,'B))) (#SND:fun(prod('A,'B),'B) x:prod('A,'B)))) x:prod('A,'B))))
      #|pair_INDUCT =  |- (#forall:fun(fun(fun(prod('A,'B),bool),bool),bool) (\P:fun(prod('A,'B),bool). ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('B,bool),bool) (\y:'B. (P:fun(prod('A,'B),bool) ((#,:fun('A,fun('B,prod('A,'B))) x:'A) y:'B))))))) (#forall:fun(fun(prod('A,'B),bool),bool) (\p:prod('A,'B). (P:fun(prod('A,'B),bool) p:prod('A,'B)))))))
      #|pair_RECURSION =  |- (#forall:fun(fun(fun('A,fun('B,'C)),bool),bool) (\PAIR':fun('A,fun('B,'C)). (#?:fun(fun(fun(prod('A,'B),'C),bool),bool) (\fn_:fun(prod('A,'B),'C). (#forall:fun(fun('A,bool),bool) (\a0:'A. (#forall:fun(fun('B,bool),bool) (\a1:'B. ((#=:fun('C,fun('C,bool)) (fn_:fun(prod('A,'B),'C) ((#,:fun('A,fun('B,prod('A,'B))) a0:'A) a1:'B))) ((PAIR':fun('A,fun('B,'C)) a0:'A) a1:'B))))))))))
      #|CURRY_DEF =  |- (#forall:fun(fun(fun(prod('A,'B),'C),bool),bool) (\f:fun(prod('A,'B),'C). (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('B,bool),bool) (\y:'B. ((#=:fun('C,fun('C,bool)) (((#CURRY:fun(fun(prod('A,'B),'C),fun('A,fun('B,'C))) f:fun(prod('A,'B),'C)) x:'A) y:'B)) (f:fun(prod('A,'B),'C) ((#,:fun('A,fun('B,prod('A,'B))) x:'A) y:'B)))))))))
      #|UNCURRY_DEF =  |- (#forall:fun(fun(fun('A,fun('B,'C)),bool),bool) (\f:fun('A,fun('B,'C)). (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('B,bool),bool) (\y:'B. ((#=:fun('C,fun('C,bool)) ((#UNCURRY:fun(fun('A,fun('B,'C)),fun(prod('A,'B),'C)) f:fun('A,fun('B,'C))) ((#,:fun('A,fun('B,prod('A,'B))) x:'A) y:'B))) ((f:fun('A,fun('B,'C)) x:'A) y:'B))))))))
      #|PASSOC_DEF =  |- (#forall:fun(fun(fun(prod(prod('A,'B),'C),'D),bool),bool) (\f:fun(prod(prod('A,'B),'C),'D). (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('B,bool),bool) (\y:'B. (#forall:fun(fun('C,bool),bool) (\z:'C. ((#=:fun('D,fun('D,bool)) ((#PASSOC:fun(fun(prod(prod('A,'B),'C),'D),fun(prod('A,prod('B,'C)),'D)) f:fun(prod(prod('A,'B),'C),'D)) ((#,:fun('A,fun(prod('B,'C),prod('A,prod('B,'C)))) x:'A) ((#,:fun('B,fun('C,prod('B,'C))) y:'B) z:'C)))) (f:fun(prod(prod('A,'B),'C),'D) ((#,:fun(prod('A,'B),fun('C,prod(prod('A,'B),'C))) ((#,:fun('A,fun('B,prod('A,'B))) x:'A) y:'B)) z:'C)))))))))))
      #|FORALL_PAIR_THM =  |- (#forall:fun(fun(fun(prod('A,'B),bool),bool),bool) (\P:fun(prod('A,'B),bool). ((#=:fun(bool,fun(bool,bool)) (#forall:fun(fun(prod('A,'B),bool),bool) (\p:prod('A,'B). (P:fun(prod('A,'B),bool) p:prod('A,'B))))) (#forall:fun(fun('A,bool),bool) (\p1:'A. (#forall:fun(fun('B,bool),bool) (\p2:'B. (P:fun(prod('A,'B),bool) ((#,:fun('A,fun('B,prod('A,'B))) p1:'A) p2:'B)))))))))
      #|EXISTS_PAIR_THM =  |- (#forall:fun(fun(fun(prod('A,'B),bool),bool),bool) (\P:fun(prod('A,'B),bool). ((#=:fun(bool,fun(bool,bool)) (#?:fun(fun(prod('A,'B),bool),bool) (\p:prod('A,'B). (P:fun(prod('A,'B),bool) p:prod('A,'B))))) (#?:fun(fun('A,bool),bool) (\p1:'A. (#?:fun(fun('B,bool),bool) (\p2:'B. (P:fun(prod('A,'B),bool) ((#,:fun('A,fun('B,prod('A,'B))) p1:'A) p2:'B)))))))))
      #|LAMBDA_PAIR_THM =  |- (#forall:fun(fun(fun(prod('A,'B),'C),bool),bool) (\t:fun(prod('A,'B),'C). ((#=:fun(fun(prod('A,'B),'C),fun(fun(prod('A,'B),'C),bool)) (\p:prod('A,'B). (t:fun(prod('A,'B),'C) p:prod('A,'B)))) (#GABS:fun(fun(fun(prod('A,'B),'C),bool),fun(prod('A,'B),'C)) (\f:fun(prod('A,'B),'C). (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('B,bool),bool) (\y:'B. ((#GEQ:fun('C,fun('C,bool)) (f:fun(prod('A,'B),'C) ((#,:fun('A,fun('B,prod('A,'B))) x:'A) y:'B))) (t:fun(prod('A,'B),'C) ((#,:fun('A,fun('B,prod('A,'B))) x:'A) y:'B))))))))))))
      #|LAMBDA_PAIR =  |- (#forall:fun(fun(fun('A,fun('B,'C)),bool),bool) (\f:fun('A,fun('B,'C)). ((#=:fun(fun(prod('A,'B),'C),fun(fun(prod('A,'B),'C),bool)) (#GABS:fun(fun(fun(prod('A,'B),'C),bool),fun(prod('A,'B),'C)) (\f:fun(prod('A,'B),'C). (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('B,bool),bool) (\y:'B. ((#GEQ:fun('C,fun('C,bool)) (f:fun(prod('A,'B),'C) ((#,:fun('A,fun('B,prod('A,'B))) x:'A) y:'B))) ((f:fun('A,fun('B,'C)) x:'A) y:'B))))))))) (\p:prod('A,'B). ((f:fun('A,fun('B,'C)) (#FST:fun(prod('A,'B),'A) p:prod('A,'B))) (#SND:fun(prod('A,'B),'B) p:prod('A,'B)))))))
      #|LAMBDA_TRIPLE_THM =  |- (#forall:fun(fun(fun(prod('A,prod('B,'C)),'D),bool),bool) (\f:fun(prod('A,prod('B,'C)),'D). ((#=:fun(fun(prod('A,prod('B,'C)),'D),fun(fun(prod('A,prod('B,'C)),'D),bool)) (\t:prod('A,prod('B,'C)). (f:fun(prod('A,prod('B,'C)),'D) t:prod('A,prod('B,'C))))) (#GABS:fun(fun(fun(prod('A,prod('B,'C)),'D),bool),fun(prod('A,prod('B,'C)),'D)) (\f':fun(prod('A,prod('B,'C)),'D). (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('B,bool),bool) (\y:'B. (#forall:fun(fun('C,bool),bool) (\z:'C. ((#GEQ:fun('D,fun('D,bool)) (f':fun(prod('A,prod('B,'C)),'D) ((#,:fun('A,fun(prod('B,'C),prod('A,prod('B,'C)))) x:'A) ((#,:fun('B,fun('C,prod('B,'C))) y:'B) z:'C)))) (f:fun(prod('A,prod('B,'C)),'D) ((#,:fun('A,fun(prod('B,'C),prod('A,prod('B,'C)))) x:'A) ((#,:fun('B,fun('C,prod('B,'C))) y:'B) z:'C)))))))))))))))
      #|LAMBDA_TRIPLE =  |- (#forall:fun(fun(fun('A,fun('B,fun('C,'D))),bool),bool) (\f:fun('A,fun('B,fun('C,'D))). ((#=:fun(fun(prod('A,prod('B,'C)),'D),fun(fun(prod('A,prod('B,'C)),'D),bool)) (#GABS:fun(fun(fun(prod('A,prod('B,'C)),'D),bool),fun(prod('A,prod('B,'C)),'D)) (\f:fun(prod('A,prod('B,'C)),'D). (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('B,bool),bool) (\y:'B. (#forall:fun(fun('C,bool),bool) (\z:'C. ((#GEQ:fun('D,fun('D,bool)) (f:fun(prod('A,prod('B,'C)),'D) ((#,:fun('A,fun(prod('B,'C),prod('A,prod('B,'C)))) x:'A) ((#,:fun('B,fun('C,prod('B,'C))) y:'B) z:'C)))) (((f:fun('A,fun('B,fun('C,'D))) x:'A) y:'B) z:'C))))))))))) (\t:prod('A,prod('B,'C)). (((f:fun('A,fun('B,fun('C,'D))) (#FST:fun(prod('A,prod('B,'C)),'A) t:prod('A,prod('B,'C)))) (#FST:fun(prod('B,'C),'B) (#SND:fun(prod('A,prod('B,'C)),prod('B,'C)) t:prod('A,prod('B,'C))))) (#SND:fun(prod('B,'C),'C) (#SND:fun(prod('A,prod('B,'C)),prod('B,'C)) t:prod('A,prod('B,'C)))))))))
      #|PAIRED_ETA_THM =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(prod('A,'B),'C),bool),bool) (\f:fun(prod('A,'B),'C). ((#=:fun(fun(prod('A,'B),'C),fun(fun(prod('A,'B),'C),bool)) (#GABS:fun(fun(fun(prod('A,'B),'C),bool),fun(prod('A,'B),'C)) (\f':fun(prod('A,'B),'C). (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('B,bool),bool) (\y:'B. ((#GEQ:fun('C,fun('C,bool)) (f':fun(prod('A,'B),'C) ((#,:fun('A,fun('B,prod('A,'B))) x:'A) y:'B))) (f:fun(prod('A,'B),'C) ((#,:fun('A,fun('B,prod('A,'B))) x:'A) y:'B)))))))))) f:fun(prod('A,'B),'C))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(prod('A,prod('B,'C)),'D),bool),bool) (\f:fun(prod('A,prod('B,'C)),'D). ((#=:fun(fun(prod('A,prod('B,'C)),'D),fun(fun(prod('A,prod('B,'C)),'D),bool)) (#GABS:fun(fun(fun(prod('A,prod('B,'C)),'D),bool),fun(prod('A,prod('B,'C)),'D)) (\f':fun(prod('A,prod('B,'C)),'D). (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('B,bool),bool) (\y:'B. (#forall:fun(fun('C,bool),bool) (\z:'C. ((#GEQ:fun('D,fun('D,bool)) (f':fun(prod('A,prod('B,'C)),'D) ((#,:fun('A,fun(prod('B,'C),prod('A,prod('B,'C)))) x:'A) ((#,:fun('B,fun('C,prod('B,'C))) y:'B) z:'C)))) (f:fun(prod('A,prod('B,'C)),'D) ((#,:fun('A,fun(prod('B,'C),prod('A,prod('B,'C)))) x:'A) ((#,:fun('B,fun('C,prod('B,'C))) y:'B) z:'C))))))))))))) f:fun(prod('A,prod('B,'C)),'D))))) (#forall:fun(fun(fun(prod('A,prod('B,prod('C,'D))),'E),bool),bool) (\f:fun(prod('A,prod('B,prod('C,'D))),'E). ((#=:fun(fun(prod('A,prod('B,prod('C,'D))),'E),fun(fun(prod('A,prod('B,prod('C,'D))),'E),bool)) (#GABS:fun(fun(fun(prod('A,prod('B,prod('C,'D))),'E),bool),fun(prod('A,prod('B,prod('C,'D))),'E)) (\f':fun(prod('A,prod('B,prod('C,'D))),'E). (#forall:fun(fun('A,bool),bool) (\w:'A. (#forall:fun(fun('B,bool),bool) (\x:'B. (#forall:fun(fun('C,bool),bool) (\y:'C. (#forall:fun(fun('D,bool),bool) (\z:'D. ((#GEQ:fun('E,fun('E,bool)) (f':fun(prod('A,prod('B,prod('C,'D))),'E) ((#,:fun('A,fun(prod('B,prod('C,'D)),prod('A,prod('B,prod('C,'D))))) w:'A) ((#,:fun('B,fun(prod('C,'D),prod('B,prod('C,'D)))) x:'B) ((#,:fun('C,fun('D,prod('C,'D))) y:'C) z:'D))))) (f:fun(prod('A,prod('B,prod('C,'D))),'E) ((#,:fun('A,fun(prod('B,prod('C,'D)),prod('A,prod('B,prod('C,'D))))) w:'A) ((#,:fun('B,fun(prod('C,'D),prod('B,prod('C,'D)))) x:'B) ((#,:fun('C,fun('D,prod('C,'D))) y:'C) z:'D)))))))))))))))) f:fun(prod('A,prod('B,prod('C,'D))),'E))))))
      #|FORALL_UNCURRY =  |- (#forall:fun(fun(fun(fun('A,fun('B,'C)),bool),bool),bool) (\P:fun(fun('A,fun('B,'C)),bool). ((#=:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,fun('B,'C)),bool),bool) (\f:fun('A,fun('B,'C)). (P:fun(fun('A,fun('B,'C)),bool) f:fun('A,fun('B,'C)))))) (#forall:fun(fun(fun(prod('A,'B),'C),bool),bool) (\f:fun(prod('A,'B),'C). (P:fun(fun('A,fun('B,'C)),bool) (\a:'A. (\b:'B. (f:fun(prod('A,'B),'C) ((#,:fun('A,fun('B,prod('A,'B))) a:'A) b:'B))))))))))
      #|EXISTS_UNCURRY =  |- (#forall:fun(fun(fun(fun('A,fun('B,'C)),bool),bool),bool) (\P:fun(fun('A,fun('B,'C)),bool). ((#=:fun(bool,fun(bool,bool)) (#?:fun(fun(fun('A,fun('B,'C)),bool),bool) (\f:fun('A,fun('B,'C)). (P:fun(fun('A,fun('B,'C)),bool) f:fun('A,fun('B,'C)))))) (#?:fun(fun(fun(prod('A,'B),'C),bool),bool) (\f:fun(prod('A,'B),'C). (P:fun(fun('A,fun('B,'C)),bool) (\a:'A. (\b:'B. (f:fun(prod('A,'B),'C) ((#,:fun('A,fun('B,prod('A,'B))) a:'A) b:'B))))))))))
      #|EXISTS_CURRY =  |- (#forall:fun(fun(fun(fun(prod('A,'B),'C),bool),bool),bool) (\P:fun(fun(prod('A,'B),'C),bool). ((#=:fun(bool,fun(bool,bool)) (#?:fun(fun(fun(prod('A,'B),'C),bool),bool) (\f:fun(prod('A,'B),'C). (P:fun(fun(prod('A,'B),'C),bool) f:fun(prod('A,'B),'C))))) (#?:fun(fun(fun('A,fun('B,'C)),bool),bool) (\f:fun('A,fun('B,'C)). (P:fun(fun(prod('A,'B),'C),bool) (#GABS:fun(fun(fun(prod('A,'B),'C),bool),fun(prod('A,'B),'C)) (\f:fun(prod('A,'B),'C). (#forall:fun(fun('A,bool),bool) (\a:'A. (#forall:fun(fun('B,bool),bool) (\b:'B. ((#GEQ:fun('C,fun('C,bool)) (f:fun(prod('A,'B),'C) ((#,:fun('A,fun('B,prod('A,'B))) a:'A) b:'B))) ((f:fun('A,fun('B,'C)) a:'A) b:'B))))))))))))))
      #|FORALL_CURRY =  |- (#forall:fun(fun(fun(fun(prod('A,'B),'C),bool),bool),bool) (\P:fun(fun(prod('A,'B),'C),bool). ((#=:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(prod('A,'B),'C),bool),bool) (\f:fun(prod('A,'B),'C). (P:fun(fun(prod('A,'B),'C),bool) f:fun(prod('A,'B),'C))))) (#forall:fun(fun(fun('A,fun('B,'C)),bool),bool) (\f:fun('A,fun('B,'C)). (P:fun(fun(prod('A,'B),'C),bool) (#GABS:fun(fun(fun(prod('A,'B),'C),bool),fun(prod('A,'B),'C)) (\f:fun(prod('A,'B),'C). (#forall:fun(fun('A,bool),bool) (\a:'A. (#forall:fun(fun('B,bool),bool) (\b:'B. ((#GEQ:fun('C,fun('C,bool)) (f:fun(prod('A,'B),'C) ((#,:fun('A,fun('B,prod('A,'B))) a:'A) b:'B))) ((f:fun('A,fun('B,'C)) a:'A) b:'B))))))))))))))
      #|FORALL_UNPAIR_THM =  |- (#forall:fun(fun(fun('A,fun('B,bool)),bool),bool) (\P:fun('A,fun('B,bool)). ((#=:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('B,bool),bool) (\y:'B. ((P:fun('A,fun('B,bool)) x:'A) y:'B)))))) (#forall:fun(fun(prod('A,'B),bool),bool) (\z:prod('A,'B). ((P:fun('A,fun('B,bool)) (#FST:fun(prod('A,'B),'A) z:prod('A,'B))) (#SND:fun(prod('A,'B),'B) z:prod('A,'B))))))))
      #|EXISTS_UNPAIR_THM =  |- (#forall:fun(fun(fun('A,fun('B,bool)),bool),bool) (\P:fun('A,fun('B,bool)). ((#=:fun(bool,fun(bool,bool)) (#?:fun(fun('A,bool),bool) (\x:'A. (#?:fun(fun('B,bool),bool) (\y:'B. ((P:fun('A,fun('B,bool)) x:'A) y:'B)))))) (#?:fun(fun(prod('A,'B),bool),bool) (\z:prod('A,'B). ((P:fun('A,fun('B,bool)) (#FST:fun(prod('A,'B),'A) z:prod('A,'B))) (#SND:fun(prod('A,'B),'B) z:prod('A,'B))))))))
      #|FORALL_PAIR_FUN_THM =  |- (#forall:fun(fun(fun(fun('A,prod('B,'C)),bool),bool),bool) (\P:fun(fun('A,prod('B,'C)),bool). ((#=:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,prod('B,'C)),bool),bool) (\f:fun('A,prod('B,'C)). (P:fun(fun('A,prod('B,'C)),bool) f:fun('A,prod('B,'C)))))) (#forall:fun(fun(fun('A,'B),bool),bool) (\g:fun('A,'B). (#forall:fun(fun(fun('A,'C),bool),bool) (\h:fun('A,'C). (P:fun(fun('A,prod('B,'C)),bool) (\a:'A. ((#,:fun('B,fun('C,prod('B,'C))) (g:fun('A,'B) a:'A)) (h:fun('A,'C) a:'A)))))))))))
      #|EXISTS_PAIR_FUN_THM =  |- (#forall:fun(fun(fun(fun('A,prod('B,'C)),bool),bool),bool) (\P:fun(fun('A,prod('B,'C)),bool). ((#=:fun(bool,fun(bool,bool)) (#?:fun(fun(fun('A,prod('B,'C)),bool),bool) (\f:fun('A,prod('B,'C)). (P:fun(fun('A,prod('B,'C)),bool) f:fun('A,prod('B,'C)))))) (#?:fun(fun(fun('A,'B),bool),bool) (\g:fun('A,'B). (#?:fun(fun(fun('A,'C),bool),bool) (\h:fun('A,'C). (P:fun(fun('A,prod('B,'C)),bool) (\a:'A. ((#,:fun('B,fun('C,prod('B,'C))) (g:fun('A,'B) a:'A)) (h:fun('A,'C) a:'A)))))))))))
      #|FORALL_UNPAIR_FUN_THM =  |- (#forall:fun(fun(fun(fun('A,'B),fun(fun('A,'C),bool)),bool),bool) (\P:fun(fun('A,'B),fun(fun('A,'C),bool)). ((#=:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun(fun('A,'C),bool),bool) (\g:fun('A,'C). ((P:fun(fun('A,'B),fun(fun('A,'C),bool)) f:fun('A,'B)) g:fun('A,'C))))))) (#forall:fun(fun(fun('A,prod('B,'C)),bool),bool) (\h:fun('A,prod('B,'C)). ((P:fun(fun('A,'B),fun(fun('A,'C),bool)) ((#o:fun(fun(prod('B,'C),'B),fun(fun('A,prod('B,'C)),fun('A,'B))) #FST:fun(prod('B,'C),'B)) h:fun('A,prod('B,'C)))) ((#o:fun(fun(prod('B,'C),'C),fun(fun('A,prod('B,'C)),fun('A,'C))) #SND:fun(prod('B,'C),'C)) h:fun('A,prod('B,'C)))))))))
      #|EXISTS_UNPAIR_FUN_THM =  |- (#forall:fun(fun(fun(fun('A,'B),fun(fun('A,'C),bool)),bool),bool) (\P:fun(fun('A,'B),fun(fun('A,'C),bool)). ((#=:fun(bool,fun(bool,bool)) (#?:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#?:fun(fun(fun('A,'C),bool),bool) (\g:fun('A,'C). ((P:fun(fun('A,'B),fun(fun('A,'C),bool)) f:fun('A,'B)) g:fun('A,'C))))))) (#?:fun(fun(fun('A,prod('B,'C)),bool),bool) (\h:fun('A,prod('B,'C)). ((P:fun(fun('A,'B),fun(fun('A,'C),bool)) ((#o:fun(fun(prod('B,'C),'B),fun(fun('A,prod('B,'C)),fun('A,'B))) #FST:fun(prod('B,'C),'B)) h:fun('A,prod('B,'C)))) ((#o:fun(fun(prod('B,'C),'C),fun(fun('A,prod('B,'C)),fun('A,'C))) #SND:fun(prod('B,'C),'C)) h:fun('A,prod('B,'C)))))))))
      #|EXISTS_SWAP_FUN_THM =  |- (#forall:fun(fun(fun(fun('A,fun('B,'C)),bool),bool),bool) (\P:fun(fun('A,fun('B,'C)),bool). ((#=:fun(bool,fun(bool,bool)) (#?:fun(fun(fun('A,fun('B,'C)),bool),bool) (\f:fun('A,fun('B,'C)). (P:fun(fun('A,fun('B,'C)),bool) f:fun('A,fun('B,'C)))))) (#?:fun(fun(fun('B,fun('A,'C)),bool),bool) (\f:fun('B,fun('A,'C)). (P:fun(fun('A,fun('B,'C)),bool) (\a:'A. (\b:'B. ((f:fun('B,fun('A,'C)) b:'B) a:'A)))))))))
      #|FORALL_PAIRED_THM =  |- (#forall:fun(fun(fun('A,fun('B,bool)),bool),bool) (\P:fun('A,fun('B,bool)). ((#=:fun(bool,fun(bool,bool)) (#forall:fun(fun(prod('A,'B),bool),bool) (#GABS:fun(fun(fun(prod('A,'B),bool),bool),fun(prod('A,'B),bool)) (\f:fun(prod('A,'B),bool). (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('B,bool),bool) (\y:'B. ((#GEQ:fun(bool,fun(bool,bool)) (f:fun(prod('A,'B),bool) ((#,:fun('A,fun('B,prod('A,'B))) x:'A) y:'B))) ((P:fun('A,fun('B,bool)) x:'A) y:'B)))))))))) (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('B,bool),bool) (\y:'B. ((P:fun('A,fun('B,bool)) x:'A) y:'B))))))))
      #|EXISTS_PAIRED_THM =  |- (#forall:fun(fun(fun('A,fun('B,bool)),bool),bool) (\P:fun('A,fun('B,bool)). ((#=:fun(bool,fun(bool,bool)) (#?:fun(fun(prod('A,'B),bool),bool) (#GABS:fun(fun(fun(prod('A,'B),bool),bool),fun(prod('A,'B),bool)) (\f:fun(prod('A,'B),bool). (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('B,bool),bool) (\y:'B. ((#GEQ:fun(bool,fun(bool,bool)) (f:fun(prod('A,'B),bool) ((#,:fun('A,fun('B,prod('A,'B))) x:'A) y:'B))) ((P:fun('A,fun('B,bool)) x:'A) y:'B)))))))))) (#?:fun(fun('A,bool),bool) (\x:'A. (#?:fun(fun('B,bool),bool) (\y:'B. ((P:fun('A,fun('B,bool)) x:'A) y:'B))))))))
      #|FORALL_TRIPLED_THM =  |- (#forall:fun(fun(fun('A,fun('B,fun('C,bool))),bool),bool) (\P:fun('A,fun('B,fun('C,bool))). ((#=:fun(bool,fun(bool,bool)) (#forall:fun(fun(prod('A,prod('B,'C)),bool),bool) (#GABS:fun(fun(fun(prod('A,prod('B,'C)),bool),bool),fun(prod('A,prod('B,'C)),bool)) (\f:fun(prod('A,prod('B,'C)),bool). (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('B,bool),bool) (\y:'B. (#forall:fun(fun('C,bool),bool) (\z:'C. ((#GEQ:fun(bool,fun(bool,bool)) (f:fun(prod('A,prod('B,'C)),bool) ((#,:fun('A,fun(prod('B,'C),prod('A,prod('B,'C)))) x:'A) ((#,:fun('B,fun('C,prod('B,'C))) y:'B) z:'C)))) (((P:fun('A,fun('B,fun('C,bool))) x:'A) y:'B) z:'C)))))))))))) (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('B,bool),bool) (\y:'B. (#forall:fun(fun('C,bool),bool) (\z:'C. (((P:fun('A,fun('B,fun('C,bool))) x:'A) y:'B) z:'C))))))))))
      #|EXISTS_TRIPLED_THM =  |- (#forall:fun(fun(fun('A,fun('B,fun('C,bool))),bool),bool) (\P:fun('A,fun('B,fun('C,bool))). ((#=:fun(bool,fun(bool,bool)) (#?:fun(fun(prod('A,prod('B,'C)),bool),bool) (#GABS:fun(fun(fun(prod('A,prod('B,'C)),bool),bool),fun(prod('A,prod('B,'C)),bool)) (\f:fun(prod('A,prod('B,'C)),bool). (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('B,bool),bool) (\y:'B. (#forall:fun(fun('C,bool),bool) (\z:'C. ((#GEQ:fun(bool,fun(bool,bool)) (f:fun(prod('A,prod('B,'C)),bool) ((#,:fun('A,fun(prod('B,'C),prod('A,prod('B,'C)))) x:'A) ((#,:fun('B,fun('C,prod('B,'C))) y:'B) z:'C)))) (((P:fun('A,fun('B,fun('C,bool))) x:'A) y:'B) z:'C)))))))))))) (#?:fun(fun('A,bool),bool) (\x:'A. (#?:fun(fun('B,bool),bool) (\y:'B. (#?:fun(fun('C,bool),bool) (\z:'C. (((P:fun('A,fun('B,fun('C,bool))) x:'A) y:'B) z:'C))))))))))
      #|CHOICE_UNPAIR_THM =  |- (#forall:fun(fun(fun('A,fun('B,bool)),bool),bool) (\P:fun('A,fun('B,bool)). ((#=:fun(prod('A,'B),fun(prod('A,'B),bool)) (#@:fun(fun(prod('A,'B),bool),prod('A,'B)) (#GABS:fun(fun(fun(prod('A,'B),bool),bool),fun(prod('A,'B),bool)) (\f:fun(prod('A,'B),bool). (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('B,bool),bool) (\y:'B. ((#GEQ:fun(bool,fun(bool,bool)) (f:fun(prod('A,'B),bool) ((#,:fun('A,fun('B,prod('A,'B))) x:'A) y:'B))) ((P:fun('A,fun('B,bool)) x:'A) y:'B)))))))))) (#@:fun(fun(prod('A,'B),bool),prod('A,'B)) (\p:prod('A,'B). ((P:fun('A,fun('B,bool)) (#FST:fun(prod('A,'B),'A) p:prod('A,'B))) (#SND:fun(prod('A,'B),'B) p:prod('A,'B))))))))
      #|CHOICE_PAIRED_THM =  |- (#forall:fun(fun(fun('A,fun('B,bool)),bool),bool) (\P:fun('A,fun('B,bool)). (#forall:fun(fun(fun(prod('A,'B),bool),bool),bool) (\Q:fun(prod('A,'B),bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#?:fun(fun('A,bool),bool) (\x:'A. (#?:fun(fun('B,bool),bool) (\y:'B. ((P:fun('A,fun('B,bool)) x:'A) y:'B)))))) (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('B,bool),bool) (\y:'B. ((#==>:fun(bool,fun(bool,bool)) ((P:fun('A,fun('B,bool)) x:'A) y:'B)) (Q:fun(prod('A,'B),bool) ((#,:fun('A,fun('B,prod('A,'B))) x:'A) y:'B))))))))) (Q:fun(prod('A,'B),bool) (#@:fun(fun(prod('A,'B),bool),prod('A,'B)) (#GABS:fun(fun(fun(prod('A,'B),bool),bool),fun(prod('A,'B),bool)) (\f:fun(prod('A,'B),bool). (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('B,bool),bool) (\y:'B. ((#GEQ:fun(bool,fun(bool,bool)) (f:fun(prod('A,'B),bool) ((#,:fun('A,fun('B,prod('A,'B))) x:'A) y:'B))) ((P:fun('A,fun('B,bool)) x:'A) y:'B)))))))))))))))
      #|types = prod/2 1/0 bool/0 fun/2
      #|constants = PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 31
      #|print_gabs = \(x,y). y,x
      #|print_let = let x,y = p in y,x
      #|gen_beta =  |- ((#=:fun(prod('B,'A),fun(prod('B,'A),bool)) ((#GABS:fun(fun(fun(prod('A,'B),prod('B,'A)),bool),fun(prod('A,'B),prod('B,'A))) (\_2074:fun(prod('A,'B),prod('B,'A)). (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('B,bool),bool) (\y:'B. ((#GEQ:fun(prod('B,'A),fun(prod('B,'A),bool)) (_2074:fun(prod('A,'B),prod('B,'A)) ((#,:fun('A,fun('B,prod('A,'B))) x:'A) y:'B))) ((#,:fun('B,fun('A,prod('B,'A))) y:'B) x:'A)))))))) ((#,:fun('A,fun('B,prod('A,'B))) a:'A) b:'B))) ((#,:fun('B,fun('A,prod('B,'A))) b:'B) a:'A))
      #|let_conv =  |- ((#=:fun(prod('B,'A),fun(prod('B,'A),bool)) ((#LET:fun(fun(prod('A,'B),prod('B,'A)),fun(prod('A,'B),prod('B,'A))) (#GABS:fun(fun(fun(prod('A,'B),prod('B,'A)),bool),fun(prod('A,'B),prod('B,'A))) (\f:fun(prod('A,'B),prod('B,'A)). (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('B,bool),bool) (\y:'B. ((#GEQ:fun(prod('B,'A),fun(prod('B,'A),bool)) (f:fun(prod('A,'B),prod('B,'A)) ((#,:fun('A,fun('B,prod('A,'B))) x:'A) y:'B))) (#LET_END:fun(prod('B,'A),prod('B,'A)) ((#,:fun('B,fun('A,prod('B,'A))) y:'B) x:'A)))))))))) ((#,:fun('A,fun('B,prod('A,'B))) a:'A) b:'B))) ((#,:fun('B,fun('A,prod('B,'A))) b:'B) a:'A))
      #|pair_def =  |- (#forall:fun(fun('B,bool),bool) (\y:'B. (#forall:fun(fun('A,bool),bool) (\x:'A. ((#=:fun(prod('B,'A),fun(prod('B,'A),bool)) (#swapit:fun(prod('A,'B),prod('B,'A)) ((#,:fun('A,fun('B,prod('A,'B))) x:'A) y:'B))) ((#,:fun('B,fun('A,prod('B,'A))) y:'B) x:'A))))))
      #|pair_tac =  |- (#forall:fun(fun(prod('A,'B),bool),bool) (\p:prod('A,'B). ((#=:fun(prod('A,'B),fun(prod('A,'B),bool)) ((#,:fun('A,fun('B,prod('A,'B))) (#FST:fun(prod('A,'B),'A) p:prod('A,'B))) (#SND:fun(prod('A,'B),'B) p:prod('A,'B)))) p:prod('A,'B))))
      #|Warning: inventing type variables
      #|counter_tyvar = zz_counter:'?1
      #|counter_genvar = _2097:bool
      #|
    ),
  )
}

// ===========================================================================
// Boolean theory including (intuitionistic) definitions of the logical
// connectives (port of bool.ml).
//
// Its `fn init` runs upstream's load-time steps in order: syntax
// declarations, definitions, and the theorems that derived rules
// precompute. Quotations
// are parsed in OCaml's evaluation order (arguments right to left,
// `let ... and ...` left to right), so the global counters advance exactly
// as upstream.
// ===========================================================================

///|
let thm_store : @theory.Store = @theory.store("bool")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
using @kernel {type Term, type Thm, type HolType}

///|
using @list {type List}

///|
using @lib {type Cell}

///|
fn tm_cell(name : String) -> Cell[Term] {
  Cell::new(name)
}

// ---------------------------------------------------------------------------
// Load state.
// ---------------------------------------------------------------------------

///|
/// Loading: importing this package runs upstream's bool.ml load-time
/// steps, in order, after the theories it imports.
fn init {
  @theory.begin_theory("bool")
  load_steps() catch {
    e => abort("HOL Light: loading bool.ml failed: " + e.to_string())
  }
  @theory.end_theory()
}

// ---------------------------------------------------------------------------
// Special syntax for Boolean equations (IFF).
// ---------------------------------------------------------------------------

///|
pub fn is_iff(tm : Term) -> Bool {
  tm
  is Comb(
    Comb(Const("=", Tyapp("fun", More(Tyapp("bool", Empty), tail=_))), _),
    _,
  )
}

///|
pub fn dest_iff(tm : Term) -> (Term, Term) raise {
  match tm {
    Comb(
      Comb(Const("=", Tyapp("fun", More(Tyapp("bool", Empty), tail=_))), l),
      r,
    ) => (l, r)
    _ => raise Failure("dest_iff")
  }
}

///|
let mk_iff_eq_tm : Cell[Term] = tm_cell("mk_iff")

///|
pub fn mk_iff(l : Term, r : Term) -> Term raise {
  let eq_tm = mk_iff_eq_tm.get()
  @kernel.mk_comb(@kernel.mk_comb(eq_tm, l), r)
}

// ---------------------------------------------------------------------------
// Instantiation of polymorphic proformas; PROVE_HYP.
// ---------------------------------------------------------------------------

///|
/// `PINST`: instantiate types, then terms (whose variables are given at
/// the original types).
pub fn pinst(
  tyin : List[(HolType, HolType)],
  tmin : List[(Term, Term)],
  th : Thm,
) -> Thm raise {
  let theta = @lib.map(
    (p : (Term, Term)) => (p.0, @kernel.inst(tyin, p.1)),
    tmin,
  )
  @kernel.inst_rule(theta, @kernel.inst_type(tyin, th)) catch {
    Failure(_) => raise Failure("PINST")
    e => raise e
  }
}

///|
/// `PROVE_HYP`: discharge an assumption of `bth` using `ath`.
pub fn prove_hyp(ath : Thm, bth : Thm) -> Thm raise {
  if @lib.exists(h => @basics.aconv(@kernel.concl(ath), h), @kernel.hyp(bth)) {
    @kernel.eq_mp(@kernel.deduct_antisym_rule(ath, bth), ath)
  } else {
    bth
  }
}

// ---------------------------------------------------------------------------
// T.
// ---------------------------------------------------------------------------

///|
/// `EQT_ELIM`: from `|- t = T` derive `|- t`.
pub fn eqt_elim(th : Thm) -> Thm raise {
  @kernel.eq_mp(@equal.sym(th), thm_store.get("TRUTH")) catch {
    Failure(_) => raise Failure("EQT_ELIM")
    e => raise e
  }
}

///|
let eqt_intro_t : Cell[Term] = tm_cell("EQT_INTRO")

///|
/// `EQT_INTRO`: from `|- t` derive `|- t = T`.
pub fn eqt_intro(th : Thm) -> Thm raise {
  @kernel.eq_mp(
    @kernel.inst_rule(
      @list.singleton((@kernel.concl(th), eqt_intro_t.get())),
      thm_store.get("EQT_INTRO"),
    ),
    th,
  )
}

// ---------------------------------------------------------------------------
// Conjunction.
// ---------------------------------------------------------------------------

///|
pub fn mk_conj(l : Term, r : Term) -> Term raise {
  @basics.mk_binary("/\\", l, r)
}

///|
pub fn list_mk_conj(l : List[Term]) -> Term raise {
  @lib.end_itlist(mk_conj, l)
}

///|
let conj_p : Cell[Term] = tm_cell("CONJ")

///|
let conj_q : Cell[Term] = tm_cell("CONJ")

///|
/// `CONJ`: from `|- p` and `|- q` derive `|- p /\ q`.
pub fn conj(th1 : Thm, th2 : Thm) -> Thm raise {
  let th = @kernel.inst_rule(
    @list.cons(
      (@kernel.concl(th1), conj_p.get()),
      @list.singleton((@kernel.concl(th2), conj_q.get())),
    ),
    thm_store.get("CONJ"),
  )
  @kernel.eq_mp(@kernel.eq_mp(@kernel.deduct_antisym_rule(th1, th), th1), th2)
}

///|
let conjunct1_p : Cell[Term] = tm_cell("CONJUNCT1")

///|
let conjunct1_q : Cell[Term] = tm_cell("CONJUNCT1")

///|
/// `CONJUNCT1`: from `|- p /\ q` derive `|- p`.
pub fn conjunct1(th : Thm) -> Thm raise {
  let result = try {
    let (l, r) = @basics.dest_conj(@kernel.concl(th))
    @kernel.eq_mp(
      @kernel.deduct_antisym_rule(
        th,
        @kernel.inst_rule(
          @list.cons(
            (l, conjunct1_p.get()),
            @list.singleton((r, conjunct1_q.get())),
          ),
          thm_store.get("CONJUNCT1"),
        ),
      ),
      th,
    )
  } catch {
    Failure(_) => raise Failure("CONJUNCT1")
    e => raise e
  }
  result
}

///|
let conjunct2_p : Cell[Term] = tm_cell("CONJUNCT2")

///|
let conjunct2_q : Cell[Term] = tm_cell("CONJUNCT2")

///|
/// `CONJUNCT2`: from `|- p /\ q` derive `|- q`.
pub fn conjunct2(th : Thm) -> Thm raise {
  let result = try {
    let (l, r) = @basics.dest_conj(@kernel.concl(th))
    @kernel.eq_mp(
      @kernel.deduct_antisym_rule(
        th,
        @kernel.inst_rule(
          @list.cons(
            (l, conjunct2_p.get()),
            @list.singleton((r, conjunct2_q.get())),
          ),
          thm_store.get("CONJUNCT2"),
        ),
      ),
      th,
    )
  } catch {
    Failure(_) => raise Failure("CONJUNCT2")
    e => raise e
  }
  result
}

///|
/// `CONJ_PAIR`
pub fn conj_pair(th : Thm) -> (Thm, Thm) raise {
  let result = try {
    // OCaml evaluates the tuple right to left.
    let th2 = conjunct2(th)
    (conjunct1(th), th2)
  } catch {
    Failure(_) => raise Failure("CONJ_PAIR: Not a conjunction")
    e => raise e
  }
  result
}

///|
/// `CONJUNCTS`
pub fn conjuncts_rule(th : Thm) -> List[Thm] raise {
  @lib.striplist(conj_pair, th)
}

// ---------------------------------------------------------------------------
// Implication.
// ---------------------------------------------------------------------------

///|
pub fn mk_imp(l : Term, r : Term) -> Term raise {
  @basics.mk_binary("==>", l, r)
}

///|
let mp_p : Cell[Term] = tm_cell("MP")

///|
let mp_q : Cell[Term] = tm_cell("MP")

///|
/// `MP`: from `|- p ==> q` and `|- p` derive `|- q`.
pub fn mp(ith : Thm, th : Thm) -> Thm raise {
  let (ant, con) = @basics.dest_imp(@kernel.concl(ith))
  if @basics.aconv(ant, @kernel.concl(th)) {
    @kernel.eq_mp(
      @kernel.eq_mp(
        @kernel.deduct_antisym_rule(
          th,
          @kernel.inst_rule(
            @list.cons((ant, mp_p.get()), @list.singleton((con, mp_q.get()))),
            thm_store.get("MP"),
          ),
        ),
        th,
      ),
      ith,
    )
  } else {
    raise Failure("MP: theorems do not agree")
  }
}

///|
let disch_p : Cell[Term] = tm_cell("DISCH")

///|
let disch_q : Cell[Term] = tm_cell("DISCH")

///|
/// `DISCH`: from `A |- t` derive `A - {a} |- a ==> t`.
pub fn disch(a : Term, th : Thm) -> Thm raise {
  let th1 = conj(@kernel.assume_rule(a), th)
  let th2 = conjunct1(@kernel.assume_rule(@kernel.concl(th1)))
  let th3 = @kernel.deduct_antisym_rule(th1, th2)
  let th4 = @kernel.inst_rule(
    @list.cons(
      (a, disch_p.get()),
      @list.singleton((@kernel.concl(th), disch_q.get())),
    ),
    thm_store.get("DISCH"),
  )
  @kernel.eq_mp(th4, th3)
}

///|
/// `DISCH_ALL`: discharge all assumptions.
pub fn disch_all(th : Thm) -> Thm raise {
  for th = th {
    let next = disch(@lib.hd(@kernel.hyp(th)), th) catch {
      Failure(_) => break th
      e => raise e
    }
    continue next
  }
}

///|
/// `UNDISCH`: from `|- a ==> t` derive `a |- t`.
pub fn undisch(th : Thm) -> Thm raise {
  mp(th, @kernel.assume_rule(@kernel.rand(@kernel.rator(@kernel.concl(th))))) catch {
    Failure(_) => raise Failure("UNDISCH")
    e => raise e
  }
}

///|
/// `UNDISCH_ALL`
pub fn undisch_all(th : Thm) -> Thm raise {
  for th = th; @basics.is_imp(@kernel.concl(th)); {
    continue undisch(th)
  } nobreak {
    th
  }
}

///|
let imp_antisym_p : Cell[Term] = tm_cell("IMP_ANTISYM_RULE")

///|
let imp_antisym_q : Cell[Term] = tm_cell("IMP_ANTISYM_RULE")

///|
/// `IMP_ANTISYM_RULE`: from `|- p ==> q` and `|- q ==> p` derive `|- p = q`.
pub fn imp_antisym_rule(th1 : Thm, th2 : Thm) -> Thm raise {
  let (p1, q1) = @basics.dest_imp(@kernel.concl(th1))
  @kernel.eq_mp(
    @kernel.inst_rule(
      @list.cons(
        (p1, imp_antisym_p.get()),
        @list.singleton((q1, imp_antisym_q.get())),
      ),
      thm_store.get("IMP_ANTISYM_RULE"),
    ),
    conj(th1, th2),
  )
}

///|
/// `ADD_ASSUM`
pub fn add_assum(tm : Term, th : Thm) -> Thm raise {
  // OCaml evaluates `MP (DISCH tm th) (ASSUME tm)` right to left.
  let a = @kernel.assume_rule(tm)
  mp(disch(tm, th), a)
}

///|
let eq_imp_p : Cell[Term] = tm_cell("EQ_IMP_RULE")

///|
let eq_imp_q : Cell[Term] = tm_cell("EQ_IMP_RULE")

///|
/// `EQ_IMP_RULE`: from `|- p <=> q` derive `|- p ==> q` and `|- q ==> p`.
pub fn eq_imp_rule(th : Thm) -> (Thm, Thm) raise {
  let (l, r) = dest_iff(@kernel.concl(th))
  let theta = @list.cons(
    (l, eq_imp_p.get()),
    @list.singleton((r, eq_imp_q.get())),
  )
  // The pair is evaluated right to left.
  let second = mp(@kernel.inst_rule(theta, thm_store.get("eq_imp_pth2")), th)
  (mp(@kernel.inst_rule(theta, thm_store.get("eq_imp_pth1")), th), second)
}

///|
let imp_trans_p : Cell[Term] = tm_cell("IMP_TRANS")

///|
let imp_trans_q : Cell[Term] = tm_cell("IMP_TRANS")

///|
let imp_trans_r : Cell[Term] = tm_cell("IMP_TRANS")

///|
/// `IMP_TRANS`: from `|- p ==> q` and `|- q ==> r` derive `|- p ==> r`.
pub fn imp_trans(th1 : Thm, th2 : Thm) -> Thm raise {
  let (x, y) = @basics.dest_imp(@kernel.concl(th1))
  let (y1, z) = @basics.dest_imp(@kernel.concl(th2))
  if y != y1 {
    raise Failure("IMP_TRANS")
  }
  mp(
    mp(
      @kernel.inst_rule(
        @list.cons(
          (x, imp_trans_p.get()),
          @list.cons(
            (y, imp_trans_q.get()),
            @list.singleton((z, imp_trans_r.get())),
          ),
        ),
        thm_store.get("IMP_TRANS"),
      ),
      th1,
    ),
    th2,
  )
}

// ---------------------------------------------------------------------------
// Universal quantification.
// ---------------------------------------------------------------------------

///|
pub fn mk_forall(v : Term, tm : Term) -> Term raise {
  @basics.mk_binder("forall", v, tm)
}

///|
pub fn list_mk_forall(vs : List[Term], bod : Term) -> Term raise {
  @lib.itlist(mk_forall, vs, bod)
}

///|
let spec_p : Cell[Term] = tm_cell("SPEC")

///|
let spec_x : Cell[Term] = tm_cell("SPEC")

///|
/// `SPEC`: from `|- !x. t` derive `|- t[tm/x]`.
pub fn spec(tm : Term, th : Thm) -> Thm raise {
  let result = try {
    let abs = @kernel.rand(@kernel.concl(th))
    @equal.conv_rule(
      @equal.beta_conv,
      mp(
        pinst(
          @list.singleton(
            (@kernel.dest_var(@basics.bndvar(abs)).1, @kernel.aty),
          ),
          @list.cons((abs, spec_p.get()), @list.singleton((tm, spec_x.get()))),
          thm_store.get("SPEC"),
        ),
        th,
      ),
    )
  } catch {
    Failure(_) => raise Failure("SPEC")
    e => raise e
  }
  result
}

///|
/// `SPECL`
pub fn specl(tms : List[Term], th : Thm) -> Thm raise {
  @lib.rev_itlist(spec, tms, th) catch {
    Failure(_) => raise Failure("SPECL")
    e => raise e
  }
}

///|
/// `SPEC_VAR`: specialize with a fresh variant of the bound variable.
pub fn spec_var(th : Thm) -> (Term, Thm) raise {
  let bv = @kernel.variant(
    @basics.thm_frees(th),
    @basics.bndvar(@kernel.rand(@kernel.concl(th))),
  )
  (bv, spec(bv, th))
}

///|
/// `SPEC_ALL`
pub fn spec_all(th : Thm) -> Thm raise {
  for th = th; @basics.is_forall(@kernel.concl(th)); {
    continue spec_var(th).1
  } nobreak {
    th
  }
}

///|
/// `ISPEC`: specialize, instantiating types as needed.
pub fn ispec(t : Term, th : Thm) -> Thm raise {
  let (x, _) = @basics.dest_forall(@kernel.concl(th)) catch {
    Failure(_) =>
      raise Failure("ISPEC: input theorem not universally quantified")
    e => raise e
  }
  let tyins = @basics.type_match(
    @kernel.dest_var(x).1,
    @kernel.type_of(t),
    Default::default(),
  ) catch {
    Failure(_) => raise Failure("ISPEC can't type-instantiate input theorem")
    e => raise e
  }
  spec(t, @kernel.inst_type(tyins, th)) catch {
    Failure(_) => raise Failure("ISPEC: type variable(s) free in assumptions")
    e => raise e
  }
}

///|
/// `ISPECL`
pub fn ispecl(tms : List[Term], th : Thm) -> Thm raise {
  let result = try {
    if tms.is_empty() {
      th
    } else {
      let avs = @lib.chop_list(
          tms.length(),
          @basics.strip_forall(@kernel.concl(th)).0,
        ).0
      // `itlist2 type_match (map ...) (map type_of tms) []`: the
      // arguments are evaluated right to left.
      let tys = @lib.map(@kernel.type_of, tms)
      let vtys = @lib.map(v => @kernel.dest_var(v).1, avs)
      let tyins = @lib.itlist2(
        (a, b, acc) => @basics.type_match(a, b, acc),
        vtys,
        tys,
        Default::default(),
      )
      specl(tms, @kernel.inst_type(tyins, th))
    }
  } catch {
    Failure(_) => raise Failure("ISPECL")
    e => raise e
  }
  result
}

///|
/// `GEN`: from `A |- t` derive `A |- !x. t` (x not free in A).
pub fn gen(x : Term, th : Thm) -> Thm raise {
  let qth = @kernel.inst_type(
    @list.singleton((@kernel.dest_var(x).1, @kernel.aty)),
    thm_store.get("GEN"),
  )
  let ptm = @kernel.rand(@kernel.rand(@kernel.concl(qth)))
  let th1 = @kernel.abs_rule(x, eqt_intro(th))
  let phi = @equal.lhand(@kernel.concl(th1))
  let rth = @kernel.inst_rule(@list.singleton((phi, ptm)), qth)
  @kernel.eq_mp(rth, th1)
}

///|
/// `GENL`
pub fn genl(xs : List[Term], th : Thm) -> Thm raise {
  @lib.itlist(gen, xs, th)
}

///|
/// `GEN_ALL`: generalize over all free variables not free in the
/// assumptions.
pub fn gen_all(th : Thm) -> Thm raise {
  let (asl, c) = @kernel.dest_thm(th)
  let vars = @lib.subtract(@kernel.frees(c), @kernel.freesl(asl))
  genl(vars, th)
}

// ---------------------------------------------------------------------------
// Existential quantification.
// ---------------------------------------------------------------------------

///|
pub fn mk_exists(v : Term, tm : Term) -> Term raise {
  @basics.mk_binder("?", v, tm)
}

///|
pub fn list_mk_exists(vs : List[Term], bod : Term) -> Term raise {
  @lib.itlist(mk_exists, vs, bod)
}

///|
let exists_p : Cell[Term] = tm_cell("EXISTS")

///|
let exists_x : Cell[Term] = tm_cell("EXISTS")

///|
/// `EXISTS`: from `|- t[s]` derive `|- ?x. t[x]` given `(?x. t[x], s)`.
pub fn exists_rule(etm : Term, stm : Term, th : Thm) -> Thm raise {
  let result = try {
    let (_, abs) = @kernel.dest_comb(etm)
    let bth = @equal.beta_conv(@kernel.mk_comb(abs, stm))
    let cth = pinst(
      @list.singleton((@kernel.type_of(stm), @kernel.aty)),
      @list.cons((abs, exists_p.get()), @list.singleton((stm, exists_x.get()))),
      thm_store.get("EXISTS"),
    )
    prove_hyp(@kernel.eq_mp(@equal.sym(bth), th), cth)
  } catch {
    Failure(_) => raise Failure("EXISTS")
    e => raise e
  }
  result
}

///|
/// `SIMPLE_EXISTS`
pub fn simple_exists(v : Term, th : Thm) -> Thm raise {
  exists_rule(mk_exists(v, @kernel.concl(th)), v, th)
}

///|
let choose_p : Cell[Term] = tm_cell("CHOOSE")

///|
let choose_q : Cell[Term] = tm_cell("CHOOSE")

///|
/// `CHOOSE`: from `|- ?x. p[x]` and `p[v] |- t` derive `|- t`.
pub fn choose_rule(v : Term, th1 : Thm, th2 : Thm) -> Thm raise {
  let result = try {
    let abs = @kernel.rand(@kernel.concl(th1))
    let (bv, bod) = @kernel.dest_abs(abs)
    let cmb = @kernel.mk_comb(abs, v)
    let pat = @kernel.vsubst(@list.singleton((v, bv)), bod)
    let th3 = @equal.conv_rule(@equal.beta_conv, @kernel.assume_rule(cmb))
    let th4 = gen(v, disch(cmb, mp(disch(pat, th2), th3)))
    let th5 = pinst(
      @list.singleton((@kernel.dest_var(v).1, @kernel.aty)),
      @list.cons(
        (abs, choose_p.get()),
        @list.singleton((@kernel.concl(th2), choose_q.get())),
      ),
      thm_store.get("CHOOSE"),
    )
    mp(mp(th5, th4), th1)
  } catch {
    Failure(_) => raise Failure("CHOOSE")
    e => raise e
  }
  result
}

///|
/// `SIMPLE_CHOOSE`
pub fn simple_choose(v : Term, th : Thm) -> Thm raise {
  choose_rule(
    v,
    @kernel.assume_rule(mk_exists(v, @lib.hd(@kernel.hyp(th)))),
    th,
  )
}

// ---------------------------------------------------------------------------
// Disjunction.
// ---------------------------------------------------------------------------

///|
pub fn mk_disj(l : Term, r : Term) -> Term raise {
  @basics.mk_binary("\\/", l, r)
}

///|
pub fn list_mk_disj(l : List[Term]) -> Term raise {
  @lib.end_itlist(mk_disj, l)
}

///|
let disj1_p : Cell[Term] = tm_cell("DISJ1")

///|
let disj1_q : Cell[Term] = tm_cell("DISJ1")

///|
/// `DISJ1`: from `|- p` derive `|- p \/ q`.
pub fn disj1(th : Thm, tm : Term) -> Thm raise {
  @kernel.eq_mp(
    @kernel.deduct_antisym_rule(
      th,
      @kernel.inst_rule(
        @list.cons(
          (@kernel.concl(th), disj1_p.get()),
          @list.singleton((tm, disj1_q.get())),
        ),
        thm_store.get("DISJ1"),
      ),
    ),
    th,
  ) catch {
    Failure(_) => raise Failure("DISJ1")
    e => raise e
  }
}

///|
let disj2_p : Cell[Term] = tm_cell("DISJ2")

///|
let disj2_q : Cell[Term] = tm_cell("DISJ2")

///|
/// `DISJ2`: from `|- q` derive `|- p \/ q`.
pub fn disj2(tm : Term, th : Thm) -> Thm raise {
  @kernel.eq_mp(
    @kernel.deduct_antisym_rule(
      th,
      @kernel.inst_rule(
        @list.cons(
          (tm, disj2_p.get()),
          @list.singleton((@kernel.concl(th), disj2_q.get())),
        ),
        thm_store.get("DISJ2"),
      ),
    ),
    th,
  ) catch {
    Failure(_) => raise Failure("DISJ2")
    e => raise e
  }
}

///|
let disj_cases_p : Cell[Term] = tm_cell("DISJ_CASES")

///|
let disj_cases_q : Cell[Term] = tm_cell("DISJ_CASES")

///|
let disj_cases_r : Cell[Term] = tm_cell("DISJ_CASES")

///|
/// `DISJ_CASES`: from `|- p \/ q`, `p |- r` and `q |- r` derive `|- r`.
pub fn disj_cases(th0 : Thm, th1 : Thm, th2 : Thm) -> Thm raise {
  let result = try {
    let c1 = @kernel.concl(th1)
    let c2 = @kernel.concl(th2)
    if !@basics.aconv(c1, c2) {
      raise Failure("DISJ_CASES")
    }
    let (l, r) = @basics.dest_disj(@kernel.concl(th0))
    let th = @kernel.inst_rule(
      @list.cons(
        (l, disj_cases_p.get()),
        @list.cons(
          (r, disj_cases_q.get()),
          @list.singleton((c1, disj_cases_r.get())),
        ),
      ),
      thm_store.get("DISJ_CASES"),
    )
    // `PROVE_HYP (DISCH r th2) (PROVE_HYP (DISCH l th1) (EQ_MP ...))`:
    // arguments right to left.
    let inner = prove_hyp(
      disch(l, th1),
      @kernel.eq_mp(@kernel.deduct_antisym_rule(th0, th), th0),
    )
    prove_hyp(disch(r, th2), inner)
  } catch {
    Failure(_) => raise Failure("DISJ_CASES")
    e => raise e
  }
  result
}

///|
/// `SIMPLE_DISJ_CASES`
pub fn simple_disj_cases(th1 : Thm, th2 : Thm) -> Thm raise {
  disj_cases(
    @kernel.assume_rule(
      mk_disj(@lib.hd(@kernel.hyp(th1)), @lib.hd(@kernel.hyp(th2))),
    ),
    th1,
    th2,
  )
}

// ---------------------------------------------------------------------------
// Negation and falsity.
// ---------------------------------------------------------------------------

///|
let mk_neg_tm : Cell[Term] = tm_cell("mk_neg")

///|
pub fn mk_neg(tm : Term) -> Term raise {
  @kernel.mk_comb(mk_neg_tm.get(), tm) catch {
    Failure(_) => raise Failure("mk_neg")
    e => raise e
  }
}

///|
let not_elim_p : Cell[Term] = tm_cell("NOT_ELIM")

///|
/// `NOT_ELIM`: from `|- ~p` derive `|- p ==> F`.
pub fn not_elim(th : Thm) -> Thm raise {
  @kernel.eq_mp(
    @kernel.inst_rule(
      @list.singleton((@kernel.rand(@kernel.concl(th)), not_elim_p.get())),
      thm_store.get("NOT_ELIM"),
    ),
    th,
  ) catch {
    Failure(_) => raise Failure("NOT_ELIM")
    e => raise e
  }
}

///|
let not_intro_p : Cell[Term] = tm_cell("NOT_INTRO")

///|
/// `NOT_INTRO`: from `|- p ==> F` derive `|- ~p`.
pub fn not_intro(th : Thm) -> Thm raise {
  @kernel.eq_mp(
    @kernel.inst_rule(
      @list.singleton(
        (@kernel.rand(@kernel.rator(@kernel.concl(th))), not_intro_p.get()),
      ),
      thm_store.get("NOT_INTRO"),
    ),
    th,
  ) catch {
    Failure(_) => raise Failure("NOT_INTRO")
    e => raise e
  }
}

///|
let eqf_intro_p : Cell[Term] = tm_cell("EQF_INTRO")

///|
/// `EQF_INTRO`: from `|- ~p` derive `|- p = F`.
pub fn eqf_intro(th : Thm) -> Thm raise {
  mp(
    @kernel.inst_rule(
      @list.singleton((@kernel.rand(@kernel.concl(th)), eqf_intro_p.get())),
      thm_store.get("EQF_INTRO"),
    ),
    th,
  ) catch {
    Failure(_) => raise Failure("EQF_INTRO")
    e => raise e
  }
}

///|
let eqf_elim_p : Cell[Term] = tm_cell("EQF_ELIM")

///|
/// `EQF_ELIM`: from `|- p = F` derive `|- ~p`.
pub fn eqf_elim(th : Thm) -> Thm raise {
  mp(
    @kernel.inst_rule(
      @list.singleton(
        (@kernel.rand(@kernel.rator(@kernel.concl(th))), eqf_elim_p.get()),
      ),
      thm_store.get("EQF_ELIM"),
    ),
    th,
  ) catch {
    Failure(_) => raise Failure("EQF_ELIM")
    e => raise e
  }
}

///|
let contr_p : Cell[Term] = tm_cell("CONTR")

///|
let contr_f_tm : Cell[Term] = tm_cell("CONTR")

///|
/// `CONTR`: from `|- F` derive `|- tm`.
pub fn contr(tm : Term, th : Thm) -> Thm raise {
  if @kernel.concl(th) != contr_f_tm.get() {
    raise Failure("CONTR")
  }
  @kernel.eq_mp(
    @kernel.deduct_antisym_rule(
      th,
      @kernel.inst_rule(
        @list.singleton((tm, contr_p.get())),
        thm_store.get("CONTR"),
      ),
    ),
    th,
  )
}

// ---------------------------------------------------------------------------
// Unique existence.
// ---------------------------------------------------------------------------

///|
pub fn mk_uexists(v : Term, tm : Term) -> Term raise {
  @basics.mk_binder("?!", v, tm)
}

///|
let existence_p : Cell[Term] = tm_cell("EXISTENCE")

///|
/// `EXISTENCE`: from `|- ?!x. p[x]` derive `|- ?x. p[x]`.
pub fn existence(th : Thm) -> Thm raise {
  let result = try {
    let abs = @kernel.rand(@kernel.concl(th))
    let ty = @kernel.dest_var(@basics.bndvar(abs)).1
    mp(
      pinst(
        @list.singleton((ty, @kernel.aty)),
        @list.singleton((abs, existence_p.get())),
        thm_store.get("EXISTENCE"),
      ),
      th,
    )
  } catch {
    Failure(_) => raise Failure("EXISTENCE")
    e => raise e
  }
  result
}

// ---------------------------------------------------------------------------
// Verbose quantifier syntax.
// ---------------------------------------------------------------------------

///|
/// Install the word spellings `exists`, `existsunique`, `true` and `false`
/// of `?`, `?!`, `T` and `F`: fixed syntax, set once at load. `forall` is
/// the canonical constant name and needs no alias.
fn set_verbose_symbols() -> Unit raise {
  for b in ["exists", "existsunique"] {
    @printer.parse_as_binder(b)
  }
  @preterm.override_interface("true", @term_syntax.parse_term("true"))
  @preterm.override_interface("false", @term_syntax.parse_term("false"))
  @preterm.override_interface(
    "exists",
    @term_syntax.parse_term("(op_q : ((A) -> Bool) -> Bool)"),
  )
  @preterm.override_interface(
    "existsunique",
    @term_syntax.parse_term("(op_q_bang : ((A) -> Bool) -> Bool)"),
  )
}

// ---------------------------------------------------------------------------
// Load-time steps, in upstream order.
// ---------------------------------------------------------------------------

///|
fn nbd(t : Term) -> Thm raise {
  @kernel.new_basic_definition(t)
}

///|
fn rand_beta(th : Thm) -> Thm raise {
  @equal.conv_rule(@equal.rand_conv(@equal.beta_conv), th)
}

///|
fn load_steps() -> Unit raise {
  // Parse status of the logical constants.
  @printer.parse_as_prefix("~")
  @printer.parse_as_binder("\\")
  @printer.parse_as_binder("forall")
  @printer.parse_as_binder("?")
  @printer.parse_as_binder("?!")
  @printer.parse_as_infix("==>", (4, "right"))
  @printer.parse_as_infix("\\/", (6, "right"))
  @printer.parse_as_infix("/\\", (8, "right"))
  @printer.parse_as_infix("<=>", (2, "right"))
  @preterm.override_interface(
    "<=>",
    @term_syntax.parse_term("(op_eq : (Bool, Bool) -> Bool)"),
  )
  @printer.parse_as_infix("=", (12, "right"))
  mk_iff_eq_tm.set(@term_syntax.parse_term("(op_eq : (Bool, Bool) -> Bool)"))
  // T
  thm_store.set(
    "T_DEF",
    nbd(
      @term_syntax.parse_term(
        "(T : Bool) == (((p : Bool) => p) == ((p : Bool) => p))",
      ),
    ),
  )
  // `EQ_MP (SYM T_DEF) (REFL `\p:bool. p`)`: arguments right to left.
  let refl_id = @kernel.refl(@term_syntax.parse_term("(p : Bool) => p"))
  thm_store.set(
    "TRUTH",
    @kernel.eq_mp(@equal.sym(thm_store.get("T_DEF")), refl_id),
  )
  let t = @term_syntax.parse_term("(t : Bool)")
  eqt_intro_t.set(t)
  {
    let th1 = @kernel.deduct_antisym_rule(
      @kernel.assume_rule(t),
      thm_store.get("TRUTH"),
    )
    let th2 = eqt_elim(@kernel.assume_rule(@kernel.concl(th1)))
    thm_store.set("EQT_INTRO", @kernel.deduct_antisym_rule(th2, th1))
  }
  // /\
  thm_store.set(
    "AND_DEF",
    nbd(
      @term_syntax.parse_term(
        "(op_slash_bslash : (Bool, Bool) -> Bool) == ((p : Bool) => (q : Bool) => ((f : (Bool, Bool) -> Bool) => f(p, q)) == ((f : (Bool, Bool) -> Bool) => f(true, true)))",
      ),
    ),
  )
  {
    let f = @term_syntax.parse_term("(f : (Bool, Bool) -> Bool)")
    let p = @term_syntax.parse_term("(p : Bool)")
    let qv = @term_syntax.parse_term("(q : Bool)")
    let pth1 = {
      let th1 = rand_beta(@equal.ap_thm(thm_store.get("AND_DEF"), p))
      let th2 = rand_beta(@equal.ap_thm(th1, qv))
      let th3 = @kernel.eq_mp(th2, @kernel.assume_rule(mk_conj(p, qv)))
      eqt_elim(
        @equal.beta_rule(
          @equal.ap_thm(
            th3,
            @term_syntax.parse_term("(p : Bool) => (q : Bool) => q"),
          ),
        ),
      )
    }
    let pth2 = {
      let pth = @kernel.assume_rule(p)
      let qth = @kernel.assume_rule(qv)
      let r = eqt_intro(qth)
      let th1 = @kernel.mk_comb_rule(@equal.ap_term(f, eqt_intro(pth)), r)
      let th2 = @kernel.abs_rule(f, th1)
      let th3 = @equal.beta_rule(
        @equal.ap_thm(@equal.ap_thm(thm_store.get("AND_DEF"), p), qv),
      )
      @kernel.eq_mp(@equal.sym(th3), th2)
    }
    conj_p.set(p)
    conj_q.set(qv)
    thm_store.set("CONJ", @kernel.deduct_antisym_rule(pth1, pth2))
  }
  let conjunct_pth = (cp : Cell[Term], cq : Cell[Term], sel : () -> Term raise) => {
    let p = @term_syntax.parse_term("(P : Bool)")
    let qv = @term_syntax.parse_term("(Q : Bool)")
    cp.set(p)
    cq.set(qv)
    let th1 = rand_beta(@equal.ap_thm(thm_store.get("AND_DEF"), p))
    let th2 = rand_beta(@equal.ap_thm(th1, qv))
    let th3 = @kernel.eq_mp(th2, @kernel.assume_rule(mk_conj(p, qv)))
    eqt_elim(@equal.beta_rule(@equal.ap_thm(th3, sel())))
  }
  thm_store.set(
    "CONJUNCT1",
    conjunct_pth(conjunct1_p, conjunct1_q, () => {
      @term_syntax.parse_term("(p : Bool) => (q : Bool) => p")
    }),
  )
  thm_store.set(
    "CONJUNCT2",
    conjunct_pth(conjunct2_p, conjunct2_q, () => {
      @term_syntax.parse_term("(p : Bool) => (q : Bool) => q")
    }),
  )
  // ==>
  thm_store.set(
    "IMP_DEF",
    nbd(
      @term_syntax.parse_term(
        "(op_eq_eq_gt : (Bool, Bool) -> Bool) == ((p : Bool) => (q : Bool) => (p && q) == p)",
      ),
    ),
  )
  {
    let p = @term_syntax.parse_term("(p : Bool)")
    let qv = @term_syntax.parse_term("(q : Bool)")
    let pth = {
      let th1 = @equal.beta_rule(
        @equal.ap_thm(@equal.ap_thm(thm_store.get("IMP_DEF"), p), qv),
      )
      let th2 = conj(@kernel.assume_rule(p), @kernel.assume_rule(qv))
      let th3 = conjunct1(@kernel.assume_rule(mk_conj(p, qv)))
      @kernel.eq_mp(@equal.sym(th1), @kernel.deduct_antisym_rule(th2, th3))
    }
    let qth = {
      let th1 = @equal.beta_rule(
        @equal.ap_thm(@equal.ap_thm(thm_store.get("IMP_DEF"), p), qv),
      )
      let th2 = @kernel.eq_mp(th1, @kernel.assume_rule(mk_imp(p, qv)))
      conjunct2(@kernel.eq_mp(@equal.sym(th2), @kernel.assume_rule(p)))
    }
    mp_p.set(p)
    mp_q.set(qv)
    thm_store.set("MP", @kernel.deduct_antisym_rule(pth, qth))
  }
  {
    let p = @term_syntax.parse_term("(p : Bool)")
    let qv = @term_syntax.parse_term("(q : Bool)")
    disch_p.set(p)
    disch_q.set(qv)
    thm_store.set(
      "DISCH",
      @equal.sym(
        @equal.beta_rule(
          @equal.ap_thm(@equal.ap_thm(thm_store.get("IMP_DEF"), p), qv),
        ),
      ),
    )
  }
  {
    let p = @term_syntax.parse_term("(p : Bool)")
    let qv = @term_syntax.parse_term("(q : Bool)")
    let imp_tm = @term_syntax.parse_term("op_eq_eq_gt")
    let pq = mk_imp(p, qv)
    let qp = mk_imp(qv, p)
    let (pth1, pth2) = conj_pair(@kernel.assume_rule(mk_conj(pq, qp)))
    let pth3 = @kernel.deduct_antisym_rule(undisch(pth2), undisch(pth1))
    let pth4 = disch_all(@kernel.assume_rule(qv))
    let pth5 = @kernel.assume_rule(@basics.mk_eq(p, qv))
    // `CONJ a b`: arguments right to left.
    let b = @kernel.eq_mp(
      @equal.sym(@equal.ap_term(@kernel.mk_comb(imp_tm, qv), pth5)),
      pth4,
    )
    let a = @kernel.eq_mp(
      @equal.sym(@equal.ap_thm(@equal.ap_term(imp_tm, pth5), qv)),
      pth4,
    )
    let pth6 = conj(a, b)
    imp_antisym_p.set(p)
    imp_antisym_q.set(qv)
    thm_store.set("IMP_ANTISYM_RULE", @kernel.deduct_antisym_rule(pth6, pth3))
  }
  {
    let peq = @term_syntax.parse_term("(p : Bool) == (q : Bool)")
    let (p, qv) = dest_iff(peq)
    let pth1 = disch(
      peq,
      disch(p, @kernel.eq_mp(@kernel.assume_rule(peq), @kernel.assume_rule(p))),
    )
    let pth2 = disch(
      peq,
      disch(
        qv,
        @kernel.eq_mp(
          @equal.sym(@kernel.assume_rule(peq)),
          @kernel.assume_rule(qv),
        ),
      ),
    )
    eq_imp_p.set(p)
    eq_imp_q.set(qv)
    thm_store.set("eq_imp_pth1", pth1)
    thm_store.set("eq_imp_pth2", pth2)
  }
  {
    let pq = @term_syntax.parse_term("(p : Bool) → (q : Bool)")
    let qr = @term_syntax.parse_term("(q : Bool) → (r : Bool)")
    let (p, qv) = @basics.dest_imp(pq)
    let r = @kernel.rand(qr)
    let pth = @lib.itlist(
      disch,
      @list.cons(pq, @list.cons(qr, @list.singleton(p))),
      mp(
        @kernel.assume_rule(qr),
        mp(@kernel.assume_rule(pq), @kernel.assume_rule(p)),
      ),
    )
    imp_trans_p.set(p)
    imp_trans_q.set(qv)
    imp_trans_r.set(r)
    thm_store.set("IMP_TRANS", pth)
  }
  // forall
  thm_store.set(
    "FORALL_DEF",
    nbd(
      @term_syntax.parse_term(
        "(forall : ((A) -> Bool) -> Bool) == ((P : (A) -> Bool) => P == ((x : A) => true))",
      ),
    ),
  )
  {
    let p = @term_syntax.parse_term("(P : (A) -> Bool)")
    let x = @term_syntax.parse_term("(x : A)")
    // `EQ_MP (AP_THM FORALL_DEF `P`) (ASSUME `(!)P`)`: right to left.
    let a = @kernel.assume_rule(
      @term_syntax.parse_term("forall((P : (A) -> Bool))"),
    )
    let th1 = @kernel.eq_mp(
      @equal.ap_thm(
        thm_store.get("FORALL_DEF"),
        @term_syntax.parse_term("(P : (A) -> Bool)"),
      ),
      a,
    )
    let xv = @term_syntax.parse_term("(x : A)")
    let th2 = @equal.ap_thm(@equal.conv_rule(@equal.beta_conv, th1), xv)
    let th3 = rand_beta(th2)
    spec_p.set(p)
    spec_x.set(x)
    thm_store.set("SPEC", disch_all(eqt_elim(th3)))
  }
  thm_store.set(
    "GEN",
    @equal.sym(
      rand_beta(
        @equal.ap_thm(
          thm_store.get("FORALL_DEF"),
          @term_syntax.parse_term("(P : (A) -> Bool)"),
        ),
      ),
    ),
  )
  // ?
  thm_store.set(
    "EXISTS_DEF",
    nbd(
      @term_syntax.parse_term(
        "(op_q : ((A) -> Bool) -> Bool) == ((P : (A) -> Bool) => ∀ q : Bool, (∀ x : A, P(x) → q) → q)",
      ),
    ),
  )
  {
    let p = @term_syntax.parse_term("(P : (A) -> Bool)")
    let x = @term_syntax.parse_term("(x : A)")
    let th1 = rand_beta(@equal.ap_thm(thm_store.get("EXISTS_DEF"), p))
    // `SPEC `x:A` (ASSUME `!x:A. P x ==> Q`)`: right to left.
    let a = @kernel.assume_rule(
      @term_syntax.parse_term("∀ x : A, (P : (A) -> Bool)(x) → (Q : Bool)"),
    )
    let th2 = spec(@term_syntax.parse_term("(x : A)"), a)
    // `DISCH `!x. ...` (MP th2 (ASSUME `(P:A->bool) x`))`: right to left.
    let m = mp(
      th2,
      @kernel.assume_rule(@term_syntax.parse_term("(P : (A) -> Bool)((x : A))")),
    )
    let th3 = disch(
      @term_syntax.parse_term("∀ x : A, (P : (A) -> Bool)(x) → (Q : Bool)"),
      m,
    )
    // `EQ_MP (SYM th1) (GEN `Q:bool` th3)`: right to left.
    let g = gen(@term_syntax.parse_term("(Q : Bool)"), th3)
    exists_p.set(p)
    exists_x.set(x)
    thm_store.set("EXISTS", @kernel.eq_mp(@equal.sym(th1), g))
  }
  {
    let p = @term_syntax.parse_term("(P : (A) -> Bool)")
    let qv = @term_syntax.parse_term("(Q : Bool)")
    let th1 = rand_beta(@equal.ap_thm(thm_store.get("EXISTS_DEF"), p))
    let u = undisch(eq_imp_rule(th1).0)
    let th2 = spec(@term_syntax.parse_term("(Q : Bool)"), u)
    let u2 = undisch(th2)
    choose_p.set(p)
    choose_q.set(qv)
    thm_store.set(
      "CHOOSE",
      disch_all(disch(@term_syntax.parse_term("op_q((P : (A) -> Bool))"), u2)),
    )
  }
  // \/
  thm_store.set(
    "OR_DEF",
    nbd(
      @term_syntax.parse_term(
        "(op_bslash_slash : (Bool, Bool) -> Bool) == ((p : Bool) => (q : Bool) => ∀ r : Bool, (p → r) → (q → r) → r)",
      ),
    ),
  )
  let disj_pth = (left : Bool) => {
    let p = @term_syntax.parse_term("(P : Bool)")
    let qv = @term_syntax.parse_term("(Q : Bool)")
    let th1 = rand_beta(
      @equal.ap_thm(
        thm_store.get("OR_DEF"),
        @term_syntax.parse_term("(P : Bool)"),
      ),
    )
    let th2 = rand_beta(
      @equal.ap_thm(th1, @term_syntax.parse_term("(Q : Bool)")),
    )
    // `MP (ASSUME `X ==> t`) (ASSUME `X:bool`)`: right to left.
    let x_t = if left {
      @term_syntax.parse_term("(P : Bool)")
    } else {
      @term_syntax.parse_term("(Q : Bool)")
    }
    let ax = @kernel.assume_rule(x_t)
    let imp_t = if left {
      @term_syntax.parse_term("(P : Bool) → (t : Bool)")
    } else {
      @term_syntax.parse_term("(Q : Bool) → (t : Bool)")
    }
    let th3 = mp(@kernel.assume_rule(imp_t), ax)
    // `GEN `t` (DISCH `P ==> t` (DISCH `Q ==> t` th3))`: innermost first.
    let d1 = disch(@term_syntax.parse_term("(Q : Bool) → (t : Bool)"), th3)
    let d2 = disch(@term_syntax.parse_term("(P : Bool) → (t : Bool)"), d1)
    let th4 = gen(@term_syntax.parse_term("(t : Bool)"), d2)
    (p, qv, @kernel.eq_mp(@equal.sym(th2), th4))
  }
  {
    let (p, qv, pth) = disj_pth(true)
    disj1_p.set(p)
    disj1_q.set(qv)
    thm_store.set("DISJ1", pth)
  }
  {
    let (p, qv, pth) = disj_pth(false)
    disj2_p.set(p)
    disj2_q.set(qv)
    thm_store.set("DISJ2", pth)
  }
  {
    let p = @term_syntax.parse_term("(P : Bool)")
    let qv = @term_syntax.parse_term("(Q : Bool)")
    let r = @term_syntax.parse_term("(R : Bool)")
    let th1 = rand_beta(
      @equal.ap_thm(
        thm_store.get("OR_DEF"),
        @term_syntax.parse_term("(P : Bool)"),
      ),
    )
    let th2 = rand_beta(
      @equal.ap_thm(th1, @term_syntax.parse_term("(Q : Bool)")),
    )
    let e = @kernel.eq_mp(
      th2,
      @kernel.assume_rule(@term_syntax.parse_term("(P : Bool) || (Q : Bool)")),
    )
    let th3 = spec(@term_syntax.parse_term("(R : Bool)"), e)
    disj_cases_p.set(p)
    disj_cases_q.set(qv)
    disj_cases_r.set(r)
    thm_store.set("DISJ_CASES", undisch(undisch(th3)))
  }
  // F and ~
  thm_store.set(
    "F_DEF",
    nbd(@term_syntax.parse_term("(F : Bool) == (∀ p : Bool, p)")),
  )
  thm_store.set(
    "NOT_DEF",
    nbd(
      @term_syntax.parse_term(
        "(op_tilde : (Bool) -> Bool) == ((p : Bool) => p → false)",
      ),
    ),
  )
  mk_neg_tm.set(@term_syntax.parse_term("op_tilde"))
  {
    let p = @term_syntax.parse_term("(P : Bool)")
    not_elim_p.set(p)
    thm_store.set(
      "NOT_ELIM",
      rand_beta(@equal.ap_thm(thm_store.get("NOT_DEF"), p)),
    )
  }
  {
    let p = @term_syntax.parse_term("(P : Bool)")
    not_intro_p.set(p)
    thm_store.set(
      "NOT_INTRO",
      @equal.sym(rand_beta(@equal.ap_thm(thm_store.get("NOT_DEF"), p))),
    )
  }
  {
    let p = @term_syntax.parse_term("(P : Bool)")
    let th1 = not_elim(
      @kernel.assume_rule(@term_syntax.parse_term("!(P : Bool)")),
    )
    // `DISCH `F` (SPEC P (EQ_MP F_DEF (ASSUME `F`)))`: right to left.
    let s = spec(
      p,
      @kernel.eq_mp(
        thm_store.get("F_DEF"),
        @kernel.assume_rule(@term_syntax.parse_term("false")),
      ),
    )
    let th2 = disch(@term_syntax.parse_term("false"), s)
    eqf_intro_p.set(p)
    thm_store.set("EQF_INTRO", disch_all(imp_antisym_rule(th1, th2)))
  }
  {
    let p = @term_syntax.parse_term("(P : Bool)")
    // `EQ_MP (ASSUME `P = F`) (ASSUME `P:bool`)`: right to left.
    let ap = @kernel.assume_rule(@term_syntax.parse_term("(P : Bool)"))
    let th1 = @kernel.eq_mp(
      @kernel.assume_rule(@term_syntax.parse_term("(P : Bool) == false")),
      ap,
    )
    let e = @kernel.eq_mp(thm_store.get("F_DEF"), th1)
    let th2 = disch(p, spec(@term_syntax.parse_term("false"), e))
    eqf_elim_p.set(p)
    thm_store.set("EQF_ELIM", disch_all(not_intro(th2)))
  }
  {
    let p = @term_syntax.parse_term("(P : Bool)")
    let f_tm = @term_syntax.parse_term("false")
    contr_p.set(p)
    contr_f_tm.set(f_tm)
    thm_store.set(
      "CONTR",
      spec(
        p,
        @kernel.eq_mp(
          thm_store.get("F_DEF"),
          @kernel.assume_rule(@term_syntax.parse_term("false")),
        ),
      ),
    )
  }
  // ?!
  thm_store.set(
    "EXISTS_UNIQUE_DEF",
    nbd(
      @term_syntax.parse_term(
        "(op_q_bang : ((A) -> Bool) -> Bool) == ((P : (A) -> Bool) => op_q(P) && (∀ x : A, ∀ y : A, P(x) && P(y) → x == y))",
      ),
    ),
  )
  {
    let p = @term_syntax.parse_term("(P : (A) -> Bool)")
    let th1 = rand_beta(@equal.ap_thm(thm_store.get("EXISTS_UNIQUE_DEF"), p))
    let th2 = undisch(eq_imp_rule(th1).0)
    existence_p.set(p)
    thm_store.set("EXISTENCE", disch_all(conjunct1(th2)))
  }
  set_verbose_symbols()
}

// Translated from upstream canon.ml; edit this file directly.

///|
/// PRESIMP_CONV
fn step_1() -> Unit raise {
  presimp_conv_c.set(
    @simp.gen_rewrite_conv(
      @equal.top_depth_conv,
      @list.List([
        @class.thm("NOT_CLAUSES"),
        @theorems.thm("AND_CLAUSES"),
        @theorems.thm("OR_CLAUSES"),
        @theorems.thm("IMP_CLAUSES"),
        @theorems.thm("EQ_CLAUSES"),
        @theorems.thm("FORALL_SIMP"),
        @theorems.thm("EXISTS_SIMP"),
        @theorems.thm("EXISTS_OR_THM"),
        @theorems.thm("FORALL_AND_THM"),
        @theorems.thm("LEFT_EXISTS_AND_THM"),
        @theorems.thm("RIGHT_EXISTS_AND_THM"),
        @class.thm("LEFT_FORALL_OR_THM"),
        @class.thm("RIGHT_FORALL_OR_THM"),
      ]),
    ),
  )
}

///|
let presimp_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new("PRESIMP_CONV")

///|
/// `PRESIMP_CONV`
pub fn presimp_conv(x : @kernel.Term) -> @kernel.Thm raise {
  presimp_conv_c.get()(x)
}

///|
fn conj_aci_mk_fun(
  th : @kernel.Thm,
  fn_ : @lib.Func[@kernel.Term, @kernel.Thm],
) -> @lib.Func[@kernel.Term, @kernel.Thm] raise {
  let tm = @kernel.concl(th)
  if @basics.is_conj(tm) {
    let (th1, th2) = @bool.conj_pair(th)
    conj_aci_mk_fun(th1, conj_aci_mk_fun(th2, fn_))
  } else {
    @lib.update(tm, th, fn_)
  }
}

///|
fn conj_aci_use_fun(
  fn_ : @lib.Func[@kernel.Term, @kernel.Thm],
  tm : @kernel.Term,
) -> @kernel.Thm raise {
  if @basics.is_conj(tm) {
    let (l, r) = @basics.dest_conj(tm)
    let rth = conj_aci_use_fun(fn_, r)
    @bool.conj(conj_aci_use_fun(fn_, l), rth)
  } else {
    @lib.apply(fn_, tm)
  }
}

///|
/// `CONJ_ACI_RULE`
pub fn conj_aci_rule(fm : @kernel.Term) -> @kernel.Thm raise {
  let (p, p_p) = @kernel.dest_eq(fm)
  if p == p_p {
    @kernel.refl(p)
  } else {
    let th = conj_aci_use_fun(
      conj_aci_mk_fun(@kernel.assume_rule(p), @lib.undefined()),
      p_p,
    )
    let th_p = conj_aci_use_fun(
      conj_aci_mk_fun(@kernel.assume_rule(p_p), @lib.undefined()),
      p,
    )
    let disch_p = @bool.disch_all(th_p)
    @bool.imp_antisym_rule(@bool.disch_all(th), disch_p)
  }
}

///|
/// DISJ_ACI_RULE
fn step_3() -> Unit raise {
  let pth_left = @bool.undisch(
    @class.taut(@term_syntax.parse_term("!((a : Bool) || (b : Bool)) → !a")),
  )
  let pth_right = @bool.undisch(
    @class.taut(@term_syntax.parse_term("!((a : Bool) || (b : Bool)) → !b")),
  )
  let pth = @lib.repeat(
    @bool.undisch,
    @class.taut(
      @term_syntax.parse_term("!(a : Bool) → !(b : Bool) → !(a || b)"),
    ),
  )
  let pth_neg = @bool.undisch(
    @class.taut(
      @term_syntax.parse_term("!(a : Bool) == !(b : Bool) → a == b"),
    ),
  )
  let a_tm = @term_syntax.parse_term("(a : Bool)")
  let b_tm = @term_syntax.parse_term("(b : Bool)")
  fn not_disj_pair(th : @kernel.Thm) -> (@kernel.Thm, @kernel.Thm) raise {
    let (p, q) = @basics.dest_disj(@kernel.rand(@kernel.concl(th)))
    let ilist = @list.List([(p, a_tm), (q, b_tm)])
    let rth = @bool.prove_hyp(th, @kernel.inst_rule(ilist, pth_right))
    (@bool.prove_hyp(th, @kernel.inst_rule(ilist, pth_left)), rth)
  }
  fn not_disj(th1 : @kernel.Thm) -> (@kernel.Thm) -> @kernel.Thm raise {
    fn(th2 : @kernel.Thm) -> @kernel.Thm raise {
      let b_pair = (@kernel.rand(@kernel.concl(th2)), b_tm)
      let th3 = @kernel.inst_rule(
        @list.List([(@kernel.rand(@kernel.concl(th1)), a_tm), b_pair]),
        pth,
      )
      @bool.prove_hyp(th1, @bool.prove_hyp(th2, th3))
    }
  }
  disj_aci_rule_c.set(fn(fm : @kernel.Term) -> @kernel.Thm raise {
    let (p, p_p) = @kernel.dest_eq(fm)
    if p == p_p {
      @kernel.refl(p)
    } else {
      let th = disj_aci_use_fun(
        not_disj,
        disj_aci_mk_fun(
          not_disj_pair,
          @kernel.assume_rule(@bool.mk_neg(p)),
          @lib.undefined(),
        ),
        p_p,
      )
      let th_p = disj_aci_use_fun(
        not_disj,
        disj_aci_mk_fun(
          not_disj_pair,
          @kernel.assume_rule(@bool.mk_neg(p_p)),
          @lib.undefined(),
        ),
        p,
      )
      let disch_p = @bool.disch_all(th_p)
      let th1 = @bool.imp_antisym_rule(@bool.disch_all(th), disch_p)
      @bool.prove_hyp(
        th1,
        @kernel.inst_rule(@list.List([(p, a_tm), (p_p, b_tm)]), pth_neg),
      )
    }
  })
}

///|
let disj_aci_rule_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new(
  "DISJ_ACI_RULE",
)

///|
/// `DISJ_ACI_RULE`
pub fn disj_aci_rule(x : @kernel.Term) -> @kernel.Thm raise {
  disj_aci_rule_c.get()(x)
}

///|
fn disj_aci_mk_fun(
  not_disj_pair : (@kernel.Thm) -> (@kernel.Thm, @kernel.Thm) raise,
  th : @kernel.Thm,
  fn_ : @lib.Func[@kernel.Term, @kernel.Thm],
) -> @lib.Func[@kernel.Term, @kernel.Thm] raise {
  let tm = @kernel.rand(@kernel.concl(th))
  if @basics.is_disj(tm) {
    let (th1, th2) = not_disj_pair(th)
    disj_aci_mk_fun(
      not_disj_pair,
      th1,
      disj_aci_mk_fun(not_disj_pair, th2, fn_),
    )
  } else {
    @lib.update(tm, th, fn_)
  }
}

///|
fn disj_aci_use_fun(
  not_disj : (@kernel.Thm) -> (@kernel.Thm) -> @kernel.Thm raise,
  fn_ : @lib.Func[@kernel.Term, @kernel.Thm],
  tm : @kernel.Term,
) -> @kernel.Thm raise {
  if @basics.is_disj(tm) {
    let (l, r) = @basics.dest_disj(tm)
    let rth = disj_aci_use_fun(not_disj, fn_, r)
    not_disj(disj_aci_use_fun(not_disj, fn_, l))(rth)
  } else {
    @lib.apply(fn_, tm)
  }
}

///|
/// `CONJ_CANON_CONV`
pub fn conj_canon_conv(tm : @kernel.Term) -> @kernel.Thm raise {
  let tm_p = @bool.list_mk_conj(@lib.setify(@basics.conjuncts(tm)))
  conj_aci_rule(@basics.mk_eq(tm, tm_p))
}

///|
/// `DISJ_CANON_CONV`
pub fn disj_canon_conv(tm : @kernel.Term) -> @kernel.Thm raise {
  let tm_p = @bool.list_mk_disj(@lib.setify(@basics.disjuncts(tm)))
  disj_aci_rule(@basics.mk_eq(tm, tm_p))
}

///|
priv struct NnfCtx {
  and_tm : @kernel.Term
  or_tm : @kernel.Term
  p_tm : @kernel.Term
  q_tm : @kernel.Term
  pth_imp : @kernel.Thm
  nnf_dconv : (
    Bool,
    (@kernel.Term) -> (@kernel.Thm, @kernel.Thm) raise,
    @kernel.Term,
  ) -> (@kernel.Thm, @kernel.Thm) raise
  pth_eq_p : @kernel.Thm
  pth_eq : @kernel.Thm
  pth_exu : @kernel.Thm
  not_tm : @kernel.Term
  pth_not_and : @kernel.Thm
  pth_not_or : @kernel.Thm
  pth_not_imp : @kernel.Thm
  pth_not_eq_p : @kernel.Thm
  pth_not_eq : @kernel.Thm
  pth_not_forall : @kernel.Thm
  pth_not_exists : @kernel.Thm
  pth_not_exu : @kernel.Thm
  pth_not_not : @kernel.Thm
}

///|
/// GEN_NNF_CONV
fn step_4() -> Unit raise {
  let and_tm = @term_syntax.parse_term("op_slash_bslash")
  let or_tm = @term_syntax.parse_term("op_bslash_slash")
  let not_tm = @term_syntax.parse_term("op_tilde")
  let pth_not_not = @class.taut(@term_syntax.parse_term("!!(p : Bool) == p"))
  let pth_not_and = @class.taut(
    @term_syntax.parse_term("!((p : Bool) && (q : Bool)) == (!p || !q)"),
  )
  let pth_not_or = @class.taut(
    @term_syntax.parse_term("!((p : Bool) || (q : Bool)) == (!p && !q)"),
  )
  let pth_imp = @class.taut(
    @term_syntax.parse_term("((p : Bool) → (q : Bool)) == (!p || q)"),
  )
  let pth_not_imp = @class.taut(
    @term_syntax.parse_term("!((p : Bool) → (q : Bool)) == (p && !q)"),
  )
  let pth_eq = @class.taut(
    @term_syntax.parse_term(
      "((p : Bool) == (q : Bool)) == (p && q || !p && !q)",
    ),
  )
  let pth_not_eq = @class.taut(
    @term_syntax.parse_term(
      "!((p : Bool) == (q : Bool)) == (p && !q || !p && q)",
    ),
  )
  let pth_eq_p = @class.taut(
    @term_syntax.parse_term(
      "((p : Bool) == (q : Bool)) == ((p || !q) && (!p || q))",
    ),
  )
  let pth_not_eq_p = @class.taut(
    @term_syntax.parse_term(
      "!((p : Bool) == (q : Bool)) == ((p || q) && (!p || !q))",
    ),
  )
  let t36 = @simp.rewrite_tac(
    @list.List([@theorems.thm("CONJ_ASSOC"), @theorems.thm("EQ_SYM_EQ")]),
  )
  let t35 = @simp.rewrite_tac(
    @list.List([
      @class.thm("NOT_EXISTS_THM"),
      @class.thm("NOT_FORALL_THM"),
      @bool.thm("EXISTS_UNIQUE_DEF"),
      @class.thm("DE_MORGAN_THM"),
      @class.thm("NOT_IMP"),
    ]),
  )
  let t34 = @simp.gen_rewrite_tac(
    c => @equal.land_conv(@equal.rand_conv(@equal.rand_conv(c))),
    @list.singleton(@equal.gsym(@class.thm("ETA_AX"))),
  )
  let t37 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.conj_tac), t34),
      t35,
    ),
    t36,
  )
  gen_nnf_conv_c.set(
    match
      @bool.conjuncts_rule(
        @tactics.prove(
          @term_syntax.parse_term(
            "!forall((P : (A) -> Bool)) == (∃ x : A, !P(x)) && !op_q(P) == (∀ x : A, !P(x)) && !existsunique(P) == ((∀ x : A, !P(x)) || (∃ x : A, ∃ y : A, P(x) && P(y) && !(y == x)))",
          ),
          t37,
        ),
      ) {
      More(
        pth_not_forall,
        tail=More(pth_not_exists, tail=More(pth_not_exu, tail=Empty)),
      ) => {
        let t47 = @simp.rewrite_tac(@list.singleton(@theorems.thm("EQ_SYM_EQ")))
        let t46 = @simp.rewrite_tac(
          @list.List([
            @bool.thm("EXISTS_UNIQUE_DEF"),
            @class.taut(
              @term_syntax.parse_term(
                "((a : Bool) && (b : Bool) → (c : Bool)) == (!a || !b || c)",
              ),
            ),
          ]),
        )
        let t48 = @tactics.then_tac(
          @tactics.then_tac(
            @simp.gen_rewrite_tac(
              c => @equal.land_conv(@equal.rand_conv(c)),
              @list.singleton(@equal.gsym(@class.thm("ETA_AX"))),
            ),
            t46,
          ),
          t47,
        )
        let pth_exu = @tactics.prove(
          @term_syntax.parse_term(
            "existsunique((P : (A) -> Bool)) == ((∃ x : A, P(x)) && (∀ x : A, ∀ y : A, !P(x) || !P(y) || y == x))",
          ),
          t48,
        )
        let p_tm = @term_syntax.parse_term("(p : Bool)")
        let q_tm = @term_syntax.parse_term("(q : Bool)")
        fn nnf_dconv(
          cf : Bool,
          baseconvs : (@kernel.Term) -> (@kernel.Thm, @kernel.Thm) raise,
          tm : @kernel.Term,
        ) -> (@kernel.Thm, @kernel.Thm) raise {
          match tm {
            @kernel.Term::Comb(
              @kernel.Term::Comb(@kernel.Term::Const("/\\", _), l),
              r,
            ) => {
              let (th_lp, th_ln) = nnf_dconv(cf, baseconvs, l)
              let (th_rp, th_rn) = nnf_dconv(cf, baseconvs, r)
              let neg_rhs = @kernel.mk_comb_rule(
                @equal.ap_term(or_tm, th_ln),
                th_rn,
              )
              let neg_th = @kernel.trans(
                @kernel.inst_rule(
                  @list.List([(l, p_tm), (r, q_tm)]),
                  pth_not_and,
                ),
                neg_rhs,
              )
              (
                @kernel.mk_comb_rule(@equal.ap_term(and_tm, th_lp), th_rp),
                neg_th,
              )
            }
            @kernel.Term::Comb(
              @kernel.Term::Comb(@kernel.Term::Const("\\/", _), l),
              r,
            ) => {
              let (th_lp, th_ln) = nnf_dconv(cf, baseconvs, l)
              let (th_rp, th_rn) = nnf_dconv(cf, baseconvs, r)
              let neg_rhs = @kernel.mk_comb_rule(
                @equal.ap_term(and_tm, th_ln),
                th_rn,
              )
              let neg_th = @kernel.trans(
                @kernel.inst_rule(
                  @list.List([(l, p_tm), (r, q_tm)]),
                  pth_not_or,
                ),
                neg_rhs,
              )
              (
                @kernel.mk_comb_rule(@equal.ap_term(or_tm, th_lp), th_rp),
                neg_th,
              )
            }
            @kernel.Term::Comb(
              @kernel.Term::Comb(@kernel.Term::Const("==>", _), l),
              r,
            ) => {
              let (th_lp, th_ln) = nnf_dconv(cf, baseconvs, l)
              let (th_rp, th_rn) = nnf_dconv(cf, baseconvs, r)
              let neg_rhs = @kernel.mk_comb_rule(
                @equal.ap_term(and_tm, th_lp),
                th_rn,
              )
              let neg_th = @kernel.trans(
                @kernel.inst_rule(
                  @list.List([(l, p_tm), (r, q_tm)]),
                  pth_not_imp,
                ),
                neg_rhs,
              )
              let pos_rhs = @kernel.mk_comb_rule(
                @equal.ap_term(or_tm, th_ln),
                th_rp,
              )
              (
                @kernel.trans(
                  @kernel.inst_rule(@list.List([(l, p_tm), (r, q_tm)]), pth_imp),
                  pos_rhs,
                ),
                neg_th,
              )
            }
            @kernel.Term::Comb(
              @kernel.Term::Comb(
                @kernel.Term::Const(
                  "=",
                  @kernel.HolType::Tyapp(
                    "fun",
                    More(@kernel.HolType::Tyapp("bool", _), tail=_),
                  ),
                ),
                l,
              ),
              r,
            ) => {
              let (th_lp, th_ln) = nnf_dconv(cf, baseconvs, l)
              let (th_rp, th_rn) = nnf_dconv(cf, baseconvs, r)
              if cf {
                let neg_r = @kernel.mk_comb_rule(
                  @equal.ap_term(or_tm, th_ln),
                  th_rn,
                )
                let neg_rhs = @kernel.mk_comb_rule(
                  @equal.ap_term(
                    and_tm,
                    @kernel.mk_comb_rule(@equal.ap_term(or_tm, th_lp), th_rp),
                  ),
                  neg_r,
                )
                let neg_th = @kernel.trans(
                  @kernel.inst_rule(
                    @list.List([(l, p_tm), (r, q_tm)]),
                    pth_not_eq_p,
                  ),
                  neg_rhs,
                )
                let pos_r = @kernel.mk_comb_rule(
                  @equal.ap_term(or_tm, th_ln),
                  th_rp,
                )
                let pos_rhs = @kernel.mk_comb_rule(
                  @equal.ap_term(
                    and_tm,
                    @kernel.mk_comb_rule(@equal.ap_term(or_tm, th_lp), th_rn),
                  ),
                  pos_r,
                )
                (
                  @kernel.trans(
                    @kernel.inst_rule(
                      @list.List([(l, p_tm), (r, q_tm)]),
                      pth_eq_p,
                    ),
                    pos_rhs,
                  ),
                  neg_th,
                )
              } else {
                let neg_r = @kernel.mk_comb_rule(
                  @equal.ap_term(and_tm, th_ln),
                  th_rp,
                )
                let neg_rhs = @kernel.mk_comb_rule(
                  @equal.ap_term(
                    or_tm,
                    @kernel.mk_comb_rule(@equal.ap_term(and_tm, th_lp), th_rn),
                  ),
                  neg_r,
                )
                let neg_th = @kernel.trans(
                  @kernel.inst_rule(
                    @list.List([(l, p_tm), (r, q_tm)]),
                    pth_not_eq,
                  ),
                  neg_rhs,
                )
                let pos_r = @kernel.mk_comb_rule(
                  @equal.ap_term(and_tm, th_ln),
                  th_rn,
                )
                let pos_rhs = @kernel.mk_comb_rule(
                  @equal.ap_term(
                    or_tm,
                    @kernel.mk_comb_rule(@equal.ap_term(and_tm, th_lp), th_rp),
                  ),
                  pos_r,
                )
                (
                  @kernel.trans(
                    @kernel.inst_rule(
                      @list.List([(l, p_tm), (r, q_tm)]),
                      pth_eq,
                    ),
                    pos_rhs,
                  ),
                  neg_th,
                )
              }
            }
            @kernel.Term::Comb(
              @kernel.Term::Const(
                "forall",
                @kernel.HolType::Tyapp(
                  "fun",
                  More(@kernel.HolType::Tyapp("fun", More(ty, tail=_)), tail=_),
                ),
              ) as q,
              @kernel.Term::Abs(x, t) as bod,
            ) => {
              let (th_p, th_n) = nnf_dconv(true, baseconvs, t)
              let inst_pth = @kernel.inst_type(
                @list.singleton((ty, @kernel.aty)),
                pth_not_forall,
              )
              let th1 = @kernel.inst_rule(
                @list.singleton(
                  (
                    bod,
                    @kernel.mk_var("P", @basics.mk_fun_ty(ty, @kernel.bool_ty)),
                  ),
                ),
                inst_pth,
              )
              let th2 = @kernel.trans(
                @equal.ap_term(not_tm, @kernel.beta(@kernel.mk_comb(bod, x))),
                th_n,
              )
              let neg_th = @kernel.trans(th1, @drule.mk_exists_rule(x, th2))
              (@equal.ap_term(q, @kernel.abs_rule(x, th_p)), neg_th)
            }
            @kernel.Term::Comb(
              @kernel.Term::Const(
                "?",
                @kernel.HolType::Tyapp(
                  "fun",
                  More(@kernel.HolType::Tyapp("fun", More(ty, tail=_)), tail=_),
                ),
              ) as q,
              @kernel.Term::Abs(x, t) as bod,
            ) => {
              let (th_p, th_n) = nnf_dconv(cf, baseconvs, t)
              let inst_pth = @kernel.inst_type(
                @list.singleton((ty, @kernel.aty)),
                pth_not_exists,
              )
              let th1 = @kernel.inst_rule(
                @list.singleton(
                  (
                    bod,
                    @kernel.mk_var("P", @basics.mk_fun_ty(ty, @kernel.bool_ty)),
                  ),
                ),
                inst_pth,
              )
              let th2 = @kernel.trans(
                @equal.ap_term(not_tm, @kernel.beta(@kernel.mk_comb(bod, x))),
                th_n,
              )
              let neg_th = @kernel.trans(th1, @drule.mk_forall_rule(x, th2))
              (@equal.ap_term(q, @kernel.abs_rule(x, th_p)), neg_th)
            }
            @kernel.Term::Comb(
              @kernel.Term::Const(
                "?!",
                @kernel.HolType::Tyapp(
                  "fun",
                  More(@kernel.HolType::Tyapp("fun", More(ty, tail=_)), tail=_),
                ),
              ),
              @kernel.Term::Abs(x, t) as bod,
            ) => {
              let y = @kernel.variant(@kernel.frees(t).prepend(x), x)
              let (th_p, th_n) = nnf_dconv(cf, baseconvs, t)
              let eq = @basics.mk_eq(y, x)
              let (eth_p, eth_n) = baseconvs(eq)
              let bth = @kernel.beta(@kernel.mk_comb(bod, x))
              let bth_p = @equal.beta_conv(@kernel.mk_comb(bod, y))
              let th_p_p = @kernel.inst_rule(@list.singleton((y, x)), th_p)
              let th_n_p = @kernel.inst_rule(@list.singleton((y, x)), th_n)
              let inst_exu = @kernel.inst_type(
                @list.singleton((ty, @kernel.aty)),
                pth_exu,
              )
              let th1 = @kernel.inst_rule(
                @list.singleton(
                  (
                    bod,
                    @kernel.mk_var("P", @basics.mk_fun_ty(ty, @kernel.bool_ty)),
                  ),
                ),
                inst_exu,
              )
              let inst_not_exu = @kernel.inst_type(
                @list.singleton((ty, @kernel.aty)),
                pth_not_exu,
              )
              let th1_p = @kernel.inst_rule(
                @list.singleton(
                  (
                    bod,
                    @kernel.mk_var("P", @basics.mk_fun_ty(ty, @kernel.bool_ty)),
                  ),
                ),
                inst_not_exu,
              )
              let pos_inner = @kernel.mk_comb_rule(
                @equal.ap_term(
                  or_tm,
                  @kernel.trans(@equal.ap_term(not_tm, bth_p), th_n_p),
                ),
                eth_p,
              )
              let pos_all = @drule.mk_forall_rule(
                x,
                @drule.mk_forall_rule(
                  y,
                  @kernel.mk_comb_rule(
                    @equal.ap_term(
                      or_tm,
                      @kernel.trans(@equal.ap_term(not_tm, bth), th_n),
                    ),
                    pos_inner,
                  ),
                ),
              )
              let th2 = @kernel.mk_comb_rule(
                @equal.ap_term(
                  and_tm,
                  @drule.mk_exists_rule(x, @kernel.trans(bth, th_p)),
                ),
                pos_all,
              )
              let neg_inner = @kernel.mk_comb_rule(
                @equal.ap_term(and_tm, @kernel.trans(bth_p, th_p_p)),
                eth_n,
              )
              let neg_ex = @drule.mk_exists_rule(
                x,
                @drule.mk_exists_rule(
                  y,
                  @kernel.mk_comb_rule(
                    @equal.ap_term(and_tm, @kernel.trans(bth, th_p)),
                    neg_inner,
                  ),
                ),
              )
              let th2_p = @kernel.mk_comb_rule(
                @equal.ap_term(
                  or_tm,
                  @drule.mk_forall_rule(
                    x,
                    @kernel.trans(@equal.ap_term(not_tm, bth), th_n),
                  ),
                ),
                neg_ex,
              )
              let neg_th = @kernel.trans(th1_p, th2_p)
              (@kernel.trans(th1, th2), neg_th)
            }
            @kernel.Term::Comb(@kernel.Term::Const("~", _), t) => {
              let (th1, th2) = nnf_dconv(cf, baseconvs, t)
              (
                th2,
                @kernel.trans(
                  @kernel.inst_rule(@list.singleton((t, p_tm)), pth_not_not),
                  th1,
                ),
              )
            }
            _ =>
              baseconvs(tm) catch {
                Failure(_) => {
                  let neg_refl = @kernel.refl(@bool.mk_neg(tm))
                  (@kernel.refl(tm), neg_refl)
                }
                e => raise e
              }
          }
        }
        let ctx : NnfCtx = {
          and_tm,
          or_tm,
          p_tm,
          q_tm,
          pth_imp,
          nnf_dconv,
          pth_eq_p,
          pth_eq,
          pth_exu,
          not_tm,
          pth_not_and,
          pth_not_or,
          pth_not_imp,
          pth_not_eq_p,
          pth_not_eq,
          pth_not_forall,
          pth_not_exists,
          pth_not_exu,
          pth_not_not,
        }
        fn(
          cf : Bool,
        ) -> (
          (
            (@kernel.Term) -> @kernel.Thm raise,
            (@kernel.Term) -> (@kernel.Thm, @kernel.Thm) raise,
          ),
        ) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          fn(
            baseconvs : (
              (@kernel.Term) -> @kernel.Thm raise,
              (@kernel.Term) -> (@kernel.Thm, @kernel.Thm) raise,
            ),
          ) -> (@kernel.Term) -> @kernel.Thm raise {
            fn(tm : @kernel.Term) -> @kernel.Thm raise {
              nnf_conv_l(ctx, cf, baseconvs, tm)
            }
          }
        }
      }
      _ => raise @lib.MatchFailure("tscript.ml:117")
    },
  )
}

///|
let gen_nnf_conv_c : @lib.Cell[
  (Bool) -> (((@equal.Conv, (@kernel.Term) -> (@kernel.Thm, @kernel.Thm) raise)) -> @equal.Conv raise) raise,
] = @lib.Cell::new("GEN_NNF_CONV")

///|
/// `GEN_NNF_CONV`
pub fn gen_nnf_conv(
  x : Bool,
) -> (((@equal.Conv, (@kernel.Term) -> (@kernel.Thm, @kernel.Thm) raise)) -> @equal.Conv raise) raise {
  gen_nnf_conv_c.get()(x)
}

///|
fn nnf_conv_l(
  ctx : NnfCtx,
  cf : Bool,
  baseconvs : (
    (@kernel.Term) -> @kernel.Thm raise,
    (@kernel.Term) -> (@kernel.Thm, @kernel.Thm) raise,
  ),
  tm : @kernel.Term,
) -> @kernel.Thm raise {
  let (base1, base2) = baseconvs
  match tm {
    @kernel.Term::Comb(@kernel.Term::Comb(@kernel.Term::Const("/\\", _), l), r) => {
      let th_lp = nnf_conv_l(ctx, cf, baseconvs, l)
      let th_rp = nnf_conv_l(ctx, cf, baseconvs, r)
      @kernel.mk_comb_rule(@equal.ap_term(ctx.and_tm, th_lp), th_rp)
    }
    @kernel.Term::Comb(@kernel.Term::Comb(@kernel.Term::Const("\\/", _), l), r) => {
      let th_lp = nnf_conv_l(ctx, cf, baseconvs, l)
      let th_rp = nnf_conv_l(ctx, cf, baseconvs, r)
      @kernel.mk_comb_rule(@equal.ap_term(ctx.or_tm, th_lp), th_rp)
    }
    @kernel.Term::Comb(@kernel.Term::Comb(@kernel.Term::Const("==>", _), l), r) => {
      let th_ln = nnf_conv_p_l(ctx, cf, baseconvs, l)
      let th_rp = nnf_conv_l(ctx, cf, baseconvs, r)
      let rhs = @kernel.mk_comb_rule(@equal.ap_term(ctx.or_tm, th_ln), th_rp)
      @kernel.trans(
        @kernel.inst_rule(
          @list.List([(l, ctx.p_tm), (r, ctx.q_tm)]),
          ctx.pth_imp,
        ),
        rhs,
      )
    }
    @kernel.Term::Comb(
      @kernel.Term::Comb(
        @kernel.Term::Const(
          "=",
          @kernel.HolType::Tyapp(
            "fun",
            More(@kernel.HolType::Tyapp("bool", _), tail=_),
          ),
        ),
        l,
      ),
      r,
    ) => {
      let (th_lp, th_ln) = (ctx.nnf_dconv)(cf, base2, l)
      let (th_rp, th_rn) = (ctx.nnf_dconv)(cf, base2, r)
      if cf {
        let rhs_r = @kernel.mk_comb_rule(
          @equal.ap_term(ctx.or_tm, th_ln),
          th_rp,
        )
        let rhs = @kernel.mk_comb_rule(
          @equal.ap_term(
            ctx.and_tm,
            @kernel.mk_comb_rule(@equal.ap_term(ctx.or_tm, th_lp), th_rn),
          ),
          rhs_r,
        )
        @kernel.trans(
          @kernel.inst_rule(
            @list.List([(l, ctx.p_tm), (r, ctx.q_tm)]),
            ctx.pth_eq_p,
          ),
          rhs,
        )
      } else {
        let rhs_r = @kernel.mk_comb_rule(
          @equal.ap_term(ctx.and_tm, th_ln),
          th_rn,
        )
        let rhs = @kernel.mk_comb_rule(
          @equal.ap_term(
            ctx.or_tm,
            @kernel.mk_comb_rule(@equal.ap_term(ctx.and_tm, th_lp), th_rp),
          ),
          rhs_r,
        )
        @kernel.trans(
          @kernel.inst_rule(
            @list.List([(l, ctx.p_tm), (r, ctx.q_tm)]),
            ctx.pth_eq,
          ),
          rhs,
        )
      }
    }
    @kernel.Term::Comb(
      @kernel.Term::Const(
        "forall",
        @kernel.HolType::Tyapp(
          "fun",
          More(@kernel.HolType::Tyapp("fun", More(_, tail=_)), tail=_),
        ),
      ) as q,
      @kernel.Term::Abs(x, t),
    ) => {
      let th_p = nnf_conv_l(ctx, true, baseconvs, t)
      @equal.ap_term(q, @kernel.abs_rule(x, th_p))
    }
    @kernel.Term::Comb(
      @kernel.Term::Const(
        "?",
        @kernel.HolType::Tyapp(
          "fun",
          More(@kernel.HolType::Tyapp("fun", More(_, tail=_)), tail=_),
        ),
      ) as q,
      @kernel.Term::Abs(x, t),
    ) => {
      let th_p = nnf_conv_l(ctx, cf, baseconvs, t)
      @equal.ap_term(q, @kernel.abs_rule(x, th_p))
    }
    @kernel.Term::Comb(
      @kernel.Term::Const(
        "?!",
        @kernel.HolType::Tyapp(
          "fun",
          More(@kernel.HolType::Tyapp("fun", More(ty, tail=_)), tail=_),
        ),
      ),
      @kernel.Term::Abs(x, t) as bod,
    ) => {
      let y = @kernel.variant(@kernel.frees(t).prepend(x), x)
      let (th_p, th_n) = (ctx.nnf_dconv)(cf, base2, t)
      let eq = @basics.mk_eq(y, x)
      let (eth_p, _) = base2(eq)
      let bth = @kernel.beta(@kernel.mk_comb(bod, x))
      let bth_p = @equal.beta_conv(@kernel.mk_comb(bod, y))
      let th_n_p = @kernel.inst_rule(@list.singleton((y, x)), th_n)
      let inst_exu = @kernel.inst_type(
        @list.singleton((ty, @kernel.aty)),
        ctx.pth_exu,
      )
      let th1 = @kernel.inst_rule(
        @list.singleton(
          (bod, @kernel.mk_var("P", @basics.mk_fun_ty(ty, @kernel.bool_ty))),
        ),
        inst_exu,
      )
      let inner = @kernel.mk_comb_rule(
        @equal.ap_term(
          ctx.or_tm,
          @kernel.trans(@equal.ap_term(ctx.not_tm, bth_p), th_n_p),
        ),
        eth_p,
      )
      let all_part = @drule.mk_forall_rule(
        x,
        @drule.mk_forall_rule(
          y,
          @kernel.mk_comb_rule(
            @equal.ap_term(
              ctx.or_tm,
              @kernel.trans(@equal.ap_term(ctx.not_tm, bth), th_n),
            ),
            inner,
          ),
        ),
      )
      let th2 = @kernel.mk_comb_rule(
        @equal.ap_term(
          ctx.and_tm,
          @drule.mk_exists_rule(x, @kernel.trans(bth, th_p)),
        ),
        all_part,
      )
      @kernel.trans(th1, th2)
    }
    @kernel.Term::Comb(@kernel.Term::Const("~", _), t) =>
      nnf_conv_p_l(ctx, cf, baseconvs, t)
    _ =>
      base1(tm) catch {
        Failure(_) => @kernel.refl(tm)
        e => raise e
      }
  }
}

///|
fn nnf_conv_p_l(
  ctx : NnfCtx,
  cf : Bool,
  baseconvs : (
    (@kernel.Term) -> @kernel.Thm raise,
    (@kernel.Term) -> (@kernel.Thm, @kernel.Thm) raise,
  ),
  tm : @kernel.Term,
) -> @kernel.Thm raise {
  let (base1, base2) = baseconvs
  match tm {
    @kernel.Term::Comb(@kernel.Term::Comb(@kernel.Term::Const("/\\", _), l), r) => {
      let th_ln = nnf_conv_p_l(ctx, cf, baseconvs, l)
      let th_rn = nnf_conv_p_l(ctx, cf, baseconvs, r)
      let rhs = @kernel.mk_comb_rule(@equal.ap_term(ctx.or_tm, th_ln), th_rn)
      @kernel.trans(
        @kernel.inst_rule(
          @list.List([(l, ctx.p_tm), (r, ctx.q_tm)]),
          ctx.pth_not_and,
        ),
        rhs,
      )
    }
    @kernel.Term::Comb(@kernel.Term::Comb(@kernel.Term::Const("\\/", _), l), r) => {
      let th_ln = nnf_conv_p_l(ctx, cf, baseconvs, l)
      let th_rn = nnf_conv_p_l(ctx, cf, baseconvs, r)
      let rhs = @kernel.mk_comb_rule(@equal.ap_term(ctx.and_tm, th_ln), th_rn)
      @kernel.trans(
        @kernel.inst_rule(
          @list.List([(l, ctx.p_tm), (r, ctx.q_tm)]),
          ctx.pth_not_or,
        ),
        rhs,
      )
    }
    @kernel.Term::Comb(@kernel.Term::Comb(@kernel.Term::Const("==>", _), l), r) => {
      let th_lp = nnf_conv_l(ctx, cf, baseconvs, l)
      let th_rn = nnf_conv_p_l(ctx, cf, baseconvs, r)
      let rhs = @kernel.mk_comb_rule(@equal.ap_term(ctx.and_tm, th_lp), th_rn)
      @kernel.trans(
        @kernel.inst_rule(
          @list.List([(l, ctx.p_tm), (r, ctx.q_tm)]),
          ctx.pth_not_imp,
        ),
        rhs,
      )
    }
    @kernel.Term::Comb(
      @kernel.Term::Comb(
        @kernel.Term::Const(
          "=",
          @kernel.HolType::Tyapp(
            "fun",
            More(@kernel.HolType::Tyapp("bool", _), tail=_),
          ),
        ),
        l,
      ),
      r,
    ) => {
      let (th_lp, th_ln) = (ctx.nnf_dconv)(cf, base2, l)
      let (th_rp, th_rn) = (ctx.nnf_dconv)(cf, base2, r)
      if cf {
        let rhs_r = @kernel.mk_comb_rule(
          @equal.ap_term(ctx.or_tm, th_ln),
          th_rn,
        )
        let rhs = @kernel.mk_comb_rule(
          @equal.ap_term(
            ctx.and_tm,
            @kernel.mk_comb_rule(@equal.ap_term(ctx.or_tm, th_lp), th_rp),
          ),
          rhs_r,
        )
        @kernel.trans(
          @kernel.inst_rule(
            @list.List([(l, ctx.p_tm), (r, ctx.q_tm)]),
            ctx.pth_not_eq_p,
          ),
          rhs,
        )
      } else {
        let rhs_r = @kernel.mk_comb_rule(
          @equal.ap_term(ctx.and_tm, th_ln),
          th_rp,
        )
        let rhs = @kernel.mk_comb_rule(
          @equal.ap_term(
            ctx.or_tm,
            @kernel.mk_comb_rule(@equal.ap_term(ctx.and_tm, th_lp), th_rn),
          ),
          rhs_r,
        )
        @kernel.trans(
          @kernel.inst_rule(
            @list.List([(l, ctx.p_tm), (r, ctx.q_tm)]),
            ctx.pth_not_eq,
          ),
          rhs,
        )
      }
    }
    @kernel.Term::Comb(
      @kernel.Term::Const(
        "forall",
        @kernel.HolType::Tyapp(
          "fun",
          More(@kernel.HolType::Tyapp("fun", More(ty, tail=_)), tail=_),
        ),
      ),
      @kernel.Term::Abs(x, t) as bod,
    ) => {
      let th_n = nnf_conv_p_l(ctx, cf, baseconvs, t)
      let inst_pth = @kernel.inst_type(
        @list.singleton((ty, @kernel.aty)),
        ctx.pth_not_forall,
      )
      let th1 = @kernel.inst_rule(
        @list.singleton(
          (bod, @kernel.mk_var("P", @basics.mk_fun_ty(ty, @kernel.bool_ty))),
        ),
        inst_pth,
      )
      let th2 = @kernel.trans(
        @equal.ap_term(ctx.not_tm, @kernel.beta(@kernel.mk_comb(bod, x))),
        th_n,
      )
      @kernel.trans(th1, @drule.mk_exists_rule(x, th2))
    }
    @kernel.Term::Comb(
      @kernel.Term::Const(
        "?",
        @kernel.HolType::Tyapp(
          "fun",
          More(@kernel.HolType::Tyapp("fun", More(ty, tail=_)), tail=_),
        ),
      ),
      @kernel.Term::Abs(x, t) as bod,
    ) => {
      let th_n = nnf_conv_p_l(ctx, true, baseconvs, t)
      let inst_pth = @kernel.inst_type(
        @list.singleton((ty, @kernel.aty)),
        ctx.pth_not_exists,
      )
      let th1 = @kernel.inst_rule(
        @list.singleton(
          (bod, @kernel.mk_var("P", @basics.mk_fun_ty(ty, @kernel.bool_ty))),
        ),
        inst_pth,
      )
      let th2 = @kernel.trans(
        @equal.ap_term(ctx.not_tm, @kernel.beta(@kernel.mk_comb(bod, x))),
        th_n,
      )
      @kernel.trans(th1, @drule.mk_forall_rule(x, th2))
    }
    @kernel.Term::Comb(
      @kernel.Term::Const(
        "?!",
        @kernel.HolType::Tyapp(
          "fun",
          More(@kernel.HolType::Tyapp("fun", More(ty, tail=_)), tail=_),
        ),
      ),
      @kernel.Term::Abs(x, t) as bod,
    ) => {
      let y = @kernel.variant(@kernel.frees(t).prepend(x), x)
      let (th_p, th_n) = (ctx.nnf_dconv)(cf, base2, t)
      let eq = @basics.mk_eq(y, x)
      let (_, eth_n) = base2(eq)
      let bth = @kernel.beta(@kernel.mk_comb(bod, x))
      let bth_p = @equal.beta_conv(@kernel.mk_comb(bod, y))
      let th_p_p = @kernel.inst_rule(@list.singleton((y, x)), th_p)
      let inst_not_exu = @kernel.inst_type(
        @list.singleton((ty, @kernel.aty)),
        ctx.pth_not_exu,
      )
      let th1_p = @kernel.inst_rule(
        @list.singleton(
          (bod, @kernel.mk_var("P", @basics.mk_fun_ty(ty, @kernel.bool_ty))),
        ),
        inst_not_exu,
      )
      let inner = @kernel.mk_comb_rule(
        @equal.ap_term(ctx.and_tm, @kernel.trans(bth_p, th_p_p)),
        eth_n,
      )
      let ex_part = @drule.mk_exists_rule(
        x,
        @drule.mk_exists_rule(
          y,
          @kernel.mk_comb_rule(
            @equal.ap_term(ctx.and_tm, @kernel.trans(bth, th_p)),
            inner,
          ),
        ),
      )
      let th2_p = @kernel.mk_comb_rule(
        @equal.ap_term(
          ctx.or_tm,
          @drule.mk_forall_rule(
            x,
            @kernel.trans(@equal.ap_term(ctx.not_tm, bth), th_n),
          ),
        ),
        ex_part,
      )
      @kernel.trans(th1_p, th2_p)
    }
    @kernel.Term::Comb(@kernel.Term::Const("~", _), t) => {
      let th1 = nnf_conv_l(ctx, cf, baseconvs, t)
      @kernel.trans(
        @kernel.inst_rule(@list.singleton((t, ctx.p_tm)), ctx.pth_not_not),
        th1,
      )
    }
    _ => {
      let tm_p = @bool.mk_neg(tm)
      base1(tm_p) catch {
        Failure(_) => @kernel.refl(tm_p)
        e => raise e
      }
    }
  }
}

///|
/// NNF_CONV
fn step_5() -> Unit raise {
  nnf_conv_c.set(
    gen_nnf_conv(false)(
      (
        @equal.all_conv,
        fn(t : @kernel.Term) -> (@kernel.Thm, @kernel.Thm) raise {
          let neg_refl = @kernel.refl(@bool.mk_neg(t))
          (@kernel.refl(t), neg_refl)
        },
      ),
    ),
  )
}

///|
let nnf_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new("NNF_CONV")

///|
/// `NNF_CONV`
pub fn nnf_conv(x : @kernel.Term) -> @kernel.Thm raise {
  nnf_conv_c.get()(x)
}

///|
/// NNFC_CONV
fn step_6() -> Unit raise {
  nnfc_conv_c.set(
    gen_nnf_conv(true)(
      (
        @equal.all_conv,
        fn(t : @kernel.Term) -> (@kernel.Thm, @kernel.Thm) raise {
          let neg_refl = @kernel.refl(@bool.mk_neg(t))
          (@kernel.refl(t), neg_refl)
        },
      ),
    ),
  )
}

///|
let nnfc_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new("NNFC_CONV")

///|
/// `NNFC_CONV`
pub fn nnfc_conv(x : @kernel.Term) -> @kernel.Thm raise {
  nnfc_conv_c.get()(x)
}

///|
/// SKOLEM_CONV
fn step_7() -> Unit raise {
  let step2 = @simp.gen_rewrite_conv(
    @equal.redepth_conv,
    @list.List([
      @theorems.thm("RIGHT_AND_EXISTS_THM"),
      @theorems.thm("LEFT_AND_EXISTS_THM"),
      @theorems.thm("OR_EXISTS_THM"),
      @theorems.thm("RIGHT_OR_EXISTS_THM"),
      @theorems.thm("LEFT_OR_EXISTS_THM"),
      @class.thm("SKOLEM_THM"),
    ]),
  )
  skolem_conv_c.set(
    @equal.thenc(
      @simp.gen_rewrite_conv(
        @equal.top_depth_conv,
        @list.List([
          @theorems.thm("EXISTS_OR_THM"),
          @theorems.thm("LEFT_EXISTS_AND_THM"),
          @theorems.thm("RIGHT_EXISTS_AND_THM"),
          @theorems.thm("FORALL_AND_THM"),
          @class.thm("LEFT_FORALL_OR_THM"),
          @class.thm("RIGHT_FORALL_OR_THM"),
          @theorems.thm("FORALL_SIMP"),
          @theorems.thm("EXISTS_SIMP"),
        ]),
      ),
      step2,
    ),
  )
}

///|
let skolem_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new("SKOLEM_CONV")

///|
/// `SKOLEM_CONV`
pub fn skolem_conv(x : @kernel.Term) -> @kernel.Thm raise {
  skolem_conv_c.get()(x)
}

///|
/// PRENEX_CONV
fn step_8() -> Unit raise {
  prenex_conv_c.set(
    @simp.gen_rewrite_conv(
      @equal.redepth_conv,
      @list.List([
        @theorems.thm("AND_FORALL_THM"),
        @theorems.thm("LEFT_AND_FORALL_THM"),
        @theorems.thm("RIGHT_AND_FORALL_THM"),
        @class.thm("LEFT_OR_FORALL_THM"),
        @class.thm("RIGHT_OR_FORALL_THM"),
        @theorems.thm("OR_EXISTS_THM"),
        @theorems.thm("LEFT_OR_EXISTS_THM"),
        @theorems.thm("RIGHT_OR_EXISTS_THM"),
        @theorems.thm("LEFT_AND_EXISTS_THM"),
        @theorems.thm("RIGHT_AND_EXISTS_THM"),
      ]),
    ),
  )
}

///|
let prenex_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new("PRENEX_CONV")

///|
/// `PRENEX_CONV`
pub fn prenex_conv(x : @kernel.Term) -> @kernel.Thm raise {
  prenex_conv_c.get()(x)
}

///|
let weak_dnf_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new("WEAK_DNF_CONV")

///|
/// `WEAK_DNF_CONV`
pub fn weak_dnf_conv(x : @kernel.Term) -> @kernel.Thm raise {
  weak_dnf_conv_c.get()(x)
}

///|
let dnf_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new("DNF_CONV")

///|
/// `DNF_CONV`
pub fn dnf_conv(x : @kernel.Term) -> @kernel.Thm raise {
  dnf_conv_c.get()(x)
}

///|
/// WEAK_DNF_CONV, DNF_CONV
fn step_9() -> Unit raise {
  let pth1 = @class.taut(
    @term_syntax.parse_term(
      "((a : Bool) && ((b : Bool) || (c : Bool))) == (a && b || a && c)",
    ),
  )
  let pth2 = @class.taut(
    @term_syntax.parse_term(
      "(((a : Bool) || (b : Bool)) && (c : Bool)) == (a && c || b && c)",
    ),
  )
  let a_tm = @term_syntax.parse_term("(a : Bool)")
  let b_tm = @term_syntax.parse_term("(b : Bool)")
  let c_tm = @term_syntax.parse_term("(c : Bool)")
  fn distribute(tm : @kernel.Term) -> @kernel.Thm raise {
    match tm {
      @kernel.Term::Comb(
        @kernel.Term::Comb(@kernel.Term::Const("/\\", _), a),
        @kernel.Term::Comb(
          @kernel.Term::Comb(@kernel.Term::Const("\\/", _), b),
          c,
        ),
      ) => {
        let th = @kernel.inst_rule(
          @list.List([(a, a_tm), (b, b_tm), (c, c_tm)]),
          pth1,
        )
        let rhs = @kernel.rand(@kernel.concl(th))
        @kernel.trans(th, @equal.binop_conv(distribute)(rhs))
      }
      @kernel.Term::Comb(
        @kernel.Term::Comb(
          @kernel.Term::Const("/\\", _),
          @kernel.Term::Comb(
            @kernel.Term::Comb(@kernel.Term::Const("\\/", _), a),
            b,
          ),
        ),
        c,
      ) => {
        let th = @kernel.inst_rule(
          @list.List([(a, a_tm), (b, b_tm), (c, c_tm)]),
          pth2,
        )
        let rhs = @kernel.rand(@kernel.concl(th))
        @kernel.trans(th, @equal.binop_conv(distribute)(rhs))
      }
      _ => @kernel.refl(tm)
    }
  }
  let strengthen : @equal.Conv = @equal.thenc(
    @equal.depth_binop_conv(
      @term_syntax.parse_term("op_bslash_slash"),
      conj_canon_conv,
    ),
    disj_canon_conv,
  )
  weak_dnf_conv_c.set(tm => weakdnf_l(distribute, tm))
  dnf_conv_c.set(tm => strongdnf_l(distribute, strengthen, tm))
}

///|
fn weakdnf_l(distribute : @equal.Conv, tm : @kernel.Term) -> @kernel.Thm raise {
  match tm {
    @kernel.Term::Comb(
      @kernel.Term::Const("forall", _),
      @kernel.Term::Abs(_, _),
    )
    | @kernel.Term::Comb(@kernel.Term::Const("?", _), @kernel.Term::Abs(_, _)) =>
      @equal.binder_conv(t => weakdnf_l(distribute, t))(tm)
    @kernel.Term::Comb(@kernel.Term::Comb(@kernel.Term::Const("\\/", _), _), _) =>
      @equal.binop_conv(t => weakdnf_l(distribute, t))(tm)
    @kernel.Term::Comb(
      @kernel.Term::Comb(@kernel.Term::Const("/\\", _) as op, l),
      r,
    ) => {
      let rth = weakdnf_l(distribute, r)
      let th = @kernel.mk_comb_rule(
        @equal.ap_term(op, weakdnf_l(distribute, l)),
        rth,
      )
      @kernel.trans(th, distribute(@kernel.rand(@kernel.concl(th))))
    }
    _ => @kernel.refl(tm)
  }
}

///|
fn substrongdnf_l(
  distribute : @equal.Conv,
  strengthen : @equal.Conv,
  tm : @kernel.Term,
) -> @kernel.Thm raise {
  match tm {
    @kernel.Term::Comb(
      @kernel.Term::Const("forall", _),
      @kernel.Term::Abs(_, _),
    )
    | @kernel.Term::Comb(@kernel.Term::Const("?", _), @kernel.Term::Abs(_, _)) =>
      @equal.binder_conv(t => strongdnf_l(distribute, strengthen, t))(tm)
    @kernel.Term::Comb(@kernel.Term::Comb(@kernel.Term::Const("\\/", _), _), _) =>
      @equal.binop_conv(t => substrongdnf_l(distribute, strengthen, t))(tm)
    @kernel.Term::Comb(
      @kernel.Term::Comb(@kernel.Term::Const("/\\", _) as op, l),
      r,
    ) => {
      let rth = substrongdnf_l(distribute, strengthen, r)
      let th = @kernel.mk_comb_rule(
        @equal.ap_term(op, substrongdnf_l(distribute, strengthen, l)),
        rth,
      )
      @kernel.trans(th, distribute(@kernel.rand(@kernel.concl(th))))
    }
    _ => @kernel.refl(tm)
  }
}

///|
fn strongdnf_l(
  distribute : @equal.Conv,
  strengthen : @equal.Conv,
  tm : @kernel.Term,
) -> @kernel.Thm raise {
  let th = substrongdnf_l(distribute, strengthen, tm)
  @kernel.trans(th, strengthen(@kernel.rand(@kernel.concl(th))))
}

///|
let weak_cnf_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new("WEAK_CNF_CONV")

///|
/// `WEAK_CNF_CONV`
pub fn weak_cnf_conv(x : @kernel.Term) -> @kernel.Thm raise {
  weak_cnf_conv_c.get()(x)
}

///|
let cnf_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new("CNF_CONV")

///|
/// `CNF_CONV`
pub fn cnf_conv(x : @kernel.Term) -> @kernel.Thm raise {
  cnf_conv_c.get()(x)
}

///|
/// WEAK_CNF_CONV, CNF_CONV
fn step_10() -> Unit raise {
  let pth1 = @class.taut(
    @term_syntax.parse_term(
      "((a : Bool) || (b : Bool) && (c : Bool)) == ((a || b) && (a || c))",
    ),
  )
  let pth2 = @class.taut(
    @term_syntax.parse_term(
      "((a : Bool) && (b : Bool) || (c : Bool)) == ((a || c) && (b || c))",
    ),
  )
  let a_tm = @term_syntax.parse_term("(a : Bool)")
  let b_tm = @term_syntax.parse_term("(b : Bool)")
  let c_tm = @term_syntax.parse_term("(c : Bool)")
  fn distribute(tm : @kernel.Term) -> @kernel.Thm raise {
    match tm {
      @kernel.Term::Comb(
        @kernel.Term::Comb(@kernel.Term::Const("\\/", _), a),
        @kernel.Term::Comb(
          @kernel.Term::Comb(@kernel.Term::Const("/\\", _), b),
          c,
        ),
      ) => {
        let th = @kernel.inst_rule(
          @list.List([(a, a_tm), (b, b_tm), (c, c_tm)]),
          pth1,
        )
        let rhs = @kernel.rand(@kernel.concl(th))
        @kernel.trans(th, @equal.binop_conv(distribute)(rhs))
      }
      @kernel.Term::Comb(
        @kernel.Term::Comb(
          @kernel.Term::Const("\\/", _),
          @kernel.Term::Comb(
            @kernel.Term::Comb(@kernel.Term::Const("/\\", _), a),
            b,
          ),
        ),
        c,
      ) => {
        let th = @kernel.inst_rule(
          @list.List([(a, a_tm), (b, b_tm), (c, c_tm)]),
          pth2,
        )
        let rhs = @kernel.rand(@kernel.concl(th))
        @kernel.trans(th, @equal.binop_conv(distribute)(rhs))
      }
      _ => @kernel.refl(tm)
    }
  }
  let strengthen : @equal.Conv = @equal.thenc(
    @equal.depth_binop_conv(
      @term_syntax.parse_term("op_slash_bslash"),
      disj_canon_conv,
    ),
    conj_canon_conv,
  )
  weak_cnf_conv_c.set(tm => weakcnf_l(distribute, tm))
  cnf_conv_c.set(tm => strongcnf_l(distribute, strengthen, tm))
}

///|
fn weakcnf_l(distribute : @equal.Conv, tm : @kernel.Term) -> @kernel.Thm raise {
  match tm {
    @kernel.Term::Comb(
      @kernel.Term::Const("forall", _),
      @kernel.Term::Abs(_, _),
    )
    | @kernel.Term::Comb(@kernel.Term::Const("?", _), @kernel.Term::Abs(_, _)) =>
      @equal.binder_conv(t => weakcnf_l(distribute, t))(tm)
    @kernel.Term::Comb(@kernel.Term::Comb(@kernel.Term::Const("/\\", _), _), _) =>
      @equal.binop_conv(t => weakcnf_l(distribute, t))(tm)
    @kernel.Term::Comb(
      @kernel.Term::Comb(@kernel.Term::Const("\\/", _) as op, l),
      r,
    ) => {
      let rth = weakcnf_l(distribute, r)
      let th = @kernel.mk_comb_rule(
        @equal.ap_term(op, weakcnf_l(distribute, l)),
        rth,
      )
      @kernel.trans(th, distribute(@kernel.rand(@kernel.concl(th))))
    }
    _ => @kernel.refl(tm)
  }
}

///|
fn substrongcnf_l(
  distribute : @equal.Conv,
  strengthen : @equal.Conv,
  tm : @kernel.Term,
) -> @kernel.Thm raise {
  match tm {
    @kernel.Term::Comb(
      @kernel.Term::Const("forall", _),
      @kernel.Term::Abs(_, _),
    )
    | @kernel.Term::Comb(@kernel.Term::Const("?", _), @kernel.Term::Abs(_, _)) =>
      @equal.binder_conv(t => strongcnf_l(distribute, strengthen, t))(tm)
    @kernel.Term::Comb(@kernel.Term::Comb(@kernel.Term::Const("/\\", _), _), _) =>
      @equal.binop_conv(t => substrongcnf_l(distribute, strengthen, t))(tm)
    @kernel.Term::Comb(
      @kernel.Term::Comb(@kernel.Term::Const("\\/", _) as op, l),
      r,
    ) => {
      let rth = substrongcnf_l(distribute, strengthen, r)
      let th = @kernel.mk_comb_rule(
        @equal.ap_term(op, substrongcnf_l(distribute, strengthen, l)),
        rth,
      )
      @kernel.trans(th, distribute(@kernel.rand(@kernel.concl(th))))
    }
    _ => @kernel.refl(tm)
  }
}

///|
fn strongcnf_l(
  distribute : @equal.Conv,
  strengthen : @equal.Conv,
  tm : @kernel.Term,
) -> @kernel.Thm raise {
  let th = substrongcnf_l(distribute, strengthen, tm)
  @kernel.trans(th, strengthen(@kernel.rand(@kernel.concl(th))))
}

///|
/// `ASSOC_CONV`
pub fn assoc_conv(
  th : @kernel.Thm,
) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
  let th_p = @equal.sym(@bool.spec_all(th))
  let (opx, yopz) = @kernel.dest_comb(@equal.rhs(@kernel.concl(th_p)))
  let (op, x) = @kernel.dest_comb(opx)
  let y = @equal.lhand(yopz)
  let z = @kernel.rand(yopz)
  fn distrib(tm : @kernel.Term) -> @kernel.Thm raise {
    match tm {
      @kernel.Term::Comb(
        @kernel.Term::Comb(
          op_p,
          @kernel.Term::Comb(@kernel.Term::Comb(op_p_p, p), q),
        ),
        r,
      ) if op_p == op && op_p_p == op => {
        let th1 = @kernel.inst_rule(@list.List([(p, x), (q, y), (r, z)]), th_p)
        let (l, r_p) = @kernel.dest_comb(@kernel.rand(@kernel.concl(th1)))
        let th2 = @equal.ap_term(l, distrib(r_p))
        let th3 = distrib(@kernel.rand(@kernel.concl(th2)))
        @kernel.trans(th1, @kernel.trans(th2, th3))
      }
      _ => @kernel.refl(tm)
    }
  }
  fn assoc(tm : @kernel.Term) -> @kernel.Thm raise {
    match tm {
      @kernel.Term::Comb(@kernel.Term::Comb(op_p, _) as l, q) if op_p == op => {
        let th1 = @equal.ap_term(l, assoc(q))
        @kernel.trans(th1, distrib(@kernel.rand(@kernel.concl(th1))))
      }
      _ => @kernel.refl(tm)
    }
  }
  assoc
}

///|
/// SELECT_ELIM_TAC
fn step_11() -> Unit raise {
  let tac = @tactics.then_tac(
    @tactics.then_tac(
      @simp.rewrite_tac(@list.singleton(@class.thm("EXISTS_THM"))),
      @tactics.beta_tac,
    ),
    @tactics.refl_tac,
  )
  let pth = @tactics.prove(
    @term_syntax.parse_term("(P : (A) -> Bool)(select(P)) == op_q(P)"),
    tac,
  )
  let ptm = @term_syntax.parse_term("(P : (A) -> Bool)")
  fn select_elim_thm(tm : @kernel.Term) -> @kernel.Thm raise {
    let (stm, atm) = @kernel.dest_comb(tm)
    if @kernel.is_const(stm) && @kernel.dest_const(stm).0 == "@" {
      let inst_th = @bool.pinst(
        @list.singleton((@kernel.type_of(@basics.bndvar(atm)), @kernel.aty)),
        @list.singleton((atm, ptm)),
        pth,
      )
      @equal.conv_rule(@equal.land_conv(@equal.beta_conv), inst_th)
    } else {
      raise Failure("SELECT_ELIM_THM: not a select-term")
    }
  }
  fn select_elim_conv(tm : @kernel.Term) -> @kernel.Thm raise {
    @simp.pure_rewrite_conv(
      @basics.find_terms(t => @class.is_select(t), tm).map(select_elim_thm),
    )(tm)
  }
  let pth_ax = @bool.ispec(
    @term_syntax.parse_term("(P : (A) -> Bool)"),
    @class.thm("SELECT_AX"),
  )
  let ptm_ax = @term_syntax.parse_term("(P : (A) -> Bool)")
  fn select_ax_thm(tm : @kernel.Term) -> @kernel.Thm raise {
    let (stm, atm) = @kernel.dest_comb(tm)
    if @kernel.is_const(stm) && @kernel.dest_const(stm).0 == "@" {
      let fvs = @kernel.frees(atm)
      let th1 = @bool.pinst(
        @list.singleton((@kernel.type_of(@basics.bndvar(atm)), @kernel.aty)),
        @list.singleton((atm, ptm_ax)),
        pth_ax,
      )
      let th2 = @equal.conv_rule(
        @equal.binder_conv(@equal.binop_conv(@equal.beta_conv)),
        th1,
      )
      @bool.genl(fvs, th2)
    } else {
      raise Failure("SELECT_AX_THM: not a select-term")
    }
  }
  fn select_elim_iconv(tm : @kernel.Term) -> @kernel.Thm raise {
    let t = @basics.find_term(t => @class.is_select(t), tm)
    let th1 = select_ax_thm(t)
    let itm = @bool.mk_imp(@kernel.concl(th1), tm)
    let th2 = @bool.disch_all(@bool.mp(@kernel.assume_rule(itm), th1))
    let fvs = @kernel.frees(t)
    let fty = @lib.itlist(
      (v : @kernel.Term, acc) => @basics.mk_fun_ty(@kernel.type_of(v), acc),
      fvs,
      @kernel.type_of(t),
    )
    let fn_ = @basics.genvar(fty)
    let atm = @basics.list_mk_abs(fvs, t)
    let rawdef = @basics.mk_eq(fn_, atm)
    let asm_rawdef = @kernel.assume_rule(rawdef)
    let def = @bool.genl(
      fvs,
      @equal.sym(@ind_defs.right_betas(fvs)(asm_rawdef)),
    )
    let ant = @equal.lhand(@kernel.concl(th2))
    let th3 = @simp.pure_rewrite_conv(@list.singleton(def))(ant)
    let gtm = @bool.mk_forall(fn_, @kernel.rand(@kernel.concl(th3)))
    let spec_gtm = @bool.spec(fn_, @kernel.assume_rule(gtm))
    let th4 = @kernel.eq_mp(@equal.sym(th3), spec_gtm)
    let th5 = @bool.imp_trans(@bool.disch(gtm, th4), th2)
    let refl_atm = @kernel.refl(atm)
    @bool.mp(
      @kernel.inst_rule(@list.singleton((atm, fn_)), @bool.disch(rawdef, th5)),
      refl_atm,
    )
  }
  fn select_elims_iconv(tm : @kernel.Term) -> @kernel.Thm raise {
    try {
      let th = select_elim_iconv(tm)
      let tm_p = @equal.lhand(@kernel.concl(th))
      @bool.imp_trans(select_elims_iconv(tm_p), th)
    } catch {
      Failure(_) => @bool.disch(tm, @kernel.assume_rule(tm))
      e => raise e
    }
  }
  select_elim_tac_c.set(
    @tactics.then_tac(@tactics.conv_tac(select_elim_conv), gl => {
      @tactics.match_mp_tac(select_elims_iconv(gl.1))(gl)
    }),
  )
}

///|
let select_elim_tac_c : @lib.Cell[@tactics.Tactic] = @lib.Cell::new(
  "SELECT_ELIM_TAC",
)

///|
/// `SELECT_ELIM_TAC`
pub fn select_elim_tac(x : @tactics.Goal) -> @tactics.Goalstate raise {
  select_elim_tac_c.get()(x)
}

///|
/// LAMBDA_ELIM_CONV
fn step_12() -> Unit raise {
  let tac = @simp.rewrite_tac(@list.singleton(@class.thm("FUN_EQ_THM")))
  let pth = @tactics.prove(
    @term_syntax.parse_term(
      "((s : (_) -> _) == ((x : _) => (t : (_) -> _)(x))) == (∀ x : _, s(x) == t(x))",
    ),
    tac,
  )
  fn half_mk_abs_conv(vs : @list.List[@kernel.Term]) -> @equal.Conv {
    tm => conv_l(pth, vs, tm)
  }
  fn find_lambda(tm : @kernel.Term) -> @kernel.Term raise {
    if @kernel.is_abs(tm) {
      tm
    } else if @kernel.is_var(tm) || @kernel.is_const(tm) {
      raise Failure("find_lambda")
    } else if @basics.is_forall(tm) ||
      @basics.is_exists(tm) ||
      @basics.is_uexists(tm) {
      find_lambda(@basics.body(@kernel.rand(tm)))
    } else {
      let (l, r) = @kernel.dest_comb(tm)
      find_lambda(l) catch {
        Failure(_) => find_lambda(r)
        e => raise e
      }
    }
  }
  fn elim_lambda(conv : @equal.Conv, tm : @kernel.Term) -> @kernel.Thm raise {
    conv(tm) catch {
      Failure(_) =>
        if @kernel.is_abs(tm) {
          @equal.abs_conv(t => elim_lambda(conv, t))(tm)
        } else if @kernel.is_var(tm) || @kernel.is_const(tm) {
          @kernel.refl(tm)
        } else if @basics.is_forall(tm) ||
          @basics.is_exists(tm) ||
          @basics.is_uexists(tm) {
          @equal.binder_conv(t => elim_lambda(conv, t))(tm)
        } else {
          @equal.comb_conv(t => elim_lambda(conv, t))(tm)
        }
      e => raise e
    }
  }
  let pth_tac = @simp.simp_tac(
    @list.List([
      @theorems.thm("LEFT_FORALL_IMP_THM"),
      @theorems.thm("EXISTS_REFL"),
    ]),
  )
  let pth_elim = @tactics.prove(
    @term_syntax.parse_term(
      "(∀ a : _, a == (c : _) → (P : Bool) == (Q : (_) -> Bool)(a)) → P == (∀ a : _, a == c → Q(a))",
    ),
    pth_tac,
  )
  let apply_pth : (@kernel.Thm) -> @kernel.Thm raise = @drule.match_mp(pth_elim)
  fn lamb1_conv(tm : @kernel.Term) -> @kernel.Thm raise {
    let atm = find_lambda(tm)
    let (v, _) = @kernel.dest_abs(atm)
    let vs = @kernel.frees(atm)
    let vs_p = vs.concat(@list.singleton(v))
    let aatm = @basics.list_mk_abs(vs, atm)
    let f = @basics.genvar(@kernel.type_of(aatm))
    let eq = @basics.mk_eq(f, aatm)
    let asm_eq = @kernel.assume_rule(eq)
    let th1 = @equal.sym(@ind_defs.right_betas(vs)(asm_eq))
    let th2 = elim_lambda(
      @simp.gen_rewrite_conv(c => c, @list.singleton(th1)),
      tm,
    )
    let th3 = apply_pth(@bool.gen(f, @bool.disch_all(th2)))
    @equal.conv_rule(
      @equal.rand_conv(
        @equal.binder_conv(@equal.land_conv(half_mk_abs_conv(vs_p))),
      ),
      th3,
    )
  }
  fn conv(tm : @kernel.Term) -> @kernel.Thm raise {
    @equal.thenc(lamb1_conv, conv)(tm) catch {
      Failure(_) => @kernel.refl(tm)
      e => raise e
    }
  }
  lambda_elim_conv_c.set(conv)
}

///|
let lambda_elim_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new(
  "LAMBDA_ELIM_CONV",
)

///|
/// `LAMBDA_ELIM_CONV`
pub fn lambda_elim_conv(x : @kernel.Term) -> @kernel.Thm raise {
  lambda_elim_conv_c.get()(x)
}

///|
fn[TA] conv_l(
  pth : @kernel.Thm,
  vs : @list.List[TA],
  tm : @kernel.Term,
) -> @kernel.Thm raise {
  match vs {
    Empty => @kernel.refl(tm)
    More(_, tail=rest) => {
      let inner = @equal.binder_conv(t => conv_l(pth, rest, t))
      @equal.thenc(@simp.gen_rewrite_conv(c => c, @list.singleton(pth)), inner)(
        tm,
      )
    }
  }
}

///|
let conds_elim_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new(
  "CONDS_ELIM_CONV",
)

///|
/// `CONDS_ELIM_CONV`
pub fn conds_elim_conv(x : @kernel.Term) -> @kernel.Thm raise {
  conds_elim_conv_c.get()(x)
}

///|
let conds_celim_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new(
  "CONDS_CELIM_CONV",
)

///|
/// `CONDS_CELIM_CONV`
pub fn conds_celim_conv(x : @kernel.Term) -> @kernel.Thm raise {
  conds_celim_conv_c.get()(x)
}

///|
/// CONDS_ELIM_CONV, CONDS_CELIM_CONV
fn step_13() -> Unit raise {
  let asm_rw = @simp.asm_rewrite_tac(@list.List([]))
  let tac1 = @tactics.then_tac(
    @class.bool_cases_tac(@term_syntax.parse_term("(b : Bool)")),
    asm_rw,
  )
  let th_cond = @tactics.prove(
    @term_syntax.parse_term(
      "((b : Bool) == false → (x : Bool) == (x0 : Bool)) && (b == true → x == (x1 : Bool)) → x == (b && x1 || !b && x0)",
    ),
    tac1,
  )
  let asm_rw2 = @simp.asm_rewrite_tac(@list.List([]))
  let tac2 = @tactics.then_tac(
    @class.bool_cases_tac(@term_syntax.parse_term("(b : Bool)")),
    asm_rw2,
  )
  let th_cond_p = @tactics.prove(
    @term_syntax.parse_term(
      "((b : Bool) == false → (x : Bool) == (x0 : Bool)) && (b == true → x == (x1 : Bool)) → x == ((!b || x1) && (b || x0))",
    ),
    tac2,
  )
  let propsimps = @simp.basic_net()
  let false_tm = @term_syntax.parse_term("false")
  let true_tm = @term_syntax.parse_term("true")
  let match_th : (@kernel.Thm) -> @kernel.Thm raise = @drule.match_mp(th_cond)
  let match_th_p : (@kernel.Thm) -> @kernel.Thm raise = @drule.match_mp(
    th_cond_p,
  )
  let propsimp_conv : @equal.Conv = @equal.depth_conv(
    @simp.rewrites_conv(propsimps),
  )
  let cnv : @equal.Conv = @equal.try_conv(@simp.rewrites_conv(propsimps))
  let proptsimp_conv : @equal.Conv = @equal.thenc(@equal.binop_conv(cnv), cnv)
  fn scan_cond(
    fvs : @list.List[@kernel.Term],
    tm : @kernel.Term,
  ) -> (@kernel.Term?, Bool) raise {
    match tm {
      @kernel.Term::Comb(s, t) =>
        if @class.is_cond(tm) {
          if fvs.is_empty() ||
            @lib.intersect(@kernel.frees(@equal.lhand(s)), fvs).is_empty() {
            (Some(tm), true)
          } else {
            let (fs, _) = scan_cond(fvs, s)
            match fs {
              Some(_) => (fs, true)
              None => (scan_cond(fvs, t).0, true)
            }
          }
        } else {
          let (fs, hs) = scan_cond(fvs, s)
          match fs {
            Some(_) => (fs, true)
            None => {
              let (ft, ht) = scan_cond(fvs, t)
              (ft, hs || ht)
            }
          }
        }
      @kernel.Term::Abs(x, t) => scan_cond(fvs.prepend(x), t)
      _ => (None, false)
    }
  }
  fn conds_elim_conv(dfl : Bool, tm : @kernel.Term) -> @kernel.Thm raise {
    match scan_cond(@list.List([]), tm) {
      (Some(t), _) => {
        let p = @equal.lhand(@kernel.rator(t))
        let th_new = if p == false_tm || p == true_tm {
          propsimp_conv(tm)
        } else {
          let asm_0 = @basics.mk_eq(p, false_tm)
          let asm_1 = @basics.mk_eq(p, true_tm)
          let simp_0 = @simp.net_of_thm(
            false,
            @kernel.assume_rule(asm_0),
            propsimps,
          )
          let simp_1 = @simp.net_of_thm(
            false,
            @kernel.assume_rule(asm_1),
            propsimps,
          )
          let th_0 = @bool.disch(
            asm_0,
            @equal.depth_conv(@simp.rewrites_conv(simp_0))(tm),
          )
          let th_1 = @bool.disch(
            asm_1,
            @equal.depth_conv(@simp.rewrites_conv(simp_1))(tm),
          )
          let th_2 = @bool.conj(th_0, th_1)
          let th_3 = if dfl { match_th(th_2) } else { match_th_p(th_2) }
          @kernel.trans(th_3, proptsimp_conv(@kernel.rand(@kernel.concl(th_3))))
        }
        @equal.conv_rule(@equal.rand_conv(t => conds_elim_conv(dfl, t)), th_new)
      }
      (None, false) => @kernel.refl(tm)
      (None, true) =>
        if @basics.is_neg(tm) {
          @equal.rand_conv(t => conds_elim_conv(!dfl, t))(tm)
        } else if @basics.is_conj(tm) || @basics.is_disj(tm) {
          @equal.binop_conv(t => conds_elim_conv(dfl, t))(tm)
        } else if @basics.is_imp(tm) || @bool.is_iff(tm) {
          @equal.comb2_conv(@equal.rand_conv(t => conds_elim_conv(!dfl, t)), t => {
            conds_elim_conv(dfl, t)
          })(tm)
        } else if @basics.is_forall(tm) {
          @equal.binder_conv(t => conds_elim_conv(false, t))(tm)
        } else if @basics.is_exists(tm) || @basics.is_uexists(tm) {
          @equal.binder_conv(t => conds_elim_conv(true, t))(tm)
        } else {
          @kernel.refl(tm)
        }
    }
  }
  conds_elim_conv_c.set(tm => conds_elim_conv(true, tm))
  conds_celim_conv_c.set(tm => conds_elim_conv(false, tm))
}

///|
/// ASM_FOL_TAC
fn step_14() -> Unit raise {
  fn get_heads(
    lconsts : @list.List[@kernel.Term],
    tm : @kernel.Term,
    sofar : (
      @list.List[(@kernel.Term, Int64)],
      @list.List[(@kernel.Term, Int64)],
    ),
  ) -> (@list.List[(@kernel.Term, Int64)], @list.List[(@kernel.Term, Int64)]) raise {
    let (cheads, vheads) = sofar
    try {
      let (v, bod) = @basics.dest_forall(tm)
      get_heads(@lib.subtract(lconsts, @list.singleton(v)), bod, sofar)
    } catch {
      Failure(_) =>
        try {
          let (l, r) = @basics.dest_conj(tm) catch {
            Failure(_) => @basics.dest_disj(tm)
            e => raise e
          }
          get_heads(lconsts, l, get_heads(lconsts, r, sofar))
        } catch {
          Failure(_) =>
            try {
              let tm_p = @basics.dest_neg(tm)
              get_heads(lconsts, tm_p, sofar)
            } catch {
              Failure(_) => {
                let (hop, args) = @basics.strip_comb(tm)
                let len = Int32::to_int64(args.length())
                let newheads = if @kernel.is_const(hop) || lconsts.contains(hop) {
                  (@lib.insert((hop, len), cheads), vheads)
                } else if len > 0L {
                  (cheads, @lib.insert((hop, len), vheads))
                } else {
                  sofar
                }
                @lib.itlist(
                  (arg, acc) => get_heads(lconsts, arg, acc),
                  args,
                  newheads,
                )
              }
              e => raise e
            }
          e => raise e
        }
      e => raise e
    }
  }
  fn get_thm_heads(
    th : @kernel.Thm,
  ) -> ((@list.List[(@kernel.Term, Int64)], @list.List[(@kernel.Term, Int64)])) -> (
    @list.List[(@kernel.Term, Int64)],
    @list.List[(@kernel.Term, Int64)],
  ) raise {
    fn(
      sofar : (
        @list.List[(@kernel.Term, Int64)],
        @list.List[(@kernel.Term, Int64)],
      ),
    ) -> (@list.List[(@kernel.Term, Int64)], @list.List[(@kernel.Term, Int64)]) raise {
      let concl = @kernel.concl(th)
      get_heads(@kernel.freesl(@kernel.hyp(th)), concl, sofar)
    }
  }
  let rw_tac = @simp.rewrite_tac(@list.singleton(@trivia.thm("I_THM")))
  let th_app = @tactics.prove(
    @term_syntax.parse_term("∀ f : (A) -> B, ∀ x : A, f(x) == I(f, x)"),
    rw_tac,
  )
  let app_conv : @equal.Conv = @simp.rewr_conv(th_app)
  fn app_n_conv(n : Int64, tm : @kernel.Term) -> @kernel.Thm raise {
    if n == 1L {
      app_conv(tm)
    } else {
      let n1 = n - 1L
      @equal.thenc(@equal.rator_conv(t => app_n_conv(n1, t)), app_conv)(tm)
    }
  }
  fn fol_conv(
    hddata : @list.List[(@kernel.Term, Int64)],
    tm : @kernel.Term,
  ) -> @kernel.Thm raise {
    if @basics.is_forall(tm) {
      @equal.binder_conv(t => fol_conv(hddata, t))(tm)
    } else if @basics.is_conj(tm) || @basics.is_disj(tm) {
      @equal.binop_conv(t => fol_conv(hddata, t))(tm)
    } else {
      let (op, args) = @basics.strip_comb(tm)
      let refl_op = @kernel.refl(op)
      let th = args
        .map(t => fol_conv(hddata, t))
        .fold(init=refl_op, @kernel.mk_comb_rule)
      let tm_p = @kernel.rand(@kernel.concl(th))
      let n = try {
        let min_arity = @lib.assoc(op, hddata)
        Int32::to_int64(args.length()) - min_arity
      } catch {
        Failure(_) => 0L
        e => raise e
      }
      if n == 0L {
        th
      } else {
        @kernel.trans(th, app_n_conv(n, tm_p))
      }
    }
  }
  fn gen_fol_conv(
    heads : (
      @list.List[(@kernel.Term, Int64)],
      @list.List[(@kernel.Term, Int64)],
    ),
  ) -> @equal.Conv raise {
    let (cheads, vheads) = heads
    let hddata = if vheads.is_empty() {
      let hops = @lib.setify(cheads.map(p => p.0))
      fn getmin(h : @kernel.Term) -> (@kernel.Term, Int64) raise {
        let ns = @lib.mapfilter(
          (entry : (@kernel.Term, Int64)) => {
            let (k, n) = entry
            if k == h {
              n
            } else {
              @lib.failure()
            }
          },
          cheads,
        )
        if Int32::to_int64(ns.length()) < 2L {
          @lib.failure()
        } else {
          (h, @lib.end_itlist((a : Int64, b) => if a <= b { a } else { b }, ns))
        }
      }
      @lib.mapfilter(getmin, hops)
    } else {
      @lib.setify(vheads.concat(cheads).map(p => p.0)).map(t => {
        if @kernel.is_const(t) && @kernel.dest_const(t).0 == "=" {
          (t, 2L)
        } else {
          (t, 0L)
        }
      })
    }
    tm => fol_conv(hddata, tm)
  }
  asm_fol_tac_c.set(fn(gl : @tactics.Goal) -> @tactics.Goalstate raise {
    let (asl, _) = gl
    let headsp = @lib.itlist(
      (entry : (String, @kernel.Thm), acc) => get_thm_heads(entry.1)(acc),
      asl,
      (@list.List([]), @list.List([])),
    )
    let conv = gen_fol_conv(headsp)
    @tactics.rule_assum_tac(th => @equal.conv_rule(conv, th))(gl)
  })
}

///|
let asm_fol_tac_c : @lib.Cell[@tactics.Tactic] = @lib.Cell::new("ASM_FOL_TAC")

///|
/// `ASM_FOL_TAC`
pub fn asm_fol_tac(x : @tactics.Goal) -> @tactics.Goalstate raise {
  asm_fol_tac_c.get()(x)
}

///|
/// `PROP_ATOM_CONV`
pub fn prop_atom_conv(
  conv : @equal.Conv,
  tm : @kernel.Term,
) -> @kernel.Thm raise {
  match tm {
    @kernel.Term::Comb(
      @kernel.Term::Const("forall", _)
      | @kernel.Term::Const("?", _)
      | @kernel.Term::Const("?!", _),
      @kernel.Term::Abs(_, _),
    ) => @equal.binder_conv(t => prop_atom_conv(conv, t))(tm)
    @kernel.Term::Comb(
      @kernel.Term::Comb(
        @kernel.Term::Const("/\\", _)
        | @kernel.Term::Const("\\/", _)
        | @kernel.Term::Const("==>", _)
        | @kernel.Term::Const(
          "=",
          @kernel.HolType::Tyapp(
            "fun",
            More(
              @kernel.HolType::Tyapp("bool", Empty),
              tail=More(_, tail=Empty),
            ),
          ),
        ),
        _,
      ),
      _,
    ) => @equal.binop_conv(t => prop_atom_conv(conv, t))(tm)
    @kernel.Term::Comb(@kernel.Term::Const("~", _), _) =>
      @equal.rand_conv(t => prop_atom_conv(conv, t))(tm)
    _ => @equal.try_conv(conv)(tm)
  }
}

///|
fn load_steps() -> Unit raise {
  step_1()
  step_3()
  step_4()
  step_5()
  step_6()
  step_7()
  step_8()
  step_9()
  step_10()
  step_11()
  step_12()
  step_13()
  step_14()
}

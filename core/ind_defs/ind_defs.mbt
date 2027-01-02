// Translated from upstream ind_defs.ml; edit this file directly.

///|
fn strip_ncomb_aux(
  n : Int64,
  tm : @kernel.Term,
  acc : @list.List[@kernel.Term],
) -> (@kernel.Term, @list.List[@kernel.Term]) raise {
  if n < 1L {
    (tm, acc)
  } else {
    let (l, r) = @kernel.dest_comb(tm)
    strip_ncomb_aux(n - 1L, l, acc.prepend(r))
  }
}

///|
let strip_ncomb_fn : (Int64) -> ((@kernel.Term) -> (
  @kernel.Term,
  @list.List[@kernel.Term],
) raise) raise = fn(
  n : Int64,
) -> (@kernel.Term) -> (@kernel.Term, @list.List[@kernel.Term]) raise {
  fn(tm : @kernel.Term) -> (@kernel.Term, @list.List[@kernel.Term]) raise {
    strip_ncomb_aux(n, tm, @list.List([]))
  }
}

///|
/// `strip_ncomb`
pub fn strip_ncomb(
  n : Int64,
) -> ((@kernel.Term) -> (@kernel.Term, @list.List[@kernel.Term]) raise) raise {
  strip_ncomb_fn(n)
}

///|
/// `RIGHT_BETAS`
pub fn right_betas(
  tms : @list.List[@kernel.Term],
) -> (@kernel.Thm) -> @kernel.Thm raise {
  th => {
    tms.fold(init=th, (acc, a) => {
      @equal.conv_rule(
        @equal.rand_conv(@equal.beta_conv),
        @equal.ap_thm(acc, a),
      )
    })
  }
}

///|
/// EXISTS_EQUATION
fn step_3() -> Unit raise {
  let t21 = @tactics.first_assum(@tactics.match_mp_tac)
  let t20 = @tactics.exists_tac(@term_syntax.parse_term("(t : A)"))
  let t19 = @tactics.first_assum(@tactics.match_mp_tac)
  let t18 = @tactics.repeat_tac(@tactics.strip_tac)
  let tac = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @simp.rewrite_tac(@list.singleton(@bool.thm("EXISTS_DEF"))),
              @tactics.beta_tac,
            ),
            t18,
          ),
          t19,
        ),
        t20,
      ),
      t21,
    ),
    @tactics.refl_tac,
  )
  let pth = @tactics.prove(
    @term_syntax.parse_term(
      "∀ P : (A) -> Bool, ∀ t : A, (∀ x : A, x == t → P(x)) → op_q(P)",
    ),
    tac,
  )
  exists_equation_c.set(fn(
    tm : @kernel.Term,
  ) -> (@kernel.Thm) -> @kernel.Thm raise {
    fn(th : @kernel.Thm) -> @kernel.Thm raise {
      let (l, r) = @kernel.dest_eq(tm)
      let p = @kernel.mk_abs(l, @kernel.concl(th))
      let th1 = @equal.beta_conv(@kernel.mk_comb(p, l))
      let th2 = @bool.ispecl(@list.List([p, r]), pth)
      let th3 = @kernel.eq_mp(@equal.sym(th1), th)
      let th4 = @bool.gen(l, @bool.disch(tm, th3))
      @bool.mp(th2, th4)
    }
  })
}

///|
let exists_equation_c : @lib.Cell[
  (@kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) raise,
] = @lib.Cell::new("EXISTS_EQUATION")

///|
/// `EXISTS_EQUATION`
pub fn exists_equation(
  x : @kernel.Term,
) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
  exists_equation_c.get()(x)
}

///|
/// derive_nonschematic_inductive_relations
fn step_4() -> Unit raise {
  fn getconcl(tm : @kernel.Term) -> @kernel.Term raise {
    let bod = @lib.repeat(t => @basics.dest_forall(t).1, tm)
    @basics.dest_imp(bod).1 catch {
      Failure(_) => bod
      e => raise e
    }
  }
  let conj_aci_rule : (@kernel.Term) -> @kernel.Thm raise = @theorems.ac(
    @theorems.thm("CONJ_ACI"),
  )
  fn simple_disj_pair(th : @kernel.Thm) -> (@kernel.Thm, @kernel.Thm) raise {
    let (l, r) = @basics.dest_disj(@lib.hd(@kernel.hyp(th)))
    let rth = @bool.prove_hyp(@bool.disj2(l, @kernel.assume_rule(r)), th)
    (@bool.prove_hyp(@bool.disj1(@kernel.assume_rule(l), r), th), rth)
  }
  fn half_beta_expand(
    args : @list.List[@kernel.Term],
  ) -> (@kernel.Thm) -> @kernel.Thm raise {
    fn(th : @kernel.Thm) -> @kernel.Thm raise {
      @bool.genl(args, right_betas(args)(th))
    }
  }
  fn and_imps_conv(tm : @kernel.Term) -> @kernel.Thm raise {
    let ths = @bool.conjuncts_rule(@kernel.assume_rule(tm))
    let avs = @basics.strip_forall(@kernel.concl(@lib.hd(ths))).0
    let thl = ths.map(th => @bool.disch(tm, @bool.undisch(@bool.spec_all(th))))
    let th1 = @lib.end_itlist(@bool.simple_disj_cases, thl)
    let tm1 = @lib.hd(@kernel.hyp(th1))
    let th2 = @bool.genl(avs, @bool.disch(tm1, @bool.undisch(th1)))
    let tm2 = @kernel.concl(th2)
    let th3 = @bool.disch(
      tm2,
      @bool.undisch(@bool.spec_all(@kernel.assume_rule(tm2))),
    )
    let (thts, tht) = @lib.nsplit(simple_disj_pair, @lib.tl(ths), th3)
    fn proc_fn(th : @kernel.Thm) -> @kernel.Thm raise {
      let t = @lib.hd(@kernel.hyp(th))
      @bool.genl(avs, @bool.disch(t, @bool.undisch(th)))
    }
    let th4 = @lib.itlist(
      (th, acc) => @bool.conj(proc_fn(th), acc),
      thts,
      proc_fn(tht),
    )
    let disch_th4 = @bool.disch_all(th4)
    @bool.imp_antisym_rule(@bool.disch_all(th2), disch_th4)
  }
  let t_tm = @term_syntax.parse_term("true")
  let calculate_simp_sequence : (@list.List[_]) -> ((@list.List[(_, _)]) -> (
    @list.List[(_, _)],
    @list.List[(_, _)],
  ) raise) raise = avs => {
    plis => {
      let oks = getequs_l(avs, plis)
      (oks, @lib.subtract(plis, oks))
    }
  }
  fn forall_imps_conv(tm : @kernel.Term) -> @kernel.Thm raise {
    let (avs, bod) = @basics.strip_forall(tm)
    let th1 = @bool.disch(
      tm,
      @bool.undisch(@bool.spec_all(@kernel.assume_rule(tm))),
    )
    let th2 = @lib.itlist(@bool.simple_choose, avs, th1)
    let tm2 = @lib.hd(@kernel.hyp(th2))
    let th3 = @bool.disch(tm2, @bool.undisch(th2))
    let th4 = @kernel.assume_rule(@kernel.concl(th3))
    let ant = @equal.lhand(bod)
    let th5 = @lib.itlist(@bool.simple_exists, avs, @kernel.assume_rule(ant))
    let th6 = @bool.genl(avs, @bool.disch(ant, @bool.mp(th4, th5)))
    let disch_th6 = @bool.disch_all(th6)
    @bool.imp_antisym_rule(@bool.disch_all(th3), disch_th6)
  }
  fn canonicalize_clause(
    cls : @kernel.Term,
  ) -> (@list.List[@kernel.Term]) -> @kernel.Thm raise {
    fn(args : @list.List[@kernel.Term]) -> @kernel.Thm raise {
      let (avs, bimp) = @basics.strip_forall(cls)
      let (ant, con) = @basics.dest_imp(bimp) catch {
        Failure(_) => (t_tm, bimp)
        e => raise e
      }
      let (rel, xargs) = @basics.strip_comb(con)
      let plis = @lib.zip(args, xargs)
      let (yes, no) = calculate_simp_sequence(avs)(plis)
      let yes_rhs = yes.map(p => p.1)
      let nvs = @lib.filter(v => !yes_rhs.contains(v), avs)
      let eth = if @basics.is_imp(bimp) {
        let atm = @lib.itlist(
          (p : (@kernel.Term, @kernel.Term), acc) => {
            @bool.mk_conj(@basics.mk_eq(p.0, p.1), acc)
          },
          yes.concat(no),
          ant,
        )
        let (ths, tth) = @lib.nsplit(
          @bool.conj_pair,
          plis,
          @kernel.assume_rule(atm),
        )
        let thl = args.map(t => {
          @lib.find(th => @equal.lhs(@kernel.concl(th)) == t, ths)
        })
        let th0 = @bool.mp(@bool.specl(avs, @kernel.assume_rule(cls)), tth)
        let th1 = thl.fold(init=@kernel.refl(rel), @kernel.mk_comb_rule)
        let th2 = @kernel.eq_mp(@equal.sym(th1), th0)
        let th3 = @kernel.inst_rule(yes, @bool.disch(atm, th2))
        let lhand_th3 = @equal.lhand(@kernel.concl(th3))
        let tm4 = @lib.funpow(yes.length(), @kernel.rand, lhand_th3)
        let th4 = @lib.itlist(
          (p : (@kernel.Term, @kernel.Term), acc) => {
            @bool.conj(@kernel.refl(p.0), acc)
          },
          yes,
          @kernel.assume_rule(tm4),
        )
        let th5 = @bool.genl(
          args,
          @bool.genl(nvs, @bool.disch(tm4, @bool.mp(th3, th4))),
        )
        let asm_th5 = @kernel.assume_rule(@kernel.concl(th5))
        let th6 = @bool.specl(nvs, @bool.specl(plis.map(p => p.1), asm_th5))
        let th7 = @lib.itlist(
          (p : (@kernel.Term, @kernel.Term), acc) => {
            @bool.conj(@kernel.refl(p.1), acc)
          },
          no,
          @kernel.assume_rule(ant),
        )
        let th8 = @bool.genl(avs, @bool.disch(ant, @bool.mp(th6, th7)))
        let disch_th8 = @bool.disch_all(th8)
        @bool.imp_antisym_rule(@bool.disch_all(th5), disch_th8)
      } else {
        let atm = @bool.list_mk_conj(
          yes.concat(no).map(p => @basics.mk_eq(p.0, p.1)),
        )
        let ths = @bool.conjuncts_rule(@kernel.assume_rule(atm))
        let thl = args.map(t => {
          @lib.find(th => @equal.lhs(@kernel.concl(th)) == t, ths)
        })
        let th0 = @bool.specl(avs, @kernel.assume_rule(cls))
        let th1 = thl.fold(init=@kernel.refl(rel), @kernel.mk_comb_rule)
        let th2 = @kernel.eq_mp(@equal.sym(th1), th0)
        let th3 = @kernel.inst_rule(yes, @bool.disch(atm, th2))
        let lhand_th3 = @equal.lhand(@kernel.concl(th3))
        let tm4 = @lib.funpow(yes.length(), @kernel.rand, lhand_th3)
        let th4 = @lib.itlist(
          (p : (@kernel.Term, @kernel.Term), acc) => {
            @bool.conj(@kernel.refl(p.0), acc)
          },
          yes,
          @kernel.assume_rule(tm4),
        )
        let th5 = @bool.genl(
          args,
          @bool.genl(nvs, @bool.disch(tm4, @bool.mp(th3, th4))),
        )
        let asm_th5 = @kernel.assume_rule(@kernel.concl(th5))
        let th6 = @bool.specl(nvs, @bool.specl(plis.map(p => p.1), asm_th5))
        let th7 = @lib.end_itlist(@bool.conj, no.map(p => @kernel.refl(p.1)))
        let th8 = @bool.genl(avs, @bool.mp(th6, th7))
        let disch_th8 = @bool.disch_all(th8)
        @bool.imp_antisym_rule(@bool.disch_all(th5), disch_th8)
      }
      let rhs_eth = @kernel.rand(@kernel.concl(eth))
      let ftm = @lib.funpow(
        args.length(),
        t => @basics.body(@kernel.rand(t)),
        rhs_eth,
      )
      @kernel.trans(
        eth,
        @lib.itlist(@drule.mk_forall_rule, args, forall_imps_conv(ftm)),
      )
    }
  }
  fn canonicalize_clauses(
    clauses : @list.List[@kernel.Term],
  ) -> @kernel.Thm raise {
    let concls = clauses.map(getconcl)
    let uncs = concls.map(@basics.strip_comb)
    let rels = @lib.itlist(
      (p : (@kernel.Term, @list.List[@kernel.Term]), acc) => {
        @lib.insert(p.0, acc)
      },
      uncs,
      @list.List([]),
    )
    let xargs = rels.map(r => @lib.assoc(r, uncs))
    let closed = @bool.list_mk_conj(clauses)
    let avoids = @basics.variables(closed)
    let flargs = @basics.make_args(
      "a",
      avoids,
      @lib.end_itlist((a : @list.List[@kernel.Term], b) => a.concat(b), xargs).map(
        @kernel.type_of,
      ),
    )
    let zargs = @lib.zip(rels, @lib.shareout(xargs, flargs))
    let cargs = uncs.map(entry => @lib.assoc(entry.0, zargs))
    let cthms = @lib.map2((c, a) => canonicalize_clause(c)(a), clauses, cargs)
    let pclauses = cthms.map(th => @kernel.rand(@kernel.concl(th)))
    fn collectclauses(tm : @kernel.Term) -> @list.List[@kernel.Term] raise {
      @lib.mapfilter(
        (t : (@kernel.Term, @kernel.Term)) => {
          if t.0 == tm {
            t.1
          } else {
            @lib.failure()
          }
        },
        @lib.zip(uncs.map(p => p.0), pclauses),
      )
    }
    let clausell = rels.map(collectclauses)
    let cclausel = clausell.map(@bool.list_mk_conj)
    let cclauses = @bool.list_mk_conj(cclausel)
    let oclauses = @bool.list_mk_conj(pclauses)
    let eth = conj_aci_rule(@basics.mk_eq(oclauses, cclauses))
    let pth = @kernel.trans(@lib.end_itlist(@drule.mk_conj_rule, cthms), eth)
    @kernel.trans(
      pth,
      @lib.end_itlist(@drule.mk_conj_rule, cclausel.map(and_imps_conv)),
    )
  }
  fn derive_canon_inductive_relations(
    clauses : @list.List[@kernel.Term],
  ) -> @kernel.Thm raise {
    let closed = @bool.list_mk_conj(clauses)
    let clauses = @basics.conjuncts(closed)
    let (vargs, bodies) = clauses.map(@basics.strip_forall).unzip()
    let (ants, concs) = bodies.map(@basics.dest_imp).unzip()
    let rels = concs.map(t => @lib.repeat(@kernel.rator, t))
    let avoids = @basics.variables(closed)
    let rels_p = @basics.variants(avoids, rels)
    let crels = @lib.zip(rels_p, rels)
    fn prime_fn(tm : @kernel.Term) -> @kernel.Term raise {
      @basics.subst(crels, tm)
    }
    let closed_p = prime_fn(closed)
    fn mk_def(
      arg : @list.List[@kernel.Term],
    ) -> (@kernel.Term) -> @kernel.Term raise {
      fn(con : @kernel.Term) -> @kernel.Term raise {
        let def_rhs = @basics.list_mk_abs(
          arg,
          @bool.list_mk_forall(rels_p, @bool.mk_imp(closed_p, prime_fn(con))),
        )
        @basics.mk_eq(@lib.repeat(@kernel.rator, con), def_rhs)
      }
    }
    let deftms = @lib.map2((a, c) => mk_def(a)(c), vargs, concs)
    let defthms = @lib.map2(
      (a, th) => half_beta_expand(a)(th),
      vargs,
      deftms.map(@kernel.assume_rule),
    )
    fn mk_ind(
      args : @list.List[@kernel.Term],
    ) -> (@kernel.Thm) -> @kernel.Thm raise {
      fn(th : @kernel.Thm) -> @kernel.Thm raise {
        let th1 = @bool.eq_imp_rule(@bool.spec_all(th)).0
        let ant = @equal.lhand(@kernel.concl(th1))
        let th2 = @bool.specl(rels_p, @bool.undisch(th1))
        @bool.genl(args, @bool.disch(ant, @bool.undisch(th2)))
      }
    }
    let indthms = @lib.map2((a, th) => mk_ind(a)(th), vargs, defthms)
    let indthmr = @lib.end_itlist(@bool.conj, indthms)
    let indthm = @bool.genl(rels_p, @bool.disch(closed_p, indthmr))
    let mconcs = @lib.map2(
      (a, t) => @bool.list_mk_forall(a, @bool.mk_imp(t, prime_fn(t))),
      vargs,
      ants,
    )
    let mconcs_conj = @bool.list_mk_conj(mconcs)
    let monotm = @bool.mk_imp(@kernel.concl(indthmr), mconcs_conj)
    let monothm = @kernel.assume_rule(
      @bool.list_mk_forall(rels, @bool.list_mk_forall(rels_p, monotm)),
    )
    let closthm = @kernel.assume_rule(closed_p)
    let ind_inst = @bool.mp(@bool.specl(rels_p, indthm), closthm)
    let monothms = @bool.conjuncts_rule(
      @bool.mp(@bool.spec_all(monothm), ind_inst),
    )
    let closthms = @bool.conjuncts_rule(closthm)
    fn prove_rule(
      mth : @kernel.Thm,
    ) -> ((@kernel.Thm, @kernel.Thm)) -> @kernel.Thm raise {
      fn(pair : (@kernel.Thm, @kernel.Thm)) -> @kernel.Thm raise {
        let (cth, dth) = pair
        let (avs, bod) = @basics.strip_forall(@kernel.concl(mth))
        let spec_cth = @bool.specl(avs, cth)
        let th1 = @bool.imp_trans(@bool.specl(avs, mth), spec_cth)
        let th2 = @bool.genl(rels_p, @bool.disch(closed_p, @bool.undisch(th1)))
        let th3 = @kernel.eq_mp(@equal.sym(@bool.specl(avs, dth)), th2)
        @bool.genl(avs, @bool.disch(@equal.lhand(bod), th3))
      }
    }
    let rulethms = @lib.map2(
      (mth, pair) => prove_rule(mth)(pair),
      monothms,
      @lib.zip(closthms, defthms),
    )
    let rulethm = @lib.end_itlist(@bool.conj, rulethms)
    let dtms = @lib.map2(@basics.list_mk_abs, vargs, ants)
    let double_subst = @lib.zip(dtms, rels)
    fn double_fn(tm : @kernel.Term) -> @kernel.Term raise {
      @basics.subst(double_subst, tm)
    }
    fn mk_unbetas(
      tm : @kernel.Term,
    ) -> (@kernel.Term) -> (@kernel.Thm, (@kernel.Thm, @kernel.Thm)) raise {
      fn(
        dtm : @kernel.Term,
      ) -> (@kernel.Thm, (@kernel.Thm, @kernel.Thm)) raise {
        let (avs, bod) = @basics.strip_forall(tm)
        let (il, r) = @kernel.dest_comb(bod)
        let (i, l) = @kernel.dest_comb(il)
        let refl_dtm = @kernel.refl(dtm)
        let bth = right_betas(avs)(refl_dtm)
        let munb = @equal.ap_thm(@equal.ap_term(i, bth), r)
        let iunb = @equal.ap_term(@kernel.mk_comb(i, double_fn(l)), bth)
        let junb = @equal.ap_term(@kernel.mk_comb(i, r), bth)
        fn quantify(th : @kernel.Thm) -> @kernel.Thm raise {
          @lib.itlist(@drule.mk_forall_rule, avs, th)
        }
        let q_junb = quantify(junb)
        let pair_ij = (quantify(iunb), q_junb)
        (quantify(munb), pair_ij)
      }
    }
    let unths = @lib.map2((c, d) => mk_unbetas(c)(d), clauses, dtms)
    let irthm = @kernel.eq_mp(
      @equal.sym(@lib.end_itlist(@drule.mk_conj_rule, unths.map(t => t.0))),
      rulethm,
    )
    let mrthm = @bool.mp(@bool.specl(rels, @bool.specl(dtms, monothm)), irthm)
    let imrth = @kernel.eq_mp(
      @equal.sym(@lib.end_itlist(@drule.mk_conj_rule, unths.map(t => t.1.0))),
      mrthm,
    )
    let ifthm = @bool.mp(@bool.specl(dtms, indthm), imrth)
    let fthm = @kernel.eq_mp(
      @lib.end_itlist(@drule.mk_conj_rule, unths.map(t => t.1.1)),
      ifthm,
    )
    fn mk_case(th1 : @kernel.Thm) -> (@kernel.Thm) -> @kernel.Thm raise {
      fn(th2 : @kernel.Thm) -> @kernel.Thm raise {
        let avs = @basics.strip_forall(@kernel.concl(th1)).0
        let spec_th2 = @bool.spec_all(th2)
        @bool.genl(avs, @bool.imp_antisym_rule(@bool.spec_all(th1), spec_th2))
      }
    }
    let rule_conjs = @bool.conjuncts_rule(rulethm)
    let casethm = @lib.end_itlist(
      @bool.conj,
      @lib.map2(
        (th1, th2) => mk_case(th1)(th2),
        @bool.conjuncts_rule(fthm),
        rule_conjs,
      ),
    )
    @bool.conj(rulethm, @bool.conj(indthm, casethm))
  }
  derive_nonschematic_inductive_relations_c.set(fn(
    tm : @kernel.Term,
  ) -> @kernel.Thm raise {
    let clauses = @basics.conjuncts(tm)
    let canonthm = canonicalize_clauses(clauses)
    let canonthm_p = @equal.sym(canonthm)
    let pclosed = @kernel.rand(@kernel.concl(canonthm))
    let pclauses = @basics.conjuncts(pclosed)
    let rawthm = derive_canon_inductive_relations(pclauses)
    let (rulethm, otherthms) = @bool.conj_pair(rawthm)
    let (indthm, casethm) = @bool.conj_pair(otherthms)
    let rulethm_p = @kernel.eq_mp(canonthm_p, rulethm)
    let indthm_p = @equal.conv_rule(
      @equal.once_depth_conv(@simp.rewr_conv(canonthm_p)),
      indthm,
    )
    @bool.conj(rulethm_p, @bool.conj(indthm_p, casethm))
  })
}

///|
let derive_nonschematic_inductive_relations_c : @lib.Cell[
  (@kernel.Term) -> @kernel.Thm raise,
] = @lib.Cell::new("derive_nonschematic_inductive_relations")

///|
/// `derive_nonschematic_inductive_relations`
pub fn derive_nonschematic_inductive_relations(
  x : @kernel.Term,
) -> @kernel.Thm raise {
  derive_nonschematic_inductive_relations_c.get()(x)
}

///|
fn[TA, TB : Eq] getequs_l(
  avs : @list.List[TB],
  plis : @list.List[(TA, TB)],
) -> @list.List[(TA, TB)] raise {
  match plis {
    Empty => @list.List([])
    More(h, tail=t) => {
      let r = h.1
      if avs.contains(r) {
        getequs_l(avs, @lib.filter(p => r != p.1, t)).prepend(h)
      } else {
        getequs_l(avs, t)
      }
    }
  }
}

///|
/// monotonicity_theorems
fn step_5() -> Unit {
  @theory.monotonicity_theorems.val = @list.List([
    @theorems.thm("MONO_AND"),
    @theorems.thm("MONO_OR"),
    @theorems.thm("MONO_IMP"),
    @theorems.thm("MONO_NOT"),
    @theorems.thm("MONO_EXISTS"),
    @theorems.thm("MONO_FORALL"),
  ])
}

///|
/// `monotonicity_theorems`
pub fn monotonicity_theorems() -> Ref[@list.List[@kernel.Thm]] {
  @theory.monotonicity_theorems
}

///|
/// MONO_TAC
fn step_6() -> Unit raise {
  let imp = @term_syntax.parse_term("op_eq_eq_gt")
  let imp_refl = @itab.itaut(@term_syntax.parse_term("∀ p : Bool, p → p"))
  let mono_abs_tac : @tactics.Tactic = fn(
    gl : @tactics.Goal,
  ) -> @tactics.Goalstate raise {
    let (asl, w) = gl
    let (ant, con) = @basics.dest_imp(w)
    let vars = @basics.strip_comb(con).1
    let rnum = Int32::to_int64(vars.length()) - 1L
    let (hd1, args1) = strip_ncomb(rnum)(ant)
    let (hd2, _) = strip_ncomb(rnum)(con)
    let th1 = args1.fold(init=@equal.beta_conv(hd1), @equal.ap_thm)
    let th2 = args1.fold(init=@equal.beta_conv(hd2), @equal.ap_thm)
    let th3 = @kernel.mk_comb_rule(@equal.ap_term(imp, th1), th2)
    @tactics.conv_tac(@simp.rewr_conv(th3))((asl, w))
  }
  fn apply_monotac(
    tacs : @list.List[(String, @tactics.Tactic)],
  ) -> @tactics.Tactic {
    fn(gl : @tactics.Goal) -> @tactics.Goalstate raise {
      let (asl, w) = gl
      let (a, c) = @basics.dest_imp(w)
      if @basics.aconv(a, c) {
        @tactics.accept_tac(@bool.spec(a, imp_refl))((asl, w))
      } else {
        let cn = @kernel.dest_const(@lib.repeat(@kernel.rator, c)).0 catch {
            Failure(_) => ""
            e => raise e
          }
        @lib.tryfind(
          (entry : (String, @tactics.Tactic)) => {
            let (k, t) = entry
            if k == cn {
              t((asl, w))
            } else {
              @lib.failure()
            }
          },
          tacs,
        )
      }
    }
  }
  mono_tac_c.set(fn(gl : @tactics.Goal) -> @tactics.Goalstate raise {
    let tacs = @lib.itlist(
      fn(
        th : @kernel.Thm,
        l : @list.List[(String, @tactics.Tactic)],
      ) -> @list.List[(String, @tactics.Tactic)] raise {
        let ft = @lib.repeat(
          @kernel.rator,
          @lib.funpow(2, @kernel.rand, @kernel.concl(th)),
        )
        let c = @kernel.dest_const(ft).0 catch {
            Failure(_) => ""
            e => raise e
          }
        let conj_tac = @tactics.repeat_tac(@tactics.conj_tac)
        let bc_tac = backchain_tac_l(th)
        l.prepend((c, @tactics.then_tac(bc_tac, conj_tac)))
      },
      monotonicity_theorems().val,
      @list.singleton(("", mono_abs_tac)),
    )
    let apply_tac = apply_monotac(tacs)
    let mono_step_tac : @tactics.Tactic = @tactics.then_tac(
      @tactics.repeat_tac(@tactics.gen_tac),
      apply_tac,
    )
    let rewrite_tac = @simp.asm_rewrite_tac(@list.List([]))
    @tactics.then_tac(@tactics.repeat_tac(mono_step_tac), rewrite_tac)(gl)
  })
}

///|
let mono_tac_c : @lib.Cell[@tactics.Tactic] = @lib.Cell::new("MONO_TAC")

///|
/// `MONO_TAC`
pub fn mono_tac(x : @tactics.Goal) -> @tactics.Goalstate raise {
  mono_tac_c.get()(x)
}

///|
fn backchain_tac_l(th : @kernel.Thm) -> @tactics.Tactic raise {
  let match_fn : (@kernel.Term) -> @kernel.Thm raise = @drule.part_match(
    t => @basics.dest_imp(t).1,
    th,
  )
  fn(gl : @tactics.Goal) -> @tactics.Goalstate raise {
    let (asl, w) = gl
    let th1 = match_fn(w)
    let (ant, _) = @basics.dest_imp(@kernel.concl(th1))
    (
      @tactics.null_meta,
      @list.singleton((asl, ant)),
      fn(
        i : @drule.Instantiation,
        ths : @list.List[@kernel.Thm],
      ) -> @kernel.Thm raise {
        match ths {
          More(t, tail=Empty) =>
            @drule.match_mp(@drule.instantiate_rule(i, th1))(t)
          _ => raise @lib.MatchFailure("tscript.ml:262")
        }
      },
    )
  }
}

///|
/// prove_monotonicity_hyps
fn step_7() -> Unit raise {
  let conj_tac = @tactics.repeat_tac(@tactics.conj_tac)
  let disch_tac = @tactics.disch_then(
    @tactics.repeat_tcl(@tactics.conjuncts_then)(th => @tactics.assume_tac(th)),
  )
  let tac : @tactics.Tactic = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), disch_tac),
      conj_tac,
    ),
    mono_tac,
  )
  fn prove_mth(t : @kernel.Term) -> @kernel.Thm raise {
    @tactics.prove(t, tac)
  }
  prove_monotonicity_hyps_c.set(fn(th : @kernel.Thm) -> @kernel.Thm raise {
    let mths = @lib.mapfilter(
      prove_mth,
      @lib.filter(t => !@basics.is_eq(t), @kernel.hyp(th)),
    )
    @lib.itlist(@bool.prove_hyp, mths, th)
  })
}

///|
let prove_monotonicity_hyps_c : @lib.Cell[(@kernel.Thm) -> @kernel.Thm raise] = @lib.Cell::new(
  "prove_monotonicity_hyps",
)

///|
/// `prove_monotonicity_hyps`
pub fn prove_monotonicity_hyps(x : @kernel.Thm) -> @kernel.Thm raise {
  prove_monotonicity_hyps_c.get()(x)
}

///|
/// the_inductive_definitions
fn step_8() -> Unit {
  @theory.the_inductive_definitions.val = @list.List([])
}

///|
/// `the_inductive_definitions`
pub fn the_inductive_definitions() -> Ref[
  @list.List[(@kernel.Thm, @kernel.Thm, @kernel.Thm)],
] {
  @theory.the_inductive_definitions
}

///|
fn pare_comb(
  qvs : @list.List[@kernel.Term],
  tm : @kernel.Term,
) -> @kernel.Term raise {
  if @lib.intersect(@kernel.frees(tm), qvs).is_empty() &&
    @basics.strip_comb(tm).1.all(@kernel.is_var) {
    tm
  } else {
    pare_comb(qvs, @kernel.rator(tm))
  }
}

///|
fn generalize_schematic_variables(
  gflag : Bool,
  vs : @list.List[@kernel.Term],
  th : @kernel.Thm,
) -> @kernel.Thm raise {
  fn generalize_def(tm : @kernel.Term, th : @kernel.Thm) -> @kernel.Thm raise {
    let (l, r) = @kernel.dest_eq(tm)
    let (lname, lty) = @kernel.dest_var(l)
    let l_p = @kernel.mk_var(
      lname,
      @lib.itlist(
        (v, acc) => @basics.mk_fun_ty(@kernel.type_of(v), acc),
        vs,
        lty,
      ),
    )
    let r_p = @basics.list_mk_abs(vs, r)
    let tm_p = @basics.mk_eq(l_p, r_p)
    let asm_tm_p = @kernel.assume_rule(tm_p)
    let th0 = right_betas(vs)(asm_tm_p)
    let disch_th = @bool.disch(tm, th)
    let th1 = @kernel.inst_rule(
      @list.singleton((@equal.lhs(@kernel.concl(th0)), l)),
      disch_th,
    )
    @bool.mp(th1, th0)
  }
  let (defs, others) = @lib.partition(@basics.is_eq, @kernel.hyp(th))
  let th1 = @lib.itlist(generalize_def, defs, th)
  if gflag {
    let others_p = others.map(t => {
      let fvs = @kernel.frees(t)
      @bool.specl(fvs, @kernel.assume_rule(@bool.list_mk_forall(fvs, t)))
    })
    @bool.genl(vs, @lib.itlist(@bool.prove_hyp, others_p, th1))
  } else {
    th1
  }
}

///|
fn derive_existence(th : @kernel.Thm) -> @kernel.Thm raise {
  let defs = @lib.filter(@basics.is_eq, @kernel.hyp(th))
  @lib.itlist((d, acc) => exists_equation(d)(acc), defs, th)
}

///|
fn make_definitions(th : @kernel.Thm) -> @kernel.Thm raise {
  let defs = @lib.filter(@basics.is_eq, @kernel.hyp(th))
  let dths = defs.map(@drule.new_definition)
  let def_lhs = defs.map(@equal.lhs)
  let insts = @lib.zip(dths.map(d => @equal.lhs(@kernel.concl(d))), def_lhs)
  dths.fold(
    init=@kernel.inst_rule(insts, @lib.itlist(@bool.disch, defs, th)),
    @bool.mp,
  )
}

///|
fn unschematize_clauses(
  clauses : @list.List[@kernel.Term],
) -> (@list.List[@kernel.Term], @list.List[@kernel.Term]) raise {
  let schem = clauses.map(cls => {
    let (avs, bod) = @basics.strip_forall(cls)
    pare_comb(
      avs,
      @basics.dest_imp(bod).1 catch {
        Failure(_) => bod
        e => raise e
      },
    )
  })
  let schems = @lib.setify(schem)
  if @kernel.is_var(@lib.hd(schem)) {
    (clauses, @list.List([]))
  } else if Int32::to_int64(
      @lib.setify(schems.map(t => @basics.strip_comb(t).1)).length(),
    ) !=
    1L {
    raise Failure("Schematic variables not used consistently")
  } else {
    let avoids = @basics.variables(@bool.list_mk_conj(clauses))
    fn hack_fn(tm : @kernel.Term) -> @kernel.Term raise {
      let ty = @kernel.type_of(tm)
      @kernel.mk_var(@kernel.dest_var(@lib.repeat(@kernel.rator, tm)).0, ty)
    }
    let grels = @basics.variants(avoids, schems.map(hack_fn))
    let crels = @lib.zip(grels, schems)
    let clauses_p = clauses.map(t => @basics.subst(crels, t))
    (clauses_p, @basics.strip_comb(@lib.hd(schems)).1)
  }
}

///|
fn find_redefinition(
  tm : @kernel.Term,
) -> ((@kernel.Thm, @kernel.Thm, @kernel.Thm)) -> (
  (@kernel.Thm, @kernel.Thm, @kernel.Thm),
  @kernel.Thm,
) raise {
  fn(
    trip : (@kernel.Thm, @kernel.Thm, @kernel.Thm),
  ) -> ((@kernel.Thm, @kernel.Thm, @kernel.Thm), @kernel.Thm) raise {
    let (rth, _, _) = trip
    (trip, @drule.part_match(t => t, rth)(tm))
  }
}

///|
fn prove_inductive_properties(
  tm : @kernel.Term,
) -> (@list.List[@kernel.Term], @kernel.Thm) raise {
  let clauses = @basics.conjuncts(tm)
  let (clauses_p, fvs) = unschematize_clauses(clauses)
  let th = derive_nonschematic_inductive_relations(
    @bool.list_mk_conj(clauses_p),
  )
  (fvs, prove_monotonicity_hyps(th))
}

///|
/// `prove_inductive_relations_exist`
pub fn prove_inductive_relations_exist(tm : @kernel.Term) -> @kernel.Thm raise {
  let (fvs, th1) = prove_inductive_properties(tm)
  let th2 = generalize_schematic_variables(true, fvs, th1)
  derive_existence(th2)
}

///|
/// `new_inductive_definition`
pub fn new_inductive_definition(
  tm : @kernel.Term,
) -> (@kernel.Thm, @kernel.Thm, @kernel.Thm) raise {
  try {
    let tm_p = @basics.strip_forall(tm).1
    let defs = the_inductive_definitions().val
    let (th, _) = @lib.tryfind(find_redefinition(tm_p), defs)
    @lib.warn(true, "Benign redefinition of inductive predicate")
    th
  } catch {
    Failure(_) => {
      let (fvs, th1) = prove_inductive_properties(tm)
      let th2 = generalize_schematic_variables(true, fvs, th1)
      let th3 = make_definitions(th2)
      let avs = @basics.strip_forall(@kernel.concl(th3)).0
      let (r, ic) = @bool.conj_pair(@bool.specl(avs, th3))
      let (i, c) = @bool.conj_pair(ic)
      let gen_c = @bool.genl(avs, c)
      let gen_i = @bool.genl(avs, i)
      let thtr = (@bool.genl(avs, r), gen_i, gen_c)
      the_inductive_definitions().val = the_inductive_definitions().val.prepend(
        thtr,
      )
      thtr
    }
    e => raise e
  }
}

///|
/// derive_strong_induction
fn step_10() -> Unit raise {
  fn dest_ibod(
    tm : @kernel.Term,
  ) -> (Int64, (@kernel.Term, @kernel.Term)) raise {
    let (avs, ibod) = @basics.strip_forall(tm)
    let n = Int32::to_int64(avs.length())
    let n_int = @lib.int64_to_int(n)
    fn prator(t : @kernel.Term) -> @kernel.Term raise {
      @lib.funpow(n_int, @kernel.rator, t)
    }
    let (ant, con) = @basics.dest_imp(ibod)
    let pcon = prator(con)
    (n, (prator(ant), pcon))
  }
  fn prove_triv(tm : @kernel.Term) -> @kernel.Thm raise {
    if @basics.is_conj(tm) {
      let rhs = prove_triv(@kernel.rand(tm))
      @bool.conj(prove_triv(@equal.lhand(tm)), rhs)
    } else {
      let (avs, bod) = @basics.strip_forall(tm)
      let (a, c) = @basics.dest_imp(bod)
      let ths = @bool.conjuncts_rule(@kernel.assume_rule(a))
      let th = @lib.find(th => @basics.aconv(c, @kernel.concl(th)), ths)
      @bool.genl(avs, @bool.disch(a, th))
    }
  }
  fn weaken_triv(th : @kernel.Thm) -> @kernel.Thm raise {
    if @basics.is_conj(@kernel.concl(th)) {
      let rhs = weaken_triv(@bool.conjunct2(th))
      @bool.conj(weaken_triv(@bool.conjunct1(th)), rhs)
    } else {
      let (avs, _) = @basics.strip_forall(@kernel.concl(th))
      let th1 = @bool.specl(avs, th)
      let a = @basics.dest_imp(@kernel.concl(th1)).0
      @bool.genl(avs, @bool.disch(a, @bool.conjunct2(@bool.undisch(th1))))
    }
  }
  let match_imps : (@kernel.Thm) -> @kernel.Thm raise = @drule.match_mp(
    @theorems.thm("MONO_AND"),
  )
  derive_strong_induction_c.set(fn(
    pair : (@kernel.Thm, @kernel.Thm),
  ) -> @kernel.Thm raise {
    let (rth, ith) = pair
    let (ovs, ibod) = @basics.strip_forall(@kernel.concl(ith))
    let (iant, icon) = @basics.dest_imp(ibod)
    let (ns, prrs) = @basics.conjuncts(icon).map(dest_ibod).unzip()
    let (rs, ps) = prrs.unzip()
    let gs = @basics.variants(@basics.variables(ibod), ps)
    let n_len = Int32::to_int64(ns.length())
    let (svs, _) = @lib.chop_list(
      @lib.int64_to_int(Int32::to_int64(ovs.length()) - n_len),
      ovs,
    )
    let sth = @bool.specl(svs, rth)
    let jth = @bool.specl(svs, ith)
    let gimps = @basics.subst(@lib.zip(gs, rs), icon)
    let prs = @lib.map2(
      (n, rp) => {
        let (r, p) = rp
        let r_ty = @kernel.type_of(r)
        let (tys, _) = @lib.nsplit(@basics.dest_fun_ty, @lib.range(1L, n), r_ty)
        let gvs = tys.map(@basics.genvar)
        let p_gvs = @basics.list_mk_comb(p, gvs)
        @basics.list_mk_abs(
          gvs,
          @bool.mk_conj(@basics.list_mk_comb(r, gvs), p_gvs),
        )
      },
      ns,
      prrs,
    )
    fn modify_rule(rcl : @kernel.Thm) -> (@kernel.Term) -> @kernel.Thm raise {
      fn(itm : @kernel.Term) -> @kernel.Thm raise {
        let (avs, bod) = @basics.strip_forall(itm)
        if @basics.is_imp(bod) {
          let (a, c) = @basics.dest_imp(bod)
          let mgoal = @bool.mk_imp(
            gimps,
            @bool.mk_imp(@kernel.vsubst(@lib.zip(gs, ps), a), a),
          )
          let mth = @kernel.assume_rule(
            @bool.list_mk_forall(gs.concat(ps.concat(avs)), mgoal),
          )
          let ith_r = @equal.beta_rule(
            @bool.specl(prs.concat(rs.concat(avs)), mth),
          )
          let jth_r = @bool.mp(
            ith_r,
            prove_triv(@equal.lhand(@kernel.concl(ith_r))),
          )
          let t = @equal.lhand(@kernel.concl(jth_r))
          let kth_r = @bool.undisch(jth_r)
          let ntm = @bool.list_mk_forall(avs, @bool.mk_imp(t, c))
          let lth_r = @bool.mp(@bool.specl(avs, rcl), kth_r)
          let lth_p = @bool.undisch(@bool.specl(avs, @kernel.assume_rule(ntm)))
          @bool.disch(
            ntm,
            @bool.genl(avs, @bool.disch(t, @bool.conj(lth_r, lth_p))),
          )
        } else {
          let spec_itm = @bool.specl(avs, @kernel.assume_rule(itm))
          @bool.disch(
            itm,
            @bool.genl(avs, @bool.conj(@bool.specl(avs, rcl), spec_itm)),
          )
        }
      }
    }
    let iant_conjs = @basics.conjuncts(iant)
    let mimps = @lib.map2(
      (rcl, itm) => modify_rule(rcl)(itm),
      @bool.conjuncts_rule(sth),
      iant_conjs,
    )
    let th1 = @lib.end_itlist(
      (th_a, th_b) => match_imps(@bool.conj(th_a, th_b)),
      mimps,
    )
    let th2 = @equal.beta_rule(@bool.specl(prs, jth))
    let th3 = @bool.imp_trans(th1, th2)
    let nasm = @equal.lhand(@kernel.concl(th3))
    let th4 = @bool.genl(ps, @bool.disch(nasm, weaken_triv(@bool.undisch(th3))))
    @bool.genl(svs, prove_monotonicity_hyps(th4))
  })
}

///|
let derive_strong_induction_c : @lib.Cell[
  ((@kernel.Thm, @kernel.Thm)) -> @kernel.Thm raise,
] = @lib.Cell::new("derive_strong_induction")

///|
/// `derive_strong_induction`
pub fn derive_strong_induction(
  x : (@kernel.Thm, @kernel.Thm),
) -> @kernel.Thm raise {
  derive_strong_induction_c.get()(x)
}

///|
fn load_steps() -> Unit raise {
  step_3()
  step_4()
  step_5()
  step_6()
  step_7()
  step_8()
  step_10()
}

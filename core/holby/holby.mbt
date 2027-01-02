// Translated from upstream Examples/holby.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Examples/holby")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// `unconditional_enter`
fn[TA, TB] unconditional_enter(
  x6 : (@kernel.Term, TB),
  net : @nets.Net[((TA) -> Bool raise, TB)],
) -> @nets.Net[((TA) -> Bool raise, TB)] {
  let (tm, y) = x6
  @nets.enter_fn(Default::default(), tm, (fn(_ : TA) -> Bool { true }, y), net)
}

///|
/// `conditional_enter`
fn[TA] conditional_enter(
  x9 : (@kernel.Term, TA),
  net : @nets.Net[TA],
) -> @nets.Net[TA] {
  let (tm, condy) = x9
  @nets.enter_fn(Default::default(), tm, condy, net)
}

///|
/// `careful_lookup`
fn[TA] careful_lookup(
  tm : @kernel.Term,
  net : @nets.Net[((@kernel.Term) -> Bool raise, TA)],
) -> @list.List[TA] raise {
  @lib.filter(
    fn(x14 : ((@kernel.Term) -> Bool raise, TA)) -> Bool raise {
      let (c, _) = x14
      c(tm)
    },
    @nets.lookup(tm, net),
  ).map(fn(x13 : ((@kernel.Term) -> Bool raise, TA)) -> TA { x13.1 })
}

///|
/// SPLIT_THEN
fn step_1() -> Unit raise {
  let action_disj : (@kernel.Thm) -> ((
    (@list.List[@kernel.Thm]) -> @kernel.Thm raise,
  ) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise = fn(
    th_3 : @kernel.Thm,
  ) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) -> ((
    @list.List[@kernel.Thm],
  ) -> @kernel.Thm raise) raise {
    fn(
      f_3 : (@list.List[@kernel.Thm]) -> @kernel.Thm raise,
    ) -> (@list.List[@kernel.Thm]) -> @kernel.Thm raise {
      fn(oths_3 : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
        let th1 = f_3(
          oths_3.prepend(@kernel.assume_rule(@equal.lhand(@kernel.concl(th_3)))),
        )
        let th2 = f_3(
          oths_3.prepend(@kernel.assume_rule(@kernel.rand(@kernel.concl(th_3)))),
        )
        @bool.disj_cases(th_3, th1, th2)
      }
    }
  }
  let (tm_1, act) = action_taut_l(
    @term_syntax.parse_term(
      "!((p : Bool) == (q : Bool)) == (p && !q || !p && q)",
    ),
  )
  let cond : (@kernel.Term) -> Bool raise = fn(
    tm_2 : @kernel.Term,
  ) -> Bool raise {
    @kernel.type_of(@kernel.rand(@kernel.rand(tm_2))) == @kernel.bool_ty
  }
  let (tm_3, act_1) = action_taut_l(
    @term_syntax.parse_term(
      "((p : Bool) == (q : Bool)) == (p && q || !p && !q)",
    ),
  )
  let cond_1 : (@kernel.Term) -> Bool raise = fn(
    tm_4 : @kernel.Term,
  ) -> Bool raise {
    @kernel.type_of(@kernel.rand(tm_4)) == @kernel.bool_ty
  }
  let t62 = conditional_enter(
    (tm_1, (cond, act)),
    conditional_enter((tm_3, (cond_1, act_1)), @nets.empty_net()),
  )
  let t42 = action_taut_l(
    @term_syntax.parse_term("(true || (p : Bool)) == true"),
  )
  let t43 = action_taut_l(
    @term_syntax.parse_term("((p : Bool) || true) == true"),
  )
  let t44 = action_taut_l(@term_syntax.parse_term("(false || (p : Bool)) == p"))
  let t45 = action_taut_l(@term_syntax.parse_term("((p : Bool) || false) == p"))
  let t46 = action_taut_l(@term_syntax.parse_term("(true && (p : Bool)) == p"))
  let t47 = action_taut_l(@term_syntax.parse_term("((p : Bool) && true) == p"))
  let t48 = action_taut_l(
    @term_syntax.parse_term("(false && (p : Bool)) == false"),
  )
  let t49 = action_taut_l(
    @term_syntax.parse_term("((p : Bool) && false) == false"),
  )
  let t50 = action_taut_l(
    @term_syntax.parse_term("!((p : Bool) → (q : Bool)) == (p && !q)"),
  )
  let t51 = action_taut_l(
    @term_syntax.parse_term("!((p : Bool) || (q : Bool)) == (!p && !q)"),
  )
  let t52 = action_taut_l(
    @term_syntax.parse_term("!((p : Bool) && (q : Bool)) == (!p || !q)"),
  )
  let t53 = action_taut_l(@term_syntax.parse_term("!!(p : Bool) == p"))
  let t54 = action_taut_l(@term_syntax.parse_term("!true == false"))
  let t55 = action_taut_l(@term_syntax.parse_term("!false == true"))
  let t56 = action_taut_l(
    @term_syntax.parse_term("((p : Bool) → (q : Bool)) == (!p || q)"),
  )
  let t57 = (@term_syntax.parse_term("(p : Bool) || (q : Bool)"), action_disj)
  let t58 : (
    @kernel.Term,
    (@kernel.Thm) -> (((@list.List[@kernel.Thm]) -> @kernel.Thm raise) -> ((
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise) raise) raise,
  ) = (
    @term_syntax.parse_term("(p : Bool) && (q : Bool)"),
    x39 => x40 => x41 => action_conj_l(x39, x40, x41),
  )
  let t59 : (
    @kernel.Term,
    (@kernel.Thm) -> (((@list.List[@kernel.Thm]) -> @kernel.Thm raise) -> ((
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise) raise) raise,
  ) = (
    @term_syntax.parse_term("true"),
    x36 => x37 => x38 => action_true_l(x36, x37, x38),
  )
  let enet = @lib.itlist(
    unconditional_enter,
    (
      @list.List([
        (
          @term_syntax.parse_term("false"),
          x33 => x34 => x35 => action_false_l(x33, x34, x35),
        ),
        t59,
        t58,
        t57,
        t56,
        t55,
        t54,
        t53,
        t52,
        t51,
        t50,
        t49,
        t48,
        t47,
        t46,
        t45,
        t44,
        t43,
        t42,
      ]) :
      @list.List[
        (
          @kernel.Term,
          (@kernel.Thm) -> (((@list.List[@kernel.Thm]) -> @kernel.Thm raise) -> ((
            @list.List[@kernel.Thm],
          ) -> @kernel.Thm raise) raise) raise,
        ),
      ]),
    t62,
  )
  split_then_c.set(fn(
    prover : (@list.List[@kernel.Thm]) -> @kernel.Thm raise,
  ) -> (@list.List[@kernel.Thm]) -> @kernel.Thm raise {
    fn splitthen(
      splat : @list.List[@kernel.Thm],
      tosplit : @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise {
      match tosplit {
        Empty => prover(splat.rev())
        More(th_6, tail=oths_5) => {
          let funs = careful_lookup(@kernel.concl(th_6), enet)
          if funs.is_empty() {
            splitthen(splat.prepend(th_6), oths_5)
          } else {
            @lib.hd(funs)(th_6)((x67 : @list.List[@kernel.Thm]) => {
              splitthen(splat, x67)
            })(oths_5)
          }
        }
      }
    }
    (x68 : @list.List[@kernel.Thm]) => splitthen(Default::default(), x68)
  })
}

///|
let split_then_c : @lib.Cell[
  ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise,
] = @lib.Cell::new("SPLIT_THEN")

///|
/// `SPLIT_THEN`
fn split_then(
  x : (@list.List[@kernel.Thm]) -> @kernel.Thm raise,
) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
  split_then_c.get()(x)
}

///|
fn[TA, TB, TC] action_false_l(th : TA, _ : TC, _ : TB) -> TA {
  th
}

///|
fn[TD, TE, TF] action_true_l(
  _ : TF,
  f_1 : (TE) -> TD raise,
  oths_1 : TE,
) -> TD raise {
  f_1(oths_1)
}

///|
fn[TG] action_conj_l(
  th_2 : @kernel.Thm,
  f_2 : (@list.List[@kernel.Thm]) -> TG raise,
  oths_2 : @list.List[@kernel.Thm],
) -> TG raise {
  let t24 = oths_2.prepend(@bool.conjunct2(th_2))
  f_2(t24.prepend(@bool.conjunct1(th_2)))
}

///|
fn[TH] action_taut_l(
  tm : @kernel.Term,
) -> (
  @kernel.Term,
  (@kernel.Thm) -> (((@list.List[@kernel.Thm]) -> TH raise) -> ((
    @list.List[@kernel.Thm],
  ) -> TH raise) raise) raise,
) raise {
  let pfun : (@kernel.Term) -> @kernel.Thm raise = @drule.part_match(
    @equal.lhs,
    @class.taut(tm),
  )
  let prule : (@kernel.Thm) -> @kernel.Thm raise = fn(
    th_4 : @kernel.Thm,
  ) -> @kernel.Thm raise {
    @kernel.eq_mp(pfun(@kernel.concl(th_4)), th_4)
  }
  (
    @equal.lhand(tm),
    fn(
      th_5 : @kernel.Thm,
    ) -> ((@list.List[@kernel.Thm]) -> TH raise) -> ((@list.List[@kernel.Thm]) -> TH raise) raise {
      fn(
        f_4 : (@list.List[@kernel.Thm]) -> TH raise,
      ) -> (@list.List[@kernel.Thm]) -> TH raise {
        fn(oths_4 : @list.List[@kernel.Thm]) -> TH raise {
          f_4(oths_4.prepend(prule(th_5)))
        }
      }
    },
  )
}

///|
/// SPLIT_FOL_THEN
fn step_2() -> Unit raise {
  let action_exists : (@kernel.Thm) -> ((
    (@list.List[@kernel.Thm]) -> @kernel.Thm raise,
  ) -> ((@list.List[@kernel.Thm]) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) raise = fn(
    th_4 : @kernel.Thm,
  ) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) -> ((
    @list.List[@kernel.Thm],
  ) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    fn(
      f_4 : (@list.List[@kernel.Thm]) -> @kernel.Thm raise,
    ) -> (@list.List[@kernel.Thm]) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      fn(
        splat_4 : @list.List[@kernel.Thm],
      ) -> (@list.List[@kernel.Thm]) -> @kernel.Thm raise {
        fn(oths_4 : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
          let (v, bod) = @basics.dest_exists(@kernel.concl(th_4))
          let vars = @lib.itlist(
            fn(
              x93 : @kernel.Thm,
              x94 : @list.List[@kernel.Term],
            ) -> @list.List[@kernel.Term] raise {
              (fn(
                x90 : @list.List[@kernel.Term],
              ) -> (@list.List[@kernel.Term]) -> @list.List[@kernel.Term] raise {
                fn(x91 : @list.List[@kernel.Term]) -> @list.List[@kernel.Term] {
                  @lib.union(x90, x91)
                }
              })(
                (fn(x92 : @kernel.Thm) -> @list.List[@kernel.Term] {
                  @basics.thm_frees(x92)
                })(x93),
              )(x94)
            },
            oths_4.concat(splat_4),
            @basics.thm_frees(th_4),
          )
          let v_p = @kernel.variant(vars, v)
          let th_p = @kernel.assume_rule(
            @basics.subst(@list.singleton((v_p, v)), bod),
          )
          @bool.choose_rule(v_p, th_4, f_4(oths_4.prepend(th_p)))
        }
      }
    }
  }
  let t123 = action_fol_l(
    @term_syntax.parse_term(
      "(∀ x : _, (P : (_) -> Bool)(x) && (Q : (_) -> Bool)(x)) == ((∀ x : _, P(x)) && (∀ x : _, Q(x)))",
    ),
  )
  let t124 = action_fol_l(
    @term_syntax.parse_term(
      "!(∀ x : _, (P : (_) -> Bool)(x)) == (∃ x : _, !P(x))",
    ),
  )
  let t125 = action_taut_l_1(
    @term_syntax.parse_term("!((p : Bool) || (q : Bool)) == (!p && !q)"),
  )
  let t126 = action_taut_l_1(
    @term_syntax.parse_term("!((p : Bool) && (q : Bool)) == (!p || !q)"),
  )
  let t127 = action_taut_l_1(@term_syntax.parse_term("!!(p : Bool) == p"))
  let t128 = (
    @term_syntax.parse_term("∃ x : _, (P : (_) -> Bool)(x)"),
    action_exists,
  )
  let t129 : (
    @kernel.Term,
    (@kernel.Thm) -> (((@list.List[@kernel.Thm]) -> @kernel.Thm raise) -> ((
      @list.List[@kernel.Thm],
    ) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) raise,
  ) = (
    @term_syntax.parse_term("(p : Bool) || (q : Bool)"),
    x119 => x120 => x121 => x122 => action_disj_l(x119, x120, x121, x122),
  )
  let t130 : (
    @kernel.Term,
    (@kernel.Thm) -> (((@list.List[@kernel.Thm]) -> @kernel.Thm raise) -> ((
      @list.List[@kernel.Thm],
    ) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) raise,
  ) = (
    @term_syntax.parse_term("(p : Bool) && (q : Bool)"),
    x115 => x116 => x117 => x118 => action_conj_l_1(x115, x116, x117, x118),
  )
  let t131 : (
    @kernel.Term,
    (@kernel.Thm) -> (((@list.List[@kernel.Thm]) -> @kernel.Thm raise) -> ((
      @list.List[@kernel.Thm],
    ) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) raise,
  ) = (
    @term_syntax.parse_term("true"),
    x111 => x112 => x113 => x114 => action_true_l_1(x111, x112, x113, x114),
  )
  let enet = @lib.itlist(
    unconditional_enter,
    (
      @list.List([
        (
          @term_syntax.parse_term("false"),
          x107 => {
            x108 => x109 => x110 => action_false_l_1(x107, x108, x109, x110)
          },
        ),
        t131,
        t130,
        t129,
        t128,
        t127,
        t126,
        t125,
        t124,
        t123,
      ]) :
      @list.List[
        (
          @kernel.Term,
          (@kernel.Thm) -> (((@list.List[@kernel.Thm]) -> @kernel.Thm raise) -> ((
            @list.List[@kernel.Thm],
          ) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) raise,
        ),
      ]),
    @nets.empty_net(),
  )
  split_fol_then_c.set(fn(
    prover : (@list.List[@kernel.Thm]) -> @kernel.Thm raise,
  ) -> (@list.List[@kernel.Thm]) -> @kernel.Thm raise {
    fn splitthen(
      splat_7 : @list.List[@kernel.Thm],
      tosplit : @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise {
      match tosplit {
        Empty => prover(splat_7.rev())
        More(th_9, tail=oths_7) => {
          let funs = careful_lookup(@kernel.concl(th_9), enet)
          if funs.is_empty() {
            splitthen(splat_7.prepend(th_9), oths_7)
          } else {
            @lib.hd(funs)(th_9)((x136 : @list.List[@kernel.Thm]) => {
              splitthen(splat_7, x136)
            })(splat_7)(oths_7)
          }
        }
      }
    }
    (x137 : @list.List[@kernel.Thm]) => splitthen(Default::default(), x137)
  })
}

///|
let split_fol_then_c : @lib.Cell[
  ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise,
] = @lib.Cell::new("SPLIT_FOL_THEN")

///|
/// `SPLIT_FOL_THEN`
fn split_fol_then(
  x : (@list.List[@kernel.Thm]) -> @kernel.Thm raise,
) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
  split_fol_then_c.get()(x)
}

///|
fn[TA, TB, TC, TD] action_false_l_1(th : TA, _ : TD, _ : TC, _ : TB) -> TA {
  th
}

///|
fn[TE, TF, TG, TH] action_true_l_1(
  _ : TH,
  f_1 : (TF) -> TE raise,
  _ : TG,
  oths_1 : TF,
) -> TE raise {
  f_1(oths_1)
}

///|
fn[TI, TJ] action_conj_l_1(
  th_2 : @kernel.Thm,
  f_2 : (@list.List[@kernel.Thm]) -> TI raise,
  _ : TJ,
  oths_2 : @list.List[@kernel.Thm],
) -> TI raise {
  let t81 = oths_2.prepend(@bool.conjunct2(th_2))
  f_2(t81.prepend(@bool.conjunct1(th_2)))
}

///|
fn[TK] action_disj_l(
  th_3 : @kernel.Thm,
  f_3 : (@list.List[@kernel.Thm]) -> @kernel.Thm raise,
  _ : TK,
  oths_3 : @list.List[@kernel.Thm],
) -> @kernel.Thm raise {
  let th1 = f_3(
    oths_3.prepend(@kernel.assume_rule(@equal.lhand(@kernel.concl(th_3)))),
  )
  let th2 = f_3(
    oths_3.prepend(@kernel.assume_rule(@kernel.rand(@kernel.concl(th_3)))),
  )
  @bool.disj_cases(th_3, th1, th2)
}

///|
fn[TL, TM] action_taut_l_1(
  tm : @kernel.Term,
) -> (
  @kernel.Term,
  (@kernel.Thm) -> (((@list.List[@kernel.Thm]) -> TL raise) -> ((TM) -> ((
    @list.List[@kernel.Thm],
  ) -> TL raise) raise) raise) raise,
) raise {
  let pfun : (@kernel.Term) -> @kernel.Thm raise = @drule.part_match(
    @equal.lhs,
    @class.taut(tm),
  )
  let prule : (@kernel.Thm) -> @kernel.Thm raise = fn(
    th_5 : @kernel.Thm,
  ) -> @kernel.Thm raise {
    @kernel.eq_mp(pfun(@kernel.concl(th_5)), th_5)
  }
  (
    @equal.lhand(tm),
    fn(
      th_6 : @kernel.Thm,
    ) -> ((@list.List[@kernel.Thm]) -> TL raise) -> ((TM) -> ((
      @list.List[@kernel.Thm],
    ) -> TL raise) raise) raise {
      fn(
        f_5 : (@list.List[@kernel.Thm]) -> TL raise,
      ) -> (TM) -> ((@list.List[@kernel.Thm]) -> TL raise) raise {
        fn(_ : TM) -> (@list.List[@kernel.Thm]) -> TL raise {
          fn(oths_5 : @list.List[@kernel.Thm]) -> TL raise {
            f_5(oths_5.prepend(prule(th_6)))
          }
        }
      }
    },
  )
}

///|
fn[TN, TO] action_fol_l(
  tm_1 : @kernel.Term,
) -> (
  @kernel.Term,
  (@kernel.Thm) -> (((@list.List[@kernel.Thm]) -> TN raise) -> ((TO) -> ((
    @list.List[@kernel.Thm],
  ) -> TN raise) raise) raise) raise,
) raise {
  let pfun_1 : (@kernel.Term) -> @kernel.Thm raise = @drule.part_match(
    @equal.lhs,
    @tactics.prove(tm_1, @meson.meson_tac(Default::default())),
  )
  let prule_1 : (@kernel.Thm) -> @kernel.Thm raise = fn(
    th_7 : @kernel.Thm,
  ) -> @kernel.Thm raise {
    @kernel.eq_mp(pfun_1(@kernel.concl(th_7)), th_7)
  }
  (
    @equal.lhand(tm_1),
    fn(
      th_8 : @kernel.Thm,
    ) -> ((@list.List[@kernel.Thm]) -> TN raise) -> ((TO) -> ((
      @list.List[@kernel.Thm],
    ) -> TN raise) raise) raise {
      fn(
        f_6 : (@list.List[@kernel.Thm]) -> TN raise,
      ) -> (TO) -> ((@list.List[@kernel.Thm]) -> TN raise) raise {
        fn(_ : TO) -> (@list.List[@kernel.Thm]) -> TN raise {
          fn(oths_6 : @list.List[@kernel.Thm]) -> TN raise {
            f_6(oths_6.prepend(prule_1(th_8)))
          }
        }
      }
    },
  )
}

///|
/// CORRELATE_RULE
fn step_3() -> Unit raise {
  let t138 = @meson.meson_tac(Default::default())
  let t139 = @tactics.prove(
    @term_syntax.parse_term(
      "(∃ x : _, (P : (_) -> Bool)(x)) == !(∀ x : _, !P(x))",
    ),
    t138,
  )
  let t140 = @equal.gsym(@theorems.thm("DISJ_ASSOC"))
  let t141 = @equal.gsym(@theorems.thm("CONJ_ASSOC"))
  let t142 = @class.taut(@term_syntax.parse_term("((p : Bool) || false) == p"))
  let t143 = @class.taut(@term_syntax.parse_term("(false || (p : Bool)) == p"))
  let t144 = @class.taut(
    @term_syntax.parse_term("((p : Bool) || true) == true"),
  )
  let t145 = @class.taut(
    @term_syntax.parse_term("(true || (p : Bool)) == true"),
  )
  let t146 = @class.taut(
    @term_syntax.parse_term("((p : Bool) && false) == false"),
  )
  let t147 = @class.taut(
    @term_syntax.parse_term("(false && (p : Bool)) == false"),
  )
  let t148 = @class.taut(@term_syntax.parse_term("((p : Bool) && true) == p"))
  let t149 = @class.taut(@term_syntax.parse_term("(true && (p : Bool)) == p"))
  let t150 = @class.taut(@term_syntax.parse_term("!false == true"))
  let t151 = @class.taut(@term_syntax.parse_term("!true == false"))
  let t152 = @class.taut(@term_syntax.parse_term("!!(a : Bool) == a"))
  let t153 = @class.taut(
    @term_syntax.parse_term("((a : Bool) → (b : Bool)) == (!a || b)"),
  )
  correlate_rule_c.set(
    @simp.pure_rewrite_rule(
      @list.List([
        @class.taut(
          @term_syntax.parse_term(
            "((a : Bool) == (b : Bool)) == ((a → b) && (b → a))",
          ),
        ),
        t153,
        @class.thm("DE_MORGAN_THM"),
        t152,
        t151,
        t150,
        t149,
        t148,
        t147,
        t146,
        t145,
        t144,
        t143,
        t142,
        t141,
        t140,
        t139,
      ]),
    ),
  )
}

///|
let correlate_rule_c : @lib.Cell[(@kernel.Thm) -> @kernel.Thm raise] = @lib.Cell::new(
  "CORRELATE_RULE",
)

///|
/// `CORRELATE_RULE`
fn correlate_rule(x : @kernel.Thm) -> @kernel.Thm raise {
  correlate_rule_c.get()(x)
}

///|
/// THMLIST_CONTR_RULE
fn step_4() -> Unit raise {
  let contr_pair_thm = @bool.undisch_all(
    @class.taut(@term_syntax.parse_term("(p : Bool) → !p → false")),
  )
  let p_tm = @term_syntax.parse_term("(p : Bool)")
  thmlist_contr_rule_c.set(fn(
    ths : @list.List[@kernel.Thm],
  ) -> @kernel.Thm raise {
    let (ths_n, ths_p) = @lib.partition(
      fn(x157 : @kernel.Thm) -> Bool {
        (fn(x155 : @kernel.Term) -> Bool { @basics.is_neg(x155) })(
          (fn(x156 : @kernel.Thm) -> @kernel.Term { @kernel.concl(x156) })(x157),
        )
      },
      ths,
    )
    let th_n = @lib.find(
      fn(thn : @kernel.Thm) -> Bool raise {
        let tm = @kernel.rand(@kernel.concl(thn))
        ths_p.any(fn(x162 : @kernel.Thm) -> Bool {
          (fn(x160 : @kernel.Term) -> Bool {
            ((x159 : @kernel.Term) => @basics.aconv(tm, x159))(x160)
          })(
            (fn(x161 : @kernel.Thm) -> @kernel.Term { @kernel.concl(x161) })(
              x162,
            ),
          )
        })
      },
      ths_n,
    )
    let tm_1 = @kernel.rand(@kernel.concl(th_n))
    let th_p = @lib.find(
      fn(x166 : @kernel.Thm) -> Bool {
        (fn(x164 : @kernel.Term) -> Bool {
          ((x163 : @kernel.Term) => @basics.aconv(tm_1, x163))(x164)
        })(
          (fn(x165 : @kernel.Thm) -> @kernel.Term { @kernel.concl(x165) })(x166),
        )
      },
      ths_p,
    )
    @lib.itlist(
      @bool.prove_hyp,
      @list.List([th_p, th_n]),
      @kernel.inst_rule(@list.singleton((tm_1, p_tm)), contr_pair_thm),
    )
  })
}

///|
let thmlist_contr_rule_c : @lib.Cell[
  (@list.List[@kernel.Thm]) -> @kernel.Thm raise,
] = @lib.Cell::new("THMLIST_CONTR_RULE")

///|
/// `THMLIST_CONTR_RULE`
fn thmlist_contr_rule(x : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
  thmlist_contr_rule_c.get()(x)
}

///|
/// `PRECHECKER_THEN`
fn prechecker_then(
  prover : (@list.List[@kernel.Thm]) -> @kernel.Thm raise,
) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
  split_then(fn(ths : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
    thmlist_contr_rule(ths) catch {
      Failure(_) => {
        let t170 = ths.map(correlate_rule)
        split_fol_then(prover)(t170)
      }
      e => raise e
    }
  })
}

///|
/// `lazyeq`
priv enum Lazyeq {
  Lazy((@kernel.Term, @kernel.Term), (Unit) -> @kernel.Thm raise)
}

///|
/// `cache`
fn cache(f : (Unit) -> @kernel.Thm raise) -> (Unit) -> @kernel.Thm raise {
  let store = Ref::{ val: @bool.thm("TRUTH"), }
  fn(_ : Unit) -> @kernel.Thm raise {
    let th = store.val
    if @basics.is_eq(@kernel.concl(th)) {
      th
    } else {
      let th_p = f(())
      {
        store.val = th_p
        ()
      }
      th_p
    }
  }
}

///|
/// `lazy_eq`
fn lazy_eq(th : @kernel.Thm) -> Lazyeq raise {
  Lazyeq::Lazy(@kernel.dest_eq(@kernel.concl(th)), fn(_ : Unit) -> @kernel.Thm {
    th
  })
}

///|
/// `lazy_eval`
fn lazy_eval(x176 : Lazyeq) -> @kernel.Thm raise {
  match x176 {
    Lazyeq::Lazy(_, f) => f(())
  }
}

///|
/// `REFL'`
fn refl_p(t : @kernel.Term) -> Lazyeq {
  Lazyeq::Lazy((t, t), cache(fn(_ : Unit) -> @kernel.Thm { @kernel.refl(t) }))
}

///|
/// `SYM'`
fn sym_p(x179 : Lazyeq) -> Lazyeq {
  match x179 {
    Lazyeq::Lazy((t, t_p), f) =>
      Lazyeq::Lazy(
        (t_p, t),
        cache(fn(_ : Unit) -> @kernel.Thm raise { @equal.sym(f(())) }),
      )
  }
}

///|
/// `TRANS'`
fn trans_p(x181 : Lazyeq) -> (Lazyeq) -> Lazyeq raise {
  match x181 {
    Lazyeq::Lazy((s, s_p), f) =>
      fn(x182 : Lazyeq) -> Lazyeq raise {
        match x182 {
          Lazyeq::Lazy((t, t_p), g) =>
            if !@basics.aconv(s_p, t) {
              raise Failure("TRANS'")
            } else {
              Lazyeq::Lazy(
                (s, t_p),
                cache(fn(_ : Unit) -> @kernel.Thm raise {
                  let t184 = g(())
                  @kernel.trans(f(()), t184)
                }),
              )
            }
        }
      }
  }
}

///|
/// `MK_COMB'`
fn mk_comb_p(x185 : Lazyeq, x186 : Lazyeq) -> Lazyeq raise {
  match (x185, x186) {
    (Lazyeq::Lazy((s, s_p), f), Lazyeq::Lazy((t, t_p), g)) => {
      let t190 = cache(fn(_ : Unit) -> @kernel.Thm raise {
        let t189 = g(())
        @kernel.mk_comb_rule(f(()), t189)
      })
      let t187 = @kernel.mk_comb(s_p, t_p)
      Lazyeq::Lazy((@kernel.mk_comb(s, t), t187), t190)
    }
  }
}

///|
/// `concl'`
fn concl_p(x191 : Lazyeq) -> (@kernel.Term, @kernel.Term) {
  match x191 {
    Lazyeq::Lazy(tmp, _) => tmp
  }
}

///|
/// `successors`
fn successors(tm : @kernel.Term) -> @list.List[@kernel.Term] raise {
  try {
    let (f, x) = @kernel.dest_comb(tm)
    @list.List([f, x])
  } catch {
    Failure(_) => Default::default()
    e => raise e
  }
}

///|
/// `predecessor_function`
fn predecessor_function(
  tms : @list.List[@kernel.Term],
) -> @lib.Func[@kernel.Term, @list.List[@kernel.Term]] raise {
  @lib.itlist(
    fn(
      x : @kernel.Term,
      x195 : @lib.Func[@kernel.Term, @list.List[@kernel.Term]],
    ) -> @lib.Func[@kernel.Term, @list.List[@kernel.Term]] raise {
      let t198 = successors(x)
      ((x199 : @lib.Func[@kernel.Term, @list.List[@kernel.Term]]) => {
        @lib.itlist(
          fn(
            y : @kernel.Term,
            f : @lib.Func[@kernel.Term, @list.List[@kernel.Term]],
          ) -> @lib.Func[@kernel.Term, @list.List[@kernel.Term]] {
            @lib.update(
              y,
              @lib.insert(x, @lib.tryapplyd(f, y, Default::default())),
              f,
            )
          },
          t198,
          x199,
        )
      })(x195)
    },
    tms,
    @lib.undefined(),
  )
}

///|
/// `termnode`
priv enum Termnode {
  Nonterminal(Lazyeq)
  Terminal(@kernel.Term, @list.List[@kernel.Term])
}

///|
/// `termequivalence`
priv enum Termequivalence {
  Equivalence(@lib.Func[@kernel.Term, Termnode])
}

///|
/// `terminus`
fn terminus(
  x200 : Termequivalence,
) -> (@kernel.Term) -> (Lazyeq, @list.List[@kernel.Term]) raise {
  match x200 {
    Termequivalence::Equivalence(f) as eqv =>
      fn(a : @kernel.Term) -> (Lazyeq, @list.List[@kernel.Term]) raise {
        match @lib.apply(f, a) {
          Termnode::Nonterminal(th) => {
            let b = concl_p(th).1
            let (th_p, n) = terminus(eqv)(b)
            (trans_p(th)(th_p), n)
          }
          Termnode::Terminal(t, n_1) => (refl_p(t), n_1)
        }
      }
  }
}

///|
/// `tryterminus`
fn tryterminus(
  eqv : Termequivalence,
  a : @kernel.Term,
) -> (Lazyeq, @list.List[@kernel.Term]) raise {
  terminus(eqv)(a) catch {
    Failure(_) => (refl_p(a), @list.singleton(a))
    e => raise e
  }
}

///|
/// `canonize`
fn canonize(eqv : Termequivalence, a : @kernel.Term) -> Lazyeq raise {
  tryterminus(eqv, a).0
}

///|
/// `equate`
fn equate(th : Lazyeq, x207 : Termequivalence) -> Termequivalence raise {
  match x207 {
    Termequivalence::Equivalence(f) as eqv => {
      let (a, b) = concl_p(th)
      let (ath, na) = tryterminus(eqv, a)
      let (bth, nb) = tryterminus(eqv, b)
      let a_p = concl_p(ath).1
      let b_p = concl_p(bth).1
      Termequivalence::Equivalence(
        if a_p == b_p {
          f
        } else {
          let t208 = Int32::to_int64(nb.length())
          if Int32::to_int64(na.length()) <= t208 {
            let th_p = trans_p(trans_p(sym_p(ath))(th))(bth)
            let t209 = @lib.update(
              b_p,
              Termnode::Terminal(b_p, na.concat(nb)),
              f,
            )
            @lib.update(a_p, Termnode::Nonterminal(th_p), t209)
          } else {
            let th_p_1 = trans_p(sym_p(trans_p(th)(bth)))(ath)
            let t210 = @lib.update(
              a_p,
              Termnode::Terminal(a_p, na.concat(nb)),
              f,
            )
            @lib.update(b_p, Termnode::Nonterminal(th_p_1), t210)
          }
        },
      )
    }
  }
}

///|
/// `unequal`
let unequal : Termequivalence = Termequivalence::Equivalence(@lib.undefined())

///|
/// `prove_equal`
fn prove_equal(
  eqv : Termequivalence,
  x213 : (@kernel.Term, @kernel.Term),
) -> Lazyeq raise {
  let (s, t) = x213
  let _ = canonize(eqv, s)
  let _ = canonize(eqv, t)
  let t214 = sym_p(canonize(eqv, t))
  trans_p(canonize(eqv, s))(t214)
}

///|
/// `equivalence_class`
fn equivalence_class(
  eqv : Termequivalence,
  a : @kernel.Term,
) -> @list.List[@kernel.Term] raise {
  tryterminus(eqv, a).1
}

///|
/// `provecongruent`
fn provecongruent(
  eqv : Termequivalence,
  x218 : (@kernel.Term, @kernel.Term),
) -> Lazyeq raise {
  let (tm1, tm2) = x218
  let (f1, x1) = @kernel.dest_comb(tm1)
  let (f2, x2) = @kernel.dest_comb(tm2)
  let t219 = prove_equal(eqv, (x1, x2))
  mk_comb_p(prove_equal(eqv, (f1, f2)), t219)
}

///|
/// `emerge`
fn emerge(
  th : Lazyeq,
  x221 : (Termequivalence, @lib.Func[@kernel.Term, @list.List[@kernel.Term]]),
) -> (Termequivalence, @lib.Func[@kernel.Term, @list.List[@kernel.Term]]) raise {
  let (eqv, pfn) = x221
  let (s, t) = concl_p(th)
  let sth = canonize(eqv, s)
  let tth = canonize(eqv, t)
  let s_p = concl_p(sth).1
  let t_p = concl_p(tth).1
  if s_p == t_p {
    (eqv, pfn)
  } else {
    let sp = @lib.tryapplyd(pfn, s_p, Default::default())
    let tp = @lib.tryapplyd(pfn, t_p, Default::default())
    let eqv_p = equate(th, eqv)
    let stth = canonize(eqv_p, s_p)
    let sttm = concl_p(stth).1
    let pfn_p = @lib.update(sttm, @lib.union(sp, tp), pfn)
    @lib.itlist(
      fn(
        x222 : (@kernel.Term, @kernel.Term),
        x223 : (
          Termequivalence,
          @lib.Func[@kernel.Term, @list.List[@kernel.Term]],
        ),
      ) -> (Termequivalence, @lib.Func[@kernel.Term, @list.List[@kernel.Term]]) raise {
        let (u, v) = x222
        let (eqv_1, _) as eqp = x223
        try {
          let thuv = provecongruent(eqv_1, (u, v))
          emerge(thuv, eqp)
        } catch {
          Failure(_) => eqp
          e => raise e
        }
      },
      @lib.allpairs(
        fn(
          u_1 : @kernel.Term,
          v_1 : @kernel.Term,
        ) -> (@kernel.Term, @kernel.Term) {
          (u_1, v_1)
        },
        sp,
        tp,
      ),
      (eqv_p, pfn_p),
    )
  }
}

///|
/// `supersubterms`
fn supersubterms(
  tms : @list.List[@kernel.Term],
  tm : @kernel.Term,
) -> @list.List[@kernel.Term] raise {
  let (ltms, tms_p) = if tms.contains(tm) {
    (
      @list.singleton(tm),
      @lib.filter(fn(t : @kernel.Term) -> Bool { t != tm }, tms),
    )
  } else {
    (Default::default(), tms)
  }
  if tms_p.is_empty() {
    ltms
  } else {
    let stms = try {
      let (l, r) = @kernel.dest_comb(tm)
      let t229 = supersubterms(tms_p, r)
      @lib.union(supersubterms(tms_p, l), t229)
    } catch {
      Failure(_) => Default::default()
      e => raise e
    }
    if stms.is_empty() {
      ltms
    } else {
      stms.prepend(tm)
    }
  }
}

///|
/// `term_universe`
fn term_universe(
  tms : @list.List[@kernel.Term],
) -> @list.List[@kernel.Term] raise {
  @lib.setify(
    @lib.itlist(
      fn(
        x234 : @kernel.Term,
        x235 : @list.List[@kernel.Term],
      ) -> @list.List[@kernel.Term] raise {
        (fn(
          x231 : @list.List[@kernel.Term],
        ) -> (@list.List[@kernel.Term]) -> @list.List[@kernel.Term] raise {
          fn(x232 : @list.List[@kernel.Term]) -> @list.List[@kernel.Term] {
            x231.concat(x232)
          }
        })(((x233 : @kernel.Term) => supersubterms(tms, x233))(x234))(x235)
      },
      tms,
      Default::default(),
    ),
  )
}

///|
/// `congruence_closure`
fn congruence_closure(
  tms : @list.List[@kernel.Term],
  eqs : @list.List[Lazyeq],
) -> Termequivalence raise {
  let pfn = predecessor_function(tms)
  let (eqv, _) = @lib.itlist(emerge, eqs, (unequal, pfn))
  eqv
}

///|
/// `ABS'`
fn abs_p(v : @kernel.Term, x266 : Lazyeq) -> Lazyeq raise {
  match x266 {
    Lazyeq::Lazy((s, t), f) => {
      let t269 = cache(fn(_ : Unit) -> @kernel.Thm raise {
        @kernel.abs_rule(v, f(()))
      })
      let t267 = @kernel.mk_abs(v, t)
      Lazyeq::Lazy((@kernel.mk_abs(v, s), t267), t269)
    }
  }
}

///|
/// `ALPHA_EQ'`
fn alpha_eq_p(s_p : @kernel.Term, t_p : @kernel.Term, x272 : Lazyeq) -> Lazyeq {
  match x272 {
    Lazyeq::Lazy((s, t), f) as inp =>
      if s_p == s && t_p == t {
        inp
      } else {
        Lazyeq::Lazy(
          (s_p, t_p),
          cache(fn(_ : Unit) -> @kernel.Thm raise {
            let t275 = f(())
            let t274 = @basics.mk_eq(s_p, t_p)
            @kernel.eq_mp(@equal.alpha_rule(@basics.mk_eq(s, t), t274), t275)
          }),
        )
      }
  }
}

///|
/// `PROVE_EQUAL`
fn prove_equal_v1(
  eqv : Termequivalence,
  x277 : (@kernel.Term, @kernel.Term),
) -> Lazyeq raise {
  let (tm1, tm2) as tmp = x277
  if tm1 == tm2 {
    refl_p(tm1)
  } else {
    prove_equal(eqv, tmp) catch {
      Failure(_) =>
        if @kernel.is_comb(tm1) && @kernel.is_comb(tm2) {
          let (f1, x1) = @kernel.dest_comb(tm1)
          let (f2, x2) = @kernel.dest_comb(tm2)
          let t278 = prove_equal_v1(eqv, (x1, x2))
          mk_comb_p(prove_equal_v1(eqv, (f1, f2)), t278)
        } else if @kernel.is_abs(tm1) && @kernel.is_abs(tm2) {
          let (x1_1, bod1) = @kernel.dest_abs(tm1)
          let (x2_1, bod2) = @kernel.dest_abs(tm2)
          let gv = @basics.genvar(@kernel.type_of(x1_1))
          let t279 = @kernel.vsubst(@list.singleton((gv, x2_1)), bod2)
          alpha_eq_p(
            tm1,
            tm2,
            abs_p(
              x1_1,
              prove_equal_v1(
                eqv,
                (@kernel.vsubst(@list.singleton((gv, x1_1)), bod1), t279),
              ),
            ),
          )
        } else {
          raise Failure("PROVE_EQUAL")
        }
      e => raise e
    }
  }
}

///|
/// `PROVE_EQUIVALENT`
fn prove_equivalent(
  eqv : Termequivalence,
  tm1 : @kernel.Term,
  tm2 : @kernel.Term,
) -> @kernel.Thm raise {
  lazy_eval(prove_equal_v1(eqv, (tm1, tm2)))
}

///|
/// `PROVE_COMPLEMENTARY`
fn prove_complementary(
  eqv : Termequivalence,
  th1 : @kernel.Thm,
  th2 : @kernel.Thm,
) -> @kernel.Thm raise {
  let tm1 = @kernel.concl(th1)
  let tm2 = @kernel.concl(th2)
  if @basics.is_neg(tm1) {
    let th = prove_equivalent(eqv, @kernel.rand(tm1), tm2)
    let t286 = @kernel.eq_mp(@equal.sym(th), th2)
    @kernel.eq_mp(@bool.eqf_intro(th1), t286)
  } else if @basics.is_neg(tm2) {
    let th_1 = prove_equivalent(eqv, @kernel.rand(tm2), tm1)
    let t287 = @kernel.eq_mp(@equal.sym(th_1), th1)
    @kernel.eq_mp(@bool.eqf_intro(th2), t287)
  } else {
    raise Failure("PROVE_COMPLEMENTARY")
  }
}

///|
/// `term_equivs`
fn term_equivs(
  eqv : Termequivalence,
  tm : @kernel.Term,
) -> @list.List[@kernel.Term] raise {
  let l = equivalence_class(eqv, tm)
  if l != @list.singleton(tm) {
    l
  } else if @kernel.is_comb(tm) {
    let (f, x) = @kernel.dest_comb(tm)
    let t299 = term_equivs(eqv, x)
    @lib.allpairs(
      (x297 : @kernel.Term, x298 : @kernel.Term) => {
        @lib.curry(
          fn(x296 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
            @kernel.mk_comb(x296.0, x296.1)
          },
          x297,
          x298,
        )
      },
      term_equivs(eqv, f),
      t299,
    )
  } else if @kernel.is_abs(tm) {
    let (v, bod) = @kernel.dest_abs(tm)
    let gv = @basics.genvar(@kernel.type_of(v))
    term_equivs(eqv, @kernel.vsubst(@list.singleton((gv, v)), bod)).map(fn(
      t : @kernel.Term,
    ) -> @kernel.Term raise {
      @basics.alpha(v, @kernel.mk_abs(gv, t))
    })
  } else {
    @list.singleton(tm)
  }
}

///|
/// `GENSPEC`
fn genspec(th : @kernel.Thm) -> @kernel.Thm raise {
  let tm = @kernel.concl(th)
  if @basics.is_forall(tm) {
    let v = @basics.bndvar(@kernel.rand(tm))
    let gv = @basics.genvar(@kernel.type_of(v))
    genspec(@bool.spec(gv, th))
  } else if @basics.is_conj(tm) {
    let (th1, th2) = @bool.conj_pair(th)
    let t302 = genspec(th2)
    @bool.conj(genspec(th1), t302)
  } else if @basics.is_disj(tm) {
    let th1_1 = genspec(@kernel.assume_rule(@equal.lhand(tm)))
    let th2_1 = genspec(@kernel.assume_rule(@kernel.rand(tm)))
    let th3 = @bool.disj1(th1_1, @kernel.concl(th2_1))
    let th4 = @bool.disj2(@kernel.concl(th1_1), th2_1)
    @bool.disj_cases(th, th3, th4)
  } else {
    th
  }
}

///|
/// `term_fmatch`
fn term_fmatch(
  vars : @list.List[@kernel.Term],
  vtm : @kernel.Term,
  ctm : @kernel.Term,
  env : @list.List[(@kernel.Term, @kernel.Term)],
) -> @list.List[(@kernel.Term, @kernel.Term)] raise {
  if vars.contains(vtm) {
    if @lib.can(
        (x307 : @list.List[(@kernel.Term, @kernel.Term)]) => {
          @lib.rev_assoc(vtm, x307)
        },
        env,
      ) {
      term_fmatch(vars, @lib.rev_assoc(vtm, env), ctm, env)
    } else if @basics.aconv(vtm, ctm) {
      env
    } else {
      env.prepend((ctm, vtm))
    }
  } else if @kernel.is_comb(vtm) && @kernel.is_comb(ctm) {
    let (fv, xv) = @kernel.dest_comb(vtm)
    let (fc, xc) = @kernel.dest_comb(ctm)
    term_fmatch(vars, fv, fc, term_fmatch(vars, xv, xc, env))
  } else if @kernel.is_abs(vtm) && @kernel.is_abs(ctm) {
    let (xv_1, bodv) = @kernel.dest_abs(vtm)
    let (xc_1, bodc) = @kernel.dest_abs(ctm)
    let gv = @basics.genvar(@kernel.type_of(xv_1))
    let gc = @basics.genvar(@kernel.type_of(xc_1))
    let gbodv = @kernel.vsubst(@list.singleton((gv, xv_1)), bodv)
    let gbodc = @kernel.vsubst(@list.singleton((gc, xc_1)), bodc)
    term_fmatch(vars.prepend(gv), gbodv, gbodc, env.prepend((gc, gv)))
  } else if vtm == ctm {
    env
  } else {
    raise Failure("term_fmatch")
  }
}

///|
/// `check_consistency`
fn[TA : Compare, TB : Compare] check_consistency(
  env : @list.List[(TA, TB)],
) -> Bool {
  match env {
    Empty => true
    More((c, v), tail=es) =>
      es.all(fn(x309 : (TA, TB)) -> Bool {
        let (c_p, v_p) = x309
        v_p != v || c_p == c
      })
  }
}

///|
/// `separate_insts`
fn separate_insts(
  env : @list.List[(@kernel.Term, @kernel.Term)],
) -> (
  @list.List[(@kernel.Term, @kernel.Term)],
  @list.List[(@kernel.HolType, @kernel.HolType)],
) raise {
  let tyin = @lib.itlist(
    fn(
      x311 : (@kernel.Term, @kernel.Term),
      x312 : @list.List[(@kernel.HolType, @kernel.HolType)],
    ) -> @list.List[(@kernel.HolType, @kernel.HolType)] raise {
      let (c, v) = x311
      let t313 = @kernel.type_of(c)
      let t314 = @kernel.type_of(v)
      ((x315 : @list.List[(@kernel.HolType, @kernel.HolType)]) => {
        @basics.type_match(t314, t313, x315)
      })(x312)
    },
    env,
    Default::default(),
  )
  let ifn : ((@kernel.Term, @kernel.Term)) -> (@kernel.Term, @kernel.Term) raise = fn(
    x316 : (@kernel.Term, @kernel.Term),
  ) -> (@kernel.Term, @kernel.Term) {
    let (c_1, v_1) = x316
    let t317 = @kernel.inst(tyin, v_1)
    (@kernel.inst(tyin, c_1), t317)
  }
  let tmin = @lib.setify(env.map(ifn))
  if check_consistency(tmin) {
    (tmin, tyin)
  } else {
    raise Failure("separate_insts")
  }
}

///|
/// `first_order_match`
fn first_order_match(
  vars : @list.List[@kernel.Term],
  vtm : @kernel.Term,
  ctm : @kernel.Term,
  env : @list.List[(@kernel.Term, @kernel.Term)],
) -> @list.List[(@kernel.Term, @kernel.Term)] raise {
  let env_p = term_fmatch(vars, vtm, ctm, env)
  if @lib.can(separate_insts, env_p) {
    env_p
  } else {
    raise Failure("first_order_match")
  }
}

///|
/// `matchleaves`
fn matchleaves(
  vars : @list.List[@kernel.Term],
) -> (@kernel.Term) -> (@list.List[@kernel.Term]) -> (
  @list.List[(@kernel.Term, @kernel.Term)],
) -> @list.List[(@kernel.Term, @kernel.Term)] raise {
  vtm => ctms => env => matchleaves_l(vars, vtm, ctms, env, e => e)
}

///|
fn[TA] matchleaves_l(
  vars : @list.List[@kernel.Term],
  vtm : @kernel.Term,
  ctms : @list.List[@kernel.Term],
  env : @list.List[(@kernel.Term, @kernel.Term)],
  cont : (@list.List[(@kernel.Term, @kernel.Term)]) -> TA raise,
) -> TA raise {
  if @basics.is_conj(vtm) {
    matchleaves_l(vars, @kernel.rand(vtm), ctms, env, cont) catch {
      Failure(_) => matchleaves_l(vars, @equal.lhand(vtm), ctms, env, cont)
      e => raise e
    }
  } else if @basics.is_disj(vtm) {
    matchleaves_l(vars, @equal.lhand(vtm), ctms, env, fn(
      e : @list.List[(@kernel.Term, @kernel.Term)],
    ) -> TA raise {
      matchleaves_l(vars, @kernel.rand(vtm), ctms, e, cont)
    })
  } else {
    @lib.tryfind(
      fn(ctm : @kernel.Term) -> TA raise {
        cont(first_order_match(vars, vtm, ctm, env))
      },
      ctms,
    )
  }
}

///|
/// `REFUTE_LEAVES`
fn refute_leaves(
  eqv : Termequivalence,
  cths : @list.List[@kernel.Thm],
  th : @kernel.Thm,
) -> @kernel.Thm raise {
  let tm = @kernel.concl(th)
  if @basics.is_conj(tm) {
    refute_leaves(eqv, cths, @bool.conjunct1(th)) catch {
      Failure(_) => refute_leaves(eqv, cths, @bool.conjunct2(th))
      e => raise e
    }
  } else if @basics.is_disj(tm) {
    let th1 = refute_leaves(eqv, cths, @kernel.assume_rule(@equal.lhand(tm)))
    let th2 = refute_leaves(eqv, cths, @kernel.assume_rule(@kernel.rand(tm)))
    @bool.disj_cases(th, th1, th2)
  } else {
    @lib.tryfind(
      (x337 : @kernel.Thm) => prove_complementary(eqv, th, x337),
      cths,
    )
  }
}

///|
/// `negate`
fn negate(tm : @kernel.Term) -> @kernel.Term raise {
  if @basics.is_neg(tm) {
    @kernel.rand(tm)
  } else {
    @bool.mk_neg(tm)
  }
}

///|
/// `MIZAR_UNIFIER`
fn mizar_unifier(
  eqv : Termequivalence,
  ths : @list.List[@kernel.Thm],
  th : @kernel.Thm,
) -> @kernel.Thm raise {
  let gth = genspec(th)
  let vtm = @kernel.concl(gth)
  let t342 = @kernel.frees(@kernel.concl(th))
  let vars = @lib.subtract(@kernel.frees(vtm), t342)
  let ctms = ths.map(fn(x344 : @kernel.Thm) -> @kernel.Term raise {
    negate(
      (fn(x343 : @kernel.Thm) -> @kernel.Term { @kernel.concl(x343) })(x344),
    )
  })
  let allctms = @lib.itlist(
    fn(
      x348 : @kernel.Term,
      x349 : @list.List[@kernel.Term],
    ) -> @list.List[@kernel.Term] raise {
      (fn(
        x345 : @list.List[@kernel.Term],
      ) -> (@list.List[@kernel.Term]) -> @list.List[@kernel.Term] raise {
        fn(x346 : @list.List[@kernel.Term]) -> @list.List[@kernel.Term] {
          @lib.union(x345, x346)
        }
      })(((x347 : @kernel.Term) => term_equivs(eqv, x347))(x348))(x349)
    },
    ctms,
    Default::default(),
  )
  let env = matchleaves(vars)(vtm)(allctms)(Default::default())
  let (tmin, tyin) = separate_insts(env)
  refute_leaves(eqv, ths, @bool.pinst(tyin, tmin, gth))
}

///|
/// `DISEQUALITIES`
fn disequalities(
  ths : @list.List[@kernel.Thm],
) -> @list.List[@kernel.Thm] raise {
  match ths {
    Empty => Default::default()
    More(th, tail=oths) => {
      let (t1, t2) = @kernel.dest_eq(@kernel.rand(@kernel.concl(th)))
      let (f1, args1) = @basics.strip_comb(t1)
      let (f2, args2) = @basics.strip_comb(t2)
      if (if f1 != f2 {
          true
        } else {
          let t351 = Int32::to_int64(args2.length())
          Int32::to_int64(args1.length()) != t351
        }) {
        let t352 = disequalities(oths)
        t352.prepend(@equal.gsym(th)).prepend(th)
      } else {
        let zargs = @lib.zip(args1, args2)
        let diffs = @lib.filter(
          fn(x353 : (@kernel.Term, @kernel.Term)) -> Bool {
            let (a1, a2) = x353
            a1 != a2
          },
          zargs,
        )
        if Int32::to_int64(diffs.length()) != 1L {
          let t354 = disequalities(oths)
          t354.prepend(@equal.gsym(th)).prepend(th)
        } else {
          let eths = zargs.map(fn(
            x355 : (@kernel.Term, @kernel.Term),
          ) -> @kernel.Thm raise {
            let (a1_1, a2_1) = x355
            if a1_1 == a2_1 {
              @kernel.refl(a1_1)
            } else {
              @kernel.assume_rule(@basics.mk_eq(a1_1, a2_1))
            }
          })
          let th1 = eths.fold(init=@kernel.refl(f1), fn(
            y : @kernel.Thm,
            x : @kernel.Thm,
          ) -> @kernel.Thm raise {
            @kernel.mk_comb_rule(y, x)
          })
          let t359 = @bool.disch_all(th1)
          let th2 = @bool.mp(
            @simp.gen_rewrite_rule(
              fn(
                x358 : (@kernel.Term) -> @kernel.Thm raise,
              ) -> (@kernel.Term) -> @kernel.Thm raise {
                x358
              },
              @list.singleton(@equal.gsym(@class.thm("CONTRAPOS_THM"))),
            )(t359),
            th,
          )
          let t360 = disequalities(oths.prepend(th2))
          t360.prepend(@equal.gsym(th)).prepend(th)
        }
      }
    }
  }
}

///|
/// `ATOMINEQUALITIES`
fn atominequalities(
  th1 : @kernel.Thm,
  th2 : @kernel.Thm,
) -> @list.List[@kernel.Thm] raise {
  let t1 = @kernel.concl(th1)
  let t2_p = @kernel.concl(th2)
  let t2 = @basics.dest_neg(t2_p)
  let (f1, args1) = @basics.strip_comb(t1)
  let (f2, args2) = @basics.strip_comb(t2)
  if (if f1 != f2 {
      true
    } else {
      let t363 = Int32::to_int64(args2.length())
      Int32::to_int64(args1.length()) != t363
    }) {
    Default::default()
  } else {
    let zargs = @lib.zip(args1, args2)
    let diffs = @lib.filter(
      fn(x364 : (@kernel.Term, @kernel.Term)) -> Bool {
        let (a1, a2) = x364
        a1 != a2
      },
      zargs,
    )
    if Int32::to_int64(diffs.length()) != 1L {
      Default::default()
    } else {
      let eths = zargs.map(fn(
        x365 : (@kernel.Term, @kernel.Term),
      ) -> @kernel.Thm raise {
        let (a1_1, a2_1) = x365
        if a1_1 == a2_1 {
          @kernel.refl(a1_1)
        } else {
          @kernel.assume_rule(@basics.mk_eq(a1_1, a2_1))
        }
      })
      let th3 = eths.fold(init=@kernel.refl(f1), fn(
        y : @kernel.Thm,
        x : @kernel.Thm,
      ) -> @kernel.Thm raise {
        @kernel.mk_comb_rule(y, x)
      })
      let th4 = @kernel.eq_mp(@kernel.trans(th3, @bool.eqf_intro(th2)), th1)
      let th5 = @bool.not_intro(
        @lib.itlist(
          fn(
            x371 : (@kernel.Term, @kernel.Term),
            x372 : @kernel.Thm,
          ) -> @kernel.Thm raise {
            (fn(x368 : @kernel.Term) -> (@kernel.Thm) -> @kernel.Thm raise {
              fn(x369 : @kernel.Thm) -> @kernel.Thm raise {
                @bool.disch(x368, x369)
              }
            })(
              (fn(x370 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
                @basics.mk_eq(x370.0, x370.1)
              })(x371),
            )(x372)
          },
          diffs,
          th4,
        ),
      )
      @list.singleton(@lib.itlist(@bool.prove_hyp, @list.List([th1, th2]), th5))
    }
  }
}

///|
/// `BASIC_MIZARBY`
fn basic_mizarby(ths : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
  try {
    let (nths, pths) = @lib.partition(
      fn(x376 : @kernel.Thm) -> Bool {
        (fn(x374 : @kernel.Term) -> Bool { @basics.is_neg(x374) })(
          (fn(x375 : @kernel.Thm) -> @kernel.Term { @kernel.concl(x375) })(x376),
        )
      },
      ths,
    )
    let (peqs, pneqs) = @lib.partition(
      fn(x379 : @kernel.Thm) -> Bool {
        (fn(x377 : @kernel.Term) -> Bool { @basics.is_eq(x377) })(
          (fn(x378 : @kernel.Thm) -> @kernel.Term { @kernel.concl(x378) })(x379),
        )
      },
      pths,
    )
    let (neqs, nneqs) = @lib.partition(
      fn(x383 : @kernel.Thm) -> Bool raise {
        (fn(x381 : @kernel.Term) -> Bool raise {
          (fn(x380 : @kernel.Term) -> Bool { @basics.is_eq(x380) })(
            @kernel.rand(x381),
          )
        })(
          (fn(x382 : @kernel.Thm) -> @kernel.Term { @kernel.concl(x382) })(x383),
        )
      },
      nths,
    )
    let t389 = neqs.map(fn(
      x388 : @kernel.Thm,
    ) -> (@kernel.Term, @kernel.Term) raise {
      (fn(x386 : @kernel.Term) -> (@kernel.Term, @kernel.Term) raise {
        @kernel.dest_eq(@kernel.rand(x386))
      })((fn(x387 : @kernel.Thm) -> @kernel.Term { @kernel.concl(x387) })(x388))
    })
    let tps = peqs
      .map(fn(x385 : @kernel.Thm) -> (@kernel.Term, @kernel.Term) raise {
        @kernel.dest_eq(
          (fn(x384 : @kernel.Thm) -> @kernel.Term { @kernel.concl(x384) })(x385),
        )
      })
      .concat(t389)
    let otms = @lib.itlist(
      fn(
        x390 : (@kernel.Term, @kernel.Term),
        l : @list.List[@kernel.Term],
      ) -> @list.List[@kernel.Term] {
        let (x, y) = x390
        l.prepend(y).prepend(x)
      },
      tps,
      Default::default(),
    )
    let tms = term_universe(@lib.setify(otms))
    let eqv = congruence_closure(tms, peqs.map(lazy_eq))
    let eqprover : (@kernel.Thm) -> @kernel.Thm raise = fn(
      th : @kernel.Thm,
    ) -> @kernel.Thm raise {
      let (s, t) = @kernel.dest_eq(@kernel.rand(@kernel.concl(th)))
      let th_p = prove_equivalent(eqv, s, t)
      @kernel.eq_mp(@bool.eqf_intro(th), th_p)
    }
    let contrprover : (@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = fn(
      thp : @kernel.Thm,
    ) -> (@kernel.Thm) -> @kernel.Thm raise {
      fn(thn : @kernel.Thm) -> @kernel.Thm raise {
        let t395 = @kernel.rand(@kernel.concl(thn))
        let th_1 = prove_equivalent(eqv, @kernel.concl(thp), t395)
        @kernel.eq_mp(@kernel.trans(th_1, @bool.eqf_intro(thn)), thp)
      }
    }
    @lib.tryfind(eqprover, neqs) catch {
      Failure(_) =>
        @lib.tryfind(
          fn(thp_1 : @kernel.Thm) -> @kernel.Thm raise {
            @lib.tryfind(contrprover(thp_1), nneqs)
          },
          pneqs,
        ) catch {
          Failure(_) => {
            let new_neqs = @lib.unions(
              @lib.allpairs(atominequalities, pneqs, nneqs),
            )
            let allths = pneqs.concat(
              nneqs.concat(peqs.concat(disequalities(neqs.concat(new_neqs)))),
            )
            @lib.tryfind(
              (x397 : @kernel.Thm) => mizar_unifier(eqv, allths, x397),
              @lib.filter(
                fn(x400 : @kernel.Thm) -> Bool {
                  (fn(x398 : @kernel.Term) -> Bool { @basics.is_forall(x398) })(
                    (fn(x399 : @kernel.Thm) -> @kernel.Term {
                      @kernel.concl(x399)
                    })(x400),
                  )
                },
                allths,
              ),
            )
          }
          e => raise e
        }
      e => raise e
    }
  } catch {
    Failure(_) => raise Failure("BASIC_MIZARBY")
    e => raise e
  }
}

///|
/// `MIZAR_REFUTER`
fn mizar_refuter(ths : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
  prechecker_then(basic_mizarby)(ths)
}

///|
/// MIZAR_BY
fn step_7() -> Unit raise {
  let pth = @class.taut(@term_syntax.parse_term("(!(p : Bool) → false) == p"))
  let p_tm = @term_syntax.parse_term("(p : Bool)")
  mizar_by_c.set(fn(
    ths : @list.List[@kernel.Thm],
  ) -> (@kernel.Term) -> @kernel.Thm raise {
    fn(tm : @kernel.Term) -> @kernel.Thm raise {
      let tm_p = @bool.mk_neg(tm)
      let th0 = @kernel.assume_rule(tm_p)
      let th1 = mizar_refuter(ths.prepend(th0))
      let t404 = @bool.disch(tm_p, th1)
      @kernel.eq_mp(@kernel.inst_rule(@list.singleton((tm, p_tm)), pth), t404)
    }
  })
}

///|
let mizar_by_c : @lib.Cell[
  (@list.List[@kernel.Thm]) -> ((@kernel.Term) -> @kernel.Thm raise) raise,
] = @lib.Cell::new("MIZAR_BY")

///|
/// `MIZAR_BY`
fn mizar_by(
  x : @list.List[@kernel.Thm],
) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
  mizar_by_c.get()(x)
}

///|
/// HOL_BY
fn step_8() -> Unit raise {
  let t406 = @simp.rewrite_conv(@list.singleton(@sets.thm("IN_ELIM_THM")))
  let betaset_conv : (@kernel.Term) -> @kernel.Thm raise = @equal.thenc(
    @equal.top_depth_conv(@pair.gen_beta_conv),
    t406,
  )
  let builtin_conv : (@kernel.Term) -> @kernel.Thm raise = fn(
    tm : @kernel.Term,
  ) -> @kernel.Thm raise {
    @bool.eqt_elim(@calc_num.num_reduce_conv(tm)) catch {
      Failure(_) =>
        @bool.eqt_elim(@calc_rat.real_rat_reduce_conv(tm)) catch {
          Failure(_) =>
            @int.arith_rule(tm) catch {
              Failure(_) =>
                @calc_rat.real_arith(tm) catch {
                  Failure(_) => raise Failure("BUILTIN_CONV")
                  e => raise e
                }
              e => raise e
            }
          e => raise e
        }
      e => raise e
    }
  }
  hol_by_c.set(fn(
    ths : @list.List[@kernel.Thm],
  ) -> (@kernel.Term) -> @kernel.Thm raise {
    fn(tm_1 : @kernel.Term) -> @kernel.Thm raise {
      mizar_by(ths)(tm_1) catch {
        Failure(_) =>
          @lib.tryfind(
            fn(th : @kernel.Thm) -> @kernel.Thm raise {
              @drule.part_match(
                fn(x411 : @kernel.Term) -> @kernel.Term { x411 },
                th,
              )(tm_1)
            },
            ths,
          ) catch {
            Failure(_) =>
              try {
                let (avs, bod) = @basics.strip_forall(tm_1)
                let gvs = avs.map(fn(x414 : @kernel.Term) -> @kernel.Term {
                  (fn(x412 : @kernel.HolType) -> @kernel.Term {
                    @basics.genvar(x412)
                  })(
                    (fn(x413 : @kernel.Term) -> @kernel.HolType {
                      @kernel.type_of(x413)
                    })(x414),
                  )
                })
                let gtm = @kernel.vsubst(@lib.zip(gvs, avs), bod)
                let th_2 = @lib.tryfind(
                  fn(th_1 : @kernel.Thm) -> @kernel.Thm raise {
                    @drule.part_match(
                      fn(x416 : @kernel.Term) -> @kernel.Term { x416 },
                      th_1,
                    )(gtm)
                  },
                  ths,
                )
                let gth = @bool.genl(gvs, th_2)
                @kernel.eq_mp(@equal.alpha_rule(@kernel.concl(gth), tm_1), gth)
              } catch {
                Failure(_) =>
                  try {
                    let ths_p = ths.map(@equal.beta_rule)
                    let th_p = @equal.top_depth_conv(@equal.beta_conv)(tm_1)
                    let tm_p = @kernel.rand(@kernel.concl(th_p))
                    try {
                      let t419 = @lib.tryfind(
                        fn(th_3 : @kernel.Thm) -> @kernel.Thm raise {
                          @drule.part_match(
                            fn(x418 : @kernel.Term) -> @kernel.Term { x418 },
                            th_3,
                          )(tm_p)
                        },
                        ths,
                      )
                      @kernel.eq_mp(@equal.sym(th_p), t419)
                    } catch {
                      Failure(_) =>
                        try {
                          let t420 = builtin_conv(tm_p)
                          @kernel.eq_mp(@equal.sym(th_p), t420)
                        } catch {
                          Failure(_) => {
                            let ths_p_p = ths_p.map((x421 : @kernel.Thm) => {
                              @equal.conv_rule(betaset_conv, x421)
                            })
                            let th_p_p = @kernel.trans(th_p, betaset_conv(tm_p))
                            let t422 = @meson.meson(
                              ths_p_p,
                              @kernel.rand(@kernel.concl(th_p_p)),
                            )
                            @kernel.eq_mp(@equal.sym(th_p_p), t422)
                          }
                          e => raise e
                        }
                      e => raise e
                    }
                  } catch {
                    Failure(_) => raise Failure("HOL_BY")
                    e => raise e
                  }
                e => raise e
              }
            e => raise e
          }
        e => raise e
      }
    }
  })
}

///|
let hol_by_c : @lib.Cell[
  (@list.List[@kernel.Thm]) -> ((@kernel.Term) -> @kernel.Thm raise) raise,
] = @lib.Cell::new("HOL_BY")

///|
/// `HOL_BY`
pub fn hol_by(
  x : @list.List[@kernel.Thm],
) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
  hol_by_c.get()(x)
}

///|
/// `HOL_RULE`
fn hol_rule(tm : @kernel.Term) -> @kernel.Thm raise {
  try {
    let (l, r) = @basics.dest_imp(tm)
    @bool.disch(l, hol_by(@bool.conjuncts_rule(@kernel.assume_rule(l)))(r))
  } catch {
    Failure(_) => hol_by(Default::default())(tm)
    e => raise e
  }
}

///|
/// prop_1
fn step_9() -> Unit raise {
  thm_store.set(
    "prop_1",
    @lib.time(
      hol_rule,
      @term_syntax.parse_term("((p : Bool) → (q : Bool)) == (!q → !p)"),
    ),
  )
}

///|
/// prop_2
fn step_10() -> Unit raise {
  thm_store.set(
    "prop_2",
    @lib.time(hol_rule, @term_syntax.parse_term("!!(p : Bool) == p")),
  )
}

///|
/// prop_3
fn step_11() -> Unit raise {
  thm_store.set(
    "prop_3",
    @lib.time(
      hol_rule,
      @term_syntax.parse_term("!((p : Bool) → (q : Bool)) → q → p"),
    ),
  )
}

///|
/// prop_4
fn step_12() -> Unit raise {
  thm_store.set(
    "prop_4",
    @lib.time(
      hol_rule,
      @term_syntax.parse_term("(!(p : Bool) → (q : Bool)) == (!q → p)"),
    ),
  )
}

///|
/// prop_5
fn step_13() -> Unit raise {
  thm_store.set(
    "prop_5",
    @lib.time(
      hol_rule,
      @term_syntax.parse_term(
        "((p : Bool) || (q : Bool) → p || (r : Bool)) → p || (q → r)",
      ),
    ),
  )
}

///|
/// prop_6
fn step_14() -> Unit raise {
  thm_store.set(
    "prop_6",
    @lib.time(hol_rule, @term_syntax.parse_term("(p : Bool) || !p")),
  )
}

///|
/// prop_7
fn step_15() -> Unit raise {
  thm_store.set(
    "prop_7",
    @lib.time(hol_rule, @term_syntax.parse_term("(p : Bool) || !!!p")),
  )
}

///|
/// prop_8
fn step_16() -> Unit raise {
  thm_store.set(
    "prop_8",
    @lib.time(
      hol_rule,
      @term_syntax.parse_term("(((p : Bool) → (q : Bool)) → p) → p"),
    ),
  )
}

///|
/// prop_9
fn step_17() -> Unit raise {
  thm_store.set(
    "prop_9",
    @lib.time(
      hol_rule,
      @term_syntax.parse_term(
        "((p : Bool) || (q : Bool)) && (!p || q) && (p || !q) → !(!q || !q)",
      ),
    ),
  )
}

///|
/// prop_10
fn step_18() -> Unit raise {
  thm_store.set(
    "prop_10",
    @lib.time(
      hol_rule,
      @term_syntax.parse_term(
        "((q : Bool) → (r : Bool)) && (r → (p : Bool) && q) && (p → q && r) → p == q",
      ),
    ),
  )
}

///|
/// prop_11
fn step_19() -> Unit raise {
  thm_store.set(
    "prop_11",
    @lib.time(hol_rule, @term_syntax.parse_term("(p : Bool) == p")),
  )
}

///|
/// prop_12
fn step_20() -> Unit raise {
  thm_store.set(
    "prop_12",
    @lib.time(
      hol_rule,
      @term_syntax.parse_term(
        "(((p : Bool) == (q : Bool)) == (r : Bool)) == (p == (q == r))",
      ),
    ),
  )
}

///|
/// prop_13
fn step_21() -> Unit raise {
  thm_store.set(
    "prop_13",
    @lib.time(
      hol_rule,
      @term_syntax.parse_term(
        "((p : Bool) || (q : Bool) && (r : Bool)) == ((p || q) && (p || r))",
      ),
    ),
  )
}

///|
/// prop_14
fn step_22() -> Unit raise {
  thm_store.set(
    "prop_14",
    @lib.time(
      hol_rule,
      @term_syntax.parse_term(
        "((p : Bool) == (q : Bool)) == ((q || !p) && (!q || p))",
      ),
    ),
  )
}

///|
/// prop_15
fn step_23() -> Unit raise {
  thm_store.set(
    "prop_15",
    @lib.time(
      hol_rule,
      @term_syntax.parse_term("((p : Bool) → (q : Bool)) == (!p || q)"),
    ),
  )
}

///|
/// prop_16
fn step_24() -> Unit raise {
  thm_store.set(
    "prop_16",
    @lib.time(
      hol_rule,
      @term_syntax.parse_term("((p : Bool) → (q : Bool)) || (q → p)"),
    ),
  )
}

///|
/// prop_17
fn step_25() -> Unit raise {
  thm_store.set(
    "prop_17",
    @lib.time(
      hol_rule,
      @term_syntax.parse_term(
        "((p : Bool) && ((q : Bool) → (r : Bool)) → (s : Bool)) == ((!p || q || s) && (!p || !r || s))",
      ),
    ),
  )
}

///|
/// Examples/holby.ml:758
fn step_26() -> Unit raise {
  ignore(
    @lib.time(
      hol_rule,
      @term_syntax.parse_term(
        "(f : (_) -> _)(f(f(f(f((x : _)))))) == x && f(f(f(x))) == x → f(x) == x",
      ),
    ),
  )
}

///|
/// Examples/holby.ml:761
fn step_27() -> Unit raise {
  ignore(
    @lib.time(
      hol_rule,
      @term_syntax.parse_term(
        "(f : (_) -> _)(f(f(f(f(f((x : _))))))) == x && f(f(f(f(x)))) == x → f(f(x)) == x",
      ),
    ),
  )
}

///|
/// Examples/holby.ml:764
fn step_28() -> Unit raise {
  ignore(
    @lib.time(
      hol_rule,
      @term_syntax.parse_term("(f : (_) -> _)((a : _)) == a → f(f(a)) == a"),
    ),
  )
}

///|
/// Examples/holby.ml:766
fn step_29() -> Unit raise {
  ignore(
    @lib.time(
      hol_rule,
      @term_syntax.parse_term(
        "(a : _) == (f : (_) -> _)(a) && (g : (_, _) -> _)((b : _), f(a)) == f(f(a)) && g(a, b) == f(g(b, a)) → g(a, b) == a",
      ),
    ),
  )
}

///|
/// Examples/holby.ml:770
fn step_30() -> Unit raise {
  ignore(
    @lib.time(
      hol_rule,
      @term_syntax.parse_term(
        "(s : (_) -> _)(s(s(s(s(s(s(s(s(s(s(s(s(s(s((a : _)))))))))))))))) == a && s(s(s(s(s(s(s(s(s(s(a)))))))))) == a && s(s(s(s(s(s(a)))))) == a → a == s(a)",
      ),
    ),
  )
}

///|
/// Examples/holby.ml:776
fn step_31() -> Unit raise {
  ignore(
    @lib.time(
      hol_rule,
      @term_syntax.parse_term(
        "(u : _) == (v : _) → (P : (_) -> Bool)(u) == P(v)",
      ),
    ),
  )
}

///|
/// Examples/holby.ml:778
fn step_32() -> Unit raise {
  ignore(
    @lib.time(
      hol_rule,
      @term_syntax.parse_term(
        "(b : Num) + ((c : Num) + ((d : Num) + ((e : Num) + ((f : Num) + ((g : Num) + ((h : Num) + ((i : Num) + ((j : Num) + ((k : Num) + ((l : Num) + (m : Num))))))))))) == m + (l + (k + (j + (i + (h + (g + (f + (e + (d + (c + b)))))))))) → (a : Num) + (b + (c + (d + (e + (f + (g + (h + (i + (j + (k + (l + m))))))))))) == a + (m + (l + (k + (j + (i + (h + (g + (f + (e + (d + (c + b)))))))))))",
      ),
    ),
  )
}

///|
/// Examples/holby.ml:784
fn step_33() -> Unit raise {
  ignore(
    @lib.time(
      hol_rule,
      @term_syntax.parse_term(
        "(f : (_) -> _)(f(f(f((a : _))))) == a && f(f(f(f(f(f(a)))))) == a && (something : (_) -> Bool)((irrelevant : _)) && 11 + 12 == 23 && f(f(f(f((b : _))))) == f(f(f(f(f(f(f(f(f(f((c : _))))))))))) && !(otherthing : Bool) && !(f(a) == a) && !(f(b) == b) && (P : (_) -> Bool)(f(f(f(a)))) → P(f(a))",
      ),
    ),
  )
}

///|
/// Examples/holby.ml:791
fn step_34() -> Unit raise {
  ignore(
    @lib.time(
      hol_rule,
      @term_syntax.parse_term(
        "((a : _) == (b : _) || (c : _) == (d : _)) && (a == c || b == d) → a == d || b == c",
      ),
    ),
  )
}

///|
/// Examples/holby.ml:798
fn step_35() -> Unit raise {
  ignore(
    @lib.time(
      hol_rule,
      @term_syntax.parse_term(
        "(f : (A) -> A)(f(f(f((a : A))))) == a && f(f(f(f(f(f(a)))))) == a && (something : (_) -> Bool)((irrelevant : _)) && 11 + 12 == 23 && f(f(f(f((b : A))))) == f(f(f(f(f(f(f(f(f(f((c : A))))))))))) && !(otherthing : Bool) && !(f(a) == a) && !(f(b) == b) && (P : (A) -> Bool)(f(a)) && !(f(f(f(a))) == f(a)) → (∃ x : A, P(f(f(f(x)))))",
      ),
    ),
  )
}

///|
/// Examples/holby.ml:805
fn step_36() -> Unit raise {
  ignore(
    @lib.time(
      hol_rule,
      @term_syntax.parse_term(
        "(f : (A) -> A)(f(f(f((a : A))))) == a && f(f(f(f(f(f(a)))))) == a && (something : (_) -> Bool)((irrelevant : _)) && 11 + 12 == 23 && f(f(f(f((b : A))))) == f(f(f(f(f(f(f(f(f(f((c : A))))))))))) && !(otherthing : Bool) && !(f(a) == a) && !(f(b) == b) && (P : (A) -> Bool)(f(a)) → P(f(f(f(a))))",
      ),
    ),
  )
}

///|
/// Examples/holby.ml:813
fn step_37() -> Unit raise {
  ignore(
    @lib.time(
      hol_rule,
      @term_syntax.parse_term(
        "(f : (A) -> A)(f(f(f((a : A))))) == a && f(f(f(f(f(f(a)))))) == a && (something : (_) -> Bool)((irrelevant : _)) && 11 + 12 == 23 && f(f(f(f((b : A))))) == f(f(f(f(f(f(f(f(f(f((c : A))))))))))) && !(otherthing : Bool) && !(f(a) == a) && !(f(b) == b) && (P : (A) -> Bool)(f(a)) → (∃ x : A, P(f(f(f(x)))))",
      ),
    ),
  )
}

///|
/// Examples/holby.ml:821
fn step_38() -> Unit raise {
  ignore(
    @lib.time(
      hol_rule,
      @term_syntax.parse_term(
        "(a : _) == (f : (_) -> _)(a) && (g : (_, _) -> _)((b : _), f(a)) == f(f(a)) && g(a, b) == f(g(b, a)) && (∀ x : _, ∀ y : _, !(P : (_) -> Bool)(g(x, y))) → !P(a)",
      ),
    ),
  )
}

///|
/// Examples/holby.ml:826
fn step_39() -> Unit raise {
  ignore(
    @lib.time(
      hol_rule,
      @term_syntax.parse_term(
        "(∀ x : Num, ∀ y : Num, x + y == y + x) && 1 + 2 == (x : Num) && x == 3 → 3 == 2 + 1",
      ),
    ),
  )
}

///|
/// Examples/holby.ml:829
fn step_40() -> Unit raise {
  ignore(
    @lib.time(
      hol_rule,
      @term_syntax.parse_term(
        "(∀ x : Num, ∀ y : Num, x + y == y + x) → 1 + 2 == 2 + 1",
      ),
    ),
  )
}

///|
/// Examples/holby.ml:832
fn step_41() -> Unit raise {
  ignore(
    @lib.time(
      hol_rule,
      @term_syntax.parse_term(
        "(∀ x : Num, ∀ y : Num, !(x + y == y + x)) → !(1 + 2 == 2 + 1)",
      ),
    ),
  )
}

///|
/// Examples/holby.ml:835
fn step_42() -> Unit raise {
  ignore(
    @lib.time(
      hol_rule,
      @term_syntax.parse_term(
        "1 + 2 == 2 + 1 → (∃ x : Num, ∃ y : Num, x + y == y + x)",
      ),
    ),
  )
}

///|
/// Examples/holby.ml:838
fn step_43() -> Unit raise {
  ignore(
    @lib.time(
      hol_rule,
      @term_syntax.parse_term(
        "1 + (x : Num) == x + 1 → (∃ x : Num, ∃ y : Num, x + y == y + x)",
      ),
    ),
  )
}

///|
/// Examples/holby.ml:841
fn step_44() -> Unit raise {
  let t424 = @term_syntax.parse_term(
    "∃ x : _, (P : (_) -> Bool)(x) → (∀ y : _, P(y))",
  )
  ignore(@lib.time(hol_by(Default::default()), t424))
}

///|
/// Examples/holby.ml:847
fn step_45() -> Unit raise {
  ignore(@lib.time(hol_rule, @term_syntax.parse_term("1 + 1 == 2")))
}

///|
/// Examples/holby.ml:849
fn step_46() -> Unit raise {
  ignore(
    @lib.time(
      hol_rule,
      @term_syntax.parse_term("((x : Num) => x + 1)(2) == 2 + 1"),
    ),
  )
}

///|
/// Examples/holby.ml:851
fn step_47() -> Unit raise {
  ignore(
    @lib.time(
      hol_rule,
      @term_syntax.parse_term("∀ x : Num, x < 2 → 2 * x <= 3"),
    ),
  )
}

///|
/// Examples/holby.ml:853
fn step_48() -> Unit raise {
  ignore(
    @lib.time(
      hol_rule,
      @term_syntax.parse_term("IN((y : Num), {(x : Num) | x < 2}) == (y < 2)"),
    ),
  )
}

///|
/// Examples/holby.ml:855
fn step_49() -> Unit raise {
  ignore(
    @lib.time(
      hol_rule,
      @term_syntax.parse_term(
        "(∀ x : Num, x == (a : Num) || x > a) → 1 + (x : Num) == a || 1 + x > a",
      ),
    ),
  )
}

///|
/// Examples/holby.ml:857
fn step_50() -> Unit raise {
  ignore(
    @lib.time(
      hol_rule,
      @term_syntax.parse_term(
        "GABS((f : ((Num, Num)) -> Num) => ∀ x : Num, ∀ y : Num, GEQ(f((x, y)), x + y), (1, 2)) + 5 == 1 + 2 + 5",
      ),
    ),
  )
}

///|
/// Examples/holby.ml:863
fn step_51() -> Unit {
  @pp.std_formatter.print_string(
    "***** Now the following (only) should use MESON",
  )
  @pp.std_formatter.print_newline()
}

///|
/// Examples/holby.ml:866
fn step_52() -> Unit raise {
  ignore(
    @lib.time(hol_rule, @term_syntax.parse_term("∃ x : _, ∃ y : _, x == y")),
  )
}

///|
/// Examples/holby.ml:868
fn step_53() -> Unit raise {
  ignore(
    @lib.time(
      hol_rule,
      @term_syntax.parse_term(
        "(∀ Y : _, ∀ X : _, ∀ Z : _, (p : ((_, _)) -> Bool)((X, Y)) && p((Y, Z)) → p((X, Z))) && (∀ Y : _, ∀ X : _, ∀ Z : _, (q : ((_, _)) -> Bool)((X, Y)) && q((Y, Z)) → q((X, Z))) && (∀ Y : _, ∀ X : _, q((X, Y)) → q((Y, X))) && (∀ X : _, ∀ Y : _, p((X, Y)) || q((X, Y))) → p(((a : _), (b : _))) || q(((c : _), (d : _)))",
      ),
    ),
  )
}

///|
/// Examples/holby.ml:874
fn step_54() -> Unit raise {
  let t425 = @term_syntax.parse_term(
    "IN((1, 2), {((x : Num), (y : Num)) | x < y}) == (1 < 2)",
  )
  ignore(@lib.time(hol_by, @list.singleton(@pair.thm("PAIR_EQ")))(t425))
}

///|
/// Examples/holby.ml:876
fn step_55() -> Unit raise {
  let t426 = @term_syntax.parse_term(
    "∃ x : _, ∀ y : _, (P : (_) -> Bool)(x) → P(y)",
  )
  ignore(hol_by(Default::default())(t426))
}

///|
fn load_steps() -> Unit raise {
  step_1()
  step_2()
  step_3()
  step_4()
  step_7()
  step_8()
  step_9()
  step_10()
  step_11()
  step_12()
  step_13()
  step_14()
  step_15()
  step_16()
  step_17()
  step_18()
  step_19()
  step_20()
  step_21()
  step_22()
  step_23()
  step_24()
  step_25()
  step_26()
  step_27()
  step_28()
  step_29()
  step_30()
  step_31()
  step_32()
  step_33()
  step_34()
  step_35()
  step_36()
  step_37()
  step_38()
  step_39()
  step_40()
  step_41()
  step_42()
  step_43()
  step_44()
  step_45()
  step_46()
  step_47()
  step_48()
  step_49()
  step_50()
  step_51()
  step_52()
  step_53()
  step_54()
  step_55()
}

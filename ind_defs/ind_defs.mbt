// Translated from upstream ind_defs.ml; edit this file directly.

///|
/// strip_ncomb
fn step_1() -> Unit raise {
  fn strip(
    x1 : Int64,
    x2 : @kernel.Term,
    x3 : @list.List[@kernel.Term],
  ) -> (@kernel.Term, @list.List[@kernel.Term]) raise {
    let (n, tm, acc) = (x1, x2, x3)
    if n < 1L {
      (tm, acc)
    } else {
      let (l, r) = @kernel.dest_comb(tm)
      strip((n - 1L), l, acc.prepend(r))
    }
  }
  strip_ncomb_c.set(fn(
    x4 : Int64,
  ) -> ((@kernel.Term) -> (@kernel.Term, @list.List[@kernel.Term]) raise) raise {
    let n_1 = x4
    fn(x5 : @kernel.Term) -> (@kernel.Term, @list.List[@kernel.Term]) raise {
      let tm_1 = x5
      strip(n_1, tm_1, @list.List([]))
    }
  })
}

///|
let strip_ncomb_c : @lib.Cell[
  (Int64) -> ((@kernel.Term) -> (@kernel.Term, @list.List[@kernel.Term]) raise) raise,
] = @lib.Cell::new("strip_ncomb")

///|
/// `strip_ncomb`
pub fn strip_ncomb(
  x : Int64,
) -> ((@kernel.Term) -> (@kernel.Term, @list.List[@kernel.Term]) raise) raise {
  strip_ncomb_c.get()(x)
}

///|
/// RIGHT_BETAS
fn step_2() -> Unit raise {
  right_betas_c.set(fn(
    x16 : @list.List[@kernel.Term],
  ) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
    fn(x17 : @kernel.Thm) -> @kernel.Thm raise {
      ((x14 : @list.List[@kernel.Term], x15 : @kernel.Thm) => {
        @lib.rev_itlist(
          fn(x6 : @kernel.Term, x7 : @kernel.Thm) -> @kernel.Thm raise {
            let a = x6
            let t8 = @equal.rand_conv(@equal.beta_conv)
            (fn(x13 : @kernel.Thm) -> @kernel.Thm raise {
              ((x9 : @kernel.Thm) => @equal.conv_rule(t8, x9))(
                (fn(x12 : @kernel.Thm) -> @kernel.Thm raise {
                  (fn(
                    x10 : @kernel.Thm,
                  ) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
                    fn(x11 : @kernel.Term) -> @kernel.Thm raise {
                      @equal.ap_thm(x10, x11)
                    }
                  })(x12)(a)
                })(x13),
              )
            })(x7)
          },
          x14,
          x15,
        )
      })(x16, x17)
    }
  })
}

///|
let right_betas_c : @lib.Cell[
  (@list.List[@kernel.Term]) -> ((@kernel.Thm) -> @kernel.Thm raise) raise,
] = @lib.Cell::new("RIGHT_BETAS")

///|
/// `RIGHT_BETAS`
pub fn right_betas(
  x : @list.List[@kernel.Term],
) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
  right_betas_c.get()(x)
}

///|
/// EXISTS_EQUATION
fn step_3() -> Unit raise {
  let t21 = @tactics.first_assum(@tactics.match_mp_tac)
  let t20 = @tactics.exists_tac(@term_syntax.parse_term("(t : A)"))
  let t19 = @tactics.first_assum(@tactics.match_mp_tac)
  let t18 = @tactics.repeat_tac(@tactics.strip_tac)
  let t22 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @simp.rewrite_tac(@list.List([@bool.exists_def()])),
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
    @term_syntax.parse_term("∀ P : (A) -> Bool, ∀ t : A, (∀ x : A, x == t → P(x)) → op_q(P)"),
    t22,
  )
  exists_equation_c.set(fn(
    x23 : @kernel.Term,
  ) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
    let tm = x23
    fn(x24 : @kernel.Thm) -> @kernel.Thm raise {
      let th = x24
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
  let getconcl : (@kernel.Term) -> @kernel.Term raise = fn(
    x25 : @kernel.Term,
  ) -> @kernel.Term raise {
    let tm = x25
    let bod = @lib.repeat(
      fn(x27 : @kernel.Term) -> @kernel.Term raise {
        (fn(x26 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise { x26.1 })(
          @basics.dest_forall(x27),
        )
      },
      tm,
    )
    @basics.dest_imp(bod).1 catch {
      Failure(_) => bod
      e => raise e
    }
  }
  let conj_aci_rule : (@kernel.Term) -> @kernel.Thm raise = @theorems.ac(
    @theorems.conj_aci(),
  )
  let simple_disj_pair : (@kernel.Thm) -> (@kernel.Thm, @kernel.Thm) raise = fn(
    x28 : @kernel.Thm,
  ) -> (@kernel.Thm, @kernel.Thm) raise {
    let th = x28
    let (l, r) = @basics.dest_disj(@lib.hd(@kernel.hyp(th)))
    let t29 = @bool.prove_hyp(@bool.disj2(l, @kernel.assume_rule(r)), th)
    (@bool.prove_hyp(@bool.disj1(@kernel.assume_rule(l), r), th), t29)
  }
  let half_beta_expand : (@list.List[@kernel.Term]) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = fn(
    x30 : @list.List[@kernel.Term],
  ) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
    let args = x30
    fn(x31 : @kernel.Thm) -> @kernel.Thm raise {
      let th_1 = x31
      @bool.genl(args, right_betas(args)(th_1))
    }
  }
  let and_imps_conv : (@kernel.Term) -> @kernel.Thm raise = fn(
    x32 : @kernel.Term,
  ) -> @kernel.Thm raise {
    let tm_1 = x32
    let ths = @bool.conjuncts_rule(@kernel.assume_rule(tm_1))
    let avs = @basics.strip_forall(@kernel.concl(@lib.hd(ths))).0
    let thl = @lib.map(
      fn(x35 : @kernel.Thm) -> @kernel.Thm raise {
        (fn(x34 : @kernel.Thm) -> @kernel.Thm raise {
          ((x33 : @kernel.Thm) => @bool.disch(tm_1, x33))(@bool.undisch(x34))
        })(@bool.spec_all(x35))
      },
      ths,
    )
    let th1 = @lib.end_itlist(@bool.simple_disj_cases, thl)
    let tm1 = @lib.hd(@kernel.hyp(th1))
    let th2 = @bool.genl(avs, @bool.disch(tm1, @bool.undisch(th1)))
    let tm2 = @kernel.concl(th2)
    let th3 = @bool.disch(
      tm2,
      @bool.undisch(@bool.spec_all(@kernel.assume_rule(tm2))),
    )
    let (thts, tht) = @lib.nsplit(simple_disj_pair, @lib.tl(ths), th3)
    let proc_fn : (@kernel.Thm) -> @kernel.Thm raise = fn(
      x36 : @kernel.Thm,
    ) -> @kernel.Thm raise {
      let th_2 = x36
      let t = @lib.hd(@kernel.hyp(th_2))
      @bool.genl(avs, @bool.disch(t, @bool.undisch(th_2)))
    }
    let th4 = @lib.itlist(
      fn(x39 : @kernel.Thm, x40 : @kernel.Thm) -> @kernel.Thm raise {
        (fn(x37 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
          fn(x38 : @kernel.Thm) -> @kernel.Thm raise { @bool.conj(x37, x38) }
        })(proc_fn(x39))(x40)
      },
      thts,
      proc_fn(tht),
    )
    let t41 = @bool.disch_all(th4)
    @bool.imp_antisym_rule(@bool.disch_all(th2), t41)
  }
  let t_tm = @term_syntax.parse_term("true")
  let calculate_simp_sequence : (@list.List[_]) -> ((@list.List[(_, _)]) -> (
    @list.List[(_, _)],
    @list.List[(_, _)],
  ) raise) raise = x47 => {
    let avs_2 = x47
    x48 => {
      let plis_1 = x48
      let oks = getequs_l(avs_2, plis_1)
      (oks, @lib.subtract(plis_1, oks))
    }
  }
  let forall_imps_conv : (@kernel.Term) -> @kernel.Thm raise = fn(
    x49 : @kernel.Term,
  ) -> @kernel.Thm raise {
    let tm_2 = x49
    let (avs_3, bod_1) = @basics.strip_forall(tm_2)
    let th1_1 = @bool.disch(
      tm_2,
      @bool.undisch(@bool.spec_all(@kernel.assume_rule(tm_2))),
    )
    let th2_1 = @lib.itlist(@bool.simple_choose, avs_3, th1_1)
    let tm2_1 = @lib.hd(@kernel.hyp(th2_1))
    let th3_1 = @bool.disch(tm2_1, @bool.undisch(th2_1))
    let th4_1 = @kernel.assume_rule(@kernel.concl(th3_1))
    let ant = @equal.lhand(bod_1)
    let th5 = @lib.itlist(@bool.simple_exists, avs_3, @kernel.assume_rule(ant))
    let th6 = @bool.genl(avs_3, @bool.disch(ant, @bool.mp(th4_1, th5)))
    let t50 = @bool.disch_all(th6)
    @bool.imp_antisym_rule(@bool.disch_all(th3_1), t50)
  }
  let canonicalize_clause : (@kernel.Term) -> ((@list.List[@kernel.Term]) -> @kernel.Thm raise) raise = fn(
    x51 : @kernel.Term,
  ) -> ((@list.List[@kernel.Term]) -> @kernel.Thm raise) raise {
    let cls = x51
    fn(x52 : @list.List[@kernel.Term]) -> @kernel.Thm raise {
      let args_1 = x52
      let (avs_4, bimp) = @basics.strip_forall(cls)
      let (ant_1, con) = @basics.dest_imp(bimp) catch {
        Failure(_) => (t_tm, bimp)
        e => raise e
      }
      let (rel, xargs) = @basics.strip_comb(con)
      let plis_2 = @lib.zip(args_1, xargs)
      let (yes, no) = calculate_simp_sequence(avs_4)(plis_2)
      let t57 = @lib.map(
        fn(x56 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise { x56.1 },
        yes,
      )
      let nvs = @lib.filter(
        fn(x59 : @kernel.Term) -> Bool raise {
          (fn(x53 : Bool) -> Bool raise { !x53 })(
            (fn(x58 : @kernel.Term) -> Bool raise {
              (fn(
                x54 : @kernel.Term,
              ) -> ((@list.List[@kernel.Term]) -> Bool raise) raise {
                fn(x55 : @list.List[@kernel.Term]) -> Bool raise {
                  @lib.mem(x54, x55)
                }
              })(x58)(t57)
            })(x59),
          )
        },
        avs_4,
      )
      let eth = if @basics.is_imp(bimp) {
        let atm = @lib.itlist(
          fn(
            x66 : (@kernel.Term, @kernel.Term),
            x67 : @kernel.Term,
          ) -> @kernel.Term raise {
            (fn(
              x63 : @kernel.Term,
            ) -> ((@kernel.Term) -> @kernel.Term raise) raise {
              fn(x64 : @kernel.Term) -> @kernel.Term raise {
                ((x61 : @kernel.Term, x62 : @kernel.Term) => {
                  @lib.curry(
                    fn(
                      x60 : (@kernel.Term, @kernel.Term),
                    ) -> @kernel.Term raise {
                      @bool.mk_conj(x60.0, x60.1)
                    },
                    x61,
                    x62,
                  )
                })(x63, x64)
              }
            })(
              (fn(x65 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
                @basics.mk_eq(x65.0, x65.1)
              })(x66),
            )(x67)
          },
          yes.concat(no),
          ant_1,
        )
        let (ths_1, tth) = @lib.nsplit(
          @bool.conj_pair,
          plis_2,
          @kernel.assume_rule(atm),
        )
        let thl_1 = @lib.map(
          fn(x68 : @kernel.Term) -> @kernel.Thm raise {
            let t_2 = x68
            @lib.find(
              fn(x69 : @kernel.Thm) -> Bool raise {
                let th_3 = x69
                @equal.lhs(@kernel.concl(th_3)) == t_2
              },
              ths_1,
            )
          },
          args_1,
        )
        let th0 = @bool.mp(@bool.specl(avs_4, @kernel.assume_rule(cls)), tth)
        let th1_2 = @lib.rev_itlist(
          fn(x75 : @kernel.Thm, x76 : @kernel.Thm) -> @kernel.Thm raise {
            (fn(
              x73 : @kernel.Thm,
            ) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
              fn(x74 : @kernel.Thm) -> @kernel.Thm raise {
                ((x71 : @kernel.Thm, x72 : @kernel.Thm) => {
                  @lib.curry(
                    fn(x70 : (@kernel.Thm, @kernel.Thm)) -> @kernel.Thm raise {
                      @kernel.mk_comb_rule(x70.0, x70.1)
                    },
                    x71,
                    x72,
                  )
                })(x73, x74)
              }
            })(x76)(x75)
          },
          thl_1,
          @kernel.refl(rel),
        )
        let th2_2 = @kernel.eq_mp(@equal.sym(th1_2), th0)
        let th3_2 = @kernel.inst_rule(yes, @bool.disch(atm, th2_2))
        let t77 = @equal.lhand(@kernel.concl(th3_2))
        let tm4 = @lib.funpow(@lib.length(yes), @kernel.rand, t77)
        let th4_2 = @lib.itlist(
          fn(
            x83 : (@kernel.Term, @kernel.Term),
            x84 : @kernel.Thm,
          ) -> @kernel.Thm raise {
            (fn(
              x81 : @kernel.Term,
            ) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
              (fn(
                x78 : @kernel.Thm,
              ) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
                fn(x79 : @kernel.Thm) -> @kernel.Thm raise {
                  @bool.conj(x78, x79)
                }
              })(
                (fn(x80 : @kernel.Term) -> @kernel.Thm raise {
                  @kernel.refl(x80)
                })(x81),
              )
            })(
              (fn(x82 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
                x82.0
              })(x83),
            )(x84)
          },
          yes,
          @kernel.assume_rule(tm4),
        )
        let th5_1 = @bool.genl(
          args_1,
          @bool.genl(nvs, @bool.disch(tm4, @bool.mp(th3_2, th4_2))),
        )
        let t86 = @kernel.assume_rule(@kernel.concl(th5_1))
        let th6_1 = @bool.specl(
          nvs,
          @bool.specl(
            @lib.map(
              fn(x85 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
                x85.1
              },
              plis_2,
            ),
            t86,
          ),
        )
        let th7 = @lib.itlist(
          fn(
            x92 : (@kernel.Term, @kernel.Term),
            x93 : @kernel.Thm,
          ) -> @kernel.Thm raise {
            (fn(
              x90 : @kernel.Term,
            ) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
              (fn(
                x87 : @kernel.Thm,
              ) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
                fn(x88 : @kernel.Thm) -> @kernel.Thm raise {
                  @bool.conj(x87, x88)
                }
              })(
                (fn(x89 : @kernel.Term) -> @kernel.Thm raise {
                  @kernel.refl(x89)
                })(x90),
              )
            })(
              (fn(x91 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
                x91.1
              })(x92),
            )(x93)
          },
          no,
          @kernel.assume_rule(ant_1),
        )
        let th8 = @bool.genl(avs_4, @bool.disch(ant_1, @bool.mp(th6_1, th7)))
        let t94 = @bool.disch_all(th8)
        @bool.imp_antisym_rule(@bool.disch_all(th5_1), t94)
      } else {
        let atm_1 = @bool.list_mk_conj(
          @lib.map(
            fn(x95 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
              @basics.mk_eq(x95.0, x95.1)
            },
            yes.concat(no),
          ),
        )
        let ths_2 = @bool.conjuncts_rule(@kernel.assume_rule(atm_1))
        let thl_2 = @lib.map(
          fn(x96 : @kernel.Term) -> @kernel.Thm raise {
            let t_3 = x96
            @lib.find(
              fn(x97 : @kernel.Thm) -> Bool raise {
                let th_4 = x97
                @equal.lhs(@kernel.concl(th_4)) == t_3
              },
              ths_2,
            )
          },
          args_1,
        )
        let th0_1 = @bool.specl(avs_4, @kernel.assume_rule(cls))
        let th1_3 = @lib.rev_itlist(
          fn(x103 : @kernel.Thm, x104 : @kernel.Thm) -> @kernel.Thm raise {
            (fn(
              x101 : @kernel.Thm,
            ) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
              fn(x102 : @kernel.Thm) -> @kernel.Thm raise {
                ((x99 : @kernel.Thm, x100 : @kernel.Thm) => {
                  @lib.curry(
                    fn(x98 : (@kernel.Thm, @kernel.Thm)) -> @kernel.Thm raise {
                      @kernel.mk_comb_rule(x98.0, x98.1)
                    },
                    x99,
                    x100,
                  )
                })(x101, x102)
              }
            })(x104)(x103)
          },
          thl_2,
          @kernel.refl(rel),
        )
        let th2_3 = @kernel.eq_mp(@equal.sym(th1_3), th0_1)
        let th3_3 = @kernel.inst_rule(yes, @bool.disch(atm_1, th2_3))
        let t105 = @equal.lhand(@kernel.concl(th3_3))
        let tm4_1 = @lib.funpow(@lib.length(yes), @kernel.rand, t105)
        let th4_3 = @lib.itlist(
          fn(
            x111 : (@kernel.Term, @kernel.Term),
            x112 : @kernel.Thm,
          ) -> @kernel.Thm raise {
            (fn(
              x109 : @kernel.Term,
            ) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
              (fn(
                x106 : @kernel.Thm,
              ) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
                fn(x107 : @kernel.Thm) -> @kernel.Thm raise {
                  @bool.conj(x106, x107)
                }
              })(
                (fn(x108 : @kernel.Term) -> @kernel.Thm raise {
                  @kernel.refl(x108)
                })(x109),
              )
            })(
              (fn(x110 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
                x110.0
              })(x111),
            )(x112)
          },
          yes,
          @kernel.assume_rule(tm4_1),
        )
        let th5_2 = @bool.genl(
          args_1,
          @bool.genl(nvs, @bool.disch(tm4_1, @bool.mp(th3_3, th4_3))),
        )
        let t114 = @kernel.assume_rule(@kernel.concl(th5_2))
        let th6_2 = @bool.specl(
          nvs,
          @bool.specl(
            @lib.map(
              fn(x113 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
                x113.1
              },
              plis_2,
            ),
            t114,
          ),
        )
        let th7_1 = @lib.end_itlist(
          @bool.conj,
          @lib.map(
            fn(x117 : (@kernel.Term, @kernel.Term)) -> @kernel.Thm raise {
              (fn(x115 : @kernel.Term) -> @kernel.Thm raise {
                @kernel.refl(x115)
              })(
                (fn(x116 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
                  x116.1
                })(x117),
              )
            },
            no,
          ),
        )
        let th8_1 = @bool.genl(avs_4, @bool.mp(th6_2, th7_1))
        let t118 = @bool.disch_all(th8_1)
        @bool.imp_antisym_rule(@bool.disch_all(th5_2), t118)
      }
      let t120 = @kernel.rand(@kernel.concl(eth))
      let ftm = @lib.funpow(
        @lib.length(args_1),
        fn(x119 : @kernel.Term) -> @kernel.Term raise {
          @basics.body(@kernel.rand(x119))
        },
        t120,
      )
      @kernel.trans(
        eth,
        @lib.itlist(@drule.mk_forall_rule, args_1, forall_imps_conv(ftm)),
      )
    }
  }
  let canonicalize_clauses : (@list.List[@kernel.Term]) -> @kernel.Thm raise = fn(
    x121 : @list.List[@kernel.Term],
  ) -> @kernel.Thm raise {
    let clauses = x121
    let concls = @lib.map(getconcl, clauses)
    let uncs = @lib.map(
      fn(
        x122 : @kernel.Term,
      ) -> (@kernel.Term, @list.List[@kernel.Term]) raise {
        @basics.strip_comb(x122)
      },
      concls,
    )
    let rels = @lib.itlist(
      fn(
        x126 : (@kernel.Term, @list.List[@kernel.Term]),
        x127 : @list.List[@kernel.Term],
      ) -> @list.List[@kernel.Term] raise {
        (fn(
          x123 : @kernel.Term,
        ) -> ((@list.List[@kernel.Term]) -> @list.List[@kernel.Term] raise) raise {
          fn(
            x124 : @list.List[@kernel.Term],
          ) -> @list.List[@kernel.Term] raise {
            @lib.insert(x123, x124)
          }
        })(
          (fn(
            x125 : (@kernel.Term, @list.List[@kernel.Term]),
          ) -> @kernel.Term raise {
            x125.0
          })(x126),
        )(x127)
      },
      uncs,
      @list.List([]),
    )
    let xargs_1 = @lib.map(
      fn(x130 : @kernel.Term) -> @list.List[@kernel.Term] raise {
        (fn(
          x128 : @kernel.Term,
        ) -> ((@list.List[(@kernel.Term, @list.List[@kernel.Term])]) -> @list.List[
          @kernel.Term,
        ] raise) raise {
          fn(
            x129 : @list.List[(@kernel.Term, @list.List[@kernel.Term])],
          ) -> @list.List[@kernel.Term] raise {
            @lib.assoc(x128, x129)
          }
        })(x130)(uncs)
      },
      rels,
    )
    let closed = @bool.list_mk_conj(clauses)
    let avoids = @basics.variables(closed)
    let flargs = @basics.make_args(
      "a",
      avoids,
      @lib.map(
        fn(x131 : @kernel.Term) -> @kernel.HolType raise {
          @kernel.type_of(x131)
        },
        @lib.end_itlist(
          fn(
            x134 : @list.List[@kernel.Term],
            x135 : @list.List[@kernel.Term],
          ) -> @list.List[@kernel.Term] raise {
            let s136 = (fn(
              x132 : @list.List[@kernel.Term],
            ) -> ((@list.List[@kernel.Term]) -> @list.List[@kernel.Term] raise) raise {
              fn(
                x133 : @list.List[@kernel.Term],
              ) -> @list.List[@kernel.Term] raise {
                x132.concat(x133)
              }
            })(x134)
            s136(x135)
          },
          xargs_1,
        ),
      ),
    )
    let zargs = @lib.zip(rels, @lib.shareout(xargs_1, flargs))
    let cargs = @lib.map(
      fn(
        x137 : (@kernel.Term, @list.List[@kernel.Term]),
      ) -> @list.List[@kernel.Term] raise {
        let (r_2, a) = x137
        @lib.assoc(r_2, zargs)
      },
      uncs,
    )
    let cthms = @lib.map2(
      fn(
        x138 : @kernel.Term,
        x139 : @list.List[@kernel.Term],
      ) -> @kernel.Thm raise {
        let s140 = canonicalize_clause(x138)
        s140(x139)
      },
      clauses,
      cargs,
    )
    let pclauses = @lib.map(
      fn(x142 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.rand(
          (fn(x141 : @kernel.Thm) -> @kernel.Term raise { @kernel.concl(x141) })(
            x142,
          ),
        )
      },
      cthms,
    )
    let collectclauses : (@kernel.Term) -> @list.List[@kernel.Term] raise = fn(
      x143 : @kernel.Term,
    ) -> @list.List[@kernel.Term] raise {
      let tm_3 = x143
      @lib.mapfilter(
        fn(x144 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
          let t_4 = x144
          if t_4.0 == tm_3 {
            t_4.1
          } else {
            @lib.failure()
          }
        },
        @lib.zip(
          @lib.map(
            fn(
              x145 : (@kernel.Term, @list.List[@kernel.Term]),
            ) -> @kernel.Term raise {
              x145.0
            },
            uncs,
          ),
          pclauses,
        ),
      )
    }
    let clausell = @lib.map(collectclauses, rels)
    let cclausel = @lib.map(@bool.list_mk_conj, clausell)
    let cclauses = @bool.list_mk_conj(cclausel)
    let oclauses = @bool.list_mk_conj(pclauses)
    let eth_1 = conj_aci_rule(@basics.mk_eq(oclauses, cclauses))
    let pth = @kernel.trans(@lib.end_itlist(@drule.mk_conj_rule, cthms), eth_1)
    @kernel.trans(
      pth,
      @lib.end_itlist(@drule.mk_conj_rule, @lib.map(and_imps_conv, cclausel)),
    )
  }
  let derive_canon_inductive_relations : (@list.List[@kernel.Term]) -> @kernel.Thm raise = fn(
    x146 : @list.List[@kernel.Term],
  ) -> @kernel.Thm raise {
    let clauses_1 = x146
    let closed_1 = @bool.list_mk_conj(clauses_1)
    let clauses_2 = @basics.conjuncts(closed_1)
    let (vargs, bodies) = @lib.unzip(
      @lib.map(
        fn(
          x147 : @kernel.Term,
        ) -> (@list.List[@kernel.Term], @kernel.Term) raise {
          @basics.strip_forall(x147)
        },
        clauses_2,
      ),
    )
    let (ants, concs) = @lib.unzip(@lib.map(@basics.dest_imp, bodies))
    let rels_1 = @lib.map(
      (x148 : @kernel.Term) => @lib.repeat(@kernel.rator, x148),
      concs,
    )
    let avoids_1 = @basics.variables(closed_1)
    let rels_p = @basics.variants(avoids_1, rels_1)
    let crels = @lib.zip(rels_p, rels_1)
    let prime_fn : (@kernel.Term) -> @kernel.Term raise = (x149 : @kernel.Term) => {
      @basics.subst(crels, x149)
    }
    let closed_p = prime_fn(closed_1)
    let mk_def : (@list.List[@kernel.Term]) -> ((@kernel.Term) -> @kernel.Term raise) raise = fn(
      x150 : @list.List[@kernel.Term],
    ) -> ((@kernel.Term) -> @kernel.Term raise) raise {
      let arg = x150
      fn(x151 : @kernel.Term) -> @kernel.Term raise {
        let con_1 = x151
        let t152 = @basics.list_mk_abs(
          arg,
          @bool.list_mk_forall(rels_p, @bool.mk_imp(closed_p, prime_fn(con_1))),
        )
        @basics.mk_eq(@lib.repeat(@kernel.rator, con_1), t152)
      }
    }
    let deftms = @lib.map2(
      fn(
        x153 : @list.List[@kernel.Term],
        x154 : @kernel.Term,
      ) -> @kernel.Term raise {
        let s155 = mk_def(x153)
        s155(x154)
      },
      vargs,
      concs,
    )
    let defthms = @lib.map2(
      fn(
        x156 : @list.List[@kernel.Term],
        x157 : @kernel.Thm,
      ) -> @kernel.Thm raise {
        let s158 = half_beta_expand(x156)
        s158(x157)
      },
      vargs,
      @lib.map(@kernel.assume_rule, deftms),
    )
    let mk_ind : (@list.List[@kernel.Term]) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = fn(
      x159 : @list.List[@kernel.Term],
    ) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
      let args_2 = x159
      fn(x160 : @kernel.Thm) -> @kernel.Thm raise {
        let th_5 = x160
        let th1_4 = @bool.eq_imp_rule(@bool.spec_all(th_5)).0
        let ant_2 = @equal.lhand(@kernel.concl(th1_4))
        let th2_4 = @bool.specl(rels_p, @bool.undisch(th1_4))
        @bool.genl(args_2, @bool.disch(ant_2, @bool.undisch(th2_4)))
      }
    }
    let indthms = @lib.map2(
      fn(
        x161 : @list.List[@kernel.Term],
        x162 : @kernel.Thm,
      ) -> @kernel.Thm raise {
        let s163 = mk_ind(x161)
        s163(x162)
      },
      vargs,
      defthms,
    )
    let indthmr = @lib.end_itlist(@bool.conj, indthms)
    let indthm = @bool.genl(rels_p, @bool.disch(closed_p, indthmr))
    let mconcs = @lib.map2(
      fn(
        x164 : @list.List[@kernel.Term],
        x165 : @kernel.Term,
      ) -> @kernel.Term raise {
        let a_1 = x164
        let t_5 = x165
        @bool.list_mk_forall(a_1, @bool.mk_imp(t_5, prime_fn(t_5)))
      },
      vargs,
      ants,
    )
    let t166 = @bool.list_mk_conj(mconcs)
    let monotm = @bool.mk_imp(@kernel.concl(indthmr), t166)
    let monothm = @kernel.assume_rule(
      @bool.list_mk_forall(rels_1, @bool.list_mk_forall(rels_p, monotm)),
    )
    let closthm = @kernel.assume_rule(closed_p)
    let t167 = @bool.mp(@bool.specl(rels_p, indthm), closthm)
    let monothms = @bool.conjuncts_rule(@bool.mp(@bool.spec_all(monothm), t167))
    let closthms = @bool.conjuncts_rule(closthm)
    let prove_rule : (@kernel.Thm) -> (((@kernel.Thm, @kernel.Thm)) -> @kernel.Thm raise) raise = fn(
      x168 : @kernel.Thm,
    ) -> (((@kernel.Thm, @kernel.Thm)) -> @kernel.Thm raise) raise {
      let mth = x168
      fn(x169 : (@kernel.Thm, @kernel.Thm)) -> @kernel.Thm raise {
        let (cth, dth) = x169
        let (avs_5, bod_2) = @basics.strip_forall(@kernel.concl(mth))
        let t170 = @bool.specl(avs_5, cth)
        let th1_5 = @bool.imp_trans(@bool.specl(avs_5, mth), t170)
        let th2_5 = @bool.genl(
          rels_p,
          @bool.disch(closed_p, @bool.undisch(th1_5)),
        )
        let th3_4 = @kernel.eq_mp(@equal.sym(@bool.specl(avs_5, dth)), th2_5)
        @bool.genl(avs_5, @bool.disch(@equal.lhand(bod_2), th3_4))
      }
    }
    let rulethms = @lib.map2(
      fn(
        x171 : @kernel.Thm,
        x172 : (@kernel.Thm, @kernel.Thm),
      ) -> @kernel.Thm raise {
        let s173 = prove_rule(x171)
        s173(x172)
      },
      monothms,
      @lib.zip(closthms, defthms),
    )
    let rulethm = @lib.end_itlist(@bool.conj, rulethms)
    let dtms = @lib.map2(
      (x175 : @list.List[@kernel.Term], x176 : @kernel.Term) => {
        @lib.curry(
          fn(
            x174 : (@list.List[@kernel.Term], @kernel.Term),
          ) -> @kernel.Term raise {
            @basics.list_mk_abs(x174.0, x174.1)
          },
          x175,
          x176,
        )
      },
      vargs,
      ants,
    )
    let t177 = @lib.zip(dtms, rels_1)
    let double_fn : (@kernel.Term) -> @kernel.Term raise = (x178 : @kernel.Term) => {
      @basics.subst(t177, x178)
    }
    let mk_unbetas : (@kernel.Term) -> ((@kernel.Term) -> (
      @kernel.Thm,
      (@kernel.Thm, @kernel.Thm),
    ) raise) raise = fn(
      x179 : @kernel.Term,
    ) -> ((@kernel.Term) -> (@kernel.Thm, (@kernel.Thm, @kernel.Thm)) raise) raise {
      let tm_4 = x179
      fn(
        x180 : @kernel.Term,
      ) -> (@kernel.Thm, (@kernel.Thm, @kernel.Thm)) raise {
        let dtm = x180
        let (avs_6, bod_3) = @basics.strip_forall(tm_4)
        let (il, r_3) = @kernel.dest_comb(bod_3)
        let (i, l_1) = @kernel.dest_comb(il)
        let t181 = @kernel.refl(dtm)
        let bth = right_betas(avs_6)(t181)
        let munb = @equal.ap_thm(@equal.ap_term(i, bth), r_3)
        let iunb = @equal.ap_term(@kernel.mk_comb(i, double_fn(l_1)), bth)
        let junb = @equal.ap_term(@kernel.mk_comb(i, r_3), bth)
        let quantify : (@kernel.Thm) -> @kernel.Thm raise = (x182 : @kernel.Thm) => {
          @lib.itlist(@drule.mk_forall_rule, avs_6, x182)
        }
        let t183 = quantify(junb)
        let t184 = (quantify(iunb), t183)
        (quantify(munb), t184)
      }
    }
    let unths = @lib.map2(
      fn(
        x185 : @kernel.Term,
        x186 : @kernel.Term,
      ) -> (@kernel.Thm, (@kernel.Thm, @kernel.Thm)) raise {
        let s187 = mk_unbetas(x185)
        s187(x186)
      },
      clauses_2,
      dtms,
    )
    let irthm = @kernel.eq_mp(
      @equal.sym(
        @lib.end_itlist(
          @drule.mk_conj_rule,
          @lib.map(
            fn(
              x188 : (@kernel.Thm, (@kernel.Thm, @kernel.Thm)),
            ) -> @kernel.Thm raise {
              x188.0
            },
            unths,
          ),
        ),
      ),
      rulethm,
    )
    let mrthm = @bool.mp(@bool.specl(rels_1, @bool.specl(dtms, monothm)), irthm)
    let imrth = @kernel.eq_mp(
      @equal.sym(
        @lib.end_itlist(
          @drule.mk_conj_rule,
          @lib.map(
            fn(
              x191 : (@kernel.Thm, (@kernel.Thm, @kernel.Thm)),
            ) -> @kernel.Thm raise {
              (fn(x189 : (@kernel.Thm, @kernel.Thm)) -> @kernel.Thm raise {
                x189.0
              })(
                (fn(
                  x190 : (@kernel.Thm, (@kernel.Thm, @kernel.Thm)),
                ) -> (@kernel.Thm, @kernel.Thm) raise {
                  x190.1
                })(x191),
              )
            },
            unths,
          ),
        ),
      ),
      mrthm,
    )
    let ifthm = @bool.mp(@bool.specl(dtms, indthm), imrth)
    let fthm = @kernel.eq_mp(
      @lib.end_itlist(
        @drule.mk_conj_rule,
        @lib.map(
          fn(
            x194 : (@kernel.Thm, (@kernel.Thm, @kernel.Thm)),
          ) -> @kernel.Thm raise {
            (fn(x192 : (@kernel.Thm, @kernel.Thm)) -> @kernel.Thm raise {
              x192.1
            })(
              (fn(
                x193 : (@kernel.Thm, (@kernel.Thm, @kernel.Thm)),
              ) -> (@kernel.Thm, @kernel.Thm) raise {
                x193.1
              })(x194),
            )
          },
          unths,
        ),
      ),
      ifthm,
    )
    let mk_case : (@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = fn(
      x195 : @kernel.Thm,
    ) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
      let th1_6 = x195
      fn(x196 : @kernel.Thm) -> @kernel.Thm raise {
        let th2_6 = x196
        let avs_7 = @basics.strip_forall(@kernel.concl(th1_6)).0
        let t197 = @bool.spec_all(th2_6)
        @bool.genl(avs_7, @bool.imp_antisym_rule(@bool.spec_all(th1_6), t197))
      }
    }
    let t201 = @bool.conjuncts_rule(rulethm)
    let casethm = @lib.end_itlist(
      @bool.conj,
      @lib.map2(
        fn(x198 : @kernel.Thm, x199 : @kernel.Thm) -> @kernel.Thm raise {
          let s200 = mk_case(x198)
          s200(x199)
        },
        @bool.conjuncts_rule(fthm),
        t201,
      ),
    )
    @bool.conj(rulethm, @bool.conj(indthm, casethm))
  }
  derive_nonschematic_inductive_relations_c.set(fn(
    x202 : @kernel.Term,
  ) -> @kernel.Thm raise {
    let tm_5 = x202
    let clauses_3 = @basics.conjuncts(tm_5)
    let canonthm = canonicalize_clauses(clauses_3)
    let canonthm_p = @equal.sym(canonthm)
    let pclosed = @kernel.rand(@kernel.concl(canonthm))
    let pclauses_1 = @basics.conjuncts(pclosed)
    let rawthm = derive_canon_inductive_relations(pclauses_1)
    let (rulethm_1, otherthms) = @bool.conj_pair(rawthm)
    let (indthm_1, casethm_1) = @bool.conj_pair(otherthms)
    let rulethm_p = @kernel.eq_mp(canonthm_p, rulethm_1)
    let indthm_p = @equal.conv_rule(
      @equal.once_depth_conv(@simp.rewr_conv(canonthm_p)),
      indthm_1,
    )
    @bool.conj(rulethm_p, @bool.conj(indthm_p, casethm_1))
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
fn[TA : Eq + @lib.OCompare + @lib.OHash, TB : Eq + @lib.OCompare + @lib.OHash] getequs_l(
  x42 : @list.List[TB],
  x43 : @list.List[(TA, TB)],
) -> @list.List[(TA, TB)] raise {
  let (avs_1, plis) = (x42, x43)
  if plis == @list.List([]) {
    @list.List([])
  } else {
    match plis {
      More(h, tail=t_1) => {
        let r_1 = h.1
        if @lib.mem(r_1, avs_1) {
          getequs_l(
            avs_1,
            @lib.filter(
              fn(x46 : (TA, TB)) -> Bool raise {
                (fn(x44 : TB) -> Bool raise { r_1 != x44 })(
                  (fn(x45 : (TA, TB)) -> TB raise { x45.1 })(x46),
                )
              },
              t_1,
            ),
          ).prepend(h)
        } else {
          getequs_l(avs_1, t_1)
        }
      }
      _ => raise @lib.MatchFailure("tscript.ml:84")
    }
  }
}

///|
/// monotonicity_theorems
fn step_5() -> Unit raise {
  monotonicity_theorems_c.set(Ref::{
    val: @list.List([
      @theorems.mono_and(),
      @theorems.mono_or(),
      @theorems.mono_imp(),
      @theorems.mono_not(),
      @theorems.mono_exists(),
      @theorems.mono_forall(),
    ]),
  })
}

///|
let monotonicity_theorems_c : @lib.Cell[Ref[@list.List[@kernel.Thm]]] = @lib.Cell::new(
  "monotonicity_theorems",
)

///|
/// `monotonicity_theorems`
pub fn monotonicity_theorems() -> Ref[@list.List[@kernel.Thm]] {
  monotonicity_theorems_c.get()
}

///|
/// MONO_TAC
fn step_6() -> Unit raise {
  let imp = @term_syntax.parse_term("op_eq_eq_gt")
  let imp_refl = @itab.itaut(@term_syntax.parse_term("∀ p : Bool, p → p"))
  let mono_abs_tac : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise = fn(
    x210 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
  ) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise {
    let (asl_1, w_1) = x210
    let (ant_1, con_1) = @basics.dest_imp(w_1)
    let vars = @basics.strip_comb(con_1).1
    let rnum = (Int::to_int64(@lib.length(vars)) - 1L)
    let (hd1, args1) = strip_ncomb(rnum)(ant_1)
    let (hd2, args2) = strip_ncomb(rnum)(con_1)
    let th1_1 = @lib.rev_itlist(
      fn(x213 : @kernel.Term, x214 : @kernel.Thm) -> @kernel.Thm raise {
        (fn(x211 : @kernel.Thm) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          fn(x212 : @kernel.Term) -> @kernel.Thm raise {
            @equal.ap_thm(x211, x212)
          }
        })(x214)(x213)
      },
      args1,
      @equal.beta_conv(hd1),
    )
    let th2 = @lib.rev_itlist(
      fn(x217 : @kernel.Term, x218 : @kernel.Thm) -> @kernel.Thm raise {
        (fn(x215 : @kernel.Thm) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          fn(x216 : @kernel.Term) -> @kernel.Thm raise {
            @equal.ap_thm(x215, x216)
          }
        })(x218)(x217)
      },
      args1,
      @equal.beta_conv(hd2),
    )
    let th3 = @kernel.mk_comb_rule(@equal.ap_term(imp, th1_1), th2)
    @tactics.conv_tac(@simp.rewr_conv(th3))((asl_1, w_1))
  }
  let apply_monotac : (
    @list.List[
      (
        String,
        ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
          (
            @list.List[@kernel.Term],
            (
              @list.List[(Int64, @kernel.Term)],
              @list.List[(@kernel.Term, @kernel.Term)],
              @list.List[(@kernel.HolType, @kernel.HolType)],
            ),
          ),
          @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
          (
            (
              @list.List[(Int64, @kernel.Term)],
              @list.List[(@kernel.Term, @kernel.Term)],
              @list.List[(@kernel.HolType, @kernel.HolType)],
            ),
            @list.List[@kernel.Thm],
          ) -> @kernel.Thm raise,
        ) raise,
      ),
    ],
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) raise = fn(
    x219 : @list.List[
      (
        String,
        ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
          (
            @list.List[@kernel.Term],
            (
              @list.List[(Int64, @kernel.Term)],
              @list.List[(@kernel.Term, @kernel.Term)],
              @list.List[(@kernel.HolType, @kernel.HolType)],
            ),
          ),
          @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
          (
            (
              @list.List[(Int64, @kernel.Term)],
              @list.List[(@kernel.Term, @kernel.Term)],
              @list.List[(@kernel.HolType, @kernel.HolType)],
            ),
            @list.List[@kernel.Thm],
          ) -> @kernel.Thm raise,
        ) raise,
      ),
    ],
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) raise {
    let tacs = x219
    fn(
      x220 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
    ) -> (
      (
        @list.List[@kernel.Term],
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
      ),
      @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
      (
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
        @list.List[@kernel.Thm],
      ) -> @kernel.Thm raise,
    ) raise {
      let (asl_2, w_2) = x220
      let (a, c) = @basics.dest_imp(w_2)
      if @basics.aconv(a, c) {
        @tactics.accept_tac(@bool.spec(a, imp_refl))((asl_2, w_2))
      } else {
        let cn = @kernel.dest_const(@lib.repeat(@kernel.rator, c)).0 catch {
            Failure(_) => ""
            e => raise e
          }
        @lib.tryfind(
          fn(
            x221 : (
              String,
              ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
                (
                  @list.List[@kernel.Term],
                  (
                    @list.List[(Int64, @kernel.Term)],
                    @list.List[(@kernel.Term, @kernel.Term)],
                    @list.List[(@kernel.HolType, @kernel.HolType)],
                  ),
                ),
                @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
                (
                  (
                    @list.List[(Int64, @kernel.Term)],
                    @list.List[(@kernel.Term, @kernel.Term)],
                    @list.List[(@kernel.HolType, @kernel.HolType)],
                  ),
                  @list.List[@kernel.Thm],
                ) -> @kernel.Thm raise,
              ) raise,
            ),
          ) -> (
            (
              @list.List[@kernel.Term],
              (
                @list.List[(Int64, @kernel.Term)],
                @list.List[(@kernel.Term, @kernel.Term)],
                @list.List[(@kernel.HolType, @kernel.HolType)],
              ),
            ),
            @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
            (
              (
                @list.List[(Int64, @kernel.Term)],
                @list.List[(@kernel.Term, @kernel.Term)],
                @list.List[(@kernel.HolType, @kernel.HolType)],
              ),
              @list.List[@kernel.Thm],
            ) -> @kernel.Thm raise,
          ) raise {
            let (k, t_1) = x221
            if k == cn {
              t_1((asl_2, w_2))
            } else {
              @lib.failure()
            }
          },
          tacs,
        )
      }
    }
  }
  mono_tac_c.set(fn(
    x222 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
  ) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise {
    let gl = x222
    let tacs_1 = @lib.itlist(
      fn(
        x223 : @kernel.Thm,
        x224 : @list.List[
          (
            String,
            ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
              (
                @list.List[@kernel.Term],
                (
                  @list.List[(Int64, @kernel.Term)],
                  @list.List[(@kernel.Term, @kernel.Term)],
                  @list.List[(@kernel.HolType, @kernel.HolType)],
                ),
              ),
              @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
              (
                (
                  @list.List[(Int64, @kernel.Term)],
                  @list.List[(@kernel.Term, @kernel.Term)],
                  @list.List[(@kernel.HolType, @kernel.HolType)],
                ),
                @list.List[@kernel.Thm],
              ) -> @kernel.Thm raise,
            ) raise,
          ),
        ],
      ) -> @list.List[
        (
          String,
          ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
            (
              @list.List[@kernel.Term],
              (
                @list.List[(Int64, @kernel.Term)],
                @list.List[(@kernel.Term, @kernel.Term)],
                @list.List[(@kernel.HolType, @kernel.HolType)],
              ),
            ),
            @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
            (
              (
                @list.List[(Int64, @kernel.Term)],
                @list.List[(@kernel.Term, @kernel.Term)],
                @list.List[(@kernel.HolType, @kernel.HolType)],
              ),
              @list.List[@kernel.Thm],
            ) -> @kernel.Thm raise,
          ) raise,
        ),
      ] raise {
        let th_1 = x223
        let l = x224
        let ft = @lib.repeat(
          @kernel.rator,
          @lib.funpow(2, @kernel.rand, @kernel.concl(th_1)),
        )
        let c_1 = @kernel.dest_const(ft).0 catch {
            Failure(_) => ""
            e => raise e
          }
        let t231 = @tactics.repeat_tac(@tactics.conj_tac)
        let t225 = backchain_tac_l(th_1)
        l.prepend(
          (
            c_1,
            @tactics.then_tac(
              fn(
                x226 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
              ) -> (
                (
                  @list.List[@kernel.Term],
                  (
                    @list.List[(Int64, @kernel.Term)],
                    @list.List[(@kernel.Term, @kernel.Term)],
                    @list.List[(@kernel.HolType, @kernel.HolType)],
                  ),
                ),
                @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
                (
                  (
                    @list.List[(Int64, @kernel.Term)],
                    @list.List[(@kernel.Term, @kernel.Term)],
                    @list.List[(@kernel.HolType, @kernel.HolType)],
                  ),
                  @list.List[@kernel.Thm],
                ) -> @kernel.Thm raise,
              ) raise {
                let t227 = t225(x226)
                (
                  t227.0,
                  t227.1,
                  fn(
                    x228 : (
                      @list.List[(Int64, @kernel.Term)],
                      @list.List[(@kernel.Term, @kernel.Term)],
                      @list.List[(@kernel.HolType, @kernel.HolType)],
                    ),
                    x229 : @list.List[@kernel.Thm],
                  ) -> @kernel.Thm raise {
                    let s230 = (t227.2)(x228)
                    s230(x229)
                  },
                )
              },
              t231,
            ),
          ),
        )
      },
      monotonicity_theorems().val,
      @list.List([("", mono_abs_tac)]),
    )
    let t232 = apply_monotac(tacs_1)
    let mono_step_tac : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
      (
        @list.List[@kernel.Term],
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
      ),
      @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
      (
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
        @list.List[@kernel.Thm],
      ) -> @kernel.Thm raise,
    ) raise = @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t232)
    let t233 = @simp.asm_rewrite_tac(@list.List([]))
    @tactics.then_tac(@tactics.repeat_tac(mono_step_tac), t233)(gl)
  })
}

///|
let mono_tac_c : @lib.Cell[(@tactics.Goal) -> @tactics.Goalstate raise] = @lib.Cell::new(
  "MONO_TAC",
)

///|
/// `MONO_TAC`
pub fn mono_tac(x : @tactics.Goal) -> @tactics.Goalstate raise {
  mono_tac_c.get()(x)
}

///|
fn[TA] backchain_tac_l(
  x203 : @kernel.Thm,
) -> (((TA, @kernel.Term)) -> (
  (@list.List[@kernel.Term], @drule.Instantiation),
  @list.List[(TA, @kernel.Term)],
  (@drule.Instantiation) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise,
) raise) raise {
  let th = x203
  let match_fn : (@kernel.Term) -> @kernel.Thm raise = @drule.part_match(
    fn(x206 : @kernel.Term) -> @kernel.Term raise {
      (fn(x205 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise { x205.1 })(
        @basics.dest_imp(x206),
      )
    },
    th,
  )
  fn(
    x207 : (TA, @kernel.Term),
  ) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(TA, @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise,
  ) raise {
    let (asl, w) = x207
    let th1 = match_fn(w)
    let (ant, con) = @basics.dest_imp(@kernel.concl(th1))
    (
      @tactics.null_meta,
      @list.List([(asl, ant)]),
      fn(
        x208 : (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
      ) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        let i = x208
        fn(x209 : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
          match x209 {
            More(t, tail=Empty) =>
              @drule.match_mp(@drule.instantiate_rule(i, th1))(t)
            _ => raise @lib.MatchFailure("tscript.ml:262")
          }
        }
      },
    )
  }
}

///|
/// prove_monotonicity_hyps
fn step_7() -> Unit raise {
  let t238 = @tactics.repeat_tac(@tactics.conj_tac)
  let t237 = @tactics.disch_then(
    @tactics.repeat_tcl(@tactics.conjuncts_then)(fn(
      x234 : @kernel.Thm,
    ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
      (
        @list.List[@kernel.Term],
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
      ),
      @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
      (
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
        @list.List[@kernel.Thm],
      ) -> @kernel.Thm raise,
    ) raise) raise {
      let s235 = @tactics.assume_tac(x234)
      fn(
        x236 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
      ) -> (
        (
          @list.List[@kernel.Term],
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
        ),
        @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
        (
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
          @list.List[@kernel.Thm],
        ) -> @kernel.Thm raise,
      ) raise {
        s235(x236)
      }
    }),
  )
  let tac : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t237),
      t238,
    ),
    mono_tac,
  )
  let prove_mth : (@kernel.Term) -> @kernel.Thm raise = fn(
    x239 : @kernel.Term,
  ) -> @kernel.Thm raise {
    let t = x239
    @tactics.prove(t, tac)
  }
  prove_monotonicity_hyps_c.set(fn(x240 : @kernel.Thm) -> @kernel.Thm raise {
    let th = x240
    let mths = @lib.mapfilter(
      prove_mth,
      @lib.filter(
        fn(x243 : @kernel.Term) -> Bool raise {
          (fn(x241 : Bool) -> Bool raise { !x241 })(
            (fn(x242 : @kernel.Term) -> Bool raise { @basics.is_eq(x242) })(
              x243,
            ),
          )
        },
        @kernel.hyp(th),
      ),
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
fn step_8() -> Unit raise {
  the_inductive_definitions_c.set(Ref::{ val: @list.List([]), })
}

///|
let the_inductive_definitions_c : @lib.Cell[
  Ref[@list.List[(@kernel.Thm, @kernel.Thm, @kernel.Thm)]],
] = @lib.Cell::new("the_inductive_definitions")

///|
/// `the_inductive_definitions`
pub fn the_inductive_definitions() -> Ref[
  @list.List[(@kernel.Thm, @kernel.Thm, @kernel.Thm)],
] {
  the_inductive_definitions_c.get()
}

///|
let prove_inductive_relations_exist_c : @lib.Cell[
  (@kernel.Term) -> @kernel.Thm raise,
] = @lib.Cell::new("prove_inductive_relations_exist")

///|
/// `prove_inductive_relations_exist`
pub fn prove_inductive_relations_exist(x : @kernel.Term) -> @kernel.Thm raise {
  prove_inductive_relations_exist_c.get()(x)
}

///|
let new_inductive_definition_c : @lib.Cell[
  (@kernel.Term) -> (@kernel.Thm, @kernel.Thm, @kernel.Thm) raise,
] = @lib.Cell::new("new_inductive_definition")

///|
/// `new_inductive_definition`
pub fn new_inductive_definition(
  x : @kernel.Term,
) -> (@kernel.Thm, @kernel.Thm, @kernel.Thm) raise {
  new_inductive_definition_c.get()(x)
}

///|
/// prove_inductive_relations_exist, new_inductive_definition
fn step_9() -> Unit raise {
  fn pare_comb(
    x244 : @list.List[@kernel.Term],
    x245 : @kernel.Term,
  ) -> @kernel.Term raise {
    let qvs = x244
    let tm = x245
    if @lib.intersect(@kernel.frees(tm), qvs) == @list.List([]) &&
      @lib.forall(
        fn(x246 : @kernel.Term) -> Bool raise { @kernel.is_var(x246) },
        @basics.strip_comb(tm).1,
      ) {
      tm
    } else {
      pare_comb(qvs, @kernel.rator(tm))
    }
  }
  let generalize_schematic_variables : (Bool) -> ((@list.List[@kernel.Term]) -> ((
    @kernel.Thm,
  ) -> @kernel.Thm raise) raise) raise = fn(
    x247 : Bool,
  ) -> ((@list.List[@kernel.Term]) -> ((@kernel.Thm) -> @kernel.Thm raise) raise) raise {
    let gflag = x247
    fn(
      x248 : @list.List[@kernel.Term],
    ) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
      let vs = x248
      let generalize_def : (@kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = fn(
        x250 : @kernel.Term,
      ) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
        let tm_1 = x250
        fn(x251 : @kernel.Thm) -> @kernel.Thm raise {
          let th = x251
          let (l, r) = @kernel.dest_eq(tm_1)
          let (lname, lty) = @kernel.dest_var(l)
          let l_p = @kernel.mk_var(
            lname,
            @lib.itlist(
              fn(
                x255 : @kernel.Term,
                x256 : @kernel.HolType,
              ) -> @kernel.HolType raise {
                (fn(
                  x252 : @kernel.HolType,
                ) -> ((@kernel.HolType) -> @kernel.HolType raise) raise {
                  fn(x253 : @kernel.HolType) -> @kernel.HolType raise {
                    @basics.mk_fun_ty(x252, x253)
                  }
                })(
                  (fn(x254 : @kernel.Term) -> @kernel.HolType raise {
                    @kernel.type_of(x254)
                  })(x255),
                )(x256)
              },
              vs,
              lty,
            ),
          )
          let r_p = @basics.list_mk_abs(vs, r)
          let tm_p = @basics.mk_eq(l_p, r_p)
          let t257 = @kernel.assume_rule(tm_p)
          let th0 = right_betas(vs)(t257)
          let t258 = @bool.disch(tm_1, th)
          let th1 = @kernel.inst_rule(
            @list.List([(@equal.lhs(@kernel.concl(th0)), l)]),
            t258,
          )
          @bool.mp(th1, th0)
        }
      }
      fn(x259 : @kernel.Thm) -> @kernel.Thm raise {
        let th_1 = x259
        let (defs, others) = @lib.partition(
          fn(x260 : @kernel.Term) -> Bool raise { @basics.is_eq(x260) },
          @kernel.hyp(th_1),
        )
        let th1_1 = @lib.itlist(
          fn(x261 : @kernel.Term, x262 : @kernel.Thm) -> @kernel.Thm raise {
            let s263 = generalize_def(x261)
            s263(x262)
          },
          defs,
          th_1,
        )
        if gflag {
          let others_p = @lib.map(
            fn(x264 : @kernel.Term) -> @kernel.Thm raise {
              let t = x264
              let fvs = @kernel.frees(t)
              @bool.specl(
                fvs,
                @kernel.assume_rule(@bool.list_mk_forall(fvs, t)),
              )
            },
            others,
          )
          @bool.genl(vs, @lib.itlist(@bool.prove_hyp, others_p, th1_1))
        } else {
          th1_1
        }
      }
    }
  }
  let derive_existence : (@kernel.Thm) -> @kernel.Thm raise = fn(
    x265 : @kernel.Thm,
  ) -> @kernel.Thm raise {
    let th_2 = x265
    let defs_1 = @lib.filter(
      fn(x266 : @kernel.Term) -> Bool raise { @basics.is_eq(x266) },
      @kernel.hyp(th_2),
    )
    @lib.itlist(
      fn(x267 : @kernel.Term, x268 : @kernel.Thm) -> @kernel.Thm raise {
        let s269 = exists_equation(x267)
        s269(x268)
      },
      defs_1,
      th_2,
    )
  }
  let make_definitions : (@kernel.Thm) -> @kernel.Thm raise = fn(
    x270 : @kernel.Thm,
  ) -> @kernel.Thm raise {
    let th_3 = x270
    let defs_2 = @lib.filter(
      fn(x271 : @kernel.Term) -> Bool raise { @basics.is_eq(x271) },
      @kernel.hyp(th_3),
    )
    let dths = @lib.map(@drule.new_definition, defs_2)
    let t274 = @lib.map(@equal.lhs, defs_2)
    let insts = @lib.zip(
      @lib.map(
        fn(x273 : @kernel.Thm) -> @kernel.Term raise {
          @equal.lhs(
            (fn(x272 : @kernel.Thm) -> @kernel.Term raise {
              @kernel.concl(x272)
            })(x273),
          )
        },
        dths,
      ),
      t274,
    )
    @lib.rev_itlist(
      fn(x277 : @kernel.Thm, x278 : @kernel.Thm) -> @kernel.Thm raise {
        (fn(x275 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
          fn(x276 : @kernel.Thm) -> @kernel.Thm raise { @bool.mp(x275, x276) }
        })(x278)(x277)
      },
      dths,
      @kernel.inst_rule(insts, @lib.itlist(@bool.disch, defs_2, th_3)),
    )
  }
  let unschematize_clauses : (@list.List[@kernel.Term]) -> (
    @list.List[@kernel.Term],
    @list.List[@kernel.Term],
  ) raise = fn(
    x279 : @list.List[@kernel.Term],
  ) -> (@list.List[@kernel.Term], @list.List[@kernel.Term]) raise {
    let clauses = x279
    let schem = @lib.map(
      fn(x280 : @kernel.Term) -> @kernel.Term raise {
        let cls = x280
        let (avs, bod) = @basics.strip_forall(cls)
        pare_comb(
          avs,
          @basics.dest_imp(bod).1 catch {
            Failure(_) => bod
            e => raise e
          },
        )
      },
      clauses,
    )
    let schems = @lib.setify(schem)
    if @kernel.is_var(@lib.hd(schem)) {
      (clauses, @list.List([]))
    } else if !(Int::to_int64(
        @lib.length(
          @lib.setify(
            @lib.map(
              fn(x283 : @kernel.Term) -> @list.List[@kernel.Term] raise {
                (fn(
                  x281 : (@kernel.Term, @list.List[@kernel.Term]),
                ) -> @list.List[@kernel.Term] raise {
                  x281.1
                })(
                  (fn(
                    x282 : @kernel.Term,
                  ) -> (@kernel.Term, @list.List[@kernel.Term]) raise {
                    @basics.strip_comb(x282)
                  })(x283),
                )
              },
              schems,
            ),
          ),
        ),
      ) ==
      1L) {
      raise Failure("Schematic variables not used consistently")
    } else {
      let avoids = @basics.variables(@bool.list_mk_conj(clauses))
      let hack_fn : (@kernel.Term) -> @kernel.Term raise = fn(
        x284 : @kernel.Term,
      ) -> @kernel.Term raise {
        let tm_2 = x284
        let t285 = @kernel.type_of(tm_2)
        @kernel.mk_var(
          @kernel.dest_var(@lib.repeat(@kernel.rator, tm_2)).0,
          t285,
        )
      }
      let grels = @basics.variants(avoids, @lib.map(hack_fn, schems))
      let crels = @lib.zip(grels, schems)
      let clauses_p = @lib.map(
        (x286 : @kernel.Term) => @basics.subst(crels, x286),
        clauses,
      )
      (clauses_p, @basics.strip_comb(@lib.hd(schems)).1)
    }
  }
  let find_redefinition : (@kernel.Term) -> ((
    (@kernel.Thm, @kernel.Thm, @kernel.Thm),
  ) -> ((@kernel.Thm, @kernel.Thm, @kernel.Thm), @kernel.Thm) raise) raise = fn(
    x287 : @kernel.Term,
  ) -> (((@kernel.Thm, @kernel.Thm, @kernel.Thm)) -> (
    (@kernel.Thm, @kernel.Thm, @kernel.Thm),
    @kernel.Thm,
  ) raise) raise {
    let tm_3 = x287
    fn(
      x288 : (@kernel.Thm, @kernel.Thm, @kernel.Thm),
    ) -> ((@kernel.Thm, @kernel.Thm, @kernel.Thm), @kernel.Thm) raise {
      let (rth, ith, cth) as trip = x288
      (
        trip,
        @drule.part_match(
          fn(x289 : @kernel.Term) -> @kernel.Term raise { x289 },
          rth,
        )(tm_3),
      )
    }
  }
  let prove_inductive_properties : (@kernel.Term) -> (
    @list.List[@kernel.Term],
    @kernel.Thm,
  ) raise = fn(
    x290 : @kernel.Term,
  ) -> (@list.List[@kernel.Term], @kernel.Thm) raise {
    let tm_4 = x290
    let clauses_1 = @basics.conjuncts(tm_4)
    let (clauses_p_1, fvs_1) = unschematize_clauses(clauses_1)
    let th_4 = derive_nonschematic_inductive_relations(
      @bool.list_mk_conj(clauses_p_1),
    )
    (fvs_1, prove_monotonicity_hyps(th_4))
  }
  let prove_inductive_relations_exist : (@kernel.Term) -> @kernel.Thm raise = fn(
    x291 : @kernel.Term,
  ) -> @kernel.Thm raise {
    let tm_5 = x291
    let (fvs_2, th1_2) = prove_inductive_properties(tm_5)
    let th2 = generalize_schematic_variables(true)(fvs_2)(th1_2)
    derive_existence(th2)
  }
  let new_inductive_definition : (@kernel.Term) -> (
    @kernel.Thm,
    @kernel.Thm,
    @kernel.Thm,
  ) raise = fn(
    x292 : @kernel.Term,
  ) -> (@kernel.Thm, @kernel.Thm, @kernel.Thm) raise {
    let tm_6 = x292
    try {
      let tm_p_1 = @basics.strip_forall(tm_6).1
      let t293 = the_inductive_definitions().val
      let (th_5, _) = @lib.tryfind(find_redefinition(tm_p_1), t293)
      @lib.warn(true, "Benign redefinition of inductive predicate")
      th_5
    } catch {
      Failure(_) => {
        let (fvs_3, th1_3) = prove_inductive_properties(tm_6)
        let th2_1 = generalize_schematic_variables(true)(fvs_3)(th1_3)
        let th3 = make_definitions(th2_1)
        let avs_1 = @basics.strip_forall(@kernel.concl(th3)).0
        let (r_1, ic) = @bool.conj_pair(@bool.specl(avs_1, th3))
        let (i, c) = @bool.conj_pair(ic)
        let t294 = @bool.genl(avs_1, c)
        let t295 = @bool.genl(avs_1, i)
        let thtr = (@bool.genl(avs_1, r_1), t295, t294)
        {
          the_inductive_definitions().val = the_inductive_definitions().val.prepend(
            thtr,
          )
          ()
        }
        thtr
      }
      e => raise e
    }
  }
  let (prove_inductive_relations_exist_1, new_inductive_definition_1) = (
    prove_inductive_relations_exist, new_inductive_definition,
  )
  prove_inductive_relations_exist_c.set(prove_inductive_relations_exist_1)
  new_inductive_definition_c.set(new_inductive_definition_1)
}

///|
/// derive_strong_induction
fn step_10() -> Unit raise {
  let dest_ibod : (@kernel.Term) -> (Int64, (@kernel.Term, @kernel.Term)) raise = fn(
    x296 : @kernel.Term,
  ) -> (Int64, (@kernel.Term, @kernel.Term)) raise {
    let tm = x296
    let (avs, ibod) = @basics.strip_forall(tm)
    let n = Int::to_int64(@lib.length(avs))
    let t297 = @lib.int64_to_int(n)
    let prator : (@kernel.Term) -> @kernel.Term raise = (x298 : @kernel.Term) => {
      @lib.funpow(t297, @kernel.rator, x298)
    }
    let (ant, con) = @basics.dest_imp(ibod)
    let t299 = prator(con)
    (n, (prator(ant), t299))
  }
  fn prove_triv(x300 : @kernel.Term) -> @kernel.Thm raise {
    let tm_1 = x300
    if @basics.is_conj(tm_1) {
      let t301 = prove_triv(@kernel.rand(tm_1))
      @bool.conj(prove_triv(@equal.lhand(tm_1)), t301)
    } else {
      let (avs_1, bod) = @basics.strip_forall(tm_1)
      let (a, c) = @basics.dest_imp(bod)
      let ths = @bool.conjuncts_rule(@kernel.assume_rule(a))
      let th = @lib.find(
        fn(x305 : @kernel.Thm) -> Bool raise {
          (fn(x303 : @kernel.Term) -> Bool raise {
            ((x302 : @kernel.Term) => @basics.aconv(c, x302))(x303)
          })(
            (fn(x304 : @kernel.Thm) -> @kernel.Term raise {
              @kernel.concl(x304)
            })(x305),
          )
        },
        ths,
      )
      @bool.genl(avs_1, @bool.disch(a, th))
    }
  }
  fn weaken_triv(x306 : @kernel.Thm) -> @kernel.Thm raise {
    let th_1 = x306
    if @basics.is_conj(@kernel.concl(th_1)) {
      let t307 = weaken_triv(@bool.conjunct2(th_1))
      @bool.conj(weaken_triv(@bool.conjunct1(th_1)), t307)
    } else {
      let (avs_2, bod_1) = @basics.strip_forall(@kernel.concl(th_1))
      let th1 = @bool.specl(avs_2, th_1)
      let a_1 = @basics.dest_imp(@kernel.concl(th1)).0
      @bool.genl(avs_2, @bool.disch(a_1, @bool.conjunct2(@bool.undisch(th1))))
    }
  }
  let match_imps : (@kernel.Thm) -> @kernel.Thm raise = @drule.match_mp(
    @theorems.mono_and(),
  )
  derive_strong_induction_c.set(fn(
    x308 : (@kernel.Thm, @kernel.Thm),
  ) -> @kernel.Thm raise {
    let (rth, ith) = x308
    let (ovs, ibod_1) = @basics.strip_forall(@kernel.concl(ith))
    let (iant, icon) = @basics.dest_imp(ibod_1)
    let (ns, prrs) = @lib.unzip(@lib.map(dest_ibod, @basics.conjuncts(icon)))
    let (rs, ps) = @lib.unzip(prrs)
    let gs = @basics.variants(@basics.variables(ibod_1), ps)
    let t309 = Int::to_int64(@lib.length(ns))
    let (svs, tvs) = @lib.chop_list(
      @lib.int64_to_int((Int::to_int64(@lib.length(ovs)) - t309)),
      ovs,
    )
    let sth = @bool.specl(svs, rth)
    let jth = @bool.specl(svs, ith)
    let gimps = @basics.subst(@lib.zip(gs, rs), icon)
    let prs = @lib.map2(
      fn(
        x310 : Int64,
        x311 : (@kernel.Term, @kernel.Term),
      ) -> @kernel.Term raise {
        let n_1 = x310
        let (r, p) = x311
        let t312 = @kernel.type_of(r)
        let (tys, ty) = @lib.nsplit(
          @basics.dest_fun_ty,
          @lib.range(1L, n_1),
          t312,
        )
        let gvs = @lib.map(
          fn(x313 : @kernel.HolType) -> @kernel.Term raise {
            @basics.genvar(x313)
          },
          tys,
        )
        let t314 = @basics.list_mk_comb(p, gvs)
        @basics.list_mk_abs(
          gvs,
          @bool.mk_conj(@basics.list_mk_comb(r, gvs), t314),
        )
      },
      ns,
      prrs,
    )
    let modify_rule : (@kernel.Thm) -> ((@kernel.Term) -> @kernel.Thm raise) raise = fn(
      x315 : @kernel.Thm,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let rcl = x315
      fn(x316 : @kernel.Term) -> @kernel.Thm raise {
        let itm = x316
        let (avs_3, bod_2) = @basics.strip_forall(itm)
        if @basics.is_imp(bod_2) {
          let (a_2, c_1) = @basics.dest_imp(bod_2)
          let mgoal = @bool.mk_imp(
            gimps,
            @bool.mk_imp(@kernel.vsubst(@lib.zip(gs, ps), a_2), a_2),
          )
          let mth = @kernel.assume_rule(
            @bool.list_mk_forall(gs.concat(ps.concat(avs_3)), mgoal),
          )
          let ith_r = @equal.beta_rule(
            @bool.specl(prs.concat(rs.concat(avs_3)), mth),
          )
          let jth_r = @bool.mp(
            ith_r,
            prove_triv(@equal.lhand(@kernel.concl(ith_r))),
          )
          let t = @equal.lhand(@kernel.concl(jth_r))
          let kth_r = @bool.undisch(jth_r)
          let ntm = @bool.list_mk_forall(avs_3, @bool.mk_imp(t, c_1))
          let lth_r = @bool.mp(@bool.specl(avs_3, rcl), kth_r)
          let lth_p = @bool.undisch(
            @bool.specl(avs_3, @kernel.assume_rule(ntm)),
          )
          @bool.disch(
            ntm,
            @bool.genl(avs_3, @bool.disch(t, @bool.conj(lth_r, lth_p))),
          )
        } else {
          let t317 = @bool.specl(avs_3, @kernel.assume_rule(itm))
          @bool.disch(
            itm,
            @bool.genl(avs_3, @bool.conj(@bool.specl(avs_3, rcl), t317)),
          )
        }
      }
    }
    let t321 = @basics.conjuncts(iant)
    let mimps = @lib.map2(
      fn(x318 : @kernel.Thm, x319 : @kernel.Term) -> @kernel.Thm raise {
        let s320 = modify_rule(x318)
        s320(x319)
      },
      @bool.conjuncts_rule(sth),
      t321,
    )
    let th1_1 = @lib.end_itlist(
      fn(x322 : @kernel.Thm, x323 : @kernel.Thm) -> @kernel.Thm raise {
        let th_2 = x322
        let th_p = x323
        match_imps(@bool.conj(th_2, th_p))
      },
      mimps,
    )
    let th2 = @equal.beta_rule(@bool.specl(prs, jth))
    let th3 = @bool.imp_trans(th1_1, th2)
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
  step_1()
  step_2()
  step_3()
  step_4()
  step_5()
  step_6()
  step_7()
  step_8()
  step_9()
  step_10()
}

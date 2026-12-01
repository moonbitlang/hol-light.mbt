// Translated from upstream Examples/holby.ml; edit this file directly.

///|
/// `matching_enter`
pub fn[TA] matching_enter(x1 : @kernel.Term, x2 : TA, x3 : @nets.Net[((@kernel.Term) -> Bool raise, TA)]) -> @nets.Net[((@kernel.Term) -> Bool raise, TA)] raise {
  let tm = x1
  let y = x2
  let net = x3
  @nets.enter_fn(@list.List([]), tm, (fn(x4 : @kernel.Term) -> Bool raise {
    let tm_p = x4
    @lib.can((x5 : @kernel.Term) => @drule.term_match(@list.List([]), tm, x5), tm_p)
  }, y), net)
}

///|
/// `unconditional_enter`
pub fn[TA, TB] unconditional_enter(x6 : (@kernel.Term, TB), x7 : @nets.Net[((TA) -> Bool raise, TB)]) -> @nets.Net[((TA) -> Bool raise, TB)] raise {
  let (tm, y) = x6
  let net = x7
  @nets.enter_fn(@list.List([]), tm, (fn(x8 : TA) -> Bool raise {
    let _ = x8
    true
  }, y), net)
}

///|
/// `conditional_enter`
pub fn[TA] conditional_enter(x9 : (@kernel.Term, TA), x10 : @nets.Net[TA]) -> @nets.Net[TA] raise {
  let (tm, condy) = x9
  let net = x10
  @nets.enter_fn(@list.List([]), tm, condy, net)
}

///|
/// `careful_lookup`
pub fn[TA] careful_lookup(x11 : @kernel.Term, x12 : @nets.Net[((@kernel.Term) -> Bool raise, TA)]) -> @list.List[TA] raise {
  let tm = x11
  let net = x12
  @lib.map(fn(x13 : ((@kernel.Term) -> Bool raise, TA)) -> TA raise {
    x13.1
  }, @lib.filter(fn(x14 : ((@kernel.Term) -> Bool raise, TA)) -> Bool raise {
    let (c, _) = x14
    c(tm)
  }, @nets.lookup(tm, net)))
}

///|
/// SPLIT_THEN
fn step_1() -> Unit raise {
  let action_disj : (@kernel.Thm) -> (((@list.List[@kernel.Thm]) -> @kernel.Thm raise) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise = fn(x25 : @kernel.Thm) -> (((@list.List[@kernel.Thm]) -> @kernel.Thm raise) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_3 = x25
    fn(x26 : (@list.List[@kernel.Thm]) -> @kernel.Thm raise) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      let f_3 = x26
      fn(x27 : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
        let oths_3 = x27
        let th1 = f_3(oths_3.prepend(@kernel.assume_rule(@equal.lhand(@kernel.concl(th_3)))))
        let th2 = f_3(oths_3.prepend(@kernel.assume_rule(@kernel.rand(@kernel.concl(th_3)))))
        @bool.disj_cases(th_3, th1, th2)
      }
    }
  }
  let (tm_1, act) = action_taut_l(@term_syntax.parse_term("!((p : Bool) == (q : Bool)) == (p && !q || !p && q)"))
  let cond : (@kernel.Term) -> Bool raise = fn(x60 : @kernel.Term) -> Bool raise {
    let tm_2 = x60
    (@kernel.type_of(@kernel.rand(@kernel.rand(tm_2))) == @kernel.bool_ty)
  }
  let (tm_3, act_1) = action_taut_l(@term_syntax.parse_term("((p : Bool) == (q : Bool)) == (p && q || !p && !q)"))
  let cond_1 : (@kernel.Term) -> Bool raise = fn(x61 : @kernel.Term) -> Bool raise {
    let tm_4 = x61
    (@kernel.type_of(@kernel.rand(tm_4)) == @kernel.bool_ty)
  }
  let t62 = conditional_enter((tm_1, (cond, act)), conditional_enter((tm_3, (cond_1, act_1)), @nets.empty_net()))
  let t42 = action_taut_l(@term_syntax.parse_term("(true || (p : Bool)) == true"))
  let t43 = action_taut_l(@term_syntax.parse_term("((p : Bool) || true) == true"))
  let t44 = action_taut_l(@term_syntax.parse_term("(false || (p : Bool)) == p"))
  let t45 = action_taut_l(@term_syntax.parse_term("((p : Bool) || false) == p"))
  let t46 = action_taut_l(@term_syntax.parse_term("(true && (p : Bool)) == p"))
  let t47 = action_taut_l(@term_syntax.parse_term("((p : Bool) && true) == p"))
  let t48 = action_taut_l(@term_syntax.parse_term("(false && (p : Bool)) == false"))
  let t49 = action_taut_l(@term_syntax.parse_term("((p : Bool) && false) == false"))
  let t50 = action_taut_l(@term_syntax.parse_term("!((p : Bool) → (q : Bool)) == (p && !q)"))
  let t51 = action_taut_l(@term_syntax.parse_term("!((p : Bool) || (q : Bool)) == (!p && !q)"))
  let t52 = action_taut_l(@term_syntax.parse_term("!((p : Bool) && (q : Bool)) == (!p || !q)"))
  let t53 = action_taut_l(@term_syntax.parse_term("!!(p : Bool) == p"))
  let t54 = action_taut_l(@term_syntax.parse_term("!true == false"))
  let t55 = action_taut_l(@term_syntax.parse_term("!false == true"))
  let t56 = action_taut_l(@term_syntax.parse_term("((p : Bool) → (q : Bool)) == (!p || q)"))
  let t57 = (@term_syntax.parse_term("(p : Bool) || (q : Bool)"), action_disj)
  let t58 = (@term_syntax.parse_term("(p : Bool) && (q : Bool)"), fn(x39 : @kernel.Thm) -> (((@list.List[@kernel.Thm]) -> @kernel.Thm raise) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    fn(x40 : (@list.List[@kernel.Thm]) -> @kernel.Thm raise) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      fn(x41 : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
        action_conj_l(x39, x40, x41)
      }
    }
  })
  let t59 = (@term_syntax.parse_term("true"), fn(x36 : @kernel.Thm) -> (((@list.List[@kernel.Thm]) -> @kernel.Thm raise) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    fn(x37 : (@list.List[@kernel.Thm]) -> @kernel.Thm raise) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      fn(x38 : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
        action_true_l(x36, x37, x38)
      }
    }
  })
  let enet = @lib.itlist(unconditional_enter, @list.List([(@term_syntax.parse_term("false"), fn(x33 : @kernel.Thm) -> (((@list.List[@kernel.Thm]) -> @kernel.Thm raise) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    fn(x34 : (@list.List[@kernel.Thm]) -> @kernel.Thm raise) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      fn(x35 : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
        action_false_l(x33, x34, x35)
      }
    }
  }), t59, t58, t57, t56, t55, t54, t53, t52, t51, t50, t49, t48, t47, t46, t45, t44, t43, t42]), t62)
  split_then_c.set(fn(x63 : (@list.List[@kernel.Thm]) -> @kernel.Thm raise) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    let prover = x63
    fn splitthen(x65 : @list.List[@kernel.Thm], x66 : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
      let splat = x65
      let tosplit = x66
      match tosplit {
        Empty => prover(@lib.rev(splat))
        More(th_6, tail=oths_5) => {
          let funs = careful_lookup(@kernel.concl(th_6), enet)
          if @list.List::is_empty(funs) {
            splitthen(splat.prepend(th_6), oths_5)
          } else {
            @lib.hd(funs)(th_6)((x67 : @list.List[@kernel.Thm]) => splitthen(splat, x67))(oths_5)
          }
        }
      }
    }
    (x68 : @list.List[@kernel.Thm]) => splitthen(@list.List([]), x68)
  })
}

///|
let split_then_c : @lib.Cell[((@list.List[@kernel.Thm]) -> @kernel.Thm raise) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise] = @lib.Cell::new("SPLIT_THEN")

///|
/// `SPLIT_THEN`
pub fn split_then(x : (@list.List[@kernel.Thm]) -> @kernel.Thm raise) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
  (split_then_c.get())(x)
}

///|
fn[TA, TB, TC] action_false_l(x15 : TA, x16 : TC, x17 : TB) -> TA raise {
  let th = x15
  let _ = x16
  let _ = x17
  th
}

///|
fn[TD, TE, TF] action_true_l(x18 : TF, x19 : (TE) -> TD raise, x20 : TE) -> TD raise {
  let _ = x18
  let f_1 = x19
  let oths_1 = x20
  f_1(oths_1)
}

///|
fn[TG] action_conj_l(x21 : @kernel.Thm, x22 : (@list.List[@kernel.Thm]) -> TG raise, x23 : @list.List[@kernel.Thm]) -> TG raise {
  let th_2 = x21
  let f_2 = x22
  let oths_2 = x23
  let t24 = oths_2.prepend(@bool.conjunct2(th_2))
  f_2(t24.prepend(@bool.conjunct1(th_2)))
}

///|
fn[TH] action_taut_l(x28 : @kernel.Term) -> ((@kernel.Term, (@kernel.Thm) -> (((@list.List[@kernel.Thm]) -> TH raise) -> ((@list.List[@kernel.Thm]) -> TH raise) raise) raise)) raise {
  let tm = x28
  let pfun : (@kernel.Term) -> @kernel.Thm raise = @drule.part_match(@equal.lhs, @class.taut(tm))
  let prule : (@kernel.Thm) -> @kernel.Thm raise = fn(x29 : @kernel.Thm) -> @kernel.Thm raise {
    let th_4 = x29
    @kernel.eq_mp(pfun(@kernel.concl(th_4)), th_4)
  }
  (@equal.lhand(tm), fn(x30 : @kernel.Thm) -> (((@list.List[@kernel.Thm]) -> TH raise) -> ((@list.List[@kernel.Thm]) -> TH raise) raise) raise {
    let th_5 = x30
    fn(x31 : (@list.List[@kernel.Thm]) -> TH raise) -> ((@list.List[@kernel.Thm]) -> TH raise) raise {
      let f_4 = x31
      fn(x32 : @list.List[@kernel.Thm]) -> TH raise {
        let oths_4 = x32
        f_4(oths_4.prepend(prule(th_5)))
      }
    }
  })
}

///|
/// SPLIT_FOL_THEN
fn step_2() -> Unit raise {
  let action_exists : (@kernel.Thm) -> (((@list.List[@kernel.Thm]) -> @kernel.Thm raise) -> ((@list.List[@kernel.Thm]) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) raise = fn(x86 : @kernel.Thm) -> (((@list.List[@kernel.Thm]) -> @kernel.Thm raise) -> ((@list.List[@kernel.Thm]) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) raise {
    let th_4 = x86
    fn(x87 : (@list.List[@kernel.Thm]) -> @kernel.Thm raise) -> ((@list.List[@kernel.Thm]) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let f_4 = x87
      fn(x88 : @list.List[@kernel.Thm]) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        let splat_4 = x88
        fn(x89 : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
          let oths_4 = x89
          let (v, bod) = @basics.dest_exists(@kernel.concl(th_4))
          let vars = @lib.itlist(fn(x93 : @kernel.Thm, x94 : @list.List[@kernel.Term]) -> @list.List[@kernel.Term] raise {
            (fn(x90 : @list.List[@kernel.Term]) -> ((@list.List[@kernel.Term]) -> @list.List[@kernel.Term] raise) raise {
              fn(x91 : @list.List[@kernel.Term]) -> @list.List[@kernel.Term] raise {
                @lib.union(x90, x91)
              }
            })((fn(x92 : @kernel.Thm) -> @list.List[@kernel.Term] raise {
              @basics.thm_frees(x92)
            })(x93))(x94)
          }, oths_4.concat(splat_4), @basics.thm_frees(th_4))
          let v_p = @kernel.variant(vars, v)
          let th_p = @kernel.assume_rule(@basics.subst(@list.List([(v_p, v)]), bod))
          @bool.choose_rule(v_p, th_4, f_4(oths_4.prepend(th_p)))
        }
      }
    }
  }
  let t123 = action_fol_l(@term_syntax.parse_term("(∀ x : _, (P : (_) -> Bool)(x) && (Q : (_) -> Bool)(x)) == ((∀ x : _, P(x)) && (∀ x : _, Q(x)))"))
  let t124 = action_fol_l(@term_syntax.parse_term("!(∀ x : _, (P : (_) -> Bool)(x)) == (∃ x : _, !P(x))"))
  let t125 = action_taut_l_1(@term_syntax.parse_term("!((p : Bool) || (q : Bool)) == (!p && !q)"))
  let t126 = action_taut_l_1(@term_syntax.parse_term("!((p : Bool) && (q : Bool)) == (!p || !q)"))
  let t127 = action_taut_l_1(@term_syntax.parse_term("!!(p : Bool) == p"))
  let t128 = (@term_syntax.parse_term("∃ x : _, (P : (_) -> Bool)(x)"), action_exists)
  let t129 = (@term_syntax.parse_term("(p : Bool) || (q : Bool)"), fn(x119 : @kernel.Thm) -> (((@list.List[@kernel.Thm]) -> @kernel.Thm raise) -> ((@list.List[@kernel.Thm]) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) raise {
    fn(x120 : (@list.List[@kernel.Thm]) -> @kernel.Thm raise) -> ((@list.List[@kernel.Thm]) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      fn(x121 : @list.List[@kernel.Thm]) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        fn(x122 : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
          action_disj_l(x119, x120, x121, x122)
        }
      }
    }
  })
  let t130 = (@term_syntax.parse_term("(p : Bool) && (q : Bool)"), fn(x115 : @kernel.Thm) -> (((@list.List[@kernel.Thm]) -> @kernel.Thm raise) -> ((@list.List[@kernel.Thm]) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) raise {
    fn(x116 : (@list.List[@kernel.Thm]) -> @kernel.Thm raise) -> ((@list.List[@kernel.Thm]) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      fn(x117 : @list.List[@kernel.Thm]) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        fn(x118 : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
          action_conj_l_1(x115, x116, x117, x118)
        }
      }
    }
  })
  let t131 = (@term_syntax.parse_term("true"), fn(x111 : @kernel.Thm) -> (((@list.List[@kernel.Thm]) -> @kernel.Thm raise) -> ((@list.List[@kernel.Thm]) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) raise {
    fn(x112 : (@list.List[@kernel.Thm]) -> @kernel.Thm raise) -> ((@list.List[@kernel.Thm]) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      fn(x113 : @list.List[@kernel.Thm]) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        fn(x114 : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
          action_true_l_1(x111, x112, x113, x114)
        }
      }
    }
  })
  let enet = @lib.itlist(unconditional_enter, @list.List([(@term_syntax.parse_term("false"), fn(x107 : @kernel.Thm) -> (((@list.List[@kernel.Thm]) -> @kernel.Thm raise) -> ((@list.List[@kernel.Thm]) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) raise {
    fn(x108 : (@list.List[@kernel.Thm]) -> @kernel.Thm raise) -> ((@list.List[@kernel.Thm]) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      fn(x109 : @list.List[@kernel.Thm]) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        fn(x110 : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
          action_false_l_1(x107, x108, x109, x110)
        }
      }
    }
  }), t131, t130, t129, t128, t127, t126, t125, t124, t123]), @nets.empty_net())
  split_fol_then_c.set(fn(x132 : (@list.List[@kernel.Thm]) -> @kernel.Thm raise) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    let prover = x132
    fn splitthen(x134 : @list.List[@kernel.Thm], x135 : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
      let splat_7 = x134
      let tosplit = x135
      match tosplit {
        Empty => prover(@lib.rev(splat_7))
        More(th_9, tail=oths_7) => {
          let funs = careful_lookup(@kernel.concl(th_9), enet)
          if @list.List::is_empty(funs) {
            splitthen(splat_7.prepend(th_9), oths_7)
          } else {
            @lib.hd(funs)(th_9)((x136 : @list.List[@kernel.Thm]) => splitthen(splat_7, x136))(splat_7)(oths_7)
          }
        }
      }
    }
    (x137 : @list.List[@kernel.Thm]) => splitthen(@list.List([]), x137)
  })
}

///|
let split_fol_then_c : @lib.Cell[((@list.List[@kernel.Thm]) -> @kernel.Thm raise) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise] = @lib.Cell::new("SPLIT_FOL_THEN")

///|
/// `SPLIT_FOL_THEN`
pub fn split_fol_then(x : (@list.List[@kernel.Thm]) -> @kernel.Thm raise) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
  (split_fol_then_c.get())(x)
}

///|
fn[TA, TB, TC, TD] action_false_l_1(x69 : TA, x70 : TD, x71 : TC, x72 : TB) -> TA raise {
  let th = x69
  let _ = x70
  let _ = x71
  let _ = x72
  th
}

///|
fn[TE, TF, TG, TH] action_true_l_1(x73 : TH, x74 : (TF) -> TE raise, x75 : TG, x76 : TF) -> TE raise {
  let _ = x73
  let f_1 = x74
  let _ = x75
  let oths_1 = x76
  f_1(oths_1)
}

///|
fn[TI, TJ] action_conj_l_1(x77 : @kernel.Thm, x78 : (@list.List[@kernel.Thm]) -> TI raise, x79 : TJ, x80 : @list.List[@kernel.Thm]) -> TI raise {
  let th_2 = x77
  let f_2 = x78
  let _ = x79
  let oths_2 = x80
  let t81 = oths_2.prepend(@bool.conjunct2(th_2))
  f_2(t81.prepend(@bool.conjunct1(th_2)))
}

///|
fn[TK] action_disj_l(x82 : @kernel.Thm, x83 : (@list.List[@kernel.Thm]) -> @kernel.Thm raise, x84 : TK, x85 : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
  let th_3 = x82
  let f_3 = x83
  let _ = x84
  let oths_3 = x85
  let th1 = f_3(oths_3.prepend(@kernel.assume_rule(@equal.lhand(@kernel.concl(th_3)))))
  let th2 = f_3(oths_3.prepend(@kernel.assume_rule(@kernel.rand(@kernel.concl(th_3)))))
  @bool.disj_cases(th_3, th1, th2)
}

///|
fn[TL, TM] action_taut_l_1(x95 : @kernel.Term) -> ((@kernel.Term, (@kernel.Thm) -> (((@list.List[@kernel.Thm]) -> TL raise) -> ((TM) -> ((@list.List[@kernel.Thm]) -> TL raise) raise) raise) raise)) raise {
  let tm = x95
  let pfun : (@kernel.Term) -> @kernel.Thm raise = @drule.part_match(@equal.lhs, @class.taut(tm))
  let prule : (@kernel.Thm) -> @kernel.Thm raise = fn(x96 : @kernel.Thm) -> @kernel.Thm raise {
    let th_5 = x96
    @kernel.eq_mp(pfun(@kernel.concl(th_5)), th_5)
  }
  (@equal.lhand(tm), fn(x97 : @kernel.Thm) -> (((@list.List[@kernel.Thm]) -> TL raise) -> ((TM) -> ((@list.List[@kernel.Thm]) -> TL raise) raise) raise) raise {
    let th_6 = x97
    fn(x98 : (@list.List[@kernel.Thm]) -> TL raise) -> ((TM) -> ((@list.List[@kernel.Thm]) -> TL raise) raise) raise {
      let f_5 = x98
      fn(x99 : TM) -> ((@list.List[@kernel.Thm]) -> TL raise) raise {
        let _ = x99
        fn(x100 : @list.List[@kernel.Thm]) -> TL raise {
          let oths_5 = x100
          f_5(oths_5.prepend(prule(th_6)))
        }
      }
    }
  })
}

///|
fn[TN, TO] action_fol_l(x101 : @kernel.Term) -> ((@kernel.Term, (@kernel.Thm) -> (((@list.List[@kernel.Thm]) -> TN raise) -> ((TO) -> ((@list.List[@kernel.Thm]) -> TN raise) raise) raise) raise)) raise {
  let tm_1 = x101
  let pfun_1 : (@kernel.Term) -> @kernel.Thm raise = @drule.part_match(@equal.lhs, @tactics.prove(tm_1, @meson.meson_tac(@list.List([]))))
  let prule_1 : (@kernel.Thm) -> @kernel.Thm raise = fn(x102 : @kernel.Thm) -> @kernel.Thm raise {
    let th_7 = x102
    @kernel.eq_mp(pfun_1(@kernel.concl(th_7)), th_7)
  }
  (@equal.lhand(tm_1), fn(x103 : @kernel.Thm) -> (((@list.List[@kernel.Thm]) -> TN raise) -> ((TO) -> ((@list.List[@kernel.Thm]) -> TN raise) raise) raise) raise {
    let th_8 = x103
    fn(x104 : (@list.List[@kernel.Thm]) -> TN raise) -> ((TO) -> ((@list.List[@kernel.Thm]) -> TN raise) raise) raise {
      let f_6 = x104
      fn(x105 : TO) -> ((@list.List[@kernel.Thm]) -> TN raise) raise {
        let _ = x105
        fn(x106 : @list.List[@kernel.Thm]) -> TN raise {
          let oths_6 = x106
          f_6(oths_6.prepend(prule_1(th_8)))
        }
      }
    }
  })
}

///|
/// CORRELATE_RULE
fn step_3() -> Unit raise {
  let t138 = @meson.meson_tac(@list.List([]))
  let t139 = @tactics.prove(@term_syntax.parse_term("(∃ x : _, (P : (_) -> Bool)(x)) == !(∀ x : _, !P(x))"), t138)
  let t140 = @equal.gsym(@theorems.disj_assoc())
  let t141 = @equal.gsym(@theorems.conj_assoc())
  let t142 = @class.taut(@term_syntax.parse_term("((p : Bool) || false) == p"))
  let t143 = @class.taut(@term_syntax.parse_term("(false || (p : Bool)) == p"))
  let t144 = @class.taut(@term_syntax.parse_term("((p : Bool) || true) == true"))
  let t145 = @class.taut(@term_syntax.parse_term("(true || (p : Bool)) == true"))
  let t146 = @class.taut(@term_syntax.parse_term("((p : Bool) && false) == false"))
  let t147 = @class.taut(@term_syntax.parse_term("(false && (p : Bool)) == false"))
  let t148 = @class.taut(@term_syntax.parse_term("((p : Bool) && true) == p"))
  let t149 = @class.taut(@term_syntax.parse_term("(true && (p : Bool)) == p"))
  let t150 = @class.taut(@term_syntax.parse_term("!false == true"))
  let t151 = @class.taut(@term_syntax.parse_term("!true == false"))
  let t152 = @class.taut(@term_syntax.parse_term("!!(a : Bool) == a"))
  let t153 = @class.taut(@term_syntax.parse_term("((a : Bool) → (b : Bool)) == (!a || b)"))
  correlate_rule_c.set(@simp.pure_rewrite_rule(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) == (b : Bool)) == ((a → b) && (b → a))")), t153, @class.de_morgan_thm(), t152, t151, t150, t149, t148, t147, t146, t145, t144, t143, t142, t141, t140, t139])))
}

///|
let correlate_rule_c : @lib.Cell[(@kernel.Thm) -> @kernel.Thm raise] = @lib.Cell::new("CORRELATE_RULE")

///|
/// `CORRELATE_RULE`
pub fn correlate_rule(x : @kernel.Thm) -> @kernel.Thm raise {
  (correlate_rule_c.get())(x)
}

///|
/// THMLIST_CONTR_RULE
fn step_4() -> Unit raise {
  let contr_pair_thm = @bool.undisch_all(@class.taut(@term_syntax.parse_term("(p : Bool) → !p → false")))
  let p_tm = @term_syntax.parse_term("(p : Bool)")
  thmlist_contr_rule_c.set(fn(x154 : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
    let ths = x154
    let (ths_n, ths_p) = @lib.partition(fn(x157 : @kernel.Thm) -> Bool raise {
      (fn(x155 : @kernel.Term) -> Bool raise {
        @basics.is_neg(x155)
      })((fn(x156 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x156)
      })(x157))
    }, ths)
    let th_n = @lib.find(fn(x158 : @kernel.Thm) -> Bool raise {
      let thn = x158
      let tm = @kernel.rand(@kernel.concl(thn))
      @lib.exists(fn(x162 : @kernel.Thm) -> Bool raise {
        (fn(x160 : @kernel.Term) -> Bool raise {
          ((x159 : @kernel.Term) => @basics.aconv(tm, x159))(x160)
        })((fn(x161 : @kernel.Thm) -> @kernel.Term raise {
          @kernel.concl(x161)
        })(x162))
      }, ths_p)
    }, ths_n)
    let tm_1 = @kernel.rand(@kernel.concl(th_n))
    let th_p = @lib.find(fn(x166 : @kernel.Thm) -> Bool raise {
      (fn(x164 : @kernel.Term) -> Bool raise {
        ((x163 : @kernel.Term) => @basics.aconv(tm_1, x163))(x164)
      })((fn(x165 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x165)
      })(x166))
    }, ths_p)
    @lib.itlist(@bool.prove_hyp, @list.List([th_p, th_n]), @kernel.inst_rule(@list.List([(tm_1, p_tm)]), contr_pair_thm))
  })
}

///|
let thmlist_contr_rule_c : @lib.Cell[(@list.List[@kernel.Thm]) -> @kernel.Thm raise] = @lib.Cell::new("THMLIST_CONTR_RULE")

///|
/// `THMLIST_CONTR_RULE`
pub fn thmlist_contr_rule(x : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
  (thmlist_contr_rule_c.get())(x)
}

///|
/// `PRECHECKER_THEN`
pub fn prechecker_then(x167 : (@list.List[@kernel.Thm]) -> @kernel.Thm raise) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
  let prover = x167
  split_then(fn(x169 : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
    let ths = x169
    try {
      thmlist_contr_rule(ths)
    } catch {
      Failure(_) => {
        let t170 = @lib.map(correlate_rule, ths)
        split_fol_then(prover)(t170)
      }
      e => raise e
    }
  })
}

///|
/// `lazyeq`
pub(all) enum Lazyeq {
  Lazy((@kernel.Term, @kernel.Term), (Unit) -> @kernel.Thm raise)
}

///|
/// `cache`
pub fn cache(x171 : (Unit) -> @kernel.Thm raise) -> ((Unit) -> @kernel.Thm raise) raise {
  let f = x171
  let store = Ref::{ val: @bool.truth() }
  fn(x173 : Unit) -> @kernel.Thm raise {
    let _ = x173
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
pub fn lazy_eq(x174 : @kernel.Thm) -> Lazyeq raise {
  let th = x174
  Lazyeq::Lazy(@kernel.dest_eq(@kernel.concl(th)), fn(x175 : Unit) -> @kernel.Thm raise {
    let _ = x175
    th
  })
}

///|
/// `lazy_eval`
pub fn lazy_eval(x176 : Lazyeq) -> @kernel.Thm raise {
  match x176 {
    Lazyeq::Lazy(_, f) => f(())
  }
}

///|
/// `REFL'`
pub fn refl_p(x177 : @kernel.Term) -> Lazyeq raise {
  let t = x177
  Lazyeq::Lazy((t, t), cache(fn(x178 : Unit) -> @kernel.Thm raise {
    let _ = x178
    @kernel.refl(t)
  }))
}

///|
/// `SYM'`
pub fn sym_p(x179 : Lazyeq) -> Lazyeq raise {
  match x179 {
    Lazyeq::Lazy((t, t_p), f) => Lazyeq::Lazy((t_p, t), cache(fn(x180 : Unit) -> @kernel.Thm raise {
      let _ = x180
      @equal.sym(f(()))
    }))
  }
}

///|
/// `TRANS'`
pub fn trans_p(x181 : Lazyeq) -> ((Lazyeq) -> Lazyeq raise) raise {
  match x181 {
    Lazyeq::Lazy((s, s_p), f) => fn(x182 : Lazyeq) -> Lazyeq raise {
      match x182 {
        Lazyeq::Lazy((t, t_p), g) => {
          if !@basics.aconv(s_p, t) {
            raise Failure("TRANS'")
          } else {
            Lazyeq::Lazy((s, t_p), cache(fn(x183 : Unit) -> @kernel.Thm raise {
              let _ = x183
              let t184 = g(())
              @kernel.trans(f(()), t184)
            }))
          }
        }
      }
    }
  }
}

///|
/// `MK_COMB'`
pub fn mk_comb_p(x185 : Lazyeq, x186 : Lazyeq) -> Lazyeq raise {
  match (x185, x186) {
    (Lazyeq::Lazy((s, s_p), f), Lazyeq::Lazy((t, t_p), g)) => {
      let t190 = cache(fn(x188 : Unit) -> @kernel.Thm raise {
        let _ = x188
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
pub fn concl_p(x191 : Lazyeq) -> ((@kernel.Term, @kernel.Term)) raise {
  match x191 {
    Lazyeq::Lazy(tmp, _) => tmp
  }
}

///|
/// `successors`
pub fn successors(x192 : @kernel.Term) -> @list.List[@kernel.Term] raise {
  let tm = x192
  try {
    let (f, x) = @kernel.dest_comb(tm)
    @list.List([f, x])
  } catch {
    Failure(_) => @list.List([])
    e => raise e
  }
}

///|
/// `predecessor_function`
pub fn predecessor_function(x193 : @list.List[@kernel.Term]) -> @lib.Func[@kernel.Term, @list.List[@kernel.Term]] raise {
  let tms = x193
  @lib.itlist(fn(x194 : @kernel.Term, x195 : @lib.Func[@kernel.Term, @list.List[@kernel.Term]]) -> @lib.Func[@kernel.Term, @list.List[@kernel.Term]] raise {
    let x = x194
    let t198 = successors(x)
    ((x199 : @lib.Func[@kernel.Term, @list.List[@kernel.Term]]) => @lib.itlist(fn(x196 : @kernel.Term, x197 : @lib.Func[@kernel.Term, @list.List[@kernel.Term]]) -> @lib.Func[@kernel.Term, @list.List[@kernel.Term]] raise {
      let y = x196
      let f = x197
      @lib.update(y, @lib.insert(x, @lib.tryapplyd(f, y, @list.List([]))), f)
    }, t198, x199))(x195)
  }, tms, @lib.undefined())
}

///|
/// `termnode`
pub(all) enum Termnode {
  Nonterminal(Lazyeq)
  Terminal(@kernel.Term, @list.List[@kernel.Term])
}

///|
/// `termequivalence`
pub(all) enum Termequivalence {
  Equivalence(@lib.Func[@kernel.Term, Termnode])
}

///|
/// `terminus`
pub fn terminus(x200 : Termequivalence) -> ((@kernel.Term) -> (Lazyeq, @list.List[@kernel.Term]) raise) raise {
  match x200 {
    Termequivalence::Equivalence(f) as eqv => fn(x201 : @kernel.Term) -> (Lazyeq, @list.List[@kernel.Term]) raise {
      let a = x201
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
pub fn tryterminus(x202 : Termequivalence, x203 : @kernel.Term) -> ((Lazyeq, @list.List[@kernel.Term])) raise {
  let eqv = x202
  let a = x203
  try {
    terminus(eqv)(a)
  } catch {
    Failure(_) => (refl_p(a), @list.List([a]))
    e => raise e
  }
}

///|
/// `canonize`
pub fn canonize(x204 : Termequivalence, x205 : @kernel.Term) -> Lazyeq raise {
  let eqv = x204
  let a = x205
  tryterminus(eqv, a).0
}

///|
/// `equate`
pub fn equate(x206 : Lazyeq, x207 : Termequivalence) -> Termequivalence raise {
  let th = x206
  match x207 {
    Termequivalence::Equivalence(f) as eqv => {
      let (a, b) = concl_p(th)
      let (ath, na) = tryterminus(eqv, a)
      let (bth, nb) = tryterminus(eqv, b)
      let a_p = concl_p(ath).1
      let b_p = concl_p(bth).1
      Termequivalence::Equivalence(if (a_p == b_p) {
        f
      } else {
        let t208 = Int::to_int64(@lib.length(nb))
        if (Int::to_int64(@lib.length(na)) <= t208) {
          let th_p = trans_p(trans_p(sym_p(ath))(th))(bth)
          let t209 = @lib.update(b_p, Termnode::Terminal(b_p, na.concat(nb)), f)
          @lib.update(a_p, Termnode::Nonterminal(th_p), t209)
        } else {
          let th_p_1 = trans_p(sym_p(trans_p(th)(bth)))(ath)
          let t210 = @lib.update(a_p, Termnode::Terminal(a_p, na.concat(nb)), f)
          @lib.update(b_p, Termnode::Nonterminal(th_p_1), t210)
        }
      })
    }
  }
}

///|
/// unequal
fn step_5() -> Unit raise {
  unequal_c.set(Termequivalence::Equivalence(@lib.undefined()))
}

///|
let unequal_c : @lib.Cell[Termequivalence] = @lib.Cell::new("unequal")

///|
/// `unequal`
pub fn unequal() -> Termequivalence {
  unequal_c.get()
}

///|
/// `equated`
pub fn equated(x211 : Termequivalence) -> @list.List[@kernel.Term] raise {
  match x211 {
    Termequivalence::Equivalence(f) => @lib.dom(f)
  }
}

///|
/// `prove_equal`
pub fn prove_equal(x212 : Termequivalence, x213 : (@kernel.Term, @kernel.Term)) -> Lazyeq raise {
  let eqv = x212
  let (s, t) = x213
  let _ = canonize(eqv, s)
  let _ = canonize(eqv, t)
  let t214 = sym_p(canonize(eqv, t))
  trans_p(canonize(eqv, s))(t214)
}

///|
/// `equivalence_class`
pub fn equivalence_class(x215 : Termequivalence, x216 : @kernel.Term) -> @list.List[@kernel.Term] raise {
  let eqv = x215
  let a = x216
  tryterminus(eqv, a).1
}

///|
/// `provecongruent`
pub fn provecongruent(x217 : Termequivalence, x218 : (@kernel.Term, @kernel.Term)) -> Lazyeq raise {
  let eqv = x217
  let (tm1, tm2) = x218
  let (f1, x1) = @kernel.dest_comb(tm1)
  let (f2, x2) = @kernel.dest_comb(tm2)
  let t219 = prove_equal(eqv, (x1, x2))
  mk_comb_p(prove_equal(eqv, (f1, f2)), t219)
}

///|
/// `emerge`
pub fn emerge(x220 : Lazyeq, x221 : (Termequivalence, @lib.Func[@kernel.Term, @list.List[@kernel.Term]])) -> ((Termequivalence, @lib.Func[@kernel.Term, @list.List[@kernel.Term]])) raise {
  let th = x220
  let (eqv, pfn) = x221
  let (s, t) = concl_p(th)
  let sth = canonize(eqv, s)
  let tth = canonize(eqv, t)
  let s_p = concl_p(sth).1
  let t_p = concl_p(tth).1
  if (s_p == t_p) {
    (eqv, pfn)
  } else {
    let sp = @lib.tryapplyd(pfn, s_p, @list.List([]))
    let tp = @lib.tryapplyd(pfn, t_p, @list.List([]))
    let eqv_p = equate(th, eqv)
    let stth = canonize(eqv_p, s_p)
    let sttm = concl_p(stth).1
    let pfn_p = @lib.update(sttm, @lib.union(sp, tp), pfn)
    @lib.itlist(fn(x222 : (@kernel.Term, @kernel.Term), x223 : (Termequivalence, @lib.Func[@kernel.Term, @list.List[@kernel.Term]])) -> (Termequivalence, @lib.Func[@kernel.Term, @list.List[@kernel.Term]]) raise {
      let (u, v) = x222
      let (eqv_1, _) as eqp = x223
      try {
        let thuv = provecongruent(eqv_1, (u, v))
        emerge(thuv, eqp)
      } catch {
        Failure(_) => eqp
        e => raise e
      }
    }, @lib.allpairs(fn(x224 : @kernel.Term, x225 : @kernel.Term) -> (@kernel.Term, @kernel.Term) raise {
      let u_1 = x224
      let v_1 = x225
      (u_1, v_1)
    }, sp, tp), (eqv_p, pfn_p))
  }
}

///|
/// `supersubterms`
pub fn supersubterms(x226 : @list.List[@kernel.Term], x227 : @kernel.Term) -> @list.List[@kernel.Term] raise {
  let tms = x226
  let tm = x227
  let (ltms, tms_p) = if @lib.mem(tm, tms) {
    (@list.List([tm]), @lib.filter(fn(x228 : @kernel.Term) -> Bool raise {
      let t = x228
      (t != tm)
    }, tms))
  } else {
    (@list.List([]), tms)
  }
  if @list.List::is_empty(tms_p) {
    ltms
  } else {
    let stms = try {
      let (l, r) = @kernel.dest_comb(tm)
      let t229 = supersubterms(tms_p, r)
      @lib.union(supersubterms(tms_p, l), t229)
    } catch {
      Failure(_) => @list.List([])
      e => raise e
    }
    if @list.List::is_empty(stms) {
      ltms
    } else {
      stms.prepend(tm)
    }
  }
}

///|
/// `term_universe`
pub fn term_universe(x230 : @list.List[@kernel.Term]) -> @list.List[@kernel.Term] raise {
  let tms = x230
  @lib.setify(@lib.itlist(fn(x234 : @kernel.Term, x235 : @list.List[@kernel.Term]) -> @list.List[@kernel.Term] raise {
    (fn(x231 : @list.List[@kernel.Term]) -> ((@list.List[@kernel.Term]) -> @list.List[@kernel.Term] raise) raise {
      fn(x232 : @list.List[@kernel.Term]) -> @list.List[@kernel.Term] raise {
        x231.concat(x232)
      }
    })(((x233 : @kernel.Term) => supersubterms(tms, x233))(x234))(x235)
  }, tms, @list.List([])))
}

///|
/// `congruence_closure`
pub fn congruence_closure(x236 : @list.List[@kernel.Term], x237 : @list.List[Lazyeq]) -> Termequivalence raise {
  let tms = x236
  let eqs = x237
  let pfn = predecessor_function(tms)
  let (eqv, _) = @lib.itlist(emerge, eqs, (unequal(), pfn))
  eqv
}

///|
/// `CCPROVE`
pub fn ccprove(x238 : @list.List[Lazyeq], x239 : @kernel.Term) -> Lazyeq raise {
  let eqs = x238
  let eq = x239
  let t240 = @lib.map(concl_p, eqs)
  let tps = t240.prepend(@kernel.dest_eq(eq))
  let otms = @lib.itlist(fn(x241 : (@kernel.Term, @kernel.Term), x242 : @list.List[@kernel.Term]) -> @list.List[@kernel.Term] raise {
    let (x, y) = x241
    let l = x242
    (l.prepend(y)).prepend(x)
  }, tps, @list.List([]))
  let tms = term_universe(@lib.setify(otms))
  let eqv = congruence_closure(tms, eqs)
  prove_equal(eqv, @kernel.dest_eq(eq))
}

///|
/// `CONGRUENCE_CLOSURE`
pub fn congruence_closure_v1(x243 : @kernel.Term) -> @kernel.Thm raise {
  let tm = x243
  if @basics.is_imp(tm) {
    let (eqs, eq) = @basics.dest_imp(tm)
    @bool.disch(eqs, lazy_eval(ccprove(@lib.map(lazy_eq, @bool.conjuncts_rule(@kernel.assume_rule(eqs))), eq)))
  } else {
    lazy_eval(ccprove(@list.List([]), tm))
  }
}

///|
/// `CONGRUENCE_CLOSURE_CONTR`
pub fn congruence_closure_contr(x244 : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
  let ths = x244
  let (nths, pths) = @lib.partition(fn(x247 : @kernel.Thm) -> Bool raise {
    (fn(x245 : @kernel.Term) -> Bool raise {
      @basics.is_neg(x245)
    })((fn(x246 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x246)
    })(x247))
  }, ths)
  let peqs = @lib.filter(fn(x250 : @kernel.Thm) -> Bool raise {
    (fn(x248 : @kernel.Term) -> Bool raise {
      @basics.is_eq(x248)
    })((fn(x249 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x249)
    })(x250))
  }, pths)
  let neqs = @lib.filter(fn(x254 : @kernel.Thm) -> Bool raise {
    (fn(x252 : @kernel.Term) -> Bool raise {
      (fn(x251 : @kernel.Term) -> Bool raise {
        @basics.is_eq(x251)
      })(@kernel.rand(x252))
    })((fn(x253 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x253)
    })(x254))
  }, nths)
  let t260 = @lib.map(fn(x259 : @kernel.Thm) -> (@kernel.Term, @kernel.Term) raise {
    (fn(x257 : @kernel.Term) -> (@kernel.Term, @kernel.Term) raise {
      @kernel.dest_eq(@kernel.rand(x257))
    })((fn(x258 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x258)
    })(x259))
  }, neqs)
  let tps = @lib.map(fn(x256 : @kernel.Thm) -> (@kernel.Term, @kernel.Term) raise {
    @kernel.dest_eq((fn(x255 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x255)
    })(x256))
  }, peqs).concat(t260)
  let otms = @lib.itlist(fn(x261 : (@kernel.Term, @kernel.Term), x262 : @list.List[@kernel.Term]) -> @list.List[@kernel.Term] raise {
    let (x, y) = x261
    let l = x262
    (l.prepend(y)).prepend(x)
  }, tps, @list.List([]))
  let tms = term_universe(@lib.setify(otms))
  let eqv = congruence_closure(tms, @lib.map(lazy_eq, peqs))
  let prover : (@kernel.Thm) -> @kernel.Thm raise = fn(x263 : @kernel.Thm) -> @kernel.Thm raise {
    let th = x263
    let eq = @kernel.dest_eq(@kernel.rand(@kernel.concl(th)))
    let lth = prove_equal(eqv, eq)
    let t264 = lazy_eval(lth)
    @kernel.eq_mp(@bool.eqf_intro(th), t264)
  }
  @lib.tryfind(prover, neqs)
}

///|
/// `ABS'`
pub fn abs_p(x265 : @kernel.Term, x266 : Lazyeq) -> Lazyeq raise {
  let v = x265
  match x266 {
    Lazyeq::Lazy((s, t), f) => {
      let t269 = cache(fn(x268 : Unit) -> @kernel.Thm raise {
        let _ = x268
        @kernel.abs_rule(v, f(()))
      })
      let t267 = @kernel.mk_abs(v, t)
      Lazyeq::Lazy((@kernel.mk_abs(v, s), t267), t269)
    }
  }
}

///|
/// `ALPHA_EQ'`
pub fn alpha_eq_p(x270 : @kernel.Term, x271 : @kernel.Term, x272 : Lazyeq) -> Lazyeq raise {
  let s_p = x270
  let t_p = x271
  match x272 {
    Lazyeq::Lazy((s, t), f) as inp => {
      if ((s_p == s) && (t_p == t)) {
        inp
      } else {
        Lazyeq::Lazy((s_p, t_p), cache(fn(x273 : Unit) -> @kernel.Thm raise {
          let _ = x273
          let t275 = f(())
          let t274 = @basics.mk_eq(s_p, t_p)
          @kernel.eq_mp(@equal.alpha_rule(@basics.mk_eq(s, t), t274), t275)
        }))
      }
    }
  }
}

///|
/// `PROVE_EQUAL`
pub fn prove_equal_v1(x276 : Termequivalence, x277 : (@kernel.Term, @kernel.Term)) -> Lazyeq raise {
  let eqv = x276
  let (tm1, tm2) as tmp = x277
  if (tm1 == tm2) {
    refl_p(tm1)
  } else {
    try {
      prove_equal(eqv, tmp)
    } catch {
      Failure(_) => {
        if (@kernel.is_comb(tm1) && @kernel.is_comb(tm2)) {
          let (f1, x1) = @kernel.dest_comb(tm1)
          let (f2, x2) = @kernel.dest_comb(tm2)
          let t278 = prove_equal_v1(eqv, (x1, x2))
          mk_comb_p(prove_equal_v1(eqv, (f1, f2)), t278)
        } else {
          if (@kernel.is_abs(tm1) && @kernel.is_abs(tm2)) {
            let (x1_1, bod1) = @kernel.dest_abs(tm1)
            let (x2_1, bod2) = @kernel.dest_abs(tm2)
            let gv = @basics.genvar(@kernel.type_of(x1_1))
            let t279 = @kernel.vsubst(@list.List([(gv, x2_1)]), bod2)
            alpha_eq_p(tm1, tm2, abs_p(x1_1, prove_equal_v1(eqv, (@kernel.vsubst(@list.List([(gv, x1_1)]), bod1), t279))))
          } else {
            raise Failure("PROVE_EQUAL")
          }
        }
      }
      e => raise e
    }
  }
}

///|
/// `PROVE_EQUIVALENT`
pub fn prove_equivalent(x280 : Termequivalence, x281 : @kernel.Term, x282 : @kernel.Term) -> @kernel.Thm raise {
  let eqv = x280
  let tm1 = x281
  let tm2 = x282
  lazy_eval(prove_equal_v1(eqv, (tm1, tm2)))
}

///|
/// `PROVE_COMPLEMENTARY`
pub fn prove_complementary(x283 : Termequivalence, x284 : @kernel.Thm, x285 : @kernel.Thm) -> @kernel.Thm raise {
  let eqv = x283
  let th1 = x284
  let th2 = x285
  let tm1 = @kernel.concl(th1)
  let tm2 = @kernel.concl(th2)
  if @basics.is_neg(tm1) {
    let th = prove_equivalent(eqv, @kernel.rand(tm1), tm2)
    let t286 = @kernel.eq_mp(@equal.sym(th), th2)
    @kernel.eq_mp(@bool.eqf_intro(th1), t286)
  } else {
    if @basics.is_neg(tm2) {
      let th_1 = prove_equivalent(eqv, @kernel.rand(tm2), tm1)
      let t287 = @kernel.eq_mp(@equal.sym(th_1), th1)
      @kernel.eq_mp(@bool.eqf_intro(th2), t287)
    } else {
      raise Failure("PROVE_COMPLEMENTARY")
    }
  }
}

///|
/// `test_eq`
pub fn test_eq(x288 : Termequivalence, x289 : (@kernel.Term, @kernel.Term), x290 : @list.List[(@kernel.Term, @kernel.Term)]) -> Bool raise {
  let eqv = x288
  let (tm1, tm2) = x289
  let env = x290
  if (@kernel.is_comb(tm1) && @kernel.is_comb(tm2)) {
    let (f1, x1) = @kernel.dest_comb(tm1)
    let (f2, x2) = @kernel.dest_comb(tm2)
    (test_eq(eqv, (f1, f2), env) && test_eq(eqv, (x1, x2), env))
  } else {
    if (@kernel.is_abs(tm1) && @kernel.is_abs(tm2)) {
      let (x1_1, bod1) = @kernel.dest_abs(tm1)
      let (x2_1, bod2) = @kernel.dest_abs(tm2)
      let gv = @basics.genvar(@kernel.type_of(x1_1))
      let t291 = @kernel.vsubst(@list.List([(gv, x2_1)]), bod2)
      test_eq(eqv, (@kernel.vsubst(@list.List([(gv, x1_1)]), bod1), t291), env)
    } else {
      if (@kernel.is_var(tm1) && @lib.can((x292 : @list.List[(@kernel.Term, @kernel.Term)]) => @lib.rev_assoc(tm1, x292), env)) {
        test_eq(eqv, (@lib.rev_assoc(tm1, env), tm2), @list.List([]))
      } else {
        @lib.can((x293 : (@kernel.Term, @kernel.Term)) => prove_equal(eqv, x293), (tm1, tm2))
      }
    }
  }
}

///|
/// `term_equivs`
pub fn term_equivs(x294 : Termequivalence, x295 : @kernel.Term) -> @list.List[@kernel.Term] raise {
  let eqv = x294
  let tm = x295
  let l = equivalence_class(eqv, tm)
  if (l != @list.List([tm])) {
    l
  } else {
    if @kernel.is_comb(tm) {
      let (f, x) = @kernel.dest_comb(tm)
      let t299 = term_equivs(eqv, x)
      @lib.allpairs((x297 : @kernel.Term, x298 : @kernel.Term) => @lib.curry(fn(x296 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
        @kernel.mk_comb(x296.0, x296.1)
      }, x297, x298), term_equivs(eqv, f), t299)
    } else {
      if @kernel.is_abs(tm) {
        let (v, bod) = @kernel.dest_abs(tm)
        let gv = @basics.genvar(@kernel.type_of(v))
        @lib.map(fn(x300 : @kernel.Term) -> @kernel.Term raise {
          let t = x300
          @basics.alpha(v, @kernel.mk_abs(gv, t))
        }, term_equivs(eqv, @kernel.vsubst(@list.List([(gv, v)]), bod)))
      } else {
        @list.List([tm])
      }
    }
  }
}

///|
/// `GENSPEC`
pub fn genspec(x301 : @kernel.Thm) -> @kernel.Thm raise {
  let th = x301
  let tm = @kernel.concl(th)
  if @basics.is_forall(tm) {
    let v = @basics.bndvar(@kernel.rand(tm))
    let gv = @basics.genvar(@kernel.type_of(v))
    genspec(@bool.spec(gv, th))
  } else {
    if @basics.is_conj(tm) {
      let (th1, th2) = @bool.conj_pair(th)
      let t302 = genspec(th2)
      @bool.conj(genspec(th1), t302)
    } else {
      if @basics.is_disj(tm) {
        let th1_1 = genspec(@kernel.assume_rule(@equal.lhand(tm)))
        let th2_1 = genspec(@kernel.assume_rule(@kernel.rand(tm)))
        let th3 = @bool.disj1(th1_1, @kernel.concl(th2_1))
        let th4 = @bool.disj2(@kernel.concl(th1_1), th2_1)
        @bool.disj_cases(th, th3, th4)
      } else {
        th
      }
    }
  }
}

///|
/// `term_fmatch`
pub fn term_fmatch(x303 : @list.List[@kernel.Term], x304 : @kernel.Term, x305 : @kernel.Term, x306 : @list.List[(@kernel.Term, @kernel.Term)]) -> @list.List[(@kernel.Term, @kernel.Term)] raise {
  let vars = x303
  let vtm = x304
  let ctm = x305
  let env = x306
  if @lib.mem(vtm, vars) {
    if @lib.can((x307 : @list.List[(@kernel.Term, @kernel.Term)]) => @lib.rev_assoc(vtm, x307), env) {
      term_fmatch(vars, @lib.rev_assoc(vtm, env), ctm, env)
    } else {
      if @basics.aconv(vtm, ctm) {
        env
      } else {
        env.prepend((ctm, vtm))
      }
    }
  } else {
    if (@kernel.is_comb(vtm) && @kernel.is_comb(ctm)) {
      let (fv, xv) = @kernel.dest_comb(vtm)
      let (fc, xc) = @kernel.dest_comb(ctm)
      term_fmatch(vars, fv, fc, term_fmatch(vars, xv, xc, env))
    } else {
      if (@kernel.is_abs(vtm) && @kernel.is_abs(ctm)) {
        let (xv_1, bodv) = @kernel.dest_abs(vtm)
        let (xc_1, bodc) = @kernel.dest_abs(ctm)
        let gv = @basics.genvar(@kernel.type_of(xv_1))
        let gc = @basics.genvar(@kernel.type_of(xc_1))
        let gbodv = @kernel.vsubst(@list.List([(gv, xv_1)]), bodv)
        let gbodc = @kernel.vsubst(@list.List([(gc, xc_1)]), bodc)
        term_fmatch(vars.prepend(gv), gbodv, gbodc, env.prepend((gc, gv)))
      } else {
        if (vtm == ctm) {
          env
        } else {
          raise Failure("term_fmatch")
        }
      }
    }
  }
}

///|
/// `check_consistency`
pub fn[TA : Eq + @lib.OCompare + @lib.OHash, TB : Eq + @lib.OCompare + @lib.OHash] check_consistency(x308 : @list.List[(TA, TB)]) -> Bool raise {
  let env = x308
  match env {
    Empty => true
    More((c, v), tail=es) => @lib.forall(fn(x309 : (TA, TB)) -> Bool raise {
      let (c_p, v_p) = x309
      ((v_p != v) || (c_p == c))
    }, es)
  }
}

///|
/// `separate_insts`
pub fn separate_insts(x310 : @list.List[(@kernel.Term, @kernel.Term)]) -> ((@list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])) raise {
  let env = x310
  let tyin = @lib.itlist(fn(x311 : (@kernel.Term, @kernel.Term), x312 : @list.List[(@kernel.HolType, @kernel.HolType)]) -> @list.List[(@kernel.HolType, @kernel.HolType)] raise {
    let (c, v) = x311
    let t313 = @kernel.type_of(c)
    let t314 = @kernel.type_of(v)
    ((x315 : @list.List[(@kernel.HolType, @kernel.HolType)]) => @basics.type_match(t314, t313, x315))(x312)
  }, env, @list.List([]))
  let ifn : ((@kernel.Term, @kernel.Term)) -> (@kernel.Term, @kernel.Term) raise = fn(x316 : (@kernel.Term, @kernel.Term)) -> (@kernel.Term, @kernel.Term) raise {
    let (c_1, v_1) = x316
    let t317 = @kernel.inst(tyin, v_1)
    (@kernel.inst(tyin, c_1), t317)
  }
  let tmin = @lib.setify(@lib.map(ifn, env))
  if check_consistency(tmin) {
    (tmin, tyin)
  } else {
    raise Failure("separate_insts")
  }
}

///|
/// `first_order_match`
pub fn first_order_match(x318 : @list.List[@kernel.Term], x319 : @kernel.Term, x320 : @kernel.Term, x321 : @list.List[(@kernel.Term, @kernel.Term)]) -> @list.List[(@kernel.Term, @kernel.Term)] raise {
  let vars = x318
  let vtm = x319
  let ctm = x320
  let env = x321
  let env_p = term_fmatch(vars, vtm, ctm, env)
  if @lib.can(separate_insts, env_p) {
    env_p
  } else {
    raise Failure("first_order_match")
  }
}

///|
/// matchleaves
fn step_6() -> Unit raise {
  matchleaves_c.set(fn(x329 : @list.List[@kernel.Term]) -> ((@kernel.Term) -> ((@list.List[@kernel.Term]) -> ((@list.List[(@kernel.Term, @kernel.Term)]) -> @list.List[(@kernel.Term, @kernel.Term)] raise) raise) raise) raise {
    let vars_1 = x329
    fn(x330 : @kernel.Term) -> ((@list.List[@kernel.Term]) -> ((@list.List[(@kernel.Term, @kernel.Term)]) -> @list.List[(@kernel.Term, @kernel.Term)] raise) raise) raise {
      let vtm_1 = x330
      fn(x331 : @list.List[@kernel.Term]) -> ((@list.List[(@kernel.Term, @kernel.Term)]) -> @list.List[(@kernel.Term, @kernel.Term)] raise) raise {
        let ctms_1 = x331
        fn(x332 : @list.List[(@kernel.Term, @kernel.Term)]) -> @list.List[(@kernel.Term, @kernel.Term)] raise {
          let env_1 = x332
          matchleaves_l(vars_1, vtm_1, ctms_1, env_1, fn(x333 : @list.List[(@kernel.Term, @kernel.Term)]) -> @list.List[(@kernel.Term, @kernel.Term)] raise {
            let e_1 = x333
            e_1
          })
        }
      }
    }
  })
}

///|
let matchleaves_c : @lib.Cell[(@list.List[@kernel.Term]) -> ((@kernel.Term) -> ((@list.List[@kernel.Term]) -> ((@list.List[(@kernel.Term, @kernel.Term)]) -> @list.List[(@kernel.Term, @kernel.Term)] raise) raise) raise) raise] = @lib.Cell::new("matchleaves")

///|
/// `matchleaves`
pub fn matchleaves(x : @list.List[@kernel.Term]) -> ((@kernel.Term) -> ((@list.List[@kernel.Term]) -> ((@list.List[(@kernel.Term, @kernel.Term)]) -> @list.List[(@kernel.Term, @kernel.Term)] raise) raise) raise) raise {
  (matchleaves_c.get())(x)
}

///|
fn[TA] matchleaves_l(x322 : @list.List[@kernel.Term], x323 : @kernel.Term, x324 : @list.List[@kernel.Term], x325 : @list.List[(@kernel.Term, @kernel.Term)], x326 : (@list.List[(@kernel.Term, @kernel.Term)]) -> TA raise) -> TA raise {
  let vars = x322
  let vtm = x323
  let ctms = x324
  let env = x325
  let cont = x326
  if @basics.is_conj(vtm) {
    try {
      matchleaves_l(vars, @kernel.rand(vtm), ctms, env, cont)
    } catch {
      Failure(_) => matchleaves_l(vars, @equal.lhand(vtm), ctms, env, cont)
      e => raise e
    }
  } else {
    if @basics.is_disj(vtm) {
      matchleaves_l(vars, @equal.lhand(vtm), ctms, env, fn(x327 : @list.List[(@kernel.Term, @kernel.Term)]) -> TA raise {
        let e = x327
        matchleaves_l(vars, @kernel.rand(vtm), ctms, e, cont)
      })
    } else {
      @lib.tryfind(fn(x328 : @kernel.Term) -> TA raise {
        let ctm = x328
        cont(first_order_match(vars, vtm, ctm, env))
      }, ctms)
    }
  }
}

///|
/// `REFUTE_LEAVES`
pub fn refute_leaves(x334 : Termequivalence, x335 : @list.List[@kernel.Thm], x336 : @kernel.Thm) -> @kernel.Thm raise {
  let eqv = x334
  let cths = x335
  let th = x336
  let tm = @kernel.concl(th)
  if @basics.is_conj(tm) {
    try {
      refute_leaves(eqv, cths, @bool.conjunct1(th))
    } catch {
      Failure(_) => refute_leaves(eqv, cths, @bool.conjunct2(th))
      e => raise e
    }
  } else {
    if @basics.is_disj(tm) {
      let th1 = refute_leaves(eqv, cths, @kernel.assume_rule(@equal.lhand(tm)))
      let th2 = refute_leaves(eqv, cths, @kernel.assume_rule(@kernel.rand(tm)))
      @bool.disj_cases(th, th1, th2)
    } else {
      @lib.tryfind((x337 : @kernel.Thm) => prove_complementary(eqv, th, x337), cths)
    }
  }
}

///|
/// `negate`
pub fn negate(x338 : @kernel.Term) -> @kernel.Term raise {
  let tm = x338
  if @basics.is_neg(tm) {
    @kernel.rand(tm)
  } else {
    @bool.mk_neg(tm)
  }
}

///|
/// `MIZAR_UNIFIER`
pub fn mizar_unifier(x339 : Termequivalence, x340 : @list.List[@kernel.Thm], x341 : @kernel.Thm) -> @kernel.Thm raise {
  let eqv = x339
  let ths = x340
  let th = x341
  let gth = genspec(th)
  let vtm = @kernel.concl(gth)
  let t342 = @kernel.frees(@kernel.concl(th))
  let vars = @lib.subtract(@kernel.frees(vtm), t342)
  let ctms = @lib.map(fn(x344 : @kernel.Thm) -> @kernel.Term raise {
    negate((fn(x343 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x343)
    })(x344))
  }, ths)
  let allctms = @lib.itlist(fn(x348 : @kernel.Term, x349 : @list.List[@kernel.Term]) -> @list.List[@kernel.Term] raise {
    (fn(x345 : @list.List[@kernel.Term]) -> ((@list.List[@kernel.Term]) -> @list.List[@kernel.Term] raise) raise {
      fn(x346 : @list.List[@kernel.Term]) -> @list.List[@kernel.Term] raise {
        @lib.union(x345, x346)
      }
    })(((x347 : @kernel.Term) => term_equivs(eqv, x347))(x348))(x349)
  }, ctms, @list.List([]))
  let env = matchleaves(vars)(vtm)(allctms)(@list.List([]))
  let (tmin, tyin) = separate_insts(env)
  refute_leaves(eqv, ths, @bool.pinst(tyin, tmin, gth))
}

///|
/// `DISEQUALITIES`
pub fn disequalities(x350 : @list.List[@kernel.Thm]) -> @list.List[@kernel.Thm] raise {
  let ths = x350
  match ths {
    Empty => @list.List([])
    More(th, tail=oths) => {
      let (t1, t2) = @kernel.dest_eq(@kernel.rand(@kernel.concl(th)))
      let (f1, args1) = @basics.strip_comb(t1)
      let (f2, args2) = @basics.strip_comb(t2)
      if (if (f1 != f2) {
        true
      } else {
        let t351 = Int::to_int64(@lib.length(args2))
        (Int::to_int64(@lib.length(args1)) != t351)
      }) {
        let t352 = disequalities(oths)
        (t352.prepend(@equal.gsym(th))).prepend(th)
      } else {
        let zargs = @lib.zip(args1, args2)
        let diffs = @lib.filter(fn(x353 : (@kernel.Term, @kernel.Term)) -> Bool raise {
          let (a1, a2) = x353
          (a1 != a2)
        }, zargs)
        if (Int::to_int64(@lib.length(diffs)) != 1L) {
          let t354 = disequalities(oths)
          (t354.prepend(@equal.gsym(th))).prepend(th)
        } else {
          let eths = @lib.map(fn(x355 : (@kernel.Term, @kernel.Term)) -> @kernel.Thm raise {
            let (a1_1, a2_1) = x355
            if (a1_1 == a2_1) {
              @kernel.refl(a1_1)
            } else {
              @kernel.assume_rule(@basics.mk_eq(a1_1, a2_1))
            }
          }, zargs)
          let th1 = @lib.rev_itlist(fn(x356 : @kernel.Thm, x357 : @kernel.Thm) -> @kernel.Thm raise {
            let x = x356
            let y = x357
            @kernel.mk_comb_rule(y, x)
          }, eths, @kernel.refl(f1))
          let t359 = @bool.disch_all(th1)
          let th2 = @bool.mp(@simp.gen_rewrite_rule(fn(x358 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
            x358
          }, @list.List([@equal.gsym(@class.contrapos_thm())]))(t359), th)
          let t360 = disequalities(oths.prepend(th2))
          (t360.prepend(@equal.gsym(th))).prepend(th)
        }
      }
    }
  }
}

///|
/// `ATOMINEQUALITIES`
pub fn atominequalities(x361 : @kernel.Thm, x362 : @kernel.Thm) -> @list.List[@kernel.Thm] raise {
  let th1 = x361
  let th2 = x362
  let t1 = @kernel.concl(th1)
  let t2_p = @kernel.concl(th2)
  let t2 = @basics.dest_neg(t2_p)
  let (f1, args1) = @basics.strip_comb(t1)
  let (f2, args2) = @basics.strip_comb(t2)
  if (if (f1 != f2) {
    true
  } else {
    let t363 = Int::to_int64(@lib.length(args2))
    (Int::to_int64(@lib.length(args1)) != t363)
  }) {
    @list.List([])
  } else {
    let zargs = @lib.zip(args1, args2)
    let diffs = @lib.filter(fn(x364 : (@kernel.Term, @kernel.Term)) -> Bool raise {
      let (a1, a2) = x364
      (a1 != a2)
    }, zargs)
    if (Int::to_int64(@lib.length(diffs)) != 1L) {
      @list.List([])
    } else {
      let eths = @lib.map(fn(x365 : (@kernel.Term, @kernel.Term)) -> @kernel.Thm raise {
        let (a1_1, a2_1) = x365
        if (a1_1 == a2_1) {
          @kernel.refl(a1_1)
        } else {
          @kernel.assume_rule(@basics.mk_eq(a1_1, a2_1))
        }
      }, zargs)
      let th3 = @lib.rev_itlist(fn(x366 : @kernel.Thm, x367 : @kernel.Thm) -> @kernel.Thm raise {
        let x = x366
        let y = x367
        @kernel.mk_comb_rule(y, x)
      }, eths, @kernel.refl(f1))
      let th4 = @kernel.eq_mp(@kernel.trans(th3, @bool.eqf_intro(th2)), th1)
      let th5 = @bool.not_intro(@lib.itlist(fn(x371 : (@kernel.Term, @kernel.Term), x372 : @kernel.Thm) -> @kernel.Thm raise {
        (fn(x368 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
          fn(x369 : @kernel.Thm) -> @kernel.Thm raise {
            @bool.disch(x368, x369)
          }
        })((fn(x370 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
          @basics.mk_eq(x370.0, x370.1)
        })(x371))(x372)
      }, diffs, th4))
      @list.List([@lib.itlist(@bool.prove_hyp, @list.List([th1, th2]), th5)])
    }
  }
}

///|
/// `BASIC_MIZARBY`
pub fn basic_mizarby(x373 : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
  let ths = x373
  try {
    let (nths, pths) = @lib.partition(fn(x376 : @kernel.Thm) -> Bool raise {
      (fn(x374 : @kernel.Term) -> Bool raise {
        @basics.is_neg(x374)
      })((fn(x375 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x375)
      })(x376))
    }, ths)
    let (peqs, pneqs) = @lib.partition(fn(x379 : @kernel.Thm) -> Bool raise {
      (fn(x377 : @kernel.Term) -> Bool raise {
        @basics.is_eq(x377)
      })((fn(x378 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x378)
      })(x379))
    }, pths)
    let (neqs, nneqs) = @lib.partition(fn(x383 : @kernel.Thm) -> Bool raise {
      (fn(x381 : @kernel.Term) -> Bool raise {
        (fn(x380 : @kernel.Term) -> Bool raise {
          @basics.is_eq(x380)
        })(@kernel.rand(x381))
      })((fn(x382 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x382)
      })(x383))
    }, nths)
    let t389 = @lib.map(fn(x388 : @kernel.Thm) -> (@kernel.Term, @kernel.Term) raise {
      (fn(x386 : @kernel.Term) -> (@kernel.Term, @kernel.Term) raise {
        @kernel.dest_eq(@kernel.rand(x386))
      })((fn(x387 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x387)
      })(x388))
    }, neqs)
    let tps = @lib.map(fn(x385 : @kernel.Thm) -> (@kernel.Term, @kernel.Term) raise {
      @kernel.dest_eq((fn(x384 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x384)
      })(x385))
    }, peqs).concat(t389)
    let otms = @lib.itlist(fn(x390 : (@kernel.Term, @kernel.Term), x391 : @list.List[@kernel.Term]) -> @list.List[@kernel.Term] raise {
      let (x, y) = x390
      let l = x391
      (l.prepend(y)).prepend(x)
    }, tps, @list.List([]))
    let tms = term_universe(@lib.setify(otms))
    let eqv = congruence_closure(tms, @lib.map(lazy_eq, peqs))
    let eqprover : (@kernel.Thm) -> @kernel.Thm raise = fn(x392 : @kernel.Thm) -> @kernel.Thm raise {
      let th = x392
      let (s, t) = @kernel.dest_eq(@kernel.rand(@kernel.concl(th)))
      let th_p = prove_equivalent(eqv, s, t)
      @kernel.eq_mp(@bool.eqf_intro(th), th_p)
    }
    let contrprover : (@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = fn(x393 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
      let thp = x393
      fn(x394 : @kernel.Thm) -> @kernel.Thm raise {
        let thn = x394
        let t395 = @kernel.rand(@kernel.concl(thn))
        let th_1 = prove_equivalent(eqv, @kernel.concl(thp), t395)
        @kernel.eq_mp(@kernel.trans(th_1, @bool.eqf_intro(thn)), thp)
      }
    }
    try {
      @lib.tryfind(eqprover, neqs)
    } catch {
      Failure(_) => {
        try {
          @lib.tryfind(fn(x396 : @kernel.Thm) -> @kernel.Thm raise {
            let thp_1 = x396
            @lib.tryfind(contrprover(thp_1), nneqs)
          }, pneqs)
        } catch {
          Failure(_) => {
            let new_neqs = @lib.unions(@lib.allpairs(atominequalities, pneqs, nneqs))
            let allths = pneqs.concat(nneqs.concat(peqs.concat(disequalities(neqs.concat(new_neqs)))))
            @lib.tryfind((x397 : @kernel.Thm) => mizar_unifier(eqv, allths, x397), @lib.filter(fn(x400 : @kernel.Thm) -> Bool raise {
              (fn(x398 : @kernel.Term) -> Bool raise {
                @basics.is_forall(x398)
              })((fn(x399 : @kernel.Thm) -> @kernel.Term raise {
                @kernel.concl(x399)
              })(x400))
            }, allths))
          }
          e => raise e
        }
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
pub fn mizar_refuter(x401 : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
  let ths = x401
  prechecker_then(basic_mizarby)(ths)
}

///|
/// MIZAR_BY
fn step_7() -> Unit raise {
  let pth = @class.taut(@term_syntax.parse_term("(!(p : Bool) → false) == p"))
  let p_tm = @term_syntax.parse_term("(p : Bool)")
  mizar_by_c.set(fn(x402 : @list.List[@kernel.Thm]) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let ths = x402
    fn(x403 : @kernel.Term) -> @kernel.Thm raise {
      let tm = x403
      let tm_p = @bool.mk_neg(tm)
      let th0 = @kernel.assume_rule(tm_p)
      let th1 = mizar_refuter(ths.prepend(th0))
      let t404 = @bool.disch(tm_p, th1)
      @kernel.eq_mp(@kernel.inst_rule(@list.List([(tm, p_tm)]), pth), t404)
    }
  })
}

///|
let mizar_by_c : @lib.Cell[(@list.List[@kernel.Thm]) -> ((@kernel.Term) -> @kernel.Thm raise) raise] = @lib.Cell::new("MIZAR_BY")

///|
/// `MIZAR_BY`
pub fn mizar_by(x : @list.List[@kernel.Thm]) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
  (mizar_by_c.get())(x)
}

///|
/// `MIZAR_RULE`
pub fn mizar_rule(x405 : @kernel.Term) -> @kernel.Thm raise {
  let tm = x405
  mizar_by(@list.List([]))(tm)
}

///|
/// HOL_BY
fn step_8() -> Unit raise {
  let t406 = @simp.rewrite_conv(@list.List([@sets.in_elim_thm()]))
  let betaset_conv : (@kernel.Term) -> @kernel.Thm raise = @equal.thenc(@equal.top_depth_conv(@pair.gen_beta_conv), t406)
  let builtin_conv : (@kernel.Term) -> @kernel.Thm raise = fn(x407 : @kernel.Term) -> @kernel.Thm raise {
    let tm = x407
    try {
      @bool.eqt_elim(@calc_num.num_reduce_conv(tm))
    } catch {
      Failure(_) => {
        try {
          @bool.eqt_elim(@calc_rat.real_rat_reduce_conv(tm))
        } catch {
          Failure(_) => {
            try {
              @int.arith_rule(tm)
            } catch {
              Failure(_) => {
                try {
                  @calc_rat.real_arith(tm)
                } catch {
                  Failure(_) => raise Failure("BUILTIN_CONV")
                  e => raise e
                }
              }
              e => raise e
            }
          }
          e => raise e
        }
      }
      e => raise e
    }
  }
  hol_by_c.set(fn(x408 : @list.List[@kernel.Thm]) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let ths = x408
    fn(x409 : @kernel.Term) -> @kernel.Thm raise {
      let tm_1 = x409
      try {
        mizar_by(ths)(tm_1)
      } catch {
        Failure(_) => {
          try {
            @lib.tryfind(fn(x410 : @kernel.Thm) -> @kernel.Thm raise {
              let th = x410
              @drule.part_match(fn(x411 : @kernel.Term) -> @kernel.Term raise {
                x411
              }, th)(tm_1)
            }, ths)
          } catch {
            Failure(_) => {
              try {
                let (avs, bod) = @basics.strip_forall(tm_1)
                let gvs = @lib.map(fn(x414 : @kernel.Term) -> @kernel.Term raise {
                  (fn(x412 : @kernel.HolType) -> @kernel.Term raise {
                    @basics.genvar(x412)
                  })((fn(x413 : @kernel.Term) -> @kernel.HolType raise {
                    @kernel.type_of(x413)
                  })(x414))
                }, avs)
                let gtm = @kernel.vsubst(@lib.zip(gvs, avs), bod)
                let th_2 = @lib.tryfind(fn(x415 : @kernel.Thm) -> @kernel.Thm raise {
                  let th_1 = x415
                  @drule.part_match(fn(x416 : @kernel.Term) -> @kernel.Term raise {
                    x416
                  }, th_1)(gtm)
                }, ths)
                let gth = @bool.genl(gvs, th_2)
                @kernel.eq_mp(@equal.alpha_rule(@kernel.concl(gth), tm_1), gth)
              } catch {
                Failure(_) => {
                  try {
                    let ths_p = @lib.map(@equal.beta_rule, ths)
                    let th_p = @equal.top_depth_conv(@equal.beta_conv)(tm_1)
                    let tm_p = @kernel.rand(@kernel.concl(th_p))
                    try {
                      let t419 = @lib.tryfind(fn(x417 : @kernel.Thm) -> @kernel.Thm raise {
                        let th_3 = x417
                        @drule.part_match(fn(x418 : @kernel.Term) -> @kernel.Term raise {
                          x418
                        }, th_3)(tm_p)
                      }, ths)
                      @kernel.eq_mp(@equal.sym(th_p), t419)
                    } catch {
                      Failure(_) => {
                        try {
                          let t420 = builtin_conv(tm_p)
                          @kernel.eq_mp(@equal.sym(th_p), t420)
                        } catch {
                          Failure(_) => {
                            let ths_p_p = @lib.map((x421 : @kernel.Thm) => @equal.conv_rule(betaset_conv, x421), ths_p)
                            let th_p_p = @kernel.trans(th_p, betaset_conv(tm_p))
                            let t422 = @meson.meson(ths_p_p, @kernel.rand(@kernel.concl(th_p_p)))
                            @kernel.eq_mp(@equal.sym(th_p_p), t422)
                          }
                          e => raise e
                        }
                      }
                      e => raise e
                    }
                  } catch {
                    Failure(_) => raise Failure("HOL_BY")
                    e => raise e
                  }
                }
                e => raise e
              }
            }
            e => raise e
          }
        }
        e => raise e
      }
    }
  })
}

///|
let hol_by_c : @lib.Cell[(@list.List[@kernel.Thm]) -> ((@kernel.Term) -> @kernel.Thm raise) raise] = @lib.Cell::new("HOL_BY")

///|
/// `HOL_BY`
pub fn hol_by(x : @list.List[@kernel.Thm]) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
  (hol_by_c.get())(x)
}

///|
/// `HOL_RULE`
pub fn hol_rule(x423 : @kernel.Term) -> @kernel.Thm raise {
  let tm = x423
  try {
    let (l, r) = @basics.dest_imp(tm)
    @bool.disch(l, hol_by(@bool.conjuncts_rule(@kernel.assume_rule(l)))(r))
  } catch {
    Failure(_) => hol_by(@list.List([]))(tm)
    e => raise e
  }
}

///|
/// prop_1
fn step_9() -> Unit raise {
  prop_1_c.set(@lib.time(hol_rule, @term_syntax.parse_term("((p : Bool) → (q : Bool)) == (!q → !p)")))
}

///|
let prop_1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("prop_1")

///|
/// `prop_1`
pub fn prop_1() -> @kernel.Thm {
  prop_1_c.get()
}

///|
/// prop_2
fn step_10() -> Unit raise {
  prop_2_c.set(@lib.time(hol_rule, @term_syntax.parse_term("!!(p : Bool) == p")))
}

///|
let prop_2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("prop_2")

///|
/// `prop_2`
pub fn prop_2() -> @kernel.Thm {
  prop_2_c.get()
}

///|
/// prop_3
fn step_11() -> Unit raise {
  prop_3_c.set(@lib.time(hol_rule, @term_syntax.parse_term("!((p : Bool) → (q : Bool)) → q → p")))
}

///|
let prop_3_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("prop_3")

///|
/// `prop_3`
pub fn prop_3() -> @kernel.Thm {
  prop_3_c.get()
}

///|
/// prop_4
fn step_12() -> Unit raise {
  prop_4_c.set(@lib.time(hol_rule, @term_syntax.parse_term("(!(p : Bool) → (q : Bool)) == (!q → p)")))
}

///|
let prop_4_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("prop_4")

///|
/// `prop_4`
pub fn prop_4() -> @kernel.Thm {
  prop_4_c.get()
}

///|
/// prop_5
fn step_13() -> Unit raise {
  prop_5_c.set(@lib.time(hol_rule, @term_syntax.parse_term("((p : Bool) || (q : Bool) → p || (r : Bool)) → p || (q → r)")))
}

///|
let prop_5_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("prop_5")

///|
/// `prop_5`
pub fn prop_5() -> @kernel.Thm {
  prop_5_c.get()
}

///|
/// prop_6
fn step_14() -> Unit raise {
  prop_6_c.set(@lib.time(hol_rule, @term_syntax.parse_term("(p : Bool) || !p")))
}

///|
let prop_6_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("prop_6")

///|
/// `prop_6`
pub fn prop_6() -> @kernel.Thm {
  prop_6_c.get()
}

///|
/// prop_7
fn step_15() -> Unit raise {
  prop_7_c.set(@lib.time(hol_rule, @term_syntax.parse_term("(p : Bool) || !!!p")))
}

///|
let prop_7_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("prop_7")

///|
/// `prop_7`
pub fn prop_7() -> @kernel.Thm {
  prop_7_c.get()
}

///|
/// prop_8
fn step_16() -> Unit raise {
  prop_8_c.set(@lib.time(hol_rule, @term_syntax.parse_term("(((p : Bool) → (q : Bool)) → p) → p")))
}

///|
let prop_8_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("prop_8")

///|
/// `prop_8`
pub fn prop_8() -> @kernel.Thm {
  prop_8_c.get()
}

///|
/// prop_9
fn step_17() -> Unit raise {
  prop_9_c.set(@lib.time(hol_rule, @term_syntax.parse_term("((p : Bool) || (q : Bool)) && (!p || q) && (p || !q) → !(!q || !q)")))
}

///|
let prop_9_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("prop_9")

///|
/// `prop_9`
pub fn prop_9() -> @kernel.Thm {
  prop_9_c.get()
}

///|
/// prop_10
fn step_18() -> Unit raise {
  prop_10_c.set(@lib.time(hol_rule, @term_syntax.parse_term("((q : Bool) → (r : Bool)) && (r → (p : Bool) && q) && (p → q && r) → p == q")))
}

///|
let prop_10_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("prop_10")

///|
/// `prop_10`
pub fn prop_10() -> @kernel.Thm {
  prop_10_c.get()
}

///|
/// prop_11
fn step_19() -> Unit raise {
  prop_11_c.set(@lib.time(hol_rule, @term_syntax.parse_term("(p : Bool) == p")))
}

///|
let prop_11_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("prop_11")

///|
/// `prop_11`
pub fn prop_11() -> @kernel.Thm {
  prop_11_c.get()
}

///|
/// prop_12
fn step_20() -> Unit raise {
  prop_12_c.set(@lib.time(hol_rule, @term_syntax.parse_term("(((p : Bool) == (q : Bool)) == (r : Bool)) == (p == (q == r))")))
}

///|
let prop_12_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("prop_12")

///|
/// `prop_12`
pub fn prop_12() -> @kernel.Thm {
  prop_12_c.get()
}

///|
/// prop_13
fn step_21() -> Unit raise {
  prop_13_c.set(@lib.time(hol_rule, @term_syntax.parse_term("((p : Bool) || (q : Bool) && (r : Bool)) == ((p || q) && (p || r))")))
}

///|
let prop_13_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("prop_13")

///|
/// `prop_13`
pub fn prop_13() -> @kernel.Thm {
  prop_13_c.get()
}

///|
/// prop_14
fn step_22() -> Unit raise {
  prop_14_c.set(@lib.time(hol_rule, @term_syntax.parse_term("((p : Bool) == (q : Bool)) == ((q || !p) && (!q || p))")))
}

///|
let prop_14_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("prop_14")

///|
/// `prop_14`
pub fn prop_14() -> @kernel.Thm {
  prop_14_c.get()
}

///|
/// prop_15
fn step_23() -> Unit raise {
  prop_15_c.set(@lib.time(hol_rule, @term_syntax.parse_term("((p : Bool) → (q : Bool)) == (!p || q)")))
}

///|
let prop_15_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("prop_15")

///|
/// `prop_15`
pub fn prop_15() -> @kernel.Thm {
  prop_15_c.get()
}

///|
/// prop_16
fn step_24() -> Unit raise {
  prop_16_c.set(@lib.time(hol_rule, @term_syntax.parse_term("((p : Bool) → (q : Bool)) || (q → p)")))
}

///|
let prop_16_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("prop_16")

///|
/// `prop_16`
pub fn prop_16() -> @kernel.Thm {
  prop_16_c.get()
}

///|
/// prop_17
fn step_25() -> Unit raise {
  prop_17_c.set(@lib.time(hol_rule, @term_syntax.parse_term("((p : Bool) && ((q : Bool) → (r : Bool)) → (s : Bool)) == ((!p || q || s) && (!p || !r || s))")))
}

///|
let prop_17_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("prop_17")

///|
/// `prop_17`
pub fn prop_17() -> @kernel.Thm {
  prop_17_c.get()
}

///|
/// Examples/holby.ml:758
fn step_26() -> Unit raise {
  ignore(@lib.time(hol_rule, @term_syntax.parse_term("(f : (_) -> _)(f(f(f(f((x : _)))))) == x && f(f(f(x))) == x → f(x) == x")))
}

///|
/// Examples/holby.ml:761
fn step_27() -> Unit raise {
  ignore(@lib.time(hol_rule, @term_syntax.parse_term("(f : (_) -> _)(f(f(f(f(f((x : _))))))) == x && f(f(f(f(x)))) == x → f(f(x)) == x")))
}

///|
/// Examples/holby.ml:764
fn step_28() -> Unit raise {
  ignore(@lib.time(hol_rule, @term_syntax.parse_term("(f : (_) -> _)((a : _)) == a → f(f(a)) == a")))
}

///|
/// Examples/holby.ml:766
fn step_29() -> Unit raise {
  ignore(@lib.time(hol_rule, @term_syntax.parse_term("(a : _) == (f : (_) -> _)(a) && (g : (_, _) -> _)((b : _), f(a)) == f(f(a)) && g(a, b) == f(g(b, a)) → g(a, b) == a")))
}

///|
/// Examples/holby.ml:770
fn step_30() -> Unit raise {
  ignore(@lib.time(hol_rule, @term_syntax.parse_term("(s : (_) -> _)(s(s(s(s(s(s(s(s(s(s(s(s(s(s((a : _)))))))))))))))) == a && s(s(s(s(s(s(s(s(s(s(a)))))))))) == a && s(s(s(s(s(s(a)))))) == a → a == s(a)")))
}

///|
/// Examples/holby.ml:776
fn step_31() -> Unit raise {
  ignore(@lib.time(hol_rule, @term_syntax.parse_term("(u : _) == (v : _) → (P : (_) -> Bool)(u) == P(v)")))
}

///|
/// Examples/holby.ml:778
fn step_32() -> Unit raise {
  ignore(@lib.time(hol_rule, @term_syntax.parse_term("(b : Num) + ((c : Num) + ((d : Num) + ((e : Num) + ((f : Num) + ((g : Num) + ((h : Num) + ((i : Num) + ((j : Num) + ((k : Num) + ((l : Num) + (m : Num))))))))))) == m + (l + (k + (j + (i + (h + (g + (f + (e + (d + (c + b)))))))))) → (a : Num) + (b + (c + (d + (e + (f + (g + (h + (i + (j + (k + (l + m))))))))))) == a + (m + (l + (k + (j + (i + (h + (g + (f + (e + (d + (c + b)))))))))))")))
}

///|
/// Examples/holby.ml:784
fn step_33() -> Unit raise {
  ignore(@lib.time(hol_rule, @term_syntax.parse_term("(f : (_) -> _)(f(f(f((a : _))))) == a && f(f(f(f(f(f(a)))))) == a && (something : (_) -> Bool)((irrelevant : _)) && 11 + 12 == 23 && f(f(f(f((b : _))))) == f(f(f(f(f(f(f(f(f(f((c : _))))))))))) && !(otherthing : Bool) && !(f(a) == a) && !(f(b) == b) && (P : (_) -> Bool)(f(f(f(a)))) → P(f(a))")))
}

///|
/// Examples/holby.ml:791
fn step_34() -> Unit raise {
  ignore(@lib.time(hol_rule, @term_syntax.parse_term("((a : _) == (b : _) || (c : _) == (d : _)) && (a == c || b == d) → a == d || b == c")))
}

///|
/// Examples/holby.ml:798
fn step_35() -> Unit raise {
  ignore(@lib.time(hol_rule, @term_syntax.parse_term("(f : (A) -> A)(f(f(f((a : A))))) == a && f(f(f(f(f(f(a)))))) == a && (something : (_) -> Bool)((irrelevant : _)) && 11 + 12 == 23 && f(f(f(f((b : A))))) == f(f(f(f(f(f(f(f(f(f((c : A))))))))))) && !(otherthing : Bool) && !(f(a) == a) && !(f(b) == b) && (P : (A) -> Bool)(f(a)) && !(f(f(f(a))) == f(a)) → (∃ x : A, P(f(f(f(x)))))")))
}

///|
/// Examples/holby.ml:805
fn step_36() -> Unit raise {
  ignore(@lib.time(hol_rule, @term_syntax.parse_term("(f : (A) -> A)(f(f(f((a : A))))) == a && f(f(f(f(f(f(a)))))) == a && (something : (_) -> Bool)((irrelevant : _)) && 11 + 12 == 23 && f(f(f(f((b : A))))) == f(f(f(f(f(f(f(f(f(f((c : A))))))))))) && !(otherthing : Bool) && !(f(a) == a) && !(f(b) == b) && (P : (A) -> Bool)(f(a)) → P(f(f(f(a))))")))
}

///|
/// Examples/holby.ml:813
fn step_37() -> Unit raise {
  ignore(@lib.time(hol_rule, @term_syntax.parse_term("(f : (A) -> A)(f(f(f((a : A))))) == a && f(f(f(f(f(f(a)))))) == a && (something : (_) -> Bool)((irrelevant : _)) && 11 + 12 == 23 && f(f(f(f((b : A))))) == f(f(f(f(f(f(f(f(f(f((c : A))))))))))) && !(otherthing : Bool) && !(f(a) == a) && !(f(b) == b) && (P : (A) -> Bool)(f(a)) → (∃ x : A, P(f(f(f(x)))))")))
}

///|
/// Examples/holby.ml:821
fn step_38() -> Unit raise {
  ignore(@lib.time(hol_rule, @term_syntax.parse_term("(a : _) == (f : (_) -> _)(a) && (g : (_, _) -> _)((b : _), f(a)) == f(f(a)) && g(a, b) == f(g(b, a)) && (∀ x : _, ∀ y : _, !(P : (_) -> Bool)(g(x, y))) → !P(a)")))
}

///|
/// Examples/holby.ml:826
fn step_39() -> Unit raise {
  ignore(@lib.time(hol_rule, @term_syntax.parse_term("(∀ x : Num, ∀ y : Num, x + y == y + x) && 1 + 2 == (x : Num) && x == 3 → 3 == 2 + 1")))
}

///|
/// Examples/holby.ml:829
fn step_40() -> Unit raise {
  ignore(@lib.time(hol_rule, @term_syntax.parse_term("(∀ x : Num, ∀ y : Num, x + y == y + x) → 1 + 2 == 2 + 1")))
}

///|
/// Examples/holby.ml:832
fn step_41() -> Unit raise {
  ignore(@lib.time(hol_rule, @term_syntax.parse_term("(∀ x : Num, ∀ y : Num, !(x + y == y + x)) → !(1 + 2 == 2 + 1)")))
}

///|
/// Examples/holby.ml:835
fn step_42() -> Unit raise {
  ignore(@lib.time(hol_rule, @term_syntax.parse_term("1 + 2 == 2 + 1 → (∃ x : Num, ∃ y : Num, x + y == y + x)")))
}

///|
/// Examples/holby.ml:838
fn step_43() -> Unit raise {
  ignore(@lib.time(hol_rule, @term_syntax.parse_term("1 + (x : Num) == x + 1 → (∃ x : Num, ∃ y : Num, x + y == y + x)")))
}

///|
/// Examples/holby.ml:841
fn step_44() -> Unit raise {
  let t424 = @term_syntax.parse_term("∃ x : _, (P : (_) -> Bool)(x) → (∀ y : _, P(y))")
  ignore(@lib.time(hol_by(@list.List([])), t424))
}

///|
/// Examples/holby.ml:847
fn step_45() -> Unit raise {
  ignore(@lib.time(hol_rule, @term_syntax.parse_term("1 + 1 == 2")))
}

///|
/// Examples/holby.ml:849
fn step_46() -> Unit raise {
  ignore(@lib.time(hol_rule, @term_syntax.parse_term("((x : Num) => x + 1)(2) == 2 + 1")))
}

///|
/// Examples/holby.ml:851
fn step_47() -> Unit raise {
  ignore(@lib.time(hol_rule, @term_syntax.parse_term("∀ x : Num, x < 2 → 2 * x <= 3")))
}

///|
/// Examples/holby.ml:853
fn step_48() -> Unit raise {
  ignore(@lib.time(hol_rule, @term_syntax.parse_term("IN((y : Num), {(x : Num) | x < 2}) == (y < 2)")))
}

///|
/// Examples/holby.ml:855
fn step_49() -> Unit raise {
  ignore(@lib.time(hol_rule, @term_syntax.parse_term("(∀ x : Num, x == (a : Num) || x > a) → 1 + (x : Num) == a || 1 + x > a")))
}

///|
/// Examples/holby.ml:857
fn step_50() -> Unit raise {
  ignore(@lib.time(hol_rule, @term_syntax.parse_term("GABS((f : ((Num, Num)) -> Num) => ∀ x : Num, ∀ y : Num, GEQ(f((x, y)), x + y), (1, 2)) + 5 == 1 + 2 + 5")))
}

///|
/// Examples/holby.ml:863
fn step_51() -> Unit raise {
  @pp.std_formatter.print_string("***** Now the following (only) should use MESON")
  {
    @pp.std_formatter.print_newline()
  }
}

///|
/// Examples/holby.ml:866
fn step_52() -> Unit raise {
  ignore(@lib.time(hol_rule, @term_syntax.parse_term("∃ x : _, ∃ y : _, x == y")))
}

///|
/// Examples/holby.ml:868
fn step_53() -> Unit raise {
  ignore(@lib.time(hol_rule, @term_syntax.parse_term("(∀ Y : _, ∀ X : _, ∀ Z : _, (p : ((_, _)) -> Bool)((X, Y)) && p((Y, Z)) → p((X, Z))) && (∀ Y : _, ∀ X : _, ∀ Z : _, (q : ((_, _)) -> Bool)((X, Y)) && q((Y, Z)) → q((X, Z))) && (∀ Y : _, ∀ X : _, q((X, Y)) → q((Y, X))) && (∀ X : _, ∀ Y : _, p((X, Y)) || q((X, Y))) → p(((a : _), (b : _))) || q(((c : _), (d : _)))")))
}

///|
/// Examples/holby.ml:874
fn step_54() -> Unit raise {
  let t425 = @term_syntax.parse_term("IN((1, 2), {((x : Num), (y : Num)) | x < y}) == (1 < 2)")
  ignore(@lib.time(hol_by, @list.List([@pair.pair_eq()]))(t425))
}

///|
/// Examples/holby.ml:876
fn step_55() -> Unit raise {
  let t426 = @term_syntax.parse_term("∃ x : _, ∀ y : _, (P : (_) -> Bool)(x) → P(y)")
  ignore(hol_by(@list.List([]))(t426))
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

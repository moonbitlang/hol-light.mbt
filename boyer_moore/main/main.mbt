// Translated from upstream Boyer_Moore/main.ml; edit this file directly.

///|
/// `BOYER_MOORE_FINAL`
pub fn boyer_moore_final(x1 : @list.List[@kernel.Thm], x2 : @kernel.Term) -> @kernel.Thm raise {
  let l = x1
  let tm = x2
  {
    @environment.my_gen_terms().val = @list.List([])
    ()
  }
  {
    @counterexample.counterexamples().val = 0L
    ()
  }
  {
    @waterfall.proof_print_depth().val = 0L
    ()
  }
  {
    @environment.bm_steps().val = (0L, 0L)
    ()
  }
  try {
    @waterfall.proof_print_newline(@waterfall.filtered_waterfall_v1(@list.List([fn(x3 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @waterfall.taut_heuristic(x3.0, x3.1)
    }, fn(x4 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @waterfall.clausal_form_heuristic(x4.0, x4.1)
    }, fn(x5 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @waterfall.setify_heuristic(x5.0, x5.1)
    }, fn(x6 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @terms_and_clauses.subst_heuristic(x6.0, x6.1)
    }, (x7 : (@kernel.Term, Bool)) => @terms_and_clauses.hl_simplify_heuristic(l, x7), fn(x8 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @equalities.use_equality_heuristic(x8.0, x8.1)
    }, fn(x9 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @generalize.generalize_heuristic_ext(x9.0, x9.1)
    }, fn(x10 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @irrelevance.irrelevance_heuristic(x10.0, x10.1)
    }]), fn(x11 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @induction.induction_heuristic(x11.0, x11.1)
    }, @list.List([]), (tm, false)))
  } catch {
    Failure(_) => raise Failure("BOYER_MOORE")
    e => raise e
  }
}

///|
/// `BOYER_MOORE_MESON`
pub fn boyer_moore_meson(x12 : @list.List[@kernel.Thm], x13 : @kernel.Term) -> @kernel.Thm raise {
  let l = x12
  let tm = x13
  {
    @environment.my_gen_terms().val = @list.List([])
    ()
  }
  {
    @counterexample.counterexamples().val = 0L
    ()
  }
  {
    @waterfall.proof_print_depth().val = 0L
    ()
  }
  {
    @environment.bm_steps().val = (0L, 0L)
    ()
  }
  try {
    @waterfall.proof_print_newline(@waterfall.filtered_waterfall_v1(@list.List([fn(x14 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @waterfall.taut_heuristic(x14.0, x14.1)
    }, fn(x15 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @waterfall.clausal_form_heuristic(x15.0, x15.1)
    }, fn(x16 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @waterfall.setify_heuristic(x16.0, x16.1)
    }, fn(x17 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @terms_and_clauses.subst_heuristic(x17.0, x17.1)
    }, (x18 : (@kernel.Term, Bool)) => @terms_and_clauses.hl_simplify_heuristic(l, x18), (x19 : (@kernel.Term, Bool)) => @waterfall.meson_heuristic(l, x19), fn(x20 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @equalities.use_equality_heuristic(x20.0, x20.1)
    }, fn(x21 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @generalize.generalize_heuristic_aderhold(x21.0, x21.1)
    }, fn(x22 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @irrelevance.irrelevance_heuristic(x22.0, x22.1)
    }]), fn(x23 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @induction.induction_heuristic(x23.0, x23.1)
    }, @list.List([]), (tm, false)))
  } catch {
    Failure(_) => raise Failure("BOYER_MOORE")
    e => raise e
  }
}

///|
/// `BOYER_MOORE_GEN`
pub fn boyer_moore_gen(x24 : @list.List[@kernel.Thm], x25 : @kernel.Term) -> @kernel.Thm raise {
  let l = x24
  let tm = x25
  {
    @environment.my_gen_terms().val = @list.List([])
    ()
  }
  {
    @counterexample.counterexamples().val = 0L
    ()
  }
  {
    @waterfall.proof_print_depth().val = 0L
    ()
  }
  {
    @environment.bm_steps().val = (0L, 0L)
    ()
  }
  try {
    @waterfall.proof_print_newline(@waterfall.filtered_waterfall_v1(@list.List([fn(x26 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @waterfall.taut_heuristic(x26.0, x26.1)
    }, fn(x27 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @waterfall.clausal_form_heuristic(x27.0, x27.1)
    }, fn(x28 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @waterfall.setify_heuristic(x28.0, x28.1)
    }, fn(x29 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @terms_and_clauses.subst_heuristic(x29.0, x29.1)
    }, (x30 : (@kernel.Term, Bool)) => @terms_and_clauses.hl_simplify_heuristic(l, x30), fn(x31 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @equalities.use_equality_heuristic(x31.0, x31.1)
    }, fn(x32 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @generalize.generalize_heuristic_aderhold(x32.0, x32.1)
    }, fn(x33 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @irrelevance.irrelevance_heuristic(x33.0, x33.1)
    }]), fn(x34 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @induction.induction_heuristic(x34.0, x34.1)
    }, @list.List([]), (tm, false)))
  } catch {
    Failure(_) => raise Failure("BOYER_MOORE")
    e => raise e
  }
}

///|
/// `BOYER_MOORE_EXT`
pub fn boyer_moore_ext(x35 : @kernel.Term) -> @kernel.Thm raise {
  let tm = x35
  {
    @environment.my_gen_terms().val = @list.List([])
    ()
  }
  {
    @counterexample.counterexamples().val = 0L
    ()
  }
  {
    @waterfall.proof_print_depth().val = 0L
    ()
  }
  {
    @environment.bm_steps().val = (0L, 0L)
    ()
  }
  try {
    @waterfall.proof_print_newline(@waterfall.filtered_waterfall_v1(@list.List([fn(x36 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @waterfall.taut_heuristic(x36.0, x36.1)
    }, fn(x37 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @waterfall.clausal_form_heuristic(x37.0, x37.1)
    }, fn(x38 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @waterfall.setify_heuristic(x38.0, x38.1)
    }, fn(x39 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @terms_and_clauses.subst_heuristic(x39.0, x39.1)
    }, fn(x40 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @equalities.use_equality_heuristic(x40.0, x40.1)
    }, fn(x41 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @terms_and_clauses.simplify_heuristic(x41.0, x41.1)
    }, fn(x42 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @generalize.generalize_heuristic(x42.0, x42.1)
    }, fn(x43 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @irrelevance.irrelevance_heuristic(x43.0, x43.1)
    }]), fn(x44 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @induction.induction_heuristic(x44.0, x44.1)
    }, @list.List([]), (tm, false)))
  } catch {
    Failure(_) => raise Failure("BOYER_MOORE")
    e => raise e
  }
}

///|
/// `BOYER_MOORE_RE`
pub fn boyer_moore_re(x45 : @list.List[@kernel.Thm], x46 : @kernel.Term) -> @kernel.Thm raise {
  let l = x45
  let tm = x46
  {
    @environment.my_gen_terms().val = @list.List([])
    ()
  }
  {
    @counterexample.counterexamples().val = 0L
    ()
  }
  {
    @waterfall.proof_print_depth().val = 0L
    ()
  }
  {
    @environment.bm_steps().val = (0L, 0L)
    ()
  }
  try {
    @waterfall.proof_print_newline(@waterfall.filtered_waterfall_v1(@list.List([fn(x47 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @waterfall.taut_heuristic(x47.0, x47.1)
    }, fn(x48 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @waterfall.clausal_form_heuristic(x48.0, x48.1)
    }, fn(x49 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @waterfall.setify_heuristic(x49.0, x49.1)
    }, fn(x50 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @terms_and_clauses.subst_heuristic(x50.0, x50.1)
    }, fn(x51 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @equalities.use_equality_heuristic(x51.0, x51.1)
    }, (x52 : (@kernel.Term, Bool)) => @terms_and_clauses.hl_simplify_heuristic(l, x52), fn(x53 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @generalize.generalize_heuristic(x53.0, x53.1)
    }, fn(x54 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @irrelevance.irrelevance_heuristic(x54.0, x54.1)
    }]), fn(x55 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @induction.induction_heuristic(x55.0, x55.1)
    }, @list.List([]), (tm, false)))
  } catch {
    Failure(_) => raise Failure("BOYER_MOORE")
    e => raise e
  }
}

///|
/// `BOYER_MOORE`
pub fn boyer_moore(x56 : @kernel.Term) -> @kernel.Thm raise {
  let tm = x56
  {
    @counterexample.counterexamples().val = 0L
    ()
  }
  {
    @environment.my_gen_terms().val = @list.List([])
    ()
  }
  {
    @waterfall.proof_print_depth().val = 0L
    ()
  }
  {
    @environment.bm_steps().val = (0L, 0L)
    ()
  }
  try {
    @waterfall.proof_print_newline(@waterfall.waterfall_v1(@list.List([fn(x57 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @waterfall.clausal_form_heuristic(x57.0, x57.1)
    }, fn(x58 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @terms_and_clauses.subst_heuristic(x58.0, x58.1)
    }, fn(x59 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @terms_and_clauses.simplify_heuristic(x59.0, x59.1)
    }, fn(x60 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @equalities.use_equality_heuristic(x60.0, x60.1)
    }, fn(x61 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @generalize.generalize_heuristic(x61.0, x61.1)
    }, fn(x62 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @irrelevance.irrelevance_heuristic(x62.0, x62.1)
    }]), fn(x63 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @induction.induction_heuristic(x63.0, x63.1)
    }, (tm, false)))
  } catch {
    Failure(_) => raise Failure("BOYER_MOORE")
    e => raise e
  }
}

///|
/// `BOYER_MOORE_CONV`
pub fn boyer_moore_conv(x64 : @kernel.Term) -> @kernel.Thm raise {
  let tm = x64
  try {
    @bool.eqt_intro(boyer_moore(tm))
  } catch {
    Failure(_) => raise Failure("BOYER_MOORE_CONV")
    e => raise e
  }
}

///|
/// `HEURISTIC_TAC`
pub fn[TA, TB] heuristic_tac(x65 : @list.List[((@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise], x66 : (@list.List[(TB, @kernel.Thm)], @kernel.Term)) -> (((@list.List[@kernel.Term], @drule.Instantiation), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], (TA) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) raise {
  let heuristics = x65
  let (asl, w) = x66
  {
    @waterfall.proof_print_depth().val = 0L
    ()
  }
  try {
    let asl_1 = @lib.map(fn(x69 : (TB, @kernel.Thm)) -> @kernel.Term raise {
      (fn(x67 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x67)
      })((fn(x68 : (TB, @kernel.Thm)) -> @kernel.Thm raise {
        x68.1
      })(x69))
    }, asl)
    let negate : (@kernel.Term) -> @kernel.Term raise = fn(x70 : @kernel.Term) -> @kernel.Term raise {
      let tm = x70
      if @basics.is_neg(tm) {
        @kernel.rand(tm)
      } else {
        @bool.mk_neg(tm)
      }
    }
    let neg_disj_disch : (@kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = fn(x71 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
      let tm_1 = x71
      fn(x72 : @kernel.Thm) -> @kernel.Thm raise {
        let th = x72
        if @basics.is_neg(tm_1) {
          @irrelevance.disj_disch(@kernel.rand(tm_1), th)
        } else {
          let t73 = @bool.disch(tm_1, th)
          @equal.conv_rule(@simp.rewr_conv(@clausal_form.imp_disj_thm()), t73)
        }
      }
    }
    let tm_2 = @support.list_mk_imp(asl_1, w)
    let tree = @waterfall.proof_print_newline(@waterfall.filtered_waterfall(heuristics.prepend(fn(x74 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @waterfall.clausal_form_heuristic(x74.0, x74.1)
    }), @list.List([]), (tm_2, false)))
    let tml = @lib.map(fn(x75 : (@kernel.Term, Bool)) -> @kernel.Term raise {
      x75.0
    }, @waterfall.fringe_of_clause_tree(tree))
    let disjsl = @lib.map(@support.disj_list, tml)
    let goals = @lib.map(fn(x76 : @list.List[@kernel.Term]) -> (@list.List[@kernel.Term], @kernel.Term) raise {
      let disjs = x76
      let t77 = @lib.last(disjs)
      (@lib.map(negate, @lib.butlast(disjs)), t77)
    }, disjsl)
    let hl_goals = @lib.map(fn(x78 : (@list.List[@kernel.Term], @kernel.Term)) -> (@list.List[(String, @kernel.Thm)], @kernel.Term) raise {
      let (asmtms, g) = x78
      (@lib.map(fn(x79 : @kernel.Term) -> (String, @kernel.Thm) raise {
        let tm_3 = x79
        ("", @kernel.assume_rule(tm_3))
      }, asmtms), g)
    }, goals)
    (@tactics.null_meta, hl_goals, fn(x87 : TA) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      fn(x88 : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
        ((x80, x81) => proof_l(neg_disj_disch, goals, asl_1, tree, x80, x81))(x87, x88)
      }
    })
  } catch {
    Failure(s) => raise Failure(("HEURISTIC_TAC: " + s))
    e => raise e
  }
}

///|
fn[TC] proof_l(neg_disj_disch : (@kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) raise, goals : @list.List[(@list.List[@kernel.Term], @kernel.Term)], asl_1 : @list.List[@kernel.Term], tree : @waterfall.ClauseTree, _ : TC, x81 : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
  let thl = x81
  let thl_p = @lib.map(fn(x82 : (@kernel.Thm, (@list.List[@kernel.Term], @kernel.Term))) -> @kernel.Thm raise {
    let (th_1, goal) = x82
    @lib.itlist(fn(x83 : @kernel.Term, x84 : @kernel.Thm) -> @kernel.Thm raise {
      let s85 = neg_disj_disch(x83)
      s85(x84)
    }, goal.0, th_1)
  }, @support.lcombinep(thl, goals))
  let t86 = @waterfall.fprove_clause_tree(tree, thl_p)
  @lib.funpow(@lib.length(asl_1), @bool.undisch, t86)
}

///|
/// `BOYER_MOORE_TAC`
pub fn boyer_moore_tac(x89 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @tactics.Goalstate raise {
  let aslw = x89
  try {
    let t96 = heuristic_tac(@list.List([fn(x90 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @terms_and_clauses.subst_heuristic(x90.0, x90.1)
    }, fn(x91 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @terms_and_clauses.simplify_heuristic(x91.0, x91.1)
    }, fn(x92 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @equalities.use_equality_heuristic(x92.0, x92.1)
    }, fn(x93 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @generalize.generalize_heuristic(x93.0, x93.1)
    }, fn(x94 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @irrelevance.irrelevance_heuristic(x94.0, x94.1)
    }, fn(x95 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @induction.induction_heuristic(x95.0, x95.1)
    }]), aslw)
    (t96.0, t96.1, fn(x97 : (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), x98 : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
      let s99 = (t96.2)(x97)
      s99(x98)
    })
  } catch {
    Failure(s) => raise Failure(("BOYER_MOORE_TAC: " + s))
    e => raise e
  }
}

///|
/// `BM_SAFE_TAC`
pub fn bm_safe_tac(x100 : @list.List[@kernel.Thm], x101 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @tactics.Goalstate raise {
  let l = x100
  let aslw = x101
  try {
    let t107 = heuristic_tac(@list.List([fn(x102 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @waterfall.taut_heuristic(x102.0, x102.1)
    }, fn(x103 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @waterfall.setify_heuristic(x103.0, x103.1)
    }, fn(x104 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @terms_and_clauses.subst_heuristic(x104.0, x104.1)
    }, (x105 : (@kernel.Term, Bool)) => @terms_and_clauses.hl_simplify_heuristic(l, x105), fn(x106 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @induction.induction_heuristic(x106.0, x106.1)
    }]), aslw)
    (t107.0, t107.1, fn(x108 : (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), x109 : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
      let s110 = (t107.2)(x108)
      s110(x109)
    })
  } catch {
    Failure(s) => raise Failure(("BM_SAFE_TAC: " + s))
    e => raise e
  }
}

///|
/// `BMG_TAC`
pub fn bmg_tac(x111 : @list.List[@kernel.Thm], x112 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @tactics.Goalstate raise {
  let l = x111
  let aslw = x112
  try {
    let t121 = heuristic_tac(@list.List([fn(x113 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @waterfall.taut_heuristic(x113.0, x113.1)
    }, fn(x114 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @waterfall.setify_heuristic(x114.0, x114.1)
    }, fn(x115 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @terms_and_clauses.subst_heuristic(x115.0, x115.1)
    }, (x116 : (@kernel.Term, Bool)) => @terms_and_clauses.hl_simplify_heuristic(l, x116), fn(x117 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @equalities.use_equality_heuristic(x117.0, x117.1)
    }, fn(x118 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @generalize.generalize_heuristic_aderhold(x118.0, x118.1)
    }, fn(x119 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @irrelevance.irrelevance_heuristic(x119.0, x119.1)
    }, fn(x120 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @induction.induction_heuristic(x120.0, x120.1)
    }]), aslw)
    (t121.0, t121.1, fn(x122 : (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), x123 : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
      let s124 = (t121.2)(x122)
      s124(x123)
    })
  } catch {
    Failure(s) => raise Failure(("BMG_TAC: " + s))
    e => raise e
  }
}

///|
/// `BMF_TAC`
pub fn bmf_tac(x125 : @list.List[@kernel.Thm], x126 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @tactics.Goalstate raise {
  let l = x125
  let aslw = x126
  try {
    let t135 = heuristic_tac(@list.List([fn(x127 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @waterfall.taut_heuristic(x127.0, x127.1)
    }, fn(x128 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @waterfall.setify_heuristic(x128.0, x128.1)
    }, fn(x129 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @terms_and_clauses.subst_heuristic(x129.0, x129.1)
    }, (x130 : (@kernel.Term, Bool)) => @terms_and_clauses.hl_simplify_heuristic(l, x130), fn(x131 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @equalities.use_equality_heuristic(x131.0, x131.1)
    }, fn(x132 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @generalize.generalize_heuristic_ext(x132.0, x132.1)
    }, fn(x133 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @irrelevance.irrelevance_heuristic(x133.0, x133.1)
    }, fn(x134 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @induction.induction_heuristic(x134.0, x134.1)
    }]), aslw)
    (t135.0, t135.1, fn(x136 : (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), x137 : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
      let s138 = (t135.2)(x136)
      s138(x137)
    })
  } catch {
    Failure(s) => raise Failure(("BMF_TAC: " + s))
    e => raise e
  }
}

///|
/// `BMF_NOEQ_TAC`
pub fn bmf_noeq_tac(x139 : @list.List[@kernel.Thm], x140 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @tactics.Goalstate raise {
  let l = x139
  let aslw = x140
  try {
    let t148 = heuristic_tac(@list.List([fn(x141 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @waterfall.taut_heuristic(x141.0, x141.1)
    }, fn(x142 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @waterfall.setify_heuristic(x142.0, x142.1)
    }, fn(x143 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @terms_and_clauses.subst_heuristic(x143.0, x143.1)
    }, (x144 : (@kernel.Term, Bool)) => @terms_and_clauses.hl_simplify_heuristic(l, x144), fn(x145 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @generalize.generalize_heuristic_ext(x145.0, x145.1)
    }, fn(x146 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @irrelevance.irrelevance_heuristic(x146.0, x146.1)
    }, fn(x147 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @induction.induction_heuristic(x147.0, x147.1)
    }]), aslw)
    (t148.0, t148.1, fn(x149 : (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), x150 : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
      let s151 = (t148.2)(x149)
      s151(x150)
    })
  } catch {
    Failure(s) => raise Failure(("BMF_NOEQ_TAC: " + s))
    e => raise e
  }
}

///|
/// `BM_SIMPLIFY_TAC`
pub fn[TA, TB] bm_simplify_tac(x152 : (@list.List[(TB, @kernel.Thm)], @kernel.Term)) -> (((@list.List[@kernel.Term], @drule.Instantiation), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], (TA) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) raise {
  let aslw = x152
  try {
    heuristic_tac(@list.List([fn(x153 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @terms_and_clauses.subst_heuristic(x153.0, x153.1)
    }, fn(x154 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      @terms_and_clauses.simplify_heuristic(x154.0, x154.1)
    }]), aslw)
  } catch {
    Failure(_) => raise Failure("BM_SIMPLIFY_TAC")
    e => raise e
  }
}

///|
/// `BM_INDUCT_TAC`
pub fn[TA, TB] bm_induct_tac(x155 : (@list.List[(TB, @kernel.Thm)], @kernel.Term)) -> (((@list.List[@kernel.Term], @drule.Instantiation), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], (TA) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) raise {
  let aslw = x155
  try {
    let induct = Ref::{ val: true }
    let once_induction_heuristic : ((@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise = fn(x156 : (@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      let x = x156
      if induct.val {
        {
          induct.val = false
          ()
        }
        @induction.induction_heuristic(x.0, x.1)
      } else {
        raise Failure("")
      }
    }
    heuristic_tac(@list.List([once_induction_heuristic]), aslw)
  } catch {
    Failure(_) => raise Failure("BM_INDUCT_TAC")
    e => raise e
  }
}

///|
fn load_steps() -> Unit raise {
  ()
}

// Translated from upstream Boyer_Moore/rewrite_rules.ml; edit this file directly.

///|
/// `is_permutative`
pub fn is_permutative(x1 : @kernel.Term) -> Bool raise {
  let tm = x1
  try {
    let (l, r) = @kernel.dest_eq(tm)
    let _ = @drule.term_match(@list.List([]), l, r)
    let _ = @drule.term_match(@list.List([]), r, l)
    true
  } catch {
    Failure(_) => false
    e => raise e
  }
}

///|
/// `lex_smaller_term`
pub fn lex_smaller_term(x2 : @kernel.Term, x3 : @kernel.Term) -> Bool raise {
  let tm1 = x2
  let tm2 = x3
  try {
    if @kernel.is_const(tm1) {
      if @kernel.is_const(tm2) {
        let (name1, type1) = @kernel.dest_const(tm1)
        let (name2, type2) = @kernel.dest_const(tm2)
        if (type1 == type2) {
          (@lib.compare(name1, name2) < 0)
        } else {
          raise Failure("")
        }
      } else {
        true
      }
    } else {
      if @kernel.is_var(tm1) {
        if @kernel.is_const(tm2) {
          false
        } else {
          if @kernel.is_var(tm2) {
            let (name1_1, type1_1) = @kernel.dest_var(tm1)
            let (name2_1, type2_1) = @kernel.dest_var(tm2)
            if (type1_1 == type2_1) {
              (@lib.compare(name1_1, name2_1) < 0)
            } else {
              raise Failure("")
            }
          } else {
            true
          }
        }
      } else {
        if @kernel.is_comb(tm1) {
          if @kernel.is_comb(tm2) {
            let (rator1, rand1) = @kernel.dest_comb(tm1)
            let (rator2, rand2) = @kernel.dest_comb(tm2)
            (lex_smaller_term(rator1, rator2) || ((rator1 == rator2) && lex_smaller_term(rand1, rand2)))
          } else {
            false
          }
        } else {
          raise Failure("")
        }
      }
    }
  } catch {
    Failure(_) => raise Failure("lex_smaller_term")
    e => raise e
  }
}

///|
/// `inst_eq_thm`
pub fn inst_eq_thm(x4 : (@list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), x5 : @kernel.Thm) -> @kernel.Thm raise {
  let (tm_bind, ty_bind) = x4
  let th = x5
  let (insts, vars) = @lib.list_split(tm_bind)
  (fn(x12 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x9 : @kernel.Thm) -> @kernel.Thm raise {
      (fn(x7 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.undisch_all(((x6 : @kernel.Thm) => @bool.specl(insts, x6))(x7))
      })(((x8 : @kernel.Thm) => @bool.genl(vars, x8))(x9))
    })((fn(x11 : @kernel.Thm) -> @kernel.Thm raise {
      ((x10 : @kernel.Thm) => @kernel.inst_type(ty_bind, x10))(x11)
    })(x12))
  })(@bool.disch_all(th))
}

///|
/// `applicable_rewrites`
pub fn applicable_rewrites(x13 : @kernel.Term) -> @list.List[@kernel.Thm] raise {
  let tm = x13
  let applicable_rewrite : (@kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = fn(x14 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
    let tm_1 = x14
    fn(x15 : @kernel.Thm) -> @kernel.Thm raise {
      let th = x15
      let conc = @kernel.concl(th)
      let (_, tm_bind, ty_bind) = @drule.term_match(@list.List([]), @equal.lhs(conc), tm_1)
      let instth = inst_eq_thm((tm_bind, ty_bind), th)
      if is_permutative(conc) {
        let (l, r) = @kernel.dest_eq(@kernel.concl(instth))
        if lex_smaller_term(r, l) {
          instth
        } else {
          raise Failure("")
        }
      } else {
        instth
      }
    }
  }
  let t19 = @environment.system_rewrites().val
  let t17 = applicable_rewrite(tm)
  @lib.mapfilter(fn(x18 : (@kernel.Thm, @kernel.Thm)) -> @kernel.Thm raise {
    t17((fn(x16 : (@kernel.Thm, @kernel.Thm)) -> @kernel.Thm raise {
      x16.1
    })(x18))
  }, t19)
}

///|
/// `ARGS_CONV`
pub fn args_conv(x20 : (@kernel.Term) -> @kernel.Thm raise, x21 : @kernel.Term) -> @kernel.Thm raise {
  let conv = x20
  let tm = x21
  try {
    let t23 = @equal.rand_conv(conv)
    @equal.thenc(@equal.rator_conv((x22 : @kernel.Term) => args_conv(conv, x22)), t23)(tm)
  } catch {
    Failure(_) => @equal.all_conv(tm)
    e => raise e
  }
}

///|
/// `assump_inst_hyps`
pub fn assump_inst_hyps(x24 : @list.List[@kernel.Term], x25 : @kernel.Term, x26 : @list.List[@kernel.Term]) -> ((@list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])) raise {
  let vars = x24
  let assump = x25
  let hyps = x26
  try {
    let (_, tm_bind, ty_bind) = @drule.term_match(@list.List([]), @lib.hd(hyps), assump)
    let bind = (tm_bind, ty_bind)
    if @lib.set_eq(vars, @lib.map(fn(x27 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
      x27.1
    }, bind.0)) {
      bind
    } else {
      raise Failure("")
    }
  } catch {
    Failure(_) => {
      try {
        assump_inst_hyps(vars, assump, @lib.tl(hyps))
      } catch {
        Failure(_) => raise Failure("assump_inst_hyps")
        e => raise e
      }
    }
    e => raise e
  }
}

///|
/// `assumps_inst_hyps`
pub fn assumps_inst_hyps(x28 : @list.List[@kernel.Term], x29 : @list.List[@kernel.Term], x30 : @list.List[@kernel.Term]) -> ((@list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])) raise {
  let vars = x28
  let assumps = x29
  let hyps = x30
  try {
    assump_inst_hyps(vars, @lib.hd(assumps), hyps)
  } catch {
    Failure(_) => {
      try {
        assumps_inst_hyps(vars, @lib.tl(assumps), hyps)
      } catch {
        Failure(_) => raise Failure("assumps_inst_hyps")
        e => raise e
      }
    }
    e => raise e
  }
}

///|
/// `inst_frees_in_hyps`
pub fn inst_frees_in_hyps(x31 : @list.List[@kernel.Term], x32 : @kernel.Thm) -> @kernel.Thm raise {
  let assumps = x31
  let th = x32
  try {
    let hyps = @kernel.hyp(th)
    let hyp_frees = @lib.setify(@lib.flat(@lib.map(fn(x33 : @kernel.Term) -> @list.List[@kernel.Term] raise {
      @kernel.frees(x33)
    }, hyps)))
    let vars = @lib.subtract(hyp_frees, @kernel.frees(@kernel.concl(th)))
    if @list.List::is_empty(vars) {
      th
    } else {
      let bind = assumps_inst_hyps(vars, assumps, hyps)
      inst_eq_thm(bind, th)
    }
  } catch {
    Failure(_) => raise Failure("inst_frees_in_hyps")
    e => raise e
  }
}

///|
/// NOT_IMP_EQ_EQ_EQ_OR
fn step_1() -> Unit raise {
  let t36 = @simp.rewrite_tac(@list.List([]))
  let t35 = @class.bool_cases_tac(@term_syntax.parse_term("(y' : Bool)"))
  let t34 = @class.bool_cases_tac(@term_syntax.parse_term("(y : Bool)"))
  let t37 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@class.bool_cases_tac(@term_syntax.parse_term("(x : Bool)")), t34), t35), t36)
  not_imp_eq_eq_eq_or_c.set(@tactics.prove(@term_syntax.parse_term("(!(x : Bool) → (y : Bool) == (y' : Bool)) == ((y || x) == (y' || x))"), t37))
}

///|
let not_imp_eq_eq_eq_or_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NOT_IMP_EQ_EQ_EQ_OR")

///|
/// `NOT_IMP_EQ_EQ_EQ_OR`
pub fn not_imp_eq_eq_eq_or() -> @kernel.Thm {
  not_imp_eq_eq_eq_or_c.get()
}

///|
/// IMP_EQ_EQ_EQ_OR_NOT
fn step_2() -> Unit raise {
  let t40 = @simp.rewrite_tac(@list.List([]))
  let t39 = @class.bool_cases_tac(@term_syntax.parse_term("(y' : Bool)"))
  let t38 = @class.bool_cases_tac(@term_syntax.parse_term("(y : Bool)"))
  let t41 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@class.bool_cases_tac(@term_syntax.parse_term("(x : Bool)")), t38), t39), t40)
  imp_eq_eq_eq_or_not_c.set(@tactics.prove(@term_syntax.parse_term("((x : Bool) → (y : Bool) == (y' : Bool)) == ((y || !x) == (y' || !x))"), t41))
}

///|
let imp_eq_eq_eq_or_not_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IMP_EQ_EQ_EQ_OR_NOT")

///|
/// `IMP_EQ_EQ_EQ_OR_NOT`
pub fn imp_eq_eq_eq_or_not() -> @kernel.Thm {
  imp_eq_eq_eq_or_not_c.get()
}

///|
/// NOT_IMP_EQ_OR_EQ_EQ_OR_OR
fn step_3() -> Unit raise {
  let t45 = @simp.rewrite_tac(@list.List([]))
  let t44 = @class.bool_cases_tac(@term_syntax.parse_term("(t : Bool)"))
  let t43 = @class.bool_cases_tac(@term_syntax.parse_term("(y' : Bool)"))
  let t42 = @class.bool_cases_tac(@term_syntax.parse_term("(y : Bool)"))
  let t46 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@class.bool_cases_tac(@term_syntax.parse_term("(x : Bool)")), t42), t43), t44), t45)
  not_imp_eq_or_eq_eq_or_or_c.set(@tactics.prove(@term_syntax.parse_term("(!(x : Bool) → ((y : Bool) || (t : Bool)) == ((y' : Bool) || t)) == ((y || x || t) == (y' || x || t))"), t46))
}

///|
let not_imp_eq_or_eq_eq_or_or_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NOT_IMP_EQ_OR_EQ_EQ_OR_OR")

///|
/// `NOT_IMP_EQ_OR_EQ_EQ_OR_OR`
pub fn not_imp_eq_or_eq_eq_or_or() -> @kernel.Thm {
  not_imp_eq_or_eq_eq_or_or_c.get()
}

///|
/// IMP_EQ_OR_EQ_EQ_OR_NOT_OR
fn step_4() -> Unit raise {
  let t50 = @simp.rewrite_tac(@list.List([]))
  let t49 = @class.bool_cases_tac(@term_syntax.parse_term("(t : Bool)"))
  let t48 = @class.bool_cases_tac(@term_syntax.parse_term("(y' : Bool)"))
  let t47 = @class.bool_cases_tac(@term_syntax.parse_term("(y : Bool)"))
  let t51 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@class.bool_cases_tac(@term_syntax.parse_term("(x : Bool)")), t47), t48), t49), t50)
  imp_eq_or_eq_eq_or_not_or_c.set(@tactics.prove(@term_syntax.parse_term("((x : Bool) → ((y : Bool) || (t : Bool)) == ((y' : Bool) || t)) == ((y || !x || t) == (y' || !x || t))"), t51))
}

///|
let imp_eq_or_eq_eq_or_not_or_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IMP_EQ_OR_EQ_EQ_OR_NOT_OR")

///|
/// `IMP_EQ_OR_EQ_EQ_OR_NOT_OR`
pub fn imp_eq_or_eq_eq_or_not_or() -> @kernel.Thm {
  imp_eq_or_eq_eq_or_not_or_c.get()
}

///|
/// IMP_EQ_EQ_EQ_NOT_OR
fn step_5() -> Unit raise {
  let t54 = @simp.rewrite_tac(@list.List([]))
  let t53 = @class.bool_cases_tac(@term_syntax.parse_term("(t' : Bool)"))
  let t52 = @class.bool_cases_tac(@term_syntax.parse_term("(t : Bool)"))
  let t55 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@class.bool_cases_tac(@term_syntax.parse_term("(x : Bool)")), t52), t53), t54)
  imp_eq_eq_eq_not_or_c.set(@tactics.prove(@term_syntax.parse_term("((x : Bool) → (t : Bool) == (t' : Bool)) == ((!x || t) == (!x || t'))"), t55))
}

///|
let imp_eq_eq_eq_not_or_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IMP_EQ_EQ_EQ_NOT_OR")

///|
/// `IMP_EQ_EQ_EQ_NOT_OR`
pub fn imp_eq_eq_eq_not_or() -> @kernel.Thm {
  imp_eq_eq_eq_not_or_c.get()
}

///|
/// IMP_NOT_EQ_EQ_EQ_OR
fn step_6() -> Unit raise {
  let t58 = @simp.rewrite_tac(@list.List([]))
  let t57 = @class.bool_cases_tac(@term_syntax.parse_term("(t' : Bool)"))
  let t56 = @class.bool_cases_tac(@term_syntax.parse_term("(t : Bool)"))
  let t59 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@class.bool_cases_tac(@term_syntax.parse_term("(x : Bool)")), t56), t57), t58)
  imp_not_eq_eq_eq_or_c.set(@tactics.prove(@term_syntax.parse_term("(!(x : Bool) → (t : Bool) == (t' : Bool)) == ((x || t) == (x || t'))"), t59))
}

///|
let imp_not_eq_eq_eq_or_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IMP_NOT_EQ_EQ_EQ_OR")

///|
/// `IMP_NOT_EQ_EQ_EQ_OR`
pub fn imp_not_eq_eq_eq_or() -> @kernel.Thm {
  imp_not_eq_eq_eq_or_c.get()
}

///|
let t_or_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("T_OR")

///|
/// `T_OR`
pub fn t_or() -> @kernel.Thm {
  t_or_c.get()
}

///|
let or_t_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("OR_T")

///|
/// `OR_T`
pub fn or_t() -> @kernel.Thm {
  or_t_c.get()
}

///|
let f_or_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("F_OR")

///|
/// `F_OR`
pub fn f_or() -> @kernel.Thm {
  f_or_c.get()
}

///|
let or_f_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("OR_F")

///|
/// `OR_F`
pub fn or_f() -> @kernel.Thm {
  or_f_c.get()
}

///|
/// T_OR, OR_T, F_OR, OR_F
fn step_7() -> Unit raise {
  match @bool.conjuncts_rule(@bool.spec_all(@theorems.or_clauses())) {
    More(t_or, tail=More(or_t, tail=More(f_or, tail=More(or_f, tail=More(_, tail=Empty))))) => {
      t_or_c.set(t_or)
      or_t_c.set(or_t)
      f_or_c.set(f_or)
      or_f_c.set(or_f)
      ()
    }
    _ => raise @lib.MatchFailure("tscript.ml:266:4")
  }
}

///|
/// `UNDER_DISJ_DISCH`
pub fn under_disj_disch(x60 : @kernel.Term, x61 : @kernel.Thm) -> @kernel.Thm raise {
  let tm = x60
  let th = x61
  try {
    let rewrite = if @basics.is_disj(@equal.lhs(@kernel.concl(th))) {
      if @basics.is_neg(tm) {
        not_imp_eq_or_eq_eq_or_or()
      } else {
        imp_eq_or_eq_eq_or_not_or()
      }
    } else {
      if @basics.is_neg(tm) {
        not_imp_eq_eq_eq_or()
      } else {
        imp_eq_eq_eq_or_not()
      }
    }
    let t62 = @bool.disch(tm, th)
    @equal.conv_rule(@simp.rewr_conv(rewrite), t62)
  } catch {
    Failure(_) => raise Failure("UNDER_DISJ_DISCH")
    e => raise e
  }
}

///|
/// `OVER_DISJ_DISCH`
pub fn over_disj_disch(x63 : @kernel.Term, x64 : @kernel.Thm) -> @kernel.Thm raise {
  let tm = x63
  let th = x64
  try {
    let rewrite = if @basics.is_neg(tm) {
      imp_not_eq_eq_eq_or()
    } else {
      imp_eq_eq_eq_not_or()
    }
    let t65 = @bool.disch(tm, th)
    @equal.conv_rule(@simp.rewr_conv(rewrite), t65)
  } catch {
    Failure(_) => raise Failure("OVER_DISJ_DISCH")
    e => raise e
  }
}

///|
/// `MULTI_DISJ_DISCH`
pub fn multi_disj_disch(x66 : (@list.List[@kernel.Term], @list.List[@kernel.Term]), x67 : @kernel.Thm) -> @kernel.Thm raise {
  let (overs, unders) = x66
  let th = x67
  try {
    let th1 = @lib.itlist(under_disj_disch, unders, th)
    let tm1 = @equal.rhs(@kernel.concl(th1))
    let th2 = if (try {
      @support.is_t(@basics.dest_disj(tm1).0)
    } catch {
      Failure(_) => false
      e => raise e
    }) {
      @equal.conv_rule(@equal.rand_conv(@simp.rewr_conv(t_or())), th1)
    } else {
      if (try {
        @support.is_f(@basics.dest_disj(tm1).0)
      } catch {
        Failure(_) => false
        e => raise e
      }) {
        @equal.conv_rule(@equal.rand_conv(@simp.rewr_conv(f_or())), th1)
      } else {
        th1
      }
    }
    let tm2 = @equal.rhs(@kernel.concl(th2))
    let rule : (@kernel.Thm) -> @kernel.Thm raise = if @support.is_t(tm2) {
      let t68 = @equal.rand_conv(@simp.rewr_conv(or_t()))
      (x69 : @kernel.Thm) => @equal.conv_rule(t68, x69)
    } else {
      fn(x70 : @kernel.Thm) -> @kernel.Thm raise {
        x70
      }
    }
    @lib.itlist(fn(x71 : @kernel.Term, x72 : @kernel.Thm) -> @kernel.Thm raise {
      let tm = x71
      let th_1 = x72
      rule(over_disj_disch(tm, th_1))
    }, overs, th2)
  } catch {
    Failure(_) => raise Failure("MULTI_DISJ_DISCH")
    e => raise e
  }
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
}

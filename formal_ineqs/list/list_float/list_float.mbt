// Translated from upstream Formal_ineqs/list/list_float.hl; edit this file directly.

///|
/// MY_RULE_FLOAT
fn step_1() -> Unit raise {
  let t2 = @simp.pure_rewrite_rule(@list.List([@float_theory.float_of_num(), @float_theory.min_exp_def(), @equal.gsym(@theorems.imp_imp())]))
  my_rule_float_c.set(fn(x4 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x3 : @kernel.Thm) -> @kernel.Thm raise {
      (fn(x1 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.undisch_all(@arith_nat.numerals_to_num(x1))
      })(t2(x3))
    })(@bool.spec_all(x4))
  })
}

///|
let my_rule_float_c : @lib.Cell[(@kernel.Thm) -> @kernel.Thm raise] = @lib.Cell::new("MY_RULE_FLOAT")

///|
/// `MY_RULE_FLOAT`
pub fn my_rule_float(x : @kernel.Thm) -> @kernel.Thm raise {
  (my_rule_float_c.get())(x)
}

///|
/// list_sum
fn step_2() -> Unit raise {
  list_sum_c.set(@pair.new_definition(@term_syntax.parse_term("(list_sum : (List[_], (_) -> Real) -> Real)((list : List[_]), (f : (_) -> Real)) == ITLIST((t1 : _) => (t2 : Real) => f(t1) + t2, list, real_of_num(0))")))
}

///|
let list_sum_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("list_sum")

///|
/// `List_float.list_sum`
pub fn list_sum() -> @kernel.Thm {
  list_sum_c.get()
}

///|
/// list_sum2
fn step_3() -> Unit raise {
  list_sum2_c.set(@pair.new_definition(@term_syntax.parse_term("(list_sum2 : ((_, _) -> Real, List[_], List[_]) -> Real)((f : (_, _) -> Real), (l1 : List[_]), (l2 : List[_])) == ITLIST2((a : _) => (b : _) => (c : Real) => f(a, b) + c, l1, l2, real_of_num(0))")))
}

///|
let list_sum2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("list_sum2")

///|
/// `List_float.list_sum2`
pub fn list_sum2() -> @kernel.Thm {
  list_sum2_c.get()
}

///|
/// error_mul_f2
fn step_4() -> Unit raise {
  error_mul_f2_c.set(@pair.new_definition(@term_syntax.parse_term("(error_mul_f2 : (Real, (Real, Real)) -> Real)((a : Real), (int : (Real, Real))) == a * iabs(int)")))
}

///|
let error_mul_f2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("error_mul_f2")

///|
/// `List_float.error_mul_f2`
pub fn error_mul_f2() -> @kernel.Thm {
  error_mul_f2_c.get()
}

///|
/// error_mul_f1
fn step_5() -> Unit raise {
  error_mul_f1_c.set(@pair.new_definition(@term_syntax.parse_term("(error_mul_f1 : (List[Real], Real, List[(Real, Real)]) -> Real)((w : List[Real]), (x : Real), (list : List[(Real, Real)])) == x * list_sum2(error_mul_f2, w, list)")))
}

///|
let error_mul_f1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("error_mul_f1")

///|
/// `List_float.error_mul_f1`
pub fn error_mul_f1() -> @kernel.Thm {
  error_mul_f1_c.get()
}

///|
/// LIST_SUM_A_EMPTY
fn step_6() -> Unit raise {
  let t5 = @simp.rewrite_tac(@list.List([list_sum(), @lists.itlist()]))
  list_sum_a_empty_c.set(@tactics.prove(@term_syntax.parse_term("list_sum(NIL, (f : (A) -> Real)) == real_of_num(0)"), t5))
}

///|
let list_sum_a_empty_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LIST_SUM_A_EMPTY")

///|
/// `LIST_SUM_A_EMPTY` (not in the signature of its module)
pub fn list_sum_a_empty() -> @kernel.Thm {
  list_sum_a_empty_c.get()
}

///|
/// LIST_SUM_A_H
fn step_7() -> Unit raise {
  let t6 = @simp.rewrite_tac(@list.List([list_sum(), @lists.itlist(), @calc_int.real_add_rid()]))
  list_sum_a_h_c.set(@tactics.prove(@term_syntax.parse_term("list_sum([(h : A)], (f : (A) -> Real)) == f(h)"), t6))
}

///|
let list_sum_a_h_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LIST_SUM_A_H")

///|
/// `LIST_SUM_A_H` (not in the signature of its module)
pub fn list_sum_a_h() -> @kernel.Thm {
  list_sum_a_h_c.get()
}

///|
/// LIST_SUM_A_CONS
fn step_8() -> Unit raise {
  let t7 = @simp.rewrite_tac(@list.List([list_sum(), @lists.itlist()]))
  list_sum_a_cons_c.set(@tactics.prove(@term_syntax.parse_term("list_sum(CONS((h : A), (t : List[A])), (f : (A) -> Real)) == f(h) + list_sum(t, f)"), t7))
}

///|
let list_sum_a_cons_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LIST_SUM_A_CONS")

///|
/// `LIST_SUM_A_CONS` (not in the signature of its module)
pub fn list_sum_a_cons() -> @kernel.Thm {
  list_sum_a_cons_c.get()
}

///|
/// `list_sum_conv`
pub fn list_sum_conv(x8 : (@kernel.Term) -> @kernel.Thm raise, x9 : @kernel.Term) -> @kernel.Thm raise {
  let f_conv = x8
  let tm = x9
  let (ltm, f_tm) = @kernel.dest_comb(tm)
  let list_tm = @kernel.rand(ltm)
  let list_ty = @kernel.type_of(list_tm)
  let f_ty = @kernel.type_of(f_tm)
  let ty = (fn(x11 : (String, @list.List[@kernel.HolType])) -> @kernel.HolType raise {
    @lib.hd((fn(x10 : (String, @list.List[@kernel.HolType])) -> @list.List[@kernel.HolType] raise {
      x10.1
    })(x11))
  })(@kernel.dest_type(list_ty))
  let f_var = @kernel.mk_var("f", f_ty)
  let h_var = @kernel.mk_var("h", ty)
  let t_var = @kernel.mk_var("t", list_ty)
  let inst_t : (@kernel.Thm) -> @kernel.Thm raise = fn(x15 : @kernel.Thm) -> @kernel.Thm raise {
    ((x12 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f_tm, f_var)]), x12))((fn(x14 : @kernel.Thm) -> @kernel.Thm raise {
      ((x13 : @kernel.Thm) => @kernel.inst_type(@list.List([(ty, @kernel.aty)]), x13))(x14)
    })(x15))
  }
  let list_sum_h = inst_t(list_sum_a_h())
  let list_sum_cons = inst_t(list_sum_a_cons())
  fn list_sum_conv_raw(x16 : @kernel.Term, x17 : @kernel.Term) -> @kernel.Thm raise {
    let h_tm = x16
    let t_tm = x17
    if @kernel.is_comb(t_tm) {
      let (h_tm_p, t_tm_p) = @kernel.dest_comb(t_tm)
      let th0 = @kernel.inst_rule(@list.List([(h_tm, h_var), (t_tm, t_var)]), list_sum_cons)
      let (ltm_1, _) = @kernel.dest_comb(@kernel.rand(@kernel.concl(th0)))
      let (plus_op, fh_tm) = @kernel.dest_comb(ltm_1)
      let f_th = f_conv(fh_tm)
      let th1 = list_sum_conv_raw(@kernel.rand(h_tm_p), t_tm_p)
      let th2 = @kernel.mk_comb_rule(@equal.ap_term(plus_op, f_th), th1)
      @kernel.trans(th0, th2)
    } else {
      let th0_1 = @kernel.inst_rule(@list.List([(h_tm, h_var)]), list_sum_h)
      let f_th_1 = f_conv(@kernel.rand(@kernel.concl(th0_1)))
      @kernel.trans(th0_1, f_th_1)
    }
  }
  if @kernel.is_comb(list_tm) {
    let (h_tm_1, t_tm_1) = @kernel.dest_comb(list_tm)
    list_sum_conv_raw(@kernel.rand(h_tm_1), t_tm_1)
  } else {
    inst_t(list_sum_a_empty())
  }
}

///|
/// LIST_SUM2_0_LE'
fn step_9() -> Unit raise {
  let t19 = @simp.rewrite_tac(@list.List([list_sum2(), @lists.itlist2(), @realax.real_le_refl()]))
  let t20 = (@term_syntax.parse_term("list_sum2((f : (A, B) -> Real), NIL, NIL) <= real_of_num(0)"), t19)
  list_sum2_0_le_p_c.set(my_rule_float((fn(x18 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x18.0, x18.1)
  })(t20)))
}

///|
let list_sum2_0_le_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LIST_SUM2_0_LE'")

///|
/// `LIST_SUM2_0_LE'` (not in the signature of its module)
pub fn list_sum2_0_le_p() -> @kernel.Thm {
  list_sum2_0_le_p_c.get()
}

///|
/// LIST_SUM2_1_LE'
fn step_10() -> Unit raise {
  let t22 = @simp.rewrite_tac(@list.List([list_sum2(), @lists.itlist2(), @calc_int.real_add_rid()]))
  let t23 = (@term_syntax.parse_term("(f : (A, B) -> Real)((h1 : A), (h2 : B)) <= (x : Real) → list_sum2(f, [h1], [h2]) <= x"), t22)
  list_sum2_1_le_p_c.set(my_rule_float((fn(x21 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x21.0, x21.1)
  })(t23)))
}

///|
let list_sum2_1_le_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LIST_SUM2_1_LE'")

///|
/// `LIST_SUM2_1_LE'` (not in the signature of its module)
pub fn list_sum2_1_le_p() -> @kernel.Thm {
  list_sum2_1_le_p_c.get()
}

///|
/// LIST_SUM2_LE'
fn step_11() -> Unit raise {
  let t27 = @simp.asm_simp_tac(@list.List([@real.real_le_add2()]))
  let t26 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real) + (y : Real)"))
  let t25 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t28 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([list_sum2(), @lists.itlist2()])), @tactics.strip_tac), t25), t26), t27)
  let t29 = (@term_syntax.parse_term("(f : (A, B) -> Real)((h1 : A), (h2 : B)) <= (x : Real) && list_sum2(f, (t1 : List[A]), (t2 : List[B])) <= (y : Real) && x + y <= (z : Real) → list_sum2(f, CONS(h1, t1), CONS(h2, t2)) <= z"), t28)
  list_sum2_le_p_c.set(my_rule_float((fn(x24 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x24.0, x24.1)
  })(t29)))
}

///|
let list_sum2_le_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LIST_SUM2_LE'")

///|
/// `LIST_SUM2_LE'` (not in the signature of its module)
pub fn list_sum2_le_p() -> @kernel.Thm {
  list_sum2_le_p_c.get()
}

///|
/// `list_sum2_le_conv`
pub fn list_sum2_le_conv(x30 : Int64, x31 : (Int64) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise, x32 : @kernel.Term) -> @kernel.Thm raise {
  let pp = x30
  let f_le_conv = x31
  let tm = x32
  let (ltm, list2_tm) = @kernel.dest_comb(tm)
  let (ltm2, list1_tm) = @kernel.dest_comb(ltm)
  let f_tm = @kernel.rand(ltm2)
  let list1_ty = @kernel.type_of(list1_tm)
  let list2_ty = @kernel.type_of(list2_tm)
  let f_ty = @kernel.type_of(f_tm)
  let ty1 = (fn(x34 : (String, @list.List[@kernel.HolType])) -> @kernel.HolType raise {
    @lib.hd((fn(x33 : (String, @list.List[@kernel.HolType])) -> @list.List[@kernel.HolType] raise {
      x33.1
    })(x34))
  })(@kernel.dest_type(list1_ty))
  let ty2 = (fn(x36 : (String, @list.List[@kernel.HolType])) -> @kernel.HolType raise {
    @lib.hd((fn(x35 : (String, @list.List[@kernel.HolType])) -> @list.List[@kernel.HolType] raise {
      x35.1
    })(x36))
  })(@kernel.dest_type(list2_ty))
  let f_var = @kernel.mk_var("f", f_ty)
  let t37 = @kernel.mk_var("t1", list1_ty)
  let (h1_var, t1_var) = (@kernel.mk_var("h1", ty1), t37)
  let t38 = @kernel.mk_var("t2", list2_ty)
  let (h2_var, t2_var) = (@kernel.mk_var("h2", ty2), t38)
  let inst_t : (@kernel.Thm) -> @kernel.Thm raise = fn(x42 : @kernel.Thm) -> @kernel.Thm raise {
    ((x39 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f_tm, f_var)]), x39))((fn(x41 : @kernel.Thm) -> @kernel.Thm raise {
      ((x40 : @kernel.Thm) => @kernel.inst_type(@list.List([(ty1, @kernel.aty), (ty2, @basics.bty)]), x40))(x41)
    })(x42))
  }
  let t43 = inst_t(list_sum2_le_p())
  let t44 = inst_t(list_sum2_1_le_p())
  let (list2_0, list2_1, list2_le) = (inst_t(list_sum2_0_le_p()), t44, t43)
  fn rec_conv(x45 : @kernel.Term, x46 : @kernel.Term) -> @kernel.Thm raise {
    let list1_tm_1 = x45
    let list2_tm_1 = x46
    if @kernel.is_comb(list1_tm_1) {
      let (h1_tm, t1_tm) = @basics.dest_cons(list1_tm_1)
      let (h2_tm, t2_tm) = @basics.dest_cons(list2_tm_1)
      let f_le_th = f_le_conv(pp)(h1_tm)(h2_tm)
      let x_tm = @kernel.rand((fn(x47 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x47)
      })(f_le_th))
      let inst0 : (@kernel.Thm) -> @kernel.Thm raise = (x48 : @kernel.Thm) => @kernel.inst_rule(@list.List([(h1_tm, h1_var), (h2_tm, h2_var), (x_tm, @misc_vars.x_var_real())]), x48)
      if @kernel.is_comb(t1_tm) {
        let sum2_t_th = rec_conv(t1_tm, t2_tm)
        let y_tm = @kernel.rand((fn(x49 : @kernel.Thm) -> @kernel.Term raise {
          @kernel.concl(x49)
        })(sum2_t_th))
        let xy_th = @arith_float.float_add_hi_v1(pp)(x_tm)(y_tm)
        let z_tm = @kernel.rand((fn(x50 : @kernel.Thm) -> @kernel.Term raise {
          @kernel.concl(x50)
        })(xy_th))
        (fn(x57 : @kernel.Thm) -> @kernel.Thm raise {
          (fn(x55 : @kernel.Thm) -> @kernel.Thm raise {
            (fn(x53 : @kernel.Thm) -> @kernel.Thm raise {
              ((x51 : @kernel.Thm) => @misc_functions.my_prove_hyp(xy_th, x51))(((x52 : @kernel.Thm) => @misc_functions.my_prove_hyp(sum2_t_th, x52))(x53))
            })(((x54 : @kernel.Thm) => @misc_functions.my_prove_hyp(f_le_th, x54))(x55))
          })(((x56 : @kernel.Thm) => @kernel.inst_rule(@list.List([(y_tm, @misc_vars.y_var_real()), (z_tm, @misc_vars.z_var_real()), (t1_tm, t1_var), (t2_tm, t2_var)]), x56))(x57))
        })(inst0(list2_le))
      } else {
        if @kernel.is_comb(t2_tm) {
          raise Failure(("sum2_le_conv: t1 = []; t2 = " + @printer.string_of_term(t2_tm)))
        } else {
          ((x58 : @kernel.Thm) => @misc_functions.my_prove_hyp(f_le_th, x58))(inst0(list2_1))
        }
      }
    } else {
      if @kernel.is_comb(list2_tm_1) {
        raise Failure(("sum2_le_conv: list1 = []; list2 = " + @printer.string_of_term(list2_tm_1)))
      } else {
        list2_0
      }
    }
  }
  rec_conv(list1_tm, list2_tm)
}

///|
/// ERROR_MUL_F2'
fn step_12() -> Unit raise {
  error_mul_f2_p_c.set(@equal.sym(my_rule_float(error_mul_f2())))
}

///|
let error_mul_f2_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ERROR_MUL_F2'")

///|
/// `ERROR_MUL_F2'` (not in the signature of its module)
pub fn error_mul_f2_p() -> @kernel.Thm {
  error_mul_f2_p_c.get()
}

///|
/// `rewrite_lhs`
pub fn rewrite_lhs(x59 : @kernel.Thm, x60 : @kernel.Thm) -> @kernel.Thm raise {
  let eq_th = x59
  let th = x60
  let (ltm, rhs) = @kernel.dest_comb(@kernel.concl(th))
  let th0 = @equal.ap_thm(@equal.ap_term(@kernel.rator(ltm), eq_th), rhs)
  @kernel.eq_mp(th0, th)
}

///|
/// `error_mul_f2_le_conv`
pub fn error_mul_f2_le_conv(x61 : Int64, x62 : @kernel.Term, x63 : @kernel.Term) -> @kernel.Thm raise {
  let pp = x61
  let tm1 = x62
  let tm2 = x63
  let eq_th = @kernel.inst_rule(@list.List([(tm1, @misc_vars.a_var_real()), (tm2, @misc_vars.int_var())]), error_mul_f2_p())
  let iabs_th = @more_float.float_iabs(tm2)
  let iabs_tm = @kernel.rand((fn(x64 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x64)
  })(iabs_th))
  let mul_th = @arith_float.float_mul_hi_v1(pp)(tm1)(iabs_tm)
  let th0 = @equal.ap_term(@kernel.mk_comb(@misc_vars.mul_op_real(), tm1), iabs_th)
  let t65 = @kernel.rand(@kernel.concl(mul_th))
  let th1 = @equal.ap_thm(@equal.ap_term(@misc_vars.le_op_real(), th0), t65)
  let le_th = @kernel.eq_mp(@equal.sym(th1), mul_th)
  rewrite_lhs(eq_th, le_th)
}

///|
/// ERROR_MUL_F2_LEMMA'
fn step_13() -> Unit raise {
  let t67 = @simp.asm_rewrite_tac(@list.List([]))
  let t68 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([error_mul_f2()])), @tactics.strip_tac), t67)
  let t69 = (@term_syntax.parse_term("iabs((int : (Real, Real))) == (x : Real) && (a : Real) * x <= (y : Real) → error_mul_f2(a, int) <= y"), t68)
  error_mul_f2_lemma_p_c.set(my_rule_float((fn(x66 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x66.0, x66.1)
  })(t69)))
}

///|
let error_mul_f2_lemma_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ERROR_MUL_F2_LEMMA'")

///|
/// `ERROR_MUL_F2_LEMMA'` (not in the signature of its module)
pub fn error_mul_f2_lemma_p() -> @kernel.Thm {
  error_mul_f2_lemma_p_c.get()
}

///|
/// `error_mul_f2_le_conv2`
pub fn error_mul_f2_le_conv2(x70 : Int64, x71 : @kernel.Term, x72 : @kernel.Term) -> @kernel.Thm raise {
  let pp = x70
  let tm1 = x71
  let tm2 = x72
  let iabs_th = @more_float.float_iabs(tm2)
  let x_tm = @kernel.rand((fn(x73 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x73)
  })(iabs_th))
  let mul_th = @arith_float.float_mul_hi_v1(pp)(tm1)(x_tm)
  let y_tm = @kernel.rand((fn(x74 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x74)
  })(mul_th))
  (fn(x77 : @kernel.Thm) -> @kernel.Thm raise {
    ((x75 : @kernel.Thm) => @misc_functions.my_prove_hyp(iabs_th, x75))(((x76 : @kernel.Thm) => @misc_functions.my_prove_hyp(mul_th, x76))(x77))
  })(((x78 : @kernel.Thm) => @kernel.inst_rule(@list.List([(tm2, @misc_vars.int_var()), (tm1, @misc_vars.a_var_real()), (x_tm, @misc_vars.x_var_real()), (y_tm, @misc_vars.y_var_real())]), x78))(error_mul_f2_lemma_p()))
}

///|
/// ERROR_MUL_F1_LEMMA'
fn step_14() -> Unit raise {
  let t80 = @simp.rewrite_tac(@list.List([error_mul_f1()]))
  let t81 = (@term_syntax.parse_term("(x : Real) * list_sum2(error_mul_f2, (w : List[Real]), (list : List[(Real, Real)])) <= (z : Real) → error_mul_f1(w, x, list) <= z"), t80)
  error_mul_f1_lemma_p_c.set(my_rule_float((fn(x79 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x79.0, x79.1)
  })(t81)))
}

///|
let error_mul_f1_lemma_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ERROR_MUL_F1_LEMMA'")

///|
/// `ERROR_MUL_F1_LEMMA'` (not in the signature of its module)
pub fn error_mul_f1_lemma_p() -> @kernel.Thm {
  error_mul_f1_lemma_p_c.get()
}

///|
/// list_sum2_error2_const
fn step_15() -> Unit raise {
  list_sum2_error2_const_c.set(@term_syntax.parse_term("list_sum2(error_mul_f2)"))
}

///|
let list_sum2_error2_const_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("list_sum2_error2_const")

///|
/// `list_sum2_error2_const` (not in the signature of its module)
pub fn list_sum2_error2_const() -> @kernel.Term {
  list_sum2_error2_const_c.get()
}

///|
/// w_var_list
fn step_16() -> Unit raise {
  w_var_list_c.set(@term_syntax.parse_term("(w : List[Real])"))
}

///|
let w_var_list_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("w_var_list")

///|
/// `w_var_list` (not in the signature of its module)
pub fn w_var_list() -> @kernel.Term {
  w_var_list_c.get()
}

///|
/// list_var
fn step_17() -> Unit raise {
  list_var_c.set(@term_syntax.parse_term("(list : List[(Real, Real)])"))
}

///|
let list_var_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("list_var")

///|
/// `list_var` (not in the signature of its module)
pub fn list_var() -> @kernel.Term {
  list_var_c.get()
}

///|
/// `error_mul_f1_le_conv`
pub fn error_mul_f1_le_conv(x82 : @kernel.Term, x83 : Int64, x84 : @kernel.Term, x85 : @kernel.Term) -> @kernel.Thm raise {
  let w_tm = x82
  let pp = x83
  let x_tm = x84
  let list_tm = x85
  let sum2_tm = @basics.mk_binop(list_sum2_error2_const(), w_tm, list_tm)
  let sum2_le_th = list_sum2_le_conv(pp, fn(x86 : Int64) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise {
    fn(x87 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      fn(x88 : @kernel.Term) -> @kernel.Thm raise {
        error_mul_f2_le_conv2(x86, x87, x88)
      }
    }
  }, sum2_tm)
  let ineq_th = @more_float.mul_ineq_pos_const_hi_v1(pp, x_tm, sum2_le_th)
  let z_tm = @kernel.rand((fn(x89 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x89)
  })(ineq_th))
  ((x90 : @kernel.Thm) => @misc_functions.my_prove_hyp(ineq_th, x90))(((x91 : @kernel.Thm) => @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real()), (z_tm, @misc_vars.z_var_real()), (w_tm, w_var_list()), (list_tm, list_var())]), x91))(error_mul_f1_lemma_p()))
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
}

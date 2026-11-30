// Translated from upstream Formal_ineqs/taylor/m_taylor_arith.hl; edit this file directly.

///|
/// abs_tm
fn step_1() -> Unit raise {
  abs_tm_c.set(@term_syntax.parse_term("real_abs"))
}

///|
let abs_tm_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("abs_tm")

///|
/// `M_taylor_arith.abs_tm`
pub fn abs_tm() -> @kernel.Term {
  abs_tm_c.get()
}

///|
/// pow_tm
fn step_2() -> Unit raise {
  pow_tm_c.set(@term_syntax.parse_term("real_pow"))
}

///|
let pow_tm_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("pow_tm")

///|
/// `M_taylor_arith.pow_tm`
pub fn pow_tm() -> @kernel.Term {
  pow_tm_c.get()
}

///|
/// sqrt_tm
fn step_3() -> Unit raise {
  sqrt_tm_c.set(@term_syntax.parse_term("sqrt"))
}

///|
let sqrt_tm_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("sqrt_tm")

///|
/// `M_taylor_arith.sqrt_tm`
pub fn sqrt_tm() -> @kernel.Term {
  sqrt_tm_c.get()
}

///|
/// exp_tm
fn step_4() -> Unit raise {
  exp_tm_c.set(@term_syntax.parse_term("exp"))
}

///|
let exp_tm_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("exp_tm")

///|
/// `M_taylor_arith.exp_tm`
pub fn exp_tm() -> @kernel.Term {
  exp_tm_c.get()
}

///|
/// log_tm
fn step_5() -> Unit raise {
  log_tm_c.set(@term_syntax.parse_term("log"))
}

///|
let log_tm_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("log_tm")

///|
/// `M_taylor_arith.log_tm`
pub fn log_tm() -> @kernel.Term {
  log_tm_c.get()
}

///|
/// atn_tm
fn step_6() -> Unit raise {
  atn_tm_c.set(@term_syntax.parse_term("atn"))
}

///|
let atn_tm_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("atn_tm")

///|
/// `M_taylor_arith.atn_tm`
pub fn atn_tm() -> @kernel.Term {
  atn_tm_c.get()
}

///|
/// acs_tm
fn step_7() -> Unit raise {
  acs_tm_c.set(@term_syntax.parse_term("acs"))
}

///|
let acs_tm_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("acs_tm")

///|
/// `M_taylor_arith.acs_tm`
pub fn acs_tm() -> @kernel.Term {
  acs_tm_c.get()
}

///|
/// asn_tm
fn step_8() -> Unit raise {
  asn_tm_c.set(@term_syntax.parse_term("asn"))
}

///|
let asn_tm_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("asn_tm")

///|
/// `M_taylor_arith.asn_tm`
pub fn asn_tm() -> @kernel.Term {
  asn_tm_c.get()
}

///|
/// sin_tm
fn step_9() -> Unit raise {
  sin_tm_c.set(@term_syntax.parse_term("sin"))
}

///|
let sin_tm_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("sin_tm")

///|
/// `M_taylor_arith.sin_tm`
pub fn sin_tm() -> @kernel.Term {
  sin_tm_c.get()
}

///|
/// cos_tm
fn step_10() -> Unit raise {
  cos_tm_c.set(@term_syntax.parse_term("cos"))
}

///|
let cos_tm_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("cos_tm")

///|
/// `M_taylor_arith.cos_tm`
pub fn cos_tm() -> @kernel.Term {
  cos_tm_c.get()
}

///|
/// matan_tm
fn step_11() -> Unit raise {
  matan_tm_c.set(@term_syntax.parse_term("matan"))
}

///|
let matan_tm_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("matan_tm")

///|
/// `M_taylor_arith.matan_tm`
pub fn matan_tm() -> @kernel.Term {
  matan_tm_c.get()
}

///|
/// `binary_beta_gen_eq`
pub fn binary_beta_gen_eq(x1 : @kernel.Term, x2 : @kernel.Term, x3 : @kernel.Term, x4 : @kernel.Term) -> @kernel.Thm raise {
  let f1_tm = x1
  let f2_tm = x2
  let x_var = x3
  let op_tm = x4
  let t5 = @kernel.mk_comb(f2_tm, x_var)
  let (beta_tm1, beta_tm2) = (@kernel.mk_comb(f1_tm, x_var), t5)
  let beta_th1 = if @kernel.is_abs(f1_tm) {
    @kernel.beta(beta_tm1)
  } else {
    @kernel.refl(beta_tm1)
  }
  let beta_th2 = if @kernel.is_abs(f2_tm) {
    @kernel.beta(beta_tm2)
  } else {
    @kernel.refl(beta_tm2)
  }
  @kernel.abs_rule(x_var, @kernel.mk_comb_rule(@equal.ap_term(op_tm, beta_th1), beta_th2))
}

///|
/// `unary_beta_gen_eq`
pub fn unary_beta_gen_eq(x6 : @kernel.Term, x7 : @kernel.Term, x8 : @kernel.Term) -> @kernel.Thm raise {
  let f_tm = x6
  let x_var = x7
  let op_tm = x8
  let beta_tm = @kernel.mk_comb(f_tm, x_var)
  let beta_th = if @kernel.is_abs(f_tm) {
    @kernel.beta(beta_tm)
  } else {
    @kernel.refl(beta_tm)
  }
  @kernel.abs_rule(x_var, @equal.ap_term(op_tm, beta_th))
}

///|
/// `pow_beta_gen_eq`
pub fn pow_beta_gen_eq(x9 : @kernel.Term, x10 : @kernel.Term, x11 : @kernel.Term) -> @kernel.Thm raise {
  let f_tm = x9
  let x_var = x10
  let n_tm = x11
  let beta_tm = @kernel.mk_comb(f_tm, x_var)
  let beta_th = if @kernel.is_abs(f_tm) {
    @kernel.beta(beta_tm)
  } else {
    @kernel.refl(beta_tm)
  }
  @kernel.abs_rule(x_var, @equal.ap_thm(@equal.ap_term(pow_tm(), beta_th), n_tm))
}

///|
/// `m_taylor_interval_norm`
pub fn m_taylor_interval_norm(x12 : @kernel.Thm, x13 : @kernel.Thm) -> @kernel.Thm raise {
  let th = x12
  let eq_th = x13
  let (lhs1, d2f) = @kernel.dest_comb(@kernel.concl(th))
  let (lhs2, d1f) = @kernel.dest_comb(lhs1)
  let (lhs3, d0f) = @kernel.dest_comb(lhs2)
  let (lhs4, w) = @kernel.dest_comb(lhs3)
  let (lhs5, y) = @kernel.dest_comb(lhs4)
  let (lhs6, domain) = @kernel.dest_comb(lhs5)
  let m_taylor = @kernel.rator(lhs6)
  let th0 = @equal.ap_term(m_taylor, eq_th)
  let th1 = @equal.ap_thm(@equal.ap_thm(@equal.ap_thm(@equal.ap_thm(@equal.ap_thm(@equal.ap_thm(th0, domain), y), w), d0f), d1f), d2f)
  @kernel.eq_mp(th1, th)
}

///|
/// MK_M_LIN_APPROX'
fn step_12() -> Unit raise {
  let t14 = @drule.match_mp(@theorems.eq_imp())
  mk_m_lin_approx_p_c.set((fn(x16 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x15 : @kernel.Thm) -> @kernel.Thm raise {
      @more_float.rule(t14(x15))
    })(@equal.sym(x16))
  })(@bool.spec_all(@multivariate_taylor_compiled.m_lin_approx())))
}

///|
let mk_m_lin_approx_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MK_M_LIN_APPROX'")

///|
/// `M_taylor_arith.MK_M_LIN_APPROX'`
pub fn mk_m_lin_approx_p() -> @kernel.Thm {
  mk_m_lin_approx_p_c.get()
}

///|
/// DEST_M_LIN_APPROX'
fn step_13() -> Unit raise {
  dest_m_lin_approx_p_c.set(@m_taylor.my_rule_num(@multivariate_taylor_compiled.m_lin_approx()))
}

///|
let dest_m_lin_approx_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DEST_M_LIN_APPROX'")

///|
/// `M_taylor_arith.DEST_M_LIN_APPROX'`
pub fn dest_m_lin_approx_p() -> @kernel.Thm {
  dest_m_lin_approx_p_c.get()
}

///|
/// `m_lin_approx_components`
pub fn m_lin_approx_components(x17 : Int64, x18 : @kernel.Thm) -> ((@kernel.Thm, @kernel.Thm, @kernel.Thm)) raise {
  let n = x17
  let m_lin_th = x18
  let (f_tm, x_tm, f_bounds, d_bounds_list) = @m_taylor.dest_lin_approx(@kernel.concl(m_lin_th))
  let ty = @lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n))
  let f_var = @kernel.mk_var("f", @kernel.type_of(f_tm))
  let x_var = @kernel.mk_var("x", @kernel.type_of(x_tm))
  let th0 = ((x19 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f_tm, f_var), (x_tm, x_var), (f_bounds, @misc_vars.f_bounds_var()), (d_bounds_list, @misc_vars.df_bounds_list_var())]), x19))(((x20 : @kernel.Thm) => @m_taylor.inst_first_type_var(ty, x20))(dest_m_lin_approx_p()))
  let th1 = @kernel.eq_mp(th0, m_lin_th)
  match @bool.conjuncts_rule(th1) {
    More(r1, tail=More(r2, tail=More(r3, tail=Empty))) => (r1, r2, r3)
    _ => raise Failure("no match")
  }
}

///|
/// ALL_N_EMPTY'
fn step_14() -> Unit raise {
  let t21 = @simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.all_n()]))
  all_n_empty_p_c.set(@tactics.prove(@term_syntax.parse_term("all_n((n : Num), NIL, (s : (Num, A) -> Bool))"), t21))
}

///|
let all_n_empty_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ALL_N_EMPTY'")

///|
/// `M_taylor_arith.ALL_N_EMPTY'`
pub fn all_n_empty_p() -> @kernel.Thm {
  all_n_empty_p_c.get()
}

///|
/// ALL_N_CONS_IMP'
fn step_15() -> Unit raise {
  let t23 = @simp.simp_tac(@list.List([@multivariate_taylor_compiled.all_n()]))
  let t24 = (@term_syntax.parse_term("SUC((n : Num)) == (m : Num) && (s : (Num, A) -> Bool)(n, (x : A)) → all_n(m, (t : List[A]), s) == all_n(n, CONS(x, t), s)"), t23)
  all_n_cons_imp_p_c.set(@m_taylor.my_rule((fn(x22 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x22.0, x22.1)
  })(t24)))
}

///|
let all_n_cons_imp_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ALL_N_CONS_IMP'")

///|
/// `M_taylor_arith.ALL_N_CONS_IMP'`
pub fn all_n_cons_imp_p() -> @kernel.Thm {
  all_n_cons_imp_p_c.get()
}

///|
/// ALL_N_CONS_EQ'
fn step_16() -> Unit raise {
  let t26 = @simp.simp_tac(@list.List([@multivariate_taylor_compiled.all_n()]))
  let t27 = (@term_syntax.parse_term("SUC((n : Num)) == (m : Num) → all_n(n, CONS((x : A), (t : List[A])), (s : (Num, A) -> Bool)) == (s(n, x) && all_n(m, t, s))"), t26)
  all_n_cons_eq_p_c.set(@m_taylor.my_rule((fn(x25 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x25.0, x25.1)
  })(t27)))
}

///|
let all_n_cons_eq_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ALL_N_CONS_EQ'")

///|
/// `M_taylor_arith.ALL_N_CONS_EQ'`
pub fn all_n_cons_eq_p() -> @kernel.Thm {
  all_n_cons_eq_p_c.get()
}

///|
/// `dest_all_n`
pub fn dest_all_n(x28 : @kernel.Term) -> ((@kernel.Term, @kernel.Term, @kernel.Term)) raise {
  let all_n_tm = x28
  let (ltm, s_tm) = @kernel.dest_comb(all_n_tm)
  let (ltm2, list_tm) = @kernel.dest_comb(ltm)
  (@kernel.rand(ltm2), list_tm, s_tm)
}

///|
/// `all_n_components`
pub fn all_n_components(x29 : @kernel.Thm) -> ((@list.List[@kernel.Thm], @list.List[@kernel.Thm])) raise {
  let all_n_th = x29
  let (n_tm, list_tm, s_tm) = dest_all_n(@kernel.concl(all_n_th))
  let list_ty = @kernel.type_of(list_tm)
  let ty = (fn(x31 : (String, @list.List[@kernel.HolType])) -> @kernel.HolType raise {
    @lib.hd((fn(x30 : (String, @list.List[@kernel.HolType])) -> @list.List[@kernel.HolType] raise {
      x30.1
    })(x31))
  })(@kernel.dest_type(list_ty))
  let s_var = @kernel.mk_var("s", @kernel.type_of(s_tm))
  let x_var = @kernel.mk_var("x", ty)
  let t_var = @kernel.mk_var("t", list_ty)
  let all_n_cons_th = ((x32 : @kernel.Thm) => @kernel.inst_rule(@list.List([(s_tm, s_var)]), x32))((fn(x34 : @kernel.Thm) -> @kernel.Thm raise {
    ((x33 : @kernel.Thm) => @kernel.inst_type(@list.List([(ty, @kernel.aty)]), x33))(x34)
  })(all_n_cons_eq_p()))
  fn get_components(x35 : @kernel.Term, x36 : @kernel.Term, x37 : @kernel.Thm) -> ((@list.List[@kernel.Thm], @list.List[@kernel.Thm])) raise {
    let n_tm_1 = x35
    let list_tm_1 = x36
    let all_n_th_1 = x37
    if @kernel.is_const(list_tm_1) {
      (@list.List([]), @list.List([]))
    } else {
      let (x_tm, t_tm) = @basics.dest_cons(list_tm_1)
      let suc_th = @arith_nat.raw_suc_conv_hash(@kernel.mk_comb(@misc_vars.suc_op_num(), n_tm_1))
      let m_tm = @kernel.rand(@kernel.concl(suc_th))
      let th0 = @kernel.inst_rule(@list.List([(n_tm_1, @misc_vars.n_var_num()), (m_tm, @misc_vars.m_var_num()), (x_tm, x_var), (t_tm, t_var)]), all_n_cons_th)
      let th1 = @misc_functions.my_prove_hyp(suc_th, th0)
      let th2 = @kernel.eq_mp(th1, all_n_th_1)
      let t38 = @bool.conjunct2(th2)
      let (snx_th, all_m_th) = (@bool.conjunct1(th2), t38)
      let (comps, suc_list) = get_components(m_tm, t_tm, all_m_th)
      (comps.prepend(snx_th), suc_list.prepend(suc_th))
    }
  }
  get_components(n_tm, list_tm, all_n_th)
}

///|
/// `build_all_n`
pub fn build_all_n(x39 : @list.List[@kernel.Thm], x40 : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
  let ths = x39
  let suc_ths = x40
  let tm0 = (fn(x41 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x41)
  })(@lib.hd(ths))
  let (lhs, rhs) = @kernel.dest_comb(tm0)
  let s_tm = @kernel.rator(lhs)
  let ty = @kernel.type_of(rhs)
  let list_ty = @kernel.mk_type("list", @list.List([ty]))
  let s_var = @kernel.mk_var("s", @kernel.type_of(s_tm))
  let x_var = @kernel.mk_var("x", ty)
  let t_var = @kernel.mk_var("t", list_ty)
  let m_tm = (fn(x43 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.rand((fn(x42 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x42)
    })(x43))
  })(@lib.hd(suc_ths))
  let empty_th = ((x44 : @kernel.Thm) => @kernel.inst_rule(@list.List([(s_tm, s_var), (m_tm, @misc_vars.n_var_num())]), x44))((fn(x46 : @kernel.Thm) -> @kernel.Thm raise {
    ((x45 : @kernel.Thm) => @kernel.inst_type(@list.List([(ty, @kernel.aty)]), x45))(x46)
  })(all_n_empty_p()))
  let cons_th = ((x47 : @kernel.Thm) => @kernel.inst_rule(@list.List([(s_tm, s_var)]), x47))((fn(x49 : @kernel.Thm) -> @kernel.Thm raise {
    ((x48 : @kernel.Thm) => @kernel.inst_type(@list.List([(ty, @kernel.aty)]), x48))(x49)
  })(all_n_cons_imp_p()))
  let build : (@kernel.Thm) -> ((@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise) raise = fn(x50 : @kernel.Thm) -> ((@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise) raise {
    let suc_th = x50
    fn(x51 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
      let s_th = x51
      fn(x52 : @kernel.Thm) -> @kernel.Thm raise {
        let th = x52
        let t_tm = (fn(x53 : @kernel.Term) -> @kernel.Term raise {
          @kernel.rand(@kernel.rator(x53))
        })((fn(x54 : @kernel.Thm) -> @kernel.Term raise {
          @kernel.concl(x54)
        })(th))
        let x_tm = @kernel.rand(@kernel.concl(s_th))
        let (lhs_1, m_tm_1) = @kernel.dest_eq(@kernel.concl(suc_th))
        let n_tm = @kernel.rand(lhs_1)
        let th_p = @kernel.inst_rule(@list.List([(n_tm, @misc_vars.n_var_num()), (m_tm_1, @misc_vars.m_var_num()), (x_tm, x_var), (t_tm, t_var)]), cons_th)
        @kernel.eq_mp(@misc_functions.my_prove_hyp(s_th, @misc_functions.my_prove_hyp(suc_th, th_p)), th)
      }
    }
  }
  @lib.rev_itlist2(fn(x55 : @kernel.Thm, x56 : @kernel.Thm, x57 : @kernel.Thm) -> @kernel.Thm raise {
    let s58 = build(x55)
    let s59 = s58(x56)
    s59(x57)
  }, suc_ths, ths, empty_th)
}

///|
/// `gen_all_n_th`
pub fn gen_all_n_th(x60 : Int64) -> @kernel.Thm raise {
  let m = x60
  let a_vars = @lib.map(fn(x61 : Int64) -> @kernel.Term raise {
    let i = x61
    @kernel.mk_var(("a" + Int64::to_string(i)), @kernel.aty)
  }, @lib.range(1L, m))
  let list_tm = @lists.mk_list(a_vars, @kernel.aty)
  let t63 = @term_syntax.parse_term("(s : (Num, A) -> Bool)")
  let t62 = @term_syntax.parse_term("1")
  let all_tm = @kernel.mk_comb(@basics.mk_binop(@term_syntax.parse_term("(all_n : (Num, List[A], (Num, A) -> Bool) -> Bool)"), t62, list_tm), t63)
  let t66 = @simp.rewrite_conv(@list.List([@multivariate_taylor_compiled.all_n()]))(all_tm)
  (fn(x64 : @kernel.Thm) -> @kernel.Thm raise {
    @equal.sym(@m_taylor.my_rule_num(x64))
  })(((x65 : @kernel.Thm) => @equal.conv_rule(@calc_num.num_reduce_conv, x65))(t66))
}

///|
/// all_n_array
fn step_17() -> Unit raise {
  all_n_array_c.set(@lib.array_init((@m_taylor.max_dim() + 1L), fn(x67 : Int64) -> @kernel.Thm raise {
    let i = x67
    if (i == 0L) {
      @bool.truth()
    } else {
      gen_all_n_th(i)
    }
  }))
}

///|
let all_n_array_c : @lib.Cell[FixedArray[@kernel.Thm]] = @lib.Cell::new("all_n_array")

///|
/// `M_taylor_arith.all_n_array`
pub fn all_n_array() -> FixedArray[@kernel.Thm] {
  all_n_array_c.get()
}

///|
/// `build2`
pub fn build2(x68 : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
  let ths = x68
  let n = Int::to_int64(@lib.length(ths))
  let t69 = @lib.hd(ths)
  let th0 = @lib.rev_itlist(@bool.conj, @lib.tl(ths), t69)
  let tm0 = (fn(x70 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x70)
  })(@lib.hd(ths))
  let (lhs, rhs) = @kernel.dest_comb(tm0)
  let a_tms = @lib.rev(@lib.map(fn(x72 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.rand((fn(x71 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x71)
    })(x72))
  }, ths))
  let s_tm = @kernel.rator(lhs)
  let ty = @kernel.type_of(rhs)
  let s_var = @kernel.mk_var("s", @kernel.type_of(s_tm))
  let a_vars0 = @lib.map(fn(x73 : Int64) -> @kernel.Term raise {
    let i = x73
    @kernel.mk_var(("a" + Int64::to_string(i)), ty)
  }, @lib.range(1L, n))
  let t80 = @lib.array_get(all_n_array(), @lib.int64_to_int(n))
  let t75 = @lib.zip(a_tms, a_vars0)
  let th1 = (fn(x77 : @kernel.Thm) -> @kernel.Thm raise {
    ((x74 : @kernel.Thm) => @kernel.inst_rule(@list.List([(s_tm, s_var)]), x74))(((x76 : @kernel.Thm) => @kernel.inst_rule(t75, x76))(x77))
  })((fn(x79 : @kernel.Thm) -> @kernel.Thm raise {
    ((x78 : @kernel.Thm) => @kernel.inst_type(@list.List([(ty, @kernel.aty)]), x78))(x79)
  })(t80))
  @kernel.eq_mp(th1, th0)
}

///|
/// `eval_all_n`
pub fn eval_all_n(x81 : @kernel.Thm, x82 : Bool, x83 : (@kernel.Thm) -> @kernel.Thm raise) -> @kernel.Thm raise {
  let all_n1_th = x81
  let beta_flag = x82
  let s = x83
  let (ths1_p, suc_ths) = all_n_components(all_n1_th)
  let ths1 = if beta_flag {
    @lib.map(@misc_functions.my_beta_rule, ths1_p)
  } else {
    ths1_p
  }
  let t84 = @lib.rev(suc_ths)
  let (ths1_1, suc_ths_1) = (@lib.rev(ths1), t84)
  let ths = @lib.map(s, ths1_1)
  build2(ths)
}

///|
/// `eval_all_n2`
pub fn eval_all_n2(x85 : @kernel.Thm, x86 : @kernel.Thm, x87 : Bool, x88 : (@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise) -> @kernel.Thm raise {
  let all_n1_th = x85
  let all_n2_th = x86
  let beta_flag = x87
  let s = x88
  let (ths1_p, suc_ths) = all_n_components(all_n1_th)
  let (ths2_p, _) = all_n_components(all_n2_th)
  let (ths1, ths2) = if beta_flag {
    let t89 = @lib.map(@misc_functions.my_beta_rule, ths2_p)
    (@lib.map(@misc_functions.my_beta_rule, ths1_p), t89)
  } else {
    (ths1_p, ths2_p)
  }
  let t90 = @lib.rev(suc_ths)
  let t91 = @lib.rev(ths2)
  let (ths1_1, ths2_1, suc_ths_1) = (@lib.rev(ths1), t91, t90)
  let ths = @lib.map2(fn(x92 : @kernel.Thm, x93 : @kernel.Thm) -> @kernel.Thm raise {
    let s94 = s(x92)
    s94(x93)
  }, ths1_1, ths2_1)
  build2(ths)
}

///|
/// SECOND_BOUNDED'
fn step_18() -> Unit raise {
  second_bounded_p_c.set(@m_taylor.my_rule_num(@multivariate_taylor_compiled.second_bounded()))
}

///|
let second_bounded_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SECOND_BOUNDED'")

///|
/// `M_taylor_arith.SECOND_BOUNDED'`
pub fn second_bounded_p() -> @kernel.Thm {
  second_bounded_p_c.get()
}

///|
/// `dest_second_bounded`
pub fn dest_second_bounded(x95 : @kernel.Term) -> ((@kernel.Term, @kernel.Term, @kernel.Term)) raise {
  let tm = x95
  let (ltm, dd) = @kernel.dest_comb(tm)
  let (ltm2, domain) = @kernel.dest_comb(ltm)
  (@kernel.rand(ltm2), domain, dd)
}

///|
/// `second_bounded_components`
pub fn second_bounded_components(x96 : Int64, x97 : @kernel.Thm) -> @kernel.Thm raise {
  let n = x96
  let th = x97
  let (f_tm, domain_tm, dd_tm) = dest_second_bounded(@kernel.concl(th))
  let x_var = @kernel.mk_var("x", @lib.array_get(@m_taylor.n_vector_type_array(), @lib.int64_to_int(n)))
  let t101 = @lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n))
  let t98 = (domain_tm, @kernel.mk_var("domain", @kernel.type_of(domain_tm)))
  let t99 = @list.List([(f_tm, @kernel.mk_var("f", @kernel.type_of(f_tm))), t98, (dd_tm, @misc_vars.dd_bounds_list_var())])
  let th0 = ((x100 : @kernel.Thm) => @kernel.inst_rule(t99, x100))(((x102 : @kernel.Thm) => @m_taylor.inst_first_type_var(t101, x102))(second_bounded_p()))
  @bool.undisch(@bool.spec(x_var, @kernel.eq_mp(th0, th)))
}

///|
/// MK_M_TAYLOR_ADD'
fn step_19() -> Unit raise {
  let t139 = @simp.asm_simp_tac(@list.List([@multivariate_taylor_compiled.second_partial_add_v2()]))
  let t137 = @simp.asm_rewrite_tac(@list.List([]))
  let t133 = @term_syntax.parse_term("(x : Cart[Real, N])")
  let t138 = @tactics.repeat_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x136 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x135 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x130 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s131 = @tactics.mp_tac(x130)
        fn(x132 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s131(x132)
        }
      })(((x134 : @kernel.Thm) => @bool.spec(t133, x134))(x135))
    })(@bool.conjunct1(x136))
  }), t137), @tactics.disch_tac))
  let t129 = @simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.diff2c_domain_alt_v1(), @multivariate_taylor_compiled.diff2_domain()]))
  let t128 = @tactics.undisch_tac(@term_syntax.parse_term("diff2c_domain((domain : (Cart[Real, N], Cart[Real, N])), (g : (Cart[Real, N]) -> Real))"))
  let t127 = @tactics.undisch_tac(@term_syntax.parse_term("diff2c_domain((domain : (Cart[Real, N], Cart[Real, N])), (f : (Cart[Real, N]) -> Real))"))
  let t124 = @simp.asm_simp_tac(@list.List([@multivariate_taylor_compiled.partial_add_v1()]))
  let t123 = @simp.asm_rewrite_tac(@list.List([@class.eta_ax()]))
  let t125 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.f_lift_add_v1()])), (x122 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), @derivatives.differentiable_add(), x122)), t123)
  let t126 = @list.List([@tactics.then_tac((x121 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), @multivariate_taylor_compiled.diff2c_domain_add_v2(), x121), @simp.asm_rewrite_tac(@list.List([]))), t125, t124, @tactics.all_tac])
  let t120 = @simp.asm_rewrite_tac(@list.List([]))
  let t119 = @tactics.repeat_tac(@tactics.strip_tac)
  let t117 = @simp.asm_rewrite_tac(@list.List([]))
  let t116 = @tactics.exists_tac(@term_syntax.parse_term("(w : Cart[Real, N])"))
  let t115 = @tactics.match_mp_tac(@multivariate_taylor_compiled.y_in_domain_v1())
  let t114 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t113 = @simp.rewrite_tac(@list.List([]))
  let t112 = @tactics.repeat_tac((x111 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), @multivariate_taylor_compiled.diff2_imp_diff_v2(), x111))
  let t110 = @simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.diff2c_domain_alt_v1(), @multivariate_taylor_compiled.diff2_domain()]))
  let t109 = @tactics.undisch_tac(@term_syntax.parse_term("diff2c_domain((domain : (Cart[Real, N], Cart[Real, N])), (g : (Cart[Real, N]) -> Real))"))
  let t118 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("diff2c_domain((domain : (Cart[Real, N], Cart[Real, N])), (f : (Cart[Real, N]) -> Real))")), t109), t110), @tactics.strip_tac), @tactics.strip_tac), t112), t113), t114), t115), t116), t117), @tactics.all_tac])
  let t108 = @tactics.subgoal_then(@term_syntax.parse_term("differentiable(o(lift, (f : (Cart[Real, N]) -> Real)), at((y : Cart[Real, N]))) && differentiable(o(lift, (g : (Cart[Real, N]) -> Real)), at(y))"), fn(x105 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s106 = @tactics.assume_tac(x105)
    fn(x107 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s106(x107)
    }
  })
  let t104 = @tactics.repeat_tac(@tactics.disch_tac)
  let t140 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.m_taylor_interval(), @multivariate_taylor_compiled.m_lin_approx(), @multivariate_taylor_compiled.second_bounded()])), t104), t108), t118), t119), t120), t126), t127), t128), t129), t138), t139)
  let t141 = (@term_syntax.parse_term("m_cell_domain((domain : (Cart[Real, N], Cart[Real, N])), (y : Cart[Real, N]), (w : Cart[Real, N])) → diff2c_domain(domain, (f : (Cart[Real, N]) -> Real)) → diff2c_domain(domain, (g : (Cart[Real, N]) -> Real)) → interval_arith(f(y) + g(y), (bounds : (Real, Real))) → all_n(1, (d_bounds_list : List[(Real, Real)]), (i : Num) => (int : (Real, Real)) => interval_arith(partial(i, f, y) + partial(i, g, y), int)) → (∀ x : Cart[Real, N], IN(x, interval([domain])) → all_n(1, (dd_bounds_list : List[List[(Real, Real)]]), (i : Num) => (list_i : List[(Real, Real)]) => all_n(1, list_i, (j : Num) => (int : (Real, Real)) => interval_arith(partial2(j, i, f, x) + partial2(j, i, g, x), int)))) → m_taylor_interval((x : Cart[Real, N]) => f(x) + g(x), domain, y, w, bounds, d_bounds_list, dd_bounds_list)"), t140)
  mk_m_taylor_add_p_c.set(@m_taylor.my_rule_num((fn(x103 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x103.0, x103.1)
  })(t141)))
}

///|
let mk_m_taylor_add_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MK_M_TAYLOR_ADD'")

///|
/// `M_taylor_arith.MK_M_TAYLOR_ADD'`
pub fn mk_m_taylor_add_p() -> @kernel.Thm {
  mk_m_taylor_add_p_c.get()
}

///|
/// add_partial_lemma'
fn step_20() -> Unit raise {
  let t142 = @simp.rewrite_tac(@list.List([]))
  add_partial_lemma_p_c.set(@tactics.prove(@term_syntax.parse_term("interval_arith(partial((i : Num), (f : (Cart[Real, N]) -> Real), (x : Cart[Real, N])) + partial(i, (g : (Cart[Real, N]) -> Real), x), (int : (Real, Real))) == ((i : Num) => (int : (Real, Real)) => interval_arith(partial(i, f, x) + partial(i, g, x), int))(i, int)"), t142))
}

///|
let add_partial_lemma_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("add_partial_lemma'")

///|
/// `M_taylor_arith.add_partial_lemma'`
pub fn add_partial_lemma_p() -> @kernel.Thm {
  add_partial_lemma_p_c.get()
}

///|
/// add_second_lemma'
fn step_21() -> Unit raise {
  let t143 = @simp.rewrite_tac(@list.List([]))
  add_second_lemma_p_c.set(@tactics.prove(@term_syntax.parse_term("interval_arith(partial2((j : Num), (i : Num), (f : (Cart[Real, N]) -> Real), (x : Cart[Real, N])) + partial2(j, i, (g : (Cart[Real, N]) -> Real), x), (int : (Real, Real))) == ((j : Num) => (int : (Real, Real)) => interval_arith(partial2(j, i, f, x) + partial2(j, i, g, x), int))(j, int)"), t143))
}

///|
let add_second_lemma_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("add_second_lemma'")

///|
/// `M_taylor_arith.add_second_lemma'`
pub fn add_second_lemma_p() -> @kernel.Thm {
  add_second_lemma_p_c.get()
}

///|
/// add_second_lemma''
fn step_22() -> Unit raise {
  let t145 = @simp.rewrite_tac(@list.List([]))
  let t146 = (@term_syntax.parse_term("all_n(1, (list : List[(Real, Real)]), (j : Num) => (int : (Real, Real)) => interval_arith(partial2(j, (i : Num), (f : (Cart[Real, N]) -> Real), (x : Cart[Real, N])) + partial2(j, i, (g : (Cart[Real, N]) -> Real), x), int)) == ((i : Num) => (list : List[(Real, Real)]) => all_n(1, list, (j : Num) => (int : (Real, Real)) => interval_arith(partial2(j, i, f, x) + partial2(j, i, g, x), int)))(i, list)"), t145)
  add_second_lemma_p_p_c.set(@arith_nat.numerals_to_num((fn(x144 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x144.0, x144.1)
  })(t146)))
}

///|
let add_second_lemma_p_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("add_second_lemma''")

///|
/// `M_taylor_arith.add_second_lemma''`
pub fn add_second_lemma_p_p() -> @kernel.Thm {
  add_second_lemma_p_p_c.get()
}

///|
/// `eval_m_taylor_add`
pub fn eval_m_taylor_add(x147 : Int64, x148 : Int64, x149 : Int64, x150 : @kernel.Thm, x151 : @kernel.Thm) -> @kernel.Thm raise {
  let n = x147
  let p_lin = x148
  let p_second = x149
  let taylor1_th = x150
  let taylor2_th = x151
  let (domain_th, diff2_f1_th, lin1_th, second1_th) = @m_taylor.dest_m_taylor_thms(n)(taylor1_th)
  let (_, diff2_f2_th, lin2_th, second2_th) = @m_taylor.dest_m_taylor_thms(n)(taylor2_th)
  let f1_tm = @kernel.rand((fn(x152 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x152)
  })(diff2_f1_th))
  let f2_tm = @kernel.rand((fn(x153 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x153)
  })(diff2_f2_th))
  let (domain_tm, y_tm, w_tm) = @m_taylor.dest_m_cell_domain(@kernel.concl(domain_th))
  let ty = @kernel.type_of(y_tm)
  let x_var = @kernel.mk_var("x", ty)
  let y_var = @kernel.mk_var("y", ty)
  let w_var = @kernel.mk_var("w", ty)
  let f_var = @kernel.mk_var("f", @kernel.type_of(f1_tm))
  let g_var = @kernel.mk_var("g", @kernel.type_of(f2_tm))
  let domain_var = @kernel.mk_var("domain", @kernel.type_of(domain_tm))
  let (_, bounds1_th, df1_th) = m_lin_approx_components(n, lin1_th)
  let (_, bounds2_th, df2_th) = m_lin_approx_components(n, lin2_th)
  let bounds_th = @arith_float.float_interval_add(p_lin, bounds1_th, bounds2_th)
  let bounds_tm = @kernel.rand((fn(x154 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x154)
  })(bounds_th))
  let t156 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let add_lemma0 = ((x155 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var), (f2_tm, g_var), (y_tm, x_var)]), x155))((fn(x158 : @kernel.Thm) -> @kernel.Thm raise {
    ((x157 : @kernel.Thm) => @kernel.inst_type(t156, x157))(x158)
  })(add_partial_lemma_p()))
  let add : (@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = fn(x159 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
    let th1 = x159
    fn(x160 : @kernel.Thm) -> @kernel.Thm raise {
      let th2 = x160
      let add_th = @arith_float.float_interval_add(p_lin, th1, th2)
      let int_tm = @kernel.rand(@kernel.concl(add_th))
      let t163 = @kernel.concl(th1)
      let i_tm = (fn(x162 : @kernel.Term) -> @kernel.Term raise {
        (fn(x161 : @kernel.Term) -> @kernel.Term raise {
          @kernel.rand(@kernel.rator(x161))
        })(@kernel.rator(x162))
      })(@equal.lhand(t163))
      let th0 = @kernel.inst_rule(@list.List([(i_tm, @misc_vars.i_var_num()), (int_tm, @misc_vars.int_var())]), add_lemma0)
      @kernel.eq_mp(th0, add_th)
    }
  }
  let df_th = eval_all_n2(df1_th, df2_th, true, add)
  let d_bounds_list = (fn(x164 : @kernel.Term) -> @kernel.Term raise {
    @kernel.rand(@kernel.rator(x164))
  })((fn(x165 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x165)
  })(df_th))
  let dd1 = second_bounded_components(n, second1_th)
  let dd2 = second_bounded_components(n, second2_th)
  let t167 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let add_second_lemma0 = ((x166 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var), (f2_tm, g_var)]), x166))((fn(x169 : @kernel.Thm) -> @kernel.Thm raise {
    ((x168 : @kernel.Thm) => @kernel.inst_type(t167, x168))(x169)
  })(add_second_lemma_p()))
  let t171 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let add_second_lemma1 = ((x170 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var), (f2_tm, g_var)]), x170))((fn(x173 : @kernel.Thm) -> @kernel.Thm raise {
    ((x172 : @kernel.Thm) => @kernel.inst_type(t171, x172))(x173)
  })(add_second_lemma_p_p()))
  let add_second2 : (@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = fn(x174 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
    let th1_1 = x174
    fn(x175 : @kernel.Thm) -> @kernel.Thm raise {
      let th2_1 = x175
      let i_tm_1 = (fn(x176 : @kernel.Term) -> @kernel.Term raise {
        @kernel.rand(@kernel.rator(x176))
      })((fn(x177 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x177)
      })(th1_1))
      let t178 = @misc_functions.my_beta_rule(th2_1)
      let (th1_2, th2_2) = (@misc_functions.my_beta_rule(th1_1), t178)
      let lemma = @kernel.inst_rule(@list.List([(i_tm_1, @misc_vars.i_var_num())]), add_second_lemma0)
      let add_second : (@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = fn(x179 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
        let th1_3 = x179
        fn(x180 : @kernel.Thm) -> @kernel.Thm raise {
          let th2_3 = x180
          let add_th_1 = @arith_float.float_interval_add(p_second, th1_3, th2_3)
          let int_tm_1 = @kernel.rand(@kernel.concl(add_th_1))
          let t184 = @kernel.concl(th1_3)
          let j_tm = (fn(x183 : @kernel.Term) -> @kernel.Term raise {
            (fn(x182 : @kernel.Term) -> @kernel.Term raise {
              (fn(x181 : @kernel.Term) -> @kernel.Term raise {
                @kernel.rand(@kernel.rator(x181))
              })(@kernel.rator(x182))
            })(@kernel.rator(x183))
          })(@equal.lhand(t184))
          let th0_1 = @kernel.inst_rule(@list.List([(j_tm, @misc_vars.j_var_num()), (int_tm_1, @misc_vars.int_var())]), lemma)
          @kernel.eq_mp(th0_1, add_th_1)
        }
      }
      let add_th_2 = eval_all_n2(th1_2, th2_2, true, add_second)
      let list_tm = (fn(x185 : @kernel.Term) -> @kernel.Term raise {
        @kernel.rand(@kernel.rator(x185))
      })((fn(x186 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x186)
      })(add_th_2))
      let lemma1 = @kernel.inst_rule(@list.List([(i_tm_1, @misc_vars.i_var_num()), (list_tm, @misc_vars.list_var_real_pair())]), add_second_lemma1)
      @kernel.eq_mp(lemma1, add_th_2)
    }
  }
  let dd_th0 = eval_all_n2(dd1, dd2, false, add_second2)
  let dd_list = (fn(x187 : @kernel.Term) -> @kernel.Term raise {
    @kernel.rand(@kernel.rator(x187))
  })((fn(x188 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x188)
  })(dd_th0))
  let dd_th = @bool.gen(x_var, @bool.disch_all(dd_th0))
  let t202 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let th = (fn(x201 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x199 : @kernel.Thm) -> @kernel.Thm raise {
      (fn(x197 : @kernel.Thm) -> @kernel.Thm raise {
        (fn(x195 : @kernel.Thm) -> @kernel.Thm raise {
          (fn(x193 : @kernel.Thm) -> @kernel.Thm raise {
            (fn(x191 : @kernel.Thm) -> @kernel.Thm raise {
              ((x189 : @kernel.Thm) => @misc_functions.my_prove_hyp(dd_th, x189))(((x190 : @kernel.Thm) => @misc_functions.my_prove_hyp(diff2_f1_th, x190))(x191))
            })(((x192 : @kernel.Thm) => @misc_functions.my_prove_hyp(diff2_f2_th, x192))(x193))
          })(((x194 : @kernel.Thm) => @misc_functions.my_prove_hyp(bounds_th, x194))(x195))
        })(((x196 : @kernel.Thm) => @misc_functions.my_prove_hyp(df_th, x196))(x197))
      })(((x198 : @kernel.Thm) => @misc_functions.my_prove_hyp(domain_th, x198))(x199))
    })(((x200 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var), (f2_tm, g_var), (domain_tm, domain_var), (y_tm, y_var), (w_tm, w_var), (bounds_tm, @misc_vars.bounds_var()), (d_bounds_list, @misc_vars.d_bounds_list_var()), (dd_list, @misc_vars.dd_bounds_list_var())]), x200))(x201))
  })((fn(x204 : @kernel.Thm) -> @kernel.Thm raise {
    ((x203 : @kernel.Thm) => @kernel.inst_type(t202, x203))(x204)
  })(mk_m_taylor_add_p()))
  let eq_th = binary_beta_gen_eq(f1_tm, f2_tm, x_var, @misc_vars.add_op_real())
  m_taylor_interval_norm(th, eq_th)
}

///|
/// MK_M_TAYLOR_SUB'
fn step_23() -> Unit raise {
  let t241 = @simp.asm_simp_tac(@list.List([@multivariate_taylor_compiled.second_partial_sub_v2()]))
  let t239 = @simp.asm_rewrite_tac(@list.List([]))
  let t235 = @term_syntax.parse_term("(x : Cart[Real, N])")
  let t240 = @tactics.repeat_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x238 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x237 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x232 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s233 = @tactics.mp_tac(x232)
        fn(x234 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s233(x234)
        }
      })(((x236 : @kernel.Thm) => @bool.spec(t235, x236))(x237))
    })(@bool.conjunct1(x238))
  }), t239), @tactics.disch_tac))
  let t231 = @simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.diff2c_domain_alt_v1(), @multivariate_taylor_compiled.diff2_domain()]))
  let t230 = @tactics.undisch_tac(@term_syntax.parse_term("diff2c_domain((domain : (Cart[Real, N], Cart[Real, N])), (g : (Cart[Real, N]) -> Real))"))
  let t229 = @tactics.undisch_tac(@term_syntax.parse_term("diff2c_domain((domain : (Cart[Real, N], Cart[Real, N])), (f : (Cart[Real, N]) -> Real))"))
  let t226 = @simp.asm_simp_tac(@list.List([@multivariate_taylor_compiled.partial_sub_v1()]))
  let t225 = @simp.asm_rewrite_tac(@list.List([@class.eta_ax()]))
  let t227 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.f_lift_sub_v1()])), (x224 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), @derivatives.differentiable_sub(), x224)), t225)
  let t228 = @list.List([@tactics.then_tac((x223 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), @multivariate_taylor_compiled.diff2c_domain_sub_v2(), x223), @simp.asm_rewrite_tac(@list.List([]))), t227, t226, @tactics.all_tac])
  let t222 = @simp.asm_rewrite_tac(@list.List([]))
  let t221 = @tactics.repeat_tac(@tactics.strip_tac)
  let t219 = @simp.asm_rewrite_tac(@list.List([]))
  let t218 = @tactics.exists_tac(@term_syntax.parse_term("(w : Cart[Real, N])"))
  let t217 = @tactics.match_mp_tac(@multivariate_taylor_compiled.y_in_domain_v1())
  let t216 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t215 = @simp.rewrite_tac(@list.List([]))
  let t214 = @tactics.repeat_tac((x213 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), @multivariate_taylor_compiled.diff2_imp_diff_v2(), x213))
  let t212 = @simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.diff2c_domain_alt_v1(), @multivariate_taylor_compiled.diff2_domain()]))
  let t211 = @tactics.undisch_tac(@term_syntax.parse_term("diff2c_domain((domain : (Cart[Real, N], Cart[Real, N])), (g : (Cart[Real, N]) -> Real))"))
  let t220 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("diff2c_domain((domain : (Cart[Real, N], Cart[Real, N])), (f : (Cart[Real, N]) -> Real))")), t211), t212), @tactics.strip_tac), @tactics.strip_tac), t214), t215), t216), t217), t218), t219), @tactics.all_tac])
  let t210 = @tactics.subgoal_then(@term_syntax.parse_term("differentiable(o(lift, (f : (Cart[Real, N]) -> Real)), at((y : Cart[Real, N]))) && differentiable(o(lift, (g : (Cart[Real, N]) -> Real)), at(y))"), fn(x207 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s208 = @tactics.assume_tac(x207)
    fn(x209 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s208(x209)
    }
  })
  let t206 = @tactics.repeat_tac(@tactics.disch_tac)
  let t242 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.m_taylor_interval(), @multivariate_taylor_compiled.m_lin_approx(), @multivariate_taylor_compiled.second_bounded()])), t206), t210), t220), t221), t222), t228), t229), t230), t231), t240), t241)
  let t243 = (@term_syntax.parse_term("m_cell_domain((domain : (Cart[Real, N], Cart[Real, N])), (y : Cart[Real, N]), (w : Cart[Real, N])) → diff2c_domain(domain, (f : (Cart[Real, N]) -> Real)) → diff2c_domain(domain, (g : (Cart[Real, N]) -> Real)) → interval_arith(f(y) - g(y), (bounds : (Real, Real))) → all_n(1, (d_bounds_list : List[(Real, Real)]), (i : Num) => (int : (Real, Real)) => interval_arith(partial(i, f, y) - partial(i, g, y), int)) → (∀ x : Cart[Real, N], IN(x, interval([domain])) → all_n(1, (dd_bounds_list : List[List[(Real, Real)]]), (i : Num) => (list_i : List[(Real, Real)]) => all_n(1, list_i, (j : Num) => (int : (Real, Real)) => interval_arith(partial2(j, i, f, x) - partial2(j, i, g, x), int)))) → m_taylor_interval((x : Cart[Real, N]) => f(x) - g(x), domain, y, w, bounds, d_bounds_list, dd_bounds_list)"), t242)
  mk_m_taylor_sub_p_c.set(@m_taylor.my_rule_num((fn(x205 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x205.0, x205.1)
  })(t243)))
}

///|
let mk_m_taylor_sub_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MK_M_TAYLOR_SUB'")

///|
/// `M_taylor_arith.MK_M_TAYLOR_SUB'`
pub fn mk_m_taylor_sub_p() -> @kernel.Thm {
  mk_m_taylor_sub_p_c.get()
}

///|
/// sub_partial_lemma'
fn step_24() -> Unit raise {
  let t244 = @simp.rewrite_tac(@list.List([]))
  sub_partial_lemma_p_c.set(@tactics.prove(@term_syntax.parse_term("interval_arith(partial((i : Num), (f : (Cart[Real, N]) -> Real), (x : Cart[Real, N])) - partial(i, (g : (Cart[Real, N]) -> Real), x), (int : (Real, Real))) == ((i : Num) => (int : (Real, Real)) => interval_arith(partial(i, f, x) - partial(i, g, x), int))(i, int)"), t244))
}

///|
let sub_partial_lemma_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("sub_partial_lemma'")

///|
/// `M_taylor_arith.sub_partial_lemma'`
pub fn sub_partial_lemma_p() -> @kernel.Thm {
  sub_partial_lemma_p_c.get()
}

///|
/// sub_second_lemma'
fn step_25() -> Unit raise {
  let t245 = @simp.rewrite_tac(@list.List([]))
  sub_second_lemma_p_c.set(@tactics.prove(@term_syntax.parse_term("interval_arith(partial2((j : Num), (i : Num), (f : (Cart[Real, N]) -> Real), (x : Cart[Real, N])) - partial2(j, i, (g : (Cart[Real, N]) -> Real), x), (int : (Real, Real))) == ((j : Num) => (int : (Real, Real)) => interval_arith(partial2(j, i, f, x) - partial2(j, i, g, x), int))(j, int)"), t245))
}

///|
let sub_second_lemma_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("sub_second_lemma'")

///|
/// `M_taylor_arith.sub_second_lemma'`
pub fn sub_second_lemma_p() -> @kernel.Thm {
  sub_second_lemma_p_c.get()
}

///|
/// sub_second_lemma''
fn step_26() -> Unit raise {
  let t247 = @simp.rewrite_tac(@list.List([]))
  let t248 = (@term_syntax.parse_term("all_n(1, (list : List[(Real, Real)]), (j : Num) => (int : (Real, Real)) => interval_arith(partial2(j, (i : Num), (f : (Cart[Real, N]) -> Real), (x : Cart[Real, N])) - partial2(j, i, (g : (Cart[Real, N]) -> Real), x), int)) == ((i : Num) => (list : List[(Real, Real)]) => all_n(1, list, (j : Num) => (int : (Real, Real)) => interval_arith(partial2(j, i, f, x) - partial2(j, i, g, x), int)))(i, list)"), t247)
  sub_second_lemma_p_p_c.set(@arith_nat.numerals_to_num((fn(x246 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x246.0, x246.1)
  })(t248)))
}

///|
let sub_second_lemma_p_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("sub_second_lemma''")

///|
/// `M_taylor_arith.sub_second_lemma''`
pub fn sub_second_lemma_p_p() -> @kernel.Thm {
  sub_second_lemma_p_p_c.get()
}

///|
/// `eval_m_taylor_sub`
pub fn eval_m_taylor_sub(x249 : Int64, x250 : Int64, x251 : Int64, x252 : @kernel.Thm, x253 : @kernel.Thm) -> @kernel.Thm raise {
  let n = x249
  let p_lin = x250
  let p_second = x251
  let taylor1_th = x252
  let taylor2_th = x253
  let (domain_th, diff2_f1_th, lin1_th, second1_th) = @m_taylor.dest_m_taylor_thms(n)(taylor1_th)
  let (_, diff2_f2_th, lin2_th, second2_th) = @m_taylor.dest_m_taylor_thms(n)(taylor2_th)
  let f1_tm = @kernel.rand((fn(x254 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x254)
  })(diff2_f1_th))
  let f2_tm = @kernel.rand((fn(x255 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x255)
  })(diff2_f2_th))
  let (domain_tm, y_tm, w_tm) = @m_taylor.dest_m_cell_domain(@kernel.concl(domain_th))
  let ty = @kernel.type_of(y_tm)
  let x_var = @kernel.mk_var("x", ty)
  let y_var = @kernel.mk_var("y", ty)
  let w_var = @kernel.mk_var("w", ty)
  let f_var = @kernel.mk_var("f", @kernel.type_of(f1_tm))
  let g_var = @kernel.mk_var("g", @kernel.type_of(f2_tm))
  let domain_var = @kernel.mk_var("domain", @kernel.type_of(domain_tm))
  let (_, bounds1_th, df1_th) = m_lin_approx_components(n, lin1_th)
  let (_, bounds2_th, df2_th) = m_lin_approx_components(n, lin2_th)
  let bounds_th = @arith_float.float_interval_sub(p_lin, bounds1_th, bounds2_th)
  let bounds_tm = @kernel.rand((fn(x256 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x256)
  })(bounds_th))
  let t258 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let sub_lemma0 = ((x257 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var), (f2_tm, g_var), (y_tm, x_var)]), x257))((fn(x260 : @kernel.Thm) -> @kernel.Thm raise {
    ((x259 : @kernel.Thm) => @kernel.inst_type(t258, x259))(x260)
  })(sub_partial_lemma_p()))
  let sub : (@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = fn(x261 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
    let th1 = x261
    fn(x262 : @kernel.Thm) -> @kernel.Thm raise {
      let th2 = x262
      let sub_th = @arith_float.float_interval_sub(p_lin, th1, th2)
      let int_tm = @kernel.rand(@kernel.concl(sub_th))
      let t265 = @kernel.concl(th1)
      let i_tm = (fn(x264 : @kernel.Term) -> @kernel.Term raise {
        (fn(x263 : @kernel.Term) -> @kernel.Term raise {
          @kernel.rand(@kernel.rator(x263))
        })(@kernel.rator(x264))
      })(@equal.lhand(t265))
      let th0 = @kernel.inst_rule(@list.List([(i_tm, @misc_vars.i_var_num()), (int_tm, @misc_vars.int_var())]), sub_lemma0)
      @kernel.eq_mp(th0, sub_th)
    }
  }
  let df_th = eval_all_n2(df1_th, df2_th, true, sub)
  let d_bounds_list = (fn(x266 : @kernel.Term) -> @kernel.Term raise {
    @kernel.rand(@kernel.rator(x266))
  })((fn(x267 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x267)
  })(df_th))
  let dd1 = second_bounded_components(n, second1_th)
  let dd2 = second_bounded_components(n, second2_th)
  let t269 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let sub_second_lemma0 = ((x268 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var), (f2_tm, g_var)]), x268))((fn(x271 : @kernel.Thm) -> @kernel.Thm raise {
    ((x270 : @kernel.Thm) => @kernel.inst_type(t269, x270))(x271)
  })(sub_second_lemma_p()))
  let t273 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let sub_second_lemma1 = ((x272 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var), (f2_tm, g_var)]), x272))((fn(x275 : @kernel.Thm) -> @kernel.Thm raise {
    ((x274 : @kernel.Thm) => @kernel.inst_type(t273, x274))(x275)
  })(sub_second_lemma_p_p()))
  let sub_second2 : (@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = fn(x276 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
    let th1_1 = x276
    fn(x277 : @kernel.Thm) -> @kernel.Thm raise {
      let th2_1 = x277
      let i_tm_1 = (fn(x278 : @kernel.Term) -> @kernel.Term raise {
        @kernel.rand(@kernel.rator(x278))
      })((fn(x279 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x279)
      })(th1_1))
      let t280 = @misc_functions.my_beta_rule(th2_1)
      let (th1_2, th2_2) = (@misc_functions.my_beta_rule(th1_1), t280)
      let lemma = @kernel.inst_rule(@list.List([(i_tm_1, @misc_vars.i_var_num())]), sub_second_lemma0)
      let sub_second : (@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = fn(x281 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
        let th1_3 = x281
        fn(x282 : @kernel.Thm) -> @kernel.Thm raise {
          let th2_3 = x282
          let sub_th_1 = @arith_float.float_interval_sub(p_second, th1_3, th2_3)
          let int_tm_1 = @kernel.rand(@kernel.concl(sub_th_1))
          let t286 = @kernel.concl(th1_3)
          let j_tm = (fn(x285 : @kernel.Term) -> @kernel.Term raise {
            (fn(x284 : @kernel.Term) -> @kernel.Term raise {
              (fn(x283 : @kernel.Term) -> @kernel.Term raise {
                @kernel.rand(@kernel.rator(x283))
              })(@kernel.rator(x284))
            })(@kernel.rator(x285))
          })(@equal.lhand(t286))
          let th0_1 = @kernel.inst_rule(@list.List([(j_tm, @misc_vars.j_var_num()), (int_tm_1, @misc_vars.int_var())]), lemma)
          @kernel.eq_mp(th0_1, sub_th_1)
        }
      }
      let sub_th_2 = eval_all_n2(th1_2, th2_2, true, sub_second)
      let list_tm = (fn(x287 : @kernel.Term) -> @kernel.Term raise {
        @kernel.rand(@kernel.rator(x287))
      })((fn(x288 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x288)
      })(sub_th_2))
      let lemma1 = @kernel.inst_rule(@list.List([(i_tm_1, @misc_vars.i_var_num()), (list_tm, @misc_vars.list_var_real_pair())]), sub_second_lemma1)
      @kernel.eq_mp(lemma1, sub_th_2)
    }
  }
  let dd_th0 = eval_all_n2(dd1, dd2, false, sub_second2)
  let dd_list = (fn(x289 : @kernel.Term) -> @kernel.Term raise {
    @kernel.rand(@kernel.rator(x289))
  })((fn(x290 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x290)
  })(dd_th0))
  let dd_th = @bool.gen(x_var, @bool.disch_all(dd_th0))
  let t304 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let th = (fn(x303 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x301 : @kernel.Thm) -> @kernel.Thm raise {
      (fn(x299 : @kernel.Thm) -> @kernel.Thm raise {
        (fn(x297 : @kernel.Thm) -> @kernel.Thm raise {
          (fn(x295 : @kernel.Thm) -> @kernel.Thm raise {
            (fn(x293 : @kernel.Thm) -> @kernel.Thm raise {
              ((x291 : @kernel.Thm) => @misc_functions.my_prove_hyp(dd_th, x291))(((x292 : @kernel.Thm) => @misc_functions.my_prove_hyp(diff2_f1_th, x292))(x293))
            })(((x294 : @kernel.Thm) => @misc_functions.my_prove_hyp(diff2_f2_th, x294))(x295))
          })(((x296 : @kernel.Thm) => @misc_functions.my_prove_hyp(bounds_th, x296))(x297))
        })(((x298 : @kernel.Thm) => @misc_functions.my_prove_hyp(df_th, x298))(x299))
      })(((x300 : @kernel.Thm) => @misc_functions.my_prove_hyp(domain_th, x300))(x301))
    })(((x302 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var), (f2_tm, g_var), (domain_tm, domain_var), (y_tm, y_var), (w_tm, w_var), (bounds_tm, @misc_vars.bounds_var()), (d_bounds_list, @misc_vars.d_bounds_list_var()), (dd_list, @misc_vars.dd_bounds_list_var())]), x302))(x303))
  })((fn(x306 : @kernel.Thm) -> @kernel.Thm raise {
    ((x305 : @kernel.Thm) => @kernel.inst_type(t304, x305))(x306)
  })(mk_m_taylor_sub_p()))
  let eq_th = binary_beta_gen_eq(f1_tm, f2_tm, x_var, @misc_vars.sub_op_real())
  m_taylor_interval_norm(th, eq_th)
}

///|
/// MK_M_TAYLOR_MUL'
fn step_27() -> Unit raise {
  let t342 = @simp.asm_simp_tac(@list.List([@multivariate_taylor_compiled.second_partial_mul_v2()]))
  let t340 = @simp.asm_rewrite_tac(@list.List([]))
  let t336 = @term_syntax.parse_term("(x : Cart[Real, N])")
  let t341 = @tactics.repeat_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x339 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x338 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x333 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s334 = @tactics.mp_tac(x333)
        fn(x335 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s334(x335)
        }
      })(((x337 : @kernel.Thm) => @bool.spec(t336, x337))(x338))
    })(@bool.conjunct1(x339))
  }), t340), @tactics.disch_tac))
  let t332 = @simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.diff2c_domain_alt_v1(), @multivariate_taylor_compiled.diff2_domain()]))
  let t331 = @tactics.undisch_tac(@term_syntax.parse_term("diff2c_domain((domain : (Cart[Real, N], Cart[Real, N])), (g : (Cart[Real, N]) -> Real))"))
  let t330 = @tactics.undisch_tac(@term_syntax.parse_term("diff2c_domain((domain : (Cart[Real, N], Cart[Real, N])), (f : (Cart[Real, N]) -> Real))"))
  let t327 = @simp.asm_simp_tac(@list.List([@multivariate_taylor_compiled.partial_mul_v1()]))
  let t328 = @tactics.then_tac((x326 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), @multivariate_taylor_compiled.differentiable_mul_v2(), x326), @simp.asm_rewrite_tac(@list.List([])))
  let t329 = @list.List([@tactics.then_tac((x325 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), @multivariate_taylor_compiled.diff2c_domain_mul_v2(), x325), @simp.asm_rewrite_tac(@list.List([]))), t328, t327, @tactics.all_tac])
  let t324 = @simp.asm_rewrite_tac(@list.List([]))
  let t323 = @tactics.repeat_tac(@tactics.strip_tac)
  let t321 = @simp.asm_rewrite_tac(@list.List([]))
  let t320 = @tactics.exists_tac(@term_syntax.parse_term("(w : Cart[Real, N])"))
  let t319 = @tactics.match_mp_tac(@multivariate_taylor_compiled.y_in_domain_v1())
  let t318 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t317 = @simp.rewrite_tac(@list.List([]))
  let t316 = @tactics.repeat_tac((x315 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), @multivariate_taylor_compiled.diff2_imp_diff_v2(), x315))
  let t314 = @simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.diff2c_domain_alt_v1(), @multivariate_taylor_compiled.diff2_domain()]))
  let t313 = @tactics.undisch_tac(@term_syntax.parse_term("diff2c_domain((domain : (Cart[Real, N], Cart[Real, N])), (g : (Cart[Real, N]) -> Real))"))
  let t322 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("diff2c_domain((domain : (Cart[Real, N], Cart[Real, N])), (f : (Cart[Real, N]) -> Real))")), t313), t314), @tactics.strip_tac), @tactics.strip_tac), t316), t317), t318), t319), t320), t321), @tactics.all_tac])
  let t312 = @tactics.subgoal_then(@term_syntax.parse_term("differentiable(o(lift, (f : (Cart[Real, N]) -> Real)), at((y : Cart[Real, N]))) && differentiable(o(lift, (g : (Cart[Real, N]) -> Real)), at(y))"), fn(x309 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s310 = @tactics.assume_tac(x309)
    fn(x311 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s310(x311)
    }
  })
  let t308 = @tactics.repeat_tac(@tactics.disch_tac)
  let t343 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.m_taylor_interval(), @multivariate_taylor_compiled.m_lin_approx(), @multivariate_taylor_compiled.second_bounded()])), t308), t312), t322), t323), t324), t329), t330), t331), t332), t341), t342)
  let t344 = (@term_syntax.parse_term("m_cell_domain((domain : (Cart[Real, N], Cart[Real, N])), (y : Cart[Real, N]), (w : Cart[Real, N])) → diff2c_domain(domain, (f : (Cart[Real, N]) -> Real)) → diff2c_domain(domain, (g : (Cart[Real, N]) -> Real)) → interval_arith(f(y) * g(y), (bounds : (Real, Real))) → all_n(1, (d_bounds_list : List[(Real, Real)]), (i : Num) => (int : (Real, Real)) => interval_arith(partial(i, f, y) * g(y) + f(y) * partial(i, g, y), int)) → (∀ x : Cart[Real, N], IN(x, interval([domain])) → all_n(1, (dd_bounds_list : List[List[(Real, Real)]]), (i : Num) => (list_i : List[(Real, Real)]) => all_n(1, list_i, (j : Num) => (int : (Real, Real)) => interval_arith(partial2(j, i, f, x) * g(x) + partial(i, f, x) * partial(j, g, x) + (partial(j, f, x) * partial(i, g, x) + f(x) * partial2(j, i, g, x)), int)))) → m_taylor_interval((x : Cart[Real, N]) => f(x) * g(x), domain, y, w, bounds, d_bounds_list, dd_bounds_list)"), t343)
  mk_m_taylor_mul_p_c.set(@m_taylor.my_rule_num((fn(x307 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x307.0, x307.1)
  })(t344)))
}

///|
let mk_m_taylor_mul_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MK_M_TAYLOR_MUL'")

///|
/// `M_taylor_arith.MK_M_TAYLOR_MUL'`
pub fn mk_m_taylor_mul_p() -> @kernel.Thm {
  mk_m_taylor_mul_p_c.get()
}

///|
/// mul_partial_lemma'
fn step_28() -> Unit raise {
  let t345 = @simp.rewrite_tac(@list.List([]))
  mul_partial_lemma_p_c.set(@tactics.prove(@term_syntax.parse_term("interval_arith(partial((i : Num), (f : (Cart[Real, N]) -> Real), (y : Cart[Real, N])) * (g : (Cart[Real, N]) -> Real)(y) + f(y) * partial(i, g, y), (int : (Real, Real))) == ((i : Num) => (int : (Real, Real)) => interval_arith(partial(i, f, y) * g(y) + f(y) * partial(i, g, y), int))(i, int)"), t345))
}

///|
let mul_partial_lemma_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("mul_partial_lemma'")

///|
/// `M_taylor_arith.mul_partial_lemma'`
pub fn mul_partial_lemma_p() -> @kernel.Thm {
  mul_partial_lemma_p_c.get()
}

///|
/// mul_second_lemma'
fn step_29() -> Unit raise {
  let t346 = @simp.rewrite_tac(@list.List([]))
  mul_second_lemma_p_c.set(@tactics.prove(@term_syntax.parse_term("interval_arith(partial2((j : Num), (i : Num), (f : (Cart[Real, N]) -> Real), (x : Cart[Real, N])) * (g : (Cart[Real, N]) -> Real)(x) + partial(i, f, x) * partial(j, g, x) + (partial(j, f, x) * partial(i, g, x) + f(x) * partial2(j, i, g, x)), (int : (Real, Real))) == ((j : Num) => (int : (Real, Real)) => interval_arith(partial2(j, i, f, x) * g(x) + partial(i, f, x) * partial(j, g, x) + (partial(j, f, x) * partial(i, g, x) + f(x) * partial2(j, i, g, x)), int))(j, int)"), t346))
}

///|
let mul_second_lemma_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("mul_second_lemma'")

///|
/// `M_taylor_arith.mul_second_lemma'`
pub fn mul_second_lemma_p() -> @kernel.Thm {
  mul_second_lemma_p_c.get()
}

///|
/// mul_second_lemma''
fn step_30() -> Unit raise {
  let t348 = @simp.rewrite_tac(@list.List([]))
  let t349 = (@term_syntax.parse_term("all_n(1, (list : List[(Real, Real)]), (j : Num) => (int : (Real, Real)) => interval_arith(partial2(j, (i : Num), (f : (Cart[Real, N]) -> Real), (x : Cart[Real, N])) * (g : (Cart[Real, N]) -> Real)(x) + partial(i, f, x) * partial(j, g, x) + (partial(j, f, x) * partial(i, g, x) + f(x) * partial2(j, i, g, x)), int)) == ((i : Num) => (list : List[(Real, Real)]) => all_n(1, list, (j : Num) => (int : (Real, Real)) => interval_arith(partial2(j, i, f, x) * g(x) + partial(i, f, x) * partial(j, g, x) + (partial(j, f, x) * partial(i, g, x) + f(x) * partial2(j, i, g, x)), int)))(i, list)"), t348)
  mul_second_lemma_p_p_c.set(@arith_nat.numerals_to_num((fn(x347 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x347.0, x347.1)
  })(t349)))
}

///|
let mul_second_lemma_p_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("mul_second_lemma''")

///|
/// `M_taylor_arith.mul_second_lemma''`
pub fn mul_second_lemma_p_p() -> @kernel.Thm {
  mul_second_lemma_p_p_c.get()
}

///|
/// `eval_m_taylor_mul`
pub fn eval_m_taylor_mul(x350 : Int64, x351 : Int64, x352 : Int64, x353 : @kernel.Thm, x354 : @kernel.Thm) -> @kernel.Thm raise {
  let n = x350
  let p_lin = x351
  let p_second = x352
  let taylor1_th = x353
  let taylor2_th = x354
  let (domain_th, diff2_f1_th, lin1_th, second1_th) = @m_taylor.dest_m_taylor_thms(n)(taylor1_th)
  let (_, diff2_f2_th, lin2_th, second2_th) = @m_taylor.dest_m_taylor_thms(n)(taylor2_th)
  let f1_tm = @kernel.rand((fn(x355 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x355)
  })(diff2_f1_th))
  let f2_tm = @kernel.rand((fn(x356 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x356)
  })(diff2_f2_th))
  let (domain_tm, y_tm, w_tm) = @m_taylor.dest_m_cell_domain(@kernel.concl(domain_th))
  let ty = @kernel.type_of(y_tm)
  let x_var = @kernel.mk_var("x", ty)
  let y_var = @kernel.mk_var("y", ty)
  let w_var = @kernel.mk_var("w", ty)
  let f_var = @kernel.mk_var("f", @kernel.type_of(f1_tm))
  let g_var = @kernel.mk_var("g", @kernel.type_of(f2_tm))
  let domain_var = @kernel.mk_var("domain", @kernel.type_of(domain_tm))
  let (_, bounds1_th, df1_th) = m_lin_approx_components(n, lin1_th)
  let (_, bounds2_th, df2_th) = m_lin_approx_components(n, lin2_th)
  let bounds_th = @arith_float.float_interval_mul(p_lin)(bounds1_th)(bounds2_th)
  let bounds_tm = @kernel.rand((fn(x357 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x357)
  })(bounds_th))
  let t359 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let mul_lemma0 = ((x358 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var), (f2_tm, g_var), (y_tm, y_var)]), x358))((fn(x361 : @kernel.Thm) -> @kernel.Thm raise {
    ((x360 : @kernel.Thm) => @kernel.inst_type(t359, x360))(x361)
  })(mul_partial_lemma_p()))
  let mul : (@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = fn(x362 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
    let th1 = x362
    fn(x363 : @kernel.Thm) -> @kernel.Thm raise {
      let th2 = x363
      let (op_star, op_plus) = (@arith_float.float_interval_mul(p_lin), fn(x366 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
        fn(x367 : @kernel.Thm) -> @kernel.Thm raise {
          ((x364 : @kernel.Thm, x365 : @kernel.Thm) => @arith_float.float_interval_add(p_lin, x364, x365))(x366, x367)
        }
      })
      let t368 = op_star(bounds1_th)(th2)
      let mul_th = op_plus(op_star(th1)(bounds2_th))(t368)
      let int_tm = @kernel.rand(@kernel.concl(mul_th))
      let t371 = @kernel.concl(th1)
      let i_tm = (fn(x370 : @kernel.Term) -> @kernel.Term raise {
        (fn(x369 : @kernel.Term) -> @kernel.Term raise {
          @kernel.rand(@kernel.rator(x369))
        })(@kernel.rator(x370))
      })(@equal.lhand(t371))
      let th0 = @kernel.inst_rule(@list.List([(i_tm, @misc_vars.i_var_num()), (int_tm, @misc_vars.int_var())]), mul_lemma0)
      @kernel.eq_mp(th0, mul_th)
    }
  }
  let df_th = eval_all_n2(df1_th, df2_th, true, mul)
  let d_bounds_list = (fn(x372 : @kernel.Term) -> @kernel.Term raise {
    @kernel.rand(@kernel.rator(x372))
  })((fn(x373 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x373)
  })(df_th))
  let dd1 = second_bounded_components(n, second1_th)
  let dd2 = second_bounded_components(n, second2_th)
  let t375 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let mul_second_lemma0 = ((x374 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var), (f2_tm, g_var)]), x374))((fn(x377 : @kernel.Thm) -> @kernel.Thm raise {
    ((x376 : @kernel.Thm) => @kernel.inst_type(t375, x376))(x377)
  })(mul_second_lemma_p()))
  let t379 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let mul_second_lemma1 = ((x378 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var), (f2_tm, g_var)]), x378))((fn(x381 : @kernel.Thm) -> @kernel.Thm raise {
    ((x380 : @kernel.Thm) => @kernel.inst_type(t379, x380))(x381)
  })(mul_second_lemma_p_p()))
  let undisch : (@kernel.Thm) -> @kernel.Thm raise = fn(x383 : @kernel.Thm) -> @kernel.Thm raise {
    @bool.undisch(((x382 : @kernel.Thm) => @bool.spec(x_var, x382))(x383))
  }
  let d1_bounds = @lib.map(fn(x384 : Int64) -> @kernel.Thm raise {
    let i = x384
    let th0_1 = @m_taylor.eval_m_taylor_partial_bound(n)(p_second)(i)(taylor1_th)
    undisch(th0_1)
  }, @lib.range(1L, n))
  let d2_bounds = @lib.map(fn(x385 : Int64) -> @kernel.Thm raise {
    let i_1 = x385
    let th0_2 = @m_taylor.eval_m_taylor_partial_bound(n)(p_second)(i_1)(taylor2_th)
    undisch(th0_2)
  }, @lib.range(1L, n))
  let f1_bound = undisch(@m_taylor.eval_m_taylor_bound(n)(p_second)(taylor1_th))
  let f2_bound = undisch(@m_taylor.eval_m_taylor_bound(n)(p_second)(taylor2_th))
  let mul_second2 : (@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = fn(x386 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
    let th1_1 = x386
    fn(x387 : @kernel.Thm) -> @kernel.Thm raise {
      let th2_1 = x387
      let i_tm_1 = (fn(x388 : @kernel.Term) -> @kernel.Term raise {
        @kernel.rand(@kernel.rator(x388))
      })((fn(x389 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x389)
      })(th1_1))
      let i_int = @num.int64_of_num(@arith_nat.raw_dest_hash(i_tm_1))
      let di1 = @lib.list_nth(d1_bounds, @lib.int64_to_int((i_int - 1L)))
      let di2 = @lib.list_nth(d2_bounds, @lib.int64_to_int((i_int - 1L)))
      let t390 = @misc_functions.my_beta_rule(th2_1)
      let (th1_2, th2_2) = (@misc_functions.my_beta_rule(th1_1), t390)
      let lemma = @kernel.inst_rule(@list.List([(i_tm_1, @misc_vars.i_var_num())]), mul_second_lemma0)
      let mul_second : (@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = fn(x391 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
        let th1_3 = x391
        fn(x392 : @kernel.Thm) -> @kernel.Thm raise {
          let th2_3 = x392
          let t396 = @kernel.concl(th1_3)
          let j_tm = (fn(x395 : @kernel.Term) -> @kernel.Term raise {
            (fn(x394 : @kernel.Term) -> @kernel.Term raise {
              (fn(x393 : @kernel.Term) -> @kernel.Term raise {
                @kernel.rand(@kernel.rator(x393))
              })(@kernel.rator(x394))
            })(@kernel.rator(x395))
          })(@equal.lhand(t396))
          let j_int = @num.int64_of_num(@arith_nat.raw_dest_hash(j_tm))
          let dj1 = @lib.list_nth(d1_bounds, @lib.int64_to_int((j_int - 1L)))
          let dj2 = @lib.list_nth(d2_bounds, @lib.int64_to_int((j_int - 1L)))
          let (op_star_1, op_plus_1) = (@arith_float.float_interval_mul(p_second), fn(x399 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
            fn(x400 : @kernel.Thm) -> @kernel.Thm raise {
              ((x397 : @kernel.Thm, x398 : @kernel.Thm) => @arith_float.float_interval_add(p_second, x397, x398))(x399, x400)
            }
          })
          let t402 = op_star_1(f1_bound)(th2_3)
          let t403 = op_plus_1(op_star_1(dj1)(di2))(t402)
          let t401 = op_star_1(di1)(dj2)
          let mul_th_1 = op_plus_1(op_plus_1(op_star_1(th1_3)(f2_bound))(t401))(t403)
          let int_tm_1 = @kernel.rand(@kernel.concl(mul_th_1))
          let th0_3 = @kernel.inst_rule(@list.List([(j_tm, @misc_vars.j_var_num()), (int_tm_1, @misc_vars.int_var())]), lemma)
          @kernel.eq_mp(th0_3, mul_th_1)
        }
      }
      let mul_th_2 = eval_all_n2(th1_2, th2_2, true, mul_second)
      let list_tm = (fn(x404 : @kernel.Term) -> @kernel.Term raise {
        @kernel.rand(@kernel.rator(x404))
      })((fn(x405 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x405)
      })(mul_th_2))
      let lemma1 = @kernel.inst_rule(@list.List([(i_tm_1, @misc_vars.i_var_num()), (list_tm, @misc_vars.list_var_real_pair())]), mul_second_lemma1)
      @kernel.eq_mp(lemma1, mul_th_2)
    }
  }
  let dd_th0 = eval_all_n2(dd1, dd2, false, mul_second2)
  let dd_list = (fn(x406 : @kernel.Term) -> @kernel.Term raise {
    @kernel.rand(@kernel.rator(x406))
  })((fn(x407 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x407)
  })(dd_th0))
  let dd_th = @bool.gen(x_var, @bool.disch_all(dd_th0))
  let t421 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let th = (fn(x420 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x418 : @kernel.Thm) -> @kernel.Thm raise {
      (fn(x416 : @kernel.Thm) -> @kernel.Thm raise {
        (fn(x414 : @kernel.Thm) -> @kernel.Thm raise {
          (fn(x412 : @kernel.Thm) -> @kernel.Thm raise {
            (fn(x410 : @kernel.Thm) -> @kernel.Thm raise {
              ((x408 : @kernel.Thm) => @misc_functions.my_prove_hyp(dd_th, x408))(((x409 : @kernel.Thm) => @misc_functions.my_prove_hyp(diff2_f1_th, x409))(x410))
            })(((x411 : @kernel.Thm) => @misc_functions.my_prove_hyp(diff2_f2_th, x411))(x412))
          })(((x413 : @kernel.Thm) => @misc_functions.my_prove_hyp(bounds_th, x413))(x414))
        })(((x415 : @kernel.Thm) => @misc_functions.my_prove_hyp(df_th, x415))(x416))
      })(((x417 : @kernel.Thm) => @misc_functions.my_prove_hyp(domain_th, x417))(x418))
    })(((x419 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var), (f2_tm, g_var), (domain_tm, domain_var), (y_tm, y_var), (w_tm, w_var), (bounds_tm, @misc_vars.bounds_var()), (d_bounds_list, @misc_vars.d_bounds_list_var()), (dd_list, @misc_vars.dd_bounds_list_var())]), x419))(x420))
  })((fn(x423 : @kernel.Thm) -> @kernel.Thm raise {
    ((x422 : @kernel.Thm) => @kernel.inst_type(t421, x422))(x423)
  })(mk_m_taylor_mul_p()))
  let eq_th = binary_beta_gen_eq(f1_tm, f2_tm, x_var, @misc_vars.mul_op_real())
  m_taylor_interval_norm(th, eq_th)
}

///|
/// partial_uni_compose'
fn step_31() -> Unit raise {
  partial_uni_compose_p_c.set(@simp.rewrite_rule(@list.List([@theorems.swap_forall_thm(), @equal.gsym(@theorems.right_imp_forall_thm())]))(@multivariate_taylor_compiled.partial_uni_compose_v1()))
}

///|
let partial_uni_compose_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("partial_uni_compose'")

///|
/// `M_taylor_arith.partial_uni_compose'`
pub fn partial_uni_compose_p() -> @kernel.Thm {
  partial_uni_compose_p_c.get()
}

///|
/// second_partial_uni_compose'
fn step_32() -> Unit raise {
  second_partial_uni_compose_p_c.set(@simp.rewrite_rule(@list.List([@theorems.swap_forall_thm(), @equal.gsym(@theorems.right_imp_forall_thm())]))(@multivariate_taylor_compiled.second_partial_uni_compose_v2()))
}

///|
let second_partial_uni_compose_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("second_partial_uni_compose'")

///|
/// `M_taylor_arith.second_partial_uni_compose'`
pub fn second_partial_uni_compose_p() -> @kernel.Thm {
  second_partial_uni_compose_p_c.get()
}

///|
/// all_n1_raw
fn step_33() -> Unit raise {
  let t432 = @term_syntax.parse_term("(all_n : (Num, List[_], (Num, _) -> Bool) -> Bool)(1)")
  let t433 = @simp.gen_rewrite_rule(fn(x430 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x424 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s425 = @equal.rand_conv(x424)
      fn(x426 : @kernel.Term) -> @kernel.Thm raise {
        s425(x426)
      }
    })((fn(x427 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s428 = @equal.depth_conv(x427)
      fn(x429 : @kernel.Term) -> @kernel.Thm raise {
        s428(x429)
      }
    })(x430))
  }, @list.List([@equal.sym(@more_float.num1_eq())]))
  all_n1_raw_c.set(t433((fn(x431 : @kernel.Term) -> @kernel.Thm raise {
    @kernel.refl(x431)
  })(t432)))
}

///|
let all_n1_raw_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("all_n1_raw")

///|
/// `M_taylor_arith.all_n1_raw`
pub fn all_n1_raw() -> @kernel.Thm {
  all_n1_raw_c.get()
}

///|
/// MK_M_TAYLOR_NEG'
fn step_34() -> Unit raise {
  let t468 = @simp.asm_simp_tac(@list.List([@multivariate_taylor_compiled.second_partial_neg_v2()]))
  let t467 = @simp.asm_rewrite_tac(@list.List([]))
  let t462 = @term_syntax.parse_term("(x : Cart[Real, N])")
  let t466 = @tactics.disch_then(fn(x465 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x464 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x459 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s460 = @tactics.mp_tac(x459)
        fn(x461 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s460(x461)
        }
      })(((x463 : @kernel.Thm) => @bool.spec(t462, x463))(x464))
    })(@bool.conjunct1(x465))
  })
  let t458 = @simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.diff2c_domain_alt_v1(), @multivariate_taylor_compiled.diff2_domain()]))
  let t457 = @tactics.undisch_tac(@term_syntax.parse_term("diff2c_domain((domain : (Cart[Real, N], Cart[Real, N])), (f : (Cart[Real, N]) -> Real))"))
  let t454 = @simp.asm_simp_tac(@list.List([@multivariate_taylor_compiled.partial_neg_v1()]))
  let t453 = @simp.asm_rewrite_tac(@list.List([@class.eta_ax()]))
  let t455 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.f_lift_neg_v1()])), (x452 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), @derivatives.differentiable_neg(), x452)), t453)
  let t456 = @list.List([@tactics.then_tac((x451 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), @multivariate_taylor_compiled.diff2c_domain_neg_v2(), x451), @simp.asm_rewrite_tac(@list.List([]))), t455, t454, @tactics.all_tac])
  let t450 = @simp.asm_rewrite_tac(@list.List([]))
  let t449 = @tactics.repeat_tac(@tactics.strip_tac)
  let t447 = @simp.asm_rewrite_tac(@list.List([]))
  let t446 = @tactics.exists_tac(@term_syntax.parse_term("(w : Cart[Real, N])"))
  let t445 = @tactics.match_mp_tac(@multivariate_taylor_compiled.y_in_domain_v1())
  let t444 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t443 = @simp.rewrite_tac(@list.List([]))
  let t442 = @tactics.repeat_tac((x441 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), @multivariate_taylor_compiled.diff2_imp_diff_v2(), x441))
  let t440 = @simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.diff2c_domain_alt_v1(), @multivariate_taylor_compiled.diff2_domain()]))
  let t448 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("diff2c_domain((domain : (Cart[Real, N], Cart[Real, N])), (f : (Cart[Real, N]) -> Real))")), t440), @tactics.strip_tac), t442), t443), t444), t445), t446), t447), @tactics.all_tac])
  let t439 = @tactics.subgoal_then(@term_syntax.parse_term("differentiable(o(lift, (f : (Cart[Real, N]) -> Real)), at((y : Cart[Real, N])))"), fn(x436 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s437 = @tactics.assume_tac(x436)
    fn(x438 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s437(x438)
    }
  })
  let t435 = @tactics.repeat_tac(@tactics.disch_tac)
  let t469 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.m_taylor_interval(), @multivariate_taylor_compiled.m_lin_approx(), @multivariate_taylor_compiled.second_bounded()])), t435), t439), t448), t449), t450), t456), t457), t458), t466), t467), @tactics.disch_tac), t468)
  let t470 = (@term_syntax.parse_term("m_cell_domain((domain : (Cart[Real, N], Cart[Real, N])), (y : Cart[Real, N]), (w : Cart[Real, N])) → diff2c_domain(domain, (f : (Cart[Real, N]) -> Real)) → interval_arith(-f(y), (bounds : (Real, Real))) → all_n(1, (d_bounds_list : List[(Real, Real)]), (i : Num) => (int : (Real, Real)) => interval_arith(-partial(i, f, y), int)) → (∀ x : Cart[Real, N], IN(x, interval([domain])) → all_n(1, (dd_bounds_list : List[List[(Real, Real)]]), (i : Num) => (list_i : List[(Real, Real)]) => all_n(1, list_i, (j : Num) => (int : (Real, Real)) => interval_arith(-partial2(j, i, f, x), int)))) → m_taylor_interval((x : Cart[Real, N]) => -f(x), domain, y, w, bounds, d_bounds_list, dd_bounds_list)"), t469)
  mk_m_taylor_neg_p_c.set(@m_taylor.my_rule_float((fn(x434 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x434.0, x434.1)
  })(t470)))
}

///|
let mk_m_taylor_neg_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MK_M_TAYLOR_NEG'")

///|
/// `M_taylor_arith.MK_M_TAYLOR_NEG'`
pub fn mk_m_taylor_neg_p() -> @kernel.Thm {
  mk_m_taylor_neg_p_c.get()
}

///|
/// MK_M_TAYLOR_ABS_POS'
fn step_35() -> Unit raise {
  let t564 = @simp.asm_simp_tac(@list.List([]))
  let t563 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) * (a : Real) * (b : Real) + real_of_num(1) * (c : Real) == c"))]))
  let t562 = @tactics.disch_then(fn(x560 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x560
    @tactics.all_tac
  })
  let t559 = @simp.asm_simp_tac(@list.List([@taylor_interval_compiled.second_derivative_abs_pos_v1(), @taylor_interval_compiled.derivative_abs_pos_v3()]))
  let t558 = @simp.rewrite_tac(@list.List([@class.eta_ax()]))
  let t555 = @equal.gsym(@trivia.o_thm())
  let t556 = @list.List([@term_syntax.parse_term("abs((_any : Real))")])
  let t553 = @simp.asm_rewrite_tac(@list.List([]))
  let t552 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t554 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@taylor_interval_compiled.diff2_abs_pos_v1()), t552), t553), @tactics.all_tac])
  let t548 = @term_syntax.parse_term("real_abs")
  let t551 = @tactics.disch_then(fn(x550 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x545 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s546 = @tactics.mp_tac(x545)
      fn(x547 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s546(x547)
      }
    })(((x549 : @kernel.Thm) => @bool.spec(t548, x549))(x550))
  })
  let t544 = @simp.asm_rewrite_tac(@list.List([]))
  let t542 = @term_syntax.parse_term("(f : (Cart[Real, N]) -> Real)")
  let t543 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Cart[Real, N])"), t542]), second_partial_uni_compose_p()))
  let t541 = @simp.asm_rewrite_tac(@list.List([]))
  let t536 = @term_syntax.parse_term("(x : Cart[Real, N])")
  let t540 = @tactics.disch_then(fn(x539 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x538 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x533 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s534 = @tactics.mp_tac(x533)
        fn(x535 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s534(x535)
        }
      })(((x537 : @kernel.Thm) => @bool.spec(t536, x537))(x538))
    })(@bool.conjunct1(x539))
  })
  let t532 = @simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.diff2c_domain_alt_v1(), @multivariate_taylor_compiled.diff2_domain()]))
  let t531 = @tactics.undisch_tac(@term_syntax.parse_term("diff2c_domain((domain : (Cart[Real, N], Cart[Real, N])), (f : (Cart[Real, N]) -> Real))"))
  let t526 = @simp.asm_simp_tac(@list.List([@taylor_interval_compiled.derivative_abs_pos_v3(), @realax.real_mul_lid()]))
  let t524 = @simp.asm_rewrite_tac(@list.List([]))
  let t525 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@taylor_interval_compiled.real_differentiable_at_abs_pos_v4()), t524), @tactics.all_tac])
  let t520 = @term_syntax.parse_term("real_abs")
  let t523 = @tactics.disch_then(fn(x522 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x517 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s518 = @tactics.mp_tac(x517)
      fn(x519 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s518(x519)
      }
    })(((x521 : @kernel.Thm) => @bool.spec(t520, x521))(x522))
  })
  let t516 = @simp.asm_rewrite_tac(@list.List([]))
  let t514 = @term_syntax.parse_term("(f : (Cart[Real, N]) -> Real)")
  let t515 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(y : Cart[Real, N])"), t514]), partial_uni_compose_p()))
  let t513 = @simp.rewrite_tac(@list.List([@class.eta_ax()]))
  let t510 = @equal.gsym(@trivia.o_thm())
  let t511 = @list.List([@term_syntax.parse_term("abs((_any : Real))")])
  let t527 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x512 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), t511, t510, x512), t513), t515), t516), t523), @tactics.ants_tac), t525), t526)
  let t528 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (a : Real) → abs(a) == a"))]))
  let t509 = @simp.asm_rewrite_tac(@list.List([]))
  let t508 = @tactics.match_mp_tac(@taylor_interval_compiled.real_differentiable_at_abs_pos_v4())
  let t507 = @simp.asm_rewrite_tac(@list.List([]))
  let t505 = @simp.rewrite_tac(@list.List([@class.eta_ax()]))
  let t502 = @equal.gsym(@trivia.o_thm())
  let t503 = @list.List([@term_syntax.parse_term("abs((_any : Real))")])
  let t529 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x504 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), t503, t502, x504), t505), (x506 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.apply_tac(@multivariate_taylor_compiled.diff_uni_compose_v3(), x506)), t507), t508), t509)
  let t501 = @simp.asm_rewrite_tac(@list.List([]))
  let t500 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t498 = @simp.rewrite_tac(@list.List([@class.eta_ax()]))
  let t497 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@trivia.o_thm())]))
  let t496 = @tactics.repeat_tac(@tactics.strip_tac)
  let t495 = @simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.diff2c_domain()]))
  let t530 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("diff2c_domain((domain : (Cart[Real, N], Cart[Real, N])), (f : (Cart[Real, N]) -> Real))")), t495), t496), t497), t498), (x499 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.apply_tac(@multivariate_taylor_compiled.diff2c_abs_pos_compose_v3(), x499)), @tactics.conj_tac), t500), t501), t529, t528, t527, @tactics.all_tac])
  let t494 = @simp.asm_rewrite_tac(@list.List([]))
  let t493 = @tactics.repeat_tac(@tactics.strip_tac)
  let t491 = @simp.asm_rewrite_tac(@list.List([]))
  let t490 = @tactics.exists_tac(@term_syntax.parse_term("(w : Cart[Real, N])"))
  let t489 = @tactics.match_mp_tac(@multivariate_taylor_compiled.y_in_domain_v1())
  let t492 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(@tactics.match_mp_tac), t489), t490), t491), @tactics.all_tac])
  let t488 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (f : (Cart[Real, N]) -> Real)((y : Cart[Real, N]))"), fn(x485 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s486 = @tactics.assume_tac(x485)
    fn(x487 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s486(x487)
    }
  })
  let t483 = @simp.asm_rewrite_tac(@list.List([]))
  let t482 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t481 = @simp.asm_rewrite_tac(@list.List([]))
  let t480 = @tactics.exists_tac(@term_syntax.parse_term("(f_bounds : (Real, Real))"))
  let t484 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), (x479 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.apply_tac(@taylor_interval_compiled.interval_arith_pos_v1(), x479)), t480), t481), t482), t483), @tactics.all_tac])
  let t478 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Cart[Real, N], IN(x, interval([(domain : (Cart[Real, N], Cart[Real, N]))])) → real_of_num(0) < (f : (Cart[Real, N]) -> Real)(x)"), fn(x475 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s476 = @tactics.assume_tac(x475)
    fn(x477 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s476(x477)
    }
  })
  let t474 = @simp.asm_rewrite_tac(@list.List([]))
  let t473 = @tactics.repeat_tac(@tactics.disch_tac)
  let t472 = @tactics.disch_then(@tactics.strip_assume_tac)
  let t565 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.m_taylor_interval(), @multivariate_taylor_compiled.m_lin_approx(), @multivariate_taylor_compiled.second_bounded(), @class.eta_ax()])), t472), t473), t474), t478), t484), t488), t492), t493), t494), t530), t531), t532), t540), t541), @tactics.disch_tac), t543), t544), t551), @tactics.ants_tac), t554), (x557 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), t556, t555, x557)), t558), t559), t562), t563), t564)
  let t566 = (@term_syntax.parse_term("m_taylor_interval((f : (Cart[Real, N]) -> Real), (domain : (Cart[Real, N], Cart[Real, N])), (y : Cart[Real, N]), (w : Cart[Real, N]), (bounds : (Real, Real)), (d_bounds_list : List[(Real, Real)]), (dd_bounds_list : List[List[(Real, Real)]])) → (∀ x : Cart[Real, N], IN(x, interval([domain])) → interval_arith(f(x), (f_bounds : (Real, Real)))) → interval_pos(f_bounds) → m_taylor_interval((x : Cart[Real, N]) => abs(f(x)), domain, y, w, bounds, d_bounds_list, dd_bounds_list)"), t565)
  mk_m_taylor_abs_pos_p_c.set(@m_taylor.my_rule_float((fn(x471 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x471.0, x471.1)
  })(t566)))
}

///|
let mk_m_taylor_abs_pos_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MK_M_TAYLOR_ABS_POS'")

///|
/// `M_taylor_arith.MK_M_TAYLOR_ABS_POS'`
pub fn mk_m_taylor_abs_pos_p() -> @kernel.Thm {
  mk_m_taylor_abs_pos_p_c.get()
}

///|
/// MK_M_TAYLOR_ABS_NEG'
fn step_36() -> Unit raise {
  let t683 = @simp.asm_simp_tac(@list.List([@equal.gsym(@multivariate_taylor_compiled.second_partial_neg_v2())]))
  let t682 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) * (a : Real) * (b : Real) + -real_of_num(1) * (c : Real) == -c"))]))
  let t681 = @tactics.disch_then(fn(x680 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t679 = @simp.asm_simp_tac(@list.List([@taylor_interval_compiled.second_derivative_abs_neg_v1(), @taylor_interval_compiled.derivative_abs_neg_v3()]))
  let t678 = @simp.rewrite_tac(@list.List([@class.eta_ax()]))
  let t675 = @equal.gsym(@trivia.o_thm())
  let t676 = @list.List([@term_syntax.parse_term("abs((_any : Real))")])
  let t673 = @simp.asm_rewrite_tac(@list.List([]))
  let t672 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t674 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@taylor_interval_compiled.diff2_abs_neg_v1()), t672), t673), @tactics.all_tac])
  let t668 = @term_syntax.parse_term("real_abs")
  let t671 = @tactics.disch_then(fn(x670 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x665 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s666 = @tactics.mp_tac(x665)
      fn(x667 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s666(x667)
      }
    })(((x669 : @kernel.Thm) => @bool.spec(t668, x669))(x670))
  })
  let t664 = @simp.asm_rewrite_tac(@list.List([]))
  let t662 = @term_syntax.parse_term("(f : (Cart[Real, N]) -> Real)")
  let t663 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Cart[Real, N])"), t662]), second_partial_uni_compose_p()))
  let t661 = @simp.asm_rewrite_tac(@list.List([]))
  let t656 = @term_syntax.parse_term("(x : Cart[Real, N])")
  let t660 = @tactics.disch_then(fn(x659 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x658 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x653 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s654 = @tactics.mp_tac(x653)
        fn(x655 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s654(x655)
        }
      })(((x657 : @kernel.Thm) => @bool.spec(t656, x657))(x658))
    })(@bool.conjunct1(x659))
  })
  let t652 = @simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.diff2c_domain_alt_v1(), @multivariate_taylor_compiled.diff2_domain()]))
  let t651 = @tactics.undisch_tac(@term_syntax.parse_term("diff2c_domain((domain : (Cart[Real, N], Cart[Real, N])), (f : (Cart[Real, N]) -> Real))"))
  let t645 = @equal.gsym(@multivariate_taylor_compiled.partial_neg_v1())
  let t646 = @simp.asm_simp_tac(@list.List([@taylor_interval_compiled.derivative_abs_neg_v3(), @equal.gsym(@real.real_neg_minus1()), t645]))
  let t643 = @simp.asm_rewrite_tac(@list.List([]))
  let t644 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@taylor_interval_compiled.real_differentiable_at_abs_neg_v4()), t643), @tactics.all_tac])
  let t639 = @term_syntax.parse_term("real_abs")
  let t642 = @tactics.disch_then(fn(x641 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x636 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s637 = @tactics.mp_tac(x636)
      fn(x638 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s637(x638)
      }
    })(((x640 : @kernel.Thm) => @bool.spec(t639, x640))(x641))
  })
  let t635 = @simp.asm_rewrite_tac(@list.List([]))
  let t633 = @term_syntax.parse_term("(f : (Cart[Real, N]) -> Real)")
  let t634 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(y : Cart[Real, N])"), t633]), partial_uni_compose_p()))
  let t632 = @simp.rewrite_tac(@list.List([@class.eta_ax()]))
  let t629 = @equal.gsym(@trivia.o_thm())
  let t630 = @list.List([@term_syntax.parse_term("abs((_any : Real))")])
  let t647 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x631 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), t630, t629, x631), t632), t634), t635), t642), @tactics.ants_tac), t644), t646)
  let t648 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) < real_of_num(0) → abs(a) == -a"))]))
  let t628 = @simp.asm_rewrite_tac(@list.List([]))
  let t627 = @tactics.match_mp_tac(@taylor_interval_compiled.real_differentiable_at_abs_neg_v4())
  let t626 = @simp.asm_rewrite_tac(@list.List([]))
  let t624 = @simp.rewrite_tac(@list.List([@class.eta_ax()]))
  let t621 = @equal.gsym(@trivia.o_thm())
  let t622 = @list.List([@term_syntax.parse_term("abs((_any : Real))")])
  let t649 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x623 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), t622, t621, x623), t624), (x625 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.apply_tac(@multivariate_taylor_compiled.diff_uni_compose_v3(), x625)), t626), t627), t628)
  let t620 = @simp.asm_simp_tac(@list.List([]))
  let t618 = @simp.rewrite_tac(@list.List([@class.eta_ax()]))
  let t617 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@trivia.o_thm())]))
  let t616 = @tactics.repeat_tac(@tactics.strip_tac)
  let t615 = @simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.diff2c_domain()]))
  let t650 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("diff2c_domain((domain : (Cart[Real, N], Cart[Real, N])), (f : (Cart[Real, N]) -> Real))")), t615), t616), t617), t618), (x619 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.apply_tac(@multivariate_taylor_compiled.diff2c_abs_neg_compose_v3(), x619)), t620), t649, t648, t647, @tactics.all_tac])
  let t614 = @simp.asm_rewrite_tac(@list.List([]))
  let t613 = @tactics.repeat_tac(@tactics.strip_tac)
  let t611 = @simp.asm_rewrite_tac(@list.List([@class.eta_ax()]))
  let t610 = @tactics.match_mp_tac(@derivatives.differentiable_neg())
  let t609 = @tactics.pop_assum(fn(x607 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x607
    @simp.once_rewrite_tac(@list.List([th_1]))
  })
  let t606 = @list.List([@simp.rewrite_tac(@list.List([@class.fun_eq_thm(), @trivia.o_thm(), @vectors.lift_neg(), @vectors.vector_neg_neg()])), @tactics.all_tac])
  let t612 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("o(lift, (f : (Cart[Real, N]) -> Real)) == ((x : Cart[Real, N]) => -o(lift, (t : Cart[Real, N]) => -f(t), x))"), fn(x603 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s604 = @tactics.assume_tac(x603)
    fn(x605 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s604(x605)
    }
  }), t606), t609), t610), t611), @tactics.all_tac])
  let t602 = @tactics.subgoal_then(@term_syntax.parse_term("differentiable(o(lift, (f : (Cart[Real, N]) -> Real)), at((y : Cart[Real, N])))"), fn(x599 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s600 = @tactics.assume_tac(x599)
    fn(x601 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s600(x601)
    }
  })
  let t597 = @simp.asm_rewrite_tac(@list.List([]))
  let t595 = @list.List([@simp.rewrite_tac(@list.List([@calc_int.real_neg_neg(), @class.eta_ax()])), @tactics.all_tac])
  let t598 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(f : (Cart[Real, N]) -> Real) == ((x : Cart[Real, N]) => --f(x))"), fn(x593 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x593
    @simp.once_rewrite_tac(@list.List([th]))
  }), t595), (x596 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.apply_tac(@multivariate_taylor_compiled.diff2c_domain_neg_v2(), x596)), t597), @tactics.all_tac])
  let t592 = @tactics.subgoal_then(@term_syntax.parse_term("diff2c_domain((domain : (Cart[Real, N], Cart[Real, N])), (f : (Cart[Real, N]) -> Real))"), fn(x589 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s590 = @tactics.assume_tac(x589)
    fn(x591 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s590(x591)
    }
  })
  let t587 = @simp.asm_rewrite_tac(@list.List([]))
  let t586 = @tactics.exists_tac(@term_syntax.parse_term("(w : Cart[Real, N])"))
  let t585 = @tactics.match_mp_tac(@multivariate_taylor_compiled.y_in_domain_v1())
  let t588 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(@tactics.match_mp_tac), t585), t586), t587), @tactics.all_tac])
  let t584 = @tactics.subgoal_then(@term_syntax.parse_term("(f : (Cart[Real, N]) -> Real)((y : Cart[Real, N])) < real_of_num(0)"), fn(x581 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s582 = @tactics.assume_tac(x581)
    fn(x583 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s582(x583)
    }
  })
  let t579 = @simp.asm_rewrite_tac(@list.List([]))
  let t578 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t577 = @simp.asm_rewrite_tac(@list.List([]))
  let t576 = @tactics.exists_tac(@term_syntax.parse_term("(f_bounds : (Real, Real))"))
  let t580 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), (x575 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.apply_tac(@taylor_interval_compiled.interval_arith_neg_v1(), x575)), t576), t577), t578), t579), @tactics.all_tac])
  let t574 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Cart[Real, N], IN(x, interval([(domain : (Cart[Real, N], Cart[Real, N]))])) → (f : (Cart[Real, N]) -> Real)(x) < real_of_num(0)"), fn(x571 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s572 = @tactics.assume_tac(x571)
    fn(x573 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s572(x573)
    }
  })
  let t570 = @simp.asm_rewrite_tac(@list.List([]))
  let t569 = @tactics.repeat_tac(@tactics.disch_tac)
  let t568 = @tactics.disch_then(@tactics.strip_assume_tac)
  let t684 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.m_taylor_interval(), @multivariate_taylor_compiled.m_lin_approx(), @multivariate_taylor_compiled.second_bounded(), @class.eta_ax()])), t568), t569), t570), t574), t580), t584), t588), t592), t598), t602), t612), t613), t614), t650), t651), t652), t660), t661), @tactics.disch_tac), t663), t664), t671), @tactics.ants_tac), t674), (x677 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), t676, t675, x677)), t678), t679), t681), t682), t683)
  let t685 = (@term_syntax.parse_term("m_taylor_interval((x : Cart[Real, N]) => -(f : (Cart[Real, N]) -> Real)(x), (domain : (Cart[Real, N], Cart[Real, N])), (y : Cart[Real, N]), (w : Cart[Real, N]), (bounds : (Real, Real)), (d_bounds_list : List[(Real, Real)]), (dd_bounds_list : List[List[(Real, Real)]])) → (∀ x : Cart[Real, N], IN(x, interval([domain])) → interval_arith(f(x), (f_bounds : (Real, Real)))) → interval_neg(f_bounds) → m_taylor_interval((x : Cart[Real, N]) => abs(f(x)), domain, y, w, bounds, d_bounds_list, dd_bounds_list)"), t684)
  mk_m_taylor_abs_neg_p_c.set(@m_taylor.my_rule_float((fn(x567 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x567.0, x567.1)
  })(t685)))
}

///|
let mk_m_taylor_abs_neg_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MK_M_TAYLOR_ABS_NEG'")

///|
/// `M_taylor_arith.MK_M_TAYLOR_ABS_NEG'`
pub fn mk_m_taylor_abs_neg_p() -> @kernel.Thm {
  mk_m_taylor_abs_neg_p_c.get()
}

///|
/// REAL_DIFFERENTIABLE_AT_POW
fn step_37() -> Unit raise {
  let t686 = @simp.simp_tac(@list.List([@realanalysis.real_differentiable_pow_atreal(), @realanalysis.real_differentiable_id()]))
  real_differentiable_at_pow_c.set(@tactics.prove(@term_syntax.parse_term("∀ k : Num, ∀ x : Real, real_differentiable((x : Real) => pow(x, k), atreal(x))"), t686))
}

///|
let real_differentiable_at_pow_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_DIFFERENTIABLE_AT_POW")

///|
/// `M_taylor_arith.REAL_DIFFERENTIABLE_AT_POW`
pub fn real_differentiable_at_pow() -> @kernel.Thm {
  real_differentiable_at_pow_c.get()
}

///|
/// MK_M_TAYLOR_POW
fn step_38() -> Unit raise {
  let t749 = @simp.asm_simp_tac(@list.List([@taylor_interval_compiled.nth_derivative2_v1(), @taylor_interval_compiled.second_derivative_pow_x_v1(), @taylor_interval_compiled.derivative_pow_x_v3()]))
  let t748 = @simp.rewrite_tac(@list.List([@taylor_interval_compiled.diff2_pow_x_v1()]))
  let t744 = @term_syntax.parse_term("(x : Real) => pow(x, (k : Num))")
  let t747 = @tactics.disch_then(fn(x746 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x741 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s742 = @tactics.mp_tac(x741)
      fn(x743 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s742(x743)
      }
    })(((x745 : @kernel.Thm) => @bool.spec(t744, x745))(x746))
  })
  let t740 = @simp.asm_rewrite_tac(@list.List([]))
  let t738 = @term_syntax.parse_term("(f : (Cart[Real, N]) -> Real)")
  let t739 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Cart[Real, N])"), t738]), second_partial_uni_compose_p()))
  let t737 = @simp.asm_rewrite_tac(@list.List([]))
  let t732 = @term_syntax.parse_term("(x : Cart[Real, N])")
  let t736 = @tactics.disch_then(fn(x735 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x734 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x729 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s730 = @tactics.mp_tac(x729)
        fn(x731 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s730(x731)
        }
      })(((x733 : @kernel.Thm) => @bool.spec(t732, x733))(x734))
    })(@bool.conjunct1(x735))
  })
  let t728 = @simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.diff2c_domain_alt_v1(), @multivariate_taylor_compiled.diff2_domain()]))
  let t727 = @tactics.undisch_tac(@term_syntax.parse_term("diff2c_domain((domain : (Cart[Real, N], Cart[Real, N])), (f : (Cart[Real, N]) -> Real))"))
  let t723 = @simp.asm_simp_tac(@list.List([@taylor_interval_compiled.derivative_pow_x_v3()]))
  let t722 = @simp.rewrite_tac(@list.List([real_differentiable_at_pow()]))
  let t718 = @term_syntax.parse_term("(x : Real) => pow(x, (k : Num))")
  let t721 = @tactics.disch_then(fn(x720 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x715 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s716 = @tactics.mp_tac(x715)
      fn(x717 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s716(x717)
      }
    })(((x719 : @kernel.Thm) => @bool.spec(t718, x719))(x720))
  })
  let t714 = @simp.asm_rewrite_tac(@list.List([]))
  let t713 = @term_syntax.parse_term("(f : (Cart[Real, N]) -> Real)")
  let t724 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(y : Cart[Real, N])"), t713]), partial_uni_compose_p())), t714), t721), t722), t723)
  let t725 = @tactics.then_tac((x712 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.apply_tac(@multivariate_taylor_compiled.diff_uni_compose_v3(), x712), @simp.asm_rewrite_tac(@list.List([real_differentiable_at_pow()])))
  let t711 = @simp.asm_rewrite_tac(@list.List([]))
  let t710 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t708 = @tactics.repeat_tac(@tactics.strip_tac)
  let t707 = @simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.diff2c_domain()]))
  let t726 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("diff2c_domain((domain : (Cart[Real, N], Cart[Real, N])), (f : (Cart[Real, N]) -> Real))")), t707), t708), (x709 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.apply_tac(@multivariate_taylor_compiled.diff2c_pow_compose_v3(), x709)), t710), t711), t725, t724, @tactics.all_tac])
  let t706 = @simp.asm_rewrite_tac(@list.List([]))
  let t705 = @tactics.repeat_tac(@tactics.strip_tac)
  let t704 = @list.List([@simp.rewrite_tac(@list.List([@class.fun_eq_thm(), @trivia.o_thm()])), @tactics.all_tac])
  let t703 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Cart[Real, N]) => pow((f : (Cart[Real, N]) -> Real)(x), (k : Num))) == o((x : Real) => pow(x, k), f)"), fn(x700 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s701 = @tactics.assume_tac(x700)
    fn(x702 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s701(x702)
    }
  })
  let t698 = @simp.asm_rewrite_tac(@list.List([]))
  let t697 = @tactics.exists_tac(@term_syntax.parse_term("(w : Cart[Real, N])"))
  let t696 = @tactics.match_mp_tac(@multivariate_taylor_compiled.y_in_domain_v1())
  let t695 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t694 = @simp.rewrite_tac(@list.List([]))
  let t692 = @simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.diff2c_domain_alt_v1(), @multivariate_taylor_compiled.diff2_domain()]))
  let t699 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("diff2c_domain((domain : (Cart[Real, N], Cart[Real, N])), (f : (Cart[Real, N]) -> Real))")), t692), @tactics.strip_tac), (x693 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), @multivariate_taylor_compiled.diff2_imp_diff_v2(), x693)), t694), t695), t696), t697), t698), @tactics.all_tac])
  let t691 = @tactics.subgoal_then(@term_syntax.parse_term("differentiable(o(lift, (f : (Cart[Real, N]) -> Real)), at((y : Cart[Real, N])))"), fn(x688 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s689 = @tactics.assume_tac(x688)
    fn(x690 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s689(x690)
    }
  })
  let t687 = @tactics.repeat_tac(@tactics.disch_tac)
  let t750 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.m_taylor_interval(), @multivariate_taylor_compiled.m_lin_approx(), @multivariate_taylor_compiled.second_bounded(), @class.eta_ax()])), t687), t691), t699), t703), t704), t705), t706), t726), t727), t728), t736), t737), @tactics.disch_tac), t739), t740), t747), t748), t749)
  mk_m_taylor_pow_c.set(@tactics.prove(@term_syntax.parse_term("m_cell_domain((domain : (Cart[Real, N], Cart[Real, N])), (y : Cart[Real, N]), (w : Cart[Real, N])) → diff2c_domain(domain, (f : (Cart[Real, N]) -> Real)) → interval_arith(pow(f(y), (k : Num)), (bounds : (Real, Real))) → all_n(1, (d_bounds_list : List[(Real, Real)]), (i : Num) => (int : (Real, Real)) => interval_arith(real_of_num(k) * pow(f(y), k - 1) * partial(i, f, y), int)) → (∀ x : Cart[Real, N], IN(x, interval([domain])) → all_n(1, (dd_bounds_list : List[List[(Real, Real)]]), (i : Num) => (list_i : List[(Real, Real)]) => all_n(1, list_i, (j : Num) => (int : (Real, Real)) => interval_arith(real_of_num(k * (k - 1)) * pow(f(x), k - 2) * partial(j, f, x) * partial(i, f, x) + real_of_num(k) * pow(f(x), k - 1) * partial2(j, i, f, x), int)))) → m_taylor_interval((x : Cart[Real, N]) => pow(f(x), k), domain, y, w, bounds, d_bounds_list, dd_bounds_list)"), t750))
}

///|
let mk_m_taylor_pow_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MK_M_TAYLOR_POW")

///|
/// `M_taylor_arith.MK_M_TAYLOR_POW`
pub fn mk_m_taylor_pow() -> @kernel.Thm {
  mk_m_taylor_pow_c.get()
}

///|
/// MK_M_TAYLOR_POW2'
fn step_39() -> Unit raise {
  let t758 = @simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * (b : Real) * (c : Real) + a * (x : Real) * (y : Real) == a * (b * c + x * y)"))]))
  let t757 = @simp.rewrite_tac(@list.List([@arith.mult_clauses(), @realarith.real_mul_rid()]))
  let t756 = @simp.asm_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("2 - 1 == 1 && 2 - 2 == 0")), @real.real_pow_1(), @realax.real_pow()]))
  let t754 = @term_syntax.parse_term("(k : Num)")
  let t755 = @tactics.mp_tac(@kernel.inst_rule(@list.List([(@term_syntax.parse_term("2"), t754)]), mk_m_taylor_pow()))
  let t759 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t755), t756), t757), t758)
  let t760 = (@term_syntax.parse_term("m_cell_domain((domain : (Cart[Real, N], Cart[Real, N])), (y : Cart[Real, N]), (w : Cart[Real, N])) → diff2c_domain(domain, (f : (Cart[Real, N]) -> Real)) → interval_arith(pow(f(y), 2), (bounds : (Real, Real))) → all_n(1, (d_bounds_list : List[(Real, Real)]), (i : Num) => (int : (Real, Real)) => interval_arith(real_of_num(2) * f(y) * partial(i, f, y), int)) → (∀ x : Cart[Real, N], IN(x, interval([domain])) → all_n(1, (dd_bounds_list : List[List[(Real, Real)]]), (i : Num) => (list_i : List[(Real, Real)]) => all_n(1, list_i, (j : Num) => (int : (Real, Real)) => interval_arith(real_of_num(2) * (partial(j, f, x) * partial(i, f, x) + f(x) * partial2(j, i, f, x)), int)))) → m_taylor_interval((x : Cart[Real, N]) => pow(f(x), 2), domain, y, w, bounds, d_bounds_list, dd_bounds_list)"), t759)
  let t751 = @simp.pure_rewrite_rule(@list.List([all_n1_raw()]))
  mk_m_taylor_pow2_p_c.set((fn(x752 : @kernel.Thm) -> @kernel.Thm raise {
    @bool.undisch_all(t751(x752))
  })((fn(x753 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x753.0, x753.1)
  })(t760)))
}

///|
let mk_m_taylor_pow2_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MK_M_TAYLOR_POW2'")

///|
/// `M_taylor_arith.MK_M_TAYLOR_POW2'`
pub fn mk_m_taylor_pow2_p() -> @kernel.Thm {
  mk_m_taylor_pow2_p_c.get()
}

///|
/// MK_M_TAYLOR_POW'
fn step_40() -> Unit raise {
  let t791 = @simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(k : Real) * (k1 : Real) * (f2 : Real) * (j : Real) * (i : Real) + k * (f2 * (f : Real)) * (x : Real) == k * f2 * (k1 * j * i + f * x)"))]))
  let t789 = @simp.rewrite_tac(@list.List([@real.real_pow_add(), @real.real_pow_1()]))
  let t790 = @list.List([@tactics.then_tac(@simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(k : Num) >= 2 → k - 1 == k - 2 + 1"))])), t789), @tactics.all_tac])
  let t788 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Real, pow(x, (k : Num) - 1) == pow(x, k - 2) * x"), fn(x785 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s786 = @tactics.assume_tac(x785)
    fn(x787 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s786(x787)
    }
  })
  let t783 = @simp.asm_rewrite_tac(@list.List([]))
  let t781 = @simp.rewrite_tac(@list.List([@real.real_pow_add(), @real.real_pow_1()]))
  let t780 = @tactics.disch_then(fn(x771 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x771
    @simp.gen_rewrite_tac(fn(x779 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x773 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s774 = @equal.land_conv(x773)
        fn(x775 : @kernel.Term) -> @kernel.Thm raise {
          s774(x775)
        }
      })((fn(x776 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s777 = @equal.depth_conv(x776)
        fn(x778 : @kernel.Term) -> @kernel.Thm raise {
          s777(x778)
        }
      })(x779))
    }, @list.List([th]))
  })
  let t770 = @simp.asm_rewrite_tac(@list.List([]))
  let t782 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.mp_tac(@int.arith_rule(@term_syntax.parse_term("(k : Num) >= 2 → k == 1 + (k - 1)")))), t770), t780), t781), @tactics.all_tac])
  let t784 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("∀ x : Real, pow(x, (k : Num)) == x * pow(x, k - 1)"), fn(x767 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s768 = @tactics.assume_tac(x767)
    fn(x769 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s768(x769)
    }
  }), t782), t783), @tactics.all_tac])
  let t766 = @tactics.disch_then(@tactics.match_mp_tac)
  let t765 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_mul()), @theorems.imp_imp()]))
  let t764 = @tactics.mp_tac(mk_m_taylor_pow())
  let t792 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t764), t765), t766), @tactics.conj_tac), t784), t788), t790), t791)
  let t793 = (@term_syntax.parse_term("m_cell_domain((domain : (Cart[Real, N], Cart[Real, N])), (y : Cart[Real, N]), (w : Cart[Real, N])) → diff2c_domain(domain, (f : (Cart[Real, N]) -> Real)) → interval_arith(f(y) * pow(f(y), (k : Num) - 1), (bounds : (Real, Real))) → k >= 2 → all_n(1, (d_bounds_list : List[(Real, Real)]), (i : Num) => (int : (Real, Real)) => interval_arith(real_of_num(k) * pow(f(y), k - 1) * partial(i, f, y), int)) → (∀ x : Cart[Real, N], IN(x, interval([domain])) → all_n(1, (dd_bounds_list : List[List[(Real, Real)]]), (i : Num) => (list_i : List[(Real, Real)]) => all_n(1, list_i, (j : Num) => (int : (Real, Real)) => interval_arith(real_of_num(k) * pow(f(x), k - 2) * (real_of_num(k - 1) * partial(j, f, x) * partial(i, f, x) + f(x) * partial2(j, i, f, x)), int)))) → m_taylor_interval((x : Cart[Real, N]) => pow(f(x), k), domain, y, w, bounds, d_bounds_list, dd_bounds_list)"), t792)
  let t761 = @simp.pure_rewrite_rule(@list.List([all_n1_raw()]))
  mk_m_taylor_pow_p_c.set((fn(x762 : @kernel.Thm) -> @kernel.Thm raise {
    @bool.undisch_all(t761(x762))
  })((fn(x763 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x763.0, x763.1)
  })(t793)))
}

///|
let mk_m_taylor_pow_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MK_M_TAYLOR_POW'")

///|
/// `M_taylor_arith.MK_M_TAYLOR_POW'`
pub fn mk_m_taylor_pow_p() -> @kernel.Thm {
  mk_m_taylor_pow_p_c.get()
}

///|
/// MK_M_TAYLOR_INV'
fn step_41() -> Unit raise {
  let t896 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("pow((a : Real), 3) == a * (a * a)"))]))
  let t895 = @simp.asm_simp_tac(@list.List([@taylor_interval_compiled.second_derivative_inv_v1(), @taylor_interval_compiled.derivative_inv_v3(), @calc_int.real_mul_lneg(), @equal.gsym(@realax.real_sub())]))
  let t894 = @simp.rewrite_tac(@list.List([@class.eta_ax()]))
  let t891 = @equal.gsym(@trivia.o_thm())
  let t892 = @list.List([@term_syntax.parse_term("inv((_any : Real))")])
  let t889 = @simp.asm_rewrite_tac(@list.List([]))
  let t888 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t890 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@taylor_interval_compiled.diff2_inv_v1()), t888), t889), @tactics.all_tac])
  let t884 = @term_syntax.parse_term("inv")
  let t887 = @tactics.disch_then(fn(x886 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x881 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s882 = @tactics.mp_tac(x881)
      fn(x883 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s882(x883)
      }
    })(((x885 : @kernel.Thm) => @bool.spec(t884, x885))(x886))
  })
  let t880 = @simp.asm_rewrite_tac(@list.List([]))
  let t878 = @term_syntax.parse_term("(f : (Cart[Real, N]) -> Real)")
  let t879 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Cart[Real, N])"), t878]), second_partial_uni_compose_p()))
  let t877 = @simp.asm_rewrite_tac(@list.List([]))
  let t872 = @term_syntax.parse_term("(x : Cart[Real, N])")
  let t876 = @tactics.disch_then(fn(x875 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x874 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x869 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s870 = @tactics.mp_tac(x869)
        fn(x871 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s870(x871)
        }
      })(((x873 : @kernel.Thm) => @bool.spec(t872, x873))(x874))
    })(@bool.conjunct1(x875))
  })
  let t868 = @simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.diff2c_domain_alt_v1(), @multivariate_taylor_compiled.diff2_domain()]))
  let t867 = @tactics.undisch_tac(@term_syntax.parse_term("diff2c_domain((domain : (Cart[Real, N], Cart[Real, N])), (f : (Cart[Real, N]) -> Real))"))
  let t863 = @simp.asm_simp_tac(@list.List([@taylor_interval_compiled.derivative_inv_v3()]))
  let t861 = @simp.asm_rewrite_tac(@list.List([]))
  let t862 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@taylor_interval_compiled.real_differentiable_at_inv_v4()), t861), @tactics.all_tac])
  let t857 = @term_syntax.parse_term("inv")
  let t860 = @tactics.disch_then(fn(x859 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x854 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s855 = @tactics.mp_tac(x854)
      fn(x856 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s855(x856)
      }
    })(((x858 : @kernel.Thm) => @bool.spec(t857, x858))(x859))
  })
  let t853 = @simp.asm_rewrite_tac(@list.List([]))
  let t851 = @term_syntax.parse_term("(f : (Cart[Real, N]) -> Real)")
  let t852 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(y : Cart[Real, N])"), t851]), partial_uni_compose_p()))
  let t850 = @simp.rewrite_tac(@list.List([@class.eta_ax()]))
  let t847 = @equal.gsym(@trivia.o_thm())
  let t848 = @list.List([@term_syntax.parse_term("inv((_any : Real))")])
  let t864 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x849 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), t848, t847, x849), t850), t852), t853), t860), @tactics.ants_tac), t862), t863)
  let t846 = @simp.asm_rewrite_tac(@list.List([]))
  let t845 = @tactics.match_mp_tac(@taylor_interval_compiled.real_differentiable_at_inv_v4())
  let t844 = @simp.asm_rewrite_tac(@list.List([]))
  let t842 = @simp.rewrite_tac(@list.List([@class.eta_ax()]))
  let t839 = @equal.gsym(@trivia.o_thm())
  let t840 = @list.List([@term_syntax.parse_term("inv((_any : Real))")])
  let t865 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x841 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), t840, t839, x841), t842), (x843 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.apply_tac(@multivariate_taylor_compiled.diff_uni_compose_v3(), x843)), t844), t845), t846)
  let t838 = @simp.asm_rewrite_tac(@list.List([]))
  let t837 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t835 = @simp.rewrite_tac(@list.List([@class.eta_ax()]))
  let t834 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@trivia.o_thm())]))
  let t833 = @tactics.repeat_tac(@tactics.strip_tac)
  let t832 = @simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.diff2c_domain()]))
  let t866 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("diff2c_domain((domain : (Cart[Real, N], Cart[Real, N])), (f : (Cart[Real, N]) -> Real))")), t832), t833), t834), t835), (x836 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.apply_tac(@multivariate_taylor_compiled.diff2c_inv_compose_v3(), x836)), @tactics.conj_tac), t837), t838), t865, t864, @tactics.all_tac])
  let t831 = @simp.asm_rewrite_tac(@list.List([]))
  let t830 = @tactics.repeat_tac(@tactics.strip_tac)
  let t828 = @simp.asm_rewrite_tac(@list.List([]))
  let t827 = @tactics.exists_tac(@term_syntax.parse_term("(w : Cart[Real, N])"))
  let t826 = @tactics.match_mp_tac(@multivariate_taylor_compiled.y_in_domain_v1())
  let t829 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(@tactics.match_mp_tac), t826), t827), t828), @tactics.all_tac])
  let t825 = @tactics.subgoal_then(@term_syntax.parse_term("!((f : (Cart[Real, N]) -> Real)((y : Cart[Real, N])) == real_of_num(0))"), fn(x822 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s823 = @tactics.assume_tac(x822)
    fn(x824 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s823(x824)
    }
  })
  let t820 = @simp.asm_rewrite_tac(@list.List([]))
  let t819 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t818 = @simp.asm_rewrite_tac(@list.List([]))
  let t817 = @tactics.exists_tac(@term_syntax.parse_term("(f_bounds : (Real, Real))"))
  let t821 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), (x816 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.apply_tac(@taylor_interval_compiled.interval_arith_not_zero_v1(), x816)), t817), t818), t819), t820), @tactics.all_tac])
  let t815 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Cart[Real, N], IN(x, interval([(domain : (Cart[Real, N], Cart[Real, N]))])) → !((f : (Cart[Real, N]) -> Real)(x) == real_of_num(0))"), fn(x812 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s813 = @tactics.assume_tac(x812)
    fn(x814 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s813(x814)
    }
  })
  let t810 = @simp.asm_rewrite_tac(@list.List([]))
  let t809 = @tactics.exists_tac(@term_syntax.parse_term("(w : Cart[Real, N])"))
  let t808 = @tactics.match_mp_tac(@multivariate_taylor_compiled.y_in_domain_v1())
  let t807 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t806 = @simp.rewrite_tac(@list.List([]))
  let t804 = @simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.diff2c_domain_alt_v1(), @multivariate_taylor_compiled.diff2_domain()]))
  let t811 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("diff2c_domain((domain : (Cart[Real, N], Cart[Real, N])), (f : (Cart[Real, N]) -> Real))")), t804), @tactics.strip_tac), (x805 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), @multivariate_taylor_compiled.diff2_imp_diff_v2(), x805)), t806), t807), t808), t809), t810), @tactics.all_tac])
  let t803 = @tactics.subgoal_then(@term_syntax.parse_term("differentiable(o(lift, (f : (Cart[Real, N]) -> Real)), at((y : Cart[Real, N])))"), fn(x800 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s801 = @tactics.assume_tac(x800)
    fn(x802 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s801(x802)
    }
  })
  let t799 = @tactics.repeat_tac(@tactics.disch_tac)
  let t897 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.m_taylor_interval(), @multivariate_taylor_compiled.m_lin_approx(), @multivariate_taylor_compiled.second_bounded(), @class.eta_ax()])), t799), t803), t811), t815), t821), t825), t829), t830), t831), t866), t867), t868), t876), t877), @tactics.disch_tac), t879), t880), t887), @tactics.ants_tac), t890), (x893 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), t892, t891, x893)), t894), t895), t896)
  let t898 = (@term_syntax.parse_term("m_cell_domain((domain : (Cart[Real, N], Cart[Real, N])), (y : Cart[Real, N]), (w : Cart[Real, N])) → (∀ x : Cart[Real, N], IN(x, interval([domain])) → interval_arith((f : (Cart[Real, N]) -> Real)(x), (f_bounds : (Real, Real)))) → interval_not_zero(f_bounds) → diff2c_domain(domain, f) → interval_arith(inv(f(y)), (bounds : (Real, Real))) → all_n(1, (d_bounds_list : List[(Real, Real)]), (i : Num) => (int : (Real, Real)) => interval_arith(-inv(f(y) * f(y)) * partial(i, f, y), int)) → (∀ x : Cart[Real, N], IN(x, interval([domain])) → all_n(1, (dd_bounds_list : List[List[(Real, Real)]]), (i : Num) => (list_i : List[(Real, Real)]) => all_n(1, list_i, (j : Num) => (int : (Real, Real)) => interval_arith(real_of_num(2) * inv(f(x) * (f(x) * f(x))) * partial(j, f, x) * partial(i, f, x) - inv(f(x) * f(x)) * partial2(j, i, f, x), int)))) → m_taylor_interval((x : Cart[Real, N]) => inv(f(x)), domain, y, w, bounds, d_bounds_list, dd_bounds_list)"), t897)
  let t794 = @simp.pure_rewrite_rule(@list.List([@more_float.float2_eq()]))
  mk_m_taylor_inv_p_c.set((fn(x797 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x796 : @kernel.Thm) -> @kernel.Thm raise {
      (fn(x795 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.undisch_all(t794(x795))
      })(@bool.disch_all(x796))
    })(@m_taylor.my_rule_float(x797))
  })((fn(x798 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x798.0, x798.1)
  })(t898)))
}

///|
let mk_m_taylor_inv_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MK_M_TAYLOR_INV'")

///|
/// `M_taylor_arith.MK_M_TAYLOR_INV'`
pub fn mk_m_taylor_inv_p() -> @kernel.Thm {
  mk_m_taylor_inv_p_c.get()
}

///|
/// MK_M_TAYLOR_SQRT'
fn step_42() -> Unit raise {
  let t1010 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(4) * ((a : Real) * (b : Real)) == real_of_num(2) * a * (real_of_num(2) * b)"))]))
  let t1008 = @simp.asm_rewrite_tac(@list.List([]))
  let t1007 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t1009 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realarith.real_lt_imp_le()), t1007), t1008), @tactics.all_tac])
  let t1004 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("pow((a : Real), 3) == a * pow(a, 2)"))]))
  let t1003 = @tactics.disch_then(fn(x1001 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x1001
    @tactics.all_tac
  })
  let t1000 = @simp.asm_simp_tac(@list.List([@taylor_interval_compiled.second_derivative_sqrt_v1(), @taylor_interval_compiled.derivative_sqrt_v3()]))
  let t999 = @simp.rewrite_tac(@list.List([@class.eta_ax()]))
  let t996 = @equal.gsym(@trivia.o_thm())
  let t997 = @list.List([@term_syntax.parse_term("sqrt((_any : Real))")])
  let t994 = @simp.asm_rewrite_tac(@list.List([]))
  let t993 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t995 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@taylor_interval_compiled.diff2_sqrt_v1()), t993), t994), @tactics.all_tac])
  let t989 = @term_syntax.parse_term("sqrt")
  let t992 = @tactics.disch_then(fn(x991 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x986 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s987 = @tactics.mp_tac(x986)
      fn(x988 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s987(x988)
      }
    })(((x990 : @kernel.Thm) => @bool.spec(t989, x990))(x991))
  })
  let t985 = @simp.asm_rewrite_tac(@list.List([]))
  let t983 = @term_syntax.parse_term("(f : (Cart[Real, N]) -> Real)")
  let t984 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Cart[Real, N])"), t983]), second_partial_uni_compose_p()))
  let t982 = @simp.asm_rewrite_tac(@list.List([]))
  let t977 = @term_syntax.parse_term("(x : Cart[Real, N])")
  let t981 = @tactics.disch_then(fn(x980 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x979 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x974 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s975 = @tactics.mp_tac(x974)
        fn(x976 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s975(x976)
        }
      })(((x978 : @kernel.Thm) => @bool.spec(t977, x978))(x979))
    })(@bool.conjunct1(x980))
  })
  let t973 = @simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.diff2c_domain_alt_v1(), @multivariate_taylor_compiled.diff2_domain()]))
  let t972 = @tactics.undisch_tac(@term_syntax.parse_term("diff2c_domain((domain : (Cart[Real, N], Cart[Real, N])), (f : (Cart[Real, N]) -> Real))"))
  let t968 = @simp.asm_simp_tac(@list.List([@taylor_interval_compiled.derivative_sqrt_v3()]))
  let t966 = @simp.asm_rewrite_tac(@list.List([]))
  let t967 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.real_differentiable_at_sqrt()), t966), @tactics.all_tac])
  let t962 = @term_syntax.parse_term("sqrt")
  let t965 = @tactics.disch_then(fn(x964 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x959 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s960 = @tactics.mp_tac(x959)
      fn(x961 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s960(x961)
      }
    })(((x963 : @kernel.Thm) => @bool.spec(t962, x963))(x964))
  })
  let t958 = @simp.asm_rewrite_tac(@list.List([]))
  let t956 = @term_syntax.parse_term("(f : (Cart[Real, N]) -> Real)")
  let t957 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(y : Cart[Real, N])"), t956]), partial_uni_compose_p()))
  let t955 = @simp.rewrite_tac(@list.List([@class.eta_ax()]))
  let t952 = @equal.gsym(@trivia.o_thm())
  let t953 = @list.List([@term_syntax.parse_term("sqrt((_any : Real))")])
  let t969 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x954 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), t953, t952, x954), t955), t957), t958), t965), @tactics.ants_tac), t967), t968)
  let t951 = @simp.asm_rewrite_tac(@list.List([]))
  let t950 = @tactics.match_mp_tac(@realanalysis.real_differentiable_at_sqrt())
  let t949 = @simp.asm_rewrite_tac(@list.List([]))
  let t947 = @simp.rewrite_tac(@list.List([@class.eta_ax()]))
  let t944 = @equal.gsym(@trivia.o_thm())
  let t945 = @list.List([@term_syntax.parse_term("sqrt((_any : Real))")])
  let t970 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x946 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), t945, t944, x946), t947), (x948 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.apply_tac(@multivariate_taylor_compiled.diff_uni_compose_v3(), x948)), t949), t950), t951)
  let t943 = @simp.asm_rewrite_tac(@list.List([]))
  let t942 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t940 = @simp.rewrite_tac(@list.List([@class.eta_ax()]))
  let t939 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@trivia.o_thm())]))
  let t938 = @tactics.repeat_tac(@tactics.strip_tac)
  let t937 = @simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.diff2c_domain()]))
  let t971 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("diff2c_domain((domain : (Cart[Real, N], Cart[Real, N])), (f : (Cart[Real, N]) -> Real))")), t937), t938), t939), t940), (x941 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.apply_tac(@multivariate_taylor_compiled.diff2c_sqrt_compose_v3(), x941)), @tactics.conj_tac), t942), t943), t970, t969, @tactics.all_tac])
  let t936 = @simp.asm_rewrite_tac(@list.List([]))
  let t935 = @tactics.repeat_tac(@tactics.strip_tac)
  let t933 = @simp.asm_rewrite_tac(@list.List([]))
  let t932 = @tactics.exists_tac(@term_syntax.parse_term("(w : Cart[Real, N])"))
  let t931 = @tactics.match_mp_tac(@multivariate_taylor_compiled.y_in_domain_v1())
  let t934 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(@tactics.match_mp_tac), t931), t932), t933), @tactics.all_tac])
  let t930 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (f : (Cart[Real, N]) -> Real)((y : Cart[Real, N]))"), fn(x927 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s928 = @tactics.assume_tac(x927)
    fn(x929 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s928(x929)
    }
  })
  let t925 = @simp.asm_rewrite_tac(@list.List([]))
  let t924 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t923 = @simp.asm_rewrite_tac(@list.List([]))
  let t922 = @tactics.exists_tac(@term_syntax.parse_term("(f_bounds : (Real, Real))"))
  let t926 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), (x921 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.apply_tac(@taylor_interval_compiled.interval_arith_pos_v1(), x921)), t922), t923), t924), t925), @tactics.all_tac])
  let t920 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Cart[Real, N], IN(x, interval([(domain : (Cart[Real, N], Cart[Real, N]))])) → real_of_num(0) < (f : (Cart[Real, N]) -> Real)(x)"), fn(x917 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s918 = @tactics.assume_tac(x917)
    fn(x919 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s918(x919)
    }
  })
  let t915 = @simp.asm_rewrite_tac(@list.List([]))
  let t914 = @tactics.exists_tac(@term_syntax.parse_term("(w : Cart[Real, N])"))
  let t913 = @tactics.match_mp_tac(@multivariate_taylor_compiled.y_in_domain_v1())
  let t912 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t911 = @simp.rewrite_tac(@list.List([]))
  let t909 = @simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.diff2c_domain_alt_v1(), @multivariate_taylor_compiled.diff2_domain()]))
  let t916 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("diff2c_domain((domain : (Cart[Real, N], Cart[Real, N])), (f : (Cart[Real, N]) -> Real))")), t909), @tactics.strip_tac), (x910 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), @multivariate_taylor_compiled.diff2_imp_diff_v2(), x910)), t911), t912), t913), t914), t915), @tactics.all_tac])
  let t908 = @tactics.subgoal_then(@term_syntax.parse_term("differentiable(o(lift, (f : (Cart[Real, N]) -> Real)), at((y : Cart[Real, N])))"), fn(x905 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s906 = @tactics.assume_tac(x905)
    fn(x907 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s906(x907)
    }
  })
  let t904 = @tactics.repeat_tac(@tactics.disch_tac)
  let t1011 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.m_taylor_interval(), @multivariate_taylor_compiled.m_lin_approx(), @multivariate_taylor_compiled.second_bounded(), @class.eta_ax()])), t904), t908), t916), t920), t926), t930), t934), t935), t936), t971), t972), t973), t981), t982), @tactics.disch_tac), t984), t985), t992), @tactics.ants_tac), t995), (x998 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), t997, t996, x998)), t999), t1000), t1003), t1004), (x1005 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), @real.sqrt_mul(), x1005)), (x1006 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), @real.pow_2_sqrt(), x1006)), t1009), t1010)
  let t1012 = (@term_syntax.parse_term("m_cell_domain((domain : (Cart[Real, N], Cart[Real, N])), (y : Cart[Real, N]), (w : Cart[Real, N])) → (∀ x : Cart[Real, N], IN(x, interval([domain])) → interval_arith((f : (Cart[Real, N]) -> Real)(x), (f_bounds : (Real, Real)))) → interval_pos(f_bounds) → diff2c_domain(domain, f) → interval_arith(sqrt(f(y)), (bounds : (Real, Real))) → all_n(1, (d_bounds_list : List[(Real, Real)]), (i : Num) => (int : (Real, Real)) => interval_arith(inv(real_of_num(2) * sqrt(f(y))) * partial(i, f, y), int)) → (∀ x : Cart[Real, N], IN(x, interval([domain])) → all_n(1, (dd_bounds_list : List[List[(Real, Real)]]), (i : Num) => (list_i : List[(Real, Real)]) => all_n(1, list_i, (j : Num) => (int : (Real, Real)) => interval_arith(-inv(real_of_num(2) * sqrt(f(x)) * (real_of_num(2) * f(x))) * partial(j, f, x) * partial(i, f, x) + inv(real_of_num(2) * sqrt(f(x))) * partial2(j, i, f, x), int)))) → m_taylor_interval((x : Cart[Real, N]) => sqrt(f(x)), domain, y, w, bounds, d_bounds_list, dd_bounds_list)"), t1011)
  let t899 = @simp.pure_rewrite_rule(@list.List([@more_float.float2_eq(), @more_float.float4_eq()]))
  mk_m_taylor_sqrt_p_c.set((fn(x902 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x901 : @kernel.Thm) -> @kernel.Thm raise {
      (fn(x900 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.undisch_all(t899(x900))
      })(@bool.disch_all(x901))
    })(@m_taylor.my_rule_float(x902))
  })((fn(x903 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x903.0, x903.1)
  })(t1012)))
}

///|
let mk_m_taylor_sqrt_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MK_M_TAYLOR_SQRT'")

///|
/// `M_taylor_arith.MK_M_TAYLOR_SQRT'`
pub fn mk_m_taylor_sqrt_p() -> @kernel.Thm {
  mk_m_taylor_sqrt_p_c.get()
}

///|
/// MK_M_TAYLOR_EXP'
fn step_43() -> Unit raise {
  let t1092 = @simp.asm_simp_tac(@list.List([@taylor_interval_compiled.nth_derivative2_v1(), @taylor_interval_compiled.second_derivative_exp_v1(), @taylor_interval_compiled.derivative_exp_v3()]))
  let t1091 = @simp.rewrite_tac(@list.List([@class.eta_ax()]))
  let t1088 = @equal.gsym(@trivia.o_thm())
  let t1089 = @list.List([@term_syntax.parse_term("exp((_any : Real))")])
  let t1087 = @simp.rewrite_tac(@list.List([@taylor_interval_compiled.diff2_exp_v1()]))
  let t1083 = @term_syntax.parse_term("exp")
  let t1086 = @tactics.disch_then(fn(x1085 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1080 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1081 = @tactics.mp_tac(x1080)
      fn(x1082 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1081(x1082)
      }
    })(((x1084 : @kernel.Thm) => @bool.spec(t1083, x1084))(x1085))
  })
  let t1079 = @simp.asm_rewrite_tac(@list.List([]))
  let t1077 = @term_syntax.parse_term("(f : (Cart[Real, N]) -> Real)")
  let t1078 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Cart[Real, N])"), t1077]), second_partial_uni_compose_p()))
  let t1076 = @simp.asm_rewrite_tac(@list.List([]))
  let t1071 = @term_syntax.parse_term("(x : Cart[Real, N])")
  let t1075 = @tactics.disch_then(fn(x1074 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1073 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1068 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s1069 = @tactics.mp_tac(x1068)
        fn(x1070 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s1069(x1070)
        }
      })(((x1072 : @kernel.Thm) => @bool.spec(t1071, x1072))(x1073))
    })(@bool.conjunct1(x1074))
  })
  let t1067 = @simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.diff2c_domain_alt_v1(), @multivariate_taylor_compiled.diff2_domain()]))
  let t1066 = @tactics.undisch_tac(@term_syntax.parse_term("diff2c_domain((domain : (Cart[Real, N], Cart[Real, N])), (f : (Cart[Real, N]) -> Real))"))
  let t1062 = @simp.asm_simp_tac(@list.List([@taylor_interval_compiled.derivative_exp_v3()]))
  let t1061 = @simp.rewrite_tac(@list.List([@realanalysis.real_differentiable_at_exp()]))
  let t1057 = @term_syntax.parse_term("exp")
  let t1060 = @tactics.disch_then(fn(x1059 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1054 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1055 = @tactics.mp_tac(x1054)
      fn(x1056 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1055(x1056)
      }
    })(((x1058 : @kernel.Thm) => @bool.spec(t1057, x1058))(x1059))
  })
  let t1053 = @simp.asm_rewrite_tac(@list.List([]))
  let t1051 = @term_syntax.parse_term("(f : (Cart[Real, N]) -> Real)")
  let t1052 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(y : Cart[Real, N])"), t1051]), partial_uni_compose_p()))
  let t1050 = @simp.rewrite_tac(@list.List([@class.eta_ax()]))
  let t1047 = @equal.gsym(@trivia.o_thm())
  let t1048 = @list.List([@term_syntax.parse_term("exp((_any : Real))")])
  let t1063 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x1049 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), t1048, t1047, x1049), t1050), t1052), t1053), t1060), t1061), t1062)
  let t1046 = @simp.rewrite_tac(@list.List([@realanalysis.real_differentiable_at_exp()]))
  let t1045 = @simp.asm_rewrite_tac(@list.List([]))
  let t1043 = @simp.rewrite_tac(@list.List([@class.eta_ax()]))
  let t1040 = @equal.gsym(@trivia.o_thm())
  let t1041 = @list.List([@term_syntax.parse_term("exp((_any : Real))")])
  let t1064 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x1042 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), t1041, t1040, x1042), t1043), (x1044 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.apply_tac(@multivariate_taylor_compiled.diff_uni_compose_v3(), x1044)), t1045), t1046)
  let t1039 = @simp.asm_rewrite_tac(@list.List([]))
  let t1038 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t1036 = @simp.rewrite_tac(@list.List([@class.eta_ax()]))
  let t1035 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@trivia.o_thm())]))
  let t1034 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1033 = @simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.diff2c_domain()]))
  let t1065 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("diff2c_domain((domain : (Cart[Real, N], Cart[Real, N])), (f : (Cart[Real, N]) -> Real))")), t1033), t1034), t1035), t1036), (x1037 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.apply_tac(@multivariate_taylor_compiled.diff2c_exp_compose_v3(), x1037)), t1038), t1039), t1064, t1063, @tactics.all_tac])
  let t1032 = @simp.asm_rewrite_tac(@list.List([]))
  let t1031 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1029 = @simp.asm_rewrite_tac(@list.List([]))
  let t1028 = @tactics.exists_tac(@term_syntax.parse_term("(w : Cart[Real, N])"))
  let t1027 = @tactics.match_mp_tac(@multivariate_taylor_compiled.y_in_domain_v1())
  let t1026 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t1025 = @simp.rewrite_tac(@list.List([]))
  let t1023 = @simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.diff2c_domain_alt_v1(), @multivariate_taylor_compiled.diff2_domain()]))
  let t1030 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("diff2c_domain((domain : (Cart[Real, N], Cart[Real, N])), (f : (Cart[Real, N]) -> Real))")), t1023), @tactics.strip_tac), (x1024 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), @multivariate_taylor_compiled.diff2_imp_diff_v2(), x1024)), t1025), t1026), t1027), t1028), t1029), @tactics.all_tac])
  let t1022 = @tactics.subgoal_then(@term_syntax.parse_term("differentiable(o(lift, (f : (Cart[Real, N]) -> Real)), at((y : Cart[Real, N])))"), fn(x1019 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1020 = @tactics.assume_tac(x1019)
    fn(x1021 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1020(x1021)
    }
  })
  let t1018 = @tactics.repeat_tac(@tactics.disch_tac)
  let t1093 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.m_taylor_interval(), @multivariate_taylor_compiled.m_lin_approx(), @multivariate_taylor_compiled.second_bounded(), @class.eta_ax()])), t1018), t1022), t1030), t1031), t1032), t1065), t1066), t1067), t1075), t1076), @tactics.disch_tac), t1078), t1079), t1086), t1087), (x1090 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), t1089, t1088, x1090)), t1091), t1092)
  let t1094 = (@term_syntax.parse_term("m_cell_domain((domain : (Cart[Real, N], Cart[Real, N])), (y : Cart[Real, N]), (w : Cart[Real, N])) → diff2c_domain(domain, (f : (Cart[Real, N]) -> Real)) → interval_arith(exp(f(y)), (bounds : (Real, Real))) → all_n(1, (d_bounds_list : List[(Real, Real)]), (i : Num) => (int : (Real, Real)) => interval_arith(exp(f(y)) * partial(i, f, y), int)) → (∀ x : Cart[Real, N], IN(x, interval([domain])) → all_n(1, (dd_bounds_list : List[List[(Real, Real)]]), (i : Num) => (list_i : List[(Real, Real)]) => all_n(1, list_i, (j : Num) => (int : (Real, Real)) => interval_arith(exp(f(x)) * partial(j, f, x) * partial(i, f, x) + exp(f(x)) * partial2(j, i, f, x), int)))) → m_taylor_interval((x : Cart[Real, N]) => exp(f(x)), domain, y, w, bounds, d_bounds_list, dd_bounds_list)"), t1093)
  let t1013 = @simp.pure_rewrite_rule(@list.List([@more_float.float1_eq()]))
  mk_m_taylor_exp_p_c.set((fn(x1016 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x1015 : @kernel.Thm) -> @kernel.Thm raise {
      (fn(x1014 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.undisch_all(t1013(x1014))
      })(@bool.disch_all(x1015))
    })(@m_taylor.my_rule_float(x1016))
  })((fn(x1017 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x1017.0, x1017.1)
  })(t1094)))
}

///|
let mk_m_taylor_exp_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MK_M_TAYLOR_EXP'")

///|
/// `M_taylor_arith.MK_M_TAYLOR_EXP'`
pub fn mk_m_taylor_exp_p() -> @kernel.Thm {
  mk_m_taylor_exp_p_c.get()
}

///|
/// MK_M_TAYLOR_LOG'
fn step_44() -> Unit raise {
  let t1196 = @simp.asm_simp_tac(@list.List([@taylor_interval_compiled.second_derivative_log_v1(), @taylor_interval_compiled.derivative_log_v3(), @real.real_inv_pow()]))
  let t1195 = @simp.rewrite_tac(@list.List([@class.eta_ax()]))
  let t1192 = @equal.gsym(@trivia.o_thm())
  let t1193 = @list.List([@term_syntax.parse_term("log((_any : Real))")])
  let t1190 = @simp.asm_rewrite_tac(@list.List([]))
  let t1189 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t1191 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@taylor_interval_compiled.diff2_log_v1()), t1189), t1190), @tactics.all_tac])
  let t1185 = @term_syntax.parse_term("log")
  let t1188 = @tactics.disch_then(fn(x1187 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1182 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1183 = @tactics.mp_tac(x1182)
      fn(x1184 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1183(x1184)
      }
    })(((x1186 : @kernel.Thm) => @bool.spec(t1185, x1186))(x1187))
  })
  let t1181 = @simp.asm_rewrite_tac(@list.List([]))
  let t1179 = @term_syntax.parse_term("(f : (Cart[Real, N]) -> Real)")
  let t1180 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Cart[Real, N])"), t1179]), second_partial_uni_compose_p()))
  let t1178 = @simp.asm_rewrite_tac(@list.List([]))
  let t1173 = @term_syntax.parse_term("(x : Cart[Real, N])")
  let t1177 = @tactics.disch_then(fn(x1176 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1175 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1170 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s1171 = @tactics.mp_tac(x1170)
        fn(x1172 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s1171(x1172)
        }
      })(((x1174 : @kernel.Thm) => @bool.spec(t1173, x1174))(x1175))
    })(@bool.conjunct1(x1176))
  })
  let t1169 = @simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.diff2c_domain_alt_v1(), @multivariate_taylor_compiled.diff2_domain()]))
  let t1168 = @tactics.undisch_tac(@term_syntax.parse_term("diff2c_domain((domain : (Cart[Real, N], Cart[Real, N])), (f : (Cart[Real, N]) -> Real))"))
  let t1164 = @simp.asm_simp_tac(@list.List([@taylor_interval_compiled.derivative_log_v3()]))
  let t1162 = @simp.asm_rewrite_tac(@list.List([]))
  let t1163 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.real_differentiable_at_log()), t1162), @tactics.all_tac])
  let t1158 = @term_syntax.parse_term("log")
  let t1161 = @tactics.disch_then(fn(x1160 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1155 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1156 = @tactics.mp_tac(x1155)
      fn(x1157 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1156(x1157)
      }
    })(((x1159 : @kernel.Thm) => @bool.spec(t1158, x1159))(x1160))
  })
  let t1154 = @simp.asm_rewrite_tac(@list.List([]))
  let t1152 = @term_syntax.parse_term("(f : (Cart[Real, N]) -> Real)")
  let t1153 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(y : Cart[Real, N])"), t1152]), partial_uni_compose_p()))
  let t1151 = @simp.rewrite_tac(@list.List([@class.eta_ax()]))
  let t1148 = @equal.gsym(@trivia.o_thm())
  let t1149 = @list.List([@term_syntax.parse_term("log((_any : Real))")])
  let t1165 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x1150 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), t1149, t1148, x1150), t1151), t1153), t1154), t1161), @tactics.ants_tac), t1163), t1164)
  let t1147 = @simp.asm_rewrite_tac(@list.List([]))
  let t1146 = @tactics.match_mp_tac(@realanalysis.real_differentiable_at_log())
  let t1145 = @simp.asm_rewrite_tac(@list.List([]))
  let t1143 = @simp.rewrite_tac(@list.List([@class.eta_ax()]))
  let t1140 = @equal.gsym(@trivia.o_thm())
  let t1141 = @list.List([@term_syntax.parse_term("log((_any : Real))")])
  let t1166 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x1142 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), t1141, t1140, x1142), t1143), (x1144 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.apply_tac(@multivariate_taylor_compiled.diff_uni_compose_v3(), x1144)), t1145), t1146), t1147)
  let t1139 = @simp.asm_rewrite_tac(@list.List([]))
  let t1138 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t1136 = @simp.rewrite_tac(@list.List([@class.eta_ax()]))
  let t1135 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@trivia.o_thm())]))
  let t1134 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1133 = @simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.diff2c_domain()]))
  let t1167 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("diff2c_domain((domain : (Cart[Real, N], Cart[Real, N])), (f : (Cart[Real, N]) -> Real))")), t1133), t1134), t1135), t1136), (x1137 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.apply_tac(@multivariate_taylor_compiled.diff2c_log_compose_v3(), x1137)), @tactics.conj_tac), t1138), t1139), t1166, t1165, @tactics.all_tac])
  let t1132 = @simp.asm_rewrite_tac(@list.List([]))
  let t1131 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1129 = @simp.asm_rewrite_tac(@list.List([]))
  let t1128 = @tactics.exists_tac(@term_syntax.parse_term("(w : Cart[Real, N])"))
  let t1127 = @tactics.match_mp_tac(@multivariate_taylor_compiled.y_in_domain_v1())
  let t1130 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(@tactics.match_mp_tac), t1127), t1128), t1129), @tactics.all_tac])
  let t1126 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (f : (Cart[Real, N]) -> Real)((y : Cart[Real, N]))"), fn(x1123 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1124 = @tactics.assume_tac(x1123)
    fn(x1125 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1124(x1125)
    }
  })
  let t1121 = @simp.asm_rewrite_tac(@list.List([]))
  let t1120 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t1119 = @simp.asm_rewrite_tac(@list.List([]))
  let t1118 = @tactics.exists_tac(@term_syntax.parse_term("(f_bounds : (Real, Real))"))
  let t1122 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), (x1117 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.apply_tac(@taylor_interval_compiled.interval_arith_pos_v1(), x1117)), t1118), t1119), t1120), t1121), @tactics.all_tac])
  let t1116 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Cart[Real, N], IN(x, interval([(domain : (Cart[Real, N], Cart[Real, N]))])) → real_of_num(0) < (f : (Cart[Real, N]) -> Real)(x)"), fn(x1113 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1114 = @tactics.assume_tac(x1113)
    fn(x1115 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1114(x1115)
    }
  })
  let t1111 = @simp.asm_rewrite_tac(@list.List([]))
  let t1110 = @tactics.exists_tac(@term_syntax.parse_term("(w : Cart[Real, N])"))
  let t1109 = @tactics.match_mp_tac(@multivariate_taylor_compiled.y_in_domain_v1())
  let t1108 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t1107 = @simp.rewrite_tac(@list.List([]))
  let t1105 = @simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.diff2c_domain_alt_v1(), @multivariate_taylor_compiled.diff2_domain()]))
  let t1112 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("diff2c_domain((domain : (Cart[Real, N], Cart[Real, N])), (f : (Cart[Real, N]) -> Real))")), t1105), @tactics.strip_tac), (x1106 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), @multivariate_taylor_compiled.diff2_imp_diff_v2(), x1106)), t1107), t1108), t1109), t1110), t1111), @tactics.all_tac])
  let t1104 = @tactics.subgoal_then(@term_syntax.parse_term("differentiable(o(lift, (f : (Cart[Real, N]) -> Real)), at((y : Cart[Real, N])))"), fn(x1101 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1102 = @tactics.assume_tac(x1101)
    fn(x1103 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1102(x1103)
    }
  })
  let t1100 = @tactics.repeat_tac(@tactics.disch_tac)
  let t1197 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.m_taylor_interval(), @multivariate_taylor_compiled.m_lin_approx(), @multivariate_taylor_compiled.second_bounded(), @class.eta_ax()])), t1100), t1104), t1112), t1116), t1122), t1126), t1130), t1131), t1132), t1167), t1168), t1169), t1177), t1178), @tactics.disch_tac), t1180), t1181), t1188), @tactics.ants_tac), t1191), (x1194 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), t1193, t1192, x1194)), t1195), t1196)
  let t1198 = (@term_syntax.parse_term("m_cell_domain((domain : (Cart[Real, N], Cart[Real, N])), (y : Cart[Real, N]), (w : Cart[Real, N])) → (∀ x : Cart[Real, N], IN(x, interval([domain])) → interval_arith((f : (Cart[Real, N]) -> Real)(x), (f_bounds : (Real, Real)))) → interval_pos(f_bounds) → diff2c_domain(domain, f) → interval_arith(log(f(y)), (bounds : (Real, Real))) → all_n(1, (d_bounds_list : List[(Real, Real)]), (i : Num) => (int : (Real, Real)) => interval_arith(inv(f(y)) * partial(i, f, y), int)) → (∀ x : Cart[Real, N], IN(x, interval([domain])) → all_n(1, (dd_bounds_list : List[List[(Real, Real)]]), (i : Num) => (list_i : List[(Real, Real)]) => all_n(1, list_i, (j : Num) => (int : (Real, Real)) => interval_arith(-pow(inv(f(x)), 2) * partial(j, f, x) * partial(i, f, x) + inv(f(x)) * partial2(j, i, f, x), int)))) → m_taylor_interval((x : Cart[Real, N]) => log(f(x)), domain, y, w, bounds, d_bounds_list, dd_bounds_list)"), t1197)
  let t1095 = @simp.pure_rewrite_rule(@list.List([@more_float.num2_eq()]))
  mk_m_taylor_log_p_c.set((fn(x1098 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x1097 : @kernel.Thm) -> @kernel.Thm raise {
      (fn(x1096 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.undisch_all(t1095(x1096))
      })(@bool.disch_all(x1097))
    })(@m_taylor.my_rule_float(x1098))
  })((fn(x1099 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x1099.0, x1099.1)
  })(t1198)))
}

///|
let mk_m_taylor_log_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MK_M_TAYLOR_LOG'")

///|
/// `M_taylor_arith.MK_M_TAYLOR_LOG'`
pub fn mk_m_taylor_log_p() -> @kernel.Thm {
  mk_m_taylor_log_p_c.get()
}

///|
/// MK_M_TAYLOR_ATN'
fn step_45() -> Unit raise {
  let t1281 = @simp.asm_simp_tac(@list.List([]))
  let t1279 = @list.List([@term_syntax.parse_term("pow((f : (_) -> Real)((x : _)), 2)")])
  let t1278 = @simp.asm_simp_tac(@list.List([@taylor_interval_compiled.nth_derivative2_v1(), @taylor_interval_compiled.second_derivative_atn_v1(), @taylor_interval_compiled.derivative_atn_v3()]))
  let t1277 = @simp.rewrite_tac(@list.List([@class.eta_ax()]))
  let t1274 = @equal.gsym(@trivia.o_thm())
  let t1275 = @list.List([@term_syntax.parse_term("atn((_any : Real))")])
  let t1273 = @simp.rewrite_tac(@list.List([@taylor_interval_compiled.diff2_atn_v1()]))
  let t1269 = @term_syntax.parse_term("atn")
  let t1272 = @tactics.disch_then(fn(x1271 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1266 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1267 = @tactics.mp_tac(x1266)
      fn(x1268 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1267(x1268)
      }
    })(((x1270 : @kernel.Thm) => @bool.spec(t1269, x1270))(x1271))
  })
  let t1265 = @simp.asm_rewrite_tac(@list.List([]))
  let t1263 = @term_syntax.parse_term("(f : (Cart[Real, N]) -> Real)")
  let t1264 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Cart[Real, N])"), t1263]), second_partial_uni_compose_p()))
  let t1262 = @simp.asm_rewrite_tac(@list.List([]))
  let t1257 = @term_syntax.parse_term("(x : Cart[Real, N])")
  let t1261 = @tactics.disch_then(fn(x1260 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1259 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1254 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s1255 = @tactics.mp_tac(x1254)
        fn(x1256 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s1255(x1256)
        }
      })(((x1258 : @kernel.Thm) => @bool.spec(t1257, x1258))(x1259))
    })(@bool.conjunct1(x1260))
  })
  let t1253 = @simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.diff2c_domain_alt_v1(), @multivariate_taylor_compiled.diff2_domain()]))
  let t1252 = @tactics.undisch_tac(@term_syntax.parse_term("diff2c_domain((domain : (Cart[Real, N], Cart[Real, N])), (f : (Cart[Real, N]) -> Real))"))
  let t1248 = @simp.asm_simp_tac(@list.List([@taylor_interval_compiled.derivative_atn_v3()]))
  let t1247 = @simp.rewrite_tac(@list.List([@realanalysis.real_differentiable_at_atn()]))
  let t1243 = @term_syntax.parse_term("atn")
  let t1246 = @tactics.disch_then(fn(x1245 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1240 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1241 = @tactics.mp_tac(x1240)
      fn(x1242 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1241(x1242)
      }
    })(((x1244 : @kernel.Thm) => @bool.spec(t1243, x1244))(x1245))
  })
  let t1239 = @simp.asm_rewrite_tac(@list.List([]))
  let t1237 = @term_syntax.parse_term("(f : (Cart[Real, N]) -> Real)")
  let t1238 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(y : Cart[Real, N])"), t1237]), partial_uni_compose_p()))
  let t1236 = @simp.rewrite_tac(@list.List([@class.eta_ax()]))
  let t1233 = @equal.gsym(@trivia.o_thm())
  let t1234 = @list.List([@term_syntax.parse_term("atn((_any : Real))")])
  let t1249 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x1235 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), t1234, t1233, x1235), t1236), t1238), t1239), t1246), t1247), t1248)
  let t1232 = @simp.rewrite_tac(@list.List([@realanalysis.real_differentiable_at_atn()]))
  let t1231 = @simp.asm_rewrite_tac(@list.List([]))
  let t1229 = @simp.rewrite_tac(@list.List([@class.eta_ax()]))
  let t1226 = @equal.gsym(@trivia.o_thm())
  let t1227 = @list.List([@term_syntax.parse_term("atn((_any : Real))")])
  let t1250 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x1228 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), t1227, t1226, x1228), t1229), (x1230 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.apply_tac(@multivariate_taylor_compiled.diff_uni_compose_v3(), x1230)), t1231), t1232)
  let t1225 = @simp.asm_rewrite_tac(@list.List([]))
  let t1224 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t1222 = @simp.rewrite_tac(@list.List([@class.eta_ax()]))
  let t1221 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@trivia.o_thm())]))
  let t1220 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1219 = @simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.diff2c_domain()]))
  let t1251 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("diff2c_domain((domain : (Cart[Real, N], Cart[Real, N])), (f : (Cart[Real, N]) -> Real))")), t1219), t1220), t1221), t1222), (x1223 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.apply_tac(@multivariate_taylor_compiled.diff2c_atn_compose_v3(), x1223)), t1224), t1225), t1250, t1249, @tactics.all_tac])
  let t1218 = @simp.asm_rewrite_tac(@list.List([]))
  let t1217 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1215 = @simp.asm_rewrite_tac(@list.List([]))
  let t1214 = @tactics.exists_tac(@term_syntax.parse_term("(w : Cart[Real, N])"))
  let t1213 = @tactics.match_mp_tac(@multivariate_taylor_compiled.y_in_domain_v1())
  let t1212 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t1211 = @simp.rewrite_tac(@list.List([]))
  let t1209 = @simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.diff2c_domain_alt_v1(), @multivariate_taylor_compiled.diff2_domain()]))
  let t1216 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("diff2c_domain((domain : (Cart[Real, N], Cart[Real, N])), (f : (Cart[Real, N]) -> Real))")), t1209), @tactics.strip_tac), (x1210 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), @multivariate_taylor_compiled.diff2_imp_diff_v2(), x1210)), t1211), t1212), t1213), t1214), t1215), @tactics.all_tac])
  let t1208 = @tactics.subgoal_then(@term_syntax.parse_term("differentiable(o(lift, (f : (Cart[Real, N]) -> Real)), at((y : Cart[Real, N])))"), fn(x1205 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1206 = @tactics.assume_tac(x1205)
    fn(x1207 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1206(x1207)
    }
  })
  let t1204 = @tactics.repeat_tac(@tactics.disch_tac)
  let t1282 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.m_taylor_interval(), @multivariate_taylor_compiled.m_lin_approx(), @multivariate_taylor_compiled.second_bounded(), @class.eta_ax()])), t1204), t1208), t1216), t1217), t1218), t1251), t1252), t1253), t1261), t1262), @tactics.disch_tac), t1264), t1265), t1272), t1273), (x1276 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), t1275, t1274, x1276)), t1277), t1278), (x1280 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), t1279, @realarith.real_pow_2(), x1280)), t1281)
  let t1283 = (@term_syntax.parse_term("m_cell_domain((domain : (Cart[Real, N], Cart[Real, N])), (y : Cart[Real, N]), (w : Cart[Real, N])) → diff2c_domain(domain, (f : (Cart[Real, N]) -> Real)) → interval_arith(atn(f(y)), (bounds : (Real, Real))) → all_n(1, (d_bounds_list : List[(Real, Real)]), (i : Num) => (int : (Real, Real)) => interval_arith(inv(real_of_num(1) + f(y) * f(y)) * partial(i, f, y), int)) → (∀ x : Cart[Real, N], IN(x, interval([domain])) → all_n(1, (dd_bounds_list : List[List[(Real, Real)]]), (i : Num) => (list_i : List[(Real, Real)]) => all_n(1, list_i, (j : Num) => (int : (Real, Real)) => interval_arith(-real_of_num(2) * f(x) * pow(inv(real_of_num(1) + f(x) * f(x)), 2) * partial(j, f, x) * partial(i, f, x) + inv(real_of_num(1) + f(x) * f(x)) * partial2(j, i, f, x), int)))) → m_taylor_interval((x : Cart[Real, N]) => atn(f(x)), domain, y, w, bounds, d_bounds_list, dd_bounds_list)"), t1282)
  let t1199 = @simp.pure_rewrite_rule(@list.List([@more_float.float1_eq(), @more_float.float2_eq(), @more_float.num2_eq()]))
  mk_m_taylor_atn_p_c.set((fn(x1202 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x1201 : @kernel.Thm) -> @kernel.Thm raise {
      (fn(x1200 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.undisch_all(t1199(x1200))
      })(@bool.disch_all(x1201))
    })(@m_taylor.my_rule_float(x1202))
  })((fn(x1203 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x1203.0, x1203.1)
  })(t1283)))
}

///|
let mk_m_taylor_atn_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MK_M_TAYLOR_ATN'")

///|
/// `M_taylor_arith.MK_M_TAYLOR_ATN'`
pub fn mk_m_taylor_atn_p() -> @kernel.Thm {
  mk_m_taylor_atn_p_c.get()
}

///|
/// MK_M_TAYLOR_COS'
fn step_46() -> Unit raise {
  let t1364 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("-(c : Real) * (p1 : Real) * (p2 : Real) + -(s : Real) * (p3 : Real) == -(c * p1 * p2 + s * p3)"))]))
  let t1363 = @simp.asm_simp_tac(@list.List([@taylor_interval_compiled.second_derivative_cos_v1(), @taylor_interval_compiled.derivative_cos_v3()]))
  let t1362 = @simp.rewrite_tac(@list.List([@class.eta_ax()]))
  let t1359 = @equal.gsym(@trivia.o_thm())
  let t1360 = @list.List([@term_syntax.parse_term("cos((_any : Real))")])
  let t1358 = @simp.rewrite_tac(@list.List([@taylor_interval_compiled.diff2_cos_v1()]))
  let t1354 = @term_syntax.parse_term("cos")
  let t1357 = @tactics.disch_then(fn(x1356 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1351 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1352 = @tactics.mp_tac(x1351)
      fn(x1353 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1352(x1353)
      }
    })(((x1355 : @kernel.Thm) => @bool.spec(t1354, x1355))(x1356))
  })
  let t1350 = @simp.asm_rewrite_tac(@list.List([]))
  let t1348 = @term_syntax.parse_term("(f : (Cart[Real, N]) -> Real)")
  let t1349 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Cart[Real, N])"), t1348]), second_partial_uni_compose_p()))
  let t1347 = @simp.asm_rewrite_tac(@list.List([]))
  let t1342 = @term_syntax.parse_term("(x : Cart[Real, N])")
  let t1346 = @tactics.disch_then(fn(x1345 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1344 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1339 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s1340 = @tactics.mp_tac(x1339)
        fn(x1341 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s1340(x1341)
        }
      })(((x1343 : @kernel.Thm) => @bool.spec(t1342, x1343))(x1344))
    })(@bool.conjunct1(x1345))
  })
  let t1338 = @simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.diff2c_domain_alt_v1(), @multivariate_taylor_compiled.diff2_domain()]))
  let t1337 = @tactics.undisch_tac(@term_syntax.parse_term("diff2c_domain((domain : (Cart[Real, N], Cart[Real, N])), (f : (Cart[Real, N]) -> Real))"))
  let t1333 = @simp.asm_simp_tac(@list.List([@taylor_interval_compiled.derivative_cos_v3()]))
  let t1332 = @simp.rewrite_tac(@list.List([@realanalysis.real_differentiable_at_cos()]))
  let t1328 = @term_syntax.parse_term("cos")
  let t1331 = @tactics.disch_then(fn(x1330 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1325 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1326 = @tactics.mp_tac(x1325)
      fn(x1327 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1326(x1327)
      }
    })(((x1329 : @kernel.Thm) => @bool.spec(t1328, x1329))(x1330))
  })
  let t1324 = @simp.asm_rewrite_tac(@list.List([]))
  let t1322 = @term_syntax.parse_term("(f : (Cart[Real, N]) -> Real)")
  let t1323 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(y : Cart[Real, N])"), t1322]), partial_uni_compose_p()))
  let t1321 = @simp.rewrite_tac(@list.List([@class.eta_ax()]))
  let t1318 = @equal.gsym(@trivia.o_thm())
  let t1319 = @list.List([@term_syntax.parse_term("cos((_any : Real))")])
  let t1334 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x1320 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), t1319, t1318, x1320), t1321), t1323), t1324), t1331), t1332), t1333)
  let t1317 = @simp.rewrite_tac(@list.List([@realanalysis.real_differentiable_at_cos()]))
  let t1316 = @simp.asm_rewrite_tac(@list.List([]))
  let t1314 = @simp.rewrite_tac(@list.List([@class.eta_ax()]))
  let t1311 = @equal.gsym(@trivia.o_thm())
  let t1312 = @list.List([@term_syntax.parse_term("cos((_any : Real))")])
  let t1335 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x1313 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), t1312, t1311, x1313), t1314), (x1315 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.apply_tac(@multivariate_taylor_compiled.diff_uni_compose_v3(), x1315)), t1316), t1317)
  let t1310 = @simp.asm_rewrite_tac(@list.List([]))
  let t1309 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t1307 = @simp.rewrite_tac(@list.List([@class.eta_ax()]))
  let t1306 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@trivia.o_thm())]))
  let t1305 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1304 = @simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.diff2c_domain()]))
  let t1336 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("diff2c_domain((domain : (Cart[Real, N], Cart[Real, N])), (f : (Cart[Real, N]) -> Real))")), t1304), t1305), t1306), t1307), (x1308 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.apply_tac(@multivariate_taylor_compiled.diff2c_cos_compose_v3(), x1308)), t1309), t1310), t1335, t1334, @tactics.all_tac])
  let t1303 = @simp.asm_rewrite_tac(@list.List([]))
  let t1302 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1300 = @simp.asm_rewrite_tac(@list.List([]))
  let t1299 = @tactics.exists_tac(@term_syntax.parse_term("(w : Cart[Real, N])"))
  let t1298 = @tactics.match_mp_tac(@multivariate_taylor_compiled.y_in_domain_v1())
  let t1297 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t1296 = @simp.rewrite_tac(@list.List([]))
  let t1294 = @simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.diff2c_domain_alt_v1(), @multivariate_taylor_compiled.diff2_domain()]))
  let t1301 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("diff2c_domain((domain : (Cart[Real, N], Cart[Real, N])), (f : (Cart[Real, N]) -> Real))")), t1294), @tactics.strip_tac), (x1295 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), @multivariate_taylor_compiled.diff2_imp_diff_v2(), x1295)), t1296), t1297), t1298), t1299), t1300), @tactics.all_tac])
  let t1293 = @tactics.subgoal_then(@term_syntax.parse_term("differentiable(o(lift, (f : (Cart[Real, N]) -> Real)), at((y : Cart[Real, N])))"), fn(x1290 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1291 = @tactics.assume_tac(x1290)
    fn(x1292 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1291(x1292)
    }
  })
  let t1289 = @tactics.repeat_tac(@tactics.disch_tac)
  let t1365 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.m_taylor_interval(), @multivariate_taylor_compiled.m_lin_approx(), @multivariate_taylor_compiled.second_bounded(), @class.eta_ax()])), t1289), t1293), t1301), t1302), t1303), t1336), t1337), t1338), t1346), t1347), @tactics.disch_tac), t1349), t1350), t1357), t1358), (x1361 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), t1360, t1359, x1361)), t1362), t1363), t1364)
  let t1366 = (@term_syntax.parse_term("m_cell_domain((domain : (Cart[Real, N], Cart[Real, N])), (y : Cart[Real, N]), (w : Cart[Real, N])) → diff2c_domain(domain, (f : (Cart[Real, N]) -> Real)) → interval_arith(cos(f(y)), (bounds : (Real, Real))) → all_n(1, (d_bounds_list : List[(Real, Real)]), (i : Num) => (int : (Real, Real)) => interval_arith(-sin(f(y)) * partial(i, f, y), int)) → (∀ x : Cart[Real, N], IN(x, interval([domain])) → all_n(1, (dd_bounds_list : List[List[(Real, Real)]]), (i : Num) => (list_i : List[(Real, Real)]) => all_n(1, list_i, (j : Num) => (int : (Real, Real)) => interval_arith(-(cos(f(x)) * partial(j, f, x) * partial(i, f, x) + sin(f(x)) * partial2(j, i, f, x)), int)))) → m_taylor_interval((x : Cart[Real, N]) => cos(f(x)), domain, y, w, bounds, d_bounds_list, dd_bounds_list)"), t1365)
  let t1284 = @simp.pure_rewrite_rule(@list.List([@more_float.float1_eq(), @more_float.float2_eq(), @more_float.num2_eq()]))
  mk_m_taylor_cos_p_c.set((fn(x1287 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x1286 : @kernel.Thm) -> @kernel.Thm raise {
      (fn(x1285 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.undisch_all(t1284(x1285))
      })(@bool.disch_all(x1286))
    })(@m_taylor.my_rule_float(x1287))
  })((fn(x1288 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x1288.0, x1288.1)
  })(t1366)))
}

///|
let mk_m_taylor_cos_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MK_M_TAYLOR_COS'")

///|
/// `M_taylor_arith.MK_M_TAYLOR_COS'`
pub fn mk_m_taylor_cos_p() -> @kernel.Thm {
  mk_m_taylor_cos_p_c.get()
}

///|
/// MK_M_TAYLOR_SIN'
fn step_47() -> Unit raise {
  let t1446 = @simp.asm_simp_tac(@list.List([@taylor_interval_compiled.second_derivative_sin_v1(), @taylor_interval_compiled.derivative_sin_v3()]))
  let t1445 = @simp.rewrite_tac(@list.List([@class.eta_ax()]))
  let t1442 = @equal.gsym(@trivia.o_thm())
  let t1443 = @list.List([@term_syntax.parse_term("sin((_any : Real))")])
  let t1441 = @simp.rewrite_tac(@list.List([@taylor_interval_compiled.diff2_sin_v1()]))
  let t1437 = @term_syntax.parse_term("sin")
  let t1440 = @tactics.disch_then(fn(x1439 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1434 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1435 = @tactics.mp_tac(x1434)
      fn(x1436 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1435(x1436)
      }
    })(((x1438 : @kernel.Thm) => @bool.spec(t1437, x1438))(x1439))
  })
  let t1433 = @simp.asm_rewrite_tac(@list.List([]))
  let t1431 = @term_syntax.parse_term("(f : (Cart[Real, N]) -> Real)")
  let t1432 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Cart[Real, N])"), t1431]), second_partial_uni_compose_p()))
  let t1430 = @simp.asm_rewrite_tac(@list.List([]))
  let t1425 = @term_syntax.parse_term("(x : Cart[Real, N])")
  let t1429 = @tactics.disch_then(fn(x1428 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1427 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1422 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s1423 = @tactics.mp_tac(x1422)
        fn(x1424 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s1423(x1424)
        }
      })(((x1426 : @kernel.Thm) => @bool.spec(t1425, x1426))(x1427))
    })(@bool.conjunct1(x1428))
  })
  let t1421 = @simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.diff2c_domain_alt_v1(), @multivariate_taylor_compiled.diff2_domain()]))
  let t1420 = @tactics.undisch_tac(@term_syntax.parse_term("diff2c_domain((domain : (Cart[Real, N], Cart[Real, N])), (f : (Cart[Real, N]) -> Real))"))
  let t1416 = @simp.asm_simp_tac(@list.List([@taylor_interval_compiled.derivative_sin_v3()]))
  let t1415 = @simp.rewrite_tac(@list.List([@realanalysis.real_differentiable_at_sin()]))
  let t1411 = @term_syntax.parse_term("sin")
  let t1414 = @tactics.disch_then(fn(x1413 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1408 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1409 = @tactics.mp_tac(x1408)
      fn(x1410 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1409(x1410)
      }
    })(((x1412 : @kernel.Thm) => @bool.spec(t1411, x1412))(x1413))
  })
  let t1407 = @simp.asm_rewrite_tac(@list.List([]))
  let t1405 = @term_syntax.parse_term("(f : (Cart[Real, N]) -> Real)")
  let t1406 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(y : Cart[Real, N])"), t1405]), partial_uni_compose_p()))
  let t1404 = @simp.rewrite_tac(@list.List([@class.eta_ax()]))
  let t1401 = @equal.gsym(@trivia.o_thm())
  let t1402 = @list.List([@term_syntax.parse_term("sin((_any : Real))")])
  let t1417 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x1403 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), t1402, t1401, x1403), t1404), t1406), t1407), t1414), t1415), t1416)
  let t1400 = @simp.rewrite_tac(@list.List([@realanalysis.real_differentiable_at_sin()]))
  let t1399 = @simp.asm_rewrite_tac(@list.List([]))
  let t1397 = @simp.rewrite_tac(@list.List([@class.eta_ax()]))
  let t1394 = @equal.gsym(@trivia.o_thm())
  let t1395 = @list.List([@term_syntax.parse_term("sin((_any : Real))")])
  let t1418 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x1396 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), t1395, t1394, x1396), t1397), (x1398 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.apply_tac(@multivariate_taylor_compiled.diff_uni_compose_v3(), x1398)), t1399), t1400)
  let t1393 = @simp.asm_rewrite_tac(@list.List([]))
  let t1392 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t1390 = @simp.rewrite_tac(@list.List([@class.eta_ax()]))
  let t1389 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@trivia.o_thm())]))
  let t1388 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1387 = @simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.diff2c_domain()]))
  let t1419 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("diff2c_domain((domain : (Cart[Real, N], Cart[Real, N])), (f : (Cart[Real, N]) -> Real))")), t1387), t1388), t1389), t1390), (x1391 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.apply_tac(@multivariate_taylor_compiled.diff2c_sin_compose_v3(), x1391)), t1392), t1393), t1418, t1417, @tactics.all_tac])
  let t1386 = @simp.asm_rewrite_tac(@list.List([]))
  let t1385 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1383 = @simp.asm_rewrite_tac(@list.List([]))
  let t1382 = @tactics.exists_tac(@term_syntax.parse_term("(w : Cart[Real, N])"))
  let t1381 = @tactics.match_mp_tac(@multivariate_taylor_compiled.y_in_domain_v1())
  let t1380 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t1379 = @simp.rewrite_tac(@list.List([]))
  let t1377 = @simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.diff2c_domain_alt_v1(), @multivariate_taylor_compiled.diff2_domain()]))
  let t1384 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("diff2c_domain((domain : (Cart[Real, N], Cart[Real, N])), (f : (Cart[Real, N]) -> Real))")), t1377), @tactics.strip_tac), (x1378 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), @multivariate_taylor_compiled.diff2_imp_diff_v2(), x1378)), t1379), t1380), t1381), t1382), t1383), @tactics.all_tac])
  let t1376 = @tactics.subgoal_then(@term_syntax.parse_term("differentiable(o(lift, (f : (Cart[Real, N]) -> Real)), at((y : Cart[Real, N])))"), fn(x1373 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1374 = @tactics.assume_tac(x1373)
    fn(x1375 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1374(x1375)
    }
  })
  let t1372 = @tactics.repeat_tac(@tactics.disch_tac)
  let t1447 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.m_taylor_interval(), @multivariate_taylor_compiled.m_lin_approx(), @multivariate_taylor_compiled.second_bounded(), @class.eta_ax()])), t1372), t1376), t1384), t1385), t1386), t1419), t1420), t1421), t1429), t1430), @tactics.disch_tac), t1432), t1433), t1440), t1441), (x1444 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), t1443, t1442, x1444)), t1445), t1446)
  let t1448 = (@term_syntax.parse_term("m_cell_domain((domain : (Cart[Real, N], Cart[Real, N])), (y : Cart[Real, N]), (w : Cart[Real, N])) → diff2c_domain(domain, (f : (Cart[Real, N]) -> Real)) → interval_arith(sin(f(y)), (bounds : (Real, Real))) → all_n(1, (d_bounds_list : List[(Real, Real)]), (i : Num) => (int : (Real, Real)) => interval_arith(cos(f(y)) * partial(i, f, y), int)) → (∀ x : Cart[Real, N], IN(x, interval([domain])) → all_n(1, (dd_bounds_list : List[List[(Real, Real)]]), (i : Num) => (list_i : List[(Real, Real)]) => all_n(1, list_i, (j : Num) => (int : (Real, Real)) => interval_arith(-sin(f(x)) * partial(j, f, x) * partial(i, f, x) + cos(f(x)) * partial2(j, i, f, x), int)))) → m_taylor_interval((x : Cart[Real, N]) => sin(f(x)), domain, y, w, bounds, d_bounds_list, dd_bounds_list)"), t1447)
  let t1367 = @simp.pure_rewrite_rule(@list.List([@more_float.float1_eq(), @more_float.float2_eq(), @more_float.num2_eq()]))
  mk_m_taylor_sin_p_c.set((fn(x1370 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x1369 : @kernel.Thm) -> @kernel.Thm raise {
      (fn(x1368 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.undisch_all(t1367(x1368))
      })(@bool.disch_all(x1369))
    })(@m_taylor.my_rule_float(x1370))
  })((fn(x1371 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x1371.0, x1371.1)
  })(t1448)))
}

///|
let mk_m_taylor_sin_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MK_M_TAYLOR_SIN'")

///|
/// `M_taylor_arith.MK_M_TAYLOR_SIN'`
pub fn mk_m_taylor_sin_p() -> @kernel.Thm {
  mk_m_taylor_sin_p_c.get()
}

///|
/// iabs_lemma
fn step_48() -> Unit raise {
  let t1456 = @kernel.refl(@term_syntax.parse_term("iabs((f_bounds : (Real, Real))) < real_of_num(1)"))
  iabs_lemma_c.set(@simp.gen_rewrite_rule(fn(x1455 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x1449 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s1450 = @equal.rand_conv(x1449)
      fn(x1451 : @kernel.Term) -> @kernel.Thm raise {
        s1450(x1451)
      }
    })((fn(x1452 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s1453 = @equal.rand_conv(x1452)
      fn(x1454 : @kernel.Term) -> @kernel.Thm raise {
        s1453(x1454)
      }
    })(x1455))
  }, @list.List([@equal.gsym(@more_float.float1_eq())]))(t1456))
}

///|
let iabs_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("iabs_lemma")

///|
/// `M_taylor_arith.iabs_lemma`
pub fn iabs_lemma() -> @kernel.Thm {
  iabs_lemma_c.get()
}

///|
/// MK_M_TAYLOR_ACS'
fn step_49() -> Unit raise {
  let t1561 = @simp.asm_simp_tac(@list.List([@equal.gsym(@calc_int.real_mul_lneg())]))
  let t1560 = @simp.asm_simp_tac(@list.List([@taylor_interval_compiled.second_derivative_acs_v1(), @taylor_interval_compiled.derivative_acs_v3(), @calc_int.real_mul_lneg(), @equal.gsym(@realax.real_sub())]))
  let t1559 = @simp.rewrite_tac(@list.List([@class.eta_ax()]))
  let t1556 = @equal.gsym(@trivia.o_thm())
  let t1557 = @list.List([@term_syntax.parse_term("acs((_any : Real))")])
  let t1554 = @simp.asm_rewrite_tac(@list.List([]))
  let t1553 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t1555 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@taylor_interval_compiled.diff2_acs_v1()), t1553), t1554), @tactics.all_tac])
  let t1549 = @term_syntax.parse_term("acs")
  let t1552 = @tactics.disch_then(fn(x1551 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1546 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1547 = @tactics.mp_tac(x1546)
      fn(x1548 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1547(x1548)
      }
    })(((x1550 : @kernel.Thm) => @bool.spec(t1549, x1550))(x1551))
  })
  let t1545 = @simp.asm_rewrite_tac(@list.List([]))
  let t1543 = @term_syntax.parse_term("(f : (Cart[Real, N]) -> Real)")
  let t1544 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Cart[Real, N])"), t1543]), second_partial_uni_compose_p()))
  let t1542 = @simp.asm_rewrite_tac(@list.List([]))
  let t1537 = @term_syntax.parse_term("(x : Cart[Real, N])")
  let t1541 = @tactics.disch_then(fn(x1540 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1539 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1534 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s1535 = @tactics.mp_tac(x1534)
        fn(x1536 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s1535(x1536)
        }
      })(((x1538 : @kernel.Thm) => @bool.spec(t1537, x1538))(x1539))
    })(@bool.conjunct1(x1540))
  })
  let t1533 = @simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.diff2c_domain_alt_v1(), @multivariate_taylor_compiled.diff2_domain()]))
  let t1532 = @tactics.undisch_tac(@term_syntax.parse_term("diff2c_domain((domain : (Cart[Real, N], Cart[Real, N])), (f : (Cart[Real, N]) -> Real))"))
  let t1528 = @simp.asm_simp_tac(@list.List([@taylor_interval_compiled.derivative_acs_v3()]))
  let t1526 = @simp.asm_rewrite_tac(@list.List([]))
  let t1527 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.real_differentiable_at_acs()), t1526), @tactics.all_tac])
  let t1522 = @term_syntax.parse_term("acs")
  let t1525 = @tactics.disch_then(fn(x1524 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1519 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1520 = @tactics.mp_tac(x1519)
      fn(x1521 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1520(x1521)
      }
    })(((x1523 : @kernel.Thm) => @bool.spec(t1522, x1523))(x1524))
  })
  let t1518 = @simp.asm_rewrite_tac(@list.List([]))
  let t1516 = @term_syntax.parse_term("(f : (Cart[Real, N]) -> Real)")
  let t1517 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(y : Cart[Real, N])"), t1516]), partial_uni_compose_p()))
  let t1515 = @simp.rewrite_tac(@list.List([@class.eta_ax()]))
  let t1512 = @equal.gsym(@trivia.o_thm())
  let t1513 = @list.List([@term_syntax.parse_term("acs((_any : Real))")])
  let t1529 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x1514 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), t1513, t1512, x1514), t1515), t1517), t1518), t1525), @tactics.ants_tac), t1527), t1528)
  let t1511 = @simp.asm_rewrite_tac(@list.List([]))
  let t1510 = @tactics.match_mp_tac(@realanalysis.real_differentiable_at_acs())
  let t1509 = @simp.asm_rewrite_tac(@list.List([]))
  let t1507 = @simp.rewrite_tac(@list.List([@class.eta_ax()]))
  let t1504 = @equal.gsym(@trivia.o_thm())
  let t1505 = @list.List([@term_syntax.parse_term("acs((_any : Real))")])
  let t1530 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x1506 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), t1505, t1504, x1506), t1507), (x1508 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.apply_tac(@multivariate_taylor_compiled.diff_uni_compose_v3(), x1508)), t1509), t1510), t1511)
  let t1503 = @simp.asm_rewrite_tac(@list.List([]))
  let t1502 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t1500 = @simp.rewrite_tac(@list.List([@class.eta_ax()]))
  let t1499 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@trivia.o_thm())]))
  let t1498 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1497 = @simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.diff2c_domain()]))
  let t1531 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("diff2c_domain((domain : (Cart[Real, N], Cart[Real, N])), (f : (Cart[Real, N]) -> Real))")), t1497), t1498), t1499), t1500), (x1501 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.apply_tac(@multivariate_taylor_compiled.diff2c_acs_compose_v3(), x1501)), @tactics.conj_tac), t1502), t1503), t1530, t1529, @tactics.all_tac])
  let t1496 = @simp.asm_rewrite_tac(@list.List([]))
  let t1495 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1493 = @simp.asm_rewrite_tac(@list.List([]))
  let t1492 = @tactics.exists_tac(@term_syntax.parse_term("(w : Cart[Real, N])"))
  let t1491 = @tactics.match_mp_tac(@multivariate_taylor_compiled.y_in_domain_v1())
  let t1494 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(@tactics.match_mp_tac), t1491), t1492), t1493), @tactics.all_tac])
  let t1490 = @tactics.subgoal_then(@term_syntax.parse_term("abs((f : (Cart[Real, N]) -> Real)((y : Cart[Real, N]))) < real_of_num(1)"), fn(x1487 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1488 = @tactics.assume_tac(x1487)
    fn(x1489 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1488(x1489)
    }
  })
  let t1485 = @simp.asm_rewrite_tac(@list.List([]))
  let t1484 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t1483 = @simp.asm_rewrite_tac(@list.List([]))
  let t1482 = @tactics.exists_tac(@term_syntax.parse_term("(f_bounds : (Real, Real))"))
  let t1486 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), (x1481 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.apply_tac(@taylor_interval_compiled.interval_arith_abs_v1(), x1481)), t1482), t1483), t1484), t1485), @tactics.all_tac])
  let t1480 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Cart[Real, N], IN(x, interval([(domain : (Cart[Real, N], Cart[Real, N]))])) → abs((f : (Cart[Real, N]) -> Real)(x)) < real_of_num(1)"), fn(x1477 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1478 = @tactics.assume_tac(x1477)
    fn(x1479 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1478(x1479)
    }
  })
  let t1475 = @simp.asm_rewrite_tac(@list.List([]))
  let t1474 = @tactics.exists_tac(@term_syntax.parse_term("(w : Cart[Real, N])"))
  let t1473 = @tactics.match_mp_tac(@multivariate_taylor_compiled.y_in_domain_v1())
  let t1472 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t1471 = @simp.rewrite_tac(@list.List([]))
  let t1469 = @simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.diff2c_domain_alt_v1(), @multivariate_taylor_compiled.diff2_domain()]))
  let t1476 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("diff2c_domain((domain : (Cart[Real, N], Cart[Real, N])), (f : (Cart[Real, N]) -> Real))")), t1469), @tactics.strip_tac), (x1470 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), @multivariate_taylor_compiled.diff2_imp_diff_v2(), x1470)), t1471), t1472), t1473), t1474), t1475), @tactics.all_tac])
  let t1468 = @tactics.subgoal_then(@term_syntax.parse_term("differentiable(o(lift, (f : (Cart[Real, N]) -> Real)), at((y : Cart[Real, N])))"), fn(x1465 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1466 = @tactics.assume_tac(x1465)
    fn(x1467 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1466(x1467)
    }
  })
  let t1464 = @tactics.repeat_tac(@tactics.disch_tac)
  let t1562 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.m_taylor_interval(), @multivariate_taylor_compiled.m_lin_approx(), @multivariate_taylor_compiled.second_bounded(), @class.eta_ax()])), t1464), t1468), t1476), t1480), t1486), t1490), t1494), t1495), t1496), t1531), t1532), t1533), t1541), t1542), @tactics.disch_tac), t1544), t1545), t1552), @tactics.ants_tac), t1555), (x1558 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), t1557, t1556, x1558)), t1559), t1560), t1561)
  let t1563 = (@term_syntax.parse_term("m_cell_domain((domain : (Cart[Real, N], Cart[Real, N])), (y : Cart[Real, N]), (w : Cart[Real, N])) → (∀ x : Cart[Real, N], IN(x, interval([domain])) → interval_arith((f : (Cart[Real, N]) -> Real)(x), (f_bounds : (Real, Real)))) → iabs(f_bounds) < real_of_num(1) → diff2c_domain(domain, f) → interval_arith(acs(f(y)), (bounds : (Real, Real))) → all_n(1, (d_bounds_list : List[(Real, Real)]), (i : Num) => (int : (Real, Real)) => interval_arith(-inv(sqrt(real_of_num(1) - f(y) * f(y))) * partial(i, f, y), int)) → (∀ x : Cart[Real, N], IN(x, interval([domain])) → all_n(1, (dd_bounds_list : List[List[(Real, Real)]]), (i : Num) => (list_i : List[(Real, Real)]) => all_n(1, list_i, (j : Num) => (int : (Real, Real)) => interval_arith(-(f(x) / sqrt(pow(real_of_num(1) - f(x) * f(x), 3))) * partial(j, f, x) * partial(i, f, x) - inv(sqrt(real_of_num(1) - f(x) * f(x))) * partial2(j, i, f, x), int)))) → m_taylor_interval((x : Cart[Real, N]) => acs(f(x)), domain, y, w, bounds, d_bounds_list, dd_bounds_list)"), t1562)
  let t1459 = @simp.pure_rewrite_rule(@list.List([@more_float.float1_eq(), @more_float.num3_eq()]))
  let t1457 = @simp.pure_once_rewrite_rule(@list.List([iabs_lemma()]))
  mk_m_taylor_acs_p_c.set((fn(x1462 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x1461 : @kernel.Thm) -> @kernel.Thm raise {
      (fn(x1460 : @kernel.Thm) -> @kernel.Thm raise {
        (fn(x1458 : @kernel.Thm) -> @kernel.Thm raise {
          @bool.undisch_all(t1457(x1458))
        })(t1459(x1460))
      })(@bool.disch_all(x1461))
    })(@m_taylor.my_rule_float(x1462))
  })((fn(x1463 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x1463.0, x1463.1)
  })(t1563)))
}

///|
let mk_m_taylor_acs_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MK_M_TAYLOR_ACS'")

///|
/// `M_taylor_arith.MK_M_TAYLOR_ACS'`
pub fn mk_m_taylor_acs_p() -> @kernel.Thm {
  mk_m_taylor_acs_p_c.get()
}

///|
/// MK_M_TAYLOR_ASN'
fn step_50() -> Unit raise {
  let t1667 = @simp.asm_simp_tac(@list.List([@taylor_interval_compiled.second_derivative_asn_v1(), @taylor_interval_compiled.derivative_asn_v3()]))
  let t1666 = @simp.rewrite_tac(@list.List([@class.eta_ax()]))
  let t1663 = @equal.gsym(@trivia.o_thm())
  let t1664 = @list.List([@term_syntax.parse_term("asn((_any : Real))")])
  let t1661 = @simp.asm_rewrite_tac(@list.List([]))
  let t1660 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t1662 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@taylor_interval_compiled.diff2_asn_v1()), t1660), t1661), @tactics.all_tac])
  let t1656 = @term_syntax.parse_term("asn")
  let t1659 = @tactics.disch_then(fn(x1658 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1653 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1654 = @tactics.mp_tac(x1653)
      fn(x1655 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1654(x1655)
      }
    })(((x1657 : @kernel.Thm) => @bool.spec(t1656, x1657))(x1658))
  })
  let t1652 = @simp.asm_rewrite_tac(@list.List([]))
  let t1650 = @term_syntax.parse_term("(f : (Cart[Real, N]) -> Real)")
  let t1651 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Cart[Real, N])"), t1650]), second_partial_uni_compose_p()))
  let t1649 = @simp.asm_rewrite_tac(@list.List([]))
  let t1644 = @term_syntax.parse_term("(x : Cart[Real, N])")
  let t1648 = @tactics.disch_then(fn(x1647 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1646 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1641 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s1642 = @tactics.mp_tac(x1641)
        fn(x1643 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s1642(x1643)
        }
      })(((x1645 : @kernel.Thm) => @bool.spec(t1644, x1645))(x1646))
    })(@bool.conjunct1(x1647))
  })
  let t1640 = @simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.diff2c_domain_alt_v1(), @multivariate_taylor_compiled.diff2_domain()]))
  let t1639 = @tactics.undisch_tac(@term_syntax.parse_term("diff2c_domain((domain : (Cart[Real, N], Cart[Real, N])), (f : (Cart[Real, N]) -> Real))"))
  let t1635 = @simp.asm_simp_tac(@list.List([@taylor_interval_compiled.derivative_asn_v3()]))
  let t1633 = @simp.asm_rewrite_tac(@list.List([]))
  let t1634 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.real_differentiable_at_asn()), t1633), @tactics.all_tac])
  let t1629 = @term_syntax.parse_term("asn")
  let t1632 = @tactics.disch_then(fn(x1631 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1626 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1627 = @tactics.mp_tac(x1626)
      fn(x1628 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1627(x1628)
      }
    })(((x1630 : @kernel.Thm) => @bool.spec(t1629, x1630))(x1631))
  })
  let t1625 = @simp.asm_rewrite_tac(@list.List([]))
  let t1623 = @term_syntax.parse_term("(f : (Cart[Real, N]) -> Real)")
  let t1624 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(y : Cart[Real, N])"), t1623]), partial_uni_compose_p()))
  let t1622 = @simp.rewrite_tac(@list.List([@class.eta_ax()]))
  let t1619 = @equal.gsym(@trivia.o_thm())
  let t1620 = @list.List([@term_syntax.parse_term("asn((_any : Real))")])
  let t1636 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x1621 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), t1620, t1619, x1621), t1622), t1624), t1625), t1632), @tactics.ants_tac), t1634), t1635)
  let t1618 = @simp.asm_rewrite_tac(@list.List([]))
  let t1617 = @tactics.match_mp_tac(@realanalysis.real_differentiable_at_asn())
  let t1616 = @simp.asm_rewrite_tac(@list.List([]))
  let t1614 = @simp.rewrite_tac(@list.List([@class.eta_ax()]))
  let t1611 = @equal.gsym(@trivia.o_thm())
  let t1612 = @list.List([@term_syntax.parse_term("asn((_any : Real))")])
  let t1637 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x1613 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), t1612, t1611, x1613), t1614), (x1615 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.apply_tac(@multivariate_taylor_compiled.diff_uni_compose_v3(), x1615)), t1616), t1617), t1618)
  let t1610 = @simp.asm_rewrite_tac(@list.List([]))
  let t1609 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t1607 = @simp.rewrite_tac(@list.List([@class.eta_ax()]))
  let t1606 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@trivia.o_thm())]))
  let t1605 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1604 = @simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.diff2c_domain()]))
  let t1638 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("diff2c_domain((domain : (Cart[Real, N], Cart[Real, N])), (f : (Cart[Real, N]) -> Real))")), t1604), t1605), t1606), t1607), (x1608 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.apply_tac(@multivariate_taylor_compiled.diff2c_asn_compose_v3(), x1608)), @tactics.conj_tac), t1609), t1610), t1637, t1636, @tactics.all_tac])
  let t1603 = @simp.asm_rewrite_tac(@list.List([]))
  let t1602 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1600 = @simp.asm_rewrite_tac(@list.List([]))
  let t1599 = @tactics.exists_tac(@term_syntax.parse_term("(w : Cart[Real, N])"))
  let t1598 = @tactics.match_mp_tac(@multivariate_taylor_compiled.y_in_domain_v1())
  let t1601 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(@tactics.match_mp_tac), t1598), t1599), t1600), @tactics.all_tac])
  let t1597 = @tactics.subgoal_then(@term_syntax.parse_term("abs((f : (Cart[Real, N]) -> Real)((y : Cart[Real, N]))) < real_of_num(1)"), fn(x1594 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1595 = @tactics.assume_tac(x1594)
    fn(x1596 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1595(x1596)
    }
  })
  let t1592 = @simp.asm_rewrite_tac(@list.List([]))
  let t1591 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t1590 = @simp.asm_rewrite_tac(@list.List([]))
  let t1589 = @tactics.exists_tac(@term_syntax.parse_term("(f_bounds : (Real, Real))"))
  let t1593 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), (x1588 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.apply_tac(@taylor_interval_compiled.interval_arith_abs_v1(), x1588)), t1589), t1590), t1591), t1592), @tactics.all_tac])
  let t1587 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Cart[Real, N], IN(x, interval([(domain : (Cart[Real, N], Cart[Real, N]))])) → abs((f : (Cart[Real, N]) -> Real)(x)) < real_of_num(1)"), fn(x1584 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1585 = @tactics.assume_tac(x1584)
    fn(x1586 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1585(x1586)
    }
  })
  let t1582 = @simp.asm_rewrite_tac(@list.List([]))
  let t1581 = @tactics.exists_tac(@term_syntax.parse_term("(w : Cart[Real, N])"))
  let t1580 = @tactics.match_mp_tac(@multivariate_taylor_compiled.y_in_domain_v1())
  let t1579 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t1578 = @simp.rewrite_tac(@list.List([]))
  let t1576 = @simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.diff2c_domain_alt_v1(), @multivariate_taylor_compiled.diff2_domain()]))
  let t1583 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("diff2c_domain((domain : (Cart[Real, N], Cart[Real, N])), (f : (Cart[Real, N]) -> Real))")), t1576), @tactics.strip_tac), (x1577 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), @multivariate_taylor_compiled.diff2_imp_diff_v2(), x1577)), t1578), t1579), t1580), t1581), t1582), @tactics.all_tac])
  let t1575 = @tactics.subgoal_then(@term_syntax.parse_term("differentiable(o(lift, (f : (Cart[Real, N]) -> Real)), at((y : Cart[Real, N])))"), fn(x1572 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1573 = @tactics.assume_tac(x1572)
    fn(x1574 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1573(x1574)
    }
  })
  let t1571 = @tactics.repeat_tac(@tactics.disch_tac)
  let t1668 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.m_taylor_interval(), @multivariate_taylor_compiled.m_lin_approx(), @multivariate_taylor_compiled.second_bounded(), @class.eta_ax()])), t1571), t1575), t1583), t1587), t1593), t1597), t1601), t1602), t1603), t1638), t1639), t1640), t1648), t1649), @tactics.disch_tac), t1651), t1652), t1659), @tactics.ants_tac), t1662), (x1665 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), t1664, t1663, x1665)), t1666), t1667)
  let t1669 = (@term_syntax.parse_term("m_cell_domain((domain : (Cart[Real, N], Cart[Real, N])), (y : Cart[Real, N]), (w : Cart[Real, N])) → (∀ x : Cart[Real, N], IN(x, interval([domain])) → interval_arith((f : (Cart[Real, N]) -> Real)(x), (f_bounds : (Real, Real)))) → iabs(f_bounds) < real_of_num(1) → diff2c_domain(domain, f) → interval_arith(asn(f(y)), (bounds : (Real, Real))) → all_n(1, (d_bounds_list : List[(Real, Real)]), (i : Num) => (int : (Real, Real)) => interval_arith(inv(sqrt(real_of_num(1) - f(y) * f(y))) * partial(i, f, y), int)) → (∀ x : Cart[Real, N], IN(x, interval([domain])) → all_n(1, (dd_bounds_list : List[List[(Real, Real)]]), (i : Num) => (list_i : List[(Real, Real)]) => all_n(1, list_i, (j : Num) => (int : (Real, Real)) => interval_arith(f(x) / sqrt(pow(real_of_num(1) - f(x) * f(x), 3)) * partial(j, f, x) * partial(i, f, x) + inv(sqrt(real_of_num(1) - f(x) * f(x))) * partial2(j, i, f, x), int)))) → m_taylor_interval((x : Cart[Real, N]) => asn(f(x)), domain, y, w, bounds, d_bounds_list, dd_bounds_list)"), t1668)
  let t1566 = @simp.pure_rewrite_rule(@list.List([@more_float.float1_eq(), @more_float.num3_eq()]))
  let t1564 = @simp.pure_once_rewrite_rule(@list.List([iabs_lemma()]))
  mk_m_taylor_asn_p_c.set((fn(x1569 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x1568 : @kernel.Thm) -> @kernel.Thm raise {
      (fn(x1567 : @kernel.Thm) -> @kernel.Thm raise {
        (fn(x1565 : @kernel.Thm) -> @kernel.Thm raise {
          @bool.undisch_all(t1564(x1565))
        })(t1566(x1567))
      })(@bool.disch_all(x1568))
    })(@m_taylor.my_rule_float(x1569))
  })((fn(x1570 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x1570.0, x1570.1)
  })(t1669)))
}

///|
let mk_m_taylor_asn_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MK_M_TAYLOR_ASN'")

///|
/// `M_taylor_arith.MK_M_TAYLOR_ASN'`
pub fn mk_m_taylor_asn_p() -> @kernel.Thm {
  mk_m_taylor_asn_p_c.get()
}

///|
/// float_neg1_eq
fn step_51() -> Unit raise {
  float_neg1_eq_c.set(@arith_float.float_to_num_conv(@arith_float.mk_float((-1L))(0L)))
}

///|
let float_neg1_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("float_neg1_eq")

///|
/// `M_taylor_arith.float_neg1_eq`
pub fn float_neg1_eq() -> @kernel.Thm {
  float_neg1_eq_c.get()
}

///|
/// MK_M_TAYLOR_MATAN'
fn step_52() -> Unit raise {
  let t1771 = @simp.asm_simp_tac(@list.List([@taylor_interval_compiled.second_derivative_matan_v1(), @taylor_interval_compiled.derivative_matan_v3()]))
  let t1770 = @simp.rewrite_tac(@list.List([@class.eta_ax()]))
  let t1767 = @equal.gsym(@trivia.o_thm())
  let t1768 = @list.List([@term_syntax.parse_term("matan((_any : Real))")])
  let t1765 = @simp.asm_rewrite_tac(@list.List([]))
  let t1764 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t1766 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@taylor_interval_compiled.diff2_matan_v1()), t1764), t1765), @tactics.all_tac])
  let t1760 = @term_syntax.parse_term("matan")
  let t1763 = @tactics.disch_then(fn(x1762 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1757 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1758 = @tactics.mp_tac(x1757)
      fn(x1759 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1758(x1759)
      }
    })(((x1761 : @kernel.Thm) => @bool.spec(t1760, x1761))(x1762))
  })
  let t1756 = @simp.asm_rewrite_tac(@list.List([]))
  let t1754 = @term_syntax.parse_term("(f : (Cart[Real, N]) -> Real)")
  let t1755 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Cart[Real, N])"), t1754]), second_partial_uni_compose_p()))
  let t1753 = @simp.asm_rewrite_tac(@list.List([]))
  let t1748 = @term_syntax.parse_term("(x : Cart[Real, N])")
  let t1752 = @tactics.disch_then(fn(x1751 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1750 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1745 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s1746 = @tactics.mp_tac(x1745)
        fn(x1747 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s1746(x1747)
        }
      })(((x1749 : @kernel.Thm) => @bool.spec(t1748, x1749))(x1750))
    })(@bool.conjunct1(x1751))
  })
  let t1744 = @simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.diff2c_domain_alt_v1(), @multivariate_taylor_compiled.diff2_domain()]))
  let t1743 = @tactics.undisch_tac(@term_syntax.parse_term("diff2c_domain((domain : (Cart[Real, N], Cart[Real, N])), (f : (Cart[Real, N]) -> Real))"))
  let t1739 = @simp.asm_simp_tac(@list.List([@taylor_interval_compiled.derivative_matan_v3()]))
  let t1737 = @simp.asm_rewrite_tac(@list.List([]))
  let t1738 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@taylor_interval_compiled.matan_differentiable_v3()), t1737), @tactics.all_tac])
  let t1733 = @term_syntax.parse_term("matan")
  let t1736 = @tactics.disch_then(fn(x1735 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1730 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1731 = @tactics.mp_tac(x1730)
      fn(x1732 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1731(x1732)
      }
    })(((x1734 : @kernel.Thm) => @bool.spec(t1733, x1734))(x1735))
  })
  let t1729 = @simp.asm_rewrite_tac(@list.List([]))
  let t1727 = @term_syntax.parse_term("(f : (Cart[Real, N]) -> Real)")
  let t1728 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(y : Cart[Real, N])"), t1727]), partial_uni_compose_p()))
  let t1726 = @simp.rewrite_tac(@list.List([@class.eta_ax()]))
  let t1723 = @equal.gsym(@trivia.o_thm())
  let t1724 = @list.List([@term_syntax.parse_term("matan((_any : Real))")])
  let t1740 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x1725 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), t1724, t1723, x1725), t1726), t1728), t1729), t1736), @tactics.ants_tac), t1738), t1739)
  let t1722 = @simp.asm_rewrite_tac(@list.List([]))
  let t1721 = @tactics.match_mp_tac(@taylor_interval_compiled.matan_differentiable_v3())
  let t1720 = @simp.asm_rewrite_tac(@list.List([]))
  let t1718 = @simp.rewrite_tac(@list.List([@class.eta_ax()]))
  let t1715 = @equal.gsym(@trivia.o_thm())
  let t1716 = @list.List([@term_syntax.parse_term("matan((_any : Real))")])
  let t1741 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x1717 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), t1716, t1715, x1717), t1718), (x1719 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.apply_tac(@multivariate_taylor_compiled.diff_uni_compose_v3(), x1719)), t1720), t1721), t1722)
  let t1714 = @simp.asm_rewrite_tac(@list.List([]))
  let t1713 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t1711 = @simp.rewrite_tac(@list.List([@class.eta_ax()]))
  let t1710 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@trivia.o_thm())]))
  let t1709 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1708 = @simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.diff2c_domain()]))
  let t1742 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("diff2c_domain((domain : (Cart[Real, N], Cart[Real, N])), (f : (Cart[Real, N]) -> Real))")), t1708), t1709), t1710), t1711), (x1712 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.apply_tac(@multivariate_taylor_compiled.diff2c_matan_compose_v3(), x1712)), @tactics.conj_tac), t1713), t1714), t1741, t1740, @tactics.all_tac])
  let t1707 = @simp.asm_rewrite_tac(@list.List([]))
  let t1706 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1704 = @simp.asm_rewrite_tac(@list.List([]))
  let t1703 = @tactics.exists_tac(@term_syntax.parse_term("(w : Cart[Real, N])"))
  let t1702 = @tactics.match_mp_tac(@multivariate_taylor_compiled.y_in_domain_v1())
  let t1705 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(@tactics.match_mp_tac), t1702), t1703), t1704), @tactics.all_tac])
  let t1701 = @tactics.subgoal_then(@term_syntax.parse_term("-real_of_num(1) < (f : (Cart[Real, N]) -> Real)((y : Cart[Real, N]))"), fn(x1698 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1699 = @tactics.assume_tac(x1698)
    fn(x1700 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1699(x1700)
    }
  })
  let t1696 = @simp.asm_rewrite_tac(@list.List([]))
  let t1695 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t1694 = @simp.asm_rewrite_tac(@list.List([]))
  let t1693 = @tactics.exists_tac(@term_syntax.parse_term("(f_bounds : (Real, Real))"))
  let t1697 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), (x1692 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.apply_tac(@taylor_interval_compiled.interval_arith_gt_v1(), x1692)), t1693), t1694), t1695), t1696), @tactics.all_tac])
  let t1691 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Cart[Real, N], IN(x, interval([(domain : (Cart[Real, N], Cart[Real, N]))])) → -real_of_num(1) < (f : (Cart[Real, N]) -> Real)(x)"), fn(x1688 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1689 = @tactics.assume_tac(x1688)
    fn(x1690 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1689(x1690)
    }
  })
  let t1686 = @simp.asm_rewrite_tac(@list.List([]))
  let t1685 = @tactics.exists_tac(@term_syntax.parse_term("(w : Cart[Real, N])"))
  let t1684 = @tactics.match_mp_tac(@multivariate_taylor_compiled.y_in_domain_v1())
  let t1683 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t1682 = @simp.rewrite_tac(@list.List([]))
  let t1680 = @simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.diff2c_domain_alt_v1(), @multivariate_taylor_compiled.diff2_domain()]))
  let t1687 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("diff2c_domain((domain : (Cart[Real, N], Cart[Real, N])), (f : (Cart[Real, N]) -> Real))")), t1680), @tactics.strip_tac), (x1681 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), @multivariate_taylor_compiled.diff2_imp_diff_v2(), x1681)), t1682), t1683), t1684), t1685), t1686), @tactics.all_tac])
  let t1679 = @tactics.subgoal_then(@term_syntax.parse_term("differentiable(o(lift, (f : (Cart[Real, N]) -> Real)), at((y : Cart[Real, N])))"), fn(x1676 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1677 = @tactics.assume_tac(x1676)
    fn(x1678 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1677(x1678)
    }
  })
  let t1675 = @tactics.repeat_tac(@tactics.disch_tac)
  let t1772 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.m_taylor_interval(), @multivariate_taylor_compiled.m_lin_approx(), @multivariate_taylor_compiled.second_bounded(), @class.eta_ax()])), t1675), t1679), t1687), t1691), t1697), t1701), t1705), t1706), t1707), t1742), t1743), t1744), t1752), t1753), @tactics.disch_tac), t1755), t1756), t1763), @tactics.ants_tac), t1766), (x1769 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), t1768, t1767, x1769)), t1770), t1771)
  let t1773 = (@term_syntax.parse_term("m_cell_domain((domain : (Cart[Real, N], Cart[Real, N])), (y : Cart[Real, N]), (w : Cart[Real, N])) → (∀ x : Cart[Real, N], IN(x, interval([domain])) → interval_arith((f : (Cart[Real, N]) -> Real)(x), (f_bounds : (Real, Real)))) → interval_gt(-real_of_num(1), f_bounds) → diff2c_domain(domain, f) → interval_arith(matan(f(y)), (bounds : (Real, Real))) → all_n(1, (d_bounds_list : List[(Real, Real)]), (i : Num) => (int : (Real, Real)) => interval_arith(dmatan(f(y)) * partial(i, f, y), int)) → (∀ x : Cart[Real, N], IN(x, interval([domain])) → all_n(1, (dd_bounds_list : List[List[(Real, Real)]]), (i : Num) => (list_i : List[(Real, Real)]) => all_n(1, list_i, (j : Num) => (int : (Real, Real)) => interval_arith(ddmatan(f(x)) * partial(j, f, x) * partial(i, f, x) + dmatan(f(x)) * partial2(j, i, f, x), int)))) → m_taylor_interval((x : Cart[Real, N]) => matan(f(x)), domain, y, w, bounds, d_bounds_list, dd_bounds_list)"), t1772)
  let t1670 = @simp.pure_rewrite_rule(@list.List([@more_float.float1_eq(), @equal.sym(float_neg1_eq())]))
  mk_m_taylor_matan_p_c.set((fn(x1673 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x1672 : @kernel.Thm) -> @kernel.Thm raise {
      (fn(x1671 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.undisch_all(t1670(x1671))
      })(@bool.disch_all(x1672))
    })(@m_taylor.my_rule_float(x1673))
  })((fn(x1674 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x1674.0, x1674.1)
  })(t1773)))
}

///|
let mk_m_taylor_matan_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MK_M_TAYLOR_MATAN'")

///|
/// `M_taylor_arith.MK_M_TAYLOR_MATAN'`
pub fn mk_m_taylor_matan_p() -> @kernel.Thm {
  mk_m_taylor_matan_p_c.get()
}

///|
/// pow2_partial_lemma'
fn step_53() -> Unit raise {
  let t1774 = @simp.rewrite_tac(@list.List([]))
  pow2_partial_lemma_p_c.set(@tactics.prove(@term_syntax.parse_term("interval_arith(real_of_num(2) * (f : (Cart[Real, N]) -> Real)((y : Cart[Real, N])) * partial((i : Num), f, y), (int : (Real, Real))) == ((i : Num) => (int : (Real, Real)) => interval_arith(real_of_num(2) * f(y) * partial(i, f, y), int))(i, int)"), t1774))
}

///|
let pow2_partial_lemma_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("pow2_partial_lemma'")

///|
/// `M_taylor_arith.pow2_partial_lemma'`
pub fn pow2_partial_lemma_p() -> @kernel.Thm {
  pow2_partial_lemma_p_c.get()
}

///|
/// pow2_second_lemma'
fn step_54() -> Unit raise {
  let t1775 = @simp.rewrite_tac(@list.List([]))
  pow2_second_lemma_p_c.set(@tactics.prove(@term_syntax.parse_term("interval_arith(real_of_num(2) * (partial((j : Num), (f : (Cart[Real, N]) -> Real), (x : Cart[Real, N])) * partial((i : Num), f, x) + f(x) * partial2(j, i, f, x)), (int : (Real, Real))) == ((j : Num) => (int : (Real, Real)) => interval_arith(real_of_num(2) * (partial(j, f, x) * partial(i, f, x) + f(x) * partial2(j, i, f, x)), int))(j, int)"), t1775))
}

///|
let pow2_second_lemma_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("pow2_second_lemma'")

///|
/// `M_taylor_arith.pow2_second_lemma'`
pub fn pow2_second_lemma_p() -> @kernel.Thm {
  pow2_second_lemma_p_c.get()
}

///|
/// pow2_second_lemma''
fn step_55() -> Unit raise {
  let t1777 = @simp.rewrite_tac(@list.List([]))
  let t1778 = (@term_syntax.parse_term("all_n(1, (list : List[(Real, Real)]), (j : Num) => (int : (Real, Real)) => interval_arith(real_of_num(2) * (partial(j, (f : (Cart[Real, N]) -> Real), (x : Cart[Real, N])) * partial((i : Num), f, x) + f(x) * partial2(j, i, f, x)), int)) == ((i : Num) => (list : List[(Real, Real)]) => all_n(1, list, (j : Num) => (int : (Real, Real)) => interval_arith(real_of_num(2) * (partial(j, f, x) * partial(i, f, x) + f(x) * partial2(j, i, f, x)), int)))(i, list)"), t1777)
  let t1779 = @simp.pure_rewrite_rule(@list.List([all_n1_raw()]))
  pow2_second_lemma_p_p_c.set(t1779((fn(x1776 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x1776.0, x1776.1)
  })(t1778)))
}

///|
let pow2_second_lemma_p_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("pow2_second_lemma''")

///|
/// `M_taylor_arith.pow2_second_lemma''`
pub fn pow2_second_lemma_p_p() -> @kernel.Thm {
  pow2_second_lemma_p_p_c.get()
}

///|
/// `eval_m_taylor_pow2`
pub fn eval_m_taylor_pow2(x1780 : Int64, x1781 : Int64, x1782 : Int64, x1783 : @kernel.Thm) -> @kernel.Thm raise {
  let n = x1780
  let p_lin = x1781
  let p_second = x1782
  let taylor1_th = x1783
  let (domain_th, diff2_f1_th, lin1_th, second1_th) = @m_taylor.dest_m_taylor_thms(n)(taylor1_th)
  let f1_tm = @kernel.rand((fn(x1784 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x1784)
  })(diff2_f1_th))
  let (domain_tm, y_tm, w_tm) = @m_taylor.dest_m_cell_domain(@kernel.concl(domain_th))
  let ty = @kernel.type_of(y_tm)
  let x_var = @kernel.mk_var("x", ty)
  let y_var = @kernel.mk_var("y", ty)
  let w_var = @kernel.mk_var("w", ty)
  let f_var = @kernel.mk_var("f", @kernel.type_of(f1_tm))
  let domain_var = @kernel.mk_var("domain", @kernel.type_of(domain_tm))
  let undisch : (@kernel.Thm) -> @kernel.Thm raise = fn(x1786 : @kernel.Thm) -> @kernel.Thm raise {
    @bool.undisch(((x1785 : @kernel.Thm) => @bool.spec(x_var, x1785))(x1786))
  }
  let f1_bound0 = @m_taylor.eval_m_taylor_bound(n)(p_second)(taylor1_th)
  let f1_bound = undisch(f1_bound0)
  let (_, bounds1_th, df1_th) = m_lin_approx_components(n, lin1_th)
  let bounds_th = @float_pow.float_interval_pow(p_lin, 2L, bounds1_th)
  let bounds_tm = @kernel.rand((fn(x1787 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x1787)
  })(bounds_th))
  let t1789 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let u_lemma0 = ((x1788 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var), (y_tm, y_var)]), x1788))((fn(x1791 : @kernel.Thm) -> @kernel.Thm raise {
    ((x1790 : @kernel.Thm) => @kernel.inst_type(t1789, x1790))(x1791)
  })(pow2_partial_lemma_p()))
  let op_star : (@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = @arith_float.float_interval_mul(p_lin)
  let u_bounds = op_star(@more_float.two_interval())(bounds1_th)
  let u_lin : (@kernel.Thm) -> @kernel.Thm raise = fn(x1792 : @kernel.Thm) -> @kernel.Thm raise {
    let th1 = x1792
    let op_star_1 : (@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = @arith_float.float_interval_mul(p_lin)
    let u_th = op_star_1(u_bounds)(th1)
    let int_tm = @kernel.rand(@kernel.concl(u_th))
    let t1795 = @kernel.concl(th1)
    let i_tm = (fn(x1794 : @kernel.Term) -> @kernel.Term raise {
      (fn(x1793 : @kernel.Term) -> @kernel.Term raise {
        @kernel.rand(@kernel.rator(x1793))
      })(@kernel.rator(x1794))
    })(@equal.lhand(t1795))
    let th0 = @kernel.inst_rule(@list.List([(i_tm, @misc_vars.i_var_num()), (int_tm, @misc_vars.int_var())]), u_lemma0)
    @kernel.eq_mp(th0, u_th)
  }
  let df_th = eval_all_n(df1_th, true, u_lin)
  let d_bounds_list = (fn(x1796 : @kernel.Term) -> @kernel.Term raise {
    @kernel.rand(@kernel.rator(x1796))
  })((fn(x1797 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x1797)
  })(df_th))
  let dd1 = second_bounded_components(n, second1_th)
  let t1799 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let u_second_lemma0 = ((x1798 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var)]), x1798))((fn(x1801 : @kernel.Thm) -> @kernel.Thm raise {
    ((x1800 : @kernel.Thm) => @kernel.inst_type(t1799, x1800))(x1801)
  })(pow2_second_lemma_p()))
  let t1803 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let u_second_lemma1 = ((x1802 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var)]), x1802))((fn(x1805 : @kernel.Thm) -> @kernel.Thm raise {
    ((x1804 : @kernel.Thm) => @kernel.inst_type(t1803, x1804))(x1805)
  })(pow2_second_lemma_p_p()))
  let d1_bounds = @lib.map(fn(x1806 : Int64) -> @kernel.Thm raise {
    let i = x1806
    let th0_1 = @m_taylor.eval_m_taylor_partial_bound(n)(p_second)(i)(taylor1_th)
    undisch(th0_1)
  }, @lib.range(1L, n))
  let u_second2 : (@kernel.Thm) -> @kernel.Thm raise = fn(x1807 : @kernel.Thm) -> @kernel.Thm raise {
    let th1_1 = x1807
    let i_tm_1 = (fn(x1808 : @kernel.Term) -> @kernel.Term raise {
      @kernel.rand(@kernel.rator(x1808))
    })((fn(x1809 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x1809)
    })(th1_1))
    let i_int = @num.int64_of_num(@arith_nat.raw_dest_hash(i_tm_1))
    let di1 = @lib.list_nth(d1_bounds, @lib.int64_to_int((i_int - 1L)))
    let th1_2 = @misc_functions.my_beta_rule(th1_1)
    let lemma = @kernel.inst_rule(@list.List([(i_tm_1, @misc_vars.i_var_num())]), u_second_lemma0)
    let u_second : (@kernel.Thm) -> @kernel.Thm raise = fn(x1810 : @kernel.Thm) -> @kernel.Thm raise {
      let th1_3 = x1810
      let t1814 = @kernel.concl(th1_3)
      let j_tm = (fn(x1813 : @kernel.Term) -> @kernel.Term raise {
        (fn(x1812 : @kernel.Term) -> @kernel.Term raise {
          (fn(x1811 : @kernel.Term) -> @kernel.Term raise {
            @kernel.rand(@kernel.rator(x1811))
          })(@kernel.rator(x1812))
        })(@kernel.rator(x1813))
      })(@equal.lhand(t1814))
      let j_int = @num.int64_of_num(@arith_nat.raw_dest_hash(j_tm))
      let dj1 = @lib.list_nth(d1_bounds, @lib.int64_to_int((j_int - 1L)))
      let (op_star_2, op_plus) = (@arith_float.float_interval_mul(p_second), fn(x1817 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
        fn(x1818 : @kernel.Thm) -> @kernel.Thm raise {
          ((x1815 : @kernel.Thm, x1816 : @kernel.Thm) => @arith_float.float_interval_add(p_second, x1815, x1816))(x1817, x1818)
        }
      })
      let t1819 = op_star_2(f1_bound)(th1_3)
      let t1820 = op_plus(op_star_2(dj1)(di1))(t1819)
      let u_th_1 = op_star_2(@more_float.two_interval())(t1820)
      let int_tm_1 = @kernel.rand(@kernel.concl(u_th_1))
      let th0_2 = @kernel.inst_rule(@list.List([(j_tm, @misc_vars.j_var_num()), (int_tm_1, @misc_vars.int_var())]), lemma)
      @kernel.eq_mp(th0_2, u_th_1)
    }
    let u_th_2 = eval_all_n(th1_2, true, u_second)
    let list_tm = (fn(x1821 : @kernel.Term) -> @kernel.Term raise {
      @kernel.rand(@kernel.rator(x1821))
    })((fn(x1822 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x1822)
    })(u_th_2))
    let lemma1 = @kernel.inst_rule(@list.List([(i_tm_1, @misc_vars.i_var_num()), (list_tm, @misc_vars.list_var_real_pair())]), u_second_lemma1)
    @kernel.eq_mp(lemma1, u_th_2)
  }
  let dd_th0 = eval_all_n(dd1, false, u_second2)
  let dd_list = (fn(x1823 : @kernel.Term) -> @kernel.Term raise {
    @kernel.rand(@kernel.rator(x1823))
  })((fn(x1824 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x1824)
  })(dd_th0))
  let dd_th = @bool.gen(x_var, @bool.disch_all(dd_th0))
  let t1836 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let th = (fn(x1835 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x1833 : @kernel.Thm) -> @kernel.Thm raise {
      (fn(x1831 : @kernel.Thm) -> @kernel.Thm raise {
        (fn(x1829 : @kernel.Thm) -> @kernel.Thm raise {
          (fn(x1827 : @kernel.Thm) -> @kernel.Thm raise {
            ((x1825 : @kernel.Thm) => @misc_functions.my_prove_hyp(dd_th, x1825))(((x1826 : @kernel.Thm) => @misc_functions.my_prove_hyp(diff2_f1_th, x1826))(x1827))
          })(((x1828 : @kernel.Thm) => @misc_functions.my_prove_hyp(bounds_th, x1828))(x1829))
        })(((x1830 : @kernel.Thm) => @misc_functions.my_prove_hyp(df_th, x1830))(x1831))
      })(((x1832 : @kernel.Thm) => @misc_functions.my_prove_hyp(domain_th, x1832))(x1833))
    })(((x1834 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var), (domain_tm, domain_var), (y_tm, y_var), (w_tm, w_var), (bounds_tm, @misc_vars.bounds_var()), (d_bounds_list, @misc_vars.d_bounds_list_var()), (dd_list, @misc_vars.dd_bounds_list_var())]), x1834))(x1835))
  })((fn(x1838 : @kernel.Thm) -> @kernel.Thm raise {
    ((x1837 : @kernel.Thm) => @kernel.inst_type(t1836, x1837))(x1838)
  })(mk_m_taylor_pow2_p()))
  let k_tm = @kernel.rand(@kernel.rand(@kernel.rator(@kernel.concl(bounds_th))))
  let eq_th = pow_beta_gen_eq(f1_tm, x_var, k_tm)
  m_taylor_interval_norm(th, eq_th)
}

///|
/// pow_partial_lemma'
fn step_56() -> Unit raise {
  let t1839 = @simp.rewrite_tac(@list.List([]))
  pow_partial_lemma_p_c.set(@tactics.prove(@term_syntax.parse_term("interval_arith(real_of_num((k : Num)) * pow((f : (Cart[Real, N]) -> Real)((y : Cart[Real, N])), k - 1) * partial((i : Num), f, y), (int : (Real, Real))) == ((i : Num) => (int : (Real, Real)) => interval_arith(real_of_num(k) * pow(f(y), k - 1) * partial(i, f, y), int))(i, int)"), t1839))
}

///|
let pow_partial_lemma_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("pow_partial_lemma'")

///|
/// `M_taylor_arith.pow_partial_lemma'`
pub fn pow_partial_lemma_p() -> @kernel.Thm {
  pow_partial_lemma_p_c.get()
}

///|
/// pow_second_lemma'
fn step_57() -> Unit raise {
  let t1840 = @simp.rewrite_tac(@list.List([]))
  pow_second_lemma_p_c.set(@tactics.prove(@term_syntax.parse_term("interval_arith(real_of_num((k : Num)) * pow((f : (Cart[Real, N]) -> Real)((x : Cart[Real, N])), k - 2) * (real_of_num(k - 1) * partial((j : Num), f, x) * partial((i : Num), f, x) + f(x) * partial2(j, i, f, x)), (int : (Real, Real))) == ((j : Num) => (int : (Real, Real)) => interval_arith(real_of_num(k) * pow(f(x), k - 2) * (real_of_num(k - 1) * partial(j, f, x) * partial(i, f, x) + f(x) * partial2(j, i, f, x)), int))(j, int)"), t1840))
}

///|
let pow_second_lemma_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("pow_second_lemma'")

///|
/// `M_taylor_arith.pow_second_lemma'`
pub fn pow_second_lemma_p() -> @kernel.Thm {
  pow_second_lemma_p_c.get()
}

///|
/// pow_second_lemma''
fn step_58() -> Unit raise {
  let t1842 = @simp.rewrite_tac(@list.List([]))
  let t1843 = (@term_syntax.parse_term("all_n(1, (list : List[(Real, Real)]), (j : Num) => (int : (Real, Real)) => interval_arith(real_of_num((k : Num)) * pow((f : (Cart[Real, N]) -> Real)((x : Cart[Real, N])), k - 2) * (real_of_num(k - 1) * partial(j, f, x) * partial((i : Num), f, x) + f(x) * partial2(j, i, f, x)), int)) == ((i : Num) => (list : List[(Real, Real)]) => all_n(1, list, (j : Num) => (int : (Real, Real)) => interval_arith(real_of_num(k) * pow(f(x), k - 2) * (real_of_num(k - 1) * partial(j, f, x) * partial(i, f, x) + f(x) * partial2(j, i, f, x)), int)))(i, list)"), t1842)
  let t1844 = @simp.pure_rewrite_rule(@list.List([all_n1_raw()]))
  pow_second_lemma_p_p_c.set(t1844((fn(x1841 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x1841.0, x1841.1)
  })(t1843)))
}

///|
let pow_second_lemma_p_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("pow_second_lemma''")

///|
/// `M_taylor_arith.pow_second_lemma''`
pub fn pow_second_lemma_p_p() -> @kernel.Thm {
  pow_second_lemma_p_p_c.get()
}

///|
/// `eval_m_taylor_pow`
pub fn eval_m_taylor_pow(x1845 : Int64) -> ((Int64) -> ((Int64) -> ((Int64) -> ((@kernel.Thm) -> @kernel.Thm raise) raise) raise) raise) raise {
  let k = x1845
  if (k <= 1L) {
    raise Failure("eval_m_taylor_pow: k <= 1 (simplify low powers!)")
  } else {
    if (k == 2L) {
      fn(x1847 : Int64) -> ((Int64) -> ((Int64) -> ((@kernel.Thm) -> @kernel.Thm raise) raise) raise) raise {
        fn(x1848 : Int64) -> ((Int64) -> ((@kernel.Thm) -> @kernel.Thm raise) raise) raise {
          fn(x1849 : Int64) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
            fn(x1850 : @kernel.Thm) -> @kernel.Thm raise {
              eval_m_taylor_pow2(x1847, x1848, x1849, x1850)
            }
          }
        }
      }
    } else {
      let k_tm = @nums.mk_small_numeral(k)
      let k_interval = @arith_float.mk_float_interval_small_num(k)
      let k1_interval = @arith_float.mk_float_interval_small_num((k - 1L))
      let k1_eq = @calc_num.num_sub_conv(@basics.mk_binary("-", k_tm, @nums.mk_small_numeral(1L)))
      let k2_eq = @calc_num.num_sub_conv(@basics.mk_binary("-", k_tm, @nums.mk_small_numeral(2L)))
      let k_ge2 = @calc_num.num_ge_conv(@basics.mk_binary(">=", k_tm, @nums.mk_small_numeral(2L)))
      let t1852 = @simp.pure_rewrite_rule(@list.List([k1_eq, k2_eq, k_ge2]))
      let rule : (@kernel.Thm) -> @kernel.Thm raise = fn(x1853 : @kernel.Thm) -> @kernel.Thm raise {
        t1852(((x1851 : @kernel.Thm) => @kernel.inst_rule(@list.List([(k_tm, @misc_vars.k_var_num())]), x1851))(x1853))
      }
      let mk_pow = (fn(x1856 : @kernel.Thm) -> @kernel.Thm raise {
        (fn(x1855 : @kernel.Thm) -> @kernel.Thm raise {
          ((x1854 : @kernel.Thm) => @bool.prove_hyp(@bool.truth(), x1854))(@bool.undisch_all(x1855))
        })(rule(x1856))
      })(@bool.disch_all(mk_m_taylor_pow_p()))
      let pow_partial_lemma_p_1 = rule(pow_partial_lemma_p())
      let pow_second_lemma_p_1 = rule(pow_second_lemma_p())
      let pow_second_lemma_p_p_1 = rule(pow_second_lemma_p_p())
      fn(x1857 : Int64) -> ((Int64) -> ((Int64) -> ((@kernel.Thm) -> @kernel.Thm raise) raise) raise) raise {
        let n = x1857
        fn(x1858 : Int64) -> ((Int64) -> ((@kernel.Thm) -> @kernel.Thm raise) raise) raise {
          let p_lin = x1858
          fn(x1859 : Int64) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
            let p_second = x1859
            fn(x1860 : @kernel.Thm) -> @kernel.Thm raise {
              let taylor1_th = x1860
              let (domain_th, diff2_f1_th, lin1_th, second1_th) = @m_taylor.dest_m_taylor_thms(n)(taylor1_th)
              let f1_tm = @kernel.rand((fn(x1861 : @kernel.Thm) -> @kernel.Term raise {
                @kernel.concl(x1861)
              })(diff2_f1_th))
              let (domain_tm, y_tm, w_tm) = @m_taylor.dest_m_cell_domain(@kernel.concl(domain_th))
              let ty = @kernel.type_of(y_tm)
              let x_var = @kernel.mk_var("x", ty)
              let y_var = @kernel.mk_var("y", ty)
              let w_var = @kernel.mk_var("w", ty)
              let f_var = @kernel.mk_var("f", @kernel.type_of(f1_tm))
              let domain_var = @kernel.mk_var("domain", @kernel.type_of(domain_tm))
              let undisch : (@kernel.Thm) -> @kernel.Thm raise = fn(x1863 : @kernel.Thm) -> @kernel.Thm raise {
                @bool.undisch(((x1862 : @kernel.Thm) => @bool.spec(x_var, x1862))(x1863))
              }
              let f1_bound0 = @m_taylor.eval_m_taylor_bound(n)(p_second)(taylor1_th)
              let f1_bound = undisch(f1_bound0)
              let (_, bounds1_th, df1_th) = m_lin_approx_components(n, lin1_th)
              let bounds_pow_k1 = @float_pow.float_interval_pow(p_lin, (k - 1L), bounds1_th)
              let op_star : (@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = @arith_float.float_interval_mul(p_lin)
              let bounds_th = op_star(bounds1_th)(bounds_pow_k1)
              let bounds_tm = @kernel.rand((fn(x1864 : @kernel.Thm) -> @kernel.Term raise {
                @kernel.concl(x1864)
              })(bounds_th))
              let t1866 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
              let u_lemma0 = ((x1865 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var), (y_tm, y_var)]), x1865))((fn(x1868 : @kernel.Thm) -> @kernel.Thm raise {
                ((x1867 : @kernel.Thm) => @kernel.inst_type(t1866, x1867))(x1868)
              })(pow_partial_lemma_p_1))
              let op_star_1 : (@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = @arith_float.float_interval_mul(p_lin)
              let u_bounds = op_star_1(k_interval)(bounds_pow_k1)
              let u_lin : (@kernel.Thm) -> @kernel.Thm raise = fn(x1869 : @kernel.Thm) -> @kernel.Thm raise {
                let th1 = x1869
                let op_star_2 : (@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = @arith_float.float_interval_mul(p_lin)
                let u_th = op_star_2(u_bounds)(th1)
                let int_tm = @kernel.rand(@kernel.concl(u_th))
                let t1872 = @kernel.concl(th1)
                let i_tm = (fn(x1871 : @kernel.Term) -> @kernel.Term raise {
                  (fn(x1870 : @kernel.Term) -> @kernel.Term raise {
                    @kernel.rand(@kernel.rator(x1870))
                  })(@kernel.rator(x1871))
                })(@equal.lhand(t1872))
                let th0 = @kernel.inst_rule(@list.List([(i_tm, @misc_vars.i_var_num()), (int_tm, @misc_vars.int_var())]), u_lemma0)
                @kernel.eq_mp(th0, u_th)
              }
              let df_th = eval_all_n(df1_th, true, u_lin)
              let d_bounds_list = (fn(x1873 : @kernel.Term) -> @kernel.Term raise {
                @kernel.rand(@kernel.rator(x1873))
              })((fn(x1874 : @kernel.Thm) -> @kernel.Term raise {
                @kernel.concl(x1874)
              })(df_th))
              let dd1 = second_bounded_components(n, second1_th)
              let t1876 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
              let u_second_lemma0 = ((x1875 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var)]), x1875))((fn(x1878 : @kernel.Thm) -> @kernel.Thm raise {
                ((x1877 : @kernel.Thm) => @kernel.inst_type(t1876, x1877))(x1878)
              })(pow_second_lemma_p_1))
              let t1880 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
              let u_second_lemma1 = ((x1879 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var)]), x1879))((fn(x1882 : @kernel.Thm) -> @kernel.Thm raise {
                ((x1881 : @kernel.Thm) => @kernel.inst_type(t1880, x1881))(x1882)
              })(pow_second_lemma_p_p_1))
              let d1_bounds = @lib.map(fn(x1883 : Int64) -> @kernel.Thm raise {
                let i = x1883
                let th0_1 = @m_taylor.eval_m_taylor_partial_bound(n)(p_second)(i)(taylor1_th)
                undisch(th0_1)
              }, @lib.range(1L, n))
              let op_star_3 : (@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = @arith_float.float_interval_mul(p_second)
              let t1884 = (k - 2L)
              let pow_k2 : (@kernel.Thm) -> @kernel.Thm raise = (x1885 : @kernel.Thm) => @float_pow.float_interval_pow(p_second, t1884, x1885)
              let t1886 = pow_k2(f1_bound)
              let d2_th0 = op_star_3(k_interval)(t1886)
              let u_second2 : (@kernel.Thm) -> @kernel.Thm raise = fn(x1887 : @kernel.Thm) -> @kernel.Thm raise {
                let th1_1 = x1887
                let i_tm_1 = (fn(x1888 : @kernel.Term) -> @kernel.Term raise {
                  @kernel.rand(@kernel.rator(x1888))
                })((fn(x1889 : @kernel.Thm) -> @kernel.Term raise {
                  @kernel.concl(x1889)
                })(th1_1))
                let i_int = @num.int64_of_num(@arith_nat.raw_dest_hash(i_tm_1))
                let di1 = @lib.list_nth(d1_bounds, @lib.int64_to_int((i_int - 1L)))
                let th1_2 = @misc_functions.my_beta_rule(th1_1)
                let lemma = @kernel.inst_rule(@list.List([(i_tm_1, @misc_vars.i_var_num())]), u_second_lemma0)
                let u_second : (@kernel.Thm) -> @kernel.Thm raise = fn(x1890 : @kernel.Thm) -> @kernel.Thm raise {
                  let th1_3 = x1890
                  let t1894 = @kernel.concl(th1_3)
                  let j_tm = (fn(x1893 : @kernel.Term) -> @kernel.Term raise {
                    (fn(x1892 : @kernel.Term) -> @kernel.Term raise {
                      (fn(x1891 : @kernel.Term) -> @kernel.Term raise {
                        @kernel.rand(@kernel.rator(x1891))
                      })(@kernel.rator(x1892))
                    })(@kernel.rator(x1893))
                  })(@equal.lhand(t1894))
                  let j_int = @num.int64_of_num(@arith_nat.raw_dest_hash(j_tm))
                  let dj1 = @lib.list_nth(d1_bounds, @lib.int64_to_int((j_int - 1L)))
                  let (op_star_4, op_plus) = (@arith_float.float_interval_mul(p_second), fn(x1897 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
                    fn(x1898 : @kernel.Thm) -> @kernel.Thm raise {
                      ((x1895 : @kernel.Thm, x1896 : @kernel.Thm) => @arith_float.float_interval_add(p_second, x1895, x1896))(x1897, x1898)
                    }
                  })
                  let t1899 = op_star_4(f1_bound)(th1_3)
                  let t1900 = op_plus(op_star_4(op_star_4(k1_interval)(dj1))(di1))(t1899)
                  let u_th_1 = op_star_4(d2_th0)(t1900)
                  let int_tm_1 = @kernel.rand(@kernel.concl(u_th_1))
                  let th0_2 = @kernel.inst_rule(@list.List([(j_tm, @misc_vars.j_var_num()), (int_tm_1, @misc_vars.int_var())]), lemma)
                  @kernel.eq_mp(th0_2, u_th_1)
                }
                let u_th_2 = eval_all_n(th1_2, true, u_second)
                let list_tm = (fn(x1901 : @kernel.Term) -> @kernel.Term raise {
                  @kernel.rand(@kernel.rator(x1901))
                })((fn(x1902 : @kernel.Thm) -> @kernel.Term raise {
                  @kernel.concl(x1902)
                })(u_th_2))
                let lemma1 = @kernel.inst_rule(@list.List([(i_tm_1, @misc_vars.i_var_num()), (list_tm, @misc_vars.list_var_real_pair())]), u_second_lemma1)
                @kernel.eq_mp(lemma1, u_th_2)
              }
              let dd_th0 = eval_all_n(dd1, false, u_second2)
              let dd_list = (fn(x1903 : @kernel.Term) -> @kernel.Term raise {
                @kernel.rand(@kernel.rator(x1903))
              })((fn(x1904 : @kernel.Thm) -> @kernel.Term raise {
                @kernel.concl(x1904)
              })(dd_th0))
              let dd_th = @bool.gen(x_var, @bool.disch_all(dd_th0))
              let t1916 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
              let th = (fn(x1915 : @kernel.Thm) -> @kernel.Thm raise {
                (fn(x1913 : @kernel.Thm) -> @kernel.Thm raise {
                  (fn(x1911 : @kernel.Thm) -> @kernel.Thm raise {
                    (fn(x1909 : @kernel.Thm) -> @kernel.Thm raise {
                      (fn(x1907 : @kernel.Thm) -> @kernel.Thm raise {
                        ((x1905 : @kernel.Thm) => @misc_functions.my_prove_hyp(dd_th, x1905))(((x1906 : @kernel.Thm) => @misc_functions.my_prove_hyp(diff2_f1_th, x1906))(x1907))
                      })(((x1908 : @kernel.Thm) => @misc_functions.my_prove_hyp(bounds_th, x1908))(x1909))
                    })(((x1910 : @kernel.Thm) => @misc_functions.my_prove_hyp(df_th, x1910))(x1911))
                  })(((x1912 : @kernel.Thm) => @misc_functions.my_prove_hyp(domain_th, x1912))(x1913))
                })(((x1914 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var), (domain_tm, domain_var), (y_tm, y_var), (w_tm, w_var), (bounds_tm, @misc_vars.bounds_var()), (d_bounds_list, @misc_vars.d_bounds_list_var()), (dd_list, @misc_vars.dd_bounds_list_var())]), x1914))(x1915))
              })((fn(x1918 : @kernel.Thm) -> @kernel.Thm raise {
                ((x1917 : @kernel.Thm) => @kernel.inst_type(t1916, x1917))(x1918)
              })(mk_pow))
              let eq_th = pow_beta_gen_eq(f1_tm, x_var, k_tm)
              m_taylor_interval_norm(th, eq_th)
            }
          }
        }
      }
    }
  }
}

///|
/// inv_partial_lemma'
fn step_59() -> Unit raise {
  let t1919 = @simp.rewrite_tac(@list.List([]))
  inv_partial_lemma_p_c.set(@tactics.prove(@term_syntax.parse_term("interval_arith(-inv((f : (Cart[Real, N]) -> Real)((y : Cart[Real, N])) * f(y)) * partial((i : Num), f, y), (int : (Real, Real))) == ((i : Num) => (int : (Real, Real)) => interval_arith(-inv(f(y) * f(y)) * partial(i, f, y), int))(i, int)"), t1919))
}

///|
let inv_partial_lemma_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("inv_partial_lemma'")

///|
/// `M_taylor_arith.inv_partial_lemma'`
pub fn inv_partial_lemma_p() -> @kernel.Thm {
  inv_partial_lemma_p_c.get()
}

///|
/// inv_second_lemma'
fn step_60() -> Unit raise {
  let t1920 = @simp.rewrite_tac(@list.List([]))
  inv_second_lemma_p_c.set(@tactics.prove(@term_syntax.parse_term("interval_arith(real_of_num(2) * inv((f : (Cart[Real, N]) -> Real)((x : Cart[Real, N])) * (f(x) * f(x))) * partial((j : Num), f, x) * partial((i : Num), f, x) - inv(f(x) * f(x)) * partial2(j, i, f, x), (int : (Real, Real))) == ((j : Num) => (int : (Real, Real)) => interval_arith(real_of_num(2) * inv(f(x) * (f(x) * f(x))) * partial(j, f, x) * partial(i, f, x) - inv(f(x) * f(x)) * partial2(j, i, f, x), int))(j, int)"), t1920))
}

///|
let inv_second_lemma_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("inv_second_lemma'")

///|
/// `M_taylor_arith.inv_second_lemma'`
pub fn inv_second_lemma_p() -> @kernel.Thm {
  inv_second_lemma_p_c.get()
}

///|
/// inv_second_lemma''
fn step_61() -> Unit raise {
  let t1922 = @simp.rewrite_tac(@list.List([]))
  let t1923 = (@term_syntax.parse_term("all_n(1, (list : List[(Real, Real)]), (j : Num) => (int : (Real, Real)) => interval_arith(real_of_num(2) * inv((f : (Cart[Real, N]) -> Real)((x : Cart[Real, N])) * (f(x) * f(x))) * partial(j, f, x) * partial((i : Num), f, x) - inv(f(x) * f(x)) * partial2(j, i, f, x), int)) == ((i : Num) => (list : List[(Real, Real)]) => all_n(1, list, (j : Num) => (int : (Real, Real)) => interval_arith(real_of_num(2) * inv(f(x) * (f(x) * f(x))) * partial(j, f, x) * partial(i, f, x) - inv(f(x) * f(x)) * partial2(j, i, f, x), int)))(i, list)"), t1922)
  let t1924 = @simp.pure_rewrite_rule(@list.List([@equal.gsym(@more_float.num1_eq())]))
  inv_second_lemma_p_p_c.set(t1924((fn(x1921 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x1921.0, x1921.1)
  })(t1923)))
}

///|
let inv_second_lemma_p_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("inv_second_lemma''")

///|
/// `M_taylor_arith.inv_second_lemma''`
pub fn inv_second_lemma_p_p() -> @kernel.Thm {
  inv_second_lemma_p_p_c.get()
}

///|
/// `eval_m_taylor_inv`
pub fn eval_m_taylor_inv(x1925 : Int64, x1926 : Int64, x1927 : Int64, x1928 : @kernel.Thm) -> @kernel.Thm raise {
  let n = x1925
  let p_lin = x1926
  let p_second = x1927
  let taylor1_th = x1928
  let (domain_th, diff2_f1_th, lin1_th, second1_th) = @m_taylor.dest_m_taylor_thms(n)(taylor1_th)
  let f1_tm = @kernel.rand((fn(x1929 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x1929)
  })(diff2_f1_th))
  let (domain_tm, y_tm, w_tm) = @m_taylor.dest_m_cell_domain(@kernel.concl(domain_th))
  let ty = @kernel.type_of(y_tm)
  let x_var = @kernel.mk_var("x", ty)
  let y_var = @kernel.mk_var("y", ty)
  let w_var = @kernel.mk_var("w", ty)
  let f_var = @kernel.mk_var("f", @kernel.type_of(f1_tm))
  let domain_var = @kernel.mk_var("domain", @kernel.type_of(domain_tm))
  let undisch : (@kernel.Thm) -> @kernel.Thm raise = fn(x1931 : @kernel.Thm) -> @kernel.Thm raise {
    @bool.undisch(((x1930 : @kernel.Thm) => @bool.spec(x_var, x1930))(x1931))
  }
  let f1_bound0 = @m_taylor.eval_m_taylor_bound(n)(p_second)(taylor1_th)
  let f1_bound = undisch(f1_bound0)
  let f_bounds_tm = @kernel.rand((fn(x1932 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x1932)
  })(f1_bound))
  let cond_th = @more_float.check_interval_not_zero(f_bounds_tm)
  let (_, bounds1_th, df1_th) = m_lin_approx_components(n, lin1_th)
  let bounds_th = @more_float.float_interval_inv(p_lin)(bounds1_th)
  let bounds_tm = @kernel.rand((fn(x1933 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x1933)
  })(bounds_th))
  let t1935 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let u_lemma0 = ((x1934 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var), (y_tm, y_var)]), x1934))((fn(x1937 : @kernel.Thm) -> @kernel.Thm raise {
    ((x1936 : @kernel.Thm) => @kernel.inst_type(t1935, x1936))(x1937)
  })(inv_partial_lemma_p()))
  let t1938 = @arith_float.float_interval_mul(p_lin)
  let (neg, inv, op_star) = (@arith_float.float_interval_neg_v1, @more_float.float_interval_inv(p_lin), t1938)
  let u_bounds = neg(inv(op_star(bounds1_th)(bounds1_th)))
  let u_lin : (@kernel.Thm) -> @kernel.Thm raise = fn(x1939 : @kernel.Thm) -> @kernel.Thm raise {
    let th1 = x1939
    let op_star_1 : (@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = @arith_float.float_interval_mul(p_lin)
    let u_th = op_star_1(u_bounds)(th1)
    let int_tm = @kernel.rand(@kernel.concl(u_th))
    let t1942 = @kernel.concl(th1)
    let i_tm = (fn(x1941 : @kernel.Term) -> @kernel.Term raise {
      (fn(x1940 : @kernel.Term) -> @kernel.Term raise {
        @kernel.rand(@kernel.rator(x1940))
      })(@kernel.rator(x1941))
    })(@equal.lhand(t1942))
    let th0 = @kernel.inst_rule(@list.List([(i_tm, @misc_vars.i_var_num()), (int_tm, @misc_vars.int_var())]), u_lemma0)
    @kernel.eq_mp(th0, u_th)
  }
  let df_th = eval_all_n(df1_th, true, u_lin)
  let d_bounds_list = (fn(x1943 : @kernel.Term) -> @kernel.Term raise {
    @kernel.rand(@kernel.rator(x1943))
  })((fn(x1944 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x1944)
  })(df_th))
  let dd1 = second_bounded_components(n, second1_th)
  let t1946 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let u_second_lemma0 = ((x1945 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var)]), x1945))((fn(x1948 : @kernel.Thm) -> @kernel.Thm raise {
    ((x1947 : @kernel.Thm) => @kernel.inst_type(t1946, x1947))(x1948)
  })(inv_second_lemma_p()))
  let t1950 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let u_second_lemma1 = ((x1949 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var)]), x1949))((fn(x1952 : @kernel.Thm) -> @kernel.Thm raise {
    ((x1951 : @kernel.Thm) => @kernel.inst_type(t1950, x1951))(x1952)
  })(inv_second_lemma_p_p()))
  let d1_bounds = @lib.map(fn(x1953 : Int64) -> @kernel.Thm raise {
    let i = x1953
    let th0_1 = @m_taylor.eval_m_taylor_partial_bound(n)(p_second)(i)(taylor1_th)
    undisch(th0_1)
  }, @lib.range(1L, n))
  let t1954 = @arith_float.float_interval_mul(p_second)
  let (inv_1, op_star_2) = (@more_float.float_interval_inv(p_second), t1954)
  let ff = op_star_2(f1_bound)(f1_bound)
  let t1955 = inv_1(op_star_2(f1_bound)(ff))
  let t1956 = op_star_2(@more_float.two_interval())(t1955)
  let (d1_th0, d2_th0) = (inv_1(ff), t1956)
  let u_second2 : (@kernel.Thm) -> @kernel.Thm raise = fn(x1957 : @kernel.Thm) -> @kernel.Thm raise {
    let th1_1 = x1957
    let i_tm_1 = (fn(x1958 : @kernel.Term) -> @kernel.Term raise {
      @kernel.rand(@kernel.rator(x1958))
    })((fn(x1959 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x1959)
    })(th1_1))
    let i_int = @num.int64_of_num(@arith_nat.raw_dest_hash(i_tm_1))
    let di1 = @lib.list_nth(d1_bounds, @lib.int64_to_int((i_int - 1L)))
    let th1_2 = @misc_functions.my_beta_rule(th1_1)
    let lemma = @kernel.inst_rule(@list.List([(i_tm_1, @misc_vars.i_var_num())]), u_second_lemma0)
    let u_second : (@kernel.Thm) -> @kernel.Thm raise = fn(x1960 : @kernel.Thm) -> @kernel.Thm raise {
      let th1_3 = x1960
      let t1964 = @kernel.concl(th1_3)
      let j_tm = (fn(x1963 : @kernel.Term) -> @kernel.Term raise {
        (fn(x1962 : @kernel.Term) -> @kernel.Term raise {
          (fn(x1961 : @kernel.Term) -> @kernel.Term raise {
            @kernel.rand(@kernel.rator(x1961))
          })(@kernel.rator(x1962))
        })(@kernel.rator(x1963))
      })(@equal.lhand(t1964))
      let j_int = @num.int64_of_num(@arith_nat.raw_dest_hash(j_tm))
      let dj1 = @lib.list_nth(d1_bounds, @lib.int64_to_int((j_int - 1L)))
      let (op_star_3, op_minus) = (@arith_float.float_interval_mul(p_second), fn(x1967 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
        fn(x1968 : @kernel.Thm) -> @kernel.Thm raise {
          ((x1965 : @kernel.Thm, x1966 : @kernel.Thm) => @arith_float.float_interval_sub(p_second, x1965, x1966))(x1967, x1968)
        }
      })
      let t1969 = op_star_3(d1_th0)(th1_3)
      let u_th_1 = op_minus(op_star_3(op_star_3(d2_th0)(dj1))(di1))(t1969)
      let int_tm_1 = @kernel.rand(@kernel.concl(u_th_1))
      let th0_2 = @kernel.inst_rule(@list.List([(j_tm, @misc_vars.j_var_num()), (int_tm_1, @misc_vars.int_var())]), lemma)
      @kernel.eq_mp(th0_2, u_th_1)
    }
    let u_th_2 = eval_all_n(th1_2, true, u_second)
    let list_tm = (fn(x1970 : @kernel.Term) -> @kernel.Term raise {
      @kernel.rand(@kernel.rator(x1970))
    })((fn(x1971 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x1971)
    })(u_th_2))
    let lemma1 = @kernel.inst_rule(@list.List([(i_tm_1, @misc_vars.i_var_num()), (list_tm, @misc_vars.list_var_real_pair())]), u_second_lemma1)
    @kernel.eq_mp(lemma1, u_th_2)
  }
  let dd_th0 = eval_all_n(dd1, false, u_second2)
  let dd_list = (fn(x1972 : @kernel.Term) -> @kernel.Term raise {
    @kernel.rand(@kernel.rator(x1972))
  })((fn(x1973 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x1973)
  })(dd_th0))
  let dd_th = @bool.gen(x_var, @bool.disch_all(dd_th0))
  let t1989 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let th = (fn(x1988 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x1986 : @kernel.Thm) -> @kernel.Thm raise {
      (fn(x1984 : @kernel.Thm) -> @kernel.Thm raise {
        (fn(x1982 : @kernel.Thm) -> @kernel.Thm raise {
          (fn(x1980 : @kernel.Thm) -> @kernel.Thm raise {
            (fn(x1978 : @kernel.Thm) -> @kernel.Thm raise {
              (fn(x1976 : @kernel.Thm) -> @kernel.Thm raise {
                ((x1974 : @kernel.Thm) => @misc_functions.my_prove_hyp(dd_th, x1974))(((x1975 : @kernel.Thm) => @misc_functions.my_prove_hyp(diff2_f1_th, x1975))(x1976))
              })(((x1977 : @kernel.Thm) => @misc_functions.my_prove_hyp(cond_th, x1977))(x1978))
            })(((x1979 : @kernel.Thm) => @misc_functions.my_prove_hyp(f1_bound0, x1979))(x1980))
          })(((x1981 : @kernel.Thm) => @misc_functions.my_prove_hyp(bounds_th, x1981))(x1982))
        })(((x1983 : @kernel.Thm) => @misc_functions.my_prove_hyp(df_th, x1983))(x1984))
      })(((x1985 : @kernel.Thm) => @misc_functions.my_prove_hyp(domain_th, x1985))(x1986))
    })(((x1987 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var), (f_bounds_tm, @misc_vars.f_bounds_var()), (domain_tm, domain_var), (y_tm, y_var), (w_tm, w_var), (bounds_tm, @misc_vars.bounds_var()), (d_bounds_list, @misc_vars.d_bounds_list_var()), (dd_list, @misc_vars.dd_bounds_list_var())]), x1987))(x1988))
  })((fn(x1991 : @kernel.Thm) -> @kernel.Thm raise {
    ((x1990 : @kernel.Thm) => @kernel.inst_type(t1989, x1990))(x1991)
  })(mk_m_taylor_inv_p()))
  let eq_th = unary_beta_gen_eq(f1_tm, x_var, @misc_vars.inv_op_real())
  m_taylor_interval_norm(th, eq_th)
}

///|
/// sqrt_partial_lemma'
fn step_62() -> Unit raise {
  let t1992 = @simp.rewrite_tac(@list.List([]))
  sqrt_partial_lemma_p_c.set(@tactics.prove(@term_syntax.parse_term("interval_arith(inv(real_of_num(2) * sqrt((f : (Cart[Real, N]) -> Real)((y : Cart[Real, N])))) * partial((i : Num), f, y), (int : (Real, Real))) == ((i : Num) => (int : (Real, Real)) => interval_arith(inv(real_of_num(2) * sqrt(f(y))) * partial(i, f, y), int))(i, int)"), t1992))
}

///|
let sqrt_partial_lemma_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("sqrt_partial_lemma'")

///|
/// `M_taylor_arith.sqrt_partial_lemma'`
pub fn sqrt_partial_lemma_p() -> @kernel.Thm {
  sqrt_partial_lemma_p_c.get()
}

///|
/// sqrt_second_lemma'
fn step_63() -> Unit raise {
  let t1993 = @simp.rewrite_tac(@list.List([]))
  sqrt_second_lemma_p_c.set(@tactics.prove(@term_syntax.parse_term("interval_arith(-inv(real_of_num(2) * sqrt((f : (Cart[Real, N]) -> Real)((x : Cart[Real, N]))) * (real_of_num(2) * f(x))) * partial((j : Num), f, x) * partial((i : Num), f, x) + inv(real_of_num(2) * sqrt(f(x))) * partial2(j, i, f, x), (int : (Real, Real))) == ((j : Num) => (int : (Real, Real)) => interval_arith(-inv(real_of_num(2) * sqrt(f(x)) * (real_of_num(2) * f(x))) * partial(j, f, x) * partial(i, f, x) + inv(real_of_num(2) * sqrt(f(x))) * partial2(j, i, f, x), int))(j, int)"), t1993))
}

///|
let sqrt_second_lemma_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("sqrt_second_lemma'")

///|
/// `M_taylor_arith.sqrt_second_lemma'`
pub fn sqrt_second_lemma_p() -> @kernel.Thm {
  sqrt_second_lemma_p_c.get()
}

///|
/// sqrt_second_lemma''
fn step_64() -> Unit raise {
  let t1995 = @simp.rewrite_tac(@list.List([]))
  let t1996 = (@term_syntax.parse_term("all_n(1, (list : List[(Real, Real)]), (j : Num) => (int : (Real, Real)) => interval_arith(-inv(real_of_num(2) * sqrt((f : (Cart[Real, N]) -> Real)((x : Cart[Real, N]))) * (real_of_num(2) * f(x))) * partial(j, f, x) * partial((i : Num), f, x) + inv(real_of_num(2) * sqrt(f(x))) * partial2(j, i, f, x), int)) == ((i : Num) => (list : List[(Real, Real)]) => all_n(1, list, (j : Num) => (int : (Real, Real)) => interval_arith(-inv(real_of_num(2) * sqrt(f(x)) * (real_of_num(2) * f(x))) * partial(j, f, x) * partial(i, f, x) + inv(real_of_num(2) * sqrt(f(x))) * partial2(j, i, f, x), int)))(i, list)"), t1995)
  let t1997 = @simp.pure_rewrite_rule(@list.List([@equal.gsym(@more_float.num1_eq())]))
  sqrt_second_lemma_p_p_c.set(t1997((fn(x1994 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x1994.0, x1994.1)
  })(t1996)))
}

///|
let sqrt_second_lemma_p_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("sqrt_second_lemma''")

///|
/// `M_taylor_arith.sqrt_second_lemma''`
pub fn sqrt_second_lemma_p_p() -> @kernel.Thm {
  sqrt_second_lemma_p_p_c.get()
}

///|
/// `eval_m_taylor_sqrt`
pub fn eval_m_taylor_sqrt(x1998 : Int64, x1999 : Int64, x2000 : Int64, x2001 : @kernel.Thm) -> @kernel.Thm raise {
  let n = x1998
  let p_lin = x1999
  let p_second = x2000
  let taylor1_th = x2001
  let (domain_th, diff2_f1_th, lin1_th, second1_th) = @m_taylor.dest_m_taylor_thms(n)(taylor1_th)
  let f1_tm = @kernel.rand((fn(x2002 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x2002)
  })(diff2_f1_th))
  let (domain_tm, y_tm, w_tm) = @m_taylor.dest_m_cell_domain(@kernel.concl(domain_th))
  let ty = @kernel.type_of(y_tm)
  let x_var = @kernel.mk_var("x", ty)
  let y_var = @kernel.mk_var("y", ty)
  let w_var = @kernel.mk_var("w", ty)
  let f_var = @kernel.mk_var("f", @kernel.type_of(f1_tm))
  let domain_var = @kernel.mk_var("domain", @kernel.type_of(domain_tm))
  let undisch : (@kernel.Thm) -> @kernel.Thm raise = fn(x2004 : @kernel.Thm) -> @kernel.Thm raise {
    @bool.undisch(((x2003 : @kernel.Thm) => @bool.spec(x_var, x2003))(x2004))
  }
  let f1_bound0 = @m_taylor.eval_m_taylor_bound(n)(p_second)(taylor1_th)
  let f1_bound = undisch(f1_bound0)
  let f_bounds_tm = @kernel.rand((fn(x2005 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x2005)
  })(f1_bound))
  let cond_th = @more_float.check_interval_pos(f_bounds_tm)
  let (_, bounds1_th, df1_th) = m_lin_approx_components(n, lin1_th)
  let bounds_th = @arith_float.float_interval_sqrt_v1(p_lin, bounds1_th)
  let bounds_tm = @kernel.rand((fn(x2006 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x2006)
  })(bounds_th))
  let t2008 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let u_lemma0 = ((x2007 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var), (y_tm, y_var)]), x2007))((fn(x2010 : @kernel.Thm) -> @kernel.Thm raise {
    ((x2009 : @kernel.Thm) => @kernel.inst_type(t2008, x2009))(x2010)
  })(sqrt_partial_lemma_p()))
  let t2011 = @arith_float.float_interval_mul(p_lin)
  let (inv, op_star) = (@more_float.float_interval_inv(p_lin), t2011)
  let u_bounds = inv(op_star(@more_float.two_interval())(bounds_th))
  let u_lin : (@kernel.Thm) -> @kernel.Thm raise = fn(x2012 : @kernel.Thm) -> @kernel.Thm raise {
    let th1 = x2012
    let op_star_1 : (@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = @arith_float.float_interval_mul(p_lin)
    let u_th = op_star_1(u_bounds)(th1)
    let int_tm = @kernel.rand(@kernel.concl(u_th))
    let t2015 = @kernel.concl(th1)
    let i_tm = (fn(x2014 : @kernel.Term) -> @kernel.Term raise {
      (fn(x2013 : @kernel.Term) -> @kernel.Term raise {
        @kernel.rand(@kernel.rator(x2013))
      })(@kernel.rator(x2014))
    })(@equal.lhand(t2015))
    let th0 = @kernel.inst_rule(@list.List([(i_tm, @misc_vars.i_var_num()), (int_tm, @misc_vars.int_var())]), u_lemma0)
    @kernel.eq_mp(th0, u_th)
  }
  let df_th = eval_all_n(df1_th, true, u_lin)
  let d_bounds_list = (fn(x2016 : @kernel.Term) -> @kernel.Term raise {
    @kernel.rand(@kernel.rator(x2016))
  })((fn(x2017 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x2017)
  })(df_th))
  let dd1 = second_bounded_components(n, second1_th)
  let t2019 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let u_second_lemma0 = ((x2018 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var)]), x2018))((fn(x2021 : @kernel.Thm) -> @kernel.Thm raise {
    ((x2020 : @kernel.Thm) => @kernel.inst_type(t2019, x2020))(x2021)
  })(sqrt_second_lemma_p()))
  let t2023 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let u_second_lemma1 = ((x2022 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var)]), x2022))((fn(x2025 : @kernel.Thm) -> @kernel.Thm raise {
    ((x2024 : @kernel.Thm) => @kernel.inst_type(t2023, x2024))(x2025)
  })(sqrt_second_lemma_p_p()))
  let d1_bounds = @lib.map(fn(x2026 : Int64) -> @kernel.Thm raise {
    let i = x2026
    let th0_1 = @m_taylor.eval_m_taylor_partial_bound(n)(p_second)(i)(taylor1_th)
    undisch(th0_1)
  }, @lib.range(1L, n))
  let t2028 = @arith_float.float_interval_mul(p_second)
  let (neg, sqrt, inv_1, op_star_2) = (@arith_float.float_interval_neg_v1, (x2027 : @kernel.Thm) => @arith_float.float_interval_sqrt_v1(p_second, x2027), @more_float.float_interval_inv(p_second), t2028)
  let t2029 = sqrt(f1_bound)
  let two_sqrt_f = op_star_2(@more_float.two_interval())(t2029)
  let t2030 = op_star_2(@more_float.two_interval())(f1_bound)
  let t2031 = neg(inv_1(op_star_2(two_sqrt_f)(t2030)))
  let (d1_th0, d2_th0) = (inv_1(two_sqrt_f), t2031)
  let u_second2 : (@kernel.Thm) -> @kernel.Thm raise = fn(x2032 : @kernel.Thm) -> @kernel.Thm raise {
    let th1_1 = x2032
    let i_tm_1 = (fn(x2033 : @kernel.Term) -> @kernel.Term raise {
      @kernel.rand(@kernel.rator(x2033))
    })((fn(x2034 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x2034)
    })(th1_1))
    let i_int = @num.int64_of_num(@arith_nat.raw_dest_hash(i_tm_1))
    let di1 = @lib.list_nth(d1_bounds, @lib.int64_to_int((i_int - 1L)))
    let th1_2 = @misc_functions.my_beta_rule(th1_1)
    let lemma = @kernel.inst_rule(@list.List([(i_tm_1, @misc_vars.i_var_num())]), u_second_lemma0)
    let u_second : (@kernel.Thm) -> @kernel.Thm raise = fn(x2035 : @kernel.Thm) -> @kernel.Thm raise {
      let th1_3 = x2035
      let t2039 = @kernel.concl(th1_3)
      let j_tm = (fn(x2038 : @kernel.Term) -> @kernel.Term raise {
        (fn(x2037 : @kernel.Term) -> @kernel.Term raise {
          (fn(x2036 : @kernel.Term) -> @kernel.Term raise {
            @kernel.rand(@kernel.rator(x2036))
          })(@kernel.rator(x2037))
        })(@kernel.rator(x2038))
      })(@equal.lhand(t2039))
      let j_int = @num.int64_of_num(@arith_nat.raw_dest_hash(j_tm))
      let dj1 = @lib.list_nth(d1_bounds, @lib.int64_to_int((j_int - 1L)))
      let (op_star_3, op_plus) = (@arith_float.float_interval_mul(p_second), fn(x2042 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
        fn(x2043 : @kernel.Thm) -> @kernel.Thm raise {
          ((x2040 : @kernel.Thm, x2041 : @kernel.Thm) => @arith_float.float_interval_add(p_second, x2040, x2041))(x2042, x2043)
        }
      })
      let t2044 = op_star_3(d1_th0)(th1_3)
      let u_th_1 = op_plus(op_star_3(op_star_3(d2_th0)(dj1))(di1))(t2044)
      let int_tm_1 = @kernel.rand(@kernel.concl(u_th_1))
      let th0_2 = @kernel.inst_rule(@list.List([(j_tm, @misc_vars.j_var_num()), (int_tm_1, @misc_vars.int_var())]), lemma)
      @kernel.eq_mp(th0_2, u_th_1)
    }
    let u_th_2 = eval_all_n(th1_2, true, u_second)
    let list_tm = (fn(x2045 : @kernel.Term) -> @kernel.Term raise {
      @kernel.rand(@kernel.rator(x2045))
    })((fn(x2046 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x2046)
    })(u_th_2))
    let lemma1 = @kernel.inst_rule(@list.List([(i_tm_1, @misc_vars.i_var_num()), (list_tm, @misc_vars.list_var_real_pair())]), u_second_lemma1)
    @kernel.eq_mp(lemma1, u_th_2)
  }
  let dd_th0 = eval_all_n(dd1, false, u_second2)
  let dd_list = (fn(x2047 : @kernel.Term) -> @kernel.Term raise {
    @kernel.rand(@kernel.rator(x2047))
  })((fn(x2048 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x2048)
  })(dd_th0))
  let dd_th = @bool.gen(x_var, @bool.disch_all(dd_th0))
  let t2064 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let th = (fn(x2063 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x2061 : @kernel.Thm) -> @kernel.Thm raise {
      (fn(x2059 : @kernel.Thm) -> @kernel.Thm raise {
        (fn(x2057 : @kernel.Thm) -> @kernel.Thm raise {
          (fn(x2055 : @kernel.Thm) -> @kernel.Thm raise {
            (fn(x2053 : @kernel.Thm) -> @kernel.Thm raise {
              (fn(x2051 : @kernel.Thm) -> @kernel.Thm raise {
                ((x2049 : @kernel.Thm) => @misc_functions.my_prove_hyp(dd_th, x2049))(((x2050 : @kernel.Thm) => @misc_functions.my_prove_hyp(diff2_f1_th, x2050))(x2051))
              })(((x2052 : @kernel.Thm) => @misc_functions.my_prove_hyp(cond_th, x2052))(x2053))
            })(((x2054 : @kernel.Thm) => @misc_functions.my_prove_hyp(f1_bound0, x2054))(x2055))
          })(((x2056 : @kernel.Thm) => @misc_functions.my_prove_hyp(bounds_th, x2056))(x2057))
        })(((x2058 : @kernel.Thm) => @misc_functions.my_prove_hyp(df_th, x2058))(x2059))
      })(((x2060 : @kernel.Thm) => @misc_functions.my_prove_hyp(domain_th, x2060))(x2061))
    })(((x2062 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var), (f_bounds_tm, @misc_vars.f_bounds_var()), (domain_tm, domain_var), (y_tm, y_var), (w_tm, w_var), (bounds_tm, @misc_vars.bounds_var()), (d_bounds_list, @misc_vars.d_bounds_list_var()), (dd_list, @misc_vars.dd_bounds_list_var())]), x2062))(x2063))
  })((fn(x2066 : @kernel.Thm) -> @kernel.Thm raise {
    ((x2065 : @kernel.Thm) => @kernel.inst_type(t2064, x2065))(x2066)
  })(mk_m_taylor_sqrt_p()))
  let eq_th = unary_beta_gen_eq(f1_tm, x_var, sqrt_tm())
  m_taylor_interval_norm(th, eq_th)
}

///|
/// exp_partial_lemma'
fn step_65() -> Unit raise {
  let t2067 = @simp.rewrite_tac(@list.List([]))
  exp_partial_lemma_p_c.set(@tactics.prove(@term_syntax.parse_term("interval_arith(exp((f : (Cart[Real, N]) -> Real)((y : Cart[Real, N]))) * partial((i : Num), f, y), (int : (Real, Real))) == ((i : Num) => (int : (Real, Real)) => interval_arith(exp(f(y)) * partial(i, f, y), int))(i, int)"), t2067))
}

///|
let exp_partial_lemma_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("exp_partial_lemma'")

///|
/// `M_taylor_arith.exp_partial_lemma'`
pub fn exp_partial_lemma_p() -> @kernel.Thm {
  exp_partial_lemma_p_c.get()
}

///|
/// exp_second_lemma'
fn step_66() -> Unit raise {
  let t2068 = @simp.rewrite_tac(@list.List([]))
  exp_second_lemma_p_c.set(@tactics.prove(@term_syntax.parse_term("interval_arith(exp((f : (Cart[Real, N]) -> Real)((x : Cart[Real, N]))) * partial((j : Num), f, x) * partial((i : Num), f, x) + exp(f(x)) * partial2(j, i, f, x), (int : (Real, Real))) == ((j : Num) => (int : (Real, Real)) => interval_arith(exp(f(x)) * partial(j, f, x) * partial(i, f, x) + exp(f(x)) * partial2(j, i, f, x), int))(j, int)"), t2068))
}

///|
let exp_second_lemma_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("exp_second_lemma'")

///|
/// `M_taylor_arith.exp_second_lemma'`
pub fn exp_second_lemma_p() -> @kernel.Thm {
  exp_second_lemma_p_c.get()
}

///|
/// exp_second_lemma''
fn step_67() -> Unit raise {
  let t2074 = @simp.rewrite_tac(@list.List([]))
  let t2075 = (@term_syntax.parse_term("all_n(1, (list : List[(Real, Real)]), (j : Num) => (int : (Real, Real)) => interval_arith(exp((f : (Cart[Real, N]) -> Real)((x : Cart[Real, N]))) * partial(j, f, x) * partial((i : Num), f, x) + exp(f(x)) * partial2(j, i, f, x), int)) == ((i : Num) => (list : List[(Real, Real)]) => all_n(1, list, (j : Num) => (int : (Real, Real)) => interval_arith(exp(f(x)) * partial(j, f, x) * partial(i, f, x) + exp(f(x)) * partial2(j, i, f, x), int)))(i, list)"), t2074)
  let t2071 = @simp.pure_rewrite_rule(@list.List([@float_theory.float_of_num(), @float_theory.min_exp_def()]))
  let t2069 = @simp.pure_rewrite_rule(@list.List([@more_float.float1_eq(), @more_float.float2_eq(), @more_float.num2_eq()]))
  exp_second_lemma_p_p_c.set((fn(x2072 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x2070 : @kernel.Thm) -> @kernel.Thm raise {
      t2069(@arith_nat.numerals_to_num(x2070))
    })(t2071(x2072))
  })((fn(x2073 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x2073.0, x2073.1)
  })(t2075)))
}

///|
let exp_second_lemma_p_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("exp_second_lemma''")

///|
/// `M_taylor_arith.exp_second_lemma''`
pub fn exp_second_lemma_p_p() -> @kernel.Thm {
  exp_second_lemma_p_p_c.get()
}

///|
/// `eval_m_taylor_exp`
pub fn eval_m_taylor_exp(x2076 : Int64, x2077 : Int64, x2078 : Int64, x2079 : @kernel.Thm) -> @kernel.Thm raise {
  let n = x2076
  let p_lin = x2077
  let p_second = x2078
  let taylor1_th = x2079
  let (domain_th, diff2_f1_th, lin1_th, second1_th) = @m_taylor.dest_m_taylor_thms(n)(taylor1_th)
  let f1_tm = @kernel.rand((fn(x2080 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x2080)
  })(diff2_f1_th))
  let (domain_tm, y_tm, w_tm) = @m_taylor.dest_m_cell_domain(@kernel.concl(domain_th))
  let ty = @kernel.type_of(y_tm)
  let x_var = @kernel.mk_var("x", ty)
  let y_var = @kernel.mk_var("y", ty)
  let w_var = @kernel.mk_var("w", ty)
  let f_var = @kernel.mk_var("f", @kernel.type_of(f1_tm))
  let domain_var = @kernel.mk_var("domain", @kernel.type_of(domain_tm))
  let undisch : (@kernel.Thm) -> @kernel.Thm raise = fn(x2082 : @kernel.Thm) -> @kernel.Thm raise {
    @bool.undisch(((x2081 : @kernel.Thm) => @bool.spec(x_var, x2081))(x2082))
  }
  let f1_bound0 = @m_taylor.eval_m_taylor_bound(n)(p_second)(taylor1_th)
  let f1_bound = undisch(f1_bound0)
  let (_, bounds1_th, df1_th) = m_lin_approx_components(n, lin1_th)
  let bounds_th = @exp_eval.float_interval_exp(p_lin, bounds1_th)
  let bounds_tm = @kernel.rand((fn(x2083 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x2083)
  })(bounds_th))
  let t2085 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let u_lemma0 = ((x2084 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var), (y_tm, y_var)]), x2084))((fn(x2087 : @kernel.Thm) -> @kernel.Thm raise {
    ((x2086 : @kernel.Thm) => @kernel.inst_type(t2085, x2086))(x2087)
  })(exp_partial_lemma_p()))
  let exp : (@kernel.Thm) -> @kernel.Thm raise = (x2088 : @kernel.Thm) => @exp_eval.float_interval_exp(p_lin, x2088)
  let u_bounds = exp(bounds1_th)
  let u_lin : (@kernel.Thm) -> @kernel.Thm raise = fn(x2089 : @kernel.Thm) -> @kernel.Thm raise {
    let th1 = x2089
    let op_star : (@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = @arith_float.float_interval_mul(p_lin)
    let u_th = op_star(u_bounds)(th1)
    let int_tm = @kernel.rand(@kernel.concl(u_th))
    let t2092 = @kernel.concl(th1)
    let i_tm = (fn(x2091 : @kernel.Term) -> @kernel.Term raise {
      (fn(x2090 : @kernel.Term) -> @kernel.Term raise {
        @kernel.rand(@kernel.rator(x2090))
      })(@kernel.rator(x2091))
    })(@equal.lhand(t2092))
    let th0 = @kernel.inst_rule(@list.List([(i_tm, @misc_vars.i_var_num()), (int_tm, @misc_vars.int_var())]), u_lemma0)
    @kernel.eq_mp(th0, u_th)
  }
  let df_th = eval_all_n(df1_th, true, u_lin)
  let d_bounds_list = (fn(x2093 : @kernel.Term) -> @kernel.Term raise {
    @kernel.rand(@kernel.rator(x2093))
  })((fn(x2094 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x2094)
  })(df_th))
  let dd1 = second_bounded_components(n, second1_th)
  let t2096 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let u_second_lemma0 = ((x2095 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var)]), x2095))((fn(x2098 : @kernel.Thm) -> @kernel.Thm raise {
    ((x2097 : @kernel.Thm) => @kernel.inst_type(t2096, x2097))(x2098)
  })(exp_second_lemma_p()))
  let t2100 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let u_second_lemma1 = ((x2099 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var)]), x2099))((fn(x2102 : @kernel.Thm) -> @kernel.Thm raise {
    ((x2101 : @kernel.Thm) => @kernel.inst_type(t2100, x2101))(x2102)
  })(exp_second_lemma_p_p()))
  let d1_bounds = @lib.map(fn(x2103 : Int64) -> @kernel.Thm raise {
    let i = x2103
    let th0_1 = @m_taylor.eval_m_taylor_partial_bound(n)(p_second)(i)(taylor1_th)
    undisch(th0_1)
  }, @lib.range(1L, n))
  let exp_1 : (@kernel.Thm) -> @kernel.Thm raise = (x2104 : @kernel.Thm) => @exp_eval.float_interval_exp(p_second, x2104)
  let exp_f = exp_1(f1_bound)
  let (d1_th0, d2_th0) = (exp_f, exp_f)
  let u_second2 : (@kernel.Thm) -> @kernel.Thm raise = fn(x2105 : @kernel.Thm) -> @kernel.Thm raise {
    let th1_1 = x2105
    let i_tm_1 = (fn(x2106 : @kernel.Term) -> @kernel.Term raise {
      @kernel.rand(@kernel.rator(x2106))
    })((fn(x2107 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x2107)
    })(th1_1))
    let i_int = @num.int64_of_num(@arith_nat.raw_dest_hash(i_tm_1))
    let di1 = @lib.list_nth(d1_bounds, @lib.int64_to_int((i_int - 1L)))
    let th1_2 = @misc_functions.my_beta_rule(th1_1)
    let lemma = @kernel.inst_rule(@list.List([(i_tm_1, @misc_vars.i_var_num())]), u_second_lemma0)
    let u_second : (@kernel.Thm) -> @kernel.Thm raise = fn(x2108 : @kernel.Thm) -> @kernel.Thm raise {
      let th1_3 = x2108
      let t2112 = @kernel.concl(th1_3)
      let j_tm = (fn(x2111 : @kernel.Term) -> @kernel.Term raise {
        (fn(x2110 : @kernel.Term) -> @kernel.Term raise {
          (fn(x2109 : @kernel.Term) -> @kernel.Term raise {
            @kernel.rand(@kernel.rator(x2109))
          })(@kernel.rator(x2110))
        })(@kernel.rator(x2111))
      })(@equal.lhand(t2112))
      let j_int = @num.int64_of_num(@arith_nat.raw_dest_hash(j_tm))
      let dj1 = @lib.list_nth(d1_bounds, @lib.int64_to_int((j_int - 1L)))
      let (op_star_1, op_plus) = (@arith_float.float_interval_mul(p_second), fn(x2115 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
        fn(x2116 : @kernel.Thm) -> @kernel.Thm raise {
          ((x2113 : @kernel.Thm, x2114 : @kernel.Thm) => @arith_float.float_interval_add(p_second, x2113, x2114))(x2115, x2116)
        }
      })
      let t2117 = op_star_1(d1_th0)(th1_3)
      let u_th_1 = op_plus(op_star_1(op_star_1(d2_th0)(dj1))(di1))(t2117)
      let int_tm_1 = @kernel.rand(@kernel.concl(u_th_1))
      let th0_2 = @kernel.inst_rule(@list.List([(j_tm, @misc_vars.j_var_num()), (int_tm_1, @misc_vars.int_var())]), lemma)
      @kernel.eq_mp(th0_2, u_th_1)
    }
    let u_th_2 = eval_all_n(th1_2, true, u_second)
    let list_tm = (fn(x2118 : @kernel.Term) -> @kernel.Term raise {
      @kernel.rand(@kernel.rator(x2118))
    })((fn(x2119 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x2119)
    })(u_th_2))
    let lemma1 = @kernel.inst_rule(@list.List([(i_tm_1, @misc_vars.i_var_num()), (list_tm, @misc_vars.list_var_real_pair())]), u_second_lemma1)
    @kernel.eq_mp(lemma1, u_th_2)
  }
  let dd_th0 = eval_all_n(dd1, false, u_second2)
  let dd_list = (fn(x2120 : @kernel.Term) -> @kernel.Term raise {
    @kernel.rand(@kernel.rator(x2120))
  })((fn(x2121 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x2121)
  })(dd_th0))
  let dd_th = @bool.gen(x_var, @bool.disch_all(dd_th0))
  let t2133 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let th = (fn(x2132 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x2130 : @kernel.Thm) -> @kernel.Thm raise {
      (fn(x2128 : @kernel.Thm) -> @kernel.Thm raise {
        (fn(x2126 : @kernel.Thm) -> @kernel.Thm raise {
          (fn(x2124 : @kernel.Thm) -> @kernel.Thm raise {
            ((x2122 : @kernel.Thm) => @misc_functions.my_prove_hyp(dd_th, x2122))(((x2123 : @kernel.Thm) => @misc_functions.my_prove_hyp(diff2_f1_th, x2123))(x2124))
          })(((x2125 : @kernel.Thm) => @misc_functions.my_prove_hyp(bounds_th, x2125))(x2126))
        })(((x2127 : @kernel.Thm) => @misc_functions.my_prove_hyp(df_th, x2127))(x2128))
      })(((x2129 : @kernel.Thm) => @misc_functions.my_prove_hyp(domain_th, x2129))(x2130))
    })(((x2131 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var), (domain_tm, domain_var), (y_tm, y_var), (w_tm, w_var), (bounds_tm, @misc_vars.bounds_var()), (d_bounds_list, @misc_vars.d_bounds_list_var()), (dd_list, @misc_vars.dd_bounds_list_var())]), x2131))(x2132))
  })((fn(x2135 : @kernel.Thm) -> @kernel.Thm raise {
    ((x2134 : @kernel.Thm) => @kernel.inst_type(t2133, x2134))(x2135)
  })(mk_m_taylor_exp_p()))
  let eq_th = unary_beta_gen_eq(f1_tm, x_var, exp_tm())
  m_taylor_interval_norm(th, eq_th)
}

///|
/// log_partial_lemma'
fn step_68() -> Unit raise {
  let t2136 = @simp.rewrite_tac(@list.List([]))
  log_partial_lemma_p_c.set(@tactics.prove(@term_syntax.parse_term("interval_arith(inv((f : (Cart[Real, N]) -> Real)((y : Cart[Real, N]))) * partial((i : Num), f, y), (int : (Real, Real))) == ((i : Num) => (int : (Real, Real)) => interval_arith(inv(f(y)) * partial(i, f, y), int))(i, int)"), t2136))
}

///|
let log_partial_lemma_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("log_partial_lemma'")

///|
/// `M_taylor_arith.log_partial_lemma'`
pub fn log_partial_lemma_p() -> @kernel.Thm {
  log_partial_lemma_p_c.get()
}

///|
/// log_second_lemma'
fn step_69() -> Unit raise {
  let t2137 = @simp.rewrite_tac(@list.List([]))
  log_second_lemma_p_c.set(@tactics.prove(@term_syntax.parse_term("interval_arith(-pow(inv((f : (Cart[Real, N]) -> Real)((x : Cart[Real, N]))), 2) * partial((j : Num), f, x) * partial((i : Num), f, x) + inv(f(x)) * partial2(j, i, f, x), (int : (Real, Real))) == ((j : Num) => (int : (Real, Real)) => interval_arith(-pow(inv(f(x)), 2) * partial(j, f, x) * partial(i, f, x) + inv(f(x)) * partial2(j, i, f, x), int))(j, int)"), t2137))
}

///|
let log_second_lemma_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("log_second_lemma'")

///|
/// `M_taylor_arith.log_second_lemma'`
pub fn log_second_lemma_p() -> @kernel.Thm {
  log_second_lemma_p_c.get()
}

///|
/// log_second_lemma''
fn step_70() -> Unit raise {
  let t2139 = @simp.rewrite_tac(@list.List([]))
  let t2140 = (@term_syntax.parse_term("all_n(1, (list : List[(Real, Real)]), (j : Num) => (int : (Real, Real)) => interval_arith(-pow(inv((f : (Cart[Real, N]) -> Real)((x : Cart[Real, N]))), 2) * partial(j, f, x) * partial((i : Num), f, x) + inv(f(x)) * partial2(j, i, f, x), int)) == ((i : Num) => (list : List[(Real, Real)]) => all_n(1, list, (j : Num) => (int : (Real, Real)) => interval_arith(-pow(inv(f(x)), 2) * partial(j, f, x) * partial(i, f, x) + inv(f(x)) * partial2(j, i, f, x), int)))(i, list)"), t2139)
  let t2141 = @simp.pure_rewrite_rule(@list.List([@equal.gsym(@more_float.num1_eq())]))
  log_second_lemma_p_p_c.set(t2141((fn(x2138 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x2138.0, x2138.1)
  })(t2140)))
}

///|
let log_second_lemma_p_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("log_second_lemma''")

///|
/// `M_taylor_arith.log_second_lemma''`
pub fn log_second_lemma_p_p() -> @kernel.Thm {
  log_second_lemma_p_p_c.get()
}

///|
/// `eval_m_taylor_log`
pub fn eval_m_taylor_log(x2142 : Int64, x2143 : Int64, x2144 : Int64, x2145 : @kernel.Thm) -> @kernel.Thm raise {
  let n = x2142
  let p_lin = x2143
  let p_second = x2144
  let taylor1_th = x2145
  let (domain_th, diff2_f1_th, lin1_th, second1_th) = @m_taylor.dest_m_taylor_thms(n)(taylor1_th)
  let f1_tm = @kernel.rand((fn(x2146 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x2146)
  })(diff2_f1_th))
  let (domain_tm, y_tm, w_tm) = @m_taylor.dest_m_cell_domain(@kernel.concl(domain_th))
  let ty = @kernel.type_of(y_tm)
  let x_var = @kernel.mk_var("x", ty)
  let y_var = @kernel.mk_var("y", ty)
  let w_var = @kernel.mk_var("w", ty)
  let f_var = @kernel.mk_var("f", @kernel.type_of(f1_tm))
  let domain_var = @kernel.mk_var("domain", @kernel.type_of(domain_tm))
  let undisch : (@kernel.Thm) -> @kernel.Thm raise = fn(x2148 : @kernel.Thm) -> @kernel.Thm raise {
    @bool.undisch(((x2147 : @kernel.Thm) => @bool.spec(x_var, x2147))(x2148))
  }
  let f1_bound0 = @m_taylor.eval_m_taylor_bound(n)(p_second)(taylor1_th)
  let f1_bound = undisch(f1_bound0)
  let f_bounds_tm = @kernel.rand((fn(x2149 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x2149)
  })(f1_bound))
  let cond_th = @more_float.check_interval_pos(f_bounds_tm)
  let (_, bounds1_th, df1_th) = m_lin_approx_components(n, lin1_th)
  let bounds_th = @log_eval.float_interval_log(p_lin, bounds1_th)
  let bounds_tm = @kernel.rand((fn(x2150 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x2150)
  })(bounds_th))
  let t2152 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let u_lemma0 = ((x2151 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var), (y_tm, y_var)]), x2151))((fn(x2154 : @kernel.Thm) -> @kernel.Thm raise {
    ((x2153 : @kernel.Thm) => @kernel.inst_type(t2152, x2153))(x2154)
  })(log_partial_lemma_p()))
  let inv : (@kernel.Thm) -> @kernel.Thm raise = @more_float.float_interval_inv(p_lin)
  let u_bounds = inv(bounds1_th)
  let u_lin : (@kernel.Thm) -> @kernel.Thm raise = fn(x2155 : @kernel.Thm) -> @kernel.Thm raise {
    let th1 = x2155
    let op_star : (@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = @arith_float.float_interval_mul(p_lin)
    let u_th = op_star(u_bounds)(th1)
    let int_tm = @kernel.rand(@kernel.concl(u_th))
    let t2158 = @kernel.concl(th1)
    let i_tm = (fn(x2157 : @kernel.Term) -> @kernel.Term raise {
      (fn(x2156 : @kernel.Term) -> @kernel.Term raise {
        @kernel.rand(@kernel.rator(x2156))
      })(@kernel.rator(x2157))
    })(@equal.lhand(t2158))
    let th0 = @kernel.inst_rule(@list.List([(i_tm, @misc_vars.i_var_num()), (int_tm, @misc_vars.int_var())]), u_lemma0)
    @kernel.eq_mp(th0, u_th)
  }
  let df_th = eval_all_n(df1_th, true, u_lin)
  let d_bounds_list = (fn(x2159 : @kernel.Term) -> @kernel.Term raise {
    @kernel.rand(@kernel.rator(x2159))
  })((fn(x2160 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x2160)
  })(df_th))
  let dd1 = second_bounded_components(n, second1_th)
  let t2162 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let u_second_lemma0 = ((x2161 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var)]), x2161))((fn(x2164 : @kernel.Thm) -> @kernel.Thm raise {
    ((x2163 : @kernel.Thm) => @kernel.inst_type(t2162, x2163))(x2164)
  })(log_second_lemma_p()))
  let t2166 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let u_second_lemma1 = ((x2165 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var)]), x2165))((fn(x2168 : @kernel.Thm) -> @kernel.Thm raise {
    ((x2167 : @kernel.Thm) => @kernel.inst_type(t2166, x2167))(x2168)
  })(log_second_lemma_p_p()))
  let d1_bounds = @lib.map(fn(x2169 : Int64) -> @kernel.Thm raise {
    let i = x2169
    let th0_1 = @m_taylor.eval_m_taylor_partial_bound(n)(p_second)(i)(taylor1_th)
    undisch(th0_1)
  }, @lib.range(1L, n))
  let (neg, pow2, inv_1) = (@arith_float.float_interval_neg_v1, (x2170 : @kernel.Thm) => @float_pow.float_interval_pow(p_second, 2L, x2170), @more_float.float_interval_inv(p_second))
  let inv_f = inv_1(f1_bound)
  let (d1_th0, d2_th0) = (inv_f, neg(pow2(inv_f)))
  let u_second2 : (@kernel.Thm) -> @kernel.Thm raise = fn(x2171 : @kernel.Thm) -> @kernel.Thm raise {
    let th1_1 = x2171
    let i_tm_1 = (fn(x2172 : @kernel.Term) -> @kernel.Term raise {
      @kernel.rand(@kernel.rator(x2172))
    })((fn(x2173 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x2173)
    })(th1_1))
    let i_int = @num.int64_of_num(@arith_nat.raw_dest_hash(i_tm_1))
    let di1 = @lib.list_nth(d1_bounds, @lib.int64_to_int((i_int - 1L)))
    let th1_2 = @misc_functions.my_beta_rule(th1_1)
    let lemma = @kernel.inst_rule(@list.List([(i_tm_1, @misc_vars.i_var_num())]), u_second_lemma0)
    let u_second : (@kernel.Thm) -> @kernel.Thm raise = fn(x2174 : @kernel.Thm) -> @kernel.Thm raise {
      let th1_3 = x2174
      let t2178 = @kernel.concl(th1_3)
      let j_tm = (fn(x2177 : @kernel.Term) -> @kernel.Term raise {
        (fn(x2176 : @kernel.Term) -> @kernel.Term raise {
          (fn(x2175 : @kernel.Term) -> @kernel.Term raise {
            @kernel.rand(@kernel.rator(x2175))
          })(@kernel.rator(x2176))
        })(@kernel.rator(x2177))
      })(@equal.lhand(t2178))
      let j_int = @num.int64_of_num(@arith_nat.raw_dest_hash(j_tm))
      let dj1 = @lib.list_nth(d1_bounds, @lib.int64_to_int((j_int - 1L)))
      let (op_star_1, op_plus) = (@arith_float.float_interval_mul(p_second), fn(x2181 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
        fn(x2182 : @kernel.Thm) -> @kernel.Thm raise {
          ((x2179 : @kernel.Thm, x2180 : @kernel.Thm) => @arith_float.float_interval_add(p_second, x2179, x2180))(x2181, x2182)
        }
      })
      let t2183 = op_star_1(d1_th0)(th1_3)
      let u_th_1 = op_plus(op_star_1(op_star_1(d2_th0)(dj1))(di1))(t2183)
      let int_tm_1 = @kernel.rand(@kernel.concl(u_th_1))
      let th0_2 = @kernel.inst_rule(@list.List([(j_tm, @misc_vars.j_var_num()), (int_tm_1, @misc_vars.int_var())]), lemma)
      @kernel.eq_mp(th0_2, u_th_1)
    }
    let u_th_2 = eval_all_n(th1_2, true, u_second)
    let list_tm = (fn(x2184 : @kernel.Term) -> @kernel.Term raise {
      @kernel.rand(@kernel.rator(x2184))
    })((fn(x2185 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x2185)
    })(u_th_2))
    let lemma1 = @kernel.inst_rule(@list.List([(i_tm_1, @misc_vars.i_var_num()), (list_tm, @misc_vars.list_var_real_pair())]), u_second_lemma1)
    @kernel.eq_mp(lemma1, u_th_2)
  }
  let dd_th0 = eval_all_n(dd1, false, u_second2)
  let dd_list = (fn(x2186 : @kernel.Term) -> @kernel.Term raise {
    @kernel.rand(@kernel.rator(x2186))
  })((fn(x2187 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x2187)
  })(dd_th0))
  let dd_th = @bool.gen(x_var, @bool.disch_all(dd_th0))
  let t2203 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let th = (fn(x2202 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x2200 : @kernel.Thm) -> @kernel.Thm raise {
      (fn(x2198 : @kernel.Thm) -> @kernel.Thm raise {
        (fn(x2196 : @kernel.Thm) -> @kernel.Thm raise {
          (fn(x2194 : @kernel.Thm) -> @kernel.Thm raise {
            (fn(x2192 : @kernel.Thm) -> @kernel.Thm raise {
              (fn(x2190 : @kernel.Thm) -> @kernel.Thm raise {
                ((x2188 : @kernel.Thm) => @misc_functions.my_prove_hyp(dd_th, x2188))(((x2189 : @kernel.Thm) => @misc_functions.my_prove_hyp(diff2_f1_th, x2189))(x2190))
              })(((x2191 : @kernel.Thm) => @misc_functions.my_prove_hyp(cond_th, x2191))(x2192))
            })(((x2193 : @kernel.Thm) => @misc_functions.my_prove_hyp(f1_bound0, x2193))(x2194))
          })(((x2195 : @kernel.Thm) => @misc_functions.my_prove_hyp(bounds_th, x2195))(x2196))
        })(((x2197 : @kernel.Thm) => @misc_functions.my_prove_hyp(df_th, x2197))(x2198))
      })(((x2199 : @kernel.Thm) => @misc_functions.my_prove_hyp(domain_th, x2199))(x2200))
    })(((x2201 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var), (f_bounds_tm, @misc_vars.f_bounds_var()), (domain_tm, domain_var), (y_tm, y_var), (w_tm, w_var), (bounds_tm, @misc_vars.bounds_var()), (d_bounds_list, @misc_vars.d_bounds_list_var()), (dd_list, @misc_vars.dd_bounds_list_var())]), x2201))(x2202))
  })((fn(x2205 : @kernel.Thm) -> @kernel.Thm raise {
    ((x2204 : @kernel.Thm) => @kernel.inst_type(t2203, x2204))(x2205)
  })(mk_m_taylor_log_p()))
  let eq_th = unary_beta_gen_eq(f1_tm, x_var, log_tm())
  m_taylor_interval_norm(th, eq_th)
}

///|
/// atn_partial_lemma'
fn step_71() -> Unit raise {
  let t2206 = @simp.rewrite_tac(@list.List([]))
  atn_partial_lemma_p_c.set(@tactics.prove(@term_syntax.parse_term("interval_arith(inv(real_of_num(1) + (f : (Cart[Real, N]) -> Real)((y : Cart[Real, N])) * f(y)) * partial((i : Num), f, y), (int : (Real, Real))) == ((i : Num) => (int : (Real, Real)) => interval_arith(inv(real_of_num(1) + f(y) * f(y)) * partial(i, f, y), int))(i, int)"), t2206))
}

///|
let atn_partial_lemma_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("atn_partial_lemma'")

///|
/// `M_taylor_arith.atn_partial_lemma'`
pub fn atn_partial_lemma_p() -> @kernel.Thm {
  atn_partial_lemma_p_c.get()
}

///|
/// atn_second_lemma'
fn step_72() -> Unit raise {
  let t2207 = @simp.rewrite_tac(@list.List([]))
  atn_second_lemma_p_c.set(@tactics.prove(@term_syntax.parse_term("interval_arith(-real_of_num(2) * (f : (Cart[Real, N]) -> Real)((x : Cart[Real, N])) * pow(inv(real_of_num(1) + f(x) * f(x)), 2) * partial((j : Num), f, x) * partial((i : Num), f, x) + inv(real_of_num(1) + f(x) * f(x)) * partial2(j, i, f, x), (int : (Real, Real))) == ((j : Num) => (int : (Real, Real)) => interval_arith(-real_of_num(2) * f(x) * pow(inv(real_of_num(1) + f(x) * f(x)), 2) * partial(j, f, x) * partial(i, f, x) + inv(real_of_num(1) + f(x) * f(x)) * partial2(j, i, f, x), int))(j, int)"), t2207))
}

///|
let atn_second_lemma_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("atn_second_lemma'")

///|
/// `M_taylor_arith.atn_second_lemma'`
pub fn atn_second_lemma_p() -> @kernel.Thm {
  atn_second_lemma_p_c.get()
}

///|
/// atn_second_lemma''
fn step_73() -> Unit raise {
  let t2213 = @simp.rewrite_tac(@list.List([]))
  let t2214 = (@term_syntax.parse_term("all_n(1, (list : List[(Real, Real)]), (j : Num) => (int : (Real, Real)) => interval_arith(-real_of_num(2) * (f : (Cart[Real, N]) -> Real)((x : Cart[Real, N])) * pow(inv(real_of_num(1) + f(x) * f(x)), 2) * partial(j, f, x) * partial((i : Num), f, x) + inv(real_of_num(1) + f(x) * f(x)) * partial2(j, i, f, x), int)) == ((i : Num) => (list : List[(Real, Real)]) => all_n(1, list, (j : Num) => (int : (Real, Real)) => interval_arith(-real_of_num(2) * f(x) * pow(inv(real_of_num(1) + f(x) * f(x)), 2) * partial(j, f, x) * partial(i, f, x) + inv(real_of_num(1) + f(x) * f(x)) * partial2(j, i, f, x), int)))(i, list)"), t2213)
  let t2210 = @simp.pure_rewrite_rule(@list.List([@float_theory.float_of_num(), @float_theory.min_exp_def()]))
  let t2208 = @simp.pure_rewrite_rule(@list.List([@more_float.float1_eq(), @more_float.float2_eq(), @more_float.num2_eq()]))
  atn_second_lemma_p_p_c.set((fn(x2211 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x2209 : @kernel.Thm) -> @kernel.Thm raise {
      t2208(@arith_nat.numerals_to_num(x2209))
    })(t2210(x2211))
  })((fn(x2212 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x2212.0, x2212.1)
  })(t2214)))
}

///|
let atn_second_lemma_p_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("atn_second_lemma''")

///|
/// `M_taylor_arith.atn_second_lemma''`
pub fn atn_second_lemma_p_p() -> @kernel.Thm {
  atn_second_lemma_p_p_c.get()
}

///|
/// `eval_m_taylor_atn`
pub fn eval_m_taylor_atn(x2215 : Int64, x2216 : Int64, x2217 : Int64, x2218 : @kernel.Thm) -> @kernel.Thm raise {
  let n = x2215
  let p_lin = x2216
  let p_second = x2217
  let taylor1_th = x2218
  let (domain_th, diff2_f1_th, lin1_th, second1_th) = @m_taylor.dest_m_taylor_thms(n)(taylor1_th)
  let f1_tm = @kernel.rand((fn(x2219 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x2219)
  })(diff2_f1_th))
  let (domain_tm, y_tm, w_tm) = @m_taylor.dest_m_cell_domain(@kernel.concl(domain_th))
  let ty = @kernel.type_of(y_tm)
  let x_var = @kernel.mk_var("x", ty)
  let y_var = @kernel.mk_var("y", ty)
  let w_var = @kernel.mk_var("w", ty)
  let f_var = @kernel.mk_var("f", @kernel.type_of(f1_tm))
  let domain_var = @kernel.mk_var("domain", @kernel.type_of(domain_tm))
  let undisch : (@kernel.Thm) -> @kernel.Thm raise = fn(x2221 : @kernel.Thm) -> @kernel.Thm raise {
    @bool.undisch(((x2220 : @kernel.Thm) => @bool.spec(x_var, x2220))(x2221))
  }
  let f1_bound0 = @m_taylor.eval_m_taylor_bound(n)(p_second)(taylor1_th)
  let f1_bound = undisch(f1_bound0)
  let (_, bounds1_th, df1_th) = m_lin_approx_components(n, lin1_th)
  let bounds_th = @atn_eval.float_interval_atn(p_lin, bounds1_th)
  let bounds_tm = @kernel.rand((fn(x2222 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x2222)
  })(bounds_th))
  let t2224 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let u_lemma0 = ((x2223 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var), (y_tm, y_var)]), x2223))((fn(x2226 : @kernel.Thm) -> @kernel.Thm raise {
    ((x2225 : @kernel.Thm) => @kernel.inst_type(t2224, x2225))(x2226)
  })(atn_partial_lemma_p()))
  let t2231 = @arith_float.float_interval_mul(p_lin)
  let (inv, op_plus, op_star) = (@more_float.float_interval_inv(p_lin), fn(x2229 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
    fn(x2230 : @kernel.Thm) -> @kernel.Thm raise {
      ((x2227 : @kernel.Thm, x2228 : @kernel.Thm) => @arith_float.float_interval_add(p_lin, x2227, x2228))(x2229, x2230)
    }
  }, t2231)
  let t2232 = op_star(bounds1_th)(bounds1_th)
  let u_bounds = inv(op_plus(@more_float.one_interval())(t2232))
  let u_lin : (@kernel.Thm) -> @kernel.Thm raise = fn(x2233 : @kernel.Thm) -> @kernel.Thm raise {
    let th1 = x2233
    let op_star_1 : (@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = @arith_float.float_interval_mul(p_lin)
    let u_th = op_star_1(u_bounds)(th1)
    let int_tm = @kernel.rand(@kernel.concl(u_th))
    let t2236 = @kernel.concl(th1)
    let i_tm = (fn(x2235 : @kernel.Term) -> @kernel.Term raise {
      (fn(x2234 : @kernel.Term) -> @kernel.Term raise {
        @kernel.rand(@kernel.rator(x2234))
      })(@kernel.rator(x2235))
    })(@equal.lhand(t2236))
    let th0 = @kernel.inst_rule(@list.List([(i_tm, @misc_vars.i_var_num()), (int_tm, @misc_vars.int_var())]), u_lemma0)
    @kernel.eq_mp(th0, u_th)
  }
  let df_th = eval_all_n(df1_th, true, u_lin)
  let d_bounds_list = (fn(x2237 : @kernel.Term) -> @kernel.Term raise {
    @kernel.rand(@kernel.rator(x2237))
  })((fn(x2238 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x2238)
  })(df_th))
  let dd1 = second_bounded_components(n, second1_th)
  let t2240 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let u_second_lemma0 = ((x2239 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var)]), x2239))((fn(x2242 : @kernel.Thm) -> @kernel.Thm raise {
    ((x2241 : @kernel.Thm) => @kernel.inst_type(t2240, x2241))(x2242)
  })(atn_second_lemma_p()))
  let t2244 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let u_second_lemma1 = ((x2243 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var)]), x2243))((fn(x2246 : @kernel.Thm) -> @kernel.Thm raise {
    ((x2245 : @kernel.Thm) => @kernel.inst_type(t2244, x2245))(x2246)
  })(atn_second_lemma_p_p()))
  let d1_bounds = @lib.map(fn(x2247 : Int64) -> @kernel.Thm raise {
    let i = x2247
    let th0_1 = @m_taylor.eval_m_taylor_partial_bound(n)(p_second)(i)(taylor1_th)
    undisch(th0_1)
  }, @lib.range(1L, n))
  let t2253 = @arith_float.float_interval_mul(p_second)
  let (neg, inv_1, op_plus_1, op_star_2, pow2) = (@arith_float.float_interval_neg_v1, @more_float.float_interval_inv(p_second), fn(x2250 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
    fn(x2251 : @kernel.Thm) -> @kernel.Thm raise {
      ((x2248 : @kernel.Thm, x2249 : @kernel.Thm) => @arith_float.float_interval_add(p_second, x2248, x2249))(x2250, x2251)
    }
  }, t2253, (x2252 : @kernel.Thm) => @float_pow.float_interval_pow(p_second, 2L, x2252))
  let t2254 = op_star_2(f1_bound)(f1_bound)
  let inv_one_ff = inv_1(op_plus_1(@more_float.one_interval())(t2254))
  let t2255 = pow2(inv_one_ff)
  let (d1_th0, d2_th0) = (inv_one_ff, op_star_2(op_star_2(@more_float.neg_two_interval())(f1_bound))(t2255))
  let u_second2 : (@kernel.Thm) -> @kernel.Thm raise = fn(x2256 : @kernel.Thm) -> @kernel.Thm raise {
    let th1_1 = x2256
    let i_tm_1 = (fn(x2257 : @kernel.Term) -> @kernel.Term raise {
      @kernel.rand(@kernel.rator(x2257))
    })((fn(x2258 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x2258)
    })(th1_1))
    let i_int = @num.int64_of_num(@arith_nat.raw_dest_hash(i_tm_1))
    let di1 = @lib.list_nth(d1_bounds, @lib.int64_to_int((i_int - 1L)))
    let th1_2 = @misc_functions.my_beta_rule(th1_1)
    let lemma = @kernel.inst_rule(@list.List([(i_tm_1, @misc_vars.i_var_num())]), u_second_lemma0)
    let u_second : (@kernel.Thm) -> @kernel.Thm raise = fn(x2259 : @kernel.Thm) -> @kernel.Thm raise {
      let th1_3 = x2259
      let t2263 = @kernel.concl(th1_3)
      let j_tm = (fn(x2262 : @kernel.Term) -> @kernel.Term raise {
        (fn(x2261 : @kernel.Term) -> @kernel.Term raise {
          (fn(x2260 : @kernel.Term) -> @kernel.Term raise {
            @kernel.rand(@kernel.rator(x2260))
          })(@kernel.rator(x2261))
        })(@kernel.rator(x2262))
      })(@equal.lhand(t2263))
      let j_int = @num.int64_of_num(@arith_nat.raw_dest_hash(j_tm))
      let dj1 = @lib.list_nth(d1_bounds, @lib.int64_to_int((j_int - 1L)))
      let (op_star_3, op_plus_2) = (@arith_float.float_interval_mul(p_second), fn(x2266 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
        fn(x2267 : @kernel.Thm) -> @kernel.Thm raise {
          ((x2264 : @kernel.Thm, x2265 : @kernel.Thm) => @arith_float.float_interval_add(p_second, x2264, x2265))(x2266, x2267)
        }
      })
      let t2268 = op_star_3(d1_th0)(th1_3)
      let u_th_1 = op_plus_2(op_star_3(op_star_3(d2_th0)(dj1))(di1))(t2268)
      let int_tm_1 = @kernel.rand(@kernel.concl(u_th_1))
      let th0_2 = @kernel.inst_rule(@list.List([(j_tm, @misc_vars.j_var_num()), (int_tm_1, @misc_vars.int_var())]), lemma)
      @kernel.eq_mp(th0_2, u_th_1)
    }
    let u_th_2 = eval_all_n(th1_2, true, u_second)
    let list_tm = (fn(x2269 : @kernel.Term) -> @kernel.Term raise {
      @kernel.rand(@kernel.rator(x2269))
    })((fn(x2270 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x2270)
    })(u_th_2))
    let lemma1 = @kernel.inst_rule(@list.List([(i_tm_1, @misc_vars.i_var_num()), (list_tm, @misc_vars.list_var_real_pair())]), u_second_lemma1)
    @kernel.eq_mp(lemma1, u_th_2)
  }
  let dd_th0 = eval_all_n(dd1, false, u_second2)
  let dd_list = (fn(x2271 : @kernel.Term) -> @kernel.Term raise {
    @kernel.rand(@kernel.rator(x2271))
  })((fn(x2272 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x2272)
  })(dd_th0))
  let dd_th = @bool.gen(x_var, @bool.disch_all(dd_th0))
  let t2284 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let th = (fn(x2283 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x2281 : @kernel.Thm) -> @kernel.Thm raise {
      (fn(x2279 : @kernel.Thm) -> @kernel.Thm raise {
        (fn(x2277 : @kernel.Thm) -> @kernel.Thm raise {
          (fn(x2275 : @kernel.Thm) -> @kernel.Thm raise {
            ((x2273 : @kernel.Thm) => @misc_functions.my_prove_hyp(dd_th, x2273))(((x2274 : @kernel.Thm) => @misc_functions.my_prove_hyp(diff2_f1_th, x2274))(x2275))
          })(((x2276 : @kernel.Thm) => @misc_functions.my_prove_hyp(bounds_th, x2276))(x2277))
        })(((x2278 : @kernel.Thm) => @misc_functions.my_prove_hyp(df_th, x2278))(x2279))
      })(((x2280 : @kernel.Thm) => @misc_functions.my_prove_hyp(domain_th, x2280))(x2281))
    })(((x2282 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var), (domain_tm, domain_var), (y_tm, y_var), (w_tm, w_var), (bounds_tm, @misc_vars.bounds_var()), (d_bounds_list, @misc_vars.d_bounds_list_var()), (dd_list, @misc_vars.dd_bounds_list_var())]), x2282))(x2283))
  })((fn(x2286 : @kernel.Thm) -> @kernel.Thm raise {
    ((x2285 : @kernel.Thm) => @kernel.inst_type(t2284, x2285))(x2286)
  })(mk_m_taylor_atn_p()))
  let eq_th = unary_beta_gen_eq(f1_tm, x_var, atn_tm())
  m_taylor_interval_norm(th, eq_th)
}

///|
/// cos_partial_lemma'
fn step_74() -> Unit raise {
  let t2287 = @simp.rewrite_tac(@list.List([]))
  cos_partial_lemma_p_c.set(@tactics.prove(@term_syntax.parse_term("interval_arith(-sin((f : (Cart[Real, N]) -> Real)((y : Cart[Real, N]))) * partial((i : Num), f, y), (int : (Real, Real))) == ((i : Num) => (int : (Real, Real)) => interval_arith(-sin(f(y)) * partial(i, f, y), int))(i, int)"), t2287))
}

///|
let cos_partial_lemma_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("cos_partial_lemma'")

///|
/// `M_taylor_arith.cos_partial_lemma'`
pub fn cos_partial_lemma_p() -> @kernel.Thm {
  cos_partial_lemma_p_c.get()
}

///|
/// cos_second_lemma'
fn step_75() -> Unit raise {
  let t2288 = @simp.rewrite_tac(@list.List([]))
  cos_second_lemma_p_c.set(@tactics.prove(@term_syntax.parse_term("interval_arith(-(cos((f : (Cart[Real, N]) -> Real)((x : Cart[Real, N]))) * partial((j : Num), f, x) * partial((i : Num), f, x) + sin(f(x)) * partial2(j, i, f, x)), (int : (Real, Real))) == ((j : Num) => (int : (Real, Real)) => interval_arith(-(cos(f(x)) * partial(j, f, x) * partial(i, f, x) + sin(f(x)) * partial2(j, i, f, x)), int))(j, int)"), t2288))
}

///|
let cos_second_lemma_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("cos_second_lemma'")

///|
/// `M_taylor_arith.cos_second_lemma'`
pub fn cos_second_lemma_p() -> @kernel.Thm {
  cos_second_lemma_p_c.get()
}

///|
/// cos_second_lemma''
fn step_76() -> Unit raise {
  let t2294 = @simp.rewrite_tac(@list.List([]))
  let t2295 = (@term_syntax.parse_term("all_n(1, (list : List[(Real, Real)]), (j : Num) => (int : (Real, Real)) => interval_arith(-(cos((f : (Cart[Real, N]) -> Real)((x : Cart[Real, N]))) * partial(j, f, x) * partial((i : Num), f, x) + sin(f(x)) * partial2(j, i, f, x)), int)) == ((i : Num) => (list : List[(Real, Real)]) => all_n(1, list, (j : Num) => (int : (Real, Real)) => interval_arith(-(cos(f(x)) * partial(j, f, x) * partial(i, f, x) + sin(f(x)) * partial2(j, i, f, x)), int)))(i, list)"), t2294)
  let t2291 = @simp.pure_rewrite_rule(@list.List([@float_theory.float_of_num(), @float_theory.min_exp_def()]))
  let t2289 = @simp.pure_rewrite_rule(@list.List([@more_float.float1_eq(), @more_float.float2_eq(), @more_float.num2_eq()]))
  cos_second_lemma_p_p_c.set((fn(x2292 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x2290 : @kernel.Thm) -> @kernel.Thm raise {
      t2289(@arith_nat.numerals_to_num(x2290))
    })(t2291(x2292))
  })((fn(x2293 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x2293.0, x2293.1)
  })(t2295)))
}

///|
let cos_second_lemma_p_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("cos_second_lemma''")

///|
/// `M_taylor_arith.cos_second_lemma''`
pub fn cos_second_lemma_p_p() -> @kernel.Thm {
  cos_second_lemma_p_p_c.get()
}

///|
/// `eval_m_taylor_cos`
pub fn eval_m_taylor_cos(x2296 : Int64, x2297 : Int64, x2298 : Int64, x2299 : @kernel.Thm) -> @kernel.Thm raise {
  let n = x2296
  let p_lin = x2297
  let p_second = x2298
  let taylor1_th = x2299
  let (domain_th, diff2_f1_th, lin1_th, second1_th) = @m_taylor.dest_m_taylor_thms(n)(taylor1_th)
  let f1_tm = @kernel.rand((fn(x2300 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x2300)
  })(diff2_f1_th))
  let (domain_tm, y_tm, w_tm) = @m_taylor.dest_m_cell_domain(@kernel.concl(domain_th))
  let ty = @kernel.type_of(y_tm)
  let x_var = @kernel.mk_var("x", ty)
  let y_var = @kernel.mk_var("y", ty)
  let w_var = @kernel.mk_var("w", ty)
  let f_var = @kernel.mk_var("f", @kernel.type_of(f1_tm))
  let domain_var = @kernel.mk_var("domain", @kernel.type_of(domain_tm))
  let undisch : (@kernel.Thm) -> @kernel.Thm raise = fn(x2302 : @kernel.Thm) -> @kernel.Thm raise {
    @bool.undisch(((x2301 : @kernel.Thm) => @bool.spec(x_var, x2301))(x2302))
  }
  let f1_bound0 = @m_taylor.eval_m_taylor_bound(n)(p_second)(taylor1_th)
  let f1_bound = undisch(f1_bound0)
  let (_, bounds1_th, df1_th) = m_lin_approx_components(n, lin1_th)
  let bounds_th = @cos_eval.float_interval_cos(p_lin, bounds1_th)
  let bounds_tm = @kernel.rand((fn(x2303 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x2303)
  })(bounds_th))
  let t2305 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let u_lemma0 = ((x2304 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var), (y_tm, y_var)]), x2304))((fn(x2307 : @kernel.Thm) -> @kernel.Thm raise {
    ((x2306 : @kernel.Thm) => @kernel.inst_type(t2305, x2306))(x2307)
  })(cos_partial_lemma_p()))
  let (sin, neg) = ((x2308 : @kernel.Thm) => @sin_eval.float_interval_sin(p_lin, x2308), @arith_float.float_interval_neg_v1)
  let u_bounds = neg(sin(bounds1_th))
  let u_lin : (@kernel.Thm) -> @kernel.Thm raise = fn(x2309 : @kernel.Thm) -> @kernel.Thm raise {
    let th1 = x2309
    let op_star : (@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = @arith_float.float_interval_mul(p_lin)
    let u_th = op_star(u_bounds)(th1)
    let int_tm = @kernel.rand(@kernel.concl(u_th))
    let t2312 = @kernel.concl(th1)
    let i_tm = (fn(x2311 : @kernel.Term) -> @kernel.Term raise {
      (fn(x2310 : @kernel.Term) -> @kernel.Term raise {
        @kernel.rand(@kernel.rator(x2310))
      })(@kernel.rator(x2311))
    })(@equal.lhand(t2312))
    let th0 = @kernel.inst_rule(@list.List([(i_tm, @misc_vars.i_var_num()), (int_tm, @misc_vars.int_var())]), u_lemma0)
    @kernel.eq_mp(th0, u_th)
  }
  let df_th = eval_all_n(df1_th, true, u_lin)
  let d_bounds_list = (fn(x2313 : @kernel.Term) -> @kernel.Term raise {
    @kernel.rand(@kernel.rator(x2313))
  })((fn(x2314 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x2314)
  })(df_th))
  let dd1 = second_bounded_components(n, second1_th)
  let t2316 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let u_second_lemma0 = ((x2315 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var)]), x2315))((fn(x2318 : @kernel.Thm) -> @kernel.Thm raise {
    ((x2317 : @kernel.Thm) => @kernel.inst_type(t2316, x2317))(x2318)
  })(cos_second_lemma_p()))
  let t2320 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let u_second_lemma1 = ((x2319 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var)]), x2319))((fn(x2322 : @kernel.Thm) -> @kernel.Thm raise {
    ((x2321 : @kernel.Thm) => @kernel.inst_type(t2320, x2321))(x2322)
  })(cos_second_lemma_p_p()))
  let d1_bounds = @lib.map(fn(x2323 : Int64) -> @kernel.Thm raise {
    let i = x2323
    let th0_1 = @m_taylor.eval_m_taylor_partial_bound(n)(p_second)(i)(taylor1_th)
    undisch(th0_1)
  }, @lib.range(1L, n))
  let (cos, sin_1) = ((x2324 : @kernel.Thm) => @cos_eval.float_interval_cos(p_second, x2324), (x2325 : @kernel.Thm) => @sin_eval.float_interval_sin(p_second, x2325))
  let t2326 = cos(f1_bound)
  let (d1_th0, d2_th0) = (sin_1(f1_bound), t2326)
  let u_second2 : (@kernel.Thm) -> @kernel.Thm raise = fn(x2327 : @kernel.Thm) -> @kernel.Thm raise {
    let th1_1 = x2327
    let i_tm_1 = (fn(x2328 : @kernel.Term) -> @kernel.Term raise {
      @kernel.rand(@kernel.rator(x2328))
    })((fn(x2329 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x2329)
    })(th1_1))
    let i_int = @num.int64_of_num(@arith_nat.raw_dest_hash(i_tm_1))
    let di1 = @lib.list_nth(d1_bounds, @lib.int64_to_int((i_int - 1L)))
    let th1_2 = @misc_functions.my_beta_rule(th1_1)
    let lemma = @kernel.inst_rule(@list.List([(i_tm_1, @misc_vars.i_var_num())]), u_second_lemma0)
    let u_second : (@kernel.Thm) -> @kernel.Thm raise = fn(x2330 : @kernel.Thm) -> @kernel.Thm raise {
      let th1_3 = x2330
      let t2334 = @kernel.concl(th1_3)
      let j_tm = (fn(x2333 : @kernel.Term) -> @kernel.Term raise {
        (fn(x2332 : @kernel.Term) -> @kernel.Term raise {
          (fn(x2331 : @kernel.Term) -> @kernel.Term raise {
            @kernel.rand(@kernel.rator(x2331))
          })(@kernel.rator(x2332))
        })(@kernel.rator(x2333))
      })(@equal.lhand(t2334))
      let j_int = @num.int64_of_num(@arith_nat.raw_dest_hash(j_tm))
      let dj1 = @lib.list_nth(d1_bounds, @lib.int64_to_int((j_int - 1L)))
      let (op_star_1, op_plus) = (@arith_float.float_interval_mul(p_second), fn(x2337 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
        fn(x2338 : @kernel.Thm) -> @kernel.Thm raise {
          ((x2335 : @kernel.Thm, x2336 : @kernel.Thm) => @arith_float.float_interval_add(p_second, x2335, x2336))(x2337, x2338)
        }
      })
      let neg_1 : (@kernel.Thm) -> @kernel.Thm raise = @arith_float.float_interval_neg_v1
      let t2339 = op_star_1(d1_th0)(th1_3)
      let u_th_1 = neg_1(op_plus(op_star_1(op_star_1(d2_th0)(dj1))(di1))(t2339))
      let int_tm_1 = @kernel.rand(@kernel.concl(u_th_1))
      let th0_2 = @kernel.inst_rule(@list.List([(j_tm, @misc_vars.j_var_num()), (int_tm_1, @misc_vars.int_var())]), lemma)
      @kernel.eq_mp(th0_2, u_th_1)
    }
    let u_th_2 = eval_all_n(th1_2, true, u_second)
    let list_tm = (fn(x2340 : @kernel.Term) -> @kernel.Term raise {
      @kernel.rand(@kernel.rator(x2340))
    })((fn(x2341 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x2341)
    })(u_th_2))
    let lemma1 = @kernel.inst_rule(@list.List([(i_tm_1, @misc_vars.i_var_num()), (list_tm, @misc_vars.list_var_real_pair())]), u_second_lemma1)
    @kernel.eq_mp(lemma1, u_th_2)
  }
  let dd_th0 = eval_all_n(dd1, false, u_second2)
  let dd_list = (fn(x2342 : @kernel.Term) -> @kernel.Term raise {
    @kernel.rand(@kernel.rator(x2342))
  })((fn(x2343 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x2343)
  })(dd_th0))
  let dd_th = @bool.gen(x_var, @bool.disch_all(dd_th0))
  let t2355 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let th = (fn(x2354 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x2352 : @kernel.Thm) -> @kernel.Thm raise {
      (fn(x2350 : @kernel.Thm) -> @kernel.Thm raise {
        (fn(x2348 : @kernel.Thm) -> @kernel.Thm raise {
          (fn(x2346 : @kernel.Thm) -> @kernel.Thm raise {
            ((x2344 : @kernel.Thm) => @misc_functions.my_prove_hyp(dd_th, x2344))(((x2345 : @kernel.Thm) => @misc_functions.my_prove_hyp(diff2_f1_th, x2345))(x2346))
          })(((x2347 : @kernel.Thm) => @misc_functions.my_prove_hyp(bounds_th, x2347))(x2348))
        })(((x2349 : @kernel.Thm) => @misc_functions.my_prove_hyp(df_th, x2349))(x2350))
      })(((x2351 : @kernel.Thm) => @misc_functions.my_prove_hyp(domain_th, x2351))(x2352))
    })(((x2353 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var), (domain_tm, domain_var), (y_tm, y_var), (w_tm, w_var), (bounds_tm, @misc_vars.bounds_var()), (d_bounds_list, @misc_vars.d_bounds_list_var()), (dd_list, @misc_vars.dd_bounds_list_var())]), x2353))(x2354))
  })((fn(x2357 : @kernel.Thm) -> @kernel.Thm raise {
    ((x2356 : @kernel.Thm) => @kernel.inst_type(t2355, x2356))(x2357)
  })(mk_m_taylor_cos_p()))
  let eq_th = unary_beta_gen_eq(f1_tm, x_var, cos_tm())
  m_taylor_interval_norm(th, eq_th)
}

///|
/// sin_partial_lemma'
fn step_77() -> Unit raise {
  let t2358 = @simp.rewrite_tac(@list.List([]))
  sin_partial_lemma_p_c.set(@tactics.prove(@term_syntax.parse_term("interval_arith(cos((f : (Cart[Real, N]) -> Real)((y : Cart[Real, N]))) * partial((i : Num), f, y), (int : (Real, Real))) == ((i : Num) => (int : (Real, Real)) => interval_arith(cos(f(y)) * partial(i, f, y), int))(i, int)"), t2358))
}

///|
let sin_partial_lemma_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("sin_partial_lemma'")

///|
/// `M_taylor_arith.sin_partial_lemma'`
pub fn sin_partial_lemma_p() -> @kernel.Thm {
  sin_partial_lemma_p_c.get()
}

///|
/// sin_second_lemma'
fn step_78() -> Unit raise {
  let t2359 = @simp.rewrite_tac(@list.List([]))
  sin_second_lemma_p_c.set(@tactics.prove(@term_syntax.parse_term("interval_arith(-sin((f : (Cart[Real, N]) -> Real)((x : Cart[Real, N]))) * partial((j : Num), f, x) * partial((i : Num), f, x) + cos(f(x)) * partial2(j, i, f, x), (int : (Real, Real))) == ((j : Num) => (int : (Real, Real)) => interval_arith(-sin(f(x)) * partial(j, f, x) * partial(i, f, x) + cos(f(x)) * partial2(j, i, f, x), int))(j, int)"), t2359))
}

///|
let sin_second_lemma_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("sin_second_lemma'")

///|
/// `M_taylor_arith.sin_second_lemma'`
pub fn sin_second_lemma_p() -> @kernel.Thm {
  sin_second_lemma_p_c.get()
}

///|
/// sin_second_lemma''
fn step_79() -> Unit raise {
  let t2365 = @simp.rewrite_tac(@list.List([]))
  let t2366 = (@term_syntax.parse_term("all_n(1, (list : List[(Real, Real)]), (j : Num) => (int : (Real, Real)) => interval_arith(-sin((f : (Cart[Real, N]) -> Real)((x : Cart[Real, N]))) * partial(j, f, x) * partial((i : Num), f, x) + cos(f(x)) * partial2(j, i, f, x), int)) == ((i : Num) => (list : List[(Real, Real)]) => all_n(1, list, (j : Num) => (int : (Real, Real)) => interval_arith(-sin(f(x)) * partial(j, f, x) * partial(i, f, x) + cos(f(x)) * partial2(j, i, f, x), int)))(i, list)"), t2365)
  let t2362 = @simp.pure_rewrite_rule(@list.List([@float_theory.float_of_num(), @float_theory.min_exp_def()]))
  let t2360 = @simp.pure_rewrite_rule(@list.List([@more_float.float1_eq(), @more_float.float2_eq(), @more_float.num2_eq()]))
  sin_second_lemma_p_p_c.set((fn(x2363 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x2361 : @kernel.Thm) -> @kernel.Thm raise {
      t2360(@arith_nat.numerals_to_num(x2361))
    })(t2362(x2363))
  })((fn(x2364 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x2364.0, x2364.1)
  })(t2366)))
}

///|
let sin_second_lemma_p_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("sin_second_lemma''")

///|
/// `M_taylor_arith.sin_second_lemma''`
pub fn sin_second_lemma_p_p() -> @kernel.Thm {
  sin_second_lemma_p_p_c.get()
}

///|
/// `eval_m_taylor_sin`
pub fn eval_m_taylor_sin(x2367 : Int64, x2368 : Int64, x2369 : Int64, x2370 : @kernel.Thm) -> @kernel.Thm raise {
  let n = x2367
  let p_lin = x2368
  let p_second = x2369
  let taylor1_th = x2370
  let (domain_th, diff2_f1_th, lin1_th, second1_th) = @m_taylor.dest_m_taylor_thms(n)(taylor1_th)
  let f1_tm = @kernel.rand((fn(x2371 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x2371)
  })(diff2_f1_th))
  let (domain_tm, y_tm, w_tm) = @m_taylor.dest_m_cell_domain(@kernel.concl(domain_th))
  let ty = @kernel.type_of(y_tm)
  let x_var = @kernel.mk_var("x", ty)
  let y_var = @kernel.mk_var("y", ty)
  let w_var = @kernel.mk_var("w", ty)
  let f_var = @kernel.mk_var("f", @kernel.type_of(f1_tm))
  let domain_var = @kernel.mk_var("domain", @kernel.type_of(domain_tm))
  let undisch : (@kernel.Thm) -> @kernel.Thm raise = fn(x2373 : @kernel.Thm) -> @kernel.Thm raise {
    @bool.undisch(((x2372 : @kernel.Thm) => @bool.spec(x_var, x2372))(x2373))
  }
  let f1_bound0 = @m_taylor.eval_m_taylor_bound(n)(p_second)(taylor1_th)
  let f1_bound = undisch(f1_bound0)
  let (_, bounds1_th, df1_th) = m_lin_approx_components(n, lin1_th)
  let bounds_th = @sin_eval.float_interval_sin(p_lin, bounds1_th)
  let bounds_tm = @kernel.rand((fn(x2374 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x2374)
  })(bounds_th))
  let t2376 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let u_lemma0 = ((x2375 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var), (y_tm, y_var)]), x2375))((fn(x2378 : @kernel.Thm) -> @kernel.Thm raise {
    ((x2377 : @kernel.Thm) => @kernel.inst_type(t2376, x2377))(x2378)
  })(sin_partial_lemma_p()))
  let cos : (@kernel.Thm) -> @kernel.Thm raise = (x2379 : @kernel.Thm) => @cos_eval.float_interval_cos(p_lin, x2379)
  let u_bounds = cos(bounds1_th)
  let u_lin : (@kernel.Thm) -> @kernel.Thm raise = fn(x2380 : @kernel.Thm) -> @kernel.Thm raise {
    let th1 = x2380
    let op_star : (@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = @arith_float.float_interval_mul(p_lin)
    let u_th = op_star(u_bounds)(th1)
    let int_tm = @kernel.rand(@kernel.concl(u_th))
    let t2383 = @kernel.concl(th1)
    let i_tm = (fn(x2382 : @kernel.Term) -> @kernel.Term raise {
      (fn(x2381 : @kernel.Term) -> @kernel.Term raise {
        @kernel.rand(@kernel.rator(x2381))
      })(@kernel.rator(x2382))
    })(@equal.lhand(t2383))
    let th0 = @kernel.inst_rule(@list.List([(i_tm, @misc_vars.i_var_num()), (int_tm, @misc_vars.int_var())]), u_lemma0)
    @kernel.eq_mp(th0, u_th)
  }
  let df_th = eval_all_n(df1_th, true, u_lin)
  let d_bounds_list = (fn(x2384 : @kernel.Term) -> @kernel.Term raise {
    @kernel.rand(@kernel.rator(x2384))
  })((fn(x2385 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x2385)
  })(df_th))
  let dd1 = second_bounded_components(n, second1_th)
  let t2387 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let u_second_lemma0 = ((x2386 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var)]), x2386))((fn(x2389 : @kernel.Thm) -> @kernel.Thm raise {
    ((x2388 : @kernel.Thm) => @kernel.inst_type(t2387, x2388))(x2389)
  })(sin_second_lemma_p()))
  let t2391 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let u_second_lemma1 = ((x2390 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var)]), x2390))((fn(x2393 : @kernel.Thm) -> @kernel.Thm raise {
    ((x2392 : @kernel.Thm) => @kernel.inst_type(t2391, x2392))(x2393)
  })(sin_second_lemma_p_p()))
  let d1_bounds = @lib.map(fn(x2394 : Int64) -> @kernel.Thm raise {
    let i = x2394
    let th0_1 = @m_taylor.eval_m_taylor_partial_bound(n)(p_second)(i)(taylor1_th)
    undisch(th0_1)
  }, @lib.range(1L, n))
  let (cos_1, sin) = ((x2395 : @kernel.Thm) => @cos_eval.float_interval_cos(p_second, x2395), (x2396 : @kernel.Thm) => @sin_eval.float_interval_sin(p_second, x2396))
  let neg : (@kernel.Thm) -> @kernel.Thm raise = @arith_float.float_interval_neg_v1
  let t2397 = neg(sin(f1_bound))
  let (d1_th0, d2_th0) = (cos_1(f1_bound), t2397)
  let u_second2 : (@kernel.Thm) -> @kernel.Thm raise = fn(x2398 : @kernel.Thm) -> @kernel.Thm raise {
    let th1_1 = x2398
    let i_tm_1 = (fn(x2399 : @kernel.Term) -> @kernel.Term raise {
      @kernel.rand(@kernel.rator(x2399))
    })((fn(x2400 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x2400)
    })(th1_1))
    let i_int = @num.int64_of_num(@arith_nat.raw_dest_hash(i_tm_1))
    let di1 = @lib.list_nth(d1_bounds, @lib.int64_to_int((i_int - 1L)))
    let th1_2 = @misc_functions.my_beta_rule(th1_1)
    let lemma = @kernel.inst_rule(@list.List([(i_tm_1, @misc_vars.i_var_num())]), u_second_lemma0)
    let u_second : (@kernel.Thm) -> @kernel.Thm raise = fn(x2401 : @kernel.Thm) -> @kernel.Thm raise {
      let th1_3 = x2401
      let t2405 = @kernel.concl(th1_3)
      let j_tm = (fn(x2404 : @kernel.Term) -> @kernel.Term raise {
        (fn(x2403 : @kernel.Term) -> @kernel.Term raise {
          (fn(x2402 : @kernel.Term) -> @kernel.Term raise {
            @kernel.rand(@kernel.rator(x2402))
          })(@kernel.rator(x2403))
        })(@kernel.rator(x2404))
      })(@equal.lhand(t2405))
      let j_int = @num.int64_of_num(@arith_nat.raw_dest_hash(j_tm))
      let dj1 = @lib.list_nth(d1_bounds, @lib.int64_to_int((j_int - 1L)))
      let (op_star_1, op_plus) = (@arith_float.float_interval_mul(p_second), fn(x2408 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
        fn(x2409 : @kernel.Thm) -> @kernel.Thm raise {
          ((x2406 : @kernel.Thm, x2407 : @kernel.Thm) => @arith_float.float_interval_add(p_second, x2406, x2407))(x2408, x2409)
        }
      })
      let t2410 = op_star_1(d1_th0)(th1_3)
      let u_th_1 = op_plus(op_star_1(op_star_1(d2_th0)(dj1))(di1))(t2410)
      let int_tm_1 = @kernel.rand(@kernel.concl(u_th_1))
      let th0_2 = @kernel.inst_rule(@list.List([(j_tm, @misc_vars.j_var_num()), (int_tm_1, @misc_vars.int_var())]), lemma)
      @kernel.eq_mp(th0_2, u_th_1)
    }
    let u_th_2 = eval_all_n(th1_2, true, u_second)
    let list_tm = (fn(x2411 : @kernel.Term) -> @kernel.Term raise {
      @kernel.rand(@kernel.rator(x2411))
    })((fn(x2412 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x2412)
    })(u_th_2))
    let lemma1 = @kernel.inst_rule(@list.List([(i_tm_1, @misc_vars.i_var_num()), (list_tm, @misc_vars.list_var_real_pair())]), u_second_lemma1)
    @kernel.eq_mp(lemma1, u_th_2)
  }
  let dd_th0 = eval_all_n(dd1, false, u_second2)
  let dd_list = (fn(x2413 : @kernel.Term) -> @kernel.Term raise {
    @kernel.rand(@kernel.rator(x2413))
  })((fn(x2414 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x2414)
  })(dd_th0))
  let dd_th = @bool.gen(x_var, @bool.disch_all(dd_th0))
  let t2426 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let th = (fn(x2425 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x2423 : @kernel.Thm) -> @kernel.Thm raise {
      (fn(x2421 : @kernel.Thm) -> @kernel.Thm raise {
        (fn(x2419 : @kernel.Thm) -> @kernel.Thm raise {
          (fn(x2417 : @kernel.Thm) -> @kernel.Thm raise {
            ((x2415 : @kernel.Thm) => @misc_functions.my_prove_hyp(dd_th, x2415))(((x2416 : @kernel.Thm) => @misc_functions.my_prove_hyp(diff2_f1_th, x2416))(x2417))
          })(((x2418 : @kernel.Thm) => @misc_functions.my_prove_hyp(bounds_th, x2418))(x2419))
        })(((x2420 : @kernel.Thm) => @misc_functions.my_prove_hyp(df_th, x2420))(x2421))
      })(((x2422 : @kernel.Thm) => @misc_functions.my_prove_hyp(domain_th, x2422))(x2423))
    })(((x2424 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var), (domain_tm, domain_var), (y_tm, y_var), (w_tm, w_var), (bounds_tm, @misc_vars.bounds_var()), (d_bounds_list, @misc_vars.d_bounds_list_var()), (dd_list, @misc_vars.dd_bounds_list_var())]), x2424))(x2425))
  })((fn(x2428 : @kernel.Thm) -> @kernel.Thm raise {
    ((x2427 : @kernel.Thm) => @kernel.inst_type(t2426, x2427))(x2428)
  })(mk_m_taylor_sin_p()))
  let eq_th = unary_beta_gen_eq(f1_tm, x_var, sin_tm())
  m_taylor_interval_norm(th, eq_th)
}

///|
/// asn_partial_lemma'
fn step_80() -> Unit raise {
  let t2429 = @simp.rewrite_tac(@list.List([]))
  asn_partial_lemma_p_c.set(@tactics.prove(@term_syntax.parse_term("interval_arith(inv(sqrt(real_of_num(1) - (f : (Cart[Real, N]) -> Real)((y : Cart[Real, N])) * f(y))) * partial((i : Num), f, y), (int : (Real, Real))) == ((i : Num) => (int : (Real, Real)) => interval_arith(inv(sqrt(real_of_num(1) - f(y) * f(y))) * partial(i, f, y), int))(i, int)"), t2429))
}

///|
let asn_partial_lemma_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("asn_partial_lemma'")

///|
/// `M_taylor_arith.asn_partial_lemma'`
pub fn asn_partial_lemma_p() -> @kernel.Thm {
  asn_partial_lemma_p_c.get()
}

///|
/// asn_second_lemma'
fn step_81() -> Unit raise {
  let t2430 = @simp.rewrite_tac(@list.List([]))
  asn_second_lemma_p_c.set(@tactics.prove(@term_syntax.parse_term("interval_arith((f : (Cart[Real, N]) -> Real)((x : Cart[Real, N])) / sqrt(pow(real_of_num(1) - f(x) * f(x), 3)) * partial((j : Num), f, x) * partial((i : Num), f, x) + inv(sqrt(real_of_num(1) - f(x) * f(x))) * partial2(j, i, f, x), (int : (Real, Real))) == ((j : Num) => (int : (Real, Real)) => interval_arith(f(x) / sqrt(pow(real_of_num(1) - f(x) * f(x), 3)) * partial(j, f, x) * partial(i, f, x) + inv(sqrt(real_of_num(1) - f(x) * f(x))) * partial2(j, i, f, x), int))(j, int)"), t2430))
}

///|
let asn_second_lemma_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("asn_second_lemma'")

///|
/// `M_taylor_arith.asn_second_lemma'`
pub fn asn_second_lemma_p() -> @kernel.Thm {
  asn_second_lemma_p_c.get()
}

///|
/// asn_second_lemma''
fn step_82() -> Unit raise {
  let t2436 = @simp.rewrite_tac(@list.List([]))
  let t2437 = (@term_syntax.parse_term("all_n(1, (list : List[(Real, Real)]), (j : Num) => (int : (Real, Real)) => interval_arith((f : (Cart[Real, N]) -> Real)((x : Cart[Real, N])) / sqrt(pow(real_of_num(1) - f(x) * f(x), 3)) * partial(j, f, x) * partial((i : Num), f, x) + inv(sqrt(real_of_num(1) - f(x) * f(x))) * partial2(j, i, f, x), int)) == ((i : Num) => (list : List[(Real, Real)]) => all_n(1, list, (j : Num) => (int : (Real, Real)) => interval_arith(f(x) / sqrt(pow(real_of_num(1) - f(x) * f(x), 3)) * partial(j, f, x) * partial(i, f, x) + inv(sqrt(real_of_num(1) - f(x) * f(x))) * partial2(j, i, f, x), int)))(i, list)"), t2436)
  let t2433 = @simp.pure_rewrite_rule(@list.List([@float_theory.float_of_num(), @float_theory.min_exp_def()]))
  let t2431 = @simp.pure_rewrite_rule(@list.List([@more_float.float1_eq(), @more_float.float2_eq(), @more_float.num3_eq(), @more_float.num2_eq()]))
  asn_second_lemma_p_p_c.set((fn(x2434 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x2432 : @kernel.Thm) -> @kernel.Thm raise {
      t2431(@arith_nat.numerals_to_num(x2432))
    })(t2433(x2434))
  })((fn(x2435 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x2435.0, x2435.1)
  })(t2437)))
}

///|
let asn_second_lemma_p_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("asn_second_lemma''")

///|
/// `M_taylor_arith.asn_second_lemma''`
pub fn asn_second_lemma_p_p() -> @kernel.Thm {
  asn_second_lemma_p_p_c.get()
}

///|
/// `eval_m_taylor_asn`
pub fn eval_m_taylor_asn(x2438 : Int64, x2439 : Int64, x2440 : Int64, x2441 : @kernel.Thm) -> @kernel.Thm raise {
  let n = x2438
  let p_lin = x2439
  let p_second = x2440
  let taylor1_th = x2441
  let (domain_th, diff2_f1_th, lin1_th, second1_th) = @m_taylor.dest_m_taylor_thms(n)(taylor1_th)
  let f1_tm = @kernel.rand((fn(x2442 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x2442)
  })(diff2_f1_th))
  let (domain_tm, y_tm, w_tm) = @m_taylor.dest_m_cell_domain(@kernel.concl(domain_th))
  let ty = @kernel.type_of(y_tm)
  let x_var = @kernel.mk_var("x", ty)
  let y_var = @kernel.mk_var("y", ty)
  let w_var = @kernel.mk_var("w", ty)
  let f_var = @kernel.mk_var("f", @kernel.type_of(f1_tm))
  let domain_var = @kernel.mk_var("domain", @kernel.type_of(domain_tm))
  let undisch : (@kernel.Thm) -> @kernel.Thm raise = fn(x2444 : @kernel.Thm) -> @kernel.Thm raise {
    @bool.undisch(((x2443 : @kernel.Thm) => @bool.spec(x_var, x2443))(x2444))
  }
  let f1_bound0 = @m_taylor.eval_m_taylor_bound(n)(p_second)(taylor1_th)
  let f1_bound = undisch(f1_bound0)
  let f_bounds_tm = @kernel.rand((fn(x2445 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x2445)
  })(f1_bound))
  let cond_th = @bool.eqt_elim(@more_float.check_interval_iabs(f_bounds_tm, @more_float.one_float()))
  let (_, bounds1_th, df1_th) = m_lin_approx_components(n, lin1_th)
  let bounds_th = @asn_acs_eval.float_interval_asn(p_lin, bounds1_th)
  let bounds_tm = @kernel.rand((fn(x2446 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x2446)
  })(bounds_th))
  let t2448 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let u_lemma0 = ((x2447 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var), (y_tm, y_var)]), x2447))((fn(x2450 : @kernel.Thm) -> @kernel.Thm raise {
    ((x2449 : @kernel.Thm) => @kernel.inst_type(t2448, x2449))(x2450)
  })(asn_partial_lemma_p()))
  let (inv, sqrt) = (@more_float.float_interval_inv(p_lin), (x2451 : @kernel.Thm) => @arith_float.float_interval_sqrt_v1(p_lin, x2451))
  let (op_star, op_minus) = (@arith_float.float_interval_mul(p_lin), fn(x2454 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
    fn(x2455 : @kernel.Thm) -> @kernel.Thm raise {
      ((x2452 : @kernel.Thm, x2453 : @kernel.Thm) => @arith_float.float_interval_sub(p_lin, x2452, x2453))(x2454, x2455)
    }
  })
  let t2456 = op_star(bounds1_th)(bounds1_th)
  let u_bounds = inv(sqrt(op_minus(@more_float.one_interval())(t2456)))
  let u_lin : (@kernel.Thm) -> @kernel.Thm raise = fn(x2457 : @kernel.Thm) -> @kernel.Thm raise {
    let th1 = x2457
    let op_star_1 : (@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = @arith_float.float_interval_mul(p_lin)
    let u_th = op_star_1(u_bounds)(th1)
    let int_tm = @kernel.rand(@kernel.concl(u_th))
    let t2460 = @kernel.concl(th1)
    let i_tm = (fn(x2459 : @kernel.Term) -> @kernel.Term raise {
      (fn(x2458 : @kernel.Term) -> @kernel.Term raise {
        @kernel.rand(@kernel.rator(x2458))
      })(@kernel.rator(x2459))
    })(@equal.lhand(t2460))
    let th0 = @kernel.inst_rule(@list.List([(i_tm, @misc_vars.i_var_num()), (int_tm, @misc_vars.int_var())]), u_lemma0)
    @kernel.eq_mp(th0, u_th)
  }
  let df_th = eval_all_n(df1_th, true, u_lin)
  let d_bounds_list = (fn(x2461 : @kernel.Term) -> @kernel.Term raise {
    @kernel.rand(@kernel.rator(x2461))
  })((fn(x2462 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x2462)
  })(df_th))
  let dd1 = second_bounded_components(n, second1_th)
  let t2464 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let u_second_lemma0 = ((x2463 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var)]), x2463))((fn(x2466 : @kernel.Thm) -> @kernel.Thm raise {
    ((x2465 : @kernel.Thm) => @kernel.inst_type(t2464, x2465))(x2466)
  })(asn_second_lemma_p()))
  let t2468 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let u_second_lemma1 = ((x2467 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var)]), x2467))((fn(x2470 : @kernel.Thm) -> @kernel.Thm raise {
    ((x2469 : @kernel.Thm) => @kernel.inst_type(t2468, x2469))(x2470)
  })(asn_second_lemma_p_p()))
  let d1_bounds = @lib.map(fn(x2471 : Int64) -> @kernel.Thm raise {
    let i = x2471
    let th0_1 = @m_taylor.eval_m_taylor_partial_bound(n)(p_second)(i)(taylor1_th)
    undisch(th0_1)
  }, @lib.range(1L, n))
  let (sqrt_1, inv_1) = ((x2472 : @kernel.Thm) => @arith_float.float_interval_sqrt_v1(p_second, x2472), @more_float.float_interval_inv(p_second))
  let (op_minus_1, op_star_2, op_slash) = (fn(x2475 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
    fn(x2476 : @kernel.Thm) -> @kernel.Thm raise {
      ((x2473 : @kernel.Thm, x2474 : @kernel.Thm) => @arith_float.float_interval_sub(p_second, x2473, x2474))(x2475, x2476)
    }
  }, @arith_float.float_interval_mul(p_second), fn(x2479 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
    fn(x2480 : @kernel.Thm) -> @kernel.Thm raise {
      ((x2477 : @kernel.Thm, x2478 : @kernel.Thm) => @arith_float.float_interval_div(p_second, x2477, x2478))(x2479, x2480)
    }
  })
  let pow3 : (@kernel.Thm) -> @kernel.Thm raise = (x2481 : @kernel.Thm) => @float_pow.float_interval_pow(p_second, 3L, x2481)
  let t2482 = op_star_2(f1_bound)(f1_bound)
  let ff_1 = op_minus_1(@more_float.one_interval())(t2482)
  let t2483 = sqrt_1(pow3(ff_1))
  let t2484 = op_slash(f1_bound)(t2483)
  let (d1_th0, d2_th0) = (inv_1(sqrt_1(ff_1)), t2484)
  let u_second2 : (@kernel.Thm) -> @kernel.Thm raise = fn(x2485 : @kernel.Thm) -> @kernel.Thm raise {
    let th1_1 = x2485
    let i_tm_1 = (fn(x2486 : @kernel.Term) -> @kernel.Term raise {
      @kernel.rand(@kernel.rator(x2486))
    })((fn(x2487 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x2487)
    })(th1_1))
    let i_int = @num.int64_of_num(@arith_nat.raw_dest_hash(i_tm_1))
    let di1 = @lib.list_nth(d1_bounds, @lib.int64_to_int((i_int - 1L)))
    let th1_2 = @misc_functions.my_beta_rule(th1_1)
    let lemma = @kernel.inst_rule(@list.List([(i_tm_1, @misc_vars.i_var_num())]), u_second_lemma0)
    let u_second : (@kernel.Thm) -> @kernel.Thm raise = fn(x2488 : @kernel.Thm) -> @kernel.Thm raise {
      let th1_3 = x2488
      let t2492 = @kernel.concl(th1_3)
      let j_tm = (fn(x2491 : @kernel.Term) -> @kernel.Term raise {
        (fn(x2490 : @kernel.Term) -> @kernel.Term raise {
          (fn(x2489 : @kernel.Term) -> @kernel.Term raise {
            @kernel.rand(@kernel.rator(x2489))
          })(@kernel.rator(x2490))
        })(@kernel.rator(x2491))
      })(@equal.lhand(t2492))
      let j_int = @num.int64_of_num(@arith_nat.raw_dest_hash(j_tm))
      let dj1 = @lib.list_nth(d1_bounds, @lib.int64_to_int((j_int - 1L)))
      let (op_star_3, op_plus) = (@arith_float.float_interval_mul(p_second), fn(x2495 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
        fn(x2496 : @kernel.Thm) -> @kernel.Thm raise {
          ((x2493 : @kernel.Thm, x2494 : @kernel.Thm) => @arith_float.float_interval_add(p_second, x2493, x2494))(x2495, x2496)
        }
      })
      let t2497 = op_star_3(d1_th0)(th1_3)
      let u_th_1 = op_plus(op_star_3(op_star_3(d2_th0)(dj1))(di1))(t2497)
      let int_tm_1 = @kernel.rand(@kernel.concl(u_th_1))
      let th0_2 = @kernel.inst_rule(@list.List([(j_tm, @misc_vars.j_var_num()), (int_tm_1, @misc_vars.int_var())]), lemma)
      @kernel.eq_mp(th0_2, u_th_1)
    }
    let u_th_2 = eval_all_n(th1_2, true, u_second)
    let list_tm = (fn(x2498 : @kernel.Term) -> @kernel.Term raise {
      @kernel.rand(@kernel.rator(x2498))
    })((fn(x2499 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x2499)
    })(u_th_2))
    let lemma1 = @kernel.inst_rule(@list.List([(i_tm_1, @misc_vars.i_var_num()), (list_tm, @misc_vars.list_var_real_pair())]), u_second_lemma1)
    @kernel.eq_mp(lemma1, u_th_2)
  }
  let dd_th0 = eval_all_n(dd1, false, u_second2)
  let dd_list = (fn(x2500 : @kernel.Term) -> @kernel.Term raise {
    @kernel.rand(@kernel.rator(x2500))
  })((fn(x2501 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x2501)
  })(dd_th0))
  let dd_th = @bool.gen(x_var, @bool.disch_all(dd_th0))
  let t2517 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let th = (fn(x2516 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x2514 : @kernel.Thm) -> @kernel.Thm raise {
      (fn(x2512 : @kernel.Thm) -> @kernel.Thm raise {
        (fn(x2510 : @kernel.Thm) -> @kernel.Thm raise {
          (fn(x2508 : @kernel.Thm) -> @kernel.Thm raise {
            (fn(x2506 : @kernel.Thm) -> @kernel.Thm raise {
              (fn(x2504 : @kernel.Thm) -> @kernel.Thm raise {
                ((x2502 : @kernel.Thm) => @misc_functions.my_prove_hyp(dd_th, x2502))(((x2503 : @kernel.Thm) => @misc_functions.my_prove_hyp(diff2_f1_th, x2503))(x2504))
              })(((x2505 : @kernel.Thm) => @misc_functions.my_prove_hyp(cond_th, x2505))(x2506))
            })(((x2507 : @kernel.Thm) => @misc_functions.my_prove_hyp(f1_bound0, x2507))(x2508))
          })(((x2509 : @kernel.Thm) => @misc_functions.my_prove_hyp(bounds_th, x2509))(x2510))
        })(((x2511 : @kernel.Thm) => @misc_functions.my_prove_hyp(df_th, x2511))(x2512))
      })(((x2513 : @kernel.Thm) => @misc_functions.my_prove_hyp(domain_th, x2513))(x2514))
    })(((x2515 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var), (f_bounds_tm, @misc_vars.f_bounds_var()), (domain_tm, domain_var), (y_tm, y_var), (w_tm, w_var), (bounds_tm, @misc_vars.bounds_var()), (d_bounds_list, @misc_vars.d_bounds_list_var()), (dd_list, @misc_vars.dd_bounds_list_var())]), x2515))(x2516))
  })((fn(x2519 : @kernel.Thm) -> @kernel.Thm raise {
    ((x2518 : @kernel.Thm) => @kernel.inst_type(t2517, x2518))(x2519)
  })(mk_m_taylor_asn_p()))
  let eq_th = unary_beta_gen_eq(f1_tm, x_var, asn_tm())
  m_taylor_interval_norm(th, eq_th)
}

///|
/// acs_partial_lemma'
fn step_83() -> Unit raise {
  let t2520 = @simp.rewrite_tac(@list.List([]))
  acs_partial_lemma_p_c.set(@tactics.prove(@term_syntax.parse_term("interval_arith(-inv(sqrt(real_of_num(1) - (f : (Cart[Real, N]) -> Real)((y : Cart[Real, N])) * f(y))) * partial((i : Num), f, y), (int : (Real, Real))) == ((i : Num) => (int : (Real, Real)) => interval_arith(-inv(sqrt(real_of_num(1) - f(y) * f(y))) * partial(i, f, y), int))(i, int)"), t2520))
}

///|
let acs_partial_lemma_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("acs_partial_lemma'")

///|
/// `M_taylor_arith.acs_partial_lemma'`
pub fn acs_partial_lemma_p() -> @kernel.Thm {
  acs_partial_lemma_p_c.get()
}

///|
/// acs_second_lemma'
fn step_84() -> Unit raise {
  let t2521 = @simp.rewrite_tac(@list.List([]))
  acs_second_lemma_p_c.set(@tactics.prove(@term_syntax.parse_term("interval_arith(-((f : (Cart[Real, N]) -> Real)((x : Cart[Real, N])) / sqrt(pow(real_of_num(1) - f(x) * f(x), 3))) * partial((j : Num), f, x) * partial((i : Num), f, x) - inv(sqrt(real_of_num(1) - f(x) * f(x))) * partial2(j, i, f, x), (int : (Real, Real))) == ((j : Num) => (int : (Real, Real)) => interval_arith(-(f(x) / sqrt(pow(real_of_num(1) - f(x) * f(x), 3))) * partial(j, f, x) * partial(i, f, x) - inv(sqrt(real_of_num(1) - f(x) * f(x))) * partial2(j, i, f, x), int))(j, int)"), t2521))
}

///|
let acs_second_lemma_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("acs_second_lemma'")

///|
/// `M_taylor_arith.acs_second_lemma'`
pub fn acs_second_lemma_p() -> @kernel.Thm {
  acs_second_lemma_p_c.get()
}

///|
/// acs_second_lemma''
fn step_85() -> Unit raise {
  let t2527 = @simp.rewrite_tac(@list.List([]))
  let t2528 = (@term_syntax.parse_term("all_n(1, (list : List[(Real, Real)]), (j : Num) => (int : (Real, Real)) => interval_arith(-((f : (Cart[Real, N]) -> Real)((x : Cart[Real, N])) / sqrt(pow(real_of_num(1) - f(x) * f(x), 3))) * partial(j, f, x) * partial((i : Num), f, x) - inv(sqrt(real_of_num(1) - f(x) * f(x))) * partial2(j, i, f, x), int)) == ((i : Num) => (list : List[(Real, Real)]) => all_n(1, list, (j : Num) => (int : (Real, Real)) => interval_arith(-(f(x) / sqrt(pow(real_of_num(1) - f(x) * f(x), 3))) * partial(j, f, x) * partial(i, f, x) - inv(sqrt(real_of_num(1) - f(x) * f(x))) * partial2(j, i, f, x), int)))(i, list)"), t2527)
  let t2524 = @simp.pure_rewrite_rule(@list.List([@float_theory.float_of_num(), @float_theory.min_exp_def()]))
  let t2522 = @simp.pure_rewrite_rule(@list.List([@more_float.float1_eq(), @more_float.float2_eq(), @more_float.num3_eq(), @more_float.num2_eq()]))
  acs_second_lemma_p_p_c.set((fn(x2525 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x2523 : @kernel.Thm) -> @kernel.Thm raise {
      t2522(@arith_nat.numerals_to_num(x2523))
    })(t2524(x2525))
  })((fn(x2526 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x2526.0, x2526.1)
  })(t2528)))
}

///|
let acs_second_lemma_p_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("acs_second_lemma''")

///|
/// `M_taylor_arith.acs_second_lemma''`
pub fn acs_second_lemma_p_p() -> @kernel.Thm {
  acs_second_lemma_p_p_c.get()
}

///|
/// `eval_m_taylor_acs`
pub fn eval_m_taylor_acs(x2529 : Int64, x2530 : Int64, x2531 : Int64, x2532 : @kernel.Thm) -> @kernel.Thm raise {
  let n = x2529
  let p_lin = x2530
  let p_second = x2531
  let taylor1_th = x2532
  let (domain_th, diff2_f1_th, lin1_th, second1_th) = @m_taylor.dest_m_taylor_thms(n)(taylor1_th)
  let f1_tm = @kernel.rand((fn(x2533 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x2533)
  })(diff2_f1_th))
  let (domain_tm, y_tm, w_tm) = @m_taylor.dest_m_cell_domain(@kernel.concl(domain_th))
  let ty = @kernel.type_of(y_tm)
  let x_var = @kernel.mk_var("x", ty)
  let y_var = @kernel.mk_var("y", ty)
  let w_var = @kernel.mk_var("w", ty)
  let f_var = @kernel.mk_var("f", @kernel.type_of(f1_tm))
  let domain_var = @kernel.mk_var("domain", @kernel.type_of(domain_tm))
  let undisch : (@kernel.Thm) -> @kernel.Thm raise = fn(x2535 : @kernel.Thm) -> @kernel.Thm raise {
    @bool.undisch(((x2534 : @kernel.Thm) => @bool.spec(x_var, x2534))(x2535))
  }
  let f1_bound0 = @m_taylor.eval_m_taylor_bound(n)(p_second)(taylor1_th)
  let f1_bound = undisch(f1_bound0)
  let f_bounds_tm = @kernel.rand((fn(x2536 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x2536)
  })(f1_bound))
  let cond_th = @bool.eqt_elim(@more_float.check_interval_iabs(f_bounds_tm, @more_float.one_float()))
  let (_, bounds1_th, df1_th) = m_lin_approx_components(n, lin1_th)
  let bounds_th = @asn_acs_eval.float_interval_acs(p_lin, bounds1_th)
  let bounds_tm = @kernel.rand((fn(x2537 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x2537)
  })(bounds_th))
  let t2539 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let u_lemma0 = ((x2538 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var), (y_tm, y_var)]), x2538))((fn(x2541 : @kernel.Thm) -> @kernel.Thm raise {
    ((x2540 : @kernel.Thm) => @kernel.inst_type(t2539, x2540))(x2541)
  })(acs_partial_lemma_p()))
  let (inv, sqrt, neg) = (@more_float.float_interval_inv(p_lin), (x2542 : @kernel.Thm) => @arith_float.float_interval_sqrt_v1(p_lin, x2542), @arith_float.float_interval_neg_v1)
  let (op_star, op_minus) = (@arith_float.float_interval_mul(p_lin), fn(x2545 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
    fn(x2546 : @kernel.Thm) -> @kernel.Thm raise {
      ((x2543 : @kernel.Thm, x2544 : @kernel.Thm) => @arith_float.float_interval_sub(p_lin, x2543, x2544))(x2545, x2546)
    }
  })
  let t2547 = op_star(bounds1_th)(bounds1_th)
  let u_bounds = neg(inv(sqrt(op_minus(@more_float.one_interval())(t2547))))
  let u_lin : (@kernel.Thm) -> @kernel.Thm raise = fn(x2548 : @kernel.Thm) -> @kernel.Thm raise {
    let th1 = x2548
    let op_star_1 : (@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = @arith_float.float_interval_mul(p_lin)
    let u_th = op_star_1(u_bounds)(th1)
    let int_tm = @kernel.rand(@kernel.concl(u_th))
    let t2551 = @kernel.concl(th1)
    let i_tm = (fn(x2550 : @kernel.Term) -> @kernel.Term raise {
      (fn(x2549 : @kernel.Term) -> @kernel.Term raise {
        @kernel.rand(@kernel.rator(x2549))
      })(@kernel.rator(x2550))
    })(@equal.lhand(t2551))
    let th0 = @kernel.inst_rule(@list.List([(i_tm, @misc_vars.i_var_num()), (int_tm, @misc_vars.int_var())]), u_lemma0)
    @kernel.eq_mp(th0, u_th)
  }
  let df_th = eval_all_n(df1_th, true, u_lin)
  let d_bounds_list = (fn(x2552 : @kernel.Term) -> @kernel.Term raise {
    @kernel.rand(@kernel.rator(x2552))
  })((fn(x2553 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x2553)
  })(df_th))
  let dd1 = second_bounded_components(n, second1_th)
  let t2555 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let u_second_lemma0 = ((x2554 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var)]), x2554))((fn(x2557 : @kernel.Thm) -> @kernel.Thm raise {
    ((x2556 : @kernel.Thm) => @kernel.inst_type(t2555, x2556))(x2557)
  })(acs_second_lemma_p()))
  let t2559 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let u_second_lemma1 = ((x2558 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var)]), x2558))((fn(x2561 : @kernel.Thm) -> @kernel.Thm raise {
    ((x2560 : @kernel.Thm) => @kernel.inst_type(t2559, x2560))(x2561)
  })(acs_second_lemma_p_p()))
  let d1_bounds = @lib.map(fn(x2562 : Int64) -> @kernel.Thm raise {
    let i = x2562
    let th0_1 = @m_taylor.eval_m_taylor_partial_bound(n)(p_second)(i)(taylor1_th)
    undisch(th0_1)
  }, @lib.range(1L, n))
  let (neg_1, sqrt_1, inv_1) = (@arith_float.float_interval_neg_v1, (x2563 : @kernel.Thm) => @arith_float.float_interval_sqrt_v1(p_second, x2563), @more_float.float_interval_inv(p_second))
  let (op_minus_1, op_star_2, op_slash) = (fn(x2566 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
    fn(x2567 : @kernel.Thm) -> @kernel.Thm raise {
      ((x2564 : @kernel.Thm, x2565 : @kernel.Thm) => @arith_float.float_interval_sub(p_second, x2564, x2565))(x2566, x2567)
    }
  }, @arith_float.float_interval_mul(p_second), fn(x2570 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
    fn(x2571 : @kernel.Thm) -> @kernel.Thm raise {
      ((x2568 : @kernel.Thm, x2569 : @kernel.Thm) => @arith_float.float_interval_div(p_second, x2568, x2569))(x2570, x2571)
    }
  })
  let pow3 : (@kernel.Thm) -> @kernel.Thm raise = (x2572 : @kernel.Thm) => @float_pow.float_interval_pow(p_second, 3L, x2572)
  let t2573 = op_star_2(f1_bound)(f1_bound)
  let ff_1 = op_minus_1(@more_float.one_interval())(t2573)
  let t2574 = sqrt_1(pow3(ff_1))
  let t2575 = neg_1(op_slash(f1_bound)(t2574))
  let (d1_th0, d2_th0) = (inv_1(sqrt_1(ff_1)), t2575)
  let u_second2 : (@kernel.Thm) -> @kernel.Thm raise = fn(x2576 : @kernel.Thm) -> @kernel.Thm raise {
    let th1_1 = x2576
    let i_tm_1 = (fn(x2577 : @kernel.Term) -> @kernel.Term raise {
      @kernel.rand(@kernel.rator(x2577))
    })((fn(x2578 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x2578)
    })(th1_1))
    let i_int = @num.int64_of_num(@arith_nat.raw_dest_hash(i_tm_1))
    let di1 = @lib.list_nth(d1_bounds, @lib.int64_to_int((i_int - 1L)))
    let th1_2 = @misc_functions.my_beta_rule(th1_1)
    let lemma = @kernel.inst_rule(@list.List([(i_tm_1, @misc_vars.i_var_num())]), u_second_lemma0)
    let u_second : (@kernel.Thm) -> @kernel.Thm raise = fn(x2579 : @kernel.Thm) -> @kernel.Thm raise {
      let th1_3 = x2579
      let t2583 = @kernel.concl(th1_3)
      let j_tm = (fn(x2582 : @kernel.Term) -> @kernel.Term raise {
        (fn(x2581 : @kernel.Term) -> @kernel.Term raise {
          (fn(x2580 : @kernel.Term) -> @kernel.Term raise {
            @kernel.rand(@kernel.rator(x2580))
          })(@kernel.rator(x2581))
        })(@kernel.rator(x2582))
      })(@equal.lhand(t2583))
      let j_int = @num.int64_of_num(@arith_nat.raw_dest_hash(j_tm))
      let dj1 = @lib.list_nth(d1_bounds, @lib.int64_to_int((j_int - 1L)))
      let (op_star_3, op_minus_2) = (@arith_float.float_interval_mul(p_second), fn(x2586 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
        fn(x2587 : @kernel.Thm) -> @kernel.Thm raise {
          ((x2584 : @kernel.Thm, x2585 : @kernel.Thm) => @arith_float.float_interval_sub(p_second, x2584, x2585))(x2586, x2587)
        }
      })
      let t2588 = op_star_3(d1_th0)(th1_3)
      let u_th_1 = op_minus_2(op_star_3(op_star_3(d2_th0)(dj1))(di1))(t2588)
      let int_tm_1 = @kernel.rand(@kernel.concl(u_th_1))
      let th0_2 = @kernel.inst_rule(@list.List([(j_tm, @misc_vars.j_var_num()), (int_tm_1, @misc_vars.int_var())]), lemma)
      @kernel.eq_mp(th0_2, u_th_1)
    }
    let u_th_2 = eval_all_n(th1_2, true, u_second)
    let list_tm = (fn(x2589 : @kernel.Term) -> @kernel.Term raise {
      @kernel.rand(@kernel.rator(x2589))
    })((fn(x2590 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x2590)
    })(u_th_2))
    let lemma1 = @kernel.inst_rule(@list.List([(i_tm_1, @misc_vars.i_var_num()), (list_tm, @misc_vars.list_var_real_pair())]), u_second_lemma1)
    @kernel.eq_mp(lemma1, u_th_2)
  }
  let dd_th0 = eval_all_n(dd1, false, u_second2)
  let dd_list = (fn(x2591 : @kernel.Term) -> @kernel.Term raise {
    @kernel.rand(@kernel.rator(x2591))
  })((fn(x2592 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x2592)
  })(dd_th0))
  let dd_th = @bool.gen(x_var, @bool.disch_all(dd_th0))
  let t2608 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let th = (fn(x2607 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x2605 : @kernel.Thm) -> @kernel.Thm raise {
      (fn(x2603 : @kernel.Thm) -> @kernel.Thm raise {
        (fn(x2601 : @kernel.Thm) -> @kernel.Thm raise {
          (fn(x2599 : @kernel.Thm) -> @kernel.Thm raise {
            (fn(x2597 : @kernel.Thm) -> @kernel.Thm raise {
              (fn(x2595 : @kernel.Thm) -> @kernel.Thm raise {
                ((x2593 : @kernel.Thm) => @misc_functions.my_prove_hyp(dd_th, x2593))(((x2594 : @kernel.Thm) => @misc_functions.my_prove_hyp(diff2_f1_th, x2594))(x2595))
              })(((x2596 : @kernel.Thm) => @misc_functions.my_prove_hyp(cond_th, x2596))(x2597))
            })(((x2598 : @kernel.Thm) => @misc_functions.my_prove_hyp(f1_bound0, x2598))(x2599))
          })(((x2600 : @kernel.Thm) => @misc_functions.my_prove_hyp(bounds_th, x2600))(x2601))
        })(((x2602 : @kernel.Thm) => @misc_functions.my_prove_hyp(df_th, x2602))(x2603))
      })(((x2604 : @kernel.Thm) => @misc_functions.my_prove_hyp(domain_th, x2604))(x2605))
    })(((x2606 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var), (f_bounds_tm, @misc_vars.f_bounds_var()), (domain_tm, domain_var), (y_tm, y_var), (w_tm, w_var), (bounds_tm, @misc_vars.bounds_var()), (d_bounds_list, @misc_vars.d_bounds_list_var()), (dd_list, @misc_vars.dd_bounds_list_var())]), x2606))(x2607))
  })((fn(x2610 : @kernel.Thm) -> @kernel.Thm raise {
    ((x2609 : @kernel.Thm) => @kernel.inst_type(t2608, x2609))(x2610)
  })(mk_m_taylor_acs_p()))
  let eq_th = unary_beta_gen_eq(f1_tm, x_var, acs_tm())
  m_taylor_interval_norm(th, eq_th)
}

///|
/// matan_partial_lemma'
fn step_86() -> Unit raise {
  let t2611 = @simp.rewrite_tac(@list.List([]))
  matan_partial_lemma_p_c.set(@tactics.prove(@term_syntax.parse_term("interval_arith(dmatan((f : (Cart[Real, N]) -> Real)((y : Cart[Real, N]))) * partial((i : Num), f, y), (int : (Real, Real))) == ((i : Num) => (int : (Real, Real)) => interval_arith(dmatan(f(y)) * partial(i, f, y), int))(i, int)"), t2611))
}

///|
let matan_partial_lemma_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("matan_partial_lemma'")

///|
/// `M_taylor_arith.matan_partial_lemma'`
pub fn matan_partial_lemma_p() -> @kernel.Thm {
  matan_partial_lemma_p_c.get()
}

///|
/// matan_second_lemma'
fn step_87() -> Unit raise {
  let t2612 = @simp.rewrite_tac(@list.List([]))
  matan_second_lemma_p_c.set(@tactics.prove(@term_syntax.parse_term("interval_arith(ddmatan((f : (Cart[Real, N]) -> Real)((x : Cart[Real, N]))) * partial((j : Num), f, x) * partial((i : Num), f, x) + dmatan(f(x)) * partial2(j, i, f, x), (int : (Real, Real))) == ((j : Num) => (int : (Real, Real)) => interval_arith(ddmatan(f(x)) * partial(j, f, x) * partial(i, f, x) + dmatan(f(x)) * partial2(j, i, f, x), int))(j, int)"), t2612))
}

///|
let matan_second_lemma_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("matan_second_lemma'")

///|
/// `M_taylor_arith.matan_second_lemma'`
pub fn matan_second_lemma_p() -> @kernel.Thm {
  matan_second_lemma_p_c.get()
}

///|
/// matan_second_lemma''
fn step_88() -> Unit raise {
  let t2616 = @simp.rewrite_tac(@list.List([]))
  let t2617 = (@term_syntax.parse_term("all_n(1, (list : List[(Real, Real)]), (j : Num) => (int : (Real, Real)) => interval_arith(ddmatan((f : (Cart[Real, N]) -> Real)((x : Cart[Real, N]))) * partial(j, f, x) * partial((i : Num), f, x) + dmatan(f(x)) * partial2(j, i, f, x), int)) == ((i : Num) => (list : List[(Real, Real)]) => all_n(1, list, (j : Num) => (int : (Real, Real)) => interval_arith(ddmatan(f(x)) * partial(j, f, x) * partial(i, f, x) + dmatan(f(x)) * partial2(j, i, f, x), int)))(i, list)"), t2616)
  let t2613 = @simp.pure_rewrite_rule(@list.List([@float_theory.float_of_num(), @float_theory.min_exp_def()]))
  matan_second_lemma_p_p_c.set((fn(x2614 : @kernel.Thm) -> @kernel.Thm raise {
    @arith_nat.numerals_to_num(t2613(x2614))
  })((fn(x2615 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x2615.0, x2615.1)
  })(t2617)))
}

///|
let matan_second_lemma_p_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("matan_second_lemma''")

///|
/// `M_taylor_arith.matan_second_lemma''`
pub fn matan_second_lemma_p_p() -> @kernel.Thm {
  matan_second_lemma_p_p_c.get()
}

///|
/// neg_one_float
fn step_89() -> Unit raise {
  neg_one_float_c.set(@equal.lhand((fn(x2618 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x2618)
  })(float_neg1_eq())))
}

///|
let neg_one_float_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("neg_one_float")

///|
/// `M_taylor_arith.neg_one_float`
pub fn neg_one_float() -> @kernel.Term {
  neg_one_float_c.get()
}

///|
/// `eval_m_taylor_matan`
pub fn eval_m_taylor_matan(x2619 : Int64, x2620 : Int64, x2621 : Int64, x2622 : @kernel.Thm) -> @kernel.Thm raise {
  let n = x2619
  let p_lin = x2620
  let p_second = x2621
  let taylor1_th = x2622
  let (domain_th, diff2_f1_th, lin1_th, second1_th) = @m_taylor.dest_m_taylor_thms(n)(taylor1_th)
  let f1_tm = @kernel.rand((fn(x2623 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x2623)
  })(diff2_f1_th))
  let (domain_tm, y_tm, w_tm) = @m_taylor.dest_m_cell_domain(@kernel.concl(domain_th))
  let ty = @kernel.type_of(y_tm)
  let x_var = @kernel.mk_var("x", ty)
  let y_var = @kernel.mk_var("y", ty)
  let w_var = @kernel.mk_var("w", ty)
  let f_var = @kernel.mk_var("f", @kernel.type_of(f1_tm))
  let domain_var = @kernel.mk_var("domain", @kernel.type_of(domain_tm))
  let undisch : (@kernel.Thm) -> @kernel.Thm raise = fn(x2625 : @kernel.Thm) -> @kernel.Thm raise {
    @bool.undisch(((x2624 : @kernel.Thm) => @bool.spec(x_var, x2624))(x2625))
  }
  let f1_bound0 = @m_taylor.eval_m_taylor_bound(n)(p_second)(taylor1_th)
  let f1_bound = undisch(f1_bound0)
  let f_bounds_tm = @kernel.rand((fn(x2626 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x2626)
  })(f1_bound))
  let cond_th = @more_float.check_interval_gt(neg_one_float())(f_bounds_tm)
  let (_, bounds1_th, df1_th) = m_lin_approx_components(n, lin1_th)
  let bounds_th = @matan_eval.float_interval_matan(p_lin)(bounds1_th)
  let bounds_tm = @kernel.rand((fn(x2627 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x2627)
  })(bounds_th))
  let t2629 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let u_lemma0 = ((x2628 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var), (y_tm, y_var)]), x2628))((fn(x2631 : @kernel.Thm) -> @kernel.Thm raise {
    ((x2630 : @kernel.Thm) => @kernel.inst_type(t2629, x2630))(x2631)
  })(matan_partial_lemma_p()))
  let u_bounds = @matan_eval.float_interval_dmatan(p_lin)(bounds1_th)
  let u_lin : (@kernel.Thm) -> @kernel.Thm raise = fn(x2632 : @kernel.Thm) -> @kernel.Thm raise {
    let th1 = x2632
    let op_star : (@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = @arith_float.float_interval_mul(p_lin)
    let u_th = op_star(u_bounds)(th1)
    let int_tm = @kernel.rand(@kernel.concl(u_th))
    let t2635 = @kernel.concl(th1)
    let i_tm = (fn(x2634 : @kernel.Term) -> @kernel.Term raise {
      (fn(x2633 : @kernel.Term) -> @kernel.Term raise {
        @kernel.rand(@kernel.rator(x2633))
      })(@kernel.rator(x2634))
    })(@equal.lhand(t2635))
    let th0 = @kernel.inst_rule(@list.List([(i_tm, @misc_vars.i_var_num()), (int_tm, @misc_vars.int_var())]), u_lemma0)
    @kernel.eq_mp(th0, u_th)
  }
  let df_th = eval_all_n(df1_th, true, u_lin)
  let d_bounds_list = (fn(x2636 : @kernel.Term) -> @kernel.Term raise {
    @kernel.rand(@kernel.rator(x2636))
  })((fn(x2637 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x2637)
  })(df_th))
  let dd1 = second_bounded_components(n, second1_th)
  let t2639 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let u_second_lemma0 = ((x2638 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var)]), x2638))((fn(x2641 : @kernel.Thm) -> @kernel.Thm raise {
    ((x2640 : @kernel.Thm) => @kernel.inst_type(t2639, x2640))(x2641)
  })(matan_second_lemma_p()))
  let t2643 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let u_second_lemma1 = ((x2642 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var)]), x2642))((fn(x2645 : @kernel.Thm) -> @kernel.Thm raise {
    ((x2644 : @kernel.Thm) => @kernel.inst_type(t2643, x2644))(x2645)
  })(matan_second_lemma_p_p()))
  let d1_bounds = @lib.map(fn(x2646 : Int64) -> @kernel.Thm raise {
    let i = x2646
    let th0_1 = @m_taylor.eval_m_taylor_partial_bound(n)(p_second)(i)(taylor1_th)
    undisch(th0_1)
  }, @lib.range(1L, n))
  let t2647 = @matan_eval.float_interval_ddmatan(p_second, f1_bound)
  let (d1_th0, d2_th0) = (@matan_eval.float_interval_dmatan(p_second)(f1_bound), t2647)
  let u_second2 : (@kernel.Thm) -> @kernel.Thm raise = fn(x2648 : @kernel.Thm) -> @kernel.Thm raise {
    let th1_1 = x2648
    let i_tm_1 = (fn(x2649 : @kernel.Term) -> @kernel.Term raise {
      @kernel.rand(@kernel.rator(x2649))
    })((fn(x2650 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x2650)
    })(th1_1))
    let i_int = @num.int64_of_num(@arith_nat.raw_dest_hash(i_tm_1))
    let di1 = @lib.list_nth(d1_bounds, @lib.int64_to_int((i_int - 1L)))
    let th1_2 = @misc_functions.my_beta_rule(th1_1)
    let lemma = @kernel.inst_rule(@list.List([(i_tm_1, @misc_vars.i_var_num())]), u_second_lemma0)
    let u_second : (@kernel.Thm) -> @kernel.Thm raise = fn(x2651 : @kernel.Thm) -> @kernel.Thm raise {
      let th1_3 = x2651
      let t2655 = @kernel.concl(th1_3)
      let j_tm = (fn(x2654 : @kernel.Term) -> @kernel.Term raise {
        (fn(x2653 : @kernel.Term) -> @kernel.Term raise {
          (fn(x2652 : @kernel.Term) -> @kernel.Term raise {
            @kernel.rand(@kernel.rator(x2652))
          })(@kernel.rator(x2653))
        })(@kernel.rator(x2654))
      })(@equal.lhand(t2655))
      let j_int = @num.int64_of_num(@arith_nat.raw_dest_hash(j_tm))
      let dj1 = @lib.list_nth(d1_bounds, @lib.int64_to_int((j_int - 1L)))
      let (op_star_1, op_plus) = (@arith_float.float_interval_mul(p_second), fn(x2658 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
        fn(x2659 : @kernel.Thm) -> @kernel.Thm raise {
          ((x2656 : @kernel.Thm, x2657 : @kernel.Thm) => @arith_float.float_interval_add(p_second, x2656, x2657))(x2658, x2659)
        }
      })
      let t2660 = op_star_1(d1_th0)(th1_3)
      let u_th_1 = op_plus(op_star_1(op_star_1(d2_th0)(dj1))(di1))(t2660)
      let int_tm_1 = @kernel.rand(@kernel.concl(u_th_1))
      let th0_2 = @kernel.inst_rule(@list.List([(j_tm, @misc_vars.j_var_num()), (int_tm_1, @misc_vars.int_var())]), lemma)
      @kernel.eq_mp(th0_2, u_th_1)
    }
    let u_th_2 = eval_all_n(th1_2, true, u_second)
    let list_tm = (fn(x2661 : @kernel.Term) -> @kernel.Term raise {
      @kernel.rand(@kernel.rator(x2661))
    })((fn(x2662 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x2662)
    })(u_th_2))
    let lemma1 = @kernel.inst_rule(@list.List([(i_tm_1, @misc_vars.i_var_num()), (list_tm, @misc_vars.list_var_real_pair())]), u_second_lemma1)
    @kernel.eq_mp(lemma1, u_th_2)
  }
  let dd_th0 = eval_all_n(dd1, false, u_second2)
  let dd_list = (fn(x2663 : @kernel.Term) -> @kernel.Term raise {
    @kernel.rand(@kernel.rator(x2663))
  })((fn(x2664 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x2664)
  })(dd_th0))
  let dd_th = @bool.gen(x_var, @bool.disch_all(dd_th0))
  let t2680 = @list.List([(@lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n)), @misc_vars.nty())])
  let th = (fn(x2679 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x2677 : @kernel.Thm) -> @kernel.Thm raise {
      (fn(x2675 : @kernel.Thm) -> @kernel.Thm raise {
        (fn(x2673 : @kernel.Thm) -> @kernel.Thm raise {
          (fn(x2671 : @kernel.Thm) -> @kernel.Thm raise {
            (fn(x2669 : @kernel.Thm) -> @kernel.Thm raise {
              (fn(x2667 : @kernel.Thm) -> @kernel.Thm raise {
                ((x2665 : @kernel.Thm) => @misc_functions.my_prove_hyp(dd_th, x2665))(((x2666 : @kernel.Thm) => @misc_functions.my_prove_hyp(diff2_f1_th, x2666))(x2667))
              })(((x2668 : @kernel.Thm) => @misc_functions.my_prove_hyp(cond_th, x2668))(x2669))
            })(((x2670 : @kernel.Thm) => @misc_functions.my_prove_hyp(f1_bound0, x2670))(x2671))
          })(((x2672 : @kernel.Thm) => @misc_functions.my_prove_hyp(bounds_th, x2672))(x2673))
        })(((x2674 : @kernel.Thm) => @misc_functions.my_prove_hyp(df_th, x2674))(x2675))
      })(((x2676 : @kernel.Thm) => @misc_functions.my_prove_hyp(domain_th, x2676))(x2677))
    })(((x2678 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1_tm, f_var), (f_bounds_tm, @misc_vars.f_bounds_var()), (domain_tm, domain_var), (y_tm, y_var), (w_tm, w_var), (bounds_tm, @misc_vars.bounds_var()), (d_bounds_list, @misc_vars.d_bounds_list_var()), (dd_list, @misc_vars.dd_bounds_list_var())]), x2678))(x2679))
  })((fn(x2682 : @kernel.Thm) -> @kernel.Thm raise {
    ((x2681 : @kernel.Thm) => @kernel.inst_type(t2680, x2681))(x2682)
  })(mk_m_taylor_matan_p()))
  let eq_th = unary_beta_gen_eq(f1_tm, x_var, matan_tm())
  m_taylor_interval_norm(th, eq_th)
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
  step_56()
  step_57()
  step_58()
  step_59()
  step_60()
  step_61()
  step_62()
  step_63()
  step_64()
  step_65()
  step_66()
  step_67()
  step_68()
  step_69()
  step_70()
  step_71()
  step_72()
  step_73()
  step_74()
  step_75()
  step_76()
  step_77()
  step_78()
  step_79()
  step_80()
  step_81()
  step_82()
  step_83()
  step_84()
  step_85()
  step_86()
  step_87()
  step_88()
  step_89()
}

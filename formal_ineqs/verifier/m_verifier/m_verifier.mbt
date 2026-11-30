// Translated from upstream Formal_ineqs/verifier/m_verifier.hl; edit this file directly.

///|
/// `mk_real_vars`
pub fn mk_real_vars(x1 : Int64, x2 : String) -> @list.List[@kernel.Term] raise {
  let n = x1
  let name = x2
  @lib.map(fn(x3 : Int64) -> @kernel.Term raise {
    let i = x3
    @kernel.mk_var((name + Int64::to_string(i)), @misc_vars.real_ty())
  }, @lib.range(1L, n))
}

///|
/// BOUNDED_INTERVAL_ARITH_IMP_HI'
fn step_1() -> Unit raise {
  let t5 = @simp.simp_tac(@list.List([@interval_arith.interval_arith()]))
  let t6 = (@term_syntax.parse_term("(∀ x : Cart[Real, _], IN(x, interval([(domain : (Cart[Real, _], Cart[Real, _]))])) → interval_arith((f : (Cart[Real, _]) -> Real)(x), ((lo : Real), (hi : Real)))) → (∀ x : Cart[Real, _], IN(x, interval([domain])) → f(x) <= hi)"), t5)
  bounded_interval_arith_imp_hi_p_c.set(@m_taylor.my_rule((fn(x4 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x4.0, x4.1)
  })(t6)))
}

///|
let bounded_interval_arith_imp_hi_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("BOUNDED_INTERVAL_ARITH_IMP_HI'")

///|
/// `M_verifier.BOUNDED_INTERVAL_ARITH_IMP_HI'`
pub fn bounded_interval_arith_imp_hi_p() -> @kernel.Thm {
  bounded_interval_arith_imp_hi_p_c.get()
}

///|
/// BOUNDED_INTERVAL_ARITH_IMP_LO'
fn step_2() -> Unit raise {
  let t8 = @simp.simp_tac(@list.List([@interval_arith.interval_arith()]))
  let t9 = (@term_syntax.parse_term("(∀ x : Cart[Real, _], IN(x, interval([(domain : (Cart[Real, _], Cart[Real, _]))])) → interval_arith((f : (Cart[Real, _]) -> Real)(x), ((lo : Real), (hi : Real)))) → (∀ x : Cart[Real, _], IN(x, interval([domain])) → lo <= f(x))"), t8)
  bounded_interval_arith_imp_lo_p_c.set(@m_taylor.my_rule((fn(x7 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x7.0, x7.1)
  })(t9)))
}

///|
let bounded_interval_arith_imp_lo_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("BOUNDED_INTERVAL_ARITH_IMP_LO'")

///|
/// `M_verifier.BOUNDED_INTERVAL_ARITH_IMP_LO'`
pub fn bounded_interval_arith_imp_lo_p() -> @kernel.Thm {
  bounded_interval_arith_imp_lo_p_c.get()
}

///|
/// `eval_interval_arith_hi`
pub fn eval_interval_arith_hi(x10 : Int64, x11 : @kernel.Thm) -> @kernel.Thm raise {
  let n = x10
  let bound_th = x11
  let tm0 = (fn(x13 : @kernel.Term) -> @kernel.Term raise {
    (fn(x12 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
      x12.1
    })(@basics.dest_forall(x13))
  })((fn(x14 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x14)
  })(bound_th))
  let (int_tm, concl_tm) = @kernel.dest_comb(tm0)
  let domain_tm = (fn(x17 : @kernel.Term) -> @kernel.Term raise {
    (fn(x16 : @kernel.Term) -> @kernel.Term raise {
      (fn(x15 : @kernel.Term) -> @kernel.Term raise {
        @kernel.rand(@kernel.rator(x15))
      })(@kernel.rand(x16))
    })(@kernel.rand(x17))
  })(@kernel.rand(int_tm))
  let (ltm, bounds_tm) = @interval_arith.dest_interval_arith(concl_tm)
  let t18 = @pair.dest_pair(bounds_tm)
  let (f_tm, (lo_tm, hi_tm)) = (@kernel.rator(ltm), t18)
  let f_var = @kernel.mk_var("f", @kernel.type_of(f_tm))
  let domain_var = @kernel.mk_var("domain", @kernel.type_of(domain_tm))
  let t22 = @lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n))
  (fn(x21 : @kernel.Thm) -> @kernel.Thm raise {
    ((x19 : @kernel.Thm) => @misc_functions.my_prove_hyp(bound_th, x19))(((x20 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f_tm, f_var), (domain_tm, domain_var), (hi_tm, @misc_vars.hi_var_real()), (lo_tm, @misc_vars.lo_var_real())]), x20))(x21))
  })(((x23 : @kernel.Thm) => @m_taylor.inst_first_type_var(t22, x23))(bounded_interval_arith_imp_hi_p()))
}

///|
/// `eval_interval_arith_lo`
pub fn eval_interval_arith_lo(x24 : Int64, x25 : @kernel.Thm) -> @kernel.Thm raise {
  let n = x24
  let bound_th = x25
  let tm0 = (fn(x27 : @kernel.Term) -> @kernel.Term raise {
    (fn(x26 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
      x26.1
    })(@basics.dest_forall(x27))
  })((fn(x28 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x28)
  })(bound_th))
  let (int_tm, concl_tm) = @kernel.dest_comb(tm0)
  let domain_tm = (fn(x31 : @kernel.Term) -> @kernel.Term raise {
    (fn(x30 : @kernel.Term) -> @kernel.Term raise {
      (fn(x29 : @kernel.Term) -> @kernel.Term raise {
        @kernel.rand(@kernel.rator(x29))
      })(@kernel.rand(x30))
    })(@kernel.rand(x31))
  })(@kernel.rand(int_tm))
  let (ltm, bounds_tm) = @interval_arith.dest_interval_arith(concl_tm)
  let t32 = @pair.dest_pair(bounds_tm)
  let (f_tm, (lo_tm, hi_tm)) = (@kernel.rator(ltm), t32)
  let f_var = @kernel.mk_var("f", @kernel.type_of(f_tm))
  let domain_var = @kernel.mk_var("domain", @kernel.type_of(domain_tm))
  let t36 = @lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n))
  (fn(x35 : @kernel.Thm) -> @kernel.Thm raise {
    ((x33 : @kernel.Thm) => @misc_functions.my_prove_hyp(bound_th, x33))(((x34 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f_tm, f_var), (domain_tm, domain_var), (hi_tm, @misc_vars.hi_var_real()), (lo_tm, @misc_vars.lo_var_real())]), x34))(x35))
  })(((x37 : @kernel.Thm) => @m_taylor.inst_first_type_var(t36, x37))(bounded_interval_arith_imp_lo_p()))
}

///|
/// eval_subset_trans
fn step_3() -> Unit raise {
  let subset_trans_p = @m_taylor.my_rule(@sets.subset_trans())
  eval_subset_trans_c.set(fn(x38 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
    let st_th = x38
    fn(x39 : @kernel.Thm) -> @kernel.Thm raise {
      let tu_th = x39
      let (ltm, t_tm) = @kernel.dest_comb(@kernel.concl(st_th))
      let s_tm = @kernel.rand(ltm)
      let u_tm = @kernel.rand(@kernel.concl(tu_th))
      let ty = (fn(x42 : @kernel.HolType) -> @kernel.HolType raise {
        (fn(x41 : (String, @list.List[@kernel.HolType])) -> @kernel.HolType raise {
          @lib.hd((fn(x40 : (String, @list.List[@kernel.HolType])) -> @list.List[@kernel.HolType] raise {
            x40.1
          })(x41))
        })(@kernel.dest_type(x42))
      })((fn(x43 : @kernel.Term) -> @kernel.HolType raise {
        @kernel.type_of(x43)
      })(s_tm))
      let s_var = @kernel.mk_var("s", @kernel.type_of(s_tm))
      let t_var = @kernel.mk_var("t", @kernel.type_of(t_tm))
      let u_var = @kernel.mk_var("u", @kernel.type_of(u_tm))
      (fn(x48 : @kernel.Thm) -> @kernel.Thm raise {
        (fn(x46 : @kernel.Thm) -> @kernel.Thm raise {
          ((x44 : @kernel.Thm) => @misc_functions.my_prove_hyp(st_th, x44))(((x45 : @kernel.Thm) => @misc_functions.my_prove_hyp(tu_th, x45))(x46))
        })(((x47 : @kernel.Thm) => @kernel.inst_rule(@list.List([(s_tm, s_var), (t_tm, t_var), (u_tm, u_var)]), x47))(x48))
      })(((x49 : @kernel.Thm) => @m_taylor.inst_first_type_var(ty, x49))(subset_trans_p))
    }
  })
}

///|
let eval_subset_trans_c : @lib.Cell[(@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise] = @lib.Cell::new("eval_subset_trans")

///|
/// `eval_subset_trans`
pub fn eval_subset_trans(x : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
  (eval_subset_trans_c.get())(x)
}

///|
/// eval_subset_refl
fn step_4() -> Unit raise {
  let subset_refl_p = @m_taylor.my_rule(@sets.subset_refl())
  eval_subset_refl_c.set(fn(x50 : @kernel.Term) -> @kernel.Thm raise {
    let s_tm = x50
    let ty = (fn(x53 : @kernel.HolType) -> @kernel.HolType raise {
      (fn(x52 : (String, @list.List[@kernel.HolType])) -> @kernel.HolType raise {
        @lib.hd((fn(x51 : (String, @list.List[@kernel.HolType])) -> @list.List[@kernel.HolType] raise {
          x51.1
        })(x52))
      })(@kernel.dest_type(x53))
    })((fn(x54 : @kernel.Term) -> @kernel.HolType raise {
      @kernel.type_of(x54)
    })(s_tm))
    let s_var = @kernel.mk_var("s", @kernel.type_of(s_tm))
    ((x55 : @kernel.Thm) => @kernel.inst_rule(@list.List([(s_tm, s_var)]), x55))(((x56 : @kernel.Thm) => @m_taylor.inst_first_type_var(ty, x56))(subset_refl_p))
  })
}

///|
let eval_subset_refl_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("eval_subset_refl")

///|
/// `eval_subset_refl`
pub fn eval_subset_refl(x : @kernel.Term) -> @kernel.Thm raise {
  (eval_subset_refl_c.get())(x)
}

///|
/// SUBSET_INTERVAL_IMP
fn step_5() -> Unit raise {
  let t57 = @simp.simp_tac(@list.List([@vectors.subset_interval(), @equal.gsym(@iterate.in_numseg())]))
  subset_interval_imp_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ c : Cart[Real, N], ∀ d : Cart[Real, N], (∀ i : Num, (IN : (Num, (Num) -> Bool) -> Bool)(i, op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)))) → (op_dollar : (Cart[Real, N], Num) -> Real)(a, i) <= (op_dollar : (Cart[Real, N], Num) -> Real)(c, i) && (op_dollar : (Cart[Real, N], Num) -> Real)(d, i) <= (op_dollar : (Cart[Real, N], Num) -> Real)(b, i)) → (SUBSET : ((Cart[Real, N]) -> Bool, (Cart[Real, N]) -> Bool) -> Bool)((interval : (List[(Cart[Real, N], Cart[Real, N])], Cart[Real, N]) -> Bool)([(c, d)]), (interval : (List[(Cart[Real, N], Cart[Real, N])], Cart[Real, N]) -> Bool)([(a, b)]))"), t57))
}

///|
let subset_interval_imp_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SUBSET_INTERVAL_IMP")

///|
/// `M_verifier.SUBSET_INTERVAL_IMP`
pub fn subset_interval_imp() -> @kernel.Thm {
  subset_interval_imp_c.get()
}

///|
/// `gen_subset_interval_lemma`
pub fn gen_subset_interval_lemma(x58 : Int64) -> @kernel.Thm raise {
  let n = x58
  let a_vars = mk_real_vars(n, "a")
  let b_vars = mk_real_vars(n, "b")
  let c_vars = mk_real_vars(n, "c")
  let d_vars = mk_real_vars(n, "d")
  let a_tm = @m_taylor.mk_vector_list(a_vars)
  let b_tm = @m_taylor.mk_vector_list(b_vars)
  let c_tm = @m_taylor.mk_vector_list(c_vars)
  let d_tm = @m_taylor.mk_vector_list(d_vars)
  let th0 = @bool.spec_all(((x59 : @kernel.Thm) => @bool.ispecl(@list.List([a_tm, b_tm, c_tm, d_tm]), x59))(subset_interval_imp()))
  let t60 = @m_taylor.gen_in_interval(n)
  let th1 = @simp.rewrite_rule(@list.List([@lib.array_get(@m_taylor.dimindex_array(), @lib.int64_to_int(n)), @iterate.in_numseg(), t60, @calc_num.arith()]))(th0)
  let th2 = @simp.rewrite_rule(@lib.array_to_list(@lib.array_get(@m_taylor.comp_thms_array(), @lib.int64_to_int(n))))(th1)
  @m_taylor.my_rule(th2)
}

///|
/// subset_interval_thms_array
fn step_6() -> Unit raise {
  subset_interval_thms_array_c.set(@lib.array_init((@m_taylor.max_dim() + 1L), fn(x61 : Int64) -> @kernel.Thm raise {
    let n = x61
    if (n < 1L) {
      @bool.truth()
    } else {
      gen_subset_interval_lemma(n)
    }
  }))
}

///|
let subset_interval_thms_array_c : @lib.Cell[FixedArray[@kernel.Thm]] = @lib.Cell::new("subset_interval_thms_array")

///|
/// `M_verifier.subset_interval_thms_array`
pub fn subset_interval_thms_array() -> FixedArray[@kernel.Thm] {
  subset_interval_thms_array_c.get()
}

///|
/// `m_subset_interval`
pub fn m_subset_interval(x62 : Int64, x63 : @kernel.Term, x64 : @kernel.Term, x65 : @kernel.Term, x66 : @kernel.Term) -> @kernel.Thm raise {
  let n = x62
  let a_tm = x63
  let b_tm = x64
  let c_tm = x65
  let d_tm = x66
  let a_vars = mk_real_vars(n, "a")
  let b_vars = mk_real_vars(n, "b")
  let c_vars = mk_real_vars(n, "c")
  let d_vars = mk_real_vars(n, "d")
  let a_s = @m_taylor.dest_vector(a_tm)
  let b_s = @m_taylor.dest_vector(b_tm)
  let c_s = @m_taylor.dest_vector(c_tm)
  let d_s = @m_taylor.dest_vector(d_tm)
  let t77 = @lib.array_get(subset_interval_thms_array(), @lib.int64_to_int(n))
  let t75 = @lib.zip(d_s, d_vars)
  let t72 = @lib.zip(c_s, c_vars)
  let t69 = @lib.zip(b_s, b_vars)
  let t67 = @lib.zip(a_s, a_vars)
  let th0 = (fn(x74 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x71 : @kernel.Thm) -> @kernel.Thm raise {
      ((x68 : @kernel.Thm) => @kernel.inst_rule(t67, x68))(((x70 : @kernel.Thm) => @kernel.inst_rule(t69, x70))(x71))
    })(((x73 : @kernel.Thm) => @kernel.inst_rule(t72, x73))(x74))
  })(((x76 : @kernel.Thm) => @kernel.inst_rule(t75, x76))(t77))
  let prove_le : (@kernel.Term) -> @kernel.Thm raise = fn(x78 : @kernel.Term) -> @kernel.Thm raise {
    let tm = x78
    let (ltm, rtm) = @basics.dest_binop(@misc_vars.le_op_real(), tm)
    @bool.eqt_elim(@arith_float.float_le_v1(ltm)(rtm))
  }
  let hyp_ths = @lib.map(prove_le, @kernel.hyp(th0))
  @lib.itlist(fn(x79 : @kernel.Thm, x80 : @kernel.Thm) -> @kernel.Thm raise {
    let hyp_th = x79
    let th = x80
    @misc_functions.my_prove_hyp(hyp_th, th)
  }, hyp_ths, th0)
}

///|
/// M_RESTRICT_RIGHT_LEMMA
fn step_7() -> Unit raise {
  let t109 = @simp.asm_rewrite_tac(@list.List([@realax.real_le_refl()]))
  let t108 = @tactics.repeat_tac(@tactics.first_assum(fn(x106 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    fn(x107 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      ((x104 : @kernel.Thm, x105 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x104, x105))(x106, x107)
    }
  }))
  let t102 = @simp.asm_rewrite_tac(@list.List([]))
  let t101 = @tactics.pop_assum(fn(x99 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x99
    @simp.rewrite_tac(@list.List([@equal.sym(th)]))
  })
  let t95 = @term_syntax.parse_term("(j : Num)")
  let t98 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x97 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x92 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s93 = @tactics.mp_tac(x92)
      fn(x94 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s93(x94)
      }
    })(((x96 : @kernel.Thm) => @bool.spec(t95, x96))(x97))
  }))
  let t103 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@realax.real_le_refl()])), t98), t101), t102), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t91 = @class.asm_cases_tac(@term_syntax.parse_term("(i : Num) == (j : Num)"))
  let t88 = @simp.asm_rewrite_tac(@list.List([]))
  let t89 = @tactics.repeat_tac(@tactics.then_tac(@tactics.first_assum(fn(x86 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    fn(x87 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      ((x84 : @kernel.Thm, x85 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x84, x85))(x86, x87)
    }
  }), t88))
  let t83 = @list.List([@simp.asm_rewrite_tac(@list.List([@realax.real_le_refl(), @real.real_sub_refl(), @realax.real_max()])), @tactics.all_tac])
  let t82 = @class.asm_cases_tac(@term_syntax.parse_term("(i : Num) == (j : Num)"))
  let t90 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t82), t83), t89), @tactics.all_tac])
  let t81 = @tactics.repeat_tac(@tactics.gen_tac)
  let t110 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.m_cell_domain(), @vectors.subset_interval(), @equal.gsym(@iterate.in_numseg())])), t81), @tactics.strip_tac), @tactics.conj_tac), t90), @tactics.disch_tac), @tactics.gen_tac), @tactics.disch_tac), t91), t103), t108), t109)
  m_restrict_right_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ j : Num, ∀ x : Cart[Real, N], ∀ z : Cart[Real, N], ∀ y : Cart[Real, N], ∀ w : Cart[Real, N], ∀ u : Cart[Real, N], ∀ y' : Cart[Real, N], ∀ w' : Cart[Real, N], (m_cell_domain : ((Cart[Real, N], Cart[Real, N]), Cart[Real, N], Cart[Real, N]) -> Bool)((x, z), y, w) && (∀ i : Num, (IN : (Num, (Num) -> Bool) -> Bool)(i, op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)))) → !(i == j) → (op_dollar : (Cart[Real, N], Num) -> Real)(u, i) == (op_dollar : (Cart[Real, N], Num) -> Real)(x, i) && (op_dollar : (Cart[Real, N], Num) -> Real)(y', i) == (op_dollar : (Cart[Real, N], Num) -> Real)(y, i) && (op_dollar : (Cart[Real, N], Num) -> Real)(w', i) == (op_dollar : (Cart[Real, N], Num) -> Real)(w, i)) && (op_dollar : (Cart[Real, N], Num) -> Real)(u, j) == (op_dollar : (Cart[Real, N], Num) -> Real)(z, j) && (op_dollar : (Cart[Real, N], Num) -> Real)(y', j) == (op_dollar : (Cart[Real, N], Num) -> Real)(z, j) && (op_dollar : (Cart[Real, N], Num) -> Real)(w', j) == real_of_num(0) → (m_cell_domain : ((Cart[Real, N], Cart[Real, N]), Cart[Real, N], Cart[Real, N]) -> Bool)((u, z), y', w') && (SUBSET : ((Cart[Real, N]) -> Bool, (Cart[Real, N]) -> Bool) -> Bool)((interval : (List[(Cart[Real, N], Cart[Real, N])], Cart[Real, N]) -> Bool)([(u, z)]), (interval : (List[(Cart[Real, N], Cart[Real, N])], Cart[Real, N]) -> Bool)([(x, z)]))"), t110))
}

///|
let m_restrict_right_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("M_RESTRICT_RIGHT_LEMMA")

///|
/// `M_verifier.M_RESTRICT_RIGHT_LEMMA`
pub fn m_restrict_right_lemma() -> @kernel.Thm {
  m_restrict_right_lemma_c.get()
}

///|
/// M_RESTRICT_LEFT_LEMMA
fn step_8() -> Unit raise {
  let t139 = @simp.asm_rewrite_tac(@list.List([@realax.real_le_refl()]))
  let t138 = @tactics.repeat_tac(@tactics.first_assum(fn(x136 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    fn(x137 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      ((x134 : @kernel.Thm, x135 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x134, x135))(x136, x137)
    }
  }))
  let t132 = @simp.asm_rewrite_tac(@list.List([]))
  let t131 = @tactics.pop_assum(fn(x129 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x129
    @simp.rewrite_tac(@list.List([@equal.sym(th)]))
  })
  let t125 = @term_syntax.parse_term("(j : Num)")
  let t128 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x127 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x122 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s123 = @tactics.mp_tac(x122)
      fn(x124 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s123(x124)
      }
    })(((x126 : @kernel.Thm) => @bool.spec(t125, x126))(x127))
  }))
  let t133 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@realax.real_le_refl()])), t128), t131), t132), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t121 = @class.asm_cases_tac(@term_syntax.parse_term("(i : Num) == (j : Num)"))
  let t118 = @simp.asm_rewrite_tac(@list.List([]))
  let t119 = @tactics.repeat_tac(@tactics.then_tac(@tactics.first_assum(fn(x116 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    fn(x117 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      ((x114 : @kernel.Thm, x115 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x114, x115))(x116, x117)
    }
  }), t118))
  let t113 = @list.List([@simp.asm_rewrite_tac(@list.List([@realax.real_le_refl(), @real.real_sub_refl(), @realax.real_max()])), @tactics.all_tac])
  let t112 = @class.asm_cases_tac(@term_syntax.parse_term("(i : Num) == (j : Num)"))
  let t120 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t112), t113), t119), @tactics.all_tac])
  let t111 = @tactics.repeat_tac(@tactics.gen_tac)
  let t140 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.m_cell_domain(), @vectors.subset_interval(), @equal.gsym(@iterate.in_numseg())])), t111), @tactics.strip_tac), @tactics.conj_tac), t120), @tactics.disch_tac), @tactics.gen_tac), @tactics.disch_tac), t121), t133), t138), t139)
  m_restrict_left_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ j : Num, ∀ x : Cart[Real, N], ∀ z : Cart[Real, N], ∀ y : Cart[Real, N], ∀ w : Cart[Real, N], ∀ u : Cart[Real, N], ∀ y' : Cart[Real, N], ∀ w' : Cart[Real, N], (m_cell_domain : ((Cart[Real, N], Cart[Real, N]), Cart[Real, N], Cart[Real, N]) -> Bool)((x, z), y, w) && (∀ i : Num, (IN : (Num, (Num) -> Bool) -> Bool)(i, op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)))) → !(i == j) → (op_dollar : (Cart[Real, N], Num) -> Real)(u, i) == (op_dollar : (Cart[Real, N], Num) -> Real)(z, i) && (op_dollar : (Cart[Real, N], Num) -> Real)(y', i) == (op_dollar : (Cart[Real, N], Num) -> Real)(y, i) && (op_dollar : (Cart[Real, N], Num) -> Real)(w', i) == (op_dollar : (Cart[Real, N], Num) -> Real)(w, i)) && (op_dollar : (Cart[Real, N], Num) -> Real)(u, j) == (op_dollar : (Cart[Real, N], Num) -> Real)(x, j) && (op_dollar : (Cart[Real, N], Num) -> Real)(y', j) == (op_dollar : (Cart[Real, N], Num) -> Real)(x, j) && (op_dollar : (Cart[Real, N], Num) -> Real)(w', j) == real_of_num(0) → (m_cell_domain : ((Cart[Real, N], Cart[Real, N]), Cart[Real, N], Cart[Real, N]) -> Bool)((x, u), y', w') && (SUBSET : ((Cart[Real, N]) -> Bool, (Cart[Real, N]) -> Bool) -> Bool)((interval : (List[(Cart[Real, N], Cart[Real, N])], Cart[Real, N]) -> Bool)([(x, u)]), (interval : (List[(Cart[Real, N], Cart[Real, N])], Cart[Real, N]) -> Bool)([(x, z)]))"), t140))
}

///|
let m_restrict_left_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("M_RESTRICT_LEFT_LEMMA")

///|
/// `M_verifier.M_RESTRICT_LEFT_LEMMA`
pub fn m_restrict_left_lemma() -> @kernel.Thm {
  m_restrict_left_lemma_c.get()
}

///|
/// `gen_restrict_lemma`
pub fn gen_restrict_lemma(x141 : Int64, x142 : Int64, x143 : Bool) -> @kernel.Thm raise {
  let n = x141
  let j = x142
  let left_flag = x143
  let xs = mk_real_vars(n, "x")
  let zs = mk_real_vars(n, "z")
  let ys = mk_real_vars(n, "y")
  let ws = mk_real_vars(n, "w")
  let j_tm = @nums.mk_small_numeral(j)
  let (a, b) = if left_flag {
    (zs, xs)
  } else {
    (xs, zs)
  }
  let x_tm = @m_taylor.mk_vector_list(xs)
  let z_tm = @m_taylor.mk_vector_list(zs)
  let y_tm = @m_taylor.mk_vector_list(ys)
  let w_tm = @m_taylor.mk_vector_list(ws)
  let u_tm = @m_taylor.mk_vector_list(@lib.map(fn(x144 : Int64) -> @kernel.Term raise {
    let i = x144
    let t145 = @lib.int64_to_int((i - 1L))
    @lib.list_nth(if (i == j) {
      b
    } else {
      a
    }, t145)
  }, @lib.range(1L, n)))
  let y_p_tm = @m_taylor.mk_vector_list(@lib.map(fn(x146 : Int64) -> @kernel.Term raise {
    let i_1 = x146
    let t147 = @lib.int64_to_int((i_1 - 1L))
    @lib.list_nth(if (i_1 == j) {
      b
    } else {
      ys
    }, t147)
  }, @lib.range(1L, n)))
  let w_p_tm = @m_taylor.mk_vector_list(@lib.map(fn(x148 : Int64) -> @kernel.Term raise {
    let i_2 = x148
    if (i_2 == j) {
      @term_syntax.parse_term("real_of_num(0)")
    } else {
      @lib.list_nth(ws, @lib.int64_to_int((i_2 - 1L)))
    }
  }, @lib.range(1L, n)))
  let t150 = if left_flag {
    m_restrict_left_lemma()
  } else {
    m_restrict_right_lemma()
  }
  let th0 = @bool.spec_all(((x149 : @kernel.Thm) => @bool.ispecl(@list.List([j_tm, x_tm, z_tm, y_tm, w_tm, u_tm, y_p_tm, w_p_tm]), x149))(t150))
  let t151 = @m_taylor.gen_in_interval(n)
  let th1 = @simp.rewrite_rule(@list.List([@lib.array_get(@m_taylor.dimindex_array(), @lib.int64_to_int(n)), @iterate.in_numseg(), t151, @calc_num.arith()]))(th0)
  let th2 = @simp.rewrite_rule(@lib.array_to_list(@lib.array_get(@m_taylor.comp_thms_array(), @lib.int64_to_int(n))))(th1)
  @m_taylor.my_rule_float(th2)
}

///|
/// left_restrict_thms_array
fn step_9() -> Unit raise {
  left_restrict_thms_array_c.set(@lib.array_init((@m_taylor.max_dim() + 1L), fn(x152 : Int64) -> FixedArray[@kernel.Thm] raise {
    let n = x152
    @lib.array_init((n + 1L), fn(x153 : Int64) -> @kernel.Thm raise {
      let j = x153
      if (j < 1L) {
        @bool.truth()
      } else {
        gen_restrict_lemma(n, j, true)
      }
    })
  }))
}

///|
let left_restrict_thms_array_c : @lib.Cell[FixedArray[FixedArray[@kernel.Thm]]] = @lib.Cell::new("left_restrict_thms_array")

///|
/// `M_verifier.left_restrict_thms_array`
pub fn left_restrict_thms_array() -> FixedArray[FixedArray[@kernel.Thm]] {
  left_restrict_thms_array_c.get()
}

///|
/// right_restrict_thms_array
fn step_10() -> Unit raise {
  right_restrict_thms_array_c.set(@lib.array_init((@m_taylor.max_dim() + 1L), fn(x154 : Int64) -> FixedArray[@kernel.Thm] raise {
    let n = x154
    @lib.array_init((n + 1L), fn(x155 : Int64) -> @kernel.Thm raise {
      let j = x155
      if (j < 1L) {
        @bool.truth()
      } else {
        gen_restrict_lemma(n, j, false)
      }
    })
  }))
}

///|
let right_restrict_thms_array_c : @lib.Cell[FixedArray[FixedArray[@kernel.Thm]]] = @lib.Cell::new("right_restrict_thms_array")

///|
/// `M_verifier.right_restrict_thms_array`
pub fn right_restrict_thms_array() -> FixedArray[FixedArray[@kernel.Thm]] {
  right_restrict_thms_array_c.get()
}

///|
/// m_cell_pass
fn step_11() -> Unit raise {
  m_cell_pass_c.set(@pair.new_definition(@term_syntax.parse_term("(m_cell_pass : ((Cart[Real, _]) -> Real, (Cart[Real, _], Cart[Real, _])) -> Bool)((f : (Cart[Real, _]) -> Real), (domain : (Cart[Real, _], Cart[Real, _]))) == (∀ x : Cart[Real, _], IN(x, interval([domain])) → f(x) < real_of_num(0))")))
}

///|
let m_cell_pass_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("m_cell_pass")

///|
/// `M_verifier.m_cell_pass`
pub fn m_cell_pass() -> @kernel.Thm {
  m_cell_pass_c.get()
}

///|
/// m_cell_list_pass
fn step_12() -> Unit raise {
  m_cell_list_pass_c.set(@pair.new_definition(@term_syntax.parse_term("(m_cell_list_pass : (List[(Cart[Real, N]) -> Real], (Cart[Real, N], Cart[Real, N])) -> Bool)((fs : List[(Cart[Real, N]) -> Real]), (domain : (Cart[Real, N], Cart[Real, N]))) == (∀ x : Cart[Real, N], IN(x, interval([domain])) → ITLIST((f : (Cart[Real, N]) -> Real) => (r : Bool) => f(x) < real_of_num(0) || r, fs, false))")))
}

///|
let m_cell_list_pass_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("m_cell_list_pass")

///|
/// `M_verifier.m_cell_list_pass`
pub fn m_cell_list_pass() -> @kernel.Thm {
  m_cell_list_pass_c.get()
}

///|
/// `dest_m_cell_pass`
pub fn dest_m_cell_pass(x156 : @kernel.Term) -> ((@kernel.Term, @kernel.Term)) raise {
  let pass_tm = x156
  let (ltm, domain) = @kernel.dest_comb(pass_tm)
  (@kernel.rand(ltm), domain)
}

///|
/// `dest_m_cell_list_pass`
pub fn dest_m_cell_list_pass(x157 : @kernel.Term) -> ((@list.List[@kernel.Term], @kernel.Term)) raise {
  let pass_tm = x157
  let (ltm, domain) = @kernel.dest_comb(pass_tm)
  (@basics.dest_list(@kernel.rand(ltm)), domain)
}

///|
/// M_CELL_PASS_EQ_LIST_PASS1
fn step_13() -> Unit raise {
  let t158 = @simp.rewrite_tac(@list.List([m_cell_pass(), m_cell_list_pass(), @lists.itlist()]))
  m_cell_pass_eq_list_pass1_c.set(@tactics.prove(@term_syntax.parse_term("m_cell_pass((f : (Cart[Real, _]) -> Real), (domain : (Cart[Real, _], Cart[Real, _]))) == m_cell_list_pass([f], domain)"), t158))
}

///|
let m_cell_pass_eq_list_pass1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("M_CELL_PASS_EQ_LIST_PASS1")

///|
/// `M_verifier.M_CELL_PASS_EQ_LIST_PASS1`
pub fn m_cell_pass_eq_list_pass1() -> @kernel.Thm {
  m_cell_pass_eq_list_pass1_c.get()
}

///|
/// M_CELL_PASS_IMP_LIST_PASS1
fn step_14() -> Unit raise {
  let t159 = @simp.rewrite_tac(@list.List([m_cell_pass_eq_list_pass1()]))
  m_cell_pass_imp_list_pass1_c.set(@tactics.prove(@term_syntax.parse_term("m_cell_pass((f : (Cart[Real, _]) -> Real), (domain : (Cart[Real, _], Cart[Real, _]))) → m_cell_list_pass([f], domain)"), t159))
}

///|
let m_cell_pass_imp_list_pass1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("M_CELL_PASS_IMP_LIST_PASS1")

///|
/// `M_verifier.M_CELL_PASS_IMP_LIST_PASS1`
pub fn m_cell_pass_imp_list_pass1() -> @kernel.Thm {
  m_cell_pass_imp_list_pass1_c.get()
}

///|
/// M_CELL_PASS_LEMMA
fn step_15() -> Unit raise {
  let t165 = @simp.asm_rewrite_tac(@list.List([]))
  let t164 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t163 = @simp.asm_rewrite_tac(@list.List([]))
  let t162 = @tactics.exists_tac(@term_syntax.parse_term("(hi : Real)"))
  let t161 = @tactics.match_mp_tac(@realarith.real_let_trans())
  let t160 = @tactics.repeat_tac(@tactics.strip_tac)
  let t166 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([m_cell_pass()])), t160), t161), t162), t163), t164), t165)
  m_cell_pass_lemma_c.set(@tactics.prove(@term_syntax.parse_term("(∀ x : Cart[Real, _], IN(x, interval([(domain : (Cart[Real, _], Cart[Real, _]))])) → (f : (Cart[Real, _]) -> Real)(x) <= (hi : Real)) && (hi < real_of_num(0)) == true → m_cell_pass(f, domain)"), t166))
}

///|
let m_cell_pass_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("M_CELL_PASS_LEMMA")

///|
/// `M_verifier.M_CELL_PASS_LEMMA`
pub fn m_cell_pass_lemma() -> @kernel.Thm {
  m_cell_pass_lemma_c.get()
}

///|
/// M_CELL_LIST_PASS1_LEMMA
fn step_16() -> Unit raise {
  let t172 = @simp.rewrite_tac(@list.List([m_cell_pass_eq_list_pass1()]))
  let t170 = @drule.match_mp(m_cell_pass_lemma())
  let t173 = @tactics.then_tac(@tactics.disch_then(fn(x171 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x167 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s168 = @tactics.mp_tac(x167)
      fn(x169 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s168(x169)
      }
    })(t170(x171))
  }), t172)
  m_cell_list_pass1_lemma_c.set(@tactics.prove(@term_syntax.parse_term("(∀ x : Cart[Real, _], IN(x, interval([(domain : (Cart[Real, _], Cart[Real, _]))])) → (f : (Cart[Real, _]) -> Real)(x) <= (hi : Real)) && (hi < real_of_num(0)) == true → m_cell_list_pass([f], domain)"), t173))
}

///|
let m_cell_list_pass1_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("M_CELL_LIST_PASS1_LEMMA")

///|
/// `M_verifier.M_CELL_LIST_PASS1_LEMMA`
pub fn m_cell_list_pass1_lemma() -> @kernel.Thm {
  m_cell_list_pass1_lemma_c.get()
}

///|
/// M_CELL_PASS_LEMMA'
fn step_17() -> Unit raise {
  m_cell_pass_lemma_p_c.set(@m_taylor.my_rule(m_cell_pass_lemma()))
}

///|
let m_cell_pass_lemma_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("M_CELL_PASS_LEMMA'")

///|
/// `M_verifier.M_CELL_PASS_LEMMA'`
pub fn m_cell_pass_lemma_p() -> @kernel.Thm {
  m_cell_pass_lemma_p_c.get()
}

///|
/// M_CELL_LIST_PASS1_LEMMA'
fn step_18() -> Unit raise {
  m_cell_list_pass1_lemma_p_c.set(@m_taylor.my_rule(m_cell_list_pass1_lemma()))
}

///|
let m_cell_list_pass1_lemma_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("M_CELL_LIST_PASS1_LEMMA'")

///|
/// `M_verifier.M_CELL_LIST_PASS1_LEMMA'`
pub fn m_cell_list_pass1_lemma_p() -> @kernel.Thm {
  m_cell_list_pass1_lemma_p_c.get()
}

///|
/// M_CELL_PASS_INTERVAL_LEMMA'
fn step_19() -> Unit raise {
  let t176 = @simp.asm_simp_tac(@list.List([]))
  let t175 = @tactics.match_mp_tac(m_cell_pass_lemma())
  let t177 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith()])), @tactics.strip_tac), t175), t176)
  let t178 = (@term_syntax.parse_term("(∀ x : Cart[Real, _], IN(x, interval([(domain : (Cart[Real, _], Cart[Real, _]))])) → interval_arith((f : (Cart[Real, _]) -> Real)(x), ((lo : Real), (hi : Real)))) && hi < real_of_num(0) → m_cell_pass(f, domain)"), t177)
  m_cell_pass_interval_lemma_p_c.set(@m_taylor.my_rule((fn(x174 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x174.0, x174.1)
  })(t178)))
}

///|
let m_cell_pass_interval_lemma_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("M_CELL_PASS_INTERVAL_LEMMA'")

///|
/// `M_verifier.M_CELL_PASS_INTERVAL_LEMMA'`
pub fn m_cell_pass_interval_lemma_p() -> @kernel.Thm {
  m_cell_pass_interval_lemma_p_c.get()
}

///|
/// M_CELL_LIST_PASS1_INTERVAL_LEMMA'
fn step_20() -> Unit raise {
  let t181 = @simp.asm_simp_tac(@list.List([]))
  let t180 = @tactics.match_mp_tac(m_cell_list_pass1_lemma())
  let t182 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith()])), @tactics.strip_tac), t180), t181)
  let t183 = (@term_syntax.parse_term("(∀ x : Cart[Real, _], IN(x, interval([(domain : (Cart[Real, _], Cart[Real, _]))])) → interval_arith((f : (Cart[Real, _]) -> Real)(x), ((lo : Real), (hi : Real)))) && hi < real_of_num(0) → m_cell_list_pass([f], domain)"), t182)
  m_cell_list_pass1_interval_lemma_p_c.set(@m_taylor.my_rule((fn(x179 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x179.0, x179.1)
  })(t183)))
}

///|
let m_cell_list_pass1_interval_lemma_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("M_CELL_LIST_PASS1_INTERVAL_LEMMA'")

///|
/// `M_verifier.M_CELL_LIST_PASS1_INTERVAL_LEMMA'`
pub fn m_cell_list_pass1_interval_lemma_p() -> @kernel.Thm {
  m_cell_list_pass1_interval_lemma_p_c.get()
}

///|
/// `m_taylor_cell_pass`
pub fn m_taylor_cell_pass(x184 : Int64, x185 : Int64, x186 : @kernel.Thm) -> @kernel.Thm raise {
  let n = x184
  let pp = x185
  let m_taylor_th = x186
  let upper_th = @m_taylor.eval_m_taylor_upper_bound(n)(pp)(m_taylor_th)
  let tm0 = (fn(x188 : @kernel.Term) -> @kernel.Term raise {
    (fn(x187 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
      x187.1
    })(@basics.dest_forall(x188))
  })((fn(x189 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x189)
  })(upper_th))
  let (int_tm, concl_tm) = @kernel.dest_comb(tm0)
  let domain_tm = (fn(x192 : @kernel.Term) -> @kernel.Term raise {
    (fn(x191 : @kernel.Term) -> @kernel.Term raise {
      (fn(x190 : @kernel.Term) -> @kernel.Term raise {
        @kernel.rand(@kernel.rator(x190))
      })(@kernel.rand(x191))
    })(@kernel.rand(x192))
  })(@kernel.rand(int_tm))
  let (ltm, hi_tm) = @kernel.dest_comb(concl_tm)
  let f_tm = @kernel.rator(@kernel.rand(ltm))
  let f_var = @kernel.mk_var("f", @kernel.type_of(f_tm))
  let domain_var = @kernel.mk_var("domain", @kernel.type_of(domain_tm))
  let hi_lt0_th = @arith_float.float_lt0_v1(hi_tm)
  if ((fn(x195 : @kernel.Term) -> String raise {
    (fn(x194 : @kernel.Term) -> String raise {
      (fn(x193 : (String, @kernel.HolType)) -> String raise {
        x193.0
      })(@kernel.dest_const(x194))
    })(@kernel.rand(x195))
  })((fn(x196 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x196)
  })(hi_lt0_th)) == "F") {
    raise Failure("m_taylor_cell_pass: hi < &0 <=> F")
  } else {
    let t202 = @lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n))
    (fn(x201 : @kernel.Thm) -> @kernel.Thm raise {
      (fn(x199 : @kernel.Thm) -> @kernel.Thm raise {
        ((x197 : @kernel.Thm) => @misc_functions.my_prove_hyp(upper_th, x197))(((x198 : @kernel.Thm) => @misc_functions.my_prove_hyp(hi_lt0_th, x198))(x199))
      })(((x200 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f_tm, f_var), (domain_tm, domain_var), (hi_tm, @misc_vars.hi_var_real())]), x200))(x201))
    })(((x203 : @kernel.Thm) => @m_taylor.inst_first_type_var(t202, x203))(m_cell_pass_lemma_p()))
  }
}

///|
/// `m_taylor_cell_list_pass`
pub fn m_taylor_cell_list_pass(x204 : Int64, x205 : Int64, x206 : @kernel.Thm) -> @kernel.Thm raise {
  let n = x204
  let pp = x205
  let m_taylor_th = x206
  let upper_th = @m_taylor.eval_m_taylor_upper_bound(n)(pp)(m_taylor_th)
  let tm0 = (fn(x208 : @kernel.Term) -> @kernel.Term raise {
    (fn(x207 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
      x207.1
    })(@basics.dest_forall(x208))
  })((fn(x209 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x209)
  })(upper_th))
  let (int_tm, concl_tm) = @kernel.dest_comb(tm0)
  let domain_tm = (fn(x212 : @kernel.Term) -> @kernel.Term raise {
    (fn(x211 : @kernel.Term) -> @kernel.Term raise {
      (fn(x210 : @kernel.Term) -> @kernel.Term raise {
        @kernel.rand(@kernel.rator(x210))
      })(@kernel.rand(x211))
    })(@kernel.rand(x212))
  })(@kernel.rand(int_tm))
  let (ltm, hi_tm) = @kernel.dest_comb(concl_tm)
  let f_tm = @kernel.rator(@kernel.rand(ltm))
  let f_var = @kernel.mk_var("f", @kernel.type_of(f_tm))
  let domain_var = @kernel.mk_var("domain", @kernel.type_of(domain_tm))
  let hi_lt0_th = @arith_float.float_lt0_v1(hi_tm)
  if ((fn(x215 : @kernel.Term) -> String raise {
    (fn(x214 : @kernel.Term) -> String raise {
      (fn(x213 : (String, @kernel.HolType)) -> String raise {
        x213.0
      })(@kernel.dest_const(x214))
    })(@kernel.rand(x215))
  })((fn(x216 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x216)
  })(hi_lt0_th)) == "F") {
    raise Failure("m_taylor_cell_list_pass: hi < &0 <=> F")
  } else {
    let t222 = @lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n))
    (fn(x221 : @kernel.Thm) -> @kernel.Thm raise {
      (fn(x219 : @kernel.Thm) -> @kernel.Thm raise {
        ((x217 : @kernel.Thm) => @misc_functions.my_prove_hyp(upper_th, x217))(((x218 : @kernel.Thm) => @misc_functions.my_prove_hyp(hi_lt0_th, x218))(x219))
      })(((x220 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f_tm, f_var), (domain_tm, domain_var), (hi_tm, @misc_vars.hi_var_real())]), x220))(x221))
    })(((x223 : @kernel.Thm) => @m_taylor.inst_first_type_var(t222, x223))(m_cell_list_pass1_lemma_p()))
  }
}

///|
/// `m_taylor_cell_pass0`
pub fn m_taylor_cell_pass0(x224 : Int64, x225 : @kernel.Thm) -> @kernel.Thm raise {
  let n = x224
  let bound_th = x225
  let tm0 = (fn(x227 : @kernel.Term) -> @kernel.Term raise {
    (fn(x226 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
      x226.1
    })(@basics.dest_forall(x227))
  })((fn(x228 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x228)
  })(bound_th))
  let (int_tm, concl_tm) = @kernel.dest_comb(tm0)
  let domain_tm = (fn(x231 : @kernel.Term) -> @kernel.Term raise {
    (fn(x230 : @kernel.Term) -> @kernel.Term raise {
      (fn(x229 : @kernel.Term) -> @kernel.Term raise {
        @kernel.rand(@kernel.rator(x229))
      })(@kernel.rand(x230))
    })(@kernel.rand(x231))
  })(@kernel.rand(int_tm))
  let (ltm, bounds_tm) = @interval_arith.dest_interval_arith(concl_tm)
  let t232 = @pair.dest_pair(bounds_tm)
  let (f_tm, (lo_tm, hi_tm)) = (@kernel.rator(ltm), t232)
  let f_var = @kernel.mk_var("f", @kernel.type_of(f_tm))
  let domain_var = @kernel.mk_var("domain", @kernel.type_of(domain_tm))
  let hi_lt0_th = try {
    @bool.eqt_elim(@arith_float.float_lt0_v1(hi_tm))
  } catch {
    Failure(_) => raise Failure("m_taylor_cell_pass0")
    e => raise e
  }
  let t238 = @lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n))
  (fn(x237 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x235 : @kernel.Thm) -> @kernel.Thm raise {
      ((x233 : @kernel.Thm) => @misc_functions.my_prove_hyp(bound_th, x233))(((x234 : @kernel.Thm) => @misc_functions.my_prove_hyp(hi_lt0_th, x234))(x235))
    })(((x236 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f_tm, f_var), (domain_tm, domain_var), (hi_tm, @misc_vars.hi_var_real()), (lo_tm, @misc_vars.lo_var_real())]), x236))(x237))
  })(((x239 : @kernel.Thm) => @m_taylor.inst_first_type_var(t238, x239))(m_cell_pass_interval_lemma_p()))
}

///|
/// `m_taylor_cell_list_pass0`
pub fn m_taylor_cell_list_pass0(x240 : Int64, x241 : @kernel.Thm) -> @kernel.Thm raise {
  let n = x240
  let bound_th = x241
  let tm0 = (fn(x243 : @kernel.Term) -> @kernel.Term raise {
    (fn(x242 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
      x242.1
    })(@basics.dest_forall(x243))
  })((fn(x244 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x244)
  })(bound_th))
  let (int_tm, concl_tm) = @kernel.dest_comb(tm0)
  let domain_tm = (fn(x247 : @kernel.Term) -> @kernel.Term raise {
    (fn(x246 : @kernel.Term) -> @kernel.Term raise {
      (fn(x245 : @kernel.Term) -> @kernel.Term raise {
        @kernel.rand(@kernel.rator(x245))
      })(@kernel.rand(x246))
    })(@kernel.rand(x247))
  })(@kernel.rand(int_tm))
  let (ltm, bounds_tm) = @interval_arith.dest_interval_arith(concl_tm)
  let t248 = @pair.dest_pair(bounds_tm)
  let (f_tm, (lo_tm, hi_tm)) = (@kernel.rator(ltm), t248)
  let f_var = @kernel.mk_var("f", @kernel.type_of(f_tm))
  let domain_var = @kernel.mk_var("domain", @kernel.type_of(domain_tm))
  let hi_lt0_th = try {
    @bool.eqt_elim(@arith_float.float_lt0_v1(hi_tm))
  } catch {
    Failure(_) => raise Failure("m_taylor_cell_list_pass0")
    e => raise e
  }
  let t254 = @lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n))
  (fn(x253 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x251 : @kernel.Thm) -> @kernel.Thm raise {
      ((x249 : @kernel.Thm) => @misc_functions.my_prove_hyp(bound_th, x249))(((x250 : @kernel.Thm) => @misc_functions.my_prove_hyp(hi_lt0_th, x250))(x251))
    })(((x252 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f_tm, f_var), (domain_tm, domain_var), (hi_tm, @misc_vars.hi_var_real()), (lo_tm, @misc_vars.lo_var_real())]), x252))(x253))
  })(((x255 : @kernel.Thm) => @m_taylor.inst_first_type_var(t254, x255))(m_cell_list_pass1_interval_lemma_p()))
}

///|
/// M_CELL_PASS_SUBDOMAIN'
fn step_21() -> Unit raise {
  let t258 = @simp.asm_simp_tac(@list.List([]))
  let t257 = @tactics.repeat_tac(@tactics.strip_tac)
  let t259 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([m_cell_pass(), @sets.subset()])), t257), t258)
  let t260 = (@term_syntax.parse_term("SUBSET(interval([(domain2 : (Cart[Real, _], Cart[Real, _]))]), interval([(domain : (Cart[Real, _], Cart[Real, _]))])) && m_cell_pass((f : (Cart[Real, _]) -> Real), domain) → m_cell_pass(f, domain2)"), t259)
  m_cell_pass_subdomain_p_c.set(@m_taylor.my_rule((fn(x256 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x256.0, x256.1)
  })(t260)))
}

///|
let m_cell_pass_subdomain_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("M_CELL_PASS_SUBDOMAIN'")

///|
/// `M_verifier.M_CELL_PASS_SUBDOMAIN'`
pub fn m_cell_pass_subdomain_p() -> @kernel.Thm {
  m_cell_pass_subdomain_p_c.get()
}

///|
/// M_CELL_LIST_PASS_SUBDOMAIN'
fn step_22() -> Unit raise {
  let t263 = @simp.asm_simp_tac(@list.List([]))
  let t262 = @tactics.repeat_tac(@tactics.strip_tac)
  let t264 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([m_cell_list_pass(), @sets.subset()])), t262), t263)
  let t265 = (@term_syntax.parse_term("SUBSET(interval([(domain2 : (Cart[Real, _], Cart[Real, _]))]), interval([(domain : (Cart[Real, _], Cart[Real, _]))])) && m_cell_list_pass((fs : List[(Cart[Real, _]) -> Real]), domain) → m_cell_list_pass(fs, domain2)"), t264)
  m_cell_list_pass_subdomain_p_c.set(@m_taylor.my_rule((fn(x261 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x261.0, x261.1)
  })(t265)))
}

///|
let m_cell_list_pass_subdomain_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("M_CELL_LIST_PASS_SUBDOMAIN'")

///|
/// `M_verifier.M_CELL_LIST_PASS_SUBDOMAIN'`
pub fn m_cell_list_pass_subdomain_p() -> @kernel.Thm {
  m_cell_list_pass_subdomain_p_c.get()
}

///|
/// `m_cell_pass_subdomain`
pub fn m_cell_pass_subdomain(x266 : @kernel.Term, x267 : @kernel.Thm) -> @kernel.Thm raise {
  let domain2_tm = x266
  let pass_th = x267
  let (f_tm, domain_tm) = dest_m_cell_pass(@kernel.concl(pass_th))
  let f_var = @kernel.mk_var("f", @kernel.type_of(f_tm))
  let domain_var = @kernel.mk_var("domain", @kernel.type_of(domain_tm))
  let domain2_var = @kernel.mk_var("domain2", @kernel.type_of(domain2_tm))
  let (a, b) = @pair.dest_pair(domain_tm)
  let (c, d) = @pair.dest_pair(domain2_tm)
  let n = @m_taylor.get_dim(a)
  let sub_th = m_subset_interval(n, a, b, c, d)
  let t273 = @lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n))
  (fn(x272 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x270 : @kernel.Thm) -> @kernel.Thm raise {
      ((x268 : @kernel.Thm) => @misc_functions.my_prove_hyp(sub_th, x268))(((x269 : @kernel.Thm) => @misc_functions.my_prove_hyp(pass_th, x269))(x270))
    })(((x271 : @kernel.Thm) => @kernel.inst_rule(@list.List([(domain_tm, domain_var), (domain2_tm, domain2_var), (f_tm, f_var)]), x271))(x272))
  })(((x274 : @kernel.Thm) => @m_taylor.inst_first_type_var(t273, x274))(m_cell_pass_subdomain_p()))
}

///|
/// `m_cell_list_pass_subdomain`
pub fn m_cell_list_pass_subdomain(x275 : @kernel.Term, x276 : @kernel.Thm) -> @kernel.Thm raise {
  let domain2_tm = x275
  let pass_th = x276
  let (fs_tm, domain_tm) = dest_m_cell_pass(@kernel.concl(pass_th))
  let fs_var = @kernel.mk_var("fs", @kernel.type_of(fs_tm))
  let domain_var = @kernel.mk_var("domain", @kernel.type_of(domain_tm))
  let domain2_var = @kernel.mk_var("domain2", @kernel.type_of(domain2_tm))
  let (a, b) = @pair.dest_pair(domain_tm)
  let (c, d) = @pair.dest_pair(domain2_tm)
  let n = @m_taylor.get_dim(a)
  let sub_th = m_subset_interval(n, a, b, c, d)
  let t282 = @lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n))
  (fn(x281 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x279 : @kernel.Thm) -> @kernel.Thm raise {
      ((x277 : @kernel.Thm) => @misc_functions.my_prove_hyp(sub_th, x277))(((x278 : @kernel.Thm) => @misc_functions.my_prove_hyp(pass_th, x278))(x279))
    })(((x280 : @kernel.Thm) => @kernel.inst_rule(@list.List([(domain_tm, domain_var), (domain2_tm, domain2_var), (fs_tm, fs_var)]), x280))(x281))
  })(((x283 : @kernel.Thm) => @m_taylor.inst_first_type_var(t282, x283))(m_cell_list_pass_subdomain_p()))
}

///|
/// GLUE_LEMMA
fn step_23() -> Unit raise {
  let t346 = @simp.asm_rewrite_tac(@list.List([]))
  let t345 = @tactics.use_then("ineq", fn(x343 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    fn(x344 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      ((x341 : @kernel.Thm, x342 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x341, x342))(x343, x344)
    }
  })
  let t340 = @simp.asm_rewrite_tac(@list.List([]))
  let t339 = @tactics.use_then("eq1", fn(x337 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    fn(x338 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      ((x335 : @kernel.Thm, x336 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x335, x336))(x337, x338)
    }
  })
  let t333 = @simp.simp_tac(@list.List([]))
  let t332 = @tactics.replicate_tac(3, @tactics.pop_assum(fn(x329 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s330 = @tactics.mp_tac(x329)
    fn(x331 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s330(x331)
    }
  }))
  let t328 = @tactics.use_then("eq_vu", fn(x326 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x326
    @simp.rewrite_tac(@list.List([@equal.sym(th)]))
  })
  let t334 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t328), t332), t333), @tactics.all_tac])
  let t325 = @class.asm_cases_tac(@term_syntax.parse_term("(i : Num) == (j : Num)"))
  let t324 = @simp.asm_rewrite_tac(@list.List([]))
  let t323 = @tactics.use_then("ineq", fn(x321 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    fn(x322 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      ((x319 : @kernel.Thm, x320 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x319, x320))(x321, x322)
    }
  })
  let t318 = @tactics.remove_then("cell2", @tactics.match_mp_tac)
  let t315 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("!((a : Real) <= (b : Real)) → b <= a")))
  let t317 = @tactics.pop_assum(fn(x316 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x312 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s313 = @tactics.assume_tac(x312)
      fn(x314 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s313(x314)
      }
    })(t315(x316))
  })
  let t310 = @simp.asm_rewrite_tac(@list.List([]))
  let t309 = @tactics.use_then("ineq", fn(x307 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    fn(x308 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      ((x305 : @kernel.Thm, x306 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x305, x306))(x307, x308)
    }
  })
  let t304 = @simp.asm_rewrite_tac(@list.List([]))
  let t303 = @tactics.use_then("eq1", fn(x301 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    fn(x302 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      ((x299 : @kernel.Thm, x300 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x299, x300))(x301, x302)
    }
  })
  let t297 = @simp.simp_tac(@list.List([]))
  let t298 = @list.List([@tactics.then_tac(@tactics.replicate_tac(3, @tactics.pop_assum(fn(x294 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s295 = @tactics.mp_tac(x294)
    fn(x296 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s295(x296)
    }
  })), t297), @tactics.all_tac])
  let t293 = @class.asm_cases_tac(@term_syntax.parse_term("(i : Num) == (j : Num)"))
  let t292 = @simp.asm_rewrite_tac(@list.List([]))
  let t291 = @tactics.use_then("ineq", fn(x289 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    fn(x290 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      ((x287 : @kernel.Thm, x288 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x287, x288))(x289, x290)
    }
  })
  let t311 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disj1_tac, @tactics.remove_then("cell1", @tactics.match_mp_tac)), @tactics.gen_tac), @tactics.disch_tac), t291), t292), t293), t298), t303), t304), t309), t310), @tactics.all_tac])
  let t286 = @class.asm_cases_tac(@term_syntax.parse_term("op_dollar((y : Cart[Real, N]), (j : Num)) <= op_dollar((v : Cart[Real, N]), j)"))
  let t285 = @ssreflect.move_(@list.List(["eq1", "eq_vu", "cell1", "cell2", "y", "ineq"]))
  let t284 = @tactics.repeat_tac(@tactics.gen_tac)
  let t347 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.in_interval()])), t284), t285), t286), t311), t317), @tactics.disj2_tac), t318), @tactics.gen_tac), @tactics.disch_tac), t323), t324), t325), t334), t339), t340), t345), t346)
  glue_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ j : Num, ∀ x : Cart[Real, N], ∀ z : Cart[Real, N], ∀ v : Cart[Real, N], ∀ u : Cart[Real, N], ∀ P : (Cart[Real, N]) -> Bool, ∀ Q : (Cart[Real, N]) -> Bool, (∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → !(i == j) → (op_dollar : (Cart[Real, N], Num) -> Real)(u, i) == (op_dollar : (Cart[Real, N], Num) -> Real)(x, i) && (op_dollar : (Cart[Real, N], Num) -> Real)(v, i) == (op_dollar : (Cart[Real, N], Num) -> Real)(z, i)) → (op_dollar : (Cart[Real, N], Num) -> Real)(v, j) == (op_dollar : (Cart[Real, N], Num) -> Real)(u, j) → (∀ p : Cart[Real, N], (IN : (Cart[Real, N], (Cart[Real, N]) -> Bool) -> Bool)(p, (interval : (List[(Cart[Real, N], Cart[Real, N])], Cart[Real, N]) -> Bool)([(x, v)])) → P(p)) → (∀ p : Cart[Real, N], (IN : (Cart[Real, N], (Cart[Real, N]) -> Bool) -> Bool)(p, (interval : (List[(Cart[Real, N], Cart[Real, N])], Cart[Real, N]) -> Bool)([(u, z)])) → Q(p)) → (∀ p : Cart[Real, N], (IN : (Cart[Real, N], (Cart[Real, N]) -> Bool) -> Bool)(p, (interval : (List[(Cart[Real, N], Cart[Real, N])], Cart[Real, N]) -> Bool)([(x, z)])) → P(p) || Q(p))"), t347))
}

///|
let glue_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GLUE_LEMMA")

///|
/// `M_verifier.GLUE_LEMMA`
pub fn glue_lemma() -> @kernel.Thm {
  glue_lemma_c.get()
}

///|
/// M_CELL_PASS_GLUE_LEMMA
fn step_24() -> Unit raise {
  let t363 = @simp.rewrite_tac(@list.List([]))
  let t358 = @term_syntax.parse_term("(x : Cart[Real, N]) => (f : (Cart[Real, N]) -> Real)(x) < real_of_num(0)")
  let t359 = @list.List([@term_syntax.parse_term("(x : Cart[Real, N]) => (f : (Cart[Real, N]) -> Real)(x) < real_of_num(0)"), t358])
  let t362 = @tactics.disch_then(fn(x361 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x355 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s356 = @tactics.mp_tac(x355)
      fn(x357 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s356(x357)
      }
    })(((x360 : @kernel.Thm) => @bool.specl(t359, x360))(x361))
  })
  let t352 = @drule.match_mp(glue_lemma())
  let t354 = @tactics.disch_then(fn(x353 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x349 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s350 = @tactics.mp_tac(x349)
      fn(x351 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s350(x351)
      }
    })(t352(x353))
  })
  let t348 = @simp.rewrite_tac(@list.List([m_cell_pass()]))
  let t364 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t348), t354), t362), t363)
  m_cell_pass_glue_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ j : Num, ∀ x : Cart[Real, N], ∀ z : Cart[Real, N], ∀ v : Cart[Real, N], ∀ u : Cart[Real, N], ∀ f : (Cart[Real, N]) -> Real, (∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → !(i == j) → (op_dollar : (Cart[Real, N], Num) -> Real)(u, i) == (op_dollar : (Cart[Real, N], Num) -> Real)(x, i) && (op_dollar : (Cart[Real, N], Num) -> Real)(v, i) == (op_dollar : (Cart[Real, N], Num) -> Real)(z, i)) → (op_dollar : (Cart[Real, N], Num) -> Real)(v, j) == (op_dollar : (Cart[Real, N], Num) -> Real)(u, j) → (m_cell_pass : ((Cart[Real, N]) -> Real, (Cart[Real, N], Cart[Real, N])) -> Bool)(f, (x, v)) → (m_cell_pass : ((Cart[Real, N]) -> Real, (Cart[Real, N], Cart[Real, N])) -> Bool)(f, (u, z)) → (m_cell_pass : ((Cart[Real, N]) -> Real, (Cart[Real, N], Cart[Real, N])) -> Bool)(f, (x, z))"), t364))
}

///|
let m_cell_pass_glue_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("M_CELL_PASS_GLUE_LEMMA")

///|
/// `M_verifier.M_CELL_PASS_GLUE_LEMMA`
pub fn m_cell_pass_glue_lemma() -> @kernel.Thm {
  m_cell_pass_glue_lemma_c.get()
}

///|
/// ITLIST_DISJ_APPEND
fn step_25() -> Unit raise {
  let t366 = @simp.asm_rewrite_tac(@list.List([@lists.itlist(), @theorems.disj_aci()]))
  let t365 = @simp.rewrite_tac(@list.List([@lists.append(), @lists.itlist(), @lists.append_nil()]))
  let t367 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @lists.list_induct_tac), @lists.list_induct_tac), t365), t366)
  itlist_disj_append_c.set(@tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Bool, ∀ l1 : List[_], ∀ l2 : List[_], ITLIST((a : _) => (r : Bool) => P(a) || r, APPEND(l1, l2), false) == (ITLIST((a : _) => (r : Bool) => P(a) || r, l1, false) || ITLIST((a : _) => (r : Bool) => P(a) || r, l2, false))"), t367))
}

///|
let itlist_disj_append_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ITLIST_DISJ_APPEND")

///|
/// `M_verifier.ITLIST_DISJ_APPEND`
pub fn itlist_disj_append() -> @kernel.Thm {
  itlist_disj_append_c.get()
}

///|
/// M_CELL_LIST_PASS_GLUE_LEMMA
fn step_26() -> Unit raise {
  let t368 = @simp.rewrite_tac(@list.List([m_cell_list_pass(), itlist_disj_append()]))
  let t370 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t368), (x369 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.apply_tac(glue_lemma(), x369))
  m_cell_list_pass_glue_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ j : Num, ∀ x : Cart[Real, N], ∀ z : Cart[Real, N], ∀ v : Cart[Real, N], ∀ u : Cart[Real, N], ∀ fs1 : List[(Cart[Real, N]) -> Real], ∀ fs2 : List[(Cart[Real, N]) -> Real], (∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → !(i == j) → (op_dollar : (Cart[Real, N], Num) -> Real)(u, i) == (op_dollar : (Cart[Real, N], Num) -> Real)(x, i) && (op_dollar : (Cart[Real, N], Num) -> Real)(v, i) == (op_dollar : (Cart[Real, N], Num) -> Real)(z, i)) → (op_dollar : (Cart[Real, N], Num) -> Real)(v, j) == (op_dollar : (Cart[Real, N], Num) -> Real)(u, j) → (m_cell_list_pass : (List[(Cart[Real, N]) -> Real], (Cart[Real, N], Cart[Real, N])) -> Bool)(fs1, (x, v)) → (m_cell_list_pass : (List[(Cart[Real, N]) -> Real], (Cart[Real, N], Cart[Real, N])) -> Bool)(fs2, (u, z)) → (m_cell_list_pass : (List[(Cart[Real, N]) -> Real], (Cart[Real, N], Cart[Real, N])) -> Bool)((APPEND : (List[(Cart[Real, N]) -> Real], List[(Cart[Real, N]) -> Real]) -> List[(Cart[Real, N]) -> Real])(fs1, fs2), (x, z))"), t370))
}

///|
let m_cell_list_pass_glue_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("M_CELL_LIST_PASS_GLUE_LEMMA")

///|
/// `M_verifier.M_CELL_LIST_PASS_GLUE_LEMMA`
pub fn m_cell_list_pass_glue_lemma() -> @kernel.Thm {
  m_cell_list_pass_glue_lemma_c.get()
}

///|
/// `gen_glue_lemma`
pub fn gen_glue_lemma(x371 : Int64, x372 : Int64) -> ((@kernel.Thm, @kernel.Thm)) raise {
  let n = x371
  let j = x372
  let mk_vars : (String) -> @list.List[@kernel.Term] raise = fn(x373 : String) -> @list.List[@kernel.Term] raise {
    let name = x373
    @lib.map(fn(x374 : Int64) -> @kernel.Term raise {
      let i = x374
      @kernel.mk_var((name + Int64::to_string(i)), @misc_vars.real_ty())
    }, @lib.range(1L, n))
  }
  let xs = mk_vars("x")
  let zs = mk_vars("z")
  let t_var = @kernel.mk_var("t", @misc_vars.real_ty())
  let j_tm = @nums.mk_small_numeral(j)
  let x_tm = @m_taylor.mk_vector_list(xs)
  let z_tm = @m_taylor.mk_vector_list(zs)
  let v_tm = @m_taylor.mk_vector_list(@lib.map(fn(x375 : Int64) -> @kernel.Term raise {
    let i_1 = x375
    if (i_1 == j) {
      t_var
    } else {
      @lib.list_nth(zs, @lib.int64_to_int((i_1 - 1L)))
    }
  }, @lib.range(1L, n)))
  let u_tm = @m_taylor.mk_vector_list(@lib.map(fn(x376 : Int64) -> @kernel.Term raise {
    let i_2 = x376
    if (i_2 == j) {
      t_var
    } else {
      @lib.list_nth(xs, @lib.int64_to_int((i_2 - 1L)))
    }
  }, @lib.range(1L, n)))
  let gen_th : (@kernel.Thm) -> @kernel.Thm raise = fn(x377 : @kernel.Thm) -> @kernel.Thm raise {
    let lemma = x377
    let th0 = @bool.spec_all(((x378 : @kernel.Thm) => @bool.ispecl(@list.List([j_tm, x_tm, z_tm, v_tm, u_tm]), x378))(lemma))
    let t379 = @m_taylor.gen_in_interval(n)
    let th1 = @simp.rewrite_rule(@list.List([@lib.array_get(@m_taylor.dimindex_array(), @lib.int64_to_int(n)), t379, @calc_num.arith()]))(th0)
    let th2 = @simp.rewrite_rule(@lib.array_to_list(@lib.array_get(@m_taylor.comp_thms_array(), @lib.int64_to_int(n))))(th1)
    @m_taylor.my_rule(th2)
  }
  let t380 = gen_th(m_cell_list_pass_glue_lemma())
  (gen_th(m_cell_pass_glue_lemma()), t380)
}

///|
/// glue_thms_array
fn step_27() -> Unit raise {
  glue_thms_array_c.set(@lib.array_init((@m_taylor.max_dim() + 1L), fn(x381 : Int64) -> FixedArray[(@kernel.Thm, @kernel.Thm)] raise {
    let n = x381
    @lib.array_init((n + 1L), fn(x382 : Int64) -> (@kernel.Thm, @kernel.Thm) raise {
      let j = x382
      if (j < 1L) {
        (@bool.truth(), @bool.truth())
      } else {
        gen_glue_lemma(n, j)
      }
    })
  }))
}

///|
let glue_thms_array_c : @lib.Cell[FixedArray[FixedArray[(@kernel.Thm, @kernel.Thm)]]] = @lib.Cell::new("glue_thms_array")

///|
/// `M_verifier.glue_thms_array`
pub fn glue_thms_array() -> FixedArray[FixedArray[(@kernel.Thm, @kernel.Thm)]] {
  glue_thms_array_c.get()
}

///|
/// CELL_LIST_PASS_ACC_INTRO
fn step_28() -> Unit raise {
  let t383 = @simp.rewrite_tac(@list.List([@lists.append_nil()]))
  cell_list_pass_acc_intro_c.set(@tactics.prove(@term_syntax.parse_term("m_cell_list_pass((fs1 : List[(Cart[Real, _]) -> Real]), (domain : (Cart[Real, _], Cart[Real, _]))) == m_cell_list_pass(APPEND(fs1, NIL), domain)"), t383))
}

///|
let cell_list_pass_acc_intro_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CELL_LIST_PASS_ACC_INTRO")

///|
/// `M_verifier.CELL_LIST_PASS_ACC_INTRO`
pub fn cell_list_pass_acc_intro() -> @kernel.Thm {
  cell_list_pass_acc_intro_c.get()
}

///|
/// CELL_LIST_PASS_ACC_ELIM
fn step_29() -> Unit raise {
  cell_list_pass_acc_elim_c.set(@equal.sym(cell_list_pass_acc_intro()))
}

///|
let cell_list_pass_acc_elim_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CELL_LIST_PASS_ACC_ELIM")

///|
/// `M_verifier.CELL_LIST_PASS_ACC_ELIM`
pub fn cell_list_pass_acc_elim() -> @kernel.Thm {
  cell_list_pass_acc_elim_c.get()
}

///|
/// CELL_LIST_PASS_ACC_REV
fn step_30() -> Unit raise {
  let t384 = @simp.rewrite_tac(@list.List([m_cell_list_pass(), itlist_disj_append(), @lists.itlist(), @theorems.disj_aci()]))
  cell_list_pass_acc_rev_c.set(@tactics.prove(@term_syntax.parse_term("m_cell_list_pass(APPEND((acc : List[(Cart[Real, _]) -> Real]), CONS((h : (Cart[Real, _]) -> Real), (fs2 : List[(Cart[Real, _]) -> Real]))), (domain : (Cart[Real, _], Cart[Real, _]))) == m_cell_list_pass(APPEND(CONS(h, acc), fs2), domain)"), t384))
}

///|
let cell_list_pass_acc_rev_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CELL_LIST_PASS_ACC_REV")

///|
/// `M_verifier.CELL_LIST_PASS_ACC_REV`
pub fn cell_list_pass_acc_rev() -> @kernel.Thm {
  cell_list_pass_acc_rev_c.get()
}

///|
/// CELL_LIST_PASS_NIL1
fn step_31() -> Unit raise {
  let t385 = @simp.rewrite_tac(@list.List([@lists.append()]))
  cell_list_pass_nil1_c.set(@tactics.prove(@term_syntax.parse_term("m_cell_list_pass(APPEND(APPEND(NIL, (fs2 : List[(Cart[Real, _]) -> Real])), (acc : List[(Cart[Real, _]) -> Real])), (domain : (Cart[Real, _], Cart[Real, _]))) == m_cell_list_pass(APPEND(fs2, acc), domain)"), t385))
}

///|
let cell_list_pass_nil1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CELL_LIST_PASS_NIL1")

///|
/// `M_verifier.CELL_LIST_PASS_NIL1`
pub fn cell_list_pass_nil1() -> @kernel.Thm {
  cell_list_pass_nil1_c.get()
}

///|
/// CELL_LIST_PASS_NIL2
fn step_32() -> Unit raise {
  let t386 = @simp.rewrite_tac(@list.List([@lists.append_nil()]))
  cell_list_pass_nil2_c.set(@tactics.prove(@term_syntax.parse_term("m_cell_list_pass(APPEND(APPEND((fs1 : List[(Cart[Real, _]) -> Real]), NIL), (acc : List[(Cart[Real, _]) -> Real])), (domain : (Cart[Real, _], Cart[Real, _]))) == m_cell_list_pass(APPEND(fs1, acc), domain)"), t386))
}

///|
let cell_list_pass_nil2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CELL_LIST_PASS_NIL2")

///|
/// `M_verifier.CELL_LIST_PASS_NIL2`
pub fn cell_list_pass_nil2() -> @kernel.Thm {
  cell_list_pass_nil2_c.get()
}

///|
/// CELL_LIST_PASS_SAME_HD
fn step_33() -> Unit raise {
  let t387 = @simp.rewrite_tac(@list.List([m_cell_list_pass(), itlist_disj_append(), @lists.itlist(), @theorems.disj_aci()]))
  cell_list_pass_same_hd_c.set(@tactics.prove(@term_syntax.parse_term("m_cell_list_pass(APPEND(APPEND(CONS((h : (Cart[Real, _]) -> Real), (fs1 : List[(Cart[Real, _]) -> Real])), CONS(h, (fs2 : List[(Cart[Real, _]) -> Real]))), (acc : List[(Cart[Real, _]) -> Real])), (domain : (Cart[Real, _], Cart[Real, _]))) == m_cell_list_pass(APPEND(APPEND(fs1, fs2), CONS(h, acc)), domain)"), t387))
}

///|
let cell_list_pass_same_hd_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CELL_LIST_PASS_SAME_HD")

///|
/// `M_verifier.CELL_LIST_PASS_SAME_HD`
pub fn cell_list_pass_same_hd() -> @kernel.Thm {
  cell_list_pass_same_hd_c.get()
}

///|
/// CELL_LIST_PASS_MOVE1
fn step_34() -> Unit raise {
  let t388 = @simp.rewrite_tac(@list.List([m_cell_list_pass(), itlist_disj_append(), @lists.itlist(), @theorems.disj_aci()]))
  cell_list_pass_move1_c.set(@tactics.prove(@term_syntax.parse_term("m_cell_list_pass(APPEND(APPEND(CONS((h : (Cart[Real, _]) -> Real), (fs1 : List[(Cart[Real, _]) -> Real])), (fs2 : List[(Cart[Real, _]) -> Real])), (acc : List[(Cart[Real, _]) -> Real])), (domain : (Cart[Real, _], Cart[Real, _]))) == m_cell_list_pass(APPEND(APPEND(fs1, fs2), CONS(h, acc)), domain)"), t388))
}

///|
let cell_list_pass_move1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CELL_LIST_PASS_MOVE1")

///|
/// `M_verifier.CELL_LIST_PASS_MOVE1`
pub fn cell_list_pass_move1() -> @kernel.Thm {
  cell_list_pass_move1_c.get()
}

///|
/// CELL_LIST_PASS_MOVE2
fn step_35() -> Unit raise {
  let t389 = @simp.rewrite_tac(@list.List([m_cell_list_pass(), itlist_disj_append(), @lists.itlist(), @theorems.disj_aci()]))
  cell_list_pass_move2_c.set(@tactics.prove(@term_syntax.parse_term("m_cell_list_pass(APPEND(APPEND((fs1 : List[(Cart[Real, _]) -> Real]), CONS((h : (Cart[Real, _]) -> Real), (fs2 : List[(Cart[Real, _]) -> Real]))), (acc : List[(Cart[Real, _]) -> Real])), (domain : (Cart[Real, _], Cart[Real, _]))) == m_cell_list_pass(APPEND(APPEND(fs1, fs2), CONS(h, acc)), domain)"), t389))
}

///|
let cell_list_pass_move2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CELL_LIST_PASS_MOVE2")

///|
/// `M_verifier.CELL_LIST_PASS_MOVE2`
pub fn cell_list_pass_move2() -> @kernel.Thm {
  cell_list_pass_move2_c.get()
}

///|
/// `merge_m_cell_list_pass`
pub fn merge_m_cell_list_pass(x390 : Int64, x391 : @kernel.Thm) -> @kernel.Thm raise {
  let n = x390
  let pass_th = x391
  let (append_tm, dom_tm) = dest_m_cell_pass(@kernel.concl(pass_th))
  let list_ty = @kernel.type_of(append_tm)
  let dom_var = @kernel.mk_var("domain", @kernel.type_of(dom_tm))
  let fs1_var = @kernel.mk_var("fs1", list_ty)
  let fs2_var = @kernel.mk_var("fs2", list_ty)
  let acc_var = @kernel.mk_var("acc", list_ty)
  let h_var = @kernel.mk_var("h", (fn(x393 : (String, @list.List[@kernel.HolType])) -> @kernel.HolType raise {
    @lib.hd((fn(x392 : (String, @list.List[@kernel.HolType])) -> @list.List[@kernel.HolType] raise {
      x392.1
    })(x393))
  })(@kernel.dest_type(list_ty)))
  let t394 = @lib.array_get(@m_taylor.n_type_array(), @lib.int64_to_int(n))
  let r : (@kernel.Thm) -> @kernel.Thm raise = (x395 : @kernel.Thm) => @m_taylor.inst_first_type_var(t394, x395)
  let t396 = r(cell_list_pass_move2())
  let t397 = r(cell_list_pass_move1())
  let t398 = r(cell_list_pass_same_hd())
  let t399 = r(cell_list_pass_nil2())
  let t400 = r(cell_list_pass_nil1())
  let t401 = r(cell_list_pass_acc_rev())
  let t402 = r(cell_list_pass_acc_elim())
  let (acc_intro, acc_elim, acc_rev, pass_nil1, pass_nil2, same_hd, pass_move1, pass_move2) = (r(cell_list_pass_acc_intro()), t402, t401, t400, t399, t398, t397, t396)
  fn rev_acc(x403 : @kernel.Thm) -> @kernel.Thm raise {
    let th = x403
    let (ltm, s_tm) = (fn(x405 : @kernel.Term) -> (@kernel.Term, @kernel.Term) raise {
      (fn(x404 : @kernel.Term) -> (@kernel.Term, @kernel.Term) raise {
        @kernel.dest_comb(@kernel.rand(x404))
      })(@kernel.rator(x405))
    })((fn(x406 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x406)
    })(th))
    let acc_tm = @kernel.rand(ltm)
    if @kernel.is_comb(s_tm) {
      let (h_tm, fs2_tm) = @basics.dest_binary("CONS", s_tm)
      let th1 = @kernel.inst_rule(@list.List([(h_tm, h_var), (fs2_tm, fs2_var), (acc_tm, acc_var), (dom_tm, dom_var)]), acc_rev)
      let th2 = @kernel.eq_mp(th1, th)
      rev_acc(th2)
    } else {
      let th1_1 = @kernel.inst_rule(@list.List([(acc_tm, fs1_var), (dom_tm, dom_var)]), acc_elim)
      @kernel.eq_mp(th1_1, th)
    }
  }
  fn merge_append(x407 : @kernel.Thm) -> @kernel.Thm raise {
    let th_1 = x407
    let (ltm_1, acc_tm_1) = (fn(x409 : @kernel.Term) -> (@kernel.Term, @kernel.Term) raise {
      (fn(x408 : @kernel.Term) -> (@kernel.Term, @kernel.Term) raise {
        @kernel.dest_comb(@kernel.rand(x408))
      })(@kernel.rator(x409))
    })((fn(x410 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x410)
    })(th_1))
    let (fs1_tm, fs2_tm_1) = @basics.dest_binary("APPEND", @kernel.rand(ltm_1))
    if !@kernel.is_comb(fs1_tm) {
      let th1_2 = @kernel.inst_rule(@list.List([(fs2_tm_1, fs2_var), (acc_tm_1, acc_var), (dom_tm, dom_var)]), pass_nil1)
      @kernel.eq_mp(th1_2, th_1)
    } else {
      if !@kernel.is_comb(fs2_tm_1) {
        let th1_3 = @kernel.inst_rule(@list.List([(fs1_tm, fs1_var), (acc_tm_1, acc_var), (dom_tm, dom_var)]), pass_nil2)
        @kernel.eq_mp(th1_3, th_1)
      } else {
        let (h1_tm, t1_tm) = @basics.dest_binary("CONS", fs1_tm)
        let (h2_tm, t2_tm) = @basics.dest_binary("CONS", fs2_tm_1)
        let th1_4 = match Int::to_int64(@lib.compare(h1_tm, h2_tm)) {
          (-1L) => @kernel.inst_rule(@list.List([(h1_tm, h_var), (t1_tm, fs1_var), (fs2_tm_1, fs2_var), (acc_tm_1, acc_var), (dom_tm, dom_var)]), pass_move1)
          1L => @kernel.inst_rule(@list.List([(h2_tm, h_var), (t2_tm, fs2_var), (fs1_tm, fs1_var), (acc_tm_1, acc_var), (dom_tm, dom_var)]), pass_move2)
          _ => @kernel.inst_rule(@list.List([(h1_tm, h_var), (t1_tm, fs1_var), (t2_tm, fs2_var), (acc_tm_1, acc_var), (dom_tm, dom_var)]), same_hd)
        }
        let th2_1 = @kernel.eq_mp(th1_4, th_1)
        merge_append(th2_1)
      }
    }
  }
  let th0 = @kernel.eq_mp(@kernel.inst_rule(@list.List([(append_tm, fs1_var), (dom_tm, dom_var)]), acc_intro), pass_th)
  let th1_5 = merge_append(th0)
  rev_acc(th1_5)
}

///|
/// M_CELL_SUP
fn step_36() -> Unit raise {
  let t422 = @simp.asm_rewrite_tac(@list.List([]))
  let t421 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t420 = @simp.asm_rewrite_tac(@list.List([]))
  let t419 = @tactics.exists_tac(@term_syntax.parse_term("(f : (Cart[Real, N]) -> Real)((y : Cart[Real, N]))"))
  let t418 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(y : Cart[Real, N])"))(@tactics.strip_assume_tac))
  let t417 = @simp.asm_rewrite_tac(@list.List([@topology.compact_interval()]))
  let t415 = @term_syntax.parse_term("interval([((x : Cart[Real, N]), (z : Cart[Real, N]))])")
  let t416 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(f : (Cart[Real, N]) -> Real)"), t415]), @topology.continuous_attains_sup()))
  let t413 = @simp.asm_rewrite_tac(@list.List([@sets.not_in_empty()]))
  let t414 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("-real_of_num(1)")), t413), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t412 = @class.asm_cases_tac(@term_syntax.parse_term("interval([((x : Cart[Real, N]), (z : Cart[Real, N]))]) == {}"))
  let t411 = @tactics.repeat_tac(@tactics.strip_tac)
  let t423 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([m_cell_pass()])), t411), t412), t414), t416), t417), t418), t419), t420), t421), t422)
  m_cell_sup_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Real, ∀ x : Cart[Real, N], ∀ z : Cart[Real, N], continuous_on(o(lift, f), interval([(x, z)])) && m_cell_pass(f, (x, z)) → (∃ a : Real, a < real_of_num(0) && (∀ y : Cart[Real, N], IN(y, interval([(x, z)])) → f(y) <= a))"), t423))
}

///|
let m_cell_sup_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("M_CELL_SUP")

///|
/// `M_verifier.M_CELL_SUP`
pub fn m_cell_sup() -> @kernel.Thm {
  m_cell_sup_c.get()
}

///|
/// DIFF2_DOMAIN_IMP_CONTINUOUS_ON
fn step_37() -> Unit raise {
  let t429 = @simp.asm_simp_tac(@list.List([]))
  let t428 = @tactics.match_mp_tac(@multivariate_taylor_compiled.diff2_imp_diff_v2())
  let t427 = @tactics.match_mp_tac(@derivatives.differentiable_imp_continuous_at())
  let t426 = @tactics.repeat_tac(@tactics.strip_tac)
  let t425 = @tactics.match_mp_tac(@topology.continuous_at_imp_continuous_on())
  let t424 = @tactics.repeat_tac(@tactics.strip_tac)
  let t430 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.diff2_domain()])), t424), t425), t426), t427), t428), t429)
  diff2_domain_imp_continuous_on_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Real, ∀ domain : (Cart[Real, N], Cart[Real, N]), diff2_domain(domain, f) → continuous_on(o(lift, f), interval([domain]))"), t430))
}

///|
let diff2_domain_imp_continuous_on_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DIFF2_DOMAIN_IMP_CONTINUOUS_ON")

///|
/// `M_verifier.DIFF2_DOMAIN_IMP_CONTINUOUS_ON`
pub fn diff2_domain_imp_continuous_on() -> @kernel.Thm {
  diff2_domain_imp_continuous_on_c.get()
}

///|
/// M_CELL_INCREASING_PASS_LEMMA
fn step_38() -> Unit raise {
  let t527 = @simp.asm_rewrite_tac(@list.List([]))
  let t526 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t525 = @simp.asm_rewrite_tac(@list.List([]))
  let t524 = @tactics.exists_tac(@term_syntax.parse_term("(a : Real)"))
  let t523 = @tactics.match_mp_tac(@realarith.real_let_trans())
  let t520 = @simp.asm_rewrite_tac(@list.List([]))
  let t521 = @tactics.repeat_tac(@tactics.then_tac(@tactics.first_x_assum(@tactics.match_mp_tac), t520))
  let t519 = @simp.asm_rewrite_tac(@list.List([]))
  let t518 = @tactics.exists_tac(@term_syntax.parse_term("(lo : Real)"))
  let t517 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t522 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t517), t518), t519), t521), @tactics.all_tac])
  let t515 = @simp.asm_rewrite_tac(@list.List([]))
  let t514 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t513 = @tactics.disch_then(@tactics.match_mp_tac)
  let t512 = @simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.diff2_domain()]))
  let t511 = @tactics.undisch_tac(@term_syntax.parse_term("diff2_domain((domain : (Cart[Real, N], Cart[Real, N])), (f : (Cart[Real, N]) -> Real))"))
  let t510 = @tactics.match_mp_tac(@multivariate_taylor_compiled.diff2_imp_diff_v2())
  let t516 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t510), t511), t512), t513), t514), t515), @tactics.all_tac])
  let t509 = @simp.asm_rewrite_tac(@list.List([]))
  let t503 = @term_syntax.parse_term("(a : Real)")
  let t504 = @term_syntax.parse_term("(z : Cart[Real, N])")
  let t505 = @term_syntax.parse_term("(x : Cart[Real, N])")
  let t506 = @term_syntax.parse_term("(u : Cart[Real, N])")
  let t507 = @term_syntax.parse_term("(j : Num)")
  let t508 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(f : (Cart[Real, N]) -> Real)"), t507, t506, t505, t504, t503]), @multivariate_taylor_compiled.partial_increasing_right_v1()))
  let t502 = @tactics.disch_then(@tactics.choose_then(@tactics.strip_assume_tac))
  let t500 = @simp.asm_rewrite_tac(@list.List([@iterate.in_numseg()]))
  let t499 = @tactics.first_x_assum(fn(x497 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    fn(x498 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      ((x495 : @kernel.Thm, x496 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x495, x496))(x497, x498)
    }
  })
  let t494 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t493 = @class.asm_cases_tac(@term_syntax.parse_term("(i : Num) == (j : Num)"))
  let t492 = @simp.asm_rewrite_tac(@list.List([@iterate.in_numseg()]))
  let t488 = @term_syntax.parse_term("(i : Num)")
  let t491 = @tactics.first_x_assum(fn(x490 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x485 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s486 = @tactics.mp_tac(x485)
      fn(x487 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s486(x487)
      }
    })(((x489 : @kernel.Thm) => @bool.spec(t488, x489))(x490))
  })
  let t484 = @simp.asm_rewrite_tac(@list.List([]))
  let t480 = @term_syntax.parse_term("(i : Num)")
  let t483 = @tactics.first_x_assum(fn(x482 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x477 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s478 = @tactics.mp_tac(x477)
      fn(x479 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s478(x479)
      }
    })(((x481 : @kernel.Thm) => @bool.spec(t480, x481))(x482))
  })
  let t476 = @simp.rewrite_tac(@list.List([@vectors.in_interval()]))
  let t475 = @tactics.pop_assum(fn(x472 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s473 = @tactics.mp_tac(x472)
    fn(x474 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s473(x474)
    }
  })
  let t471 = @tactics.repeat_tac(@tactics.first_x_assum(@tactics.match_mp_tac))
  let t470 = @tactics.repeat_tac(@tactics.strip_tac)
  let t469 = @simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.diff2_domain()]))
  let t468 = @tactics.undisch_tac(@term_syntax.parse_term("diff2_domain((domain : (Cart[Real, N], Cart[Real, N])), (f : (Cart[Real, N]) -> Real))"))
  let t467 = @tactics.match_mp_tac(diff2_domain_imp_continuous_on())
  let t501 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t467), t468), t469), t470), t471), t475), t476), @tactics.disch_tac), @tactics.gen_tac), @tactics.disch_tac), t483), t484), t491), t492), t493), t494), t499), t500), @tactics.all_tac])
  let t464 = @term_syntax.parse_term("(z : Cart[Real, N])")
  let t465 = @term_syntax.parse_term("(u : Cart[Real, N])")
  let t466 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(f : (Cart[Real, N]) -> Real)"), t465, t464]), m_cell_sup()))
  let t462 = @simp.simp_tac(@list.List([@multivariate_taylor_compiled.diff2_domain(), @multivariate_taylor_compiled.diff2c_domain(), @multivariate_taylor_compiled.diff2c()]))
  let t463 = @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("diff2c_domain((domain : (Cart[Real, N], Cart[Real, N])), (f : (Cart[Real, N]) -> Real))")), t462), @tactics.all_tac])
  let t461 = @tactics.subgoal_then(@term_syntax.parse_term("diff2_domain((domain : (Cart[Real, N], Cart[Real, N])), (f : (Cart[Real, N]) -> Real))"), fn(x458 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s459 = @tactics.assume_tac(x458)
    fn(x460 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s459(x460)
    }
  })
  let t457 = @simp.rewrite_tac(@list.List([@ssrbool.negbk()]))
  let t456 = @tactics.pop_assum(fn(x453 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s454 = @tactics.mp_tac(x453)
    fn(x455 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s454(x455)
    }
  })
  let t451 = @tactics.pop_assum(fn(x448 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s449 = @tactics.mp_tac(x448)
    fn(x450 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s449(x450)
    }
  })
  let t447 = @simp.asm_rewrite_tac(@list.List([]))
  let t443 = @term_syntax.parse_term("(i : Num)")
  let t446 = @tactics.disch_then(fn(x445 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x440 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s441 = @tactics.mp_tac(x440)
      fn(x442 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s441(x442)
      }
    })(((x444 : @kernel.Thm) => @bool.spec(t443, x444))(x445))
  })
  let t439 = @tactics.disch_then(@tactics.choose_then(@tactics.strip_assume_tac))
  let t438 = @simp.rewrite_tac(@list.List([@class.not_forall_thm(), @class.not_imp(), @vectors.in_interval(), @equal.gsym(@iterate.in_numseg())]))
  let t452 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.pop_assum(fn(x435 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s436 = @tactics.mp_tac(x435)
    fn(x437 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s436(x437)
    }
  }), t438), t439), t446), t447), t451), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t434 = @class.asm_cases_tac(@term_syntax.parse_term("!(∀ i : Num, (IN : (Num, (Num) -> Bool) -> Bool)(i, op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)))) → (op_dollar : (Cart[Real, N], Num) -> Real)((x : Cart[Real, N]), i) <= (op_dollar : (Cart[Real, N], Num) -> Real)((z : Cart[Real, N]), i))"))
  let t433 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, N])"))
  let t432 = @simp.rewrite_tac(@list.List([m_cell_pass()]))
  let t431 = @tactics.repeat_tac(@tactics.strip_tac)
  let t528 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.subset()])), t431), t432), t433), t434), t452), t456), t457), @tactics.disch_tac), t461), t463), t466), @tactics.ants_tac), t501), t502), @tactics.disch_tac), t508), t509), @tactics.ants_tac), t516), @tactics.ants_tac), t522), @tactics.disch_tac), t523), t524), t525), t526), t527)
  m_cell_increasing_pass_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ j : Num, ∀ x : Cart[Real, N], ∀ z : Cart[Real, N], ∀ u : Cart[Real, N], ∀ domain : (Cart[Real, N], Cart[Real, N]), ∀ lo : Real, ∀ f : (Cart[Real, N]) -> Real, (SUBSET : ((Cart[Real, N]) -> Bool, (Cart[Real, N]) -> Bool) -> Bool)((interval : (List[(Cart[Real, N], Cart[Real, N])], Cart[Real, N]) -> Bool)([(x, z)]), (interval : (List[(Cart[Real, N], Cart[Real, N])], Cart[Real, N]) -> Bool)([domain])) → (diff2c_domain : ((Cart[Real, N], Cart[Real, N]), (Cart[Real, N]) -> Real) -> Bool)(domain, f) → (∀ i : Num, (IN : (Num, (Num) -> Bool) -> Bool)(i, op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)))) → !(i == j) → (op_dollar : (Cart[Real, N], Num) -> Real)(u, i) == (op_dollar : (Cart[Real, N], Num) -> Real)(x, i)) → (op_dollar : (Cart[Real, N], Num) -> Real)(u, j) == (op_dollar : (Cart[Real, N], Num) -> Real)(z, j) → real_of_num(0) <= lo → (∀ y : Cart[Real, N], (IN : (Cart[Real, N], (Cart[Real, N]) -> Bool) -> Bool)(y, (interval : (List[(Cart[Real, N], Cart[Real, N])], Cart[Real, N]) -> Bool)([domain])) → lo <= (partial : (Num, (Cart[Real, N]) -> Real, Cart[Real, N]) -> Real)(j, f, y)) → (m_cell_pass : ((Cart[Real, N]) -> Real, (Cart[Real, N], Cart[Real, N])) -> Bool)(f, (u, z)) → (m_cell_pass : ((Cart[Real, N]) -> Real, (Cart[Real, N], Cart[Real, N])) -> Bool)(f, (x, z))"), t528))
}

///|
let m_cell_increasing_pass_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("M_CELL_INCREASING_PASS_LEMMA")

///|
/// `M_verifier.M_CELL_INCREASING_PASS_LEMMA`
pub fn m_cell_increasing_pass_lemma() -> @kernel.Thm {
  m_cell_increasing_pass_lemma_c.get()
}

///|
/// M_CELL_DECREASING_PASS_LEMMA
fn step_39() -> Unit raise {
  let t626 = @simp.asm_rewrite_tac(@list.List([]))
  let t625 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t624 = @simp.asm_rewrite_tac(@list.List([]))
  let t623 = @tactics.exists_tac(@term_syntax.parse_term("(a : Real)"))
  let t622 = @tactics.match_mp_tac(@realarith.real_let_trans())
  let t619 = @simp.asm_rewrite_tac(@list.List([]))
  let t620 = @tactics.repeat_tac(@tactics.then_tac(@tactics.first_x_assum(@tactics.match_mp_tac), t619))
  let t618 = @simp.asm_rewrite_tac(@list.List([]))
  let t617 = @tactics.exists_tac(@term_syntax.parse_term("(hi : Real)"))
  let t616 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t621 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t616), t617), t618), t620), @tactics.all_tac])
  let t614 = @simp.asm_rewrite_tac(@list.List([]))
  let t613 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t612 = @simp.asm_rewrite_tac(@list.List([]))
  let t611 = @tactics.disch_then(@tactics.match_mp_tac)
  let t610 = @simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.diff2_domain()]))
  let t609 = @tactics.undisch_tac(@term_syntax.parse_term("diff2_domain((domain : (Cart[Real, N], Cart[Real, N])), (f : (Cart[Real, N]) -> Real))"))
  let t608 = @tactics.match_mp_tac(@multivariate_taylor_compiled.diff2_imp_diff_v2())
  let t615 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t608), t609), t610), t611), t612), t613), t614), @tactics.all_tac])
  let t607 = @simp.asm_rewrite_tac(@list.List([]))
  let t601 = @term_syntax.parse_term("(a : Real)")
  let t602 = @term_syntax.parse_term("(z : Cart[Real, N])")
  let t603 = @term_syntax.parse_term("(x : Cart[Real, N])")
  let t604 = @term_syntax.parse_term("(u : Cart[Real, N])")
  let t605 = @term_syntax.parse_term("(j : Num)")
  let t606 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(f : (Cart[Real, N]) -> Real)"), t605, t604, t603, t602, t601]), @multivariate_taylor_compiled.partial_decreasing_left_v1()))
  let t600 = @tactics.disch_then(@tactics.choose_then(@tactics.strip_assume_tac))
  let t598 = @simp.asm_rewrite_tac(@list.List([@iterate.in_numseg()]))
  let t597 = @tactics.first_x_assum(fn(x595 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    fn(x596 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      ((x593 : @kernel.Thm, x594 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x593, x594))(x595, x596)
    }
  })
  let t592 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t591 = @class.asm_cases_tac(@term_syntax.parse_term("(i : Num) == (j : Num)"))
  let t590 = @simp.asm_rewrite_tac(@list.List([@iterate.in_numseg()]))
  let t586 = @term_syntax.parse_term("(i : Num)")
  let t589 = @tactics.first_x_assum(fn(x588 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x583 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s584 = @tactics.mp_tac(x583)
      fn(x585 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s584(x585)
      }
    })(((x587 : @kernel.Thm) => @bool.spec(t586, x587))(x588))
  })
  let t582 = @simp.asm_rewrite_tac(@list.List([]))
  let t578 = @term_syntax.parse_term("(i : Num)")
  let t581 = @tactics.first_x_assum(fn(x580 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x575 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s576 = @tactics.mp_tac(x575)
      fn(x577 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s576(x577)
      }
    })(((x579 : @kernel.Thm) => @bool.spec(t578, x579))(x580))
  })
  let t574 = @simp.rewrite_tac(@list.List([@vectors.in_interval()]))
  let t573 = @tactics.pop_assum(fn(x570 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s571 = @tactics.mp_tac(x570)
    fn(x572 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s571(x572)
    }
  })
  let t569 = @tactics.repeat_tac(@tactics.first_x_assum(@tactics.match_mp_tac))
  let t568 = @tactics.repeat_tac(@tactics.strip_tac)
  let t567 = @simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.diff2_domain()]))
  let t566 = @tactics.undisch_tac(@term_syntax.parse_term("diff2_domain((domain : (Cart[Real, N], Cart[Real, N])), (f : (Cart[Real, N]) -> Real))"))
  let t565 = @tactics.match_mp_tac(diff2_domain_imp_continuous_on())
  let t599 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t565), t566), t567), t568), t569), t573), t574), @tactics.disch_tac), @tactics.gen_tac), @tactics.disch_tac), t581), t582), t589), t590), t591), t592), t597), t598), @tactics.all_tac])
  let t562 = @term_syntax.parse_term("(u : Cart[Real, N])")
  let t563 = @term_syntax.parse_term("(x : Cart[Real, N])")
  let t564 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(f : (Cart[Real, N]) -> Real)"), t563, t562]), m_cell_sup()))
  let t560 = @simp.simp_tac(@list.List([@multivariate_taylor_compiled.diff2_domain(), @multivariate_taylor_compiled.diff2c_domain(), @multivariate_taylor_compiled.diff2c()]))
  let t561 = @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("diff2c_domain((domain : (Cart[Real, N], Cart[Real, N])), (f : (Cart[Real, N]) -> Real))")), t560), @tactics.all_tac])
  let t559 = @tactics.subgoal_then(@term_syntax.parse_term("diff2_domain((domain : (Cart[Real, N], Cart[Real, N])), (f : (Cart[Real, N]) -> Real))"), fn(x556 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s557 = @tactics.assume_tac(x556)
    fn(x558 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s557(x558)
    }
  })
  let t555 = @simp.rewrite_tac(@list.List([@ssrbool.negbk()]))
  let t554 = @tactics.pop_assum(fn(x551 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s552 = @tactics.mp_tac(x551)
    fn(x553 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s552(x553)
    }
  })
  let t549 = @tactics.pop_assum(fn(x546 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s547 = @tactics.mp_tac(x546)
    fn(x548 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s547(x548)
    }
  })
  let t545 = @simp.asm_rewrite_tac(@list.List([]))
  let t541 = @term_syntax.parse_term("(i : Num)")
  let t544 = @tactics.disch_then(fn(x543 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x538 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s539 = @tactics.mp_tac(x538)
      fn(x540 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s539(x540)
      }
    })(((x542 : @kernel.Thm) => @bool.spec(t541, x542))(x543))
  })
  let t537 = @tactics.disch_then(@tactics.choose_then(@tactics.strip_assume_tac))
  let t536 = @simp.rewrite_tac(@list.List([@class.not_forall_thm(), @class.not_imp(), @vectors.in_interval(), @equal.gsym(@iterate.in_numseg())]))
  let t550 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.pop_assum(fn(x533 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s534 = @tactics.mp_tac(x533)
    fn(x535 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s534(x535)
    }
  }), t536), t537), t544), t545), t549), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t532 = @class.asm_cases_tac(@term_syntax.parse_term("!(∀ i : Num, (IN : (Num, (Num) -> Bool) -> Bool)(i, op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)))) → (op_dollar : (Cart[Real, N], Num) -> Real)((x : Cart[Real, N]), i) <= (op_dollar : (Cart[Real, N], Num) -> Real)((z : Cart[Real, N]), i))"))
  let t531 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, N])"))
  let t530 = @simp.rewrite_tac(@list.List([m_cell_pass()]))
  let t529 = @tactics.repeat_tac(@tactics.strip_tac)
  let t627 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.subset()])), t529), t530), t531), t532), t550), t554), t555), @tactics.disch_tac), t559), t561), t564), @tactics.ants_tac), t599), t600), @tactics.disch_tac), t606), t607), @tactics.ants_tac), t615), @tactics.ants_tac), t621), @tactics.disch_tac), t622), t623), t624), t625), t626)
  m_cell_decreasing_pass_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ j : Num, ∀ x : Cart[Real, N], ∀ z : Cart[Real, N], ∀ u : Cart[Real, N], ∀ domain : (Cart[Real, N], Cart[Real, N]), ∀ hi : Real, ∀ f : (Cart[Real, N]) -> Real, (SUBSET : ((Cart[Real, N]) -> Bool, (Cart[Real, N]) -> Bool) -> Bool)((interval : (List[(Cart[Real, N], Cart[Real, N])], Cart[Real, N]) -> Bool)([(x, z)]), (interval : (List[(Cart[Real, N], Cart[Real, N])], Cart[Real, N]) -> Bool)([domain])) → (diff2c_domain : ((Cart[Real, N], Cart[Real, N]), (Cart[Real, N]) -> Real) -> Bool)(domain, f) → (∀ i : Num, (IN : (Num, (Num) -> Bool) -> Bool)(i, op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)))) → !(i == j) → (op_dollar : (Cart[Real, N], Num) -> Real)(u, i) == (op_dollar : (Cart[Real, N], Num) -> Real)(z, i)) → (op_dollar : (Cart[Real, N], Num) -> Real)(u, j) == (op_dollar : (Cart[Real, N], Num) -> Real)(x, j) → hi <= real_of_num(0) → (∀ y : Cart[Real, N], (IN : (Cart[Real, N], (Cart[Real, N]) -> Bool) -> Bool)(y, (interval : (List[(Cart[Real, N], Cart[Real, N])], Cart[Real, N]) -> Bool)([domain])) → (partial : (Num, (Cart[Real, N]) -> Real, Cart[Real, N]) -> Real)(j, f, y) <= hi) → (m_cell_pass : ((Cart[Real, N]) -> Real, (Cart[Real, N], Cart[Real, N])) -> Bool)(f, (x, u)) → (m_cell_pass : ((Cart[Real, N]) -> Real, (Cart[Real, N], Cart[Real, N])) -> Bool)(f, (x, z))"), t627))
}

///|
let m_cell_decreasing_pass_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("M_CELL_DECREASING_PASS_LEMMA")

///|
/// `M_verifier.M_CELL_DECREASING_PASS_LEMMA`
pub fn m_cell_decreasing_pass_lemma() -> @kernel.Thm {
  m_cell_decreasing_pass_lemma_c.get()
}

///|
/// M_CELL_CONVEX_PASS_LEMMA
fn step_40() -> Unit raise {
  let t752 = @simp.asm_simp_tac(@list.List([]))
  let t751 = @tactics.exists_tac(@term_syntax.parse_term("max((a : Real), (a' : Real))"))
  let t750 = @tactics.match_mp_tac(@realarith.real_let_trans())
  let t748 = @simp.asm_simp_tac(@list.List([]))
  let t747 = @tactics.exists_tac(@term_syntax.parse_term("(a : Real)"))
  let t746 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t749 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t746), t747), t748), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t744 = @simp.asm_simp_tac(@list.List([]))
  let t743 = @tactics.exists_tac(@term_syntax.parse_term("(a' : Real)"))
  let t742 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t745 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t742), t743), t744), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t739 = @simp.asm_rewrite_tac(@list.List([]))
  let t740 = @tactics.repeat_tac(@tactics.then_tac(@tactics.first_x_assum(@tactics.match_mp_tac), t739))
  let t738 = @simp.asm_rewrite_tac(@list.List([]))
  let t737 = @tactics.exists_tac(@term_syntax.parse_term("(lo : Real)"))
  let t736 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t741 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t736), t737), t738), t740), @tactics.all_tac])
  let t735 = @simp.asm_rewrite_tac(@list.List([]))
  let t728 = @term_syntax.parse_term("max((a : Real), (a' : Real))")
  let t729 = @term_syntax.parse_term("(v : Cart[Real, N])")
  let t730 = @term_syntax.parse_term("(u : Cart[Real, N])")
  let t731 = @term_syntax.parse_term("(z : Cart[Real, N])")
  let t732 = @term_syntax.parse_term("(x : Cart[Real, N])")
  let t733 = @term_syntax.parse_term("(j : Num)")
  let t734 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(f : (Cart[Real, N]) -> Real)"), t733, t732, t731, t730, t729, t728]), @multivariate_taylor_compiled.partial_convex_max_v1()))
  let t727 = @tactics.disch_then(@tactics.choose_then(@tactics.strip_assume_tac))
  let t725 = @simp.asm_rewrite_tac(@list.List([@iterate.in_numseg()]))
  let t724 = @tactics.first_x_assum(fn(x722 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    fn(x723 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      ((x720 : @kernel.Thm, x721 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x720, x721))(x722, x723)
    }
  })
  let t719 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t718 = @class.asm_cases_tac(@term_syntax.parse_term("(i : Num) == (j : Num)"))
  let t717 = @simp.asm_rewrite_tac(@list.List([@iterate.in_numseg()]))
  let t713 = @term_syntax.parse_term("(i : Num)")
  let t716 = @tactics.first_x_assum(fn(x715 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x710 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s711 = @tactics.mp_tac(x710)
      fn(x712 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s711(x712)
      }
    })(((x714 : @kernel.Thm) => @bool.spec(t713, x714))(x715))
  })
  let t709 = @simp.asm_rewrite_tac(@list.List([]))
  let t705 = @term_syntax.parse_term("(i : Num)")
  let t708 = @tactics.first_x_assum(fn(x707 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x702 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s703 = @tactics.mp_tac(x702)
      fn(x704 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s703(x704)
      }
    })(((x706 : @kernel.Thm) => @bool.spec(t705, x706))(x707))
  })
  let t701 = @simp.rewrite_tac(@list.List([@vectors.in_interval()]))
  let t700 = @tactics.pop_assum(fn(x697 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s698 = @tactics.mp_tac(x697)
    fn(x699 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s698(x699)
    }
  })
  let t696 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t695 = @tactics.repeat_tac(@tactics.strip_tac)
  let t694 = @simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.diff2_domain()]))
  let t693 = @tactics.undisch_tac(@term_syntax.parse_term("diff2_domain(((x : Cart[Real, N]), (z : Cart[Real, N])), (f : (Cart[Real, N]) -> Real))"))
  let t692 = @tactics.match_mp_tac(diff2_domain_imp_continuous_on())
  let t726 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t692), t693), t694), t695), t696), t700), t701), @tactics.disch_tac), @tactics.gen_tac), @tactics.disch_tac), t708), t709), t716), t717), t718), t719), t724), t725), @tactics.all_tac])
  let t689 = @term_syntax.parse_term("(u : Cart[Real, N])")
  let t690 = @term_syntax.parse_term("(x : Cart[Real, N])")
  let t691 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(f : (Cart[Real, N]) -> Real)"), t690, t689]), m_cell_sup()))
  let t688 = @tactics.disch_then(@tactics.choose_then(@tactics.strip_assume_tac))
  let t686 = @simp.asm_rewrite_tac(@list.List([@iterate.in_numseg()]))
  let t685 = @tactics.first_x_assum(fn(x683 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    fn(x684 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      ((x681 : @kernel.Thm, x682 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x681, x682))(x683, x684)
    }
  })
  let t680 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t679 = @class.asm_cases_tac(@term_syntax.parse_term("(i : Num) == (j : Num)"))
  let t678 = @simp.asm_rewrite_tac(@list.List([@iterate.in_numseg()]))
  let t674 = @term_syntax.parse_term("(i : Num)")
  let t677 = @tactics.first_x_assum(fn(x676 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x671 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s672 = @tactics.mp_tac(x671)
      fn(x673 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s672(x673)
      }
    })(((x675 : @kernel.Thm) => @bool.spec(t674, x675))(x676))
  })
  let t670 = @simp.asm_rewrite_tac(@list.List([]))
  let t666 = @term_syntax.parse_term("(i : Num)")
  let t669 = @tactics.first_x_assum(fn(x668 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x663 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s664 = @tactics.mp_tac(x663)
      fn(x665 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s664(x665)
      }
    })(((x667 : @kernel.Thm) => @bool.spec(t666, x667))(x668))
  })
  let t662 = @simp.rewrite_tac(@list.List([@vectors.in_interval()]))
  let t661 = @tactics.pop_assum(fn(x658 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s659 = @tactics.mp_tac(x658)
    fn(x660 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s659(x660)
    }
  })
  let t657 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t656 = @tactics.repeat_tac(@tactics.strip_tac)
  let t655 = @simp.rewrite_tac(@list.List([@multivariate_taylor_compiled.diff2_domain()]))
  let t654 = @tactics.undisch_tac(@term_syntax.parse_term("diff2_domain(((x : Cart[Real, N]), (z : Cart[Real, N])), (f : (Cart[Real, N]) -> Real))"))
  let t653 = @tactics.match_mp_tac(diff2_domain_imp_continuous_on())
  let t687 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t653), t654), t655), t656), t657), t661), t662), @tactics.disch_tac), @tactics.gen_tac), @tactics.disch_tac), t669), t670), t677), t678), t679), t680), t685), t686), @tactics.all_tac])
  let t650 = @term_syntax.parse_term("(z : Cart[Real, N])")
  let t651 = @term_syntax.parse_term("(v : Cart[Real, N])")
  let t652 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(f : (Cart[Real, N]) -> Real)"), t651, t650]), m_cell_sup()))
  let t648 = @simp.simp_tac(@list.List([@multivariate_taylor_compiled.diff2_domain(), @multivariate_taylor_compiled.diff2c_domain(), @multivariate_taylor_compiled.diff2c()]))
  let t649 = @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("diff2c_domain(((x : Cart[Real, N]), (z : Cart[Real, N])), (f : (Cart[Real, N]) -> Real))")), t648), @tactics.all_tac])
  let t647 = @tactics.subgoal_then(@term_syntax.parse_term("diff2_domain(((x : Cart[Real, N]), (z : Cart[Real, N])), (f : (Cart[Real, N]) -> Real))"), fn(x644 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s645 = @tactics.assume_tac(x644)
    fn(x646 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s645(x646)
    }
  })
  let t642 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@iterate.in_numseg())]))
  let t641 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t640 = @tactics.exists_tac(@term_syntax.parse_term("op_dollar((y : Cart[Real, N]), (i : Num))"))
  let t639 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t638 = @tactics.repeat_tac(@tactics.strip_tac)
  let t637 = @simp.rewrite_tac(@list.List([@vectors.in_interval()]))
  let t643 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.pop_assum(fn(x634 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s635 = @tactics.mp_tac(x634)
    fn(x636 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s635(x636)
    }
  }), t637), t638), t639), t640), t641), t642), @tactics.all_tac])
  let t633 = @tactics.subgoal_then(@term_syntax.parse_term("∀ i : Num, (IN : (Num, (Num) -> Bool) -> Bool)(i, op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)))) → (op_dollar : (Cart[Real, N], Num) -> Real)((x : Cart[Real, N]), i) <= (op_dollar : (Cart[Real, N], Num) -> Real)((z : Cart[Real, N]), i)"), fn(x630 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s631 = @tactics.assume_tac(x630)
    fn(x632 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s631(x632)
    }
  })
  let t629 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, N])"))
  let t628 = @simp.rewrite_tac(@list.List([m_cell_pass()]))
  let t753 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t628), t629), @tactics.disch_tac), t633), t643), t647), t649), t652), @tactics.ants_tac), t687), t688), t691), @tactics.ants_tac), t726), t727), t734), t735), @tactics.ants_tac), t741), @tactics.ants_tac), t745), @tactics.ants_tac), t749), @tactics.disch_tac), t750), t751), t752), @calc_rat.asm_real_arith_tac)
  m_cell_convex_pass_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ j : Num, ∀ x : Cart[Real, N], ∀ z : Cart[Real, N], ∀ u : Cart[Real, N], ∀ v : Cart[Real, N], ∀ lo : Real, ∀ f : (Cart[Real, N]) -> Real, (diff2c_domain : ((Cart[Real, N], Cart[Real, N]), (Cart[Real, N]) -> Real) -> Bool)((x, z), f) → (∀ i : Num, (IN : (Num, (Num) -> Bool) -> Bool)(i, op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)))) → !(i == j) → (op_dollar : (Cart[Real, N], Num) -> Real)(u, i) == (op_dollar : (Cart[Real, N], Num) -> Real)(z, i) && (op_dollar : (Cart[Real, N], Num) -> Real)(v, i) == (op_dollar : (Cart[Real, N], Num) -> Real)(x, i)) → (op_dollar : (Cart[Real, N], Num) -> Real)(u, j) == (op_dollar : (Cart[Real, N], Num) -> Real)(x, j) → (op_dollar : (Cart[Real, N], Num) -> Real)(v, j) == (op_dollar : (Cart[Real, N], Num) -> Real)(z, j) → real_of_num(0) <= lo → (∀ y : Cart[Real, N], (IN : (Cart[Real, N], (Cart[Real, N]) -> Bool) -> Bool)(y, (interval : (List[(Cart[Real, N], Cart[Real, N])], Cart[Real, N]) -> Bool)([(x, z)])) → lo <= (partial2 : (Num, Num, (Cart[Real, N]) -> Real, Cart[Real, N]) -> Real)(j, j, f, y)) → (m_cell_pass : ((Cart[Real, N]) -> Real, (Cart[Real, N], Cart[Real, N])) -> Bool)(f, (x, u)) → (m_cell_pass : ((Cart[Real, N]) -> Real, (Cart[Real, N], Cart[Real, N])) -> Bool)(f, (v, z)) → (m_cell_pass : ((Cart[Real, N]) -> Real, (Cart[Real, N], Cart[Real, N])) -> Bool)(f, (x, z))"), t753))
}

///|
let m_cell_convex_pass_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("M_CELL_CONVEX_PASS_LEMMA")

///|
/// `M_verifier.M_CELL_CONVEX_PASS_LEMMA`
pub fn m_cell_convex_pass_lemma() -> @kernel.Thm {
  m_cell_convex_pass_lemma_c.get()
}

///|
/// ITLIST_DISJ_EXISTS
fn step_41() -> Unit raise {
  let t765 = @simp.asm_rewrite_tac(@list.List([]))
  let t766 = @tactics.then_tac(@tactics.then_tac(@tactics.disj2_tac, @tactics.exists_tac(@term_syntax.parse_term("(x : A)"))), t765)
  let t764 = @tactics.pop_assum(fn(x762 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x762
    @simp.simp_tac(@list.List([@equal.sym(th)]))
  })
  let t767 = @list.List([@tactics.then_tac(@tactics.pop_assum(fn(x759 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s760 = @tactics.mp_tac(x759)
    fn(x761 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s760(x761)
    }
  }), t764), t766])
  let t758 = @tactics.disch_then(@tactics.choose_then(@tactics.strip_assume_tac))
  let t756 = @simp.asm_rewrite_tac(@list.List([]))
  let t755 = @tactics.exists_tac(@term_syntax.parse_term("(x : A)"))
  let t757 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.strip_tac, @list.List([@tactics.exists_tac(@term_syntax.parse_term("(h : A)")), t755])), t756), @tactics.all_tac])
  let t754 = @simp.asm_rewrite_tac(@list.List([@lists.itlist(), @lists.mem()]))
  let t768 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @lists.list_induct_tac), t754), @tactics.eq_tac), t757), t758), t767)
  itlist_disj_exists_c.set(@tactics.prove(@term_syntax.parse_term("∀ P : (A) -> Bool, ∀ l : List[A], ITLIST((x : A) => (r : Bool) => P(x) || r, l, false) == (∃ x : A, MEM(x, l) && P(x))"), t768))
}

///|
let itlist_disj_exists_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ITLIST_DISJ_EXISTS")

///|
/// `M_verifier.ITLIST_DISJ_EXISTS`
pub fn itlist_disj_exists() -> @kernel.Thm {
  itlist_disj_exists_c.get()
}

///|
/// M_CELL_LIST_PASS_ALT
fn step_42() -> Unit raise {
  let t769 = @simp.rewrite_tac(@list.List([m_cell_list_pass(), itlist_disj_exists()]))
  m_cell_list_pass_alt_c.set(@tactics.prove(@term_syntax.parse_term("∀ fs : List[(Cart[Real, N]) -> Real], ∀ domain : (Cart[Real, N], Cart[Real, N]), m_cell_list_pass(fs, domain) == (∀ y : Cart[Real, N], IN(y, interval([domain])) → (∃ f : (Cart[Real, N]) -> Real, MEM(f, fs) && f(y) < real_of_num(0)))"), t769))
}

///|
let m_cell_list_pass_alt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("M_CELL_LIST_PASS_ALT")

///|
/// `M_verifier.M_CELL_LIST_PASS_ALT`
pub fn m_cell_list_pass_alt() -> @kernel.Thm {
  m_cell_list_pass_alt_c.get()
}

///|
/// M_CELL_LIST_PASS_APPEND
fn step_43() -> Unit raise {
  let t770 = @meson.meson_tac(@list.List([m_cell_list_pass_alt(), @lists.mem_append()]))
  m_cell_list_pass_append_c.set(@tactics.prove(@term_syntax.parse_term("∀ fs : List[(Cart[Real, _]) -> Real], ∀ fs2 : List[(Cart[Real, _]) -> Real], ∀ domain : (Cart[Real, _], Cart[Real, _]), m_cell_list_pass(fs, domain) → m_cell_list_pass(APPEND(fs, fs2), domain)"), t770))
}

///|
let m_cell_list_pass_append_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("M_CELL_LIST_PASS_APPEND")

///|
/// `M_verifier.M_CELL_LIST_PASS_APPEND`
pub fn m_cell_list_pass_append() -> @kernel.Thm {
  m_cell_list_pass_append_c.get()
}

///|
/// ONE_POINT_INTERVAL
fn step_44() -> Unit raise {
  let t783 = @simp.asm_rewrite_tac(@list.List([]))
  let t779 = @term_syntax.parse_term("(i : Num)")
  let t782 = @tactics.first_x_assum(fn(x781 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x776 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s777 = @tactics.mp_tac(x776)
      fn(x778 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s777(x778)
      }
    })(((x780 : @kernel.Thm) => @bool.spec(t779, x780))(x781))
  })
  let t775 = @simp.asm_simp_tac(@list.List([@cart.lambda_beta()]))
  let t774 = @simp.rewrite_tac(@list.List([@equal.gsym(@cart.lambda_unique())]))
  let t773 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@cart.lambda_eta())]))
  let t772 = @simp.simp_tac(@list.List([@realax.real_le_refl()]))
  let t771 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, N])"))
  let t784 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_sing(), @vectors.in_interval()]))), t771), @tactics.eq_tac), t772), @tactics.disch_tac), t773), t774), @tactics.gen_tac), @tactics.disch_tac), t775), t782), t783), @int.arith_tac)
  one_point_interval_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, N], interval([(x, x)]) == {x}"), t784))
}

///|
let one_point_interval_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ONE_POINT_INTERVAL")

///|
/// `M_verifier.ONE_POINT_INTERVAL`
pub fn one_point_interval() -> @kernel.Thm {
  one_point_interval_c.get()
}

///|
/// M_CELL_LIST_INCREASING_PASS_LEMMA
fn step_45() -> Unit raise {
  let t908 = @simp.asm_simp_tac(@list.List([one_point_interval(), @sets.in_sing()]))
  let t906 = @simp.asm_simp_tac(@list.List([@cart.lambda_beta()]))
  let t905 = @simp.expand_tac("zz")
  let t904 = @simp.expand_tac("xx")
  let t907 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@iterate.in_numseg()])), @tactics.gen_tac), @tactics.disch_tac), t904), t905), t906), @tactics.all_tac])
  let t903 = @simp.asm_rewrite_tac(@list.List([@realax.real_le_refl(), m_cell_pass()]))
  let t896 = @term_syntax.parse_term("(f : (Cart[Real, N]) -> Real)")
  let t897 = @term_syntax.parse_term("real_of_num(0)")
  let t898 = @term_syntax.parse_term("(domain : (Cart[Real, N], Cart[Real, N]))")
  let t899 = @term_syntax.parse_term("(zz : Cart[Real, N])")
  let t900 = @term_syntax.parse_term("(zz : Cart[Real, N])")
  let t901 = @term_syntax.parse_term("(xx : Cart[Real, N])")
  let t902 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(j : Num)"), t901, t900, t899, t898, t897, t896]), m_cell_increasing_pass_lemma()))
  let t895 = @simp.asm_rewrite_tac(@list.List([]))
  let t891 = @term_syntax.parse_term("(f : (Cart[Real, N]) -> Real)")
  let t894 = @tactics.disch_then(fn(x893 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x888 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s889 = @tactics.mp_tac(x888)
      fn(x890 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s889(x890)
      }
    })(((x892 : @kernel.Thm) => @bool.spec(t891, x892))(x893))
  })
  let t887 = @simp.rewrite_tac(@list.List([@equal.gsym(@lists.all_mem())]))
  let t886 = @tactics.first_x_assum(fn(x885 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x881 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s882 = @tactics.mp_tac(x881)
      fn(x883 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s882(x883)
      }
    })((fn(x884 : @kernel.Thm) -> @kernel.Thm raise {
      let th_1 = x884
      if @basics.is_binary("ALL", @kernel.concl(th_1)) {
        th_1
      } else {
        raise Failure("")
      }
    })(x885))
  })
  let t880 = @simp.asm_rewrite_tac(@list.List([]))
  let t879 = @tactics.exists_tac(@term_syntax.parse_term("(f : (Cart[Real, N]) -> Real)"))
  let t878 = @tactics.disch_then(@tactics.choose_then(fn(x875 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s876 = @tactics.assume_tac(x875)
    fn(x877 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s876(x877)
    }
  }))
  let t873 = @simp.asm_rewrite_tac(@list.List([]))
  let t869 = @term_syntax.parse_term("(i : Num)")
  let t872 = @tactics.disch_then(fn(x871 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x866 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s867 = @tactics.mp_tac(x866)
      fn(x868 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s867(x868)
      }
    })(((x870 : @kernel.Thm) => @bool.spec(t869, x870))(x871))
  })
  let t865 = @simp.rewrite_tac(@list.List([@vectors.in_interval()]))
  let t864 = @tactics.undisch_tac(@term_syntax.parse_term("IN((y : Cart[Real, N]), interval([((x : Cart[Real, N]), (z : Cart[Real, N]))]))"))
  let t863 = @tactics.disch_then(fn(x861 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x861
    @simp.rewrite_tac(@list.List([th]))
  })
  let t860 = @simp.asm_rewrite_tac(@list.List([@iterate.in_numseg()]))
  let t856 = @term_syntax.parse_term("(i : Num)")
  let t859 = @tactics.first_x_assum(fn(x858 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x853 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s854 = @tactics.mp_tac(x853)
      fn(x855 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s854(x855)
      }
    })(((x857 : @kernel.Thm) => @bool.spec(t856, x857))(x858))
  })
  let t852 = @simp.asm_rewrite_tac(@list.List([@realax.real_le_refl()]))
  let t851 = @simp.asm_simp_tac(@list.List([@cart.lambda_beta()]))
  let t850 = @simp.expand_tac("zz")
  let t874 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.in_interval()])), @tactics.gen_tac), @tactics.disch_tac), t850), t851), @class.cond_cases_tac), t852), t859), t860), t863), t864), t865), t872), t873), @tactics.all_tac])
  let t846 = @term_syntax.parse_term("(zz : Cart[Real, N])")
  let t849 = @tactics.first_x_assum(fn(x848 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x843 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s844 = @tactics.mp_tac(x843)
      fn(x845 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s844(x845)
      }
    })(((x847 : @kernel.Thm) => @bool.spec(t846, x847))(x848))
  })
  let t841 = @simp.asm_rewrite_tac(@list.List([]))
  let t837 = @term_syntax.parse_term("(i : Num)")
  let t840 = @tactics.disch_then(fn(x839 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x834 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s835 = @tactics.mp_tac(x834)
      fn(x836 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s835(x836)
      }
    })(((x838 : @kernel.Thm) => @bool.spec(t837, x838))(x839))
  })
  let t833 = @simp.rewrite_tac(@list.List([@vectors.in_interval()]))
  let t832 = @tactics.undisch_tac(@term_syntax.parse_term("IN((y : Cart[Real, N]), interval([((x : Cart[Real, N]), (z : Cart[Real, N]))]))"))
  let t831 = @simp.asm_rewrite_tac(@list.List([@realax.real_le_refl()]))
  let t830 = @simp.asm_simp_tac(@list.List([@cart.lambda_beta()]))
  let t829 = @simp.expand_tac("zz")
  let t828 = @simp.expand_tac("xx")
  let t842 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.in_interval()])), @tactics.gen_tac), @tactics.disch_tac), t828), t829), t830), @class.cond_cases_tac), t831), t832), t833), t840), t841), @tactics.all_tac])
  let t827 = @tactics.subgoal_then(@term_syntax.parse_term("IN((y : Cart[Real, N]), interval([((xx : Cart[Real, N]), (zz : Cart[Real, N]))]))"), fn(x824 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s825 = @tactics.assume_tac(x824)
    fn(x826 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s825(x826)
    }
  })
  let t822 = @simp.asm_rewrite_tac(@list.List([]))
  let t818 = @term_syntax.parse_term("(i : Num)")
  let t821 = @tactics.disch_then(fn(x820 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x815 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s816 = @tactics.mp_tac(x815)
      fn(x817 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s816(x817)
      }
    })(((x819 : @kernel.Thm) => @bool.spec(t818, x819))(x820))
  })
  let t814 = @simp.rewrite_tac(@list.List([@vectors.in_interval()]))
  let t813 = @tactics.undisch_tac(@term_syntax.parse_term("IN((y : Cart[Real, N]), interval([((x : Cart[Real, N]), (z : Cart[Real, N]))]))"))
  let t812 = @simp.asm_rewrite_tac(@list.List([]))
  let t811 = @simp.asm_simp_tac(@list.List([@cart.lambda_beta()]))
  let t810 = @simp.expand_tac("zz")
  let t809 = @simp.expand_tac("xx")
  let t808 = @simp.asm_rewrite_tac(@list.List([]))
  let t804 = @term_syntax.parse_term("(i : Num)")
  let t807 = @tactics.first_x_assum(fn(x806 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x801 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s802 = @tactics.mp_tac(x801)
      fn(x803 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s802(x803)
      }
    })(((x805 : @kernel.Thm) => @bool.spec(t804, x805))(x806))
  })
  let t800 = @tactics.disch_then(fn(x797 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s798 = ((x796 : @kernel.Thm) => @tactics.label_tac("in1", x796))(x797)
    fn(x799 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s798(x799)
    }
  })
  let t795 = @tactics.x_gen_tac(@term_syntax.parse_term("(t : Cart[Real, N])"))
  let t794 = @simp.rewrite_tac(@list.List([@vectors.in_interval()]))
  let t793 = @simp.asm_rewrite_tac(@list.List([@sets.subset()]))
  let t792 = @tactics.exists_tac(@term_syntax.parse_term("interval([((x : Cart[Real, N]), (z : Cart[Real, N]))])"))
  let t823 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.subset_trans()), t792), t793), t794), t795), t800), @tactics.gen_tac), @tactics.disch_tac), t807), t808), t809), t810), t811), @class.cond_cases_tac), t812), t813), t814), t821), t822), @int.arith_tac), @tactics.all_tac])
  let t791 = @tactics.subgoal_then(@term_syntax.parse_term("SUBSET(interval([((xx : Cart[Real, N]), (zz : Cart[Real, N]))]), interval([(domain : (Cart[Real, N], Cart[Real, N]))]))"), fn(x788 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s789 = @tactics.assume_tac(x788)
    fn(x790 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s789(x790)
    }
  })
  let t787 = @simp.abbrev_tac(@term_syntax.parse_term("(zz : Cart[Real, N]) == lambda((i : Num) => if i == (j : Num) { op_dollar((z : Cart[Real, N]), i) } else { op_dollar((y : Cart[Real, N]), i) })"))
  let t786 = @simp.abbrev_tac(@term_syntax.parse_term("(xx : Cart[Real, N]) == lambda((i : Num) => if i == (j : Num) { op_dollar((x : Cart[Real, N]), i) } else { op_dollar((y : Cart[Real, N]), i) })"))
  let t785 = @tactics.repeat_tac(@tactics.strip_tac)
  let t909 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.subset(), m_cell_list_pass_alt()])), t785), t786), t787), t791), t823), t827), t842), t849), @tactics.ants_tac), t874), t878), t879), t880), t886), t887), t894), t895), @tactics.strip_tac), t902), t903), @tactics.ants_tac), t907), t908)
  m_cell_list_increasing_pass_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ j : Num, ∀ x : Cart[Real, N], ∀ z : Cart[Real, N], ∀ u : Cart[Real, N], ∀ domain : (Cart[Real, N], Cart[Real, N]), ∀ fs : List[(Cart[Real, N]) -> Real], (SUBSET : ((Cart[Real, N]) -> Bool, (Cart[Real, N]) -> Bool) -> Bool)((interval : (List[(Cart[Real, N], Cart[Real, N])], Cart[Real, N]) -> Bool)([(x, z)]), (interval : (List[(Cart[Real, N], Cart[Real, N])], Cart[Real, N]) -> Bool)([domain])) → (∀ i : Num, (IN : (Num, (Num) -> Bool) -> Bool)(i, op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)))) → !(i == j) → (op_dollar : (Cart[Real, N], Num) -> Real)(u, i) == (op_dollar : (Cart[Real, N], Num) -> Real)(x, i)) → (op_dollar : (Cart[Real, N], Num) -> Real)(u, j) == (op_dollar : (Cart[Real, N], Num) -> Real)(z, j) → (ALL : (((Cart[Real, N]) -> Real) -> Bool, List[(Cart[Real, N]) -> Real]) -> Bool)((f : (Cart[Real, N]) -> Real) => (diff2c_domain : ((Cart[Real, N], Cart[Real, N]), (Cart[Real, N]) -> Real) -> Bool)(domain, f) && (∀ y : Cart[Real, N], (IN : (Cart[Real, N], (Cart[Real, N]) -> Bool) -> Bool)(y, (interval : (List[(Cart[Real, N], Cart[Real, N])], Cart[Real, N]) -> Bool)([domain])) → real_of_num(0) <= (partial : (Num, (Cart[Real, N]) -> Real, Cart[Real, N]) -> Real)(j, f, y)), fs) → (m_cell_list_pass : (List[(Cart[Real, N]) -> Real], (Cart[Real, N], Cart[Real, N])) -> Bool)(fs, (u, z)) → (m_cell_list_pass : (List[(Cart[Real, N]) -> Real], (Cart[Real, N], Cart[Real, N])) -> Bool)(fs, (x, z))"), t909))
}

///|
let m_cell_list_increasing_pass_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("M_CELL_LIST_INCREASING_PASS_LEMMA")

///|
/// `M_verifier.M_CELL_LIST_INCREASING_PASS_LEMMA`
pub fn m_cell_list_increasing_pass_lemma() -> @kernel.Thm {
  m_cell_list_increasing_pass_lemma_c.get()
}

///|
/// M_CELL_LIST_DECREASING_PASS_LEMMA
fn step_46() -> Unit raise {
  let t1033 = @simp.asm_simp_tac(@list.List([one_point_interval(), @sets.in_sing()]))
  let t1031 = @simp.asm_simp_tac(@list.List([@cart.lambda_beta()]))
  let t1030 = @simp.expand_tac("zz")
  let t1029 = @simp.expand_tac("xx")
  let t1032 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@iterate.in_numseg()])), @tactics.gen_tac), @tactics.disch_tac), t1029), t1030), t1031), @tactics.all_tac])
  let t1028 = @simp.asm_rewrite_tac(@list.List([@realax.real_le_refl(), m_cell_pass()]))
  let t1021 = @term_syntax.parse_term("(f : (Cart[Real, N]) -> Real)")
  let t1022 = @term_syntax.parse_term("real_of_num(0)")
  let t1023 = @term_syntax.parse_term("(domain : (Cart[Real, N], Cart[Real, N]))")
  let t1024 = @term_syntax.parse_term("(xx : Cart[Real, N])")
  let t1025 = @term_syntax.parse_term("(zz : Cart[Real, N])")
  let t1026 = @term_syntax.parse_term("(xx : Cart[Real, N])")
  let t1027 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(j : Num)"), t1026, t1025, t1024, t1023, t1022, t1021]), m_cell_decreasing_pass_lemma()))
  let t1020 = @simp.asm_rewrite_tac(@list.List([]))
  let t1016 = @term_syntax.parse_term("(f : (Cart[Real, N]) -> Real)")
  let t1019 = @tactics.disch_then(fn(x1018 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1013 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1014 = @tactics.mp_tac(x1013)
      fn(x1015 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1014(x1015)
      }
    })(((x1017 : @kernel.Thm) => @bool.spec(t1016, x1017))(x1018))
  })
  let t1012 = @simp.rewrite_tac(@list.List([@equal.gsym(@lists.all_mem())]))
  let t1011 = @tactics.first_x_assum(fn(x1010 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1006 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1007 = @tactics.mp_tac(x1006)
      fn(x1008 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1007(x1008)
      }
    })((fn(x1009 : @kernel.Thm) -> @kernel.Thm raise {
      let th_1 = x1009
      if @basics.is_binary("ALL", @kernel.concl(th_1)) {
        th_1
      } else {
        raise Failure("")
      }
    })(x1010))
  })
  let t1005 = @simp.asm_rewrite_tac(@list.List([]))
  let t1004 = @tactics.exists_tac(@term_syntax.parse_term("(f : (Cart[Real, N]) -> Real)"))
  let t1003 = @tactics.disch_then(@tactics.choose_then(fn(x1000 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1001 = @tactics.assume_tac(x1000)
    fn(x1002 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1001(x1002)
    }
  }))
  let t998 = @simp.asm_rewrite_tac(@list.List([]))
  let t994 = @term_syntax.parse_term("(i : Num)")
  let t997 = @tactics.disch_then(fn(x996 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x991 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s992 = @tactics.mp_tac(x991)
      fn(x993 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s992(x993)
      }
    })(((x995 : @kernel.Thm) => @bool.spec(t994, x995))(x996))
  })
  let t990 = @simp.rewrite_tac(@list.List([@vectors.in_interval()]))
  let t989 = @tactics.undisch_tac(@term_syntax.parse_term("IN((y : Cart[Real, N]), interval([((x : Cart[Real, N]), (z : Cart[Real, N]))]))"))
  let t988 = @tactics.disch_then(fn(x986 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x986
    @simp.rewrite_tac(@list.List([th]))
  })
  let t985 = @simp.asm_rewrite_tac(@list.List([@iterate.in_numseg()]))
  let t981 = @term_syntax.parse_term("(i : Num)")
  let t984 = @tactics.first_x_assum(fn(x983 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x978 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s979 = @tactics.mp_tac(x978)
      fn(x980 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s979(x980)
      }
    })(((x982 : @kernel.Thm) => @bool.spec(t981, x982))(x983))
  })
  let t977 = @simp.asm_rewrite_tac(@list.List([@realax.real_le_refl()]))
  let t976 = @simp.asm_simp_tac(@list.List([@cart.lambda_beta()]))
  let t975 = @simp.expand_tac("xx")
  let t999 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.in_interval()])), @tactics.gen_tac), @tactics.disch_tac), t975), t976), @class.cond_cases_tac), t977), t984), t985), t988), t989), t990), t997), t998), @tactics.all_tac])
  let t971 = @term_syntax.parse_term("(xx : Cart[Real, N])")
  let t974 = @tactics.first_x_assum(fn(x973 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x968 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s969 = @tactics.mp_tac(x968)
      fn(x970 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s969(x970)
      }
    })(((x972 : @kernel.Thm) => @bool.spec(t971, x972))(x973))
  })
  let t966 = @simp.asm_rewrite_tac(@list.List([]))
  let t962 = @term_syntax.parse_term("(i : Num)")
  let t965 = @tactics.disch_then(fn(x964 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x959 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s960 = @tactics.mp_tac(x959)
      fn(x961 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s960(x961)
      }
    })(((x963 : @kernel.Thm) => @bool.spec(t962, x963))(x964))
  })
  let t958 = @simp.rewrite_tac(@list.List([@vectors.in_interval()]))
  let t957 = @tactics.undisch_tac(@term_syntax.parse_term("IN((y : Cart[Real, N]), interval([((x : Cart[Real, N]), (z : Cart[Real, N]))]))"))
  let t956 = @simp.asm_rewrite_tac(@list.List([@realax.real_le_refl()]))
  let t955 = @simp.asm_simp_tac(@list.List([@cart.lambda_beta()]))
  let t954 = @simp.expand_tac("zz")
  let t953 = @simp.expand_tac("xx")
  let t967 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.in_interval()])), @tactics.gen_tac), @tactics.disch_tac), t953), t954), t955), @class.cond_cases_tac), t956), t957), t958), t965), t966), @tactics.all_tac])
  let t952 = @tactics.subgoal_then(@term_syntax.parse_term("IN((y : Cart[Real, N]), interval([((xx : Cart[Real, N]), (zz : Cart[Real, N]))]))"), fn(x949 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s950 = @tactics.assume_tac(x949)
    fn(x951 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s950(x951)
    }
  })
  let t947 = @simp.asm_rewrite_tac(@list.List([]))
  let t943 = @term_syntax.parse_term("(i : Num)")
  let t946 = @tactics.disch_then(fn(x945 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x940 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s941 = @tactics.mp_tac(x940)
      fn(x942 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s941(x942)
      }
    })(((x944 : @kernel.Thm) => @bool.spec(t943, x944))(x945))
  })
  let t939 = @simp.rewrite_tac(@list.List([@vectors.in_interval()]))
  let t938 = @tactics.undisch_tac(@term_syntax.parse_term("IN((y : Cart[Real, N]), interval([((x : Cart[Real, N]), (z : Cart[Real, N]))]))"))
  let t937 = @simp.asm_rewrite_tac(@list.List([]))
  let t936 = @simp.asm_simp_tac(@list.List([@cart.lambda_beta()]))
  let t935 = @simp.expand_tac("zz")
  let t934 = @simp.expand_tac("xx")
  let t933 = @simp.asm_rewrite_tac(@list.List([]))
  let t929 = @term_syntax.parse_term("(i : Num)")
  let t932 = @tactics.first_x_assum(fn(x931 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x926 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s927 = @tactics.mp_tac(x926)
      fn(x928 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s927(x928)
      }
    })(((x930 : @kernel.Thm) => @bool.spec(t929, x930))(x931))
  })
  let t925 = @tactics.disch_then(fn(x922 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s923 = ((x921 : @kernel.Thm) => @tactics.label_tac("in1", x921))(x922)
    fn(x924 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s923(x924)
    }
  })
  let t920 = @tactics.x_gen_tac(@term_syntax.parse_term("(t : Cart[Real, N])"))
  let t919 = @simp.rewrite_tac(@list.List([@vectors.in_interval()]))
  let t918 = @simp.asm_rewrite_tac(@list.List([@sets.subset()]))
  let t917 = @tactics.exists_tac(@term_syntax.parse_term("interval([((x : Cart[Real, N]), (z : Cart[Real, N]))])"))
  let t948 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.subset_trans()), t917), t918), t919), t920), t925), @tactics.gen_tac), @tactics.disch_tac), t932), t933), t934), t935), t936), @class.cond_cases_tac), t937), t938), t939), t946), t947), @int.arith_tac), @tactics.all_tac])
  let t916 = @tactics.subgoal_then(@term_syntax.parse_term("SUBSET(interval([((xx : Cart[Real, N]), (zz : Cart[Real, N]))]), interval([(domain : (Cart[Real, N], Cart[Real, N]))]))"), fn(x913 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s914 = @tactics.assume_tac(x913)
    fn(x915 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s914(x915)
    }
  })
  let t912 = @simp.abbrev_tac(@term_syntax.parse_term("(zz : Cart[Real, N]) == lambda((i : Num) => if i == (j : Num) { op_dollar((z : Cart[Real, N]), i) } else { op_dollar((y : Cart[Real, N]), i) })"))
  let t911 = @simp.abbrev_tac(@term_syntax.parse_term("(xx : Cart[Real, N]) == lambda((i : Num) => if i == (j : Num) { op_dollar((x : Cart[Real, N]), i) } else { op_dollar((y : Cart[Real, N]), i) })"))
  let t910 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1034 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.subset(), m_cell_list_pass_alt()])), t910), t911), t912), t916), t948), t952), t967), t974), @tactics.ants_tac), t999), t1003), t1004), t1005), t1011), t1012), t1019), t1020), @tactics.strip_tac), t1027), t1028), @tactics.ants_tac), t1032), t1033)
  m_cell_list_decreasing_pass_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ j : Num, ∀ x : Cart[Real, N], ∀ z : Cart[Real, N], ∀ u : Cart[Real, N], ∀ domain : (Cart[Real, N], Cart[Real, N]), ∀ fs : List[(Cart[Real, N]) -> Real], (SUBSET : ((Cart[Real, N]) -> Bool, (Cart[Real, N]) -> Bool) -> Bool)((interval : (List[(Cart[Real, N], Cart[Real, N])], Cart[Real, N]) -> Bool)([(x, z)]), (interval : (List[(Cart[Real, N], Cart[Real, N])], Cart[Real, N]) -> Bool)([domain])) → (∀ i : Num, (IN : (Num, (Num) -> Bool) -> Bool)(i, op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)))) → !(i == j) → (op_dollar : (Cart[Real, N], Num) -> Real)(u, i) == (op_dollar : (Cart[Real, N], Num) -> Real)(z, i)) → (op_dollar : (Cart[Real, N], Num) -> Real)(u, j) == (op_dollar : (Cart[Real, N], Num) -> Real)(x, j) → (ALL : (((Cart[Real, N]) -> Real) -> Bool, List[(Cart[Real, N]) -> Real]) -> Bool)((f : (Cart[Real, N]) -> Real) => (diff2c_domain : ((Cart[Real, N], Cart[Real, N]), (Cart[Real, N]) -> Real) -> Bool)(domain, f) && (∀ y : Cart[Real, N], (IN : (Cart[Real, N], (Cart[Real, N]) -> Bool) -> Bool)(y, (interval : (List[(Cart[Real, N], Cart[Real, N])], Cart[Real, N]) -> Bool)([domain])) → (partial : (Num, (Cart[Real, N]) -> Real, Cart[Real, N]) -> Real)(j, f, y) <= real_of_num(0)), fs) → (m_cell_list_pass : (List[(Cart[Real, N]) -> Real], (Cart[Real, N], Cart[Real, N])) -> Bool)(fs, (x, u)) → (m_cell_list_pass : (List[(Cart[Real, N]) -> Real], (Cart[Real, N], Cart[Real, N])) -> Bool)(fs, (x, z))"), t1034))
}

///|
let m_cell_list_decreasing_pass_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("M_CELL_LIST_DECREASING_PASS_LEMMA")

///|
/// `M_verifier.M_CELL_LIST_DECREASING_PASS_LEMMA`
pub fn m_cell_list_decreasing_pass_lemma() -> @kernel.Thm {
  m_cell_list_decreasing_pass_lemma_c.get()
}

///|
/// ZERO_EQ_ZERO_CONST
fn step_47() -> Unit raise {
  let t1035 = @simp.rewrite_tac(@list.List([@nums.numeral()]))
  zero_eq_zero_const_c.set(@tactics.prove(@term_syntax.parse_term("0 == _0"), t1035))
}

///|
let zero_eq_zero_const_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ZERO_EQ_ZERO_CONST")

///|
/// `M_verifier.ZERO_EQ_ZERO_CONST`
pub fn zero_eq_zero_const() -> @kernel.Thm {
  zero_eq_zero_const_c.get()
}

///|
/// `gen_increasing_lemma`
pub fn gen_increasing_lemma(x1036 : Int64, x1037 : Int64) -> @kernel.Thm raise {
  let n = x1036
  let j = x1037
  let mk_vars : (String) -> @list.List[@kernel.Term] raise = fn(x1038 : String) -> @list.List[@kernel.Term] raise {
    let name = x1038
    @lib.map(fn(x1039 : Int64) -> @kernel.Term raise {
      let i = x1039
      @kernel.mk_var((name + Int64::to_string(i)), @misc_vars.real_ty())
    }, @lib.range(1L, n))
  }
  let xs = mk_vars("x")
  let zs = mk_vars("z")
  let j_tm = @nums.mk_small_numeral(j)
  let x_tm = @m_taylor.mk_vector_list(xs)
  let z_tm = @m_taylor.mk_vector_list(zs)
  let u_tm = @m_taylor.mk_vector_list(@lib.map(fn(x1040 : Int64) -> @kernel.Term raise {
    let i_1 = x1040
    let t1041 = @lib.int64_to_int((i_1 - 1L))
    @lib.list_nth(if (i_1 == j) {
      zs
    } else {
      xs
    }, t1041)
  }, @lib.range(1L, n)))
  let th0 = @bool.spec_all(((x1042 : @kernel.Thm) => @bool.ispecl(@list.List([j_tm, x_tm, z_tm, u_tm]), x1042))(m_cell_increasing_pass_lemma()))
  let t1043 = @m_taylor.gen_in_interval(n)
  let th1 = @simp.rewrite_rule(@list.List([@lib.array_get(@m_taylor.dimindex_array(), @lib.int64_to_int(n)), @iterate.in_numseg(), t1043, @calc_num.arith()]))(th0)
  let th2 = @simp.rewrite_rule(@lib.array_to_list(@lib.array_get(@m_taylor.comp_thms_array(), @lib.int64_to_int(n))))(th1)
  let th3 = @m_taylor.my_rule_num(th2)
  let t1046 = @lib.last(@kernel.hyp(th3))
  let t1044 = @simp.once_rewrite_rule(@list.List([@equal.gsym(zero_eq_zero_const())]))
  (fn(x1045 : @kernel.Thm) -> @kernel.Thm raise {
    @bool.undisch_all(t1044(x1045))
  })(((x1047 : @kernel.Thm) => @bool.disch(t1046, x1047))(th3))
}

///|
/// `gen_mono_lemma0`
pub fn gen_mono_lemma0(x1048 : @kernel.Thm) -> @kernel.Thm raise {
  let th = x1048
  let h2 = @lib.list_nth(@kernel.hyp(th), 1)
  let domain_tm = (fn(x1049 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhand(@kernel.rand(x1049))
  })(@equal.lhand(h2))
  let domain_var = @kernel.mk_var("domain", @kernel.type_of(domain_tm))
  let t1050 = @simp.rewrite_rule(@list.List([@sets.subset_refl()]))
  (fn(x1052 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x1051 : @kernel.Thm) -> @kernel.Thm raise {
      @bool.undisch_all(t1050(x1051))
    })(@bool.disch_all(x1052))
  })(((x1053 : @kernel.Thm) => @kernel.inst_rule(@list.List([(domain_tm, domain_var)]), x1053))(th))
}

///|
/// incr_gen_thms_array
fn step_48() -> Unit raise {
  incr_gen_thms_array_c.set(@lib.array_init((@m_taylor.max_dim() + 1L), fn(x1054 : Int64) -> FixedArray[@kernel.Thm] raise {
    let n = x1054
    @lib.array_init((n + 1L), fn(x1055 : Int64) -> @kernel.Thm raise {
      let j = x1055
      if (j < 1L) {
        @bool.truth()
      } else {
        gen_increasing_lemma(n, j)
      }
    })
  }))
}

///|
let incr_gen_thms_array_c : @lib.Cell[FixedArray[FixedArray[@kernel.Thm]]] = @lib.Cell::new("incr_gen_thms_array")

///|
/// `M_verifier.incr_gen_thms_array`
pub fn incr_gen_thms_array() -> FixedArray[FixedArray[@kernel.Thm]] {
  incr_gen_thms_array_c.get()
}

///|
/// incr_thms_array
fn step_49() -> Unit raise {
  incr_thms_array_c.set(@lib.array_init((@m_taylor.max_dim() + 1L), fn(x1056 : Int64) -> FixedArray[@kernel.Thm] raise {
    let n = x1056
    @lib.array_init((n + 1L), fn(x1057 : Int64) -> @kernel.Thm raise {
      let j = x1057
      if (j < 1L) {
        @bool.truth()
      } else {
        gen_mono_lemma0(@lib.array_get(@lib.array_get(incr_gen_thms_array(), @lib.int64_to_int(n)), @lib.int64_to_int(j)))
      }
    })
  }))
}

///|
let incr_thms_array_c : @lib.Cell[FixedArray[FixedArray[@kernel.Thm]]] = @lib.Cell::new("incr_thms_array")

///|
/// `M_verifier.incr_thms_array`
pub fn incr_thms_array() -> FixedArray[FixedArray[@kernel.Thm]] {
  incr_thms_array_c.get()
}

///|
/// `gen_decreasing_lemma`
pub fn gen_decreasing_lemma(x1058 : Int64, x1059 : Int64) -> @kernel.Thm raise {
  let n = x1058
  let j = x1059
  let mk_vars : (String) -> @list.List[@kernel.Term] raise = fn(x1060 : String) -> @list.List[@kernel.Term] raise {
    let name = x1060
    @lib.map(fn(x1061 : Int64) -> @kernel.Term raise {
      let i = x1061
      @kernel.mk_var((name + Int64::to_string(i)), @misc_vars.real_ty())
    }, @lib.range(1L, n))
  }
  let xs = mk_vars("x")
  let zs = mk_vars("z")
  let j_tm = @nums.mk_small_numeral(j)
  let x_tm = @m_taylor.mk_vector_list(xs)
  let z_tm = @m_taylor.mk_vector_list(zs)
  let u_tm = @m_taylor.mk_vector_list(@lib.map(fn(x1062 : Int64) -> @kernel.Term raise {
    let i_1 = x1062
    let t1063 = @lib.int64_to_int((i_1 - 1L))
    @lib.list_nth(if (i_1 == j) {
      xs
    } else {
      zs
    }, t1063)
  }, @lib.range(1L, n)))
  let th0 = @bool.spec_all(((x1064 : @kernel.Thm) => @bool.ispecl(@list.List([j_tm, x_tm, z_tm, u_tm]), x1064))(m_cell_decreasing_pass_lemma()))
  let t1065 = @m_taylor.gen_in_interval(n)
  let th1 = @simp.rewrite_rule(@list.List([@lib.array_get(@m_taylor.dimindex_array(), @lib.int64_to_int(n)), @iterate.in_numseg(), t1065, @calc_num.arith()]))(th0)
  let th2 = @simp.rewrite_rule(@lib.array_to_list(@lib.array_get(@m_taylor.comp_thms_array(), @lib.int64_to_int(n))))(th1)
  let th3 = @m_taylor.my_rule_num(th2)
  let t1068 = @lib.last(@kernel.hyp(th3))
  let t1066 = @simp.once_rewrite_rule(@list.List([@equal.gsym(zero_eq_zero_const())]))
  (fn(x1067 : @kernel.Thm) -> @kernel.Thm raise {
    @bool.undisch_all(t1066(x1067))
  })(((x1069 : @kernel.Thm) => @bool.disch(t1068, x1069))(th3))
}

///|
/// decr_gen_thms_array
fn step_50() -> Unit raise {
  decr_gen_thms_array_c.set(@lib.array_init((@m_taylor.max_dim() + 1L), fn(x1070 : Int64) -> FixedArray[@kernel.Thm] raise {
    let n = x1070
    @lib.array_init((n + 1L), fn(x1071 : Int64) -> @kernel.Thm raise {
      let j = x1071
      if (j < 1L) {
        @bool.truth()
      } else {
        gen_decreasing_lemma(n, j)
      }
    })
  }))
}

///|
let decr_gen_thms_array_c : @lib.Cell[FixedArray[FixedArray[@kernel.Thm]]] = @lib.Cell::new("decr_gen_thms_array")

///|
/// `M_verifier.decr_gen_thms_array`
pub fn decr_gen_thms_array() -> FixedArray[FixedArray[@kernel.Thm]] {
  decr_gen_thms_array_c.get()
}

///|
/// decr_thms_array
fn step_51() -> Unit raise {
  decr_thms_array_c.set(@lib.array_init((@m_taylor.max_dim() + 1L), fn(x1072 : Int64) -> FixedArray[@kernel.Thm] raise {
    let n = x1072
    @lib.array_init((n + 1L), fn(x1073 : Int64) -> @kernel.Thm raise {
      let j = x1073
      if (j < 1L) {
        @bool.truth()
      } else {
        gen_mono_lemma0(@lib.array_get(@lib.array_get(decr_gen_thms_array(), @lib.int64_to_int(n)), @lib.int64_to_int(j)))
      }
    })
  }))
}

///|
let decr_thms_array_c : @lib.Cell[FixedArray[FixedArray[@kernel.Thm]]] = @lib.Cell::new("decr_thms_array")

///|
/// `M_verifier.decr_thms_array`
pub fn decr_thms_array() -> FixedArray[FixedArray[@kernel.Thm]] {
  decr_thms_array_c.get()
}

///|
/// `gen_convex_max_lemma`
pub fn gen_convex_max_lemma(x1074 : Int64, x1075 : Int64) -> @kernel.Thm raise {
  let n = x1074
  let j = x1075
  let xs = mk_real_vars(n, "x")
  let zs = mk_real_vars(n, "z")
  let j_tm = @nums.mk_small_numeral(j)
  let x_tm = @m_taylor.mk_vector_list(xs)
  let z_tm = @m_taylor.mk_vector_list(zs)
  let u_tm = @m_taylor.mk_vector_list(@lib.map(fn(x1076 : Int64) -> @kernel.Term raise {
    let i = x1076
    let t1077 = @lib.int64_to_int((i - 1L))
    @lib.list_nth(if (i == j) {
      xs
    } else {
      zs
    }, t1077)
  }, @lib.range(1L, n)))
  let v_tm = @m_taylor.mk_vector_list(@lib.map(fn(x1078 : Int64) -> @kernel.Term raise {
    let i_1 = x1078
    let t1079 = @lib.int64_to_int((i_1 - 1L))
    @lib.list_nth(if (i_1 == j) {
      zs
    } else {
      xs
    }, t1079)
  }, @lib.range(1L, n)))
  let th0 = @bool.spec_all(((x1080 : @kernel.Thm) => @bool.ispecl(@list.List([j_tm, x_tm, z_tm, u_tm, v_tm]), x1080))(m_cell_convex_pass_lemma()))
  let t1081 = @m_taylor.gen_in_interval(n)
  let th1 = @simp.rewrite_rule(@list.List([@lib.array_get(@m_taylor.dimindex_array(), @lib.int64_to_int(n)), @iterate.in_numseg(), t1081, @calc_num.arith()]))(th0)
  let th2 = @simp.rewrite_rule(@lib.array_to_list(@lib.array_get(@m_taylor.comp_thms_array(), @lib.int64_to_int(n))))(th1)
  let th3 = @m_taylor.my_rule_num(th2)
  let t1084 = @lib.last(@kernel.hyp(th3))
  let t1082 = @simp.once_rewrite_rule(@list.List([@equal.gsym(zero_eq_zero_const())]))
  (fn(x1083 : @kernel.Thm) -> @kernel.Thm raise {
    @bool.undisch_all(t1082(x1083))
  })(((x1085 : @kernel.Thm) => @bool.disch(t1084, x1085))(th3))
}

///|
/// convex_thms_array
fn step_52() -> Unit raise {
  convex_thms_array_c.set(@lib.array_init((@m_taylor.max_dim() + 1L), fn(x1086 : Int64) -> FixedArray[@kernel.Thm] raise {
    let n = x1086
    @lib.array_init((n + 1L), fn(x1087 : Int64) -> @kernel.Thm raise {
      let j = x1087
      if (j < 1L) {
        @bool.truth()
      } else {
        gen_convex_max_lemma(n, j)
      }
    })
  }))
}

///|
let convex_thms_array_c : @lib.Cell[FixedArray[FixedArray[@kernel.Thm]]] = @lib.Cell::new("convex_thms_array")

///|
/// `M_verifier.convex_thms_array`
pub fn convex_thms_array() -> FixedArray[FixedArray[@kernel.Thm]] {
  convex_thms_array_c.get()
}

///|
/// `m_glue_cells`
pub fn m_glue_cells(x1088 : Int64, x1089 : Int64, x1090 : @kernel.Thm, x1091 : @kernel.Thm) -> @kernel.Thm raise {
  let n = x1088
  let j = x1089
  let pass_th1 = x1090
  let pass_th2 = x1091
  let (f_tm, domain1) = dest_m_cell_pass(@kernel.concl(pass_th1))
  let domain2 = @kernel.rand(@kernel.concl(pass_th2))
  let (x1, z1) = @pair.dest_pair(domain1)
  let (x2, z2) = @pair.dest_pair(domain2)
  let x1s = @m_taylor.dest_vector(x1)
  let x2s = @m_taylor.dest_vector(x2)
  let z2s = @m_taylor.dest_vector(z2)
  let x_vars = @lib.map(fn(x1092 : Int64) -> @kernel.Term raise {
    let i = x1092
    @lib.array_get(@m_taylor.x_vars_array(), @lib.int64_to_int(i))
  }, @lib.range(1L, n))
  let z_vars = @lib.map(fn(x1093 : Int64) -> @kernel.Term raise {
    let i_1 = x1093
    @lib.array_get(@m_taylor.z_vars_array(), @lib.int64_to_int(i_1))
  }, @lib.range(1L, n))
  let f_var = @kernel.mk_var("f", @kernel.type_of(f_tm))
  let t_tm = @lib.list_nth(x2s, @lib.int64_to_int((j - 1L)))
  let t1100 = @lib.array_get(@lib.array_get(glue_thms_array(), @lib.int64_to_int(n)), @lib.int64_to_int(j)).0
  let t1098 = @lib.zip(x1s, x_vars)
  let t1095 = @lib.zip(z2s, z_vars)
  let th0 = (fn(x1097 : @kernel.Thm) -> @kernel.Thm raise {
    ((x1094 : @kernel.Thm) => @kernel.inst_rule(@list.List([(t_tm, @misc_vars.t_var_real()), (f_tm, f_var)]), x1094))(((x1096 : @kernel.Thm) => @kernel.inst_rule(t1095, x1096))(x1097))
  })(((x1099 : @kernel.Thm) => @kernel.inst_rule(t1098, x1099))(t1100))
  ((x1101 : @kernel.Thm) => @misc_functions.my_prove_hyp(pass_th1, x1101))(((x1102 : @kernel.Thm) => @misc_functions.my_prove_hyp(pass_th2, x1102))(th0))
}

///|
/// `m_glue_cells_list`
pub fn m_glue_cells_list(x1103 : Int64, x1104 : Int64, x1105 : @kernel.Thm, x1106 : @kernel.Thm) -> @kernel.Thm raise {
  let n = x1103
  let j = x1104
  let pass_th1 = x1105
  let pass_th2 = x1106
  let (fs1_tm, domain1) = dest_m_cell_pass(@kernel.concl(pass_th1))
  let (fs2_tm, domain2) = dest_m_cell_pass(@kernel.concl(pass_th2))
  let (x1, z1) = @pair.dest_pair(domain1)
  let (x2, z2) = @pair.dest_pair(domain2)
  let x1s = @m_taylor.dest_vector(x1)
  let x2s = @m_taylor.dest_vector(x2)
  let z2s = @m_taylor.dest_vector(z2)
  let x_vars = @lib.map(fn(x1107 : Int64) -> @kernel.Term raise {
    let i = x1107
    @lib.array_get(@m_taylor.x_vars_array(), @lib.int64_to_int(i))
  }, @lib.range(1L, n))
  let z_vars = @lib.map(fn(x1108 : Int64) -> @kernel.Term raise {
    let i_1 = x1108
    @lib.array_get(@m_taylor.z_vars_array(), @lib.int64_to_int(i_1))
  }, @lib.range(1L, n))
  let fs1_var = @kernel.mk_var("fs1", @kernel.type_of(fs1_tm))
  let fs2_var = @kernel.mk_var("fs2", @kernel.type_of(fs2_tm))
  let t_tm = @lib.list_nth(x2s, @lib.int64_to_int((j - 1L)))
  let t1115 = @lib.array_get(@lib.array_get(glue_thms_array(), @lib.int64_to_int(n)), @lib.int64_to_int(j)).1
  let t1113 = @lib.zip(x1s, x_vars)
  let t1110 = @lib.zip(z2s, z_vars)
  let th0 = (fn(x1112 : @kernel.Thm) -> @kernel.Thm raise {
    ((x1109 : @kernel.Thm) => @kernel.inst_rule(@list.List([(t_tm, @misc_vars.t_var_real()), (fs1_tm, fs1_var), (fs2_tm, fs2_var)]), x1109))(((x1111 : @kernel.Thm) => @kernel.inst_rule(t1110, x1111))(x1112))
  })(((x1114 : @kernel.Thm) => @kernel.inst_rule(t1113, x1114))(t1115))
  ((x1116 : @kernel.Thm) => @misc_functions.my_prove_hyp(pass_th1, x1116))(((x1117 : @kernel.Thm) => @misc_functions.my_prove_hyp(pass_th2, x1117))(th0))
}

///|
/// `m_mono_pass_gen`
pub fn m_mono_pass_gen(x1118 : Int64, x1119 : Int64, x1120 : Bool, x1121 : @kernel.Thm, x1122 : @kernel.Thm, x1123 : @kernel.Thm, x1124 : @kernel.Thm) -> @kernel.Thm raise {
  let n = x1118
  let j = x1119
  let decr_flag = x1120
  let diff2_th = x1121
  let partial_mono_th = x1122
  let sub_th = x1123
  let pass_th = x1124
  let (f_tm, domain0) = dest_m_cell_pass(@kernel.concl(pass_th))
  let domain = (fn(x1125 : @kernel.Term) -> @kernel.Term raise {
    @kernel.rand(@kernel.rator(x1125))
  })((fn(x1126 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x1126)
  })(diff2_th))
  let (xv, zv) = (fn(x1129 : @kernel.Term) -> (@kernel.Term, @kernel.Term) raise {
    (fn(x1128 : @kernel.Term) -> (@kernel.Term, @kernel.Term) raise {
      (fn(x1127 : @kernel.Term) -> (@kernel.Term, @kernel.Term) raise {
        @pair.dest_pair(@equal.lhand(x1127))
      })(@kernel.rand(x1128))
    })(@equal.lhand(x1129))
  })((fn(x1130 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x1130)
  })(sub_th))
  let t1131 = if decr_flag {
    @kernel.rand
  } else {
    @equal.lhand
  }
  let bound_tm = (fn(x1135 : @kernel.Term) -> @kernel.Term raise {
    (fn(x1134 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
      (fn(x1132 : @kernel.Term) -> @kernel.Term raise {
        t1131(@kernel.rand(x1132))
      })((fn(x1133 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
        x1133.1
      })(x1134))
    })(@basics.dest_forall(x1135))
  })((fn(x1136 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x1136)
  })(partial_mono_th))
  let xs = @m_taylor.dest_vector(xv)
  let zs = @m_taylor.dest_vector(zv)
  let x_vars = @lib.map(fn(x1137 : Int64) -> @kernel.Term raise {
    let i = x1137
    @lib.array_get(@m_taylor.x_vars_array(), @lib.int64_to_int(i))
  }, @lib.range(1L, n))
  let z_vars = @lib.map(fn(x1138 : Int64) -> @kernel.Term raise {
    let i_1 = x1138
    @lib.array_get(@m_taylor.z_vars_array(), @lib.int64_to_int(i_1))
  }, @lib.range(1L, n))
  let domain_var = @kernel.mk_var("domain", @kernel.type_of(domain))
  let f_var = @kernel.mk_var("f", @kernel.type_of(f_tm))
  let bound_var = @kernel.mk_var(if decr_flag {
    "hi"
  } else {
    "lo"
  }, @misc_vars.real_ty())
  let le_th0 = (if decr_flag {
    @arith_float.float_le0_v1
  } else {
    @arith_float.float_ge0_v1
  })(bound_tm)
  let le_th = try {
    @bool.eqt_elim(le_th0)
  } catch {
    Failure(_) => raise Failure(((("m_mono_pass_gen: j = " + Int64::to_string(j)) + ", th = ") + @printer.string_of_thm(le_th0)))
    e => raise e
  }
  let t1145 = if decr_flag {
    @lib.array_get(@lib.array_get(decr_gen_thms_array(), @lib.int64_to_int(n)), @lib.int64_to_int(j))
  } else {
    @lib.array_get(@lib.array_get(incr_gen_thms_array(), @lib.int64_to_int(n)), @lib.int64_to_int(j))
  }
  let t1143 = @lib.zip(zs, z_vars)
  let t1140 = @lib.zip(xs, x_vars)
  let th0 = (fn(x1142 : @kernel.Thm) -> @kernel.Thm raise {
    ((x1139 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f_tm, f_var), (bound_tm, bound_var), (domain, domain_var)]), x1139))(((x1141 : @kernel.Thm) => @kernel.inst_rule(t1140, x1141))(x1142))
  })(((x1144 : @kernel.Thm) => @kernel.inst_rule(t1143, x1144))(t1145))
  (fn(x1152 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x1150 : @kernel.Thm) -> @kernel.Thm raise {
      (fn(x1148 : @kernel.Thm) -> @kernel.Thm raise {
        ((x1146 : @kernel.Thm) => @misc_functions.my_prove_hyp(le_th, x1146))(((x1147 : @kernel.Thm) => @misc_functions.my_prove_hyp(pass_th, x1147))(x1148))
      })(((x1149 : @kernel.Thm) => @misc_functions.my_prove_hyp(diff2_th, x1149))(x1150))
    })(((x1151 : @kernel.Thm) => @misc_functions.my_prove_hyp(sub_th, x1151))(x1152))
  })(((x1153 : @kernel.Thm) => @misc_functions.my_prove_hyp(partial_mono_th, x1153))(th0))
}

///|
/// `m_incr_pass`
pub fn m_incr_pass(x1154 : Int64, x1155 : Int64, x1156 : Int64, x1157 : @kernel.Thm, x1158 : @kernel.Thm) -> @kernel.Thm raise {
  let n = x1154
  let pp = x1155
  let j = x1156
  let m_taylor_th = x1157
  let pass_th0 = x1158
  let (_, diff2_th, _, _) = @m_taylor.dest_m_taylor_thms(n)(m_taylor_th)
  let partial_bound = @m_taylor.eval_m_taylor_partial_lower(n)(pp)(j)(m_taylor_th)
  let (f_tm, domain0) = dest_m_cell_pass(@kernel.concl(pass_th0))
  let domain = (fn(x1159 : @kernel.Term) -> @kernel.Term raise {
    @kernel.rand(@kernel.rator(x1159))
  })((fn(x1160 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x1160)
  })(diff2_th))
  let lo_tm = (fn(x1164 : @kernel.Term) -> @kernel.Term raise {
    (fn(x1163 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
      (fn(x1161 : @kernel.Term) -> @kernel.Term raise {
        @equal.lhand(@kernel.rand(x1161))
      })((fn(x1162 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
        x1162.1
      })(x1163))
    })(@basics.dest_forall(x1164))
  })((fn(x1165 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x1165)
  })(partial_bound))
  let lo_ge0_th = @bool.eqt_elim(@arith_float.float_ge0_v1(lo_tm))
  let (x_tm, z_tm) = @pair.dest_pair(domain)
  let xs = @m_taylor.dest_vector(x_tm)
  let zs = @m_taylor.dest_vector(z_tm)
  let x_vars = @lib.map(fn(x1166 : Int64) -> @kernel.Term raise {
    let i = x1166
    @lib.array_get(@m_taylor.x_vars_array(), @lib.int64_to_int(i))
  }, @lib.range(1L, n))
  let z_vars = @lib.map(fn(x1167 : Int64) -> @kernel.Term raise {
    let i_1 = x1167
    @lib.array_get(@m_taylor.z_vars_array(), @lib.int64_to_int(i_1))
  }, @lib.range(1L, n))
  let f_var = @kernel.mk_var("f", @kernel.type_of(f_tm))
  let t1174 = @lib.array_get(@lib.array_get(incr_thms_array(), @lib.int64_to_int(n)), @lib.int64_to_int(j))
  let t1172 = @lib.zip(xs, x_vars)
  let t1169 = @lib.zip(zs, z_vars)
  let th0 = (fn(x1171 : @kernel.Thm) -> @kernel.Thm raise {
    ((x1168 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f_tm, f_var), (lo_tm, @misc_vars.lo_var_real())]), x1168))(((x1170 : @kernel.Thm) => @kernel.inst_rule(t1169, x1170))(x1171))
  })(((x1173 : @kernel.Thm) => @kernel.inst_rule(t1172, x1173))(t1174))
  (fn(x1179 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x1177 : @kernel.Thm) -> @kernel.Thm raise {
      ((x1175 : @kernel.Thm) => @misc_functions.my_prove_hyp(lo_ge0_th, x1175))(((x1176 : @kernel.Thm) => @misc_functions.my_prove_hyp(pass_th0, x1176))(x1177))
    })(((x1178 : @kernel.Thm) => @misc_functions.my_prove_hyp(diff2_th, x1178))(x1179))
  })(((x1180 : @kernel.Thm) => @misc_functions.my_prove_hyp(partial_bound, x1180))(th0))
}

///|
/// `m_decr_pass`
pub fn m_decr_pass(x1181 : Int64, x1182 : Int64, x1183 : Int64, x1184 : @kernel.Thm, x1185 : @kernel.Thm) -> @kernel.Thm raise {
  let n = x1181
  let pp = x1182
  let j = x1183
  let m_taylor_th = x1184
  let pass_th0 = x1185
  let (_, diff2_th, _, _) = @m_taylor.dest_m_taylor_thms(n)(m_taylor_th)
  let partial_bound = @m_taylor.eval_m_taylor_partial_upper(n)(pp)(j)(m_taylor_th)
  let (f_tm, domain0) = dest_m_cell_pass(@kernel.concl(pass_th0))
  let domain = (fn(x1186 : @kernel.Term) -> @kernel.Term raise {
    @kernel.rand(@kernel.rator(x1186))
  })((fn(x1187 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x1187)
  })(diff2_th))
  let hi_tm = (fn(x1191 : @kernel.Term) -> @kernel.Term raise {
    (fn(x1190 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
      (fn(x1188 : @kernel.Term) -> @kernel.Term raise {
        @kernel.rand(@kernel.rand(x1188))
      })((fn(x1189 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
        x1189.1
      })(x1190))
    })(@basics.dest_forall(x1191))
  })((fn(x1192 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x1192)
  })(partial_bound))
  let hi_le0_th = @bool.eqt_elim(@arith_float.float_le0_v1(hi_tm))
  let (x_tm, z_tm) = @pair.dest_pair(domain)
  let xs = @m_taylor.dest_vector(x_tm)
  let zs = @m_taylor.dest_vector(z_tm)
  let x_vars = @lib.map(fn(x1193 : Int64) -> @kernel.Term raise {
    let i = x1193
    @lib.array_get(@m_taylor.x_vars_array(), @lib.int64_to_int(i))
  }, @lib.range(1L, n))
  let z_vars = @lib.map(fn(x1194 : Int64) -> @kernel.Term raise {
    let i_1 = x1194
    @lib.array_get(@m_taylor.z_vars_array(), @lib.int64_to_int(i_1))
  }, @lib.range(1L, n))
  let f_var = @kernel.mk_var("f", @kernel.type_of(f_tm))
  let t1201 = @lib.array_get(@lib.array_get(decr_thms_array(), @lib.int64_to_int(n)), @lib.int64_to_int(j))
  let t1199 = @lib.zip(xs, x_vars)
  let t1196 = @lib.zip(zs, z_vars)
  let th0 = (fn(x1198 : @kernel.Thm) -> @kernel.Thm raise {
    ((x1195 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f_tm, f_var), (hi_tm, @misc_vars.hi_var_real())]), x1195))(((x1197 : @kernel.Thm) => @kernel.inst_rule(t1196, x1197))(x1198))
  })(((x1200 : @kernel.Thm) => @kernel.inst_rule(t1199, x1200))(t1201))
  (fn(x1206 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x1204 : @kernel.Thm) -> @kernel.Thm raise {
      ((x1202 : @kernel.Thm) => @misc_functions.my_prove_hyp(hi_le0_th, x1202))(((x1203 : @kernel.Thm) => @misc_functions.my_prove_hyp(pass_th0, x1203))(x1204))
    })(((x1205 : @kernel.Thm) => @misc_functions.my_prove_hyp(diff2_th, x1205))(x1206))
  })(((x1207 : @kernel.Thm) => @misc_functions.my_prove_hyp(partial_bound, x1207))(th0))
}

///|
/// `m_convex_pass`
pub fn m_convex_pass(x1208 : Int64, x1209 : Int64, x1210 : @kernel.Thm, x1211 : @kernel.Thm, x1212 : @kernel.Thm, x1213 : @kernel.Thm) -> @kernel.Thm raise {
  let n = x1208
  let j = x1209
  let diff2_th = x1210
  let partial2_bound_th = x1211
  let pass1_th = x1212
  let pass2_th = x1213
  let (f_tm, domain1) = dest_m_cell_pass(@kernel.concl(pass1_th))
  let (_, domain2) = dest_m_cell_pass(@kernel.concl(pass2_th))
  let (x_tm, _) = @pair.dest_pair(domain1)
  let (_, z_tm) = @pair.dest_pair(domain2)
  let bound_tm = (fn(x1217 : @kernel.Term) -> @kernel.Term raise {
    (fn(x1216 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
      (fn(x1214 : @kernel.Term) -> @kernel.Term raise {
        @equal.lhand(@kernel.rand(x1214))
      })((fn(x1215 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
        x1215.1
      })(x1216))
    })(@basics.dest_forall(x1217))
  })((fn(x1218 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x1218)
  })(partial2_bound_th))
  let xs = @m_taylor.dest_vector(x_tm)
  let zs = @m_taylor.dest_vector(z_tm)
  let x_vars = @lib.map(fn(x1219 : Int64) -> @kernel.Term raise {
    let i = x1219
    @lib.array_get(@m_taylor.x_vars_array(), @lib.int64_to_int(i))
  }, @lib.range(1L, n))
  let z_vars = @lib.map(fn(x1220 : Int64) -> @kernel.Term raise {
    let i_1 = x1220
    @lib.array_get(@m_taylor.z_vars_array(), @lib.int64_to_int(i_1))
  }, @lib.range(1L, n))
  let f_var = @kernel.mk_var("f", @kernel.type_of(f_tm))
  let le_th0 = @arith_float.float_ge0_v1(bound_tm)
  let le_th = try {
    @bool.eqt_elim(le_th0)
  } catch {
    Failure(_) => raise Failure(("m_convex_pass: " + @printer.string_of_thm(le_th0)))
    e => raise e
  }
  let t1227 = @lib.array_get(@lib.array_get(convex_thms_array(), @lib.int64_to_int(n)), @lib.int64_to_int(j))
  let t1225 = @lib.zip(zs, z_vars)
  let t1222 = @lib.zip(xs, x_vars)
  let th0 = (fn(x1224 : @kernel.Thm) -> @kernel.Thm raise {
    ((x1221 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f_tm, f_var), (bound_tm, @misc_vars.lo_var_real())]), x1221))(((x1223 : @kernel.Thm) => @kernel.inst_rule(t1222, x1223))(x1224))
  })(((x1226 : @kernel.Thm) => @kernel.inst_rule(t1225, x1226))(t1227))
  (fn(x1234 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x1232 : @kernel.Thm) -> @kernel.Thm raise {
      (fn(x1230 : @kernel.Thm) -> @kernel.Thm raise {
        ((x1228 : @kernel.Thm) => @misc_functions.my_prove_hyp(le_th, x1228))(((x1229 : @kernel.Thm) => @misc_functions.my_prove_hyp(pass1_th, x1229))(x1230))
      })(((x1231 : @kernel.Thm) => @misc_functions.my_prove_hyp(pass2_th, x1231))(x1232))
    })(((x1233 : @kernel.Thm) => @misc_functions.my_prove_hyp(diff2_th, x1233))(x1234))
  })(((x1235 : @kernel.Thm) => @misc_functions.my_prove_hyp(partial2_bound_th, x1235))(th0))
}

///|
/// `split_domain`
pub fn split_domain(x1236 : Int64, x1237 : Int64, x1238 : Int64, x1239 : @kernel.Thm) -> ((@kernel.Thm, @kernel.Thm)) raise {
  let n = x1236
  let pp = x1237
  let j = x1238
  let domain_th = x1239
  let (domain_tm, y_tm, _) = @m_taylor.dest_m_cell_domain(@kernel.concl(domain_th))
  let (x_tm, z_tm) = @pair.dest_pair(domain_tm)
  let xs = @m_taylor.dest_vector(x_tm)
  let zs = @m_taylor.dest_vector(z_tm)
  let t1240 = @lib.int64_to_int((j - 1L))
  let t = @lib.list_nth(@m_taylor.dest_vector(y_tm), t1240)
  let vv = @lib.map(fn(x1241 : Int64) -> @kernel.Term raise {
    let i = x1241
    if (i == j) {
      t
    } else {
      @lib.list_nth(zs, @lib.int64_to_int((i - 1L)))
    }
  }, @lib.range(1L, n))
  let uu = @lib.map(fn(x1242 : Int64) -> @kernel.Term raise {
    let i_1 = x1242
    if (i_1 == j) {
      t
    } else {
      @lib.list_nth(xs, @lib.int64_to_int((i_1 - 1L)))
    }
  }, @lib.range(1L, n))
  let t1243 = @lists.mk_list(vv, @misc_vars.real_ty())
  let domain1_th = @m_taylor.mk_m_center_domain(n, pp, @kernel.rand(x_tm), t1243)
  let t1244 = @kernel.rand(z_tm)
  let domain2_th = @m_taylor.mk_m_center_domain(n, pp, @lists.mk_list(uu, @misc_vars.real_ty()), t1244)
  (domain1_th, domain2_th)
}

///|
/// `restrict_domain`
pub fn restrict_domain(x1245 : Int64, x1246 : Int64, x1247 : Bool, x1248 : @kernel.Thm) -> ((@kernel.Thm, @kernel.Thm)) raise {
  let n = x1245
  let j = x1246
  let left_flag = x1247
  let domain_th = x1248
  let (domain_tm, y_tm, w_tm) = @m_taylor.dest_m_cell_domain(@kernel.concl(domain_th))
  let (x_tm, z_tm) = @pair.dest_pair(domain_tm)
  let xs = @m_taylor.dest_vector(x_tm)
  let zs = @m_taylor.dest_vector(z_tm)
  let ys = @m_taylor.dest_vector(y_tm)
  let ws = @m_taylor.dest_vector(w_tm)
  let t1259 = if left_flag {
    @lib.array_get(@lib.array_get(left_restrict_thms_array(), @lib.int64_to_int(n)), @lib.int64_to_int(j))
  } else {
    @lib.array_get(@lib.array_get(right_restrict_thms_array(), @lib.int64_to_int(n)), @lib.int64_to_int(j))
  }
  let t1257 = @lib.zip(ws, mk_real_vars(n, "w"))
  let t1254 = @lib.zip(ys, mk_real_vars(n, "y"))
  let t1251 = @lib.zip(zs, mk_real_vars(n, "z"))
  let t1249 = @lib.zip(xs, mk_real_vars(n, "x"))
  let th0 = (fn(x1256 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x1253 : @kernel.Thm) -> @kernel.Thm raise {
      ((x1250 : @kernel.Thm) => @kernel.inst_rule(t1249, x1250))(((x1252 : @kernel.Thm) => @kernel.inst_rule(t1251, x1252))(x1253))
    })(((x1255 : @kernel.Thm) => @kernel.inst_rule(t1254, x1255))(x1256))
  })(((x1258 : @kernel.Thm) => @kernel.inst_rule(t1257, x1258))(t1259))
  let ths = @bool.conjuncts_rule(@misc_functions.my_prove_hyp(domain_th, th0))
  let t1260 = @lib.hd(@lib.tl(ths))
  (@lib.hd(ths), t1260)
}

///|
/// `m_verify_raw`
pub fn m_verify_raw(x1261 : (Int64, Int64), x1262 : Int64, x1263 : Int64, x1264 : @m_verifier_build.VerificationFuns, x1265 : @certificate.ResultTree, x1266 : @kernel.Thm, x1267 : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
  let (report_start, total_size) = x1261
  let n = x1262
  let pp = x1263
  let fs = x1264
  let certificate = x1265
  let domain_th0 = x1266
  let th_list = x1267
  let r_size = @certificate.result_size(certificate)
  let r_size2 = Int64::to_double(if (total_size > 0L) {
    total_size
  } else {
    if (r_size > 0L) {
      r_size
    } else {
      1L
    }
  })
  let k = Ref::{ val: 0L }
  let kk = Ref::{ val: report_start }
  let last_report = Ref::{ val: (Double::to_int64(((Int64::to_double(kk.val) / r_size2) * 100.0))) }
  fn apply_trans(x1268 : @list.List[@kernel.Thm], x1269 : @kernel.Thm, x1270 : @list.List[@kernel.Thm]) -> @list.List[@kernel.Thm] raise {
    let sub_ths = x1268
    let th0 = x1269
    let acc = x1270
    match sub_ths {
      Empty => @lib.rev(acc)
      More(th, tail=ths) => {
        let th_p = eval_subset_trans(th)(th0)
        apply_trans(ths, th_p, acc.prepend(th_p))
      }
    }
  }
  fn mk_domains(x1271 : @list.List[@certificate.MonoStatus], x1272 : @kernel.Thm, x1273 : @list.List[(@kernel.Thm, @kernel.Thm)]) -> @list.List[(@kernel.Thm, @kernel.Thm)] raise {
    let mono = x1271
    let th0_1 = x1272
    let acc_1 = x1273
    match mono {
      Empty => @lib.rev(acc_1)
      More(m, tail=ms) => {
        let t1274 = m.decr_flag
        let (j, flag) = (m.variable, t1274)
        let ths_1 = restrict_domain(n, j, flag, th0_1)
        mk_domains(ms, ths_1.0, acc_1.prepend(ths_1))
      }
    }
  }
  let rec_verify = (x1275 : @kernel.Thm, x1276 : @certificate.ResultTree) => rec_verify_l(k, r_size, kk, r_size2, last_report, n, fs, pp, th_list, mk_domains, apply_trans, x1275, x1276)
  let verify_mono = (x1285 : @list.List[@certificate.MonoStatus], x1286 : @kernel.Thm, x1287 : @certificate.ResultTree) => verify_mono_l(k, r_size, kk, r_size2, last_report, n, fs, pp, th_list, mk_domains, apply_trans, x1285, x1286, x1287)
  rec_verify(domain_th0, certificate)
}

///|
fn rec_verify_l(k : Ref[Int64], r_size : Int64, kk : Ref[Int64], r_size2 : Double, last_report : Ref[Int64], n : Int64, fs : @m_verifier_build.VerificationFuns, pp : Int64, th_list : @list.List[@kernel.Thm], mk_domains : (@list.List[@certificate.MonoStatus], @kernel.Thm, @list.List[(@kernel.Thm, @kernel.Thm)]) -> @list.List[(@kernel.Thm, @kernel.Thm)] raise, apply_trans : (@list.List[@kernel.Thm], @kernel.Thm, @list.List[@kernel.Thm]) -> @list.List[@kernel.Thm] raise, x1275 : @kernel.Thm, x1276 : @certificate.ResultTree) -> @kernel.Thm raise {
  let rec_verify = (x1275 : @kernel.Thm, x1276 : @certificate.ResultTree) => rec_verify_l(k, r_size, kk, r_size2, last_report, n, fs, pp, th_list, mk_domains, apply_trans, x1275, x1276)
  let verify_mono = (x1285 : @list.List[@certificate.MonoStatus], x1286 : @kernel.Thm, x1287 : @certificate.ResultTree) => verify_mono_l(k, r_size, kk, r_size2, last_report, n, fs, pp, th_list, mk_domains, apply_trans, x1285, x1286, x1287)
  let domain_th = x1275
  let certificate_1 = x1276
  match certificate_1 {
    @certificate.ResultTree::Result_mono(mono_1, r1) => {
      let _ = if (@verifier_options.info_print_level().val < 2L) {
        true
      } else {
        let mono_strs = @lib.map(fn(x1277 : @certificate.MonoStatus) -> String raise {
          let m_1 = x1277
          let t1278 = m_1.df0_flag
          let t1279 = m_1.variable
          (((((if m_1.decr_flag {
            "-"
          } else {
            ""
          }) + Int64::to_string(t1279)) + " (") + Bool::to_string(t1278)) + ")")
        }, mono_1)
        @lib.report((("Mono: [" + @lib.string_concat(";", mono_strs)) + "]"))
        true
      }
      verify_mono(mono_1, domain_th, r1)
    }
    @certificate.ResultTree::Result_pass((_, f0_flag)) => {
      let _ = {
        k.val = (k.val + 1L)
        ()
      }
      let _ = if (@verifier_options.info_print_level().val < 2L) {
        true
      } else {
        @lib.report((((((("Verifying: " + Int64::to_string(k.val)) + "/") + Int64::to_string(r_size)) + " (f0_flag = ") + Bool::to_string(f0_flag)) + ")"))
        true
      }
      let _ = if (@verifier_options.info_print_level().val < 1L) {
        true
      } else {
        let r = (Double::to_int64(((Int64::to_double(kk.val) / r_size2) * 100.0)))
        let _ = if (r != last_report.val) {
          {
            last_report.val = r
            ()
          }
          @verifier_options.report0((Int64::to_string(r) + " "))
        } else {
          ()
        }
        true
      }
      if f0_flag {
        let (domain, _, _) = @m_taylor.dest_m_cell_domain((fn(x1280 : @kernel.Thm) -> @kernel.Term raise {
          @kernel.concl(x1280)
        })(domain_th))
        let (xx, zz) = @pair.dest_pair(domain)
        m_taylor_cell_pass0(n, (fs.f)(pp)(xx)(zz))
      } else {
        let taylor_th = (fs.taylor)(pp)(pp)(domain_th)
        m_taylor_cell_pass(n, pp, taylor_th)
      }
    }
    @certificate.ResultTree::Result_glue((i, convex_flag, r1_1, r2)) => {
      let (domain1_th, domain2_th) = if convex_flag {
        let (d1, _) = restrict_domain(n, (i + 1L), true, domain_th)
        let (d2, _) = restrict_domain(n, (i + 1L), false, domain_th)
        (d1, d2)
      } else {
        split_domain(n, pp, (i + 1L), domain_th)
      }
      let th1 = rec_verify(domain1_th, r1_1)
      let th2 = rec_verify(domain2_th, r2)
      if convex_flag {
        let _ = if (@verifier_options.info_print_level().val < 2L) {
          true
        } else {
          @lib.report(("GlueConvex: " + Int64::to_string((i + 1L))))
          true
        }
        let (domain_1, _, _) = @m_taylor.dest_m_cell_domain((fn(x1281 : @kernel.Thm) -> @kernel.Term raise {
          @kernel.concl(x1281)
        })(domain_th))
        let (xx_1, zz_1) = @pair.dest_pair(domain_1)
        let diff2_th = (fs.diff2_f)(xx_1)(zz_1)
        let t1282 = (i + 1L)
        let t1283 = (i + 1L)
        let partial2_th = (fs.ddf)(t1283)(t1282)(pp)(xx_1)(zz_1)
        let lo_partial2_th = eval_interval_arith_lo(n, partial2_th)
        m_convex_pass(n, (i + 1L), diff2_th, lo_partial2_th, th1, th2)
      } else {
        m_glue_cells(n, (i + 1L), th1, th2)
      }
    }
    @certificate.ResultTree::Result_pass_ref(i_1) => {
      let _ = if (@verifier_options.info_print_level().val < 2L) {
        true
      } else {
        @lib.report(("Ref: " + Int64::to_string(i_1)))
        true
      }
      if (i_1 > 0L) {
        @lib.list_nth(th_list, @lib.int64_to_int((i_1 - 1L)))
      } else {
        let (domain_2, _, _) = @m_taylor.dest_m_cell_domain((fn(x1284 : @kernel.Thm) -> @kernel.Term raise {
          @kernel.concl(x1284)
        })(domain_th))
        let pass_th = @lib.list_nth(th_list, @lib.int64_to_int(((-(i_1)) - 1L)))
        m_cell_pass_subdomain(domain_2, pass_th)
      }
    }
    _ => raise Failure("False result")
  }
}

///|
fn verify_mono_l(k : Ref[Int64], r_size : Int64, kk : Ref[Int64], r_size2 : Double, last_report : Ref[Int64], n : Int64, fs : @m_verifier_build.VerificationFuns, pp : Int64, th_list : @list.List[@kernel.Thm], mk_domains : (@list.List[@certificate.MonoStatus], @kernel.Thm, @list.List[(@kernel.Thm, @kernel.Thm)]) -> @list.List[(@kernel.Thm, @kernel.Thm)] raise, apply_trans : (@list.List[@kernel.Thm], @kernel.Thm, @list.List[@kernel.Thm]) -> @list.List[@kernel.Thm] raise, x1285 : @list.List[@certificate.MonoStatus], x1286 : @kernel.Thm, x1287 : @certificate.ResultTree) -> @kernel.Thm raise {
  let rec_verify = (x1275 : @kernel.Thm, x1276 : @certificate.ResultTree) => rec_verify_l(k, r_size, kk, r_size2, last_report, n, fs, pp, th_list, mk_domains, apply_trans, x1275, x1276)
  let mono_2 = x1285
  let domain_th_1 = x1286
  let certificate_2 = x1287
  let (domain_3, _, _) = @m_taylor.dest_m_cell_domain((fn(x1288 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x1288)
  })(domain_th_1))
  let (xx_2, zz_2) = @pair.dest_pair(domain_3)
  let df0_flags = @lib.itlist(fn(x1289 : @certificate.MonoStatus, x1290 : Bool) -> Bool raise {
    let m_2 = x1289
    let b = x1290
    (m_2.df0_flag && b)
  }, mono_2, true)
  let _ = if (@verifier_options.info_print_level().val < 2L) {
    true
  } else {
    @lib.report(("df0_flags = " + Bool::to_string(df0_flags)))
    true
  }
  let (taylor_th_1, diff2_th_1) = if df0_flags {
    (@bool.truth(), (fs.diff2_f)(xx_2)(zz_2))
  } else {
    let t_th = (fs.taylor)(pp)(pp)(domain_th_1)
    let (_, d_th, _, _) = @m_taylor.dest_m_taylor_thms(n)(t_th)
    (t_th, d_th)
  }
  let domain_ths = mk_domains(mono_2, domain_th_1, @list.List([]))
  let gen_mono : (@certificate.MonoStatus) -> @kernel.Thm raise = fn(x1291 : @certificate.MonoStatus) -> @kernel.Thm raise {
    let m_3 = x1291
    if m_3.df0_flag {
      if m_3.decr_flag {
        let t1292 = m_3.variable
        eval_interval_arith_hi(n, (fs.df)(t1292)(pp)(xx_2)(zz_2))
      } else {
        let t1293 = m_3.variable
        eval_interval_arith_lo(n, (fs.df)(t1293)(pp)(xx_2)(zz_2))
      }
    } else {
      if m_3.decr_flag {
        let t1294 = m_3.variable
        @m_taylor.eval_m_taylor_partial_upper(n)(pp)(t1294)(taylor_th_1)
      } else {
        let t1295 = m_3.variable
        @m_taylor.eval_m_taylor_partial_lower(n)(pp)(t1295)(taylor_th_1)
      }
    }
  }
  let mono_ths = @lib.map(gen_mono, mono_2)
  let pass_th0 = rec_verify((fn(x1296 : (@kernel.Thm, @kernel.Thm)) -> @kernel.Thm raise {
    x1296.0
  })(@lib.last(domain_ths)), certificate_2)
  let sub_th0 = (fn(x1301 : (@kernel.Thm, @kernel.Thm)) -> @kernel.Thm raise {
    (fn(x1299 : @kernel.Thm) -> @kernel.Thm raise {
      (fn(x1297 : @kernel.Term) -> @kernel.Thm raise {
        eval_subset_refl(@kernel.rand(x1297))
      })((fn(x1298 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x1298)
      })(x1299))
    })((fn(x1300 : (@kernel.Thm, @kernel.Thm)) -> @kernel.Thm raise {
      x1300.1
    })(x1301))
  })(@lib.hd(domain_ths))
  let sub_ths_1 = apply_trans(@lib.map(fn(x1302 : (@kernel.Thm, @kernel.Thm)) -> @kernel.Thm raise {
    x1302.1
  }, @lib.butlast(domain_ths)).prepend(sub_th0), sub_th0, @list.List([]))
  let th_1 = @lib.rev_itlist(fn(x1303 : ((@certificate.MonoStatus, @kernel.Thm), @kernel.Thm), x1304 : @kernel.Thm) -> @kernel.Thm raise {
    let ((m_4, mono_th), sub_th) = x1303
    let pass_th_1 = x1304
    let t1305 = m_4.decr_flag
    let (j_1, flag_1) = (m_4.variable, t1305)
    m_mono_pass_gen(n, j_1, flag_1, diff2_th_1, mono_th, sub_th, pass_th_1)
  }, @lib.rev(@lib.zip(@lib.zip(mono_2, mono_ths), sub_ths_1)), pass_th0)
  if !@list.List::is_empty(@kernel.hyp(th_1)) {
    raise Failure(("hyp <> []: " + @printer.string_of_thm(th_1)))
  } else {
    th_1
  }
}

///|
/// `m_verify_raw0`
pub fn m_verify_raw0(x1306 : Int64, x1307 : Int64, x1308 : @m_verifier_build.VerificationFuns, x1309 : @certificate.ResultTree, x1310 : @kernel.Term, x1311 : @kernel.Term) -> @kernel.Thm raise {
  let n = x1306
  let pp = x1307
  let fs = x1308
  let certificate = x1309
  let xx = x1310
  let zz = x1311
  m_verify_raw((0L, 0L), n, pp, fs, certificate, @m_taylor.mk_m_center_domain(n, pp, xx, zz), @list.List([]))
}

///|
/// `m_verify_list`
pub fn m_verify_list(x1312 : Int64, x1313 : Int64, x1314 : @m_verifier_build.VerificationFuns, x1315 : @list.List[(@list.List[(String, Int64)], @certificate.ResultTree)], x1316 : @kernel.Term, x1317 : @kernel.Term) -> @kernel.Thm raise {
  let n = x1312
  let pp = x1313
  let fs = x1314
  let certificate_list = x1315
  let xx = x1316
  let zz = x1317
  let domain_hash = @lib.hashtbl_create(@lib.int64_to_int((Int::to_int64(@lib.length(certificate_list)) * 10L)))
  let (mem, find, add) = (fn(x1318 : String) -> Bool raise {
    @lib.hashtbl_mem(domain_hash, x1318)
  }, fn(x1319 : String) -> @kernel.Thm raise {
    @lib.hashtbl_find(domain_hash, x1319)
  }, fn(x1320 : String) -> ((@kernel.Thm) -> Unit raise) raise {
    fn(x1321 : @kernel.Thm) -> Unit raise {
      @lib.hashtbl_add(domain_hash, x1320, x1321)
    }
  })
  let get_m_cell_domain : (Int64) -> ((Int64) -> ((@kernel.Thm) -> ((@list.List[(String, Int64)]) -> @kernel.Thm raise) raise) raise) raise = fn(x1322 : Int64) -> ((Int64) -> ((@kernel.Thm) -> ((@list.List[(String, Int64)]) -> @kernel.Thm raise) raise) raise) raise {
    let n_1 = x1322
    fn(x1323 : Int64) -> ((@kernel.Thm) -> ((@list.List[(String, Int64)]) -> @kernel.Thm raise) raise) raise {
      let pp_1 = x1323
      fn(x1324 : @kernel.Thm) -> ((@list.List[(String, Int64)]) -> @kernel.Thm raise) raise {
        let domain0 = x1324
        fn(x1325 : @list.List[(String, Int64)]) -> @kernel.Thm raise {
          let path = x1325
          fn get_rec(x1326 : @kernel.Thm, x1327 : @list.List[(String, Int64)], x1328 : String) -> @kernel.Thm raise {
            let domain_th = x1326
            let path_1 = x1327
            let hash = x1328
            match path_1 {
              Empty => domain_th
              More((s, j), tail=ps) => {
                let hash_p = (hash + (s + Int64::to_string(j)))
                if mem(hash_p) {
                  get_rec(find(hash_p), ps, hash_p)
                } else {
                  if ((s == "l") || (s == "r")) {
                    let (domain1_th, domain2_th) = split_domain(n_1, pp_1, j, domain_th)
                    let hash1 = (hash + ("l" + Int64::to_string(j)))
                    let hash2 = (hash + ("r" + Int64::to_string(j)))
                    add(hash1)(domain1_th)
                    let _ = add(hash2)(domain2_th)
                    if (s == "l") {
                      get_rec(domain1_th, ps, hash_p)
                    } else {
                      get_rec(domain2_th, ps, hash_p)
                    }
                  } else {
                    let l_flag = (s == "ml")
                    let (domain_th_p, _) = restrict_domain(n_1, j, l_flag, domain_th)
                    let _ = add(hash_p)(domain_th_p)
                    get_rec(domain_th_p, ps, hash_p)
                  }
                }
              }
            }
          }
          get_rec(domain0, path, "")
        }
      }
    }
  }
  let domain_th0 = @m_taylor.mk_m_center_domain(n, pp, xx, zz)
  let size = Int::to_int64(@lib.length(certificate_list))
  let k = Ref::{ val: 0L }
  let kk = Ref::{ val: 0L }
  let total_size = @lib.end_itlist(fn(x1331 : Int64, x1332 : Int64) -> Int64 raise {
    let s1333 = (fn(x1329 : Int64) -> ((Int64) -> Int64 raise) raise {
      fn(x1330 : Int64) -> Int64 raise {
        (x1329 + x1330)
      }
    })(x1331)
    s1333(x1332)
  }, @lib.map(fn(x1335 : (@list.List[(String, Int64)], @certificate.ResultTree)) -> Int64 raise {
    @certificate.result_size((fn(x1334 : (@list.List[(String, Int64)], @certificate.ResultTree)) -> @certificate.ResultTree raise {
      x1334.1
    })(x1335))
  }, certificate_list))
  fn rec_verify(x1336 : @list.List[(@list.List[(String, Int64)], @certificate.ResultTree)], x1337 : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
    let certificate_list_1 = x1336
    let th_list = x1337
    match certificate_list_1 {
      Empty => @lib.last(th_list)
      More((path_2, certificate), tail=cs) => {
        let _ = {
          k.val = (k.val + 1L)
          ()
        }
        let _ = if (@verifier_options.info_print_level().val < 2L) {
          true
        } else {
          @lib.report(((("List: " + Int64::to_string(k.val)) + "/") + Int64::to_string(size)))
          true
        }
        let domain_th_1 = get_m_cell_domain(n)(pp)(domain_th0)(path_2)
        let th = m_verify_raw((kk.val, total_size), n, pp, fs, certificate, domain_th_1, th_list)
        let t1338 = @certificate.result_size(certificate)
        let _ = {
          kk.val = (kk.val + t1338)
          ()
        }
        rec_verify(cs, th_list.concat(@list.List([th])))
      }
    }
  }
  rec_verify(certificate_list, @list.List([]))
}

///|
/// `m_p_verify_raw`
pub fn m_p_verify_raw(x1339 : (Int64, Int64), x1340 : Int64, x1341 : Int64, x1342 : @m_verifier_build.VerificationFuns, x1343 : @certificate.PResultTree, x1344 : @kernel.Thm, x1345 : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
  let (report_start, total_size) = x1339
  let n = x1340
  let p_split = x1341
  let fs = x1342
  let certificate = x1343
  let domain_th0 = x1344
  let th_list = x1345
  let r_size = @certificate.p_result_size(certificate)
  let r_size2 = Int64::to_double(if (total_size > 0L) {
    total_size
  } else {
    if (r_size > 0L) {
      r_size
    } else {
      1L
    }
  })
  let k = Ref::{ val: 0L }
  let kk = Ref::{ val: report_start }
  let last_report = Ref::{ val: (Double::to_int64(((Int64::to_double(kk.val) / r_size2) * 100.0))) }
  fn apply_trans(x1346 : @list.List[@kernel.Thm], x1347 : @kernel.Thm, x1348 : @list.List[@kernel.Thm]) -> @list.List[@kernel.Thm] raise {
    let sub_ths = x1346
    let th0 = x1347
    let acc = x1348
    match sub_ths {
      Empty => @lib.rev(acc)
      More(th, tail=ths) => {
        let th_p = eval_subset_trans(th)(th0)
        apply_trans(ths, th_p, acc.prepend(th_p))
      }
    }
  }
  fn mk_domains(x1349 : @list.List[@certificate.MonoStatus], x1350 : @kernel.Thm, x1351 : @list.List[(@kernel.Thm, @kernel.Thm)]) -> @list.List[(@kernel.Thm, @kernel.Thm)] raise {
    let mono = x1349
    let th0_1 = x1350
    let acc_1 = x1351
    match mono {
      Empty => @lib.rev(acc_1)
      More(m, tail=ms) => {
        let t1352 = m.decr_flag
        let (j, flag) = (m.variable, t1352)
        let ths_1 = restrict_domain(n, j, flag, th0_1)
        mk_domains(ms, ths_1.0, acc_1.prepend(ths_1))
      }
    }
  }
  let rec_verify = (x1353 : @kernel.Thm, x1354 : @certificate.PResultTree) => rec_verify_l_1(k, kk, r_size, r_size2, last_report, n, fs, p_split, th_list, mk_domains, apply_trans, x1353, x1354)
  let verify_mono = (x1367 : @certificate.PStatus, x1368 : @list.List[@certificate.MonoStatus], x1369 : @kernel.Thm, x1370 : @certificate.PResultTree) => verify_mono_l_1(k, kk, r_size, r_size2, last_report, n, fs, p_split, th_list, mk_domains, apply_trans, x1367, x1368, x1369, x1370)
  rec_verify(domain_th0, certificate)
}

///|
fn rec_verify_l_1(k : Ref[Int64], kk : Ref[Int64], r_size : Int64, r_size2 : Double, last_report : Ref[Int64], n : Int64, fs : @m_verifier_build.VerificationFuns, p_split : Int64, th_list : @list.List[@kernel.Thm], mk_domains : (@list.List[@certificate.MonoStatus], @kernel.Thm, @list.List[(@kernel.Thm, @kernel.Thm)]) -> @list.List[(@kernel.Thm, @kernel.Thm)] raise, apply_trans : (@list.List[@kernel.Thm], @kernel.Thm, @list.List[@kernel.Thm]) -> @list.List[@kernel.Thm] raise, x1353 : @kernel.Thm, x1354 : @certificate.PResultTree) -> @kernel.Thm raise {
  let rec_verify = (x1353 : @kernel.Thm, x1354 : @certificate.PResultTree) => rec_verify_l_1(k, kk, r_size, r_size2, last_report, n, fs, p_split, th_list, mk_domains, apply_trans, x1353, x1354)
  let verify_mono = (x1367 : @certificate.PStatus, x1368 : @list.List[@certificate.MonoStatus], x1369 : @kernel.Thm, x1370 : @certificate.PResultTree) => verify_mono_l_1(k, kk, r_size, r_size2, last_report, n, fs, p_split, th_list, mk_domains, apply_trans, x1367, x1368, x1369, x1370)
  let domain_th = x1353
  let certificate_1 = x1354
  match certificate_1 {
    @certificate.PResultTree::P_result_mono(p_stat, mono_1, r1) => {
      let _ = if (@verifier_options.info_print_level().val < 2L) {
        true
      } else {
        let mono_strs = @lib.map(fn(x1355 : @certificate.MonoStatus) -> String raise {
          let m_1 = x1355
          let t1356 = m_1.df0_flag
          let t1357 = m_1.variable
          (((((if m_1.decr_flag {
            "-"
          } else {
            ""
          }) + Int64::to_string(t1357)) + " (") + Bool::to_string(t1356)) + ")")
        }, mono_1)
        @lib.report((("Mono: [" + @lib.string_concat(";", mono_strs)) + "]"))
        true
      }
      verify_mono(p_stat, mono_1, domain_th, r1)
    }
    @certificate.PResultTree::P_result_pass(p_stat_1, _, f0_flag) => {
      {
        k.val = (k.val + 1L)
        ()
      }
      let _ = {
        kk.val = (kk.val + 1L)
        ()
      }
      let _ = if (@verifier_options.info_print_level().val < 2L) {
        true
      } else {
        @lib.report((((((("Verifying: " + Int64::to_string(k.val)) + "/") + Int64::to_string(r_size)) + " (f0_flag = ") + Bool::to_string(f0_flag)) + ")"))
        true
      }
      let _ = if (@verifier_options.info_print_level().val != 1L) {
        true
      } else {
        let r = (Double::to_int64(((Int64::to_double(kk.val) / r_size2) * 100.0)))
        let _ = if (r != last_report.val) {
          {
            last_report.val = r
            ()
          }
          @verifier_options.report0((Int64::to_string(r) + " "))
        } else {
          ()
        }
        true
      }
      if f0_flag {
        let (domain, _, _) = @m_taylor.dest_m_cell_domain((fn(x1358 : @kernel.Thm) -> @kernel.Term raise {
          @kernel.concl(x1358)
        })(domain_th))
        let (xx, zz) = @pair.dest_pair(domain)
        let t1359 = p_stat_1.pp
        m_taylor_cell_pass0(n, (fs.f)(t1359)(xx)(zz))
      } else {
        let t1360 = p_stat_1.pp
        let t1361 = p_stat_1.pp
        let taylor_th = (fs.taylor)(t1361)(t1360)(domain_th)
        m_taylor_cell_pass(n, p_stat_1.pp, taylor_th)
      }
    }
    @certificate.PResultTree::P_result_glue(p_stat_2, i, convex_flag, r1_1, r2) => {
      let (domain1_th, domain2_th) = if convex_flag {
        let (d1, _) = restrict_domain(n, (i + 1L), true, domain_th)
        let (d2, _) = restrict_domain(n, (i + 1L), false, domain_th)
        (d1, d2)
      } else {
        split_domain(n, p_split, (i + 1L), domain_th)
      }
      let th1 = rec_verify(domain1_th, r1_1)
      let th2 = rec_verify(domain2_th, r2)
      if convex_flag {
        let _ = if (@verifier_options.info_print_level().val < 2L) {
          true
        } else {
          @lib.report(("GlueConvex: " + Int64::to_string((i + 1L))))
          true
        }
        let (domain_1, _, _) = @m_taylor.dest_m_cell_domain((fn(x1362 : @kernel.Thm) -> @kernel.Term raise {
          @kernel.concl(x1362)
        })(domain_th))
        let (xx_1, zz_1) = @pair.dest_pair(domain_1)
        let diff2_th = (fs.diff2_f)(xx_1)(zz_1)
        let t1363 = p_stat_2.pp
        let t1364 = (i + 1L)
        let t1365 = (i + 1L)
        let partial2_th = (fs.ddf)(t1365)(t1364)(t1363)(xx_1)(zz_1)
        let lo_partial2_th = eval_interval_arith_lo(n, partial2_th)
        m_convex_pass(n, (i + 1L), diff2_th, lo_partial2_th, th1, th2)
      } else {
        m_glue_cells(n, (i + 1L), th1, th2)
      }
    }
    @certificate.PResultTree::P_result_ref(i_1) => {
      let _ = if (@verifier_options.info_print_level().val < 2L) {
        true
      } else {
        @lib.report(("Ref: " + Int64::to_string(i_1)))
        true
      }
      if (i_1 > 0L) {
        @lib.list_nth(th_list, @lib.int64_to_int((i_1 - 1L)))
      } else {
        let (domain_2, _, _) = @m_taylor.dest_m_cell_domain((fn(x1366 : @kernel.Thm) -> @kernel.Term raise {
          @kernel.concl(x1366)
        })(domain_th))
        let pass_th = @lib.list_nth(th_list, @lib.int64_to_int(((-(i_1)) - 1L)))
        m_cell_pass_subdomain(domain_2, pass_th)
      }
    }
  }
}

///|
fn verify_mono_l_1(k : Ref[Int64], kk : Ref[Int64], r_size : Int64, r_size2 : Double, last_report : Ref[Int64], n : Int64, fs : @m_verifier_build.VerificationFuns, p_split : Int64, th_list : @list.List[@kernel.Thm], mk_domains : (@list.List[@certificate.MonoStatus], @kernel.Thm, @list.List[(@kernel.Thm, @kernel.Thm)]) -> @list.List[(@kernel.Thm, @kernel.Thm)] raise, apply_trans : (@list.List[@kernel.Thm], @kernel.Thm, @list.List[@kernel.Thm]) -> @list.List[@kernel.Thm] raise, x1367 : @certificate.PStatus, x1368 : @list.List[@certificate.MonoStatus], x1369 : @kernel.Thm, x1370 : @certificate.PResultTree) -> @kernel.Thm raise {
  let rec_verify = (x1353 : @kernel.Thm, x1354 : @certificate.PResultTree) => rec_verify_l_1(k, kk, r_size, r_size2, last_report, n, fs, p_split, th_list, mk_domains, apply_trans, x1353, x1354)
  let p_stat_3 = x1367
  let mono_2 = x1368
  let domain_th_1 = x1369
  let certificate_2 = x1370
  let (domain_3, _, _) = @m_taylor.dest_m_cell_domain((fn(x1371 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x1371)
  })(domain_th_1))
  let (xx_2, zz_2) = @pair.dest_pair(domain_3)
  let df0_flags = @lib.itlist(fn(x1372 : @certificate.MonoStatus, x1373 : Bool) -> Bool raise {
    let m_2 = x1372
    let b = x1373
    (m_2.df0_flag && b)
  }, mono_2, true)
  let _ = if (@verifier_options.info_print_level().val < 2L) {
    true
  } else {
    @lib.report(("df0_flags = " + Bool::to_string(df0_flags)))
    true
  }
  let (taylor_th_1, diff2_th_1) = if df0_flags {
    (@bool.truth(), (fs.diff2_f)(xx_2)(zz_2))
  } else {
    let t1374 = p_stat_3.pp
    let t1375 = p_stat_3.pp
    let t_th = (fs.taylor)(t1375)(t1374)(domain_th_1)
    let (_, d_th, _, _) = @m_taylor.dest_m_taylor_thms(n)(t_th)
    (t_th, d_th)
  }
  let domain_ths = mk_domains(mono_2, domain_th_1, @list.List([]))
  let gen_mono : (@certificate.MonoStatus) -> @kernel.Thm raise = fn(x1376 : @certificate.MonoStatus) -> @kernel.Thm raise {
    let m_3 = x1376
    if m_3.df0_flag {
      if m_3.decr_flag {
        let t1377 = p_stat_3.pp
        let t1378 = m_3.variable
        eval_interval_arith_hi(n, (fs.df)(t1378)(t1377)(xx_2)(zz_2))
      } else {
        let t1379 = p_stat_3.pp
        let t1380 = m_3.variable
        eval_interval_arith_lo(n, (fs.df)(t1380)(t1379)(xx_2)(zz_2))
      }
    } else {
      if m_3.decr_flag {
        let t1381 = m_3.variable
        let t1382 = p_stat_3.pp
        @m_taylor.eval_m_taylor_partial_upper(n)(t1382)(t1381)(taylor_th_1)
      } else {
        let t1383 = m_3.variable
        let t1384 = p_stat_3.pp
        @m_taylor.eval_m_taylor_partial_lower(n)(t1384)(t1383)(taylor_th_1)
      }
    }
  }
  let mono_ths = @lib.map(gen_mono, mono_2)
  let pass_th0 = rec_verify((fn(x1385 : (@kernel.Thm, @kernel.Thm)) -> @kernel.Thm raise {
    x1385.0
  })(@lib.last(domain_ths)), certificate_2)
  let sub_th0 = (fn(x1390 : (@kernel.Thm, @kernel.Thm)) -> @kernel.Thm raise {
    (fn(x1388 : @kernel.Thm) -> @kernel.Thm raise {
      (fn(x1386 : @kernel.Term) -> @kernel.Thm raise {
        eval_subset_refl(@kernel.rand(x1386))
      })((fn(x1387 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x1387)
      })(x1388))
    })((fn(x1389 : (@kernel.Thm, @kernel.Thm)) -> @kernel.Thm raise {
      x1389.1
    })(x1390))
  })(@lib.hd(domain_ths))
  let sub_ths_1 = apply_trans(@lib.map(fn(x1391 : (@kernel.Thm, @kernel.Thm)) -> @kernel.Thm raise {
    x1391.1
  }, @lib.butlast(domain_ths)).prepend(sub_th0), sub_th0, @list.List([]))
  let th_1 = @lib.rev_itlist(fn(x1392 : ((@certificate.MonoStatus, @kernel.Thm), @kernel.Thm), x1393 : @kernel.Thm) -> @kernel.Thm raise {
    let ((m_4, mono_th), sub_th) = x1392
    let pass_th_1 = x1393
    let t1394 = m_4.decr_flag
    let (j_1, flag_1) = (m_4.variable, t1394)
    m_mono_pass_gen(n, j_1, flag_1, diff2_th_1, mono_th, sub_th, pass_th_1)
  }, @lib.rev(@lib.zip(@lib.zip(mono_2, mono_ths), sub_ths_1)), pass_th0)
  if !@list.List::is_empty(@kernel.hyp(th_1)) {
    raise Failure(("hyp <> []: " + @printer.string_of_thm(th_1)))
  } else {
    th_1
  }
}

///|
/// `m_p_verify_raw0`
pub fn m_p_verify_raw0(x1395 : Int64, x1396 : Int64, x1397 : @m_verifier_build.VerificationFuns, x1398 : @certificate.PResultTree, x1399 : @kernel.Term, x1400 : @kernel.Term) -> @kernel.Thm raise {
  let n = x1395
  let p_split = x1396
  let fs = x1397
  let certificate = x1398
  let xx = x1399
  let zz = x1400
  m_p_verify_raw((0L, 0L), n, p_split, fs, certificate, @m_taylor.mk_m_center_domain(n, p_split, xx, zz), @list.List([]))
}

///|
/// `m_p_verify_list`
pub fn m_p_verify_list(x1401 : Int64, x1402 : Int64, x1403 : @m_verifier_build.VerificationFuns, x1404 : @list.List[(@list.List[(String, Int64)], @certificate.PResultTree)], x1405 : @kernel.Term, x1406 : @kernel.Term) -> @kernel.Thm raise {
  let n = x1401
  let p_split = x1402
  let fs = x1403
  let certificate_list = x1404
  let xx = x1405
  let zz = x1406
  let domain_hash = @lib.hashtbl_create(@lib.int64_to_int((Int::to_int64(@lib.length(certificate_list)) * 10L)))
  let (mem, find, add) = (fn(x1407 : String) -> Bool raise {
    @lib.hashtbl_mem(domain_hash, x1407)
  }, fn(x1408 : String) -> @kernel.Thm raise {
    @lib.hashtbl_find(domain_hash, x1408)
  }, fn(x1409 : String) -> ((@kernel.Thm) -> Unit raise) raise {
    fn(x1410 : @kernel.Thm) -> Unit raise {
      @lib.hashtbl_add(domain_hash, x1409, x1410)
    }
  })
  let get_m_cell_domain : (Int64) -> ((Int64) -> ((@kernel.Thm) -> ((@list.List[(String, Int64)]) -> @kernel.Thm raise) raise) raise) raise = fn(x1411 : Int64) -> ((Int64) -> ((@kernel.Thm) -> ((@list.List[(String, Int64)]) -> @kernel.Thm raise) raise) raise) raise {
    let n_1 = x1411
    fn(x1412 : Int64) -> ((@kernel.Thm) -> ((@list.List[(String, Int64)]) -> @kernel.Thm raise) raise) raise {
      let pp = x1412
      fn(x1413 : @kernel.Thm) -> ((@list.List[(String, Int64)]) -> @kernel.Thm raise) raise {
        let domain0 = x1413
        fn(x1414 : @list.List[(String, Int64)]) -> @kernel.Thm raise {
          let path = x1414
          fn get_rec(x1415 : @kernel.Thm, x1416 : @list.List[(String, Int64)], x1417 : String) -> @kernel.Thm raise {
            let domain_th = x1415
            let path_1 = x1416
            let hash = x1417
            match path_1 {
              Empty => domain_th
              More((s, j), tail=ps) => {
                let hash_p = (hash + (s + Int64::to_string(j)))
                if mem(hash_p) {
                  get_rec(find(hash_p), ps, hash_p)
                } else {
                  if ((s == "l") || (s == "r")) {
                    let (domain1_th, domain2_th) = split_domain(n_1, pp, j, domain_th)
                    let hash1 = (hash + ("l" + Int64::to_string(j)))
                    let hash2 = (hash + ("r" + Int64::to_string(j)))
                    add(hash1)(domain1_th)
                    let _ = add(hash2)(domain2_th)
                    if (s == "l") {
                      get_rec(domain1_th, ps, hash_p)
                    } else {
                      get_rec(domain2_th, ps, hash_p)
                    }
                  } else {
                    let l_flag = (s == "ml")
                    let (domain_th_p, _) = restrict_domain(n_1, j, l_flag, domain_th)
                    let _ = add(hash_p)(domain_th_p)
                    get_rec(domain_th_p, ps, hash_p)
                  }
                }
              }
            }
          }
          get_rec(domain0, path, "")
        }
      }
    }
  }
  let domain_th0 = @m_taylor.mk_m_center_domain(n, p_split, xx, zz)
  let size = Int::to_int64(@lib.length(certificate_list))
  let k = Ref::{ val: 0L }
  let kk = Ref::{ val: 0L }
  let total_size = @lib.end_itlist(fn(x1420 : Int64, x1421 : Int64) -> Int64 raise {
    let s1422 = (fn(x1418 : Int64) -> ((Int64) -> Int64 raise) raise {
      fn(x1419 : Int64) -> Int64 raise {
        (x1418 + x1419)
      }
    })(x1420)
    s1422(x1421)
  }, @lib.map(fn(x1424 : (@list.List[(String, Int64)], @certificate.PResultTree)) -> Int64 raise {
    @certificate.p_result_size((fn(x1423 : (@list.List[(String, Int64)], @certificate.PResultTree)) -> @certificate.PResultTree raise {
      x1423.1
    })(x1424))
  }, certificate_list))
  fn rec_verify(x1425 : @list.List[(@list.List[(String, Int64)], @certificate.PResultTree)], x1426 : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
    let certificate_list_1 = x1425
    let th_list = x1426
    match certificate_list_1 {
      Empty => @lib.last(th_list)
      More((path_2, certificate), tail=cs) => {
        let _ = {
          k.val = (k.val + 1L)
          ()
        }
        let _ = if (@verifier_options.info_print_level().val < 2L) {
          true
        } else {
          @lib.report(((("List: " + Int64::to_string(k.val)) + "/") + Int64::to_string(size)))
          true
        }
        let domain_th_1 = get_m_cell_domain(n)(p_split)(domain_th0)(path_2)
        let th = m_p_verify_raw((kk.val, total_size), n, p_split, fs, certificate, domain_th_1, th_list)
        let t1427 = @certificate.p_result_size(certificate)
        let _ = {
          kk.val = (kk.val + t1427)
          ()
        }
        rec_verify(cs, th_list.concat(@list.List([th])))
      }
    }
  }
  rec_verify(certificate_list, @list.List([]))
}

///|
/// `m_verify_disj_raw`
pub fn m_verify_disj_raw(x1428 : (Int64, Int64), x1429 : Int64, x1430 : Int64, x1431 : @list.List[@m_verifier_build.VerificationFuns], x1432 : @certificate.ResultTree, x1433 : @kernel.Thm, x1434 : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
  let (report_start, total_size) = x1428
  let n = x1429
  let pp = x1430
  let fs_list = x1431
  let certificate = x1432
  let domain_th0 = x1433
  let th_list = x1434
  let r_size = @certificate.result_size(certificate)
  let r_size2 = Int64::to_double(if (total_size > 0L) {
    total_size
  } else {
    if (r_size > 0L) {
      r_size
    } else {
      1L
    }
  })
  let k = Ref::{ val: 0L }
  let kk = Ref::{ val: report_start }
  let last_report = Ref::{ val: (Double::to_int64(((Int64::to_double(kk.val) / r_size2) * 100.0))) }
  fn apply_trans(x1435 : @list.List[@kernel.Thm], x1436 : @kernel.Thm, x1437 : @list.List[@kernel.Thm]) -> @list.List[@kernel.Thm] raise {
    let sub_ths = x1435
    let th0 = x1436
    let acc = x1437
    match sub_ths {
      Empty => @lib.rev(acc)
      More(th, tail=ths) => {
        let th_p = eval_subset_trans(th)(th0)
        apply_trans(ths, th_p, acc.prepend(th_p))
      }
    }
  }
  fn mk_domains(x1438 : @list.List[@certificate.MonoStatus], x1439 : @kernel.Thm, x1440 : @list.List[(@kernel.Thm, @kernel.Thm)]) -> @list.List[(@kernel.Thm, @kernel.Thm)] raise {
    let mono = x1438
    let th0_1 = x1439
    let acc_1 = x1440
    match mono {
      Empty => @lib.rev(acc_1)
      More(m, tail=ms) => {
        let t1441 = m.decr_flag
        let (j, flag) = (m.variable, t1441)
        let ths_1 = restrict_domain(n, j, flag, th0_1)
        mk_domains(ms, ths_1.0, acc_1.prepend(ths_1))
      }
    }
  }
  fn rec_verify(x1442 : @kernel.Thm, x1443 : @certificate.ResultTree) -> @kernel.Thm raise {
    let domain_th = x1442
    let certificate_1 = x1443
    match certificate_1 {
      @certificate.ResultTree::Result_mono(mono_1, r1) => raise Failure("Mono: not implemented")
      @certificate.ResultTree::Result_pass((j_1, f0_flag)) => {
        let _ = {
          k.val = (k.val + 1L)
          ()
        }
        let _ = if (@verifier_options.info_print_level().val < 2L) {
          true
        } else {
          @lib.report((((((("Verifying: " + Int64::to_string(k.val)) + "/") + Int64::to_string(r_size)) + " (f0_flag = ") + Bool::to_string(f0_flag)) + ")"))
          true
        }
        let _ = if (@verifier_options.info_print_level().val < 1L) {
          true
        } else {
          let r = (Double::to_int64(((Int64::to_double(kk.val) / r_size2) * 100.0)))
          let _ = if (r != last_report.val) {
            {
              last_report.val = r
              ()
            }
            @verifier_options.report0((Int64::to_string(r) + " "))
          } else {
            ()
          }
          true
        }
        let fs = @lib.list_nth(fs_list, @lib.int64_to_int(j_1))
        if f0_flag {
          let (domain, _, _) = @m_taylor.dest_m_cell_domain((fn(x1444 : @kernel.Thm) -> @kernel.Term raise {
            @kernel.concl(x1444)
          })(domain_th))
          let (xx, zz) = @pair.dest_pair(domain)
          m_taylor_cell_list_pass0(n, (fs.f)(pp)(xx)(zz))
        } else {
          let taylor_th = (fs.taylor)(pp)(pp)(domain_th)
          m_taylor_cell_list_pass(n, pp, taylor_th)
        }
      }
      @certificate.ResultTree::Result_glue((i, convex_flag, r1_1, r2)) => {
        let (domain1_th, domain2_th) = if convex_flag {
          let (d1, _) = restrict_domain(n, (i + 1L), true, domain_th)
          let (d2, _) = restrict_domain(n, (i + 1L), false, domain_th)
          (d1, d2)
        } else {
          split_domain(n, pp, (i + 1L), domain_th)
        }
        let th1 = rec_verify(domain1_th, r1_1)
        let th2 = rec_verify(domain2_th, r2)
        if convex_flag {
          raise Failure("convexity: not implemented")
        } else {
          let th0_2 = m_glue_cells_list(n, (i + 1L), th1, th2)
          merge_m_cell_list_pass(n, th0_2)
        }
      }
      @certificate.ResultTree::Result_pass_ref(i_1) => {
        let _ = if (@verifier_options.info_print_level().val < 2L) {
          true
        } else {
          @lib.report(("Ref: " + Int64::to_string(i_1)))
          true
        }
        if (i_1 > 0L) {
          @lib.list_nth(th_list, @lib.int64_to_int((i_1 - 1L)))
        } else {
          let (domain_1, _, _) = @m_taylor.dest_m_cell_domain((fn(x1445 : @kernel.Thm) -> @kernel.Term raise {
            @kernel.concl(x1445)
          })(domain_th))
          let pass_th = @lib.list_nth(th_list, @lib.int64_to_int(((-(i_1)) - 1L)))
          m_cell_list_pass_subdomain(domain_1, pass_th)
        }
      }
      _ => raise Failure("False result")
    }
  }
  rec_verify(domain_th0, certificate)
}

///|
/// `m_verify_disj_raw0`
pub fn m_verify_disj_raw0(x1446 : Int64, x1447 : Int64, x1448 : @list.List[@m_verifier_build.VerificationFuns], x1449 : @certificate.ResultTree, x1450 : @kernel.Term, x1451 : @kernel.Term) -> @kernel.Thm raise {
  let n = x1446
  let pp = x1447
  let fs_list = x1448
  let certificate = x1449
  let xx = x1450
  let zz = x1451
  m_verify_disj_raw((0L, 0L), n, pp, fs_list, certificate, @m_taylor.mk_m_center_domain(n, pp, xx, zz), @list.List([]))
}

///|
/// `m_p_verify_disj_raw`
pub fn m_p_verify_disj_raw(x1452 : (Int64, Int64), x1453 : Int64, x1454 : Int64, x1455 : @list.List[@m_verifier_build.VerificationFuns], x1456 : @certificate.PResultTree, x1457 : @kernel.Thm, x1458 : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
  let (report_start, total_size) = x1452
  let n = x1453
  let p_split = x1454
  let fs_list = x1455
  let certificate = x1456
  let domain_th0 = x1457
  let th_list = x1458
  let r_size = @certificate.p_result_size(certificate)
  let r_size2 = Int64::to_double(if (total_size > 0L) {
    total_size
  } else {
    if (r_size > 0L) {
      r_size
    } else {
      1L
    }
  })
  let k = Ref::{ val: 0L }
  let kk = Ref::{ val: report_start }
  let last_report = Ref::{ val: (Double::to_int64(((Int64::to_double(kk.val) / r_size2) * 100.0))) }
  fn rec_verify(x1459 : @kernel.Thm, x1460 : @certificate.PResultTree) -> @kernel.Thm raise {
    let domain_th = x1459
    let certificate_1 = x1460
    match certificate_1 {
      @certificate.PResultTree::P_result_mono(p_stat, mono, r1) => raise Failure("Mono: not implemented")
      @certificate.PResultTree::P_result_pass(p_stat_1, j, f0_flag) => {
        {
          k.val = (k.val + 1L)
          ()
        }
        let _ = {
          kk.val = (kk.val + 1L)
          ()
        }
        let _ = if (@verifier_options.info_print_level().val < 2L) {
          true
        } else {
          @lib.report((((((("Verifying: " + Int64::to_string(k.val)) + "/") + Int64::to_string(r_size)) + " (f0_flag = ") + Bool::to_string(f0_flag)) + ")"))
          true
        }
        let _ = if (@verifier_options.info_print_level().val != 1L) {
          true
        } else {
          let r = (Double::to_int64(((Int64::to_double(kk.val) / r_size2) * 100.0)))
          let _ = if (r != last_report.val) {
            {
              last_report.val = r
              ()
            }
            @verifier_options.report0((Int64::to_string(r) + " "))
          } else {
            ()
          }
          true
        }
        let fs = @lib.list_nth(fs_list, @lib.int64_to_int(j))
        if f0_flag {
          let (domain, _, _) = @m_taylor.dest_m_cell_domain((fn(x1461 : @kernel.Thm) -> @kernel.Term raise {
            @kernel.concl(x1461)
          })(domain_th))
          let (xx, zz) = @pair.dest_pair(domain)
          let t1462 = p_stat_1.pp
          m_taylor_cell_list_pass0(n, (fs.f)(t1462)(xx)(zz))
        } else {
          let t1463 = p_stat_1.pp
          let t1464 = p_stat_1.pp
          let taylor_th = (fs.taylor)(t1464)(t1463)(domain_th)
          m_taylor_cell_list_pass(n, p_stat_1.pp, taylor_th)
        }
      }
      @certificate.PResultTree::P_result_glue(p_stat_2, i, convex_flag, r1_1, r2) => {
        let (domain1_th, domain2_th) = if convex_flag {
          let (d1, _) = restrict_domain(n, (i + 1L), true, domain_th)
          let (d2, _) = restrict_domain(n, (i + 1L), false, domain_th)
          (d1, d2)
        } else {
          split_domain(n, p_split, (i + 1L), domain_th)
        }
        let th1 = rec_verify(domain1_th, r1_1)
        let th2 = rec_verify(domain2_th, r2)
        if convex_flag {
          raise Failure("convexity: not implemented")
        } else {
          let th0 = m_glue_cells_list(n, (i + 1L), th1, th2)
          merge_m_cell_list_pass(n, th0)
        }
      }
      @certificate.PResultTree::P_result_ref(i_1) => {
        let _ = if (@verifier_options.info_print_level().val < 2L) {
          true
        } else {
          @lib.report(("Ref: " + Int64::to_string(i_1)))
          true
        }
        if (i_1 > 0L) {
          @lib.list_nth(th_list, @lib.int64_to_int((i_1 - 1L)))
        } else {
          let (domain_1, _, _) = @m_taylor.dest_m_cell_domain((fn(x1465 : @kernel.Thm) -> @kernel.Term raise {
            @kernel.concl(x1465)
          })(domain_th))
          let pass_th = @lib.list_nth(th_list, @lib.int64_to_int(((-(i_1)) - 1L)))
          m_cell_list_pass_subdomain(domain_1, pass_th)
        }
      }
      _ => raise Failure("False result")
    }
  }
  rec_verify(domain_th0, certificate)
}

///|
/// `m_p_verify_disj_raw0`
pub fn m_p_verify_disj_raw0(x1466 : Int64, x1467 : Int64, x1468 : @list.List[@m_verifier_build.VerificationFuns], x1469 : @certificate.PResultTree, x1470 : @kernel.Term, x1471 : @kernel.Term) -> @kernel.Thm raise {
  let n = x1466
  let p_split = x1467
  let fs_list = x1468
  let certificate = x1469
  let xx = x1470
  let zz = x1471
  m_p_verify_disj_raw((0L, 0L), n, p_split, fs_list, certificate, @m_taylor.mk_m_center_domain(n, p_split, xx, zz), @list.List([]))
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
}

// Translated from upstream Rqe/asym.ml; edit this file directly.

///|
/// Rqe/asym.ml:1
fn step_1() -> Unit raise {
  @preterm.override_interface("-->", @term_syntax.parse_term("tends_num_real"))
}

///|
/// Rqe/asym.ml:2
fn step_2() -> Unit raise {
  @realax.prioritize_real(())
}

///|
/// LIM_INV_1N
fn step_3() -> Unit raise {
  let t1 = @meson.asm_meson_tac(@list.List([@analysis.real_lte_trans(), @analysis.real_le_trans(), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) < real_of_num(2)"))]))
  let t2 = @meson.asm_meson_tac(@list.List([@analysis.real_lt_le(), @analysis.real_le_v1()]))
  let t3 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t4 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(e : Real) * real_of_num((n : Num)) <= e * real_of_num((n' : Num))"))
  let t5 = @meson.asm_meson_tac(@list.List([@real.real_le_ldiv_eq(), @realax.real_mul_sym()]))
  let t6 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(2) <= (e : Real) * real_of_num((n : Num))"))
  let t7 = @simp.asm_simp_tac(@list.List([@real.real_lt_ldiv_eq()]))
  let t8 = @simp.rewrite_tac(@list.List([@calc_int.real_abs_num()]))
  let t9 = @simp.asm_simp_tac(@list.List([@analysis.abs_div()]))
  let t10 = @meson.asm_meson_tac(@list.List([@analysis.real_lt_imp_nz()]))
  let t11 = @rqe_tactics_ext.claim(@term_syntax.parse_term("!(real_of_num((n' : Num)) == real_of_num(0))"))
  let t12 = @meson.asm_meson_tac(@list.List([@analysis.real_lte_trans(), @analysis.real_le_v1()]))
  let t13 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < real_of_num((n' : Num))"))
  let t14 = @meson.asm_meson_tac(@list.List([@analysis.real_lte_trans(), @analysis.real_le_v1()]))
  let t15 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < real_of_num((n : Num))"))
  let t16 = @meson.asm_meson_tac(@list.List([@analysis.real_lt_rdiv_0(), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < real_of_num(2)"))]))
  let t17 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < real_of_num(2) / (e : Real)"))
  let t18 = @tactics.repeat_tac(@tactics.strip_tac)
  let t19 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(n : _)"))
  let t20 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("real_of_num(2) / (e : Real)"), @analysis.real_arch_simple()))
  let t21 = @tactics.repeat_tac(@tactics.strip_tac)
  let t22 = @list.List([@simp.rewrite_tac(@list.List([@analysis.seq(), @realax.real_sub(), @calc_int.real_add_rid(), @analysis.real_neg_0(), @realax.real_gt(), @realax.real_ge(), @arith.gt(), @arith.ge()])), t21, t20, @tactics.strip_tac, t19, t18, t17, t16, @tactics.strip_tac, t15, t14, @tactics.strip_tac, t13, t12, @tactics.strip_tac, t11, t10, @tactics.strip_tac, t9, t8, t7, t6, t5, @tactics.strip_tac, t4, t3, t2, @tactics.strip_tac, t1])
  lim_inv_1n_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("tends_num_real((n : Num) => real_of_num(1) / real_of_num(n), real_of_num(0))"), t22))
}

///|
let lim_inv_1n_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LIM_INV_1N")

///|
/// `LIM_INV_1N`
pub fn lim_inv_1n() -> @kernel.Thm {
  lim_inv_1n_c.get()
}

///|
/// LIM_INV_CONST
fn step_4() -> Unit raise {
  let t23 = @tactics.match_accept_tac(lim_inv_1n())
  let t24 = @tactics.thenl(@tactics.conj_tac, @list.List([@tactics.match_accept_tac(@analysis.seq_const()), t23]))
  let t25 = @tactics.match_mp_tac(@analysis.seq_mul())
  let t26 = @tactics.conv_tac(@equal.rand_conv(@simp.once_rewrite_conv(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) == (c : Real) * real_of_num(0)"))]))))
  let t27 = @list.List([@simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(c : Real) / real_of_num((n : Num)) == c * (real_of_num(1) / real_of_num(n))"))])), @tactics.strip_tac, t26, t25, t24])
  lim_inv_const_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ c : Real, tends_num_real((n : Num) => c / real_of_num(n), real_of_num(0))"), t27))
}

///|
let lim_inv_const_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LIM_INV_CONST")

///|
/// `LIM_INV_CONST`
pub fn lim_inv_const() -> @kernel.Thm {
  lim_inv_const_c.get()
}

///|
/// LIM_INV_1NP
fn step_5() -> Unit raise {
  let t34 = @tactics.first_assum(fn(x31 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s32 = @tactics.match_accept_tac(x31)
    fn(x33 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s32(x33)
    }
  })
  let t35 = @tactics.thenl(@tactics.conj_tac, @list.List([@tactics.match_accept_tac(lim_inv_1n()), t34]))
  let t36 = @tactics.match_mp_tac(@analysis.seq_mul())
  let t37 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) == real_of_num(0) * real_of_num(0)"))]))
  let t38 = @tactics.then_tac(@tactics.every_assum(fn(x28 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s29 = @tactics.mp_tac(x28)
    fn(x30 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s29(x30)
    }
  }), @int.arith_tac)
  let t39 = @tactics.first_assum(@tactics.match_mp_tac)
  let t40 = @rqe_tactics_ext.claim(@term_syntax.parse_term("tends_num_real((n : Num) => (c : Real) / pow(real_of_num(n), (k : Num)), real_of_num(0))"))
  let t41 = @tactics.match_accept_tac(lim_inv_const())
  let t42 = @simp.asm_rewrite_tac(@list.List([@realax.real_pow(), @equal.gsym(@rqe_real.real_div_distrib_r()), @analysis.real_mul_rid()]))
  let t43 = @rqe_tactics_ext.cases_on(@term_syntax.parse_term("(k : Num) == 0"))
  let t44 = @simp.rewrite_tac(@list.List([@realax.real_pow(), @rqe_real.real_div_distrib_r()]))
  let t45 = @list.List([@tactics.strip_tac, @nums.induct_tac, @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!(0 < 0)"))])), t44, @tactics.strip_tac, t43, t42, t41, t40, t39, t38, @tactics.strip_tac, t37, t36, t35])
  lim_inv_1np_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ c : Real, ∀ k : Num, 0 < k → tends_num_real((n : Num) => c / pow(real_of_num(n), k), real_of_num(0))"), t45))
}

///|
let lim_inv_1np_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LIM_INV_1NP")

///|
/// `LIM_INV_1NP`
pub fn lim_inv_1np() -> @kernel.Thm {
  lim_inv_1np_c.get()
}

///|
/// LIM_INV_CON
fn step_6() -> Unit raise {
  let t49 = @tactics.match_accept_tac(lim_inv_1np())
  let t50 = @tactics.then_tac(@tactics.pop_assum(fn(x46 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s47 = @tactics.mp_tac(x46)
    fn(x48 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s47(x48)
    }
  }), t49)
  let t51 = @tactics.match_accept_tac(@analysis.seq_const())
  let t52 = @tactics.match_mp_tac(@analysis.seq_mul())
  let t53 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) == real_of_num(1) / (d : Real) * real_of_num(0)"))]))
  let t54 = @tactics.repeat_tac(@tactics.strip_tac)
  let t55 = @list.List([@simp.rewrite_tac(@list.List([@rqe_real.real_div_distrib_r()])), t54, t53, t52, @tactics.conj_tac, t51, t50])
  lim_inv_con_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ c : Real, ∀ d : Real, ∀ k : Num, 0 < k → tends_num_real((n : Num) => c / (d * pow(real_of_num(n), k)), real_of_num(0))"), t55))
}

///|
let lim_inv_con_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LIM_INV_CON")

///|
/// `LIM_INV_CON`
pub fn lim_inv_con() -> @kernel.Thm {
  lim_inv_con_c.get()
}

///|
/// LIM_NN
fn step_7() -> Unit raise {
  let t56 = @simp.asm_simp_tac(@list.List([@real.real_div_refl(), @realax.real_sub(), @calc_int.real_add_rinv(), @analysis.abs_0()]))
  let t57 = @meson.asm_meson_tac(@list.List([@analysis.real_le_v1(), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < real_of_num(1)")), @analysis.real_lte_trans()]))
  let t58 = @tactics.match_mp_tac(@analysis.real_lt_imp_nz())
  let t59 = @rqe_tactics_ext.claim(@term_syntax.parse_term("!(real_of_num((n : Num)) == real_of_num(0))"))
  let t60 = @tactics.repeat_tac(@tactics.strip_tac)
  let t61 = @simp.rewrite_tac(@list.List([@arith.gt(), @arith.ge()]))
  let t62 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("1"))
  let t63 = @tactics.repeat_tac(@tactics.strip_tac)
  let t64 = @list.List([@simp.rewrite_tac(@list.List([@analysis.seq()])), t63, t62, t61, t60, t59, t58, t57, @tactics.strip_tac, t56])
  lim_nn_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("tends_num_real((n : Num) => real_of_num(n) / real_of_num(n), real_of_num(1))"), t64))
}

///|
let lim_nn_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LIM_NN")

///|
/// `LIM_NN`
pub fn lim_nn() -> @kernel.Thm {
  lim_nn_c.get()
}

///|
/// LIM_NNC
fn step_8() -> Unit raise {
  let t65 = @tactics.match_accept_tac(lim_nn())
  let t66 = @tactics.match_accept_tac(@analysis.seq_const())
  let t67 = @simp.asm_simp_tac(@list.List([@realax.real_div(), @analysis.real_mul_rinv()]))
  let t68 = @tactics.match_mp_tac(@analysis.seq_mul())
  let t69 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) == real_of_num(1) * real_of_num(1)"))]))
  let t70 = @list.List([@simp.rewrite_tac(@list.List([@rqe_real.real_div_distrib_2()])), t69, @tactics.strip_tac, t68, @tactics.conj_tac, t67, t66, t65])
  lim_nnc_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("!((k : Real) == real_of_num(0)) → tends_num_real((n : Num) => k * real_of_num(n) / (k * real_of_num(n)), real_of_num(1))"), t70))
}

///|
let lim_nnc_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LIM_NNC")

///|
/// `LIM_NNC`
pub fn lim_nnc() -> @kernel.Thm {
  lim_nnc_c.get()
}

///|
/// LIM_MONO
fn step_9() -> Unit raise {
  let t81 = @tactics.use_then("Z-1", fn(x78 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s79 = @tactics.mp_tac(x78)
    fn(x80 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s79(x80)
    }
  })
  let t82 = @simp.asm_rewrite_tac(@list.List([]))
  let t83 = @tactics.first_assum(@tactics.match_mp_tac)
  let t84 = @tactics.match_accept_tac(lim_nn())
  let t85 = @tactics.match_mp_tac(@analysis.seq_mul())
  let t86 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) == real_of_num(1) * real_of_num(0)"))]))
  let t87 = @simp.once_rewrite_tac(@list.List([@rqe_real.real_div_distrib_2()]))
  let t88 = @simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Real) * ((b : Real) * (c : Real)) == b * (a * c)"))]))
  let t89 = @simp.rewrite_tac(@list.List([@realax.real_pow()]))
  let t90 = @simp.once_asm_rewrite_tac(@list.List([]))
  let t91 = @tactics.then_tac(@tactics.pop_assum(fn(x75 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s76 = @tactics.mp_tac(x75)
    fn(x77 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s76(x77)
    }
  }), @int.arith_tac)
  let t92 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(b : Num) == SUC(PRE(b))"))
  let t93 = @simp.rewrite_tac(@list.List([@realax.real_pow()]))
  let t94 = @tactics.repeat_tac(@tactics.strip_tac)
  let t74 = @tactics.match_accept_tac(lim_inv_con())
  let t95 = @tactics.then_tac(@tactics.pop_assum(fn(x71 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s72 = @tactics.mp_tac(x71)
    fn(x73 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s72(x73)
    }
  }), t74)
  let t96 = @simp.rewrite_tac(@list.List([@realax.real_pow(), @analysis.real_mul_rid()]))
  let t97 = @tactics.repeat_tac(@tactics.strip_tac)
  let t98 = @list.List([@tactics.then_tac(@tactics.strip_tac, @tactics.strip_tac), @nums.induct_tac, t97, t96, t95, t94, t93, t92, t91, @tactics.strip_tac, t90, t89, t88, t87, t86, t85, @tactics.conj_tac, t84, t83, t82, @rqe_tactics_ext.label_all_tac, t81, @int.arith_tac])
  lim_mono_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ c : Real, ∀ d : Real, ∀ a : Num, ∀ b : Num, !(d == real_of_num(0)) && a < b → tends_num_real((n : Num) => c * pow(real_of_num(n), a) / (d * pow(real_of_num(n), b)), real_of_num(0))"), t98))
}

///|
let lim_mono_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LIM_MONO")

///|
/// `LIM_MONO`
pub fn lim_mono() -> @kernel.Thm {
  lim_mono_c.get()
}

///|
/// LIM_POLY_LT
fn step_10() -> Unit raise {
  let t118 = @tactics.then_tac(@tactics.use_then("Z-1", fn(x115 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s116 = @tactics.mp_tac(x115)
    fn(x117 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s116(x117)
    }
  }), @int.arith_tac)
  let t119 = @tactics.first_assum(@tactics.match_mp_tac)
  let t120 = @tactics.match_accept_tac(lim_nn())
  let t121 = @tactics.match_mp_tac(@analysis.seq_mul())
  let t122 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) == real_of_num(1) * real_of_num(0)"))]))
  let t123 = @simp.rewrite_tac(@list.List([@rqe_real.real_div_distrib_2()]))
  let t124 = @simp.rewrite_tac(@list.List([@realax.real_pow()]))
  let t125 = @simp.once_asm_rewrite_tac(@list.List([]))
  let t126 = @tactics.then_tac(@tactics.use_then("Z-0", fn(x112 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s113 = @tactics.mp_tac(x112)
    fn(x114 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s113(x114)
    }
  }), @int.arith_tac)
  let t127 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(k : Num) == SUC(PRE(k))"))
  let t128 = @tactics.then_tac(@tactics.use_then("Z-0", fn(x109 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s110 = @tactics.mp_tac(x109)
    fn(x111 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s110(x111)
    }
  }), @int.arith_tac)
  let t129 = @tactics.match_mp_tac(lim_inv_con())
  let t130 = @simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("pow((n : Real), (k : Num)) == real_of_num(1) * pow(n, k)"))]))
  let t131 = @tactics.match_mp_tac(@analysis.seq_add())
  let t132 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) == real_of_num(0) + real_of_num(0)"))]))
  let t133 = @simp.rewrite_tac(@list.List([@rqe_real.real_div_add_distrib()]))
  let t134 = @tactics.disch_then(fn(x105 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x = x105
    @tactics.first_assum(fn(x107 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let y = x107
      @tactics.mp_tac(@drule.match_mp(y)(x))
    })
  })
  let t135 = @tactics.then_tac(@tactics.use_then("Z-1", fn(x102 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s103 = @tactics.mp_tac(x102)
    fn(x104 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s103(x104)
    }
  }), @int.arith_tac)
  let t136 = @rqe_tactics_ext.claim(@term_syntax.parse_term("LENGTH((t : List[_])) <= PRE((k : Num))"))
  let t137 = @tactics.then_tac(@tactics.pop_assum(fn(x99 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s100 = @tactics.mp_tac(x99)
    fn(x101 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s100(x101)
    }
  }), @int.arith_tac)
  let t138 = @rqe_tactics_ext.claim(@term_syntax.parse_term("!((k : Num) == 0)"))
  let t139 = @tactics.repeat_tac(@tactics.strip_tac)
  let t140 = @simp.rewrite_tac(@list.List([@poly.poly(), @lists.length()]))
  let t141 = @simp.rewrite_tac(@list.List([@analysis.real_div_lzero(), @analysis.seq_const()]))
  let t142 = @tactics.repeat_tac(@tactics.strip_tac)
  let t143 = @list.List([@lists.list_induct_tac, @simp.rewrite_tac(@list.List([@poly.poly(), @lists.length()])), t142, t141, t140, t139, t138, t137, @tactics.strip_tac, @rqe_tactics_ext.label_all_tac, t136, t135, t134, @tactics.strip_tac, t133, t132, t131, @tactics.conj_tac, t130, t129, t128, t127, t126, @tactics.strip_tac, t125, t124, t123, t122, t121, @tactics.conj_tac, t120, t119, t118])
  lim_poly_lt_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], ∀ k : Num, LENGTH(p) <= k → tends_num_real((n : Num) => poly(p, real_of_num(n)) / pow(real_of_num(n), k), real_of_num(0))"), t143))
}

///|
let lim_poly_lt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LIM_POLY_LT")

///|
/// `LIM_POLY_LT`
pub fn lim_poly_lt() -> @kernel.Thm {
  lim_poly_lt_c.get()
}

///|
/// LIM_POLY
fn step_11() -> Unit raise {
  let t153 = @meson.asm_meson_tac(@list.List([]))
  let t154 = @tactics.then_tac(@tactics.use_then("Z-1", fn(x150 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s151 = @tactics.mp_tac(x150)
    fn(x152 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s151(x152)
    }
  }), @int.arith_tac)
  let t155 = @tactics.first_assum(@tactics.match_mp_tac)
  let t156 = @tactics.match_accept_tac(lim_nn())
  let t157 = @tactics.match_mp_tac(@analysis.seq_mul())
  let t158 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) == real_of_num(1) * real_of_num(1)"))]))
  let t159 = @simp.rewrite_tac(@list.List([@rqe_real.real_div_distrib_2()]))
  let t160 = @simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Real) * ((b : Real) * (c : Real)) == b * (a * c)"))]))
  let t161 = @simp.rewrite_tac(@list.List([@realax.real_pow()]))
  let t162 = @simp.once_asm_rewrite_tac(@list.List([]))
  let t163 = @tactics.then_tac(@tactics.pop_assum(fn(x147 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s148 = @tactics.mp_tac(x147)
    fn(x149 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s148(x149)
    }
  }), @int.arith_tac)
  let t164 = @rqe_tactics_ext.claim(@term_syntax.parse_term("LENGTH((t : List[_])) == SUC(PRE(LENGTH(t)))"))
  let t165 = @tactics.then_tac(@tactics.pop_assum(fn(x144 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s145 = @tactics.mp_tac(x144)
    fn(x146 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s145(x146)
    }
  }), @int.arith_tac)
  let t166 = @tactics.match_mp_tac(lim_inv_con())
  let t167 = @meson.asm_meson_tac(@list.List([@rqe_list.length_0()]))
  let t168 = @rqe_tactics_ext.claim(@term_syntax.parse_term("!(LENGTH((t : List[_])) == 0)"))
  let t169 = @tactics.match_mp_tac(@analysis.seq_add())
  let t170 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) == real_of_num(0) + real_of_num(1)"))]))
  let t171 = @simp.rewrite_tac(@list.List([@rqe_real.real_div_add_distrib()]))
  let t172 = @simp.asm_rewrite_tac(@list.List([@lists.last(), @arith.pre()]))
  let t173 = @simp.asm_rewrite_tac(@list.List([@lists.last()]))
  let t174 = @rqe_tactics_ext.claim(@term_syntax.parse_term("LAST(CONS((h : _), (t : List[_]))) == LAST(t)"))
  let t175 = @tactics.match_accept_tac(@analysis.seq_const())
  let t176 = @simp.asm_simp_tac(@list.List([@rqe_real.div_id(), @analysis.real_10()]))
  let t177 = @tactics.match_accept_tac(@analysis.seq_const())
  let t178 = @simp.asm_simp_tac(@list.List([@rqe_real.div_id()]))
  let t179 = @tactics.match_mp_tac(@analysis.seq_mul())
  let t180 = @tactics.conv_tac(@equal.rand_conv(@simp.once_rewrite_conv(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) == real_of_num(1) * real_of_num(1)"))]))))
  let t181 = @meson.asm_meson_tac(@list.List([@lists.last()]))
  let t182 = @rqe_tactics_ext.claim(@term_syntax.parse_term("!((h : Real) == real_of_num(0))"))
  let t183 = @simp.asm_rewrite_tac(@list.List([@arith.pre(), @realax.real_pow(), @real.real_pow_1(), @lists.last(), @poly.poly(), @analysis.real_mul_rzero(), @calc_int.real_add_rid(), @lists.length(), @rqe_real.real_div_distrib_l()]))
  let t184 = @rqe_tactics_ext.cases_on(@term_syntax.parse_term("(t : List[_]) == NIL"))
  let t185 = @tactics.repeat_tac(@tactics.strip_tac)
  let t186 = @simp.asm_rewrite_tac(@list.List([@lists.length(), @poly.poly()]))
  let t187 = @list.List([@lists.list_induct_tac, @simp.rewrite_tac(@list.List([@lists.length(), @arith.lt()])), t186, t185, t184, t183, t182, t181, @tactics.strip_tac, t180, t179, @tactics.conj_tac, t178, t177, t176, t175, t174, t173, @tactics.strip_tac, t172, t171, t170, t169, t168, t167, @tactics.strip_tac, @tactics.conj_tac, t166, t165, t164, t163, @tactics.strip_tac, t162, t161, t160, t159, t158, t157, @tactics.conj_tac, t156, t155, @tactics.conj_tac, @rqe_tactics_ext.label_all_tac, t154, t153])
  lim_poly_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], 0 < LENGTH(p) && !(LAST(p) == real_of_num(0)) → tends_num_real((n : Num) => poly(p, real_of_num(n)) / (LAST(p) * pow(real_of_num(n), PRE(LENGTH(p)))), real_of_num(1))"), t187))
}

///|
let lim_poly_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LIM_POLY")

///|
/// `LIM_POLY`
pub fn lim_poly() -> @kernel.Thm {
  lim_poly_c.get()
}

///|
/// mono_inc
fn step_12() -> Unit raise {
  mono_inc_c.set(@pair.new_definition(@term_syntax.parse_term("(mono_inc : ((Num) -> Real) -> Bool)((f : (Num) -> Real)) == (∀ m : Num, ∀ n : Num, m <= n → f(m) <= f(n))")))
}

///|
let mono_inc_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("mono_inc")

///|
/// `mono_inc`
pub fn mono_inc() -> @kernel.Thm {
  mono_inc_c.get()
}

///|
/// mono_dec
fn step_13() -> Unit raise {
  mono_dec_c.set(@pair.new_definition(@term_syntax.parse_term("(mono_dec : ((Num) -> Real) -> Bool)((f : (Num) -> Real)) == (∀ m : Num, ∀ n : Num, m <= n → f(n) <= f(m))")))
}

///|
let mono_dec_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("mono_dec")

///|
/// `mono_dec`
pub fn mono_dec() -> @kernel.Thm {
  mono_dec_c.get()
}

///|
/// mono_inc_dec
fn step_14() -> Unit raise {
  let t188 = @list.List([@simp.rewrite_tac(@list.List([mono_inc(), mono_dec(), @analysis.mono(), @realax.real_ge()]))])
  mono_inc_dec_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ f : (Num) -> Real, mono(f) == (mono_inc(f) || mono_dec(f))"), t188))
}

///|
let mono_inc_dec_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("mono_inc_dec")

///|
/// `mono_inc_dec`
pub fn mono_inc_dec() -> @kernel.Thm {
  mono_inc_dec_c.get()
}

///|
/// mono_inc_pow
fn step_15() -> Unit raise {
  let t196 = @tactics.first_assum(fn(x193 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s194 = @tactics.match_accept_tac(x193)
    fn(x195 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s194(x195)
    }
  })
  let t197 = @tactics.match_accept_tac(@rqe_real.real_num_le_0())
  let t198 = @tactics.match_mp_tac(@real.real_pow_le())
  let t199 = @simp.asm_rewrite_tac(@list.List([@analysis.real_le_v1()]))
  let t200 = @tactics.match_accept_tac(@rqe_real.real_num_le_0())
  let t201 = @tactics.repeat_tac(@tactics.strip_tac)
  let t202 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t203 = @tactics.disch_then(fn(x189 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x = x189
    let t192 = @tactics.assume_tac(x)
    @tactics.then_tac(@tactics.rule_assum_tac(fn(x191 : @kernel.Thm) -> @kernel.Thm raise {
      let y = x191
      @drule.match_mp(y)(x)
    }), t192)
  })
  let t204 = @tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac)
  let t205 = @tactics.then_tac(@nums.induct_tac, @simp.rewrite_tac(@list.List([@realax.real_pow(), @analysis.real_le_refl()])))
  let t206 = @list.List([@simp.rewrite_tac(@list.List([mono_inc()])), t205, t204, t203, t202, t201, t200, t199, t198, t197, t196])
  mono_inc_pow_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ k : Num, mono_inc((n : Num) => pow(real_of_num(n), k))"), t206))
}

///|
let mono_inc_pow_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("mono_inc_pow")

///|
/// `mono_inc_pow`
pub fn mono_inc_pow() -> @kernel.Thm {
  mono_inc_pow_c.get()
}

///|
/// mono_inc_pow_const
fn step_16() -> Unit raise {
  let t207 = @meson.asm_meson_tac(@list.List([mono_inc_pow(), mono_inc()]))
  let t208 = @tactics.match_accept_tac(@rqe_real.real_num_le_0())
  let t209 = @tactics.match_mp_tac(@real.real_pow_le())
  let t210 = @meson.asm_meson_tac(@list.List([@analysis.real_lt_le()]))
  let t211 = @tactics.repeat_tac(@tactics.strip_tac)
  let t212 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t213 = @tactics.repeat_tac(@tactics.strip_tac)
  let t214 = @list.List([@simp.rewrite_tac(@list.List([mono_inc()])), t213, t212, t211, t210, @calc_rat.real_arith_tac, t209, t208, t207])
  mono_inc_pow_const_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ k : Num, ∀ c : Real, real_of_num(0) < c → mono_inc((n : Num) => c * pow(real_of_num(n), k))"), t214))
}

///|
let mono_inc_pow_const_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("mono_inc_pow_const")

///|
/// `mono_inc_pow_const`
pub fn mono_inc_pow_const() -> @kernel.Thm {
  mono_inc_pow_const_c.get()
}

///|
/// mono_unbounded_above
fn step_17() -> Unit raise {
  mono_unbounded_above_c.set(@pair.new_definition(@term_syntax.parse_term("(mono_unbounded_above : ((Num) -> Real) -> Bool)((f : (Num) -> Real)) == (∀ c : Real, ∃ N : Num, ∀ n : Num, N <= n → c < f(n))")))
}

///|
let mono_unbounded_above_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("mono_unbounded_above")

///|
/// `mono_unbounded_above`
pub fn mono_unbounded_above() -> @kernel.Thm {
  mono_unbounded_above_c.get()
}

///|
/// mono_unbounded_below
fn step_18() -> Unit raise {
  mono_unbounded_below_c.set(@pair.new_definition(@term_syntax.parse_term("(mono_unbounded_below : ((Num) -> Real) -> Bool)((f : (Num) -> Real)) == (∀ c : Real, ∃ N : Num, ∀ n : Num, N <= n → f(n) < c)")))
}

///|
let mono_unbounded_below_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("mono_unbounded_below")

///|
/// `mono_unbounded_below`
pub fn mono_unbounded_below() -> @kernel.Thm {
  mono_unbounded_below_c.get()
}

///|
/// mono_unbounded_above_pos
fn step_19() -> Unit raise {
  let t231 = @meson.asm_meson_tac(@list.List([@analysis.abs_le(), @realarith.real_let_trans()]))
  let t232 = @tactics.disch_then(fn(x227 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x = x227
    @tactics.pop_assum(fn(x229 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let y = x229
      @tactics.assume_tac(@drule.match_mp(y)(x))
    })
  })
  let t233 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(N : _)"))
  let t224 = @bool.ispec(@term_syntax.parse_term("(c : Real)"), @analysis.abs_pos())
  let t234 = @tactics.pop_assum(fn(x226 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x221 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s222 = @tactics.mp_tac(x221)
      fn(x223 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s222(x223)
      }
    })((fn(x225 : @kernel.Thm) -> @kernel.Thm raise {
      @drule.match_mp(x225)(t224)
    })(x226))
  })
  let t218 = @term_syntax.parse_term("abs((c : Real))")
  let t235 = @tactics.pop_assum(fn(x220 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x215 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s216 = @tactics.assume_tac(x215)
      fn(x217 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s216(x217)
      }
    })(((x219 : @kernel.Thm) => @bool.ispec(t218, x219))(x220))
  })
  let t236 = @tactics.repeat_tac(@tactics.strip_tac)
  let t237 = @tactics.thenl(@tactics.eq_tac, @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac]))
  let t238 = @list.List([@simp.rewrite_tac(@list.List([mono_unbounded_above()])), t237, t236, t235, t234, @tactics.strip_tac, t233, @tactics.gen_tac, t232, t231])
  mono_unbounded_above_pos_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("mono_unbounded_above((f : (Num) -> Real)) == (∀ c : Real, real_of_num(0) <= c → (∃ N : Num, ∀ n : Num, N <= n → c < f(n)))"), t238))
}

///|
let mono_unbounded_above_pos_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("mono_unbounded_above_pos")

///|
/// `mono_unbounded_above_pos`
pub fn mono_unbounded_above_pos() -> @kernel.Thm {
  mono_unbounded_above_pos_c.get()
}

///|
/// mono_unbounded_below_neg
fn step_20() -> Unit raise {
  let t258 = @tactics.then_tac(@tactics.pop_assum(fn(x255 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s256 = @tactics.mp_tac(x255)
    fn(x257 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s256(x257)
    }
  }), @calc_rat.real_arith_tac)
  let t259 = @tactics.disch_then(fn(x251 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x = x251
    @tactics.pop_assum(fn(x253 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let y = x253
      @tactics.assume_tac(@drule.match_mp(y)(x))
    })
  })
  let t260 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(N : _)"))
  let t248 = @bool.ispec(@term_syntax.parse_term("(c : Real)"), @rqe_real.neg_abs())
  let t261 = @tactics.pop_assum(fn(x250 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x245 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s246 = @tactics.mp_tac(x245)
      fn(x247 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s246(x247)
      }
    })((fn(x249 : @kernel.Thm) -> @kernel.Thm raise {
      @drule.match_mp(x249)(t248)
    })(x250))
  })
  let t242 = @term_syntax.parse_term("-abs((c : Real))")
  let t262 = @tactics.pop_assum(fn(x244 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x239 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s240 = @tactics.assume_tac(x239)
      fn(x241 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s240(x241)
      }
    })(((x243 : @kernel.Thm) => @bool.ispec(t242, x243))(x244))
  })
  let t263 = @tactics.repeat_tac(@tactics.strip_tac)
  let t264 = @tactics.thenl(@tactics.eq_tac, @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac]))
  let t265 = @list.List([@simp.rewrite_tac(@list.List([mono_unbounded_below()])), t264, t263, t262, t261, @tactics.strip_tac, t260, @tactics.gen_tac, t259, t258])
  mono_unbounded_below_neg_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("mono_unbounded_below((f : (Num) -> Real)) == (∀ c : Real, c <= real_of_num(0) → (∃ N : Num, ∀ n : Num, N <= n → f(n) < c))"), t265))
}

///|
let mono_unbounded_below_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("mono_unbounded_below_neg")

///|
/// `mono_unbounded_below_neg`
pub fn mono_unbounded_below_neg() -> @kernel.Thm {
  mono_unbounded_below_neg_c.get()
}

///|
/// mua_quotient_limit
fn step_21() -> Unit raise {
  let t358 = @tactics.pop_assum(fn(x355 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s356 = @tactics.mp_tac(x355)
    fn(x357 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s356(x357)
    }
  })
  let t359 = @tactics.then_tac(@tactics.then_tac(@tactics.pop_assum(fn(x352 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s353 = @tactics.mp_tac(x352)
    fn(x354 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s353(x354)
    }
  }), t358), @calc_rat.real_arith_tac)
  let t360 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(2) * (d : Real) < real_of_num(2) * (f : (_) -> Real)((n : _))"))
  let t361 = @tactics.disch_then(fn(x349 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s350 = @tactics.subst1_tac(x349)
    fn(x351 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s350(x351)
    }
  })
  let t362 = @meson.asm_meson_tac(@list.List([@analysis.real_mul_rinv(), @analysis.real_lt_imp_nz()]))
  let t363 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(k : Real) * inv(k) == real_of_num(1)"))
  let t364 = @simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Real) * (b : Real) * (c : Real) == b * (a * c)"))]))
  let t365 = @tactics.first_assum(fn(x346 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s347 = @tactics.match_accept_tac(x346)
    fn(x348 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s347(x348)
    }
  })
  let t366 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_mul_assoc())]))
  let t367 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(g : (_) -> _)((n : _))"))
  let t368 = @tactics.match_mp_tac(@analysis.real_lte_trans())
  let t369 = @meson.asm_meson_tac(@list.List([@real.real_lt_inv()]))
  let t370 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("inv((k : Real))"))
  let t371 = @tactics.match_mp_tac(@real.real_lt_rcancel_imp())
  let t372 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(2) * (d : Real) < (k : Real) * (g : (_) -> Real)((n : _))"))
  let t373 = @meson.asm_meson_tac(@list.List([@analysis.real_mul_rid(), @realax.real_mul_sym()]))
  let t374 = @tactics.disch_then(fn(x343 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s344 = @tactics.subst1_tac(x343)
    fn(x345 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s344(x345)
    }
  })
  let t342 = @meson.asm_meson_tac(@list.List([@analysis.real_mul_rinv(), @analysis.real_lt_imp_nz()]))
  let t375 = @tactics.then_tac(@tactics.pop_assum(fn(x339 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s340 = @tactics.mp_tac(x339)
    fn(x341 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s340(x341)
    }
  }), t342)
  let t376 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(g : (_) -> Real)((n : _)) * inv(g(n)) == real_of_num(1)"))
  let t377 = @simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Real) * ((b : Real) * (c : Real) * (d : Real)) == c * (b * (d * a))"))]))
  let t378 = @meson.asm_meson_tac(@list.List([@real.real_lt_inv()]))
  let t379 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("inv((g : (_) -> Real)((n : _)))"))
  let t380 = @tactics.match_mp_tac(@real.real_lt_lcancel_imp())
  let t381 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("inv(real_of_num(2)) * real_of_num(2) == real_of_num(1)")), @realax.real_mul_lid(), @realax.real_mul_assoc()]))
  let t382 = @tactics.thenl(@tactics.conj_tac, @list.List([@calc_rat.real_arith_tac, @tactics.all_tac]))
  let t383 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("inv(real_of_num(2))"))
  let t384 = @tactics.match_mp_tac(@real.real_lt_lcancel_imp())
  let t385 = @tactics.then_tac(@tactics.conj_tac, @tactics.first_assum(fn(x336 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s337 = @tactics.match_accept_tac(x336)
    fn(x338 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s337(x338)
    }
  }))
  let t386 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("real_of_num(2) * ((d : Real) * inv((k : Real)))"))
  let t387 = @tactics.match_mp_tac(@realarith.real_let_trans())
  let t388 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < (g : (_) -> Real)((n : _))"))
  let t389 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(k : Real) * (g : (_) -> Real)((n : _)) < real_of_num(2) * (f : (_) -> Real)(n)"))
  let t390 = @tactics.then_tac(@tactics.use_then("Z-5", fn(x333 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s334 = @tactics.mp_tac(x333)
    fn(x335 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s334(x335)
    }
  }), @calc_rat.real_arith_tac)
  let t391 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(k : Real) * inv(real_of_num(2)) < (f : (_) -> Real)((n : _)) * inv((g : (_) -> Real)(n))"))
  let t392 = @tactics.disch_then(fn(x332 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x331 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x328 : (@kernel.Thm) -> @kernel.Thm raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s329 = @tactics.rule_assum_tac(x328)
        fn(x330 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s329(x330)
        }
      })(@simp.rewrite_rule(x331))
    })(@rqe_lib.list(x332))
  })
  let t393 = @tactics.then_tac(@tactics.pop_assum(fn(x325 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s326 = @tactics.mp_tac(x325)
    fn(x327 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s326(x327)
    }
  }), @calc_rat.real_arith_tac)
  let t394 = @rqe_tactics_ext.claim(@term_syntax.parse_term("abs((f : (_) -> Real)((n : _)) * inv((g : (_) -> Real)(n)) - (k : Real)) == k - f(n) * inv(g(n))"))
  let t395 = @tactics.then_tac(@tactics.pop_assum(fn(x322 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s323 = @tactics.mp_tac(x322)
    fn(x324 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s323(x324)
    }
  }), @calc_rat.real_arith_tac)
  let t396 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(f : (_) -> Real)((n : _)) * inv((g : (_) -> Real)(n)) - (k : Real) < real_of_num(0)"))
  let t397 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@analysis.real_not_le()])))
  let t398 = @tactics.first_assum(fn(x319 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s320 = @tactics.match_accept_tac(x319)
    fn(x321 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s320(x321)
    }
  })
  let t399 = @simp.rewrite_tac(@list.List([@analysis.real_mul_rid()]))
  let t400 = @tactics.disch_then(fn(x316 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s317 = @tactics.subst1_tac(x316)
    fn(x318 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s317(x318)
    }
  })
  let t401 = @meson.asm_meson_tac(@list.List([@analysis.real_mul_rinv(), @analysis.real_lt_nz(), @real.real_lt_inv_eq()]))
  let t402 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(g : (_) -> Real)((n : _)) * inv(g(n)) == real_of_num(1)"))
  let t403 = @simp.asm_rewrite_tac(@list.List([]))
  let t404 = @meson.asm_meson_tac(@list.List([@real.real_lt_inv()]))
  let t405 = @meson.asm_meson_tac(@rewrites.real_rewrites().val)
  let t406 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < (g : (_) -> Real)((n : _))"))
  let t315 = @tactics.first_assum(fn(x312 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s313 = @tactics.match_accept_tac(x312)
    fn(x314 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s313(x314)
    }
  })
  let t407 = @tactics.then_tac(@tactics.match_mp_tac(@real.real_lt_inv()), t315)
  let t408 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < inv((k : Real))"))
  let t409 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < inv((g : (_) -> Real)((n : _)))"))
  let t410 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_mul_assoc())]))
  let t411 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("inv((g : (_) -> Real)((n : _)))"))
  let t412 = @tactics.match_mp_tac(@real.real_le_rcancel_imp())
  let t413 = @meson.asm_meson_tac(@list.List([]))
  let t414 = @simp.asm_rewrite_tac(@list.List([@realax.real_mul_lid()]))
  let t415 = @meson.asm_meson_tac(@list.List([@analysis.real_mul_rinv(), @analysis.real_lt_nz()]))
  let t416 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(k : Real) * inv(k) == real_of_num(1)"))
  let t417 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(k : Real) * (real_of_num(2) * ((d : Real) * inv(k))) == k * inv(k) * (real_of_num(2) * d)"))
  let t418 = @tactics.pop_assum(fn(x308 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let y_4 = x308
    @tactics.use_then("Z-6", fn(x310 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let x_5 = x310
      @tactics.assume_tac(@drule.match_mp(y_4)(x_5))
    })
  })
  let t419 = @tactics.first_assum(fn(x306 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x_4 = x306
    @tactics.assume_tac(@drule.match_mp(@simp.rewrite_rule(@list.List([@basic.and_imp_thm()]))(@real.real_lt_lmul()))(x_4))
  })
  let t420 = @tactics.then_tac(@tactics.use_then("Z-1", fn(x303 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s304 = @tactics.mp_tac(x303)
    fn(x305 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s304(x305)
    }
  }), @calc_rat.real_arith_tac)
  let t421 = @tactics.repeat_tac(@tactics.strip_tac)
  let t302 = @meson.meson_tac(@rewrites.real_rewrites().val)
  let t422 = @tactics.match_mp_tac(@tactics.prove(@term_syntax.parse_term("(d : Real) <= real_of_num(2) * d && real_of_num(2) * d < (k : Real) * (g : (_) -> Real)((n : _)) && k * g(n) <= (f : (_) -> Real)(n) → d < f(n)"), t302))
  let t423 = @rqe_tactics_ext.cases_on(@term_syntax.parse_term("(k : Real) <= (f : (_) -> Real)((n : _)) * inv((g : (_) -> Real)(n))"))
  let t424 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@realax.real_div()])))
  let t425 = @tactics.first_x_assum(fn(x298 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x_3 = x298
    @tactics.first_x_assum(fn(x300 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let y_3 = x300
      @tactics.assume_tac(@drule.match_mp(y_3)(x_3))
    })
  })
  let t426 = @tactics.first_x_assum(fn(x294 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x_2 = x294
    @tactics.first_x_assum(fn(x296 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let y_2 = x296
      @tactics.assume_tac(@drule.match_mp(y_2)(x_2))
    })
  })
  let t427 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@arith.ge()])))
  let t293 = @tactics.pop_assum(fn(x290 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s291 = @tactics.mp_tac(x290)
    fn(x292 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s291(x292)
    }
  })
  let t289 = @simp.rewrite_tac(@list.List([@rqe_num.nmax()]))
  let t428 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.pop_assum(fn(x286 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s287 = @tactics.mp_tac(x286)
    fn(x288 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s287(x288)
    }
  }), t289), @class.cond_cases_tac), t293), @int.arith_tac)
  let t429 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(M : Num) <= (n : Num) && (K : Num) <= n"))
  let t430 = @tactics.repeat_tac(@tactics.strip_tac)
  let t431 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("nmax((M : Num), (K : Num))"))
  let t284 = @term_syntax.parse_term("(K : Num)")
  let t432 = @tactics.disch_then((x285 : @kernel.Thm) => @tactics.x_choose_tac(t284, x285))
  let t433 = @tactics.pop_assum(fn(x280 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x_1 = x280
    @tactics.use_then("Z-0", fn(x282 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let y_1 = x282
      @tactics.mp_tac(@drule.match_mp(x_1)(y_1))
    })
  })
  let t278 = @meson.asm_meson_tac(@list.List([@analysis.real_lt_le()]))
  let t434 = @tactics.thenl(@tactics.conj_tac, @list.List([@tactics.first_assum(fn(x275 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s276 = @tactics.match_accept_tac(x275)
    fn(x277 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s276(x277)
    }
  }), t278]))
  let t435 = @tactics.match_mp_tac(@real.real_le_div())
  let t436 = @tactics.thenl(@tactics.conj_tac, @list.List([@calc_rat.real_arith_tac, @tactics.all_tac]))
  let t437 = @tactics.match_mp_tac(@analysis.real_le_mul())
  let t438 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) <= real_of_num(2) * ((d : Real) / (k : Real))"))
  let t439 = @tactics.x_gen_tac(@term_syntax.parse_term("(d : Real)"))
  let t273 = @term_syntax.parse_term("(M : Num)")
  let t440 = @tactics.pop_assum((x274 : @kernel.Thm) => @tactics.x_choose_tac(t273, x274))
  let t441 = @tactics.disch_then(fn(x269 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x = x269
    @tactics.disch_then(fn(x271 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let y = x271
      @tactics.assume_tac(@drule.match_mp(@bool.ispec(@term_syntax.parse_term("(k : Real) / real_of_num(2)"), y))(x))
    })
  })
  let t442 = @tactics.then_tac(@tactics.pop_assum(fn(x266 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s267 = @tactics.mp_tac(x266)
    fn(x268 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s267(x268)
    }
  }), @calc_rat.real_arith_tac)
  let t443 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < (k : Real) / real_of_num(2)"))
  let t444 = @tactics.repeat_tac(@tactics.gen_tac)
  let t445 = @list.List([@simp.rewrite_tac(@list.List([@analysis.seq(), mono_unbounded_above_pos(), @basic.and_imp_thm()])), t444, @tactics.strip_tac, t443, t442, t441, t440, @tactics.strip_tac, t439, @tactics.strip_tac, t438, t437, t436, t435, t434, @tactics.strip_tac, @rqe_tactics_ext.label_all_tac, (x279 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @rqe_tactics_ext.move_to_front("Z-2", x279), t433, t432, t431, t430, t429, t428, @tactics.strip_tac, t427, t426, t425, t424, t423, t422, t421, t420, t419, @rqe_tactics_ext.label_all_tac, t418, t417, @calc_rat.real_arith_tac, t416, t415, @tactics.strip_tac, t414, t413, t412, t411, t410, t409, t408, t407, @tactics.strip_tac, t406, t405, @tactics.strip_tac, t404, @tactics.strip_tac, t403, t402, t401, t400, t399, t398, t397, t396, t395, @tactics.strip_tac, t394, t393, t392, t391, @rqe_tactics_ext.label_all_tac, t390, @tactics.strip_tac, t389, t388, @rqe_tactics_ext.label_all_tac, t387, t386, t385, @tactics.strip_tac, t384, t383, t382, t381, t380, t379, @tactics.conj_tac, t378, t377, t376, t375, t374, t373, @tactics.strip_tac, t372, t371, t370, @tactics.strip_tac, t369, t368, t367, @tactics.conj_tac, t366, t365, @rqe_tactics_ext.label_all_tac, t364, t363, t362, t361, @calc_rat.real_arith_tac, @tactics.strip_tac, t360, t359, @calc_rat.real_arith_tac])
  mua_quotient_limit_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ k : Real, ∀ f : (Num) -> Real, ∀ g : (Num) -> Real, real_of_num(0) < k && tends_num_real((n : Num) => f(n) / g(n), k) && mono_unbounded_above(g) → mono_unbounded_above(f)"), t445))
}

///|
let mua_quotient_limit_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("mua_quotient_limit")

///|
/// `mua_quotient_limit`
pub fn mua_quotient_limit() -> @kernel.Thm {
  mua_quotient_limit_c.get()
}

///|
/// mua_neg
fn step_22() -> Unit raise {
  let t446 = @calc_rat.real_arith(@term_syntax.parse_term("--(x : Real) == x"))
  let t447 = @list.List([@meson.meson_tac(@list.List([mono_unbounded_above(), mono_unbounded_below(), @calc_rat.real_arith(@term_syntax.parse_term("(x : Real) < (y : Real) → -y < -x")), t446]))])
  mua_neg_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ f : (Num) -> Real, mono_unbounded_above(f) == mono_unbounded_below((n : Num) => -f(n))"), t447))
}

///|
let mua_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("mua_neg")

///|
/// `mua_neg`
pub fn mua_neg() -> @kernel.Thm {
  mua_neg_c.get()
}

///|
/// mua_neg2
fn step_23() -> Unit raise {
  let t448 = @calc_rat.real_arith(@term_syntax.parse_term("--(x : Real) == x"))
  let t449 = @list.List([@meson.meson_tac(@list.List([mono_unbounded_above(), mono_unbounded_below(), @calc_rat.real_arith(@term_syntax.parse_term("(x : Real) < (y : Real) → -y < -x")), t448]))])
  mua_neg2_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ f : (Num) -> Real, mono_unbounded_below(f) == mono_unbounded_above((n : Num) => -f(n))"), t449))
}

///|
let mua_neg2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("mua_neg2")

///|
/// `mua_neg2`
pub fn mua_neg2() -> @kernel.Thm {
  mua_neg2_c.get()
}

///|
/// mua_quotient_limit_neg
fn step_24() -> Unit raise {
  let t467 = @meson.asm_meson_tac(@list.List([@realax.real_div()]))
  let t468 = @simp.rewrite_tac(@list.List([@realax.real_div(), @analysis.real_neg_mul2(), @real.real_inv_neg()]))
  let t469 = @tactics.repeat_tac(@tactics.strip_tac)
  let t470 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(N : _)"))
  let t471 = @tactics.first_assum(fn(x464 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s465 = @tactics.match_accept_tac(x464)
    fn(x466 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s465(x466)
    }
  })
  let t461 = @term_syntax.parse_term("(e : Real)")
  let t472 = @tactics.disch_then(fn(x463 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x458 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s459 = @tactics.mp_tac(x458)
      fn(x460 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s459(x460)
      }
    })(((x462 : @kernel.Thm) => @bool.ispec(t461, x462))(x463))
  })
  let t473 = @tactics.disch_then(fn(x455 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x_1 = x455
    let t457 = @tactics.mp_tac(x_1)
    @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t457)
  })
  let t474 = @simp.rewrite_tac(@list.List([@analysis.seq()]))
  let t475 = @tactics.pop_assum(fn(x452 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s453 = @tactics.mp_tac(x452)
    fn(x454 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s453(x454)
    }
  })
  let t476 = @tactics.pop_assum(fn(x450 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let _ = x450
    @tactics.all_tac
  })
  let t477 = @simp.asm_rewrite_tac(@list.List([]))
  let t478 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(n : _) => -(g : (_) -> Real)(n)"))
  let t479 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(k : _)"))
  let t480 = @tactics.match_mp_tac(mua_quotient_limit())
  let t481 = @tactics.repeat_tac(@tactics.strip_tac)
  let t482 = @list.List([@simp.rewrite_tac(@list.List([mua_neg2()])), t481, t480, t479, t478, t477, t476, t475, t474, t473, t472, @tactics.ants_tac, t471, @tactics.strip_tac, t470, t469, t468, t467])
  mua_quotient_limit_neg_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ k : Real, ∀ f : (Num) -> Real, ∀ g : (Num) -> Real, real_of_num(0) < k && tends_num_real((n : Num) => f(n) / g(n), k) && mono_unbounded_below(g) → mono_unbounded_below(f)"), t482))
}

///|
let mua_quotient_limit_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("mua_quotient_limit_neg")

///|
/// `mua_quotient_limit_neg`
pub fn mua_quotient_limit_neg() -> @kernel.Thm {
  mua_quotient_limit_neg_c.get()
}

///|
/// normal
fn step_25() -> Unit raise {
  normal_c.set(@pair.new_definition(@term_syntax.parse_term("(normal : (List[Real]) -> Bool)((p : List[Real])) == (normalize(p) == p && !(p == NIL))")))
}

///|
let normal_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("normal")

///|
/// `normal`
pub fn normal() -> @kernel.Thm {
  normal_c.get()
}

///|
/// nonconstant
fn step_26() -> Unit raise {
  nonconstant_c.set(@pair.new_definition(@term_syntax.parse_term("(nonconstant : (List[Real]) -> Bool)((p : List[Real])) == (normal(p) && (∀ x : Real, !(p == [x])))")))
}

///|
let nonconstant_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("nonconstant")

///|
/// `nonconstant`
pub fn nonconstant() -> @kernel.Thm {
  nonconstant_c.get()
}

///|
/// NORMALIZE_SING
fn step_27() -> Unit raise {
  let t483 = @list.List([@meson.meson_tac(@list.List([@lists.not_cons_nil(), @poly.normalize()]))])
  normalize_sing_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ x : Real, (normalize([x]) == [x]) == !(x == real_of_num(0))"), t483))
}

///|
let normalize_sing_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NORMALIZE_SING")

///|
/// `NORMALIZE_SING`
pub fn normalize_sing() -> @kernel.Thm {
  normalize_sing_c.get()
}

///|
/// NORMALIZE_PAIR
fn step_28() -> Unit raise {
  let t487 = @meson.asm_meson_tac(@list_rewrites.list_rewrites().val)
  let t488 = @meson.asm_meson_tac(@list_rewrites.list_rewrites().val)
  let t489 = @tactics.disch_then(fn(x484 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s485 = @tactics.subst1_tac(x484)
    fn(x486 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s485(x486)
    }
  })
  let t490 = @meson.asm_meson_tac(@list_rewrites.list_rewrites().val)
  let t491 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(y : Real) == real_of_num(0)"))
  let t492 = @tactics.repeat_tac(@tactics.gen_tac)
  let t493 = @list.List([@simp.rewrite_tac(@list.List([@poly.normalize(), @lists.not_cons_nil()])), t492, @class.cond_cases_tac, t491, t490, t489, t488, t487])
  normalize_pair_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, !(y == real_of_num(0)) == (normalize([x, y]) == [x, y])"), t493))
}

///|
let normalize_pair_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NORMALIZE_PAIR")

///|
/// `NORMALIZE_PAIR`
pub fn normalize_pair() -> @kernel.Thm {
  normalize_pair_c.get()
}

///|
/// POLY_NORMALIZE
fn step_29() -> Unit raise {
  let t504 = @simp.rewrite_tac(@list.List([@analysis.real_mul_rzero(), @realax.real_add_lid()]))
  let t503 = @simp.asm_rewrite_tac(@list.List([@poly.poly()]))
  let t502 = @tactics.disch_then(fn(x501 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x498 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s499 = @tactics.subst1_tac(x498)
      fn(x500 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s499(x500)
      }
    })(@equal.sym(x501))
  })
  let t497 = @tactics.undisch_tac(@term_syntax.parse_term("poly(normalize((t : List[Real]))) == poly(t)"))
  let t496 = @simp.asm_rewrite_tac(@list.List([@poly.poly(), @class.fun_eq_thm()]))
  let t495 = @simp.asm_rewrite_tac(@list.List([]))
  let t494 = @class.asm_cases_tac(@term_syntax.parse_term("(h : Real) == real_of_num(0)"))
  let t505 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@lists.list_induct_tac, @simp.rewrite_tac(@list.List([@poly.normalize(), @poly.poly()]))), t494), t495), @class.cond_cases_tac), t496), t497), t502), t503), t504)
  poly_normalize_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : List[Real], poly(normalize(p)) == poly(p)"), t505))
}

///|
let poly_normalize_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_NORMALIZE")

///|
/// `POLY_NORMALIZE`
pub fn poly_normalize() -> @kernel.Thm {
  poly_normalize_c.get()
}

///|
/// NORMAL_CONS
fn step_30() -> Unit raise {
  let t506 = @meson.asm_meson_tac(@list.List([@lists.not_cons_nil()]))
  let t507 = @simp.asm_rewrite_tac(@list.List([]))
  let t508 = @tactics.repeat_tac(@tactics.strip_tac)
  let t509 = @list.List([@simp.rewrite_tac(@list.List([normal(), @poly.normalize()])), t508, t507, t506])
  normal_cons_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ h : Real, ∀ t : List[Real], normal(t) → normal(CONS(h, t))"), t509))
}

///|
let normal_cons_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NORMAL_CONS")

///|
/// `NORMAL_CONS`
pub fn normal_cons() -> @kernel.Thm {
  normal_cons_c.get()
}

///|
/// NORMAL_TAIL
fn step_31() -> Unit raise {
  let t511 = @meson.asm_meson_tac(@list.List([@lists.not_cons_nil(), @lists.cons_11()]))
  let t512 = @meson.asm_meson_tac(@list.List([@lists.not_cons_nil(), @lists.cons_11()]))
  let t513 = @rqe_tactics_ext.cases_on(@term_syntax.parse_term("normalize((t : List[Real])) == NIL"))
  let t510 = @list.List([@tactics.all_tac, @meson.asm_meson_tac(@list.List([]))])
  let t514 = @tactics.thenl(@tactics.repeat_tac(@tactics.strip_tac), t510)
  let t515 = @list.List([@simp.rewrite_tac(@list.List([normal(), @poly.normalize()])), t514, t513, t512, t511])
  normal_tail_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ h : Real, ∀ t : List[Real], !(t == NIL) && normal(CONS(h, t)) → normal(t)"), t515))
}

///|
let normal_tail_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NORMAL_TAIL")

///|
/// `NORMAL_TAIL`
pub fn normal_tail() -> @kernel.Thm {
  normal_tail_c.get()
}

///|
/// NORMAL_LAST_NONZERO
fn step_32() -> Unit raise {
  let t516 = @meson.asm_meson_tac(@list.List([]))
  let t517 = @tactics.match_mp_tac(normal_tail())
  let t518 = @tactics.first_assum(@tactics.match_mp_tac)
  let t519 = @simp.asm_rewrite_tac(@list.List([@lists.last(), @lists.not_cons_nil()]))
  let t520 = @simp.asm_simp_tac(@list.List([@equal.gsym(@rqe_list.last_cons())]))
  let t521 = @meson.meson_tac(@list.List([@lists.not_cons_nil()]))
  let t522 = @simp.asm_rewrite_tac(@list.List([normal(), @poly.normalize(), @lists.not_cons_nil(), @lists.last()]))
  let t523 = @rqe_tactics_ext.cases_on(@term_syntax.parse_term("(t : List[_]) == NIL"))
  let t524 = @list.List([@lists.list_induct_tac, @meson.asm_meson_tac(@list.List([normal()])), t523, t522, t521, t520, t519, @tactics.strip_tac, t518, t517, t516])
  normal_last_nonzero_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], normal(p) → !(LAST(p) == real_of_num(0))"), t524))
}

///|
let normal_last_nonzero_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NORMAL_LAST_NONZERO")

///|
/// `NORMAL_LAST_NONZERO`
pub fn normal_last_nonzero() -> @kernel.Thm {
  normal_last_nonzero_c.get()
}

///|
/// NORMAL_LENGTH
fn step_33() -> Unit raise {
  let t525 = @list.List([@meson.meson_tac(@list.List([normal(), @rqe_list.length_0(), @int.arith_rule(@term_syntax.parse_term("!((n : Num) == 0) == (0 < n)"))]))])
  normal_length_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], normal(p) → 0 < LENGTH(p)"), t525))
}

///|
let normal_length_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NORMAL_LENGTH")

///|
/// `NORMAL_LENGTH`
pub fn normal_length() -> @kernel.Thm {
  normal_length_c.get()
}

///|
/// NORMAL_LAST_LENGTH
fn step_34() -> Unit raise {
  let t526 = @meson.asm_meson_tac(@list.List([@rqe_list.last_cons()]))
  let t527 = @meson.asm_meson_tac(@list.List([@rqe_list.length_0(), @int.arith_rule(@term_syntax.parse_term("!((n : Num) == 0) == (0 < n)"))]))
  let t528 = @tactics.first_assum(@tactics.match_mp_tac)
  let t529 = @tactics.match_mp_tac(normal_cons())
  let t530 = @meson.asm_meson_tac(@list.List([@lists.last()]))
  let t531 = @simp.asm_rewrite_tac(@list.List([normal(), normalize_sing(), @lists.not_cons_nil()]))
  let t532 = @rqe_tactics_ext.cases_on(@term_syntax.parse_term("(t : List[_]) == NIL"))
  let t533 = @list.List([@lists.list_induct_tac, @meson.meson_tac(@list.List([@lists.length(), @arith.lt_refl()])), @tactics.strip_tac, t532, t531, t530, t529, t528, @tactics.strip_tac, t527, t526])
  normal_last_length_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], 0 < LENGTH(p) && !(LAST(p) == real_of_num(0)) → normal(p)"), t533))
}

///|
let normal_last_length_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NORMAL_LAST_LENGTH")

///|
/// `NORMAL_LAST_LENGTH`
pub fn normal_last_length() -> @kernel.Thm {
  normal_last_length_c.get()
}

///|
/// NORMAL_ID
fn step_35() -> Unit raise {
  let t534 = @list.List([@meson.meson_tac(@list.List([normal_last_length(), normal_length(), normal_last_nonzero()]))])
  normal_id_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], normal(p) == (0 < LENGTH(p) && !(LAST(p) == real_of_num(0)))"), t534))
}

///|
let normal_id_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NORMAL_ID")

///|
/// `NORMAL_ID`
pub fn normal_id() -> @kernel.Thm {
  normal_id_c.get()
}

///|
/// LIM_POLY2
fn step_36() -> Unit raise {
  let t538 = @meson.asm_meson_tac(@list.List([normal_id()]))
  let t539 = @tactics.match_mp_tac(lim_poly())
  let t540 = @tactics.disch_then(fn(x535 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s536 = @tactics.subst1_tac(x535)
    fn(x537 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s536(x537)
    }
  })
  let t541 = @meson.asm_meson_tac(@list.List([normal()]))
  let t542 = @rqe_tactics_ext.claim(@term_syntax.parse_term("normalize((p : List[Real])) == p"))
  let t543 = @simp.rewrite_tac(@list.List([@poly.degree()]))
  let t544 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t543, t542, t541, t540, t539, t538])
  lim_poly2_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], normal(p) → tends_num_real((n : Num) => poly(p, real_of_num(n)) / (LAST(p) * pow(real_of_num(n), degree(p))), real_of_num(1))"), t544))
}

///|
let lim_poly2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LIM_POLY2")

///|
/// `LIM_POLY2`
pub fn lim_poly2() -> @kernel.Thm {
  lim_poly2_c.get()
}

///|
/// POW_UNB
fn step_37() -> Unit raise {
  let t548 = @tactics.then_tac(@tactics.every_assum(fn(x545 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s546 = @tactics.mp_tac(x545)
    fn(x547 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s546(x547)
    }
  }), @int.arith_tac)
  let t549 = @meson.asm_meson_tac((@rewrites.real_rewrites().val).concat(@list.List([@analysis.real_le_v1(), @analysis.real_lt_le()])))
  let t550 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("real_of_num((n : Num))"))
  let t551 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t552 = @tactics.thenl(@tactics.conj_tac, @list.List([@meson.asm_meson_tac(@list.List([@real.real_max_max()])), @tactics.all_tac]))
  let t553 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("max(real_of_num(1), (c : Real))"))
  let t554 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t555 = @tactics.match_mp_tac(@real.real_pow_mono())
  let t556 = @tactics.conv_tac(@equal.land_conv(@simp.once_rewrite_conv(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) == pow(x, 1)"))]))))
  let t557 = @meson.asm_meson_tac(@list.List([@analysis.real_le_v1()]))
  let t558 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("real_of_num((n' : Num))"))
  let t559 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t560 = @meson.asm_meson_tac(@list.List([@real.real_max_max()]))
  let t561 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("max(real_of_num(1), (c : Real))"))
  let t562 = @tactics.match_mp_tac(@realarith.real_let_trans())
  let t563 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("real_of_num((n : Num))"))
  let t564 = @tactics.match_mp_tac(@analysis.real_lte_trans())
  let t565 = @tactics.repeat_tac(@tactics.strip_tac)
  let t566 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(n : _)"))
  let t567 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("max(real_of_num(1), (c : Real))"), @rqe_real.real_arch_simple_lt()))
  let t568 = @tactics.repeat_tac(@tactics.strip_tac)
  let t569 = @list.List([@simp.rewrite_tac(@list.List([mono_unbounded_above()])), t568, t567, @tactics.strip_tac, t566, t565, t564, t563, @tactics.conj_tac, t562, t561, t560, t559, t558, @tactics.strip_tac, t557, t556, t555, @tactics.strip_tac, t554, t553, t552, t551, t550, t549, t548])
  pow_unb_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ k : Num, 0 < k → mono_unbounded_above((n : Num) => pow(real_of_num(n), k))"), t569))
}

///|
let pow_unb_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POW_UNB")

///|
/// `POW_UNB`
pub fn pow_unb() -> @kernel.Thm {
  pow_unb_c.get()
}

///|
/// POW_UNB_CON
fn step_38() -> Unit raise {
  let t586 = @simp.asm_rewrite_tac(@list.List([@realax.real_mul_assoc(), @realax.real_mul_lid()]))
  let t587 = @meson.asm_meson_tac(@list.List([@real.real_lt_inv()]))
  let t588 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("inv((a : Real))"))
  let t589 = @tactics.match_mp_tac(@real.real_lt_lcancel_imp())
  let t590 = @tactics.then_tac(@tactics.every_assum(fn(x583 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s584 = @tactics.mp_tac(x583)
    fn(x585 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s584(x585)
    }
  }), @calc_rat.real_arith_tac)
  let t591 = @tactics.match_mp_tac(@realax.real_mul_linv())
  let t592 = @rqe_tactics_ext.claim(@term_syntax.parse_term("inv((a : Real)) * a == real_of_num(1)"))
  let t593 = @tactics.disch_then(fn(x579 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x_1 = x579
    @tactics.pop_assum(fn(x581 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let y = x581
      @tactics.assume_tac(@drule.match_mp(y)(x_1))
    })
  })
  let t594 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(N : _)"))
  let t576 = @term_syntax.parse_term("inv((a : Real)) * (c : Real)")
  let t595 = @tactics.disch_then(fn(x578 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x573 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s574 = @tactics.mp_tac(x573)
      fn(x575 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s574(x575)
      }
    })(((x577 : @kernel.Thm) => @bool.ispec(t576, x577))(x578))
  })
  let t596 = @simp.rewrite_tac(@list.List([mono_unbounded_above()]))
  let t597 = @tactics.pop_assum(fn(x571 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x = x571
    @tactics.mp_tac(@drule.match_mp(pow_unb())(x))
  })
  let t598 = @tactics.repeat_tac(@tactics.strip_tac)
  let t599 = @list.List([@simp.rewrite_tac(@list.List([mono_unbounded_above(), @basic.and_imp_thm()])), t598, @rqe_tactics_ext.label_all_tac, (x570 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @rqe_tactics_ext.move_to_front("Z-1", x570), t597, t596, t595, @tactics.strip_tac, t594, @tactics.strip_tac, t593, t592, t591, t590, @tactics.strip_tac, t589, t588, @tactics.conj_tac, t587, t586])
  pow_unb_con_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ k : Num, ∀ a : Real, 0 < k && real_of_num(0) < a → mono_unbounded_above((n : Num) => a * pow(real_of_num(n), k))"), t599))
}

///|
let pow_unb_con_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POW_UNB_CON")

///|
/// `POW_UNB_CON`
pub fn pow_unb_con() -> @kernel.Thm {
  pow_unb_con_c.get()
}

///|
/// POW_UNBB_CON
fn step_39() -> Unit raise {
  let t606 = @tactics.then_tac(@tactics.pop_assum(fn(x603 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s604 = @tactics.mp_tac(x603)
    fn(x605 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s604(x605)
    }
  }), @calc_rat.real_arith_tac)
  let t607 = @tactics.first_assum(fn(x600 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s601 = @tactics.match_accept_tac(x600)
    fn(x602 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s601(x602)
    }
  })
  let t608 = @tactics.match_mp_tac(pow_unb_con())
  let t609 = @tactics.repeat_tac(@tactics.strip_tac)
  let t610 = @list.List([@simp.rewrite_tac(@list.List([mua_neg2(), @int.arith_rule(@term_syntax.parse_term("-((x : Real) * (y : Real)) == -x * y"))])), t609, t608, @tactics.strip_tac, t607, t606])
  pow_unbb_con_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ k : Num, ∀ a : Real, 0 < k && a < real_of_num(0) → mono_unbounded_below((n : Num) => a * pow(real_of_num(n), k))"), t610))
}

///|
let pow_unbb_con_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POW_UNBB_CON")

///|
/// `POW_UNBB_CON`
pub fn pow_unbb_con() -> @kernel.Thm {
  pow_unbb_con_c.get()
}

///|
/// POLY_SING
fn step_40() -> Unit raise {
  let t611 = @list.List([@simp.rewrite_tac(@list.List([@poly.poly()])), @calc_rat.real_arith_tac])
  poly_sing_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, poly([x], y) == x"), t611))
}

///|
let poly_sing_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_SING")

///|
/// `POLY_SING`
pub fn poly_sing() -> @kernel.Thm {
  poly_sing_c.get()
}

///|
/// POLY_LAST_GT
fn step_41() -> Unit raise {
  let t675 = @equal.gsym(@realax.real_of_num_add())
  let t676 = @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((x : Real) < (y : Real) && y < x)")), t675]))
  let t677 = @simp.rewrite_tac(@list.List([@rqe_num.nmax()]))
  let t678 = @tactics.then_tac(@tactics.pop_assum(fn(x672 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s673 = @tactics.mp_tac(x672)
    fn(x674 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s673(x674)
    }
  }), @tactics.ants_tac)
  let t679 = @tactics.then_tac(@tactics.every_assum(fn(x669 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s670 = @tactics.mp_tac(x669)
    fn(x671 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s670(x671)
    }
  }), @calc_rat.real_arith_tac)
  let t680 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@arith.not_le(), @equal.gsym(@analysis.real_lt())])))
  let t681 = @tactics.then_tac(@tactics.every_assum(fn(x666 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s667 = @tactics.mp_tac(x666)
    fn(x668 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s667(x668)
    }
  }), @calc_rat.real_arith_tac)
  let t682 = @simp.rewrite_tac(@list.List([@rqe_num.nmax()]))
  let t683 = @tactics.then_tac(@tactics.pop_assum(fn(x663 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s664 = @tactics.mp_tac(x663)
    fn(x665 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s664(x665)
    }
  }), @tactics.ants_tac)
  let t660 = @term_syntax.parse_term("real_of_num(1) + real_of_num(nmax((N : Num), (n : Num)))")
  let t684 = @tactics.disch_then(fn(x662 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x657 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s658 = @tactics.assume_tac(x657)
      fn(x659 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s658(x659)
      }
    })(((x661 : @kernel.Thm) => @bool.ispec(t660, x661))(x662))
  })
  let t654 = @term_syntax.parse_term("1 + nmax((N : Num), (n : Num))")
  let t685 = @tactics.disch_then(fn(x656 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x651 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s652 = @tactics.assume_tac(x651)
      fn(x653 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s652(x653)
      }
    })(((x655 : @kernel.Thm) => @bool.ispec(t654, x655))(x656))
  })
  let t686 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(X : Real)"), @analysis.real_arch_simple()))
  let t687 = @tactics.pop_assum_list(fn(x649 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let _ = x649
    @tactics.all_tac
  })
  let t688 = @tactics.pop_assum(fn(x646 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s647 = @tactics.mp_tac(x646)
    fn(x648 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s647(x648)
    }
  })
  let t689 = @tactics.use_then("Z-3", fn(x643 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s644 = @tactics.mp_tac(x643)
    fn(x645 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s644(x645)
    }
  })
  let t640 = @term_syntax.parse_term("real_of_num(0)")
  let t690 = @tactics.disch_then(fn(x642 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x637 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s638 = @tactics.mp_tac(x637)
      fn(x639 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s638(x639)
      }
    })(((x641 : @kernel.Thm) => @bool.ispec(t640, x641))(x642))
  })
  let t691 = @simp.rewrite_tac(@list.List([mono_unbounded_below()]))
  let t692 = @tactics.first_assum(fn(x634 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s635 = @tactics.match_accept_tac(x634)
    fn(x636 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s635(x636)
    }
  })
  let t693 = @tactics.first_assum(fn(x631 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s632 = @tactics.match_accept_tac(x631)
    fn(x633 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s632(x633)
    }
  })
  let t694 = @tactics.repeat_tac(@tactics.strip_tac)
  let t695 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(n : Num) => LAST((p : List[Real])) * pow(real_of_num(n), degree(p))"))
  let t696 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("real_of_num(1)"))
  let t697 = @tactics.match_mp_tac(mua_quotient_limit_neg())
  let t698 = @rqe_tactics_ext.claim(@term_syntax.parse_term("mono_unbounded_below((n : Num) => poly((p : List[Real]), real_of_num(n)))"))
  let t699 = @tactics.use_then("Z-4", fn(x628 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s629 = @tactics.mp_tac(x628)
    fn(x630 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s629(x630)
    }
  })
  let t700 = @meson.asm_meson_tac(@list.List([normal(), @lists.length_eq_nil()]))
  let t701 = @rqe_tactics_ext.claim(@term_syntax.parse_term("!(LENGTH((p : List[_])) == 0)"))
  let t702 = @tactics.disch_then(fn(x625 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s626 = @tactics.subst1_tac(x625)
    fn(x627 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s626(x627)
    }
  })
  let t703 = @meson.asm_meson_tac(@list.List([normal()]))
  let t704 = @rqe_tactics_ext.claim(@term_syntax.parse_term("normalize((p : List[Real])) == p"))
  let t705 = @tactics.thenl(@tactics.conj_tac, @list.List([@tactics.all_tac, @tactics.first_assum(fn(x622 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s623 = @tactics.match_accept_tac(x622)
    fn(x624 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s623(x624)
    }
  })]))
  let t706 = @simp.rewrite_tac(@list.List([@poly.degree()]))
  let t707 = @tactics.match_mp_tac(pow_unbb_con())
  let t708 = @rqe_tactics_ext.claim(@term_syntax.parse_term("mono_unbounded_below((n : Num) => LAST((p : List[Real])) * pow(real_of_num(n), degree(p)))"))
  let t709 = @tactics.first_assum(fn(x619 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s620 = @tactics.match_accept_tac(x619)
    fn(x621 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s620(x621)
    }
  })
  let t710 = @tactics.pop_assum(@tactics.disj_cases_tac)
  let t711 = @meson.asm_meson_tac(@list.List([normal_id()]))
  let t618 = @term_syntax.parse_term("LAST((p : List[Real]))")
  let t712 = @tactics.disj_cases_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("real_of_num(0)"), t618]), @real.real_lt_total()))
  let t713 = @tactics.repeat_tac(@tactics.strip_tac)
  let t714 = @tactics.disch_then(fn(x615 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x = x615
    let t617 = @tactics.assume_tac(x)
    @tactics.then_tac(@tactics.mp_tac(@drule.match_mp(lim_poly2())(x)), t617)
  })
  let t715 = @simp.rewrite_tac(@list.List([@basic.and_imp_thm()]))
  let t716 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(X : Real) + real_of_num(1)"))
  let t717 = @tactics.first_assum(@tactics.match_mp_tac)
  let t718 = @tactics.repeat_tac(@tactics.strip_tac)
  let t719 = @simp.asm_rewrite_tac(@list.List([@rqe_list.last_sing(), poly_sing()]))
  let t720 = @tactics.then_tac(@tactics.pop_assum(fn(x612 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s613 = @tactics.mp_tac(x612)
    fn(x614 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s613(x614)
    }
  }), @tactics.strip_tac)
  let t721 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@rqe_list.length_1()])))
  let t722 = @list.List([@tactics.gen_tac, @rqe_tactics_ext.cases_on(@term_syntax.parse_term("LENGTH((p : List[_])) == 1")), t721, t720, t719, t718, t717, t716, @calc_rat.real_arith_tac, t715, t714, t713, t712, t711, t710, t709, t708, t707, t706, t705, t704, t703, t702, t701, t700, @rqe_tactics_ext.label_all_tac, t699, @int.arith_tac, @tactics.strip_tac, t698, t697, @tactics.beta_tac, t696, t695, t694, @calc_rat.real_arith_tac, @tactics.beta_tac, t693, t692, t691, t690, @tactics.strip_tac, @rqe_tactics_ext.label_all_tac, t689, t688, t687, t686, @tactics.strip_tac, t685, t684, t683, t682, @class.cond_cases_tac, t681, t680, t679, t678, t677, @int.arith_tac, t676])
  poly_last_gt_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], normal(p) && (∃ X : Real, ∀ x : Real, X < x → real_of_num(0) < poly(p, x)) → real_of_num(0) < LAST(p)"), t722))
}

///|
let poly_last_gt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_LAST_GT")

///|
/// `POLY_LAST_GT`
pub fn poly_last_gt() -> @kernel.Thm {
  poly_last_gt_c.get()
}

///|
/// POLY_LAST_LT
fn step_42() -> Unit raise {
  let t787 = @equal.gsym(@realax.real_of_num_add())
  let t788 = @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((x : Real) < (y : Real) && y < x)")), t787]))
  let t789 = @simp.rewrite_tac(@list.List([@rqe_num.nmax()]))
  let t790 = @tactics.then_tac(@tactics.pop_assum(fn(x784 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s785 = @tactics.mp_tac(x784)
    fn(x786 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s785(x786)
    }
  }), @tactics.ants_tac)
  let t791 = @tactics.then_tac(@tactics.every_assum(fn(x781 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s782 = @tactics.mp_tac(x781)
    fn(x783 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s782(x783)
    }
  }), @calc_rat.real_arith_tac)
  let t792 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@arith.not_le(), @equal.gsym(@analysis.real_lt())])))
  let t793 = @tactics.then_tac(@tactics.every_assum(fn(x778 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s779 = @tactics.mp_tac(x778)
    fn(x780 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s779(x780)
    }
  }), @calc_rat.real_arith_tac)
  let t794 = @simp.rewrite_tac(@list.List([@rqe_num.nmax()]))
  let t795 = @tactics.then_tac(@tactics.pop_assum(fn(x775 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s776 = @tactics.mp_tac(x775)
    fn(x777 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s776(x777)
    }
  }), @tactics.ants_tac)
  let t772 = @term_syntax.parse_term("real_of_num(1) + real_of_num(nmax((N : Num), (n : Num)))")
  let t796 = @tactics.disch_then(fn(x774 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x769 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s770 = @tactics.assume_tac(x769)
      fn(x771 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s770(x771)
      }
    })(((x773 : @kernel.Thm) => @bool.ispec(t772, x773))(x774))
  })
  let t766 = @term_syntax.parse_term("1 + nmax((N : Num), (n : Num))")
  let t797 = @tactics.disch_then(fn(x768 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x763 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s764 = @tactics.assume_tac(x763)
      fn(x765 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s764(x765)
      }
    })(((x767 : @kernel.Thm) => @bool.ispec(t766, x767))(x768))
  })
  let t798 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(X : Real)"), @analysis.real_arch_simple()))
  let t799 = @tactics.pop_assum_list(fn(x761 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let _ = x761
    @tactics.all_tac
  })
  let t800 = @tactics.pop_assum(fn(x758 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s759 = @tactics.mp_tac(x758)
    fn(x760 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s759(x760)
    }
  })
  let t801 = @tactics.use_then("Z-3", fn(x755 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s756 = @tactics.mp_tac(x755)
    fn(x757 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s756(x757)
    }
  })
  let t752 = @term_syntax.parse_term("real_of_num(0)")
  let t802 = @tactics.disch_then(fn(x754 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x749 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s750 = @tactics.mp_tac(x749)
      fn(x751 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s750(x751)
      }
    })(((x753 : @kernel.Thm) => @bool.ispec(t752, x753))(x754))
  })
  let t803 = @simp.rewrite_tac(@list.List([mono_unbounded_above()]))
  let t804 = @tactics.first_assum(fn(x746 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s747 = @tactics.match_accept_tac(x746)
    fn(x748 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s747(x748)
    }
  })
  let t805 = @tactics.first_assum(fn(x743 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s744 = @tactics.match_accept_tac(x743)
    fn(x745 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s744(x745)
    }
  })
  let t806 = @tactics.repeat_tac(@tactics.strip_tac)
  let t807 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(n : Num) => LAST((p : List[Real])) * pow(real_of_num(n), degree(p))"))
  let t808 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("real_of_num(1)"))
  let t809 = @tactics.match_mp_tac(mua_quotient_limit())
  let t810 = @rqe_tactics_ext.claim(@term_syntax.parse_term("mono_unbounded_above((n : Num) => poly((p : List[Real]), real_of_num(n)))"))
  let t811 = @tactics.use_then("Z-4", fn(x740 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s741 = @tactics.mp_tac(x740)
    fn(x742 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s741(x742)
    }
  })
  let t812 = @meson.asm_meson_tac(@list.List([normal(), @lists.length_eq_nil()]))
  let t813 = @rqe_tactics_ext.claim(@term_syntax.parse_term("!(LENGTH((p : List[_])) == 0)"))
  let t814 = @tactics.disch_then(fn(x737 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s738 = @tactics.subst1_tac(x737)
    fn(x739 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s738(x739)
    }
  })
  let t815 = @meson.asm_meson_tac(@list.List([normal()]))
  let t816 = @rqe_tactics_ext.claim(@term_syntax.parse_term("normalize((p : List[Real])) == p"))
  let t817 = @tactics.thenl(@tactics.conj_tac, @list.List([@tactics.all_tac, @tactics.first_assum(fn(x734 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s735 = @tactics.match_accept_tac(x734)
    fn(x736 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s735(x736)
    }
  })]))
  let t818 = @simp.rewrite_tac(@list.List([@poly.degree()]))
  let t819 = @tactics.match_mp_tac(pow_unb_con())
  let t820 = @rqe_tactics_ext.claim(@term_syntax.parse_term("mono_unbounded_above((n : Num) => LAST((p : List[Real])) * pow(real_of_num(n), degree(p)))"))
  let t733 = @list.List([@tactics.all_tac, @tactics.first_assum(fn(x730 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s731 = @tactics.match_accept_tac(x730)
    fn(x732 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s731(x732)
    }
  })])
  let t821 = @tactics.thenl(@tactics.pop_assum(@tactics.disj_cases_tac), t733)
  let t822 = @meson.asm_meson_tac(@list.List([normal_id()]))
  let t729 = @term_syntax.parse_term("LAST((p : List[Real]))")
  let t823 = @tactics.disj_cases_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("real_of_num(0)"), t729]), @real.real_lt_total()))
  let t824 = @tactics.repeat_tac(@tactics.strip_tac)
  let t825 = @tactics.disch_then(fn(x726 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x = x726
    let t728 = @tactics.assume_tac(x)
    @tactics.then_tac(@tactics.mp_tac(@drule.match_mp(lim_poly2())(x)), t728)
  })
  let t826 = @simp.rewrite_tac(@list.List([@basic.and_imp_thm()]))
  let t827 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(X : Real) + real_of_num(1)"))
  let t828 = @tactics.first_assum(@tactics.match_mp_tac)
  let t829 = @tactics.repeat_tac(@tactics.strip_tac)
  let t830 = @simp.asm_rewrite_tac(@list.List([@rqe_list.last_sing(), poly_sing()]))
  let t831 = @tactics.then_tac(@tactics.pop_assum(fn(x723 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s724 = @tactics.mp_tac(x723)
    fn(x725 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s724(x725)
    }
  }), @tactics.strip_tac)
  let t832 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@rqe_list.length_1()])))
  let t833 = @list.List([@tactics.gen_tac, @rqe_tactics_ext.cases_on(@term_syntax.parse_term("LENGTH((p : List[_])) == 1")), t832, t831, t830, t829, t828, t827, @calc_rat.real_arith_tac, t826, t825, t824, t823, t822, t821, t820, t819, t818, t817, t816, t815, t814, t813, t812, @rqe_tactics_ext.label_all_tac, t811, @int.arith_tac, @tactics.strip_tac, t810, t809, @tactics.beta_tac, t808, t807, t806, @calc_rat.real_arith_tac, @tactics.beta_tac, t805, t804, t803, t802, @tactics.strip_tac, @rqe_tactics_ext.label_all_tac, t801, t800, t799, t798, @tactics.strip_tac, t797, t796, t795, t794, @class.cond_cases_tac, t793, t792, t791, t790, t789, @int.arith_tac, t788])
  poly_last_lt_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], normal(p) && (∃ X : Real, ∀ x : Real, X < x → poly(p, x) < real_of_num(0)) → LAST(p) < real_of_num(0)"), t833))
}

///|
let poly_last_lt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_LAST_LT")

///|
/// `POLY_LAST_LT`
pub fn poly_last_lt() -> @kernel.Thm {
  poly_last_lt_c.get()
}

///|
/// NORMALIZE_LENGTH_MONO
fn step_43() -> Unit raise {
  let t838 = @tactics.every_assum(fn(x835 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s836 = @tactics.mp_tac(x835)
    fn(x837 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s836(x837)
    }
  })
  let t834 = @simp.rewrite_tac(@list.List([@lists.length()]))
  let t839 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@class.cond_cases_tac), t834), t838), @int.arith_tac)
  let t840 = @simp.rewrite_tac(@list.List([@lists.length(), @poly.normalize()]))
  let t841 = @list.List([@lists.list_induct_tac, @meson.meson_tac(@list.List([@poly.normalize(), @arith.le_refl()])), t840, t839])
  normalize_length_mono_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ l : List[Real], LENGTH(normalize(l)) <= LENGTH(l)"), t841))
}

///|
let normalize_length_mono_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NORMALIZE_LENGTH_MONO")

///|
/// `NORMALIZE_LENGTH_MONO`
pub fn normalize_length_mono() -> @kernel.Thm {
  normalize_length_mono_c.get()
}

///|
/// DEGREE_SING
fn step_44() -> Unit raise {
  let t845 = @simp.rewrite_tac(@list.List([@lists.length()]))
  let t846 = @tactics.disch_then(fn(x842 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s843 = @tactics.subst1_tac(x842)
    fn(x844 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s843(x844)
    }
  })
  let t847 = @meson.asm_meson_tac(@list.List([normalize_sing()]))
  let t848 = @rqe_tactics_ext.claim(@term_syntax.parse_term("normalize([(x : Real)]) == [x]"))
  let t849 = @simp.asm_rewrite_tac(@list.List([@poly.normalize(), @lists.length()]))
  let t850 = @rqe_tactics_ext.cases_on(@term_syntax.parse_term("(x : Real) == real_of_num(0)"))
  let t851 = @list.List([@simp.rewrite_tac(@list.List([@poly.degree()])), @tactics.strip_tac, t850, t849, @int.arith_tac, t848, t847, t846, t845, @int.arith_tac])
  degree_sing_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ x : Real, degree([x]) == 0"), t851))
}

///|
let degree_sing_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DEGREE_SING")

///|
/// `DEGREE_SING`
pub fn degree_sing() -> @kernel.Thm {
  degree_sing_c.get()
}

///|
/// DEGREE_CONS
fn step_45() -> Unit raise {
  let t855 = @tactics.then_tac(@tactics.pop_assum(fn(x852 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s853 = @tactics.mp_tac(x852)
    fn(x854 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s853(x854)
    }
  }), @int.arith_tac)
  let t856 = @simp.asm_rewrite_tac(@list.List([@lists.length()]))
  let t857 = @meson.asm_meson_tac(@list.List([@rqe_list.length_0()]))
  let t858 = @rqe_tactics_ext.claim(@term_syntax.parse_term("!(LENGTH((t : List[_])) == 0)"))
  let t859 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([normal()])))
  let t860 = @simp.asm_rewrite_tac(@list.List([]))
  let t861 = @simp.rewrite_tac(@list.List([normal(), @poly.degree()]))
  let t862 = @meson.asm_meson_tac(@list.List([normal_cons()]))
  let t863 = @rqe_tactics_ext.claim(@term_syntax.parse_term("normal(CONS((h : Real), (t : List[Real])))"))
  let t864 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t863, t862, t861, @tactics.strip_tac, t860, t859, t858, t857, @tactics.strip_tac, t856, t855])
  degree_cons_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ h : Real, ∀ t : List[Real], normal(t) → degree(CONS(h, t)) == 1 + degree(t)"), t864))
}

///|
let degree_cons_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DEGREE_CONS")

///|
/// `DEGREE_CONS`
pub fn degree_cons() -> @kernel.Thm {
  degree_cons_c.get()
}

///|
/// PDA_LENGTH
fn step_46() -> Unit raise {
  let t865 = @meson.asm_meson_tac(@list.List([]))
  let t866 = @simp.asm_rewrite_tac(@list.List([@lists.length(), @poly.poly_diff_aux()]))
  let t867 = @rqe_tactics_ext.cases_on(@term_syntax.parse_term("(t : List[_]) == NIL"))
  let t868 = @simp.rewrite_tac(@list.List([@lists.length(), @poly.poly_diff_aux()]))
  let t869 = @tactics.then_tac(@tactics.gen_tac, @tactics.disch_then(@rqe_tactics_ext.ignore_))
  let t870 = @list.List([@lists.list_induct_tac, @simp.rewrite_tac(@list.List([])), t869, t868, t867, t866, t865])
  pda_length_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], ∀ n : Num, !(p == NIL) → LENGTH(poly_diff_aux(n, p)) == LENGTH(p)"), t870))
}

///|
let pda_length_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PDA_LENGTH")

///|
/// `PDA_LENGTH`
pub fn pda_length() -> @kernel.Thm {
  pda_length_c.get()
}

///|
/// POLY_DIFF_LENGTH
fn step_47() -> Unit raise {
  let t874 = @tactics.first_assum(fn(x871 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s872 = @tactics.match_accept_tac(x871)
    fn(x873 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s872(x873)
    }
  })
  let t875 = @tactics.match_mp_tac(pda_length())
  let t876 = @simp.rewrite_tac(@list.List([@poly.poly_diff(), @lists.tl(), @lists.length(), @arith.pre(), @lists.not_cons_nil()]))
  let t877 = @simp.rewrite_tac(@list.List([@poly.poly_diff(), @lists.not_cons_nil(), @lists.tl(), @arith.pre(), @poly.poly_diff_aux(), @lists.length()]))
  let t878 = @simp.asm_rewrite_tac(@list.List([@lists.length(), @arith.pre()]))
  let t879 = @rqe_tactics_ext.cases_on(@term_syntax.parse_term("(t : List[_]) == NIL"))
  let t880 = @list.List([@lists.list_induct_tac, @simp.rewrite_tac(@list.List([@poly.poly_diff(), @lists.length(), @arith.pre()])), t879, t878, t877, t876, t875, t874])
  poly_diff_length_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], LENGTH(poly_diff(p)) == PRE(LENGTH(p))"), t880))
}

///|
let poly_diff_length_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_DIFF_LENGTH")

///|
/// `POLY_DIFF_LENGTH`
pub fn poly_diff_length() -> @kernel.Thm {
  poly_diff_length_c.get()
}

///|
/// POLY_DIFF_SING
fn step_48() -> Unit raise {
  let t902 = @simp.rewrite_tac(@list.List([@poly.poly_diff(), @lists.not_cons_nil(), @lists.tl(), @poly.poly_diff_aux(), @realax.real_mul_lid()]))
  let t903 = @simp.asm_rewrite_tac(@list.List([]))
  let t904 = @tactics.repeat_tac(@tactics.strip_tac)
  let t905 = @meson.asm_meson_tac(@list.List([@arith.lt_refl()]))
  let t906 = @tactics.then_tac(@tactics.pop_assum(fn(x899 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s900 = @tactics.mp_tac(x899)
    fn(x901 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s900(x901)
    }
  }), @int.arith_tac)
  let t907 = @rqe_tactics_ext.claim(@term_syntax.parse_term("LENGTH((p : List[_])) == 2"))
  let t908 = @meson.asm_meson_tac(@list.List([poly_diff_length(), @int.arith_rule(@term_syntax.parse_term("SUC(0) == 1"))]))
  let t909 = @rqe_tactics_ext.claim(@term_syntax.parse_term("PRE(LENGTH((p : List[_]))) == 1"))
  let t910 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@lists.length()])))
  let t896 = @term_syntax.parse_term("(LENGTH : (List[Real]) -> Num)")
  let t911 = @tactics.pop_assum(fn(x898 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x893 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s894 = @tactics.assume_tac(x893)
      fn(x895 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s894(x895)
      }
    })(((x897 : @kernel.Thm) => @equal.ap_term(t896, x897))(x898))
  })
  let t912 = @meson.asm_meson_tac(@list.List([@lists.cons_11()]))
  let t913 = @simp.asm_rewrite_tac(@list.List([@poly.poly_diff(), @lists.not_cons_nil(), @lists.tl(), @poly.poly_diff_aux(), @realax.real_mul_lid()]))
  let t914 = @tactics.then_tac(@tactics.pop_assum(fn(x890 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s891 = @tactics.mp_tac(x890)
    fn(x892 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s891(x892)
    }
  }), @tactics.strip_tac)
  let t915 = @tactics.rule_assum_tac((x889 : @kernel.Thm) => @rqe_tactics_ext.match_eq_mp(@rqe_list.length_pair(), x889))
  let t916 = @tactics.pop_assum(@tactics.disj_cases_tac)
  let t917 = @meson.asm_meson_tac(@list_rewrites.list_rewrites().val)
  let t918 = @simp.rewrite_tac(@list.List([@poly.poly_diff(), @lists.not_cons_nil(), @lists.tl(), @poly.poly_diff_aux()]))
  let t888 = @tactics.pop_assum(fn(x885 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s886 = @tactics.subst1_tac(x885)
    fn(x887 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s886(x887)
    }
  })
  let t919 = @tactics.then_tac(@tactics.then_tac(@tactics.pop_assum(fn(x882 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s883 = @tactics.mp_tac(x882)
    fn(x884 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s883(x884)
    }
  }), @tactics.strip_tac), t888)
  let t920 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@rqe_list.length_1()])))
  let t921 = @tactics.pop_assum(@tactics.disj_cases_tac)
  let t922 = @meson.asm_meson_tac(@list.List([@poly.poly_diff(), @rqe_list.length_0(), @lists.not_cons_nil()]))
  let t881 = @int.arith_rule(@term_syntax.parse_term("∀ n : Num, n == 0 || n == 1 || n == 2 || 2 < n"))
  let t923 = @tactics.disj_cases_tac(@bool.ispec(@term_syntax.parse_term("LENGTH((p : List[Real]))"), t881))
  let t924 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t923, t922, t921, t920, t919, t918, t917, t916, t915, t914, t913, t912, @tactics.eq_tac, @tactics.strip_tac, t911, t910, t909, t908, @tactics.strip_tac, t907, t906, t905, t904, t903, t902])
  poly_diff_sing_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], ∀ h : Real, (poly_diff(p) == [h]) == (∃ x : Real, p == [x, h])"), t924))
}

///|
let poly_diff_sing_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_DIFF_SING")

///|
/// `POLY_DIFF_SING`
pub fn poly_diff_sing() -> @kernel.Thm {
  poly_diff_sing_c.get()
}

///|
/// lem
fn step_49() -> Unit raise {
  let t933 = @meson.asm_meson_tac(@list.List([@rqe_list.length_0()]))
  let t934 = @rqe_tactics_ext.claim(@term_syntax.parse_term("!(LENGTH((t : List[_])) == 0)"))
  let t935 = @rqe_tactics_ext.match_eq_mp_tac(@equal.gsym(@real.real_eq_mul_lcancel()))
  let t936 = @simp.rewrite_tac(@list.List([@arith.pre()]))
  let t937 = @meson.asm_meson_tac(@list.List([pda_length(), @lists.length(), @rqe_list.length_0()]))
  let t938 = @simp.rewrite_tac(@list.List([@arith.pre()]))
  let t939 = @simp.asm_rewrite_tac(@list.List([]))
  let t940 = @simp.asm_rewrite_tac(@list.List([]))
  let t941 = @tactics.pop_assum(fn(x928 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x = x928
    let t932 = @tactics.assume_tac(x)
    @tactics.then_tac(@tactics.first_assum(fn(x930 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let y = x930
      @tactics.mp_tac(@drule.match_mp(y)(x))
    }), t932)
  })
  let t942 = @simp.rewrite_tac(@list.List([@arith.pre()]))
  let t943 = @tactics.disch_then(fn(x925 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s926 = @tactics.subst1_tac(x925)
    fn(x927 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s926(x927)
    }
  })
  let t944 = @rqe_tactics_ext.claim(@term_syntax.parse_term("SUC(0) - 1 + (n : Num) == n"))
  let t945 = @simp.asm_rewrite_tac(@list.List([@poly.poly_diff_aux(), @lists.last(), @lists.length(), @equal.gsym(@realax.real_of_num_add())]))
  let t946 = @rqe_tactics_ext.cases_on(@term_syntax.parse_term("(t : List[_]) == NIL"))
  let t947 = @simp.rewrite_tac(@list.List([@lists.length(), @poly.poly_diff_aux()]))
  let t948 = @tactics.pop_assum(@rqe_tactics_ext.ignore_)
  let t949 = @tactics.repeat_tac(@tactics.strip_tac)
  let t950 = @list.List([@lists.list_induct_tac, @simp.rewrite_tac(@list.List([])), t949, t948, t947, t946, t945, t944, @int.arith_tac, t943, t942, @calc_rat.real_arith_tac, t941, @tactics.strip_tac, t940, @list_rewrites.list_simp_tac, t939, @class.cond_cases_tac, t938, t937, t936, t935, @tactics.disj2_tac, @tactics.ap_term_tac, t934, t933, @int.arith_tac])
  lem_v1_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], ∀ n : Num, !(p == NIL) → LAST(poly_diff_aux(n, p)) == LAST(p) * real_of_num(PRE(LENGTH(p)) + n)"), t950))
}

///|
let lem_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("lem")

///|
/// `lem`
pub fn lem_v1() -> @kernel.Thm {
  lem_v1_c.get()
}

///|
/// NONCONSTANT_LENGTH
fn step_50() -> Unit raise {
  let t951 = @meson.asm_meson_tac(@list.List([@rqe_list.length_0(), @rqe_list.length_1(), @int.arith_rule(@term_syntax.parse_term("(x : Num) == 0 || x == 1 || 1 < x"))]))
  let t952 = @list.List([@simp.rewrite_tac(@list.List([nonconstant(), normal()])), t951])
  nonconstant_length_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], nonconstant(p) → 1 < LENGTH(p)"), t952))
}

///|
let nonconstant_length_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NONCONSTANT_LENGTH")

///|
/// `NONCONSTANT_LENGTH`
pub fn nonconstant_length() -> @kernel.Thm {
  nonconstant_length_c.get()
}

///|
/// NONCONSTANT_DIFF_NIL
fn step_51() -> Unit raise {
  let t956 = @simp.asm_rewrite_tac(@list.List([@lists.length()]))
  let t957 = @tactics.then_tac(@tactics.pop_assum(fn(x953 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s954 = @tactics.mp_tac(x953)
    fn(x955 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s954(x955)
    }
  }), @int.arith_tac)
  let t958 = @simp.rewrite_tac(@list.List([poly_diff_length()]))
  let t959 = @rqe_tactics_ext.claim(@term_syntax.parse_term("0 < LENGTH(poly_diff((p : List[Real])))"))
  let t960 = @meson.asm_meson_tac(@list.List([nonconstant_length()]))
  let t961 = @rqe_tactics_ext.claim(@term_syntax.parse_term("1 < LENGTH((p : List[_]))"))
  let t962 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t961, t960, @tactics.strip_tac, t959, t958, t957, t956, @int.arith_tac])
  nonconstant_diff_nil_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], nonconstant(p) → !(poly_diff(p) == NIL)"), t962))
}

///|
let nonconstant_diff_nil_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NONCONSTANT_DIFF_NIL")

///|
/// `NONCONSTANT_DIFF_NIL`
pub fn nonconstant_diff_nil() -> @kernel.Thm {
  nonconstant_diff_nil_c.get()
}

///|
/// NONCONSTANT_DEGREE
fn step_52() -> Unit raise {
  let t966 = @meson.asm_meson_tac(@list.List([nonconstant_length()]))
  let t967 = @rqe_tactics_ext.claim(@term_syntax.parse_term("1 < LENGTH((p : List[_]))"))
  let t968 = @simp.asm_rewrite_tac(@list.List([]))
  let t969 = @meson.asm_meson_tac(@list.List([normal()]))
  let t970 = @rqe_tactics_ext.claim(@term_syntax.parse_term("normalize((p : List[Real])) == p"))
  let t971 = @tactics.repeat_tac(@tactics.strip_tac)
  let t972 = @simp.rewrite_tac(@list.List([nonconstant(), @poly.degree()]))
  let t973 = @list.List([@tactics.gen_tac, @tactics.disch_then(fn(x963 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x = x963
    let t965 = @tactics.mp_tac(x)
    @tactics.then_tac(@tactics.assume_tac(x), t965)
  }), t972, t971, t970, t969, @tactics.strip_tac, t968, t967, t966, @int.arith_tac])
  nonconstant_degree_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], nonconstant(p) → 0 < degree(p)"), t973))
}

///|
let nonconstant_degree_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NONCONSTANT_DEGREE")

///|
/// `NONCONSTANT_DEGREE`
pub fn nonconstant_degree() -> @kernel.Thm {
  nonconstant_degree_c.get()
}

///|
/// POLY_DIFF_LAST_LEM
fn step_53() -> Unit raise {
  let t989 = @meson.asm_meson_tac(@list.List([@rqe_list.length_1()]))
  let t990 = @rqe_tactics_ext.claim(@term_syntax.parse_term("!(LENGTH((p : List[_])) == 1)"))
  let t991 = @meson.asm_meson_tac(@list.List([@rqe_list.length_0()]))
  let t992 = @rqe_tactics_ext.claim(@term_syntax.parse_term("!(LENGTH((p : List[_])) == 0)"))
  let t993 = @simp.asm_simp_tac(@list.List([@rqe_list.length_tl()]))
  let t994 = @rqe_tactics_ext.match_eq_mp_tac(@equal.gsym(@real.real_eq_mul_lcancel()))
  let t995 = @tactics.disch_then(fn(x986 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s987 = @tactics.subst1_tac(x986)
    fn(x988 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s987(x988)
    }
  })
  let t996 = @meson.asm_meson_tac(@list.List([normal()]))
  let t997 = @rqe_tactics_ext.claim(@term_syntax.parse_term("normalize((p : List[Real])) == p"))
  let t998 = @simp.rewrite_tac(@list.List([@poly.degree()]))
  let t999 = @tactics.disch_then(fn(x983 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s984 = @tactics.subst1_tac(x983)
    fn(x985 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s984(x985)
    }
  })
  let t1000 = @meson.asm_meson_tac(@list.List([@rqe_list.last_tl()]))
  let t1001 = @rqe_tactics_ext.claim(@term_syntax.parse_term("LAST(TL((p : List[_]))) == LAST(p)"))
  let t1002 = @simp.asm_rewrite_tac(@list.List([]))
  let t980 = @term_syntax.parse_term("1")
  let t1003 = @tactics.disch_then(fn(x982 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x977 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s978 = @tactics.assume_tac(x977)
      fn(x979 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s978(x979)
      }
    })(((x981 : @kernel.Thm) => @bool.ispec(t980, x981))(x982))
  })
  let t1004 = @tactics.disch_then(fn(x974 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x = x974
    let t976 = @tactics.assume_tac(x)
    @tactics.then_tac(@tactics.mp_tac(@drule.match_mp(lem_v1())(x)), t976)
  })
  let t1005 = @meson.asm_meson_tac(@list.List([@lists.tl(), @lists.not_cons_nil(), @lists.list_cases(), @rqe_list.tl_nil()]))
  let t1006 = @rqe_tactics_ext.claim(@term_syntax.parse_term("!(TL((p : List[_])) == NIL)"))
  let t1007 = @meson.asm_meson_tac(@list.List([normal()]))
  let t1008 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1009 = @list.List([@simp.rewrite_tac(@list.List([nonconstant(), @poly.poly_diff()])), t1008, @class.cond_cases_tac, t1007, t1006, t1005, t1004, t1003, t1002, t1001, t1000, t999, t998, t997, t996, t995, t994, @tactics.disj2_tac, @tactics.ap_term_tac, t993, t992, t991, t990, t989, @int.arith_tac])
  poly_diff_last_lem_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], nonconstant(p) → LAST(poly_diff(p)) == LAST(p) * real_of_num(degree(p))"), t1009))
}

///|
let poly_diff_last_lem_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_DIFF_LAST_LEM")

///|
/// `POLY_DIFF_LAST_LEM`
pub fn poly_diff_last_lem() -> @kernel.Thm {
  poly_diff_last_lem_c.get()
}

///|
/// NONCONSTANT_DIFF_0
fn step_54() -> Unit raise {
  let t1025 = @simp.asm_rewrite_tac(@list.List([]))
  let t1026 = @meson.asm_meson_tac(@list.List([@realax.real_of_num_eq()]))
  let t1027 = @rqe_tactics_ext.claim(@term_syntax.parse_term("degree((p : List[Real])) == 0"))
  let t1022 = @term_syntax.parse_term("(t : List[Real])")
  let t1023 = @drule.match_mp(@bool.ispecl(@list.List([@term_syntax.parse_term("(h : Real)"), t1022]), degree_cons()))
  let t1028 = @tactics.first_assum(fn(x1024 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1019 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1020 = @tactics.mp_tac(x1019)
      fn(x1021 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1020(x1021)
      }
    })(t1023(x1024))
  })
  let t1029 = @meson.asm_meson_tac(@list.List([normal_tail()]))
  let t1030 = @rqe_tactics_ext.claim(@term_syntax.parse_term("normal((t : List[Real]))"))
  let t1031 = @meson.asm_meson_tac(@list.List([@lists.list_cases()]))
  let t1032 = @rqe_tactics_ext.claim(@term_syntax.parse_term("∃ h : _, ∃ t : List[_], (p : List[_]) == CONS(h, t)"))
  let t1033 = @meson.asm_meson_tac(@list.List([]))
  let t1034 = @meson.asm_meson_tac(@list.List([@realarith.real_entire()]))
  let t1035 = @rqe_tactics_ext.claim(@term_syntax.parse_term("LAST((p : List[Real])) == real_of_num(0) || real_of_num(degree(p)) == real_of_num(0)"))
  let t1036 = @simp.rewrite_tac(@list.List([@lists.last()]))
  let t1037 = @simp.asm_simp_tac(@list.List([@equal.gsym(poly_diff_last_lem())]))
  let t1038 = @rqe_tactics_ext.claim(@term_syntax.parse_term("LAST((p : List[Real])) * real_of_num(degree(p)) == real_of_num(0)"))
  let t1039 = @tactics.first_assum(fn(x1016 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1017 = @tactics.match_accept_tac(x1016)
    fn(x1018 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1017(x1018)
    }
  })
  let t1040 = @tactics.match_mp_tac(normal_last_nonzero())
  let t1041 = @rqe_tactics_ext.claim(@term_syntax.parse_term("!(LAST((p : List[Real])) == real_of_num(0))"))
  let t1042 = @tactics.disch_then(fn(x1013 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x_1 = x1013
    let t1015 = @tactics.assume_tac(x_1)
    @tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([x_1]))), t1015)
  })
  let t1043 = @meson.asm_meson_tac(@list.List([normal()]))
  let t1044 = @rqe_tactics_ext.claim(@term_syntax.parse_term("!((p : List[_]) == NIL)"))
  let t1045 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1046 = @simp.rewrite_tac(@list.List([nonconstant()]))
  let t1047 = @list.List([@tactics.strip_tac, @tactics.disch_then(fn(x1010 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x = x1010
    let t1012 = @tactics.assume_tac(x)
    @tactics.then_tac(@tactics.mp_tac(x), t1012)
  }), t1046, t1045, t1044, t1043, t1042, t1041, t1040, t1039, @tactics.strip_tac, t1038, t1037, t1036, @tactics.strip_tac, t1035, t1034, @tactics.strip_tac, t1033, t1032, t1031, @tactics.strip_tac, t1030, t1029, @tactics.strip_tac, t1028, @tactics.strip_tac, t1027, t1026, t1025, @int.arith_tac])
  nonconstant_diff_0_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], nonconstant(p) → !(poly_diff(p) == [real_of_num(0)])"), t1047))
}

///|
let nonconstant_diff_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NONCONSTANT_DIFF_0")

///|
/// `NONCONSTANT_DIFF_0`
pub fn nonconstant_diff_0() -> @kernel.Thm {
  nonconstant_diff_0_c.get()
}

///|
/// POLY_DIFF_LAST_LT
fn step_55() -> Unit raise {
  let t1051 = @simp.asm_rewrite_tac(@list.List([]))
  let t1052 = @rqe_tactics_ext.match_eq_mp_tac(@equal.gsym(@rqe_real.real_mul_lt()))
  let t1053 = @tactics.first_assum(fn(x1048 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1049 = @tactics.match_accept_tac(x1048)
    fn(x1050 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1049(x1050)
    }
  })
  let t1054 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < real_of_num(degree((p : List[Real])))"))
  let t1055 = @meson.asm_meson_tac(@list.List([nonconstant_degree()]))
  let t1056 = @rqe_tactics_ext.claim(@term_syntax.parse_term("0 < degree((p : List[Real]))"))
  let t1057 = @meson.asm_meson_tac((@list.List([@rqe_real.real_mul_lt()])).concat(@rewrites.real_rewrites().val))
  let t1058 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) <= real_of_num(degree((p : List[Real])))"))
  let t1059 = @simp.asm_simp_tac(@list.List([poly_diff_last_lem()]))
  let t1060 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t1059, t1058, @calc_rat.real_arith_tac, @tactics.strip_tac, @tactics.eq_tac, t1057, @tactics.strip_tac, t1056, t1055, @tactics.strip_tac, t1054, @rewrites.real_simp_tac, t1053, @tactics.strip_tac, t1052, t1051])
  poly_diff_last_lt_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], nonconstant(p) → (LAST(poly_diff(p)) < real_of_num(0)) == (LAST(p) < real_of_num(0))"), t1060))
}

///|
let poly_diff_last_lt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_DIFF_LAST_LT")

///|
/// `POLY_DIFF_LAST_LT`
pub fn poly_diff_last_lt() -> @kernel.Thm {
  poly_diff_last_lt_c.get()
}

///|
/// POLY_DIFF_LAST_GT
fn step_56() -> Unit raise {
  let t1067 = @tactics.then_tac(@tactics.every_assum(fn(x1064 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1065 = @tactics.mp_tac(x1064)
    fn(x1066 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1065(x1066)
    }
  }), @calc_rat.real_arith_tac)
  let t1068 = @tactics.match_mp_tac(@real.real_lt_mul2())
  let t1069 = @simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("real_of_num(0) == real_of_num(0) * real_of_num(0)"))]))
  let t1070 = @tactics.then_tac(@tactics.every_assum(fn(x1061 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1062 = @tactics.mp_tac(x1061)
    fn(x1063 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1062(x1063)
    }
  }), @calc_rat.real_arith_tac)
  let t1071 = @simp.rewrite_tac(@list.List([@rqe_real.real_mul_gt()]))
  let t1072 = @meson.asm_meson_tac(@list.List([nonconstant_degree(), @real.real_of_num_lt()]))
  let t1073 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < real_of_num(degree((p : List[Real])))"))
  let t1074 = @simp.asm_simp_tac(@list.List([poly_diff_last_lem()]))
  let t1075 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t1074, t1073, t1072, @tactics.strip_tac, @tactics.eq_tac, t1071, @tactics.strip_tac, t1070, @tactics.strip_tac, t1069, t1068, t1067])
  poly_diff_last_gt_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], nonconstant(p) → (real_of_num(0) < LAST(poly_diff(p))) == (real_of_num(0) < LAST(p))"), t1075))
}

///|
let poly_diff_last_gt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_DIFF_LAST_GT")

///|
/// `POLY_DIFF_LAST_GT`
pub fn poly_diff_last_gt() -> @kernel.Thm {
  poly_diff_last_gt_c.get()
}

///|
/// NONCONSTANT_DIFF_NORMAL
fn step_57() -> Unit raise {
  let t1085 = @meson.asm_meson_tac(@list.List([normal_id()]))
  let t1086 = @simp.asm_rewrite_tac(@list.List([]))
  let t1087 = @meson.asm_meson_tac(@list.List([poly_diff_last_gt()]))
  let t1088 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < LAST(poly_diff((p : List[Real])))"))
  let t1089 = @tactics.then_tac(@tactics.pop_assum(fn(x1082 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1083 = @tactics.mp_tac(x1082)
    fn(x1084 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1083(x1084)
    }
  }), @tactics.strip_tac)
  let t1090 = @rqe_tactics_ext.rewrite_assums(@list.List([@analysis.real_le_lt()]))
  let t1091 = @rqe_tactics_ext.rewrite_assums(@rewrites.real_rewrites().val)
  let t1092 = @simp.asm_rewrite_tac(@list.List([]))
  let t1093 = @meson.asm_meson_tac(@list.List([poly_diff_last_lt()]))
  let t1094 = @rqe_tactics_ext.claim(@term_syntax.parse_term("LAST(poly_diff((p : List[Real]))) < real_of_num(0)"))
  let t1095 = @rqe_tactics_ext.cases_on(@term_syntax.parse_term("LAST((p : List[Real])) < real_of_num(0)"))
  let t1096 = @tactics.then_tac(@tactics.pop_assum(fn(x1079 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1080 = @tactics.mp_tac(x1079)
    fn(x1081 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1080(x1081)
    }
  }), @int.arith_tac)
  let t1097 = @meson.asm_meson_tac(@list.List([poly_diff_length()]))
  let t1098 = @rqe_tactics_ext.claim(@term_syntax.parse_term("LENGTH(poly_diff((p : List[Real]))) == PRE(LENGTH(p))"))
  let t1099 = @meson.asm_meson_tac(@list.List([nonconstant_length()]))
  let t1100 = @rqe_tactics_ext.claim(@term_syntax.parse_term("1 < LENGTH((p : List[_]))"))
  let t1101 = @tactics.match_mp_tac(normal_last_length())
  let t1102 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1103 = @simp.rewrite_tac(@list.List([nonconstant()]))
  let t1104 = @list.List([@tactics.gen_tac, @tactics.disch_then(fn(x1076 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x = x1076
    let t1078 = @tactics.mp_tac(x)
    @tactics.then_tac(@tactics.assume_tac(x), t1078)
  }), t1103, t1102, t1101, @tactics.strip_tac, t1100, t1099, @tactics.strip_tac, t1098, t1097, t1096, @tactics.strip_tac, t1095, t1094, t1093, t1092, @calc_rat.real_arith_tac, t1091, t1090, t1089, t1088, t1087, t1086, @calc_rat.real_arith_tac, t1085])
  nonconstant_diff_normal_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], nonconstant(p) → normal(poly_diff(p))"), t1104))
}

///|
let nonconstant_diff_normal_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NONCONSTANT_DIFF_NORMAL")

///|
/// `NONCONSTANT_DIFF_NORMAL`
pub fn nonconstant_diff_normal() -> @kernel.Thm {
  nonconstant_diff_normal_c.get()
}

///|
/// PDIFF_POS_LAST
fn step_58() -> Unit raise {
  let t1105 = @simp.asm_simp_tac(@list.List([@equal.gsym(poly_diff_last_gt())]))
  let t1106 = @meson.asm_meson_tac(@list.List([]))
  let t1107 = @simp.asm_simp_tac(@list.List([nonconstant_diff_normal()]))
  let t1108 = @tactics.match_mp_tac(poly_last_gt())
  let t1109 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < LAST(poly_diff((p : List[Real])))"))
  let t1110 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t1109, t1108, t1107, t1106, @tactics.strip_tac, t1105])
  pdiff_pos_last_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], nonconstant(p) && (∃ X : Real, ∀ x : Real, X < x → real_of_num(0) < poly(poly_diff(p), x)) → real_of_num(0) < LAST(p)"), t1110))
}

///|
let pdiff_pos_last_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PDIFF_POS_LAST")

///|
/// `PDIFF_POS_LAST`
pub fn pdiff_pos_last() -> @kernel.Thm {
  pdiff_pos_last_c.get()
}

///|
/// LAST_UNB
fn step_59() -> Unit raise {
  let t1111 = @meson.asm_meson_tac(@list.List([nonconstant_degree()]))
  let t1112 = @simp.asm_rewrite_tac(@list.List([]))
  let t1113 = @tactics.match_mp_tac(pow_unb_con())
  let t1114 = @meson.asm_meson_tac(@list.List([nonconstant()]))
  let t1115 = @tactics.match_mp_tac(lim_poly2())
  let t1116 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(n : Num) => LAST((p : List[Real])) * pow(real_of_num(n), degree(p))"))
  let t1117 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("real_of_num(1)"))
  let t1118 = @tactics.match_mp_tac(mua_quotient_limit())
  let t1119 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t1118, t1117, t1116, @tactics.beta_tac, @tactics.strip_tac, @calc_rat.real_arith_tac, @tactics.strip_tac, t1115, t1114, t1113, t1112, t1111])
  last_unb_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], nonconstant(p) && real_of_num(0) < LAST(p) → mono_unbounded_above((n : Num) => poly(p, real_of_num(n)))"), t1119))
}

///|
let last_unb_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LAST_UNB")

///|
/// `LAST_UNB`
pub fn last_unb() -> @kernel.Thm {
  last_unb_c.get()
}

///|
/// POLY_DIFF_UP_RIGHT
fn step_60() -> Unit raise {
  let t1139 = @tactics.first_assum(fn(x1136 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1137 = @tactics.match_accept_tac(x1136)
    fn(x1138 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1137(x1138)
    }
  })
  let t1135 = @tactics.try_tac(@calc_rat.real_arith_tac)
  let t1134 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1140 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.real_lt_mul2()), t1134), t1135), t1139)
  let t1141 = @simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("real_of_num(0) == real_of_num(0) * real_of_num(0)"))]))
  let t1142 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < ((y : Real) - real_of_num((K : Num))) * poly(poly_diff((p : List[Real])), (x : Real))"))
  let t1143 = @meson.asm_meson_tac(@list.List([@real.real_max_max(), @realarith.real_let_trans(), @realarith.real_lt_trans()]))
  let t1144 = @tactics.first_assum(@tactics.match_mp_tac)
  let t1145 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < poly(poly_diff((p : List[Real])), (x : Real))"))
  let t1146 = @tactics.use_then("Z-7", fn(x1131 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1132 = @tactics.mp_tac(x1131)
    fn(x1133 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1132(x1133)
    }
  })
  let t1147 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < (y : Real) - real_of_num((K : Num))"))
  let t1148 = @meson.asm_meson_tac(@list.List([@real.real_of_num_lt()]))
  let t1149 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(N : Num) < (K : Num)"))
  let t1150 = @meson.asm_meson_tac(@list.List([@real.real_max_max(), @realarith.real_let_trans()]))
  let t1151 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num((N : Num)) < real_of_num((K : Num))"))
  let t1152 = @tactics.first_assum(@tactics.match_mp_tac)
  let t1153 = @simp.asm_rewrite_tac(@list.List([]))
  let t1154 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) <= real_of_num(0) && real_of_num(0) < (y : Real) → x - y <= real_of_num(0)")))
  let t1155 = @rqe_tactics_ext.claim(@term_syntax.parse_term("poly((p : List[Real]), (y : Real)) - poly(p, real_of_num((K : Num))) <= real_of_num(0)"))
  let t1156 = @tactics.first_assum(fn(x1128 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1129 = @tactics.match_accept_tac(x1128)
    fn(x1130 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1129(x1130)
    }
  })
  let t1126 = @term_syntax.parse_term("(y : Real)")
  let t1127 = @term_syntax.parse_term("real_of_num((K : Num))")
  let t1157 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : List[Real])"), t1127, t1126]), @poly.poly_mvt()))
  let t1158 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1159 = @meson.asm_meson_tac((@list.List([@real.real_max_max()])).concat(@rewrites.real_rewrites().val))
  let t1160 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num((N : Num)) < (y : Real) && (X : Real) < y"))
  let t1161 = @rqe_tactics_ext.rewrite_assums(@list.List([@analysis.real_not_lt()]))
  let t1162 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1163 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("real_of_num((K : Num))"))
  let t1164 = @meson.asm_meson_tac(@list.List([@rqe_real.real_arch_simple_lt()]))
  let t1165 = @rqe_tactics_ext.claim(@term_syntax.parse_term("∃ K : Num, max((X : Real), real_of_num((N : Num))) < real_of_num(K)"))
  let t1123 = @term_syntax.parse_term("real_of_num(0)")
  let t1166 = @tactics.disch_then(fn(x1125 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1120 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1121 = @tactics.mp_tac(x1120)
      fn(x1122 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1121(x1122)
      }
    })(((x1124 : @kernel.Thm) => @bool.ispec(t1123, x1124))(x1125))
  })
  let t1167 = @simp.rewrite_tac(@list.List([mono_unbounded_above()]))
  let t1168 = @meson.asm_meson_tac(@list.List([pdiff_pos_last()]))
  let t1169 = @tactics.match_mp_tac(last_unb())
  let t1170 = @rqe_tactics_ext.claim(@term_syntax.parse_term("mono_unbounded_above((n : Num) => poly((p : List[Real]), real_of_num(n)))"))
  let t1171 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t1170, t1169, t1168, t1167, t1166, @tactics.strip_tac, t1165, t1164, @tactics.strip_tac, t1163, t1162, @rqe_tactics_ext.ccontr_tac, t1161, t1160, t1159, t1158, t1157, @tactics.ants_tac, t1156, @tactics.strip_tac, t1155, t1154, t1153, t1152, t1151, t1150, @tactics.strip_tac, t1149, t1148, @int.arith_tac, @tactics.strip_tac, t1147, @rqe_tactics_ext.label_all_tac, t1146, @calc_rat.real_arith_tac, @tactics.strip_tac, t1145, t1144, t1143, @tactics.strip_tac, t1142, t1141, t1140, @tactics.strip_tac, @rewrites.real_solve_tac])
  poly_diff_up_right_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("nonconstant((p : List[Real])) && (∃ X : Real, ∀ x : Real, X < x → real_of_num(0) < poly(poly_diff(p), x)) → (∃ Y : Real, ∀ y : Real, Y < y → real_of_num(0) < poly(p, y))"), t1171))
}

///|
let poly_diff_up_right_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_DIFF_UP_RIGHT")

///|
/// `POLY_DIFF_UP_RIGHT`
pub fn poly_diff_up_right() -> @kernel.Thm {
  poly_diff_up_right_c.get()
}

///|
/// PDIFF_NEG_LAST
fn step_61() -> Unit raise {
  let t1172 = @simp.asm_simp_tac(@list.List([@equal.gsym(poly_diff_last_lt())]))
  let t1173 = @meson.asm_meson_tac(@list.List([]))
  let t1174 = @simp.asm_simp_tac(@list.List([nonconstant_diff_normal()]))
  let t1175 = @tactics.match_mp_tac(poly_last_lt())
  let t1176 = @rqe_tactics_ext.claim(@term_syntax.parse_term("LAST(poly_diff((p : List[Real]))) < real_of_num(0)"))
  let t1177 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t1176, t1175, t1174, t1173, @tactics.strip_tac, t1172])
  pdiff_neg_last_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], nonconstant(p) && (∃ X : Real, ∀ x : Real, X < x → poly(poly_diff(p), x) < real_of_num(0)) → LAST(p) < real_of_num(0)"), t1177))
}

///|
let pdiff_neg_last_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PDIFF_NEG_LAST")

///|
/// `PDIFF_NEG_LAST`
pub fn pdiff_neg_last() -> @kernel.Thm {
  pdiff_neg_last_c.get()
}

///|
/// LAST_UNB_NEG
fn step_62() -> Unit raise {
  let t1178 = @meson.asm_meson_tac(@list.List([nonconstant_degree()]))
  let t1179 = @simp.asm_rewrite_tac(@list.List([]))
  let t1180 = @tactics.match_mp_tac(pow_unbb_con())
  let t1181 = @meson.asm_meson_tac(@list.List([nonconstant()]))
  let t1182 = @tactics.match_mp_tac(lim_poly2())
  let t1183 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(n : Num) => LAST((p : List[Real])) * pow(real_of_num(n), degree(p))"))
  let t1184 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("real_of_num(1)"))
  let t1185 = @tactics.match_mp_tac(mua_quotient_limit_neg())
  let t1186 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t1185, t1184, t1183, @tactics.beta_tac, @tactics.strip_tac, @calc_rat.real_arith_tac, @tactics.strip_tac, t1182, t1181, t1180, t1179, t1178])
  last_unb_neg_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], nonconstant(p) && LAST(p) < real_of_num(0) → mono_unbounded_below((n : Num) => poly(p, real_of_num(n)))"), t1186))
}

///|
let last_unb_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LAST_UNB_NEG")

///|
/// `LAST_UNB_NEG`
pub fn last_unb_neg() -> @kernel.Thm {
  last_unb_neg_c.get()
}

///|
/// POLY_DIFF_DOWN_RIGHT
fn step_63() -> Unit raise {
  let t1202 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1203 = @meson.asm_meson_tac(@list.List([@rqe_real.real_mul_lt()]))
  let t1204 = @rqe_tactics_ext.claim(@term_syntax.parse_term("((y : Real) - real_of_num((K : Num))) * poly(poly_diff((p : List[Real])), (x : Real)) < real_of_num(0)"))
  let t1205 = @tactics.first_assum(@tactics.match_mp_tac)
  let t1206 = @rqe_tactics_ext.claim(@term_syntax.parse_term("poly(poly_diff((p : List[Real])), (x : Real)) < real_of_num(0)"))
  let t1207 = @tactics.use_then("Z-7", fn(x1199 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1200 = @tactics.mp_tac(x1199)
    fn(x1201 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1200(x1201)
    }
  })
  let t1208 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < (y : Real) - real_of_num((K : Num))"))
  let t1209 = @meson.asm_meson_tac(@list.List([@real.real_of_num_lt()]))
  let t1210 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(N : Num) < (K : Num)"))
  let t1198 = @rewrites.num_rewrites().val
  let t1211 = @meson.asm_meson_tac((@rewrites.real_rewrites().val).concat(t1198))
  let t1212 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num((N : Num)) < real_of_num((K : Num))"))
  let t1213 = @tactics.first_assum(@tactics.match_mp_tac)
  let t1214 = @simp.asm_rewrite_tac(@list.List([]))
  let t1215 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) && (y : Real) < real_of_num(0) → real_of_num(0) <= x - y")))
  let t1216 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) <= poly((p : List[Real]), (y : Real)) - poly(p, real_of_num((K : Num)))"))
  let t1217 = @tactics.first_assum(fn(x1195 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1196 = @tactics.match_accept_tac(x1195)
    fn(x1197 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1196(x1197)
    }
  })
  let t1193 = @term_syntax.parse_term("(y : Real)")
  let t1194 = @term_syntax.parse_term("real_of_num((K : Num))")
  let t1218 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : List[Real])"), t1194, t1193]), @poly.poly_mvt()))
  let t1219 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1220 = @meson.asm_meson_tac((@list.List([@real.real_max_max()])).concat(@rewrites.real_rewrites().val))
  let t1221 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num((N : Num)) < (y : Real) && (X : Real) < y"))
  let t1222 = @rqe_tactics_ext.rewrite_assums(@list.List([@analysis.real_not_lt()]))
  let t1223 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1224 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("real_of_num((K : Num))"))
  let t1225 = @meson.asm_meson_tac(@list.List([@rqe_real.real_arch_simple_lt()]))
  let t1226 = @rqe_tactics_ext.claim(@term_syntax.parse_term("∃ K : Num, max((X : Real), real_of_num((N : Num))) < real_of_num(K)"))
  let t1190 = @term_syntax.parse_term("real_of_num(0)")
  let t1227 = @tactics.disch_then(fn(x1192 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1187 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1188 = @tactics.mp_tac(x1187)
      fn(x1189 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1188(x1189)
      }
    })(((x1191 : @kernel.Thm) => @bool.ispec(t1190, x1191))(x1192))
  })
  let t1228 = @simp.rewrite_tac(@list.List([mono_unbounded_below()]))
  let t1229 = @meson.asm_meson_tac(@list.List([pdiff_neg_last()]))
  let t1230 = @tactics.match_mp_tac(last_unb_neg())
  let t1231 = @rqe_tactics_ext.claim(@term_syntax.parse_term("mono_unbounded_below((n : Num) => poly((p : List[Real]), real_of_num(n)))"))
  let t1232 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t1231, t1230, t1229, t1228, t1227, @tactics.strip_tac, t1226, t1225, @tactics.strip_tac, t1224, t1223, @rqe_tactics_ext.ccontr_tac, t1222, t1221, t1220, t1219, t1218, @tactics.ants_tac, t1217, @tactics.strip_tac, t1216, t1215, t1214, t1213, t1212, t1211, @tactics.strip_tac, t1210, t1209, @int.arith_tac, @tactics.strip_tac, t1208, @rqe_tactics_ext.label_all_tac, t1207, @calc_rat.real_arith_tac, @tactics.strip_tac, t1206, t1205, @rewrites.real_solve_tac, @tactics.strip_tac, t1204, t1203, t1202, @rewrites.real_solve_tac])
  poly_diff_down_right_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("nonconstant((p : List[Real])) && (∃ X : Real, ∀ x : Real, X < x → poly(poly_diff(p), x) < real_of_num(0)) → (∃ Y : Real, ∀ y : Real, Y < y → poly(p, y) < real_of_num(0))"), t1232))
}

///|
let poly_diff_down_right_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_DIFF_DOWN_RIGHT")

///|
/// `POLY_DIFF_DOWN_RIGHT`
pub fn poly_diff_down_right() -> @kernel.Thm {
  poly_diff_down_right_c.get()
}

///|
/// UNB_LEFT_EVEN
fn step_64() -> Unit raise {
  let t1236 = @tactics.first_assum(fn(x1233 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1234 = @tactics.match_accept_tac(x1233)
    fn(x1235 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1234(x1235)
    }
  })
  let t1237 = @tactics.match_mp_tac(pow_unb())
  let t1238 = @simp.asm_rewrite_tac(@list.List([@calc_int.real_pow_neg()]))
  let t1239 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t1238, t1237, t1236])
  unb_left_even_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ k : Num, 0 < k && EVEN(k) → mono_unbounded_above((n : Num) => pow(-real_of_num(n), k))"), t1239))
}

///|
let unb_left_even_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("UNB_LEFT_EVEN")

///|
/// `UNB_LEFT_EVEN`
pub fn unb_left_even() -> @kernel.Thm {
  unb_left_even_c.get()
}

///|
/// UNB_LEFT_ODD
fn step_65() -> Unit raise {
  let t1243 = @tactics.first_assum(fn(x1240 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1241 = @tactics.match_accept_tac(x1240)
    fn(x1242 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1241(x1242)
    }
  })
  let t1244 = @tactics.match_mp_tac(pow_unb())
  let t1245 = @rqe_tactics_ext.match_eq_mp_tac(mua_neg())
  let t1246 = @simp.asm_rewrite_tac(@list.List([@calc_int.real_pow_neg()]))
  let t1247 = @rqe_tactics_ext.rewrite_assums(@list.List([@equal.gsym(@arith.not_even())]))
  let t1248 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t1247, t1246, t1245, t1244, t1243])
  unb_left_odd_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ k : Num, 0 < k && ODD(k) → mono_unbounded_below((n : Num) => pow(-real_of_num(n), k))"), t1248))
}

///|
let unb_left_odd_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("UNB_LEFT_ODD")

///|
/// `UNB_LEFT_ODD`
pub fn unb_left_odd() -> @kernel.Thm {
  unb_left_odd_c.get()
}

///|
/// EVEN_CONS
fn step_66() -> Unit raise {
  let t1249 = @list.List([@tactics.then_tac(@lists.list_induct_tac, @meson.asm_meson_tac(@list.List([@rqe_list.length_sing(), @lists.length(), @arith.even(), @arith.odd(), @arith.one()])))])
  even_cons_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ t : List[_], ∀ h : _, ODD(LENGTH(CONS(h, t))) == EVEN(LENGTH(t))"), t1249))
}

///|
let even_cons_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EVEN_CONS")

///|
/// `EVEN_CONS`
pub fn even_cons() -> @kernel.Thm {
  even_cons_c.get()
}

///|
/// ODD_CONS
fn step_67() -> Unit raise {
  let t1250 = @list.List([@tactics.then_tac(@lists.list_induct_tac, @meson.asm_meson_tac(@list.List([@rqe_list.length_sing(), @lists.length(), @arith.even(), @arith.odd(), @arith.one()])))])
  odd_cons_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ t : List[_], ∀ h : _, EVEN(LENGTH(CONS(h, t))) == ODD(LENGTH(t))"), t1250))
}

///|
let odd_cons_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ODD_CONS")

///|
/// `ODD_CONS`
pub fn odd_cons() -> @kernel.Thm {
  odd_cons_c.get()
}

///|
/// MUA_DIV_CONST
fn step_68() -> Unit raise {
  let t1308 = @meson.asm_meson_tac(@list.List([@realax.real_div(), @realax.real_mul_sym()]))
  let t1309 = @simp.asm_simp_tac(@list.List([@realax.real_mul_linv()]))
  let t1310 = @meson.asm_meson_tac(@list.List([@analysis.real_inv_nz(), @analysis.real_lt_le()]))
  let t1311 = @rqe_tactics_ext.claim(@term_syntax.parse_term("!((e : Real) == real_of_num(0))"))
  let t1312 = @simp.rewrite_tac(@list.List([@realax.real_mul_assoc()]))
  let t1313 = @meson.meson_tac(@list.List([@analysis.real_inv_pos(), @analysis.real_lt_le()]))
  let t1314 = @tactics.use_then("Z-5", fn(x1305 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1306 = @tactics.mp_tac(x1305)
    fn(x1307 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1306(x1307)
    }
  })
  let t1315 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1316 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("inv((e : Real))"))
  let t1317 = @tactics.match_mp_tac(@real.real_le_lcancel_imp())
  let t1318 = @simp.rewrite_tac(@list.List([@analysis.real_mul_rid()]))
  let t1319 = @tactics.disch_then(fn(x1302 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1303 = @tactics.subst1_tac(x1302)
    fn(x1304 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1303(x1304)
    }
  })
  let t1320 = @meson.asm_meson_tac(@list.List([@realax.real_mul_linv(), @analysis.real_lt_le()]))
  let t1321 = @simp.asm_rewrite_tac(@list.List([]))
  let t1322 = @tactics.pop_assum(fn(x1299 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1300 = @tactics.mp_tac(x1299)
    fn(x1301 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1300(x1301)
    }
  })
  let t1323 = @rqe_tactics_ext.claim(@term_syntax.parse_term("inv((b : Real) + real_of_num(1)) * (b + real_of_num(1)) == real_of_num(1)"))
  let t1324 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_mul_assoc())]))
  let t1325 = @simp.rewrite_tac(@list.List([@realax.real_div()]))
  let t1326 = @simp.asm_rewrite_tac(@list.List([]))
  let t1327 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(b : Real) + (k : Real)"))
  let t1328 = @tactics.match_mp_tac(@real.real_le_rcancel_imp())
  let t1329 = @meson.asm_meson_tac(@list.List([]))
  let t1330 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("abs((a : Real)) / (e : Real)"))
  let t1331 = @tactics.match_mp_tac(@analysis.real_lte_trans())
  let t1332 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < (b : Real) + (k : Real)"))
  let t1333 = @meson.asm_meson_tac((@list.List([@realax.real_max()])).concat(@rewrites.real_rewrites().val))
  let t1334 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(k : Real) == real_of_num(1)"))
  let t1335 = @rqe_tactics_ext.rewrite_assums(@rewrites.real_rewrites().val)
  let t1336 = @simp.asm_simp_tac(@list.List([@analysis.real_mul_rinv()]))
  let t1337 = @meson.asm_meson_tac(@list.List([@real.real_abs_nz(), @analysis.real_lt_le()]))
  let t1338 = @rqe_tactics_ext.claim(@term_syntax.parse_term("!(abs((a : Real)) == real_of_num(0))"))
  let t1339 = @simp.rewrite_tac(@list.List([@realax.real_mul_assoc()]))
  let t1340 = @simp.rewrite_tac(@list.List([@realax.real_div()]))
  let t1341 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(b : Real) + ((a : Real) - b) == a"))]))
  let t1342 = @tactics.disch_then(fn(x1296 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1297 = @tactics.subst1_tac(x1296)
    fn(x1298 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1297(x1298)
    }
  })
  let t1343 = @meson.asm_meson_tac(@list.List([@realax.real_max()]))
  let t1344 = @simp.asm_rewrite_tac(@list.List([@realax.real_max()]))
  let t1345 = @tactics.use_then("Z-3", fn(x1295 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1292 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1293 = @tactics.subst1_tac(x1292)
      fn(x1294 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1293(x1294)
      }
    })(@equal.gsym(x1295))
  })
  let t1346 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(k : Real) == abs((a : Real)) / (e : Real) - (b : Real)"))
  let t1347 = @rqe_tactics_ext.cases_on(@term_syntax.parse_term("real_of_num(1) <= abs((a : Real)) / (e : Real) - (b : Real)"))
  let t1348 = @tactics.then_tac(@tactics.use_then("Z-1", fn(x1289 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1290 = @tactics.mp_tac(x1289)
    fn(x1291 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1290(x1291)
    }
  }), @calc_rat.real_arith_tac)
  let t1349 = @rqe_tactics_ext.claim(@term_syntax.parse_term("abs((a : Real)) / (e : Real) <= (b : Real) + (k : Real)"))
  let t1350 = @meson.asm_meson_tac(@list.List([@analysis.real_inv_pos(), @real.real_abs_nz()]))
  let t1351 = @tactics.match_mp_tac(@real.real_lt_mul())
  let t1352 = @simp.rewrite_tac(@list.List([@realax.real_div()]))
  let t1353 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < abs((a : Real)) / (e : Real)"))
  let t1354 = @meson.asm_meson_tac(@list.List([@real.real_max_max()]))
  let t1355 = @rqe_tactics_ext.claim(@term_syntax.parse_term("abs((a : Real)) / (e : Real) - (b : Real) <= (k : Real)"))
  let t1288 = @tactics.pop_assum(fn(x1285 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1286 = @tactics.mp_tac(x1285)
    fn(x1287 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1286(x1287)
    }
  })
  let t1356 = @tactics.then_tac(@tactics.then_tac(@tactics.pop_assum(fn(x1282 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1283 = @tactics.mp_tac(x1282)
    fn(x1284 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1283(x1284)
    }
  }), t1288), @calc_rat.real_arith_tac)
  let t1357 = @tactics.disch_then(fn(x1279 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1280 = @tactics.subst1_tac(x1279)
    fn(x1281 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1280(x1281)
    }
  })
  let t1358 = @tactics.then_tac(@tactics.pop_assum(fn(x1276 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1277 = @tactics.mp_tac(x1276)
    fn(x1278 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1277(x1278)
    }
  }), @calc_rat.real_arith_tac)
  let t1359 = @rqe_tactics_ext.match_eq_mp_tac(@real.real_abs_refl())
  let t1360 = @rqe_tactics_ext.claim(@term_syntax.parse_term("abs((b : Real) + (p : (_) -> Real)((n : _))) == b + p(n)"))
  let t1275 = @tactics.pop_assum(fn(x1272 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1273 = @tactics.mp_tac(x1272)
    fn(x1274 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1273(x1274)
    }
  })
  let t1361 = @tactics.then_tac(@tactics.then_tac(@tactics.pop_assum(fn(x1269 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1270 = @tactics.mp_tac(x1269)
    fn(x1271 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1270(x1271)
    }
  }), t1275), @calc_rat.real_arith_tac)
  let t1362 = @meson.asm_meson_tac(@list.List([@analysis.real_inv_pos(), @real.real_abs_nz()]))
  let t1363 = @tactics.match_mp_tac(@real.real_lt_mul())
  let t1364 = @simp.rewrite_tac(@list.List([@realax.real_div()]))
  let t1365 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < abs((a : Real)) / (e : Real)"))
  let t1366 = @meson.asm_meson_tac(@list.List([@real.real_max_max()]))
  let t1367 = @rqe_tactics_ext.claim(@term_syntax.parse_term("abs((a : Real)) / (e : Real) - (b : Real) <= (k : Real)"))
  let t1368 = @simp.asm_rewrite_tac(@list.List([]))
  let t1369 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(k : _)"))
  let t1370 = @tactics.match_mp_tac(@realarith.real_let_trans())
  let t1371 = @rqe_tactics_ext.claim(@term_syntax.parse_term("-(b : Real) < (p : (_) -> Real)((n : _))"))
  let t1268 = @tactics.pop_assum(fn(x1265 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1266 = @tactics.mp_tac(x1265)
    fn(x1267 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1266(x1267)
    }
  })
  let t1372 = @tactics.then_tac(@tactics.then_tac(@tactics.pop_assum(fn(x1262 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1263 = @tactics.mp_tac(x1262)
    fn(x1264 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1263(x1264)
    }
  }), t1268), @calc_rat.real_arith_tac)
  let t1373 = @meson.asm_meson_tac(@list.List([@analysis.real_inv_pos(), @real.real_abs_nz()]))
  let t1374 = @tactics.match_mp_tac(@real.real_lt_mul())
  let t1375 = @simp.rewrite_tac(@list.List([@realax.real_div()]))
  let t1376 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < abs((a : Real)) / (e : Real)"))
  let t1377 = @meson.asm_meson_tac(@list.List([@real.real_max_max()]))
  let t1378 = @rqe_tactics_ext.claim(@term_syntax.parse_term("abs((a : Real)) / (e : Real) - (b : Real) <= (k : Real)"))
  let t1379 = @meson.asm_meson_tac(@list.List([@real.real_abs_nz()]))
  let t1380 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1381 = @tactics.match_mp_tac(@rqe_real.real_div_denom_lt())
  let t1382 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("abs((a : Real)) / ((b : Real) + (k : Real))"))
  let t1383 = @tactics.match_mp_tac(@analysis.real_lte_trans())
  let t1384 = @simp.rewrite_tac(@list.List([@real.real_abs_div()]))
  let t1385 = @tactics.pop_assum(fn(x1258 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x = x1258
    @tactics.pop_assum(fn(x1260 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let y = x1260
      @tactics.assume_tac(@drule.match_mp(y)(x))
    })
  })
  let t1257 = @rewrites.num_rewrites().val
  let t1386 = @rqe_tactics_ext.rewrite_assums((@rewrites.real_rewrites().val).concat(t1257))
  let t1387 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1388 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(N : _)"))
  let t1254 = @term_syntax.parse_term("(k : Real)")
  let t1389 = @tactics.first_assum(fn(x1256 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1251 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1252 = @tactics.mp_tac(x1251)
      fn(x1253 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1252(x1253)
      }
    })(((x1255 : @kernel.Thm) => @bool.ispec(t1254, x1255))(x1256))
  })
  let t1390 = @simp.abbrev_tac(@term_syntax.parse_term("(k : Real) == max(real_of_num(1), abs((a : Real)) / (e : Real) - (b : Real))"))
  let t1391 = @simp.asm_rewrite_tac(@list.List([@realax.real_div(), @analysis.real_mul_lzero(), @analysis.abs_0()]))
  let t1392 = @rqe_tactics_ext.cases_on(@term_syntax.parse_term("(a : Real) == real_of_num(0)"))
  let t1393 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1394 = @list.List([@simp.rewrite_tac(@list.List([mono_unbounded_above(), @analysis.seq()])), t1393, @rewrites.real_simp_tac, t1392, t1391, t1390, t1389, @tactics.strip_tac, t1388, t1387, t1386, t1385, t1384, t1383, t1382, @tactics.strip_tac, t1381, t1380, t1379, @rqe_tactics_ext.label_all_tac, t1378, t1377, @tactics.strip_tac, t1376, t1375, t1374, t1373, @tactics.strip_tac, t1372, t1371, t1370, t1369, t1368, t1367, t1366, @tactics.strip_tac, t1365, t1364, t1363, t1362, @tactics.strip_tac, t1361, @tactics.strip_tac, t1360, t1359, t1358, t1357, t1356, t1355, t1354, @tactics.strip_tac, t1353, t1352, t1351, t1350, @tactics.strip_tac, @rqe_tactics_ext.label_all_tac, t1349, t1348, @tactics.strip_tac, t1347, t1346, t1345, t1344, t1343, t1342, t1341, t1340, @rewrites.real_simp_tac, t1339, t1338, t1337, @tactics.strip_tac, t1336, @rewrites.real_simp_tac, t1335, t1334, t1333, @tactics.strip_tac, t1332, t1331, t1330, t1329, @tactics.strip_tac, t1328, t1327, t1326, t1325, t1324, t1323, @rqe_tactics_ext.label_all_tac, t1322, t1321, @tactics.strip_tac, t1320, t1319, t1318, t1317, t1316, t1315, t1314, t1313, t1312, t1311, t1310, @tactics.strip_tac, t1309, @rewrites.real_simp_tac, t1308])
  mua_div_const_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, ∀ p : (Num) -> Real, mono_unbounded_above((n : Num) => p(n)) → tends_num_real((n : Num) => a / (b + p(n)), real_of_num(0))"), t1394))
}

///|
let mua_div_const_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MUA_DIV_CONST")

///|
/// `MUA_DIV_CONST`
pub fn mua_div_const() -> @kernel.Thm {
  mua_div_const_c.get()
}

///|
/// SEQ_0_NEG
fn step_69() -> Unit raise {
  let t1411 = @meson.asm_meson_tac(@list.List([@calc_int.real_abs_neg()]))
  let t1412 = @tactics.pop_assum(fn(x1407 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x_3 = x1407
    @tactics.first_assum(fn(x1409 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let y_3 = x1409
      @tactics.mp_tac(@drule.match_mp(y_3)(x_3))
    })
  })
  let t1413 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1414 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(N : _)"))
  let t1415 = @tactics.use_then("Z-0", fn(x1403 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x_2 = x1403
    @tactics.first_assum(fn(x1405 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let y_2 = x1405
      @tactics.mp_tac(@drule.match_mp(y_2)(x_2))
    })
  })
  let t1416 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1417 = @meson.asm_meson_tac(@list.List([@calc_int.real_abs_neg()]))
  let t1418 = @tactics.pop_assum(fn(x1399 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x_1 = x1399
    @tactics.first_assum(fn(x1401 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let y_1 = x1401
      @tactics.mp_tac(@drule.match_mp(y_1)(x_1))
    })
  })
  let t1419 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1420 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(N : _)"))
  let t1421 = @tactics.use_then("Z-0", fn(x1395 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x = x1395
    @tactics.first_assum(fn(x1397 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let y = x1397
      @tactics.mp_tac(@drule.match_mp(y)(x))
    })
  })
  let t1422 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1423 = @tactics.then_tac(@tactics.gen_tac, @tactics.eq_tac)
  let t1424 = @list.List([@simp.rewrite_tac(@list.List([@analysis.seq()])), t1423, t1422, @rqe_tactics_ext.label_all_tac, t1421, @tactics.strip_tac, t1420, t1419, t1418, @rewrites.real_simp_tac, @tactics.strip_tac, t1417, t1416, @rqe_tactics_ext.label_all_tac, t1415, @tactics.strip_tac, t1414, t1413, t1412, @rewrites.real_simp_tac, @tactics.strip_tac, t1411])
  seq_0_neg_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : (Num) -> Real, tends_num_real((n : Num) => p(n), real_of_num(0)) == tends_num_real((n : Num) => -p(n), real_of_num(0))"), t1424))
}

///|
let seq_0_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SEQ_0_NEG")

///|
/// `SEQ_0_NEG`
pub fn seq_0_neg() -> @kernel.Thm {
  seq_0_neg_c.get()
}

///|
/// lem
fn step_70() -> Unit raise {
  let t1425 = @simp.rewrite_tac(@list.List([@real.real_inv_neg()]))
  let t1426 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("-(y : Real) + -(z : Real) == -(y + z)"))]))
  let t1427 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("-((x : Real) * (y : Real)) == x * -y"))]))
  let t1428 = @simp.rewrite_tac(@list.List([@realax.real_div()]))
  let t1429 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t1428, t1427, t1426, t1425])
  lem_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, ∀ z : Real, -(x / (y + z)) == x / (-y + -z)"), t1429))
}

///|
let lem_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("lem")

///|
/// `lem`
pub fn lem() -> @kernel.Thm {
  lem_c.get()
}

///|
/// MUB_DIV_CONST
fn step_71() -> Unit raise {
  let t1433 = @tactics.first_assum(fn(x1430 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1431 = @tactics.match_accept_tac(x1430)
    fn(x1432 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1431(x1432)
    }
  })
  let t1434 = @tactics.match_mp_tac(mua_div_const())
  let t1435 = @simp.rewrite_tac(@list.List([lem()]))
  let t1436 = @simp.once_rewrite_tac(@list.List([seq_0_neg()]))
  let t1437 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1438 = @list.List([@simp.rewrite_tac(@list.List([mua_neg2()])), t1437, t1436, t1435, t1434, t1433])
  mub_div_const_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, ∀ p : (Num) -> Real, mono_unbounded_below((n : Num) => p(n)) → tends_num_real((n : Num) => a / (b + p(n)), real_of_num(0))"), t1438))
}

///|
let mub_div_const_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MUB_DIV_CONST")

///|
/// `MUB_DIV_CONST`
pub fn mub_div_const() -> @kernel.Thm {
  mub_div_const_c.get()
}

///|
/// mono_unbounded
fn step_72() -> Unit raise {
  mono_unbounded_c.set(@pair.new_definition(@term_syntax.parse_term("(mono_unbounded : ((Num) -> Real) -> Bool)((p : (Num) -> Real)) == (mono_unbounded_above(p) || mono_unbounded_below(p))")))
}

///|
let mono_unbounded_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("mono_unbounded")

///|
/// `mono_unbounded`
pub fn mono_unbounded() -> @kernel.Thm {
  mono_unbounded_c.get()
}

///|
/// MU_DIV_CONST
fn step_73() -> Unit raise {
  let t1445 = @tactics.pop_assum(fn(x1442 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1443 = @tactics.match_accept_tac(x1442)
    fn(x1444 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1443(x1444)
    }
  })
  let t1446 = @simp.rewrite_tac(@list.List([@class.eta_ax()]))
  let t1447 = @tactics.match_mp_tac(mub_div_const())
  let t1448 = @tactics.pop_assum(fn(x1439 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1440 = @tactics.match_accept_tac(x1439)
    fn(x1441 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1440(x1441)
    }
  })
  let t1449 = @simp.rewrite_tac(@list.List([@class.eta_ax()]))
  let t1450 = @tactics.match_mp_tac(mua_div_const())
  let t1451 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1452 = @list.List([@simp.rewrite_tac(@list.List([mono_unbounded()])), t1451, t1450, t1449, t1448, t1447, t1446, t1445])
  mu_div_const_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, ∀ p : (Num) -> Real, mono_unbounded(p) → tends_num_real((n : Num) => a / (b + p(n)), real_of_num(0))"), t1452))
}

///|
let mu_div_const_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MU_DIV_CONST")

///|
/// `MU_DIV_CONST`
pub fn mu_div_const() -> @kernel.Thm {
  mu_div_const_c.get()
}

///|
/// MUA_MUA
fn step_74() -> Unit raise {
  let t1492 = @simp.rewrite_tac(@list.List([@rqe_num.nmax()]))
  let t1493 = @tactics.then_tac(@tactics.then_tac(@tactics.pop_assum(fn(x1489 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1490 = @tactics.mp_tac(x1489)
    fn(x1491 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1490(x1491)
    }
  }), t1492), @int.arith_tac)
  let t1494 = @tactics.first_assum(@tactics.match_mp_tac)
  let t1495 = @tactics.first_assum(fn(x1486 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1487 = @tactics.match_accept_tac(x1486)
    fn(x1488 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1487(x1488)
    }
  })
  let t1496 = @tactics.first_assum(@tactics.match_mp_tac)
  let t1497 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1485 = @tactics.pop_assum(fn(x1482 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1483 = @tactics.mp_tac(x1482)
    fn(x1484 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1483(x1484)
    }
  })
  let t1498 = @tactics.then_tac(@tactics.then_tac(@tactics.pop_assum(fn(x1479 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1480 = @tactics.mp_tac(x1479)
    fn(x1481 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1480(x1481)
    }
  }), t1485), @int.arith_tac)
  let t1499 = @tactics.first_assum(fn(x1476 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1477 = @tactics.match_accept_tac(x1476)
    fn(x1478 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1477(x1478)
    }
  })
  let t1500 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1501 = @tactics.first_assum(fn(x1473 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1474 = @tactics.match_accept_tac(x1473)
    fn(x1475 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1474(x1475)
    }
  })
  let t1472 = @tactics.pop_assum(fn(x1469 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1470 = @tactics.mp_tac(x1469)
    fn(x1471 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1470(x1471)
    }
  })
  let t1502 = @tactics.then_tac(@tactics.then_tac(@tactics.pop_assum(fn(x1466 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1467 = @tactics.mp_tac(x1466)
    fn(x1468 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1467(x1468)
    }
  }), t1472), @int.arith_tac)
  let t1503 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1504 = @simp.rewrite_tac(@list.List([@rqe_num.nmax()]))
  let t1505 = @tactics.pop_assum(fn(x1463 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1464 = @tactics.mp_tac(x1463)
    fn(x1465 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1464(x1465)
    }
  })
  let t1506 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(N : Num) <= (n : Num) && (N' : Num) <= n"))
  let t1507 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1508 = @tactics.match_mp_tac(@real.real_lt_mul2())
  let t1509 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1510 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t1511 = @tactics.conv_tac(@equal.land_conv(@simp.once_rewrite_conv(@list.List([@equal.gsym(@analysis.real_mul_rid())]))))
  let t1512 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1513 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("max((c : Real), real_of_num(1)) * max(c, real_of_num(1))"))
  let t1514 = @tactics.match_mp_tac(@realarith.real_let_trans())
  let t1515 = @simp.asm_rewrite_tac(@list.List([@real.real_max_max()]))
  let t1516 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("max((c : Real), real_of_num(1))"))
  let t1517 = @tactics.match_mp_tac(@realarith.real_let_trans())
  let t1518 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1519 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("nmax((N : Num), (N' : Num))"))
  let t1462 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1520 = @tactics.then_tac(@tactics.every_assum(fn(x1459 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1460 = @tactics.mp_tac(x1459)
    fn(x1461 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1460(x1461)
    }
  }), t1462)
  let t1521 = @tactics.disch_then(fn(x1453 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let y = x1453
    @tactics.pop_assum(fn(x1455 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let x = x1455
      let t1458 = @tactics.assume_tac(x)
      @tactics.then_tac(@tactics.rule_assum_tac(fn(x1457 : @kernel.Thm) -> @kernel.Thm raise {
        @drule.match_mp(x1457)(y)
      }), t1458)
    })
  })
  let t1522 = @simp.asm_rewrite_tac(@list.List([]))
  let t1523 = @simp.rewrite_tac(@list.List([@realax.real_max()]))
  let t1524 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) <= max((c : Real), real_of_num(1))"))
  let t1525 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1526 = @list.List([@simp.rewrite_tac(@list.List([mono_unbounded_above_pos()])), t1525, t1524, t1523, @class.cond_cases_tac, @calc_rat.real_arith_tac, t1522, t1521, t1520, t1519, t1518, t1517, t1516, t1515, t1514, t1513, t1512, t1511, t1510, t1509, @rewrites.real_solve_tac, @rewrites.real_simp_tac, @calc_rat.real_arith_tac, @rewrites.real_solve_tac, t1508, t1507, @rewrites.real_solve_tac, t1506, t1505, t1504, @class.cond_cases_tac, t1503, t1502, t1501, t1500, t1499, t1498, t1497, t1496, t1495, @rewrites.real_solve_tac, t1494, t1493])
  mua_mua_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : (Num) -> Real, ∀ q : (Num) -> Real, mono_unbounded_above((n : Num) => p(n)) && mono_unbounded_above((n : Num) => q(n)) → mono_unbounded_above((n : Num) => p(n) * q(n))"), t1526))
}

///|
let mua_mua_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MUA_MUA")

///|
/// `MUA_MUA`
pub fn mua_mua() -> @kernel.Thm {
  mua_mua_c.get()
}

///|
/// MUA_MUB
fn step_75() -> Unit raise {
  let t1527 = @simp.asm_rewrite_tac(@list.List([]))
  let t1528 = @tactics.match_mp_tac(mua_mua())
  let t1529 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1530 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("-((x : Real) * (y : Real)) == x * -y"))]))
  let t1531 = @list.List([@simp.rewrite_tac(@list.List([mua_neg2()])), t1530, t1529, t1528, t1527])
  mua_mub_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : (Num) -> Real, ∀ q : (Num) -> Real, mono_unbounded_above((n : Num) => p(n)) && mono_unbounded_below((n : Num) => q(n)) → mono_unbounded_below((n : Num) => p(n) * q(n))"), t1531))
}

///|
let mua_mub_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MUA_MUB")

///|
/// `MUA_MUB`
pub fn mua_mub() -> @kernel.Thm {
  mua_mub_c.get()
}

///|
/// MUB_MUA
fn step_76() -> Unit raise {
  let t1532 = @simp.asm_rewrite_tac(@list.List([]))
  let t1533 = @tactics.match_mp_tac(mua_mua())
  let t1534 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1535 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("-((x : Real) * (y : Real)) == -x * y"))]))
  let t1536 = @list.List([@simp.rewrite_tac(@list.List([mua_neg2()])), t1535, t1534, t1533, t1532])
  mub_mua_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : (Num) -> Real, ∀ q : (Num) -> Real, mono_unbounded_below((n : Num) => p(n)) && mono_unbounded_above((n : Num) => q(n)) → mono_unbounded_below((n : Num) => p(n) * q(n))"), t1536))
}

///|
let mub_mua_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MUB_MUA")

///|
/// `MUB_MUA`
pub fn mub_mua() -> @kernel.Thm {
  mub_mua_c.get()
}

///|
/// MUB_MUB
fn step_77() -> Unit raise {
  let t1537 = @simp.asm_rewrite_tac(@list.List([]))
  let t1538 = @tactics.match_mp_tac(mua_mua())
  let t1539 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1540 = @simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Real) * (y : Real) == -x * -y"))]))
  let t1541 = @list.List([@simp.rewrite_tac(@list.List([mua_neg2()])), t1540, t1539, t1538, t1537])
  mub_mub_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : (Num) -> Real, ∀ q : (Num) -> Real, mono_unbounded_below((n : Num) => p(n)) && mono_unbounded_below((n : Num) => q(n)) → mono_unbounded_above((n : Num) => p(n) * q(n))"), t1541))
}

///|
let mub_mub_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MUB_MUB")

///|
/// `MUB_MUB`
pub fn mub_mub() -> @kernel.Thm {
  mub_mub_c.get()
}

///|
/// MU_PROD
fn step_78() -> Unit raise {
  let t1542 = @meson.asm_meson_tac(@list.List([mua_mua(), mua_mub(), mub_mua(), mub_mub()]))
  let t1543 = @list.List([@simp.rewrite_tac(@list.List([mono_unbounded()])), t1542])
  mu_prod_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : (Num) -> Real, ∀ q : (Num) -> Real, mono_unbounded((n : Num) => p(n)) && mono_unbounded((n : Num) => q(n)) → mono_unbounded((n : Num) => p(n) * q(n))"), t1543))
}

///|
let mu_prod_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MU_PROD")

///|
/// `MU_PROD`
pub fn mu_prod() -> @kernel.Thm {
  mu_prod_c.get()
}

///|
/// mub_quotient_limit
fn step_79() -> Unit raise {
  let t1553 = @tactics.first_assum(fn(x1550 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1551 = @tactics.match_accept_tac(x1550)
    fn(x1552 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1551(x1552)
    }
  })
  let t1554 = @tactics.first_assum(fn(x1547 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1548 = @tactics.match_accept_tac(x1547)
    fn(x1549 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1548(x1549)
    }
  })
  let t1555 = @simp.rewrite_tac(@list.List([@rqe_real.real_neg_div()]))
  let t1556 = @tactics.first_assum(fn(x1544 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1545 = @tactics.match_accept_tac(x1544)
    fn(x1546 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1545(x1546)
    }
  })
  let t1557 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1558 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(n : _) => -(g : (_) -> Real)(n)"))
  let t1559 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(k : _)"))
  let t1560 = @tactics.match_mp_tac(mua_quotient_limit())
  let t1561 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1562 = @list.List([@simp.rewrite_tac(@list.List([mua_neg2()])), t1561, t1560, t1559, t1558, t1557, t1556, @tactics.beta_tac, t1555, t1554, t1553])
  mub_quotient_limit_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ k : Real, ∀ f : (Num) -> Real, ∀ g : (Num) -> Real, real_of_num(0) < k && tends_num_real((n : Num) => f(n) / g(n), k) && mono_unbounded_below(g) → mono_unbounded_below(f)"), t1562))
}

///|
let mub_quotient_limit_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("mub_quotient_limit")

///|
/// `mub_quotient_limit`
pub fn mub_quotient_limit() -> @kernel.Thm {
  mub_quotient_limit_c.get()
}

///|
/// POLY_UB
fn step_80() -> Unit raise {
  let t1583 = @meson.asm_meson_tac(@list.List([normal_last_nonzero()]))
  let t1584 = @tactics.first_assum(fn(x1580 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1581 = @tactics.match_accept_tac(x1580)
    fn(x1582 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1581(x1582)
    }
  })
  let t1585 = @tactics.match_mp_tac(nonconstant_degree())
  let t1586 = @simp.asm_rewrite_tac(@list.List([]))
  let t1587 = @tactics.match_mp_tac(pow_unb_con())
  let t1588 = @tactics.first_assum(fn(x1577 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1578 = @tactics.match_accept_tac(x1577)
    fn(x1579 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1578(x1579)
    }
  })
  let t1589 = @tactics.match_mp_tac(lim_poly2())
  let t1590 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1591 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(n : Num) => LAST((p : List[Real])) * pow(real_of_num(n), degree(p))"))
  let t1592 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("real_of_num(1)"))
  let t1593 = @tactics.match_mp_tac(mua_quotient_limit())
  let t1594 = @simp.rewrite_tac(@list.List([mono_unbounded()]))
  let t1595 = @tactics.then_tac(@tactics.pop_assum(fn(x1574 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1575 = @tactics.mp_tac(x1574)
    fn(x1576 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1575(x1576)
    }
  }), @tactics.strip_tac)
  let t1596 = @rqe_tactics_ext.rewrite_assums(@list.List([@analysis.real_le_lt()]))
  let t1597 = @rqe_tactics_ext.rewrite_assums(@rewrites.real_rewrites().val)
  let t1598 = @tactics.first_assum(fn(x1571 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1572 = @tactics.match_accept_tac(x1571)
    fn(x1573 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1572(x1573)
    }
  })
  let t1599 = @tactics.match_mp_tac(nonconstant_degree())
  let t1600 = @simp.asm_rewrite_tac(@list.List([]))
  let t1601 = @tactics.match_mp_tac(pow_unbb_con())
  let t1602 = @tactics.first_assum(fn(x1568 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1569 = @tactics.match_accept_tac(x1568)
    fn(x1570 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1569(x1570)
    }
  })
  let t1603 = @tactics.match_mp_tac(lim_poly2())
  let t1604 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1605 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(n : Num) => LAST((p : List[Real])) * pow(real_of_num(n), degree(p))"))
  let t1606 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("real_of_num(1)"))
  let t1607 = @tactics.match_mp_tac(mub_quotient_limit())
  let t1608 = @simp.rewrite_tac(@list.List([mono_unbounded()]))
  let t1609 = @rqe_tactics_ext.cases_on(@term_syntax.parse_term("LAST((p : List[Real])) < real_of_num(0)"))
  let t1610 = @tactics.first_assum(fn(x1566 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x_1 = x1566
    @tactics.assume_tac(@drule.match_mp(lim_poly2())(x_1))
  })
  let t1611 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1612 = @simp.rewrite_tac(@list.List([nonconstant()]))
  let t1613 = @list.List([@tactics.gen_tac, @tactics.disch_then(fn(x1563 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x = x1563
    let t1565 = @tactics.mp_tac(x)
    @tactics.then_tac(@tactics.assume_tac(x), t1565)
  }), t1612, t1611, t1610, t1609, t1608, @tactics.disj2_tac, t1607, t1606, t1605, t1604, @calc_rat.real_arith_tac, @tactics.beta_tac, t1603, t1602, t1601, t1600, t1599, t1598, t1597, t1596, t1595, t1594, @tactics.disj1_tac, t1593, t1592, t1591, t1590, @calc_rat.real_arith_tac, @tactics.beta_tac, t1589, t1588, t1587, t1586, t1585, t1584, t1583])
  poly_ub_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], nonconstant(p) → mono_unbounded((n : Num) => poly(p, real_of_num(n)))"), t1613))
}

///|
let poly_ub_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_UB")

///|
/// `POLY_UB`
pub fn poly_ub() -> @kernel.Thm {
  poly_ub_c.get()
}

///|
/// pneg_aux
fn step_81() -> Unit raise {
  let t1614 = @term_syntax.parse_term("(pneg_aux : (Num, List[Real]) -> List[Real])((n : Num), NIL) == NIL && pneg_aux(n, CONS((h : Real), (t : List[Real]))) == CONS(pow(-real_of_num(1), n) * h, pneg_aux(SUC(n), t))")
  pneg_aux_c.set(@recursion.new_recursive_definition(@ind_types.list_recursion())(t1614))
}

///|
let pneg_aux_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("pneg_aux")

///|
/// `pneg_aux`
pub fn pneg_aux() -> @kernel.Thm {
  pneg_aux_c.get()
}

///|
/// pneg
fn step_82() -> Unit raise {
  let t1615 = @term_syntax.parse_term("(pneg : (List[Real]) -> List[Real])(NIL) == NIL && pneg(CONS((h : Real), (t : List[Real]))) == pneg_aux(0, CONS(h, t))")
  pneg_c.set(@recursion.new_recursive_definition(@ind_types.list_recursion())(t1615))
}

///|
let pneg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("pneg")

///|
/// `pneg`
pub fn pneg() -> @kernel.Thm {
  pneg_c.get()
}

///|
/// POLY_PNEG_AUX_SUC
fn step_83() -> Unit raise {
  let t1616 = @meson.asm_meson_tac(@list.List([]))
  let t1617 = @simp.rewrite_tac(@list.List([pneg_aux(), @analysis.pow()]))
  let t1618 = @list.List([@lists.list_induct_tac, @tactics.strip_tac, @simp.rewrite_tac(@list.List([pneg_aux()])), t1617, @rewrites.real_simp_tac, @tactics.strip_tac, @tactics.ap_term_tac, t1616])
  poly_pneg_aux_suc_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ t : List[Real], ∀ n : Num, pneg_aux(SUC(SUC(n)), t) == pneg_aux(n, t)"), t1618))
}

///|
let poly_pneg_aux_suc_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_PNEG_AUX_SUC")

///|
/// `POLY_PNEG_AUX_SUC`
pub fn poly_pneg_aux_suc() -> @kernel.Thm {
  poly_pneg_aux_suc_c.get()
}

///|
/// POLY_NEG_NEG
fn step_84() -> Unit raise {
  let t1619 = @meson.asm_meson_tac(@list.List([@poly.poly_neg(), @poly.poly_cmul()]))
  let t1620 = @simp.rewrite_tac(@list.List([@poly.poly_neg(), @poly.poly_cmul()]))
  let t1621 = @list.List([@lists.list_induct_tac, @simp.rewrite_tac(@list.List([@poly.poly_neg(), @poly.poly_cmul()])), t1620, @rewrites.real_simp_tac, @tactics.ap_term_tac, t1619])
  poly_neg_neg_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], poly_neg(poly_neg(p)) == p"), t1621))
}

///|
let poly_neg_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_NEG_NEG")

///|
/// `POLY_NEG_NEG`
pub fn poly_neg_neg() -> @kernel.Thm {
  poly_neg_neg_c.get()
}

///|
/// POLY_PNEG_NEG
fn step_85() -> Unit raise {
  let t1623 = @simp.rewrite_tac(@list.List([]))
  let t1624 = @tactics.pop_assum(fn(x1622 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @simp.once_rewrite_tac(@rqe_lib.list(x1622))
  })
  let t1625 = @tactics.conv_tac(@equal.rand_conv(@simp.once_rewrite_conv(@list.List([@equal.gsym(poly_neg_neg())]))))
  let t1626 = @simp.rewrite_tac(@list.List([@equal.gsym(@poly.poly_neg())]))
  let t1627 = @simp.rewrite_tac(@list.List([@poly.poly_neg(), @poly.poly_cmul()]))
  let t1628 = @simp.rewrite_tac(@list.List([poly_pneg_aux_suc()]))
  let t1629 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1630 = @simp.rewrite_tac(@list.List([pneg_aux()]))
  let t1631 = @list.List([@lists.list_induct_tac, @simp.asm_rewrite_tac(@list.List([pneg_aux(), @poly.poly_neg(), @poly.poly_cmul()])), t1630, t1629, t1628, t1627, @rewrites.real_simp_tac, @tactics.ap_term_tac, t1626, t1625, t1624, t1623])
  poly_pneg_neg_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], ∀ n : Num, poly_neg(pneg_aux(SUC(n), p)) == pneg_aux(n, p)"), t1631))
}

///|
let poly_pneg_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_PNEG_NEG")

///|
/// `POLY_PNEG_NEG`
pub fn poly_pneg_neg() -> @kernel.Thm {
  poly_pneg_neg_c.get()
}

///|
/// POLY_PNEG_AUX
fn step_86() -> Unit raise {
  let t1639 = @simp.rewrite_tac(@list.List([@poly.poly_neg_v1()]))
  let t1640 = @tactics.conv_tac(@equal.land_conv(@simp.once_rewrite_conv(@list.List([@equal.gsym(poly_pneg_neg())]))))
  let t1641 = @tactics.disch_then(fn(x1636 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1637 = @tactics.subst1_tac(x1636)
    fn(x1638 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1637(x1638)
    }
  })
  let t1642 = @simp.asm_rewrite_tac(@list.List([]))
  let t1643 = @simp.rewrite_tac(@list.List([@calc_int.real_pow_neg()]))
  let t1644 = @rqe_tactics_ext.claim(@term_syntax.parse_term("pow(-real_of_num(1), (n : Num)) == real_of_num(1)"))
  let t1645 = @simp.asm_rewrite_tac(@list.List([]))
  let t1646 = @simp.rewrite_tac(@list.List([@poly.poly(), pneg_aux()]))
  let t1647 = @tactics.pop_assum(fn(x1632 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x = x1632
    let t1635 = @tactics.assume_tac(x)
    @tactics.then_tac(@tactics.rule_assum_tac(fn(x1634 : @kernel.Thm) -> @kernel.Thm raise {
      let y = x1634
      @drule.match_mp(y)(x)
    }), t1635)
  })
  let t1648 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1649 = @simp.rewrite_tac(@list.List([pneg_aux(), @poly.poly()]))
  let t1650 = @list.List([@tactics.strip_tac, @lists.list_induct_tac, @tactics.repeat_tac(@tactics.strip_tac), t1649, t1648, t1647, t1646, @rewrites.real_simp_tac, t1645, @rewrites.real_simp_tac, t1644, t1643, t1642, @rewrites.real_simp_tac, t1641, @rewrites.real_simp_tac, @tactics.ap_term_tac, t1640, t1639, @rewrites.real_simp_tac])
  poly_pneg_aux_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ k : Real, ∀ p : List[Real], ∀ n : Num, EVEN(n) → poly(p, -k) == poly(pneg_aux(n, p), k)"), t1650))
}

///|
let poly_pneg_aux_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_PNEG_AUX")

///|
/// `POLY_PNEG_AUX`
pub fn poly_pneg_aux() -> @kernel.Thm {
  poly_pneg_aux_c.get()
}

///|
/// POLY_PNEG
fn step_87() -> Unit raise {
  let t1654 = @simp.rewrite_tac(@list.List([@poly.poly()]))
  let t1655 = @tactics.disch_then(fn(x1651 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1652 = @tactics.subst1_tac(x1651)
    fn(x1653 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1652(x1653)
    }
  })
  let t1656 = @meson.asm_meson_tac(@list.List([poly_pneg_aux(), @arith.even()]))
  let t1657 = @rqe_tactics_ext.claim(@term_syntax.parse_term("poly(pneg_aux(0, CONS((h : Real), (t : List[Real]))), (x : Real)) == poly(CONS(h, t), -x)"))
  let t1658 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1659 = @simp.rewrite_tac(@list.List([pneg(), @poly.poly()]))
  let t1660 = @list.List([@lists.list_induct_tac, @simp.rewrite_tac(@list.List([pneg(), @poly.poly()])), t1659, t1658, t1657, t1656, t1655, t1654])
  poly_pneg_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], ∀ x : Real, poly(p, -x) == poly(pneg(p), x)"), t1660))
}

///|
let poly_pneg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_PNEG")

///|
/// `POLY_PNEG`
pub fn poly_pneg() -> @kernel.Thm {
  poly_pneg_c.get()
}

///|
/// DEGREE_0
fn step_88() -> Unit raise {
  let t1661 = @simp.rewrite_tac(@list.List([@poly.normalize(), @lists.length()]))
  let t1662 = @list.List([@simp.rewrite_tac(@list.List([@poly.degree()])), t1661, @int.arith_tac])
  degree_0_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("degree(NIL) == 0"), t1662))
}

///|
let degree_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DEGREE_0")

///|
/// `DEGREE_0`
pub fn degree_0() -> @kernel.Thm {
  degree_0_c.get()
}

///|
/// EVEN_ODD
fn step_89() -> Unit raise {
  let t1663 = @list.List([@simp.rewrite_tac(@list.List([@arith.even(), @arith.not_even()]))])
  even_odd_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ x : Num, EVEN(SUC(x)) == ODD(x)"), t1663))
}

///|
let even_odd_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EVEN_ODD")

///|
/// `EVEN_ODD`
pub fn even_odd() -> @kernel.Thm {
  even_odd_c.get()
}

///|
/// ODD_EVEN
fn step_90() -> Unit raise {
  let t1664 = @list.List([@simp.rewrite_tac(@list.List([@arith.odd(), @arith.not_odd()]))])
  odd_even_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ x : Num, ODD(SUC(x)) == EVEN(x)"), t1664))
}

///|
let odd_even_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ODD_EVEN")

///|
/// `ODD_EVEN`
pub fn odd_even() -> @kernel.Thm {
  odd_even_c.get()
}

///|
/// PNEG_CONS
fn step_91() -> Unit raise {
  let t1668 = @simp.rewrite_tac(@list.List([@equal.gsym(pneg())]))
  let t1669 = @simp.asm_rewrite_tac(@list.List([]))
  let t1670 = @tactics.then_tac(@tactics.pop_assum(fn(x1665 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1666 = @tactics.mp_tac(x1665)
    fn(x1667 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1666(x1667)
    }
  }), @tactics.strip_tac)
  let t1671 = @rqe_tactics_ext.rewrite_assums(@list_rewrites.list_rewrites().val)
  let t1672 = @simp.asm_rewrite_tac(@list.List([pneg(), pneg_aux()]))
  let t1673 = @rqe_tactics_ext.cases_on(@term_syntax.parse_term("(t : List[_]) == NIL"))
  let t1674 = @simp.rewrite_tac(@list.List([poly_pneg_aux_suc()]))
  let t1675 = @simp.once_rewrite_tac(@list.List([@equal.gsym(poly_pneg_neg())]))
  let t1676 = @list.List([@simp.rewrite_tac(@list.List([pneg(), pneg_aux()])), @rewrites.real_simp_tac, t1675, t1674, t1673, t1672, t1671, t1670, t1669, t1668])
  pneg_cons_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : _, pneg(CONS((h : Real), (t : List[Real]))) == CONS(h, poly_neg(pneg(t)))"), t1676))
}

///|
let pneg_cons_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PNEG_CONS")

///|
/// `PNEG_CONS`
pub fn pneg_cons() -> @kernel.Thm {
  pneg_cons_c.get()
}

///|
/// PNEG_NIL
fn step_92() -> Unit raise {
  let t1677 = @list.List([@tactics.then_tac(@lists.list_induct_tac, @meson.meson_tac(@list.List([pneg(), @lists.not_cons_nil(), pneg_aux()])))])
  pneg_nil_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], (pneg(p) == NIL) == (p == NIL)"), t1677))
}

///|
let pneg_nil_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PNEG_NIL")

///|
/// `PNEG_NIL`
pub fn pneg_nil() -> @kernel.Thm {
  pneg_nil_c.get()
}

///|
/// PNEG_AUX_NIL
fn step_93() -> Unit raise {
  let t1678 = @list.List([@tactics.then_tac(@lists.list_induct_tac, @meson.meson_tac(@list.List([pneg(), @lists.not_cons_nil(), pneg_aux()])))])
  pneg_aux_nil_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], ∀ n : Num, (pneg_aux(n, p) == NIL) == (p == NIL)"), t1678))
}

///|
let pneg_aux_nil_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PNEG_AUX_NIL")

///|
/// `PNEG_AUX_NIL`
pub fn pneg_aux_nil() -> @kernel.Thm {
  pneg_aux_nil_c.get()
}

///|
/// POLY_CMUL_NIL
fn step_94() -> Unit raise {
  let t1679 = @list.List([@tactics.then_tac(@lists.list_induct_tac, @meson.meson_tac(@list.List([@poly.poly_cmul(), @lists.not_cons_nil(), pneg_aux()])))])
  poly_cmul_nil_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], (poly_cmul((c : Real), p) == NIL) == (p == NIL)"), t1679))
}

///|
let poly_cmul_nil_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_CMUL_NIL")

///|
/// `POLY_CMUL_NIL`
pub fn poly_cmul_nil() -> @kernel.Thm {
  poly_cmul_nil_c.get()
}

///|
/// POLY_NEG_NIL
fn step_95() -> Unit raise {
  let t1680 = @list.List([@tactics.then_tac(@lists.list_induct_tac, @meson.meson_tac(@list.List([@poly.poly_neg(), @poly.poly_cmul(), @lists.not_cons_nil()])))])
  poly_neg_nil_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], (poly_neg(p) == NIL) == (p == NIL)"), t1680))
}

///|
let poly_neg_nil_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_NEG_NIL")

///|
/// `POLY_NEG_NIL`
pub fn poly_neg_nil() -> @kernel.Thm {
  poly_neg_nil_c.get()
}

///|
/// NEG_LAST
fn step_96() -> Unit raise {
  let t1684 = @meson.asm_meson_tac(@list.List([@poly.poly_neg()]))
  let t1685 = @simp.asm_simp_tac(@list.List([@rqe_list.last_cons()]))
  let t1686 = @meson.asm_meson_tac(@list.List([poly_cmul_nil()]))
  let t1687 = @rqe_tactics_ext.claim(@term_syntax.parse_term("!(poly_cmul(-real_of_num(1), (t : List[Real])) == NIL)"))
  let t1688 = @simp.asm_simp_tac(@list.List([@rqe_list.last_cons(), @poly.poly_neg(), @poly.poly_cmul()]))
  let t1689 = @tactics.pop_assum(fn(x1681 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x = x1681
    let t1683 = @tactics.assume_tac(x)
    @tactics.then_tac(@rqe_tactics_ext.rewrite_assums(@list.List([x])), t1683)
  })
  let t1690 = @simp.asm_rewrite_tac(@list.List([@poly.poly_neg(), @poly.poly_cmul(), @lists.last()]))
  let t1691 = @rqe_tactics_ext.cases_on(@term_syntax.parse_term("(t : List[_]) == NIL"))
  let t1692 = @tactics.disch_then(@rqe_tactics_ext.ignore_)
  let t1693 = @list.List([@lists.list_induct_tac, @simp.rewrite_tac(@list.List([])), t1692, t1691, t1690, @calc_rat.real_arith_tac, t1689, t1688, t1687, t1686, @tactics.strip_tac, t1685, t1684])
  neg_last_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], !(p == NIL) → LAST(poly_neg(p)) == -LAST(p)"), t1693))
}

///|
let neg_last_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NEG_LAST")

///|
/// `NEG_LAST`
pub fn neg_last() -> @kernel.Thm {
  neg_last_c.get()
}

///|
/// POLY_PNEG_LAST
fn step_97() -> Unit raise {
  let t1703 = @simp.asm_simp_tac(@list.List([neg_last(), pneg_nil()]))
  let t1704 = @simp.asm_simp_tac(@list.List([@rqe_list.last_cons()]))
  let t1705 = @meson.asm_meson_tac(@list.List([poly_neg_nil(), pneg_nil()]))
  let t1706 = @rqe_tactics_ext.claim(@term_syntax.parse_term("!(poly_neg(pneg((t : List[Real]))) == NIL)"))
  let t1707 = @simp.rewrite_tac(@list.List([pneg_cons()]))
  let t1708 = @simp.asm_simp_tac(@list.List([@rqe_list.last_cons()]))
  let t1709 = @tactics.disch_then(fn(x1700 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x_2 = x1700
    let t1702 = @tactics.assume_tac(x_2)
    @tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([x_2]))), t1702)
  })
  let t1710 = @meson.asm_meson_tac(@list.List([degree_cons(), @arith.add1(), @arith.add_sym()]))
  let t1711 = @rqe_tactics_ext.match_eq_mp_tac(odd_even())
  let t1712 = @rqe_tactics_ext.claim(@term_syntax.parse_term("EVEN(degree((t : List[Real])))"))
  let t1713 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1714 = @meson.asm_meson_tac(@list.List([]))
  let t1715 = @tactics.match_mp_tac(normal_tail())
  let t1716 = @rqe_tactics_ext.claim(@term_syntax.parse_term("normal((t : List[Real]))"))
  let t1717 = @meson.asm_meson_tac(@list.List([neg_last(), pneg_nil()]))
  let t1718 = @simp.asm_simp_tac(@list.List([@rqe_list.last_cons()]))
  let t1719 = @meson.asm_meson_tac(@list.List([poly_neg_nil(), pneg_nil()]))
  let t1720 = @rqe_tactics_ext.claim(@term_syntax.parse_term("!(poly_neg(pneg((t : List[Real]))) == NIL)"))
  let t1721 = @simp.rewrite_tac(@list.List([pneg_cons()]))
  let t1722 = @simp.asm_simp_tac(@list.List([@rqe_list.last_cons()]))
  let t1723 = @tactics.disch_then(fn(x1697 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x_1 = x1697
    let t1699 = @tactics.assume_tac(x_1)
    @tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([x_1]))), t1699)
  })
  let t1724 = @meson.asm_meson_tac(@list.List([degree_cons(), @arith.add1(), @arith.add_sym()]))
  let t1725 = @rqe_tactics_ext.match_eq_mp_tac(even_odd())
  let t1726 = @rqe_tactics_ext.claim(@term_syntax.parse_term("ODD(degree((t : List[Real])))"))
  let t1727 = @tactics.disch_then(fn(x1694 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x = x1694
    let t1696 = @tactics.assume_tac(x)
    @tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([x]))), t1696)
  })
  let t1728 = @meson.asm_meson_tac(@list.List([]))
  let t1729 = @tactics.match_mp_tac(normal_tail())
  let t1730 = @rqe_tactics_ext.claim(@term_syntax.parse_term("normal((t : List[Real]))"))
  let t1731 = @meson.asm_meson_tac(@list.List([degree_sing(), @arith.even(), @arith.not_even()]))
  let t1732 = @simp.asm_rewrite_tac(@list.List([@lists.last(), pneg(), pneg_aux()]))
  let t1733 = @rqe_tactics_ext.cases_on(@term_syntax.parse_term("(t : List[_]) == NIL"))
  let t1734 = @list.List([@lists.list_induct_tac, @simp.rewrite_tac(@list.List([normal()])), @tactics.strip_tac, t1733, t1732, @rewrites.real_simp_tac, t1731, t1730, t1729, t1728, t1727, @tactics.strip_tac, @tactics.strip_tac, t1726, t1725, t1724, t1723, t1722, t1721, t1720, t1719, @tactics.strip_tac, t1718, t1717, t1716, t1715, t1714, t1713, t1712, t1711, t1710, t1709, t1708, t1707, t1706, t1705, @tactics.strip_tac, t1704, t1703, @rewrites.real_simp_tac])
  poly_pneg_last_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], normal(p) → (EVEN(degree(p)) → LAST(p) == LAST(pneg(p))) && (ODD(degree(p)) → LAST(p) == -LAST(pneg(p)))"), t1734))
}

///|
let poly_pneg_last_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_PNEG_LAST")

///|
/// `POLY_PNEG_LAST`
pub fn poly_pneg_last() -> @kernel.Thm {
  poly_pneg_last_c.get()
}

///|
/// PNEG_AUX_LENGTH
fn step_98() -> Unit raise {
  let t1735 = @meson.asm_meson_tac(@list.List([]))
  let t1736 = @simp.rewrite_tac(@list.List([@lists.length(), pneg(), pneg_aux()]))
  let t1737 = @list.List([@lists.list_induct_tac, @simp.rewrite_tac(@list.List([@lists.length(), pneg(), pneg_aux()])), t1736, t1735])
  pneg_aux_length_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], ∀ n : Num, LENGTH(pneg_aux(n, p)) == LENGTH(p)"), t1737))
}

///|
let pneg_aux_length_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PNEG_AUX_LENGTH")

///|
/// `PNEG_AUX_LENGTH`
pub fn pneg_aux_length() -> @kernel.Thm {
  pneg_aux_length_c.get()
}

///|
/// PNEG_LENGTH
fn step_99() -> Unit raise {
  let t1738 = @meson.asm_meson_tac(@list.List([pneg_aux_length()]))
  let t1739 = @simp.rewrite_tac(@list.List([@lists.length(), pneg(), pneg_aux()]))
  let t1740 = @list.List([@lists.list_induct_tac, @simp.rewrite_tac(@list.List([@lists.length(), pneg(), pneg_aux()])), t1739, t1738])
  pneg_length_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], LENGTH(pneg(p)) == LENGTH(p)"), t1740))
}

///|
let pneg_length_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PNEG_LENGTH")

///|
/// `PNEG_LENGTH`
pub fn pneg_length() -> @kernel.Thm {
  pneg_length_c.get()
}

///|
/// LAST_PNEG_AUX_0
fn step_100() -> Unit raise {
  let t1745 = @meson.asm_meson_tac(@list.List([]))
  let t1746 = @simp.asm_simp_tac(@list.List([@rqe_list.last_cons()]))
  let t1747 = @meson.asm_meson_tac(@list.List([pneg_aux_nil()]))
  let t1748 = @rqe_tactics_ext.claim(@term_syntax.parse_term("!(pneg_aux(SUC((n : Num)), (t : List[Real])) == NIL)"))
  let t1749 = @simp.rewrite_tac(@list.List([pneg_aux()]))
  let t1750 = @simp.asm_simp_tac(@list.List([@rqe_list.last_cons()]))
  let t1751 = @meson.asm_meson_tac(@list.List([@realarith.real_entire()]))
  let t1752 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!(-real_of_num(1) == real_of_num(0))"))]))
  let t1744 = @term_syntax.parse_term("(n : Num)")
  let t1753 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("-real_of_num(1)"), t1744]), @analysis.pow_nz()))
  let t1754 = @tactics.disch_then(fn(x1741 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1742 = @tactics.subst1_tac(x1741)
    fn(x1743 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1742(x1743)
    }
  })
  let t1755 = @simp.asm_simp_tac(@list.List([@rqe_list.last_cons(), pneg(), pneg_aux()]))
  let t1756 = @simp.asm_rewrite_tac(@list.List([@lists.last(), pneg(), pneg_aux()]))
  let t1757 = @rqe_tactics_ext.cases_on(@term_syntax.parse_term("(t : List[_]) == NIL"))
  let t1758 = @tactics.disch_then(@rqe_tactics_ext.ignore_)
  let t1759 = @list.List([@lists.list_induct_tac, @simp.rewrite_tac(@list.List([])), @tactics.strip_tac, t1758, t1757, t1756, @rewrites.real_simp_tac, t1755, @rewrites.real_simp_tac, @tactics.eq_tac, t1754, @rewrites.real_simp_tac, @tactics.strip_tac, t1753, @rewrites.real_simp_tac, t1752, @tactics.strip_tac, t1751, t1750, t1749, t1748, t1747, @tactics.strip_tac, t1746, t1745])
  last_pneg_aux_0_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], ∀ n : Num, !(p == NIL) → (LAST(p) == real_of_num(0)) == (LAST(pneg_aux(n, p)) == real_of_num(0))"), t1759))
}

///|
let last_pneg_aux_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LAST_PNEG_AUX_0")

///|
/// `LAST_PNEG_AUX_0`
pub fn last_pneg_aux_0() -> @kernel.Thm {
  last_pneg_aux_0_c.get()
}

///|
/// LAST_PNEG_0
fn step_101() -> Unit raise {
  let t1760 = @list.List([@tactics.then_tac(@lists.list_induct_tac, @meson.meson_tac(@list.List([last_pneg_aux_0(), pneg()])))])
  last_pneg_0_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], ∀ n : _, !(p == NIL) → (LAST(p) == real_of_num(0)) == (LAST(pneg(p)) == real_of_num(0))"), t1760))
}

///|
let last_pneg_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LAST_PNEG_0")

///|
/// `LAST_PNEG_0`
pub fn last_pneg_0() -> @kernel.Thm {
  last_pneg_0_c.get()
}

///|
/// PNEG_LAST
fn step_102() -> Unit raise {
  let t1767 = @meson.asm_meson_tac(@list.List([last_pneg_0()]))
  let t1768 = @simp.asm_rewrite_tac(@list.List([]))
  let t1769 = @meson.asm_meson_tac(@list.List([@rqe_list.length_0()]))
  let t1770 = @tactics.then_tac(@tactics.pop_assum(fn(x1764 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1765 = @tactics.mp_tac(x1764)
    fn(x1766 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1765(x1766)
    }
  }), @int.arith_tac)
  let t1771 = @rqe_tactics_ext.claim(@term_syntax.parse_term("LENGTH((p : List[_])) == 0"))
  let t1772 = @tactics.then_tac(@tactics.pop_assum(fn(x1761 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1762 = @tactics.mp_tac(x1761)
    fn(x1763 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1762(x1763)
    }
  }), @tactics.strip_tac)
  let t1773 = @rqe_tactics_ext.rewrite_assums(@list.List([normal_id(), @class.de_morgan_thm()]))
  let t1774 = @meson.asm_meson_tac(@rewrites.real_rewrites().val)
  let t1775 = @meson.asm_meson_tac(@list.List([]))
  let t1776 = @tactics.disj_cases_tac(@bool.ispec(@term_syntax.parse_term("degree((p : List[Real]))"), @arith.even_or_odd()))
  let t1777 = @simp.asm_rewrite_tac(@list.List([]))
  let t1778 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(p : List[Real])"), poly_pneg_last()))
  let t1779 = @rqe_tactics_ext.cases_on(@term_syntax.parse_term("normal((p : List[Real]))"))
  let t1780 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t1779, t1778, t1777, @tactics.strip_tac, t1776, t1775, t1774, t1773, t1772, t1771, t1770, t1769, t1768, @tactics.disj1_tac, t1767])
  pneg_last_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], !(p == NIL) → LAST(pneg(p)) == LAST(p) || LAST(pneg(p)) == -LAST(p)"), t1780))
}

///|
let pneg_last_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PNEG_LAST")

///|
/// `PNEG_LAST`
pub fn pneg_last() -> @kernel.Thm {
  pneg_last_c.get()
}

///|
/// NORMAL_PNEG
fn step_103() -> Unit raise {
  let t1787 = @tactics.then_tac(@tactics.every_assum(fn(x1784 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1785 = @tactics.mp_tac(x1784)
    fn(x1786 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1785(x1786)
    }
  }), @calc_rat.real_arith_tac)
  let t1788 = @simp.asm_rewrite_tac(@list.List([]))
  let t1789 = @meson.asm_meson_tac(@list.List([@rqe_list.length_nz(), pneg_length()]))
  let t1790 = @rqe_tactics_ext.claim(@term_syntax.parse_term("!((p : List[_]) == NIL)"))
  let t1791 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(p : List[Real])"), pneg_last()))
  let t1792 = @simp.asm_rewrite_tac(@list.List([]))
  let t1793 = @simp.once_rewrite_tac(@list.List([@equal.gsym(pneg_length())]))
  let t1794 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1795 = @tactics.then_tac(@tactics.every_assum(fn(x1781 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1782 = @tactics.mp_tac(x1781)
    fn(x1783 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1782(x1783)
    }
  }), @calc_rat.real_arith_tac)
  let t1796 = @simp.asm_rewrite_tac(@list.List([]))
  let t1797 = @meson.asm_meson_tac(@list.List([@rqe_list.length_nz()]))
  let t1798 = @rqe_tactics_ext.claim(@term_syntax.parse_term("!((p : List[_]) == NIL)"))
  let t1799 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(p : List[Real])"), pneg_last()))
  let t1800 = @meson.asm_meson_tac(@list.List([pneg_length()]))
  let t1801 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1802 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1803 = @list.List([@simp.rewrite_tac(@list.List([normal_id()])), t1802, @tactics.eq_tac, t1801, t1800, t1799, t1798, t1797, @tactics.strip_tac, t1796, t1795, t1794, t1793, t1792, t1791, t1790, t1789, @tactics.strip_tac, t1788, t1787])
  normal_pneg_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], normal(p) == normal(pneg(p))"), t1803))
}

///|
let normal_pneg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NORMAL_PNEG")

///|
/// `NORMAL_PNEG`
pub fn normal_pneg() -> @kernel.Thm {
  normal_pneg_c.get()
}

///|
/// PNEG_AUX_NORMALIZE_LENGTH
fn step_104() -> Unit raise {
  let t1806 = @meson.asm_meson_tac(@list.List([@rqe_list.length_0()]))
  let t1807 = @meson.asm_meson_tac(@list.List([@rqe_list.length_0()]))
  let t1808 = @meson.asm_meson_tac(@list.List([@realarith.real_entire()]))
  let t1809 = @tactics.match_mp_tac(@real.real_pow_nz())
  let t1810 = @rqe_tactics_ext.claim(@term_syntax.parse_term("!(pow(-real_of_num(1), (n : Num)) == real_of_num(0))"))
  let t1811 = @meson.asm_meson_tac(@list.List([@rqe_list.length_0()]))
  let t1812 = @meson.asm_meson_tac(@list.List([@realarith.real_entire()]))
  let t1813 = @tactics.match_mp_tac(@real.real_pow_nz())
  let t1814 = @rqe_tactics_ext.claim(@term_syntax.parse_term("!(pow(-real_of_num(1), (n : Num)) == real_of_num(0))"))
  let t1804 = @tactics.try_tac(@simp.asm_simp_tac(@list_rewrites.list_rewrites().val))
  let t1815 = @tactics.then_tac(@tactics.repeat_tac(@class.cond_cases_tac), t1804)
  let t1816 = @simp.rewrite_tac(@list.List([@poly.normalize(), @lists.length(), pneg(), pneg_aux()]))
  let t1817 = @list.List([@lists.list_induct_tac, @simp.rewrite_tac(@list.List([@poly.normalize(), @lists.length(), pneg_aux()])), t1816, @tactics.strip_tac, t1815, @rqe_tactics_ext.label_all_tac, (x1805 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @rqe_tactics_ext.keep(@list.List(["Z-2", "Z-0"]), x1805), t1814, t1813, @calc_rat.real_arith_tac, @tactics.strip_tac, t1812, t1811, t1810, t1809, @calc_rat.real_arith_tac, @tactics.strip_tac, t1808, t1807, t1806])
  pneg_aux_normalize_length_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], ∀ n : Num, LENGTH(normalize(pneg_aux(n, p))) == LENGTH(normalize(p))"), t1817))
}

///|
let pneg_aux_normalize_length_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PNEG_AUX_NORMALIZE_LENGTH")

///|
/// `PNEG_AUX_NORMALIZE_LENGTH`
pub fn pneg_aux_normalize_length() -> @kernel.Thm {
  pneg_aux_normalize_length_c.get()
}

///|
/// PNEG_NORMALIZE_LENGTH
fn step_105() -> Unit raise {
  let t1818 = @meson.asm_meson_tac(@list.List([pneg_aux_normalize_length(), pneg(), pneg_aux()]))
  let t1819 = @list.List([@lists.list_induct_tac, @simp.rewrite_tac(@list.List([pneg()])), t1818])
  pneg_normalize_length_v1_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], ∀ n : _, LENGTH(normalize(pneg(p))) == LENGTH(normalize(p))"), t1819))
}

///|
let pneg_normalize_length_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PNEG_NORMALIZE_LENGTH")

///|
/// `PNEG_NORMALIZE_LENGTH`
pub fn pneg_normalize_length_v1() -> @kernel.Thm {
  pneg_normalize_length_v1_c.get()
}

///|
/// DEGREE_PNEG
fn step_106() -> Unit raise {
  let t1820 = @meson.asm_meson_tac(@list.List([pneg_normalize_length_v1()]))
  let t1821 = @list.List([@simp.rewrite_tac(@list.List([@poly.degree()])), t1820])
  degree_pneg_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], degree(pneg(p)) == degree(p)"), t1821))
}

///|
let degree_pneg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DEGREE_PNEG")

///|
/// `DEGREE_PNEG`
pub fn degree_pneg() -> @kernel.Thm {
  degree_pneg_c.get()
}

///|
/// PNEG_SING
fn step_107() -> Unit raise {
  let t1828 = @meson.asm_meson_tac(@list.List([pneg_aux()]))
  let t1829 = @simp.rewrite_tac(@list.List([pneg(), pneg_aux()]))
  let t1830 = @meson.asm_meson_tac(@list.List([pneg_aux_nil()]))
  let t1831 = @simp.rewrite_tac(@list.List([pneg(), pneg_aux()]))
  let t1832 = @tactics.pop_assum(fn(x1825 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1826 = @tactics.mp_tac(x1825)
    fn(x1827 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1826(x1827)
    }
  })
  let t1833 = @meson.meson_tac(@list.List([]))
  let t1834 = @tactics.pop_assum(fn(x1822 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1823 = @tactics.mp_tac(x1822)
    fn(x1824 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1823(x1824)
    }
  })
  let t1835 = @rqe_tactics_ext.rewrite_assums(@list.List([pneg(), pneg_aux()]))
  let t1836 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1837 = @list.List([@lists.list_induct_tac, @simp.rewrite_tac(@list.List([pneg(), pneg_aux()])), @tactics.eq_tac, t1836, @list_rewrites.list_simp_tac, @tactics.strip_tac, t1835, t1834, @rewrites.real_simp_tac, @list_rewrites.list_simp_tac, t1833, t1832, t1831, @list_rewrites.list_simp_tac, t1830, t1829, @rewrites.real_simp_tac, @list_rewrites.list_simp_tac, @tactics.strip_tac, t1828])
  pneg_sing_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], (pneg(p) == [(x : Real)]) == (p == [x])"), t1837))
}

///|
let pneg_sing_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PNEG_SING")

///|
/// `PNEG_SING`
pub fn pneg_sing() -> @kernel.Thm {
  pneg_sing_c.get()
}

///|
/// PNEG_NONCONSTANT
fn step_108() -> Unit raise {
  let t1842 = @meson.asm_meson_tac(@list.List([pneg_sing()]))
  let t1843 = @meson.asm_meson_tac(@list.List([normal_pneg()]))
  let t1844 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1845 = @meson.meson_tac(@list.List([]))
  let t1846 = @tactics.pop_assum(fn(x1839 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1840 = @tactics.mp_tac(x1839)
    fn(x1841 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1840(x1841)
    }
  })
  let t1847 = @rqe_tactics_ext.rewrite_assums(@list.List([pneg(), pneg_aux()]))
  let t1848 = @tactics.pop_assum(fn(x1838 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @rqe_tactics_ext.rewrite_assums(@rqe_lib.list(x1838))
  })
  let t1849 = @meson.asm_meson_tac(@list.List([normal_pneg()]))
  let t1850 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1851 = @tactics.then_tac(@tactics.strip_tac, @tactics.eq_tac)
  let t1852 = @list.List([@simp.rewrite_tac(@list.List([nonconstant()])), t1851, t1850, t1849, t1848, t1847, t1846, @rewrites.real_simp_tac, t1845, t1844, t1843, t1842])
  pneg_nonconstant_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], nonconstant(pneg(p)) == nonconstant(p)"), t1852))
}

///|
let pneg_nonconstant_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PNEG_NONCONSTANT")

///|
/// `PNEG_NONCONSTANT`
pub fn pneg_nonconstant() -> @kernel.Thm {
  pneg_nonconstant_c.get()
}

///|
/// LAST_UNBB_EVEN_NEG
fn step_109() -> Unit raise {
  let t1853 = @meson.asm_meson_tac(@list.List([poly_pneg_last(), nonconstant()]))
  let t1854 = @simp.asm_rewrite_tac(@list.List([pneg_nonconstant()]))
  let t1855 = @tactics.match_mp_tac(last_unb_neg())
  let t1856 = @simp.rewrite_tac(@list.List([poly_pneg()]))
  let t1857 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t1856, t1855, t1854, t1853])
  last_unbb_even_neg_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], nonconstant(p) && EVEN(degree(p)) && LAST(p) < real_of_num(0) → mono_unbounded_below((n : Num) => poly(p, -real_of_num(n)))"), t1857))
}

///|
let last_unbb_even_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LAST_UNBB_EVEN_NEG")

///|
/// `LAST_UNBB_EVEN_NEG`
pub fn last_unbb_even_neg() -> @kernel.Thm {
  last_unbb_even_neg_c.get()
}

///|
/// POLY_PNEG_LAST2
fn step_110() -> Unit raise {
  let t1858 = @meson.asm_meson_tac(@list.List([poly_pneg_last(), @int.arith_rule(@term_syntax.parse_term("(-(x : Real) == (y : Real)) == (x == -y)"))]))
  let t1859 = @meson.asm_meson_tac(@list.List([poly_pneg_last()]))
  let t1860 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t1859, t1858])
  poly_pneg_last2_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], normal(p) → (EVEN(degree(p)) → LAST(pneg(p)) == LAST(p)) && (ODD(degree(p)) → LAST(pneg(p)) == -LAST(p))"), t1860))
}

///|
let poly_pneg_last2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_PNEG_LAST2")

///|
/// `POLY_PNEG_LAST2`
pub fn poly_pneg_last2() -> @kernel.Thm {
  poly_pneg_last2_c.get()
}

///|
/// LAST_UNB_ODD_NEG
fn step_111() -> Unit raise {
  let t1867 = @tactics.then_tac(@tactics.pop_assum(fn(x1864 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1865 = @tactics.mp_tac(x1864)
    fn(x1866 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1865(x1866)
    }
  }), @calc_rat.real_arith_tac)
  let t1868 = @tactics.disch_then(fn(x1861 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1862 = @tactics.subst1_tac(x1861)
    fn(x1863 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1862(x1863)
    }
  })
  let t1869 = @meson.asm_meson_tac(@list.List([poly_pneg_last2(), nonconstant()]))
  let t1870 = @rqe_tactics_ext.claim(@term_syntax.parse_term("LAST(pneg((p : List[Real]))) == -LAST(p)"))
  let t1871 = @simp.asm_rewrite_tac(@list.List([pneg_nonconstant()]))
  let t1872 = @tactics.match_mp_tac(last_unb())
  let t1873 = @simp.rewrite_tac(@list.List([poly_pneg()]))
  let t1874 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t1873, t1872, t1871, t1870, t1869, t1868, t1867])
  last_unb_odd_neg_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], nonconstant(p) && ODD(degree(p)) && LAST(p) < real_of_num(0) → mono_unbounded_above((n : Num) => poly(p, -real_of_num(n)))"), t1874))
}

///|
let last_unb_odd_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LAST_UNB_ODD_NEG")

///|
/// `LAST_UNB_ODD_NEG`
pub fn last_unb_odd_neg() -> @kernel.Thm {
  last_unb_odd_neg_c.get()
}

///|
/// LAST_UNB_EVEN_POS
fn step_112() -> Unit raise {
  let t1875 = @meson.asm_meson_tac(@list.List([poly_pneg_last2(), nonconstant()]))
  let t1876 = @simp.asm_rewrite_tac(@list.List([pneg_nonconstant()]))
  let t1877 = @tactics.match_mp_tac(last_unb())
  let t1878 = @simp.rewrite_tac(@list.List([poly_pneg()]))
  let t1879 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t1878, t1877, t1876, t1875])
  last_unb_even_pos_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], nonconstant(p) && EVEN(degree(p)) && real_of_num(0) < LAST(p) → mono_unbounded_above((n : Num) => poly(p, -real_of_num(n)))"), t1879))
}

///|
let last_unb_even_pos_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LAST_UNB_EVEN_POS")

///|
/// `LAST_UNB_EVEN_POS`
pub fn last_unb_even_pos() -> @kernel.Thm {
  last_unb_even_pos_c.get()
}

///|
/// LAST_UNB_ODD_POS
fn step_113() -> Unit raise {
  let t1886 = @tactics.then_tac(@tactics.pop_assum(fn(x1883 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1884 = @tactics.mp_tac(x1883)
    fn(x1885 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1884(x1885)
    }
  }), @calc_rat.real_arith_tac)
  let t1887 = @tactics.disch_then(fn(x1880 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1881 = @tactics.subst1_tac(x1880)
    fn(x1882 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1881(x1882)
    }
  })
  let t1888 = @meson.asm_meson_tac(@list.List([poly_pneg_last2(), nonconstant()]))
  let t1889 = @rqe_tactics_ext.claim(@term_syntax.parse_term("LAST(pneg((p : List[Real]))) == -LAST(p)"))
  let t1890 = @simp.asm_rewrite_tac(@list.List([pneg_nonconstant()]))
  let t1891 = @tactics.match_mp_tac(last_unb_neg())
  let t1892 = @simp.rewrite_tac(@list.List([poly_pneg()]))
  let t1893 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t1892, t1891, t1890, t1889, t1888, t1887, t1886])
  last_unb_odd_pos_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], nonconstant(p) && ODD(degree(p)) && real_of_num(0) < LAST(p) → mono_unbounded_below((n : Num) => poly(p, -real_of_num(n)))"), t1893))
}

///|
let last_unb_odd_pos_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LAST_UNB_ODD_POS")

///|
/// `LAST_UNB_ODD_POS`
pub fn last_unb_odd_pos() -> @kernel.Thm {
  last_unb_odd_pos_c.get()
}

///|
/// PNEG_NORMALIZE_LENGTH
fn step_114() -> Unit raise {
  let t1894 = @meson.asm_meson_tac(@list.List([pneg_aux_normalize_length(), pneg(), pneg_aux()]))
  let t1895 = @list.List([@lists.list_induct_tac, @simp.rewrite_tac(@list.List([pneg()])), t1894])
  pneg_normalize_length_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], ∀ n : _, LENGTH(normalize(pneg(p))) == LENGTH(normalize(p))"), t1895))
}

///|
let pneg_normalize_length_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PNEG_NORMALIZE_LENGTH")

///|
/// `PNEG_NORMALIZE_LENGTH`
pub fn pneg_normalize_length() -> @kernel.Thm {
  pneg_normalize_length_c.get()
}

///|
/// POLY_DIFF_AUX_NORMAL
fn step_115() -> Unit raise {
  let t1900 = @meson.asm_meson_tac(@list.List([@poly.poly_diff_aux(), @lists.not_cons_nil(), @lists.list_cases()]))
  let t1901 = @simp.asm_rewrite_tac(@list.List([]))
  let t1902 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("real_of_num((n : Num)) * (h : Real)"))
  let t1903 = @tactics.match_mp_tac(normal_tail())
  let t1904 = @simp.asm_rewrite_tac(@list.List([]))
  let t1905 = @tactics.disch_then(fn(x1896 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x = x1896
    @tactics.first_assum(fn(x1898 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let y = x1898
      @tactics.mp_tac(@drule.match_mp(y)(x))
    })
  })
  let t1906 = @tactics.mp_tac(@int.arith_rule(@term_syntax.parse_term("!(SUC((n : Num)) == 0)")))
  let t1907 = @tactics.match_mp_tac(normal_cons())
  let t1908 = @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!(SUC((x : Num)) == 0)"))]))
  let t1909 = @tactics.match_mp_tac(normal_cons())
  let t1910 = @meson.asm_meson_tac(@list.List([normal_tail()]))
  let t1911 = @rqe_tactics_ext.claim(@term_syntax.parse_term("normal((t : List[Real]))"))
  let t1912 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1913 = @meson.asm_meson_tac(@list.List([@realarith.real_entire(), @analysis.real_inj(), @poly.normalize()]))
  let t1914 = @meson.asm_meson_tac(@list.List([@poly.normalize()]))
  let t1915 = @rqe_tactics_ext.claim(@term_syntax.parse_term("!(real_of_num((n : Num)) * (h : Real) == real_of_num(0))"))
  let t1916 = @simp.rewrite_tac(@list.List([normalize_sing()]))
  let t1917 = @simp.asm_rewrite_tac(@list.List([@lists.not_cons_nil()]))
  let t1918 = @meson.asm_meson_tac(@list.List([@lists.not_cons_nil()]))
  let t1919 = @simp.asm_rewrite_tac(@list.List([]))
  let t1920 = @meson.asm_meson_tac(@list.List([@realarith.real_entire(), @analysis.real_inj()]))
  let t1921 = @meson.asm_meson_tac(@list.List([normal(), @poly.normalize()]))
  let t1922 = @rqe_tactics_ext.claim(@term_syntax.parse_term("!((h : Real) == real_of_num(0))"))
  let t1923 = @simp.rewrite_tac(@list.List([@poly.normalize()]))
  let t1924 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1925 = @simp.rewrite_tac(@list.List([normal()]))
  let t1926 = @simp.asm_rewrite_tac(@list.List([@poly.poly_diff_aux()]))
  let t1927 = @rqe_tactics_ext.cases_on(@term_syntax.parse_term("(t : List[_]) == NIL"))
  let t1928 = @simp.rewrite_tac(@list.List([@poly.poly_diff_aux()]))
  let t1929 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1930 = @list.List([@lists.list_induct_tac, @simp.rewrite_tac(@list.List([normal(), @poly.poly_diff_aux()])), t1929, t1928, t1927, t1926, t1925, @tactics.eq_tac, t1924, t1923, @class.cond_cases_tac, t1922, t1921, @tactics.strip_tac, t1920, t1919, t1918, @tactics.strip_tac, t1917, t1916, t1915, t1914, t1913, @tactics.eq_tac, t1912, t1911, t1910, @tactics.strip_tac, t1909, t1908, @tactics.strip_tac, t1907, t1906, t1905, @tactics.strip_tac, t1904, t1903, t1902, t1901, t1900])
  poly_diff_aux_normal_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], ∀ n : Num, !(n == 0) → normal(p) == normal(poly_diff_aux(n, p))"), t1930))
}

///|
let poly_diff_aux_normal_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_DIFF_AUX_NORMAL")

///|
/// `POLY_DIFF_AUX_NORMAL`
pub fn poly_diff_aux_normal() -> @kernel.Thm {
  poly_diff_aux_normal_c.get()
}

///|
/// POLY_DIFF_NORMAL
fn step_116() -> Unit raise {
  let t1931 = @meson.asm_meson_tac(@list.List([normal(), @poly.poly_diff(), @poly.poly_diff_aux(), poly_diff_aux_normal(), @int.arith_rule(@term_syntax.parse_term("!(1 == 0)"))]))
  let t1932 = @meson.asm_meson_tac(@list.List([normal()]))
  let t1933 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(h : Real)"))
  let t1934 = @tactics.match_mp_tac(normal_tail())
  let t1935 = @rqe_tactics_ext.claim(@term_syntax.parse_term("normal((t : List[Real]))"))
  let t1936 = @simp.rewrite_tac(@list.List([nonconstant()]))
  let t1937 = @simp.rewrite_tac(@list.List([@poly.poly_diff(), @lists.not_cons_nil(), @lists.tl()]))
  let t1938 = @list.List([@lists.list_induct_tac, @meson.asm_meson_tac(@list.List([normal(), @poly.poly_diff(), @poly.poly_diff_aux(), poly_diff_aux_normal(), @int.arith_rule(@term_syntax.parse_term("!(1 == 0)")), nonconstant()])), t1937, t1936, @tactics.strip_tac, t1935, t1934, t1933, t1932, @tactics.strip_tac, t1931])
  poly_diff_normal_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], nonconstant(p) → normal(poly_diff(p))"), t1938))
}

///|
let poly_diff_normal_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_DIFF_NORMAL")

///|
/// `POLY_DIFF_NORMAL`
pub fn poly_diff_normal() -> @kernel.Thm {
  poly_diff_normal_c.get()
}

///|
/// POLY_DIFF_AUX_NORMAL2
fn step_117() -> Unit raise {
  let t1939 = @list.List([@meson.meson_tac(@list.List([poly_diff_aux_normal()]))])
  poly_diff_aux_normal2_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], ∀ n : Num, !(n == 0) → normal(poly_diff_aux(n, p)) == normal(p)"), t1939))
}

///|
let poly_diff_aux_normal2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_DIFF_AUX_NORMAL2")

///|
/// `POLY_DIFF_AUX_NORMAL2`
pub fn poly_diff_aux_normal2() -> @kernel.Thm {
  poly_diff_aux_normal2_c.get()
}

///|
/// POLY_DIFF_AUX_DEGREE
fn step_118() -> Unit raise {
  let t1940 = @meson.asm_meson_tac(@list.List([]))
  let t1941 = @tactics.match_mp_tac(normal_tail())
  let t1942 = @tactics.first_assum(@tactics.match_mp_tac)
  let t1943 = @simp.asm_simp_tac(@list.List([degree_cons()]))
  let t1944 = @simp.asm_rewrite_tac(@list.List([]))
  let t1945 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(h : Real)"))
  let t1946 = @simp.asm_rewrite_tac(@list.List([]))
  let t1947 = @tactics.match_mp_tac(normal_tail())
  let t1948 = @simp.asm_simp_tac(@list.List([poly_diff_aux_normal2(), @nums.not_suc()]))
  let t1949 = @rqe_tactics_ext.claim(@term_syntax.parse_term("normal(poly_diff_aux(SUC((m : Num)), (t : List[Real])))"))
  let t1950 = @simp.asm_rewrite_tac(@list.List([]))
  let t1951 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(h : Real)"))
  let t1952 = @simp.asm_rewrite_tac(@list.List([]))
  let t1953 = @tactics.match_mp_tac(normal_tail())
  let t1954 = @simp.asm_simp_tac(@list.List([poly_diff_aux_normal2(), @nums.not_suc()]))
  let t1955 = @rqe_tactics_ext.claim(@term_syntax.parse_term("normal(poly_diff_aux(SUC((n : Num)), (t : List[Real])))"))
  let t1956 = @simp.asm_rewrite_tac(@list.List([@poly.poly_diff_aux(), degree_sing()]))
  let t1957 = @rqe_tactics_ext.cases_on(@term_syntax.parse_term("(t : List[_]) == NIL"))
  let t1958 = @simp.rewrite_tac(@list.List([@poly.poly_diff_aux()]))
  let t1959 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1960 = @list.List([@lists.list_induct_tac, @simp.rewrite_tac(@list.List([@poly.poly_diff_aux()])), t1959, t1958, t1957, t1956, t1955, t1954, t1953, t1952, t1951, t1950, @tactics.strip_tac, t1949, t1948, t1947, t1946, t1945, t1944, @tactics.strip_tac, t1943, @tactics.ap_term_tac, t1942, @tactics.strip_tac, @int.arith_tac, @tactics.strip_tac, @int.arith_tac, t1941, t1940])
  poly_diff_aux_degree_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], ∀ m : Num, ∀ n : Num, !(n == 0) && !(m == 0) && normal(p) → degree(poly_diff_aux(n, p)) == degree(poly_diff_aux(m, p))"), t1960))
}

///|
let poly_diff_aux_degree_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_DIFF_AUX_DEGREE")

///|
/// `POLY_DIFF_AUX_DEGREE`
pub fn poly_diff_aux_degree() -> @kernel.Thm {
  poly_diff_aux_degree_c.get()
}

///|
/// poly_diff_aux_odd
fn step_119() -> Unit raise {
  let t1974 = @meson.asm_meson_tac(@list.List([poly_diff_aux_degree()]))
  let t1975 = @simp.asm_simp_tac(@list.List([@arith.even(), @arith.odd()]))
  let t1976 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.add1())]))
  let t1977 = @simp.once_rewrite_tac(@list.List([@arith.add_sym()]))
  let t1978 = @meson.asm_meson_tac(@list.List([nonconstant()]))
  let t1979 = @rqe_tactics_ext.claim(@term_syntax.parse_term("nonconstant((t : List[Real]))"))
  let t1980 = @simp.asm_simp_tac(@list.List([degree_cons()]))
  let t1981 = @simp.asm_rewrite_tac(@list.List([]))
  let t1982 = @simp.asm_rewrite_tac(@list.List([@poly.normalize(), @lists.not_cons_nil(), @lists.length()]))
  let t1983 = @simp.rewrite_tac(@list.List([@poly.degree()]))
  let t1984 = @rqe_tactics_ext.claim(@term_syntax.parse_term("degree([real_of_num((n : Num)) * (h : Real), real_of_num(SUC(n)) * (x : Real)]) == 1"))
  let t1985 = @meson.asm_meson_tac(@list.List([normal(), @poly.normalize(), @realarith.real_entire(), @int.arith_rule(@term_syntax.parse_term("!(SUC((n : Num)) == 0)")), @analysis.real_inj()]))
  let t1986 = @rqe_tactics_ext.claim(@term_syntax.parse_term("!(real_of_num(SUC((n : Num))) * (x : Real) == real_of_num(0))"))
  let t1987 = @simp.asm_rewrite_tac(@list.List([@poly.poly_diff_aux()]))
  let t1988 = @simp.asm_rewrite_tac(@list.List([]))
  let t1989 = @simp.rewrite_tac(@list.List([normal()]))
  let t1990 = @tactics.disch_then(fn(x1971 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x_1 = x1971
    let t1973 = @tactics.mp_tac(x_1)
    @tactics.then_tac(@tactics.assume_tac(x_1), t1973)
  })
  let t1991 = @meson.asm_meson_tac(@list.List([normal(), @poly.normalize()]))
  let t1992 = @rqe_tactics_ext.claim(@term_syntax.parse_term("normal([(h : Real), (x : Real)])"))
  let t1993 = @simp.rewrite_tac(@list.List([@poly.degree()]))
  let t1994 = @meson.asm_meson_tac(@list.List([@rqe_list.length_pair()]))
  let t1995 = @rqe_tactics_ext.claim(@term_syntax.parse_term("LENGTH([(h : _), (x : _)]) == 2"))
  let t1996 = @tactics.disch_then(fn(x1968 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1969 = @tactics.subst1_tac(x1968)
    fn(x1970 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1969(x1970)
    }
  })
  let t1997 = @meson.asm_meson_tac(@list.List([normal()]))
  let t1998 = @rqe_tactics_ext.claim(@term_syntax.parse_term("normalize([(h : Real), (x : Real)]) == [h, x]"))
  let t1999 = @rqe_tactics_ext.claim(@term_syntax.parse_term("degree([(h : Real), (x : Real)]) == 1"))
  let t2000 = @meson.asm_meson_tac(@list.List([normal(), @poly.normalize()]))
  let t2001 = @rqe_tactics_ext.claim(@term_syntax.parse_term("!((x : Real) == real_of_num(0))"))
  let t1967 = @simp.asm_rewrite_tac(@list.List([]))
  let t2002 = @tactics.then_tac(@tactics.then_tac(@tactics.pop_assum(fn(x1964 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1965 = @tactics.mp_tac(x1964)
    fn(x1966 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1965(x1966)
    }
  }), @tactics.strip_tac), t1967)
  let t2003 = @rqe_tactics_ext.cases_on(@term_syntax.parse_term("∃ x : _, (t : List[_]) == [x]"))
  let t2004 = @meson.asm_meson_tac(@list.List([nonconstant(), normal(), poly_diff_aux_normal(), @nums.not_suc()]))
  let t2005 = @rqe_tactics_ext.claim(@term_syntax.parse_term("normal(poly_diff_aux(SUC((n : Num)), (t : List[Real])))"))
  let t2006 = @meson.asm_meson_tac(@list.List([normal_tail()]))
  let t2007 = @rqe_tactics_ext.claim(@term_syntax.parse_term("normal((t : List[Real]))"))
  let t2008 = @simp.rewrite_tac(@list.List([@poly.poly_diff_aux()]))
  let t2009 = @meson.asm_meson_tac(@list.List([nonconstant(), normal()]))
  let t2010 = @rqe_tactics_ext.cases_on(@term_syntax.parse_term("(t : List[_]) == NIL"))
  let t2011 = @simp.rewrite_tac(@list.List([nonconstant()]))
  let t2012 = @tactics.disch_then(fn(x1961 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x = x1961
    let t1963 = @tactics.mp_tac(x)
    @tactics.then_tac(@tactics.assume_tac(x), t1963)
  })
  let t2013 = @list.List([@lists.list_induct_tac, @simp.rewrite_tac(@list.List([normal(), nonconstant()])), @tactics.strip_tac, t2012, t2011, @tactics.strip_tac, t2010, t2009, t2008, t2007, t2006, @tactics.strip_tac, t2005, t2004, @tactics.strip_tac, t2003, t2002, t2001, t2000, @tactics.strip_tac, t1999, t1998, t1997, t1996, t1995, t1994, @tactics.strip_tac, t1993, t1992, t1991, t1990, t1989, @tactics.strip_tac, t1988, @int.arith_tac, @tactics.strip_tac, t1987, t1986, t1985, @tactics.strip_tac, t1984, t1983, t1982, @int.arith_tac, @tactics.strip_tac, t1981, t1980, t1979, t1978, @tactics.strip_tac, t1977, t1976, t1975, t1974])
  poly_diff_aux_odd_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], ∀ n : Num, nonconstant(p) → EVEN(degree(p)) == EVEN(degree(poly_diff_aux(n, p))) && ODD(degree(p)) == ODD(degree(poly_diff_aux(n, p)))"), t2013))
}

///|
let poly_diff_aux_odd_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("poly_diff_aux_odd")

///|
/// `poly_diff_aux_odd`
pub fn poly_diff_aux_odd() -> @kernel.Thm {
  poly_diff_aux_odd_c.get()
}

///|
/// poly_diff_parity
fn step_120() -> Unit raise {
  let t2024 = @meson.asm_meson_tac(@list.List([poly_diff_aux_degree(), @arith.one(), @nums.not_suc()]))
  let t2025 = @meson.asm_meson_tac(@list.List([poly_diff_aux_normal2(), @arith.one(), @nums.not_suc()]))
  let t2026 = @rqe_tactics_ext.claim(@term_syntax.parse_term("normal(poly_diff_aux(1, (t' : List[Real])))"))
  let t2027 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.add1()), @arith.even(), @arith.odd()]))
  let t2028 = @simp.once_rewrite_tac(@list.List([@arith.add_sym()]))
  let t2029 = @simp.asm_simp_tac(@list.List([degree_cons()]))
  let t2030 = @meson.asm_meson_tac(@list.List([poly_diff_aux_normal2(), @nums.not_suc()]))
  let t2031 = @rqe_tactics_ext.claim(@term_syntax.parse_term("normal(poly_diff_aux(SUC(1), (t' : List[Real])))"))
  let t2032 = @meson.asm_meson_tac(@list.List([nonconstant(), normal_tail(), normal()]))
  let t2033 = @rqe_tactics_ext.claim(@term_syntax.parse_term("normal((t' : List[Real]))"))
  let t2034 = @simp.rewrite_tac(@list.List([@poly.poly_diff_aux()]))
  let t2035 = @rqe_tactics_ext.rewrite_assums(@list.List([@poly.poly_diff(), @lists.not_cons_nil(), @lists.tl()]))
  let t2036 = @tactics.pop_assum(fn(x2020 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x_1 = x2020
    let t2023 = @tactics.assume_tac(x_1)
    let t2022 = @simp.rewrite_tac(@list.List([x_1]))
    @tactics.then_tac(@tactics.then_tac(@rqe_tactics_ext.rewrite_assums(@list.List([x_1])), t2022), t2023)
  })
  let t2037 = @meson.asm_meson_tac(@list.List([nonconstant(), normal(), @lists.list_cases()]))
  let t2038 = @rqe_tactics_ext.claim(@term_syntax.parse_term("∃ h' : _, ∃ t' : List[_], (t : List[_]) == CONS(h', t')"))
  let t2039 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.add1()), @arith.even(), @arith.odd()]))
  let t2040 = @simp.once_rewrite_tac(@list.List([@arith.add_sym()]))
  let t2041 = @tactics.disch_then(fn(x2017 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x = x2017
    let t2019 = @tactics.assume_tac(x)
    @tactics.then_tac(@rqe_tactics_ext.rewrite_assums(@list.List([x])), t2019)
  })
  let t2042 = @meson.asm_meson_tac(@list.List([nonconstant()]))
  let t2043 = @rqe_tactics_ext.claim(@term_syntax.parse_term("nonconstant((t : List[Real]))"))
  let t2044 = @meson.asm_meson_tac(@list.List([@arith.even(), @arith.odd(), @arith.not_even(), @arith.not_odd()]))
  let t2045 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("1 + (x : Num) == SUC(x)"))]))
  let t2046 = @simp.asm_rewrite_tac(@list.List([@lists.length()]))
  let t2047 = @meson.asm_meson_tac(@list.List([@realarith.real_entire(), @int.arith_rule(@term_syntax.parse_term("!(real_of_num(1) == real_of_num(0))"))]))
  let t2048 = @rqe_tactics_ext.claim(@term_syntax.parse_term("!(real_of_num(1) * (x : Real) == real_of_num(0))"))
  let t2049 = @simp.asm_rewrite_tac(@list.List([@poly.poly_diff_aux(), degree_sing(), @poly.degree(), @poly.normalize(), @lists.length(), @lists.not_cons_nil()]))
  let t2050 = @meson.asm_meson_tac(@list.List([normal(), @poly.normalize()]))
  let t2051 = @rqe_tactics_ext.claim(@term_syntax.parse_term("!((x : Real) == real_of_num(0))"))
  let t2052 = @tactics.then_tac(@tactics.pop_assum(fn(x2014 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2015 = @tactics.mp_tac(x2014)
    fn(x2016 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2015(x2016)
    }
  }), @tactics.strip_tac)
  let t2053 = @rqe_tactics_ext.cases_on(@term_syntax.parse_term("∃ x : _, (t : List[_]) == [x]"))
  let t2054 = @simp.asm_simp_tac(@list.List([degree_cons()]))
  let t2055 = @meson.asm_meson_tac(@list.List([nonconstant(), normal()]))
  let t2056 = @tactics.match_mp_tac(normal_tail())
  let t2057 = @rqe_tactics_ext.claim(@term_syntax.parse_term("normal((t : List[Real]))"))
  let t2058 = @rqe_tactics_ext.claim(@term_syntax.parse_term("!(1 == 0)"))
  let t2059 = @simp.rewrite_tac(@list.List([@poly.poly_diff()]))
  let t2060 = @simp.rewrite_tac(@list.List([nonconstant()]))
  let t2061 = @list.List([@lists.list_induct_tac, @simp.rewrite_tac(@list.List([nonconstant(), normal()])), @tactics.strip_tac, @rqe_tactics_ext.disch_ass, t2060, @tactics.strip_tac, t2059, @list_rewrites.list_simp_tac, t2058, @int.arith_tac, @tactics.strip_tac, t2057, t2056, t2055, @tactics.strip_tac, t2054, t2053, t2052, t2051, t2050, @tactics.strip_tac, t2049, t2048, t2047, @tactics.strip_tac, t2046, t2045, t2044, t2043, t2042, @rqe_tactics_ext.disch_ass, t2041, t2040, t2039, t2038, t2037, @tactics.strip_tac, t2036, t2035, t2034, t2033, t2032, @tactics.strip_tac, t2031, t2030, @tactics.strip_tac, t2029, t2028, t2027, t2026, t2025, @tactics.strip_tac, t2024])
  poly_diff_parity_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], ∀ n : _, nonconstant(p) → EVEN(degree(p)) == ODD(degree(poly_diff(p))) && ODD(degree(p)) == EVEN(degree(poly_diff(p)))"), t2061))
}

///|
let poly_diff_parity_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("poly_diff_parity")

///|
/// `poly_diff_parity`
pub fn poly_diff_parity() -> @kernel.Thm {
  poly_diff_parity_c.get()
}

///|
/// poly_diff_parity2
fn step_121() -> Unit raise {
  let t2062 = @list.List([@meson.meson_tac(@list.List([poly_diff_parity()]))])
  poly_diff_parity2_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], ∀ n : _, nonconstant(p) → ODD(degree(poly_diff(p))) == EVEN(degree(p)) && EVEN(degree(poly_diff(p))) == ODD(degree(p))"), t2062))
}

///|
let poly_diff_parity2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("poly_diff_parity2")

///|
/// `poly_diff_parity2`
pub fn poly_diff_parity2() -> @kernel.Thm {
  poly_diff_parity2_c.get()
}

///|
/// normal_nonconstant
fn step_122() -> Unit raise {
  let t2063 = @meson.asm_meson_tac(@list.List([degree_sing(), @arith.lt_refl()]))
  let t2064 = @list.List([@simp.rewrite_tac(@list.List([nonconstant()])), t2063])
  normal_nonconstant_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], normal(p) && 0 < degree(p) → nonconstant(p)"), t2064))
}

///|
let normal_nonconstant_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("normal_nonconstant")

///|
/// `normal_nonconstant`
pub fn normal_nonconstant() -> @kernel.Thm {
  normal_nonconstant_c.get()
}

///|
/// nmax_le
fn step_123() -> Unit raise {
  let t2065 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2066 = @list.List([@simp.rewrite_tac(@list.List([@rqe_num.nmax()])), t2065, @class.cond_cases_tac, @int.arith_tac, @int.arith_tac])
  nmax_le_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ n : Num, ∀ m : Num, n <= nmax(n, m) && m <= nmax(n, m)"), t2066))
}

///|
let nmax_le_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("nmax_le")

///|
/// `nmax_le`
pub fn nmax_le() -> @kernel.Thm {
  nmax_le_c.get()
}

///|
/// POLY_DIFF_UP_LEFT
fn step_124() -> Unit raise {
  let t2170 = @tactics.use_then("Z-0", fn(x2167 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2168 = @tactics.mp_tac(x2167)
    fn(x2169 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2168(x2169)
    }
  })
  let t2171 = @tactics.pop_assum(fn(x2164 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2165 = @tactics.mp_tac(x2164)
    fn(x2166 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2165(x2166)
    }
  })
  let t2172 = @simp.asm_rewrite_tac(@list.List([]))
  let t2173 = @simp.rewrite_tac(@list.List([@rqe_real.real_mul_lt()]))
  let t2174 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(-real_of_num((k : Num)) - (y : Real)) * poly(poly_diff((p : List[Real])), (x : Real)) < real_of_num(0)"))
  let t2175 = @tactics.then_tac((x2163 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @rqe_tactics_ext.use_assum_list(@list.List(["Z-10", "Z-3"]), fn(x2160 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2161 = @tactics.mp_tac(x2160)
    fn(x2162 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2161(x2162)
    }
  }, x2163), @calc_rat.real_arith_tac)
  let t2176 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < poly((p : List[Real]), -real_of_num((k : Num))) - poly(p, (y : Real))"))
  let t2177 = @meson.asm_meson_tac(@list.List([]))
  let t2178 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < poly((p : List[Real]), -real_of_num((k : Num)))"))
  let t2179 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@rqe_num.nmax()])), @int.arith_tac)
  let t2180 = @tactics.use_then("Z-5", fn(x2159 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2156 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2157 = @tactics.subst1_tac(x2156)
      fn(x2158 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2157(x2158)
      }
    })(@equal.gsym(x2159))
  })
  let t2181 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(N : Num) <= (k : Num)"))
  let t2182 = @tactics.then_tac(@tactics.use_then("Z-6", fn(x2153 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2154 = @tactics.mp_tac(x2153)
    fn(x2155 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2154(x2155)
    }
  }), @calc_rat.real_arith_tac)
  let t2183 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@analysis.real_le_neg2(), @realax.real_of_num_le()])), @int.arith_tac)
  let t2184 = @simp.rewrite_tac(@list.List([@rqe_num.nmax()]))
  let t2185 = @tactics.use_then("Z-5", fn(x2152 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2149 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2150 = @tactics.subst1_tac(x2149)
      fn(x2151 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2150(x2151)
      }
    })(@equal.gsym(x2152))
  })
  let t2186 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("-real_of_num((M : Num))"))
  let t2187 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t2188 = @simp.asm_rewrite_tac(@list.List([]))
  let t2189 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("-real_of_num((k : Num))"))
  let t2190 = @tactics.match_mp_tac(@analysis.real_lte_trans())
  let t2191 = @tactics.first_assum(@tactics.match_mp_tac)
  let t2192 = @rqe_tactics_ext.claim(@term_syntax.parse_term("poly(poly_diff((p : List[Real])), (x : Real)) < real_of_num(0)"))
  let t2193 = @tactics.then_tac(@tactics.use_then("Z-4", fn(x2146 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2147 = @tactics.mp_tac(x2146)
    fn(x2148 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2147(x2148)
    }
  }), @calc_rat.real_arith_tac)
  let t2194 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < -real_of_num((k : Num)) - (y : Real)"))
  let t2195 = @simp.asm_rewrite_tac(@list.List([]))
  let t2144 = @term_syntax.parse_term("-real_of_num((k : Num))")
  let t2145 = @term_syntax.parse_term("(y : Real)")
  let t2196 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : List[Real])"), t2145, t2144]), @poly.poly_mvt()))
  let t2197 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((x : Real) < (y : Real)) == !(y <= x)"))]))
  let t2198 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2199 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("-real_of_num((k : Num))"))
  let t2200 = @simp.abbrev_tac(@term_syntax.parse_term("(k : Num) == nmax((N : Num), (M : Num))"))
  let t2142 = @term_syntax.parse_term("(M : Num)")
  let t2201 = @tactics.disch_then((x2143 : @kernel.Thm) => @tactics.x_choose_tac(t2142, x2143))
  let t2202 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("-((X : Real) - real_of_num(1))"), @analysis.real_arch_simple()))
  let t2139 = @term_syntax.parse_term("real_of_num(0)")
  let t2203 = @tactics.disch_then(fn(x2141 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2136 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2137 = @tactics.mp_tac(x2136)
      fn(x2138 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2137(x2138)
      }
    })(((x2140 : @kernel.Thm) => @bool.ispec(t2139, x2140))(x2141))
  })
  let t2204 = @simp.rewrite_tac(@list.List([mono_unbounded_above()]))
  let t2205 = @meson.asm_meson_tac(@list.List([nonconstant(), normal_id()]))
  let t2206 = @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((x : Real) < real_of_num(0) && real_of_num(0) < x)"))]))
  let t2207 = @tactics.then_tac(@tactics.use_then("Z-0", fn(x2133 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2134 = @tactics.mp_tac(x2133)
    fn(x2135 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2134(x2135)
    }
  }), @int.arith_tac)
  let t2208 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@analysis.real_le_neg2(), @realax.real_of_num_le()])), @int.arith_tac)
  let t2209 = @simp.rewrite_tac(@list.List([@rqe_num.nmax()]))
  let t2210 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("-real_of_num((M : Num))"))
  let t2211 = @tactics.match_mp_tac(@realarith.real_let_trans())
  let t2212 = @rqe_tactics_ext.claim(@term_syntax.parse_term("-real_of_num(nmax((M : Num), (N : Num))) < (X : Real)"))
  let t2213 = @tactics.disch_then(fn(x2132 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @rqe_tactics_ext.rewrite_assums(@rqe_lib.list(x2132))
  })
  let t2214 = @simp.rewrite_tac(@list.List([nmax_le()]))
  let t2215 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(N : Num) <= nmax((M : Num), N)"))
  let t2129 = @term_syntax.parse_term("nmax((M : Num), (N : Num))")
  let t2216 = @tactics.use_then("Z-2", fn(x2131 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2126 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2127 = @tactics.mp_tac(x2126)
      fn(x2128 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2127(x2128)
      }
    })(((x2130 : @kernel.Thm) => @bool.ispec(t2129, x2130))(x2131))
  })
  let t2217 = @tactics.then_tac(@tactics.pop_assum(fn(x2123 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2124 = @tactics.mp_tac(x2123)
    fn(x2125 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2124(x2125)
    }
  }), @calc_rat.real_arith_tac)
  let t2218 = @rqe_tactics_ext.claim(@term_syntax.parse_term("-real_of_num((M : Num)) <= (X : Real) - real_of_num(1)"))
  let t2121 = @term_syntax.parse_term("(M : Num)")
  let t2219 = @tactics.disch_then((x2122 : @kernel.Thm) => @tactics.x_choose_tac(t2121, x2122))
  let t2220 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("-((X : Real) - real_of_num(1))"), @analysis.real_arch_simple()))
  let t2118 = @term_syntax.parse_term("real_of_num(0)")
  let t2221 = @tactics.disch_then(fn(x2120 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2115 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2116 = @tactics.mp_tac(x2115)
      fn(x2117 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2116(x2117)
      }
    })(((x2119 : @kernel.Thm) => @bool.ispec(t2118, x2119))(x2120))
  })
  let t2222 = @simp.rewrite_tac(@list.List([mono_unbounded_above()]))
  let t2223 = @simp.asm_rewrite_tac(@list.List([]))
  let t2224 = @tactics.match_mp_tac(last_unb_even_pos())
  let t2225 = @rqe_tactics_ext.claim(@term_syntax.parse_term("mono_unbounded_above((n : Num) => poly(poly_diff((p : List[Real])), -real_of_num(n)))"))
  let t2226 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2227 = @simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((x : Real) < (y : Real)) == (!(y < x) && !(y == x))"))]))
  let t2228 = @meson.asm_meson_tac(@list.List([poly_diff_parity()]))
  let t2229 = @rqe_tactics_ext.claim(@term_syntax.parse_term("EVEN(degree(poly_diff((p : List[Real]))))"))
  let t2230 = @meson.asm_meson_tac(@list.List([]))
  let t2231 = @tactics.first_assum(fn(x2112 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2113 = @tactics.match_accept_tac(x2112)
    fn(x2114 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2113(x2114)
    }
  })
  let t2232 = @tactics.match_mp_tac(poly_diff_normal())
  let t2233 = @simp.rewrite_tac(@list.List([nonconstant()]))
  let t2234 = @rqe_tactics_ext.claim(@term_syntax.parse_term("nonconstant(poly_diff((p : List[Real])))"))
  let t2235 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(X : Real) - real_of_num(1)"))
  let t2236 = @tactics.first_assum(@tactics.match_mp_tac)
  let t2237 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2238 = @simp.rewrite_tac(@list.List([@poly.poly()]))
  let t2239 = @tactics.pop_assum(fn(x2109 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x = x2109
    let t2111 = @tactics.assume_tac(x)
    @tactics.then_tac(@simp.rewrite_tac(@list.List([x])), t2111)
  })
  let t2240 = @tactics.use_then("Z-2", fn(x2106 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2107 = @tactics.mp_tac(x2106)
    fn(x2108 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2107(x2108)
    }
  })
  let t2241 = @simp.asm_rewrite_tac(@list.List([@lists.last()]))
  let t2242 = @tactics.then_tac(@tactics.pop_assum(fn(x2103 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2104 = @tactics.mp_tac(x2103)
    fn(x2105 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2104(x2105)
    }
  }), @tactics.strip_tac)
  let t2243 = @rqe_tactics_ext.cases_on(@term_syntax.parse_term("∃ x : Real, poly_diff((p : List[Real])) == [x]"))
  let t2244 = @simp.asm_simp_tac(@list.List([@equal.gsym(poly_diff_last_lt())]))
  let t2245 = @simp.asm_rewrite_tac(@list.List([]))
  let t2246 = @tactics.match_mp_tac(last_unb_odd_neg())
  let t2247 = @simp.rewrite_tac(@list.List([@equal.gsym(poly_pneg())]))
  let t2248 = @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((x : Real) < real_of_num(0) && real_of_num(0) < x)"))]))
  let t2249 = @tactics.then_tac(@tactics.use_then("Z-0", fn(x2100 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2101 = @tactics.mp_tac(x2100)
    fn(x2102 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2101(x2102)
    }
  }), @int.arith_tac)
  let t2250 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@analysis.real_le_neg2(), @realax.real_of_num_le()])), @int.arith_tac)
  let t2251 = @simp.rewrite_tac(@list.List([@rqe_num.nmax()]))
  let t2252 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("-real_of_num((M : Num))"))
  let t2253 = @tactics.match_mp_tac(@realarith.real_let_trans())
  let t2254 = @rqe_tactics_ext.claim(@term_syntax.parse_term("-real_of_num(nmax((M : Num), (N : Num))) < (X : Real)"))
  let t2255 = @tactics.disch_then(fn(x2099 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @rqe_tactics_ext.rewrite_assums(@rqe_lib.list(x2099))
  })
  let t2256 = @simp.rewrite_tac(@list.List([nmax_le()]))
  let t2257 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(N : Num) <= nmax((M : Num), N)"))
  let t2096 = @term_syntax.parse_term("nmax((M : Num), (N : Num))")
  let t2258 = @tactics.use_then("Z-2", fn(x2098 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2093 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2094 = @tactics.mp_tac(x2093)
      fn(x2095 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2094(x2095)
      }
    })(((x2097 : @kernel.Thm) => @bool.ispec(t2096, x2097))(x2098))
  })
  let t2259 = @tactics.then_tac(@tactics.pop_assum(fn(x2090 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2091 = @tactics.mp_tac(x2090)
    fn(x2092 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2091(x2092)
    }
  }), @calc_rat.real_arith_tac)
  let t2260 = @rqe_tactics_ext.claim(@term_syntax.parse_term("-real_of_num((M : Num)) <= (X : Real) - real_of_num(1)"))
  let t2088 = @term_syntax.parse_term("(M : Num)")
  let t2261 = @tactics.disch_then((x2089 : @kernel.Thm) => @tactics.x_choose_tac(t2088, x2089))
  let t2262 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("-((X : Real) - real_of_num(1))"), @analysis.real_arch_simple()))
  let t2085 = @term_syntax.parse_term("real_of_num(0)")
  let t2263 = @tactics.disch_then(fn(x2087 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2082 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2083 = @tactics.mp_tac(x2082)
      fn(x2084 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2083(x2084)
      }
    })(((x2086 : @kernel.Thm) => @bool.ispec(t2085, x2086))(x2087))
  })
  let t2264 = @simp.rewrite_tac(@list.List([mono_unbounded_above()]))
  let t2265 = @meson.asm_meson_tac(@list.List([poly_diff_last_lt()]))
  let t2266 = @simp.asm_rewrite_tac(@list.List([]))
  let t2267 = @tactics.match_mp_tac(last_unb_odd_neg())
  let t2268 = @rqe_tactics_ext.claim(@term_syntax.parse_term("mono_unbounded_above((n : Num) => poly(poly_diff((p : List[Real])), -real_of_num(n)))"))
  let t2269 = @tactics.then_tac(@tactics.pop_assum(fn(x2079 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2080 = @tactics.mp_tac(x2079)
    fn(x2081 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2080(x2081)
    }
  }), @int.arith_tac)
  let t2270 = @tactics.first_assum(fn(x2076 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2077 = @tactics.match_accept_tac(x2076)
    fn(x2078 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2077(x2078)
    }
  })
  let t2271 = @tactics.match_mp_tac(nonconstant_diff_normal())
  let t2272 = @tactics.match_mp_tac(normal_nonconstant())
  let t2273 = @rqe_tactics_ext.claim(@term_syntax.parse_term("nonconstant(poly_diff((p : List[Real])))"))
  let t2274 = @simp.asm_simp_tac(@list.List([poly_diff_parity2()]))
  let t2275 = @rqe_tactics_ext.claim(@term_syntax.parse_term("ODD(degree(poly_diff((p : List[Real]))))"))
  let t2276 = @meson.asm_meson_tac(@list.List([normal_id(), nonconstant()]))
  let t2277 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) < (y : Real)) == (!(x == y) && !(y < x))"))]))
  let t2278 = @tactics.disch_then(fn(x2073 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2074 = @tactics.subst1_tac(x2073)
    fn(x2075 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2074(x2075)
    }
  })
  let t2279 = @meson.asm_meson_tac(@list.List([@equal.gsym(poly_pneg_last()), nonconstant()]))
  let t2280 = @rqe_tactics_ext.claim(@term_syntax.parse_term("LAST(pneg((p : List[Real]))) == LAST(p)"))
  let t2281 = @tactics.then_tac(@tactics.pop_assum(fn(x2070 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2071 = @tactics.mp_tac(x2070)
    fn(x2072 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2071(x2072)
    }
  }), @int.arith_tac)
  let t2282 = @meson.asm_meson_tac(@list.List([nonconstant(), normal(), @rqe_list.length_nz(), @rqe_list.length_1(), @poly.degree()]))
  let t2283 = @rqe_tactics_ext.claim(@term_syntax.parse_term("!(LENGTH((p : List[_])) == 1)"))
  let t2284 = @meson.asm_meson_tac(@list.List([nonconstant(), normal(), @rqe_list.length_nz(), @rqe_list.length_0(), @poly.degree()]))
  let t2285 = @rqe_tactics_ext.claim(@term_syntax.parse_term("!(LENGTH((p : List[_])) == 0)"))
  let t2286 = @tactics.disch_then(fn(x2067 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2068 = @tactics.subst1_tac(x2067)
    fn(x2069 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2068(x2069)
    }
  })
  let t2287 = @meson.asm_meson_tac(@list.List([nonconstant(), normal()]))
  let t2288 = @rqe_tactics_ext.claim(@term_syntax.parse_term("normalize((p : List[Real])) == p"))
  let t2289 = @simp.rewrite_tac(@list.List([@poly.degree()]))
  let t2290 = @simp.rewrite_tac(@list.List([degree_pneg()]))
  let t2291 = @tactics.match_mp_tac(pow_unb_con())
  let t2292 = @meson.asm_meson_tac(@list.List([nonconstant()]))
  let t2293 = @rqe_tactics_ext.match_eq_mp_tac(normal_pneg())
  let t2294 = @tactics.match_mp_tac(lim_poly2())
  let t2295 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2296 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(n : Num) => LAST(pneg((p : List[Real]))) * pow(real_of_num(n), degree(pneg(p)))"))
  let t2297 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("real_of_num(1)"))
  let t2298 = @tactics.match_mp_tac(mua_quotient_limit())
  let t2299 = @tactics.disj_cases_tac(@bool.ispec(@term_syntax.parse_term("degree((p : List[Real]))"), @arith.even_or_odd()))
  let t2300 = @simp.rewrite_tac(@list.List([poly_pneg()]))
  let t2301 = @rqe_tactics_ext.claim(@term_syntax.parse_term("mono_unbounded_above((n : Num) => poly((p : List[Real]), -real_of_num(n)))"))
  let t2302 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t2301, t2300, t2299, t2298, t2297, t2296, t2295, @calc_rat.real_arith_tac, @tactics.beta_tac, t2294, t2293, t2292, t2291, @tactics.strip_tac, t2290, t2289, t2288, t2287, t2286, t2285, t2284, @tactics.strip_tac, t2283, t2282, t2281, t2280, t2279, t2278, t2277, @tactics.strip_tac, t2276, @tactics.strip_tac, t2275, t2274, @tactics.strip_tac, t2273, t2272, @tactics.strip_tac, t2271, t2270, t2269, @tactics.strip_tac, t2268, t2267, t2266, t2265, t2264, t2263, @tactics.strip_tac, t2262, t2261, t2260, t2259, @tactics.strip_tac, @rqe_tactics_ext.label_all_tac, t2258, @tactics.strip_tac, t2257, t2256, t2255, t2254, t2253, t2252, @tactics.strip_tac, t2251, t2250, t2249, @tactics.strip_tac, t2248, t2247, t2246, t2245, t2244, t2243, t2242, t2241, @rqe_tactics_ext.label_all_tac, t2240, t2239, t2238, @rewrites.real_simp_tac, t2237, t2236, t2235, @calc_rat.real_arith_tac, t2234, t2233, @tactics.strip_tac, t2232, t2231, t2230, @tactics.strip_tac, t2229, t2228, @tactics.strip_tac, t2227, t2226, t2225, t2224, t2223, t2222, t2221, @tactics.strip_tac, t2220, t2219, t2218, t2217, @tactics.strip_tac, @rqe_tactics_ext.label_all_tac, t2216, @tactics.strip_tac, t2215, t2214, t2213, t2212, t2211, t2210, @tactics.strip_tac, t2209, t2208, t2207, @tactics.strip_tac, t2206, t2205, t2204, t2203, @tactics.strip_tac, t2202, t2201, t2200, t2199, t2198, t2197, @tactics.strip_tac, t2196, t2195, @tactics.strip_tac, @rqe_tactics_ext.label_all_tac, t2194, t2193, @tactics.strip_tac, t2192, t2191, t2190, t2189, t2188, t2187, t2186, @tactics.strip_tac, t2185, t2184, t2183, t2182, @tactics.strip_tac, t2181, t2180, t2179, @tactics.strip_tac, t2178, t2177, @tactics.strip_tac, t2176, @rqe_tactics_ext.label_all_tac, t2175, @tactics.strip_tac, t2174, t2173, t2172, t2171, t2170, @calc_rat.real_arith_tac])
  poly_diff_up_left_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], nonconstant(p) && (∃ X : Real, ∀ x : Real, x < X → poly(poly_diff(p), x) < real_of_num(0)) → (∃ Y : Real, ∀ y : Real, y < Y → real_of_num(0) < poly(p, y))"), t2302))
}

///|
let poly_diff_up_left_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_DIFF_UP_LEFT")

///|
/// `POLY_DIFF_UP_LEFT`
pub fn poly_diff_up_left() -> @kernel.Thm {
  poly_diff_up_left_c.get()
}

///|
/// POLY_DIFF_DOWN_LEFT
fn step_125() -> Unit raise {
  let t2406 = @tactics.use_then("Z-0", fn(x2403 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2404 = @tactics.mp_tac(x2403)
    fn(x2405 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2404(x2405)
    }
  })
  let t2407 = @tactics.pop_assum(fn(x2400 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2401 = @tactics.mp_tac(x2400)
    fn(x2402 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2401(x2402)
    }
  })
  let t2408 = @simp.asm_rewrite_tac(@list.List([]))
  let t2409 = @simp.rewrite_tac(@list.List([@rqe_real.real_mul_gt()]))
  let t2410 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < (-real_of_num((k : Num)) - (y : Real)) * poly(poly_diff((p : List[Real])), (x : Real))"))
  let t2411 = @tactics.then_tac((x2399 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @rqe_tactics_ext.use_assum_list(@list.List(["Z-10", "Z-3"]), fn(x2396 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2397 = @tactics.mp_tac(x2396)
    fn(x2398 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2397(x2398)
    }
  }, x2399), @calc_rat.real_arith_tac)
  let t2412 = @rqe_tactics_ext.claim(@term_syntax.parse_term("poly((p : List[Real]), -real_of_num((k : Num))) - poly(p, (y : Real)) < real_of_num(0)"))
  let t2413 = @meson.asm_meson_tac(@list.List([]))
  let t2414 = @rqe_tactics_ext.claim(@term_syntax.parse_term("poly((p : List[Real]), -real_of_num((k : Num))) < real_of_num(0)"))
  let t2415 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@rqe_num.nmax()])), @int.arith_tac)
  let t2416 = @tactics.use_then("Z-5", fn(x2395 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2392 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2393 = @tactics.subst1_tac(x2392)
      fn(x2394 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2393(x2394)
      }
    })(@equal.gsym(x2395))
  })
  let t2417 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(N : Num) <= (k : Num)"))
  let t2418 = @tactics.then_tac(@tactics.use_then("Z-6", fn(x2389 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2390 = @tactics.mp_tac(x2389)
    fn(x2391 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2390(x2391)
    }
  }), @calc_rat.real_arith_tac)
  let t2419 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@analysis.real_le_neg2(), @realax.real_of_num_le()])), @int.arith_tac)
  let t2420 = @simp.rewrite_tac(@list.List([@rqe_num.nmax()]))
  let t2421 = @tactics.use_then("Z-5", fn(x2388 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2385 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2386 = @tactics.subst1_tac(x2385)
      fn(x2387 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2386(x2387)
      }
    })(@equal.gsym(x2388))
  })
  let t2422 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("-real_of_num((M : Num))"))
  let t2423 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t2424 = @simp.asm_rewrite_tac(@list.List([]))
  let t2425 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("-real_of_num((k : Num))"))
  let t2426 = @tactics.match_mp_tac(@analysis.real_lte_trans())
  let t2427 = @tactics.first_assum(@tactics.match_mp_tac)
  let t2428 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < poly(poly_diff((p : List[Real])), (x : Real))"))
  let t2429 = @tactics.then_tac(@tactics.use_then("Z-4", fn(x2382 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2383 = @tactics.mp_tac(x2382)
    fn(x2384 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2383(x2384)
    }
  }), @calc_rat.real_arith_tac)
  let t2430 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < -real_of_num((k : Num)) - (y : Real)"))
  let t2431 = @simp.asm_rewrite_tac(@list.List([]))
  let t2380 = @term_syntax.parse_term("-real_of_num((k : Num))")
  let t2381 = @term_syntax.parse_term("(y : Real)")
  let t2432 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : List[Real])"), t2381, t2380]), @poly.poly_mvt()))
  let t2433 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((x : Real) < (y : Real)) == !(y <= x)"))]))
  let t2434 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2435 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("-real_of_num((k : Num))"))
  let t2436 = @simp.abbrev_tac(@term_syntax.parse_term("(k : Num) == nmax((N : Num), (M : Num))"))
  let t2378 = @term_syntax.parse_term("(M : Num)")
  let t2437 = @tactics.disch_then((x2379 : @kernel.Thm) => @tactics.x_choose_tac(t2378, x2379))
  let t2438 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("-((X : Real) - real_of_num(1))"), @analysis.real_arch_simple()))
  let t2375 = @term_syntax.parse_term("real_of_num(0)")
  let t2439 = @tactics.disch_then(fn(x2377 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2372 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2373 = @tactics.mp_tac(x2372)
      fn(x2374 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2373(x2374)
      }
    })(((x2376 : @kernel.Thm) => @bool.ispec(t2375, x2376))(x2377))
  })
  let t2440 = @simp.rewrite_tac(@list.List([mono_unbounded_below()]))
  let t2441 = @meson.asm_meson_tac(@list.List([nonconstant(), normal_id()]))
  let t2442 = @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((x : Real) < real_of_num(0) && real_of_num(0) < x)"))]))
  let t2443 = @tactics.then_tac(@tactics.use_then("Z-0", fn(x2369 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2370 = @tactics.mp_tac(x2369)
    fn(x2371 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2370(x2371)
    }
  }), @int.arith_tac)
  let t2444 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@analysis.real_le_neg2(), @realax.real_of_num_le()])), @int.arith_tac)
  let t2445 = @simp.rewrite_tac(@list.List([@rqe_num.nmax()]))
  let t2446 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("-real_of_num((M : Num))"))
  let t2447 = @tactics.match_mp_tac(@realarith.real_let_trans())
  let t2448 = @rqe_tactics_ext.claim(@term_syntax.parse_term("-real_of_num(nmax((M : Num), (N : Num))) < (X : Real)"))
  let t2449 = @tactics.disch_then(fn(x2368 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @rqe_tactics_ext.rewrite_assums(@rqe_lib.list(x2368))
  })
  let t2450 = @simp.rewrite_tac(@list.List([nmax_le()]))
  let t2451 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(N : Num) <= nmax((M : Num), N)"))
  let t2365 = @term_syntax.parse_term("nmax((M : Num), (N : Num))")
  let t2452 = @tactics.use_then("Z-2", fn(x2367 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2362 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2363 = @tactics.mp_tac(x2362)
      fn(x2364 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2363(x2364)
      }
    })(((x2366 : @kernel.Thm) => @bool.ispec(t2365, x2366))(x2367))
  })
  let t2453 = @tactics.then_tac(@tactics.pop_assum(fn(x2359 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2360 = @tactics.mp_tac(x2359)
    fn(x2361 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2360(x2361)
    }
  }), @calc_rat.real_arith_tac)
  let t2454 = @rqe_tactics_ext.claim(@term_syntax.parse_term("-real_of_num((M : Num)) <= (X : Real) - real_of_num(1)"))
  let t2357 = @term_syntax.parse_term("(M : Num)")
  let t2455 = @tactics.disch_then((x2358 : @kernel.Thm) => @tactics.x_choose_tac(t2357, x2358))
  let t2456 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("-((X : Real) - real_of_num(1))"), @analysis.real_arch_simple()))
  let t2354 = @term_syntax.parse_term("real_of_num(0)")
  let t2457 = @tactics.disch_then(fn(x2356 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2351 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2352 = @tactics.mp_tac(x2351)
      fn(x2353 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2352(x2353)
      }
    })(((x2355 : @kernel.Thm) => @bool.ispec(t2354, x2355))(x2356))
  })
  let t2458 = @simp.rewrite_tac(@list.List([mono_unbounded_below()]))
  let t2459 = @simp.asm_rewrite_tac(@list.List([]))
  let t2460 = @tactics.match_mp_tac(last_unbb_even_neg())
  let t2461 = @rqe_tactics_ext.claim(@term_syntax.parse_term("mono_unbounded_below((n : Num) => poly(poly_diff((p : List[Real])), -real_of_num(n)))"))
  let t2462 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2463 = @simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((x : Real) < (y : Real)) == (!(y < x) && !(y == x))"))]))
  let t2464 = @meson.asm_meson_tac(@list.List([poly_diff_parity()]))
  let t2465 = @rqe_tactics_ext.claim(@term_syntax.parse_term("EVEN(degree(poly_diff((p : List[Real]))))"))
  let t2466 = @meson.asm_meson_tac(@list.List([]))
  let t2467 = @tactics.first_assum(fn(x2348 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2349 = @tactics.match_accept_tac(x2348)
    fn(x2350 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2349(x2350)
    }
  })
  let t2468 = @tactics.match_mp_tac(poly_diff_normal())
  let t2469 = @simp.rewrite_tac(@list.List([nonconstant()]))
  let t2470 = @rqe_tactics_ext.claim(@term_syntax.parse_term("nonconstant(poly_diff((p : List[Real])))"))
  let t2471 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(X : Real) - real_of_num(1)"))
  let t2472 = @tactics.first_assum(@tactics.match_mp_tac)
  let t2473 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2474 = @simp.rewrite_tac(@list.List([@poly.poly()]))
  let t2475 = @tactics.pop_assum(fn(x2345 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x = x2345
    let t2347 = @tactics.assume_tac(x)
    @tactics.then_tac(@simp.rewrite_tac(@list.List([x])), t2347)
  })
  let t2476 = @tactics.use_then("Z-2", fn(x2342 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2343 = @tactics.mp_tac(x2342)
    fn(x2344 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2343(x2344)
    }
  })
  let t2477 = @simp.asm_rewrite_tac(@list.List([@lists.last()]))
  let t2478 = @tactics.then_tac(@tactics.pop_assum(fn(x2339 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2340 = @tactics.mp_tac(x2339)
    fn(x2341 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2340(x2341)
    }
  }), @tactics.strip_tac)
  let t2479 = @rqe_tactics_ext.cases_on(@term_syntax.parse_term("∃ x : Real, poly_diff((p : List[Real])) == [x]"))
  let t2480 = @simp.asm_simp_tac(@list.List([@equal.gsym(poly_diff_last_gt())]))
  let t2481 = @simp.asm_rewrite_tac(@list.List([]))
  let t2482 = @tactics.match_mp_tac(last_unb_odd_pos())
  let t2483 = @simp.rewrite_tac(@list.List([@equal.gsym(poly_pneg())]))
  let t2484 = @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((x : Real) < real_of_num(0) && real_of_num(0) < x)"))]))
  let t2485 = @tactics.then_tac(@tactics.use_then("Z-0", fn(x2336 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2337 = @tactics.mp_tac(x2336)
    fn(x2338 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2337(x2338)
    }
  }), @int.arith_tac)
  let t2486 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@analysis.real_le_neg2(), @realax.real_of_num_le()])), @int.arith_tac)
  let t2487 = @simp.rewrite_tac(@list.List([@rqe_num.nmax()]))
  let t2488 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("-real_of_num((M : Num))"))
  let t2489 = @tactics.match_mp_tac(@realarith.real_let_trans())
  let t2490 = @rqe_tactics_ext.claim(@term_syntax.parse_term("-real_of_num(nmax((M : Num), (N : Num))) < (X : Real)"))
  let t2491 = @tactics.disch_then(fn(x2335 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @rqe_tactics_ext.rewrite_assums(@rqe_lib.list(x2335))
  })
  let t2492 = @simp.rewrite_tac(@list.List([nmax_le()]))
  let t2493 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(N : Num) <= nmax((M : Num), N)"))
  let t2332 = @term_syntax.parse_term("nmax((M : Num), (N : Num))")
  let t2494 = @tactics.use_then("Z-2", fn(x2334 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2329 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2330 = @tactics.mp_tac(x2329)
      fn(x2331 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2330(x2331)
      }
    })(((x2333 : @kernel.Thm) => @bool.ispec(t2332, x2333))(x2334))
  })
  let t2495 = @tactics.then_tac(@tactics.pop_assum(fn(x2326 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2327 = @tactics.mp_tac(x2326)
    fn(x2328 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2327(x2328)
    }
  }), @calc_rat.real_arith_tac)
  let t2496 = @rqe_tactics_ext.claim(@term_syntax.parse_term("-real_of_num((M : Num)) <= (X : Real) - real_of_num(1)"))
  let t2324 = @term_syntax.parse_term("(M : Num)")
  let t2497 = @tactics.disch_then((x2325 : @kernel.Thm) => @tactics.x_choose_tac(t2324, x2325))
  let t2498 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("-((X : Real) - real_of_num(1))"), @analysis.real_arch_simple()))
  let t2321 = @term_syntax.parse_term("real_of_num(0)")
  let t2499 = @tactics.disch_then(fn(x2323 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2318 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2319 = @tactics.mp_tac(x2318)
      fn(x2320 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2319(x2320)
      }
    })(((x2322 : @kernel.Thm) => @bool.ispec(t2321, x2322))(x2323))
  })
  let t2500 = @simp.rewrite_tac(@list.List([mono_unbounded_below()]))
  let t2501 = @meson.asm_meson_tac(@list.List([poly_diff_last_gt()]))
  let t2502 = @simp.asm_rewrite_tac(@list.List([]))
  let t2503 = @tactics.match_mp_tac(last_unb_odd_pos())
  let t2504 = @rqe_tactics_ext.claim(@term_syntax.parse_term("mono_unbounded_below((n : Num) => poly(poly_diff((p : List[Real])), -real_of_num(n)))"))
  let t2505 = @tactics.then_tac(@tactics.pop_assum(fn(x2315 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2316 = @tactics.mp_tac(x2315)
    fn(x2317 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2316(x2317)
    }
  }), @int.arith_tac)
  let t2506 = @tactics.first_assum(fn(x2312 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2313 = @tactics.match_accept_tac(x2312)
    fn(x2314 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2313(x2314)
    }
  })
  let t2507 = @tactics.match_mp_tac(nonconstant_diff_normal())
  let t2508 = @tactics.match_mp_tac(normal_nonconstant())
  let t2509 = @rqe_tactics_ext.claim(@term_syntax.parse_term("nonconstant(poly_diff((p : List[Real])))"))
  let t2510 = @simp.asm_simp_tac(@list.List([poly_diff_parity2()]))
  let t2511 = @rqe_tactics_ext.claim(@term_syntax.parse_term("ODD(degree(poly_diff((p : List[Real]))))"))
  let t2512 = @meson.asm_meson_tac(@list.List([normal_id(), nonconstant()]))
  let t2513 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) < (y : Real)) == (!(x == y) && !(y < x))"))]))
  let t2514 = @tactics.disch_then(fn(x2309 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2310 = @tactics.subst1_tac(x2309)
    fn(x2311 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2310(x2311)
    }
  })
  let t2515 = @meson.asm_meson_tac(@list.List([@equal.gsym(poly_pneg_last()), nonconstant()]))
  let t2516 = @rqe_tactics_ext.claim(@term_syntax.parse_term("LAST(pneg((p : List[Real]))) == LAST(p)"))
  let t2517 = @tactics.then_tac(@tactics.pop_assum(fn(x2306 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2307 = @tactics.mp_tac(x2306)
    fn(x2308 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2307(x2308)
    }
  }), @int.arith_tac)
  let t2518 = @meson.asm_meson_tac(@list.List([nonconstant(), normal(), @rqe_list.length_nz(), @rqe_list.length_1(), @poly.degree()]))
  let t2519 = @rqe_tactics_ext.claim(@term_syntax.parse_term("!(LENGTH((p : List[_])) == 1)"))
  let t2520 = @meson.asm_meson_tac(@list.List([nonconstant(), normal(), @rqe_list.length_nz(), @rqe_list.length_0(), @poly.degree()]))
  let t2521 = @rqe_tactics_ext.claim(@term_syntax.parse_term("!(LENGTH((p : List[_])) == 0)"))
  let t2522 = @tactics.disch_then(fn(x2303 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2304 = @tactics.subst1_tac(x2303)
    fn(x2305 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2304(x2305)
    }
  })
  let t2523 = @meson.asm_meson_tac(@list.List([nonconstant(), normal()]))
  let t2524 = @rqe_tactics_ext.claim(@term_syntax.parse_term("normalize((p : List[Real])) == p"))
  let t2525 = @simp.rewrite_tac(@list.List([@poly.degree()]))
  let t2526 = @simp.rewrite_tac(@list.List([degree_pneg()]))
  let t2527 = @tactics.match_mp_tac(pow_unbb_con())
  let t2528 = @meson.asm_meson_tac(@list.List([nonconstant()]))
  let t2529 = @rqe_tactics_ext.match_eq_mp_tac(normal_pneg())
  let t2530 = @tactics.match_mp_tac(lim_poly2())
  let t2531 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2532 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(n : Num) => LAST(pneg((p : List[Real]))) * pow(real_of_num(n), degree(pneg(p)))"))
  let t2533 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("real_of_num(1)"))
  let t2534 = @tactics.match_mp_tac(mua_quotient_limit_neg())
  let t2535 = @tactics.disj_cases_tac(@bool.ispec(@term_syntax.parse_term("degree((p : List[Real]))"), @arith.even_or_odd()))
  let t2536 = @simp.rewrite_tac(@list.List([poly_pneg()]))
  let t2537 = @rqe_tactics_ext.claim(@term_syntax.parse_term("mono_unbounded_below((n : Num) => poly((p : List[Real]), -real_of_num(n)))"))
  let t2538 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t2537, t2536, t2535, t2534, t2533, t2532, t2531, @calc_rat.real_arith_tac, @tactics.beta_tac, t2530, t2529, t2528, t2527, @tactics.strip_tac, t2526, t2525, t2524, t2523, t2522, t2521, t2520, @tactics.strip_tac, t2519, t2518, t2517, t2516, t2515, t2514, t2513, @tactics.strip_tac, t2512, @tactics.strip_tac, t2511, t2510, @tactics.strip_tac, t2509, t2508, @tactics.strip_tac, t2507, t2506, t2505, @tactics.strip_tac, t2504, t2503, t2502, t2501, t2500, t2499, @tactics.strip_tac, t2498, t2497, t2496, t2495, @tactics.strip_tac, @rqe_tactics_ext.label_all_tac, t2494, @tactics.strip_tac, t2493, t2492, t2491, t2490, t2489, t2488, @tactics.strip_tac, t2487, t2486, t2485, @tactics.strip_tac, t2484, t2483, t2482, t2481, t2480, t2479, t2478, t2477, @rqe_tactics_ext.label_all_tac, t2476, t2475, t2474, @rewrites.real_simp_tac, t2473, t2472, t2471, @calc_rat.real_arith_tac, t2470, t2469, @tactics.strip_tac, t2468, t2467, t2466, @tactics.strip_tac, t2465, t2464, @tactics.strip_tac, t2463, t2462, t2461, t2460, t2459, t2458, t2457, @tactics.strip_tac, t2456, t2455, t2454, t2453, @tactics.strip_tac, @rqe_tactics_ext.label_all_tac, t2452, @tactics.strip_tac, t2451, t2450, t2449, t2448, t2447, t2446, @tactics.strip_tac, t2445, t2444, t2443, @tactics.strip_tac, t2442, t2441, t2440, t2439, @tactics.strip_tac, t2438, t2437, t2436, t2435, t2434, t2433, @tactics.strip_tac, t2432, t2431, @tactics.strip_tac, @rqe_tactics_ext.label_all_tac, t2430, t2429, @tactics.strip_tac, t2428, t2427, t2426, t2425, t2424, t2423, t2422, @tactics.strip_tac, t2421, t2420, t2419, t2418, @tactics.strip_tac, t2417, t2416, t2415, @tactics.strip_tac, t2414, t2413, @tactics.strip_tac, t2412, @rqe_tactics_ext.label_all_tac, t2411, @tactics.strip_tac, t2410, t2409, t2408, t2407, t2406, @calc_rat.real_arith_tac])
  poly_diff_down_left_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], nonconstant(p) && (∃ X : Real, ∀ x : Real, x < X → real_of_num(0) < poly(poly_diff(p), x)) → (∃ Y : Real, ∀ y : Real, y < Y → poly(p, y) < real_of_num(0))"), t2538))
}

///|
let poly_diff_down_left_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_DIFF_DOWN_LEFT")

///|
/// `POLY_DIFF_DOWN_LEFT`
pub fn poly_diff_down_left() -> @kernel.Thm {
  poly_diff_down_left_c.get()
}

///|
/// POLY_DIFF_DOWN_LEFT2
fn step_126() -> Unit raise {
  let t2542 = @tactics.then_tac(@tactics.pop_assum(fn(x2539 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2540 = @tactics.mp_tac(x2539)
    fn(x2541 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2540(x2541)
    }
  }), @calc_rat.real_arith_tac)
  let t2543 = @tactics.first_assum(@tactics.match_mp_tac)
  let t2544 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2545 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("min((X : Real), (Y : Real)) - real_of_num(1)"))
  let t2546 = @meson.asm_meson_tac(@list.List([]))
  let t2547 = @simp.asm_rewrite_tac(@list.List([]))
  let t2548 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(p : List[Real])"), poly_diff_down_left()))
  let t2549 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t2548, t2547, @tactics.ants_tac, t2546, @tactics.strip_tac, t2545, t2544, @calc_rat.real_arith_tac, t2543, t2542])
  poly_diff_down_left2_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], ∀ X : Real, nonconstant(p) && (∀ x : Real, x < X → real_of_num(0) < poly(poly_diff(p), x)) → (∃ Y : Real, Y < X && (∀ y : Real, y < Y → poly(p, y) < real_of_num(0)))"), t2549))
}

///|
let poly_diff_down_left2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_DIFF_DOWN_LEFT2")

///|
/// `POLY_DIFF_DOWN_LEFT2`
pub fn poly_diff_down_left2() -> @kernel.Thm {
  poly_diff_down_left2_c.get()
}

///|
/// POLY_DIFF_UP_LEFT2
fn step_127() -> Unit raise {
  let t2553 = @tactics.then_tac(@tactics.pop_assum(fn(x2550 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2551 = @tactics.mp_tac(x2550)
    fn(x2552 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2551(x2552)
    }
  }), @calc_rat.real_arith_tac)
  let t2554 = @tactics.first_assum(@tactics.match_mp_tac)
  let t2555 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2556 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("min((X : Real), (Y : Real)) - real_of_num(1)"))
  let t2557 = @meson.asm_meson_tac(@list.List([]))
  let t2558 = @simp.asm_rewrite_tac(@list.List([]))
  let t2559 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(p : List[Real])"), poly_diff_up_left()))
  let t2560 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t2559, t2558, @tactics.ants_tac, t2557, @tactics.strip_tac, t2556, t2555, @calc_rat.real_arith_tac, t2554, t2553])
  poly_diff_up_left2_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], ∀ X : Real, nonconstant(p) && (∀ x : Real, x < X → poly(poly_diff(p), x) < real_of_num(0)) → (∃ Y : Real, Y < X && (∀ y : Real, y < Y → real_of_num(0) < poly(p, y)))"), t2560))
}

///|
let poly_diff_up_left2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_DIFF_UP_LEFT2")

///|
/// `POLY_DIFF_UP_LEFT2`
pub fn poly_diff_up_left2() -> @kernel.Thm {
  poly_diff_up_left2_c.get()
}

///|
/// POLY_DIFF_DOWN_LEFT3
fn step_128() -> Unit raise {
  let t2564 = @tactics.then_tac(@tactics.pop_assum(fn(x2561 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2562 = @tactics.mp_tac(x2561)
    fn(x2563 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2562(x2563)
    }
  }), @calc_rat.real_arith_tac)
  let t2565 = @tactics.first_assum(@tactics.match_mp_tac)
  let t2566 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2567 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("min((X : Real), (Y : Real)) - real_of_num(1)"))
  let t2568 = @meson.asm_meson_tac(@list.List([]))
  let t2569 = @simp.asm_rewrite_tac(@list.List([]))
  let t2570 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(p : List[Real])"), poly_diff_down_left()))
  let t2571 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t2570, t2569, @tactics.ants_tac, t2568, @tactics.strip_tac, t2567, t2566, @calc_rat.real_arith_tac, t2565, t2564])
  poly_diff_down_left3_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], ∀ p' : List[Real], ∀ X : Real, nonconstant(p) → poly_diff(p) == p' → (∀ x : Real, x < X → real_of_num(0) < poly(p', x)) → (∃ Y : Real, Y < X && (∀ y : Real, y < Y → poly(p, y) < real_of_num(0)))"), t2571))
}

///|
let poly_diff_down_left3_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_DIFF_DOWN_LEFT3")

///|
/// `POLY_DIFF_DOWN_LEFT3`
pub fn poly_diff_down_left3() -> @kernel.Thm {
  poly_diff_down_left3_c.get()
}

///|
/// POLY_DIFF_UP_LEFT3
fn step_129() -> Unit raise {
  let t2575 = @tactics.then_tac(@tactics.pop_assum(fn(x2572 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2573 = @tactics.mp_tac(x2572)
    fn(x2574 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2573(x2574)
    }
  }), @calc_rat.real_arith_tac)
  let t2576 = @tactics.first_assum(@tactics.match_mp_tac)
  let t2577 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2578 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("min((X : Real), (Y : Real)) - real_of_num(1)"))
  let t2579 = @meson.asm_meson_tac(@list.List([]))
  let t2580 = @simp.asm_rewrite_tac(@list.List([]))
  let t2581 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(p : List[Real])"), poly_diff_up_left()))
  let t2582 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t2581, t2580, @tactics.ants_tac, t2579, @tactics.strip_tac, t2578, t2577, @calc_rat.real_arith_tac, t2576, t2575])
  poly_diff_up_left3_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], ∀ p' : List[Real], ∀ X : Real, nonconstant(p) → poly_diff(p) == p' → (∀ x : Real, x < X → poly(p', x) < real_of_num(0)) → (∃ Y : Real, Y < X && (∀ y : Real, y < Y → real_of_num(0) < poly(p, y)))"), t2582))
}

///|
let poly_diff_up_left3_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_DIFF_UP_LEFT3")

///|
/// `POLY_DIFF_UP_LEFT3`
pub fn poly_diff_up_left3() -> @kernel.Thm {
  poly_diff_up_left3_c.get()
}

///|
/// POLY_DIFF_DOWN_LEFT4
fn step_130() -> Unit raise {
  let t2591 = @tactics.then_tac(@tactics.pop_assum(fn(x2588 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2589 = @tactics.mp_tac(x2588)
    fn(x2590 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2589(x2590)
    }
  }), @calc_rat.real_arith_tac)
  let t2592 = @tactics.first_assum(@tactics.match_mp_tac)
  let t2593 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2594 = @tactics.pop_assum(fn(x2585 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2586 = @tactics.mp_tac(x2585)
    fn(x2587 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2586(x2587)
    }
  })
  let t2595 = @tactics.pop_assum(@rqe_tactics_ext.ignore_)
  let t2596 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(Y : Real) - real_of_num(1)"))
  let t2597 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2598 = @simp.asm_rewrite_tac(@list.List([]))
  let t2583 = @term_syntax.parse_term("(X : Real)")
  let t2584 = @term_syntax.parse_term("(p' : List[Real])")
  let t2599 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : List[Real])"), t2584, t2583]), poly_diff_down_left3()))
  let t2600 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t2599, t2598, t2597, t2596, @tactics.strip_tac, t2595, t2594, @calc_rat.real_arith_tac, t2593, t2592, t2591])
  poly_diff_down_left4_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], ∀ p' : List[Real], ∀ X : Real, nonconstant(p) → poly_diff(p) == p' → (∀ x : Real, x < X → real_of_num(0) < poly(p', x)) → (∃ Y : Real, Y < X && (∀ y : Real, y <= Y → poly(p, y) < real_of_num(0)))"), t2600))
}

///|
let poly_diff_down_left4_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_DIFF_DOWN_LEFT4")

///|
/// `POLY_DIFF_DOWN_LEFT4`
pub fn poly_diff_down_left4() -> @kernel.Thm {
  poly_diff_down_left4_c.get()
}

///|
/// POLY_DIFF_UP_LEFT4
fn step_131() -> Unit raise {
  let t2609 = @tactics.then_tac(@tactics.pop_assum(fn(x2606 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2607 = @tactics.mp_tac(x2606)
    fn(x2608 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2607(x2608)
    }
  }), @calc_rat.real_arith_tac)
  let t2610 = @tactics.first_assum(@tactics.match_mp_tac)
  let t2611 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2612 = @tactics.pop_assum(fn(x2603 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2604 = @tactics.mp_tac(x2603)
    fn(x2605 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2604(x2605)
    }
  })
  let t2613 = @tactics.pop_assum(@rqe_tactics_ext.ignore_)
  let t2614 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(Y : Real) - real_of_num(1)"))
  let t2615 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2616 = @simp.asm_rewrite_tac(@list.List([]))
  let t2601 = @term_syntax.parse_term("(X : Real)")
  let t2602 = @term_syntax.parse_term("(p' : List[Real])")
  let t2617 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : List[Real])"), t2602, t2601]), poly_diff_up_left3()))
  let t2618 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t2617, t2616, t2615, t2614, @tactics.strip_tac, t2613, t2612, @calc_rat.real_arith_tac, t2611, t2610, t2609])
  poly_diff_up_left4_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], ∀ p' : List[Real], ∀ X : Real, nonconstant(p) → poly_diff(p) == p' → (∀ x : Real, x < X → poly(p', x) < real_of_num(0)) → (∃ Y : Real, Y < X && (∀ y : Real, y <= Y → real_of_num(0) < poly(p, y)))"), t2618))
}

///|
let poly_diff_up_left4_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_DIFF_UP_LEFT4")

///|
/// `POLY_DIFF_UP_LEFT4`
pub fn poly_diff_up_left4() -> @kernel.Thm {
  poly_diff_up_left4_c.get()
}

///|
/// POLY_DIFF_DOWN_LEFT5
fn step_132() -> Unit raise {
  let t2619 = @meson.asm_meson_tac(@list.List([poly_diff_down_left4()]))
  let t2620 = @list.List([@simp.rewrite_tac(@list.List([@realax.real_gt()])), t2619])
  poly_diff_down_left5_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], ∀ p' : List[Real], ∀ X : Real, nonconstant(p) → poly_diff(p) == p' → (∀ x : Real, x < X → poly(p', x) > real_of_num(0)) → (∃ Y : Real, Y < X && (∀ y : Real, y <= Y → poly(p, y) < real_of_num(0)))"), t2620))
}

///|
let poly_diff_down_left5_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_DIFF_DOWN_LEFT5")

///|
/// `POLY_DIFF_DOWN_LEFT5`
pub fn poly_diff_down_left5() -> @kernel.Thm {
  poly_diff_down_left5_c.get()
}

///|
/// POLY_DIFF_UP_LEFT5
fn step_133() -> Unit raise {
  let t2621 = @meson.meson_tac(@list.List([poly_diff_up_left4()]))
  let t2622 = @list.List([@simp.rewrite_tac(@list.List([@realax.real_gt()])), t2621])
  poly_diff_up_left5_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], ∀ p' : List[Real], ∀ X : Real, nonconstant(p) → poly_diff(p) == p' → (∀ x : Real, x < X → poly(p', x) < real_of_num(0)) → (∃ Y : Real, Y < X && (∀ y : Real, y <= Y → poly(p, y) > real_of_num(0)))"), t2622))
}

///|
let poly_diff_up_left5_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_DIFF_UP_LEFT5")

///|
/// `POLY_DIFF_UP_LEFT5`
pub fn poly_diff_up_left5() -> @kernel.Thm {
  poly_diff_up_left5_c.get()
}

///|
/// NORMAL_PDIFF_LEM
fn step_134() -> Unit raise {
  let t2624 = @meson.asm_meson_tac(@list.List([normal(), @poly.poly_diff_aux()]))
  let t2625 = @tactics.disch_then(fn(x2623 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @rqe_tactics_ext.rewrite_assums(@rqe_lib.list(x2623))
  })
  let t2626 = @meson.asm_meson_tac(@list_rewrites.list_rewrites().val)
  let t2627 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(t : List[_]) == NIL"))
  let t2628 = @meson.asm_meson_tac(@list.List([poly_diff_aux_normal(), @int.arith_rule(@term_syntax.parse_term("!(1 == 0)"))]))
  let t2629 = @tactics.match_mp_tac(normal_cons())
  let t2630 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2631 = @simp.rewrite_tac(@list.List([@poly.poly_diff(), @poly.poly_diff_aux(), @lists.not_cons_nil(), @lists.tl()]))
  let t2632 = @simp.rewrite_tac(@list.List([nonconstant()]))
  let t2633 = @list.List([@lists.list_induct_tac, @simp.rewrite_tac(@list.List([normal(), @poly.poly_diff(), @poly.poly_diff_aux()])), t2632, t2631, t2630, t2629, t2628, t2627, t2626, t2625, t2624])
  normal_pdiff_lem_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], normal(poly_diff(p)) → nonconstant(p)"), t2633))
}

///|
let normal_pdiff_lem_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NORMAL_PDIFF_LEM")

///|
/// `NORMAL_PDIFF_LEM`
pub fn normal_pdiff_lem() -> @kernel.Thm {
  normal_pdiff_lem_c.get()
}

///|
/// NORMAL_PDIFF
fn step_135() -> Unit raise {
  let t2634 = @list.List([@meson.meson_tac(@list.List([normal_pdiff_lem(), poly_diff_normal()]))])
  normal_pdiff_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], nonconstant(p) == normal(poly_diff(p))"), t2634))
}

///|
let normal_pdiff_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NORMAL_PDIFF")

///|
/// `NORMAL_PDIFF`
pub fn normal_pdiff() -> @kernel.Thm {
  normal_pdiff_c.get()
}

///|
/// POLY_DIFF_UP_RIGHT2
fn step_136() -> Unit raise {
  let t2639 = @tactics.then_tac(@tactics.pop_assum(fn(x2636 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2637 = @tactics.mp_tac(x2636)
    fn(x2638 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2637(x2638)
    }
  }), @calc_rat.real_arith_tac)
  let t2640 = @tactics.first_assum(@tactics.match_mp_tac)
  let t2641 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2642 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("max((X : Real), (Y : Real)) + real_of_num(1)"))
  let t2643 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2644 = @meson.asm_meson_tac(@list.List([]))
  let t2645 = @simp.asm_rewrite_tac(@list.List([]))
  let t2635 = @bool.gen_all(poly_diff_up_right())
  let t2646 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : List[Real])")]), t2635))
  let t2647 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t2646, t2645, @tactics.ants_tac, t2644, t2643, t2642, @tactics.strip_tac, @calc_rat.real_arith_tac, t2641, t2640, t2639])
  poly_diff_up_right2_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], ∀ p' : List[Real], ∀ X : Real, nonconstant(p) → poly_diff(p) == p' → (∀ x : Real, X < x → real_of_num(0) < poly(p', x)) → (∃ Y : Real, X < Y && (∀ y : Real, Y <= y → real_of_num(0) < poly(p, y)))"), t2647))
}

///|
let poly_diff_up_right2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_DIFF_UP_RIGHT2")

///|
/// `POLY_DIFF_UP_RIGHT2`
pub fn poly_diff_up_right2() -> @kernel.Thm {
  poly_diff_up_right2_c.get()
}

///|
/// POLY_DIFF_DOWN_RIGHT2
fn step_137() -> Unit raise {
  let t2652 = @tactics.then_tac(@tactics.pop_assum(fn(x2649 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2650 = @tactics.mp_tac(x2649)
    fn(x2651 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2650(x2651)
    }
  }), @calc_rat.real_arith_tac)
  let t2653 = @tactics.first_assum(@tactics.match_mp_tac)
  let t2654 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2655 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("max((X : Real), (Y : Real)) + real_of_num(1)"))
  let t2656 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2657 = @meson.asm_meson_tac(@list.List([]))
  let t2658 = @simp.asm_rewrite_tac(@list.List([]))
  let t2648 = @bool.gen_all(poly_diff_down_right())
  let t2659 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : List[Real])")]), t2648))
  let t2660 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t2659, t2658, @tactics.ants_tac, t2657, t2656, t2655, @tactics.strip_tac, @calc_rat.real_arith_tac, t2654, t2653, t2652])
  poly_diff_down_right2_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], ∀ p' : List[Real], ∀ X : Real, nonconstant(p) → poly_diff(p) == p' → (∀ x : Real, X < x → poly(p', x) < real_of_num(0)) → (∃ Y : Real, X < Y && (∀ y : Real, Y <= y → poly(p, y) < real_of_num(0)))"), t2660))
}

///|
let poly_diff_down_right2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_DIFF_DOWN_RIGHT2")

///|
/// `POLY_DIFF_DOWN_RIGHT2`
pub fn poly_diff_down_right2() -> @kernel.Thm {
  poly_diff_down_right2_c.get()
}

///|
/// POLY_DIFF_UP_RIGHT3
fn step_138() -> Unit raise {
  let t2661 = @meson.meson_tac(@list.List([poly_diff_up_right2()]))
  let t2662 = @list.List([@simp.rewrite_tac(@list.List([@realax.real_gt(), @realax.real_ge()])), t2661])
  poly_diff_up_right3_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], ∀ p' : List[Real], ∀ X : Real, nonconstant(p) → poly_diff(p) == p' → (∀ x : Real, X < x → poly(p', x) > real_of_num(0)) → (∃ Y : Real, X < Y && (∀ y : Real, Y <= y → poly(p, y) > real_of_num(0)))"), t2662))
}

///|
let poly_diff_up_right3_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_DIFF_UP_RIGHT3")

///|
/// `POLY_DIFF_UP_RIGHT3`
pub fn poly_diff_up_right3() -> @kernel.Thm {
  poly_diff_up_right3_c.get()
}

///|
/// POLY_DIFF_DOWN_RIGHT3
fn step_139() -> Unit raise {
  let t2663 = @meson.meson_tac(@list.List([poly_diff_down_right2()]))
  let t2664 = @list.List([@simp.rewrite_tac(@list.List([@realax.real_gt(), @realax.real_ge()])), t2663])
  poly_diff_down_right3_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[Real], ∀ p' : List[Real], ∀ X : Real, nonconstant(p) → poly_diff(p) == p' → (∀ x : Real, X < x → poly(p', x) < real_of_num(0)) → (∃ Y : Real, X < Y && (∀ y : Real, Y <= y → poly(p, y) < real_of_num(0)))"), t2664))
}

///|
let poly_diff_down_right3_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_DIFF_DOWN_RIGHT3")

///|
/// `POLY_DIFF_DOWN_RIGHT3`
pub fn poly_diff_down_right3() -> @kernel.Thm {
  poly_diff_down_right3_c.get()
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
  step_90()
  step_91()
  step_92()
  step_93()
  step_94()
  step_95()
  step_96()
  step_97()
  step_98()
  step_99()
  step_100()
  step_101()
  step_102()
  step_103()
  step_104()
  step_105()
  step_106()
  step_107()
  step_108()
  step_109()
  step_110()
  step_111()
  step_112()
  step_113()
  step_114()
  step_115()
  step_116()
  step_117()
  step_118()
  step_119()
  step_120()
  step_121()
  step_122()
  step_123()
  step_124()
  step_125()
  step_126()
  step_127()
  step_128()
  step_129()
  step_130()
  step_131()
  step_132()
  step_133()
  step_134()
  step_135()
  step_136()
  step_137()
  step_138()
  step_139()
}

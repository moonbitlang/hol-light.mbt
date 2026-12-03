// Translated from upstream Rqe/inferisign_thms.ml; edit this file directly.

///|
/// inferisign_lem00
fn step_1() -> Unit raise {
  let t1 = @simp.asm_rewrite_tac(@list.List([]))
  let t2 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(x3 : _)"))
  let t3 = @tactics.match_mp_tac(@realarith.real_lt_trans())
  let t4 = @simp.asm_rewrite_tac(@list.List([]))
  let t5 = @tactics.first_assum(@tactics.match_mp_tac)
  let t6 = @simp.asm_rewrite_tac(@list.List([]))
  let t7 = @tactics.first_assum(@tactics.match_mp_tac)
  let t8 = @simp.asm_rewrite_tac(@list.List([]))
  let t9 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(x3 : _)"))
  let t10 = @tactics.match_mp_tac(@realarith.real_lt_trans())
  let t11 = @simp.asm_rewrite_tac(@list.List([]))
  let t12 = @tactics.first_assum(@tactics.match_mp_tac)
  let t13 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t12, t11, t10, t9, t8, t7, t6, t5, t4, t3, t2, t1])
  inferisign_lem00_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("(x1 : Real) < (x3 : Real) → x3 < (x2 : Real) → (∀ x : Real, x1 < x && x < x2 → (P : (Real) -> Bool)(x)) → (∀ x : Real, x1 < x && x < x3 → P(x)) && (∀ x : Real, x == x3 → P(x)) && (∀ x : Real, x3 < x && x < x2 → P(x))"), t13))
}

///|
let inferisign_lem00_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("inferisign_lem00")

///|
/// `inferisign_lem00`
pub fn inferisign_lem00() -> @kernel.Thm {
  inferisign_lem00_c.get()
}

///|
/// neg_neg_neq_thm
fn step_2() -> Unit raise {
  let t54 = @meson.asm_meson_tac(@list.List([]))
  let t55 = @simp.asm_rewrite_tac(@list.List([]))
  let t56 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(x'' : _)"))
  let t57 = @tactics.match_mp_tac(@realarith.real_lt_trans())
  let t58 = @simp.asm_rewrite_tac(@list.List([]))
  let t59 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(x' : _)"))
  let t60 = @tactics.match_mp_tac(@realarith.real_lt_trans())
  let t61 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(x : Real) < (x''' : Real) && x''' < (y : Real)"))
  let t62 = @simp.asm_rewrite_tac(@list.List([]))
  let t53 = @simp.rewrite_rule(@list.List([@realax.real_gt()]))(@poly.poly_ivt_neg())
  let t51 = @term_syntax.parse_term("(x'' : Real)")
  let t52 = @term_syntax.parse_term("(x' : Real)")
  let t63 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("poly_diff((p : List[Real]))"), t52, t51]), t53))
  let t64 = @simp.asm_rewrite_tac(@list.List([]))
  let t65 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(z : _)"))
  let t66 = @tactics.match_mp_tac(@realarith.real_lt_trans())
  let t67 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(x' : Real) < (x'' : Real)"))
  let t68 = @rqe_tactics_ext.repeat_n(3L, @tactics.pop_assum(fn(x48 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s49 = @tactics.mp_tac(x48)
    fn(x50 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s49(x50)
    }
  }))
  let t69 = @tactics.repeat_tac(@tactics.strip_tac)
  let t70 = @simp.asm_rewrite_tac(@list.List([@rqe_real.real_mul_lt()]))
  let t71 = @tactics.pop_assum(fn(x45 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s46 = @tactics.mp_tac(x45)
    fn(x47 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s46(x47)
    }
  })
  let t72 = @tactics.pop_assum(fn(x42 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s43 = @tactics.mp_tac(x42)
    fn(x44 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s43(x44)
    }
  })
  let t73 = @tactics.pop_assum(x => @rqe_tactics_ext.ignore_(x))
  let t74 = @rqe_tactics_ext.claim(@term_syntax.parse_term("((y : Real) - (z : Real)) * poly(poly_diff((p : List[Real])), (x'' : Real)) < real_of_num(0)"))
  let t75 = @tactics.then_tac(@tactics.use_then("Z-11", fn(x39 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s40 = @tactics.mp_tac(x39)
    fn(x41 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s40(x41)
    }
  }), @calc_rat.real_arith_tac)
  let t76 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < (y : Real) - (z : Real)"))
  let t77 = @tactics.use_then("Z-9", fn(x36 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s37 = @tactics.mp_tac(x36)
    fn(x38 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s37(x38)
    }
  })
  let t78 = @tactics.use_then("Z-13", fn(x33 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s34 = @tactics.mp_tac(x33)
    fn(x35 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s34(x35)
    }
  })
  let t79 = @rqe_tactics_ext.claim(@term_syntax.parse_term("poly((p : List[Real]), (y : Real)) - poly(p, (z : Real)) < real_of_num(0)"))
  let t80 = @simp.asm_rewrite_tac(@list.List([]))
  let t31 = @term_syntax.parse_term("(y : Real)")
  let t32 = @term_syntax.parse_term("(z : Real)")
  let t81 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : List[Real])"), t32, t31]), @poly.poly_mvt()))
  let t82 = @tactics.then_tac(@tactics.use_then("Z-1", fn(x28 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s29 = @tactics.mp_tac(x28)
    fn(x30 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s29(x30)
    }
  }), @calc_rat.real_arith_tac)
  let t83 = @tactics.then_tac(@tactics.use_then("Z-8", fn(x25 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s26 = @tactics.mp_tac(x25)
    fn(x27 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s26(x27)
    }
  }), @calc_rat.real_arith_tac)
  let t84 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < (z : Real) - (x : Real)"))
  let t85 = @tactics.repeat_tac(@tactics.strip_tac)
  let t86 = @simp.asm_rewrite_tac(@list.List([@rqe_real.real_mul_gt()]))
  let t87 = @tactics.then_tac(@rqe_tactics_ext.repeat_n(2L, @tactics.pop_assum(fn(x22 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s23 = @tactics.mp_tac(x22)
    fn(x24 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s23(x24)
    }
  })), @calc_rat.real_arith_tac)
  let t88 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < ((z : Real) - (x : Real)) * poly(poly_diff((p : List[Real])), (x' : Real))"))
  let t89 = @tactics.use_then("Z-8", fn(x19 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s20 = @tactics.mp_tac(x19)
    fn(x21 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s20(x21)
    }
  })
  let t90 = @tactics.use_then("Z-3", fn(x16 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s17 = @tactics.mp_tac(x16)
    fn(x18 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s17(x18)
    }
  })
  let t91 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < poly((p : List[Real]), (z : Real)) - poly(p, (x : Real))"))
  let t92 = @simp.asm_rewrite_tac(@list.List([]))
  let t14 = @term_syntax.parse_term("(z : Real)")
  let t15 = @term_syntax.parse_term("(x : Real)")
  let t93 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : List[Real])"), t15, t14]), @poly.poly_mvt()))
  let t94 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((x : Real) < (y : Real)) == !(y <= x)"))]))
  let t95 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t94, @tactics.strip_tac, t93, t92, @tactics.strip_tac, t91, @rqe_tactics_ext.label_all_tac, t90, t89, @calc_rat.real_arith_tac, @tactics.strip_tac, t88, t87, t86, t85, t84, @rqe_tactics_ext.label_all_tac, t83, @rqe_tactics_ext.label_all_tac, t82, t81, t80, @tactics.strip_tac, t79, @rqe_tactics_ext.label_all_tac, t78, t77, @calc_rat.real_arith_tac, @tactics.strip_tac, t76, @rqe_tactics_ext.label_all_tac, t75, @tactics.strip_tac, t74, t73, t72, t71, @calc_rat.real_arith_tac, t70, t69, t68, @calc_rat.real_arith_tac, t67, t66, t65, t64, @tactics.strip_tac, t63, t62, @tactics.strip_tac, t61, @tactics.strip_tac, t60, t59, t58, t57, t56, t55, t54])
  neg_neg_neq_thm_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, ∀ p : List[Real], x < y && poly(p, x) < real_of_num(0) && poly(p, y) < real_of_num(0) && (∀ z : Real, x < z && z < y → !(poly(poly_diff(p), z) == real_of_num(0))) → (∀ z : Real, x < z && z < y → poly(p, z) < real_of_num(0))"), t95))
}

///|
let neg_neg_neq_thm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("neg_neg_neq_thm")

///|
/// `neg_neg_neq_thm`
pub fn neg_neg_neq_thm() -> @kernel.Thm {
  neg_neg_neq_thm_c.get()
}

///|
/// neg_neg_neq_thm2
fn step_3() -> Unit raise {
  let t96 = @meson.asm_meson_tac(@list.List([]))
  let t97 = @tactics.match_mp_tac(neg_neg_neq_thm())
  let t98 = @list.List([@rqe_tactics_ext.repeat_n(7L, @tactics.strip_tac), t97, t96])
  neg_neg_neq_thm2_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, ∀ p : List[Real], x < y → poly(p, x) < real_of_num(0) → poly(p, y) < real_of_num(0) → (∀ z : Real, x < z && z < y → !(poly(poly_diff(p), z) == real_of_num(0))) → (∀ z : Real, x < z && z < y → poly(p, z) < real_of_num(0))"), t98))
}

///|
let neg_neg_neq_thm2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("neg_neg_neq_thm2")

///|
/// `neg_neg_neq_thm2`
pub fn neg_neg_neq_thm2() -> @kernel.Thm {
  neg_neg_neq_thm2_c.get()
}

///|
/// pos_pos_neq_thm
fn step_4() -> Unit raise {
  let t139 = @meson.asm_meson_tac(@list.List([]))
  let t140 = @simp.asm_rewrite_tac(@list.List([]))
  let t141 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(x'' : _)"))
  let t142 = @tactics.match_mp_tac(@realarith.real_lt_trans())
  let t143 = @simp.asm_rewrite_tac(@list.List([]))
  let t144 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(x' : _)"))
  let t145 = @tactics.match_mp_tac(@realarith.real_lt_trans())
  let t146 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(x : Real) < (x''' : Real) && x''' < (y : Real)"))
  let t147 = @simp.asm_rewrite_tac(@list.List([]))
  let t138 = @simp.rewrite_rule(@list.List([@realax.real_gt()]))(@poly.poly_ivt_pos())
  let t136 = @term_syntax.parse_term("(x'' : Real)")
  let t137 = @term_syntax.parse_term("(x' : Real)")
  let t148 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("poly_diff((p : List[Real]))"), t137, t136]), t138))
  let t149 = @simp.asm_rewrite_tac(@list.List([]))
  let t150 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(z : _)"))
  let t151 = @tactics.match_mp_tac(@realarith.real_lt_trans())
  let t152 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(x' : Real) < (x'' : Real)"))
  let t153 = @rqe_tactics_ext.repeat_n(3L, @tactics.pop_assum(fn(x133 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s134 = @tactics.mp_tac(x133)
    fn(x135 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s134(x135)
    }
  }))
  let t154 = @tactics.repeat_tac(@tactics.strip_tac)
  let t155 = @simp.asm_rewrite_tac(@list.List([@rqe_real.real_mul_gt()]))
  let t156 = @tactics.pop_assum(fn(x130 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s131 = @tactics.mp_tac(x130)
    fn(x132 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s131(x132)
    }
  })
  let t157 = @tactics.pop_assum(fn(x127 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s128 = @tactics.mp_tac(x127)
    fn(x129 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s128(x129)
    }
  })
  let t158 = @tactics.pop_assum(x => @rqe_tactics_ext.ignore_(x))
  let t159 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < ((y : Real) - (z : Real)) * poly(poly_diff((p : List[Real])), (x'' : Real))"))
  let t160 = @tactics.then_tac(@tactics.use_then("Z-11", fn(x124 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s125 = @tactics.mp_tac(x124)
    fn(x126 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s125(x126)
    }
  }), @calc_rat.real_arith_tac)
  let t161 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < (y : Real) - (z : Real)"))
  let t162 = @tactics.use_then("Z-9", fn(x121 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s122 = @tactics.mp_tac(x121)
    fn(x123 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s122(x123)
    }
  })
  let t163 = @tactics.use_then("Z-13", fn(x118 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s119 = @tactics.mp_tac(x118)
    fn(x120 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s119(x120)
    }
  })
  let t164 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < poly((p : List[Real]), (y : Real)) - poly(p, (z : Real))"))
  let t165 = @simp.asm_rewrite_tac(@list.List([]))
  let t116 = @term_syntax.parse_term("(y : Real)")
  let t117 = @term_syntax.parse_term("(z : Real)")
  let t166 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : List[Real])"), t117, t116]), @poly.poly_mvt()))
  let t167 = @tactics.then_tac(@tactics.use_then("Z-1", fn(x113 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s114 = @tactics.mp_tac(x113)
    fn(x115 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s114(x115)
    }
  }), @calc_rat.real_arith_tac)
  let t168 = @tactics.then_tac(@tactics.use_then("Z-8", fn(x110 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s111 = @tactics.mp_tac(x110)
    fn(x112 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s111(x112)
    }
  }), @calc_rat.real_arith_tac)
  let t169 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < (z : Real) - (x : Real)"))
  let t170 = @tactics.repeat_tac(@tactics.strip_tac)
  let t171 = @simp.asm_rewrite_tac(@list.List([@rqe_real.real_mul_lt()]))
  let t172 = @tactics.then_tac(@rqe_tactics_ext.repeat_n(2L, @tactics.pop_assum(fn(x107 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s108 = @tactics.mp_tac(x107)
    fn(x109 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s108(x109)
    }
  })), @calc_rat.real_arith_tac)
  let t173 = @rqe_tactics_ext.claim(@term_syntax.parse_term("((z : Real) - (x : Real)) * poly(poly_diff((p : List[Real])), (x' : Real)) < real_of_num(0)"))
  let t174 = @tactics.use_then("Z-8", fn(x104 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s105 = @tactics.mp_tac(x104)
    fn(x106 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s105(x106)
    }
  })
  let t175 = @tactics.use_then("Z-3", fn(x101 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s102 = @tactics.mp_tac(x101)
    fn(x103 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s102(x103)
    }
  })
  let t176 = @rqe_tactics_ext.claim(@term_syntax.parse_term("poly((p : List[Real]), (z : Real)) - poly(p, (x : Real)) < real_of_num(0)"))
  let t177 = @simp.asm_rewrite_tac(@list.List([]))
  let t99 = @term_syntax.parse_term("(z : Real)")
  let t100 = @term_syntax.parse_term("(x : Real)")
  let t178 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : List[Real])"), t100, t99]), @poly.poly_mvt()))
  let t179 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((x : Real) < (y : Real)) == !(y <= x)"))]))
  let t180 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t179, @tactics.strip_tac, t178, t177, @tactics.strip_tac, t176, @rqe_tactics_ext.label_all_tac, t175, t174, @calc_rat.real_arith_tac, @tactics.strip_tac, t173, t172, t171, t170, t169, @rqe_tactics_ext.label_all_tac, t168, @rqe_tactics_ext.label_all_tac, t167, t166, t165, @tactics.strip_tac, t164, @rqe_tactics_ext.label_all_tac, t163, t162, @calc_rat.real_arith_tac, @tactics.strip_tac, t161, @rqe_tactics_ext.label_all_tac, t160, @tactics.strip_tac, t159, t158, t157, t156, @calc_rat.real_arith_tac, t155, t154, t153, @calc_rat.real_arith_tac, t152, t151, t150, t149, @tactics.strip_tac, t148, t147, @tactics.strip_tac, t146, @tactics.strip_tac, t145, t144, t143, t142, t141, t140, t139])
  pos_pos_neq_thm_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, ∀ p : List[Real], x < y && real_of_num(0) < poly(p, x) && real_of_num(0) < poly(p, y) && (∀ z : Real, x < z && z < y → !(poly(poly_diff(p), z) == real_of_num(0))) → (∀ z : Real, x < z && z < y → real_of_num(0) < poly(p, z))"), t180))
}

///|
let pos_pos_neq_thm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("pos_pos_neq_thm")

///|
/// `pos_pos_neq_thm`
pub fn pos_pos_neq_thm() -> @kernel.Thm {
  pos_pos_neq_thm_c.get()
}

///|
/// pos_pos_neq_thm2
fn step_5() -> Unit raise {
  let t181 = @meson.asm_meson_tac(@list.List([]))
  let t182 = @tactics.match_mp_tac(pos_pos_neq_thm())
  let t183 = @rqe_tactics_ext.repeat_n(7L, @tactics.strip_tac)
  let t184 = @list.List([@simp.rewrite_tac(@list.List([@realax.real_gt()])), t183, t182, t181])
  pos_pos_neq_thm2_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, ∀ p : List[Real], x < y → poly(p, x) > real_of_num(0) → poly(p, y) > real_of_num(0) → (∀ z : Real, x < z && z < y → !(poly(poly_diff(p), z) == real_of_num(0))) → (∀ z : Real, x < z && z < y → poly(p, z) > real_of_num(0))"), t184))
}

///|
let pos_pos_neq_thm2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("pos_pos_neq_thm2")

///|
/// `pos_pos_neq_thm2`
pub fn pos_pos_neq_thm2() -> @kernel.Thm {
  pos_pos_neq_thm2_c.get()
}

///|
/// pos_neg_neq_thm
fn step_6() -> Unit raise {
  let t336 = @meson.asm_meson_tac(@list.List([]))
  let t337 = @simp.asm_rewrite_tac(@list.List([]))
  let t338 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(z : _)"))
  let t339 = @tactics.match_mp_tac(@realarith.real_lt_trans())
  let t340 = @simp.asm_rewrite_tac(@list.List([]))
  let t341 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(X : _)"))
  let t342 = @tactics.match_mp_tac(@realarith.real_lt_trans())
  let t343 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(x : Real) < (M : Real) && M < (y : Real)"))
  let t344 = @tactics.then_tac(@tactics.use_then("Z-5", fn(x333 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s334 = @tactics.mp_tac(x333)
    fn(x335 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s334(x335)
    }
  }), @calc_rat.real_arith_tac)
  let t345 = @tactics.pop_assum(fn(x330 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s331 = @tactics.mp_tac(x330)
    fn(x332 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s331(x332)
    }
  })
  let t346 = @tactics.then_tac(@tactics.pop_assum(fn(x327 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s328 = @tactics.mp_tac(x327)
    fn(x329 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s328(x329)
    }
  }), @tactics.strip_tac)
  let t325 = @term_syntax.parse_term("(M : Real)")
  let t347 = @tactics.disch_then((x326 : @kernel.Thm) => @tactics.x_choose_tac(t325, x326))
  let t348 = @simp.asm_rewrite_tac(@list.List([@realarith.real_entire()]))
  let t349 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) == (y : Real)) == (y == x)"))]))
  let t350 = @simp.asm_rewrite_tac(@list.List([]))
  let t323 = @term_syntax.parse_term("(z : Real)")
  let t324 = @term_syntax.parse_term("(X : Real)")
  let t351 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : List[Real])"), t324, t323]), @poly.poly_mvt()))
  let t352 = @meson.asm_meson_tac(@list.List([]))
  let t353 = @simp.asm_rewrite_tac(@list.List([]))
  let t354 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(M : _)"))
  let t355 = @tactics.match_mp_tac(@realarith.real_lt_trans())
  let t356 = @simp.asm_rewrite_tac(@list.List([]))
  let t357 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(X : _)"))
  let t358 = @tactics.match_mp_tac(@realarith.real_lt_trans())
  let t359 = @simp.asm_rewrite_tac(@list.List([]))
  let t360 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(N : _)"))
  let t361 = @tactics.match_mp_tac(@realarith.real_lt_trans())
  let t362 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(x : Real) < (K : Real) && K < (y : Real)"))
  let t363 = @tactics.then_tac(@tactics.pop_assum(fn(x320 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s321 = @tactics.mp_tac(x320)
    fn(x322 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s321(x322)
    }
  }), @tactics.strip_tac)
  let t318 = @term_syntax.parse_term("(K : Real)")
  let t364 = @tactics.disch_then((x319 : @kernel.Thm) => @tactics.x_choose_tac(t318, x319))
  let t365 = @simp.asm_rewrite_tac(@list.List([]))
  let t317 = @simp.rewrite_rule(@list.List([@realax.real_gt()]))(@poly.poly_ivt_neg())
  let t315 = @term_syntax.parse_term("(M : Real)")
  let t316 = @term_syntax.parse_term("(N : Real)")
  let t366 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("poly_diff((p : List[Real]))"), t316, t315]), t317))
  let t367 = @simp.asm_rewrite_tac(@list.List([]))
  let t368 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(z : _)"))
  let t369 = @tactics.match_mp_tac(@realarith.real_lt_trans())
  let t370 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(N : Real) < (M : Real)"))
  let t371 = @tactics.pop_assum(fn(x312 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s313 = @tactics.mp_tac(x312)
    fn(x314 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s313(x314)
    }
  })
  let t372 = @tactics.pop_assum(fn(x309 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s310 = @tactics.mp_tac(x309)
    fn(x311 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s310(x311)
    }
  })
  let t373 = @tactics.pop_assum(x => @rqe_tactics_ext.ignore_(x))
  let t374 = @tactics.repeat_tac(@tactics.strip_tac)
  let t375 = @simp.rewrite_tac(@list.List([@rqe_real.real_mul_lt()]))
  let t376 = @tactics.pop_assum(fn(x306 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s307 = @tactics.mp_tac(x306)
    fn(x308 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s307(x308)
    }
  })
  let t377 = @tactics.pop_assum(fn(x303 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s304 = @tactics.mp_tac(x303)
    fn(x305 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s304(x305)
    }
  })
  let t378 = @tactics.pop_assum(x => @rqe_tactics_ext.ignore_(x))
  let t379 = @rqe_tactics_ext.claim(@term_syntax.parse_term("((y : Real) - (z : Real)) * poly(poly_diff((p : List[Real])), (M : Real)) < real_of_num(0)"))
  let t380 = @tactics.then_tac(@tactics.use_then("Z-6", fn(x300 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s301 = @tactics.mp_tac(x300)
    fn(x302 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s301(x302)
    }
  }), @calc_rat.real_arith_tac)
  let t381 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < (y : Real) - (z : Real)"))
  let t382 = @tactics.use_then("Z-5", fn(x297 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s298 = @tactics.mp_tac(x297)
    fn(x299 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s298(x299)
    }
  })
  let t383 = @tactics.use_then("Z-12", fn(x294 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s295 = @tactics.mp_tac(x294)
    fn(x296 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s295(x296)
    }
  })
  let t384 = @rqe_tactics_ext.claim(@term_syntax.parse_term("poly((p : List[Real]), (y : Real)) - poly(p, (z : Real)) < real_of_num(0)"))
  let t385 = @tactics.then_tac(@tactics.pop_assum(fn(x291 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s292 = @tactics.mp_tac(x291)
    fn(x293 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s292(x293)
    }
  }), @tactics.strip_tac)
  let t289 = @term_syntax.parse_term("(M : Real)")
  let t386 = @tactics.disch_then((x290 : @kernel.Thm) => @tactics.x_choose_tac(t289, x290))
  let t387 = @tactics.use_then("Z-6", fn(x288 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @simp.rewrite_tac(@rqe_lib.list(x288))
  })
  let t286 = @term_syntax.parse_term("(y : Real)")
  let t287 = @term_syntax.parse_term("(z : Real)")
  let t388 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : List[Real])"), t287, t286]), @poly.poly_mvt()))
  let t389 = @tactics.then_tac(@tactics.use_then("Z-1", fn(x283 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s284 = @tactics.mp_tac(x283)
    fn(x285 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s284(x285)
    }
  }), @calc_rat.real_arith_tac)
  let t390 = @tactics.then_tac(@tactics.use_then("Z-7", fn(x280 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s281 = @tactics.mp_tac(x280)
    fn(x282 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s281(x282)
    }
  }), @calc_rat.real_arith_tac)
  let t391 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < (z : Real) - (X : Real)"))
  let t392 = @tactics.repeat_tac(@tactics.strip_tac)
  let t393 = @simp.asm_rewrite_tac(@list.List([@rqe_real.real_mul_gt()]))
  let t394 = @tactics.then_tac(@tactics.pop_assum(fn(x277 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s278 = @tactics.mp_tac(x277)
    fn(x279 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s278(x279)
    }
  }), @calc_rat.real_arith_tac)
  let t395 = @tactics.use_then("Z-3", fn(x274 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s275 = @tactics.mp_tac(x274)
    fn(x276 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s275(x276)
    }
  })
  let t396 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < ((z : Real) - (X : Real)) * poly(poly_diff((p : List[Real])), (N : Real))"))
  let t397 = @tactics.pop_assum(fn(x271 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s272 = @tactics.mp_tac(x271)
    fn(x273 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s272(x273)
    }
  })
  let t398 = @tactics.then_tac(@tactics.pop_assum(fn(x268 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s269 = @tactics.mp_tac(x268)
    fn(x270 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s269(x270)
    }
  }), @tactics.strip_tac)
  let t266 = @term_syntax.parse_term("(N : Real)")
  let t399 = @tactics.disch_then((x267 : @kernel.Thm) => @tactics.x_choose_tac(t266, x267))
  let t400 = @simp.asm_rewrite_tac(@list.List([]))
  let t264 = @term_syntax.parse_term("(z : Real)")
  let t265 = @term_syntax.parse_term("(X : Real)")
  let t401 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : List[Real])"), t265, t264]), @poly.poly_mvt()))
  let t402 = @simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((x : Real) < (y : Real)) == !(y < x || x == y)"))]))
  let t403 = @tactics.repeat_tac(@tactics.strip_tac)
  let t404 = @meson.asm_meson_tac(@list.List([]))
  let t405 = @simp.asm_rewrite_tac(@list.List([]))
  let t406 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(X : _)"))
  let t407 = @tactics.match_mp_tac(@realarith.real_lt_trans())
  let t408 = @simp.asm_rewrite_tac(@list.List([]))
  let t409 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(z : _)"))
  let t410 = @tactics.match_mp_tac(@realarith.real_lt_trans())
  let t411 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(x : Real) < (M : Real) && M < (y : Real)"))
  let t412 = @tactics.then_tac(@tactics.use_then("Z-4", fn(x261 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s262 = @tactics.mp_tac(x261)
    fn(x263 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s262(x263)
    }
  }), @calc_rat.real_arith_tac)
  let t413 = @tactics.pop_assum(fn(x258 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s259 = @tactics.mp_tac(x258)
    fn(x260 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s259(x260)
    }
  })
  let t414 = @tactics.then_tac(@tactics.pop_assum(fn(x255 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s256 = @tactics.mp_tac(x255)
    fn(x257 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s256(x257)
    }
  }), @tactics.strip_tac)
  let t253 = @term_syntax.parse_term("(M : Real)")
  let t415 = @tactics.disch_then((x254 : @kernel.Thm) => @tactics.x_choose_tac(t253, x254))
  let t416 = @simp.asm_rewrite_tac(@list.List([@realarith.real_entire()]))
  let t417 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) == (y : Real)) == (y == x)"))]))
  let t418 = @simp.asm_rewrite_tac(@list.List([]))
  let t251 = @term_syntax.parse_term("(X : Real)")
  let t252 = @term_syntax.parse_term("(z : Real)")
  let t419 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : List[Real])"), t252, t251]), @poly.poly_mvt()))
  let t420 = @tactics.pop_assum(fn(x250 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x247 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s248 = @tactics.assume_tac(x247)
      fn(x249 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s248(x249)
      }
    })(@equal.gsym(x250))
  })
  let t421 = @meson.asm_meson_tac(@list.List([]))
  let t422 = @simp.asm_rewrite_tac(@list.List([]))
  let t423 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(X : _)"))
  let t424 = @tactics.match_mp_tac(@realarith.real_lt_trans())
  let t425 = @simp.asm_rewrite_tac(@list.List([]))
  let t426 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(M : _)"))
  let t427 = @tactics.match_mp_tac(@realarith.real_lt_trans())
  let t428 = @simp.asm_rewrite_tac(@list.List([]))
  let t429 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(N : _)"))
  let t430 = @tactics.match_mp_tac(@realarith.real_lt_trans())
  let t431 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(x : Real) < (K : Real) && K < (y : Real)"))
  let t432 = @tactics.then_tac(@tactics.pop_assum(fn(x244 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s245 = @tactics.mp_tac(x244)
    fn(x246 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s245(x246)
    }
  }), @tactics.strip_tac)
  let t242 = @term_syntax.parse_term("(K : Real)")
  let t433 = @tactics.disch_then((x243 : @kernel.Thm) => @tactics.x_choose_tac(t242, x243))
  let t434 = @simp.asm_rewrite_tac(@list.List([]))
  let t241 = @simp.rewrite_rule(@list.List([@realax.real_gt()]))(@poly.poly_ivt_pos())
  let t239 = @term_syntax.parse_term("(M : Real)")
  let t240 = @term_syntax.parse_term("(N : Real)")
  let t435 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("poly_diff((p : List[Real]))"), t240, t239]), t241))
  let t436 = @simp.asm_rewrite_tac(@list.List([]))
  let t437 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(z : _)"))
  let t438 = @tactics.match_mp_tac(@realarith.real_lt_trans())
  let t439 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(N : Real) < (M : Real)"))
  let t440 = @tactics.pop_assum(fn(x236 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s237 = @tactics.mp_tac(x236)
    fn(x238 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s237(x238)
    }
  })
  let t441 = @tactics.pop_assum(fn(x233 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s234 = @tactics.mp_tac(x233)
    fn(x235 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s234(x235)
    }
  })
  let t442 = @tactics.pop_assum(x => @rqe_tactics_ext.ignore_(x))
  let t443 = @tactics.repeat_tac(@tactics.strip_tac)
  let t444 = @simp.rewrite_tac(@list.List([@rqe_real.real_mul_gt()]))
  let t445 = @tactics.pop_assum(fn(x230 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s231 = @tactics.mp_tac(x230)
    fn(x232 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s231(x232)
    }
  })
  let t446 = @tactics.pop_assum(fn(x227 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s228 = @tactics.mp_tac(x227)
    fn(x229 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s228(x229)
    }
  })
  let t447 = @tactics.pop_assum(x => @rqe_tactics_ext.ignore_(x))
  let t448 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < ((X : Real) - (z : Real)) * poly(poly_diff((p : List[Real])), (M : Real))"))
  let t449 = @tactics.then_tac(@tactics.use_then("Z-11", fn(x224 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s225 = @tactics.mp_tac(x224)
    fn(x226 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s225(x226)
    }
  }), @calc_rat.real_arith_tac)
  let t450 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < (X : Real) - (z : Real)"))
  let t451 = @tactics.use_then("Z-9", fn(x221 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s222 = @tactics.mp_tac(x221)
    fn(x223 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s222(x223)
    }
  })
  let t452 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < real_of_num(0) - poly((p : List[Real]), (z : Real))"))
  let t453 = @tactics.then_tac(@tactics.pop_assum(fn(x218 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s219 = @tactics.mp_tac(x218)
    fn(x220 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s219(x220)
    }
  }), @tactics.strip_tac)
  let t216 = @term_syntax.parse_term("(M : Real)")
  let t454 = @tactics.disch_then((x217 : @kernel.Thm) => @tactics.x_choose_tac(t216, x217))
  let t455 = @simp.asm_rewrite_tac(@list.List([]))
  let t214 = @term_syntax.parse_term("(X : Real)")
  let t215 = @term_syntax.parse_term("(z : Real)")
  let t456 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : List[Real])"), t215, t214]), @poly.poly_mvt()))
  let t457 = @tactics.then_tac(@tactics.use_then("Z-1", fn(x211 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s212 = @tactics.mp_tac(x211)
    fn(x213 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s212(x213)
    }
  }), @calc_rat.real_arith_tac)
  let t458 = @tactics.then_tac(@tactics.use_then("Z-8", fn(x208 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s209 = @tactics.mp_tac(x208)
    fn(x210 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s209(x210)
    }
  }), @calc_rat.real_arith_tac)
  let t459 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < (z : Real) - (x : Real)"))
  let t460 = @tactics.repeat_tac(@tactics.strip_tac)
  let t461 = @simp.asm_rewrite_tac(@list.List([@rqe_real.real_mul_lt()]))
  let t462 = @tactics.then_tac(@rqe_tactics_ext.repeat_n(2L, @tactics.pop_assum(fn(x205 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s206 = @tactics.mp_tac(x205)
    fn(x207 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s206(x207)
    }
  })), @calc_rat.real_arith_tac)
  let t463 = @rqe_tactics_ext.claim(@term_syntax.parse_term("((z : Real) - (x : Real)) * poly(poly_diff((p : List[Real])), (N : Real)) < real_of_num(0)"))
  let t464 = @tactics.use_then("Z-11", fn(x202 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s203 = @tactics.mp_tac(x202)
    fn(x204 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s203(x204)
    }
  })
  let t465 = @tactics.use_then("Z-3", fn(x199 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s200 = @tactics.mp_tac(x199)
    fn(x201 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s200(x201)
    }
  })
  let t466 = @rqe_tactics_ext.claim(@term_syntax.parse_term("poly((p : List[Real]), (z : Real)) - poly(p, (x : Real)) < real_of_num(0)"))
  let t467 = @tactics.then_tac(@tactics.pop_assum(fn(x196 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s197 = @tactics.mp_tac(x196)
    fn(x198 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s197(x198)
    }
  }), @tactics.strip_tac)
  let t194 = @term_syntax.parse_term("(N : Real)")
  let t468 = @tactics.disch_then((x195 : @kernel.Thm) => @tactics.x_choose_tac(t194, x195))
  let t469 = @simp.asm_rewrite_tac(@list.List([]))
  let t192 = @term_syntax.parse_term("(z : Real)")
  let t193 = @term_syntax.parse_term("(x : Real)")
  let t470 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : List[Real])"), t193, t192]), @poly.poly_mvt()))
  let t471 = @simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((x : Real) < (y : Real)) == !(y < x || x == y)"))]))
  let t472 = @tactics.repeat_tac(@tactics.strip_tac)
  let t473 = @simp.asm_rewrite_tac(@list.List([]))
  let t474 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(X : _)"))
  let t475 = @tactics.then_tac(@tactics.pop_assum(fn(x189 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s190 = @tactics.mp_tac(x189)
    fn(x191 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s190(x191)
    }
  }), @tactics.strip_tac)
  let t187 = @term_syntax.parse_term("(X : Real)")
  let t476 = @tactics.disch_then((x188 : @kernel.Thm) => @tactics.x_choose_tac(t187, x188))
  let t477 = @simp.asm_rewrite_tac(@list.List([]))
  let t478 = @simp.rewrite_tac(@list.List([@realax.real_gt()]))
  let t185 = @term_syntax.parse_term("(y : Real)")
  let t186 = @term_syntax.parse_term("(x : Real)")
  let t479 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : List[Real])"), t186, t185]), @poly.poly_ivt_neg()))
  let t480 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t479, t478, t477, t476, t475, t474, t473, @tactics.strip_tac, t472, t471, @tactics.strip_tac, t470, t469, t468, t467, t466, @rqe_tactics_ext.label_all_tac, t465, t464, @calc_rat.real_arith_tac, @tactics.strip_tac, t463, t462, t461, t460, t459, @rqe_tactics_ext.label_all_tac, t458, @rqe_tactics_ext.label_all_tac, t457, t456, t455, t454, t453, t452, @rqe_tactics_ext.label_all_tac, t451, @calc_rat.real_arith_tac, @tactics.strip_tac, t450, @rqe_tactics_ext.label_all_tac, t449, @tactics.strip_tac, t448, t447, t446, t445, @calc_rat.real_arith_tac, t444, t443, t442, t441, t440, @calc_rat.real_arith_tac, t439, t438, t437, t436, @tactics.strip_tac, t435, t434, t433, t432, t431, @tactics.strip_tac, t430, t429, t428, t427, t426, t425, t424, t423, t422, t421, t420, t419, t418, @rewrites.real_simp_tac, t417, t416, t415, t414, @rqe_tactics_ext.label_all_tac, t413, t412, t411, @tactics.strip_tac, t410, t409, t408, t407, t406, t405, t404, t403, t402, @tactics.strip_tac, t401, t400, t399, t398, t397, @rewrites.real_simp_tac, @tactics.strip_tac, t396, @rqe_tactics_ext.label_all_tac, t395, t394, t393, t392, t391, @rqe_tactics_ext.label_all_tac, t390, @rqe_tactics_ext.label_all_tac, t389, t388, @rqe_tactics_ext.label_all_tac, t387, t386, t385, t384, @rqe_tactics_ext.label_all_tac, t383, t382, @calc_rat.real_arith_tac, @tactics.strip_tac, t381, @rqe_tactics_ext.label_all_tac, t380, @tactics.strip_tac, t379, t378, t377, t376, @calc_rat.real_arith_tac, t375, t374, t373, t372, t371, @calc_rat.real_arith_tac, t370, t369, t368, t367, @tactics.strip_tac, t366, t365, t364, t363, t362, @tactics.strip_tac, t361, t360, t359, t358, t357, t356, t355, t354, t353, t352, t351, t350, @rewrites.real_simp_tac, t349, t348, t347, t346, @rqe_tactics_ext.label_all_tac, t345, t344, t343, @tactics.strip_tac, t342, t341, t340, t339, t338, t337, t336])
  pos_neg_neq_thm_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, ∀ p : List[Real], x < y && real_of_num(0) < poly(p, x) && poly(p, y) < real_of_num(0) && (∀ z : Real, x < z && z < y → !(poly(poly_diff(p), z) == real_of_num(0))) → (∃ X : Real, x < X && X < y && poly(p, X) == real_of_num(0) && (∀ z : Real, x < z && z < X → real_of_num(0) < poly(p, z)) && (∀ z : Real, X < z && z < y → poly(p, z) < real_of_num(0)))"), t480))
}

///|
let pos_neg_neq_thm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("pos_neg_neq_thm")

///|
/// `pos_neg_neq_thm`
pub fn pos_neg_neq_thm() -> @kernel.Thm {
  pos_neg_neq_thm_c.get()
}

///|
/// pos_neg_neq_thm2
fn step_7() -> Unit raise {
  let t483 = @meson.asm_meson_tac(@list.List([]))
  let t484 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(X : _)"))
  let t485 = @tactics.repeat_tac(@tactics.strip_tac)
  let t486 = @simp.asm_rewrite_tac(@list.List([]))
  let t481 = @term_syntax.parse_term("(p : List[Real])")
  let t482 = @term_syntax.parse_term("(y : Real)")
  let t487 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Real)"), t482, t481]), pos_neg_neq_thm()))
  let t488 = @tactics.repeat_tac(@tactics.strip_tac)
  let t489 = @list.List([@simp.rewrite_tac(@list.List([@realax.real_gt()])), t488, t487, t486, t485, t484, t483])
  pos_neg_neq_thm2_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, ∀ p : List[Real], x < y → poly(p, x) > real_of_num(0) → poly(p, y) < real_of_num(0) → (∀ z : Real, x < z && z < y → !(poly(poly_diff(p), z) == real_of_num(0))) → (∃ X : Real, x < X && X < y && (∀ z : Real, z == X → poly(p, z) == real_of_num(0)) && (∀ z : Real, x < z && z < X → poly(p, z) > real_of_num(0)) && (∀ z : Real, X < z && z < y → poly(p, z) < real_of_num(0)))"), t489))
}

///|
let pos_neg_neq_thm2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("pos_neg_neq_thm2")

///|
/// `pos_neg_neq_thm2`
pub fn pos_neg_neq_thm2() -> @kernel.Thm {
  pos_neg_neq_thm2_c.get()
}

///|
/// neg_pos_neq_thm
fn step_8() -> Unit raise {
  let t641 = @meson.asm_meson_tac(@list.List([]))
  let t642 = @simp.asm_rewrite_tac(@list.List([]))
  let t643 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(z : _)"))
  let t644 = @tactics.match_mp_tac(@realarith.real_lt_trans())
  let t645 = @simp.asm_rewrite_tac(@list.List([]))
  let t646 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(X : _)"))
  let t647 = @tactics.match_mp_tac(@realarith.real_lt_trans())
  let t648 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(x : Real) < (M : Real) && M < (y : Real)"))
  let t649 = @tactics.then_tac(@tactics.use_then("Z-5", fn(x638 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s639 = @tactics.mp_tac(x638)
    fn(x640 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s639(x640)
    }
  }), @calc_rat.real_arith_tac)
  let t650 = @tactics.pop_assum(fn(x635 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s636 = @tactics.mp_tac(x635)
    fn(x637 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s636(x637)
    }
  })
  let t651 = @tactics.then_tac(@tactics.pop_assum(fn(x632 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s633 = @tactics.mp_tac(x632)
    fn(x634 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s633(x634)
    }
  }), @tactics.strip_tac)
  let t630 = @term_syntax.parse_term("(M : Real)")
  let t652 = @tactics.disch_then((x631 : @kernel.Thm) => @tactics.x_choose_tac(t630, x631))
  let t653 = @simp.asm_rewrite_tac(@list.List([@realarith.real_entire()]))
  let t654 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) == (y : Real)) == (y == x)"))]))
  let t655 = @simp.asm_rewrite_tac(@list.List([]))
  let t628 = @term_syntax.parse_term("(z : Real)")
  let t629 = @term_syntax.parse_term("(X : Real)")
  let t656 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : List[Real])"), t629, t628]), @poly.poly_mvt()))
  let t657 = @tactics.pop_assum(fn(x627 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x624 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s625 = @tactics.assume_tac(x624)
      fn(x626 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s625(x626)
      }
    })(@equal.gsym(x627))
  })
  let t658 = @meson.asm_meson_tac(@list.List([]))
  let t659 = @simp.asm_rewrite_tac(@list.List([]))
  let t660 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(M : _)"))
  let t661 = @tactics.match_mp_tac(@realarith.real_lt_trans())
  let t662 = @simp.asm_rewrite_tac(@list.List([]))
  let t663 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(X : _)"))
  let t664 = @tactics.match_mp_tac(@realarith.real_lt_trans())
  let t665 = @simp.asm_rewrite_tac(@list.List([]))
  let t666 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(N : _)"))
  let t667 = @tactics.match_mp_tac(@realarith.real_lt_trans())
  let t668 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(x : Real) < (K : Real) && K < (y : Real)"))
  let t669 = @tactics.then_tac(@tactics.pop_assum(fn(x621 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s622 = @tactics.mp_tac(x621)
    fn(x623 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s622(x623)
    }
  }), @tactics.strip_tac)
  let t619 = @term_syntax.parse_term("(K : Real)")
  let t670 = @tactics.disch_then((x620 : @kernel.Thm) => @tactics.x_choose_tac(t619, x620))
  let t671 = @simp.asm_rewrite_tac(@list.List([]))
  let t618 = @simp.rewrite_rule(@list.List([@realax.real_gt()]))(@poly.poly_ivt_pos())
  let t616 = @term_syntax.parse_term("(M : Real)")
  let t617 = @term_syntax.parse_term("(N : Real)")
  let t672 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("poly_diff((p : List[Real]))"), t617, t616]), t618))
  let t673 = @simp.asm_rewrite_tac(@list.List([]))
  let t674 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(z : _)"))
  let t675 = @tactics.match_mp_tac(@realarith.real_lt_trans())
  let t676 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(N : Real) < (M : Real)"))
  let t677 = @tactics.pop_assum(fn(x613 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s614 = @tactics.mp_tac(x613)
    fn(x615 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s614(x615)
    }
  })
  let t678 = @tactics.pop_assum(fn(x610 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s611 = @tactics.mp_tac(x610)
    fn(x612 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s611(x612)
    }
  })
  let t679 = @tactics.pop_assum(x => @rqe_tactics_ext.ignore_(x))
  let t680 = @tactics.repeat_tac(@tactics.strip_tac)
  let t681 = @simp.rewrite_tac(@list.List([@rqe_real.real_mul_gt()]))
  let t682 = @tactics.pop_assum(fn(x607 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s608 = @tactics.mp_tac(x607)
    fn(x609 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s608(x609)
    }
  })
  let t683 = @tactics.pop_assum(fn(x604 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s605 = @tactics.mp_tac(x604)
    fn(x606 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s605(x606)
    }
  })
  let t684 = @tactics.pop_assum(x => @rqe_tactics_ext.ignore_(x))
  let t685 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < ((y : Real) - (z : Real)) * poly(poly_diff((p : List[Real])), (M : Real))"))
  let t686 = @tactics.then_tac(@tactics.use_then("Z-6", fn(x601 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s602 = @tactics.mp_tac(x601)
    fn(x603 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s602(x603)
    }
  }), @calc_rat.real_arith_tac)
  let t687 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < (y : Real) - (z : Real)"))
  let t688 = @tactics.use_then("Z-5", fn(x598 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s599 = @tactics.mp_tac(x598)
    fn(x600 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s599(x600)
    }
  })
  let t689 = @tactics.use_then("Z-12", fn(x595 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s596 = @tactics.mp_tac(x595)
    fn(x597 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s596(x597)
    }
  })
  let t690 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < poly((p : List[Real]), (y : Real)) - poly(p, (z : Real))"))
  let t691 = @tactics.then_tac(@tactics.pop_assum(fn(x592 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s593 = @tactics.mp_tac(x592)
    fn(x594 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s593(x594)
    }
  }), @tactics.strip_tac)
  let t590 = @term_syntax.parse_term("(M : Real)")
  let t692 = @tactics.disch_then((x591 : @kernel.Thm) => @tactics.x_choose_tac(t590, x591))
  let t693 = @tactics.use_then("Z-6", fn(x589 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @simp.rewrite_tac(@rqe_lib.list(x589))
  })
  let t587 = @term_syntax.parse_term("(y : Real)")
  let t588 = @term_syntax.parse_term("(z : Real)")
  let t694 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : List[Real])"), t588, t587]), @poly.poly_mvt()))
  let t695 = @tactics.then_tac(@tactics.use_then("Z-1", fn(x584 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s585 = @tactics.mp_tac(x584)
    fn(x586 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s585(x586)
    }
  }), @calc_rat.real_arith_tac)
  let t696 = @tactics.then_tac(@tactics.use_then("Z-7", fn(x581 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s582 = @tactics.mp_tac(x581)
    fn(x583 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s582(x583)
    }
  }), @calc_rat.real_arith_tac)
  let t697 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < (z : Real) - (X : Real)"))
  let t698 = @tactics.repeat_tac(@tactics.strip_tac)
  let t699 = @simp.asm_rewrite_tac(@list.List([@rqe_real.real_mul_lt()]))
  let t700 = @tactics.then_tac(@tactics.pop_assum(fn(x578 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s579 = @tactics.mp_tac(x578)
    fn(x580 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s579(x580)
    }
  }), @calc_rat.real_arith_tac)
  let t701 = @tactics.use_then("Z-3", fn(x575 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s576 = @tactics.mp_tac(x575)
    fn(x577 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s576(x577)
    }
  })
  let t702 = @rqe_tactics_ext.claim(@term_syntax.parse_term("((z : Real) - (X : Real)) * poly(poly_diff((p : List[Real])), (N : Real)) < real_of_num(0)"))
  let t703 = @tactics.pop_assum(fn(x572 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s573 = @tactics.mp_tac(x572)
    fn(x574 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s573(x574)
    }
  })
  let t704 = @tactics.then_tac(@tactics.pop_assum(fn(x569 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s570 = @tactics.mp_tac(x569)
    fn(x571 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s570(x571)
    }
  }), @tactics.strip_tac)
  let t567 = @term_syntax.parse_term("(N : Real)")
  let t705 = @tactics.disch_then((x568 : @kernel.Thm) => @tactics.x_choose_tac(t567, x568))
  let t706 = @simp.asm_rewrite_tac(@list.List([]))
  let t565 = @term_syntax.parse_term("(z : Real)")
  let t566 = @term_syntax.parse_term("(X : Real)")
  let t707 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : List[Real])"), t566, t565]), @poly.poly_mvt()))
  let t708 = @simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((x : Real) < (y : Real)) == !(y < x || x == y)"))]))
  let t709 = @tactics.repeat_tac(@tactics.strip_tac)
  let t710 = @meson.asm_meson_tac(@list.List([]))
  let t711 = @simp.asm_rewrite_tac(@list.List([]))
  let t712 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(X : _)"))
  let t713 = @tactics.match_mp_tac(@realarith.real_lt_trans())
  let t714 = @simp.asm_rewrite_tac(@list.List([]))
  let t715 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(z : _)"))
  let t716 = @tactics.match_mp_tac(@realarith.real_lt_trans())
  let t717 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(x : Real) < (M : Real) && M < (y : Real)"))
  let t718 = @tactics.then_tac(@tactics.use_then("Z-4", fn(x562 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s563 = @tactics.mp_tac(x562)
    fn(x564 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s563(x564)
    }
  }), @calc_rat.real_arith_tac)
  let t719 = @tactics.pop_assum(fn(x559 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s560 = @tactics.mp_tac(x559)
    fn(x561 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s560(x561)
    }
  })
  let t720 = @tactics.then_tac(@tactics.pop_assum(fn(x556 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s557 = @tactics.mp_tac(x556)
    fn(x558 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s557(x558)
    }
  }), @tactics.strip_tac)
  let t554 = @term_syntax.parse_term("(M : Real)")
  let t721 = @tactics.disch_then((x555 : @kernel.Thm) => @tactics.x_choose_tac(t554, x555))
  let t722 = @simp.asm_rewrite_tac(@list.List([@realarith.real_entire()]))
  let t723 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) == (y : Real)) == (y == x)"))]))
  let t724 = @simp.asm_rewrite_tac(@list.List([]))
  let t552 = @term_syntax.parse_term("(X : Real)")
  let t553 = @term_syntax.parse_term("(z : Real)")
  let t725 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : List[Real])"), t553, t552]), @poly.poly_mvt()))
  let t726 = @meson.asm_meson_tac(@list.List([]))
  let t727 = @simp.asm_rewrite_tac(@list.List([]))
  let t728 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(X : _)"))
  let t729 = @tactics.match_mp_tac(@realarith.real_lt_trans())
  let t730 = @simp.asm_rewrite_tac(@list.List([]))
  let t731 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(M : _)"))
  let t732 = @tactics.match_mp_tac(@realarith.real_lt_trans())
  let t733 = @simp.asm_rewrite_tac(@list.List([]))
  let t734 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(N : _)"))
  let t735 = @tactics.match_mp_tac(@realarith.real_lt_trans())
  let t736 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(x : Real) < (K : Real) && K < (y : Real)"))
  let t737 = @tactics.then_tac(@tactics.pop_assum(fn(x549 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s550 = @tactics.mp_tac(x549)
    fn(x551 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s550(x551)
    }
  }), @tactics.strip_tac)
  let t547 = @term_syntax.parse_term("(K : Real)")
  let t738 = @tactics.disch_then((x548 : @kernel.Thm) => @tactics.x_choose_tac(t547, x548))
  let t739 = @simp.asm_rewrite_tac(@list.List([]))
  let t546 = @simp.rewrite_rule(@list.List([@realax.real_gt()]))(@poly.poly_ivt_neg())
  let t544 = @term_syntax.parse_term("(M : Real)")
  let t545 = @term_syntax.parse_term("(N : Real)")
  let t740 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("poly_diff((p : List[Real]))"), t545, t544]), t546))
  let t741 = @simp.asm_rewrite_tac(@list.List([]))
  let t742 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(z : _)"))
  let t743 = @tactics.match_mp_tac(@realarith.real_lt_trans())
  let t744 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(N : Real) < (M : Real)"))
  let t745 = @tactics.pop_assum(fn(x541 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s542 = @tactics.mp_tac(x541)
    fn(x543 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s542(x543)
    }
  })
  let t746 = @tactics.pop_assum(fn(x538 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s539 = @tactics.mp_tac(x538)
    fn(x540 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s539(x540)
    }
  })
  let t747 = @tactics.pop_assum(x => @rqe_tactics_ext.ignore_(x))
  let t748 = @tactics.repeat_tac(@tactics.strip_tac)
  let t749 = @simp.rewrite_tac(@list.List([@rqe_real.real_mul_lt()]))
  let t750 = @tactics.pop_assum(fn(x535 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s536 = @tactics.mp_tac(x535)
    fn(x537 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s536(x537)
    }
  })
  let t751 = @tactics.pop_assum(fn(x532 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s533 = @tactics.mp_tac(x532)
    fn(x534 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s533(x534)
    }
  })
  let t752 = @tactics.pop_assum(x => @rqe_tactics_ext.ignore_(x))
  let t753 = @rqe_tactics_ext.claim(@term_syntax.parse_term("((X : Real) - (z : Real)) * poly(poly_diff((p : List[Real])), (M : Real)) < real_of_num(0)"))
  let t754 = @tactics.then_tac(@tactics.use_then("Z-11", fn(x529 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s530 = @tactics.mp_tac(x529)
    fn(x531 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s530(x531)
    }
  }), @calc_rat.real_arith_tac)
  let t755 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < (X : Real) - (z : Real)"))
  let t756 = @tactics.use_then("Z-9", fn(x526 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s527 = @tactics.mp_tac(x526)
    fn(x528 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s527(x528)
    }
  })
  let t757 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) - poly((p : List[Real]), (z : Real)) < real_of_num(0)"))
  let t758 = @tactics.then_tac(@tactics.pop_assum(fn(x523 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s524 = @tactics.mp_tac(x523)
    fn(x525 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s524(x525)
    }
  }), @tactics.strip_tac)
  let t521 = @term_syntax.parse_term("(M : Real)")
  let t759 = @tactics.disch_then((x522 : @kernel.Thm) => @tactics.x_choose_tac(t521, x522))
  let t760 = @simp.asm_rewrite_tac(@list.List([]))
  let t519 = @term_syntax.parse_term("(X : Real)")
  let t520 = @term_syntax.parse_term("(z : Real)")
  let t761 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : List[Real])"), t520, t519]), @poly.poly_mvt()))
  let t762 = @tactics.then_tac(@tactics.use_then("Z-1", fn(x516 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s517 = @tactics.mp_tac(x516)
    fn(x518 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s517(x518)
    }
  }), @calc_rat.real_arith_tac)
  let t763 = @tactics.then_tac(@tactics.use_then("Z-8", fn(x513 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s514 = @tactics.mp_tac(x513)
    fn(x515 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s514(x515)
    }
  }), @calc_rat.real_arith_tac)
  let t764 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < (z : Real) - (x : Real)"))
  let t765 = @tactics.repeat_tac(@tactics.strip_tac)
  let t766 = @simp.asm_rewrite_tac(@list.List([@rqe_real.real_mul_gt()]))
  let t767 = @tactics.then_tac(@rqe_tactics_ext.repeat_n(2L, @tactics.pop_assum(fn(x510 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s511 = @tactics.mp_tac(x510)
    fn(x512 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s511(x512)
    }
  })), @calc_rat.real_arith_tac)
  let t768 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < ((z : Real) - (x : Real)) * poly(poly_diff((p : List[Real])), (N : Real))"))
  let t769 = @tactics.use_then("Z-11", fn(x507 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s508 = @tactics.mp_tac(x507)
    fn(x509 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s508(x509)
    }
  })
  let t770 = @tactics.use_then("Z-3", fn(x504 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s505 = @tactics.mp_tac(x504)
    fn(x506 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s505(x506)
    }
  })
  let t771 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < poly((p : List[Real]), (z : Real)) - poly(p, (x : Real))"))
  let t772 = @tactics.then_tac(@tactics.pop_assum(fn(x501 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s502 = @tactics.mp_tac(x501)
    fn(x503 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s502(x503)
    }
  }), @tactics.strip_tac)
  let t499 = @term_syntax.parse_term("(N : Real)")
  let t773 = @tactics.disch_then((x500 : @kernel.Thm) => @tactics.x_choose_tac(t499, x500))
  let t774 = @simp.asm_rewrite_tac(@list.List([]))
  let t497 = @term_syntax.parse_term("(z : Real)")
  let t498 = @term_syntax.parse_term("(x : Real)")
  let t775 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : List[Real])"), t498, t497]), @poly.poly_mvt()))
  let t776 = @simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((x : Real) < (y : Real)) == !(y < x || x == y)"))]))
  let t777 = @tactics.repeat_tac(@tactics.strip_tac)
  let t778 = @simp.asm_rewrite_tac(@list.List([]))
  let t779 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(X : _)"))
  let t780 = @tactics.then_tac(@tactics.pop_assum(fn(x494 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s495 = @tactics.mp_tac(x494)
    fn(x496 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s495(x496)
    }
  }), @tactics.strip_tac)
  let t492 = @term_syntax.parse_term("(X : Real)")
  let t781 = @tactics.disch_then((x493 : @kernel.Thm) => @tactics.x_choose_tac(t492, x493))
  let t782 = @simp.asm_rewrite_tac(@list.List([]))
  let t783 = @simp.rewrite_tac(@list.List([@realax.real_gt()]))
  let t490 = @term_syntax.parse_term("(y : Real)")
  let t491 = @term_syntax.parse_term("(x : Real)")
  let t784 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : List[Real])"), t491, t490]), @poly.poly_ivt_pos()))
  let t785 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t784, t783, t782, t781, t780, t779, t778, @tactics.strip_tac, t777, t776, @tactics.strip_tac, t775, t774, t773, t772, t771, @rqe_tactics_ext.label_all_tac, t770, t769, @calc_rat.real_arith_tac, @tactics.strip_tac, t768, t767, t766, t765, t764, @rqe_tactics_ext.label_all_tac, t763, @rqe_tactics_ext.label_all_tac, t762, t761, t760, t759, t758, t757, @rqe_tactics_ext.label_all_tac, t756, @calc_rat.real_arith_tac, @tactics.strip_tac, t755, @rqe_tactics_ext.label_all_tac, t754, @tactics.strip_tac, t753, t752, t751, t750, @calc_rat.real_arith_tac, t749, t748, t747, t746, t745, @calc_rat.real_arith_tac, t744, t743, t742, t741, @tactics.strip_tac, t740, t739, t738, t737, t736, @tactics.strip_tac, t735, t734, t733, t732, t731, t730, t729, t728, t727, t726, t725, t724, @rewrites.real_simp_tac, t723, t722, t721, t720, @rqe_tactics_ext.label_all_tac, t719, t718, t717, @tactics.strip_tac, t716, t715, t714, t713, t712, t711, t710, t709, t708, @tactics.strip_tac, t707, t706, t705, t704, t703, @rewrites.real_simp_tac, @tactics.strip_tac, t702, @rqe_tactics_ext.label_all_tac, t701, t700, t699, t698, t697, @rqe_tactics_ext.label_all_tac, t696, @rqe_tactics_ext.label_all_tac, t695, t694, @rqe_tactics_ext.label_all_tac, t693, t692, t691, t690, @rqe_tactics_ext.label_all_tac, t689, t688, @calc_rat.real_arith_tac, @tactics.strip_tac, t687, @rqe_tactics_ext.label_all_tac, t686, @tactics.strip_tac, t685, t684, t683, t682, @calc_rat.real_arith_tac, t681, t680, t679, t678, t677, @calc_rat.real_arith_tac, t676, t675, t674, t673, @tactics.strip_tac, t672, t671, t670, t669, t668, @tactics.strip_tac, t667, t666, t665, t664, t663, t662, t661, t660, t659, t658, t657, t656, t655, @rewrites.real_simp_tac, t654, t653, t652, t651, @rqe_tactics_ext.label_all_tac, t650, t649, t648, @tactics.strip_tac, t647, t646, t645, t644, t643, t642, t641])
  neg_pos_neq_thm_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, ∀ p : List[Real], x < y && poly(p, x) < real_of_num(0) && real_of_num(0) < poly(p, y) && (∀ z : Real, x < z && z < y → !(poly(poly_diff(p), z) == real_of_num(0))) → (∃ X : Real, x < X && X < y && poly(p, X) == real_of_num(0) && (∀ z : Real, x < z && z < X → poly(p, z) < real_of_num(0)) && (∀ z : Real, X < z && z < y → real_of_num(0) < poly(p, z)))"), t785))
}

///|
let neg_pos_neq_thm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("neg_pos_neq_thm")

///|
/// `neg_pos_neq_thm`
pub fn neg_pos_neq_thm() -> @kernel.Thm {
  neg_pos_neq_thm_c.get()
}

///|
/// neg_pos_neq_thm2
fn step_9() -> Unit raise {
  let t788 = @meson.asm_meson_tac(@list.List([]))
  let t789 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(X : _)"))
  let t790 = @tactics.repeat_tac(@tactics.strip_tac)
  let t791 = @simp.asm_rewrite_tac(@list.List([]))
  let t786 = @term_syntax.parse_term("(p : List[Real])")
  let t787 = @term_syntax.parse_term("(y : Real)")
  let t792 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Real)"), t787, t786]), neg_pos_neq_thm()))
  let t793 = @tactics.repeat_tac(@tactics.strip_tac)
  let t794 = @list.List([@simp.rewrite_tac(@list.List([@realax.real_gt()])), t793, t792, t791, t790, t789, t788])
  neg_pos_neq_thm2_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, ∀ p : List[Real], x < y → poly(p, x) < real_of_num(0) → poly(p, y) > real_of_num(0) → (∀ z : Real, x < z && z < y → !(poly(poly_diff(p), z) == real_of_num(0))) → (∃ X : Real, x < X && X < y && (∀ z : Real, z == X → poly(p, z) == real_of_num(0)) && (∀ z : Real, x < z && z < X → poly(p, z) < real_of_num(0)) && (∀ z : Real, X < z && z < y → poly(p, z) > real_of_num(0)))"), t794))
}

///|
let neg_pos_neq_thm2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("neg_pos_neq_thm2")

///|
/// `neg_pos_neq_thm2`
pub fn neg_pos_neq_thm2() -> @kernel.Thm {
  neg_pos_neq_thm2_c.get()
}

///|
/// lt_nz_thm
fn step_10() -> Unit raise {
  let t795 = @list.List([@meson.meson_tac(@list.List([@analysis.real_lt_nz()]))])
  lt_nz_thm_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("(∀ x : Real, (x1 : Real) < x && x < (x2 : Real) → poly((p : List[Real]), x) < real_of_num(0)) → (∀ x : Real, x1 < x && x < x2 → !(poly(p, x) == real_of_num(0)))"), t795))
}

///|
let lt_nz_thm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("lt_nz_thm")

///|
/// `lt_nz_thm`
pub fn lt_nz_thm() -> @kernel.Thm {
  lt_nz_thm_c.get()
}

///|
/// gt_nz_thm
fn step_11() -> Unit raise {
  let t796 = @list.List([@meson.meson_tac(@list.List([@analysis.real_lt_nz(), @realax.real_gt()]))])
  gt_nz_thm_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("(∀ x : Real, (x1 : Real) < x && x < (x2 : Real) → poly((p : List[Real]), x) > real_of_num(0)) → (∀ x : Real, x1 < x && x < x2 → !(poly(p, x) == real_of_num(0)))"), t796))
}

///|
let gt_nz_thm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("gt_nz_thm")

///|
/// `gt_nz_thm`
pub fn gt_nz_thm() -> @kernel.Thm {
  gt_nz_thm_c.get()
}

///|
/// eq_eq_false_thm
fn step_12() -> Unit raise {
  let t811 = @meson.asm_meson_tac(@list.List([@realarith.real_entire(), @analysis.real_lt_imp_nz()]))
  let t812 = @simp.asm_rewrite_tac(@list.List([]))
  let t810 = @tactics.pop_assum(x => @rqe_tactics_ext.ignore_(x))
  let t813 = @tactics.then_tac(@tactics.pop_assum(x => @rqe_tactics_ext.ignore_(x)), t810)
  let t814 = @tactics.rule_assum_tac(@equal.gsym)
  let t807 = @term_syntax.parse_term("(x' : Real)")
  let t815 = @tactics.pop_assum(fn(x809 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x804 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s805 = @tactics.mp_tac(x804)
      fn(x806 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s805(x806)
      }
    })(((x808 : @kernel.Thm) => @bool.ispec(t807, x808))(x809))
  })
  let t816 = @tactics.then_tac(@tactics.use_then("Z-6", fn(x801 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s802 = @tactics.mp_tac(x801)
    fn(x803 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s802(x803)
    }
  }), @calc_rat.real_arith_tac)
  let t817 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < (y : Real) - (x : Real)"))
  let t818 = @tactics.disch_then(fn(x800 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @rqe_tactics_ext.rewrite_assums(@rqe_lib.list(x800))
  })
  let t819 = @simp.asm_rewrite_tac(@list.List([]))
  let t820 = @simp.rewrite_tac(@list.List([@realax.real_sub()]))
  let t821 = @rqe_tactics_ext.claim(@term_syntax.parse_term("poly((p : List[Real]), (y : Real)) - poly(p, (x : Real)) == real_of_num(0)"))
  let t822 = @tactics.repeat_tac(@tactics.strip_tac)
  let t823 = @tactics.disch_then(fn(x797 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x = x797
    let t799 = @tactics.assume_tac(x)
    @tactics.then_tac(@tactics.mp_tac(@drule.match_mp(@bool.ispec(@term_syntax.parse_term("(p : List[Real])"), @poly.poly_mvt()))(x)), t799)
  })
  let t824 = @list.List([@rqe_tactics_ext.repeat_n(3L, @tactics.strip_tac), t823, t822, @rqe_tactics_ext.label_all_tac, t821, t820, t819, @calc_rat.real_arith_tac, t818, t817, t816, t815, t814, t813, t812, @tactics.strip_tac, @tactics.strip_tac, t811])
  eq_eq_false_thm_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, ∀ p : List[Real], x < y → poly(p, x) == real_of_num(0) → poly(p, y) == real_of_num(0) → (∀ z : Real, x < z && z < y → !(poly(poly_diff(p), z) == real_of_num(0))) → false"), t824))
}

///|
let eq_eq_false_thm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("eq_eq_false_thm")

///|
/// `eq_eq_false_thm`
pub fn eq_eq_false_thm() -> @kernel.Thm {
  eq_eq_false_thm_c.get()
}

///|
/// neg_zero_neg_thm
fn step_13() -> Unit raise {
  let t865 = @simp.asm_rewrite_tac(@list.List([]))
  let t866 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(z : _)"))
  let t867 = @tactics.match_mp_tac(@realarith.real_lt_trans())
  let t868 = @simp.asm_rewrite_tac(@list.List([]))
  let t869 = @tactics.first_assum(@tactics.match_mp_tac)
  let t870 = @rqe_tactics_ext.repeat_n(2L, @tactics.strip_tac)
  let t871 = @simp.asm_rewrite_tac(@list.List([]))
  let t872 = @tactics.pop_assum(fn(x864 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x861 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s862 = @tactics.assume_tac(x861)
      fn(x863 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s862(x863)
      }
    })(@equal.gsym(x864))
  })
  let t859 = @term_syntax.parse_term("(p : List[Real])")
  let t860 = @term_syntax.parse_term("(y : Real)")
  let t873 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(z : Real)"), t860, t859]), eq_eq_false_thm()))
  let t874 = @meson.asm_meson_tac(@list.List([]))
  let t875 = @simp.asm_rewrite_tac(@list.List([]))
  let t876 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(x'' : _)"))
  let t877 = @tactics.match_mp_tac(@realarith.real_lt_trans())
  let t878 = @simp.asm_rewrite_tac(@list.List([]))
  let t879 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(x' : _)"))
  let t880 = @tactics.match_mp_tac(@realarith.real_lt_trans())
  let t881 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(x : Real) < (x''' : Real) && x''' < (y : Real)"))
  let t882 = @simp.asm_rewrite_tac(@list.List([]))
  let t883 = @rqe_tactics_ext.rewrite_assums(@list.List([@realax.real_gt()]))
  let t858 = @simp.rewrite_rule(@list.List([@realax.real_gt()]))(@poly.poly_ivt_neg())
  let t856 = @term_syntax.parse_term("(x'' : Real)")
  let t857 = @term_syntax.parse_term("(x' : Real)")
  let t884 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("poly_diff((p : List[Real]))"), t857, t856]), t858))
  let t885 = @simp.asm_rewrite_tac(@list.List([]))
  let t886 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(z : _)"))
  let t887 = @tactics.match_mp_tac(@realarith.real_lt_trans())
  let t888 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(x' : Real) < (x'' : Real)"))
  let t889 = @rqe_tactics_ext.repeat_n(3L, @tactics.pop_assum(fn(x853 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s854 = @tactics.mp_tac(x853)
    fn(x855 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s854(x855)
    }
  }))
  let t890 = @tactics.repeat_tac(@tactics.strip_tac)
  let t891 = @simp.asm_rewrite_tac(@list.List([@rqe_real.real_mul_lt()]))
  let t892 = @tactics.pop_assum(fn(x850 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s851 = @tactics.mp_tac(x850)
    fn(x852 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s851(x852)
    }
  })
  let t893 = @tactics.pop_assum(fn(x847 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s848 = @tactics.mp_tac(x847)
    fn(x849 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s848(x849)
    }
  })
  let t894 = @tactics.pop_assum(x => @rqe_tactics_ext.ignore_(x))
  let t895 = @rqe_tactics_ext.claim(@term_syntax.parse_term("((y : Real) - (z : Real)) * poly(poly_diff((p : List[Real])), (x'' : Real)) < real_of_num(0)"))
  let t896 = @tactics.then_tac(@tactics.use_then("Z-11", fn(x844 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s845 = @tactics.mp_tac(x844)
    fn(x846 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s845(x846)
    }
  }), @calc_rat.real_arith_tac)
  let t897 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < (y : Real) - (z : Real)"))
  let t898 = @tactics.use_then("Z-9", fn(x841 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s842 = @tactics.mp_tac(x841)
    fn(x843 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s842(x843)
    }
  })
  let t899 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) - poly((p : List[Real]), (z : Real)) < real_of_num(0)"))
  let t900 = @simp.asm_rewrite_tac(@list.List([]))
  let t839 = @term_syntax.parse_term("(y : Real)")
  let t840 = @term_syntax.parse_term("(z : Real)")
  let t901 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : List[Real])"), t840, t839]), @poly.poly_mvt()))
  let t902 = @meson.asm_meson_tac(@list.List([@analysis.real_lt_antisym()]))
  let t903 = @simp.asm_rewrite_tac(@list.List([]))
  let t904 = @simp.rewrite_tac(@list.List([@rqe_real.real_mul_lt()]))
  let t905 = @rqe_tactics_ext.claim(@term_syntax.parse_term("((z : Real) - (x : Real)) * poly(poly_diff((p : List[Real])), (x' : Real)) < real_of_num(0)"))
  let t906 = @tactics.then_tac(@tactics.use_then("Z-8", fn(x836 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s837 = @tactics.mp_tac(x836)
    fn(x838 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s837(x838)
    }
  }), @calc_rat.real_arith_tac)
  let t907 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < (z : Real) - (x : Real)"))
  let t908 = @tactics.repeat_tac(@tactics.strip_tac)
  let t909 = @simp.asm_rewrite_tac(@list.List([@rqe_real.real_mul_gt()]))
  let t910 = @simp.rewrite_tac(@list.List([@realax.real_gt()]))
  let t911 = @tactics.then_tac(@rqe_tactics_ext.repeat_n(2L, @tactics.pop_assum(fn(x833 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s834 = @tactics.mp_tac(x833)
    fn(x835 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s834(x835)
    }
  })), @calc_rat.real_arith_tac)
  let t912 = @rqe_tactics_ext.claim(@term_syntax.parse_term("((z : Real) - (x : Real)) * poly(poly_diff((p : List[Real])), (x' : Real)) > real_of_num(0)"))
  let t913 = @tactics.use_then("Z-8", fn(x830 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s831 = @tactics.mp_tac(x830)
    fn(x832 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s831(x832)
    }
  })
  let t914 = @tactics.use_then("Z-3", fn(x827 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s828 = @tactics.mp_tac(x827)
    fn(x829 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s828(x829)
    }
  })
  let t915 = @rqe_tactics_ext.claim(@term_syntax.parse_term("poly((p : List[Real]), (z : Real)) - poly(p, (x : Real)) > real_of_num(0)"))
  let t916 = @simp.asm_rewrite_tac(@list.List([]))
  let t825 = @term_syntax.parse_term("(z : Real)")
  let t826 = @term_syntax.parse_term("(x : Real)")
  let t917 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : List[Real])"), t826, t825]), @poly.poly_mvt()))
  let t918 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((x : Real) <= (y : Real)) == (x < y || x == y)"))]))
  let t919 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((x : Real) < (y : Real)) == !(y <= x)"))]))
  let t920 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t919, t918, @tactics.strip_tac, t917, t916, @tactics.strip_tac, t915, @rqe_tactics_ext.label_all_tac, t914, t913, @calc_rat.real_arith_tac, @tactics.strip_tac, t912, t911, t910, t909, t908, t907, @rqe_tactics_ext.label_all_tac, t906, @tactics.strip_tac, t905, t904, @tactics.disj2_tac, t903, t902, t901, t900, @tactics.strip_tac, t899, @rqe_tactics_ext.label_all_tac, t898, @calc_rat.real_arith_tac, @tactics.strip_tac, t897, @rqe_tactics_ext.label_all_tac, t896, @tactics.strip_tac, t895, t894, t893, t892, @calc_rat.real_arith_tac, t891, t890, t889, @calc_rat.real_arith_tac, t888, t887, t886, t885, @tactics.strip_tac, t884, t883, t882, @tactics.strip_tac, t881, @tactics.strip_tac, t880, t879, t878, t877, t876, t875, t874, t873, t872, t871, t870, t869, t868, t867, t866, t865])
  neg_zero_neg_thm_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, ∀ p : List[Real], x < y → poly(p, x) < real_of_num(0) → poly(p, y) == real_of_num(0) → (∀ z : Real, x < z && z < y → !(poly(poly_diff(p), z) == real_of_num(0))) → (∀ z : Real, x < z && z < y → poly(p, z) < real_of_num(0))"), t920))
}

///|
let neg_zero_neg_thm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("neg_zero_neg_thm")

///|
/// `neg_zero_neg_thm`
pub fn neg_zero_neg_thm() -> @kernel.Thm {
  neg_zero_neg_thm_c.get()
}

///|
/// pos_zero_pos_thm
fn step_14() -> Unit raise {
  let t961 = @simp.asm_rewrite_tac(@list.List([]))
  let t962 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(z : _)"))
  let t963 = @tactics.match_mp_tac(@realarith.real_lt_trans())
  let t964 = @simp.asm_rewrite_tac(@list.List([]))
  let t965 = @tactics.first_assum(@tactics.match_mp_tac)
  let t966 = @rqe_tactics_ext.repeat_n(2L, @tactics.strip_tac)
  let t967 = @simp.asm_rewrite_tac(@list.List([]))
  let t968 = @tactics.pop_assum(fn(x960 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x957 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s958 = @tactics.assume_tac(x957)
      fn(x959 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s958(x959)
      }
    })(@equal.gsym(x960))
  })
  let t955 = @term_syntax.parse_term("(p : List[Real])")
  let t956 = @term_syntax.parse_term("(y : Real)")
  let t969 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(z : Real)"), t956, t955]), eq_eq_false_thm()))
  let t970 = @meson.asm_meson_tac(@list.List([]))
  let t971 = @simp.asm_rewrite_tac(@list.List([]))
  let t972 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(x'' : _)"))
  let t973 = @tactics.match_mp_tac(@realarith.real_lt_trans())
  let t974 = @simp.asm_rewrite_tac(@list.List([]))
  let t975 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(x' : _)"))
  let t976 = @tactics.match_mp_tac(@realarith.real_lt_trans())
  let t977 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(x : Real) < (x''' : Real) && x''' < (y : Real)"))
  let t978 = @simp.asm_rewrite_tac(@list.List([]))
  let t979 = @rqe_tactics_ext.rewrite_assums(@list.List([@realax.real_gt()]))
  let t954 = @simp.rewrite_rule(@list.List([@realax.real_gt()]))(@poly.poly_ivt_pos())
  let t952 = @term_syntax.parse_term("(x'' : Real)")
  let t953 = @term_syntax.parse_term("(x' : Real)")
  let t980 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("poly_diff((p : List[Real]))"), t953, t952]), t954))
  let t981 = @simp.asm_rewrite_tac(@list.List([]))
  let t982 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(z : _)"))
  let t983 = @tactics.match_mp_tac(@realarith.real_lt_trans())
  let t984 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(x' : Real) < (x'' : Real)"))
  let t985 = @rqe_tactics_ext.repeat_n(3L, @tactics.pop_assum(fn(x949 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s950 = @tactics.mp_tac(x949)
    fn(x951 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s950(x951)
    }
  }))
  let t986 = @tactics.repeat_tac(@tactics.strip_tac)
  let t987 = @simp.asm_rewrite_tac(@list.List([@rqe_real.real_mul_gt(), @rqe_real.real_mul_lt(), @realax.real_gt()]))
  let t988 = @tactics.pop_assum(fn(x946 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s947 = @tactics.mp_tac(x946)
    fn(x948 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s947(x948)
    }
  })
  let t989 = @tactics.pop_assum(fn(x943 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s944 = @tactics.mp_tac(x943)
    fn(x945 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s944(x945)
    }
  })
  let t990 = @tactics.pop_assum(x => @rqe_tactics_ext.ignore_(x))
  let t991 = @rqe_tactics_ext.claim(@term_syntax.parse_term("((y : Real) - (z : Real)) * poly(poly_diff((p : List[Real])), (x'' : Real)) > real_of_num(0)"))
  let t992 = @tactics.then_tac(@tactics.use_then("Z-11", fn(x940 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s941 = @tactics.mp_tac(x940)
    fn(x942 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s941(x942)
    }
  }), @calc_rat.real_arith_tac)
  let t993 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < (y : Real) - (z : Real)"))
  let t994 = @tactics.use_then("Z-9", fn(x937 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s938 = @tactics.mp_tac(x937)
    fn(x939 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s938(x939)
    }
  })
  let t995 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) - poly((p : List[Real]), (z : Real)) > real_of_num(0)"))
  let t996 = @simp.asm_rewrite_tac(@list.List([]))
  let t935 = @term_syntax.parse_term("(y : Real)")
  let t936 = @term_syntax.parse_term("(z : Real)")
  let t997 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : List[Real])"), t936, t935]), @poly.poly_mvt()))
  let t998 = @meson.asm_meson_tac(@list.List([@analysis.real_lt_antisym()]))
  let t999 = @simp.asm_rewrite_tac(@list.List([]))
  let t1000 = @simp.rewrite_tac(@list.List([@rqe_real.real_mul_gt()]))
  let t1001 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < ((z : Real) - (x : Real)) * poly(poly_diff((p : List[Real])), (x' : Real))"))
  let t1002 = @tactics.then_tac(@tactics.use_then("Z-8", fn(x932 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s933 = @tactics.mp_tac(x932)
    fn(x934 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s933(x934)
    }
  }), @calc_rat.real_arith_tac)
  let t1003 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < (z : Real) - (x : Real)"))
  let t1004 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1005 = @simp.asm_rewrite_tac(@list.List([@rqe_real.real_mul_lt()]))
  let t1006 = @simp.rewrite_tac(@list.List([@realax.real_gt()]))
  let t1007 = @tactics.then_tac(@rqe_tactics_ext.repeat_n(2L, @tactics.pop_assum(fn(x929 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s930 = @tactics.mp_tac(x929)
    fn(x931 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s930(x931)
    }
  })), @calc_rat.real_arith_tac)
  let t1008 = @rqe_tactics_ext.claim(@term_syntax.parse_term("((z : Real) - (x : Real)) * poly(poly_diff((p : List[Real])), (x' : Real)) < real_of_num(0)"))
  let t1009 = @tactics.use_then("Z-8", fn(x926 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s927 = @tactics.mp_tac(x926)
    fn(x928 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s927(x928)
    }
  })
  let t1010 = @tactics.use_then("Z-3", fn(x923 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s924 = @tactics.mp_tac(x923)
    fn(x925 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s924(x925)
    }
  })
  let t1011 = @rqe_tactics_ext.claim(@term_syntax.parse_term("poly((p : List[Real]), (z : Real)) - poly(p, (x : Real)) < real_of_num(0)"))
  let t1012 = @simp.asm_rewrite_tac(@list.List([]))
  let t921 = @term_syntax.parse_term("(z : Real)")
  let t922 = @term_syntax.parse_term("(x : Real)")
  let t1013 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : List[Real])"), t922, t921]), @poly.poly_mvt()))
  let t1014 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((x : Real) >= (y : Real)) == (x > y || x == y)"))]))
  let t1015 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((x : Real) > (y : Real)) == !(y >= x)"))]))
  let t1016 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t1015, t1014, @tactics.strip_tac, t1013, t1012, @tactics.strip_tac, t1011, @rqe_tactics_ext.label_all_tac, t1010, t1009, @calc_rat.real_arith_tac, @tactics.strip_tac, t1008, t1007, t1006, t1005, t1004, t1003, @rqe_tactics_ext.label_all_tac, t1002, @tactics.strip_tac, t1001, t1000, @tactics.disj2_tac, t999, t998, t997, t996, @tactics.strip_tac, t995, @rqe_tactics_ext.label_all_tac, t994, @calc_rat.real_arith_tac, @tactics.strip_tac, t993, @rqe_tactics_ext.label_all_tac, t992, @tactics.strip_tac, t991, t990, t989, t988, @calc_rat.real_arith_tac, t987, t986, t985, @calc_rat.real_arith_tac, t984, t983, t982, t981, @tactics.strip_tac, t980, t979, t978, @tactics.strip_tac, t977, @tactics.strip_tac, t976, t975, t974, t973, t972, t971, t970, t969, t968, t967, t966, t965, t964, t963, t962, t961])
  pos_zero_pos_thm_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, ∀ p : List[Real], x < y → poly(p, x) > real_of_num(0) → poly(p, y) == real_of_num(0) → (∀ z : Real, x < z && z < y → !(poly(poly_diff(p), z) == real_of_num(0))) → (∀ z : Real, x < z && z < y → poly(p, z) > real_of_num(0))"), t1016))
}

///|
let pos_zero_pos_thm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("pos_zero_pos_thm")

///|
/// `pos_zero_pos_thm`
pub fn pos_zero_pos_thm() -> @kernel.Thm {
  pos_zero_pos_thm_c.get()
}

///|
/// zero_neg_neg_thm
fn step_15() -> Unit raise {
  let t1060 = @simp.asm_rewrite_tac(@list.List([]))
  let t1061 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(z : _)"))
  let t1062 = @tactics.match_mp_tac(@realarith.real_lt_trans())
  let t1063 = @simp.asm_rewrite_tac(@list.List([]))
  let t1064 = @tactics.first_assum(@tactics.match_mp_tac)
  let t1065 = @rqe_tactics_ext.repeat_n(2L, @tactics.strip_tac)
  let t1066 = @simp.asm_rewrite_tac(@list.List([]))
  let t1067 = @tactics.pop_assum(fn(x1059 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1056 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1057 = @tactics.assume_tac(x1056)
      fn(x1058 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1057(x1058)
      }
    })(@equal.gsym(x1059))
  })
  let t1054 = @term_syntax.parse_term("(p : List[Real])")
  let t1055 = @term_syntax.parse_term("(z : Real)")
  let t1068 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Real)"), t1055, t1054]), eq_eq_false_thm()))
  let t1069 = @meson.asm_meson_tac(@list.List([]))
  let t1070 = @simp.asm_rewrite_tac(@list.List([]))
  let t1071 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(x'' : _)"))
  let t1072 = @tactics.match_mp_tac(@realarith.real_lt_trans())
  let t1073 = @simp.asm_rewrite_tac(@list.List([]))
  let t1074 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(x' : _)"))
  let t1075 = @tactics.match_mp_tac(@realarith.real_lt_trans())
  let t1076 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(x : Real) < (x''' : Real) && x''' < (y : Real)"))
  let t1077 = @simp.asm_rewrite_tac(@list.List([]))
  let t1078 = @rqe_tactics_ext.rewrite_assums(@list.List([@realax.real_gt()]))
  let t1053 = @simp.rewrite_rule(@list.List([@realax.real_gt()]))(@poly.poly_ivt_neg())
  let t1051 = @term_syntax.parse_term("(x'' : Real)")
  let t1052 = @term_syntax.parse_term("(x' : Real)")
  let t1079 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("poly_diff((p : List[Real]))"), t1052, t1051]), t1053))
  let t1080 = @simp.asm_rewrite_tac(@list.List([]))
  let t1081 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(z : _)"))
  let t1082 = @tactics.match_mp_tac(@realarith.real_lt_trans())
  let t1083 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(x' : Real) < (x'' : Real)"))
  let t1084 = @rqe_tactics_ext.repeat_n(3L, @tactics.pop_assum(fn(x1048 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1049 = @tactics.mp_tac(x1048)
    fn(x1050 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1049(x1050)
    }
  }))
  let t1085 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1086 = @simp.asm_rewrite_tac(@list.List([@rqe_real.real_mul_gt(), @rqe_real.real_mul_lt(), @realax.real_gt()]))
  let t1087 = @tactics.pop_assum(fn(x1045 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1046 = @tactics.mp_tac(x1045)
    fn(x1047 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1046(x1047)
    }
  })
  let t1088 = @tactics.pop_assum(fn(x1042 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1043 = @tactics.mp_tac(x1042)
    fn(x1044 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1043(x1044)
    }
  })
  let t1089 = @tactics.pop_assum(x => @rqe_tactics_ext.ignore_(x))
  let t1090 = @rqe_tactics_ext.claim(@term_syntax.parse_term("((y : Real) - (z : Real)) * poly(poly_diff((p : List[Real])), (x'' : Real)) < real_of_num(0)"))
  let t1091 = @tactics.then_tac(@tactics.use_then("Z-11", fn(x1039 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1040 = @tactics.mp_tac(x1039)
    fn(x1041 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1040(x1041)
    }
  }), @calc_rat.real_arith_tac)
  let t1092 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < (y : Real) - (z : Real)"))
  let t1093 = @tactics.use_then("Z-9", fn(x1036 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1037 = @tactics.mp_tac(x1036)
    fn(x1038 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1037(x1038)
    }
  })
  let t1094 = @tactics.use_then("Z-13", fn(x1033 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1034 = @tactics.mp_tac(x1033)
    fn(x1035 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1034(x1035)
    }
  })
  let t1095 = @rqe_tactics_ext.claim(@term_syntax.parse_term("poly((p : List[Real]), (y : Real)) - poly(p, (z : Real)) < real_of_num(0)"))
  let t1096 = @simp.asm_rewrite_tac(@list.List([]))
  let t1031 = @term_syntax.parse_term("(y : Real)")
  let t1032 = @term_syntax.parse_term("(z : Real)")
  let t1097 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : List[Real])"), t1032, t1031]), @poly.poly_mvt()))
  let t1098 = @meson.asm_meson_tac(@list.List([@analysis.real_lt_antisym()]))
  let t1099 = @simp.asm_rewrite_tac(@list.List([]))
  let t1100 = @simp.rewrite_tac(@list.List([@rqe_real.real_mul_gt(), @realax.real_gt(), @rqe_real.real_mul_lt()]))
  let t1101 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) > ((z : Real) - (x : Real)) * poly(poly_diff((p : List[Real])), (x' : Real))"))
  let t1102 = @tactics.then_tac(@tactics.use_then("Z-8", fn(x1028 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1029 = @tactics.mp_tac(x1028)
    fn(x1030 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1029(x1030)
    }
  }), @calc_rat.real_arith_tac)
  let t1103 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < (z : Real) - (x : Real)"))
  let t1104 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1105 = @simp.asm_rewrite_tac(@list.List([@rqe_real.real_mul_lt(), @rqe_real.real_mul_gt()]))
  let t1106 = @simp.rewrite_tac(@list.List([@realax.real_gt()]))
  let t1107 = @tactics.then_tac(@rqe_tactics_ext.repeat_n(2L, @tactics.pop_assum(fn(x1025 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1026 = @tactics.mp_tac(x1025)
    fn(x1027 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1026(x1027)
    }
  })), @calc_rat.real_arith_tac)
  let t1108 = @rqe_tactics_ext.claim(@term_syntax.parse_term("((z : Real) - (x : Real)) * poly(poly_diff((p : List[Real])), (x' : Real)) > real_of_num(0)"))
  let t1109 = @tactics.use_then("Z-8", fn(x1022 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1023 = @tactics.mp_tac(x1022)
    fn(x1024 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1023(x1024)
    }
  })
  let t1110 = @tactics.use_then("Z-3", fn(x1019 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1020 = @tactics.mp_tac(x1019)
    fn(x1021 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1020(x1021)
    }
  })
  let t1111 = @rqe_tactics_ext.claim(@term_syntax.parse_term("poly((p : List[Real]), (z : Real)) - real_of_num(0) > real_of_num(0)"))
  let t1112 = @simp.asm_rewrite_tac(@list.List([]))
  let t1017 = @term_syntax.parse_term("(z : Real)")
  let t1018 = @term_syntax.parse_term("(x : Real)")
  let t1113 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : List[Real])"), t1018, t1017]), @poly.poly_mvt()))
  let t1114 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((x : Real) <= (y : Real)) == (x < y || x == y)"))]))
  let t1115 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((x : Real) < (y : Real)) == !(y <= x)"))]))
  let t1116 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t1115, t1114, @tactics.strip_tac, t1113, t1112, @tactics.strip_tac, t1111, @rqe_tactics_ext.label_all_tac, t1110, t1109, @calc_rat.real_arith_tac, @tactics.strip_tac, t1108, t1107, t1106, t1105, t1104, t1103, @rqe_tactics_ext.label_all_tac, t1102, @tactics.strip_tac, t1101, t1100, @tactics.disj2_tac, t1099, t1098, t1097, t1096, @tactics.strip_tac, t1095, @rqe_tactics_ext.label_all_tac, t1094, t1093, @calc_rat.real_arith_tac, @tactics.strip_tac, t1092, @rqe_tactics_ext.label_all_tac, t1091, @tactics.strip_tac, t1090, t1089, t1088, t1087, @calc_rat.real_arith_tac, t1086, t1085, t1084, @calc_rat.real_arith_tac, t1083, t1082, t1081, t1080, @tactics.strip_tac, t1079, t1078, t1077, @tactics.strip_tac, t1076, @tactics.strip_tac, t1075, t1074, t1073, t1072, t1071, t1070, t1069, t1068, t1067, t1066, t1065, t1064, t1063, t1062, t1061, t1060])
  zero_neg_neg_thm_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, ∀ p : List[Real], x < y → poly(p, x) == real_of_num(0) → poly(p, y) < real_of_num(0) → (∀ z : Real, x < z && z < y → !(poly(poly_diff(p), z) == real_of_num(0))) → (∀ z : Real, x < z && z < y → poly(p, z) < real_of_num(0))"), t1116))
}

///|
let zero_neg_neg_thm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("zero_neg_neg_thm")

///|
/// `zero_neg_neg_thm`
pub fn zero_neg_neg_thm() -> @kernel.Thm {
  zero_neg_neg_thm_c.get()
}

///|
/// zero_pos_pos_thm
fn step_16() -> Unit raise {
  let t1160 = @simp.asm_rewrite_tac(@list.List([]))
  let t1161 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(z : _)"))
  let t1162 = @tactics.match_mp_tac(@realarith.real_lt_trans())
  let t1163 = @simp.asm_rewrite_tac(@list.List([]))
  let t1164 = @tactics.first_assum(@tactics.match_mp_tac)
  let t1165 = @rqe_tactics_ext.repeat_n(2L, @tactics.strip_tac)
  let t1166 = @simp.asm_rewrite_tac(@list.List([]))
  let t1167 = @tactics.pop_assum(fn(x1159 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1156 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1157 = @tactics.assume_tac(x1156)
      fn(x1158 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1157(x1158)
      }
    })(@equal.gsym(x1159))
  })
  let t1154 = @term_syntax.parse_term("(p : List[Real])")
  let t1155 = @term_syntax.parse_term("(z : Real)")
  let t1168 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Real)"), t1155, t1154]), eq_eq_false_thm()))
  let t1169 = @meson.asm_meson_tac(@list.List([]))
  let t1170 = @simp.asm_rewrite_tac(@list.List([]))
  let t1171 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(x' : _)"))
  let t1172 = @tactics.match_mp_tac(@realarith.real_lt_trans())
  let t1173 = @simp.asm_rewrite_tac(@list.List([]))
  let t1174 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(x'' : _)"))
  let t1175 = @tactics.match_mp_tac(@realarith.real_lt_trans())
  let t1176 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(x : Real) < (x''' : Real) && x''' < (y : Real)"))
  let t1177 = @simp.asm_rewrite_tac(@list.List([]))
  let t1178 = @rqe_tactics_ext.rewrite_assums(@list.List([@realax.real_gt()]))
  let t1153 = @simp.rewrite_rule(@list.List([@realax.real_gt()]))(@poly.poly_ivt_pos())
  let t1151 = @term_syntax.parse_term("(x' : Real)")
  let t1152 = @term_syntax.parse_term("(x'' : Real)")
  let t1179 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("poly_diff((p : List[Real]))"), t1152, t1151]), t1153))
  let t1180 = @simp.asm_rewrite_tac(@list.List([]))
  let t1181 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(z : _)"))
  let t1182 = @tactics.match_mp_tac(@realarith.real_lt_trans())
  let t1183 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(x'' : Real) < (x' : Real)"))
  let t1184 = @rqe_tactics_ext.repeat_n(3L, @tactics.pop_assum(fn(x1148 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1149 = @tactics.mp_tac(x1148)
    fn(x1150 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1149(x1150)
    }
  }))
  let t1185 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1186 = @simp.asm_rewrite_tac(@list.List([@rqe_real.real_mul_gt(), @rqe_real.real_mul_lt(), @realax.real_gt()]))
  let t1187 = @tactics.pop_assum(fn(x1145 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1146 = @tactics.mp_tac(x1145)
    fn(x1147 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1146(x1147)
    }
  })
  let t1188 = @tactics.pop_assum(fn(x1142 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1143 = @tactics.mp_tac(x1142)
    fn(x1144 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1143(x1144)
    }
  })
  let t1189 = @tactics.pop_assum(x => @rqe_tactics_ext.ignore_(x))
  let t1190 = @rqe_tactics_ext.claim(@term_syntax.parse_term("((z : Real) - (x : Real)) * poly(poly_diff((p : List[Real])), (x'' : Real)) < real_of_num(0)"))
  let t1191 = @tactics.then_tac(@tactics.use_then("Z-12", fn(x1139 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1140 = @tactics.mp_tac(x1139)
    fn(x1141 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1140(x1141)
    }
  }), @calc_rat.real_arith_tac)
  let t1192 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < (z : Real) - (x : Real)"))
  let t1193 = @tactics.use_then("Z-9", fn(x1136 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1137 = @tactics.mp_tac(x1136)
    fn(x1138 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1137(x1138)
    }
  })
  let t1194 = @rqe_tactics_ext.claim(@term_syntax.parse_term("poly((p : List[Real]), (z : Real)) - real_of_num(0) < real_of_num(0)"))
  let t1195 = @simp.asm_rewrite_tac(@list.List([]))
  let t1134 = @term_syntax.parse_term("(z : Real)")
  let t1135 = @term_syntax.parse_term("(x : Real)")
  let t1196 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : List[Real])"), t1135, t1134]), @poly.poly_mvt()))
  let t1197 = @tactics.use_then("Z-7", fn(x1131 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1132 = @tactics.mp_tac(x1131)
    fn(x1133 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1132(x1133)
    }
  })
  let t1198 = @tactics.use_then("Z-1", fn(x1128 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1129 = @tactics.mp_tac(x1128)
    fn(x1130 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1129(x1130)
    }
  })
  let t1199 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1200 = @simp.asm_rewrite_tac(@list.List([@rqe_real.real_mul_lt(), @rqe_real.real_mul_gt()]))
  let t1201 = @simp.rewrite_tac(@list.List([@realax.real_gt()]))
  let t1202 = @tactics.then_tac(@rqe_tactics_ext.repeat_n(2L, @tactics.pop_assum(fn(x1125 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1126 = @tactics.mp_tac(x1125)
    fn(x1127 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1126(x1127)
    }
  })), @calc_rat.real_arith_tac)
  let t1203 = @rqe_tactics_ext.claim(@term_syntax.parse_term("((y : Real) - (z : Real)) * poly(poly_diff((p : List[Real])), (x' : Real)) > real_of_num(0)"))
  let t1204 = @tactics.use_then("Z-3", fn(x1122 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1123 = @tactics.mp_tac(x1122)
    fn(x1124 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1123(x1124)
    }
  })
  let t1205 = @tactics.use_then("Z-7", fn(x1119 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1120 = @tactics.mp_tac(x1119)
    fn(x1121 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1120(x1121)
    }
  })
  let t1206 = @rqe_tactics_ext.claim(@term_syntax.parse_term("poly((p : List[Real]), (y : Real)) - poly(p, (z : Real)) > real_of_num(0)"))
  let t1207 = @simp.asm_rewrite_tac(@list.List([]))
  let t1117 = @term_syntax.parse_term("(y : Real)")
  let t1118 = @term_syntax.parse_term("(z : Real)")
  let t1208 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : List[Real])"), t1118, t1117]), @poly.poly_mvt()))
  let t1209 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((x : Real) >= (y : Real)) == (x > y || x == y)"))]))
  let t1210 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((x : Real) > (y : Real)) == !(y >= x)"))]))
  let t1211 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t1210, t1209, @tactics.strip_tac, t1208, t1207, @tactics.strip_tac, t1206, @rqe_tactics_ext.label_all_tac, t1205, t1204, @calc_rat.real_arith_tac, @tactics.strip_tac, t1203, t1202, t1201, t1200, t1199, @rqe_tactics_ext.label_all_tac, t1198, t1197, @calc_rat.real_arith_tac, t1196, t1195, @tactics.strip_tac, t1194, @rqe_tactics_ext.label_all_tac, t1193, @calc_rat.real_arith_tac, @tactics.strip_tac, t1192, @rqe_tactics_ext.label_all_tac, t1191, @tactics.strip_tac, t1190, t1189, t1188, t1187, @calc_rat.real_arith_tac, t1186, t1185, t1184, @calc_rat.real_arith_tac, t1183, t1182, t1181, t1180, @tactics.strip_tac, t1179, t1178, t1177, @tactics.strip_tac, t1176, @tactics.strip_tac, t1175, t1174, t1173, t1172, t1171, t1170, t1169, t1168, t1167, t1166, t1165, t1164, t1163, t1162, t1161, t1160])
  zero_pos_pos_thm_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, ∀ p : List[Real], x < y → poly(p, x) == real_of_num(0) → poly(p, y) > real_of_num(0) → (∀ z : Real, x < z && z < y → !(poly(poly_diff(p), z) == real_of_num(0))) → (∀ z : Real, x < z && z < y → poly(p, z) > real_of_num(0))"), t1211))
}

///|
let zero_pos_pos_thm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("zero_pos_pos_thm")

///|
/// `zero_pos_pos_thm`
pub fn zero_pos_pos_thm() -> @kernel.Thm {
  zero_pos_pos_thm_c.get()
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
}

// Translated from upstream Rqe/inferpsign_thms.ml; edit this file directly.

///|
/// EVEN_DIV_LEM
fn step_1() -> Unit raise {
  let t40 = @meson.asm_meson_tac(@list.List([@realarith.real_entire(), @analysis.real_lt_imp_nz()]))
  let t41 = @tactics.repeat_tac(@tactics.strip_tac)
  let t42 = @simp.rewrite_tac(@list.List([@rqe_real.real_mul_lt(), @rqe_real.real_mul_gt(), @realax.real_gt()]))
  let t43 = @tactics.then_tac(@tactics.every_assum(fn(x37 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s38 = @tactics.mp_tac(x37)
    fn(x39 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s38(x39)
    }
  }), @calc_rat.real_arith_tac)
  let t44 = @rqe_tactics_ext.claim(@term_syntax.parse_term("pow((a : Real), (n : Num)) * (p : (_) -> Real)((x : _)) == real_of_num(0)"))
  let t45 = @meson.asm_meson_tac(@list.List([@rqe_real.even_odd_pow(), @realax.real_gt()]))
  let t46 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < pow((a : Real), (n : Num))"))
  let t47 = @tactics.pop_assum(fn(x35 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x_5 = x35
    @rqe_tactics_ext.rewrite_assums(@list.List([x_5, @analysis.real_mul_rzero(), @realax.real_add_lid()]))
  })
  let t48 = @tactics.pop_assum(fn(x32 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s33 = @tactics.mp_tac(x32)
    fn(x34 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s33(x34)
    }
  })
  let t49 = @tactics.pop_assum(fn(x30 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x_4 = x30
    @rqe_tactics_ext.rewrite_assums(@list.List([x_4]))
  })
  let t50 = @tactics.rule_assum_tac(fn(x29 : @kernel.Thm) -> @kernel.Thm {
    let y_2 = x29
    try {
      @bool.ispec(@term_syntax.parse_term("(x : Real)"), y_2)
    } catch {
      _ => y_2
    }
  })
  let t51 = @tactics.then_tac(@tactics.every_assum(fn(x26 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s27 = @tactics.mp_tac(x26)
    fn(x28 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s27(x28)
    }
  }), @calc_rat.real_arith_tac)
  let t52 = @tactics.repeat_tac(@tactics.strip_tac)
  let t53 = @simp.rewrite_tac(@list.List([@rqe_real.real_mul_lt(), @rqe_real.real_mul_gt(), @realax.real_gt()]))
  let t54 = @tactics.then_tac(@tactics.every_assum(fn(x23 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s24 = @tactics.mp_tac(x23)
    fn(x25 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s24(x25)
    }
  }), @calc_rat.real_arith_tac)
  let t55 = @rqe_tactics_ext.claim(@term_syntax.parse_term("pow((a : Real), (n : Num)) * (p : (_) -> Real)((x : _)) > real_of_num(0)"))
  let t56 = @meson.asm_meson_tac(@list.List([@rqe_real.even_odd_pow(), @realax.real_gt()]))
  let t57 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < pow((a : Real), (n : Num))"))
  let t58 = @tactics.pop_assum(fn(x21 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x_3 = x21
    @rqe_tactics_ext.rewrite_assums(@list.List([x_3, @analysis.real_mul_rzero(), @realax.real_add_lid()]))
  })
  let t59 = @tactics.pop_assum(fn(x18 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s19 = @tactics.mp_tac(x18)
    fn(x20 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s19(x20)
    }
  })
  let t60 = @tactics.pop_assum(fn(x16 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x_2 = x16
    @rqe_tactics_ext.rewrite_assums(@list.List([x_2]))
  })
  let t61 = @tactics.rule_assum_tac(fn(x15 : @kernel.Thm) -> @kernel.Thm {
    let y_1 = x15
    try {
      @bool.ispec(@term_syntax.parse_term("(x : Real)"), y_1)
    } catch {
      _ => y_1
    }
  })
  let t62 = @tactics.then_tac(@tactics.every_assum(fn(x12 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s13 = @tactics.mp_tac(x12)
    fn(x14 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s13(x14)
    }
  }), @calc_rat.real_arith_tac)
  let t63 = @tactics.repeat_tac(@tactics.strip_tac)
  let t64 = @simp.rewrite_tac(@list.List([@rqe_real.real_mul_lt()]))
  let t65 = @tactics.then_tac(@tactics.every_assum(fn(x9 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s10 = @tactics.mp_tac(x9)
    fn(x11 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s10(x11)
    }
  }), @calc_rat.real_arith_tac)
  let t66 = @rqe_tactics_ext.claim(@term_syntax.parse_term("pow((a : Real), (n : Num)) * (p : (_) -> Real)((x : _)) < real_of_num(0)"))
  let t67 = @meson.asm_meson_tac(@list.List([@rqe_real.even_odd_pow(), @realax.real_gt()]))
  let t68 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < pow((a : Real), (n : Num))"))
  let t69 = @tactics.pop_assum(fn(x7 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x_1 = x7
    @rqe_tactics_ext.rewrite_assums(@list.List([x_1, @analysis.real_mul_rzero(), @realax.real_add_lid()]))
  })
  let t70 = @tactics.pop_assum(fn(x4 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s5 = @tactics.mp_tac(x4)
    fn(x6 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s5(x6)
    }
  })
  let t71 = @tactics.pop_assum(fn(x2 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x = x2
    @rqe_tactics_ext.rewrite_assums(@list.List([x]))
  })
  let t72 = @tactics.rule_assum_tac(fn(x1 : @kernel.Thm) -> @kernel.Thm {
    let y = x1
    try {
      @bool.ispec(@term_syntax.parse_term("(x : Real)"), y)
    } catch {
      _ => y
    }
  })
  let t73 = @tactics.repeat_tac(@tactics.strip_tac)
  let t74 = @list.List([@simp.rewrite_tac(@list.List([@defs.interpsign()])), t73, t72, t71, t70, t69, @tactics.strip_tac, t68, t67, @tactics.strip_tac, t66, t65, t64, t63, t62, t61, t60, t59, t58, @tactics.strip_tac, t57, t56, @tactics.strip_tac, t55, t54, t53, t52, t51, t50, t49, t48, t47, @tactics.strip_tac, t46, t45, @tactics.strip_tac, t44, t43, t42, t41, t40])
  even_div_lem_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ set : (Real) -> Bool, ∀ p : (Real) -> Real, ∀ q : (Real) -> Real, ∀ c : (Real) -> Real, ∀ d : (Real) -> Real, ∀ a : Real, ∀ n : Num, (∀ x : Real, pow(a, n) * p(x) == c(x) * q(x) + d(x)) → op_lt_gt(a, real_of_num(0)) → EVEN(n) → (interpsign(set, q, Zero) → interpsign(set, d, Neg) → interpsign(set, p, Neg)) && (interpsign(set, q, Zero) → interpsign(set, d, Pos) → interpsign(set, p, Pos)) && (interpsign(set, q, Zero) → interpsign(set, d, Zero) → interpsign(set, p, Zero))"), t74))
}

///|
let even_div_lem_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EVEN_DIV_LEM")

///|
/// `EVEN_DIV_LEM`
pub fn even_div_lem() -> @kernel.Thm {
  even_div_lem_c.get()
}

///|
/// GT_DIV_LEM
fn step_2() -> Unit raise {
  let t114 = @meson.asm_meson_tac(@list.List([@realarith.real_entire(), @real.real_not_eq(), @realax.real_gt()]))
  let t115 = @tactics.then_tac(@tactics.every_assum(fn(x111 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s112 = @tactics.mp_tac(x111)
    fn(x113 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s112(x113)
    }
  }), @calc_rat.real_arith_tac)
  let t116 = @rqe_tactics_ext.claim(@term_syntax.parse_term("pow((a : Real), (n : Num)) * (p : (_) -> Real)((x : _)) == real_of_num(0)"))
  let t117 = @tactics.pop_assum(fn(x109 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x_5 = x109
    @rqe_tactics_ext.rewrite_assums(@list.List([x_5, @analysis.real_mul_rzero(), @realax.real_add_lid()]))
  })
  let t118 = @tactics.pop_assum(fn(x106 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s107 = @tactics.mp_tac(x106)
    fn(x108 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s107(x108)
    }
  })
  let t119 = @tactics.pop_assum(fn(x104 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x_4 = x104
    @rqe_tactics_ext.rewrite_assums(@list.List([x_4]))
  })
  let t120 = @tactics.rule_assum_tac(fn(x103 : @kernel.Thm) -> @kernel.Thm {
    let y_2 = x103
    try {
      @bool.ispec(@term_syntax.parse_term("(x : Real)"), y_2)
    } catch {
      _ => y_2
    }
  })
  let t121 = @tactics.then_tac(@tactics.every_assum(fn(x100 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s101 = @tactics.mp_tac(x100)
    fn(x102 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s101(x102)
    }
  }), @calc_rat.real_arith_tac)
  let t122 = @tactics.repeat_tac(@tactics.strip_tac)
  let t123 = @simp.rewrite_tac(@list.List([@rqe_real.real_mul_gt(), @realax.real_gt()]))
  let t124 = @tactics.then_tac(@tactics.every_assum(fn(x97 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s98 = @tactics.mp_tac(x97)
    fn(x99 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s98(x99)
    }
  }), @calc_rat.real_arith_tac)
  let t125 = @rqe_tactics_ext.claim(@term_syntax.parse_term("pow((a : Real), (n : Num)) * (p : (_) -> Real)((x : _)) > real_of_num(0)"))
  let t126 = @tactics.pop_assum(fn(x95 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x_3 = x95
    @rqe_tactics_ext.rewrite_assums(@list.List([x_3, @analysis.real_mul_rzero(), @realax.real_add_lid()]))
  })
  let t127 = @tactics.pop_assum(fn(x92 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s93 = @tactics.mp_tac(x92)
    fn(x94 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s93(x94)
    }
  })
  let t128 = @tactics.pop_assum(fn(x90 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x_2 = x90
    @rqe_tactics_ext.rewrite_assums(@list.List([x_2]))
  })
  let t129 = @tactics.rule_assum_tac(fn(x89 : @kernel.Thm) -> @kernel.Thm {
    let y_1 = x89
    try {
      @bool.ispec(@term_syntax.parse_term("(x : Real)"), y_1)
    } catch {
      _ => y_1
    }
  })
  let t130 = @tactics.then_tac(@tactics.every_assum(fn(x86 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s87 = @tactics.mp_tac(x86)
    fn(x88 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s87(x88)
    }
  }), @calc_rat.real_arith_tac)
  let t131 = @tactics.repeat_tac(@tactics.strip_tac)
  let t132 = @simp.rewrite_tac(@list.List([@rqe_real.real_mul_lt()]))
  let t133 = @tactics.then_tac(@tactics.every_assum(fn(x83 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s84 = @tactics.mp_tac(x83)
    fn(x85 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s84(x85)
    }
  }), @calc_rat.real_arith_tac)
  let t134 = @rqe_tactics_ext.claim(@term_syntax.parse_term("pow((a : Real), (n : Num)) * (p : (_) -> Real)((x : _)) < real_of_num(0)"))
  let t135 = @tactics.pop_assum(fn(x81 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x_1 = x81
    @rqe_tactics_ext.rewrite_assums(@list.List([x_1, @analysis.real_mul_rzero(), @realax.real_add_lid()]))
  })
  let t136 = @tactics.pop_assum(fn(x78 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s79 = @tactics.mp_tac(x78)
    fn(x80 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s79(x80)
    }
  })
  let t137 = @tactics.pop_assum(fn(x76 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x = x76
    @rqe_tactics_ext.rewrite_assums(@list.List([x]))
  })
  let t138 = @tactics.rule_assum_tac(fn(x75 : @kernel.Thm) -> @kernel.Thm {
    let y = x75
    try {
      @bool.ispec(@term_syntax.parse_term("(x : Real)"), y)
    } catch {
      _ => y
    }
  })
  let t139 = @tactics.repeat_tac(@tactics.strip_tac)
  let t140 = @meson.asm_meson_tac(@list.List([@real.real_pow_lt(), @realax.real_gt()]))
  let t141 = @rqe_tactics_ext.claim(@term_syntax.parse_term("pow((a : Real), (n : Num)) > real_of_num(0)"))
  let t142 = @rqe_tactics_ext.repeat_n(9L, @tactics.strip_tac)
  let t143 = @list.List([@simp.rewrite_tac(@list.List([@defs.interpsign()])), t142, t141, t140, @tactics.strip_tac, t139, t138, t137, t136, t135, @tactics.strip_tac, t134, t133, t132, t131, t130, t129, t128, t127, t126, @tactics.strip_tac, t125, t124, t123, t122, t121, t120, t119, t118, t117, @tactics.strip_tac, t116, t115, t114])
  gt_div_lem_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ set : (Real) -> Bool, ∀ p : (Real) -> Real, ∀ q : (Real) -> Real, ∀ c : (Real) -> Real, ∀ d : (Real) -> Real, ∀ a : Real, ∀ n : Num, (∀ x : Real, pow(a, n) * p(x) == c(x) * q(x) + d(x)) → a > real_of_num(0) → (interpsign(set, q, Zero) → interpsign(set, d, Neg) → interpsign(set, p, Neg)) && (interpsign(set, q, Zero) → interpsign(set, d, Pos) → interpsign(set, p, Pos)) && (interpsign(set, q, Zero) → interpsign(set, d, Zero) → interpsign(set, p, Zero))"), t143))
}

///|
let gt_div_lem_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GT_DIV_LEM")

///|
/// `GT_DIV_LEM`
pub fn gt_div_lem() -> @kernel.Thm {
  gt_div_lem_c.get()
}

///|
/// NEG_ODD_LEM
fn step_3() -> Unit raise {
  let t183 = @meson.asm_meson_tac(@list.List([@realarith.real_entire(), @real.real_not_eq(), @realax.real_gt()]))
  let t184 = @tactics.then_tac(@tactics.every_assum(fn(x180 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s181 = @tactics.mp_tac(x180)
    fn(x182 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s181(x182)
    }
  }), @calc_rat.real_arith_tac)
  let t185 = @rqe_tactics_ext.claim(@term_syntax.parse_term("pow((a : Real), (n : Num)) * (p : (_) -> Real)((x : _)) == real_of_num(0)"))
  let t186 = @tactics.pop_assum(fn(x178 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x_5 = x178
    @rqe_tactics_ext.rewrite_assums(@list.List([x_5, @analysis.real_mul_rzero(), @realax.real_add_lid()]))
  })
  let t187 = @tactics.pop_assum(fn(x175 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s176 = @tactics.mp_tac(x175)
    fn(x177 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s176(x177)
    }
  })
  let t188 = @tactics.pop_assum(fn(x173 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x_4 = x173
    @rqe_tactics_ext.rewrite_assums(@list.List([x_4]))
  })
  let t189 = @tactics.rule_assum_tac(fn(x172 : @kernel.Thm) -> @kernel.Thm {
    let y_2 = x172
    try {
      @bool.ispec(@term_syntax.parse_term("(x : Real)"), y_2)
    } catch {
      _ => y_2
    }
  })
  let t190 = @tactics.then_tac(@tactics.every_assum(fn(x169 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s170 = @tactics.mp_tac(x169)
    fn(x171 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s170(x171)
    }
  }), @calc_rat.real_arith_tac)
  let t191 = @tactics.repeat_tac(@tactics.strip_tac)
  let t192 = @simp.rewrite_tac(@list.List([@rqe_real.real_mul_lt(), @rqe_real.real_mul_gt(), @realax.real_gt()]))
  let t193 = @tactics.then_tac(@tactics.every_assum(fn(x166 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s167 = @tactics.mp_tac(x166)
    fn(x168 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s167(x168)
    }
  }), @calc_rat.real_arith_tac)
  let t194 = @rqe_tactics_ext.claim(@term_syntax.parse_term("pow((a : Real), (n : Num)) * (p : (_) -> Real)((x : _)) < real_of_num(0)"))
  let t195 = @tactics.pop_assum(fn(x164 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x_3 = x164
    @rqe_tactics_ext.rewrite_assums(@list.List([x_3, @analysis.real_mul_rzero(), @realax.real_add_lid()]))
  })
  let t196 = @tactics.pop_assum(fn(x161 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s162 = @tactics.mp_tac(x161)
    fn(x163 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s162(x163)
    }
  })
  let t197 = @tactics.pop_assum(fn(x159 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x_2 = x159
    @rqe_tactics_ext.rewrite_assums(@list.List([x_2]))
  })
  let t198 = @tactics.rule_assum_tac(fn(x158 : @kernel.Thm) -> @kernel.Thm {
    let y_1 = x158
    try {
      @bool.ispec(@term_syntax.parse_term("(x : Real)"), y_1)
    } catch {
      _ => y_1
    }
  })
  let t199 = @tactics.then_tac(@tactics.every_assum(fn(x155 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s156 = @tactics.mp_tac(x155)
    fn(x157 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s156(x157)
    }
  }), @calc_rat.real_arith_tac)
  let t200 = @tactics.repeat_tac(@tactics.strip_tac)
  let t201 = @simp.rewrite_tac(@list.List([@rqe_real.real_mul_lt(), @rqe_real.real_mul_gt(), @realax.real_gt()]))
  let t202 = @tactics.then_tac(@tactics.every_assum(fn(x152 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s153 = @tactics.mp_tac(x152)
    fn(x154 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s153(x154)
    }
  }), @calc_rat.real_arith_tac)
  let t203 = @rqe_tactics_ext.claim(@term_syntax.parse_term("pow((a : Real), (n : Num)) * (p : (_) -> Real)((x : _)) > real_of_num(0)"))
  let t204 = @tactics.pop_assum(fn(x150 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x_1 = x150
    @rqe_tactics_ext.rewrite_assums(@list.List([x_1, @analysis.real_mul_rzero(), @realax.real_add_lid()]))
  })
  let t205 = @tactics.pop_assum(fn(x147 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s148 = @tactics.mp_tac(x147)
    fn(x149 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s148(x149)
    }
  })
  let t206 = @tactics.pop_assum(fn(x145 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x = x145
    @rqe_tactics_ext.rewrite_assums(@list.List([x]))
  })
  let t207 = @tactics.rule_assum_tac(fn(x144 : @kernel.Thm) -> @kernel.Thm {
    let y = x144
    try {
      @bool.ispec(@term_syntax.parse_term("(x : Real)"), y)
    } catch {
      _ => y
    }
  })
  let t208 = @tactics.repeat_tac(@tactics.strip_tac)
  let t209 = @meson.asm_meson_tac(@list.List([@rqe_real.parity_pow_lt(), @realax.real_gt()]))
  let t210 = @rqe_tactics_ext.claim(@term_syntax.parse_term("pow((a : Real), (n : Num)) < real_of_num(0)"))
  let t211 = @rqe_tactics_ext.repeat_n(10L, @tactics.strip_tac)
  let t212 = @list.List([@simp.rewrite_tac(@list.List([@defs.interpsign(), @poly.poly_neg_v1()])), t211, t210, t209, @tactics.strip_tac, @rewrites.real_simp_tac, t208, t207, t206, t205, t204, @tactics.strip_tac, t203, t202, t201, t200, t199, t198, t197, t196, t195, @tactics.strip_tac, t194, t193, t192, t191, t190, t189, t188, t187, t186, @tactics.strip_tac, t185, t184, t183])
  neg_odd_lem_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ set : (Real) -> Bool, ∀ p : (Real) -> Real, ∀ q : (Real) -> Real, ∀ c : (Real) -> Real, ∀ d : (Real) -> Real, ∀ a : Real, ∀ n : Num, (∀ x : Real, pow(a, n) * p(x) == c(x) * q(x) + d(x)) → a < real_of_num(0) → ODD(n) → (interpsign(set, q, Zero) → interpsign(set, (x : Real) => -d(x), Neg) → interpsign(set, p, Neg)) && (interpsign(set, q, Zero) → interpsign(set, (x : Real) => -d(x), Pos) → interpsign(set, p, Pos)) && (interpsign(set, q, Zero) → interpsign(set, (x : Real) => -d(x), Zero) → interpsign(set, p, Zero))"), t212))
}

///|
let neg_odd_lem_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NEG_ODD_LEM")

///|
/// `NEG_ODD_LEM`
pub fn neg_odd_lem() -> @kernel.Thm {
  neg_odd_lem_c.get()
}

///|
/// NEQ_ODD_LEM
fn step_4() -> Unit raise {
  let t348 = @meson.asm_meson_tac(@list.List([@realarith.real_entire(), @real.real_not_eq(), @realax.real_gt()]))
  let t349 = @tactics.then_tac(@tactics.every_assum(fn(x345 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s346 = @tactics.mp_tac(x345)
    fn(x347 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s346(x347)
    }
  }), @calc_rat.real_arith_tac)
  let t350 = @rqe_tactics_ext.claim(@term_syntax.parse_term("pow((a : Real), (n : Num)) * (p : (_) -> Real)((x : _)) == real_of_num(0)"))
  let t351 = @meson.asm_meson_tac(@list.List([@realarith.real_entire(), @real.real_not_eq(), @realax.real_gt()]))
  let t352 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(d : (_) -> Real)((x : _)) == real_of_num(0)"))
  let t353 = @tactics.pop_assum(fn(x343 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x_11 = x343
    @rqe_tactics_ext.rewrite_assums(@list.List([x_11, @analysis.real_mul_rzero(), @realax.real_add_lid()]))
  })
  let t354 = @tactics.pop_assum(fn(x340 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s341 = @tactics.mp_tac(x340)
    fn(x342 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s341(x342)
    }
  })
  let t355 = @tactics.pop_assum(fn(x338 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x_10 = x338
    @rqe_tactics_ext.rewrite_assums(@list.List([x_10]))
  })
  let t356 = @tactics.rule_assum_tac(fn(x337 : @kernel.Thm) -> @kernel.Thm {
    let y_5 = x337
    try {
      @bool.ispec(@term_syntax.parse_term("(x : Real)"), y_5)
    } catch {
      _ => y_5
    }
  })
  let t357 = @tactics.then_tac(@tactics.every_assum(fn(x334 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s335 = @tactics.mp_tac(x334)
    fn(x336 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s335(x336)
    }
  }), @calc_rat.real_arith_tac)
  let t358 = @tactics.repeat_tac(@tactics.strip_tac)
  let t359 = @simp.rewrite_tac(@list.List([@rqe_real.real_mul_lt(), @rqe_real.real_mul_gt(), @realax.real_gt()]))
  let t360 = @tactics.then_tac(@tactics.every_assum(fn(x331 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s332 = @tactics.mp_tac(x331)
    fn(x333 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s332(x333)
    }
  }), @calc_rat.real_arith_tac)
  let t361 = @rqe_tactics_ext.claim(@term_syntax.parse_term("pow((a : Real), (n : Num)) * (p : (_) -> Real)((x : _)) > real_of_num(0)"))
  let t362 = @tactics.then_tac(@tactics.every_assum(fn(x328 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s329 = @tactics.mp_tac(x328)
    fn(x330 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s329(x330)
    }
  }), @calc_rat.real_arith_tac)
  let t363 = @tactics.then_tac(@tactics.every_assum(fn(x325 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s326 = @tactics.mp_tac(x325)
    fn(x327 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s326(x327)
    }
  }), @calc_rat.real_arith_tac)
  let t364 = @tactics.repeat_tac(@tactics.strip_tac)
  let t365 = @simp.rewrite_tac(@list.List([@rqe_real.real_mul_lt(), @rqe_real.real_mul_gt(), @realax.real_gt()]))
  let t366 = @tactics.then_tac(@tactics.every_assum(fn(x322 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s323 = @tactics.mp_tac(x322)
    fn(x324 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s323(x324)
    }
  }), @calc_rat.real_arith_tac)
  let t367 = @rqe_tactics_ext.claim(@term_syntax.parse_term("pow((a : Real), (n : Num)) * (p : (_) -> Real)((x : _)) < real_of_num(0)"))
  let t368 = @tactics.repeat_tac(@tactics.strip_tac)
  let t369 = @simp.rewrite_tac(@list.List([@rqe_real.real_mul_gt(), @realax.real_gt()]))
  let t370 = @tactics.pop_assum(fn(x319 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s320 = @tactics.mp_tac(x319)
    fn(x321 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s320(x321)
    }
  })
  let t371 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(d : (_) -> Real)((x : _)) > real_of_num(0)"))
  let t372 = @tactics.pop_assum(fn(x317 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x_9 = x317
    @rqe_tactics_ext.rewrite_assums(@list.List([x_9, @analysis.real_mul_rzero(), @realax.real_add_lid()]))
  })
  let t373 = @tactics.pop_assum(fn(x314 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s315 = @tactics.mp_tac(x314)
    fn(x316 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s315(x316)
    }
  })
  let t374 = @tactics.pop_assum(fn(x312 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x_8 = x312
    @rqe_tactics_ext.rewrite_assums(@list.List([x_8]))
  })
  let t375 = @tactics.rule_assum_tac(fn(x311 : @kernel.Thm) -> @kernel.Thm {
    let y_4 = x311
    try {
      @bool.ispec(@term_syntax.parse_term("(x : Real)"), y_4)
    } catch {
      _ => y_4
    }
  })
  let t376 = @tactics.then_tac(@tactics.every_assum(fn(x308 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s309 = @tactics.mp_tac(x308)
    fn(x310 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s309(x310)
    }
  }), @calc_rat.real_arith_tac)
  let t377 = @tactics.repeat_tac(@tactics.strip_tac)
  let t378 = @simp.rewrite_tac(@list.List([@rqe_real.real_mul_lt(), @rqe_real.real_mul_gt(), @realax.real_gt()]))
  let t379 = @tactics.then_tac(@tactics.every_assum(fn(x305 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s306 = @tactics.mp_tac(x305)
    fn(x307 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s306(x307)
    }
  }), @calc_rat.real_arith_tac)
  let t380 = @rqe_tactics_ext.claim(@term_syntax.parse_term("pow((a : Real), (n : Num)) * (p : (_) -> Real)((x : _)) < real_of_num(0)"))
  let t381 = @tactics.then_tac(@tactics.every_assum(fn(x302 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s303 = @tactics.mp_tac(x302)
    fn(x304 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s303(x304)
    }
  }), @calc_rat.real_arith_tac)
  let t382 = @tactics.repeat_tac(@tactics.strip_tac)
  let t383 = @simp.rewrite_tac(@list.List([@rqe_real.real_mul_lt(), @rqe_real.real_mul_gt(), @realax.real_gt()]))
  let t384 = @tactics.then_tac(@tactics.every_assum(fn(x299 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s300 = @tactics.mp_tac(x299)
    fn(x301 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s300(x301)
    }
  }), @calc_rat.real_arith_tac)
  let t385 = @rqe_tactics_ext.claim(@term_syntax.parse_term("pow((a : Real), (n : Num)) * (p : (_) -> Real)((x : _)) < real_of_num(0)"))
  let t386 = @tactics.repeat_tac(@tactics.strip_tac)
  let t387 = @simp.rewrite_tac(@list.List([@rqe_real.real_mul_lt()]))
  let t388 = @tactics.pop_assum(fn(x296 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s297 = @tactics.mp_tac(x296)
    fn(x298 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s297(x298)
    }
  })
  let t389 = @tactics.pop_assum(fn(x293 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s294 = @tactics.mp_tac(x293)
    fn(x295 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s294(x295)
    }
  })
  let t390 = @tactics.repeat_tac(@tactics.strip_tac)
  let t391 = @simp.rewrite_tac(@list.List([@rqe_real.real_mul_lt(), @rqe_real.real_mul_gt(), @realax.real_gt()]))
  let t392 = @tactics.then_tac(@tactics.every_assum(fn(x290 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s291 = @tactics.mp_tac(x290)
    fn(x292 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s291(x292)
    }
  }), @calc_rat.real_arith_tac)
  let t393 = @tactics.repeat_tac(@tactics.strip_tac)
  let t394 = @simp.asm_rewrite_tac(@list.List([@realax.real_gt(), @rqe_real.real_mul_lt()]))
  let t395 = @tactics.pop_assum(fn(x287 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s288 = @tactics.mp_tac(x287)
    fn(x289 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s288(x289)
    }
  })
  let t396 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(d : (_) -> Real)((x : _)) < real_of_num(0)"))
  let t397 = @tactics.pop_assum(fn(x285 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x_7 = x285
    @rqe_tactics_ext.rewrite_assums(@list.List([x_7, @analysis.real_mul_rzero(), @realax.real_add_lid()]))
  })
  let t398 = @tactics.pop_assum(fn(x282 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s283 = @tactics.mp_tac(x282)
    fn(x284 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s283(x284)
    }
  })
  let t399 = @tactics.pop_assum(fn(x280 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x_6 = x280
    @rqe_tactics_ext.rewrite_assums(@list.List([x_6]))
  })
  let t400 = @tactics.rule_assum_tac(fn(x279 : @kernel.Thm) -> @kernel.Thm {
    let y_3 = x279
    try {
      @bool.ispec(@term_syntax.parse_term("(x : Real)"), y_3)
    } catch {
      _ => y_3
    }
  })
  let t401 = @tactics.repeat_tac(@tactics.strip_tac)
  let t402 = @meson.asm_meson_tac(@list.List([@rqe_real.even_odd_pow(), @basic.neq(), @realax.real_gt()]))
  let t403 = @rqe_tactics_ext.claim(@term_syntax.parse_term("pow((a : Real), (n : Num)) > real_of_num(0)"))
  let t404 = @meson.asm_meson_tac(@list.List([@realarith.real_entire(), @real.real_not_eq(), @realax.real_gt()]))
  let t405 = @tactics.then_tac(@tactics.every_assum(fn(x276 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s277 = @tactics.mp_tac(x276)
    fn(x278 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s277(x278)
    }
  }), @calc_rat.real_arith_tac)
  let t406 = @rqe_tactics_ext.claim(@term_syntax.parse_term("pow((a : Real), (n : Num)) * (p : (_) -> Real)((x : _)) == real_of_num(0)"))
  let t407 = @meson.asm_meson_tac(@list.List([@realarith.real_entire(), @real.real_not_eq(), @realax.real_gt()]))
  let t408 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(d : (_) -> Real)((x : _)) == real_of_num(0)"))
  let t409 = @tactics.pop_assum(fn(x274 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x_5 = x274
    @rqe_tactics_ext.rewrite_assums(@list.List([x_5, @analysis.real_mul_rzero(), @realax.real_add_lid()]))
  })
  let t410 = @tactics.pop_assum(fn(x271 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s272 = @tactics.mp_tac(x271)
    fn(x273 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s272(x273)
    }
  })
  let t411 = @tactics.pop_assum(fn(x269 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x_4 = x269
    @rqe_tactics_ext.rewrite_assums(@list.List([x_4]))
  })
  let t412 = @tactics.rule_assum_tac(fn(x268 : @kernel.Thm) -> @kernel.Thm {
    let y_2 = x268
    try {
      @bool.ispec(@term_syntax.parse_term("(x : Real)"), y_2)
    } catch {
      _ => y_2
    }
  })
  let t413 = @tactics.then_tac(@tactics.every_assum(fn(x265 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s266 = @tactics.mp_tac(x265)
    fn(x267 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s266(x267)
    }
  }), @calc_rat.real_arith_tac)
  let t414 = @tactics.repeat_tac(@tactics.strip_tac)
  let t415 = @simp.rewrite_tac(@list.List([@rqe_real.real_mul_lt(), @rqe_real.real_mul_gt(), @realax.real_gt()]))
  let t416 = @tactics.then_tac(@tactics.every_assum(fn(x262 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s263 = @tactics.mp_tac(x262)
    fn(x264 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s263(x264)
    }
  }), @calc_rat.real_arith_tac)
  let t417 = @rqe_tactics_ext.claim(@term_syntax.parse_term("pow((a : Real), (n : Num)) * (p : (_) -> Real)((x : _)) < real_of_num(0)"))
  let t418 = @tactics.then_tac(@tactics.every_assum(fn(x259 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s260 = @tactics.mp_tac(x259)
    fn(x261 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s260(x261)
    }
  }), @calc_rat.real_arith_tac)
  let t419 = @tactics.then_tac(@tactics.every_assum(fn(x256 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s257 = @tactics.mp_tac(x256)
    fn(x258 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s257(x258)
    }
  }), @calc_rat.real_arith_tac)
  let t420 = @tactics.repeat_tac(@tactics.strip_tac)
  let t421 = @simp.rewrite_tac(@list.List([@rqe_real.real_mul_lt(), @rqe_real.real_mul_gt(), @realax.real_gt()]))
  let t422 = @tactics.then_tac(@tactics.every_assum(fn(x253 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s254 = @tactics.mp_tac(x253)
    fn(x255 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s254(x255)
    }
  }), @calc_rat.real_arith_tac)
  let t423 = @rqe_tactics_ext.claim(@term_syntax.parse_term("pow((a : Real), (n : Num)) * (p : (_) -> Real)((x : _)) < real_of_num(0)"))
  let t424 = @tactics.repeat_tac(@tactics.strip_tac)
  let t425 = @simp.rewrite_tac(@list.List([@rqe_real.real_mul_gt(), @realax.real_gt()]))
  let t426 = @tactics.pop_assum(fn(x250 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s251 = @tactics.mp_tac(x250)
    fn(x252 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s251(x252)
    }
  })
  let t427 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(d : (_) -> Real)((x : _)) < real_of_num(0)"))
  let t428 = @tactics.pop_assum(fn(x248 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x_3 = x248
    @rqe_tactics_ext.rewrite_assums(@list.List([x_3, @analysis.real_mul_rzero(), @realax.real_add_lid()]))
  })
  let t429 = @tactics.pop_assum(fn(x245 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s246 = @tactics.mp_tac(x245)
    fn(x247 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s246(x247)
    }
  })
  let t430 = @tactics.pop_assum(fn(x243 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x_2 = x243
    @rqe_tactics_ext.rewrite_assums(@list.List([x_2]))
  })
  let t431 = @tactics.rule_assum_tac(fn(x242 : @kernel.Thm) -> @kernel.Thm {
    let y_1 = x242
    try {
      @bool.ispec(@term_syntax.parse_term("(x : Real)"), y_1)
    } catch {
      _ => y_1
    }
  })
  let t432 = @tactics.then_tac(@tactics.every_assum(fn(x239 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s240 = @tactics.mp_tac(x239)
    fn(x241 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s240(x241)
    }
  }), @calc_rat.real_arith_tac)
  let t433 = @tactics.then_tac(@tactics.every_assum(fn(x236 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s237 = @tactics.mp_tac(x236)
    fn(x238 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s237(x238)
    }
  }), @calc_rat.real_arith_tac)
  let t434 = @tactics.repeat_tac(@tactics.strip_tac)
  let t435 = @simp.rewrite_tac(@list.List([@rqe_real.real_mul_gt()]))
  let t436 = @tactics.then_tac(@tactics.every_assum(fn(x233 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s234 = @tactics.mp_tac(x233)
    fn(x235 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s234(x235)
    }
  }), @calc_rat.real_arith_tac)
  let t437 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_of_num(0) < pow((a : Real), (n : Num)) * (p : (_) -> Real)((x : _))"))
  let t438 = @tactics.repeat_tac(@tactics.strip_tac)
  let t439 = @simp.rewrite_tac(@list.List([@rqe_real.real_mul_lt()]))
  let t440 = @tactics.pop_assum(fn(x230 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s231 = @tactics.mp_tac(x230)
    fn(x232 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s231(x232)
    }
  })
  let t441 = @tactics.pop_assum(fn(x227 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s228 = @tactics.mp_tac(x227)
    fn(x229 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s228(x229)
    }
  })
  let t442 = @tactics.repeat_tac(@tactics.strip_tac)
  let t443 = @simp.rewrite_tac(@list.List([@rqe_real.real_mul_lt(), @rqe_real.real_mul_gt(), @realax.real_gt()]))
  let t444 = @tactics.then_tac(@tactics.every_assum(fn(x224 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s225 = @tactics.mp_tac(x224)
    fn(x226 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s225(x226)
    }
  }), @calc_rat.real_arith_tac)
  let t445 = @tactics.repeat_tac(@tactics.strip_tac)
  let t446 = @simp.asm_rewrite_tac(@list.List([@realax.real_gt(), @rqe_real.real_mul_lt()]))
  let t447 = @tactics.pop_assum(fn(x221 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s222 = @tactics.mp_tac(x221)
    fn(x223 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s222(x223)
    }
  })
  let t448 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(d : (_) -> Real)((x : _)) > real_of_num(0)"))
  let t449 = @tactics.pop_assum(fn(x219 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x_1 = x219
    @rqe_tactics_ext.rewrite_assums(@list.List([x_1, @analysis.real_mul_rzero(), @realax.real_add_lid()]))
  })
  let t450 = @tactics.pop_assum(fn(x216 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s217 = @tactics.mp_tac(x216)
    fn(x218 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s217(x218)
    }
  })
  let t451 = @tactics.pop_assum(fn(x214 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x = x214
    @rqe_tactics_ext.rewrite_assums(@list.List([x]))
  })
  let t452 = @tactics.rule_assum_tac(fn(x213 : @kernel.Thm) -> @kernel.Thm {
    let y = x213
    try {
      @bool.ispec(@term_syntax.parse_term("(x : Real)"), y)
    } catch {
      _ => y
    }
  })
  let t453 = @tactics.repeat_tac(@tactics.strip_tac)
  let t454 = @meson.asm_meson_tac(@list.List([@rqe_real.parity_pow_lt()]))
  let t455 = @rqe_tactics_ext.claim(@term_syntax.parse_term("pow((a : Real), (n : Num)) < real_of_num(0)"))
  let t456 = @simp.asm_rewrite_tac(@list.List([]))
  let t457 = @rqe_tactics_ext.rewrite_assums(@list.List([@basic.neq()]))
  let t458 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(a : Real) < real_of_num(0) || a > real_of_num(0) || a == real_of_num(0)"))
  let t459 = @rqe_tactics_ext.repeat_n(10L, @tactics.strip_tac)
  let t460 = @list.List([@simp.rewrite_tac(@list.List([@defs.interpsign(), @poly.poly_cmul_v1()])), t459, t458, @calc_rat.real_arith_tac, t457, t456, @rqe_tactics_ext.label_all_tac, @tactics.strip_tac, t455, t454, @tactics.strip_tac, t453, t452, t451, t450, t449, @tactics.strip_tac, t448, t447, t446, t445, t444, t443, t442, t441, t440, t439, t438, t437, t436, t435, t434, t433, t432, t431, t430, t429, t428, @tactics.strip_tac, t427, t426, t425, t424, t423, t422, t421, t420, t419, t418, @tactics.strip_tac, t417, t416, t415, t414, t413, t412, t411, t410, t409, @tactics.strip_tac, t408, t407, @tactics.strip_tac, t406, t405, t404, t403, t402, @tactics.strip_tac, t401, t400, t399, t398, t397, @tactics.strip_tac, t396, t395, t394, t393, t392, t391, t390, t389, t388, t387, t386, t385, t384, t383, t382, t381, t380, t379, t378, t377, t376, t375, t374, t373, t372, @tactics.strip_tac, t371, t370, t369, t368, t367, t366, t365, t364, t363, t362, @tactics.strip_tac, t361, t360, t359, t358, t357, t356, t355, t354, t353, @tactics.strip_tac, t352, t351, @tactics.strip_tac, t350, t349, t348])
  neq_odd_lem_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ set : (Real) -> Bool, ∀ p : (Real) -> Real, ∀ q : (Real) -> Real, ∀ c : (Real) -> Real, ∀ d : (Real) -> Real, ∀ a : Real, ∀ n : Num, (∀ x : Real, pow(a, n) * p(x) == c(x) * q(x) + d(x)) → op_lt_gt(a, real_of_num(0)) → ODD(n) → (interpsign(set, q, Zero) → interpsign(set, (x : Real) => a * d(x), Neg) → interpsign(set, p, Neg)) && (interpsign(set, q, Zero) → interpsign(set, (x : Real) => a * d(x), Pos) → interpsign(set, p, Pos)) && (interpsign(set, q, Zero) → interpsign(set, (x : Real) => a * d(x), Zero) → interpsign(set, p, Zero))"), t460))
}

///|
let neq_odd_lem_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NEQ_ODD_LEM")

///|
/// `NEQ_ODD_LEM`
pub fn neq_odd_lem() -> @kernel.Thm {
  neq_odd_lem_c.get()
}

///|
/// NEQ_MULT_LT_LEM
fn step_5() -> Unit raise {
  let t461 = @meson.asm_meson_tac(@list.List([@realarith.real_entire(), @real.real_not_eq(), @realax.real_gt()]))
  let t462 = @meson.asm_meson_tac(@list.List([@rqe_real.real_mul_lt(), @realax.real_gt()]))
  let t463 = @meson.asm_meson_tac(@list.List([@rqe_real.real_mul_gt(), @realax.real_gt()]))
  let t464 = @tactics.repeat_tac(@tactics.strip_tac)
  let t465 = @list.List([@simp.rewrite_tac(@list.List([@defs.interpsign(), @poly.poly_neg_v1()])), t464, t463, t462, t461])
  neq_mult_lt_lem_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ a : Real, ∀ q : _, ∀ d : (Real) -> Real, ∀ d' : _, ∀ set : (Real) -> Bool, a < real_of_num(0) → (interpsign(set, d, Neg) → interpsign(set, (x : Real) => a * d(x), Pos)) && (interpsign(set, d, Pos) → interpsign(set, (x : Real) => a * d(x), Neg)) && (interpsign(set, d, Zero) → interpsign(set, (x : Real) => a * d(x), Zero))"), t465))
}

///|
let neq_mult_lt_lem_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NEQ_MULT_LT_LEM")

///|
/// `NEQ_MULT_LT_LEM`
pub fn neq_mult_lt_lem() -> @kernel.Thm {
  neq_mult_lt_lem_c.get()
}

///|
/// NEQ_MULT_GT_LEM
fn step_6() -> Unit raise {
  let t466 = @meson.meson_tac(@list.List([@rqe_real.real_mul_lt(), @realarith.real_entire(), @real.real_not_eq(), @rqe_real.real_mul_gt(), @realax.real_gt()]))
  let t467 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@defs.interpsign(), @poly.poly_neg_v1()])), t466)])
  neq_mult_gt_lem_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ a : Real, ∀ q : _, ∀ d : (Real) -> Real, ∀ d' : _, ∀ set : (Real) -> Bool, a > real_of_num(0) → (interpsign(set, d, Neg) → interpsign(set, (x : Real) => a * d(x), Neg)) && (interpsign(set, d, Pos) → interpsign(set, (x : Real) => a * d(x), Pos)) && (interpsign(set, d, Zero) → interpsign(set, (x : Real) => a * d(x), Zero))"), t467))
}

///|
let neq_mult_gt_lem_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NEQ_MULT_GT_LEM")

///|
/// `NEQ_MULT_GT_LEM`
pub fn neq_mult_gt_lem() -> @kernel.Thm {
  neq_mult_gt_lem_c.get()
}

///|
/// unknown_thm
fn step_7() -> Unit raise {
  let t468 = @meson.meson_tac(@list.List([@defs.interpsign()]))
  unknown_thm_c.set(@tactics.prove(@term_syntax.parse_term("∀ set : (Real) -> Bool, ∀ p : (Real) -> Real, interpsign(set, p, Unknown)"), t468))
}

///|
let unknown_thm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("unknown_thm")

///|
/// `unknown_thm`
pub fn unknown_thm() -> @kernel.Thm {
  unknown_thm_c.get()
}

///|
/// ips_gt_nz_thm
fn step_8() -> Unit raise {
  let t469 = @list.List([@simp.rewrite_tac(@list.List([@basic.neq()])), @calc_rat.real_arith_tac])
  ips_gt_nz_thm_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ x : Real, x > real_of_num(0) → op_lt_gt(x, real_of_num(0))"), t469))
}

///|
let ips_gt_nz_thm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ips_gt_nz_thm")

///|
/// `ips_gt_nz_thm`
pub fn ips_gt_nz_thm() -> @kernel.Thm {
  ips_gt_nz_thm_c.get()
}

///|
/// ips_lt_nz_thm
fn step_9() -> Unit raise {
  let t470 = @list.List([@simp.rewrite_tac(@list.List([@basic.neq()])), @calc_rat.real_arith_tac])
  ips_lt_nz_thm_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ x : Real, x < real_of_num(0) → op_lt_gt(x, real_of_num(0))"), t470))
}

///|
let ips_lt_nz_thm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ips_lt_nz_thm")

///|
/// `ips_lt_nz_thm`
pub fn ips_lt_nz_thm() -> @kernel.Thm {
  ips_lt_nz_thm_c.get()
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
}

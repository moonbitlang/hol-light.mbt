// Translated from upstream Examples/division_algebras.ml; edit this file directly.

///|
/// DIVISION_ALGEBRA
fn step_1() -> Unit raise {
  let t71 = @simp.asm_simp_tac(@list.List([@vectors.basis_component(), @calc_num.arith(), @vectors.vec_component()]))
  let t70 = @simp.rewrite_tac(@list.List([@vectors.vector_mul_component(), @vectors.vector_add_component()]))
  let t66 = @term_syntax.parse_term("(x : Cart[Real, N]) => op_dollar(x, 2)")
  let t69 = @tactics.disch_then(fn(x68 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x63 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s64 = @tactics.mp_tac(x63)
      fn(x65 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s64(x65)
      }
    })(((x67 : @kernel.Thm) => @equal.ap_term(t66, x67))(x68))
  })
  let t72 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t69), t70), t71), @calc_rat.real_arith_tac)
  let t62 = @simp.asm_rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("((x : Cart[Real, N]) + op_pct(-(c : Real), (y : Cart[Real, N])) == vec(0)) == (x == op_pct(c, y))"))]))
  let t73 = @list.List([@tactics.then_tac(@tactics.first_x_assum(@tactics.match_mp_tac), t62), t72])
  let t61 = @tactics.subgoal_then(@term_syntax.parse_term("(basis : (Num) -> Cart[Real, N])(2) + (op_pct : (Real, Cart[Real, N]) -> Cart[Real, N])(-(c : Real), (basis : (Num) -> Cart[Real, N])(1)) == (vec : (Num) -> Cart[Real, N])(0) || (w : Cart[Real, N]) == (vec : (Num) -> Cart[Real, N])(0)"), fn(x58 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s59 = @tactics.mp_tac(x58)
    fn(x60 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s59(x60)
    }
  })
  let t56 = @simp.asm_rewrite_tac(@list.List([]))
  let t57 = @list.List([@meson.asm_meson_tac(@list.List([@vectors.vector_mul_lzero()])), t56])
  let t55 = @tactics.subgoal_then(@term_syntax.parse_term("!((w : Cart[Real, N]) == vec(0))"), fn(x52 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s53 = @tactics.assume_tac(x52)
    fn(x54 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s53(x54)
    }
  })
  let t51 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t49 = @tactics.choose_then(fn(x46 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s47 = @tactics.subst_all_tac(x46)
    fn(x48 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s47(x48)
    }
  })
  let t50 = @tactics.subgoal_then(@term_syntax.parse_term("∃ w : Cart[Real, N], (v : Cart[Real, N]) == (m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])(basis(1), w)"), t49)
  let t45 = @tactics.disch_then(fn(x44 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x41 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s42 = @tactics.mp_tac(x41)
      fn(x43 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s42(x43)
      }
    })(@bool.conjunct2(x44))
  })
  let t40 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t39 = @simp.asm_rewrite_tac(@list.List([@topology.in_sphere_0(), @vectors.norm_0(), @trivia.o_thm()]))
  let t38 = @class.asm_cases_tac(@term_syntax.parse_term("(v : Cart[Real, N]) == vec(0)"))
  let t37 = @term_syntax.parse_term("(c : Real)")
  let t74 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(v : Cart[Real, N])"), t37])), t38), t39), t40), t45), t50), t51), t55), t57), @tactics.disch_tac), t61), t73)
  let t36 = @simp.asm_rewrite_tac(@list.List([@vectors.linear()]))
  let t35 = @simp.asm_simp_tac(@list.List([@cart.dimindex_ge_1(), @calc_num.arith()]))
  let t34 = @tactics.match_mp_tac(@topology.linear_continuous_on())
  let t75 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.continuous_on_compose()), @tactics.conj_tac), t34), t35), t36), t74])
  let t33 = @simp.rewrite_tac(@list.List([@class.not_imp(), @class.not_exists_thm()]))
  let t30 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.imp_conj()]))(@degree.continuous_function_has_eigenvalues_odd_dim()))
  let t27 = @term_syntax.parse_term("o((m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])(basis(2)), (g : (Cart[Real, N]) -> Cart[Real, N]))")
  let t32 = @tactics.disch_then(fn(x31 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x29 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x24 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s25 = @tactics.mp_tac(x24)
        fn(x26 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s25(x26)
        }
      })(((x28 : @kernel.Thm) => @bool.spec(t27, x28))(x29))
    })(t30(x31))
  })
  let t22 = @simp.asm_rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("((x : Cart[Real, N]) + op_pct(-real_of_num(1), (y : Cart[Real, N])) == vec(0)) == (x == y)"))]))
  let t20 = @simp.simp_tac(@list.List([@vectors.basis_nonzero(), @arith.le_refl(), @cart.dimindex_ge_1()]))
  let t21 = @list.List([@tactics.first_x_assum(@tactics.match_mp_tac), t20])
  let t19 = @tactics.subgoal_then(@term_syntax.parse_term("(basis : (Num) -> Cart[Real, N])(1) == (vec : (Num) -> Cart[Real, N])(0) || (x : Cart[Real, N]) + (op_pct : (Real, Cart[Real, N]) -> Cart[Real, N])(-real_of_num(1), (y : Cart[Real, N])) == (vec : (Num) -> Cart[Real, N])(0)"), fn(x16 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s17 = @tactics.mp_tac(x16)
    fn(x18 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s17(x18)
    }
  })
  let t14 = @term_syntax.parse_term("(y : Cart[Real, N])")
  let t15 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : Cart[Real, N])"), t14]))
  let t13 = @simp.asm_rewrite_tac(@list.List([@vectors.linear()]))
  let t23 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@vectors.linear_injective_isomorphism()), t13), t15), @tactics.disch_tac), t19), t21), t22), @tactics.all_tac])
  let t12 = @tactics.subgoal_then(@term_syntax.parse_term("∃ g : (Cart[Real, N]) -> Cart[Real, N], linear(g) && (∀ x : Cart[Real, N], g((m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])(basis(1), x)) == x) && (∀ x : Cart[Real, N], m(basis(1), g(x)) == x)"), @tactics.strip_assume_tac)
  let t11 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.not_odd())]))
  let t10 = @simp.rewrite_tac(@list.List([@cart.dimindex_ge_1()]))
  let t7 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("!((n : Num) == 1) → 1 <= n → 2 <= n")))
  let t9 = @tactics.first_assum(fn(x8 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x4 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s5 = @tactics.mp_tac(x4)
      fn(x6 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s5(x6)
      }
    })(t7(x8))
  })
  let t3 = @simp.asm_rewrite_tac(@list.List([]))
  let t2 = @class.asm_cases_tac(@term_syntax.parse_term("(dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) == 1"))
  let t1 = @tactics.repeat_tac(@tactics.strip_tac)
  let t76 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.eta_ax(), @vectors.bilinear(), @vectors.linear(), @theorems.forall_and_thm()])), t1), t2), t3), t9), t10), @tactics.disch_tac), t11), t12), t23), t32), t33), @tactics.conj_tac), t75)
  division_algebra_c.set(@tactics.prove(@term_syntax.parse_term("∀ m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N], (bilinear : ((Cart[Real, N], Cart[Real, N]) -> Cart[Real, N]) -> Bool)(m) && (∀ x : Cart[Real, N], ∀ y : Cart[Real, N], m(x, y) == (vec : (Num) -> Cart[Real, N])(0) → x == (vec : (Num) -> Cart[Real, N])(0) || y == (vec : (Num) -> Cart[Real, N])(0)) → (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) == 1 || EVEN((dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)))"), t76))
}

///|
let division_algebra_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DIVISION_ALGEBRA")

///|
/// `DIVISION_ALGEBRA`
pub fn division_algebra() -> @kernel.Thm {
  division_algebra_c.get()
}

///|
/// COMMUTATIVE_DIVISION_ALGEBRA_GEN
fn step_2() -> Unit raise {
  let t300 = @simp.asm_simp_tac(@list.List([@vectors.vector_mul_lid(), @vectors.subspace_mul(), @vectors.vector_arith(@term_syntax.parse_term("((x : Cart[Real, N]) == op_pct(-real_of_num(1), x)) == (x == vec(0))"))]))
  let t299 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t298 = @simp.asm_rewrite_tac(@list.List([@vectors.vector_mul_assoc()]))
  let t297 = @simp.rewrite_tac(@list.List([]))
  let t296 = @simp.expand_tac("f")
  let t295 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@vectors.bilinear(), @vectors.linear()])))
  let t294 = @simp.asm_rewrite_tac(@list.List([@sets.in_delete(), @vectors.vector_mul_eq_0()]))
  let t293 = @tactics.disch_then(fn(x290 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x290
    let t292 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Cart[Real, N])"), th))
    @tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("op_pct(-real_of_num(1), (x : Cart[Real, N]))"), th)), t292)
  })
  let t289 = @tactics.disch_then(fn(x288 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x285 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s286 = @tactics.mp_tac(x285)
      fn(x287 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s286(x287)
      }
    })(@bool.conjunct1(x288))
  })
  let t284 = @simp.rewrite_tac(@list.List([@topology.homeomorphism()]))
  let t283 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, N])"))
  let t282 = @simp.rewrite_tac(@list.List([@vectors.dim_eq_0(), @theorems.left_imp_exists_thm(), @sets.set_rule(@term_syntax.parse_term("!SUBSET((s : (_) -> Bool), {(a : _)}) == (∃ x : _, IN(x, s) && !(x == a))"))]))
  let t279 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("3 <= (n : Num) → !(n == 0)")))
  let t281 = @tactics.first_assum(fn(x280 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x276 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s277 = @tactics.mp_tac(x276)
      fn(x278 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s277(x278)
      }
    })(t279(x280))
  })
  let t301 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(g : (Cart[Real, N]) -> Cart[Real, N])"))(fn(x273 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s274 = @tactics.mp_tac(x273)
    fn(x275 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s274(x275)
    }
  })), t281), t282), t283), @tactics.strip_tac), t284), t289), t293), t294), t295), t296), t297), t298), t299), t300)
  let t270 = @meson.asm_meson_tac(@list.List([@sets.subset()]))
  let t268 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t269 = @list.List([@simp.expand_tac("f"), t268])
  let t267 = @simp.asm_rewrite_tac(@list.List([]))
  let t266 = @simp.rewrite_tac(@list.List([@sets.in_delete()]))
  let t265 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, N])"))
  let t263 = @simp.simp_tac(@list.List([@sets.subset(), @sets.forall_in_image()]))
  let t264 = @list.List([@meson.asm_meson_tac(@list.List([@topology.homeomorphism()])), t263])
  let t262 = @tactics.subgoal_then(@term_syntax.parse_term("(v : (Cart[Real, N]) -> Bool) == IMAGE((f : (Cart[Real, N]) -> Cart[Real, N]), (u : (Cart[Real, N]) -> Bool))"), fn(x259 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s260 = @tactics.subst1_tac(x259)
    fn(x261 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s260(x261)
    }
  })
  let t257 = @simp.rewrite_tac(@list.List([@sets.delete_subset()]))
  let t258 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), t257])
  let t254 = @drule.match_mp(@metric.open_in_imp_subset())
  let t256 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x255 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x251 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s252 = @tactics.assume_tac(x251)
      fn(x253 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s252(x253)
      }
    })(t254(x255))
  }))
  let t248 = @drule.match_mp(@simp.once_rewrite_rule(@list.List([@theorems.imp_conj()]))(@metric.open_in_subset_trans()))
  let t250 = @tactics.first_x_assum(fn(x249 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t248(x249))
  })
  let t247 = @simp.asm_rewrite_tac(@list.List([]))
  let t246 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t244 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(fn(x238 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s239 = @tactics.assume_tac(x238)
    fn(x240 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s239(x240)
    }
  }, fn(x241 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s242 = @tactics.mp_tac(x241)
    fn(x243 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s242(x243)
    }
  })))
  let t237 = @simp.rewrite_tac(@list.List([@theorems.right_exists_and_thm()]))
  let t236 = @tactics.x_gen_tac(@term_syntax.parse_term("(g : (Cart[Real, N]) -> Cart[Real, N])"))
  let t235 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t234 = @tactics.x_gen_tac(@term_syntax.parse_term("(v : (Cart[Real, N]) -> Bool)"))
  let t233 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t232 = @tactics.x_gen_tac(@term_syntax.parse_term("(u : (Cart[Real, N]) -> Bool)"))
  let t271 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.mono_exists()), t232), t233), t234), t235), t236), t237), t244), t246), t247), @tactics.conj_tac), t250), t256), t258), t262), t264), t265), @tactics.disch_tac), t266), t267), @tactics.conj_tac), t269), t270)
  let t229 = @meson.asm_meson_tac(@list.List([]))
  let t228 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("((x : Cart[Real, N]) + op_pct(-real_of_num(1), (y : Cart[Real, N])) == vec(0)) == (x == y)"))]))
  let t227 = @simp.asm_rewrite_tac(@list.List([]))
  let t226 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@vectors.linear()])))
  let t225 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t223 = @tactics.conv_tac(@vectors.vector_arith)
  let t224 = @list.List([@tactics.all_tac, @tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t223)])
  let t222 = @tactics.subgoal_then(@term_syntax.parse_term("(x : Cart[Real, N]) == vec(0) || (y : Cart[Real, N]) + op_pct(-real_of_num(1), (z : Cart[Real, N])) == vec(0)"), fn(x219 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s220 = @tactics.mp_tac(x219)
    fn(x221 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s220(x221)
    }
  })
  let t218 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(op_pct(real_of_num(2), (x : Cart[Real, N])) == op_pct(real_of_num(2), (y : Cart[Real, N]))) == (x == y)"))]))
  let t216 = @term_syntax.parse_term("(z : Cart[Real, N])")
  let t217 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(y : Cart[Real, N])"), t216]))
  let t215 = @simp.asm_simp_tac(@list.List([@vectors.linear_compose_cmul()]))
  let t214 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@vectors.bilinear()])))
  let t213 = @simp.asm_simp_tac(@list.List([@vectors.subspace_mul()]))
  let t212 = @simp.asm_rewrite_tac(@list.List([@arith.le_refl(), @sets.subset(), @sets.forall_in_image()]))
  let t230 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@vectors.linear_injective_imp_surjective_on()), t212), t213), t214), t215), t217), t218), @tactics.strip_tac), t222), t224), t225), t226), t227), t228), t229)
  let t211 = @meson.asm_meson_tac(@list.List([@vectors.subspace_sub()]))
  let t210 = @tactics.match_mp_tac(@vectors.vector_arith(@term_syntax.parse_term("(x : Cart[Real, N]) == (y : Cart[Real, N]) → x + y == op_pct(real_of_num(2), y)")))
  let t209 = @simp.rewrite_tac(@list.List([]))
  let t208 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, N])"))
  let t207 = @simp.rewrite_tac(@list.List([@real.real_lt_01()]))
  let t206 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1)"))
  let t205 = @simp.rewrite_tac(@list.List([@topology.eventually_within()]))
  let t204 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.imp_conj()]))(@topology.lim_transform_eventually()))
  let t202 = @simp.rewrite_tac(@list.List([@topology.netlimit_within()]))
  let t201 = @simp.asm_rewrite_tac(@list.List([]))
  let t200 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@vectors.bilinear()])))
  let t203 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.match_mp_tac(@vectors.linear_compose_cmul())), t200), t201), t202])
  let t199 = @tactics.match_mp_tac(@theorems.mono_and())
  let t198 = @simp.rewrite_tac(@list.List([@derivatives.has_derivative()]))
  let t197 = @simp.asm_rewrite_tac(@list.List([@derivatives.has_derivative_id()]))
  let t191 = @term_syntax.parse_term("(s : (Cart[Real, N]) -> Bool)")
  let t192 = @term_syntax.parse_term("(x : Cart[Real, N])")
  let t193 = @term_syntax.parse_term("(x : Cart[Real, N]) => x")
  let t194 = @term_syntax.parse_term("(x : Cart[Real, N]) => x")
  let t195 = @term_syntax.parse_term("(x : Cart[Real, N]) => x")
  let t196 = @term_syntax.parse_term("(x : Cart[Real, N]) => x")
  let t231 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])"), t196, t195, t194, t193, t192, t191]), @derivatives.has_derivative_bilinear_within())), t197), t198), t199), @tactics.conj_tac), t203), t204), t205), t206), t207), t208), @tactics.strip_tac), @tactics.ap_term_tac), t209), @tactics.ap_term_tac), @tactics.ap_term_tac), t210), t211), t230])
  let t190 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, N])"))
  let t189 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), @tactics.all_tac])
  let t188 = @simp.rewrite_tac(@list.List([@sets.subset(), @sets.forall_in_image()]))
  let t272 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("f"), t188), @tactics.conj_tac), t189), t190), @tactics.strip_tac), @tactics.conj_tac), t231), t271])
  let t187 = @simp.asm_simp_tac(@list.List([@topology.open_in_delete(), @sets.in_delete(), @topology.open_in_refl()]))
  let t182 = @term_syntax.parse_term("(a : Cart[Real, N])")
  let t183 = @term_syntax.parse_term("(s : (Cart[Real, N]) -> Bool)")
  let t184 = @term_syntax.parse_term("DELETE((s : (Cart[Real, N]) -> Bool), vec(0))")
  let t185 = @term_syntax.parse_term("(x : Cart[Real, N]) => (h : Cart[Real, N]) => op_pct(real_of_num(2), (m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])(h, x))")
  let t186 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Cart[Real, N]) -> Cart[Real, N])"), t185, t184, t183, t182]), @derivatives.inverse_function_theorem_subspace()))
  let t181 = @simp.rewrite_tac(@list.List([@sets.in_delete()]))
  let t302 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(a : Cart[Real, N])")), t181), @tactics.strip_tac), t186), t187), @tactics.ants_tac), t272)
  let t178 = @simp.asm_simp_tac(@list.List([@vectors.vector_mul_assoc(), @vectors.norm_eq_0(), @vectors.vector_mul_lid(), @calc_rat.real_field(@term_syntax.parse_term("!((x : Real) == real_of_num(0)) → pow(x, 2) * (inv(x) * inv(x)) == real_of_num(1)"))]))
  let t177 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@vectors.bilinear(), @vectors.linear()])))
  let t176 = @simp.expand_tac("f")
  let t173 = @drule.match_mp(@sets.set_rule(@term_syntax.parse_term("IN((x : _), (k : (_) -> Bool)) → (y : _) == x → IN(y, k)")))
  let t175 = @tactics.first_x_assum(fn(x174 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t173(x174))
  })
  let t172 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t170 = @equal.gsym(@vectors.norm_mul())
  let t171 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_abs_pow()), t170]))
  let t169 = @simp.once_rewrite_tac(@list.List([@realax.real_mul_sym()]))
  let t168 = @simp.gen_rewrite_tac(fn(x167 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x163 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x157 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s158 = @equal.land_conv(x157)
        fn(x159 : @kernel.Term) -> @kernel.Thm raise {
          s158(x159)
        }
      })((fn(x160 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s161 = @equal.rand_conv(x160)
        fn(x162 : @kernel.Term) -> @kernel.Thm raise {
          s161(x162)
        }
      })(x163))
    })((fn(x164 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s165 = @equal.land_conv(x164)
      fn(x166 : @kernel.Term) -> @kernel.Thm raise {
        s165(x166)
      }
    })(x167))
  }, @list.List([@equal.gsym(@vectors.real_abs_norm())]))
  let t179 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@real.real_le_rdiv_eq(), @vectors.norm_pos_lt(), @real.real_pow_lt()])), t168), t169), t171), t172), t175), t176), t177), t178)
  let t156 = @simp.asm_simp_tac(@list.List([@realax.real_mul_linv(), @vectors.norm_eq_0()]))
  let t155 = @simp.rewrite_tac(@list.List([@vectors.norm_mul(), @real.real_abs_inv(), @vectors.real_abs_norm()]))
  let t180 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(@tactics.match_mp_tac), t155), t156), t179])
  let t153 = @term_syntax.parse_term("norm((f : (Cart[Real, N]) -> Cart[Real, N])(op_pct(inv(norm((x : Cart[Real, N]))), x)))")
  let t154 = @tactics.trans_tac(@realax.real_le_trans())(t153)
  let t152 = @simp.asm_simp_tac(@list.List([@equal.gsym(@real.real_le_rdiv_eq()), @vectors.norm_pos_lt(), @real.real_pow_lt()]))
  let t151 = @simp.once_rewrite_tac(@list.List([@realax.real_mul_sym()]))
  let t150 = @simp.asm_simp_tac(@list.List([@real.real_le_rdiv_eq()]))
  let t149 = @tactics.match_mp_tac(@real.real_le_rsqrt())
  let t148 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), @tactics.all_tac])
  let t147 = @tactics.subgoal_then(@term_syntax.parse_term("!((f : (Cart[Real, N]) -> Cart[Real, N])((x : Cart[Real, N])) == vec(0)) && !(x == vec(0))"), @tactics.strip_assume_tac)
  let t146 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, N])"))
  let t145 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm(), @sets.in_univ()]))
  let t144 = @tactics.exists_tac(@term_syntax.parse_term("sqrt((B : Real) / norm((f : (Cart[Real, N]) -> Cart[Real, N])((a : Cart[Real, N]))))"))
  let t143 = @simp.rewrite_tac(@list.List([@topology.bounded()]))
  let t142 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(B : Real)"))(@tactics.strip_assume_tac))
  let t139 = @simp.gen_rewrite_rule(fn(x138 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x138
  }, @list.List([@topology.bounded_pos()]))
  let t141 = @tactics.first_x_assum(fn(x140 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x135 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s136 = @tactics.mp_tac(x135)
      fn(x137 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s136(x137)
      }
    })(t139(x140))
  })
  let t134 = @list.List([@meson.asm_meson_tac(@list.List([@vectors.norm_pos_lt(), @vectors.norm_eq_0()])), @tactics.all_tac])
  let t133 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < norm((f : (Cart[Real, N]) -> Cart[Real, N])((a : Cart[Real, N])))"), fn(x130 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s131 = @tactics.assume_tac(x130)
    fn(x132 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s131(x132)
    }
  })
  let t129 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t128 = @simp.asm_rewrite_tac(@list.List([@vectors.norm_0()]))
  let t127 = @class.asm_cases_tac(@term_syntax.parse_term("(a : Cart[Real, N]) == vec(0)"))
  let t125 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(a : Cart[Real, N])"))(fn(x122 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s123 = @tactics.mp_tac(x122)
    fn(x124 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s123(x124)
    }
  }))
  let t126 = @list.List([@meson.asm_meson_tac(@list.List([@topology.continuous_on_subset(), @sets.subset_univ(), @topology.compact_imp_closed(), @topology.compact_continuous_image(), @topology.compact_sphere()])), t125])
  let t121 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t120 = @simp.rewrite_tac(@list.List([@topology.in_sphere_0(), @topology.sphere_eq_empty(), @vectors.dist_0()]))
  let t119 = @simp.rewrite_tac(@list.List([@sets.exists_in_image(), @sets.forall_in_image(), @sets.image_eq_empty()]))
  let t117 = @term_syntax.parse_term("(vec : (Num) -> Cart[Real, N])(0)")
  let t118 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("IMAGE((f : (Cart[Real, N]) -> Cart[Real, N]), sphere((vec(0), real_of_num(1))))"), t117]), @topology.distance_attains_inf()))
  let t116 = @simp.asm_simp_tac(@list.List([@topology.continuous_closed_preimage(), @topology.closed_univ()]))
  let t112 = @simp.gen_rewrite_rule(fn(x111 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x111
  }, @list.List([@topology.compact_eq_bounded_closed()]))
  let t114 = @tactics.first_x_assum(fn(x113 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.strip_assume_tac(t112(x113))
  })
  let t110 = @simp.rewrite_tac(@list.List([@topology.continuous_on_id()]))
  let t106 = @simp.rewrite_rule(@list.List([@theorems.conj_assoc()]))(@topology.bilinear_continuous_on_compose())
  let t107 = @drule.match_mp(@simp.once_rewrite_rule(@list.List([@theorems.imp_conj_alt()]))(t106))
  let t109 = @tactics.first_assum(fn(x108 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t107(x108))
  })
  let t105 = @simp.rewrite_tac(@list.List([]))
  let t115 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("f"), t105), t109), t110), t114])
  let t104 = @tactics.subgoal_then(@term_syntax.parse_term("continuous_on((f : (Cart[Real, N]) -> Cart[Real, N]), UNIV)"), fn(x101 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s102 = @tactics.assume_tac(x101)
    fn(x103 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s102(x103)
    }
  })
  let t100 = @simp.asm_simp_tac(@list.List([@topology.closed_subspace(), @topology.compact_eq_bounded_closed()]))
  let t99 = @tactics.match_mp_tac(@topology.closed_inter_compact())
  let t98 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), @tactics.all_tac])
  let t97 = @tactics.subgoal_then(@term_syntax.parse_term("{(x : Cart[Real, N]) | IN(x, DELETE((s : (Cart[Real, N]) -> Bool), vec(0))) && IN((f : (Cart[Real, N]) -> Cart[Real, N])(x), (k : (Cart[Real, N]) -> Bool))} == INTER(s, {(x : Cart[Real, N]) | IN(x, UNIV) && IN(f(x), k)})"), fn(x94 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s95 = @tactics.subst1_tac(x94)
    fn(x96 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s95(x96)
    }
  })
  let t303 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(k : (Cart[Real, N]) -> Bool)")), @tactics.strip_tac), t97), t98), t99), t100), t104), t115), t116), t118), t119), t120), t121), @tactics.ants_tac), t126), t127), t128), t129), @tactics.strip_tac), t133), t134), t141), t142), t143), t144), t145), t146), @tactics.strip_tac), t147), t148), t149), t150), t151), t152), t154), @tactics.conj_tac), t180), t302, t301])
  let t93 = @tactics.repeat_tac(@tactics.conj_tac)
  let t91 = @meson.asm_meson_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("((x : Cart[Real, N]) + (y : Cart[Real, N]) == x) == (y == vec(0))"))]))
  let t90 = @simp.rewrite_tac(@list.List([]))
  let t92 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.expand_tac("f")), t90), t91), @tactics.all_tac])
  let t89 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Cart[Real, N], ((f : (Cart[Real, N]) -> Cart[Real, N])(x) == vec(0)) == (x == vec(0))"), fn(x86 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s87 = @tactics.assume_tac(x86)
    fn(x88 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s87(x88)
    }
  })
  let t85 = @simp.asm_simp_tac(@list.List([@moretop.simply_connected_punctured_convex(), @int.int_of_num_le(), @convex.subspace_imp_convex(), @convex.aff_dim_dim_subspace(), @paths.simply_connected_imp_path_connected(), @class.not_imp()]))
  let t82 = @term_syntax.parse_term("DELETE((s : (Cart[Real, N]) -> Bool), vec(0))")
  let t83 = @term_syntax.parse_term("DELETE((s : (Cart[Real, N]) -> Bool), vec(0))")
  let t84 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Cart[Real, N]) -> Cart[Real, N])"), t83, t82]), @paths.proper_local_homeomorphism_global()))
  let t81 = @simp.abbrev_tac(@term_syntax.parse_term("(f : (Cart[Real, N]) -> Cart[Real, N]) == ((x : Cart[Real, N]) => (m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])(x, x))"))
  let t79 = @simp.asm_rewrite_tac(@list.List([]))
  let t80 = @list.List([@tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@vectors.bilinear(), @vectors.linear()]))), t79), @tactics.all_tac])
  let t78 = @tactics.subgoal_then(@term_syntax.parse_term("(∀ x : Cart[Real, N], ∀ y : Cart[Real, N], ∀ c : Real, (m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])(x, op_pct(c, y)) == op_pct(c, m(x, y))) && (∀ x : Cart[Real, N], ∀ y : Cart[Real, N], ∀ z : Cart[Real, N], m(x, y + z) == m(x, y) + m(x, z))"), @tactics.strip_assume_tac)
  let t77 = @tactics.repeat_tac(@tactics.strip_tac)
  let t304 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((n : Num) <= 2) == !(3 <= n)"))])), t77), t78), t80), t81), t84), t85), t89), t92), t93), t303)
  commutative_division_algebra_gen_c.set(@tactics.prove(@term_syntax.parse_term("∀ m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N], ∀ s : (Cart[Real, N]) -> Bool, bilinear(m) && subspace(s) && (∀ x : Cart[Real, N], ∀ y : Cart[Real, N], m(x, y) == vec(0) → x == vec(0) || y == vec(0)) && (∀ x : Cart[Real, N], ∀ y : Cart[Real, N], IN(x, s) && IN(y, s) → IN(m(x, y), s) && m(x, y) == m(y, x)) → dim(s) <= 2"), t304))
}

///|
let commutative_division_algebra_gen_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COMMUTATIVE_DIVISION_ALGEBRA_GEN")

///|
/// `COMMUTATIVE_DIVISION_ALGEBRA_GEN`
pub fn commutative_division_algebra_gen() -> @kernel.Thm {
  commutative_division_algebra_gen_c.get()
}

///|
/// COMMUTATIVE_DIVISION_ALGEBRA
fn step_3() -> Unit raise {
  let t311 = @simp.asm_rewrite_tac(@list.List([@vectors.subspace_univ(), @sets.in_univ()]))
  let t310 = @tactics.exists_tac(@term_syntax.parse_term("(m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])"))
  let t309 = @tactics.match_mp_tac(commutative_division_algebra_gen())
  let t308 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.dim_univ())]))
  let t307 = @simp.rewrite_tac(@list.List([@cart.dimindex_ge_1()]))
  let t306 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("1 <= (n : Num) && n <= 2 → n == 1 || n == 2")))
  let t305 = @simp.rewrite_tac(@list.List([@sets.in_insert(), @sets.not_in_empty()]))
  let t312 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t305), t306), t307), t308), t309), t310), t311)
  commutative_division_algebra_c.set(@tactics.prove(@term_syntax.parse_term("∀ m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N], (bilinear : ((Cart[Real, N], Cart[Real, N]) -> Cart[Real, N]) -> Bool)(m) && (∀ x : Cart[Real, N], ∀ y : Cart[Real, N], m(x, y) == m(y, x)) && (∀ x : Cart[Real, N], ∀ y : Cart[Real, N], m(x, y) == (vec : (Num) -> Cart[Real, N])(0) → x == (vec : (Num) -> Cart[Real, N])(0) || y == (vec : (Num) -> Cart[Real, N])(0)) → (IN : (Num, (Num) -> Bool) -> Bool)((dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)), {1, 2})"), t312))
}

///|
let commutative_division_algebra_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COMMUTATIVE_DIVISION_ALGEBRA")

///|
/// `COMMUTATIVE_DIVISION_ALGEBRA`
pub fn commutative_division_algebra() -> @kernel.Thm {
  commutative_division_algebra_c.get()
}

///|
/// ALTERNATIVE_DIVISION_ALGEBRA_HAS_IDENTITY
fn step_4() -> Unit raise {
  let t357 = @meson.asm_meson_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(x : Cart[Real, N]) + op_pct(-real_of_num(1), x) == vec(0)"))]))
  let t356 = @simp.once_rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(x : Cart[Real, N]) - (y : Cart[Real, N]) == x + op_pct(-real_of_num(1), y)"))]))
  let t355 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t354 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Cart[Real, N], ((e : Cart[Real, N]) == vec(0) || (m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])(e, x) - x == vec(0)) && (m(x, e) - x == vec(0) || e == vec(0))"), fn(x352 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x352
    @meson.asm_meson_tac(@list.List([@vectors.vector_sub_eq(), th_1]))
  })
  let t350 = @tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @tactics.disch_tac)
  let t351 = @list.List([@meson.asm_meson_tac(@list.List([])), t350])
  let t349 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("((x : Cart[Real, N]) + op_pct(-real_of_num(1), (y : Cart[Real, N])) == vec(0)) == (x == y)"))]))
  let t347 = @simp.asm_rewrite_tac(@list.List([]))
  let t348 = @list.List([@tactics.then_tac(@tactics.first_x_assum(@tactics.match_mp_tac), t347), @tactics.all_tac])
  let t346 = @tactics.subgoal_then(@term_syntax.parse_term("(basis : (Num) -> Cart[Real, N])(1) == (vec : (Num) -> Cart[Real, N])(0) || (m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((e : Cart[Real, N]), e) + (op_pct : (Real, Cart[Real, N]) -> Cart[Real, N])(-real_of_num(1), e) == (vec : (Num) -> Cart[Real, N])(0)"), fn(x343 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s344 = @tactics.mp_tac(x343)
    fn(x345 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s344(x345)
    }
  })
  let t342 = @list.List([@meson.asm_meson_tac(@list.List([@vectors.vector_mul_lzero()])), @tactics.disch_tac])
  let t341 = @class.asm_cases_tac(@term_syntax.parse_term("(e : Cart[Real, N]) == vec(0)"))
  let t340 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Cart[Real, N])"))
  let t339 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t336 = @meson.asm_meson_tac(@list.List([]))
  let t337 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t336])
  let t335 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Cart[Real, N], ∀ y : Cart[Real, N], (m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])(basis(1), x) + op_pct(-real_of_num(1), m(basis(1), y)) == m(basis(1), x + op_pct(-real_of_num(1), y))"), fn(x333 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x333
    @simp.rewrite_tac(@list.List([th]))
  })
  let t332 = @simp.once_rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("((x : Cart[Real, N]) == (y : Cart[Real, N])) == (x + op_pct(-real_of_num(1), y) == vec(0))"))]))
  let t330 = @meson.meson_tac(@list.List([]))
  let t331 = @list.List([@simp.asm_rewrite_tac(@list.List([@vectors.linear()])), t330])
  let t338 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])(basis(1))"), @vectors.linear_injective_imp_surjective())), @tactics.ants_tac), t331), t332), t335), t337), @tactics.all_tac])
  let t329 = @tactics.subgoal_then(@term_syntax.parse_term("∃ e : Cart[Real, N], (m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])(basis(1), e) == basis(1)"), fn(x326 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s327 = @tactics.mp_tac(x326)
    fn(x328 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s327(x328)
    }
  })
  let t325 = @list.List([@simp.asm_simp_tac(@list.List([@vectors.basis_nonzero(), @cart.dimindex_ge_1(), @arith.le_refl()])), @tactics.all_tac])
  let t324 = @tactics.subgoal_then(@term_syntax.parse_term("!((basis : (Num) -> Cart[Real, N])(1) == (vec : (Num) -> Cart[Real, N])(0))"), fn(x321 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s322 = @tactics.assume_tac(x321)
    fn(x323 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s322(x323)
    }
  })
  let t320 = @simp.rewrite_tac(@list.List([@vectors.linear(), @theorems.forall_and_thm()]))
  let t317 = @simp.gen_rewrite_rule(fn(x316 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x316
  }, @list.List([@vectors.bilinear()]))
  let t319 = @tactics.first_x_assum(fn(x318 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x313 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s314 = @tactics.mp_tac(x313)
      fn(x315 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s314(x315)
      }
    })(t317(x318))
  })
  let t358 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t319), t320), @tactics.strip_tac), t324), t325), t329), t338), t339), t340), t341), t342), t346), t348), t349), t351), t354), @tactics.gen_tac), @tactics.conj_tac), t355), t356), t357)
  alternative_division_algebra_has_identity_c.set(@tactics.prove(@term_syntax.parse_term("∀ m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N], bilinear(m) && (∀ x : Cart[Real, N], ∀ y : Cart[Real, N], m(m(x, x), y) == m(x, m(x, y))) && (∀ x : Cart[Real, N], ∀ y : Cart[Real, N], m(m(x, y), y) == m(x, m(y, y))) && (∀ x : Cart[Real, N], ∀ y : Cart[Real, N], m(x, y) == vec(0) → x == vec(0) || y == vec(0)) → (∃ e : Cart[Real, N], (∀ x : Cart[Real, N], m(e, x) == x) && (∀ x : Cart[Real, N], m(x, e) == x))"), t358))
}

///|
let alternative_division_algebra_has_identity_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ALTERNATIVE_DIVISION_ALGEBRA_HAS_IDENTITY")

///|
/// `ALTERNATIVE_DIVISION_ALGEBRA_HAS_IDENTITY`
pub fn alternative_division_algebra_has_identity() -> @kernel.Thm {
  alternative_division_algebra_has_identity_c.get()
}

///|
/// ASSOCIATIVE_DIVISION_ALGEBRA_HAS_IDENTITY
fn step_5() -> Unit raise {
  let t360 = @simp.asm_rewrite_tac(@list.List([]))
  let t359 = @tactics.match_mp_tac(alternative_division_algebra_has_identity())
  let t361 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t359), t360)
  associative_division_algebra_has_identity_c.set(@tactics.prove(@term_syntax.parse_term("∀ m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N], bilinear(m) && (∀ x : Cart[Real, N], ∀ y : Cart[Real, N], ∀ z : Cart[Real, N], m(m(x, y), z) == m(x, m(y, z))) && (∀ x : Cart[Real, N], ∀ y : Cart[Real, N], m(x, y) == vec(0) → x == vec(0) || y == vec(0)) → (∃ e : Cart[Real, N], (∀ x : Cart[Real, N], m(e, x) == x) && (∀ x : Cart[Real, N], m(x, e) == x))"), t361))
}

///|
let associative_division_algebra_has_identity_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ASSOCIATIVE_DIVISION_ALGEBRA_HAS_IDENTITY")

///|
/// `ASSOCIATIVE_DIVISION_ALGEBRA_HAS_IDENTITY`
pub fn associative_division_algebra_has_identity() -> @kernel.Thm {
  associative_division_algebra_has_identity_c.get()
}

///|
/// ALTERNATIVE_DIVISION_ALGEBRA_IS_QUADRATIC
fn step_6() -> Unit raise {
  let t597 = @meson.asm_meson_tac(@list.List([]))
  let t596 = @simp.rewrite_tac(@list.List([@sets.insert_subset(), @sets.empty_subset()]))
  let t598 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@vectors.dim_subset()), t596), t597)
  let t595 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t599 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@vectors.dim_insert(), @vectors.span_empty(), @sets.in_sing(), @vectors.dim_empty()])), t595), t598])
  let t594 = @tactics.exists_tac(@term_syntax.parse_term("dim({(m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((i : Cart[Real, N]), i), i, (e : Cart[Real, N])})"))
  let t593 = @tactics.match_mp_tac(@arith.lte_trans())
  let t592 = @simp.rewrite_tac(@list.List([@arith.not_le()]))
  let t591 = @simp.gen_rewrite_tac(fn(x590 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x590
  }, @list.List([@equal.gsym(@class.contrapos_thm())]))
  let t587 = @meson.asm_meson_tac(@list.List([@vectors.vector_mul_lzero()]))
  let t588 = @list.List([@simp.simp_tac(@list.List([@vectors.basis_nonzero(), @arith.le_refl(), @cart.dimindex_ge_1()])), t587])
  let t589 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("!((basis : (Num) -> Cart[Real, N])(1) == (vec : (Num) -> Cart[Real, N])(0))"), fn(x584 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s585 = @tactics.assume_tac(x584)
    fn(x586 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s585(x586)
    }
  }), t588), @tactics.all_tac])
  let t600 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("!((e : Cart[Real, N]) == vec(0))"), fn(x581 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s582 = @tactics.assume_tac(x581)
    fn(x583 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s582(x583)
    }
  }), t589), t591), @tactics.disch_tac), t592), t593), t594), @tactics.conj_tac), t599)
  let t580 = @meson.asm_meson_tac(@list.List([]))
  let t578 = @tactics.disch_then(fn(x575 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s576 = @tactics.subst1_tac(x575)
    fn(x577 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s576(x577)
    }
  })
  let t579 = @tactics.repeat_tac(@tactics.thenl(@tactics.ants_tac, @list.List([@meson.asm_meson_tac(@list.List([])), t578])))
  let t574 = @tactics.disch_then(fn(x569 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_5 = x569
    let t572 = @term_syntax.parse_term("(y : Cart[Real, N])")
    let t573 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Cart[Real, N])"), t572]), th_5))
    let t571 = @term_syntax.parse_term("(x : Cart[Real, N])")
    @tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(y : Cart[Real, N])"), t571]), th_5)), t573)
  })
  let t568 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t567 = @tactics.subgoal_then(@term_syntax.parse_term("∀ w : Cart[Real, N], ∀ z : Cart[Real, N], IN(w, (C : (Cart[Real, N]) -> Bool)) && IN(z, C) → (m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])(m((i : Cart[Real, N]), w), m(i, z)) == m(i, m(m(w, z), i))"), fn(x564 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s565 = @tactics.mp_tac(x564)
    fn(x566 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s565(x566)
    }
  })
  let t563 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t562 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, N])"))
  let t559 = @simp.simp_tac(@list.List([]))
  let t560 = @list.List([@meson.asm_meson_tac(@list.List([])), t559])
  let t558 = @tactics.subgoal_then(@term_syntax.parse_term("(m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((i : Cart[Real, N]), (x : Cart[Real, N])) == m(x, i) && m(i, (y : Cart[Real, N])) == m(y, i)"), fn(x555 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s556 = @tactics.mp_tac(x555)
    fn(x557 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s556(x557)
    }
  })
  let t554 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((p : Bool) → (q : Bool) == (r : Bool)) → (p → q) → p → r")))
  let t553 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, N])"))
  let t561 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.mono_forall()), t553), t554), @tactics.strip_tac), t558), t560), @tactics.all_tac])
  let t552 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t551 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((r : Bool) && (s : Bool)) && ((p : Bool) → (q : Bool)) && p → p && q && r && s")))
  let t550 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t549 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t548 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((p : Bool) → (q : Bool)) == (p → p && q)"))]))
  let t546 = @meson.asm_meson_tac(@list.List([]))
  let t547 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@theorems.mono_forall()), t546), @tactics.all_tac])
  let t545 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((p : Bool) → (q : Bool)) && p → p && q")))
  let t544 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t543 = @tactics.subgoal_then(@term_syntax.parse_term("IN((x : Cart[Real, N]), (C : (Cart[Real, N]) -> Bool))"), fn(x540 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s541 = @tactics.assume_tac(x540)
    fn(x542 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s541(x542)
    }
  })
  let t539 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((p : Bool) → (q : Bool)) && (p → (r : Bool))) == (p → q && r)"))]))
  let t538 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, N])"))
  let t536 = @meson.asm_meson_tac(@list.List([]))
  let t537 = @list.List([@simp.rewrite_tac(@list.List([@theorems.and_forall_thm()])), t536])
  let t535 = @simp.once_rewrite_tac(@list.List([@theorems.conj_assoc()]))
  let t534 = @simp.asm_rewrite_tac(@list.List([]))
  let t533 = @tactics.first_assum(@tactics.match_mp_tac)
  let t532 = @simp.rewrite_tac(@list.List([@theorems.imp_conj(), @theorems.right_forall_imp_thm()]))
  let t530 = @meson.asm_meson_tac(@list.List([]))
  let t529 = @simp.simp_tac(@list.List([]))
  let t528 = @simp.asm_rewrite_tac(@list.List([]))
  let t531 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(@tactics.match_mp_tac), t528), t529), t530), @tactics.all_tac])
  let t527 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Cart[Real, N], IN(x, (C : (Cart[Real, N]) -> Bool)) → (m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((i : Cart[Real, N]), x) == m(x, i)"), fn(x524 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s525 = @tactics.assume_tac(x524)
    fn(x526 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s525(x526)
    }
  })
  let t601 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@meson.asm_meson_tac(@list.List([@vectors.vector_mul_lzero()])), @tactics.all_tac])), t527), t531), t532), t533), t534), t535), @tactics.conj_tac), t537), t538), t539), @tactics.disch_tac), t543), t544), t545), @tactics.conj_tac), t547), t548), t549), @tactics.conj_tac), t550), t551), @tactics.conj_tac), t552), @tactics.conj_tac), t561), t562), @tactics.strip_tac), @tactics.conj_tac), t563), t567), t568), t574), t579), t580), t600])
  let t523 = @simp.asm_rewrite_tac(@list.List([@vectors.subspace()]))
  let t521 = @term_syntax.parse_term("(C : (Cart[Real, N]) -> Bool)")
  let t522 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])"), t521]), commutative_division_algebra_gen()))
  let t520 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t519 = @tactics.subgoal_then(@term_syntax.parse_term("IN((i : Cart[Real, N]), (C : (Cart[Real, N]) -> Bool))"), fn(x516 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s517 = @tactics.assume_tac(x516)
    fn(x518 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s517(x518)
    }
  })
  let t515 = @simp.rewrite_tac(@list.List([@equal.gsym(@theorems.conj_assoc())]))
  let t514 = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.strip_assume_tac, fn(x513 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x510 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s511 = @tactics.mp_tac(x510)
      fn(x512 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s511(x512)
      }
    })(@bool.conjunct1(x513))
  }))
  let t509 = @tactics.disch_then(fn(x507 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_4 = x507
    @simp.rewrite_tac(@list.List([th_4]))
  })
  let t506 = @tactics.mp_tac(@sets.set_rule(@term_syntax.parse_term("∀ x : Cart[Real, N], (C : (Cart[Real, N]) -> Bool)(x) == IN(x, C)")))
  let t505 = @simp.rewrite_tac(@list.List([@sets.forall_in_insert(), @sets.not_in_empty()]))
  let t502 = @term_syntax.parse_term("(∀ x : Cart[Real, N], IN(x, {(e : Cart[Real, N])}) → (C : (Cart[Real, N]) -> Bool)(x)) && (∀ x : Cart[Real, N], C(x) → C((m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((i : Cart[Real, N]), x))) && (∀ x : Cart[Real, N], C(x) → C(m(x, i))) && (∀ c : Real, ∀ x : Cart[Real, N], C(x) → C(op_pct(c, x))) && (∀ x : Cart[Real, N], ∀ y : Cart[Real, N], C(x) && C(y) → C(x + y))")
  let t503 = @tactics.x_choose_then(@term_syntax.parse_term("(C : (Cart[Real, N]) -> Bool)"))(fn(x499 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s500 = @tactics.mp_tac(x499)
    fn(x501 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s500(x501)
    }
  })
  let t504 = t503(@ind_defs.prove_inductive_relations_exist(t502))
  let t497 = @simp.once_rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(e : _), (i : _)} == {i, e}"))]))
  let t496 = @simp.simp_tac(@list.List([@vectors.span_mul(), @vectors.span_superset(), @sets.in_insert()]))
  let t495 = @simp.asm_rewrite_tac(@list.List([]))
  let t494 = @simp.simp_tac(@list.List([@sets.in_elim_thm(), @theorems.left_imp_exists_thm()]))
  let t492 = @simp.gen_rewrite_rule(fn(x489 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s490 = @equal.rand_conv(x489)
    fn(x491 : @kernel.Term) -> @kernel.Thm raise {
      s490(x491)
    }
  }, @list.List([@vectors.span_sing()]))
  let t498 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x493 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x486 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s487 = @tactics.mp_tac(x486)
      fn(x488 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s487(x488)
      }
    })(t492(x493))
  }), t494), t495), t496), t497])
  let t485 = @class.asm_cases_tac(@term_syntax.parse_term("IN((i : Cart[Real, N]), span({(e : Cart[Real, N])}))"))
  let t484 = @tactics.x_gen_tac(@term_syntax.parse_term("(i : Cart[Real, N])"))
  let t480 = @tactics.conv_tac(@vectors.vector_arith)
  let t479 = @simp.asm_rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(x : Cart[Real, N]) - (y : Cart[Real, N]) == x + op_pct(-real_of_num(1), y)"))]))
  let t478 = @simp.rewrite_tac(@list.List([]))
  let t477 = @simp.expand_tac("A")
  let t476 = @tactics.use_then("C", fn(x463 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_3 = x463
    @simp.gen_rewrite_tac(fn(x475 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x471 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        (fn(x465 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          let s466 = @equal.land_conv(x465)
          fn(x467 : @kernel.Term) -> @kernel.Thm raise {
            s466(x467)
          }
        })((fn(x468 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          let s469 = @equal.rand_conv(x468)
          fn(x470 : @kernel.Term) -> @kernel.Thm raise {
            s469(x470)
          }
        })(x471))
      })((fn(x472 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s473 = @equal.land_conv(x472)
        fn(x474 : @kernel.Term) -> @kernel.Thm raise {
          s473(x474)
        }
      })(x475))
    }, @list.List([@equal.gsym(th_3)]))
  })
  let t481 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.mono_forall()), @tactics.gen_tac)), t476), t477), t478), t479), t480)
  let t460 = @meson.asm_meson_tac(@list.List([]))
  let t461 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("((x : Cart[Real, N]) + ((y : Cart[Real, N]) - (z : Cart[Real, N])) == y) == (z == x)"))])), t460)
  let t459 = @tactics.conv_tac(@vectors.vector_arith)
  let t458 = @simp.asm_rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(x : Cart[Real, N]) - (y : Cart[Real, N]) == x + op_pct(-real_of_num(1), y)"))]))
  let t457 = @simp.rewrite_tac(@list.List([]))
  let t462 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("A"), t457), t458), t459), t461])
  let t455 = @term_syntax.parse_term("(A : ((Cart[Real, N], Cart[Real, N], Cart[Real, N])) -> Cart[Real, N])(((y : Cart[Real, N]), (m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((z : Cart[Real, N]), z), (x : Cart[Real, N]))) + (m(A((x, y, z)), z) - A((x, y, m(z, z))))")
  let t456 = @tactics.trans_tac(@theorems.eq_trans())(t455)
  let t454 = @tactics.use_then("C", fn(x445 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_2 = x445
    @simp.gen_rewrite_tac(fn(x453 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x447 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s448 = @equal.land_conv(x447)
        fn(x449 : @kernel.Term) -> @kernel.Thm raise {
          s448(x449)
        }
      })((fn(x450 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s451 = @equal.rand_conv(x450)
        fn(x452 : @kernel.Term) -> @kernel.Thm raise {
          s451(x452)
        }
      })(x453))
    }, @list.List([@equal.gsym(th_2)]))
  })
  let t443 = @tactics.conv_tac(@vectors.vector_arith)
  let t442 = @simp.asm_rewrite_tac(@list.List([]))
  let t441 = @simp.rewrite_tac(@list.List([]))
  let t444 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("A"), t441), t442), t443), @tactics.all_tac])
  let t439 = @term_syntax.parse_term("(A : ((Cart[Real, N], Cart[Real, N], Cart[Real, N])) -> Cart[Real, N])(((y : Cart[Real, N]), (m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((z : Cart[Real, N]), z), (x : Cart[Real, N]))) - A((m(y, z), z, x))")
  let t440 = @tactics.trans_tac(@theorems.eq_trans())(t439)
  let t438 = @tactics.first_assum(fn(x433 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x433
    @simp.gen_rewrite_tac(fn(x435 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s436 = @equal.land_conv(x435)
      fn(x437 : @kernel.Term) -> @kernel.Thm raise {
        s436(x437)
      }
    }, @list.List([th_1]))
  })
  let t482 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t438), t440), @tactics.conj_tac), t444), t454), t456), @tactics.conj_tac), t462), t481])
  let t432 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Cart[Real, N], ∀ y : Cart[Real, N], ∀ z : Cart[Real, N], (A : ((Cart[Real, N], Cart[Real, N], Cart[Real, N])) -> Cart[Real, N])(((m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])(z, x), y, z)) == m(A((x, y, z)), z)"), fn(x429 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s430 = @tactics.mp_tac(x429)
    fn(x431 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s430(x431)
    }
  })
  let t425 = @tactics.conv_tac(@vectors.vector_arith)
  let t424 = @simp.asm_rewrite_tac(@list.List([]))
  let t426 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("((x : Cart[Real, N]) == -(y : Cart[Real, N])) == (x + y == vec(0))"))])), t424), t425)
  let t423 = @meson.asm_meson_tac(@list.List([]))
  let t422 = @simp.rewrite_tac(@list.List([@vectors.vector_sub_eq()]))
  let t427 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("A"), t422), t423), t426])
  let t421 = @tactics.subgoal_then(@term_syntax.parse_term("(A : ((Cart[Real, N], Cart[Real, N], Cart[Real, N])) -> Cart[Real, N])(((x : Cart[Real, N]) + (z : Cart[Real, N]), (y : Cart[Real, N]), x + z)) == vec(0)"), fn(x418 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s419 = @tactics.mp_tac(x418)
    fn(x420 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s419(x420)
    }
  })
  let t417 = @list.List([@tactics.all_tac, @simp.asm_rewrite_tac(@list.List([]))])
  let t415 = @term_syntax.parse_term("-(A : ((Cart[Real, N], Cart[Real, N], Cart[Real, N])) -> Cart[Real, N])(((z : Cart[Real, N]), (y : Cart[Real, N]), (x : Cart[Real, N])))")
  let t416 = @tactics.trans_tac(@theorems.eq_trans())(t415)
  let t428 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t416), @tactics.conj_tac), t417), t421), t427), @tactics.all_tac])
  let t414 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Cart[Real, N], ∀ y : Cart[Real, N], ∀ z : Cart[Real, N], (A : ((Cart[Real, N], Cart[Real, N], Cart[Real, N])) -> Cart[Real, N])((x, y, z)) == A((y, z, x))"), fn(x411 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s412 = ((x410 : @kernel.Thm) => @tactics.label_tac("C", x410))(x411)
    fn(x413 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s412(x413)
    }
  })
  let t406 = @tactics.conv_tac(@vectors.vector_arith)
  let t407 = @tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t406)
  let t405 = @meson.asm_meson_tac(@list.List([]))
  let t404 = @simp.rewrite_tac(@list.List([@vectors.vector_sub_eq()]))
  let t408 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("A"), t404), t405), t407])
  let t403 = @tactics.subgoal_then(@term_syntax.parse_term("(A : ((Cart[Real, N], Cart[Real, N], Cart[Real, N])) -> Cart[Real, N])(((x : Cart[Real, N]) + (y : Cart[Real, N]), x + y, (z : Cart[Real, N]))) == vec(0)"), fn(x400 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s401 = @tactics.mp_tac(x400)
    fn(x402 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s401(x402)
    }
  })
  let t409 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t403), t408), @tactics.all_tac])
  let t399 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Cart[Real, N], ∀ y : Cart[Real, N], ∀ z : Cart[Real, N], -(A : ((Cart[Real, N], Cart[Real, N], Cart[Real, N])) -> Cart[Real, N])((x, y, z)) == A((y, x, z))"), fn(x396 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s397 = @tactics.assume_tac(x396)
    fn(x398 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s397(x398)
    }
  })
  let t394 = @tactics.conv_tac(@vectors.vector_arith)
  let t393 = @simp.asm_rewrite_tac(@list.List([]))
  let t392 = @simp.rewrite_tac(@list.List([]))
  let t395 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("A"), t392), t393), t394), @tactics.all_tac])
  let t391 = @tactics.subgoal_then(@term_syntax.parse_term("(∀ x : Cart[Real, N], ∀ y : Cart[Real, N], (A : ((Cart[Real, N], Cart[Real, N], Cart[Real, N])) -> Cart[Real, N])((x, x, y)) == vec(0)) && (∀ x : Cart[Real, N], ∀ y : Cart[Real, N], A((x, y, y)) == vec(0)) && (∀ x : Cart[Real, N], ∀ y : Cart[Real, N], A((x, y, x)) == vec(0)) && (∀ w : Cart[Real, N], ∀ x : Cart[Real, N], ∀ y : Cart[Real, N], ∀ z : Cart[Real, N], A((w + x, y, z)) == A((w, y, z)) + A((x, y, z))) && (∀ w : Cart[Real, N], ∀ x : Cart[Real, N], ∀ y : Cart[Real, N], ∀ z : Cart[Real, N], A((w, x + y, z)) == A((w, x, z)) + A((w, y, z))) && (∀ w : Cart[Real, N], ∀ x : Cart[Real, N], ∀ y : Cart[Real, N], ∀ z : Cart[Real, N], A((w, x, y + z)) == A((w, x, y)) + A((w, x, z)))"), @tactics.strip_assume_tac)
  let t483 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.abbrev_tac(@term_syntax.parse_term("(A : ((Cart[Real, N], Cart[Real, N], Cart[Real, N])) -> Cart[Real, N]) == GABS((f : ((Cart[Real, N], Cart[Real, N], Cart[Real, N])) -> Cart[Real, N]) => ∀ x : Cart[Real, N], ∀ y : Cart[Real, N], ∀ z : Cart[Real, N], GEQ(f((x, y, z)), (m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])(x, m(y, z)) - m(m(x, y), z)))")), t391), t395), t399), t409), t414), t428), t432), t482), @tactics.all_tac])
  let t390 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Cart[Real, N], ∀ y : Cart[Real, N], ∀ z : Cart[Real, N], (m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])(m(z, x), m(y, z)) == m(z, m(m(x, y), z))"), fn(x387 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s388 = @tactics.assume_tac(x387)
    fn(x389 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s388(x389)
    }
  })
  let t385 = @tactics.conv_tac(@vectors.vector_arith)
  let t384 = @tactics.undisch_then(@term_syntax.parse_term("∀ x : Cart[Real, N], ∀ y : Cart[Real, N], (m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])(m(x, y), y) == m(x, m(y, y))"), fn(x379 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x379
    let t383 = @simp.rewrite_tac(@list.List([th]))
    let t382 = @simp.asm_rewrite_tac(@list.List([]))
    let t381 = @term_syntax.parse_term("(x : Cart[Real, N]) + (y : Cart[Real, N])")
    @tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(x : Cart[Real, N])"), t381]), th)), t382), t383)
  })
  let t386 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t384), t385), @tactics.all_tac])
  let t378 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Cart[Real, N], ∀ y : Cart[Real, N], (m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])(m(x, y), x) == m(x, m(y, x))"), fn(x375 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s376 = @tactics.assume_tac(x375)
    fn(x377 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s376(x377)
    }
  })
  let t374 = @simp.asm_rewrite_tac(@list.List([]))
  let t373 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Cart[Real, N])"))
  let t372 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t371 = @simp.asm_rewrite_tac(@list.List([]))
  let t370 = @simp.rewrite_tac(@list.List([@vectors.linear(), @theorems.forall_and_thm()]))
  let t367 = @simp.gen_rewrite_rule(fn(x366 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x366
  }, @list.List([@vectors.bilinear()]))
  let t369 = @tactics.first_assum(fn(x368 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x363 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s364 = @tactics.mp_tac(x363)
      fn(x365 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s364(x365)
      }
    })(t367(x368))
  })
  let t362 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])"), alternative_division_algebra_has_identity()))
  let t602 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t362), t369), t370), @tactics.strip_tac), t371), t372), t373), @tactics.strip_tac), t374), t378), t386), t390), t483), t484), t485), t498), t504), t505), t506), t509), t514), t515), @tactics.disch_tac), t519), t520), t522), t523), @tactics.ants_tac), t601)
  alternative_division_algebra_is_quadratic_c.set(@tactics.prove(@term_syntax.parse_term("∀ m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N], bilinear(m) && (∀ x : Cart[Real, N], ∀ y : Cart[Real, N], m(m(x, x), y) == m(x, m(x, y))) && (∀ x : Cart[Real, N], ∀ y : Cart[Real, N], m(m(x, y), y) == m(x, m(y, y))) && (∀ x : Cart[Real, N], ∀ y : Cart[Real, N], m(x, y) == vec(0) → x == vec(0) || y == vec(0)) → (∃ e : Cart[Real, N], (∀ x : Cart[Real, N], m(e, x) == x) && (∀ x : Cart[Real, N], m(x, e) == x) && (∀ x : Cart[Real, N], IN(m(x, x), span({e, x}))))"), t602))
}

///|
let alternative_division_algebra_is_quadratic_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ALTERNATIVE_DIVISION_ALGEBRA_IS_QUADRATIC")

///|
/// `ALTERNATIVE_DIVISION_ALGEBRA_IS_QUADRATIC`
pub fn alternative_division_algebra_is_quadratic() -> @kernel.Thm {
  alternative_division_algebra_is_quadratic_c.get()
}

///|
/// ASSOCIATIVE_DIVISION_ALGEBRA
fn step_7() -> Unit raise {
  let t992 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t991 = @simp.asm_simp_tac(@list.List([@vectors.dim_injective_linear_image(), @arith.le_refl()]))
  let t990 = @tactics.match_mp_tac(@vectors.dim_eq_span())
  let t989 = @simp.asm_simp_tac(@list.List([@vectors.subspace_linear_image()]))
  let t988 = @tactics.match_mp_tac(@meson.meson(@list.List([@vectors.span_eq_self()]), @term_syntax.parse_term("subspace((s : (Cart[Real, _]) -> Bool)) && subspace((t : (Cart[Real, _]) -> Bool)) && span(s) == span(t) → s == t")))
  let t987 = @simp.asm_rewrite_tac(@list.List([]))
  let t986 = @tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("SUBSET(IMAGE((f : (_) -> _), (c : (_) -> Bool)), (d : (_) -> Bool)) && SUBSET(IMAGE(f, d), c) && (∀ x : _, ∀ y : _, f(x) == f(y) → x == y) && IMAGE(f, IMAGE(f, c)) == c → d == IMAGE(f, c)")))
  let t984 = @tactics.conv_tac(@vectors.vector_arith)
  let t983 = @tactics.repeat_tac(@tactics.strip_tac)
  let t982 = @simp.asm_simp_tac(@list.List([]))
  let t981 = @simp.simp_tac(@list.List([]))
  let t980 = @tactics.undisch_then(@term_syntax.parse_term("∀ x : Cart[Real, N], ∀ y : Cart[Real, N], ∀ z : Cart[Real, N], (m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])(m(x, y), z) == m(x, m(y, z))"), fn(x976 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_4 = x976
    let t979 = @tactics.assume_tac(th_4)
    let t978 = @simp.asm_simp_tac(@list.List([@vectors.vector_neg_minus1()]))
    @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(th_4)])), t978), t979)
  })
  let t975 = @simp.simp_tac(@list.List([@sets.in_elim_thm()]))
  let t974 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(-(x : Cart[Real, N]) == (y : Cart[Real, N])) == (x == -y)"))]))
  let t973 = @tactics.map_every(fn(x970 : String) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s971 = @simp.expand_tac(x970)
    fn(x972 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s971(x972)
    }
  }, @list.List(["C", "D"]))
  let t969 = @tactics.undisch_tac(@term_syntax.parse_term("IN((k : Cart[Real, N]), (D : (Cart[Real, N]) -> Bool))"))
  let t985 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.subset(), @sets.forall_in_image()])), t969), t973), t974), t975), t980), t981), t982), t983), t984), @tactics.all_tac])
  let t968 = @tactics.subgoal_then(@term_syntax.parse_term("SUBSET(IMAGE((m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((k : Cart[Real, N])), (C : (Cart[Real, N]) -> Bool)), (D : (Cart[Real, N]) -> Bool)) && SUBSET(IMAGE(m(k), D), C)"), @tactics.strip_assume_tac)
  let t967 = @tactics.subgoal_then(@term_syntax.parse_term("(D : (Cart[Real, N]) -> Bool) == IMAGE((m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((k : Cart[Real, N])), (C : (Cart[Real, N]) -> Bool))"), fn(x965 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_3 = x965
    @simp.asm_simp_tac(@list.List([th_3, @vectors.dim_injective_linear_image()]))
  })
  let t963 = @tactics.conv_tac(@vectors.vector_arith)
  let t962 = @simp.asm_rewrite_tac(@list.List([]))
  let t961 = @list.List([@tactics.first_x_assum(@tactics.match_mp_tac), @tactics.all_tac])
  let t960 = @tactics.subgoal_then(@term_syntax.parse_term("(k : Cart[Real, N]) == vec(0) || (x : Cart[Real, N]) + op_pct(-real_of_num(1), (y : Cart[Real, N])) == vec(0)"), fn(x957 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s958 = @tactics.mp_tac(x957)
    fn(x959 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s958(x959)
    }
  })
  let t955 = @term_syntax.parse_term("(y : Cart[Real, N])")
  let t956 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : Cart[Real, N])"), t955]))
  let t964 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@sets.injective_alt())])), t956), @tactics.disch_tac), t960), t961), t962), t963), @tactics.all_tac])
  let t954 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Cart[Real, N], ∀ y : Cart[Real, N], ((m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((k : Cart[Real, N]), x) == m(k, y)) == (x == y)"), fn(x951 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s952 = @tactics.assume_tac(x951)
    fn(x953 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s952(x953)
    }
  })
  let t950 = @list.List([@simp.asm_rewrite_tac(@list.List([@vectors.linear()])), @tactics.all_tac])
  let t949 = @tactics.subgoal_then(@term_syntax.parse_term("linear((m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((k : Cart[Real, N])))"), fn(x946 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s947 = @tactics.assume_tac(x946)
    fn(x948 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s947(x948)
    }
  })
  let t945 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(k : Cart[Real, N])"))(@tactics.strip_assume_tac))
  let t944 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("!SUBSET((s : (_) -> Bool), {(z : _)}) == (∃ a : _, IN(a, s) && !(a == z))"))]))
  let t941 = @simp.gen_rewrite_rule(fn(x938 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s939 = @equal.rand_conv(x938)
    fn(x940 : @kernel.Term) -> @kernel.Thm raise {
      s939(x940)
    }
  }, @list.List([@vectors.dim_eq_0()]))
  let t943 = @tactics.first_x_assum(fn(x942 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x935 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s936 = @tactics.mp_tac(x935)
      fn(x937 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s936(x937)
      }
    })(t941(x942))
  })
  let t934 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(2 + (d : Num) == 4) == (d == 2)"))]))
  let t933 = @simp.asm_simp_tac(@list.List([@arith.add_clauses(), @sets.in_insert()]))
  let t932 = @class.asm_cases_tac(@term_syntax.parse_term("dim((D : (Cart[Real, N]) -> Bool)) == 0"))
  let t930 = @tactics.conv_tac(@vectors.vector_arith)
  let t929 = @simp.asm_rewrite_tac(@list.List([@vectors.vector_neg_minus1()]))
  let t928 = @tactics.undisch_then(@term_syntax.parse_term("∀ x : Cart[Real, N], ∀ y : Cart[Real, N], ∀ z : Cart[Real, N], (m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])(m(x, y), z) == m(x, m(y, z))"), fn(x926 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_2 = x926
    @simp.rewrite_tac(@list.List([@equal.gsym(th_2)]))
  })
  let t925 = @simp.asm_rewrite_tac(@list.List([@vectors.vector_neg_minus1()]))
  let t924 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t923 = @tactics.map_every(fn(x920 : String) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s921 = @simp.expand_tac(x920)
    fn(x922 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s921(x922)
    }
  }, @list.List(["C", "D"]))
  let t919 = @tactics.match_mp_tac(@vectors.span_superset())
  let t918 = @tactics.match_mp_tac(@vectors.span_mul())
  let t917 = @list.List([@tactics.all_tac, @tactics.conv_tac(@vectors.vector_arith)])
  let t916 = @tactics.exists_tac(@term_syntax.parse_term("op_pct(inv(real_of_num(2)), (x : Cart[Real, N]) + (m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((i : Cart[Real, N]), m(x, i)))"))
  let t915 = @tactics.exists_tac(@term_syntax.parse_term("op_pct(inv(real_of_num(2)), (x : Cart[Real, N]) + op_pct(-real_of_num(1), (m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((i : Cart[Real, N]), m(x, i))))"))
  let t914 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t913 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, N])"))
  let t912 = @simp.rewrite_tac(@list.List([@vectors.span_union(), @sets.set_rule(@term_syntax.parse_term("((s : (_) -> Bool) == UNIV) == (∀ x : _, IN(x, s))"))]))
  let t911 = @equal.gsym(@vectors.dim_univ())
  let t931 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@vectors.dim_span()), t911])), @tactics.ap_term_tac), t912), t913), t914), t915), t916), @tactics.conj_tac), t917), @tactics.conj_tac), t918), t919), t923), t924), t925), t928), t929), t930), @tactics.all_tac])
  let t910 = @tactics.subgoal_then(@term_syntax.parse_term("(dim : ((Cart[Real, N]) -> Bool) -> Num)((UNION : ((Cart[Real, N]) -> Bool, (Cart[Real, N]) -> Bool, Cart[Real, N]) -> Bool)((C : (Cart[Real, N]) -> Bool), (D : (Cart[Real, N]) -> Bool))) == (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))"), fn(x907 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s908 = @tactics.subst1_tac(x907)
    fn(x909 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s908(x909)
    }
  })
  let t905 = @simp.rewrite_tac(@list.List([@vectors.dim_sing(), @arith.add_clauses()]))
  let t904 = @meson.asm_meson_tac(@list.List([]))
  let t903 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("((a : Cart[Real, N]) == (b : Cart[Real, N]) && -a == b) == (a == vec(0) && b == vec(0))"))]))
  let t902 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm(), @sets.extension(), @sets.in_inter(), @sets.in_sing(), @sets.not_in_empty()]))
  let t906 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(fn(x899 : String) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s900 = @simp.expand_tac(x899)
    fn(x901 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s900(x901)
    }
  }, @list.List(["C", "D"])), t902), t903), t904), t905])
  let t898 = @tactics.subgoal_then(@term_syntax.parse_term("INTER((C : (Cart[Real, N]) -> Bool), (D : (Cart[Real, N]) -> Bool)) == {vec(0)}"), fn(x895 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s896 = @tactics.subst1_tac(x895)
    fn(x897 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s896(x897)
    }
  })
  let t894 = @simp.asm_rewrite_tac(@list.List([]))
  let t892 = @term_syntax.parse_term("(D : (Cart[Real, N]) -> Bool)")
  let t893 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(C : (Cart[Real, N]) -> Bool)"), t892]), @vectors.dim_union_inter()))
  let t889 = @simp.rewrite_tac(@list.List([@vectors.subspace()]))
  let t890 = @tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@kernel.assume_rule(@term_syntax.parse_term("subspace((D : (Cart[Real, N]) -> Bool))"))), t889), @tactics.strip_tac)
  let t888 = @tactics.conv_tac(@vectors.vector_arith)
  let t887 = @simp.simp_tac(@list.List([]))
  let t886 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(-(x : Cart[Real, N]) == (y : Cart[Real, N])) == (x == -y)"))]))
  let t885 = @simp.asm_rewrite_tac(@list.List([]))
  let t884 = @simp.rewrite_tac(@list.List([@vectors.subspace(), @sets.in_elim_thm()]))
  let t891 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(fn(x881 : String) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s882 = @simp.expand_tac(x881)
    fn(x883 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s882(x883)
    }
  }, @list.List(["C", "D"])), t884), t885), t886), t887), t888), t890])
  let t880 = @tactics.subgoal_then(@term_syntax.parse_term("subspace((C : (Cart[Real, N]) -> Bool)) && subspace((D : (Cart[Real, N]) -> Bool))"), @tactics.strip_assume_tac)
  let t879 = @simp.abbrev_tac(@term_syntax.parse_term("(D : (Cart[Real, N]) -> Bool) == {(x : Cart[Real, N]) | -(m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((i : Cart[Real, N]), x) == m(x, i)}"))
  let t877 = @simp.asm_rewrite_tac(@list.List([]))
  let t876 = @simp.rewrite_tac(@list.List([@sets.forall_in_insert(), @sets.not_in_empty()]))
  let t875 = @simp.rewrite_tac(@list.List([@theorems.imp_conj(), @theorems.right_forall_imp_thm()]))
  let t874 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t873 = @simp.asm_rewrite_tac(@list.List([@vectors.span_empty(), @sets.in_sing(), @vectors.dim_empty()]))
  let t872 = @simp.asm_rewrite_tac(@list.List([]))
  let t871 = @simp.rewrite_tac(@list.List([@vectors.dim_insert()]))
  let t867 = @term_syntax.parse_term("{(k : Cart[Real, N]), (i : Cart[Real, N]), (e : Cart[Real, N])}")
  let t870 = @tactics.remove_then("*", fn(x869 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x864 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s865 = @tactics.mp_tac(x864)
      fn(x866 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s865(x866)
      }
    })(((x868 : @kernel.Thm) => @bool.spec(t867, x868))(x869))
  })
  let t861 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t860 = @simp.expand_tac("C")
  let t862 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(k : Cart[Real, N])")), t860), t861), @tactics.strip_tac)
  let t859 = @simp.simp_tac(@list.List([]))
  let t858 = @simp.asm_rewrite_tac(@list.List([@sets.insert_subset(), @sets.empty_subset(), @vectors.subspace(), @sets.in_elim_thm()]))
  let t857 = @tactics.match_mp_tac(@vectors.span_subset_subspace())
  let t863 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("C"), t857), t858), t859), t862])
  let t878 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("SUBSET((t : (_) -> Bool), (s : (_) -> Bool)) && (∀ a : _, IN(a, s) && !IN(a, t) → false) → s == t"))), @tactics.conj_tac), t863), t870), t871), t872), t873), t874), t875), t876), t877), @tactics.all_tac])
  let t856 = @tactics.subgoal_then(@term_syntax.parse_term("{(x : Cart[Real, N]) | (m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((i : Cart[Real, N]), x) == m(x, i)} == (C : (Cart[Real, N]) -> Bool)"), fn(x853 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s854 = @tactics.assume_tac(x853)
    fn(x855 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s854(x855)
    }
  })
  let t845 = @term_syntax.parse_term("(j : Cart[Real, N])")
  let t852 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x851 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x849 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(_ : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        @tactics.all_tac
      })(((x848 : @kernel.Term) => @lib.check(fn(x847 : @kernel.Term) -> Bool raise {
        ((x846 : @kernel.Term) => @basics.free_in(t845, x846))(x847)
      }, x848))(x849))
    })((fn(x850 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x850)
    })(x851))
  }))
  let t842 = @simp.asm_rewrite_tac(@list.List([]))
  let t841 = @tactics.match_mp_tac(@vectors.in_span_insert())
  let t840 = @simp.asm_rewrite_tac(@list.List([]))
  let t839 = @simp.simp_tac(@list.List([@vectors.span_superset(), @sets.in_insert()]))
  let t843 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.span_eq(), @sets.subset(), @sets.forall_in_insert(), @sets.not_in_empty()])), t839), t840), t841), t842), @tactics.all_tac])
  let t838 = @tactics.subgoal_then(@term_syntax.parse_term("span({(j : Cart[Real, N]), (e : Cart[Real, N])}) == span({(i : Cart[Real, N]), e})"), fn(x835 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s836 = @tactics.subst_all_tac(x835)
    fn(x837 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s836(x837)
    }
  })
  let t834 = @list.List([@meson.asm_meson_tac(@list.List([@vectors.span_0()])), @tactics.all_tac])
  let t833 = @tactics.subgoal_then(@term_syntax.parse_term("!((i : Cart[Real, N]) == vec(0))"), fn(x830 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s831 = @tactics.assume_tac(x830)
    fn(x832 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s831(x832)
    }
  })
  let t828 = @simp.rewrite_tac(@list.List([@real.real_le_pow_2()]))
  let t827 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → !(x + real_of_num(1) == real_of_num(0))")))
  let t826 = @simp.asm_rewrite_tac(@list.List([@vectors.vector_mul_eq_0()]))
  let t825 = @simp.asm_rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(op_pct((c : Real), op_pct(c, (e : Cart[Real, N]))) == -e) == (op_pct(pow(c, 2) + real_of_num(1), e) == vec(0))"))]))
  let t824 = @tactics.undisch_tac(@term_syntax.parse_term("(m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((i : Cart[Real, N]), i) == -(e : Cart[Real, N])"))
  let t821 = @term_syntax.parse_term("(c : Real)")
  let t823 = @tactics.disch_then((x822 : @kernel.Thm) => @tactics.x_choose_tac(t821, x822))
  let t829 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.span_sing(), @sets.in_elim_thm(), @sets.in_univ()])), t823), t824), t825), t826), t827), t828), @tactics.all_tac])
  let t820 = @tactics.subgoal_then(@term_syntax.parse_term("!IN((i : Cart[Real, N]), span({(e : Cart[Real, N])}))"), fn(x817 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s818 = @tactics.assume_tac(x817)
    fn(x819 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s818(x819)
    }
  })
  let t813 = @meson.asm_meson_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(j : Cart[Real, N]) + op_pct((x : Real), (e : Cart[Real, N])) == op_pct((y : Real), e) → j == op_pct(y - x, e)"))]))
  let t812 = @simp.rewrite_tac(@list.List([@vectors.span_sing(), @sets.in_elim_thm(), @sets.in_univ()]))
  let t814 = @tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("!IN((j : Cart[Real, N]), span({(e : Cart[Real, N])}))")), t812), t813)
  let t811 = @simp.asm_simp_tac(@list.List([@equal.gsym(@realarith.real_pow_2()), @real.sqrt_pow_2(), @calc_int.real_add_rinv()]))
  let t810 = @simp.rewrite_tac(@list.List([@vectors.vector_mul_eq_0(), @calc_int.real_mul_rneg()]))
  let t809 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("op_pct((x : Real), (e : Cart[Real, N])) + op_pct(-(y : Real), (k : Cart[Real, N])) + (op_pct(y, k) + op_pct((w : Real), op_pct((z : Real), e))) == op_pct(x + w * z, e)"))]))
  let t808 = @simp.asm_rewrite_tac(@list.List([@vectors.vector_add_ldistrib()]))
  let t807 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t806 = @tactics.exists_tac(@term_syntax.parse_term("sqrt((b : Real) + pow((a : Real), 2) / real_of_num(4))"))
  let t805 = @tactics.match_mp_tac(@meson.meson(@list.List([]), @term_syntax.parse_term("(∃ c : Real, (P : (Real) -> Bool)(c) || P(-c)) → (∃ c : Real, P(c))")))
  let t815 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("((k : Cart[Real, N]) == op_pct(-(c : Real), (e : Cart[Real, N]))) == (k + op_pct(c, e) == vec(0))"))])), t805), t806), t807), t808), t809), t810), @tactics.disj1_tac), t811), t814])
  let t803 = @tactics.choose_then(fn(x800 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s801 = @tactics.subst_all_tac(x800)
    fn(x802 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s801(x802)
    }
  })
  let t804 = @tactics.subgoal_then(@term_syntax.parse_term("∃ c : Real, (k : Cart[Real, N]) == op_pct(-c, (e : Cart[Real, N]))"), t803)
  let t799 = @simp.rewrite_tac(@list.List([@real.sqrt_pow2(), @calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) <= -(x : Real) && !(x == real_of_num(0))) == !(real_of_num(0) <= x)"))]))
  let t798 = @tactics.match_mp_tac(@calc_rat.real_field(@term_syntax.parse_term("pow((x : Real), 2) == -(y : Real) && !(y == real_of_num(0)) → pow(inv(x), 2) * y == -real_of_num(1)")))
  let t797 = @simp.once_rewrite_tac(@list.List([@vectors.vector_neg_minus1()]))
  let t796 = @simp.asm_simp_tac(@list.List([@vectors.vector_mul_assoc(), @equal.gsym(@realarith.real_pow_2()), @realax.real_mul_assoc()]))
  let t795 = @tactics.exists_tac(@term_syntax.parse_term("op_pct(inv(sqrt(-((b : Real) + pow((a : Real), 2) / real_of_num(4)))), (k : Cart[Real, N]))"))
  let t794 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t793 = @tactics.subgoal_then(@term_syntax.parse_term("IN((k : Cart[Real, N]), (C : (Cart[Real, N]) -> Bool))"), fn(x790 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s791 = @tactics.assume_tac(x790)
    fn(x792 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s791(x792)
    }
  })
  let t788 = @tactics.conv_tac(@vectors.vector_arith)
  let t787 = @simp.rewrite_tac(@list.List([@vectors.vector_add_ldistrib(), @vectors.vector_mul_assoc()]))
  let t786 = @simp.expand_tac("k")
  let t785 = @simp.asm_rewrite_tac(@list.List([]))
  let t789 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("k"), t785), t786), t787), t788), @tactics.all_tac])
  let t784 = @tactics.subgoal_then(@term_syntax.parse_term("(m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((k : Cart[Real, N]), k) == op_pct((b : Real) + pow((a : Real), 2) / real_of_num(4), (e : Cart[Real, N]))"), fn(x781 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s782 = @tactics.assume_tac(x781)
    fn(x783 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s782(x783)
    }
  })
  let t780 = @simp.abbrev_tac(@term_syntax.parse_term("(k : Cart[Real, N]) == (j : Cart[Real, N]) + op_pct(-(a : Real) / real_of_num(2), (e : Cart[Real, N]))"))
  let t778 = @term_syntax.parse_term("(b : Real)")
  let t779 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(a : Real)"), t778]))
  let t777 = @simp.rewrite_tac(@list.List([@vectors.span_2(), @sets.in_elim_thm(), @theorems.left_imp_exists_thm(), @sets.in_univ()]))
  let t775 = @tactics.first_assum(fn(x766 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x766
    @simp.gen_rewrite_tac(fn(x774 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x768 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s769 = @equal.land_conv(x768)
        fn(x770 : @kernel.Term) -> @kernel.Thm raise {
          s769(x770)
        }
      })((fn(x771 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s772 = @equal.rand_conv(x771)
        fn(x773 : @kernel.Term) -> @kernel.Thm raise {
          s772(x773)
        }
      })(x774))
    }, @list.List([@equal.sym(th_1)]))
  })
  let t765 = @simp.simp_tac(@list.List([@vectors.span_superset(), @sets.in_insert()]))
  let t764 = @simp.expand_tac("C")
  let t776 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(@tactics.match_mp_tac), t764), t765), t775])
  let t816 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("IN((m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((j : Cart[Real, N]), j), (C : (Cart[Real, N]) -> Bool))"), fn(x761 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s762 = @tactics.mp_tac(x761)
    fn(x763 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s762(x763)
    }
  }), t776), t777), t779), @tactics.disch_tac), t780), t784), t789), t793), t794), t795), t796), t797), @tactics.ap_thm_tac), @tactics.ap_term_tac), t798), t799), @tactics.disch_tac), t804), t815), @tactics.all_tac])
  let t760 = @tactics.subgoal_then(@term_syntax.parse_term("∃ i : Cart[Real, N], IN(i, (C : (Cart[Real, N]) -> Bool)) && (m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])(i, i) == -(e : Cart[Real, N])"), @tactics.strip_assume_tac)
  let t758 = @simp.asm_rewrite_tac(@list.List([]))
  let t757 = @simp.rewrite_tac(@list.List([@sets.forall_in_insert(), @sets.not_in_empty()]))
  let t756 = @simp.rewrite_tac(@list.List([@theorems.imp_conj(), @theorems.right_forall_imp_thm()]))
  let t755 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t754 = @simp.asm_rewrite_tac(@list.List([@vectors.dim_insert(), @vectors.dim_sing()]))
  let t750 = @term_syntax.parse_term("{(m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((j : Cart[Real, N]), j), j, (e : Cart[Real, N])}")
  let t753 = @tactics.remove_then("*", fn(x752 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x747 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s748 = @tactics.mp_tac(x747)
      fn(x749 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s748(x749)
      }
    })(((x751 : @kernel.Thm) => @bool.spec(t750, x751))(x752))
  })
  let t746 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(!(p : Bool) → false) → p")))
  let t745 = @simp.simp_tac(@list.List([@vectors.span_superset(), @sets.in_insert()]))
  let t744 = @simp.expand_tac("C")
  let t743 = @simp.asm_rewrite_tac(@list.List([@sets.forall_in_insert(), @sets.not_in_empty()]))
  let t742 = @simp.simp_tac(@list.List([@vectors.span_add(), @vectors.span_mul(), @vectors.span_0()]))
  let t741 = @simp.expand_tac("C")
  let t740 = @simp.asm_rewrite_tac(@list.List([@vectors.subspace(), @sets.in_elim_thm()]))
  let t739 = @tactics.match_mp_tac(@vectors.span_induct())
  let t738 = @simp.expand_tac("C")
  let t737 = @simp.asm_rewrite_tac(@list.List([]))
  let t736 = @simp.rewrite_tac(@list.List([@sets.forall_in_insert(), @sets.not_in_empty()]))
  let t735 = @simp.simp_tac(@list.List([@vectors.span_add(), @vectors.span_mul(), @vectors.span_0()]))
  let t734 = @simp.expand_tac("C")
  let t733 = @simp.asm_rewrite_tac(@list.List([@vectors.subspace(), @sets.in_elim_thm()]))
  let t732 = @tactics.match_mp_tac(@vectors.span_induct())
  let t731 = @simp.expand_tac("C")
  let t759 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.imp_conj(), @theorems.right_forall_imp_thm()])), t731), t732), t733), t734), t735), t736), t737), t738), t739), t740), t741), t742), t743), t744), t745), t746), @tactics.disch_tac), t753), t754), t755), t756), t757), t758), @tactics.all_tac])
  let t730 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Cart[Real, N], ∀ y : Cart[Real, N], IN(x, (C : (Cart[Real, N]) -> Bool)) && IN(y, C) → IN((m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])(x, y), C)"), fn(x727 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s728 = @tactics.assume_tac(x727)
    fn(x729 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s728(x729)
    }
  })
  let t725 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t724 = @simp.asm_rewrite_tac(@list.List([@vectors.span_empty(), @vectors.dim_empty(), @sets.in_sing()]))
  let t723 = @simp.rewrite_tac(@list.List([@vectors.dim_insert(), @vectors.dim_span()]))
  let t726 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("C"), t723), t724), t725), @tactics.all_tac])
  let t722 = @tactics.subgoal_then(@term_syntax.parse_term("dim((C : (Cart[Real, N]) -> Bool)) == 2"), fn(x719 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s720 = @tactics.assume_tac(x719)
    fn(x721 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s720(x721)
    }
  })
  let t717 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.subspace()])), @tactics.strip_tac)
  let t718 = @list.List([@meson.asm_meson_tac(@list.List([@vectors.subspace_span()])), t717])
  let t716 = @tactics.subgoal_then(@term_syntax.parse_term("subspace((C : (Cart[Real, N]) -> Bool))"), fn(x713 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s714 = @tactics.mp_tac(x713)
    fn(x715 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s714(x715)
    }
  })
  let t711 = @simp.simp_tac(@list.List([@vectors.span_superset(), @sets.in_insert()]))
  let t712 = @list.List([@tactics.then_tac(@simp.expand_tac("C"), t711), @tactics.all_tac])
  let t710 = @tactics.subgoal_then(@term_syntax.parse_term("IN((e : Cart[Real, N]), (C : (Cart[Real, N]) -> Bool)) && IN((j : Cart[Real, N]), C)"), @tactics.strip_assume_tac)
  let t709 = @simp.abbrev_tac(@term_syntax.parse_term("(C : (Cart[Real, N]) -> Bool) == span({(j : Cart[Real, N]), (e : Cart[Real, N])})"))
  let t708 = @list.List([@meson.asm_meson_tac(@list.List([@vectors.vector_mul_lzero()])), @tactics.all_tac])
  let t707 = @tactics.subgoal_then(@term_syntax.parse_term("(∀ x : Cart[Real, N], (m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])(x, vec(0)) == vec(0)) && (∀ x : Cart[Real, N], m(vec(0), x) == vec(0))"), fn(x704 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s705 = @tactics.assume_tac(x704)
    fn(x706 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s705(x706)
    }
  })
  let t702 = @meson.asm_meson_tac(@list.List([@sets.member_not_empty(), @vectors.vector_mul_lzero()]))
  let t701 = @simp.asm_rewrite_tac(@list.List([@vectors.subspace()]))
  let t700 = @tactics.exists_tac(@term_syntax.parse_term("(m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])"))
  let t699 = @tactics.match_mp_tac(commutative_division_algebra_gen())
  let t698 = @simp.asm_rewrite_tac(@list.List([@vectors.dim_empty(), @calc_num.arith()]))
  let t697 = @class.asm_cases_tac(@term_syntax.parse_term("(C : (Cart[Real, N]) -> Bool) == {}"))
  let t695 = @simp.asm_rewrite_tac(@list.List([@sets.subset()]))
  let t696 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@vectors.dim_subset()), t695), @tactics.all_tac])
  let t693 = @term_syntax.parse_term("dim((C : (Cart[Real, N]) -> Bool))")
  let t694 = @tactics.trans_tac(@arith.le_trans())(t693)
  let t689 = @meson.asm_meson_tac(@list.List([]))
  let t688 = @simp.asm_rewrite_tac(@list.List([]))
  let t687 = @class.asm_cases_tac(@term_syntax.parse_term("IN((z : Cart[Real, N]), (C : (Cart[Real, N]) -> Bool))"))
  let t686 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, N])"))
  let t685 = @tactics.match_mp_tac(@theorems.mono_forall())
  let t684 = @simp.rewrite_tac(@list.List([@theorems.and_forall_thm()]))
  let t682 = @term_syntax.parse_term("(y : Cart[Real, N])")
  let t683 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : Cart[Real, N])"), t682]))
  let t690 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([])), t683), t684), t685), t686), t687), t688), t689)
  let t681 = @meson.asm_meson_tac(@list.List([]))
  let t679 = @term_syntax.parse_term("(m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])(m((x : Cart[Real, N]), (z : Cart[Real, N])), (y : Cart[Real, N]))")
  let t680 = @tactics.trans_tac(@theorems.eq_trans())(t679)
  let t678 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t676 = @term_syntax.parse_term("(m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])(m((z : Cart[Real, N]), (x : Cart[Real, N])), (y : Cart[Real, N]))")
  let t677 = @tactics.trans_tac(@theorems.eq_trans())(t676)
  let t674 = @term_syntax.parse_term("(y : Cart[Real, N])")
  let t675 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : Cart[Real, N])"), t674]))
  let t673 = @simp.asm_simp_tac(@list.List([]))
  let t672 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t691 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, N])")), @tactics.disch_tac), t672), t673), t675), @tactics.strip_tac), t677), @tactics.conj_tac), t678), t680), t681), t690])
  let t671 = @simp.asm_rewrite_tac(@list.List([]))
  let t670 = @tactics.first_assum(@tactics.match_mp_tac)
  let t692 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.imp_conj(), @theorems.right_forall_imp_thm()])), t670), t671), @tactics.conj_tac), t691), @tactics.all_tac])
  let t669 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Cart[Real, N], ∀ y : Cart[Real, N], IN(x, (C : (Cart[Real, N]) -> Bool)) && IN(y, C) → (m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])(x, y) == m(y, x)"), fn(x666 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s667 = @tactics.assume_tac(x666)
    fn(x668 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s667(x668)
    }
  })
  let t665 = @simp.rewrite_tac(@list.List([@equal.gsym(@theorems.conj_assoc())]))
  let t664 = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.strip_assume_tac, fn(x663 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x660 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s661 = @tactics.mp_tac(x660)
      fn(x662 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s661(x662)
      }
    })(@bool.conjunct1(x663))
  }))
  let t659 = @tactics.disch_then(fn(x657 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x657
    @simp.rewrite_tac(@list.List([th]))
  })
  let t656 = @tactics.mp_tac(@sets.set_rule(@term_syntax.parse_term("∀ x : Cart[Real, N], (C : (Cart[Real, N]) -> Bool)(x) == IN(x, C)")))
  let t655 = @simp.rewrite_tac(@list.List([@sets.forall_in_insert(), @sets.not_in_empty()]))
  let t652 = @term_syntax.parse_term("(∀ x : Cart[Real, N], IN(x, (s : (Cart[Real, N]) -> Bool)) → (C : (Cart[Real, N]) -> Bool)(x)) && (∀ c : Real, ∀ x : Cart[Real, N], C(x) → C(op_pct(c, x))) && (∀ x : Cart[Real, N], ∀ y : Cart[Real, N], C(x) && C(y) → C(x + y)) && (∀ x : Cart[Real, N], ∀ y : Cart[Real, N], C(x) && C(y) → C((m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])(x, y)))")
  let t653 = @tactics.x_choose_then(@term_syntax.parse_term("(C : (Cart[Real, N]) -> Bool)"))(fn(x649 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s650 = @tactics.mp_tac(x649)
    fn(x651 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s650(x651)
    }
  })
  let t654 = t653(@ind_defs.prove_inductive_relations_exist(t652))
  let t703 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t654), t655), t656), t659), t664), t665), @tactics.disch_tac), t669), t692), t694), @tactics.conj_tac), t696), t697), t698), t699), t700), t701), t702), @tactics.all_tac])
  let t648 = @tactics.subgoal_then(@term_syntax.parse_term("∀ s : (Cart[Real, N]) -> Bool, (∀ x : Cart[Real, N], ∀ y : Cart[Real, N], IN(x, s) && IN(y, s) → (m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])(x, y) == m(y, x)) → dim(s) <= 2"), fn(x645 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s646 = ((x644 : @kernel.Thm) => @tactics.label_tac("*", x644))(x645)
    fn(x647 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s646(x647)
    }
  })
  let t641 = @term_syntax.parse_term("(j : Cart[Real, N])")
  let t643 = @tactics.disch_then((x642 : @kernel.Thm) => @tactics.x_choose_tac(t641, x642))
  let t638 = @drule.match_mp(@sets.set_rule(@term_syntax.parse_term("!((s : (_) -> Bool) == UNIV) → (∃ x : _, !IN(x, s))")))
  let t640 = @tactics.first_x_assum(fn(x639 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x635 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s636 = @tactics.mp_tac(x635)
      fn(x637 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s636(x637)
      }
    })(t638(x639))
  })
  let t633 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@sets.in_insert()])), @tactics.disj2_tac)
  let t632 = @simp.asm_simp_tac(@list.List([@vectors.dim_span(), @vectors.dim_sing(), @vectors.dim_univ(), @sets.in_insert()]))
  let t629 = @term_syntax.parse_term("(dim : ((Cart[Real, N]) -> Bool) -> Num)")
  let t634 = @list.List([@tactics.then_tac(@tactics.first_x_assum(fn(x631 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x628 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x625 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s626 = @tactics.mp_tac(x625)
        fn(x627 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s626(x627)
        }
      })(@equal.sym(x628))
    })(((x630 : @kernel.Thm) => @equal.ap_term(t629, x630))(x631))
  }), t632), t633])
  let t624 = @class.asm_cases_tac(@term_syntax.parse_term("span({(e : Cart[Real, N])}) == UNIV"))
  let t621 = @meson.asm_meson_tac(@list.List([@vectors.vector_mul_lzero()]))
  let t622 = @list.List([@simp.simp_tac(@list.List([@vectors.basis_nonzero(), @arith.le_refl(), @cart.dimindex_ge_1()])), t621])
  let t623 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("!((basis : (Num) -> Cart[Real, N])(1) == (vec : (Num) -> Cart[Real, N])(0))"), fn(x618 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s619 = @tactics.assume_tac(x618)
    fn(x620 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s619(x620)
    }
  }), t622), @tactics.all_tac])
  let t617 = @tactics.subgoal_then(@term_syntax.parse_term("!((e : Cart[Real, N]) == vec(0))"), fn(x614 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s615 = @tactics.assume_tac(x614)
    fn(x616 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s615(x616)
    }
  })
  let t613 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(e : Cart[Real, N])"))(@tactics.strip_assume_tac))
  let t612 = @simp.asm_rewrite_tac(@list.List([]))
  let t611 = @simp.rewrite_tac(@list.List([@vectors.linear(), @theorems.forall_and_thm()]))
  let t608 = @simp.gen_rewrite_rule(fn(x607 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x607
  }, @list.List([@vectors.bilinear()]))
  let t610 = @tactics.first_assum(fn(x609 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x604 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s605 = @tactics.mp_tac(x604)
      fn(x606 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s605(x606)
      }
    })(t608(x609))
  })
  let t603 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])"), associative_division_algebra_has_identity()))
  let t993 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t603), t610), t611), @tactics.strip_tac), t612), t613), t617), t623), t624), t634), t640), t643), t648), t703), t707), t708), t709), t710), t712), t716), t718), t722), t726), t730), t759), t760), t816), t820), t829), t833), t834), t838), t843), t852), t856), t878), t879), t880), t891), t893), t894), t898), t906), t910), t931), t932), t933), @tactics.disch_tac), @tactics.disj2_tac), @tactics.disj1_tac), t934), t943), t944), t945), t949), t950), t954), t964), t967), t968), t985), t986), t987), t988), t989), t990), t991), t992)
  associative_division_algebra_c.set(@tactics.prove(@term_syntax.parse_term("∀ m : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N], (bilinear : ((Cart[Real, N], Cart[Real, N]) -> Cart[Real, N]) -> Bool)(m) && (∀ x : Cart[Real, N], ∀ y : Cart[Real, N], ∀ z : Cart[Real, N], m(m(x, y), z) == m(x, m(y, z))) && (∀ x : Cart[Real, N], ∀ y : Cart[Real, N], m(x, y) == (vec : (Num) -> Cart[Real, N])(0) → x == (vec : (Num) -> Cart[Real, N])(0) || y == (vec : (Num) -> Cart[Real, N])(0)) → (IN : (Num, (Num) -> Bool) -> Bool)((dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)), {1, 2, 4})"), t993))
}

///|
let associative_division_algebra_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ASSOCIATIVE_DIVISION_ALGEBRA")

///|
/// `ASSOCIATIVE_DIVISION_ALGEBRA`
pub fn associative_division_algebra() -> @kernel.Thm {
  associative_division_algebra_c.get()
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

// Translated from upstream Examples/harmonicsum.ml; edit this file directly.

///|
/// NUMSEG_MAXIMAL_INDEX_2
fn step_1() -> Unit raise {
  let t57 = @simp.asm_rewrite_tac(@list.List([]))
  let t56 = @simp.rewrite_tac(@list.List([@arith.le_mult_lcancel()]))
  let t54 = @tactics.exists_tac(@term_syntax.parse_term("(q : Num)"))
  let t55 = @list.List([@tactics.exists_tac(@term_syntax.parse_term("(p : Num)")), t54])
  let t53 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("∀ p : Num, (m : Num) <= (e : Num) * (q : Num) && e * (q + 1) <= e * p && e * p <= (n : Num) → m <= e * (q + 1) && e * (q + 1) <= n")))
  let t52 = @simp.asm_rewrite_tac(@list.List([@arith.add_eq_0(), @calc_num.arith(), @prime.divides_2(), @arith.even_add(), @arith.not_even()]))
  let t51 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((n : Num) * 1 + (k : Num) <= n) == (k == 0)")), @prime.index_eq_0()]))
  let t50 = @simp.asm_simp_tac(@list.List([@prime.index_mul(), @prime.prime_2(), @arith.exp_eq_0(), @arith.add_eq_0(), @calc_num.arith(), @class.not_imp(), @prime.index_exp(), @prime.index_refl()]))
  let t45 = @term_syntax.parse_term("EXP(2, index(2, (k : Num))) * ((p : Num) + 1)")
  let t48 = @tactics.first_x_assum(fn(x47 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x42 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s43 = @tactics.mp_tac(x42)
      fn(x44 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s43(x44)
      }
    })(((x46 : @kernel.Thm) => @bool.spec(t45, x46))(x47))
  })
  let t39 = @term_syntax.parse_term("EXP(2, index(2, (k : Num))) * ((q : Num) + 1)")
  let t49 = @list.List([@tactics.first_x_assum(fn(x41 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x36 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s37 = @tactics.mp_tac(x36)
      fn(x38 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s37(x38)
      }
    })(((x40 : @kernel.Thm) => @bool.spec(t39, x40))(x41))
  }), t48])
  let t35 = @simp.rewrite_tac(@list.List([@arith.lt_mult_lcancel(), @arith.exp_eq_0(), @calc_num.arith_eq()]))
  let t34 = @tactics.map_every(fn(x31 : String) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s32 = @simp.expand_tac(x31)
    fn(x33 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s32(x33)
    }
  }, @list.List(["k", "l"]))
  let t30 = @tactics.disch_then(@tactics.disj_cases_then(fn(x27 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s28 = @tactics.mp_tac(x27)
    fn(x29 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s28(x29)
    }
  }))
  let t26 = @simp.asm_rewrite_tac(@list.List([]))
  let t25 = @tactics.mp_tac(@int.arith_rule(@term_syntax.parse_term("!((l : Num) == (k : Num)) → l < k || k < l")))
  let t24 = @tactics.disch_then(fn(x21 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s22 = @tactics.subst_all_tac(x21)
    fn(x23 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s22(x23)
    }
  })
  let t20 = @tactics.x_gen_tac(@term_syntax.parse_term("(q : Num)"))
  let t19 = @tactics.x_gen_tac(@term_syntax.parse_term("(p : Num)"))
  let t18 = @list.List([@int.asm_arith_tac, @simp.asm_rewrite_tac(@list.List([]))])
  let t17 = @class.asm_cases_tac(@term_syntax.parse_term("(l : Num) == 0"))
  let t16 = @list.List([@int.asm_arith_tac, @simp.asm_rewrite_tac(@list.List([]))])
  let t15 = @class.asm_cases_tac(@term_syntax.parse_term("(k : Num) == 0"))
  let t14 = @simp.rewrite_tac(@list.List([@prime.prime_2(), @theorems.left_imp_exists_thm(), @prime.coprime_2()]))
  let t12 = @term_syntax.parse_term("2")
  let t13 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(k : Num)"), t12]), @prime.index_decomposition_prime()))
  let t10 = @term_syntax.parse_term("2")
  let t11 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(l : Num)"), t10]), @prime.index_decomposition_prime()))
  let t9 = @tactics.x_gen_tac(@term_syntax.parse_term("(l : Num)"))
  let t8 = @simp.asm_simp_tac(@list.List([@arith.lt_le()]))
  let t7 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t6 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t5 = @list.List([@meson.meson_tac(@list.List([@prime.index_trivial_bound(), @arith.le_trans()])), @tactics.all_tac])
  let t4 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(p : Bool) && ((q : Bool) → (r : Bool)) → p == q → r")))
  let t3 = @simp.asm_rewrite_tac(@list.List([@sets.member_not_empty(), @sets.image_eq_empty(), @iterate.numseg_empty(), @arith.not_lt()]))
  let t2 = @simp.rewrite_tac(@list.List([@sets.forall_in_image(), @sets.exists_in_image(), @iterate.in_numseg()]))
  let t1 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(x : Num) => IN(x, IMAGE(index(2), op_dot_dot((m : Num), (n : Num))))"), @arith.num_max()))
  let t58 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1), t2), t3), t4), @tactics.conj_tac), t5), t6), t7), @tactics.strip_tac), t8), t9), @tactics.strip_tac), t11), t13), t14), t15), t16), t17), t18), t19), @tactics.strip_tac), t20), @tactics.strip_tac), t24), t25), t26), t30), t34), t35), @tactics.disch_tac), t49), t50), t51), t52), t53), t55), t56), t57), @int.asm_arith_tac)
  numseg_maximal_index_2_c.set(@tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, 1 <= m && m <= n → (∃ k : Num, IN(k, op_dot_dot(m, n)) && (∀ l : Num, IN(l, op_dot_dot(m, n)) && !(l == k) → index(2, l) < index(2, k)))"), t58))
}

///|
let numseg_maximal_index_2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NUMSEG_MAXIMAL_INDEX_2")

///|
/// `NUMSEG_MAXIMAL_INDEX_2`
pub fn numseg_maximal_index_2() -> @kernel.Thm {
  numseg_maximal_index_2_c.get()
}

///|
/// NONINTEGER_HARMONIC
fn step_2() -> Unit raise {
  let t69 = @simp.asm_rewrite_tac(@list.List([@iterate.finite_numseg(), @iterate.in_numseg()]))
  let t66 = @term_syntax.parse_term("(k : Num)")
  let t67 = @term_syntax.parse_term("op_dot_dot((m : Num), (n : Num))")
  let t68 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(i : Num) => real_of_num(i)"), t67, t66]), @products.product_delete()))
  let t65 = @tactics.repeat_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@int.asm_arith_tac, @tactics.all_tac])))
  let t64 = @simp.asm_simp_tac(@list.List([@products.product_eq_0(), @iterate.finite_numseg(), @iterate.in_numseg(), @realax.real_of_num_eq()]))
  let t63 = @tactics.match_mp_tac(@calc_rat.real_field(@term_syntax.parse_term("!((x : Real) == real_of_num(0)) && !((z : Real) == real_of_num(0)) && x * (y : Real) == z → inv(x) == y * inv(z)")))
  let t62 = @simp.rewrite_tac(@list.List([]))
  let t61 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t60 = @tactics.match_mp_tac(@iterate.sum_eq_numseg())
  let t59 = @simp.rewrite_tac(@list.List([@realax.real_div(), @equal.gsym(@iterate.sum_rmul())]))
  let t70 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t59), t60), t61), @tactics.strip_tac), t62), t63), t64), t65), t68), t69)
  let lemma = @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, 1 <= m → sum(op_dot_dot(m, n), (k : Num) => inv(real_of_num(k))) == sum(op_dot_dot(m, n), (k : Num) => product(DELETE(op_dot_dot(m, n), k), (i : Num) => real_of_num(i))) / product(op_dot_dot(m, n), (i : Num) => real_of_num(i))"), t70)
  let t153 = @tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @int.asm_arith_tac)
  let t149 = @term_syntax.parse_term("(l : Num)")
  let t152 = @tactics.first_x_assum(fn(x151 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x146 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s147 = @tactics.mp_tac(x146)
      fn(x148 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s147(x148)
      }
    })(((x150 : @kernel.Thm) => @bool.spec(t149, x150))(x151))
  })
  let t145 = @simp.asm_rewrite_tac(@list.List([]))
  let t144 = @tactics.first_x_assum(fn(x143 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x140 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s141 = @tactics.subst1_tac(x140)
      fn(x142 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s141(x142)
      }
    })(@equal.sym(x143))
  })
  let t139 = @simp.rewrite_tac(@list.List([@sets.in_delete(), @iterate.in_numseg()]))
  let t138 = @simp.simp_tac(@list.List([@products.nproduct_eq_0(), @iterate.finite_numseg(), @sets.finite_delete(), @prime.prime_2()]))
  let t137 = @impconv.imp_rewrite_tac(@list.List([@prime.index_mul()]))
  let t133 = @term_syntax.parse_term("index(2)")
  let t136 = @tactics.disch_then(@tactics.conjuncts_then(fn(x135 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x130 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s131 = @tactics.mp_tac(x130)
      fn(x132 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s131(x132)
      }
    })(((x134 : @kernel.Thm) => @equal.ap_term(t133, x134))(x135))
  }))
  let t129 = @simp.asm_rewrite_tac(@list.List([@iterate.finite_numseg(), @iterate.in_numseg(), @theorems.imp_imp()]))
  let t126 = @term_syntax.parse_term("(k : Num)")
  let t127 = @term_syntax.parse_term("op_dot_dot((m : Num), (n : Num))")
  let t128 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(i : Num) => i"), t127, t126]), @products.nproduct_delete()))
  let t124 = @term_syntax.parse_term("(l : Num)")
  let t125 = @term_syntax.parse_term("op_dot_dot((m : Num), (n : Num))")
  let t154 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disj2_tac, @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(i : Num) => i"), t125, t124]), @products.nproduct_delete()))), t128), t129), t136), t137), t138), t139), @tactics.ants_tac), @list.List([@int.asm_arith_tac, @tactics.disch_tac])), @tactics.ants_tac), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t144), t145), t152), @int.asm_arith_tac)
  let t123 = @tactics.first_x_assum(fn(x120 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x120
    let t122 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(n : Num)"), th))
    @tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(m : Num)"), th)), t122)
  })
  let t119 = @list.List([@int.asm_arith_tac, @tactics.disch_then(fn(x118 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x115 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s116 = @tactics.subst1_tac(x115)
      fn(x117 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s116(x117)
      }
    })(@equal.sym(x118))
  })])
  let t114 = @simp.rewrite_tac(@list.List([@sets.in_delete(), @iterate.in_numseg()]))
  let t113 = @simp.simp_tac(@list.List([@products.nproduct_eq_0(), @iterate.finite_numseg(), @sets.finite_delete(), @prime.prime_2()]))
  let t112 = @impconv.imp_rewrite_tac(@list.List([@prime.index_mul()]))
  let t108 = @term_syntax.parse_term("index(2)")
  let t111 = @tactics.disch_then(fn(x110 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x105 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s106 = @tactics.mp_tac(x105)
      fn(x107 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s106(x107)
      }
    })(((x109 : @kernel.Thm) => @equal.ap_term(t108, x109))(x110))
  })
  let t104 = @simp.asm_rewrite_tac(@list.List([@iterate.finite_numseg(), @iterate.in_numseg()]))
  let t102 = @term_syntax.parse_term("(k : Num)")
  let t103 = @term_syntax.parse_term("op_dot_dot((m : Num), (n : Num))")
  let t155 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disj2_tac, @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(i : Num) => i"), t103, t102]), @products.nproduct_delete()))), t104), t111), t112), t113), t114), @tactics.ants_tac), t119), t123), @int.asm_arith_tac), t154, t153])
  let t101 = @simp.simp_tac(@list.List([@calc_num.arith(), @class.de_morgan_thm(), @products.nproduct_eq_0(), @iterate.finite_numseg(), @sets.finite_delete(), @iterate.in_numseg(), @sets.in_delete()]))
  let t100 = @simp.rewrite_tac(@list.List([@prime.primepow_divides_index()]))
  let t98 = @tactics.x_gen_tac(@term_syntax.parse_term("(l : Num)"))
  let t97 = @simp.rewrite_tac(@list.List([@iterate.finite_numseg(), @sets.finite_delete(), @iterate.in_numseg(), @sets.in_delete()]))
  let t99 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@prime.divides_nsum()), t97), t98), @tactics.strip_tac), @tactics.all_tac])
  let t96 = @tactics.repeat_tac(@tactics.conj_tac)
  let t95 = @tactics.exists_tac(@term_syntax.parse_term("EXP(2, (i : Num) + 1)"))
  let t93 = @term_syntax.parse_term("∀ p : Num, divides(p, (r : Num)) && divides(p, (n : Num)) && !divides(p, (m : Num)) → !divides(r, m + n)")
  let t94 = @tactics.match_mp_tac(@bool.eqt_elim(@equal.thenc(@simp.rewrite_conv(@list.List([@theorems.imp_conj(), @class.contrapos_thm()])), fn(x92 : @kernel.Term) -> @kernel.Thm raise {
    @bool.eqt_intro(@int.number_rule(x92))
  })(t93)))
  let t91 = @simp.abbrev_tac(@term_syntax.parse_term("(i : Num) == index(2, nproduct(DELETE(op_dot_dot((m : Num), (n : Num)), (k : Num)), (j : Num) => j))"))
  let t90 = @tactics.disch_then(fn(x89 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x86 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s87 = @tactics.subst1_tac(x86)
      fn(x88 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s87(x88)
      }
    })(@equal.sym(x89))
  })
  let t85 = @simp.asm_rewrite_tac(@list.List([@iterate.in_numseg(), @iterate.finite_numseg()]))
  let t82 = @term_syntax.parse_term("(k : Num)")
  let t83 = @term_syntax.parse_term("op_dot_dot((m : Num), (n : Num))")
  let t84 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(i : Num) => nproduct(DELETE(op_dot_dot((m : Num), (n : Num)), i), (j : Num) => j)"), t83, t82]), @iterate.nsum_delete()))
  let t81 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(k : Num)"))(@tactics.strip_assume_tac))
  let t80 = @simp.asm_rewrite_tac(@list.List([@iterate.in_numseg()]))
  let t78 = @term_syntax.parse_term("(n : Num)")
  let t79 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(m : Num)"), t78]), numseg_maximal_index_2()))
  let t77 = @simp.simp_tac(@list.List([@products.nproduct_eq_0(), @iterate.finite_numseg(), @iterate.in_numseg(), @class.de_morgan_thm()]))
  let t75 = @equal.gsym(@iterate.real_of_num_sum())
  let t76 = @simp.simp_tac(@list.List([@equal.gsym(@products.real_of_num_nproduct()), @iterate.finite_numseg(), t75, @sets.finite_delete(), @floor.integer_div()]))
  let t74 = @simp.asm_simp_tac(@list.List([lemma]))
  let t72 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("inv((x : Real)) == real_of_num(1) / x")), @floor.integer_div(), @int.divides_one()]))
  let t73 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@iterate.sum_sing_numseg()])), t72), @int.asm_arith_tac), @tactics.all_tac])
  let t71 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == (m : Num)"))
  let t156 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t71), t73), t74), t76), t77), @tactics.conj_tac), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t79), t80), t81), t84), t85), t90), t91), t94), t95), t96), t99), t100), t101), t155)
  noninteger_harmonic_c.set(@tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, 1 <= m && 1 < n && m <= n → !integer(sum(op_dot_dot(m, n), (k : Num) => inv(real_of_num(k))))"), t156))
}

///|
let noninteger_harmonic_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NONINTEGER_HARMONIC")

///|
/// `NONINTEGER_HARMONIC`
pub fn noninteger_harmonic() -> @kernel.Thm {
  noninteger_harmonic_c.get()
}

///|
fn load_steps() -> Unit raise {
  step_1()
  step_2()
}

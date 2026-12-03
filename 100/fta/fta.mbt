// Translated from upstream 100/fta.ml; edit this file directly.

///|
/// 100/fta.ml:7
fn step_1() -> Unit raise {
  @realax.prioritize_num(())
}

///|
/// nproduct
fn step_2() -> Unit raise {
  nproduct_c.set(@pair.new_definition(@term_syntax.parse_term("(nproduct : ((_) -> Bool, (_) -> Num) -> Num) == (iterate : ((Num, Num) -> Num, (_) -> Bool, (_) -> Num) -> Num)(op_star)")))
}

///|
let nproduct_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("nproduct")

///|
/// `nproduct`
pub fn nproduct() -> @kernel.Thm {
  nproduct_c.get()
}

///|
/// NPRODUCT_CLAUSES
fn step_3() -> Unit raise {
  let t3 = @simp.rewrite_tac(@list.List([@iterate.monoidal_mul()]))
  let t2 = @tactics.match_mp_tac(@iterate.iterate_clauses())
  let t1 = @simp.once_rewrite_tac(@list.List([@theorems.swap_forall_thm()]))
  let t4 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([nproduct(), @equal.gsym(@iterate.neutral_mul())])), t1), t2), t3)
  nproduct_clauses_c.set(@tactics.prove(@term_syntax.parse_term("(∀ f : (_) -> Num, nproduct(EMPTY, f) == 1) && (∀ x : _, ∀ f : (_) -> Num, ∀ s : (_) -> Bool, FINITE(s) → nproduct(INSERT(x, s), f) == (if IN(x, s) { nproduct(s, f) } else { f(x) * nproduct(s, f) }))"), t4))
}

///|
let nproduct_clauses_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NPRODUCT_CLAUSES")

///|
/// `NPRODUCT_CLAUSES`
pub fn nproduct_clauses() -> @kernel.Thm {
  nproduct_clauses_c.get()
}

///|
/// NPRODUCT_EQ_1_EQ
fn step_4() -> Unit raise {
  let t7 = @meson.asm_meson_tac(@list.List([]))
  let t6 = @simp.asm_simp_tac(@list.List([nproduct_clauses(), @sets.in_insert(), @arith.mult_eq_1(), @sets.not_in_empty()]))
  let t5 = @tactics.match_mp_tac(@sets.finite_induct_strong())
  let t8 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.imp_conj(), @theorems.right_forall_imp_thm()])), t5), t6), t7)
  nproduct_eq_1_eq_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : (_) -> Bool, ∀ f : (_) -> Num, FINITE(s) → (nproduct(s, f) == 1) == (∀ x : _, IN(x, s) → f(x) == 1)"), t8))
}

///|
let nproduct_eq_1_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NPRODUCT_EQ_1_EQ")

///|
/// `NPRODUCT_EQ_1_EQ`
pub fn nproduct_eq_1_eq() -> @kernel.Thm {
  nproduct_eq_1_eq_c.get()
}

///|
/// NPRODUCT_SPLITOFF
fn step_5() -> Unit raise {
  let t25 = @sets.set_tac(@list.List([]))
  let t24 = @tactics.repeat_tac(@tactics.pop_assum(fn(x21 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s22 = @tactics.mp_tac(x21)
    fn(x23 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s22(x23)
    }
  }))
  let t20 = @tactics.subgoal_then(@term_syntax.parse_term("(s : (A) -> Bool) == INSERT((x : A), DELETE(s, x))"), fn(x10 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x10
    let t19 = @simp.asm_simp_tac(@list.List([nproduct_clauses(), @sets.finite_delete(), @sets.in_delete()]))
    @tactics.then_tac(@simp.gen_rewrite_tac(fn(x18 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x12 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s13 = @equal.land_conv(x12)
        fn(x14 : @kernel.Term) -> @kernel.Thm raise {
          s13(x14)
        }
      })((fn(x15 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s16 = @equal.land_conv(x15)
        fn(x17 : @kernel.Term) -> @kernel.Thm raise {
          s16(x17)
        }
      })(x18))
    }, @list.List([th])), t19)
  })
  let t9 = @simp.asm_simp_tac(@list.List([@arith.mult_clauses(), @sets.set_rule(@term_syntax.parse_term("!IN((x : _), (s : (_) -> Bool)) → DELETE(s, x) == s"))]))
  let t26 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), @class.cond_cases_tac), t9), t20), t24), t25)
  nproduct_splitoff_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : A, ∀ f : (A) -> Num, ∀ s : (A) -> Bool, FINITE(s) → nproduct(s, f) == (if IN(x, s) { f(x) } else { 1 }) * nproduct(DELETE(s, x), f)"), t26))
}

///|
let nproduct_splitoff_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NPRODUCT_SPLITOFF")

///|
/// `NPRODUCT_SPLITOFF`
pub fn nproduct_splitoff() -> @kernel.Thm {
  nproduct_splitoff_c.get()
}

///|
/// NPRODUCT_SPLITOFF_HACK
fn step_6() -> Unit raise {
  let t27 = @meson.meson_tac(@list.List([nproduct_splitoff()]))
  let t28 = @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t27)
  nproduct_splitoff_hack_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : A, ∀ f : (A) -> Num, ∀ s : (A) -> Bool, nproduct(s, f) == (if FINITE(s) { (if IN(x, s) { f(x) } else { 1 }) * nproduct(DELETE(s, x), f) } else { nproduct(s, f) })"), t28))
}

///|
let nproduct_splitoff_hack_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NPRODUCT_SPLITOFF_HACK")

///|
/// `NPRODUCT_SPLITOFF_HACK`
pub fn nproduct_splitoff_hack() -> @kernel.Thm {
  nproduct_splitoff_hack_c.get()
}

///|
/// NPRODUCT_EQ
fn step_7() -> Unit raise {
  let t31 = @simp.simp_tac(@list.List([nproduct_clauses(), @sets.in_insert()]))
  let t30 = @tactics.match_mp_tac(@sets.finite_induct_strong())
  let t29 = @simp.rewrite_tac(@list.List([@theorems.imp_conj()]))
  let t32 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), t29), t30), t31)
  nproduct_eq_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : (_) -> Num, ∀ g : (_) -> Num, ∀ s : (_) -> Bool, FINITE(s) && (∀ x : _, IN(x, s) → f(x) == g(x)) → nproduct(s, f) == nproduct(s, g)"), t32))
}

///|
let nproduct_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NPRODUCT_EQ")

///|
/// `NPRODUCT_EQ`
pub fn nproduct_eq() -> @kernel.Thm {
  nproduct_eq_c.get()
}

///|
/// NPRODUCT_EQ_GEN
fn step_8() -> Unit raise {
  let t33 = @meson.meson_tac(@list.List([nproduct_eq()]))
  nproduct_eq_gen_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : (_) -> Num, ∀ g : (_) -> Num, ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, FINITE(s) && s == t && (∀ x : _, IN(x, s) → f(x) == g(x)) → nproduct(s, f) == nproduct(t, g)"), t33))
}

///|
let nproduct_eq_gen_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NPRODUCT_EQ_GEN")

///|
/// `NPRODUCT_EQ_GEN`
pub fn nproduct_eq_gen() -> @kernel.Thm {
  nproduct_eq_gen_c.get()
}

///|
/// PRIME_DIVIDES_NPRODUCT
fn step_9() -> Unit raise {
  let t36 = @meson.asm_meson_tac(@list.List([@prime.prime_divprod(), @int.divides_one(), @prime.prime_1()]))
  let t35 = @simp.simp_tac(@list.List([nproduct_clauses(), @sets.in_insert(), @sets.not_in_empty()]))
  let t34 = @tactics.match_mp_tac(@sets.finite_induct_strong())
  let t37 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@theorems.imp_conj(), @theorems.right_forall_imp_thm()]))), @tactics.disch_tac), t34), t35), t36)
  prime_divides_nproduct_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ s : (_) -> Bool, ∀ f : (_) -> Num, prime(p) && FINITE(s) && divides(p, nproduct(s, f)) → (∃ x : _, IN(x, s) && divides(p, f(x)))"), t37))
}

///|
let prime_divides_nproduct_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PRIME_DIVIDES_NPRODUCT")

///|
/// `PRIME_DIVIDES_NPRODUCT`
pub fn prime_divides_nproduct() -> @kernel.Thm {
  prime_divides_nproduct_c.get()
}

///|
/// NPRODUCT_CANCEL_PRIME
fn step_10() -> Unit raise {
  let t56 = @meson.asm_meson_tac(@list.List([@prime.prime_1(), @int.prime(), @prime.prime_divexp()]))
  let t55 = @simp.rewrite_tac(@list.List([@sets.in_delete()]))
  let t54 = @list.List([@meson.asm_meson_tac(@list.List([@int.divides(), @sets.finite_delete()])), @tactics.all_tac])
  let t51 = @term_syntax.parse_term("(p : Num) => EXP(p, (f : (Num) -> Num)(p))")
  let t52 = @term_syntax.parse_term("DELETE((s : (Num) -> Bool), (p : Num))")
  let t53 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Num)"), t52, t51]), prime_divides_nproduct()))
  let t50 = @tactics.repeat_tac(@tactics.strip_tac)
  let t49 = @simp.rewrite_tac(@list.List([@arith.exp(), @arith.mult_clauses()]))
  let t48 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@class.contrapos_thm())]))
  let t46 = @meson.meson_tac(@list.List([@prime.prime_0()]))
  let t45 = @simp.rewrite_tac(@list.List([@arith.suc_sub1(), @arith.exp(), @equal.gsym(@arith.mult_assoc()), @arith.eq_mult_lcancel()]))
  let t43 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("!((j : Num) == 0) → j == SUC(j - 1)")))
  let t47 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x44 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x40 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s41 = @tactics.subst1_tac(x40)
      fn(x42 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s41(x42)
      }
    })(t43(x44))
  }), t45), t46)])
  let t39 = @simp.asm_rewrite_tac(@list.List([]))
  let t38 = @class.asm_cases_tac(@term_syntax.parse_term("(j : Num) == 0"))
  let t57 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t38), t39), t47), t48), t49), t50), t53), @tactics.ants_tac), t54), t55), t56)
  nproduct_cancel_prime_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : (Num) -> Bool, ∀ p : Num, ∀ m : Num, ∀ f : (Num) -> Num, ∀ j : Num, EXP(p, j) * nproduct(DELETE(s, p), (p : Num) => EXP(p, f(p))) == p * m → prime(p) && FINITE(s) && (∀ x : Num, IN(x, s) → prime(x)) → !(j == 0) && EXP(p, j - 1) * nproduct(DELETE(s, p), (p : Num) => EXP(p, f(p))) == m"), t57))
}

///|
let nproduct_cancel_prime_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NPRODUCT_CANCEL_PRIME")

///|
/// `NPRODUCT_CANCEL_PRIME`
pub fn nproduct_cancel_prime() -> @kernel.Thm {
  nproduct_cancel_prime_c.get()
}

///|
/// FTA
fn step_11() -> Unit raise {
  let t184 = @simp.simp_tac(@list.List([@sets.in_delete(), @sets.in_elim_thm()]))
  let t183 = @simp.asm_rewrite_tac(@list.List([@sets.finite_delete()]))
  let t182 = @tactics.match_mp_tac(nproduct_eq_gen())
  let t185 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x180 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_3 = x180
    @tactics.then_tac(@tactics.subst1_tac(@equal.sym(th_3)), @tactics.ap_term_tac)
  }), t182), t183), t184)
  let t186 = @meson.asm_meson_tac(@list.List([@arith.sub_0()]))
  let t179 = @simp.asm_rewrite_tac(@list.List([@sets.subset(), @sets.in_elim_thm()]))
  let t178 = @tactics.exists_tac(@term_syntax.parse_term("{(p : Num) | !((k : (Num) -> Num)(p) == 0)}"))
  let t187 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.finite_subset()), t178), t179), @int.arith_tac)
  let t177 = @simp.simp_tac(@list.List([@sets.in_delete(), @sets.in_elim_thm()]))
  let t176 = @simp.asm_rewrite_tac(@list.List([@sets.finite_delete()]))
  let t175 = @tactics.match_mp_tac(nproduct_eq_gen())
  let t188 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x173 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_2 = x173
    @tactics.then_tac(@tactics.subst1_tac(@equal.sym(th_2)), @tactics.ap_term_tac)
  }), t175), t176), t177)
  let t189 = @meson.asm_meson_tac(@list.List([@arith.sub_0()]))
  let t172 = @simp.asm_rewrite_tac(@list.List([@sets.subset(), @sets.in_elim_thm()]))
  let t171 = @tactics.exists_tac(@term_syntax.parse_term("{(p : Num) | !((j : (Num) -> Num)(p) == 0)}"))
  let t190 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.finite_subset()), t171), t172), @int.arith_tac), t189, t188, t187, t186, t185])
  let t170 = @tactics.repeat_tac(@tactics.conj_tac)
  let t169 = @simp.once_rewrite_tac(@list.List([@class.cond_rator()]))
  let t168 = @simp.once_rewrite_tac(@list.List([@class.cond_rand()]))
  let t165 = @term_syntax.parse_term("!((k : (Num) -> Num)((p : Num)) == 0)")
  let t166 = @tactics.map_every(fn(x162 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s163 = @tactics.undisch_tac(x162)
    fn(x164 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s163(x164)
    }
  }, @list.List([@term_syntax.parse_term("!((j : (Num) -> Num)((p : Num)) == 0)"), t165]))
  let t161 = @simp.asm_rewrite_tac(@list.List([]))
  let t167 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.mono_forall()), @tactics.gen_tac), @class.cond_cases_tac), t161), t166), @int.arith_tac)])
  let t160 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("∀ j : (_) -> Num, ∀ k : (_) -> Num, DELETE({(q : _) | !((if q == (p : _) { j(q) } else { k(q) }) == 0)}, p) == DELETE({(q : _) | !(k(q) == 0)}, p)"))]))
  let t159 = @simp.asm_rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t156 = @drule.match_mp(nproduct_cancel_prime())
  let t158 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x157 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x153 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s154 = @tactics.mp_tac(x153)
      fn(x155 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s154(x155)
      }
    })(t156(x157))
  }))
  let t152 = @simp.rewrite_tac(@list.List([]))
  let t147 = @term_syntax.parse_term("(i : Num) => if i == (p : Num) { (k : (Num) -> Num)(i) - 1 } else { k(i) }")
  let t148 = @list.List([@term_syntax.parse_term("(i : Num) => if i == (p : Num) { (j : (Num) -> Num)(i) - 1 } else { j(i) }"), t147])
  let t151 = @tactics.first_x_assum(fn(x150 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x144 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s145 = @tactics.mp_tac(x144)
      fn(x146 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s145(x146)
      }
    })(((x149 : @kernel.Thm) => @bool.specl(t148, x149))(x150))
  })
  let t142 = @term_syntax.parse_term("(k : (Num) -> Num)")
  let t143 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(j : (Num) -> Num)"), t142]))
  let t141 = @simp.rewrite_tac(@list.List([@class.fun_eq_thm()]))
  let t140 = @simp.rewrite_tac(@list.List([@meson.meson(@list.List([@arith.exp()]), @term_syntax.parse_term("(if !((x : Num) == 0) { EXP((p : Num), x) } else { 1 }) == EXP(p, x)"))]))
  let t139 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t138 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((p : Bool) && (q : Bool) && (if p { (x : _) } else { (y : _) }) == (z : _)) == (p && q && x == z)"))]))
  let t137 = @tactics.disch_then(fn(x135 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x135
    @simp.once_rewrite_tac(@list.List([th_1]))
  })
  let t134 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(p : Num)"), nproduct_splitoff_hack()))
  let t132 = @meson.meson_tac(@list.List([]))
  let t131 = @simp.rewrite_tac(@list.List([@arith.add_eq_0(), @calc_num.arith()]))
  let t130 = @simp.once_rewrite_tac(@list.List([@class.cond_rator()]))
  let t129 = @simp.once_rewrite_tac(@list.List([@class.cond_rand()]))
  let t128 = @simp.asm_simp_tac(@list.List([@sets.finite_delete(), @sets.in_delete(), @sets.extension(), @sets.in_elim_thm()]))
  let t127 = @tactics.rule_assum_tac(@simp.simp_rule(@list.List([])))
  let t126 = @tactics.match_mp_tac(nproduct_eq_gen())
  let t124 = @simp.asm_rewrite_tac(@list.List([@arith.exp_add(), @arith.exp_1(), @arith.exp(), @arith.mult_ac()]))
  let t125 = @list.List([@tactics.then_tac(@class.asm_cases_tac(@term_syntax.parse_term("(i : (Num) -> Num)((p : Num)) == 0")), t124), @tactics.all_tac])
  let t123 = @simp.rewrite_tac(@list.List([@arith.mult_assoc()]))
  let t122 = @simp.asm_rewrite_tac(@list.List([@sets.in_elim_thm(), @arith.add_eq_0(), @calc_num.arith()]))
  let t121 = @tactics.disch_then(fn(x119 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x119
    @simp.once_rewrite_tac(@list.List([th]))
  })
  let t118 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(p : Num)"), nproduct_splitoff_hack()))
  let t117 = @tactics.first_x_assum(fn(x116 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x113 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s114 = @tactics.subst_all_tac(x113)
      fn(x115 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s114(x115)
      }
    })(@equal.sym(x116))
  })
  let t112 = @list.List([@meson.asm_meson_tac(@list.List([@arith.add_eq_0(), @calc_num.arith_eq()])), @tactics.all_tac])
  let t111 = @simp.asm_rewrite_tac(@list.List([]))
  let t109 = @meson.meson_tac(@list.List([]))
  let t108 = @simp.asm_simp_tac(@list.List([@sets.subset(), @sets.finite_insert(), @sets.in_insert(), @sets.in_elim_thm()]))
  let t107 = @tactics.exists_tac(@term_syntax.parse_term("INSERT((p : Num), {(p : Num) | !((i : (Num) -> Num)(p) == 0)})"))
  let t110 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.finite_subset()), t107), t108), t109), @tactics.all_tac])
  let t106 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(a : Bool) && (a → (b : Bool)) → a && b")))
  let t105 = @simp.asm_rewrite_tac(@list.List([]))
  let t104 = @tactics.exists_tac(@term_syntax.parse_term("(q : Num) => if q == (p : Num) { (i : (Num) -> Num)(q) + 1 } else { i(q) }"))
  let t133 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(i : (Num) -> Num)"))(@tactics.strip_assume_tac)), t104), t105), t106), @tactics.conj_tac), t110), @tactics.disch_tac), @tactics.conj_tac), t111), t112), t117), t118), t121), t122), t123), @tactics.binop_tac), t125), t126), t127), t128), t129), t130), t131), t132), @tactics.all_tac])
  let t103 = @tactics.match_mp_tac(@theorems.mono_and())
  let t102 = @simp.asm_rewrite_tac(@list.List([]))
  let t101 = @tactics.first_x_assum(@tactics.conjuncts_then(fn(x98 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s99 = @tactics.assume_tac(x98)
    fn(x100 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s99(x100)
    }
  }))
  let t97 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@arith.mult_eq_0(), @class.de_morgan_thm()])))
  let t96 = @list.List([@meson.asm_meson_tac(@list.List([@prime.prime_factor_lt()])), @tactics.all_tac])
  let t92 = @term_syntax.parse_term("(m : Num)")
  let t95 = @tactics.first_x_assum(fn(x94 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x89 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s90 = @tactics.mp_tac(x89)
      fn(x91 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s90(x91)
      }
    })(((x93 : @kernel.Thm) => @bool.spec(t92, x93))(x94))
  })
  let t88 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x82 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s83 = @tactics.assume_tac(x82)
    fn(x84 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s83(x84)
    }
  }, fn(x85 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s86 = @tactics.subst_all_tac(x85)
    fn(x87 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s86(x87)
    }
  }))
  let t80 = @term_syntax.parse_term("(m : Num)")
  let t81 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(p : Num)"), t80]))
  let t79 = @simp.rewrite_tac(@list.List([@int.divides(), @theorems.right_and_exists_thm(), @theorems.left_imp_exists_thm()]))
  let t76 = @drule.match_mp(@prime.prime_factor())
  let t78 = @tactics.first_x_assum(fn(x77 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x73 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s74 = @tactics.mp_tac(x73)
      fn(x75 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s74(x75)
      }
    })(t76(x77))
  })
  let t69 = @meson.asm_meson_tac(@list.List([@prime.prime_1()]))
  let t68 = @simp.asm_rewrite_tac(@list.List([]))
  let t67 = @class.asm_cases_tac(@term_syntax.parse_term("(q : Num) == 1"))
  let t66 = @tactics.x_gen_tac(@term_syntax.parse_term("(q : Num)"))
  let t70 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t66), t67), t68), t69)
  let t65 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(p : _) | false} == {}")), @sets.finite_rules()]))
  let t71 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(n : Num) => 0")), t65), t70])
  let t64 = @simp.rewrite_tac(@list.List([@class.fun_eq_thm(), @class.not_imp(), @equal.gsym(@theorems.conj_assoc())]))
  let t63 = @simp.simp_tac(@list.List([nproduct_eq_1_eq(), @arith.exp_eq_1(), @sets.in_elim_thm()]))
  let t72 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool)) == !(a → !b)"))])), t63), t64), @tactics.conj_tac), t71), @tactics.all_tac])
  let t62 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 1"))
  let t61 = @tactics.repeat_tac(@tactics.disch_tac)
  let t60 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t59 = @tactics.match_mp_tac(@arith.num_wf())
  let t58 = @simp.rewrite_tac(@list.List([@theorems.exists_unique_thm()]))
  let t191 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((n : Num) == nproduct((s : (_) -> Bool), (f : (_) -> Num))) == (nproduct(s, f) == n)"))])), t58), t59), t60), t61), t62), t72), t78), t79), t81), t88), t95), @tactics.ants_tac), t96), t97), t101), t102), t103), @tactics.conj_tac), t133), t134), t137), t138), t139), t140), t141), @tactics.disch_tac), t143), @tactics.strip_tac), t151), t152), t158), t159), @tactics.strip_tac), @tactics.strip_tac), t160), @tactics.ants_tac), t167), t168), t169), t170), t190)
  fta_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, !(n == 0) → existsunique((i : (Num) -> Num) => FINITE({(p : Num) | !(i(p) == 0)}) && (∀ p : Num, !(i(p) == 0) → prime(p)) && n == nproduct({(p : Num) | !(i(p) == 0)}, (p : Num) => EXP(p, i(p))))"), t191))
}

///|
let fta_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FTA")

///|
/// `FTA`
pub fn fta() -> @kernel.Thm {
  fta_c.get()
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
}

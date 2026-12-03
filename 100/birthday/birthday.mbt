// Translated from upstream 100/birthday.ml; edit this file directly.

///|
/// 100/birthday.ml:5
fn step_1() -> Unit raise {
  @realax.prioritize_num(())
}

///|
/// 100/birthday.ml:11
fn step_2() -> Unit {
  @printer.parse_as_infix("-->", (13L, "right"))
}

///|
/// funspace
fn step_3() -> Unit raise {
  funspace_c.set(@pair.new_definition(@term_syntax.parse_term("(op_minus_minus_gt : ((A) -> Bool, (B) -> Bool, (A) -> B) -> Bool)((s : (A) -> Bool), (t : (B) -> Bool)) == {(f : (A) -> B) | (∀ x : A, IN(x, s) → IN(f(x), t)) && (∀ x : A, !IN(x, s) → f(x) == select((y : B) => true))}")))
}

///|
let funspace_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("funspace")

///|
/// `funspace`
pub fn funspace() -> @kernel.Thm {
  funspace_c.get()
}

///|
/// FUNSPACE_EMPTY
fn step_4() -> Unit raise {
  let t1 = @simp.rewrite_tac(@list.List([@class.fun_eq_thm()]))
  let t2 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_sing(), funspace(), @sets.in_elim_thm(), @sets.not_in_empty()])), t1)
  funspace_empty_c.set(@tactics.prove(@term_syntax.parse_term("op_minus_minus_gt(EMPTY, (t : (_) -> Bool)) == INSERT((x : _) => select((y : _) => true), EMPTY)"), t2))
}

///|
let funspace_empty_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FUNSPACE_EMPTY")

///|
/// `FUNSPACE_EMPTY`
pub fn funspace_empty() -> @kernel.Thm {
  funspace_empty_c.get()
}

///|
/// HAS_SIZE_FUNSPACE
fn step_5() -> Unit raise {
  let t57 = @meson.asm_meson_tac(@list.List([]))
  let t56 = @tactics.match_mp_tac(@sets.has_size_product())
  let t55 = @simp.asm_simp_tac(@list.List([@sets.card_clauses(), @arith.exp()]))
  let t54 = @tactics.first_x_assum(fn(x53 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x50 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s51 = @tactics.subst_all_tac(x50)
      fn(x52 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s51(x52)
      }
    })(@equal.sym(x53))
  })
  let t48 = @meson.asm_meson_tac(@list.List([]))
  let t47 = @class.asm_cases_tac(@term_syntax.parse_term("(u : A) == (x : A)"))
  let t46 = @tactics.x_gen_tac(@term_syntax.parse_term("(u : A)"))
  let t45 = @list.List([@meson.asm_meson_tac(@list.List([@sets.in_insert()])), @tactics.all_tac])
  let t44 = @tactics.repeat_tac(@tactics.gen_tac)
  let t43 = @simp.rewrite_tac(@list.List([@class.fun_eq_thm(), funspace(), @sets.in_elim_thm()]))
  let t42 = @simp.rewrite_tac(@list.List([@theorems.right_exists_and_thm(), @theorems.unwind_thm1()]))
  let t41 = @simp.rewrite_tac(@list.List([@pair.pair_eq(), @pair.exists_pair_thm(), @equal.gsym(@theorems.conj_assoc())]))
  let t40 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) && (b : Bool)) && (d : Bool)) == (d && a && b)"))]))
  let t39 = @tactics.conv_tac(@equal.once_depth_conv(@pair.gen_beta_conv))
  let t49 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@pair.forall_pair_thm(), @sets.in_elim_thm()])), t39), t40), t41), t42), t43), t44), @tactics.strip_tac), @tactics.conj_tac), t45), t46), t47), t48), @tactics.all_tac])
  let t38 = @tactics.match_mp_tac(@sets.has_size_image_inj())
  let t34 = @meson.asm_meson_tac(@list.List([@sets.in_insert()]))
  let t33 = @tactics.first_x_assum(fn(x30 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s31 = @tactics.subst_all_tac(x30)
    fn(x32 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s31(x32)
    }
  })
  let t28 = @term_syntax.parse_term("(g : (A) -> B)")
  let t29 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(y : B)"), t28]))
  let t35 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.left_imp_exists_thm()])), t29), @tactics.strip_tac), t33), t34)
  let t27 = @meson.asm_meson_tac(@list.List([@sets.in_insert()]))
  let t26 = @simp.rewrite_tac(@list.List([@class.fun_eq_thm()]))
  let t25 = @term_syntax.parse_term("(u : A) => if u == (x : A) { select((y : B) => true) } else { (f : (A) -> B)(u) }")
  let t36 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @tactics.map_every(fn(x22 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s23 = @tactics.exists_tac(x22)
    fn(x24 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s23(x24)
    }
  }, @list.List([@term_syntax.parse_term("(f : (A) -> B)((x : A))"), t25]))), t26), t27), t35])
  let t21 = @tactics.x_gen_tac(@term_syntax.parse_term("(f : (A) -> B)"))
  let t20 = @tactics.conv_tac(@equal.once_depth_conv(@pair.gen_beta_conv))
  let t19 = @simp.rewrite_tac(@list.List([@theorems.right_exists_and_thm(), @theorems.unwind_thm1()]))
  let t18 = @simp.rewrite_tac(@list.List([@pair.pair_eq(), @pair.exists_pair_thm(), @equal.gsym(@theorems.conj_assoc())]))
  let t17 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) && (b : Bool) && (c : Bool)) && (d : Bool)) == (d && a && b && c)"))]))
  let t37 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_image(), funspace(), @sets.in_elim_thm()])), t17), t18), t19), t20), t21), @tactics.eq_tac), t36), @tactics.all_tac])
  let t16 = @tactics.subgoal_then(@term_syntax.parse_term("op_minus_minus_gt(INSERT((x : A), (s : (A) -> Bool)), (t : (B) -> Bool)) == IMAGE(GABS((f : ((B, (A) -> B), A) -> B) => ∀ y : B, ∀ g : (A) -> B, GEQ(f((y, g)), (u : A) => if u == x { y } else { g(u) })), {((y : B), (g : (A) -> B)) | IN(y, t) && IN(g, op_minus_minus_gt(s, t))})"), fn(x13 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s14 = @tactics.subst1_tac(x13)
    fn(x15 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s14(x15)
    }
  })
  let t12 = @tactics.repeat_tac(@tactics.strip_tac)
  let t11 = @simp.rewrite_tac(@list.List([@equal.gsym(@sets.has_size())]))
  let t9 = @simp.asm_rewrite_tac(@list.List([@arith.exp(), @calc_num.arith()]))
  let t8 = @tactics.disch_then(fn(x7 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.strip_assume_tac(@equal.gsym(x7))
  })
  let t6 = @tactics.repeat_tac(@tactics.gen_tac)
  let t10 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@sets.card_clauses(), @sets.finite_rules(), funspace_empty(), @sets.not_in_empty()])), t6), t8), t9), @tactics.all_tac])
  let t5 = @tactics.match_mp_tac(@sets.finite_induct_strong())
  let t4 = @simp.rewrite_tac(@list.List([@theorems.right_forall_imp_thm()]))
  let t3 = @simp.once_rewrite_tac(@list.List([@theorems.imp_conj()]))
  let t58 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.has_size(), @equal.gsym(@theorems.conj_assoc())])), t3), t4), t5), @tactics.conj_tac), t10), t11), t12), t16), t37), t38), @tactics.conj_tac), t49), t54), t55), t56), t57)
  has_size_funspace_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (B) -> Bool, ∀ m : Num, ∀ n : Num, HAS_SIZE(s, m) && HAS_SIZE(t, n) → HAS_SIZE(op_minus_minus_gt(s, t), EXP(n, m))"), t58))
}

///|
let has_size_funspace_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("HAS_SIZE_FUNSPACE")

///|
/// `HAS_SIZE_FUNSPACE`
pub fn has_size_funspace() -> @kernel.Thm {
  has_size_funspace_c.get()
}

///|
/// FACT_DIVIDES
fn step_6() -> Unit raise {
  let t63 = @meson.asm_meson_tac(@list.List([@arith.mult_ac(), @arith.mult_clauses()]))
  let t62 = @simp.rewrite_tac(@list.List([@arith.add_clauses(), @arith.fact()]))
  let t61 = @simp.simp_tac(@list.List([@theorems.left_forall_imp_thm(), @theorems.exists_refl()]))
  let t60 = @simp.once_rewrite_tac(@list.List([@theorems.swap_forall_thm()]))
  let t59 = @tactics.x_gen_tac(@term_syntax.parse_term("(m : Num)"))
  let t64 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.le_exists(), @theorems.left_imp_exists_thm()])), t59), t60), t61), @nums.induct_tac), t62), t63)
  fact_divides_c.set(@tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, m <= n → (∃ d : Num, FACT(n) == d * FACT(m))"), t64))
}

///|
let fact_divides_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FACT_DIVIDES")

///|
/// `FACT_DIVIDES`
pub fn fact_divides() -> @kernel.Thm {
  fact_divides_c.get()
}

///|
/// FACT_DIV_MULT
fn step_7() -> Unit raise {
  let t81 = @simp.asm_simp_tac(@list.List([@arith.div_mult(), @equal.gsym(@arith.lt_nz()), @arith.fact_lt()]))
  let t80 = @simp.gen_rewrite_tac(fn(x79 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x75 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x69 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s70 = @equal.rand_conv(x69)
        fn(x71 : @kernel.Term) -> @kernel.Thm raise {
          s70(x71)
        }
      })((fn(x72 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s73 = @equal.land_conv(x72)
        fn(x74 : @kernel.Term) -> @kernel.Thm raise {
          s73(x74)
        }
      })(x75))
    })((fn(x76 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s77 = @equal.once_depth_conv(x76)
      fn(x78 : @kernel.Term) -> @kernel.Thm raise {
        s77(x78)
      }
    })(x79))
  }, @list.List([@arith.mult_sym()]))
  let t68 = @simp.asm_rewrite_tac(@list.List([]))
  let t65 = @drule.match_mp(fact_divides())
  let t67 = @tactics.disch_then(fn(x66 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.strip_assume_tac(t65(x66))
  })
  let t82 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t67), t68), t80), t81)
  fact_div_mult_c.set(@tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, m <= n → FACT(n) == DIV(FACT(n), FACT(m)) * FACT(m)"), t82))
}

///|
let fact_div_mult_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FACT_DIV_MULT")

///|
/// `FACT_DIV_MULT`
pub fn fact_div_mult() -> @kernel.Thm {
  fact_div_mult_c.get()
}

///|
/// HAS_SIZE_FUNSPACE_INJECTIVE
fn step_8() -> Unit raise {
  let t160 = @simp.asm_simp_tac(@list.List([@sets.has_size(), @sets.finite_delete(), @sets.card_delete()]))
  let t159 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.has_size()])))
  let t158 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t157 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : B)"))
  let t156 = @simp.asm_rewrite_tac(@list.List([]))
  let t161 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.has_size_product_dependent()), t156), t157), @tactics.disch_tac), t158), t159), t160)
  let t155 = @tactics.match_mp_tac(fact_div_mult())
  let t154 = @simp.rewrite_tac(@list.List([@arith.add_clauses(), @arith.fact_lt(), @equal.gsym(@arith.mult_assoc())]))
  let t153 = @tactics.exists_tac(@term_syntax.parse_term("0"))
  let t152 = @tactics.match_mp_tac(@arith.div_uniq())
  let t151 = @simp.rewrite_tac(@list.List([@arith.fact(), @arith.suc_sub1()]))
  let t149 = @term_syntax.parse_term("(n : Num)")
  let t150 = @tactics.spec_tac(@term_syntax.parse_term("(n : Num)"), t149)
  let t148 = @tactics.undisch_tac(@term_syntax.parse_term("!((n : Num) == 0)"))
  let t147 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(n : Num) - SUC((m : Num)) == n - 1 - m"))]))
  let t146 = @simp.asm_rewrite_tac(@list.List([@arith.mult_clauses()]))
  let t145 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((n : Num) == 0) → (n - 1 < (m : Num)) == (n < SUC(m))"))]))
  let t144 = @simp.asm_rewrite_tac(@list.List([@arith.mult_clauses(), @arith.lt_0()]))
  let t162 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0")), t144), t145), @class.cond_cases_tac), t146), t147), t148), t150), @nums.induct_tac), t151), @tactics.disch_tac), t152), t153), t154), @tactics.ap_term_tac), t155), @int.arith_tac), t161])
  let t143 = @tactics.subgoal_then(@term_syntax.parse_term("(if (n : Num) < SUC(CARD((s : (A) -> Bool))) { 0 } else { DIV(FACT(n), FACT(n - SUC(CARD(s)))) }) == n * (if n - 1 < CARD(s) { 0 } else { DIV(FACT(n - 1), FACT(n - 1 - CARD(s))) })"), fn(x140 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s141 = @tactics.subst1_tac(x140)
    fn(x142 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s141(x142)
    }
  })
  let t139 = @simp.asm_simp_tac(@list.List([@sets.card_clauses(), @arith.exp()]))
  let t138 = @tactics.first_x_assum(fn(x137 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x134 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s135 = @tactics.subst_all_tac(x134)
      fn(x136 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s135(x136)
      }
    })(@equal.sym(x137))
  })
  let t132 = @meson.asm_meson_tac(@list.List([]))
  let t131 = @class.asm_cases_tac(@term_syntax.parse_term("(u : A) == (x : A)"))
  let t130 = @tactics.x_gen_tac(@term_syntax.parse_term("(u : A)"))
  let t129 = @list.List([@meson.asm_meson_tac(@list.List([@sets.in_insert()])), @tactics.all_tac])
  let t128 = @tactics.repeat_tac(@tactics.gen_tac)
  let t127 = @simp.rewrite_tac(@list.List([@class.fun_eq_thm(), funspace(), @sets.in_elim_thm(), @sets.in_insert(), @sets.in_delete()]))
  let t126 = @simp.rewrite_tac(@list.List([@theorems.right_exists_and_thm(), @theorems.unwind_thm1()]))
  let t125 = @simp.rewrite_tac(@list.List([@pair.pair_eq(), @pair.exists_pair_thm(), @equal.gsym(@theorems.conj_assoc())]))
  let t124 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) && (b : Bool)) && (d : Bool)) == (d && a && b)"))]))
  let t123 = @tactics.conv_tac(@equal.once_depth_conv(@pair.gen_beta_conv))
  let t133 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@pair.forall_pair_thm(), @sets.in_elim_thm()])), t123), t124), t125), t126), t127), t128), @tactics.strip_tac), @tactics.conj_tac), t129), t130), t131), t132), @tactics.all_tac])
  let t122 = @tactics.match_mp_tac(@sets.has_size_image_inj())
  let t118 = @meson.asm_meson_tac(@list.List([]))
  let t117 = @tactics.first_x_assum(fn(x114 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s115 = @tactics.subst_all_tac(x114)
    fn(x116 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s115(x116)
    }
  })
  let t112 = @term_syntax.parse_term("(g : (A) -> B)")
  let t113 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(y : B)"), t112]))
  let t119 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_insert(), @sets.in_delete(), @theorems.left_imp_exists_thm()])), t113), @tactics.strip_tac), t117), t118)
  let t111 = @meson.asm_meson_tac(@list.List([]))
  let t110 = @simp.rewrite_tac(@list.List([@class.fun_eq_thm()]))
  let t108 = @term_syntax.parse_term("(u : A) => if u == (x : A) { select((y : B) => true) } else { (f : (A) -> B)(u) }")
  let t109 = @tactics.map_every(fn(x105 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s106 = @tactics.exists_tac(x105)
    fn(x107 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s106(x107)
    }
  }, @list.List([@term_syntax.parse_term("(f : (A) -> B)((x : A))"), t108]))
  let t120 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_insert(), @sets.in_delete()])), @tactics.strip_tac), t109), t110), t111), t119])
  let t104 = @tactics.x_gen_tac(@term_syntax.parse_term("(f : (A) -> B)"))
  let t103 = @tactics.conv_tac(@equal.once_depth_conv(@pair.gen_beta_conv))
  let t102 = @simp.rewrite_tac(@list.List([@theorems.right_exists_and_thm(), @theorems.unwind_thm1()]))
  let t101 = @simp.rewrite_tac(@list.List([@pair.pair_eq(), @pair.exists_pair_thm(), @equal.gsym(@theorems.conj_assoc())]))
  let t100 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) && (b : Bool) && (c : Bool)) && (d : Bool)) == (d && a && b && c)"))]))
  let t121 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_image(), funspace(), @sets.in_elim_thm()])), t100), t101), t102), t103), t104), @tactics.eq_tac), t120), @tactics.all_tac])
  let t99 = @tactics.subgoal_then(@term_syntax.parse_term("{(f : (A) -> B) | IN(f, op_minus_minus_gt(INSERT((x : A), (s : (A) -> Bool)), (t : (B) -> Bool))) && (∀ u : A, ∀ v : A, IN(u, INSERT(x, s)) && IN(v, INSERT(x, s)) && f(u) == f(v) → u == v)} == IMAGE(GABS((f : ((B, (A) -> B), A) -> B) => ∀ y : B, ∀ g : (A) -> B, GEQ(f((y, g)), (u : A) => if u == x { y } else { g(u) })), {((y : B), (g : (A) -> B)) | IN(y, t) && IN(g, {(f : (A) -> B) | IN(f, op_minus_minus_gt(s, DELETE(t, y))) && (∀ u : A, ∀ v : A, IN(u, s) && IN(v, s) && f(u) == f(v) → u == v)})})"), fn(x96 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s97 = @tactics.subst1_tac(x96)
    fn(x98 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s97(x98)
    }
  })
  let t95 = @tactics.repeat_tac(@tactics.strip_tac)
  let t94 = @simp.rewrite_tac(@list.List([@equal.gsym(@sets.has_size())]))
  let t92 = @simp.rewrite_tac(@list.List([@calc_num.arith()]))
  let t91 = @simp.simp_tac(@list.List([@sets.not_in_empty(), @arith.lt(), @arith.sub_0(), @arith.div_refl(), @equal.gsym(@arith.lt_nz()), @arith.fact_lt()]))
  let t90 = @simp.asm_simp_tac(@list.List([@sets.finite_rules(), @sets.card_clauses(), @arith.fact()]))
  let t89 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(x : _) | IN(x, (s : (_) -> Bool))} == s"))]))
  let t88 = @tactics.disch_then(fn(x87 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.strip_assume_tac(@equal.gsym(x87))
  })
  let t86 = @tactics.repeat_tac(@tactics.gen_tac)
  let t93 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@sets.card_clauses(), @sets.finite_rules(), funspace_empty(), @sets.not_in_empty()])), t86), t88), t89), t90), t91), t92), @tactics.all_tac])
  let t85 = @tactics.match_mp_tac(@sets.finite_induct_strong())
  let t84 = @simp.rewrite_tac(@list.List([@theorems.right_forall_imp_thm()]))
  let t83 = @simp.once_rewrite_tac(@list.List([@theorems.imp_conj()]))
  let t163 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.has_size(), @equal.gsym(@theorems.conj_assoc())])), t83), t84), t85), @tactics.conj_tac), t93), t94), t95), t99), t121), t122), @tactics.conj_tac), t133), t138), t139), t143), t162)
  has_size_funspace_injective_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (B) -> Bool, ∀ m : Num, ∀ n : Num, HAS_SIZE(s, m) && HAS_SIZE(t, n) → HAS_SIZE({(f : (A) -> B) | IN(f, op_minus_minus_gt(s, t)) && (∀ x : A, ∀ y : A, IN(x, s) && IN(y, s) && f(x) == f(y) → x == y)}, if n < m { 0 } else { DIV(FACT(n), FACT(n - m)) })"), t163))
}

///|
let has_size_funspace_injective_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("HAS_SIZE_FUNSPACE_INJECTIVE")

///|
/// `HAS_SIZE_FUNSPACE_INJECTIVE`
pub fn has_size_funspace_injective() -> @kernel.Thm {
  has_size_funspace_injective_c.get()
}

///|
/// HAS_SIZE_DIFF
fn step_9() -> Unit raise {
  let t202 = @simp.asm_simp_tac(@list.List([@sets.card_union(), @sets.finite_diff(), @arith.add_sub2(), @sets.set_rule(@term_syntax.parse_term("INTER((s : (_) -> Bool), DIFF((t : (_) -> Bool), s)) == EMPTY"))]))
  let t201 = @tactics.disch_then(fn(x192 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x192
    @simp.gen_rewrite_tac(fn(x200 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x194 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s195 = @equal.rand_conv(x194)
        fn(x196 : @kernel.Term) -> @kernel.Thm raise {
          s195(x196)
        }
      })((fn(x197 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s198 = @equal.once_depth_conv(x197)
        fn(x199 : @kernel.Term) -> @kernel.Thm raise {
          s198(x199)
        }
      })(x200))
    }, @list.List([th]))
  })
  let t189 = @drule.match_mp(@sets.set_rule(@term_syntax.parse_term("SUBSET((s : (_) -> Bool), (t : (_) -> Bool)) → t == UNION(s, DIFF(t, s))")))
  let t191 = @tactics.first_assum(fn(x190 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x186 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s187 = @tactics.mp_tac(x186)
      fn(x188 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s187(x188)
      }
    })(t189(x190))
  })
  let t185 = @tactics.first_x_assum(fn(x184 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x181 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s182 = @tactics.subst_all_tac(x181)
      fn(x183 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s182(x183)
      }
    })(@equal.sym(x184))
  })
  let t180 = @tactics.disch_then(fn(x179 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x176 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s177 = @tactics.subst_all_tac(x176)
      fn(x178 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s177(x178)
      }
    })(@equal.sym(x179))
  })
  let t175 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(@tactics.strip_assume_tac, fn(x172 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s173 = @tactics.mp_tac(x172)
    fn(x174 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s173(x174)
    }
  })))
  let t171 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x165 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s166 = @tactics.assume_tac(x165)
    fn(x167 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s166(x167)
    }
  }, fn(x168 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s169 = @tactics.mp_tac(x168)
    fn(x170 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s169(x170)
    }
  }))
  let t164 = @tactics.repeat_tac(@tactics.gen_tac)
  let t203 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@sets.has_size(), @sets.finite_diff()])), t164), t171), t175), t180), t185), t191), t201), t202)
  has_size_diff_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, ∀ m : Num, ∀ n : Num, SUBSET(s, t) && HAS_SIZE(s, m) && HAS_SIZE(t, n) → HAS_SIZE(DIFF(t, s), n - m)"), t203))
}

///|
let has_size_diff_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("HAS_SIZE_DIFF")

///|
/// `HAS_SIZE_DIFF`
pub fn has_size_diff() -> @kernel.Thm {
  has_size_diff_c.get()
}

///|
/// BIRTHDAY_THM
fn step_10() -> Unit raise {
  let t208 = @simp.simp_tac(@list.List([@sets.subset(), @sets.in_elim_thm()]))
  let t207 = @simp.asm_simp_tac(@list.List([has_size_funspace_injective(), has_size_funspace()]))
  let t206 = @tactics.match_mp_tac(has_size_diff())
  let t205 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(if (a : Num) <= (b : Num) { (x : Num) - (y : Num) } else { x }) == x - (if b < a { 0 } else { y })"))]))
  let t204 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(f : (A) -> B) | IN(f, op_minus_minus_gt((s : (A) -> Bool), (t : (B) -> Bool))) && (∃ x : A, ∃ y : A, IN(x, s) && IN(y, s) && !(x == y) && f(x) == f(y))} == DIFF(op_minus_minus_gt(s, t), {(f : (A) -> B) | IN(f, op_minus_minus_gt(s, t)) && (∀ x : A, ∀ y : A, IN(x, s) && IN(y, s) && f(x) == f(y) → x == y)})"))]))
  let t209 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t204), t205), t206), t207), t208)
  birthday_thm_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (B) -> Bool, ∀ m : Num, ∀ n : Num, HAS_SIZE(s, m) && HAS_SIZE(t, n) → HAS_SIZE({(f : (A) -> B) | IN(f, op_minus_minus_gt(s, t)) && (∃ x : A, ∃ y : A, IN(x, s) && IN(y, s) && !(x == y) && f(x) == f(y))}, if m <= n { EXP(n, m) - DIV(FACT(n), FACT(n - m)) } else { EXP(n, m) })"), t209))
}

///|
let birthday_thm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("BIRTHDAY_THM")

///|
/// `BIRTHDAY_THM`
pub fn birthday_thm() -> @kernel.Thm {
  birthday_thm_c.get()
}

///|
/// FACT_DIV_SIMP
fn step_11() -> Unit raise {
  let t220 = @simp.rewrite_tac(@list.List([@arith.add_clauses(), @arith.fact()]))
  let t218 = @equal.gsym(fact_div_mult())
  let t219 = @simp.simp_tac(@list.List([@equal.gsym(@arith.mult_assoc()), t218, @arith.le_add()]))
  let t217 = @simp.rewrite_tac(@list.List([@arith.fact()]))
  let t216 = @simp.rewrite_tac(@list.List([@arith.fact_lt(), @int.arith_rule(@term_syntax.parse_term("(x : Num) + 0 == x"))]))
  let t215 = @tactics.exists_tac(@term_syntax.parse_term("0"))
  let t214 = @tactics.match_mp_tac(@arith.div_uniq())
  let t213 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(m : Num) + SUC((d : Num)) - 1 == m + d")), @arith.add_sub2()]))
  let t212 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(m : Num) + SUC((d : Num)) - 1 - m == d"))]))
  let t211 = @simp.simp_tac(@list.List([@theorems.left_forall_imp_thm(), @theorems.exists_refl()]))
  let t210 = @simp.once_rewrite_tac(@list.List([@theorems.swap_forall_thm()]))
  let t221 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@arith.lt_exists(), @theorems.left_imp_exists_thm()]))), t210), t211), t212), t213), @tactics.gen_tac), t214), t215), t216), t217), t219), t220)
  fact_div_simp_c.set(@tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, m < n → DIV(FACT(n), FACT(m)) == n * DIV(FACT(n - 1), FACT(m))"), t221))
}

///|
let fact_div_simp_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FACT_DIV_SIMP")

///|
/// `FACT_DIV_SIMP`
pub fn fact_div_simp() -> @kernel.Thm {
  fact_div_simp_c.get()
}

///|
/// BIRTHDAY_THM_EXPLICIT
fn step_12() -> Unit raise {
  let t241 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t240 = @simp.asm_rewrite_tac(@list.List([]))
  let t239 = @tactics.repeat_tac(@tactics.strip_tac)
  let t238 = @simp.rewrite_tac(@list.List([@sets.has_size()]))
  let t237 = @simp.simp_tac(@list.List([@arith.div_refl(), @equal.gsym(@arith.lt_nz()), @arith.fact_lt()]))
  let t235 = @tactics.conv_tac(@equal.once_depth_conv(@calc_num.num_sub_conv))
  let t236 = @tactics.repeat_tac(@tactics.changed_tac(@tactics.then_tac(@simp.simp_tac(@list.List([fact_div_simp(), @calc_num.arith_le(), @calc_num.arith_lt()])), t235)))
  let t234 = @tactics.conv_tac(@equal.once_depth_conv(@calc_num.num_sub_conv))
  let t231 = @drule.match_mp(has_size_funspace())
  let t233 = @tactics.first_assum(fn(x232 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x228 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s229 = @tactics.mp_tac(x228)
      fn(x230 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s229(x230)
      }
    })(t231(x232))
  })
  let t225 = @drule.match_mp(birthday_thm())
  let t227 = @tactics.first_assum(fn(x226 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x222 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s223 = @tactics.mp_tac(x222)
      fn(x224 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s223(x224)
      }
    })(t225(x226))
  })
  let t242 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t227), t233), t234), t236), t237), t238), t239), t240), t241)
  birthday_thm_explicit_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : (_) -> Bool, ∀ t : (_) -> Bool, HAS_SIZE(s, 23) && HAS_SIZE(t, 365) → 2 * CARD({(f : (_) -> _) | IN(f, op_minus_minus_gt(s, t)) && (∃ x : _, ∃ y : _, IN(x, s) && IN(y, s) && !(x == y) && f(x) == f(y))}) >= CARD(op_minus_minus_gt(s, t))"), t242))
}

///|
let birthday_thm_explicit_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("BIRTHDAY_THM_EXPLICIT")

///|
/// `BIRTHDAY_THM_EXPLICIT`
pub fn birthday_thm_explicit() -> @kernel.Thm {
  birthday_thm_explicit_c.get()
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
}

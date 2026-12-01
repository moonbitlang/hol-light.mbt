// Translated from upstream EC/x25519.ml; edit this file directly.

///|
/// curve25519x
fn step_1() -> Unit raise {
  curve25519x_c.set(@define.define_(@term_syntax.parse_term("(curve25519x : (Ring[A]) -> (Ring[A], A, A))((f : Ring[A])) == (f, ring_of_num(f, A_25519), ring_of_num(f, 1))")))
}

///|
let curve25519x_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("curve25519x")

///|
/// `curve25519x`
pub fn curve25519x() -> @kernel.Thm {
  curve25519x_c.get()
}

///|
/// curve25519x_curve25519
fn step_2() -> Unit raise {
  let t2 = @simp.rewrite_tac(@list.List([]))
  let t1 = @tactics.conv_tac(@equal.depth_conv(@ringtheory.integer_mod_ring_red_conv))
  let t3 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@curve25519.curve25519(), curve25519x(), @pair.pair_eq(), @curve25519.p_25519(), @curve25519.a_25519()])), t1), t2)
  curve25519x_curve25519_c.set(@tactics.prove(@term_syntax.parse_term("curve25519x(integer_mod_ring(p_25519)) == curve25519"), t3))
}

///|
let curve25519x_curve25519_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("curve25519x_curve25519")

///|
/// `curve25519x_curve25519`
pub fn curve25519x_curve25519() -> @kernel.Thm {
  curve25519x_curve25519_c.get()
}

///|
/// MONTGOMERY_NONSINGULAR_CURVE25519X_GEN
fn step_3() -> Unit raise {
  let t36 = @tactics.conv_tac(@class.taut)
  let t35 = @tactics.conv_tac(@equal.once_depth_conv(@calc_num.num_eq_conv))
  let t34 = @simp.asm_simp_tac(@list.List([@prime.prime_divprod_eq(), @prime.prime_divexp_eq()]))
  let t31 = @int.arith_rule(@term_syntax.parse_term("486664 == EXP(2, 3) * (127 * 479)"))
  let t32 = @int.arith_rule(@term_syntax.parse_term("486660 == EXP(2, 2) * (3 * (5 * 8111))"))
  let t33 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("14802493890 == 2 * (3 * (5 * (127 * (479 * 8111))))")), t32, t31]))
  let t30 = @simp.asm_simp_tac(@list.List([@meson.meson(@list.List([@prime.prime_1()]), @term_syntax.parse_term("prime((p : Num)) → !(p == 1)"))]))
  let t29 = @simp.rewrite_tac(@list.List([]))
  let t28 = @tactics.conv_tac(@equal.depth_conv(@prime.divides_conv))
  let t27 = @simp.asm_rewrite_tac(@list.List([@calc_num.arith_eq()]))
  let t25 = @term_syntax.parse_term("(p : Num)")
  let t26 = @tactics.spec_tac(@term_syntax.parse_term("ring_char((f : Ring[A]))"), t25)
  let t22 = @drule.match_mp(@ringtheory.field_imp_integral_domain())
  let t20 = @drule.match_mp(@ringtheory.integral_domain_char())
  let t24 = @tactics.pop_assum(fn(x23 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x21 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x17 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s18 = @tactics.mp_tac(x17)
        fn(x19 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s18(x19)
        }
      })(t20(x21))
    })(t22(x23))
  })
  let t16 = @tactics.pop_assum(fn(x13 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s14 = @tactics.mp_tac(x13)
    fn(x15 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s14(x15)
    }
  })
  let t12 = @simp.rewrite_tac(@list.List([@equal.gsym(@int.num_divides()), @int.divides_one()]))
  let t11 = @tactics.conv_tac(@int.int_reduce_conv)
  let t10 = @simp.rewrite_tac(@list.List([@curve25519.a_25519()]))
  let t9 = @simp.rewrite_tac(@list.List([@integer.int_cong()]))
  let t8 = @simp.rewrite_tac(@list.List([@ringtheory.ring_of_int_eq(), @ringtheory.ring_of_int_eq_0()]))
  let t6 = @equal.gsym(@ringtheory.ring_of_int_of_num())
  let t7 = @simp.rewrite_tac(@list.List([@equal.gsym(@ringtheory.ring_of_int_neg()), t6]))
  let t5 = @simp.asm_simp_tac(@list.List([@ringtheory.field_imp_integral_domain(), @ringtheory.ring_of_num_v1(), @ringtheory.integral_domain_rule(@term_syntax.parse_term("(ring_pow((f : Ring[_]), (x : _), 2) == ring_of_num(f, 4)) == (x == ring_of_num(f, 2) || x == ring_neg(f, ring_of_num(f, 2)))"))]))
  let t4 = @simp.rewrite_tac(@list.List([@montgomery.montgomery_nonsingular(), curve25519x()]))
  let t37 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4), t5), t7), t8), t9), t10), t11), t12), t16), t24), t26), @tactics.gen_tac), @tactics.strip_tac), t27), t28), t29), t30), t33), t34), t35), t36)
  montgomery_nonsingular_curve25519x_gen_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], field(f) && !divides(ring_char(f), 14802493890) → montgomery_nonsingular(curve25519x(f))"), t37))
}

///|
let montgomery_nonsingular_curve25519x_gen_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MONTGOMERY_NONSINGULAR_CURVE25519X_GEN")

///|
/// `MONTGOMERY_NONSINGULAR_CURVE25519X_GEN`
pub fn montgomery_nonsingular_curve25519x_gen() -> @kernel.Thm {
  montgomery_nonsingular_curve25519x_gen_c.get()
}

///|
/// MONTGOMERY_NONSINGULAR_CURVE25519X
fn step_4() -> Unit raise {
  let t41 = @simp.rewrite_tac(@list.List([]))
  let t40 = @tactics.conv_tac(@equal.depth_conv(@prime.divides_conv))
  let t39 = @simp.asm_rewrite_tac(@list.List([@curve25519.p_25519()]))
  let t38 = @tactics.match_mp_tac(montgomery_nonsingular_curve25519x_gen())
  let t42 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t38), t39), t40), t41)
  montgomery_nonsingular_curve25519x_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], field(f) && ring_char(f) == p_25519 → montgomery_nonsingular(curve25519x(f))"), t42))
}

///|
let montgomery_nonsingular_curve25519x_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MONTGOMERY_NONSINGULAR_CURVE25519X")

///|
/// `MONTGOMERY_NONSINGULAR_CURVE25519X`
pub fn montgomery_nonsingular_curve25519x() -> @kernel.Thm {
  montgomery_nonsingular_curve25519x_c.get()
}

///|
/// SPECIALLY_NONSINGULAR_CURVE25519X
fn step_5() -> Unit raise {
  let lemma = @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], field(f) && IN((A : A), ring_carrier(f)) && IN((x : A), ring_carrier(f)) && IN((y : A), ring_carrier(f)) && !(ring_pow(f, ring_add(f, ring_mul(f, ring_of_num(f, 2), x), A), 2) == ring_sub(f, ring_pow(f, A, 2), ring_of_num(f, 4))) → ring_mul(f, ring_1(f), ring_pow(f, y, 2)) == ring_add(f, ring_pow(f, x, 3), ring_add(f, ring_mul(f, A, ring_pow(f, x, 2)), x)) → (y == ring_0(f)) == (x == ring_0(f))"), @ringtheory.field_tac)
  let t67 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t66 = @tactics.conv_tac(@equal.once_depth_conv(@calc_num.exp_mod_conv))
  let t65 = @simp.rewrite_tac(@list.List([@int.cong_v1()]))
  let t64 = @tactics.conv_tac(@equal.depth_conv(@equal.orelsec(@equal.orelsec(@calc_num.num_sub_conv, @calc_num.num_div_conv), @prime.divides_conv)))
  let t63 = @simp.simp_tac(@list.List([@primitive.euler_criterion(), @simp.rewrite_rule(@list.List([@curve25519.p_25519()]))(@curve25519.prime_p25519())]))
  let t60 = @drule.match_mp(@meson.meson(@list.List([]), @term_syntax.parse_term("op_eq_eq(EXP((z : Num), 2), (a : Num), mod((p : Num))) → (∃ x : Num, op_eq_eq(EXP(x, 2), a, mod(p)))")))
  let t62 = @tactics.disch_then(fn(x61 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x57 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s58 = @tactics.mp_tac(x57)
      fn(x59 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s58(x59)
      }
    })(t60(x61))
  })
  let t56 = @simp.rewrite_tac(@list.List([@equal.gsym(@int.num_congruent()), @int.int_of_num_clauses()]))
  let t55 = @tactics.conv_tac(@int.int_reduce_conv)
  let t54 = @simp.asm_rewrite_tac(@list.List([@ringtheory.ring_of_int_eq(), @curve25519.a_25519(), @curve25519.p_25519()]))
  let t53 = @simp.rewrite_tac(@list.List([@equal.gsym(@ringtheory.ring_of_int_of_num()), @ringtheory.ring_of_int_clauses()]))
  let t52 = @simp.asm_rewrite_tac(@list.List([@ringtheory.ring_of_num_v1()]))
  let t51 = @tactics.match_mp_tac(lemma)
  let t50 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(fn(x44 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s45 = @tactics.assume_tac(x44)
    fn(x46 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s45(x46)
    }
  }, fn(x47 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s48 = @tactics.mp_tac(x47)
    fn(x49 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s48(x49)
    }
  })))
  let t43 = @simp.rewrite_tac(@list.List([@montgomery.montgomery_curve(), curve25519x(), @ringtheory.ring_of_num_1()]))
  let t68 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t43), t50), t51), t52), t53), t54), t55), t56), t62), t63), t64), t65), t66), t67)
  specially_nonsingular_curve25519x_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ X : Num, ∀ y : A, field(f) && ring_char(f) == p_25519 && montgomery_curve(curve25519x(f), SOME((ring_of_num(f, X), y))) → (y == ring_0(f)) == (ring_of_num(f, X) == ring_0(f))"), t68))
}

///|
let specially_nonsingular_curve25519x_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SPECIALLY_NONSINGULAR_CURVE25519X")

///|
/// `SPECIALLY_NONSINGULAR_CURVE25519X`
pub fn specially_nonsingular_curve25519x() -> @kernel.Thm {
  specially_nonsingular_curve25519x_c.get()
}

///|
/// curve25519x_group
fn step_6() -> Unit raise {
  curve25519x_group_c.set(@define.define_(@term_syntax.parse_term("(curve25519x_group : (Ring[A]) -> Group[Option[(A, A)]])((f : Ring[A])) == montgomery_group(curve25519x(f))")))
}

///|
let curve25519x_group_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("curve25519x_group")

///|
/// `curve25519x_group`
pub fn curve25519x_group() -> @kernel.Thm {
  curve25519x_group_c.get()
}

///|
/// CURVE25519X_CURVE25519_GROUP
fn step_7() -> Unit raise {
  let t71 = @simp.rewrite_tac(@list.List([]))
  let t70 = @tactics.conv_tac(@equal.depth_conv(@ringtheory.integer_mod_ring_red_conv))
  let t69 = @simp.rewrite_tac(@list.List([@curve25519.p_25519(), @curve25519.a_25519()]))
  let t72 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@curve25519.curve25519_group(), curve25519x_group(), curve25519x()])), t69), t70), t71)
  curve25519x_curve25519_group_c.set(@tactics.prove(@term_syntax.parse_term("curve25519x_group(integer_mod_ring(p_25519)) == curve25519_group"), t72))
}

///|
let curve25519x_curve25519_group_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CURVE25519X_CURVE25519_GROUP")

///|
/// `CURVE25519X_CURVE25519_GROUP`
pub fn curve25519x_curve25519_group() -> @kernel.Thm {
  curve25519x_curve25519_group_c.get()
}

///|
/// CURVE25519X_GROUP_GEN
fn step_8() -> Unit raise {
  let t84 = @simp.rewrite_tac(@list.List([]))
  let t83 = @tactics.conv_tac(@equal.depth_conv(@prime.divides_conv))
  let t82 = @simp.simp_tac(@list.List([@class.contrapos_thm()]))
  let t81 = @tactics.pop_assum(fn(x78 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s79 = @tactics.mp_tac(x78)
    fn(x80 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s79(x80)
    }
  })
  let t77 = @simp.asm_simp_tac(@list.List([montgomery_nonsingular_curve25519x_gen()]))
  let t76 = @simp.rewrite_tac(@list.List([@equal.gsym(curve25519x())]))
  let t75 = @simp.asm_rewrite_tac(@list.List([@ringtheory.ring_of_num_v1()]))
  let t74 = @tactics.match_mp_tac(@montgomery.montgomery_group_v1())
  let t73 = @simp.rewrite_tac(@list.List([curve25519x_group(), curve25519x()]))
  let t85 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.strip_tac), t73), t74), t75), t76), t77), t81), t82), t83), t84)
  curve25519x_group_gen_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], field(f) && !divides(ring_char(f), 14802493890) → group_carrier(curve25519x_group(f)) == montgomery_curve(curve25519x(f)) && group_id(curve25519x_group(f)) == NONE && group_inv(curve25519x_group(f)) == montgomery_neg(curve25519x(f)) && group_mul(curve25519x_group(f)) == montgomery_add(curve25519x(f))"), t85))
}

///|
let curve25519x_group_gen_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CURVE25519X_GROUP_GEN")

///|
/// `CURVE25519X_GROUP_GEN`
pub fn curve25519x_group_gen() -> @kernel.Thm {
  curve25519x_group_gen_c.get()
}

///|
/// CURVE25519X_GROUP
fn step_9() -> Unit raise {
  let t89 = @simp.rewrite_tac(@list.List([]))
  let t88 = @tactics.conv_tac(@equal.depth_conv(@prime.divides_conv))
  let t87 = @simp.asm_rewrite_tac(@list.List([@curve25519.p_25519()]))
  let t86 = @tactics.match_mp_tac(curve25519x_group_gen())
  let t90 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.strip_tac), t86), t87), t88), t89)
  curve25519x_group_v1_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], field(f) && ring_char(f) == p_25519 → group_carrier(curve25519x_group(f)) == montgomery_curve(curve25519x(f)) && group_id(curve25519x_group(f)) == NONE && group_inv(curve25519x_group(f)) == montgomery_neg(curve25519x(f)) && group_mul(curve25519x_group(f)) == montgomery_add(curve25519x(f))"), t90))
}

///|
let curve25519x_group_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CURVE25519X_GROUP")

///|
/// `CURVE25519X_GROUP`
pub fn curve25519x_group_v1() -> @kernel.Thm {
  curve25519x_group_v1_c.get()
}

///|
/// GROUP_POW_CURVE25519X_TORSION
fn step_10() -> Unit raise {
  let t92 = @simp.asm_rewrite_tac(@list.List([@montgomery.montgomery_add(), curve25519x()]))
  let t91 = @simp.asm_simp_tac(@list.List([@grouptheory.group_pow(), @arith.even(), curve25519x_group_v1(), @class.cond_swap()]))
  let t93 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.right_forall_imp_thm()])), @tactics.gen_tac), @tactics.disch_tac), @nums.induct_tac), t91), @class.cond_cases_tac), t92)
  group_pow_curve25519x_torsion_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ n : Num, field(f) && ring_char(f) == p_25519 → group_pow(curve25519x_group(f), SOME((ring_0(f), ring_0(f))), n) == (if EVEN(n) { NONE } else { SOME((ring_0(f), ring_0(f))) })"), t93))
}

///|
let group_pow_curve25519x_torsion_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GROUP_POW_CURVE25519X_TORSION")

///|
/// `GROUP_POW_CURVE25519X_TORSION`
pub fn group_pow_curve25519x_torsion() -> @kernel.Thm {
  group_pow_curve25519x_torsion_c.get()
}

///|
/// quadratic_extension
fn step_11() -> Unit raise {
  quadratic_extension_c.set(@pair.new_definition(@term_syntax.parse_term("(quadratic_extension : (Ring[A], Num) -> Ring[(A, A)])((r : Ring[A]), (a : Num)) == ring((CROSS(ring_carrier(r), ring_carrier(r)), (ring_0(r), ring_0(r)), (ring_1(r), ring_0(r)), GABS((f : ((A, A)) -> (A, A)) => ∀ x : A, ∀ y : A, GEQ(f((x, y)), (ring_neg(r, x), ring_neg(r, y)))), GABS((f : ((A, A), (A, A)) -> (A, A)) => ∀ x1 : A, ∀ y1 : A, GEQ(f((x1, y1)), GABS((f : ((A, A)) -> (A, A)) => ∀ x2 : A, ∀ y2 : A, GEQ(f((x2, y2)), (ring_add(r, x1, x2), ring_add(r, y1, y2)))))), GABS((f : ((A, A), (A, A)) -> (A, A)) => ∀ x1 : A, ∀ y1 : A, GEQ(f((x1, y1)), GABS((f : ((A, A)) -> (A, A)) => ∀ x2 : A, ∀ y2 : A, GEQ(f((x2, y2)), (ring_add(r, ring_mul(r, x1, x2), ring_mul(r, ring_of_num(r, a), ring_mul(r, y1, y2))), ring_add(r, ring_mul(r, x1, y2), ring_mul(r, x2, y1)))))))))")))
}

///|
let quadratic_extension_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("quadratic_extension")

///|
/// `quadratic_extension`
pub fn quadratic_extension() -> @kernel.Thm {
  quadratic_extension_c.get()
}

///|
/// QUADRATIC_EXTENSION
fn step_12() -> Unit raise {
  let t100 = @tactics.then_tac(@tactics.disch_tac, @simp.asm_rewrite_tac(@list.List([@ringtheory.ring_carrier(), @ringtheory.ring_0(), @ringtheory.ring_1(), @ringtheory.ring_neg(), @ringtheory.ring_add(), @ringtheory.ring_mul()])))
  let t99 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t98 = @tactics.repeat_tac(@tactics.strip_tac)
  let t101 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@pair.forall_pair_thm(), @sets.in_cross(), @pair.pair_eq()])), t98), t99), @ringtheory.ring_tac), t100])
  let t97 = @simp.rewrite_tac(@list.List([@equal.gsym(quadratic_extension())]))
  let t95 = @bool.conjunct2(@ringtheory.ring_tybij())
  let t96 = @tactics.mp_tac(@bool.eq_imp_rule(@bool.ispec(@kernel.rand(@kernel.rand(@basics.strip_forall(@kernel.concl(quadratic_extension())).1)), t95)).0)
  let t94 = @tactics.repeat_tac(@tactics.gen_tac)
  let t102 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.and_forall_thm()])), t94), t96), t97), @tactics.ants_tac), t101)
  quadratic_extension_v1_c.set(@tactics.prove(@term_syntax.parse_term("(∀ r : Ring[A], ∀ a : Num, ring_carrier(quadratic_extension(r, a)) == CROSS(ring_carrier(r), ring_carrier(r))) && (∀ r : Ring[A], ∀ a : Num, ring_0(quadratic_extension(r, a)) == (ring_0(r), ring_0(r))) && (∀ r : Ring[A], ∀ a : Num, ring_1(quadratic_extension(r, a)) == (ring_1(r), ring_0(r))) && (∀ r : Ring[A], ∀ a : Num, ring_neg(quadratic_extension(r, a)) == GABS((f : ((A, A)) -> (A, A)) => ∀ x : A, ∀ y : A, GEQ(f((x, y)), (ring_neg(r, x), ring_neg(r, y))))) && (∀ r : Ring[A], ∀ a : Num, ring_add(quadratic_extension(r, a)) == GABS((f : ((A, A), (A, A)) -> (A, A)) => ∀ x1 : A, ∀ y1 : A, GEQ(f((x1, y1)), GABS((f : ((A, A)) -> (A, A)) => ∀ x2 : A, ∀ y2 : A, GEQ(f((x2, y2)), (ring_add(r, x1, x2), ring_add(r, y1, y2))))))) && (∀ r : Ring[A], ∀ a : Num, ring_mul(quadratic_extension(r, a)) == GABS((f : ((A, A), (A, A)) -> (A, A)) => ∀ x1 : A, ∀ y1 : A, GEQ(f((x1, y1)), GABS((f : ((A, A)) -> (A, A)) => ∀ x2 : A, ∀ y2 : A, GEQ(f((x2, y2)), (ring_add(r, ring_mul(r, x1, x2), ring_mul(r, ring_of_num(r, a), ring_mul(r, y1, y2))), ring_add(r, ring_mul(r, x1, y2), ring_mul(r, x2, y1))))))))"), t102))
}

///|
let quadratic_extension_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("QUADRATIC_EXTENSION")

///|
/// `QUADRATIC_EXTENSION`
pub fn quadratic_extension_v1() -> @kernel.Thm {
  quadratic_extension_v1_c.get()
}

///|
/// RING_HOMOMORPHISM_INTO_QUADRATIC_EXTENSION
fn step_13() -> Unit raise {
  let t105 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t104 = @tactics.repeat_tac(@tactics.strip_tac)
  let t103 = @simp.rewrite_tac(@list.List([@sets.subset(), @sets.forall_in_image(), @pair.forall_pair_thm(), @sets.in_cross()]))
  let t106 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@ringtheory.ring_homomorphism_v1(), quadratic_extension_v1(), @pair.pair_eq()])), t103), t104), t105), @ringtheory.ring_tac)
  ring_homomorphism_into_quadratic_extension_c.set(@tactics.prove(@term_syntax.parse_term("∀ r : Ring[A], ∀ a : Num, ring_homomorphism((r, quadratic_extension(r, a)), (x : A) => (x, ring_0(r)))"), t106))
}

///|
let ring_homomorphism_into_quadratic_extension_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("RING_HOMOMORPHISM_INTO_QUADRATIC_EXTENSION")

///|
/// `RING_HOMOMORPHISM_INTO_QUADRATIC_EXTENSION`
pub fn ring_homomorphism_into_quadratic_extension() -> @kernel.Thm {
  ring_homomorphism_into_quadratic_extension_c.get()
}

///|
/// RING_MONOMORPHISM_INTO_QUADRATIC_EXTENSION
fn step_14() -> Unit raise {
  let t108 = @simp.simp_tac(@list.List([quadratic_extension_v1(), @pair.pair_eq()]))
  let t107 = @simp.rewrite_tac(@list.List([ring_homomorphism_into_quadratic_extension()]))
  let t109 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@ringtheory.ring_monomorphism_alt()])), t107), t108)
  ring_monomorphism_into_quadratic_extension_c.set(@tactics.prove(@term_syntax.parse_term("∀ r : Ring[A], ∀ a : Num, ring_monomorphism((r, quadratic_extension(r, a)), (x : A) => (x, ring_0(r)))"), t109))
}

///|
let ring_monomorphism_into_quadratic_extension_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("RING_MONOMORPHISM_INTO_QUADRATIC_EXTENSION")

///|
/// `RING_MONOMORPHISM_INTO_QUADRATIC_EXTENSION`
pub fn ring_monomorphism_into_quadratic_extension() -> @kernel.Thm {
  ring_monomorphism_into_quadratic_extension_c.get()
}

///|
/// RING_OF_NUM_QUADRATIC_EXTENSION
fn step_15() -> Unit raise {
  let t111 = @simp.rewrite_tac(@list.List([@pair.pair_eq()]))
  let t110 = @simp.asm_rewrite_tac(@list.List([@ringtheory.ring_of_num(), quadratic_extension_v1()]))
  let t112 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), @nums.induct_tac), t110), t111), @ringtheory.ring_tac)
  ring_of_num_quadratic_extension_c.set(@tactics.prove(@term_syntax.parse_term("∀ r : Ring[A], ∀ a : Num, ∀ n : Num, ring_of_num(quadratic_extension(r, a), n) == (ring_of_num(r, n), ring_0(r))"), t112))
}

///|
let ring_of_num_quadratic_extension_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("RING_OF_NUM_QUADRATIC_EXTENSION")

///|
/// `RING_OF_NUM_QUADRATIC_EXTENSION`
pub fn ring_of_num_quadratic_extension() -> @kernel.Thm {
  ring_of_num_quadratic_extension_c.get()
}

///|
/// RING_OF_INT_QUADRATIC_EXTENSION
fn step_16() -> Unit raise {
  let t114 = @simp.rewrite_tac(@list.List([@ringtheory.ring_neg_0()]))
  let t113 = @simp.rewrite_tac(@list.List([ring_of_num_quadratic_extension(), quadratic_extension_v1()]))
  let t115 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.forall_int_cases(), @ringtheory.ring_of_int_neg(), @ringtheory.ring_of_int_of_num()])), t113), t114)
  ring_of_int_quadratic_extension_c.set(@tactics.prove(@term_syntax.parse_term("∀ r : Ring[A], ∀ a : Num, ∀ n : Int, ring_of_int(quadratic_extension(r, a), n) == (ring_of_int(r, n), ring_0(r))"), t115))
}

///|
let ring_of_int_quadratic_extension_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("RING_OF_INT_QUADRATIC_EXTENSION")

///|
/// `RING_OF_INT_QUADRATIC_EXTENSION`
pub fn ring_of_int_quadratic_extension() -> @kernel.Thm {
  ring_of_int_quadratic_extension_c.get()
}

///|
/// RING_CHAR_QUADRATIC_EXTENSION
fn step_17() -> Unit raise {
  let t118 = @meson.meson_tac(@list.List([ring_monomorphism_into_quadratic_extension()]))
  let t117 = @tactics.match_mp_tac(@ringtheory.ring_char_monomorphic_image())
  let t116 = @tactics.conv_tac(@equal.sym_conv)
  let t119 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t116), t117), t118)
  ring_char_quadratic_extension_c.set(@tactics.prove(@term_syntax.parse_term("∀ r : Ring[A], ∀ a : Num, ring_char(quadratic_extension(r, a)) == ring_char(r)"), t119))
}

///|
let ring_char_quadratic_extension_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("RING_CHAR_QUADRATIC_EXTENSION")

///|
/// `RING_CHAR_QUADRATIC_EXTENSION`
pub fn ring_char_quadratic_extension() -> @kernel.Thm {
  ring_char_quadratic_extension_c.get()
}

///|
/// FIELD_QUADRATIC_EXTENSION
fn step_18() -> Unit raise {
  let t154 = @term_syntax.parse_term("(x : A)")
  let t157 = @tactics.first_x_assum(fn(x156 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      @tactics.all_tac
    })(((x155 : @kernel.Thm) => @bool.spec(t154, x155))(x156))
  })
  let t152 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t151 = @tactics.repeat_tac(@tactics.conj_tac)
  let t150 = @tactics.first_x_assum(fn(x149 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x146 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s147 = @tactics.subst_all_tac(x146)
      fn(x148 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s147(x148)
      }
    })(@equal.sym(x149))
  })
  let t145 = @term_syntax.parse_term("ring_div((r : Ring[A]), ring_neg(r, (y : A)), (d : A))")
  let t158 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(fn(x142 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s143 = @tactics.exists_tac(x142)
    fn(x144 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s143(x144)
    }
  }, @list.List([@term_syntax.parse_term("ring_div((r : Ring[A]), (x : A), (d : A))"), t145])), t150), t151), t152), t157), @ringtheory.field_tac)
  let t141 = @tactics.pop_assum(fn(x140 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x137 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s138 = @tactics.subst_all_tac(x137)
      fn(x139 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s138(x139)
      }
    })(@equal.sym(x140))
  })
  let t136 = @simp.asm_simp_tac(@list.List([@ringtheory.ring_div_v1()]))
  let t133 = @term_syntax.parse_term("ring_div((r : Ring[A]), (x : A), (y : A))")
  let t159 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x135 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x130 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s131 = @tactics.mp_tac(x130)
      fn(x132 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s131(x132)
      }
    })(((x134 : @kernel.Thm) => @bool.spec(t133, x134))(x135))
  }), t136), t141), @ringtheory.field_tac), t158])
  let t129 = @tactics.subgoal_then(@term_syntax.parse_term("!((d : A) == ring_0((r : Ring[A])))"), fn(x126 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s127 = @tactics.assume_tac(x126)
    fn(x128 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s127(x128)
    }
  })
  let t125 = @simp.abbrev_tac(@term_syntax.parse_term("(d : A) == ring_sub((r : Ring[A]), ring_pow(r, (x : A), 2), ring_mul(r, ring_of_num(r, (a : Num)), ring_pow(r, (y : A), 2)))"))
  let t123 = @term_syntax.parse_term("(y : A)")
  let t124 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : A)"), t123]))
  let t122 = @simp.asm_simp_tac(@list.List([@ringtheory.field_nontrivial()]))
  let t121 = @simp.rewrite_tac(@list.List([@pair.forall_pair_thm(), @pair.exists_pair_thm(), @sets.in_cross(), @pair.pair_eq()]))
  let t120 = @simp.rewrite_tac(@list.List([@ringtheory.field(), quadratic_extension_v1()]))
  let t160 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t120), t121), t122), t124), @tactics.strip_tac), t125), t129), t159)
  field_quadratic_extension_c.set(@tactics.prove(@term_syntax.parse_term("∀ r : Ring[A], ∀ a : Num, field(r) && (∀ d : A, IN(d, ring_carrier(r)) → !(ring_pow(r, d, 2) == ring_of_num(r, a))) → field(quadratic_extension(r, a))"), t160))
}

///|
let field_quadratic_extension_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIELD_QUADRATIC_EXTENSION")

///|
/// `FIELD_QUADRATIC_EXTENSION`
pub fn field_quadratic_extension() -> @kernel.Thm {
  field_quadratic_extension_c.get()
}

///|
/// sqintmod_field
fn step_19() -> Unit raise {
  sqintmod_field_c.set(@pair.new_definition(@term_syntax.parse_term("(sqintmod_field : Ring[(Int, Int)]) == quadratic_extension(integer_mod_ring(p_25519), 2)")))
}

///|
let sqintmod_field_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("sqintmod_field")

///|
/// `sqintmod_field`
pub fn sqintmod_field() -> @kernel.Thm {
  sqintmod_field_c.get()
}

///|
/// FIELD_SQINTMOD_FIELD
fn step_20() -> Unit raise {
  let t177 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t176 = @tactics.conv_tac(@equal.once_depth_conv(@calc_num.exp_mod_conv))
  let t175 = @simp.rewrite_tac(@list.List([@int.cong_v1()]))
  let t174 = @tactics.conv_tac(@equal.depth_conv(@equal.orelsec(@equal.orelsec(@calc_num.num_sub_conv, @calc_num.num_div_conv), @prime.divides_conv)))
  let t173 = @simp.simp_tac(@list.List([@curve25519.p_25519(), @arith.mod_lt(), @calc_num.arith_le(), @calc_num.arith_lt()]))
  let t172 = @tactics.disch_then(fn(x171 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x168 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s169 = @tactics.mp_tac(x168)
      fn(x170 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s169(x170)
      }
    })(@bool.conjunct2(x171))
  })
  let t167 = @simp.simp_tac(@list.List([@ringtheory.field_integer_mod_ring(), @curve25519.prime_p25519(), @primitive.euler_criterion()]))
  let t166 = @simp.rewrite_tac(@list.List([@int.int_of_num_rem(), @misc.integer_mod_ring_root_exists()]))
  let t165 = @simp.rewrite_tac(@list.List([@lib.el(9, @bool.conjuncts_rule(@ringtheory.integer_mod_ring_clauses()))]))
  let t164 = @simp.rewrite_tac(@list.List([@misc.integer_mod_ring_root_exists()]))
  let t162 = @equal.gsym(@class.not_exists_thm())
  let t163 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((p : Bool) → !(q : Bool)) == !(p && q)")), t162]))
  let t161 = @tactics.match_mp_tac(field_quadratic_extension())
  let t178 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([sqintmod_field()])), t161), t163), t164), t165), t166), t167), t172), t173), t174), t175), t176), t177)
  field_sqintmod_field_c.set(@tactics.prove(@term_syntax.parse_term("field(sqintmod_field)"), t178))
}

///|
let field_sqintmod_field_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIELD_SQINTMOD_FIELD")

///|
/// `FIELD_SQINTMOD_FIELD`
pub fn field_sqintmod_field() -> @kernel.Thm {
  field_sqintmod_field_c.get()
}

///|
/// RING_CHAR_SQINTMOD_FIELD
fn step_21() -> Unit raise {
  let t179 = @simp.rewrite_tac(@list.List([@ringtheory.integer_mod_ring_char()]))
  let t180 = @tactics.then_tac(@simp.rewrite_tac(@list.List([sqintmod_field(), ring_char_quadratic_extension()])), t179)
  ring_char_sqintmod_field_c.set(@tactics.prove(@term_syntax.parse_term("ring_char(sqintmod_field) == p_25519"), t180))
}

///|
let ring_char_sqintmod_field_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("RING_CHAR_SQINTMOD_FIELD")

///|
/// `RING_CHAR_SQINTMOD_FIELD`
pub fn ring_char_sqintmod_field() -> @kernel.Thm {
  ring_char_sqintmod_field_c.get()
}

///|
/// SQUARE_ROOTS_SQINTMOD_FIELD
fn step_22() -> Unit raise {
  let t210 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t209 = @tactics.conv_tac(@equal.once_depth_conv(@calc_num.exp_mod_conv))
  let t208 = @tactics.conv_tac(@equal.depth_conv(@equal.orelsec(@equal.orelsec(@calc_num.num_sub_conv, @calc_num.num_div_conv), @prime.divides_conv)))
  let t207 = @simp.rewrite_tac(@list.List([@curve25519.p_25519()]))
  let t206 = @tactics.disch_then(fn(x203 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s204 = @tactics.subst1_tac(x203)
    fn(x205 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s204(x205)
    }
  })
  let t202 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@arith.mod_mult_mod2())]))
  let t201 = @simp.rewrite_tac(@list.List([@arith.mult_exp(), @int.cong_v1()]))
  let t200 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((q : Bool) → (q' : Bool)) → (p : Bool) || q → p || (r : Bool) || q'")))
  let t198 = @simp.asm_rewrite_tac(@list.List([]))
  let t199 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@curve25519.p_25519()])), @int.arith_tac), t198])
  let t197 = @tactics.subgoal_then(@term_syntax.parse_term("DIV(p_25519 - 1, 2) * 2 == p_25519 - 1"), fn(x194 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s195 = @tactics.subst1_tac(x194)
    fn(x196 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s195(x196)
    }
  })
  let t193 = @list.List([@simp.rewrite_tac(@list.List([@curve25519.p_25519(), @calc_num.arith_eq()])), @tactics.all_tac])
  let t192 = @simp.asm_rewrite_tac(@list.List([@arith.exp_1(), @arith.exp_exp()]))
  let t191 = @simp.asm_rewrite_tac(@list.List([]))
  let t190 = @class.asm_cases_tac(@term_syntax.parse_term("divides(p_25519, (a : Num))"))
  let t189 = @simp.rewrite_tac(@list.List([@curve25519.prime_p25519()]))
  let t187 = @term_syntax.parse_term("(a : Num)")
  let t188 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("p_25519"), t187]), @prime.prime_coprime_eq()))
  let t184 = @term_syntax.parse_term("p_25519")
  let t185 = @bool.specl(@list.List([@term_syntax.parse_term("(a : Num)"), t184]), @pocklington.fermat_little_prime())
  let t186 = @tactics.mp_tac(@simp.once_rewrite_rule(@list.List([@prime.coprime_sym()]))(t185))
  let t181 = @term_syntax.parse_term("EXP((a : Num), DIV(p_25519 - 1, 2))")
  let t182 = @term_syntax.parse_term("1")
  let t183 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("p_25519"), t182, t181]), @pocklington.cong_square_1_prime_power()))
  let t211 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@theorems.exists_or_thm(), @primitive.euler_criterion(), @curve25519.prime_p25519(), @prime.prime_divprod_eq()])), @tactics.gen_tac), t183), t186), t188), t189), t190), t191), @tactics.disch_tac), t192), @tactics.disch_tac), @tactics.ants_tac), t193), t197), t199), t200), t201), t202), t206), t207), t208), t209), t210)
  let lemma = @tactics.prove(@term_syntax.parse_term("∀ a : Num, ∃ x : Num, op_eq_eq(EXP(x, 2), a, mod(p_25519)) || op_eq_eq(EXP(x, 2), 2 * a, mod(p_25519))"), t211)
  let t242 = @tactics.conv_tac(@prime.coprime_conv)
  let t241 = @simp.rewrite_tac(@list.List([@curve25519.p_25519()]))
  let t240 = @simp.asm_rewrite_tac(@list.List([@pocklington.inverse_mod_rmul_eq()]))
  let t239 = @tactics.match_mp_tac(@int.number_rule(@term_syntax.parse_term("op_eq_eq(EXP((m : Num), 2), (t : Num) * (n : Num), mod((p : Num))) && op_eq_eq(t * (i : Num), 1, mod(p)) → op_eq_eq(t * EXP(m * i, 2), n, mod(p))")))
  let t237 = @equal.gsym(@int.cong_v1())
  let t238 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@arith.exp_2()), t237]))
  let t236 = @simp.rewrite_tac(@list.List([@arith.add_clauses(), @arith.mult_clauses(), @arith.mod_0()]))
  let t233 = @term_syntax.parse_term("(m : Num) * inverse_mod(p_25519, 2)")
  let t234 = @tactics.map_every(fn(x230 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s231 = @tactics.exists_tac(x230)
    fn(x232 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s231(x232)
    }
  }, @list.List([@term_syntax.parse_term("0"), t233]))
  let t229 = @term_syntax.parse_term("0")
  let t235 = @list.List([@tactics.map_every(fn(x226 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s227 = @tactics.exists_tac(x226)
    fn(x228 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s227(x228)
    }
  }, @list.List([@term_syntax.parse_term("(m : Num)"), t229])), t234])
  let t225 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(m : Num)"))(@tactics.strip_assume_tac))
  let t224 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(n : Num)"), lemma))
  let t223 = @simp.rewrite_tac(@list.List([@int.int_of_num_clauses(), @int.int_of_num_rem()]))
  let t222 = @tactics.conv_tac(@int.int_rem_down_conv)
  let t221 = @simp.rewrite_tac(@list.List([@int.int_arith(@term_syntax.parse_term("int_of_num((p : Num)) == int_of_num(0) || int_of_num(0) < int_of_num(p)"))]))
  let t220 = @simp.simp_tac(@list.List([@int.int_arith(@term_syntax.parse_term("!(int_of_num((p : Num)) < int_of_num(0))")), @int.int_pos(), @int.int_rem_pos_eq()]))
  let t219 = @simp.rewrite_tac(@list.List([@int.int_lt_rem_eq(), @pair.pair_eq()]))
  let t218 = @tactics.exists_tac(@term_syntax.parse_term("int_of_num(p_25519)"))
  let t217 = @tactics.match_mp_tac(@meson.meson(@list.List([]), @term_syntax.parse_term("∀ p : Int, (∃ x : Num, ∃ y : Num, (P : (Int, Int) -> Bool)(rem(int_of_num(x), p), rem(int_of_num(y), p))) → (∃ x : Int, ∃ y : Int, P(x, y))")))
  let t216 = @simp.rewrite_tac(@list.List([@ringtheory.in_integer_mod_ring_carrier(), @ringtheory.integer_mod_ring_clauses()]))
  let t215 = @simp.rewrite_tac(@list.List([ring_of_num_quadratic_extension(), @pair.exists_pair_thm(), @sets.in_cross()]))
  let t214 = @simp.rewrite_tac(@list.List([sqintmod_field(), quadratic_extension_v1()]))
  let t213 = @simp.rewrite_tac(@list.List([@class.not_imp()]))
  let t212 = @simp.simp_tac(@list.List([@ringtheory.ring_pow_2()]))
  let t243 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((p : Bool) && (q : Bool)) == !(p → !q)"))]))), t212), t213), t214), t215), t216), t217), t218), t219), t220), t221), t222), t223), t224), t225), t235), t236), t238), t239), t240), t241), t242)
  square_roots_sqintmod_field_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∃ x : (Int, Int), IN(x, ring_carrier(sqintmod_field)) && ring_pow(sqintmod_field, x, 2) == ring_of_num(sqintmod_field, n)"), t243))
}

///|
let square_roots_sqintmod_field_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SQUARE_ROOTS_SQINTMOD_FIELD")

///|
/// `SQUARE_ROOTS_SQINTMOD_FIELD`
pub fn square_roots_sqintmod_field() -> @kernel.Thm {
  square_roots_sqintmod_field_c.get()
}

///|
/// x25519_ladderstep
fn step_23() -> Unit raise {
  x25519_ladderstep_c.set(@define.define_(@term_syntax.parse_term("(x25519_ladderstep : (Bool, (Int, Int), ((Int, Int), Int, Int)) -> ((Int, Int), Int, Int))((b : Bool), (P : (Int, Int)), ((P0 : (Int, Int)), (P1 : (Int, Int)))) == (if b { (montgomery_xzdiffadd(curve25519, P, P1, P0), montgomery_xzdouble(curve25519, P1)) } else { (montgomery_xzdouble(curve25519, P0), montgomery_xzdiffadd(curve25519, P, P1, P0)) })")))
}

///|
let x25519_ladderstep_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("x25519_ladderstep")

///|
/// `x25519_ladderstep`
pub fn x25519_ladderstep() -> @kernel.Thm {
  x25519_ladderstep_c.get()
}

///|
/// x25519_ladder
fn step_24() -> Unit raise {
  x25519_ladder_c.set(@define.define_(@term_syntax.parse_term("(x25519_ladder : (Num, (Int, Int)) -> ((Int, Int), Int, Int))((n : Num), (P : (Int, Int))) == (if n == 0 { ((int_of_num(1), int_of_num(0)), P) } else { x25519_ladderstep(MOD(n, 2) == 1, P, x25519_ladder(DIV(n, 2), P)) })")))
}

///|
let x25519_ladder_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("x25519_ladder")

///|
/// `x25519_ladder`
pub fn x25519_ladder() -> @kernel.Thm {
  x25519_ladder_c.get()
}

///|
/// purex25519_def
fn step_25() -> Unit raise {
  purex25519_def_c.set(@define.define_(@term_syntax.parse_term("(purex25519 : ((Num, Num)) -> Num)(((n : Num), (q : Num))) == (if MOD(q, p_25519) == 0 { 0 } else { LET(GABS((f : ((Int, Int)) -> Num) => ∀ X : Int, ∀ Z : Int, GEQ(f((X, Z)), LET_END(LET((x : Num) => (z : Num) => LET_END(if z == 0 { 0 } else { MOD(x * inverse_mod(p_25519, z), p_25519) }), num_of_int(rem(X, int_of_num(p_25519))), num_of_int(rem(Z, int_of_num(p_25519))))))), FST(x25519_ladder(n, (int_of_num(q), int_of_num(1))))) })")))
}

///|
let purex25519_def_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("purex25519_def")

///|
/// `purex25519_def`
pub fn purex25519_def() -> @kernel.Thm {
  purex25519_def_c.get()
}

///|
/// PUREX25519_LADDER
fn step_26() -> Unit raise {
  let t361 = @simp.asm_rewrite_tac(@list.List([]))
  let t360 = @tactics.conv_tac(@int.int_rem_down_conv)
  let t359 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@int.int_rem_eq())]))
  let t358 = @simp.rewrite_tac(@list.List([@ringtheory.integer_mod_ring_clauses(), @ringtheory.ring_of_int_eq()]))
  let t357 = @simp.rewrite_tac(@list.List([@ringtheory.ring_of_int_clauses(), @equal.gsym(@ringtheory.ring_of_int_of_num())]))
  let t356 = @tactics.disch_then(@tactics.repeat_tcl(@tactics.conjuncts_then)(fn(x355 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x352 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s353 = @tactics.subst1_tac(x352)
      fn(x354 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s353(x354)
      }
    })(@equal.sym(x355))
  }))
  let t351 = @simp.rewrite_tac(@list.List([@pair.pair_eq(), @equal.gsym(@curve25519.curve25519()), curve25519x()]))
  let t350 = @simp.rewrite_tac(@list.List([@xzprojective.montgomery_xzdiffadd(), @xzprojective.montgomery_xzdouble(), @curve25519.curve25519(), curve25519x()]))
  let t347 = @simp.gen_rewrite_rule(fn(x346 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x346
  }, @list.List([@pair.pair_eq()]))
  let t349 = @tactics.first_x_assum(fn(x348 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x343 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s344 = @tactics.mp_tac(x343)
      fn(x345 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s344(x345)
      }
    })(t347(x348))
  })
  let t342 = @tactics.match_mp_tac(@theorems.eq_imp())
  let t341 = @simp.asm_simp_tac(@list.List([@ringtheory.ring_of_num_v1(), @ringtheory.field_nontrivial()]))
  let t340 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t339 = @simp.rewrite_tac(@list.List([@curve25519.p_25519()]))
  let t338 = @simp.asm_simp_tac(@list.List([montgomery_nonsingular_curve25519x()]))
  let t336 = @equal.gsym(curve25519x_group())
  let t337 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(curve25519x()), t336]))
  let t331 = @simp.rewrite_tac(@list.List([@arith.add_clauses()]))
  let t324 = @term_syntax.parse_term("(ring_of_int((f : Ring[A]), (Xn : Int)), ring_of_int(f, (Zn : Int)))")
  let t325 = @term_syntax.parse_term("(ring_of_int((f : Ring[A]), (Xm : Int)), ring_of_int(f, (Zm : Int)))")
  let t326 = @term_syntax.parse_term("(ring_of_num((f : Ring[A]), (x : Num)), ring_1(f))")
  let t327 = @term_syntax.parse_term("(m : Num)")
  let t328 = @term_syntax.parse_term("SOME((ring_of_num((f : Ring[A]), (x : Num)), (y : A)))")
  let t329 = @term_syntax.parse_term("ring_of_num((f : Ring[A]), 1)")
  let t330 = @term_syntax.parse_term("ring_of_num((f : Ring[A]), A_25519)")
  let t332 = @tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : Ring[A])"), t330, t329, t328, t327, t326, t325, t324]), @xzprojective.montgomery_xzdiffadd_group())), t331)
  let t323 = @simp.rewrite_tac(@list.List([@arith.add_clauses()]))
  let t318 = @term_syntax.parse_term("(ring_of_int((f : Ring[A]), (Xn : Int)), ring_of_int(f, (Zn : Int)))")
  let t319 = @term_syntax.parse_term("(m : Num)")
  let t320 = @term_syntax.parse_term("SOME((ring_of_num((f : Ring[A]), (x : Num)), (y : A)))")
  let t321 = @term_syntax.parse_term("ring_of_num((f : Ring[A]), 1)")
  let t322 = @term_syntax.parse_term("ring_of_num((f : Ring[A]), A_25519)")
  let t333 = @tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : Ring[A])"), t322, t321, t320, t319, t318]), @xzprojective.montgomery_xzdouble_group())), t323)
  let t317 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("2 * ((m : Num) + 1) == 2 * m + 1 + 1"))]))
  let t312 = @term_syntax.parse_term("(ring_of_int((f : Ring[A]), (Xm : Int)), ring_of_int(f, (Zm : Int)))")
  let t313 = @term_syntax.parse_term("(m : Num) + 1")
  let t314 = @term_syntax.parse_term("SOME((ring_of_num((f : Ring[A]), (x : Num)), (y : A)))")
  let t315 = @term_syntax.parse_term("ring_of_num((f : Ring[A]), 1)")
  let t316 = @term_syntax.parse_term("ring_of_num((f : Ring[A]), A_25519)")
  let t334 = @tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : Ring[A])"), t316, t315, t314, t313, t312]), @xzprojective.montgomery_xzdouble_group())), t317)
  let t305 = @term_syntax.parse_term("(ring_of_int((f : Ring[A]), (Xn : Int)), ring_of_int(f, (Zn : Int)))")
  let t306 = @term_syntax.parse_term("(ring_of_int((f : Ring[A]), (Xm : Int)), ring_of_int(f, (Zm : Int)))")
  let t307 = @term_syntax.parse_term("(ring_of_num((f : Ring[A]), (x : Num)), ring_1(f))")
  let t308 = @term_syntax.parse_term("(m : Num)")
  let t309 = @term_syntax.parse_term("SOME((ring_of_num((f : Ring[A]), (x : Num)), (y : A)))")
  let t310 = @term_syntax.parse_term("ring_of_num((f : Ring[A]), 1)")
  let t311 = @term_syntax.parse_term("ring_of_num((f : Ring[A]), A_25519)")
  let t335 = @list.List([@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : Ring[A])"), t311, t310, t309, t308, t307, t306, t305]), @xzprojective.montgomery_xzdiffadd_group())), t334, t333, t332])
  let t304 = @simp.rewrite_tac(@list.List([@calc_num.arith_eq(), x25519_ladderstep()]))
  let t300 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("MOD((n : Num), 2) == (b : Num) → b == 1 || b == 0")))
  let t301 = @tactics.disj_cases_then(fn(x297 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s298 = @tactics.subst_all_tac(x297)
    fn(x299 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s298(x299)
    }
  })
  let t303 = @tactics.first_x_assum(fn(x302 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    t301(t300(x302))
  })
  let t295 = @simp.asm_simp_tac(@list.List([@ringtheory.ring_div_1(), @ringtheory.ring_of_num_v1(), @ringtheory.ring_1_v1(), @ringtheory.field_nontrivial()]))
  let t296 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@xzprojective.montgomery_xz()])), t295), @tactics.all_tac])
  let t294 = @tactics.subgoal_then(@term_syntax.parse_term("montgomery_xz((f : Ring[A]), SOME((ring_of_num(f, (x : Num)), (y : A))), (ring_of_num(f, x), ring_1(f)))"), fn(x291 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s292 = @tactics.assume_tac(x291)
    fn(x293 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s292(x293)
    }
  })
  let t290 = @list.List([@tactics.then_tac(@tactics.map_every(fn(x287 : String) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s288 = @simp.expand_tac(x287)
    fn(x289 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s288(x289)
    }
  }, @list.List(["m", "b"])), @int.arith_tac), @tactics.strip_tac])
  let t286 = @tactics.subgoal_then(@term_syntax.parse_term("(n : Num) == 2 * (m : Num) + (b : Num)"), fn(x283 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s284 = @tactics.subst_all_tac(x283)
    fn(x285 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s284(x285)
    }
  })
  let t282 = @simp.abbrev_tac(@term_syntax.parse_term("(b : Num) == MOD((n : Num), 2)"))
  let t281 = @simp.abbrev_tac(@term_syntax.parse_term("(m : Num) == DIV((n : Num), 2)"))
  let t280 = @tactics.conv_tac(@equal.land_conv(@equal.once_depth_conv(@pair.let_conv)))
  let t279 = @tactics.disch_then(fn(x276 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s277 = @tactics.subst1_tac(x276)
    fn(x278 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s277(x278)
    }
  })
  let t272 = @term_syntax.parse_term("(Zm : Int)")
  let t273 = @term_syntax.parse_term("(Xm : Int)")
  let t274 = @term_syntax.parse_term("(Zn : Int)")
  let t275 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(Xn : Int)"), t274, t273, t272]))
  let t271 = @simp.rewrite_tac(@list.List([@pair.forall_pair_thm()]))
  let t269 = @term_syntax.parse_term("(P : ((Int, Int), Int, Int))")
  let t270 = @tactics.spec_tac(@term_syntax.parse_term("(P : ((Int, Int), Int, Int))"), t269)
  let t268 = @tactics.pop_assum(fn(x265 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s266 = @tactics.mp_tac(x265)
    fn(x267 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s266(x267)
    }
  })
  let t264 = @simp.abbrev_tac(@term_syntax.parse_term("(P : ((Int, Int), Int, Int)) == x25519_ladder(DIV((n : Num), 2), (int_of_num((x : Num)), int_of_num(1)))"))
  let t263 = @simp.asm_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(DIV((n : Num), 2) < n) == !(n == 0)"))]))
  let t258 = @term_syntax.parse_term("DIV((n : Num), 2)")
  let t261 = @tactics.first_x_assum(fn(x260 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x255 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s256 = @tactics.mp_tac(x255)
      fn(x257 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s256(x257)
      }
    })(((x259 : @kernel.Thm) => @bool.spec(t258, x259))(x260))
  })
  let t254 = @simp.rewrite_tac(@list.List([@ringtheory.ring_of_int_of_num()]))
  let t253 = @simp.asm_simp_tac(@list.List([@ringtheory.field_nontrivial(), @ringtheory.ring_div_1(), @ringtheory.ring_of_int_v1()]))
  let t252 = @simp.rewrite_tac(@list.List([@equal.gsym(@ringtheory.ring_of_int_clauses())]))
  let t251 = @simp.rewrite_tac(@list.List([@ringtheory.ring_of_int_v1()]))
  let t250 = @simp.rewrite_tac(@list.List([@xzprojective.montgomery_xz()]))
  let t249 = @tactics.conv_tac(@pair.let_conv)
  let t248 = @simp.asm_simp_tac(@list.List([curve25519x_group_v1()]))
  let t262 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@grouptheory.group_pow(), @grouptheory.group_pow_1(), @arith.add_clauses()])), t248), t249), t250), t251), t252), t253), t254), t261])
  let t247 = @simp.once_rewrite_tac(@list.List([x25519_ladder()]))
  let t246 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t245 = @tactics.match_mp_tac(@arith.num_wf())
  let t244 = @tactics.repeat_tac(@tactics.gen_tac)
  let t362 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.right_forall_imp_thm()])), t244), @tactics.strip_tac), t245), t246), @tactics.disch_tac), t247), @class.cond_cases_tac), t262), t263), t264), t268), t270), t271), t275), t279), t280), t281), t282), t286), t290), t294), t296), t303), t304), @pair.let_tac), @tactics.conj_tac), t335), t337), t338), t339), t340), t341), t342), @tactics.ap_term_tac), t349), t350), t351), t356), t357), t358), t359), t360), t361)
  purex25519_ladder_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ x : Num, ∀ y : A, ∀ n : Num, field(f) && ring_char(f) == p_25519 && IN(SOME((ring_of_num(f, x), y)), group_carrier(curve25519x_group(f))) && !(ring_of_num(f, x) == ring_0(f)) → LET(fn { ((X, Z), X', Z') => LET_END(montgomery_xz(f, group_pow(curve25519x_group(f), SOME((ring_of_num(f, x), y)), n), (ring_of_int(f, X), ring_of_int(f, Z))) && montgomery_xz(f, group_pow(curve25519x_group(f), SOME((ring_of_num(f, x), y)), n + 1), (ring_of_int(f, X'), ring_of_int(f, Z')))) }, x25519_ladder(n, (int_of_num(x), int_of_num(1))))"), t362))
}

///|
let purex25519_ladder_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PUREX25519_LADDER")

///|
/// `PUREX25519_LADDER`
pub fn purex25519_ladder() -> @kernel.Thm {
  purex25519_ladder_c.get()
}

///|
/// PUREX25519_BOUND
fn step_27() -> Unit raise {
  let t367 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t366 = @simp.asm_rewrite_tac(@list.List([@arith.mod_lt_eq_lt(), @curve25519.p_25519()]))
  let t365 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([]))))
  let t364 = @tactics.conv_tac(@equal.top_depth_conv(@pair.let_conv))
  let t363 = @simp.rewrite_tac(@list.List([purex25519_def()]))
  let t368 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t363), @pair.let_tac), t364), t365), t366), t367)
  purex25519_bound_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ q : Num, purex25519((n, q)) < p_25519"), t368))
}

///|
let purex25519_bound_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PUREX25519_BOUND")

///|
/// `PUREX25519_BOUND`
pub fn purex25519_bound() -> @kernel.Thm {
  purex25519_bound_c.get()
}

///|
/// PUREX25519
fn step_28() -> Unit raise {
  let t498 = @simp.asm_rewrite_tac(@list.List([@int.num_divides(), @equal.gsym(@int.int_rem_eq_0()), @int.int_rem_rem()]))
  let t497 = @simp.simp_tac(@list.List([@prime.prime_coprime_eq(), @curve25519.prime_p25519()]))
  let t494 = @simp.rewrite_tac(@list.List([@pocklington.inverse_mod_lmul_eq()]))
  let t495 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@int.int_of_num_clauses(), @equal.gsym(@int.num_congruent())])), t494)
  let t493 = @simp.asm_rewrite_tac(@list.List([@int.int_cong_rrem(), @integer.int_cong_refl()]))
  let t496 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@integer.int_cong_lmul()), t493), t495])
  let t492 = @tactics.exists_tac(@term_syntax.parse_term("int_of_num(inverse_mod(p_25519, num_of_int(rem((Zn : Int), int_of_num(p_25519))))) * int_of_num(num_of_int(rem(Zn, int_of_num(p_25519))))"))
  let t491 = @tactics.match_mp_tac(@integer.int_cong_trans())
  let t490 = @simp.asm_rewrite_tac(@list.List([@ringtheory.ring_of_int_clauses(), @ringtheory.ring_of_int_eq()]))
  let t489 = @simp.rewrite_tac(@list.List([@equal.gsym(@ringtheory.ring_of_int_of_num()), @ringtheory.ring_of_int_v1()]))
  let t488 = @tactics.match_mp_tac(@ringtheory.ring_linv_unique())
  let t487 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t485 = @simp.asm_simp_tac(@list.List([]))
  let t484 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(f : Ring[A])"), @ringtheory.ring_of_int_rem()))
  let t483 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@ringtheory.ring_of_int_of_num())]))
  let t482 = @simp.rewrite_tac(@list.List([@ringtheory.ring_div(), @ringtheory.ring_of_num_mul()]))
  let t481 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t479 = @simp.asm_simp_tac(@list.List([]))
  let t478 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(f : Ring[A])"), @ringtheory.ring_of_num_mod()))
  let t477 = @tactics.first_x_assum(fn(x476 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x473 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s474 = @tactics.subst1_tac(x473)
      fn(x475 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s474(x475)
      }
    })(@equal.sym(x476))
  })
  let t472 = @simp.asm_simp_tac(@list.List([@ringtheory.ring_of_int_eq_0(), @equal.gsym(@int.int_rem_eq_0()), @ringtheory.ring_of_num_0()]))
  let t471 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@int.int_of_num_eq())]))
  let t469 = @simp.rewrite_tac(@list.List([@int.int_rem_pos_eq(), @curve25519.p_25519(), @int.int_of_num_eq(), @calc_num.arith_eq()]))
  let t470 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.conj_tac, @tactics.match_mp_tac(@int.int_of_num_of_int())), t469), @tactics.all_tac])
  let t468 = @tactics.subgoal_then(@term_syntax.parse_term("int_of_num(num_of_int(rem((Xn : Int), int_of_num(p_25519)))) == rem(Xn, int_of_num(p_25519)) && int_of_num(num_of_int(rem((Zn : Int), int_of_num(p_25519)))) == rem(Zn, int_of_num(p_25519))"), @tactics.strip_assume_tac)
  let t467 = @simp.rewrite_tac(@list.List([@xzprojective.montgomery_xz(), @xzprojective.montgomery_xmap()]))
  let t466 = @simp.rewrite_tac(@list.List([@ind_types.forall_option_thm(), @pair.forall_pair_thm()]))
  let t464 = @term_syntax.parse_term("(Q : Option[(A, A)])")
  let t465 = @tactics.spec_tac(@term_syntax.parse_term("group_pow(curve25519x_group((f : Ring[A])), SOME((ring_of_num(f, (q : Num)), (y : A))), (n : Num))"), t464)
  let t463 = @tactics.disch_then(fn(x462 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x459 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s460 = @tactics.mp_tac(x459)
      fn(x461 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s460(x461)
      }
    })(@bool.conjunct1(x462))
  })
  let t458 = @tactics.conv_tac(@equal.top_depth_conv(@pair.let_conv))
  let t457 = @tactics.disch_then(fn(x454 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s455 = @tactics.subst1_tac(x454)
    fn(x456 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s455(x456)
    }
  })
  let t450 = @term_syntax.parse_term("(Zm : Int)")
  let t451 = @term_syntax.parse_term("(Xm : Int)")
  let t452 = @term_syntax.parse_term("(Zn : Int)")
  let t453 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(Xn : Int)"), t452, t451, t450]))
  let t449 = @simp.rewrite_tac(@list.List([@pair.forall_pair_thm()]))
  let t447 = @term_syntax.parse_term("(P : ((Int, Int), Int, Int))")
  let t448 = @tactics.spec_tac(@term_syntax.parse_term("(P : ((Int, Int), Int, Int))"), t447)
  let t446 = @tactics.pop_assum(fn(x443 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s444 = @tactics.mp_tac(x443)
    fn(x445 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s444(x445)
    }
  })
  let t442 = @simp.abbrev_tac(@term_syntax.parse_term("(P : ((Int, Int), Int, Int)) == x25519_ladder((n : Num), (int_of_num((q : Num)), int_of_num(1)))"))
  let t441 = @simp.asm_rewrite_tac(@list.List([@ringtheory.ring_of_num_eq_0(), @int.divides_mod(), @ringtheory.ring_of_num_0()]))
  let t437 = @term_syntax.parse_term("(n : Num)")
  let t438 = @term_syntax.parse_term("(y : A)")
  let t439 = @term_syntax.parse_term("(q : Num)")
  let t440 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : Ring[A])"), t439, t438, t437]), purex25519_ladder()))
  let t436 = @simp.asm_simp_tac(@list.List([@int.divides_mod(), purex25519_def(), @ringtheory.ring_of_num_0()]))
  let t433 = @simp.gen_rewrite_rule(fn(x430 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s431 = @equal.rand_conv(x430)
    fn(x432 : @kernel.Term) -> @kernel.Thm raise {
      s431(x432)
    }
  }, @list.List([@ringtheory.ring_of_num_eq_0()]))
  let t435 = @tactics.first_x_assum(fn(x434 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x427 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s428 = @tactics.mp_tac(x427)
      fn(x429 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s428(x429)
      }
    })(t433(x434))
  })
  let t426 = @tactics.disch_then(fn(x423 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s424 = @tactics.subst_all_tac(x423)
    fn(x425 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s424(x425)
    }
  })
  let t420 = @simp.gen_rewrite_rule(fn(x417 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s418 = @equal.land_conv(x417)
    fn(x419 : @kernel.Term) -> @kernel.Thm raise {
      s418(x419)
    }
  }, @list.List([@xzprojective.montgomery_xmap()]))
  let t422 = @tactics.first_x_assum(fn(x421 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x414 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s415 = @tactics.mp_tac(x414)
      fn(x416 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s415(x416)
      }
    })(t420(x421))
  })
  let t412 = @simp.asm_rewrite_tac(@list.List([@xzprojective.montgomery_xmap()]))
  let t411 = @simp.asm_simp_tac(@list.List([@int.divides_mod(), purex25519_def(), @ringtheory.ring_of_num_0()]))
  let t408 = @simp.gen_rewrite_rule(fn(x407 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x407
  }, @list.List([@ringtheory.ring_of_num_eq_0()]))
  let t410 = @tactics.first_x_assum(fn(x409 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x404 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s405 = @tactics.mp_tac(x404)
      fn(x406 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s405(x406)
      }
    })(t408(x409))
  })
  let t403 = @tactics.disch_then(fn(x400 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s401 = @tactics.subst1_tac(x400)
    fn(x402 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s401(x402)
    }
  })
  let t399 = @simp.asm_rewrite_tac(@list.List([]))
  let t397 = @term_syntax.parse_term("(n : Num)")
  let t398 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : Ring[A])"), t397]), group_pow_curve25519x_torsion()))
  let t396 = @tactics.disch_then(fn(x393 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s394 = @tactics.subst_all_tac(x393)
    fn(x395 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s394(x395)
    }
  })
  let t392 = @list.List([@meson.asm_meson_tac(@list.List([curve25519x_group_v1(), @sets.in_()])), @tactics.all_tac])
  let t391 = @simp.asm_rewrite_tac(@list.List([@ringtheory.ring_of_num_0()]))
  let t388 = @term_syntax.parse_term("(y : A)")
  let t389 = @term_syntax.parse_term("0")
  let t390 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : Ring[A])"), t389, t388]), specially_nonsingular_curve25519x()))
  let t387 = @tactics.undisch_then(@term_syntax.parse_term("(x : A) == ring_0((f : Ring[A]))"), fn(x384 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s385 = @tactics.subst_all_tac(x384)
    fn(x386 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s385(x386)
    }
  })
  let t413 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@xzprojective.montgomery_xmap()])), @tactics.strip_tac), t387), t390), t391), @tactics.ants_tac), t392), t396), t398), t399), t403), t410), t411), @class.cond_cases_tac), t412), @tactics.strip_tac])
  let t383 = @class.asm_cases_tac(@term_syntax.parse_term("ring_of_num((f : Ring[A]), (q : Num)) == ring_0(f)"))
  let t380 = @term_syntax.parse_term("(y : A)")
  let t381 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : A)"), t380]))
  let t379 = @simp.asm_simp_tac(@list.List([@ringtheory.ring_of_num_eq_0(), @int.divides_mod(), @ringtheory.ring_of_num_0()]))
  let t378 = @tactics.disch_then(fn(x377 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x374 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s375 = @tactics.mp_tac(x374)
      fn(x376 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s375(x376)
      }
    })(@equal.sym(x377))
  })
  let t373 = @tactics.replicate_tac(3, @tactics.disch_tac)
  let t372 = @simp.simp_tac(@list.List([curve25519x_group_v1(), purex25519_def(), @xzprojective.montgomery_xmap()]))
  let t382 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@equal.gsym(curve25519x_group_v1()), @grouptheory.group_pow_id(), @theorems.imp_conj()])), t372), t373), t378), t379), t381])
  let t371 = @simp.rewrite_tac(@list.List([@ind_types.forall_option_thm(), @pair.forall_pair_thm()]))
  let t369 = @term_syntax.parse_term("(q : Num)")
  let t370 = @term_syntax.parse_term("(n : Num)")
  let t499 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(f : Ring[A])"), t370, t369])), t371), @tactics.conj_tac), t382), t383), t413), t422), t426), t435), t436), @tactics.disch_tac), t440), t441), t442), t446), t448), t449), t453), t457), t458), t463), t465), t466), t467), t468), t470), t471), t472), @tactics.gen_tac), @tactics.strip_tac), t477), t478), t479), t481), t482), t483), t484), t485), t487), @tactics.ap_term_tac), t488), t489), t490), t491), t492), @tactics.conj_tac), t496), t497), t498)
  purex25519_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ n : Num, ∀ q : Num, ∀ Q : Option[(A, A)], field(f) && ring_char(f) == p_25519 && IN(Q, group_carrier(curve25519x_group(f))) && montgomery_xmap(f, Q) == ring_of_num(f, q) → montgomery_xmap(f, group_pow(curve25519x_group(f), Q, n)) == ring_of_num(f, purex25519((n, q)))"), t499))
}

///|
let purex25519_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PUREX25519")

///|
/// `PUREX25519`
pub fn purex25519() -> @kernel.Thm {
  purex25519_c.get()
}

///|
/// PUREX25519_UNIQUE
fn step_29() -> Unit raise {
  let t540 = @simp.rewrite_tac(@list.List([square_roots_sqintmod_field()]))
  let t539 = @simp.rewrite_tac(@list.List([@int.int_of_num_clauses(), @ringtheory.ring_of_int_of_num()]))
  let t538 = @simp.rewrite_tac(@list.List([@ringtheory.ring_of_int_clauses()]))
  let t537 = @simp.rewrite_tac(@list.List([@class.not_imp(), @equal.gsym(@ringtheory.ring_of_int_of_num())]))
  let t536 = @simp.simp_tac(@list.List([@ringtheory.ring_of_num_1(), @ringtheory.ring_mul_lid(), @ringtheory.ring_pow_v1()]))
  let t535 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((p : Bool) && (q : Bool)) == !(p → !q)"))]))
  let t534 = @simp.asm_rewrite_tac(@list.List([@xzprojective.montgomery_xmap(), @ringtheory.ring_of_num_v1()]))
  let t533 = @tactics.exists_tac(@term_syntax.parse_term("ring_of_num(sqintmod_field, (q : Num))"))
  let t532 = @simp.rewrite_tac(@list.List([@montgomery.montgomery_curve()]))
  let t531 = @simp.once_rewrite_tac(@list.List([@pair.exists_pair_thm()]))
  let t530 = @simp.asm_rewrite_tac(@list.List([@xzprojective.montgomery_xmap()]))
  let t529 = @class.asm_cases_tac(@term_syntax.parse_term("ring_of_num(sqintmod_field, (q : Num)) == ring_0(sqintmod_field)"))
  let t528 = @simp.rewrite_tac(@list.List([@montgomery.montgomery_curve(), curve25519x()]))
  let t527 = @simp.rewrite_tac(@list.List([@ind_types.exists_option_thm()]))
  let t526 = @simp.rewrite_tac(@list.List([@sets.in_()]))
  let t525 = @simp.asm_simp_tac(@list.List([field_sqintmod_field(), ring_char_sqintmod_field(), curve25519x_group_v1()]))
  let t523 = @simp.asm_simp_tac(@list.List([field_sqintmod_field(), ring_char_sqintmod_field()]))
  let t519 = @term_syntax.parse_term("(Q : Option[((Int, Int), Int, Int)])")
  let t520 = @term_syntax.parse_term("(q : Num)")
  let t521 = @term_syntax.parse_term("(n : Num)")
  let t522 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("sqintmod_field"), t521, t520, t519]), purex25519()))
  let t516 = @term_syntax.parse_term("(Q : Option[((Int, Int), Int, Int)])")
  let t524 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x518 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x513 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s514 = @tactics.mp_tac(x513)
      fn(x515 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s514(x515)
      }
    })(((x517 : @kernel.Thm) => @bool.spec(t516, x517))(x518))
  }), t522), t523)])
  let t512 = @tactics.subgoal_then(@term_syntax.parse_term("∃ Q : Option[((Int, Int), Int, Int)], IN(Q, group_carrier(curve25519x_group(sqintmod_field))) && montgomery_xmap(sqintmod_field, Q) == ring_of_num(sqintmod_field, (q : Num))"), @tactics.strip_assume_tac)
  let t511 = @list.List([@tactics.all_tac, @simp.asm_simp_tac(@list.List([@ringtheory.ring_of_num_eq(), purex25519_bound(), @arith.mod_lt(), @int.cong_v1(), ring_char_sqintmod_field()]))])
  let t510 = @tactics.subgoal_then(@term_syntax.parse_term("ring_of_num(sqintmod_field, (s : Num)) == ring_of_num(sqintmod_field, purex25519(((n : Num), (q : Num))))"), fn(x507 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s508 = @tactics.mp_tac(x507)
    fn(x509 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s508(x509)
    }
  })
  let t505 = @simp.simp_tac(@list.List([purex25519(), field_sqintmod_field(), ring_char_sqintmod_field()]))
  let t504 = @simp.rewrite_tac(@list.List([purex25519_bound()]))
  let t506 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x503 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x500 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s501 = @tactics.subst1_tac(x500)
      fn(x502 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s501(x502)
      }
    })(@equal.sym(x503))
  }), t504), t505), @tactics.strip_tac])
  let t541 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.eq_tac), t506), t510), t511), t512), t524), t525), t526), t527), t528), t529), t530), t531), t532), t533), t534), t535), t536), t537), t538), t539), t540)
  purex25519_unique_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ q : Num, ∀ s : Num, (purex25519((n, q)) == s) == (s < p_25519 && (∀ Q : Option[((Int, Int), Int, Int)], IN(Q, group_carrier(curve25519x_group(sqintmod_field))) && montgomery_xmap(sqintmod_field, Q) == ring_of_num(sqintmod_field, q) → montgomery_xmap(sqintmod_field, group_pow(curve25519x_group(sqintmod_field), Q, n)) == ring_of_num(sqintmod_field, s)))"), t541))
}

///|
let purex25519_unique_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PUREX25519_UNIQUE")

///|
/// `PUREX25519_UNIQUE`
pub fn purex25519_unique() -> @kernel.Thm {
  purex25519_unique_c.get()
}

///|
/// purex25519
fn step_30() -> Unit raise {
  let t545 = @meson.meson_tac(@list.List([]))
  let t544 = @simp.rewrite_tac(@list.List([@equal.gsym(purex25519_unique())]))
  let t543 = @tactics.match_mp_tac(@class.select_unique())
  let t542 = @tactics.conv_tac(@equal.sym_conv)
  let t546 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t542), t543), t544), t545)
  purex25519_v1_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ q : Num, purex25519((n, q)) == select((s : Num) => s < p_25519 && (∀ Q : Option[((Int, Int), Int, Int)], IN(Q, group_carrier(curve25519x_group(sqintmod_field))) && montgomery_xmap(sqintmod_field, Q) == ring_of_num(sqintmod_field, q) → montgomery_xmap(sqintmod_field, group_pow(curve25519x_group(sqintmod_field), Q, n)) == ring_of_num(sqintmod_field, s)))"), t546))
}

///|
let purex25519_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("purex25519")

///|
/// `purex25519`
pub fn purex25519_v1() -> @kernel.Thm {
  purex25519_v1_c.get()
}

///|
/// PUREX25519_MOD
fn step_31() -> Unit raise {
  let t547 = @simp.rewrite_tac(@list.List([purex25519_v1(), @equal.gsym(ring_char_sqintmod_field()), @ringtheory.ring_of_num_mod()]))
  purex25519_mod_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ q : Num, purex25519((n, MOD(q, p_25519))) == purex25519((n, q))"), t547))
}

///|
let purex25519_mod_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PUREX25519_MOD")

///|
/// `PUREX25519_MOD`
pub fn purex25519_mod() -> @kernel.Thm {
  purex25519_mod_c.get()
}

///|
/// PUREX25519_UNIQUE_IMP
fn step_32() -> Unit raise {
  let t551 = @simp.asm_rewrite_tac(@list.List([field_sqintmod_field(), ring_char_sqintmod_field()]))
  let t550 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t549 = @tactics.repeat_tac(@tactics.strip_tac)
  let t548 = @simp.asm_rewrite_tac(@list.List([purex25519_unique()]))
  let t552 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t548), t549), t550), t551)
  purex25519_unique_imp_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ q : Num, ∀ s : Num, s < p_25519 && (∀ f : Ring[(Int, Int)], ∀ Q : Option[((Int, Int), Int, Int)], field(f) && ring_char(f) == p_25519 && IN(Q, group_carrier(curve25519x_group(f))) && montgomery_xmap(f, Q) == ring_of_num(f, q) → montgomery_xmap(f, group_pow(curve25519x_group(f), Q, n)) == ring_of_num(f, s)) → purex25519((n, q)) == s"), t552))
}

///|
let purex25519_unique_imp_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PUREX25519_UNIQUE_IMP")

///|
/// `PUREX25519_UNIQUE_IMP`
pub fn purex25519_unique_imp() -> @kernel.Thm {
  purex25519_unique_imp_c.get()
}

///|
/// rfcx25519
fn step_33() -> Unit raise {
  rfcx25519_c.set(@define.define_(@term_syntax.parse_term("(rfcx25519 : ((Num, Num)) -> Num)(((n : Num), (q : Num))) == purex25519((EXP(2, 254) + (MOD(n, EXP(2, 254)) - MOD(n, 8)), MOD(q, EXP(2, 255))))")))
}

///|
let rfcx25519_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("rfcx25519")

///|
/// `rfcx25519`
pub fn rfcx25519() -> @kernel.Thm {
  rfcx25519_c.get()
}

///|
/// RFCX25519_PUREX25519
fn step_34() -> Unit raise {
  let t560 = @tactics.match_mp_tac(@arith.mod_lt())
  let t559 = @simp.rewrite_tac(@list.List([@arith.sub_0()]))
  let t558 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t557 = @simp.rewrite_tac(@list.List([@arith.mod_mult_add()]))
  let t556 = @simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Num) + 8 * (i : Num) == 1 * a + 8 * i"))]))
  let t555 = @simp.asm_simp_tac(@list.List([@arith.mod_lt()]))
  let t554 = @simp.rewrite_tac(@list.List([rfcx25519()]))
  let t553 = @tactics.repeat_tac(@tactics.strip_tac)
  let t561 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.imp_conj(), @theorems.right_forall_imp_thm(), @sets.forall_in_gspec()])), t553), t554), @tactics.ap_term_tac), @tactics.binop_tac), t555), t556), t557), t558), t559), @tactics.ap_term_tac), t560), @int.asm_arith_tac)
  rfcx25519_purex25519_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ q : Num, IN(n, {EXP(2, 254) + 8 * (i : Num) | i < EXP(2, 251)}) && q < EXP(2, 255) → rfcx25519((n, q)) == purex25519((n, q))"), t561))
}

///|
let rfcx25519_purex25519_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("RFCX25519_PUREX25519")

///|
/// `RFCX25519_PUREX25519`
pub fn rfcx25519_purex25519() -> @kernel.Thm {
  rfcx25519_purex25519_c.get()
}

///|
/// RFCX25519_BASE_NONZERO
fn step_35() -> Unit raise {
  let t623 = @simp.rewrite_tac(@list.List([]))
  let t622 = @tactics.conv_tac(@equal.land_conv(@computegroup.ecgroup_pow_conv))
  let t621 = @simp.asm_rewrite_tac(@list.List([@curve25519.curve25519_group_v1()]))
  let t620 = @tactics.conv_tac(@int.int_reduce_conv)
  let t619 = @simp.rewrite_tac(@list.List([@equal.gsym(@int.int_of_num_clauses())]))
  let t618 = @simp.rewrite_tac(@list.List([@curve25519.p_25519(), @curve25519.a_25519(), @ringtheory.integer_mod_ring_clauses(), @ringtheory.in_integer_mod_ring_carrier()]))
  let t617 = @simp.rewrite_tac(@list.List([@curve25519.montgomery_nonsingular_curve25519(), @equal.gsym(@curve25519.curve25519())]))
  let t616 = @simp.simp_tac(@list.List([@equal.gsym(@curve25519.curve25519_group()), @grouptheory.group_pow_v1(), @curve25519.generator_in_group_carrier_curve25519()]))
  let t614 = @tactics.disch_then(fn(x611 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s612 = @tactics.subst1_tac(x611)
    fn(x613 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s612(x613)
    }
  })
  let t610 = @tactics.conv_tac(@int.int_reduce_conv)
  let t609 = @simp.rewrite_tac(@list.List([@curve25519.p_25519()]))
  let t615 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@xzprojective.montgomery_xmap(), @curve25519.c_25519(), @ringtheory.integer_mod_ring_clauses()])), t609), t610), t614])
  let t608 = @simp.asm_rewrite_tac(@list.List([@ringtheory.integer_mod_ring_char(), @ringtheory.ring_of_num_0()]))
  let t607 = @simp.rewrite_tac(@list.List([@ringtheory.field_integer_mod_ring(), @curve25519.prime_p25519()]))
  let t606 = @simp.simp_tac(@list.List([@grouptheory.group_pow_v1(), @curve25519.generator_in_group_carrier_curve25519()]))
  let t605 = @simp.rewrite_tac(@list.List([curve25519x_curve25519_group()]))
  let t601 = @term_syntax.parse_term("C_25519")
  let t602 = @term_syntax.parse_term("9")
  let t603 = @term_syntax.parse_term("(m : Num)")
  let t604 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("integer_mod_ring(p_25519)"), t603, t602, t601]), purex25519()))
  let t597 = @term_syntax.parse_term("group_pow(curve25519_group, C_25519, (m : Num))")
  let t598 = @term_syntax.parse_term("int_of_num(1)")
  let t599 = @term_syntax.parse_term("int_of_num(A_25519)")
  let t600 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("integer_mod_ring(p_25519)"), t599, t598, t597]), @xzprojective.montgomery_xmap_eq_0()))
  let t592 = @drule.match_mp(@int.divides_le())
  let t594 = @tactics.disch_then(fn(x593 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x589 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s590 = @tactics.mp_tac(x589)
      fn(x591 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s590(x591)
      }
    })(t592(x593))
  })
  let t588 = @simp.rewrite_tac(@list.List([]))
  let t587 = @tactics.conv_tac(@equal.once_depth_conv(@prime.coprime_conv))
  let t586 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t585 = @simp.rewrite_tac(@list.List([@curve25519.n_25519()]))
  let t582 = @drule.match_mp(@int.number_rule(@term_syntax.parse_term("divides((p : Num), (d : Num) * (n : Num) * (e : Num)) → coprime((p, d * e)) → divides(p, n)")))
  let t584 = @tactics.disch_then(fn(x583 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x579 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s580 = @tactics.mp_tac(x579)
      fn(x581 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s580(x581)
      }
    })(t582(x583))
  })
  let t578 = @simp.expand_tac("m")
  let t577 = @simp.rewrite_tac(@list.List([@curve25519.group_element_order_curve25519_c25519()]))
  let t595 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@grouptheory.group_pow_eq_id(), @curve25519.generator_in_group_carrier_curve25519()])), t577), t578), t584), t585), t586), t587), t588), t594), @int.asm_arith_tac)
  let t596 = @list.List([@simp.simp_tac(@list.List([@grouptheory.group_pow_mul(), @curve25519.generator_in_group_carrier_curve25519()])), t595])
  let t576 = @tactics.subgoal_then(@term_syntax.parse_term("group_pow(curve25519_group, C_25519, (m : Num) * 2) == group_id(curve25519_group)"), fn(x573 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s574 = @tactics.mp_tac(x573)
    fn(x575 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s574(x575)
    }
  })
  let t572 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t571 = @simp.abbrev_tac(@term_syntax.parse_term("(m : Num) == 8 * (EXP(2, 251) + DIV((n : Num), 8))"))
  let t570 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("EXP(2, 254) + ((n : Num) - MOD(n, EXP(2, 3))) == 8 * (EXP(2, 251) + DIV(n, 8))"))]))
  let t568 = @term_syntax.parse_term("(n : Num)")
  let t569 = @tactics.spec_tac(@term_syntax.parse_term("MOD((n : Num), EXP(2, 254))"), t568)
  let t567 = @tactics.mp_tac(@int.arith_rule(@term_syntax.parse_term("MOD((n : Num), EXP(2, 254)) < EXP(2, 254)")))
  let t566 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.mod_mod_exp_min()])), @int.arith_tac), @tactics.all_tac])
  let t565 = @tactics.subgoal_then(@term_syntax.parse_term("MOD((n : Num), 8) == MOD(MOD(n, EXP(2, 254)), EXP(2, 3))"), fn(x562 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s563 = @tactics.subst1_tac(x562)
    fn(x564 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s563(x564)
    }
  })
  let t624 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([rfcx25519()]))), t565), t566), t567), t569), @tactics.gen_tac), @tactics.disch_tac), t570), t571), t572), @tactics.disch_tac), t576), t596), t600), t604), t605), t606), t607), t608), @tactics.ants_tac), t615), t616), t617), t618), t619), t620), @tactics.strip_tac), t621), t622), t623)
  rfcx25519_base_nonzero_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, !(rfcx25519((n, 9)) == 0)"), t624))
}

///|
let rfcx25519_base_nonzero_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("RFCX25519_BASE_NONZERO")

///|
/// `RFCX25519_BASE_NONZERO`
pub fn rfcx25519_base_nonzero() -> @kernel.Thm {
  rfcx25519_base_nonzero_c.get()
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
}

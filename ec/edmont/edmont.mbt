// Translated from upstream EC/edmont.ml; edit this file directly.

///|
/// mcurve_of_ecurve
fn step_1() -> Unit raise {
  mcurve_of_ecurve_c.set(@define.define_(@term_syntax.parse_term("(mcurve_of_ecurve : ((Ring[A], A, A), A) -> (Ring[A], A, A))(((f : Ring[A]), (a : A), (d : A)), (c : A)) == (f, ring_div(f, ring_mul(f, ring_of_num(f, 2), ring_add(f, a, d)), ring_sub(f, a, d)), ring_div(f, ring_div(f, ring_of_num(f, 4), ring_sub(f, a, d)), ring_pow(f, c, 2)))")))
}

///|
let mcurve_of_ecurve_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("mcurve_of_ecurve")

///|
/// `mcurve_of_ecurve`
pub fn mcurve_of_ecurve() -> @kernel.Thm {
  mcurve_of_ecurve_c.get()
}

///|
/// montgomery_of_edwards
fn step_2() -> Unit raise {
  montgomery_of_edwards_c.set(@define.define_(@term_syntax.parse_term("(montgomery_of_edwards : (Ring[A], A, (A, A)) -> Option[(A, A)])((f : Ring[A]), (c : A), ((x : A), (y : A))) == (if (x, y) == (ring_0(f), ring_1(f)) { NONE } else { if (x, y) == (ring_0(f), ring_neg(f, ring_1(f))) { SOME((ring_0(f), ring_0(f))) } else { SOME((ring_div(f, ring_add(f, ring_1(f), y), ring_sub(f, ring_1(f), y)), ring_mul(f, c, ring_div(f, ring_add(f, ring_1(f), y), ring_mul(f, x, ring_sub(f, ring_1(f), y)))))) } })")))
}

///|
let montgomery_of_edwards_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("montgomery_of_edwards")

///|
/// `montgomery_of_edwards`
pub fn montgomery_of_edwards() -> @kernel.Thm {
  montgomery_of_edwards_c.get()
}

///|
/// ecurve_of_mcurve
fn step_3() -> Unit raise {
  ecurve_of_mcurve_c.set(@define.define_(@term_syntax.parse_term("(ecurve_of_mcurve : ((Ring[A], A, A), A) -> (Ring[A], A, A))(((f : Ring[A]), (A : A), (B : A)), (c : A)) == (f, ring_div(f, ring_div(f, ring_add(f, A, ring_of_num(f, 2)), B), ring_pow(f, c, 2)), ring_div(f, ring_div(f, ring_sub(f, A, ring_of_num(f, 2)), B), ring_pow(f, c, 2)))")))
}

///|
let ecurve_of_mcurve_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ecurve_of_mcurve")

///|
/// `ecurve_of_mcurve`
pub fn ecurve_of_mcurve() -> @kernel.Thm {
  ecurve_of_mcurve_c.get()
}

///|
/// edwards_of_montgomery
fn step_4() -> Unit raise {
  edwards_of_montgomery_c.set(@define.define_(@term_syntax.parse_term("(edwards_of_montgomery : (Ring[A], A, Option[(A, A)]) -> (A, A))((f : Ring[A]), (c : A), NONE) == (ring_0(f), ring_1(f)) && edwards_of_montgomery(f, c, SOME(((x : A), (y : A)))) == (if (x, y) == (ring_0(f), ring_0(f)) { (ring_0(f), ring_neg(f, ring_1(f))) } else { (ring_mul(f, c, ring_div(f, x, y)), ring_div(f, ring_sub(f, x, ring_of_num(f, 1)), ring_add(f, x, ring_of_num(f, 1)))) })")))
}

///|
let edwards_of_montgomery_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("edwards_of_montgomery")

///|
/// `edwards_of_montgomery`
pub fn edwards_of_montgomery() -> @kernel.Thm {
  edwards_of_montgomery_c.get()
}

///|
/// ECURVE_OF_MCURVE_OF_ECURVE
fn step_5() -> Unit raise {
  let t2 = @simp.rewrite_tac(@list.List([mcurve_of_ecurve(), ecurve_of_mcurve(), @pair.pair_eq()]))
  let t1 = @tactics.repeat_tac(@tactics.strip_tac)
  let t3 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@misc.field_char_not2()])), t1), t2), @ringtheory.field_tac), @misc.not_ring_char_divides_tac)
  ecurve_of_mcurve_of_ecurve_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ d : A, ∀ c : A, field(f) && !(ring_char(f) == 2) && IN(a, ring_carrier(f)) && IN(d, ring_carrier(f)) && IN(c, ring_carrier(f)) && !(c == ring_0(f)) && !(a == d) → ecurve_of_mcurve(mcurve_of_ecurve((f, a, d), c), c) == (f, a, d)"), t3))
}

///|
let ecurve_of_mcurve_of_ecurve_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ECURVE_OF_MCURVE_OF_ECURVE")

///|
/// `ECURVE_OF_MCURVE_OF_ECURVE`
pub fn ecurve_of_mcurve_of_ecurve() -> @kernel.Thm {
  ecurve_of_mcurve_of_ecurve_c.get()
}

///|
/// MCURVE_OF_ECURVE_OF_MCURVE
fn step_6() -> Unit raise {
  let t5 = @simp.rewrite_tac(@list.List([mcurve_of_ecurve(), ecurve_of_mcurve(), @pair.pair_eq()]))
  let t4 = @tactics.repeat_tac(@tactics.strip_tac)
  let t6 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@misc.field_char_not2()])), t4), t5), @ringtheory.field_tac), @misc.not_ring_char_divides_tac)
  mcurve_of_ecurve_of_mcurve_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ A : A, ∀ B : A, ∀ c : A, field(f) && !(ring_char(f) == 2) && IN(A, ring_carrier(f)) && IN(B, ring_carrier(f)) && IN(c, ring_carrier(f)) && !(c == ring_0(f)) && !(B == ring_0(f)) → mcurve_of_ecurve(ecurve_of_mcurve((f, A, B), c), c) == (f, A, B)"), t6))
}

///|
let mcurve_of_ecurve_of_mcurve_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MCURVE_OF_ECURVE_OF_MCURVE")

///|
/// `MCURVE_OF_ECURVE_OF_MCURVE`
pub fn mcurve_of_ecurve_of_mcurve() -> @kernel.Thm {
  mcurve_of_ecurve_of_mcurve_c.get()
}

///|
/// MCURVE_OF_ECURVE_STRONGLY_NONSINGULAR_EQ
fn step_7() -> Unit raise {
  let t18 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t17 = @tactics.repeat_tac(@tactics.conj_tac)
  let t15 = @tactics.exists_tac(@term_syntax.parse_term("ring_mul((f : Ring[A]), (z : A), ring_div(f, ring_of_num(f, 4), ring_sub(f, (a : A), (d : A))))"))
  let t16 = @list.List([@tactics.exists_tac(@term_syntax.parse_term("ring_mul((f : Ring[A]), (z : A), ring_div(f, ring_sub(f, (a : A), (d : A)), ring_of_num(f, 4)))")), t15])
  let t14 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(z : A)"))(@tactics.strip_assume_tac))
  let t12 = @meson.asm_meson_tac(@list.List([@ringtheory.ring_pow_2()]))
  let t13 = @list.List([@tactics.then_tac(@ringtheory.field_tac, @misc.not_ring_char_divides_tac), t12, @tactics.disch_tac])
  let t11 = @tactics.repeat_tac(@tactics.conj_tac)
  let t10 = @tactics.exists_tac(@term_syntax.parse_term("(a : A) == (d : A)"))
  let t9 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("∀ p' : Bool, p' == (p : Bool) && (p' → (r : Bool)) && (!p' → (q : Bool) == r) → (!p && !q) == !r")))
  let t8 = @simp.rewrite_tac(@list.List([@montgomery.montgomery_strongly_nonsingular(), mcurve_of_ecurve()]))
  let t7 = @tactics.repeat_tac(@tactics.strip_tac)
  let t19 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@misc.field_char_not2()])), t7), t8), t9), t10), t11), t13), @tactics.eq_tac), t14), t16), t17), t18), @ringtheory.field_tac), @misc.not_ring_char_divides_tac)
  mcurve_of_ecurve_strongly_nonsingular_eq_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ d : A, ∀ c : A, field(f) && !(ring_char(f) == 2) && IN(a, ring_carrier(f)) && IN(d, ring_carrier(f)) && IN(c, ring_carrier(f)) && !(c == ring_0(f)) → montgomery_strongly_nonsingular(mcurve_of_ecurve((f, a, d), c)) == !(∃ z : A, IN(z, ring_carrier(f)) && ring_pow(f, z, 2) == ring_mul(f, a, d))"), t19))
}

///|
let mcurve_of_ecurve_strongly_nonsingular_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MCURVE_OF_ECURVE_STRONGLY_NONSINGULAR_EQ")

///|
/// `MCURVE_OF_ECURVE_STRONGLY_NONSINGULAR_EQ`
pub fn mcurve_of_ecurve_strongly_nonsingular_eq() -> @kernel.Thm {
  mcurve_of_ecurve_strongly_nonsingular_eq_c.get()
}

///|
/// MCURVE_OF_ECURVE_NONSINGULAR_EQ
fn step_8() -> Unit raise {
  let t21 = @simp.rewrite_tac(@list.List([@montgomery.montgomery_nonsingular(), mcurve_of_ecurve()]))
  let t20 = @tactics.repeat_tac(@tactics.strip_tac)
  let t22 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@misc.field_char_not2()])), t20), t21), @ringtheory.field_tac), @misc.not_ring_char_divides_tac)
  mcurve_of_ecurve_nonsingular_eq_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ d : A, ∀ c : A, field(f) && !(ring_char(f) == 2) && IN(a, ring_carrier(f)) && IN(d, ring_carrier(f)) && IN(c, ring_carrier(f)) && !(c == ring_0(f)) → montgomery_nonsingular(mcurve_of_ecurve((f, a, d), c)) == (!(a == d) && !(a == ring_0(f)) && !(d == ring_0(f)))"), t22))
}

///|
let mcurve_of_ecurve_nonsingular_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MCURVE_OF_ECURVE_NONSINGULAR_EQ")

///|
/// `MCURVE_OF_ECURVE_NONSINGULAR_EQ`
pub fn mcurve_of_ecurve_nonsingular_eq() -> @kernel.Thm {
  mcurve_of_ecurve_nonsingular_eq_c.get()
}

///|
/// MCURVE_OF_ECURVE_STRONGLY_NONSINGULAR
fn step_9() -> Unit raise {
  let t43 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t42 = @tactics.repeat_tac(@tactics.conj_tac)
  let t41 = @tactics.exists_tac(@term_syntax.parse_term("ring_div((f : Ring[A]), (z : A), (b : A))"))
  let t40 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : A)"))
  let t39 = @simp.rewrite_tac(@list.List([@class.contrapos_thm(), @theorems.left_imp_exists_thm()]))
  let t38 = @tactics.disch_then(fn(x37 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x34 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s35 = @tactics.subst_all_tac(x34)
      fn(x36 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s35(x36)
      }
    })(@equal.sym(x37))
  })
  let t33 = @tactics.x_gen_tac(@term_syntax.parse_term("(b : A)"))
  let t32 = @simp.asm_rewrite_tac(@list.List([@edwards.edwards_nonsingular(), @theorems.imp_conj(), @theorems.left_imp_exists_thm()]))
  let t31 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(fn(x25 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s26 = @tactics.assume_tac(x25)
    fn(x27 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s26(x27)
    }
  }, fn(x28 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s29 = @tactics.mp_tac(x28)
    fn(x30 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s29(x30)
    }
  })))
  let t24 = @tactics.repeat_tac(@tactics.gen_tac)
  let t23 = @simp.rewrite_tac(@list.List([@misc.field_char_not2()]))
  let t44 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([mcurve_of_ecurve_strongly_nonsingular_eq()])), t23), t24), t31), t32), t33), @tactics.disch_tac), t38), t39), t40), @tactics.strip_tac), t41), t42), t43), @ringtheory.field_tac), @misc.not_ring_char_divides_tac)
  mcurve_of_ecurve_strongly_nonsingular_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ d : A, ∀ c : A, field(f) && !(ring_char(f) == 2) && IN(a, ring_carrier(f)) && IN(d, ring_carrier(f)) && IN(c, ring_carrier(f)) && !(c == ring_0(f)) && !(a == ring_0(f)) && !(d == ring_0(f)) && edwards_nonsingular((f, a, d)) → montgomery_strongly_nonsingular(mcurve_of_ecurve((f, a, d), c))"), t44))
}

///|
let mcurve_of_ecurve_strongly_nonsingular_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MCURVE_OF_ECURVE_STRONGLY_NONSINGULAR")

///|
/// `MCURVE_OF_ECURVE_STRONGLY_NONSINGULAR`
pub fn mcurve_of_ecurve_strongly_nonsingular() -> @kernel.Thm {
  mcurve_of_ecurve_strongly_nonsingular_c.get()
}

///|
/// MCURVE_OF_ECURVE_NONSINGULAR
fn step_10() -> Unit raise {
  let t51 = @simp.asm_rewrite_tac(@list.List([]))
  let t50 = @tactics.match_mp_tac(mcurve_of_ecurve_strongly_nonsingular())
  let t49 = @simp.rewrite_tac(@list.List([@equal.gsym(mcurve_of_ecurve())]))
  let t48 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t47 = @tactics.repeat_tac(@tactics.conj_tac)
  let t46 = @tactics.match_mp_tac(@montgomery.montgomery_strongly_nonsingular_imp_nonsingular())
  let t45 = @simp.rewrite_tac(@list.List([mcurve_of_ecurve()]))
  let t52 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t45), t46), t47), t48), t49), t50), t51)
  mcurve_of_ecurve_nonsingular_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ d : A, ∀ c : A, field(f) && !(ring_char(f) == 2) && IN(a, ring_carrier(f)) && IN(d, ring_carrier(f)) && IN(c, ring_carrier(f)) && !(c == ring_0(f)) && !(a == ring_0(f)) && !(d == ring_0(f)) && edwards_nonsingular((f, a, d)) → montgomery_nonsingular(mcurve_of_ecurve((f, a, d), c))"), t52))
}

///|
let mcurve_of_ecurve_nonsingular_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MCURVE_OF_ECURVE_NONSINGULAR")

///|
/// `MCURVE_OF_ECURVE_NONSINGULAR`
pub fn mcurve_of_ecurve_nonsingular() -> @kernel.Thm {
  mcurve_of_ecurve_nonsingular_c.get()
}

///|
/// MONTGOMERY_OF_EDWARDS
fn step_11() -> Unit raise {
  let t74 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t75 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t74), @ringtheory.field_tac), @misc.not_ring_char_divides_tac)
  let t73 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t72 = @tactics.repeat_tac(@tactics.strip_tac)
  let t71 = @simp.asm_rewrite_tac(@list.List([@montgomery.montgomery_curve()]))
  let t76 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([@montgomery.montgomery_curve()]))), @class.cond_cases_tac), t71), t72), t73), @ringtheory.field_tac), t75])
  let t70 = @simp.asm_rewrite_tac(@list.List([@montgomery.montgomery_curve()]))
  let t69 = @class.asm_cases_tac(@term_syntax.parse_term("(x : A) == ring_0((f : Ring[A]))"))
  let t68 = @simp.rewrite_tac(@list.List([@pair.pair_eq()]))
  let t67 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(fn(x61 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s62 = @tactics.assume_tac(x61)
    fn(x63 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s62(x63)
    }
  }, fn(x64 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s65 = @tactics.mp_tac(x64)
    fn(x66 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s65(x66)
    }
  })))
  let t60 = @simp.rewrite_tac(@list.List([@edwards.edwards_curve(), mcurve_of_ecurve(), montgomery_of_edwards()]))
  let t54 = @term_syntax.parse_term("(y : A)")
  let t55 = @term_syntax.parse_term("(x : A)")
  let t56 = @term_syntax.parse_term("(c : A)")
  let t57 = @term_syntax.parse_term("(d : A)")
  let t58 = @term_syntax.parse_term("(a : A)")
  let t59 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(f : Ring[A])"), t58, t57, t56, t55, t54]))
  let t53 = @simp.rewrite_tac(@list.List([@pair.forall_pair_thm()]))
  let t77 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@misc.field_char_not2()])), t53), t59), t60), t67), t68), t69), t70), t76)
  montgomery_of_edwards_v1_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ d : A, ∀ c : A, ∀ p : (A, A), field(f) && !(ring_char(f) == 2) && IN(a, ring_carrier(f)) && IN(d, ring_carrier(f)) && IN(c, ring_carrier(f)) && !(a == d) && !(c == ring_0(f)) && edwards_curve((f, a, d), p) → montgomery_curve(mcurve_of_ecurve((f, a, d), c), montgomery_of_edwards(f, c, p))"), t77))
}

///|
let montgomery_of_edwards_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MONTGOMERY_OF_EDWARDS")

///|
/// `MONTGOMERY_OF_EDWARDS`
pub fn montgomery_of_edwards_v1() -> @kernel.Thm {
  montgomery_of_edwards_v1_c.get()
}

///|
/// EDWARDS_OF_MONTGOMERY_OF_EDWARDS
fn step_12() -> Unit raise {
  let t97 = @simp.asm_rewrite_tac(@list.List([@pair.pair_eq()]))
  let t98 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@pair.pair_eq()])), @class.cond_cases_tac), t97), @ringtheory.field_tac), @misc.not_ring_char_divides_tac)
  let t96 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("!(p : Bool) → p → (q : Bool)")))
  let t95 = @simp.asm_rewrite_tac(@list.List([edwards_of_montgomery()]))
  let t99 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([edwards_of_montgomery()]))), @class.cond_cases_tac), t95), t96), @ringtheory.field_tac), t98])
  let t94 = @simp.asm_rewrite_tac(@list.List([edwards_of_montgomery()]))
  let t93 = @class.asm_cases_tac(@term_syntax.parse_term("(x : A) == ring_0((f : Ring[A]))"))
  let t92 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(fn(x86 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s87 = @tactics.assume_tac(x86)
    fn(x88 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s87(x88)
    }
  }, fn(x89 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s90 = @tactics.mp_tac(x89)
    fn(x91 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s90(x91)
    }
  })))
  let t85 = @simp.rewrite_tac(@list.List([@edwards.edwards_curve(), montgomery_of_edwards(), @pair.pair_eq()]))
  let t79 = @term_syntax.parse_term("(y : A)")
  let t80 = @term_syntax.parse_term("(x : A)")
  let t81 = @term_syntax.parse_term("(c : A)")
  let t82 = @term_syntax.parse_term("(d : A)")
  let t83 = @term_syntax.parse_term("(a : A)")
  let t84 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(f : Ring[A])"), t83, t82, t81, t80, t79]))
  let t78 = @simp.rewrite_tac(@list.List([@pair.forall_pair_thm()]))
  let t100 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@misc.field_char_not2()])), t78), t84), t85), t92), t93), t94), t99)
  edwards_of_montgomery_of_edwards_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ d : A, ∀ c : A, ∀ p : (A, A), field(f) && !(ring_char(f) == 2) && IN(a, ring_carrier(f)) && IN(d, ring_carrier(f)) && IN(c, ring_carrier(f)) && !(a == d) && !(c == ring_0(f)) && edwards_curve((f, a, d), p) → edwards_of_montgomery(f, c, montgomery_of_edwards(f, c, p)) == p"), t100))
}

///|
let edwards_of_montgomery_of_edwards_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EDWARDS_OF_MONTGOMERY_OF_EDWARDS")

///|
/// `EDWARDS_OF_MONTGOMERY_OF_EDWARDS`
pub fn edwards_of_montgomery_of_edwards() -> @kernel.Thm {
  edwards_of_montgomery_of_edwards_c.get()
}

///|
/// EDWARDS_OF_MONTGOMERY
fn step_13() -> Unit raise {
  let t155 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t154 = @tactics.repeat_tac(@tactics.strip_tac)
  let t153 = @tactics.exists_tac(@term_syntax.parse_term("ring_div((f : Ring[A]), (y : A), (c : A))"))
  let t152 = @simp.rewrite_tac(@list.List([@class.de_morgan_thm()]))
  let t151 = @tactics.first_x_assum(fn(x150 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x147 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s148 = @tactics.mp_tac(x147)
      fn(x149 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s148(x149)
      }
    })(@bool.conjunct2(x150))
  })
  let t146 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@edwards.edwards_nonsingular(), ecurve_of_mcurve()])))
  let t143 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t144 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t143), @ringtheory.field_tac), @misc.not_ring_char_divides_tac)
  let t142 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("false → (p : Bool)")))
  let t145 = @list.List([@tactics.then_tac(@tactics.first_x_assum(fn(x139 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s140 = @tactics.subst_all_tac(x139)
    fn(x141 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s140(x141)
    }
  }), t142), t144])
  let t138 = @class.asm_cases_tac(@term_syntax.parse_term("(x : A) == ring_neg((f : Ring[A]), ring_1(f))"))
  let t134 = @simp.gen_rewrite_rule(fn(x133 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x133
  }, @list.List([@class.de_morgan_thm()]))
  let t136 = @tactics.first_x_assum(fn(x135 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      @tactics.all_tac
    })(t134(x135))
  })
  let t131 = @meson.asm_meson_tac(@list.List([]))
  let t130 = @simp.asm_rewrite_tac(@list.List([@montgomery.montgomery_curve()]))
  let t125 = @term_syntax.parse_term("(y : A)")
  let t126 = @list.List([@term_syntax.parse_term("(x : A)"), t125])
  let t129 = @tactics.disch_then(fn(x128 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x122 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s123 = @tactics.mp_tac(x122)
      fn(x124 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s123(x124)
      }
    })(((x127 : @kernel.Thm) => @bool.specl(t126, x127))(x128))
  })
  let t121 = @list.List([@meson.asm_meson_tac(@list.List([@prime.divides_refl()])), @tactics.all_tac])
  let t120 = @simp.asm_rewrite_tac(@list.List([]))
  let t118 = @term_syntax.parse_term("(B : A)")
  let t119 = @term_syntax.parse_term("(A : A)")
  let t137 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : Ring[A])"), t119, t118]), @montgomery.montgomery_strongly_nonsingular_v1())), t120), @tactics.ants_tac), t121), t129), t130), t131), t136])
  let t117 = @class.asm_cases_tac(@term_syntax.parse_term("(y : A) == ring_0((f : Ring[A]))"))
  let t116 = @tactics.repeat_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@ringtheory.ring_carrier_tac, @tactics.all_tac])))
  let t114 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t115 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t114), @ringtheory.field_tac), @tactics.all_tac])
  let t113 = @simp.asm_rewrite_tac(@list.List([@edwards.edwards_curve(), ecurve_of_mcurve()]))
  let t112 = @simp.rewrite_tac(@list.List([@montgomery.montgomery_curve(), edwards_of_montgomery(), @pair.pair_eq()]))
  let t109 = @term_syntax.parse_term("(y : A)")
  let t110 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : A)"), t109]))
  let t108 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t107 = @tactics.repeat_tac(@tactics.strip_tac)
  let t106 = @simp.rewrite_tac(@list.List([@montgomery.montgomery_curve()]))
  let t111 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@edwards.edwards_curve(), ecurve_of_mcurve(), edwards_of_montgomery()])), t106), t107), t108), @ringtheory.field_tac), t110])
  let t105 = @simp.rewrite_tac(@list.List([@ind_types.forall_option_thm(), @pair.forall_pair_thm()]))
  let t104 = @simp.rewrite_tac(@list.List([@misc.field_char_not2()]))
  let t101 = @term_syntax.parse_term("(c : A)")
  let t102 = @term_syntax.parse_term("(B : A)")
  let t103 = @term_syntax.parse_term("(A : A)")
  let t156 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(f : Ring[A])"), t103, t102, t101])), t104), t105), @tactics.conj_tac), t111), t112), @tactics.strip_tac), @class.cond_cases_tac), t113), t115), t116), t117), t137), t138), t145), t146), t151), t152), @tactics.conj_tac), @list.List([@ringtheory.field_tac, @tactics.all_tac])), t153), t154), t155), @ringtheory.field_tac), @misc.not_ring_char_divides_tac)
  edwards_of_montgomery_v1_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ A : A, ∀ B : A, ∀ c : A, ∀ p : Option[(A, A)], field(f) && !(ring_char(f) == 2) && IN(A, ring_carrier(f)) && IN(B, ring_carrier(f)) && IN(c, ring_carrier(f)) && !(B == ring_0(f)) && !(c == ring_0(f)) && montgomery_strongly_nonsingular((f, A, B)) && edwards_nonsingular(ecurve_of_mcurve((f, A, B), c)) && montgomery_curve((f, A, B), p) → edwards_curve(ecurve_of_mcurve((f, A, B), c), edwards_of_montgomery(f, c, p))"), t156))
}

///|
let edwards_of_montgomery_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EDWARDS_OF_MONTGOMERY")

///|
/// `EDWARDS_OF_MONTGOMERY`
pub fn edwards_of_montgomery_v1() -> @kernel.Thm {
  edwards_of_montgomery_v1_c.get()
}

///|
/// MONTGOMERY_OF_EDWARDS_OF_MONTGOMERY
fn step_14() -> Unit raise {
  let t203 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t202 = @tactics.repeat_tac(@tactics.strip_tac)
  let t201 = @tactics.exists_tac(@term_syntax.parse_term("ring_div((f : Ring[A]), (y : A), (c : A))"))
  let t200 = @simp.rewrite_tac(@list.List([@class.de_morgan_thm()]))
  let t199 = @tactics.first_x_assum(fn(x198 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x195 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s196 = @tactics.mp_tac(x195)
      fn(x197 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s196(x197)
      }
    })(@bool.conjunct2(x198))
  })
  let t194 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@edwards.edwards_nonsingular(), ecurve_of_mcurve()])))
  let t191 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t192 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t191), @ringtheory.field_tac), @misc.not_ring_char_divides_tac)
  let t190 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("false → (p : Bool)")))
  let t193 = @list.List([@tactics.then_tac(@tactics.first_x_assum(fn(x187 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s188 = @tactics.subst_all_tac(x187)
    fn(x189 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s188(x189)
    }
  }), t190), t192])
  let t186 = @class.asm_cases_tac(@term_syntax.parse_term("(x : A) == ring_neg((f : Ring[A]), ring_1(f))"))
  let t182 = @simp.gen_rewrite_rule(fn(x181 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x181
  }, @list.List([@class.de_morgan_thm()]))
  let t184 = @tactics.first_x_assum(fn(x183 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      @tactics.all_tac
    })(t182(x183))
  })
  let t179 = @simp.asm_rewrite_tac(@list.List([@montgomery.montgomery_curve()]))
  let t174 = @term_syntax.parse_term("(y : A)")
  let t175 = @list.List([@term_syntax.parse_term("(x : A)"), t174])
  let t178 = @tactics.disch_then(fn(x177 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x171 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s172 = @tactics.mp_tac(x171)
      fn(x173 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s172(x173)
      }
    })(((x176 : @kernel.Thm) => @bool.specl(t175, x176))(x177))
  })
  let t170 = @list.List([@meson.asm_meson_tac(@list.List([@prime.divides_refl()])), @tactics.all_tac])
  let t169 = @simp.asm_rewrite_tac(@list.List([]))
  let t167 = @term_syntax.parse_term("(B : A)")
  let t168 = @term_syntax.parse_term("(A : A)")
  let t185 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : Ring[A])"), t168, t167]), @montgomery.montgomery_strongly_nonsingular_v1())), t169), @tactics.ants_tac), t170), t178), t179), @ringtheory.field_tac), t184])
  let t166 = @class.asm_cases_tac(@term_syntax.parse_term("(y : A) == ring_0((f : Ring[A]))"))
  let t165 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([montgomery_of_edwards(), @pair.pair_eq(), @ind_types.option_distinct(), @ind_types.option_inj()]))))
  let t163 = @term_syntax.parse_term("(y : A)")
  let t164 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : A)"), t163]))
  let t162 = @simp.rewrite_tac(@list.List([edwards_of_montgomery(), montgomery_of_edwards(), @pair.pair_eq()]))
  let t161 = @simp.rewrite_tac(@list.List([@ind_types.forall_option_thm(), @pair.forall_pair_thm(), @montgomery.montgomery_curve()]))
  let t160 = @simp.rewrite_tac(@list.List([@misc.field_char_not2()]))
  let t157 = @term_syntax.parse_term("(c : A)")
  let t158 = @term_syntax.parse_term("(B : A)")
  let t159 = @term_syntax.parse_term("(A : A)")
  let t204 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(f : Ring[A])"), t159, t158, t157])), t160), t161), t162), t164), @tactics.strip_tac), t165), @list.List([@ringtheory.field_tac, @ringtheory.field_tac, @ringtheory.field_tac, @tactics.all_tac])), t166), t185), t186), t193), t194), t199), t200), @tactics.conj_tac), @list.List([@ringtheory.field_tac, @tactics.all_tac])), t201), t202), t203), @ringtheory.field_tac), @misc.not_ring_char_divides_tac)
  montgomery_of_edwards_of_montgomery_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ A : A, ∀ B : A, ∀ c : A, ∀ p : Option[(A, A)], field(f) && !(ring_char(f) == 2) && IN(A, ring_carrier(f)) && IN(B, ring_carrier(f)) && IN(c, ring_carrier(f)) && !(B == ring_0(f)) && !(c == ring_0(f)) && montgomery_strongly_nonsingular((f, A, B)) && edwards_nonsingular(ecurve_of_mcurve((f, A, B), c)) && montgomery_curve((f, A, B), p) → montgomery_of_edwards(f, c, edwards_of_montgomery(f, c, p)) == p"), t204))
}

///|
let montgomery_of_edwards_of_montgomery_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MONTGOMERY_OF_EDWARDS_OF_MONTGOMERY")

///|
/// `MONTGOMERY_OF_EDWARDS_OF_MONTGOMERY`
pub fn montgomery_of_edwards_of_montgomery() -> @kernel.Thm {
  montgomery_of_edwards_of_montgomery_c.get()
}

///|
/// MONTGOMERY_OF_EDWARDS_NEG
fn step_15() -> Unit raise {
  let t226 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t225 = @tactics.repeat_tac(@tactics.strip_tac)
  let t224 = @simp.rewrite_tac(@list.List([@ind_types.option_inj(), @pair.pair_eq(), @montgomery.montgomery_neg()]))
  let t223 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([@montgomery.montgomery_neg()]))))
  let t222 = @simp.asm_simp_tac(@list.List([@pair.pair_eq(), @ringtheory.ring_neg_eq_0(), @ringtheory.ring_0_v1()]))
  let t221 = @simp.asm_rewrite_tac(@list.List([@edwards.edwards_neg(), montgomery_of_edwards()]))
  let t220 = @class.asm_cases_tac(@term_syntax.parse_term("(x : A) == ring_0((f : Ring[A]))"))
  let t219 = @simp.rewrite_tac(@list.List([@pair.pair_eq()]))
  let t218 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(fn(x212 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s213 = @tactics.assume_tac(x212)
    fn(x214 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s213(x214)
    }
  }, fn(x215 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s216 = @tactics.mp_tac(x215)
    fn(x217 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s216(x217)
    }
  })))
  let t211 = @simp.rewrite_tac(@list.List([@edwards.edwards_curve(), mcurve_of_ecurve(), montgomery_of_edwards()]))
  let t205 = @term_syntax.parse_term("(y : A)")
  let t206 = @term_syntax.parse_term("(x : A)")
  let t207 = @term_syntax.parse_term("(c : A)")
  let t208 = @term_syntax.parse_term("(d : A)")
  let t209 = @term_syntax.parse_term("(a : A)")
  let t210 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(f : Ring[A])"), t209, t208, t207, t206, t205]))
  let t227 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@pair.forall_pair_thm()])), t210), t211), t218), t219), t220), t221), t222), t223), t224), t225), t226), @ringtheory.field_tac)
  montgomery_of_edwards_neg_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ d : A, ∀ c : A, ∀ p : (A, A), field(f) && IN(a, ring_carrier(f)) && IN(d, ring_carrier(f)) && IN(c, ring_carrier(f)) && edwards_curve((f, a, d), p) → montgomery_of_edwards(f, c, edwards_neg((f, a, d), p)) == montgomery_neg(mcurve_of_ecurve((f, a, d), c), montgomery_of_edwards(f, c, p))"), t227))
}

///|
let montgomery_of_edwards_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MONTGOMERY_OF_EDWARDS_NEG")

///|
/// `MONTGOMERY_OF_EDWARDS_NEG`
pub fn montgomery_of_edwards_neg() -> @kernel.Thm {
  montgomery_of_edwards_neg_c.get()
}

///|
/// GROUP_ISOMORPHISMS_EDWARDS_MONTGOMERY_GROUP
fn step_16() -> Unit raise {
  let t282 = @simp.asm_simp_tac(@list.List([@grouptheory.group_mul_lcancel(), @grouptheory.group_mul_v1()]))
  let t280 = @simp.asm_simp_tac(@list.List([@equal.gsym(@grouptheory.group_mul_assoc()), @grouptheory.group_mul_v1()]))
  let t279 = @simp.asm_simp_tac(@list.List([@grouptheory.group_lid_eq(), @grouptheory.group_mul_v1()]))
  let t281 = @list.List([@tactics.then_tac(@tactics.first_x_assum(@tactics.match_mp_tac), t279), t280])
  let t278 = @tactics.subgoal_then(@term_syntax.parse_term("(f : (A) -> B)(group_mul((G : Group[A]), group_mul(G, (z : A), (x : A)), x)) == group_mul((H : Group[B]), f(group_mul(G, z, x)), f(x))"), fn(x275 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s276 = @tactics.mp_tac(x275)
    fn(x277 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s276(x277)
    }
  })
  let t274 = @simp.asm_simp_tac(@list.List([]))
  let t273 = @class.asm_cases_tac(@term_syntax.parse_term("(x : A) == (z : A)"))
  let t272 = @tactics.undisch_then(@term_syntax.parse_term("(x : A) == (y : A)"), fn(x271 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x268 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s269 = @tactics.subst_all_tac(x268)
      fn(x270 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s269(x270)
      }
    })(@equal.sym(x271))
  })
  let t267 = @simp.asm_simp_tac(@list.List([]))
  let t266 = @class.asm_cases_tac(@term_syntax.parse_term("(x : A) == (y : A)"))
  let t264 = @term_syntax.parse_term("(y : A)")
  let t265 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : A)"), t264]))
  let t262 = @meson.asm_meson_tac(@list.List([@grouptheory.group_inv_v1()]))
  let t261 = @simp.asm_simp_tac(@list.List([@equal.gsym(@grouptheory.group_rinv_eq())]))
  let t260 = @tactics.undisch_tac(@term_syntax.parse_term("!(group_mul((G : Group[A]), (x : A), (y : A)) == group_id(G))"))
  let t259 = @simp.asm_simp_tac(@list.List([@grouptheory.group_mul_v1()]))
  let t258 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t257 = @tactics.conv_tac(@equal.sym_conv)
  let t255 = @simp.asm_simp_tac(@list.List([@grouptheory.group_inv_v1(), @grouptheory.group_rule(@term_syntax.parse_term("(group_mul((G : Group[_]), (x : _), (y : _)) == (z : _)) == (x == group_mul(G, z, group_inv(G, y)))"))]))
  let t254 = @tactics.pop_assum(fn(x251 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s252 = @tactics.mp_tac(x251)
    fn(x253 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s252(x253)
    }
  })
  let t250 = @tactics.conv_tac(@equal.sym_conv)
  let t256 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t250), t254), t255), @tactics.all_tac])
  let t249 = @class.asm_cases_tac(@term_syntax.parse_term("group_mul((G : Group[A]), (x : A), (y : A)) == (z : A)"))
  let t247 = @meson.asm_meson_tac(@list.List([@grouptheory.group_rule(@term_syntax.parse_term("(group_id((G : Group[_])) == group_mul(G, (a : _), (b : _))) == (group_inv(G, b) == a)"))]))
  let t248 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t247), @tactics.all_tac])
  let t246 = @class.asm_cases_tac(@term_syntax.parse_term("group_mul((G : Group[A]), (x : A), (y : A)) == group_id(G)"))
  let t244 = @meson.asm_meson_tac(@list.List([]))
  let t243 = @simp.asm_rewrite_tac(@list.List([]))
  let t245 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@grouptheory.abelian_group()]))), t243), t244), @tactics.all_tac])
  let t242 = @class.asm_cases_tac(@term_syntax.parse_term("(y : A) == (z : A)"))
  let t241 = @list.List([@simp.asm_simp_tac(@list.List([@grouptheory.group_mul_rid()])), @tactics.all_tac])
  let t240 = @class.asm_cases_tac(@term_syntax.parse_term("(y : A) == group_id((G : Group[A]))"))
  let t238 = @meson.asm_meson_tac(@list.List([]))
  let t239 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t238), @tactics.all_tac])
  let t237 = @class.asm_cases_tac(@term_syntax.parse_term("(x : A) == (z : A)"))
  let t236 = @list.List([@simp.asm_simp_tac(@list.List([@grouptheory.group_mul_lid()])), @tactics.all_tac])
  let t235 = @class.asm_cases_tac(@term_syntax.parse_term("(x : A) == group_id((G : Group[A]))"))
  let t234 = @term_syntax.parse_term("(y : A)")
  let t263 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : A)"), t234])), @tactics.strip_tac), t235), t236), t237), t239), t240), t241), t242), t245), t246), t248), t249), t256), t257), t258), t259), t260), t261), t262), @tactics.all_tac])
  let t233 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : A, ∀ y : A, IN(x, group_carrier((G : Group[A]))) && IN(y, group_carrier(G)) && !(x == y) → (f : (A) -> B)(group_mul(G, x, y)) == group_mul((H : Group[B]), f(x), f(y))"), fn(x230 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s231 = @tactics.assume_tac(x230)
    fn(x232 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s231(x232)
    }
  })
  let t229 = @simp.asm_simp_tac(@list.List([@grouptheory.group_homomorphism_v1(), @sets.subset(), @sets.forall_in_image()]))
  let t228 = @simp.asm_simp_tac(@list.List([@grouptheory.group_isomorphisms_v1()]))
  let t283 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t228), t229), t233), t263), t265), @tactics.strip_tac), t266), t267), t272), t273), t274), t278), t281), t282)
  let isolemma = @tactics.prove(@term_syntax.parse_term("∀ G : Group[A], ∀ H : Group[B], ∀ f : (A) -> B, ∀ g : (B) -> A, ∀ z : A, abelian_group(G) && abelian_group(H) && IN(z, group_carrier(G)) && !(z == group_id(G)) && (∀ x : A, IN(x, group_carrier(G)) → IN(f(x), group_carrier(H)) && g(f(x)) == x) && (∀ y : B, IN(y, group_carrier(H)) → IN(g(y), group_carrier(G)) && f(g(y)) == y) && f(group_id(G)) == group_id(H) && (∀ x : A, IN(x, group_carrier(G)) → f(group_inv(G, x)) == group_inv(H, f(x))) && (∀ x : A, IN(x, group_carrier(G)) → f(group_mul(G, z, x)) == group_mul(H, f(z), f(x))) && (∀ u : A, ∀ v : A, ∀ w : A, IN(u, group_carrier(G)) && !(u == group_id(G)) && !(u == z) && IN(v, group_carrier(G)) && !(v == group_id(G)) && !(v == z) && IN(w, group_carrier(G)) && !(w == group_id(G)) && !(w == z) && group_mul(G, u, v) == w && !(f(v) == f(u)) && !(group_inv(H, f(v)) == f(u)) → group_mul(H, f(u), f(v)) == f(w)) → group_isomorphisms((G, H), (f, g))"), t283)
  let t584 = @equal.rand_conv(@equal.sym_conv)
  let t587 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x586 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      @tactics.all_tac
    })(((x585 : @kernel.Thm) => @equal.conv_rule(t584, x585))(x586))
  }))
  let t582 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x581 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      @tactics.all_tac
    })(@equal.sym(x581))
  }))
  let t578 = @term_syntax.parse_term("ring_add((f : Ring[A]), ring_mul(f, (a : A), ring_pow(f, (x2 : A), 2)), ring_pow(f, (y2 : A), 2)) == ring_add(f, ring_1(f), ring_mul(f, (d : A), ring_mul(f, ring_pow(f, x2, 2), ring_pow(f, y2, 2))))")
  let t579 = @tactics.map_every(fn(x575 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s576 = @tactics.undisch_tac(x575)
    fn(x577 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s576(x577)
    }
  }, @list.List([@term_syntax.parse_term("ring_add((f : Ring[A]), ring_mul(f, (a : A), ring_pow(f, (x1 : A), 2)), ring_pow(f, (y1 : A), 2)) == ring_add(f, ring_1(f), ring_mul(f, (d : A), ring_mul(f, ring_pow(f, x1, 2), ring_pow(f, y1, 2))))"), t578]))
  let t573 = @simp.expand_tac("y3")
  let t571 = @simp.expand_tac("x3")
  let t569 = @simp.expand_tac("u3")
  let t567 = @simp.expand_tac("u2")
  let t565 = @simp.expand_tac("u1")
  let t564 = @list.List([@simp.asm_simp_tac(@list.List([@ringtheory.ring_sub_eq_0(), @ringtheory.ring_1_v1()])), @tactics.all_tac])
  let t563 = @tactics.subgoal_then(@term_syntax.parse_term("!(ring_sub((f : Ring[A]), ring_1(f), (y1 : A)) == ring_0(f)) && !(ring_sub(f, ring_1(f), (y2 : A)) == ring_0(f)) && !(ring_sub(f, ring_1(f), (y3 : A)) == ring_0(f))"), @tactics.strip_assume_tac)
  let t561 = @tactics.map_every(fn(x558 : String) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s559 = @simp.expand_tac(x558)
    fn(x560 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s559(x560)
    }
  }, @list.List(["v1", "v2", "v3"]))
  let t556 = @tactics.map_every(fn(x553 : String) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s554 = @simp.expand_tac(x553)
    fn(x555 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s554(x555)
    }
  }, @list.List(["A", "B"]))
  let t552 = @list.List([@simp.asm_simp_tac(@list.List([@ringtheory.ring_sub_eq_0()])), @tactics.all_tac])
  let t551 = @tactics.subgoal_then(@term_syntax.parse_term("!(ring_sub((f : Ring[A]), (a : A), (d : A)) == ring_0(f))"), fn(x548 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s549 = @tactics.assume_tac(x548)
    fn(x550 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s549(x550)
    }
  })
  let t546 = @simp.expand_tac("l")
  let t545 = @list.List([@simp.asm_simp_tac(@list.List([@ringtheory.ring_sub_eq_0()])), @tactics.all_tac])
  let t544 = @tactics.subgoal_then(@term_syntax.parse_term("!(ring_sub((f : Ring[A]), (u2 : A), (u1 : A)) == ring_0(f))"), fn(x541 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s542 = @tactics.assume_tac(x541)
    fn(x543 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s542(x543)
    }
  })
  let t540 = @simp.asm_simp_tac(@list.List([@ringtheory.ring_pow_2()]))
  let t539 = @simp.rewrite_tac(@list.List([@pair.pair_eq(), @ind_types.option_inj()]))
  let t538 = @tactics.conv_tac(@equal.top_depth_conv(@pair.let_conv))
  let t537 = @tactics.subgoal_then(@term_syntax.parse_term("IN((l : A), ring_carrier((f : Ring[A])))"), fn(x534 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s535 = @tactics.assume_tac(x534)
    fn(x536 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s535(x536)
    }
  })
  let t533 = @simp.asm_rewrite_tac(@list.List([@montgomery.montgomery_add()]))
  let t531 = @simp.asm_simp_tac(@list.List([@ringtheory.ring_sub_eq_0(), @ringtheory.ring_of_num_eq_0()]))
  let t527 = @simp.basic_ss(@list.List([]))
  let t530 = @tactics.asm_tac(fn(x529 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x524 : (@kernel.Term) -> @kernel.Thm raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s525 = @tactics.conv_tac(x524)
      fn(x526 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s525(x526)
      }
    })(((x528 : @list.List[@kernel.Thm]) => @simp.gen_simplify_conv(@simp.top_depth_sqconv, t527, 8, x528))(x529))
  })(@list.List([@ringtheory.field_mul_eq_0(), @ringtheory.field_inv_eq_0(), @ringtheory.field_pow_eq_0(), @ringtheory.ring_clauses()]))
  let t523 = @simp.rewrite_tac(@list.List([@ringtheory.ring_div()]))
  let t522 = @simp.expand_tac("B")
  let t521 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t520 = @tactics.repeat_tac(@tactics.conj_tac)
  let t519 = @simp.asm_simp_tac(@list.List([@ringtheory.field_imp_integral_domain()]))
  let t517 = @term_syntax.parse_term("(B : A)")
  let t518 = @tactics.map_every(fn(x514 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s515 = @tactics.exists_tac(x514)
    fn(x516 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s515(x516)
    }
  }, @list.List([@term_syntax.parse_term("(f : Ring[A])"), t517]))
  let t512 = @ringtheory.integral_domain_rule(@term_syntax.parse_term("!((a : _) == ring_0((f : Ring[_]))) && ring_mul(f, a, (x : _)) == ring_mul(f, a, (y : _)) → x == y"))
  let t513 = @tactics.match_mp_tac(@bool.gen_all(@simp.rewrite_rule(@list.List([@theorems.imp_imp()]))(t512)))
  let t511 = @simp.asm_simp_tac(@list.List([@ringtheory.field_imp_integral_domain(), @ringtheory.integral_domain_rule(@term_syntax.parse_term("(!((x : _) == (y : _)) && !(ring_neg((f : Ring[_]), x) == y)) == !(ring_pow(f, x, 2) == ring_pow(f, y, 2))"))]))
  let t510 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("!(p : Bool) → p → (q : Bool)")))
  let t532 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x507 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s508 = @tactics.subst_all_tac(x507)
    fn(x509 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s508(x509)
    }
  }), t510), t511), t513), t518), t519), t520), t521), t522), t523), t530), t531), @misc.not_ring_char_divides_tac), @tactics.all_tac])
  let t506 = @simp.asm_rewrite_tac(@list.List([]))
  let t505 = @class.asm_cases_tac(@term_syntax.parse_term("(u1 : A) == (u2 : A)"))
  let t504 = @simp.rewrite_tac(@list.List([@montgomery.montgomery_neg(), @ind_types.option_inj(), @pair.pair_eq()]))
  let t503 = @simp.asm_rewrite_tac(@list.List([@edwards.edwards_curve(), @pair.pair_eq()]))
  let t496 = @term_syntax.parse_term("(y2 : A)")
  let t497 = @term_syntax.parse_term("(x2 : A)")
  let t498 = @term_syntax.parse_term("(y1 : A)")
  let t499 = @term_syntax.parse_term("(x1 : A)")
  let t500 = @term_syntax.parse_term("(d : A)")
  let t501 = @term_syntax.parse_term("(a : A)")
  let t502 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : Ring[A])"), t501, t500, t499, t498, t497, t496]), @edwards.edwards_nonsingular_denominators()))
  let t495 = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.strip_assume_tac, fn(x492 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s493 = @tactics.mp_tac(x492)
    fn(x494 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s493(x494)
    }
  }))
  let t491 = @simp.rewrite_tac(@list.List([@edwards.edwards_add(), @pair.pair_eq()]))
  let t490 = @list.List([@tactics.then_tac(@tactics.conj_tac, @ringtheory.ring_carrier_tac), @tactics.all_tac])
  let t489 = @tactics.subgoal_then(@term_syntax.parse_term("IN((A : A), ring_carrier((f : Ring[A]))) && IN((B : A), ring_carrier(f))"), @tactics.strip_assume_tac)
  let t487 = @term_syntax.parse_term("(B : A) == ring_div((f : Ring[A]), ring_div(f, ring_of_num(f, 4), ring_sub(f, (a : A), (d : A))), ring_pow(f, (c : A), 2))")
  let t488 = @tactics.map_every(@simp.abbrev_tac, @list.List([@term_syntax.parse_term("(A : A) == ring_div((f : Ring[A]), ring_mul(f, ring_of_num(f, 2), ring_add(f, (a : A), (d : A))), ring_sub(f, a, d))"), t487]))
  let t486 = @simp.asm_rewrite_tac(@list.List([@montgomery.montgomery_curve(), mcurve_of_ecurve()]))
  let t482 = @term_syntax.parse_term("(v3 : A)")
  let t483 = @term_syntax.parse_term("(v2 : A)")
  let t484 = @tactics.then_tac(@tactics.map_every(fn(x474 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let t_2 = x474
    @tactics.first_x_assum(fn(x481 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x479 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(_ : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          @tactics.all_tac
        })(((x478 : @kernel.Term) => @lib.check(fn(x477 : @kernel.Term) -> Bool raise {
          let eq = x477
          (@basics.is_eq(eq) && (@kernel.rand(eq) == t_2))
        }, x478))(x479))
      })((fn(x480 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x480)
      })(x481))
    })
  }, @list.List([@term_syntax.parse_term("(v1 : A)"), t483, t482])), @tactics.strip_tac)
  let t473 = @tactics.repeat_tac(@tactics.conj_tac)
  let t472 = @simp.asm_simp_tac(@list.List([@ringtheory.ring_div(), @ringtheory.ring_inv_mul(), @ringtheory.ring_inv_v1(), @ringtheory.ring_pow_v1(), @ringtheory.ring_mul_v1(), @ringtheory.ring_sub_v1(), @ringtheory.ring_1_v1()]))
  let t471 = @tactics.first_x_assum(fn(x466 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_3 = x466
    @simp.gen_rewrite_tac(fn(x468 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s469 = @equal.rand_conv(x468)
      fn(x470 : @kernel.Term) -> @kernel.Thm raise {
        s469(x470)
      }
    }, @list.List([@equal.sym(th_3)]))
  })
  let t465 = @tactics.first_x_assum(fn(x456 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_2 = x456
    @simp.gen_rewrite_tac(fn(x464 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x458 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s459 = @equal.land_conv(x458)
        fn(x460 : @kernel.Term) -> @kernel.Thm raise {
          s459(x460)
        }
      })((fn(x461 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s462 = @equal.rand_conv(x461)
        fn(x463 : @kernel.Term) -> @kernel.Thm raise {
          s462(x463)
        }
      })(x464))
    }, @list.List([@equal.sym(th_2)]))
  })
  let t485 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.conj_tac), t465), t471), t472), @ringtheory.ring_tac), t473), @ringtheory.ring_carrier_tac), t484])
  let t455 = @tactics.subgoal_then(@term_syntax.parse_term("ring_mul((f : Ring[A]), ring_div(f, (c : A), (x1 : A)), (u1 : A)) == (v1 : A) && ring_mul(f, ring_div(f, c, (x2 : A)), (u2 : A)) == (v2 : A) && ring_mul(f, ring_div(f, c, (x3 : A)), (u3 : A)) == (v3 : A)"), fn(x452 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s453 = @tactics.mp_tac(x452)
    fn(x454 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s453(x454)
    }
  })
  let t451 = @list.List([@tactics.then_tac(@tactics.repeat_tac(@tactics.conj_tac), @ringtheory.ring_carrier_tac), @tactics.all_tac])
  let t450 = @tactics.subgoal_then(@term_syntax.parse_term("IN((u1 : A), ring_carrier((f : Ring[A]))) && IN((v1 : A), ring_carrier(f)) && IN((u2 : A), ring_carrier(f)) && IN((v2 : A), ring_carrier(f)) && IN((u3 : A), ring_carrier(f)) && IN((v3 : A), ring_carrier(f))"), @tactics.strip_assume_tac)
  let t444 = @term_syntax.parse_term("(v3 : A)")
  let t445 = @term_syntax.parse_term("(u3 : A)")
  let t446 = @term_syntax.parse_term("(v2 : A)")
  let t447 = @term_syntax.parse_term("(u2 : A)")
  let t448 = @term_syntax.parse_term("(v1 : A)")
  let t449 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(u1 : A)"), t448, t447, t446, t445, t444]))
  let t443 = @simp.rewrite_tac(@list.List([@pair.forall_pair_thm(), @ind_types.option_inj(), @pair.pair_eq()]))
  let t442 = @simp.rewrite_tac(@list.List([@ind_types.forall_option_thm(), @ind_types.option_distinct()]))
  let t441 = @simp.asm_rewrite_tac(@list.List([montgomery_of_edwards(), @pair.pair_eq()]))
  let t438 = @term_syntax.parse_term("(p1 : Option[(A, A)])")
  let t439 = @term_syntax.parse_term("(p2 : Option[(A, A)])")
  let t440 = @tactics.map_every(fn(x436 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let t_1 = x436
    @tactics.spec_tac(t_1, t_1)
  }, @list.List([@term_syntax.parse_term("(p3 : Option[(A, A)])"), t439, t438]))
  let t435 = @simp.rewrite_tac(@list.List([@equal.gsym(@theorems.conj_assoc())]))
  let t434 = @tactics.replicate_tac(2, @simp.once_rewrite_tac(@list.List([@theorems.imp_imp()])))
  let t433 = @tactics.replicate_tac(3, @tactics.pop_assum(fn(x430 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s431 = @tactics.mp_tac(x430)
    fn(x432 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s431(x432)
    }
  }))
  let t429 = @simp.asm_rewrite_tac(@list.List([@edwards.edwards_curve()]))
  let t428 = @tactics.disch_then(fn(x423 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x423
    let t426 = @term_syntax.parse_term("((x3 : A), (y3 : A))")
    let t427 = @term_syntax.parse_term("((x2 : A), (y2 : A))")
    @tactics.mp_tac(@lib.end_itlist(@bool.conj, @lib.map(fn(x425 : @kernel.Term) -> @kernel.Thm raise {
      let t = x425
      @bool.spec(t, th_1)
    }, @list.List([@term_syntax.parse_term("((x1 : A), (y1 : A))"), t427, t426]))))
  })
  let t422 = @simp.asm_rewrite_tac(@list.List([]))
  let t421 = @simp.rewrite_tac(@list.List([@misc.field_char_not2()]))
  let t417 = @term_syntax.parse_term("(c : A)")
  let t418 = @term_syntax.parse_term("(d : A)")
  let t419 = @term_syntax.parse_term("(a : A)")
  let t420 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : Ring[A])"), t419, t418, t417]), montgomery_of_edwards_v1()))
  let t416 = @simp.abbrev_tac(@term_syntax.parse_term("(p1 : Option[(A, A)]) == montgomery_of_edwards((f : Ring[A]), (c : A), ((x1 : A), (y1 : A)))"))
  let t415 = @simp.abbrev_tac(@term_syntax.parse_term("(p2 : Option[(A, A)]) == montgomery_of_edwards((f : Ring[A]), (c : A), ((x2 : A), (y2 : A)))"))
  let t414 = @simp.abbrev_tac(@term_syntax.parse_term("(p3 : Option[(A, A)]) == montgomery_of_edwards((f : Ring[A]), (c : A), ((x3 : A), (y3 : A)))"))
  let t411 = @simp.asm_rewrite_tac(@list.List([]))
  let t408 = @simp.rewrite_rule(@list.List([@class.de_morgan_thm()]))
  let t409 = @tactics.conjuncts_then(@tactics.strip_assume_tac)
  let t412 = @tactics.then_tac(@tactics.first_x_assum(fn(x410 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    t409(t408(x410))
  }), t411)
  let t413 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(p : Bool) || (q : Bool) → !p && !q && (r : Bool) → (s : Bool)"))), @ringtheory.field_tac), t412])
  let t407 = @class.asm_cases_tac(@term_syntax.parse_term("(x3 : A) == ring_0((f : Ring[A])) || (y3 : A) == ring_1(f) || y3 == ring_neg(f, ring_1(f))"))
  let t406 = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.strip_assume_tac, fn(x403 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s404 = @tactics.mp_tac(x403)
    fn(x405 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s404(x405)
    }
  }))
  let t400 = @simp.asm_rewrite_tac(@list.List([]))
  let t397 = @simp.rewrite_rule(@list.List([@class.de_morgan_thm()]))
  let t398 = @tactics.conjuncts_then(@tactics.strip_assume_tac)
  let t401 = @tactics.then_tac(@tactics.first_x_assum(fn(x399 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    t398(t397(x399))
  }), t400)
  let t402 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(p : Bool) || (q : Bool) → !p && !q && (r : Bool) → (s : Bool)"))), @ringtheory.field_tac), t401])
  let t396 = @class.asm_cases_tac(@term_syntax.parse_term("(x2 : A) == ring_0((f : Ring[A])) || (y2 : A) == ring_1(f) || y2 == ring_neg(f, ring_1(f))"))
  let t395 = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.strip_assume_tac, fn(x392 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s393 = @tactics.mp_tac(x392)
    fn(x394 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s393(x394)
    }
  }))
  let t389 = @simp.asm_rewrite_tac(@list.List([]))
  let t386 = @simp.rewrite_rule(@list.List([@class.de_morgan_thm()]))
  let t387 = @tactics.conjuncts_then(@tactics.strip_assume_tac)
  let t390 = @tactics.then_tac(@tactics.first_x_assum(fn(x388 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    t387(t386(x388))
  }), t389)
  let t391 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(p : Bool) || (q : Bool) → !p && !q && (r : Bool) → (s : Bool)"))), @ringtheory.field_tac), t390])
  let t385 = @class.asm_cases_tac(@term_syntax.parse_term("(x1 : A) == ring_0((f : Ring[A])) || (y1 : A) == ring_1(f) || y1 == ring_neg(f, ring_1(f))"))
  let t384 = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.strip_assume_tac, fn(x381 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s382 = @tactics.mp_tac(x381)
    fn(x383 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s382(x383)
    }
  }))
  let t380 = @simp.rewrite_tac(@list.List([@edwards.edwards_curve(), @edwards.edwards_0(), @pair.pair_eq()]))
  let t374 = @term_syntax.parse_term("(y3 : A)")
  let t375 = @term_syntax.parse_term("(x3 : A)")
  let t376 = @term_syntax.parse_term("(y2 : A)")
  let t377 = @term_syntax.parse_term("(x2 : A)")
  let t378 = @term_syntax.parse_term("(y1 : A)")
  let t379 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x1 : A)"), t378, t377, t376, t375, t374]))
  let t373 = @simp.rewrite_tac(@list.List([@pair.forall_pair_thm()]))
  let t364 = @simp.rewrite_tac(@list.List([@ind_types.option_inj(), @pair.pair_eq()]))
  let t363 = @tactics.replicate_tac(3, @tactics.then_tac(fn(x362 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    @ringtheory.ring_pull_div_tac(x362.0, x362.1)
  }, @tactics.conv_tac(@equal.rand_conv(@pair.let_conv))))
  let t358 = @simp.gen_rewrite_rule(fn(x357 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x357
  }, @list.List([@class.de_morgan_thm()]))
  let t360 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x359 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      @tactics.all_tac
    })(t358(x359))
  }))
  let t361 = @list.List([@tactics.then_tac(@ringtheory.field_tac, @misc.not_ring_char_divides_tac), t360])
  let t355 = @tactics.subgoal_then(@term_syntax.parse_term("!((x2 : A) == ring_0((f : Ring[A]))) && !(ring_sub(f, ring_1(f), (y2 : A)) == ring_0(f)) && !(ring_add(f, ring_1(f), y2) == ring_0(f)) && !(ring_sub(f, (a : A), (d : A)) == ring_0(f))"), @tactics.strip_assume_tac)
  let t354 = @simp.asm_simp_tac(@list.List([@ringtheory.ring_1_v1(), @ringtheory.ring_rule(@term_syntax.parse_term("ring_add((f : Ring[_]), (x : _), ring_neg(f, (y : _))) == ring_sub(f, x, y) && ring_sub(f, x, ring_neg(f, y)) == ring_add(f, x, y)"))]))
  let t353 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("false → (p : Bool)"))), @ringtheory.field_tac), @misc.not_ring_char_divides_tac), @tactics.all_tac])
  let t352 = @simp.asm_rewrite_tac(@list.List([@montgomery.montgomery_add()]))
  let t351 = @simp.asm_simp_tac(@list.List([@ringtheory.ring_neg_eq(), @ringtheory.ring_1_v1(), @ringtheory.ring_rule(@term_syntax.parse_term("(ring_neg((f : Ring[_]), (y : _)) == ring_1(f)) == (y == ring_neg(f, ring_1(f)))"))]))
  let t350 = @simp.asm_simp_tac(@list.List([@ringtheory.ring_mul_lzero(), @ringtheory.ring_0_v1(), @ringtheory.ring_1_v1(), @ringtheory.ring_neg_v1(), @ringtheory.ring_mul_rzero(), @ringtheory.ring_add_lzero(), @ringtheory.ring_add_rzero(), @ringtheory.ring_mul_lid(), @ringtheory.ring_mul_rid(), @ringtheory.ring_mul_v1(), @ringtheory.ring_div_1(), @ringtheory.ring_sub_rzero(), @pair.pair_eq(), @ringtheory.field_mul_eq_0(), @ringtheory.ring_neg_eq_0(), @ringtheory.ring_mul_lneg(), @ringtheory.ring_mul_rneg(), @ringtheory.ring_neg_neg()]))
  let t349 = @simp.rewrite_tac(@list.List([@edwards.edwards_add(), @montgomery.montgomery_add(), montgomery_of_edwards(), mcurve_of_ecurve()]))
  let t347 = @simp.asm_rewrite_tac(@list.List([]))
  let t348 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("false → (p : Bool)"))), @ringtheory.field_tac), t347])
  let t346 = @class.asm_cases_tac(@term_syntax.parse_term("ring_neg((f : Ring[A]), ring_1(f)) == ring_1(f)"))
  let t345 = @simp.asm_rewrite_tac(@list.List([montgomery_of_edwards(), @pair.pair_eq()]))
  let t344 = @tactics.repeat_tac(@tactics.strip_tac)
  let t343 = @simp.rewrite_tac(@list.List([@pair.pair_eq(), @edwards.edwards_curve()]))
  let t341 = @term_syntax.parse_term("(y2 : A)")
  let t342 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x2 : A)"), t341]))
  let t366 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x340 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x340
  }, @list.List([@pair.forall_pair_thm()])), t342), t343), t344), t345), t346), t348), @class.cond_cases_tac), t349), t350), t351), @class.cond_cases_tac), t352), @class.cond_cases_tac), t353), t354), t355), t361), t363), t364), fn(x365 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    @ringtheory.ring_pull_div_tac(x365.0, x365.1)
  }), @ringtheory.field_tac), @misc.not_ring_char_divides_tac)
  let t367 = @simp.asm_simp_tac(@list.List([montgomery_of_edwards_neg()]))
  let t368 = @simp.rewrite_tac(@list.List([montgomery_of_edwards(), @edwards.edwards_0()]))
  let t339 = @tactics.first_x_assum(fn(x338 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      @tactics.all_tac
    })(@equal.sym(x338))
  })
  let t336 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t335 = @tactics.repeat_tac(@tactics.conj_tac)
  let t334 = @simp.asm_simp_tac(@list.List([mcurve_of_ecurve_strongly_nonsingular(), @equal.gsym(@ringtheory.ring_char_divides_prime()), @prime.prime_2()]))
  let t333 = @tactics.disch_then(@tactics.match_mp_tac)
  let t332 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(mcurve_of_ecurve())]))
  let t328 = @term_syntax.parse_term("(c : A)")
  let t331 = @tactics.disch_then(fn(x330 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x325 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s326 = @tactics.mp_tac(x325)
      fn(x327 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s326(x327)
      }
    })(((x329 : @kernel.Thm) => @bool.spec(t328, x329))(x330))
  })
  let t320 = @simp.rewrite_rule(@list.List([@theorems.conj_assoc()]))(montgomery_of_edwards_of_montgomery())
  let t321 = @drule.match_mp(@simp.once_rewrite_rule(@list.List([@theorems.imp_conj_alt()]))(t320))
  let t323 = @tactics.first_assum(fn(x322 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x317 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s318 = @tactics.mp_tac(x317)
      fn(x319 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s318(x319)
      }
    })(t321(x322))
  })
  let t314 = @simp.rewrite_rule(@list.List([@theorems.conj_assoc()]))(edwards_of_montgomery_v1())
  let t315 = @drule.match_mp(@simp.once_rewrite_rule(@list.List([@theorems.imp_conj_alt()]))(t314))
  let t324 = @list.List([@tactics.first_assum(fn(x316 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x311 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s312 = @tactics.mp_tac(x311)
      fn(x313 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s312(x313)
      }
    })(t315(x316))
  }), t323])
  let t310 = @tactics.repeat_tac(@tactics.strip_tac)
  let t309 = @simp.rewrite_tac(@list.List([mcurve_of_ecurve()]))
  let t308 = @simp.asm_simp_tac(@list.List([@equal.gsym(@ringtheory.ring_char_divides_prime()), @prime.prime_2()]))
  let t305 = @term_syntax.parse_term("(c : A)")
  let t306 = @term_syntax.parse_term("(d : A)")
  let t307 = @term_syntax.parse_term("(a : A)")
  let t369 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : Ring[A])"), t307, t306, t305]), ecurve_of_mcurve_of_ecurve())), t308), @tactics.disch_tac), @tactics.gen_tac), t309), t310), t324), t331), t332), t333), t334), t335), t336), t339), @ringtheory.field_tac), @misc.not_ring_char_divides_tac)
  let t370 = @meson.asm_meson_tac(@list.List([edwards_of_montgomery_of_edwards(), montgomery_of_edwards_v1(), @ringtheory.ring_char_divides_prime(), @prime.prime_2()]))
  let t371 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@edwards.edwards_0(), @pair.pair_eq()])), @ringtheory.field_tac)
  let t304 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t303 = @tactics.repeat_tac(@tactics.conj_tac)
  let t372 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@edwards.edwards_curve()])), t303), t304), @ringtheory.field_tac), t371, t370, t369, t368, t367, t366, @tactics.all_tac])
  let t302 = @tactics.repeat_tac(@tactics.conj_tac)
  let t301 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("IN((y : Option[(_, _)]), montgomery_curve((C : (Ring[_], _, _)))) == montgomery_curve(C, y)"))]))
  let t300 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("IN((x : (_, _)), edwards_curve((C : (Ring[_], _, _)))) == edwards_curve(C, x)"))]))
  let t299 = @simp.asm_simp_tac(@list.List([@equal.gsym(@ringtheory.ring_char_divides_prime()), @prime.prime_2()]))
  let t298 = @tactics.undisch_tac(@term_syntax.parse_term("!(ring_char((f : Ring[A])) == 2)"))
  let t296 = @tactics.disch_then(fn(x294 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x294
    @simp.rewrite_tac(@list.List([th]))
  })
  let t293 = @simp.asm_rewrite_tac(@list.List([]))
  let t292 = @tactics.match_mp_tac(mcurve_of_ecurve_nonsingular())
  let t291 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t297 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.conj_tac), t291), t292), t293), t296])
  let t290 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(p : Bool) && ((q : Bool) && (r : Bool) → (s : Bool)) → (p → q) → (p → r) → s")))
  let t289 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(mcurve_of_ecurve())]))
  let t288 = @tactics.mp_tac(@bool.ispecl(@lib.striplist(@pair.dest_pair, @kernel.rand(@kernel.concl(mcurve_of_ecurve()))), @montgomery.abelian_montgomery_group()))
  let t287 = @tactics.mp_tac(@bool.ispecl(@lib.striplist(@pair.dest_pair, @kernel.rand(@kernel.concl(mcurve_of_ecurve()))), @montgomery.montgomery_group_v1()))
  let t286 = @simp.asm_simp_tac(@list.List([@edwards.abelian_edwards_group(), @edwards.edwards_group_v1()]))
  let t285 = @tactics.exists_tac(@term_syntax.parse_term("(ring_0((f : Ring[A])), ring_neg(f, ring_1(f)))"))
  let t284 = @tactics.match_mp_tac(isolemma)
  let t588 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t284), t285), t286), t287), t288), t289), t290), @tactics.conj_tac), t297), t298), t299), @tactics.disch_tac), t300), t301), t302), t372), t373), t379), t380), t384), t385), t391), t395), t396), t402), t406), t407), t413), t414), t415), t416), t420), t421), t422), t428), t429), t433), t434), t435), t440), t441), t442), t443), t449), @tactics.strip_tac), t450), t451), t455), t485), t486), t488), t489), t490), @tactics.strip_tac), t491), t495), t502), t503), @tactics.strip_tac), t504), t505), t506), t532), t533), @pair.let_tac), t537), @list.List([@ringtheory.ring_carrier_tac, @tactics.all_tac])), t538), t539), t540), t544), t545), t546), fn(x547 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    @ringtheory.ring_pull_div_tac(x547.0, x547.1)
  }), t551), t552), t556), fn(x557 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    @ringtheory.ring_pull_div_tac(x557.0, x557.1)
  }), t561), fn(x562 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    @ringtheory.ring_pull_div_tac(x562.0, x562.1)
  }), t563), t564), t565), fn(x566 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    @ringtheory.ring_pull_div_tac(x566.0, x566.1)
  }), t567), fn(x568 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    @ringtheory.ring_pull_div_tac(x568.0, x568.1)
  }), t569), fn(x570 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    @ringtheory.ring_pull_div_tac(x570.0, x570.1)
  }), t571), fn(x572 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    @ringtheory.ring_pull_div_tac(x572.0, x572.1)
  }), t573), fn(x574 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    @ringtheory.ring_pull_div_tac(x574.0, x574.1)
  }), t579), t582), t587), @ringtheory.ring_tac)
  group_isomorphisms_edwards_montgomery_group_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ d : A, ∀ c : A, field(f) && !(ring_char(f) == 2) && IN(a, ring_carrier(f)) && IN(d, ring_carrier(f)) && IN(c, ring_carrier(f)) && !(a == d) && !(a == ring_0(f)) && !(d == ring_0(f)) && !(c == ring_0(f)) && edwards_nonsingular((f, a, d)) → group_isomorphisms((edwards_group((f, a, d)), montgomery_group(mcurve_of_ecurve((f, a, d), c))), (montgomery_of_edwards(f, c), edwards_of_montgomery(f, c)))"), t588))
}

///|
let group_isomorphisms_edwards_montgomery_group_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GROUP_ISOMORPHISMS_EDWARDS_MONTGOMERY_GROUP")

///|
/// `GROUP_ISOMORPHISMS_EDWARDS_MONTGOMERY_GROUP`
pub fn group_isomorphisms_edwards_montgomery_group() -> @kernel.Thm {
  group_isomorphisms_edwards_montgomery_group_c.get()
}

///|
/// MONTGOMERY_OF_EDWARDS_ADD
fn step_17() -> Unit raise {
  let t612 = @tactics.repeat_tac(@tactics.conj_tac)
  let t611 = @simp.asm_rewrite_tac(@list.List([]))
  let t610 = @list.List([@tactics.all_tac, @simp.simp_tac(@list.List([]))])
  let t606 = @simp.rewrite_rule(@list.List([@theorems.conj_assoc()]))(@montgomery.montgomery_group_v1())
  let t607 = @drule.match_mp(@simp.once_rewrite_rule(@list.List([@theorems.imp_conj_alt()]))(t606))
  let t609 = @tactics.disch_then(fn(x608 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x603 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s604 = @tactics.mp_tac(x603)
      fn(x605 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s604(x605)
      }
    })(t607(x608))
  })
  let t602 = @simp.rewrite_tac(@list.List([mcurve_of_ecurve()]))
  let t601 = @simp.asm_rewrite_tac(@list.List([]))
  let t597 = @term_syntax.parse_term("(c : A)")
  let t598 = @term_syntax.parse_term("(d : A)")
  let t599 = @term_syntax.parse_term("(a : A)")
  let t600 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : Ring[A])"), t599, t598, t597]), mcurve_of_ecurve_nonsingular()))
  let t596 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t594 = @simp.asm_simp_tac(@list.List([@edwards.edwards_group_v1(), @sets.in_()]))
  let t593 = @simp.asm_rewrite_tac(@list.List([@grouptheory.group_isomorphisms_v1(), @grouptheory.group_homomorphism_v1()]))
  let t589 = @term_syntax.parse_term("(c : A)")
  let t590 = @term_syntax.parse_term("(d : A)")
  let t591 = @term_syntax.parse_term("(a : A)")
  let t592 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : Ring[A])"), t591, t590, t589]), group_isomorphisms_edwards_montgomery_group()))
  let t613 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t592), t593), t594), t596), t600), t601), t602), t609), @tactics.ants_tac), t610), t611), t612), @ringtheory.ring_carrier_tac)
  montgomery_of_edwards_add_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ d : A, ∀ c : A, ∀ p : (A, A), ∀ q : (A, A), field(f) && !(ring_char(f) == 2) && IN(a, ring_carrier(f)) && IN(d, ring_carrier(f)) && IN(c, ring_carrier(f)) && !(a == d) && !(a == ring_0(f)) && !(d == ring_0(f)) && !(c == ring_0(f)) && edwards_nonsingular((f, a, d)) && edwards_curve((f, a, d), p) && edwards_curve((f, a, d), q) → montgomery_of_edwards(f, c, edwards_add((f, a, d), p, q)) == montgomery_add(mcurve_of_ecurve((f, a, d), c), montgomery_of_edwards(f, c, p), montgomery_of_edwards(f, c, q))"), t613))
}

///|
let montgomery_of_edwards_add_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MONTGOMERY_OF_EDWARDS_ADD")

///|
/// `MONTGOMERY_OF_EDWARDS_ADD`
pub fn montgomery_of_edwards_add() -> @kernel.Thm {
  montgomery_of_edwards_add_c.get()
}

///|
/// GROUP_ISOMORPHISMS_MONTGOMERY_EDWARDS_GROUP
fn step_18() -> Unit raise {
  let t614 = @tactics.accept_tac(group_isomorphisms_edwards_montgomery_group())
  let t615 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@grouptheory.group_isomorphisms_sym()])), t614)
  group_isomorphisms_montgomery_edwards_group_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ d : A, ∀ c : A, field(f) && !(ring_char(f) == 2) && IN(a, ring_carrier(f)) && IN(d, ring_carrier(f)) && IN(c, ring_carrier(f)) && !(a == d) && !(a == ring_0(f)) && !(d == ring_0(f)) && !(c == ring_0(f)) && edwards_nonsingular((f, a, d)) → group_isomorphisms((montgomery_group(mcurve_of_ecurve((f, a, d), c)), edwards_group((f, a, d))), (edwards_of_montgomery(f, c), montgomery_of_edwards(f, c)))"), t615))
}

///|
let group_isomorphisms_montgomery_edwards_group_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GROUP_ISOMORPHISMS_MONTGOMERY_EDWARDS_GROUP")

///|
/// `GROUP_ISOMORPHISMS_MONTGOMERY_EDWARDS_GROUP`
pub fn group_isomorphisms_montgomery_edwards_group() -> @kernel.Thm {
  group_isomorphisms_montgomery_edwards_group_c.get()
}

///|
/// ISOMORPHIC_EDWARDS_MONTGOMERY_GROUP
fn step_19() -> Unit raise {
  let t622 = @meson.meson_tac(@list.List([@grouptheory.group_isomorphisms_imp_isomorphism(), @grouptheory.isomorphic_group()]))
  let t619 = @drule.match_mp(group_isomorphisms_edwards_montgomery_group())
  let t621 = @tactics.disch_then(fn(x620 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x616 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s617 = @tactics.mp_tac(x616)
      fn(x618 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s617(x618)
      }
    })(t619(x620))
  })
  let t623 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t621), t622)
  isomorphic_edwards_montgomery_group_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ d : A, ∀ c : A, field(f) && !(ring_char(f) == 2) && IN(a, ring_carrier(f)) && IN(d, ring_carrier(f)) && IN(c, ring_carrier(f)) && !(a == d) && !(a == ring_0(f)) && !(d == ring_0(f)) && !(c == ring_0(f)) && edwards_nonsingular((f, a, d)) → isomorphic_group(edwards_group((f, a, d)), montgomery_group(mcurve_of_ecurve((f, a, d), c)))"), t623))
}

///|
let isomorphic_edwards_montgomery_group_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ISOMORPHIC_EDWARDS_MONTGOMERY_GROUP")

///|
/// `ISOMORPHIC_EDWARDS_MONTGOMERY_GROUP`
pub fn isomorphic_edwards_montgomery_group() -> @kernel.Thm {
  isomorphic_edwards_montgomery_group_c.get()
}

///|
/// ISOMORPHIC_MONTGOMERY_EDWARDS_GROUP
fn step_20() -> Unit raise {
  let t624 = @tactics.match_accept_tac(isomorphic_edwards_montgomery_group())
  let t625 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@grouptheory.isomorphic_group_sym()])), t624)
  isomorphic_montgomery_edwards_group_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ d : A, ∀ c : A, field(f) && !(ring_char(f) == 2) && IN(a, ring_carrier(f)) && IN(d, ring_carrier(f)) && IN(c, ring_carrier(f)) && !(a == d) && !(a == ring_0(f)) && !(d == ring_0(f)) && !(c == ring_0(f)) && edwards_nonsingular((f, a, d)) → isomorphic_group(montgomery_group(mcurve_of_ecurve((f, a, d), c)), edwards_group((f, a, d)))"), t625))
}

///|
let isomorphic_montgomery_edwards_group_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ISOMORPHIC_MONTGOMERY_EDWARDS_GROUP")

///|
/// `ISOMORPHIC_MONTGOMERY_EDWARDS_GROUP`
pub fn isomorphic_montgomery_edwards_group() -> @kernel.Thm {
  isomorphic_montgomery_edwards_group_c.get()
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
}

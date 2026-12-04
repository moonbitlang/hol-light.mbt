// Translated from upstream EC/formulary_xzprojective.ml; edit this file directly.

///|
/// mladd_1987_m
fn step_1() -> Unit raise {
  mladd_1987_m_c.set(@pair.new_definition(@term_syntax.parse_term("(mladd_1987_m : ((Ring[A], A, A), A, A, (A, A), (A, A)) -> ((A, A), A, A))(((f : Ring[A]), (a : A), (b : A)), (a24 : A), (X1 : A), ((X2 : A), (Z2 : A)), ((X3 : A), (Z3 : A))) == LET((A : A) => LET_END(LET((AA : A) => LET_END(LET((B : A) => LET_END(LET((BB : A) => LET_END(LET((E : A) => LET_END(LET((C : A) => LET_END(LET((D : A) => LET_END(LET((DA : A) => LET_END(LET((CB : A) => LET_END(LET((t0 : A) => LET_END(LET((X5 : A) => LET_END(LET((t1 : A) => LET_END(LET((t2 : A) => LET_END(LET((Z5 : A) => LET_END(LET((X4 : A) => LET_END(LET((t3 : A) => LET_END(LET((t4 : A) => LET_END(LET((Z4 : A) => LET_END(((X4, Z4), X5, Z5)), ring_mul(f, E, t4))), ring_add(f, BB, t3))), ring_mul(f, a24, E))), ring_mul(f, AA, BB))), ring_mul(f, X1, t2))), ring_pow(f, t1, 2))), ring_sub(f, DA, CB))), ring_pow(f, t0, 2))), ring_add(f, DA, CB))), ring_mul(f, C, B))), ring_mul(f, D, A))), ring_sub(f, X3, Z3))), ring_add(f, X3, Z3))), ring_sub(f, AA, BB))), ring_pow(f, B, 2))), ring_sub(f, X2, Z2))), ring_pow(f, A, 2))), ring_add(f, X2, Z2))")))
}

///|
let mladd_1987_m_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("mladd_1987_m")

///|
/// `mladd_1987_m`
pub fn mladd_1987_m() -> @kernel.Thm {
  mladd_1987_m_c.get()
}

///|
/// MLADD_1987_M
fn step_2() -> Unit raise {
  let t4 = @simp.rewrite_tac(@list.List([@pair.pair_eq()]))
  let t3 = @tactics.conv_tac(@equal.top_depth_conv(@pair.let_conv))
  let t2 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1 = @simp.rewrite_tac(@list.List([mladd_1987_m(), @xzprojective.montgomery_xzdouble(), @xzprojective.montgomery_xzdiffadd()]))
  let t5 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@misc.field_char_not2()])), t1), t2), t3), t4), @ringtheory.field_tac), @misc.not_ring_char_divides_tac)
  mladd_1987_m_v1_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ a24 : A, ∀ X1 : A, ∀ X2 : A, ∀ Z2 : A, ∀ X3 : A, ∀ Z3 : A, field(f) && !(ring_char(f) == 2) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && IN(a24, ring_carrier(f)) && IN(X1, ring_carrier(f)) && IN(X2, ring_carrier(f)) && IN(Z2, ring_carrier(f)) && IN(X3, ring_carrier(f)) && IN(Z3, ring_carrier(f)) && ring_mul(f, ring_of_num(f, 4), a24) == ring_add(f, a, ring_of_num(f, 2)) → mladd_1987_m((f, a, b), a24, X1, (X2, Z2), (X3, Z3)) == (montgomery_xzdouble((f, a, b), (X2, Z2)), montgomery_xzdiffadd((f, a, b), (X1, ring_1(f)), (X2, Z2), (X3, Z3)))"), t5))
}

///|
let mladd_1987_m_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MLADD_1987_M")

///|
/// `MLADD_1987_M`
pub fn mladd_1987_m_v1() -> @kernel.Thm {
  mladd_1987_m_v1_c.get()
}

///|
/// okeya_sakurai_1
fn step_3() -> Unit raise {
  okeya_sakurai_1_c.set(@pair.new_definition(@term_syntax.parse_term("(okeya_sakurai_1 : ((Ring[A], A, A), (A, A), (A, A), (A, A)) -> (A, A, A))(((f : Ring[A]), (a : A), (b : A)), ((x : A), (y : A)), ((X1 : A), (Z1 : A)), ((X2 : A), (Z2 : A))) == LET((a2 : A) => (b2 : A) => LET_END(LET((t1 : A) => LET_END(LET((t2 : A) => LET_END(LET((t3 : A) => LET_END(LET((t3 : A) => LET_END(LET((t3 : A) => LET_END(LET((t1 : A) => LET_END(LET((t2 : A) => LET_END(LET((t4 : A) => LET_END(LET((t4 : A) => LET_END(LET((t2 : A) => LET_END(LET((t1 : A) => LET_END(LET((t2 : A) => LET_END(LET((t2 : A) => LET_END(LET((y' : A) => LET_END(LET((t1 : A) => LET_END(LET((t1 : A) => LET_END(LET((t1 : A) => LET_END(LET((x' : A) => LET_END(LET((z' : A) => LET_END((x', y', z')), ring_mul(f, t1, Z1))), ring_mul(f, t1, X1))), ring_mul(f, t1, Z2))), ring_mul(f, t1, Z1))), ring_mul(f, b2, y))), ring_sub(f, t2, t3))), ring_mul(f, t2, Z2))), ring_sub(f, t2, t1))), ring_mul(f, t1, Z1))), ring_mul(f, t2, t4))), ring_add(f, t4, Z1))), ring_mul(f, x, X1))), ring_add(f, t2, t1))), ring_mul(f, a2, Z1))), ring_mul(f, t3, X2))), ring_mul(f, t3, t3))), ring_sub(f, X1, t1))), ring_add(f, X1, t1))), ring_mul(f, x, Z1))), ring_add(f, a, a), ring_add(f, b, b))")))
}

///|
let okeya_sakurai_1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("okeya_sakurai_1")

///|
/// `okeya_sakurai_1`
pub fn okeya_sakurai_1() -> @kernel.Thm {
  okeya_sakurai_1_c.get()
}

///|
/// OKEYA_SAKURAI_1
fn step_4() -> Unit raise {
  let t68 = @list.List([@ringtheory.field_tac, @tactics.then_tac(fn(x67 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    @ringtheory.ring_pull_div_tac(x67.0, x67.1)
  }, @ringtheory.field_tac)])
  let t66 = @tactics.subgoal_then(@term_syntax.parse_term("!(ring_sub((f : Ring[A]), (x1 : A), (x : A)) == ring_0(f))"), fn(x63 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s64 = @tactics.assume_tac(x63)
    fn(x65 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s64(x65)
    }
  })
  let t62 = @list.List([@ringtheory.field_tac, @tactics.then_tac(fn(x58 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    @ringtheory.ring_pull_div_tac(x58.0, x58.1)
  }, @tactics.disch_then(fn(x59 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s60 = @tactics.subst1_tac(x59)
    fn(x61 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s60(x61)
    }
  }))])
  let t57 = @tactics.subgoal_then(@term_syntax.parse_term("!(ring_of_num((f : Ring[A]), 2) == ring_0(f))"), fn(x54 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s55 = @tactics.assume_tac(x54)
    fn(x56 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s55(x56)
    }
  })
  let t53 = @list.List([@tactics.then_tac(@ringtheory.field_tac, @misc.not_ring_char_divides_tac), @ringtheory.field_tac, @tactics.all_tac])
  let t52 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([@xzprojective.montgomery_xz(), @ind_types.option_distinct(), @ind_types.option_inj(), @pair.pair_eq()]))))
  let t51 = @simp.rewrite_tac(@list.List([@montgomery.montgomery_add(), @pair.let_def(), @pair.let_end_def()]))
  let t48 = @simp.asm_rewrite_tac(@list.List([@theorems.conj_assoc()]))
  let t47 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([@xzprojective.montgomery_xz()]))))
  let t49 = @tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@montgomery.montgomery_add(), @pair.let_def(), @pair.let_end_def()])), t47), t48)
  let t45 = @list.List([@ringtheory.field_mul_eq_0(), @ringtheory.ring_add_v1(), @ringtheory.ring_mul_v1(), @ringtheory.ring_of_num_v1(), @ringtheory.ring_of_num_eq_0(), @ringtheory.ring_rule(@term_syntax.parse_term("ring_add((f : Ring[A]), (b : A), b) == ring_mul(f, ring_of_num(f, 2), b)"))])
  let t42 = @simp.basic_ss(@list.List([]))
  let t46 = @tactics.asm_tac(fn(x44 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x39 : (@kernel.Term) -> @kernel.Thm raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s40 = @tactics.conv_tac(x39)
      fn(x41 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s40(x41)
      }
    })(((x43 : @list.List[@kernel.Thm]) => @simp.gen_simplify_conv(@simp.top_depth_sqconv, t42, 5, x43))(x44))
  })(t45)
  let t50 = @list.List([@tactics.then_tac(@tactics.first_x_assum(@tactics.conjuncts_then(fn(x36 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s37 = @tactics.assume_tac(x36)
    fn(x38 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s37(x38)
    }
  })), t46), t49])
  let t35 = @class.asm_cases_tac(@term_syntax.parse_term("IN((X2 : A), ring_carrier((f : Ring[A]))) && IN((Z2 : A), ring_carrier(f))"))
  let t34 = @simp.asm_simp_tac(@list.List([@ringtheory.field_mul_eq_0(), @ringtheory.ring_add_v1(), @ringtheory.ring_mul_v1()]))
  let t33 = @tactics.conv_tac(@equal.top_depth_conv(@pair.let_conv))
  let t32 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(@tactics.strip_assume_tac, fn(x29 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s30 = @tactics.mp_tac(x29)
    fn(x31 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s30(x31)
    }
  })))
  let t23 = @term_syntax.parse_term("(Z2 : A)")
  let t24 = @term_syntax.parse_term("(X2 : A)")
  let t25 = @term_syntax.parse_term("(Z1 : A)")
  let t26 = @term_syntax.parse_term("(X1 : A)")
  let t27 = @term_syntax.parse_term("(y1 : A)")
  let t28 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x1 : A)"), t27, t26, t25, t24, t23]))
  let t21 = @simp.asm_simp_tac(@list.List([@ringtheory.ring_mul_lzero(), @ringtheory.ring_mul_rzero(), @ringtheory.ring_0_v1(), @ringtheory.ring_add_v1(), @ringtheory.ring_mul_v1()]))
  let t20 = @tactics.repeat_tac(@tactics.strip_tac)
  let t19 = @simp.rewrite_tac(@list.List([@ind_types.forall_option_thm(), @pair.forall_pair_thm(), @xzprojective.montgomery_xz()]))
  let t17 = @term_syntax.parse_term("(q : Option[(A, A)])")
  let t18 = @tactics.spec_tac(@term_syntax.parse_term("montgomery_add(((f : Ring[A]), (a : A), (b : A)), SOME(((x : A), (y : A))), NONE)"), t17)
  let t16 = @tactics.conv_tac(@equal.top_depth_conv(@pair.let_conv))
  let t15 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(@tactics.strip_assume_tac, fn(x12 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s13 = @tactics.mp_tac(x12)
    fn(x14 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s13(x14)
    }
  })))
  let t22 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t15), t16), t18), t19), t20), t21), @tactics.all_tac])
  let t11 = @simp.rewrite_tac(@list.List([@montgomery.montgomery_curve(), @xzprojective.montgomery_xz(), okeya_sakurai_1()]))
  let t10 = @simp.rewrite_tac(@list.List([@misc.field_char_not2(), @ind_types.forall_option_thm(), @pair.forall_pair_thm()]))
  let t6 = @term_syntax.parse_term("(y : A)")
  let t7 = @term_syntax.parse_term("(x : A)")
  let t8 = @term_syntax.parse_term("(b : A)")
  let t9 = @term_syntax.parse_term("(a : A)")
  let t69 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(f : Ring[A])"), t9, t8, t7, t6])), t10), t11), @tactics.conj_tac), t22), t28), t32), t33), t34), t35), t50), t51), t52), t53), t57), t62), @tactics.conj_tac), @list.List([@ringtheory.field_tac, @tactics.all_tac])), t66), t68)
  okeya_sakurai_1_v1_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ x : A, ∀ y : A, ∀ p : Option[(A, A)], ∀ X1 : A, ∀ Z1 : A, ∀ X2 : A, ∀ Z2 : A, field(f) && !(ring_char(f) == 2) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && !(b == ring_0(f)) && montgomery_curve((f, a, b), SOME((x, y))) && !(y == ring_0(f)) && montgomery_curve((f, a, b), p) && montgomery_xz(f, p, (X1, Z1)) && montgomery_xz(f, montgomery_add((f, a, b), SOME((x, y)), p), (X2, Z2)) → LET(fn { (x', y', z') => LET_END(p == (if z' == ring_0(f) { if Z1 == ring_0(f) { NONE } else { SOME((x, ring_neg(f, y))) } } else { SOME((ring_div(f, x', z'), ring_div(f, y', z'))) })) }, okeya_sakurai_1((f, a, b), (x, y), (X1, Z1), (X2, Z2)))"), t69))
}

///|
let okeya_sakurai_1_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("OKEYA_SAKURAI_1")

///|
/// `OKEYA_SAKURAI_1`
pub fn okeya_sakurai_1_v1() -> @kernel.Thm {
  okeya_sakurai_1_v1_c.get()
}

///|
fn load_steps() -> Unit raise {
  step_1()
  step_2()
  step_3()
  step_4()
}

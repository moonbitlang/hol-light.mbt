// Translated from upstream EC/misc.ml; edit this file directly.

///|
/// FINITE_QUADRATIC_CURVE
fn step_1() -> Unit raise {
  let t26 = @tactics.asm_tac(@metis.metis_tac)(@list.List([]))
  let t25 = @simp.asm_rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t24 = @tactics.mp_tac(@ringtheory.integral_domain_rule(@term_syntax.parse_term("∀ x : A, ∀ y : A, integral_domain((r : Ring[A])) → (ring_pow(r, x, 2) == ring_pow(r, y, 2)) == (x == y || x == ring_neg(r, y))")))
  let t23 = @simp.rewrite_tac(@list.List([@sets.insert_subset(), @sets.empty_subset()]))
  let t22 = @tactics.first_x_assum(fn(x19 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s20 = @tactics.subst1_tac(x19)
    fn(x21 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s20(x21)
    }
  })
  let t18 = @tactics.disch_then(@tactics.choose_then(@tactics.conjuncts_then2(fn(x15 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s16 = @tactics.mp_tac(x15)
    fn(x17 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s16(x17)
    }
  }, @tactics.strip_assume_tac)))
  let t14 = @tactics.conv_tac(@equal.once_depth_conv(@sets.has_size_conv))
  let t13 = @simp.asm_simp_tac(@list.List([@sets.finite_restrict()]))
  let t12 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((n : Num) <= 2) == (3 <= n)")), @sets.choose_subset_eq()]))
  let t11 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((p : Bool) && (q : Bool)) == (p && !(p → !q))"))]))
  let t10 = @tactics.match_mp_tac(@sets.finite_card_le_image())
  let t9 = @simp.once_rewrite_tac(@list.List([@sets.simple_image_gen()]))
  let t8 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : A)"))
  let t5 = @simp.asm_rewrite_tac(@list.List([@arith.le_refl()]))
  let t6 = @tactics.then_tac(@tactics.match_mp_tac(@sets.finite_card_le_unions()), t5)
  let t4 = @sets.set_tac(@list.List([]))
  let t7 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.unions_gspec(), @sets.subset(), @pair.forall_pair_thm(), @sets.in_elim_pair_thm()])), t4), t6])
  let t3 = @tactics.exists_tac(@term_syntax.parse_term("UNIONS({{(x, y) | y : A | IN(y, ring_carrier((r : Ring[A]))) && ring_pow(r, y, 2) == (h : (A) -> A)(x)} | x : A | IN(x, ring_carrier(r))})"))
  let t2 = @tactics.match_mp_tac(@sets.finite_card_le_subset())
  let t1 = @simp.once_rewrite_tac(@list.List([@arith.mult_sym()]))
  let t27 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t1), t2), t3), @tactics.conj_tac), t7), t8), @tactics.disch_tac), t9), t10), t11), t12), t13), t14), t18), t22), t23), t24), t25), t26)
  finite_quadratic_curve_c.set(@tactics.prove(@term_syntax.parse_term("∀ r : Ring[A], ∀ h : (A) -> A, integral_domain(r) && FINITE(ring_carrier(r)) → FINITE({((x : A), (y : A)) | IN(x, ring_carrier(r)) && IN(y, ring_carrier(r)) && ring_pow(r, y, 2) == h(x)}) && CARD({((x : A), (y : A)) | IN(x, ring_carrier(r)) && IN(y, ring_carrier(r)) && ring_pow(r, y, 2) == h(x)}) <= 2 * CARD(ring_carrier(r))"), t27))
}

///|
let finite_quadratic_curve_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FINITE_QUADRATIC_CURVE")

///|
/// `FINITE_QUADRATIC_CURVE`
pub fn finite_quadratic_curve() -> @kernel.Thm {
  finite_quadratic_curve_c.get()
}

///|
/// NOT_RING_CHAR_DIVIDES_TAC
fn step_2() -> Unit raise {
  let t28 = @term_syntax.parse_term("(op_star : (Num, Num) -> Num)")
  let bops : (@list.List[@kernel.Term]) -> @kernel.Term raise = (x29 : @list.List[@kernel.Term]) => @basics.list_mk_binop(t28, x29)
  let t30 = @term_syntax.parse_term("!divides(ring_char((r : Ring[_])), NUMERAL((n : Num)))")
  let patcheck : (@kernel.Term) -> Bool raise = (x32 : @kernel.Term) => @lib.can((x31 : @kernel.Term) => @drule.term_match(@list.List([]), t30, x31), x32)
  not_ring_char_divides_tac_c.set(@tactics.then_tac(fn(x35 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x33 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let (_, w) = x33
      if !patcheck(w) {
        raise Failure("NOT_RING_CHAR_DIVIDES_TAC")
      } else {
        let n = @basics.dest_numeral(@kernel.rand(@kernel.rand(w)))
        let ns = @pocklington.multifactor(n)
        let ntm = bops(@lib.map(@nums.mk_numeral, ns))
        @tactics.subst1_tac(@equal.sym(@calc_num.num_reduce_conv(ntm)))
      }
    })(x35)(x35)
  }, @simp.asm_simp_tac(@list.List([@ringtheory.ring_char_divides_mul()]))))
}

///|
let not_ring_char_divides_tac_c : @lib.Cell[@tactics.Tactic] = @lib.Cell::new("NOT_RING_CHAR_DIVIDES_TAC")

///|
/// `NOT_RING_CHAR_DIVIDES_TAC`
pub fn not_ring_char_divides_tac(x : @tactics.Goal) -> @tactics.Goalstate raise {
  (not_ring_char_divides_tac_c.get())(x)
}

///|
/// FIELD_CHAR_NOT2
fn step_3() -> Unit raise {
  let t36 = @meson.meson_tac(@list.List([@ringtheory.ring_char_divides_prime(), @prime.prime_2()]))
  field_char_not2_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ P : Bool, (field(f) && !(ring_char(f) == 2) && P) == (field(f) && !divides(ring_char(f), 2) && P)"), t36))
}

///|
let field_char_not2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIELD_CHAR_NOT2")

///|
/// `FIELD_CHAR_NOT2`
pub fn field_char_not2() -> @kernel.Thm {
  field_char_not2_c.get()
}

///|
/// FIELD_CHAR_NOT3
fn step_4() -> Unit raise {
  let t37 = @meson.meson_tac(@list.List([@ringtheory.ring_char_divides_prime(), @pocklington.prime_conv(@term_syntax.parse_term("prime(3)"))]))
  field_char_not3_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ P : Bool, (field(f) && !(ring_char(f) == 3) && P) == (field(f) && !divides(ring_char(f), 3) && P)"), t37))
}

///|
let field_char_not3_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIELD_CHAR_NOT3")

///|
/// `FIELD_CHAR_NOT3`
pub fn field_char_not3() -> @kernel.Thm {
  field_char_not3_c.get()
}

///|
/// FIELD_CHAR_NOT23
fn step_5() -> Unit raise {
  let t38 = @meson.meson_tac(@list.List([@ringtheory.ring_char_divides_prime(), @prime.prime_2(), @pocklington.prime_conv(@term_syntax.parse_term("prime(3)"))]))
  field_char_not23_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ P : Bool, (field(f) && !(ring_char(f) == 2) && !(ring_char(f) == 3) && P) == (field(f) && !divides(ring_char(f), 2) && !divides(ring_char(f), 3) && P)"), t38))
}

///|
let field_char_not23_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIELD_CHAR_NOT23")

///|
/// `FIELD_CHAR_NOT23`
pub fn field_char_not23() -> @kernel.Thm {
  field_char_not23_c.get()
}

///|
/// CAUCHY_GROUP_THEOREM_2
fn step_6() -> Unit raise {
  let t40 = @simp.asm_rewrite_tac(@list.List([@prime.prime_2(), @prime.divides_2()]))
  let t39 = @tactics.match_mp_tac(@grouptheory.cauchy_group_theorem())
  let t41 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t39), t40)
  cauchy_group_theorem_2_c.set(@tactics.prove(@term_syntax.parse_term("∀ G : Group[A], FINITE(group_carrier(G)) && EVEN(CARD(group_carrier(G))) → (∃ x : A, IN(x, group_carrier(G)) && group_element_order(G, x) == 2)"), t41))
}

///|
let cauchy_group_theorem_2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CAUCHY_GROUP_THEOREM_2")

///|
/// `CAUCHY_GROUP_THEOREM_2`
pub fn cauchy_group_theorem_2() -> @kernel.Thm {
  cauchy_group_theorem_2_c.get()
}

///|
/// GROUP_ADHOC_ORDER_UNIQUE_LEMMA
fn step_7() -> Unit raise {
  let t70 = @simp.asm_rewrite_tac(@list.List([@arith.le_mult_rcancel()]))
  let t69 = @simp.gen_rewrite_tac(fn(x66 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s67 = @equal.rand_conv(x66)
    fn(x68 : @kernel.Term) -> @kernel.Thm raise {
      s67(x68)
    }
  }, @list.List([@arith.mult_sym()]))
  let t65 = @simp.asm_rewrite_tac(@list.List([@arith.not_lt()]))
  let t64 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("!(p : Bool) → p → (q : Bool)")))
  let t71 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("CARD(group_carrier((G : Group[A]))) < 3 * (p : Num)")), t64), t65), t69), t70), @int.asm_arith_tac)
  let t63 = @meson.asm_meson_tac(@list.List([]))
  let t62 = @simp.asm_simp_tac(@list.List([@grouptheory.group_element_order_eq_2_alt()]))
  let t61 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x55 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s56 = @tactics.assume_tac(x55)
    fn(x57 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s56(x57)
    }
  }, fn(x58 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s59 = @tactics.mp_tac(x58)
    fn(x60 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s59(x60)
    }
  }))
  let t54 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : A)"))
  let t53 = @simp.asm_rewrite_tac(@list.List([@arith.even_mult(), @calc_num.arith(), @theorems.left_imp_exists_thm()]))
  let t72 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(G : Group[A])"), cauchy_group_theorem_2())), t53), t54), t61), t62), t63), t71])
  let t52 = @simp.asm_rewrite_tac(@list.List([]))
  let t51 = @class.asm_cases_tac(@term_syntax.parse_term("(d : Num) == 2"))
  let t50 = @simp.asm_rewrite_tac(@list.List([@arith.mult_clauses()]))
  let t49 = @class.asm_cases_tac(@term_syntax.parse_term("(d : Num) == 1"))
  let t48 = @simp.asm_simp_tac(@list.List([@sets.card_eq_0(), @arith.mult_clauses(), @grouptheory.group_carrier_nonempty()]))
  let t47 = @class.asm_cases_tac(@term_syntax.parse_term("(d : Num) == 0"))
  let t46 = @tactics.x_gen_tac(@term_syntax.parse_term("(d : Num)"))
  let t45 = @simp.asm_rewrite_tac(@list.List([@int.divides(), @theorems.left_imp_exists_thm()]))
  let t43 = @term_syntax.parse_term("(a : A)")
  let t44 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(G : Group[A])"), t43]), @grouptheory.group_element_order_divides_group_order()))
  let t42 = @tactics.repeat_tac(@tactics.strip_tac)
  let t73 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@sets.has_size()])), t42), t44), t45), t46), t47), t48), t49), t50), t51), t52), @tactics.disch_tac), t72)
  group_adhoc_order_unique_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ G : Group[A], ∀ a : A, ∀ p : Num, FINITE(group_carrier(G)) && CARD(group_carrier(G)) < 3 * p && (∀ x : A, IN(x, group_carrier(G)) && group_inv(G, x) == x → x == group_id(G)) && IN(a, group_carrier(G)) && group_element_order(G, a) == p → HAS_SIZE(group_carrier(G), p)"), t73))
}

///|
let group_adhoc_order_unique_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GROUP_ADHOC_ORDER_UNIQUE_LEMMA")

///|
/// `GROUP_ADHOC_ORDER_UNIQUE_LEMMA`
pub fn group_adhoc_order_unique_lemma() -> @kernel.Thm {
  group_adhoc_order_unique_lemma_c.get()
}

///|
/// SYMMETRY_LEMMA
fn step_8() -> Unit raise {
  let t83 = @meson.asm_meson_tac(@list.List([]))
  let t82 = @class.asm_cases_tac(@term_syntax.parse_term("(eq : (A, A) -> Bool)((add : (A, A) -> A)((y : A), (z : A)), (x : A))"))
  let t81 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t80 = @class.asm_cases_tac(@term_syntax.parse_term("(eq : (A, A) -> Bool)((add : (A, A) -> A)((x : A), (y : A)), (z : A))"))
  let t79 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t78 = @class.asm_cases_tac(@term_syntax.parse_term("(eq : (A, A) -> Bool)((x : A), (z : A))"))
  let t77 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t76 = @class.asm_cases_tac(@term_syntax.parse_term("(eq : (A, A) -> Bool)((y : A), (z : A))"))
  let t75 = @simp.asm_simp_tac(@list.List([]))
  let t74 = @class.asm_cases_tac(@term_syntax.parse_term("(eq : (A, A) -> Bool)((x : A), (y : A))"))
  let t84 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t74), t75), t76), t77), t78), t79), t80), t81), t82), t83)
  symmetry_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ P : (A) -> Bool, ∀ eq : (A, A) -> Bool, ∀ add : (A, A) -> A, (∀ x : A, ∀ y : A, P(x) && P(y) && eq(x, y) → eq(y, x)) && (∀ x : A, ∀ y : A, P(x) && P(y) → P(add(x, y))) && (∀ x : A, ∀ y : A, P(x) && P(y) → add(x, y) == add(y, x)) && (∀ x : A, ∀ y : A, ∀ z : A, P(x) && P(y) && P(z) && (eq(x, y) || eq(add(x, y), z)) → add(x, add(y, z)) == add(add(x, y), z)) && (∀ x : A, ∀ y : A, ∀ z : A, P(x) && P(y) && P(z) && !eq(x, y) && !eq(y, z) && !eq(x, z) && !eq(add(x, y), z) && !eq(add(y, z), x) → add(x, add(y, z)) == add(add(x, y), z)) → (∀ x : A, ∀ y : A, ∀ z : A, P(x) && P(y) && P(z) → add(x, add(y, z)) == add(add(x, y), z))"), t84))
}

///|
let symmetry_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SYMMETRY_LEMMA")

///|
/// `SYMMETRY_LEMMA`
pub fn symmetry_lemma() -> @kernel.Thm {
  symmetry_lemma_c.get()
}

///|
/// ASSOCIATIVITY_LEMMA
fn step_9() -> Unit raise {
  let t134 = @meson.asm_meson_tac(@list.List([]))
  let t133 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : A, ∀ y : A, (P : (A) -> Bool)(x) && P(y) → (add : (A, A) -> A)(y, add(x, x)) == add(add(y, x), x)"), fn(x131 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x131
    @simp.asm_simp_tac(@list.List([th]))
  })
  let t130 = @list.List([@simp.asm_simp_tac(@list.List([])), @tactics.all_tac])
  let t128 = @term_syntax.parse_term("(add : (A, A) -> A)(add((neg : (A) -> A)((x : A)), add(x, (y : A))), add(x, y))")
  let t129 = @tactics.trans_tac(@theorems.eq_trans())(t128)
  let t127 = @list.List([@tactics.ap_term_tac, @meson.asm_meson_tac(@list.List([]))])
  let t125 = @term_syntax.parse_term("(add : (A, A) -> A)((x : A), add((neg : (A) -> A)(x), add(add(x, (y : A)), add(x, y))))")
  let t126 = @tactics.trans_tac(@theorems.eq_trans())(t125)
  let t121 = @meson.asm_meson_tac(@list.List([]))
  let t120 = @simp.asm_simp_tac(@list.List([]))
  let t119 = @list.List([@tactics.ap_term_tac, @meson.asm_meson_tac(@list.List([]))])
  let t117 = @term_syntax.parse_term("(add : (A, A) -> A)((x : A), (neg : (A) -> A)(x))")
  let t118 = @tactics.trans_tac(@theorems.eq_trans())(t117)
  let t116 = @list.List([@tactics.all_tac, @meson.asm_meson_tac(@list.List([]))])
  let t115 = @term_syntax.parse_term("(id : A)")
  let t122 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.trans_tac(@theorems.eq_trans())(t115), @tactics.conj_tac), t116), t118), @tactics.conj_tac), t119), t120), t121)
  let t123 = @meson.asm_meson_tac(@list.List([]))
  let t124 = @list.List([@meson.asm_meson_tac(@list.List([])), t123, @tactics.all_tac, t122])
  let t114 = @tactics.repeat_tac(@tactics.conj_tac)
  let t113 = @tactics.first_x_assum(fn(x110 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s111 = @tactics.subst_all_tac(x110)
    fn(x112 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s111(x112)
    }
  })
  let t109 = @tactics.repeat_tac(@tactics.strip_tac)
  let t104 = @meson.asm_meson_tac(@list.List([]))
  let t103 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t102 = @tactics.repeat_tac(@tactics.strip_tac)
  let t100 = @meson.asm_meson_tac(@list.List([]))
  let t101 = @list.List([@tactics.then_tac(@simp.asm_simp_tac(@list.List([])), t100), @tactics.all_tac])
  let t99 = @class.asm_cases_tac(@term_syntax.parse_term("(z : A) == (id : A)"))
  let t97 = @meson.asm_meson_tac(@list.List([]))
  let t98 = @list.List([@tactics.then_tac(@simp.asm_simp_tac(@list.List([])), t97), @tactics.all_tac])
  let t96 = @class.asm_cases_tac(@term_syntax.parse_term("(y : A) == (id : A)"))
  let t94 = @meson.asm_meson_tac(@list.List([]))
  let t95 = @list.List([@tactics.then_tac(@simp.asm_simp_tac(@list.List([])), t94), @tactics.all_tac])
  let t93 = @class.asm_cases_tac(@term_syntax.parse_term("(x : A) == (id : A)"))
  let t91 = @term_syntax.parse_term("(z : A)")
  let t92 = @term_syntax.parse_term("(y : A)")
  let t105 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : A)"), t92, t91])), @tactics.strip_tac), t93), t95), t96), t98), t99), t101), t102), t103), t104)
  let t106 = @meson.asm_meson_tac(@list.List([]))
  let t107 = @meson.asm_meson_tac(@list.List([]))
  let t108 = @list.List([@meson.asm_meson_tac(@list.List([])), t107, t106, @tactics.all_tac, t105])
  let t90 = @tactics.repeat_tac(@tactics.conj_tac)
  let t89 = @simp.rewrite_tac(@list.List([]))
  let t88 = @tactics.exists_tac(@term_syntax.parse_term("(x : A) => (y : A) => y == x || y == (neg : (A) -> A)(x)"))
  let t87 = @tactics.match_mp_tac(symmetry_lemma())
  let t86 = @tactics.repeat_tac(@tactics.gen_tac)
  let t85 = @simp.rewrite_tac(@list.List([@theorems.right_forall_imp_thm(), @theorems.forall_unwind_thm1()]))
  let t135 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((p : Bool) → (q : Bool) → (r : Bool) && (s : Bool) → (t : Bool)) == (r → s → p && q → t)"))])), t85), t86), @tactics.strip_tac), t87), t88), t89), t90), t108), t109), t113), t114), t124), t126), @tactics.conj_tac), t127), t129), @tactics.conj_tac), t130), t133), t134)
  associativity_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ P : (A) -> Bool, ∀ add : (A, A) -> A, ∀ neg : (A) -> A, ∀ id : A, P(id) && (∀ x : A, P(x) → P(neg(x))) && (∀ x : A, ∀ y : A, P(x) && P(y) → P(add(x, y))) && (∀ x : A, P(x) → add(id, x) == x) && (∀ x : A, P(x) → add(neg(x), x) == id) && (∀ x : A, ∀ y : A, P(x) && P(y) → add(x, y) == add(y, x)) && (∀ x : A, P(x) → neg(neg(x)) == x) && (∀ x : A, ∀ y : A, P(x) && P(y) → neg(add(x, y)) == add(neg(x), neg(y))) && (∀ x : A, ∀ y : A, P(x) && P(y) → add(x, add(x, y)) == add(add(x, x), y)) && (∀ x : A, ∀ y : A, P(x) && P(y) → add(neg(x), add(x, y)) == y) && (∀ x : A, ∀ y : A, ∀ z : A, ∀ u : A, ∀ v : A, P(x) && P(y) && P(z) && P(u) && P(v) → !(x == id) && !(y == id) && !(z == id) && !(u == id) && !(v == id) && !(y == x || y == neg(x)) && !(z == y || z == neg(y)) && !(z == x || z == neg(x)) && !(z == u || z == neg(u)) && !(x == v || x == neg(v)) → add(x, y) == u && add(y, z) == v → add(x, v) == add(u, z)) → (∀ x : A, ∀ y : A, ∀ z : A, P(x) && P(y) && P(z) → add(x, add(y, z)) == add(add(x, y), z))"), t135))
}

///|
let associativity_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ASSOCIATIVITY_LEMMA")

///|
/// `ASSOCIATIVITY_LEMMA`
pub fn associativity_lemma() -> @kernel.Thm {
  associativity_lemma_c.get()
}

///|
/// INTEGER_MOD_RING_ROOT_EXISTS
fn step_10() -> Unit raise {
  let t149 = @meson.asm_meson_tac(@list.List([@arith.mod_lt(), @arith.mod_exp_mod(), @arith.mod_lt_eq()]))
  let t148 = @simp.rewrite_tac(@list.List([@equal.gsym(@int.num_congruent()), @int.cong_v1()]))
  let t147 = @simp.rewrite_tac(@list.List([@equal.gsym(@int.int_exists_pos()), @int.int_of_num_clauses(), @int.int_of_num_rem()]))
  let t150 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_elim_thm(), @equal.gsym(@theorems.conj_assoc())])), t147), t148), t149)
  let t146 = @simp.asm_rewrite_tac(@list.List([@int.int_abs_pos(), @equal.gsym(@int.int_abs_pow()), @int.int_abs_num()]))
  let t145 = @tactics.exists_tac(@term_syntax.parse_term("abs((b : Int))"))
  let t143 = @meson.meson_tac(@list.List([]))
  let t141 = @term_syntax.parse_term("(b : Int)")
  let t144 = @list.List([@tactics.disch_then((x142 : @kernel.Thm) => @tactics.x_choose_tac(t141, x142)), t143])
  let t151 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_univ(), @int.int_rem_0(), @integer.int_cong_mod_0()])), @tactics.eq_tac), t144), t145), t146), t150])
  let t140 = @simp.asm_simp_tac(@list.List([@ringtheory.integer_mod_ring_clauses(), @arith.le_1()]))
  let t139 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t138 = @tactics.repeat_tac(@tactics.gen_tac)
  let t137 = @simp.rewrite_tac(@list.List([@int.int_exists_pos()]))
  let t136 = @equal.gsym(@int.int_of_num_pow())
  let t152 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.num_congruent(), @equal.gsym(@int.int_of_num_rem()), t136])), t137), t138), t139), t140), t151)
  integer_mod_ring_root_exists_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ a : Num, ∀ k : Num, (∃ b : Int, IN(b, ring_carrier(integer_mod_ring(n))) && ring_pow(integer_mod_ring(n), b, k) == int_of_num(a)) == ((n == 0 || a < n) && (∃ b : Num, op_eq_eq(EXP(b, k), a, mod(n))))"), t152))
}

///|
let integer_mod_ring_root_exists_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("INTEGER_MOD_RING_ROOT_EXISTS")

///|
/// `INTEGER_MOD_RING_ROOT_EXISTS`
pub fn integer_mod_ring_root_exists() -> @kernel.Thm {
  integer_mod_ring_root_exists_c.get()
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
}

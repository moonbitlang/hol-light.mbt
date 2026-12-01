// Translated from upstream 100/minkowski.ml; edit this file directly.

///|
/// LEMMA
fn step_1() -> Unit raise {
  let t51 = @simp.asm_simp_tac(@list.List([@measure.measure_translation(), @realax.real_le_refl()]))
  let t50 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(x : Cart[Real, N]) - (u : Cart[Real, N]) == -u + x"))]))
  let t47 = @drule.match_mp(@measure.measure_unique())
  let t49 = @tactics.disch_then(fn(x48 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x44 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s45 = @tactics.subst1_tac(x44)
      fn(x46 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s45(x46)
      }
    })(t47(x48))
  })
  let t43 = @simp.asm_rewrite_tac(@list.List([@sets.image_eq_empty(), @class.not_imp()]))
  let t41 = @term_syntax.parse_term("(f : (Cart[Real, N]) -> Bool)")
  let t42 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(t : (Cart[Real, N], Cart[Real, N]) -> Bool)"), t41]), @measure.has_measure_disjoint_unions_image_strong()))
  let t39 = @meson.asm_meson_tac(@list.List([]))
  let t38 = @simp.asm_simp_tac(@list.List([@sets.finite_image(), @sets.in_elim_thm()]))
  let t37 = @simp.asm_rewrite_tac(@list.List([@theorems.imp_conj(), @theorems.right_forall_imp_thm(), @sets.forall_in_image()]))
  let t36 = @tactics.match_mp_tac(@measure.measurable_unions())
  let t34 = @meson.meson_tac(@list.List([@sets.not_in_empty()]))
  let t33 = @simp.rewrite_tac(@list.List([@sets.in_unions(), @sets.in_image(), @sets.in_elim_thm()]))
  let t35 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x32 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x32
  }, @list.List([@sets.extension()])), t33), t34), @tactics.all_tac])
  let t31 = @tactics.subgoal_then(@term_syntax.parse_term("UNIONS(IMAGE((t : (Cart[Real, N], Cart[Real, N]) -> Bool), (f : (Cart[Real, N]) -> Bool))) == UNIONS(IMAGE(t, {(u : Cart[Real, N]) | IN(u, f) && !(t(u) == {})}))"), fn(x28 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s29 = @tactics.subst1_tac(x28)
    fn(x30 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s29(x30)
    }
  })
  let t27 = @simp.asm_rewrite_tac(@list.List([]))
  let t40 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@measure.measure_subset()), t27), t31), t35), t36), t37), t38), t39), @tactics.all_tac])
  let t26 = @tactics.exists_tac(@term_syntax.parse_term("measure(UNIONS(IMAGE((t : (Cart[Real, N], Cart[Real, N]) -> Bool), (f : (Cart[Real, N]) -> Bool))))"))
  let t25 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t22 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) < (a : Real) → a <= (b : Real) → real_of_num(1) < b")))
  let t24 = @tactics.first_x_assum(fn(x23 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t22(x23))
  })
  let t21 = @simp.asm_rewrite_tac(@list.List([@sets.unions_subset(), @sets.forall_in_image(), @real.real_not_le()]))
  let t18 = @drule.match_mp(@simp.once_rewrite_rule(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool) && (c : Bool) → (d : Bool)) == (a && b → c → d)"))]))(@measure.has_measure_subset()))
  let t20 = @tactics.disch_then(fn(x19 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x15 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s16 = @tactics.mp_tac(x15)
      fn(x17 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s16(x17)
      }
    })(t18(x19))
  })
  let t14 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((b : Bool) && (a : Bool) → false) → a → !b")))
  let t13 = @simp.rewrite_tac(@list.List([@integration.content_unit()]))
  let t11 = @bool.conjunct1(@measure.has_measure_interval())
  let t10 = @term_syntax.parse_term("(vec : (Num) -> Cart[Real, N])(1)")
  let t12 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(vec : (Num) -> Cart[Real, N])(0)"), t10]), t11))
  let t8 = @simp.asm_rewrite_tac(@list.List([@measure.measurable_translation_eq()]))
  let t9 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(x : Cart[Real, N]) - (u : Cart[Real, N]) == -u + x"))])), t8), @tactics.all_tac])
  let t7 = @simp.asm_rewrite_tac(@list.List([@sets.image_eq_empty(), @class.not_imp()]))
  let t5 = @term_syntax.parse_term("(f : (Cart[Real, N]) -> Bool)")
  let t6 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(u : Cart[Real, N]) => IMAGE((x : Cart[Real, N]) => x - u, (t : (Cart[Real, N], Cart[Real, N]) -> Bool)(u))"), t5]), @measure.has_measure_disjoint_unions_image_strong()))
  let t4 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("!((a : Bool) && (b : Bool) && !(c : Bool) && !(d : Bool)) == (a && b && !c → d)"))]))
  let t3 = @simp.pure_rewrite_tac(@list.List([@class.not_exists_thm()]))
  let t2 = @simp.gen_rewrite_tac(fn(x1 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x1
  }, @list.List([@class.taut(@term_syntax.parse_term("(p : Bool) == !!p"))]))
  let t52 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2), t3), t4), @tactics.disch_tac), t6), t7), @tactics.conj_tac), t9), t12), t13), t14), t20), t21), t24), t25), t26), @tactics.conj_tac), t40), t42), t43), t49), t50), t51)
  lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Bool, ∀ t : (Cart[Real, N], Cart[Real, N]) -> Bool, ∀ s : (Cart[Real, N]) -> Bool, FINITE({(u : Cart[Real, N]) | IN(u, f) && !(t(u) == {})}) && measurable(s) && real_of_num(1) < measure(s) && (∀ u : Cart[Real, N], IN(u, f) → measurable(t(u))) && SUBSET(s, UNIONS(IMAGE(t, f))) && (∀ u : Cart[Real, N], ∀ v : Cart[Real, N], IN(u, f) && IN(v, f) && !(u == v) → DISJOINT(t(u), t(v))) && (∀ u : Cart[Real, N], IN(u, f) → SUBSET(IMAGE((x : Cart[Real, N]) => x - u, t(u)), interval([(vec(0), vec(1))]))) → (∃ u : Cart[Real, N], ∃ v : Cart[Real, N], IN(u, f) && IN(v, f) && !(u == v) && !DISJOINT(IMAGE((x : Cart[Real, N]) => x - u, t(u)), IMAGE((x : Cart[Real, N]) => x - v, t(v))))"), t52))
}

///|
let lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LEMMA")

///|
/// `LEMMA`
pub fn lemma() -> @kernel.Thm {
  lemma_c.get()
}

///|
/// BLICHFELDT
fn step_2() -> Unit raise {
  let t215 = @simp.rewrite_tac(@list.List([]))
  let t214 = @tactics.match_mp_tac(@theorems.mono_imp())
  let t213 = @simp.simp_tac(@list.List([@vectors.vector_sub_component(), @vectors.vec_component()]))
  let t212 = @tactics.match_mp_tac(@theorems.mono_forall())
  let t211 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x205 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s206 = @tactics.assume_tac(x205)
    fn(x207 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s206(x207)
    }
  }, fn(x208 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s209 = @tactics.mp_tac(x208)
    fn(x210 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s209(x210)
    }
  }))
  let t204 = @simp.rewrite_tac(@list.List([@sets.subset(), @sets.forall_in_image(), @sets.in_elim_thm(), @vectors.in_interval()]))
  let t203 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t216 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(u : Cart[Real, N])")), t203), t204), @tactics.gen_tac), t211), t212), @tactics.gen_tac), t213), t214), t215), @calc_rat.real_arith_tac)
  let t201 = @simp.asm_rewrite_tac(@list.List([]))
  let t197 = @term_syntax.parse_term("(k : Num)")
  let t200 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x199 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x194 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s195 = @tactics.mp_tac(x194)
      fn(x196 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s195(x196)
      }
    })(((x198 : @kernel.Thm) => @bool.spec(t197, x198))(x199))
  }))
  let t193 = @tactics.repeat_tac(@tactics.strip_tac)
  let t192 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_inter(), @sets.not_in_empty(), @sets.in_elim_thm()]))
  let t191 = @simp.rewrite_tac(@list.List([@sets.disjoint()]))
  let t190 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t189 = @simp.rewrite_tac(@list.List([@class.not_forall_thm(), @theorems.left_imp_exists_thm(), @class.not_imp(), @realarith.real_not_lt()]))
  let t188 = @simp.asm_simp_tac(@list.List([@cart.cart_eq(), @floor.real_eq_integers()]))
  let t187 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(fn(x181 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s182 = @tactics.assume_tac(x181)
    fn(x183 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s182(x183)
    }
  }, fn(x184 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s185 = @tactics.mp_tac(x184)
    fn(x186 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s185(x186)
    }
  })))
  let t180 = @term_syntax.parse_term("(v : Cart[Real, N])")
  let t217 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(u : Cart[Real, N])"), t180])), t187), t188), t189), t190), @tactics.strip_tac), t191), t192), t193), t200), t201), @calc_rat.asm_real_arith_tac)
  let t179 = @simp.asm_simp_tac(@list.List([@cart.lambda_beta(), @floor.floor()]))
  let t178 = @tactics.exists_tac(@term_syntax.parse_term("(lambda : ((Num) -> Real) -> Cart[Real, N])((i : Num) => floor((op_dollar : (Cart[Real, N], Num) -> Real)((x : Cart[Real, N]), i)))"))
  let t177 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, N])"))
  let t218 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_unions(), @sets.exists_in_image(), @sets.in_elim_thm()])), t177), @tactics.disch_tac), t178), t179)
  let t176 = @simp.asm_simp_tac(@list.List([@vectors.vector_add_component(), @vectors.vec_component()]))
  let t175 = @tactics.disch_then(fn(x173 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x173
    @tactics.then_tac(@tactics.strip_tac, @tactics.mp_tac(th))
  })
  let t172 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) → (b : Bool)) && (a → (c : Bool))) == (a → b && c)"))]))
  let t171 = @tactics.match_mp_tac(@theorems.mono_forall())
  let t170 = @simp.rewrite_tac(@list.List([@theorems.and_forall_thm()]))
  let t169 = @tactics.try_tac(@tactics.eq_tac)
  let t168 = @simp.asm_rewrite_tac(@list.List([]))
  let t167 = @class.asm_cases_tac(@term_syntax.parse_term("IN((x : Cart[Real, N]), (s : (Cart[Real, N]) -> Bool))"))
  let t166 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, N])"))
  let t165 = @simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_elim_thm(), @vectors.in_interval(), @sets.in_inter(), @sets.extension(), @sets.in_elim_thm()]))
  let t164 = @tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("SUBSET((s' : (_) -> Bool), (i : (_) -> Bool)) && INTER((j : (_) -> Bool), s') == INTER(j, (s : (_) -> Bool)) → UNION(INTER(s, i), DIFF(i, j)) == UNION(s', DIFF(i, j))")))
  let t163 = @simp.rewrite_tac(@list.List([@integration.negligible_frontier_interval()]))
  let t162 = @tactics.exists_tac(@term_syntax.parse_term("DIFF(interval([((u : Cart[Real, N]), u + vec(1))]), interval((u, u + vec(1))))"))
  let t161 = @simp.asm_simp_tac(@list.List([@measure.measurable_inter_interval()]))
  let t160 = @tactics.exists_tac(@term_syntax.parse_term("INTER((s : (Cart[Real, N]) -> Bool), interval([((u : Cart[Real, N]), u + vec(1))]))"))
  let t159 = @tactics.match_mp_tac(@measure.measurable_almost())
  let t219 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(u : Cart[Real, N])")), @tactics.disch_tac), t159), t160), t161), t162), t163), t164), t165), @tactics.conj_tac), t166), t167), t168), t169), t170), t171), t172), @tactics.gen_tac), t175), t176), @calc_rat.real_arith_tac)
  let t158 = @simp.asm_simp_tac(@list.List([]))
  let t153 = @term_syntax.parse_term("(k : Num)")
  let t154 = @list.List([@term_syntax.parse_term("(y : Cart[Real, N])"), t153])
  let t157 = @tactics.first_x_assum(fn(x156 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x150 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s151 = @tactics.mp_tac(x150)
      fn(x152 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s151(x152)
      }
    })(((x155 : @kernel.Thm) => @bool.specl(t154, x155))(x156))
  })
  let t146 = @term_syntax.parse_term("(k : Num)")
  let t149 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x140 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s141 = @tactics.assume_tac(x140)
    fn(x142 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s141(x142)
    }
  }, fn(x148 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x143 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s144 = @tactics.mp_tac(x143)
      fn(x145 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s144(x145)
      }
    })(((x147 : @kernel.Thm) => @bool.spec(t146, x147))(x148))
  }))
  let t139 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, N])"))
  let t138 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm(), @theorems.left_imp_exists_thm()]))
  let t135 = @simp.gen_rewrite_rule(fn(x134 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x134
  }, @list.List([@equal.gsym(@sets.member_not_empty())]))
  let t137 = @tactics.first_x_assum(fn(x136 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x131 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s132 = @tactics.mp_tac(x131)
      fn(x133 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s132(x133)
      }
    })(t135(x136))
  })
  let t130 = @simp.asm_simp_tac(@list.List([@floor.integer_closed()]))
  let t129 = @tactics.match_mp_tac(@floor.real_le_reverse_integers())
  let t128 = @simp.asm_simp_tac(@list.List([]))
  let t127 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t126 = @tactics.x_gen_tac(@term_syntax.parse_term("(u : Cart[Real, N])"))
  let t125 = @simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_elim_thm()]))
  let t123 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_bounds_le()), @floor.finite_intseg()]))
  let t124 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@cart.finite_cart()), t123), @tactics.all_tac])
  let t122 = @tactics.exists_tac(@term_syntax.parse_term("{(u : Cart[Real, N]) | ∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → integer((op_dollar : (Cart[Real, N], Num) -> Real)(u, i)) && abs((op_dollar : (Cart[Real, N], Num) -> Real)(u, i)) <= real_of_num((N : Num))}"))
  let t121 = @tactics.match_mp_tac(@sets.finite_subset())
  let t119 = @meson.asm_meson_tac(@list.List([@vectors.component_le_norm(), @realax.real_le_trans(), @realarith.real_let_trans()]))
  let t118 = @simp.simp_tac(@list.List([@equal.gsym(@real.real_lt_rdiv_eq()), @real.real_lt_pow2()]))
  let t117 = @simp.rewrite_tac(@list.List([@real.real_abs_mul(), @real.real_abs_pow(), @calc_int.real_abs_num()]))
  let t116 = @tactics.x_gen_tac(@term_syntax.parse_term("(N : Num)"))
  let t115 = @simp.rewrite_tac(@list.List([@realarith.real_mul_rid()]))
  let t114 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t112 = @drule.match_mp(@real.real_arch())(@real.real_lt_01())
  let t113 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(B : Real)"), t112))
  let t109 = @term_syntax.parse_term("(B : Real)")
  let t111 = @tactics.disch_then((x110 : @kernel.Thm) => @tactics.x_choose_tac(t109, x110))
  let t107 = @simp.gen_rewrite_rule(fn(x106 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x106
  }, @list.List([@topology.bounded_pos()]))
  let t120 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_assum(fn(x108 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x103 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s104 = @tactics.mp_tac(x103)
      fn(x105 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s104(x105)
      }
    })(t107(x108))
  }), t111), t113), t114), t115), t116), t117), t118), t119), @tactics.all_tac])
  let t220 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("∃ N : Num, ∀ x : Cart[Real, N], ∀ i : Num, (IN : (Cart[Real, N], (Cart[Real, N]) -> Bool) -> Bool)(x, (s : (Cart[Real, N]) -> Bool)) && 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → abs((op_dollar : (Cart[Real, N], Num) -> Real)(x, i)) < real_of_num(N)"), @tactics.strip_assume_tac), t120), t121), t122), @tactics.conj_tac), t124), t125), t126), @tactics.strip_tac), t127), @tactics.strip_tac), t128), t129), t130), t137), t138), t139), t149), t157), t158), @calc_rat.real_arith_tac), t219, t218, t217, t216])
  let t102 = @tactics.repeat_tac(@tactics.conj_tac)
  let t100 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) - (x + ((v : Real) - (u : Real))) == u - v")), @floor.integer_closed()]))
  let t99 = @simp.asm_simp_tac(@list.List([@vectors.vector_sub_component(), @vectors.vector_add_component()]))
  let t98 = @simp.asm_rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("((x : Cart[Real, N]) == x + ((v : Cart[Real, N]) - (u : Cart[Real, N]))) == (v == u)"))]))
  let t97 = @tactics.exists_tac(@term_syntax.parse_term("(x : Cart[Real, N]) + ((v : Cart[Real, N]) - (u : Cart[Real, N]))"))
  let t96 = @simp.rewrite_tac(@list.List([@theorems.unwind_thm1()]))
  let t95 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("((x : Cart[Real, N]) - (u : Cart[Real, N]) == (y : Cart[Real, N]) - (v : Cart[Real, N])) == (x + (v - u) == y)"))]))
  let t94 = @simp.rewrite_tac(@list.List([@sets.in_image(), @sets.in_elim_thm()]))
  let t93 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, N])"))
  let t92 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t91 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(fn(x85 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s86 = @tactics.assume_tac(x85)
    fn(x87 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s86(x87)
    }
  }, fn(x88 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s89 = @tactics.mp_tac(x88)
    fn(x90 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s89(x90)
    }
  })))
  let t84 = @simp.rewrite_tac(@list.List([@sets.exists_in_image(), @sets.in_inter()]))
  let t82 = @term_syntax.parse_term("(v : Cart[Real, N])")
  let t83 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(u : Cart[Real, N])"), t82]))
  let t101 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.disjoint(), @equal.gsym(@sets.member_not_empty()), @theorems.left_imp_exists_thm()])), t83), t84), t91), t92), t93), t94), t95), t96), @tactics.strip_tac), t97), t98), t99), t100)])
  let t81 = @simp.asm_rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t78 = @term_syntax.parse_term("(s : (Cart[Real, N]) -> Bool)")
  let t79 = @term_syntax.parse_term("(u : Cart[Real, N]) => {(x : Cart[Real, N]) | (IN : (Cart[Real, N], (Cart[Real, N]) -> Bool) -> Bool)(x, (s : (Cart[Real, N]) -> Bool)) && (∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (op_dollar : (Cart[Real, N], Num) -> Real)(u, i) <= (op_dollar : (Cart[Real, N], Num) -> Real)(x, i) && (op_dollar : (Cart[Real, N], Num) -> Real)(x, i) < (op_dollar : (Cart[Real, N], Num) -> Real)(u, i) + real_of_num(1))}")
  let t80 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("{(u : Cart[Real, N]) | ∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → integer((op_dollar : (Cart[Real, N], Num) -> Real)(u, i))}"), t79, t78]), lemma()))
  let t77 = @tactics.repeat_tac(@tactics.strip_tac)
  let t75 = @list.List([@calc_rat.asm_real_arith_tac, @tactics.asm_tac(@sets.set_tac)(@list.List([]))])
  let t74 = @simp.asm_simp_tac(@list.List([@topology.compact_imp_bounded()]))
  let t70 = @term_syntax.parse_term("(c : (Cart[Real, N]) -> Bool)")
  let t73 = @tactics.first_x_assum(fn(x72 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x67 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s68 = @tactics.mp_tac(x67)
      fn(x69 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s68(x69)
      }
    })(((x71 : @kernel.Thm) => @bool.spec(t70, x71))(x72))
  })
  let t66 = @tactics.x_gen_tac(@term_syntax.parse_term("(c : (Cart[Real, N]) -> Bool)"))
  let t65 = @simp.asm_rewrite_tac(@list.List([@realarith.real_sub_lt(), @theorems.left_imp_exists_thm()]))
  let t62 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.imp_conj()]))(@measure.measurable_inner_compact()))
  let t59 = @term_syntax.parse_term("measure((s : (Cart[Real, N]) -> Bool)) - real_of_num(1)")
  let t64 = @tactics.first_assum(fn(x63 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x61 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x56 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s57 = @tactics.mp_tac(x56)
        fn(x58 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s57(x58)
        }
      })(((x60 : @kernel.Thm) => @bool.spec(t59, x60))(x61))
    })(t62(x63))
  })
  let t76 = @list.List([@tactics.all_tac, @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t64), t65), t66), @tactics.strip_tac), t73), t74), @tactics.ants_tac), t75)])
  let t221 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("∀ s : (Cart[Real, N]) -> Bool, (bounded : ((Cart[Real, N]) -> Bool) -> Bool)(s) && (measurable : ((Cart[Real, N]) -> Bool) -> Bool)(s) && real_of_num(1) < (measure : ((Cart[Real, N]) -> Bool) -> Real)(s) → (∃ x : Cart[Real, N], ∃ y : Cart[Real, N], (IN : (Cart[Real, N], (Cart[Real, N]) -> Bool) -> Bool)(x, s) && (IN : (Cart[Real, N], (Cart[Real, N]) -> Bool) -> Bool)(y, s) && !(x == y) && (∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → integer((op_dollar : (Cart[Real, N], Num) -> Real)(x, i) - (op_dollar : (Cart[Real, N], Num) -> Real)(y, i))))"), fn(x53 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s54 = @tactics.assume_tac(x53)
    fn(x55 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s54(x55)
    }
  }), t76), t77), t80), t81), @tactics.ants_tac), t101), t102), t220)
  blichfeldt_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, N]) -> Bool, (measurable : ((Cart[Real, N]) -> Bool) -> Bool)(s) && real_of_num(1) < (measure : ((Cart[Real, N]) -> Bool) -> Real)(s) → (∃ x : Cart[Real, N], ∃ y : Cart[Real, N], (IN : (Cart[Real, N], (Cart[Real, N]) -> Bool) -> Bool)(x, s) && (IN : (Cart[Real, N], (Cart[Real, N]) -> Bool) -> Bool)(y, s) && !(x == y) && (∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → integer((op_dollar : (Cart[Real, N], Num) -> Real)(x, i) - (op_dollar : (Cart[Real, N], Num) -> Real)(y, i))))"), t221))
}

///|
let blichfeldt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("BLICHFELDT")

///|
/// `BLICHFELDT`
pub fn blichfeldt() -> @kernel.Thm {
  blichfeldt_c.get()
}

///|
/// MINKOWSKI
fn step_3() -> Unit raise {
  let t284 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t283 = @simp.asm_simp_tac(@list.List([]))
  let t280 = @simp.gen_rewrite_rule(fn(x279 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x279
  }, @list.List([@convex.convex()]))
  let t282 = @tactics.first_assum(fn(x281 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t280(x281))
  })
  let t278 = @simp.rewrite_tac(@list.List([@vectors.vector_sub_v1(), @vectors.vector_add_ldistrib()]))
  let t277 = @simp.asm_simp_tac(@list.List([@vectors.vector_mul_component(), @vectors.vector_sub_component()]))
  let t276 = @simp.asm_simp_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(op_pct(inv(real_of_num(2)), (u : Cart[Real, N]) - (v : Cart[Real, N])) == vec(0)) == (u == v)"))]))
  let t275 = @tactics.exists_tac(@term_syntax.parse_term("op_pct(inv(real_of_num(2)), (u : Cart[Real, N]) - (v : Cart[Real, N]))"))
  let t273 = @term_syntax.parse_term("(v : Cart[Real, N])")
  let t274 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(u : Cart[Real, N])"), t273]))
  let t272 = @simp.simp_tac(@list.List([@vectors.vector_mul_component(), @equal.gsym(@real.real_sub_ldistrib())]))
  let t271 = @simp.rewrite_tac(@list.List([@theorems.left_imp_exists_thm(), @theorems.right_and_exists_thm()]))
  let t270 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(op_pct(inv(real_of_num(2)), (x : Cart[Real, N])) == op_pct(inv(real_of_num(2)), (y : Cart[Real, N]))) == (x == y)"))]))
  let t269 = @simp.rewrite_tac(@list.List([@theorems.right_exists_and_thm(), @sets.exists_in_image()]))
  let t268 = @simp.asm_simp_tac(@list.List([@real.real_lt_rdiv_eq(), @real.real_lt_pow2(), @realax.real_mul_lid()]))
  let t267 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div()), @real.real_pow_inv()]))
  let t266 = @simp.once_rewrite_tac(@list.List([@realax.real_mul_sym()]))
  let t265 = @simp.rewrite_tac(@list.List([@realax.real_div(), @realax.real_mul_lid(), @real.real_abs_inv(), @calc_int.real_abs_num()]))
  let t264 = @simp.asm_simp_tac(@list.List([@measure.measurable_scaling(), @measure.measure_scaling(), @measure.measurable_convex(), @topology.bounded_scaling()]))
  let t263 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("IMAGE((x : Cart[Real, N]) => op_pct(real_of_num(1) / real_of_num(2), x), (s : (Cart[Real, N]) -> Bool))"), blichfeldt()))
  let t262 = @tactics.repeat_tac(@tactics.strip_tac)
  let t260 = @simp.asm_simp_tac(@list.List([@convex.convex_inter(), @convex.convex_ball()]))
  let t259 = @simp.simp_tac(@list.List([@topology.bounded_inter(), @topology.bounded_ball()]))
  let t258 = @tactics.match_mp_tac(@measure.measurable_convex())
  let t257 = @simp.asm_simp_tac(@list.List([@measure.measurable_compact(), @sets.subset_inter()]))
  let t256 = @tactics.match_mp_tac(@measure.measure_subset())
  let t255 = @simp.asm_rewrite_tac(@list.List([]))
  let t253 = @term_syntax.parse_term("measure((c : (Cart[Real, N]) -> Bool))")
  let t254 = @tactics.trans_tac(@realarith.real_lte_trans())(t253)
  let t252 = @simp.simp_tac(@list.List([@topology.in_ball_0(), @vectors.norm_neg()]))
  let t251 = @simp.asm_simp_tac(@list.List([@convex.convex_inter(), @convex.convex_ball(), @sets.in_inter()]))
  let t250 = @simp.simp_tac(@list.List([@topology.bounded_inter(), @topology.bounded_ball()]))
  let t249 = @list.List([@tactics.all_tac, @tactics.asm_tac(@sets.set_tac)(@list.List([]))])
  let t245 = @term_syntax.parse_term("INTER((s : (Cart[Real, N]) -> Bool), ball((vec(0), (r : Real))))")
  let t248 = @tactics.first_x_assum(fn(x247 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x242 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s243 = @tactics.mp_tac(x242)
      fn(x244 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s243(x244)
      }
    })(((x246 : @kernel.Thm) => @bool.spec(t245, x246))(x247))
  })
  let t239 = @drule.match_mp(@topology.bounded_subset_ball())
  let t235 = @term_syntax.parse_term("(vec : (Num) -> Cart[Real, N])(0)")
  let t237 = @tactics.x_choose_then(@term_syntax.parse_term("(r : Real)"))(@tactics.strip_assume_tac)
  let t241 = @tactics.disch_then(fn(x240 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x238 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      t237(((x236 : @kernel.Thm) => @bool.spec(t235, x236))(x238))
    })(t239(x240))
  })
  let t232 = @drule.match_mp(@topology.compact_imp_bounded())
  let t234 = @tactics.first_assum(fn(x233 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x229 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s230 = @tactics.mp_tac(x229)
      fn(x231 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s230(x231)
      }
    })(t232(x233))
  })
  let t228 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(c : (Cart[Real, N]) -> Bool)"))(@tactics.strip_assume_tac))
  let t227 = @simp.asm_simp_tac(@list.List([@measure.lebesgue_measurable_convex()]))
  let t225 = @term_syntax.parse_term("pow(real_of_num(2), (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)))")
  let t226 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(s : (Cart[Real, N]) -> Bool)"), t225]), @measure.choose_large_compact_subset_alt()))
  let t261 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t226), t227), t228), t234), t241), t248), @tactics.ants_tac), t249), t250), t251), t252), t254), t255), t256), t257), t258), t259), t260)])
  let t285 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("∀ s : (Cart[Real, N]) -> Bool, (convex : ((Cart[Real, N]) -> Bool) -> Bool)(s) && (bounded : ((Cart[Real, N]) -> Bool) -> Bool)(s) && (∀ x : Cart[Real, N], (IN : (Cart[Real, N], (Cart[Real, N]) -> Bool) -> Bool)(x, s) → (IN : (Cart[Real, N], (Cart[Real, N]) -> Bool) -> Bool)(-x, s)) && pow(real_of_num(2), (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))) < (measure : ((Cart[Real, N]) -> Bool) -> Real)(s) → (∃ u : Cart[Real, N], !(u == (vec : (Num) -> Cart[Real, N])(0)) && (∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → integer((op_dollar : (Cart[Real, N], Num) -> Real)(u, i))) && (IN : (Cart[Real, N], (Cart[Real, N]) -> Bool) -> Bool)(u, s))"), fn(x222 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s223 = @tactics.assume_tac(x222)
    fn(x224 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s223(x224)
    }
  }), t261), t262), t263), t264), t265), t266), t267), t268), t269), t270), t271), t272), t274), @tactics.strip_tac), t275), t276), t277), t278), t282), t283), t284)
  minkowski_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, N]) -> Bool, (convex : ((Cart[Real, N]) -> Bool) -> Bool)(s) && (∀ x : Cart[Real, N], (IN : (Cart[Real, N], (Cart[Real, N]) -> Bool) -> Bool)(x, s) → (IN : (Cart[Real, N], (Cart[Real, N]) -> Bool) -> Bool)(-x, s)) && pow(real_of_num(2), (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))) < (measure : ((Cart[Real, N]) -> Bool) -> Real)(s) → (∃ u : Cart[Real, N], !(u == (vec : (Num) -> Cart[Real, N])(0)) && (∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → integer((op_dollar : (Cart[Real, N], Num) -> Real)(u, i))) && (IN : (Cart[Real, N], (Cart[Real, N]) -> Bool) -> Bool)(u, s))"), t285))
}

///|
let minkowski_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MINKOWSKI")

///|
/// `MINKOWSKI`
pub fn minkowski() -> @kernel.Thm {
  minkowski_c.get()
}

///|
/// MINKOWSKI_COMPACT
fn step_4() -> Unit raise {
  let t389 = @tactics.undisch_tac(@term_syntax.parse_term("real_of_num(0) < (d : Real)"))
  let t388 = @simp.asm_simp_tac(@list.List([@real.real_div_rmul(), @real.real_lt_imp_nz()]))
  let t387 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (x : Real) → abs(x) == x"))]))
  let t386 = @simp.asm_rewrite_tac(@list.List([@real.real_abs_div(), @calc_int.real_abs_num()]))
  let t385 = @simp.asm_simp_tac(@list.List([@real.real_le_lmul(), @real.real_abs_pos()]))
  let t384 = @tactics.exists_tac(@term_syntax.parse_term("abs((d : Real) / real_of_num(2) / (B : Real)) * B"))
  let t383 = @tactics.match_mp_tac(@realarith.real_let_trans())
  let t382 = @simp.rewrite_tac(@list.List([@real.real_not_le()]))
  let t381 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("!(p : Bool) → p → (q : Bool)")))
  let t380 = @simp.rewrite_tac(@list.List([@vectors.norm_neg(), @vectors.norm_mul()]))
  let t379 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(u : Cart[Real, N]) - op_pct(real_of_num(1) + (e : Real), u) == -op_pct(e, u)"))]))
  let t378 = @simp.asm_rewrite_tac(@list.List([@vectors.vector_mul_eq_0()]))
  let t373 = @term_syntax.parse_term("op_pct(real_of_num(1) + (d : Real) / real_of_num(2) / (B : Real), (u : Cart[Real, N]))")
  let t374 = @list.List([@term_syntax.parse_term("(u : Cart[Real, N])"), t373])
  let t377 = @tactics.first_x_assum(fn(x376 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x370 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s371 = @tactics.mp_tac(x370)
      fn(x372 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s371(x372)
      }
    })(((x375 : @kernel.Thm) => @bool.specl(t374, x375))(x376))
  })
  let t369 = @simp.asm_rewrite_tac(@list.List([]))
  let t368 = @tactics.x_gen_tac(@term_syntax.parse_term("(u : Cart[Real, N])"))
  let t367 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t366 = @simp.rewrite_tac(@list.List([@sets.exists_in_image(), @vectors.vector_mul_eq_0(), @class.de_morgan_thm()]))
  let t365 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool) && (c : Bool)) == (c && b && a)"))]))
  let t363 = @simp.asm_simp_tac(@list.List([@real.real_lt_div(), @real.real_of_num_lt(), @calc_num.arith()]))
  let t362 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (x : Real) → real_of_num(1) < abs(real_of_num(1) + x)")))
  let t361 = @simp.rewrite_tac(@list.List([@cart.dimindex_nonzero()]))
  let t360 = @tactics.match_mp_tac(@real.real_pow_lt_1())
  let t359 = @simp.rewrite_tac(@list.List([@realarith.real_sub_lt()]))
  let t357 = @meson.asm_meson_tac(@list.List([@realarith.real_not_lt(), @real.real_lt_pow2()]))
  let t354 = @drule.match_mp(@measure.measure_unique())
  let t356 = @tactics.disch_then(fn(x355 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x351 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s352 = @tactics.subst_all_tac(x351)
      fn(x353 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s352(x353)
      }
    })(t354(x355))
  })
  let t350 = @simp.rewrite_tac(@list.List([@equal.gsym(@measure.has_measure_0())]))
  let t358 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@measure.measurable_compact(), @measure.measurable_measure_pos_lt()])), t350), t356), t357), @tactics.all_tac])
  let t349 = @tactics.match_mp_tac(@real.real_lt_mul())
  let t348 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((m : Real) < (a : Real) * m) == (real_of_num(0) < m * (a - real_of_num(1)))"))]))
  let t345 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("(d : Real) <= (m : Real) → m < (n : Real) → d < n")))
  let t347 = @tactics.first_assum(fn(x346 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t345(x346))
  })
  let t343 = @meson.asm_meson_tac(@list.List([@vectors.vector_add_rinv()]))
  let t342 = @simp.rewrite_tac(@list.List([@vectors.vector_mul_eq_0(), @vectors.vector_arith(@term_syntax.parse_term("(-op_pct((a : Real), (x : Cart[Real, N])) == op_pct(a, (y : Cart[Real, N]))) == (op_pct(a, x + y) == vec(0))"))]))
  let t344 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.forall_in_image(), @sets.in_image()])), t342), t343), @tactics.all_tac])
  let t341 = @simp.asm_simp_tac(@list.List([@measure.measurable_compact(), @measure.measure_scaling()]))
  let t364 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@convex.convex_scaling(), @topology.bounded_scaling(), @topology.compact_imp_bounded()])), t341), @tactics.conj_tac), t344), t347), t348), t349), @tactics.conj_tac), t358), t359), t360), t361), t362), t363), @tactics.all_tac])
  let t340 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("IMAGE((x : Cart[Real, N]) => op_pct(real_of_num(1) + (d : Real) / real_of_num(2) / (B : Real), x), (s : (Cart[Real, N]) -> Bool))"), minkowski()))
  let t339 = @tactics.x_gen_tac(@term_syntax.parse_term("(B : Real)"))
  let t338 = @simp.rewrite_tac(@list.List([@topology.bounded_pos(), @theorems.left_imp_exists_thm()]))
  let t335 = @drule.match_mp(@topology.compact_imp_bounded())
  let t337 = @tactics.first_assum(fn(x336 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x332 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s333 = @tactics.mp_tac(x332)
      fn(x334 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s333(x334)
      }
    })(t335(x336))
  })
  let t331 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(d : Real)"))(@tactics.strip_assume_tac))
  let t330 = @simp.simp_tac(@list.List([@vectors.dist()]))
  let t328 = @meson.asm_meson_tac(@list.List([@floor.real_eq_integers(), @real.real_not_le()]))
  let t327 = @simp.asm_simp_tac(@list.List([@vectors.component_le_norm(), @vectors.vector_sub_component()]))
  let t326 = @tactics.exists_tac(@term_syntax.parse_term("abs(op_dollar((y : Cart[Real, N]) - (x : Cart[Real, N]), (k : Num)))"))
  let t325 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t324 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(k : Num)"))(@tactics.strip_assume_tac))
  let t323 = @simp.rewrite_tac(@list.List([@cart.cart_eq(), @realarith.real_not_lt(), @class.not_forall_thm(), @class.not_imp()]))
  let t322 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@class.contrapos_thm())]))
  let t321 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(@tactics.strip_assume_tac, fn(x318 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s319 = @tactics.mp_tac(x318)
    fn(x320 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s319(x320)
    }
  })))
  let t317 = @tactics.repeat_tac(@tactics.gen_tac)
  let t316 = @simp.rewrite_tac(@list.List([@real.real_lt_01(), @sets.in_delete(), @sets.in_elim_thm()]))
  let t315 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1)"))
  let t329 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.discrete_imp_closed()), t315), t316), t317), t321), t322), t323), t324), t325), t326), t327), t328), @tactics.all_tac])
  let t313 = @simp.asm_rewrite_tac(@list.List([]))
  let t314 = @list.List([@meson.meson_tac(@list.List([])), t313])
  let t312 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(!(e : Bool) → (c : Bool)) && (a : Bool) && (b : Bool) && ((d : Bool) → e) → (a && b && c → d) → e")))
  let t311 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_delete(), @sets.in_elim_thm(), @sets.in_inter(), @sets.not_in_empty()]))
  let t309 = @term_syntax.parse_term("(DELETE : ((Cart[Real, N]) -> Bool, Cart[Real, N], Cart[Real, N]) -> Bool)({(u : Cart[Real, N]) | ∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → integer((op_dollar : (Cart[Real, N], Num) -> Real)(u, i))}, (vec : (Num) -> Cart[Real, N])(0))")
  let t310 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(s : (Cart[Real, N]) -> Bool)"), t309]), @topology.separate_compact_closed()))
  let t308 = @tactics.repeat_tac(@tactics.strip_tac)
  let t306 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t305 = @simp.asm_simp_tac(@list.List([]))
  let t302 = @simp.gen_rewrite_rule(fn(x301 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x301
  }, @list.List([@convex.convex()]))
  let t304 = @tactics.first_x_assum(fn(x303 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t302(x303))
  })
  let t300 = @tactics.subst1_tac(@vectors.vector_arith(@term_syntax.parse_term("vec(0) == op_pct(inv(real_of_num(2)), (a : Cart[Real, N])) + op_pct(inv(real_of_num(2)), -a)")))
  let t297 = @term_syntax.parse_term("(a : Cart[Real, N])")
  let t299 = @tactics.disch_then((x298 : @kernel.Thm) => @tactics.x_choose_tac(t297, x298))
  let t295 = @simp.gen_rewrite_rule(fn(x294 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x294
  }, @list.List([@equal.gsym(@sets.member_not_empty())]))
  let t307 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x296 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x291 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s292 = @tactics.mp_tac(x291)
      fn(x293 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s292(x293)
      }
    })(t295(x296))
  }), t299), t300), t304), t305), t306), @tactics.all_tac])
  let t290 = @tactics.subgoal_then(@term_syntax.parse_term("IN(vec(0), (s : (Cart[Real, N]) -> Bool))"), fn(x287 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s288 = @tactics.assume_tac(x287)
    fn(x289 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s288(x289)
    }
  })
  let t286 = @list.List([@simp.asm_rewrite_tac(@list.List([@equal.gsym(@realarith.real_not_lt()), @measure.measure_empty(), @real.real_lt_pow2()])), @tactics.all_tac])
  let t390 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @class.asm_cases_tac(@term_syntax.parse_term("(s : (Cart[Real, N]) -> Bool) == {}"))), t286), @tactics.strip_tac), t290), t307), t308), t310), t311), t312), @tactics.conj_tac), t314), @tactics.conj_tac), t329), t330), t331), t337), t338), t339), @tactics.strip_tac), t340), @tactics.ants_tac), t364), t365), t366), t367), t368), @tactics.strip_tac), t369), t377), t378), t379), t380), t381), t382), t383), t384), t385), t386), t387), t388), t389), @calc_rat.real_arith_tac)
  minkowski_compact_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, N]) -> Bool, (convex : ((Cart[Real, N]) -> Bool) -> Bool)(s) && (compact : ((Cart[Real, N]) -> Bool) -> Bool)(s) && (∀ x : Cart[Real, N], (IN : (Cart[Real, N], (Cart[Real, N]) -> Bool) -> Bool)(x, s) → (IN : (Cart[Real, N], (Cart[Real, N]) -> Bool) -> Bool)(-x, s)) && pow(real_of_num(2), (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))) <= (measure : ((Cart[Real, N]) -> Bool) -> Real)(s) → (∃ u : Cart[Real, N], !(u == (vec : (Num) -> Cart[Real, N])(0)) && (∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → integer((op_dollar : (Cart[Real, N], Num) -> Real)(u, i))) && (IN : (Cart[Real, N], (Cart[Real, N]) -> Bool) -> Bool)(u, s))"), t390))
}

///|
let minkowski_compact_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MINKOWSKI_COMPACT")

///|
/// `MINKOWSKI_COMPACT`
pub fn minkowski_compact() -> @kernel.Thm {
  minkowski_compact_c.get()
}

///|
fn load_steps() -> Unit raise {
  step_1()
  step_2()
  step_3()
  step_4()
}

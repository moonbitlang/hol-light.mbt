// Translated from upstream 100/minkowski.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("100/minkowski")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// LEMMA
fn step_1() -> Unit raise {
  let t51 = @simp.asm_simp_tac(@list.List([@measure.thm("MEASURE_TRANSLATION"), @realax.thm("REAL_LE_REFL")]))
  let t50 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(x : Cart[Real, N]) - (u : Cart[Real, N]) == -u + x"))]))
  let t47 = @drule.match_mp(@measure.thm("MEASURE_UNIQUE"))
  let t49 = @tactics.disch_then(fn(x48 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x44 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s45 = @tactics.subst1_tac(x44)
      fn(x46 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s45(x46)
      }
    })(t47(x48))
  })
  let t43 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IMAGE_EQ_EMPTY"), @class.thm("NOT_IMP")]))
  let t41 = @term_syntax.parse_term("(f : (Cart[Real, N]) -> Bool)")
  let t42 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(t : (Cart[Real, N], Cart[Real, N]) -> Bool)"), t41]), @measure.thm("HAS_MEASURE_DISJOINT_UNIONS_IMAGE_STRONG")))
  let t39 = @meson.asm_meson_tac(@list.List([]))
  let t38 = @simp.asm_simp_tac(@list.List([@sets.thm("FINITE_IMAGE"), @sets.thm("IN_ELIM_THM")]))
  let t37 = @simp.asm_rewrite_tac(@list.List([@theorems.thm("IMP_CONJ"), @theorems.thm("RIGHT_FORALL_IMP_THM"), @sets.thm("FORALL_IN_IMAGE")]))
  let t36 = @tactics.match_mp_tac(@measure.thm("MEASURABLE_UNIONS"))
  let t34 = @meson.meson_tac(@list.List([@sets.thm("NOT_IN_EMPTY")]))
  let t33 = @simp.rewrite_tac(@list.List([@sets.thm("IN_UNIONS"), @sets.thm("IN_IMAGE"), @sets.thm("IN_ELIM_THM")]))
  let t35 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x32 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x32
  }, @list.List([@sets.thm("EXTENSION")])), t33), t34), @tactics.all_tac])
  let t31 = @tactics.subgoal_then(@term_syntax.parse_term("UNIONS(IMAGE((t : (Cart[Real, N], Cart[Real, N]) -> Bool), (f : (Cart[Real, N]) -> Bool))) == UNIONS(IMAGE(t, {(u : Cart[Real, N]) | IN(u, f) && !(t(u) == {})}))"), fn(x28 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s29 = @tactics.subst1_tac(x28)
    fn(x30 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s29(x30)
    }
  })
  let t27 = @simp.asm_rewrite_tac(@list.List([]))
  let t40 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@measure.thm("MEASURE_SUBSET")), t27), t31), t35), t36), t37), t38), t39), @tactics.all_tac])
  let t26 = @tactics.exists_tac(@term_syntax.parse_term("measure(UNIONS(IMAGE((t : (Cart[Real, N], Cart[Real, N]) -> Bool), (f : (Cart[Real, N]) -> Bool))))"))
  let t25 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t22 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) < (a : Real) → a <= (b : Real) → real_of_num(1) < b")))
  let t24 = @tactics.first_x_assum(fn(x23 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t22(x23))
  })
  let t21 = @simp.asm_rewrite_tac(@list.List([@sets.thm("UNIONS_SUBSET"), @sets.thm("FORALL_IN_IMAGE"), @real.thm("REAL_NOT_LE")]))
  let t18 = @drule.match_mp(@simp.once_rewrite_rule(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool) && (c : Bool) → (d : Bool)) == (a && b → c → d)"))]))(@measure.thm("HAS_MEASURE_SUBSET")))
  let t20 = @tactics.disch_then(fn(x19 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x15 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s16 = @tactics.mp_tac(x15)
      fn(x17 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s16(x17)
      }
    })(t18(x19))
  })
  let t14 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((b : Bool) && (a : Bool) → false) → a → !b")))
  let t13 = @simp.rewrite_tac(@list.List([@integration.thm("CONTENT_UNIT")]))
  let t11 = @bool.conjunct1(@measure.thm("HAS_MEASURE_INTERVAL"))
  let t10 = @term_syntax.parse_term("(vec : (Num) -> Cart[Real, N])(1)")
  let t12 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(vec : (Num) -> Cart[Real, N])(0)"), t10]), t11))
  let t8 = @simp.asm_rewrite_tac(@list.List([@measure.thm("MEASURABLE_TRANSLATION_EQ")]))
  let t9 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(x : Cart[Real, N]) - (u : Cart[Real, N]) == -u + x"))])), t8), @tactics.all_tac])
  let t7 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IMAGE_EQ_EMPTY"), @class.thm("NOT_IMP")]))
  let t5 = @term_syntax.parse_term("(f : (Cart[Real, N]) -> Bool)")
  let t6 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(u : Cart[Real, N]) => IMAGE((x : Cart[Real, N]) => x - u, (t : (Cart[Real, N], Cart[Real, N]) -> Bool)(u))"), t5]), @measure.thm("HAS_MEASURE_DISJOINT_UNIONS_IMAGE_STRONG")))
  let t4 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("!((a : Bool) && (b : Bool) && !(c : Bool) && !(d : Bool)) == (a && b && !c → d)"))]))
  let t3 = @simp.pure_rewrite_tac(@list.List([@class.thm("NOT_EXISTS_THM")]))
  let t2 = @simp.gen_rewrite_tac(fn(x1 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1
  }, @list.List([@class.taut(@term_syntax.parse_term("(p : Bool) == !!p"))]))
  let t52 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2), t3), t4), @tactics.disch_tac), t6), t7), @tactics.conj_tac), t9), t12), t13), t14), t20), t21), t24), t25), t26), @tactics.conj_tac), t40), t42), t43), t49), t50), t51)
  thm_store.set("LEMMA", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Bool, ∀ t : (Cart[Real, N], Cart[Real, N]) -> Bool, ∀ s : (Cart[Real, N]) -> Bool, FINITE({(u : Cart[Real, N]) | IN(u, f) && !(t(u) == {})}) && measurable(s) && real_of_num(1) < measure(s) && (∀ u : Cart[Real, N], IN(u, f) → measurable(t(u))) && SUBSET(s, UNIONS(IMAGE(t, f))) && (∀ u : Cart[Real, N], ∀ v : Cart[Real, N], IN(u, f) && IN(v, f) && !(u == v) → DISJOINT(t(u), t(v))) && (∀ u : Cart[Real, N], IN(u, f) → SUBSET(IMAGE((x : Cart[Real, N]) => x - u, t(u)), interval([(vec(0), vec(1))]))) → (∃ u : Cart[Real, N], ∃ v : Cart[Real, N], IN(u, f) && IN(v, f) && !(u == v) && !DISJOINT(IMAGE((x : Cart[Real, N]) => x - u, t(u)), IMAGE((x : Cart[Real, N]) => x - v, t(v))))"), t52))
}

///|
/// BLICHFELDT
fn step_2() -> Unit raise {
  let t215 = @simp.rewrite_tac(@list.List([]))
  let t214 = @tactics.match_mp_tac(@theorems.thm("MONO_IMP"))
  let t213 = @simp.simp_tac(@list.List([@vectors.thm("VECTOR_SUB_COMPONENT"), @vectors.thm("VEC_COMPONENT")]))
  let t212 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t211 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x205 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s206 = @tactics.assume_tac(x205)
    fn(x207 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s206(x207)
    }
  }, fn(x208 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s209 = @tactics.mp_tac(x208)
    fn(x210 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s209(x210)
    }
  }))
  let t204 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE"), @sets.thm("IN_ELIM_THM"), @vectors.thm("IN_INTERVAL")]))
  let t203 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    @tactics.all_tac
  })
  let t216 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(u : Cart[Real, N])")), t203), t204), @tactics.gen_tac), t211), t212), @tactics.gen_tac), t213), t214), t215), @calc_rat.real_arith_tac)
  let t201 = @simp.asm_rewrite_tac(@list.List([]))
  let t197 = @term_syntax.parse_term("(k : Num)")
  let t200 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x199 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x194 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s195 = @tactics.mp_tac(x194)
      fn(x196 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s195(x196)
      }
    })(((x198 : @kernel.Thm) => @bool.spec(t197, x198))(x199))
  }))
  let t193 = @tactics.repeat_tac(@tactics.strip_tac)
  let t192 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_INTER"), @sets.thm("NOT_IN_EMPTY"), @sets.thm("IN_ELIM_THM")]))
  let t191 = @simp.rewrite_tac(@list.List([@sets.thm("DISJOINT")]))
  let t190 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t189 = @simp.rewrite_tac(@list.List([@class.thm("NOT_FORALL_THM"), @theorems.thm("LEFT_IMP_EXISTS_THM"), @class.thm("NOT_IMP"), @realarith.thm("REAL_NOT_LT")]))
  let t188 = @simp.asm_simp_tac(@list.List([@cart.thm("CART_EQ"), @floor.thm("REAL_EQ_INTEGERS")]))
  let t187 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(fn(x181 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s182 = @tactics.assume_tac(x181)
    fn(x183 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s182(x183)
    }
  }, fn(x184 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s185 = @tactics.mp_tac(x184)
    fn(x186 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s185(x186)
    }
  })))
  let t180 = @term_syntax.parse_term("(v : Cart[Real, N])")
  let t217 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(u : Cart[Real, N])"), t180])), t187), t188), t189), t190), @tactics.strip_tac), t191), t192), t193), t200), t201), @calc_rat.asm_real_arith_tac)
  let t179 = @simp.asm_simp_tac(@list.List([@cart.thm("LAMBDA_BETA"), @floor.thm("FLOOR")]))
  let t178 = @tactics.exists_tac(@term_syntax.parse_term("(lambda : ((Num) -> Real) -> Cart[Real, N])((i : Num) => floor((op_dollar : (Cart[Real, N], Num) -> Real)((x : Cart[Real, N]), i)))"))
  let t177 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, N])"))
  let t218 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_UNIONS"), @sets.thm("EXISTS_IN_IMAGE"), @sets.thm("IN_ELIM_THM")])), t177), @tactics.disch_tac), t178), t179)
  let t176 = @simp.asm_simp_tac(@list.List([@vectors.thm("VECTOR_ADD_COMPONENT"), @vectors.thm("VEC_COMPONENT")]))
  let t175 = @tactics.disch_then(fn(x173 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let th = x173
    @tactics.then_tac(@tactics.strip_tac, @tactics.mp_tac(th))
  })
  let t172 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) → (b : Bool)) && (a → (c : Bool))) == (a → b && c)"))]))
  let t171 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t170 = @simp.rewrite_tac(@list.List([@theorems.thm("AND_FORALL_THM")]))
  let t169 = @tactics.try_tac(@tactics.eq_tac)
  let t168 = @simp.asm_rewrite_tac(@list.List([]))
  let t167 = @class.asm_cases_tac(@term_syntax.parse_term("IN((x : Cart[Real, N]), (s : (Cart[Real, N]) -> Bool))"))
  let t166 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, N])"))
  let t165 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM"), @vectors.thm("IN_INTERVAL"), @sets.thm("IN_INTER"), @sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM")]))
  let t164 = @tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("SUBSET((s' : (_) -> Bool), (i : (_) -> Bool)) && INTER((j : (_) -> Bool), s') == INTER(j, (s : (_) -> Bool)) → UNION(INTER(s, i), DIFF(i, j)) == UNION(s', DIFF(i, j))")))
  let t163 = @simp.rewrite_tac(@list.List([@integration.thm("NEGLIGIBLE_FRONTIER_INTERVAL")]))
  let t162 = @tactics.exists_tac(@term_syntax.parse_term("DIFF(interval([((u : Cart[Real, N]), u + vec(1))]), interval((u, u + vec(1))))"))
  let t161 = @simp.asm_simp_tac(@list.List([@measure.thm("MEASURABLE_INTER_INTERVAL")]))
  let t160 = @tactics.exists_tac(@term_syntax.parse_term("INTER((s : (Cart[Real, N]) -> Bool), interval([((u : Cart[Real, N]), u + vec(1))]))"))
  let t159 = @tactics.match_mp_tac(@measure.thm("MEASURABLE_ALMOST"))
  let t219 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(u : Cart[Real, N])")), @tactics.disch_tac), t159), t160), t161), t162), t163), t164), t165), @tactics.conj_tac), t166), t167), t168), t169), t170), t171), t172), @tactics.gen_tac), t175), t176), @calc_rat.real_arith_tac)
  let t158 = @simp.asm_simp_tac(@list.List([]))
  let t153 = @term_syntax.parse_term("(k : Num)")
  let t154 = @list.List([@term_syntax.parse_term("(y : Cart[Real, N])"), t153])
  let t157 = @tactics.first_x_assum(fn(x156 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x150 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s151 = @tactics.mp_tac(x150)
      fn(x152 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s151(x152)
      }
    })(((x155 : @kernel.Thm) => @bool.specl(t154, x155))(x156))
  })
  let t146 = @term_syntax.parse_term("(k : Num)")
  let t149 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x140 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s141 = @tactics.assume_tac(x140)
    fn(x142 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s141(x142)
    }
  }, fn(x148 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x143 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s144 = @tactics.mp_tac(x143)
      fn(x145 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s144(x145)
      }
    })(((x147 : @kernel.Thm) => @bool.spec(t146, x147))(x148))
  }))
  let t139 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, N])"))
  let t138 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), @theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t135 = @simp.gen_rewrite_rule(fn(x134 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x134
  }, @list.List([@equal.gsym(@sets.thm("MEMBER_NOT_EMPTY"))]))
  let t137 = @tactics.first_x_assum(fn(x136 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x131 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s132 = @tactics.mp_tac(x131)
      fn(x133 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s132(x133)
      }
    })(t135(x136))
  })
  let t130 = @simp.asm_simp_tac(@list.List([@floor.thm("INTEGER_CLOSED")]))
  let t129 = @tactics.match_mp_tac(@floor.thm("REAL_LE_REVERSE_INTEGERS"))
  let t128 = @simp.asm_simp_tac(@list.List([]))
  let t127 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t126 = @tactics.x_gen_tac(@term_syntax.parse_term("(u : Cart[Real, N])"))
  let t125 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM")]))
  let t123 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_BOUNDS_LE")), @floor.thm("FINITE_INTSEG")]))
  let t124 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@cart.thm("FINITE_CART")), t123), @tactics.all_tac])
  let t122 = @tactics.exists_tac(@term_syntax.parse_term("{(u : Cart[Real, N]) | ∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → integer((op_dollar : (Cart[Real, N], Num) -> Real)(u, i)) && abs((op_dollar : (Cart[Real, N], Num) -> Real)(u, i)) <= real_of_num((N : Num))}"))
  let t121 = @tactics.match_mp_tac(@sets.thm("FINITE_SUBSET"))
  let t119 = @meson.asm_meson_tac(@list.List([@vectors.thm("COMPONENT_LE_NORM"), @realax.thm("REAL_LE_TRANS"), @realarith.thm("REAL_LET_TRANS")]))
  let t118 = @simp.simp_tac(@list.List([@equal.gsym(@real.thm("REAL_LT_RDIV_EQ")), @real.thm("REAL_LT_POW2")]))
  let t117 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_MUL"), @real.thm("REAL_ABS_POW"), @calc_int.thm("REAL_ABS_NUM")]))
  let t116 = @tactics.x_gen_tac(@term_syntax.parse_term("(N : Num)"))
  let t115 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_MUL_RID")]))
  let t114 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t112 = @drule.match_mp(@real.thm("REAL_ARCH"))(@real.thm("REAL_LT_01"))
  let t113 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(B : Real)"), t112))
  let t109 = @term_syntax.parse_term("(B : Real)")
  let t111 = @tactics.disch_then((x110 : @kernel.Thm) => @tactics.x_choose_tac(t109, x110))
  let t107 = @simp.gen_rewrite_rule(fn(x106 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x106
  }, @list.List([@topology.thm("BOUNDED_POS")]))
  let t120 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_assum(fn(x108 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x103 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s104 = @tactics.mp_tac(x103)
      fn(x105 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s104(x105)
      }
    })(t107(x108))
  }), t111), t113), t114), t115), t116), t117), t118), t119), @tactics.all_tac])
  let t220 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("∃ N : Num, ∀ x : Cart[Real, N], ∀ i : Num, (IN : (Cart[Real, N], (Cart[Real, N]) -> Bool) -> Bool)(x, (s : (Cart[Real, N]) -> Bool)) && 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → abs((op_dollar : (Cart[Real, N], Num) -> Real)(x, i)) < real_of_num(N)"), @tactics.strip_assume_tac), t120), t121), t122), @tactics.conj_tac), t124), t125), t126), @tactics.strip_tac), t127), @tactics.strip_tac), t128), t129), t130), t137), t138), t139), t149), t157), t158), @calc_rat.real_arith_tac), t219, t218, t217, t216])
  let t102 = @tactics.repeat_tac(@tactics.conj_tac)
  let t100 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) - (x + ((v : Real) - (u : Real))) == u - v")), @floor.thm("INTEGER_CLOSED")]))
  let t99 = @simp.asm_simp_tac(@list.List([@vectors.thm("VECTOR_SUB_COMPONENT"), @vectors.thm("VECTOR_ADD_COMPONENT")]))
  let t98 = @simp.asm_rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("((x : Cart[Real, N]) == x + ((v : Cart[Real, N]) - (u : Cart[Real, N]))) == (v == u)"))]))
  let t97 = @tactics.exists_tac(@term_syntax.parse_term("(x : Cart[Real, N]) + ((v : Cart[Real, N]) - (u : Cart[Real, N]))"))
  let t96 = @simp.rewrite_tac(@list.List([@theorems.thm("UNWIND_THM1")]))
  let t95 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("((x : Cart[Real, N]) - (u : Cart[Real, N]) == (y : Cart[Real, N]) - (v : Cart[Real, N])) == (x + (v - u) == y)"))]))
  let t94 = @simp.rewrite_tac(@list.List([@sets.thm("IN_IMAGE"), @sets.thm("IN_ELIM_THM")]))
  let t93 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, N])"))
  let t92 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t91 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(fn(x85 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s86 = @tactics.assume_tac(x85)
    fn(x87 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s86(x87)
    }
  }, fn(x88 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s89 = @tactics.mp_tac(x88)
    fn(x90 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s89(x90)
    }
  })))
  let t84 = @simp.rewrite_tac(@list.List([@sets.thm("EXISTS_IN_IMAGE"), @sets.thm("IN_INTER")]))
  let t82 = @term_syntax.parse_term("(v : Cart[Real, N])")
  let t83 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(u : Cart[Real, N])"), t82]))
  let t101 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("DISJOINT"), @equal.gsym(@sets.thm("MEMBER_NOT_EMPTY")), @theorems.thm("LEFT_IMP_EXISTS_THM")])), t83), t84), t91), t92), t93), t94), t95), t96), @tactics.strip_tac), t97), t98), t99), t100)])
  let t81 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t78 = @term_syntax.parse_term("(s : (Cart[Real, N]) -> Bool)")
  let t79 = @term_syntax.parse_term("(u : Cart[Real, N]) => {(x : Cart[Real, N]) | (IN : (Cart[Real, N], (Cart[Real, N]) -> Bool) -> Bool)(x, (s : (Cart[Real, N]) -> Bool)) && (∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (op_dollar : (Cart[Real, N], Num) -> Real)(u, i) <= (op_dollar : (Cart[Real, N], Num) -> Real)(x, i) && (op_dollar : (Cart[Real, N], Num) -> Real)(x, i) < (op_dollar : (Cart[Real, N], Num) -> Real)(u, i) + real_of_num(1))}")
  let t80 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("{(u : Cart[Real, N]) | ∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → integer((op_dollar : (Cart[Real, N], Num) -> Real)(u, i))}"), t79, t78]), thm_store.get("LEMMA")))
  let t77 = @tactics.repeat_tac(@tactics.strip_tac)
  let t75 = @list.List([@calc_rat.asm_real_arith_tac, @tactics.asm_tac(@sets.set_tac)(@list.List([]))])
  let t74 = @simp.asm_simp_tac(@list.List([@topology.thm("COMPACT_IMP_BOUNDED")]))
  let t70 = @term_syntax.parse_term("(c : (Cart[Real, N]) -> Bool)")
  let t73 = @tactics.first_x_assum(fn(x72 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x67 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s68 = @tactics.mp_tac(x67)
      fn(x69 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s68(x69)
      }
    })(((x71 : @kernel.Thm) => @bool.spec(t70, x71))(x72))
  })
  let t66 = @tactics.x_gen_tac(@term_syntax.parse_term("(c : (Cart[Real, N]) -> Bool)"))
  let t65 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_SUB_LT"), @theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t62 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@measure.thm("MEASURABLE_INNER_COMPACT")))
  let t59 = @term_syntax.parse_term("measure((s : (Cart[Real, N]) -> Bool)) - real_of_num(1)")
  let t64 = @tactics.first_assum(fn(x63 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x61 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x56 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s57 = @tactics.mp_tac(x56)
        fn(x58 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s57(x58)
        }
      })(((x60 : @kernel.Thm) => @bool.spec(t59, x60))(x61))
    })(t62(x63))
  })
  let t76 = @list.List([@tactics.all_tac, @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t64), t65), t66), @tactics.strip_tac), t73), t74), @tactics.ants_tac), t75)])
  let t221 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("∀ s : (Cart[Real, N]) -> Bool, (bounded : ((Cart[Real, N]) -> Bool) -> Bool)(s) && (measurable : ((Cart[Real, N]) -> Bool) -> Bool)(s) && real_of_num(1) < (measure : ((Cart[Real, N]) -> Bool) -> Real)(s) → (∃ x : Cart[Real, N], ∃ y : Cart[Real, N], (IN : (Cart[Real, N], (Cart[Real, N]) -> Bool) -> Bool)(x, s) && (IN : (Cart[Real, N], (Cart[Real, N]) -> Bool) -> Bool)(y, s) && !(x == y) && (∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → integer((op_dollar : (Cart[Real, N], Num) -> Real)(x, i) - (op_dollar : (Cart[Real, N], Num) -> Real)(y, i))))"), fn(x53 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s54 = @tactics.assume_tac(x53)
    fn(x55 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s54(x55)
    }
  }), t76), t77), t80), t81), @tactics.ants_tac), t101), t102), t220)
  thm_store.set("BLICHFELDT", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, N]) -> Bool, (measurable : ((Cart[Real, N]) -> Bool) -> Bool)(s) && real_of_num(1) < (measure : ((Cart[Real, N]) -> Bool) -> Real)(s) → (∃ x : Cart[Real, N], ∃ y : Cart[Real, N], (IN : (Cart[Real, N], (Cart[Real, N]) -> Bool) -> Bool)(x, s) && (IN : (Cart[Real, N], (Cart[Real, N]) -> Bool) -> Bool)(y, s) && !(x == y) && (∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → integer((op_dollar : (Cart[Real, N], Num) -> Real)(x, i) - (op_dollar : (Cart[Real, N], Num) -> Real)(y, i))))"), t221))
}

///|
/// MINKOWSKI
fn step_3() -> Unit raise {
  let t284 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t283 = @simp.asm_simp_tac(@list.List([]))
  let t280 = @simp.gen_rewrite_rule(fn(x279 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x279
  }, @list.List([@convex.thm("convex")]))
  let t282 = @tactics.first_assum(fn(x281 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t280(x281))
  })
  let t278 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_SUB"), @vectors.thm("VECTOR_ADD_LDISTRIB")]))
  let t277 = @simp.asm_simp_tac(@list.List([@vectors.thm("VECTOR_MUL_COMPONENT"), @vectors.thm("VECTOR_SUB_COMPONENT")]))
  let t276 = @simp.asm_simp_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(op_pct(inv(real_of_num(2)), (u : Cart[Real, N]) - (v : Cart[Real, N])) == vec(0)) == (u == v)"))]))
  let t275 = @tactics.exists_tac(@term_syntax.parse_term("op_pct(inv(real_of_num(2)), (u : Cart[Real, N]) - (v : Cart[Real, N]))"))
  let t273 = @term_syntax.parse_term("(v : Cart[Real, N])")
  let t274 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(u : Cart[Real, N])"), t273]))
  let t272 = @simp.simp_tac(@list.List([@vectors.thm("VECTOR_MUL_COMPONENT"), @equal.gsym(@real.thm("REAL_SUB_LDISTRIB"))]))
  let t271 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM"), @theorems.thm("RIGHT_AND_EXISTS_THM")]))
  let t270 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(op_pct(inv(real_of_num(2)), (x : Cart[Real, N])) == op_pct(inv(real_of_num(2)), (y : Cart[Real, N]))) == (x == y)"))]))
  let t269 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_EXISTS_AND_THM"), @sets.thm("EXISTS_IN_IMAGE")]))
  let t268 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_RDIV_EQ"), @real.thm("REAL_LT_POW2"), @realax.thm("REAL_MUL_LID")]))
  let t267 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("real_div")), @real.thm("REAL_POW_INV")]))
  let t266 = @simp.once_rewrite_tac(@list.List([@realax.thm("REAL_MUL_SYM")]))
  let t265 = @simp.rewrite_tac(@list.List([@realax.thm("real_div"), @realax.thm("REAL_MUL_LID"), @real.thm("REAL_ABS_INV"), @calc_int.thm("REAL_ABS_NUM")]))
  let t264 = @simp.asm_simp_tac(@list.List([@measure.thm("MEASURABLE_SCALING"), @measure.thm("MEASURE_SCALING"), @measure.thm("MEASURABLE_CONVEX"), @topology.thm("BOUNDED_SCALING")]))
  let t263 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("IMAGE((x : Cart[Real, N]) => op_pct(real_of_num(1) / real_of_num(2), x), (s : (Cart[Real, N]) -> Bool))"), thm_store.get("BLICHFELDT")))
  let t262 = @tactics.repeat_tac(@tactics.strip_tac)
  let t260 = @simp.asm_simp_tac(@list.List([@convex.thm("CONVEX_INTER"), @convex.thm("CONVEX_BALL")]))
  let t259 = @simp.simp_tac(@list.List([@topology.thm("BOUNDED_INTER"), @topology.thm("BOUNDED_BALL")]))
  let t258 = @tactics.match_mp_tac(@measure.thm("MEASURABLE_CONVEX"))
  let t257 = @simp.asm_simp_tac(@list.List([@measure.thm("MEASURABLE_COMPACT"), @sets.thm("SUBSET_INTER")]))
  let t256 = @tactics.match_mp_tac(@measure.thm("MEASURE_SUBSET"))
  let t255 = @simp.asm_rewrite_tac(@list.List([]))
  let t253 = @term_syntax.parse_term("measure((c : (Cart[Real, N]) -> Bool))")
  let t254 = @tactics.trans_tac(@realarith.thm("REAL_LTE_TRANS"))(t253)
  let t252 = @simp.simp_tac(@list.List([@topology.thm("IN_BALL_0"), @vectors.thm("NORM_NEG")]))
  let t251 = @simp.asm_simp_tac(@list.List([@convex.thm("CONVEX_INTER"), @convex.thm("CONVEX_BALL"), @sets.thm("IN_INTER")]))
  let t250 = @simp.simp_tac(@list.List([@topology.thm("BOUNDED_INTER"), @topology.thm("BOUNDED_BALL")]))
  let t249 = @list.List([@tactics.all_tac, @tactics.asm_tac(@sets.set_tac)(@list.List([]))])
  let t245 = @term_syntax.parse_term("INTER((s : (Cart[Real, N]) -> Bool), ball((vec(0), (r : Real))))")
  let t248 = @tactics.first_x_assum(fn(x247 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x242 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s243 = @tactics.mp_tac(x242)
      fn(x244 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s243(x244)
      }
    })(((x246 : @kernel.Thm) => @bool.spec(t245, x246))(x247))
  })
  let t239 = @drule.match_mp(@topology.thm("BOUNDED_SUBSET_BALL"))
  let t235 = @term_syntax.parse_term("(vec : (Num) -> Cart[Real, N])(0)")
  let t237 = @tactics.x_choose_then(@term_syntax.parse_term("(r : Real)"))(@tactics.strip_assume_tac)
  let t241 = @tactics.disch_then(fn(x240 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x238 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      t237(((x236 : @kernel.Thm) => @bool.spec(t235, x236))(x238))
    })(t239(x240))
  })
  let t232 = @drule.match_mp(@topology.thm("COMPACT_IMP_BOUNDED"))
  let t234 = @tactics.first_assum(fn(x233 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x229 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s230 = @tactics.mp_tac(x229)
      fn(x231 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s230(x231)
      }
    })(t232(x233))
  })
  let t228 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(c : (Cart[Real, N]) -> Bool)"))(@tactics.strip_assume_tac))
  let t227 = @simp.asm_simp_tac(@list.List([@measure.thm("LEBESGUE_MEASURABLE_CONVEX")]))
  let t225 = @term_syntax.parse_term("pow(real_of_num(2), (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)))")
  let t226 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(s : (Cart[Real, N]) -> Bool)"), t225]), @measure.thm("CHOOSE_LARGE_COMPACT_SUBSET_ALT")))
  let t261 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t226), t227), t228), t234), t241), t248), @tactics.ants_tac), t249), t250), t251), t252), t254), t255), t256), t257), t258), t259), t260)])
  let t285 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("∀ s : (Cart[Real, N]) -> Bool, (convex : ((Cart[Real, N]) -> Bool) -> Bool)(s) && (bounded : ((Cart[Real, N]) -> Bool) -> Bool)(s) && (∀ x : Cart[Real, N], (IN : (Cart[Real, N], (Cart[Real, N]) -> Bool) -> Bool)(x, s) → (IN : (Cart[Real, N], (Cart[Real, N]) -> Bool) -> Bool)(-x, s)) && pow(real_of_num(2), (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))) < (measure : ((Cart[Real, N]) -> Bool) -> Real)(s) → (∃ u : Cart[Real, N], !(u == (vec : (Num) -> Cart[Real, N])(0)) && (∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → integer((op_dollar : (Cart[Real, N], Num) -> Real)(u, i))) && (IN : (Cart[Real, N], (Cart[Real, N]) -> Bool) -> Bool)(u, s))"), fn(x222 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s223 = @tactics.assume_tac(x222)
    fn(x224 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s223(x224)
    }
  }), t261), t262), t263), t264), t265), t266), t267), t268), t269), t270), t271), t272), t274), @tactics.strip_tac), t275), t276), t277), t278), t282), t283), t284)
  thm_store.set("MINKOWSKI", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, N]) -> Bool, (convex : ((Cart[Real, N]) -> Bool) -> Bool)(s) && (∀ x : Cart[Real, N], (IN : (Cart[Real, N], (Cart[Real, N]) -> Bool) -> Bool)(x, s) → (IN : (Cart[Real, N], (Cart[Real, N]) -> Bool) -> Bool)(-x, s)) && pow(real_of_num(2), (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))) < (measure : ((Cart[Real, N]) -> Bool) -> Real)(s) → (∃ u : Cart[Real, N], !(u == (vec : (Num) -> Cart[Real, N])(0)) && (∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → integer((op_dollar : (Cart[Real, N], Num) -> Real)(u, i))) && (IN : (Cart[Real, N], (Cart[Real, N]) -> Bool) -> Bool)(u, s))"), t285))
}

///|
/// MINKOWSKI_COMPACT
fn step_4() -> Unit raise {
  let t389 = @tactics.undisch_tac(@term_syntax.parse_term("real_of_num(0) < (d : Real)"))
  let t388 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_DIV_RMUL"), @real.thm("REAL_LT_IMP_NZ")]))
  let t387 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (x : Real) → abs(x) == x"))]))
  let t386 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_ABS_DIV"), @calc_int.thm("REAL_ABS_NUM")]))
  let t385 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_LMUL"), @real.thm("REAL_ABS_POS")]))
  let t384 = @tactics.exists_tac(@term_syntax.parse_term("abs((d : Real) / real_of_num(2) / (B : Real)) * B"))
  let t383 = @tactics.match_mp_tac(@realarith.thm("REAL_LET_TRANS"))
  let t382 = @simp.rewrite_tac(@list.List([@real.thm("REAL_NOT_LE")]))
  let t381 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("!(p : Bool) → p → (q : Bool)")))
  let t380 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_NEG"), @vectors.thm("NORM_MUL")]))
  let t379 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(u : Cart[Real, N]) - op_pct(real_of_num(1) + (e : Real), u) == -op_pct(e, u)"))]))
  let t378 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_EQ_0")]))
  let t373 = @term_syntax.parse_term("op_pct(real_of_num(1) + (d : Real) / real_of_num(2) / (B : Real), (u : Cart[Real, N]))")
  let t374 = @list.List([@term_syntax.parse_term("(u : Cart[Real, N])"), t373])
  let t377 = @tactics.first_x_assum(fn(x376 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x370 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s371 = @tactics.mp_tac(x370)
      fn(x372 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s371(x372)
      }
    })(((x375 : @kernel.Thm) => @bool.specl(t374, x375))(x376))
  })
  let t369 = @simp.asm_rewrite_tac(@list.List([]))
  let t368 = @tactics.x_gen_tac(@term_syntax.parse_term("(u : Cart[Real, N])"))
  let t367 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t366 = @simp.rewrite_tac(@list.List([@sets.thm("EXISTS_IN_IMAGE"), @vectors.thm("VECTOR_MUL_EQ_0"), @class.thm("DE_MORGAN_THM")]))
  let t365 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool) && (c : Bool)) == (c && b && a)"))]))
  let t363 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_DIV"), @real.thm("REAL_OF_NUM_LT"), @calc_num.thm("ARITH")]))
  let t362 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (x : Real) → real_of_num(1) < abs(real_of_num(1) + x)")))
  let t361 = @simp.rewrite_tac(@list.List([@cart.thm("DIMINDEX_NONZERO")]))
  let t360 = @tactics.match_mp_tac(@real.thm("REAL_POW_LT_1"))
  let t359 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_SUB_LT")]))
  let t357 = @meson.asm_meson_tac(@list.List([@realarith.thm("REAL_NOT_LT"), @real.thm("REAL_LT_POW2")]))
  let t354 = @drule.match_mp(@measure.thm("MEASURE_UNIQUE"))
  let t356 = @tactics.disch_then(fn(x355 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x351 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s352 = @tactics.subst_all_tac(x351)
      fn(x353 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s352(x353)
      }
    })(t354(x355))
  })
  let t350 = @simp.rewrite_tac(@list.List([@equal.gsym(@measure.thm("HAS_MEASURE_0"))]))
  let t358 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@measure.thm("MEASURABLE_COMPACT"), @measure.thm("MEASURABLE_MEASURE_POS_LT")])), t350), t356), t357), @tactics.all_tac])
  let t349 = @tactics.match_mp_tac(@real.thm("REAL_LT_MUL"))
  let t348 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((m : Real) < (a : Real) * m) == (real_of_num(0) < m * (a - real_of_num(1)))"))]))
  let t345 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("(d : Real) <= (m : Real) → m < (n : Real) → d < n")))
  let t347 = @tactics.first_assum(fn(x346 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t345(x346))
  })
  let t343 = @meson.asm_meson_tac(@list.List([@vectors.thm("VECTOR_ADD_RINV")]))
  let t342 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_EQ_0"), @vectors.vector_arith(@term_syntax.parse_term("(-op_pct((a : Real), (x : Cart[Real, N])) == op_pct(a, (y : Cart[Real, N]))) == (op_pct(a, x + y) == vec(0))"))]))
  let t344 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("FORALL_IN_IMAGE"), @sets.thm("IN_IMAGE")])), t342), t343), @tactics.all_tac])
  let t341 = @simp.asm_simp_tac(@list.List([@measure.thm("MEASURABLE_COMPACT"), @measure.thm("MEASURE_SCALING")]))
  let t364 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@convex.thm("CONVEX_SCALING"), @topology.thm("BOUNDED_SCALING"), @topology.thm("COMPACT_IMP_BOUNDED")])), t341), @tactics.conj_tac), t344), t347), t348), t349), @tactics.conj_tac), t358), t359), t360), t361), t362), t363), @tactics.all_tac])
  let t340 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("IMAGE((x : Cart[Real, N]) => op_pct(real_of_num(1) + (d : Real) / real_of_num(2) / (B : Real), x), (s : (Cart[Real, N]) -> Bool))"), thm_store.get("MINKOWSKI")))
  let t339 = @tactics.x_gen_tac(@term_syntax.parse_term("(B : Real)"))
  let t338 = @simp.rewrite_tac(@list.List([@topology.thm("BOUNDED_POS"), @theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t335 = @drule.match_mp(@topology.thm("COMPACT_IMP_BOUNDED"))
  let t337 = @tactics.first_assum(fn(x336 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x332 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s333 = @tactics.mp_tac(x332)
      fn(x334 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s333(x334)
      }
    })(t335(x336))
  })
  let t331 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(d : Real)"))(@tactics.strip_assume_tac))
  let t330 = @simp.simp_tac(@list.List([@vectors.thm("dist")]))
  let t328 = @meson.asm_meson_tac(@list.List([@floor.thm("REAL_EQ_INTEGERS"), @real.thm("REAL_NOT_LE")]))
  let t327 = @simp.asm_simp_tac(@list.List([@vectors.thm("COMPONENT_LE_NORM"), @vectors.thm("VECTOR_SUB_COMPONENT")]))
  let t326 = @tactics.exists_tac(@term_syntax.parse_term("abs(op_dollar((y : Cart[Real, N]) - (x : Cart[Real, N]), (k : Num)))"))
  let t325 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t324 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(k : Num)"))(@tactics.strip_assume_tac))
  let t323 = @simp.rewrite_tac(@list.List([@cart.thm("CART_EQ"), @realarith.thm("REAL_NOT_LT"), @class.thm("NOT_FORALL_THM"), @class.thm("NOT_IMP")]))
  let t322 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@class.thm("CONTRAPOS_THM"))]))
  let t321 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(@tactics.strip_assume_tac, fn(x318 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s319 = @tactics.mp_tac(x318)
    fn(x320 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s319(x320)
    }
  })))
  let t317 = @tactics.repeat_tac(@tactics.gen_tac)
  let t316 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LT_01"), @sets.thm("IN_DELETE"), @sets.thm("IN_ELIM_THM")]))
  let t315 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1)"))
  let t329 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("DISCRETE_IMP_CLOSED")), t315), t316), t317), t321), t322), t323), t324), t325), t326), t327), t328), @tactics.all_tac])
  let t313 = @simp.asm_rewrite_tac(@list.List([]))
  let t314 = @list.List([@meson.meson_tac(@list.List([])), t313])
  let t312 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(!(e : Bool) → (c : Bool)) && (a : Bool) && (b : Bool) && ((d : Bool) → e) → (a && b && c → d) → e")))
  let t311 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_DELETE"), @sets.thm("IN_ELIM_THM"), @sets.thm("IN_INTER"), @sets.thm("NOT_IN_EMPTY")]))
  let t309 = @term_syntax.parse_term("(DELETE : ((Cart[Real, N]) -> Bool, Cart[Real, N], Cart[Real, N]) -> Bool)({(u : Cart[Real, N]) | ∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → integer((op_dollar : (Cart[Real, N], Num) -> Real)(u, i))}, (vec : (Num) -> Cart[Real, N])(0))")
  let t310 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(s : (Cart[Real, N]) -> Bool)"), t309]), @topology.thm("SEPARATE_COMPACT_CLOSED")))
  let t308 = @tactics.repeat_tac(@tactics.strip_tac)
  let t306 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t305 = @simp.asm_simp_tac(@list.List([]))
  let t302 = @simp.gen_rewrite_rule(fn(x301 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x301
  }, @list.List([@convex.thm("convex")]))
  let t304 = @tactics.first_x_assum(fn(x303 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t302(x303))
  })
  let t300 = @tactics.subst1_tac(@vectors.vector_arith(@term_syntax.parse_term("vec(0) == op_pct(inv(real_of_num(2)), (a : Cart[Real, N])) + op_pct(inv(real_of_num(2)), -a)")))
  let t297 = @term_syntax.parse_term("(a : Cart[Real, N])")
  let t299 = @tactics.disch_then((x298 : @kernel.Thm) => @tactics.x_choose_tac(t297, x298))
  let t295 = @simp.gen_rewrite_rule(fn(x294 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x294
  }, @list.List([@equal.gsym(@sets.thm("MEMBER_NOT_EMPTY"))]))
  let t307 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x296 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x291 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s292 = @tactics.mp_tac(x291)
      fn(x293 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s292(x293)
      }
    })(t295(x296))
  }), t299), t300), t304), t305), t306), @tactics.all_tac])
  let t290 = @tactics.subgoal_then(@term_syntax.parse_term("IN(vec(0), (s : (Cart[Real, N]) -> Bool))"), fn(x287 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s288 = @tactics.assume_tac(x287)
    fn(x289 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s288(x289)
    }
  })
  let t286 = @list.List([@simp.asm_rewrite_tac(@list.List([@equal.gsym(@realarith.thm("REAL_NOT_LT")), @measure.thm("MEASURE_EMPTY"), @real.thm("REAL_LT_POW2")])), @tactics.all_tac])
  let t390 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @class.asm_cases_tac(@term_syntax.parse_term("(s : (Cart[Real, N]) -> Bool) == {}"))), t286), @tactics.strip_tac), t290), t307), t308), t310), t311), t312), @tactics.conj_tac), t314), @tactics.conj_tac), t329), t330), t331), t337), t338), t339), @tactics.strip_tac), t340), @tactics.ants_tac), t364), t365), t366), t367), t368), @tactics.strip_tac), t369), t377), t378), t379), t380), t381), t382), t383), t384), t385), t386), t387), t388), t389), @calc_rat.real_arith_tac)
  thm_store.set("MINKOWSKI_COMPACT", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, N]) -> Bool, (convex : ((Cart[Real, N]) -> Bool) -> Bool)(s) && (compact : ((Cart[Real, N]) -> Bool) -> Bool)(s) && (∀ x : Cart[Real, N], (IN : (Cart[Real, N], (Cart[Real, N]) -> Bool) -> Bool)(x, s) → (IN : (Cart[Real, N], (Cart[Real, N]) -> Bool) -> Bool)(-x, s)) && pow(real_of_num(2), (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))) <= (measure : ((Cart[Real, N]) -> Bool) -> Real)(s) → (∃ u : Cart[Real, N], !(u == (vec : (Num) -> Cart[Real, N])(0)) && (∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → integer((op_dollar : (Cart[Real, N], Num) -> Real)(u, i))) && (IN : (Cart[Real, N], (Cart[Real, N]) -> Bool) -> Bool)(u, s))"), t390))
}

///|
fn load_steps() -> Unit raise {
  step_1()
  step_2()
  step_3()
  step_4()
}

// Translated from upstream EC/xzprojective.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("EC/xzprojective")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// montgomery_xz
fn step_1() -> Unit raise {
  thm_store.set("montgomery_xz", @define.define_(@term_syntax.parse_term("(montgomery_xz : (Ring[A], Option[(A, A)], (A, A)) -> Bool)((f : Ring[A]), NONE, ((X : A), (Z : A))) == (IN(X, ring_carrier(f)) && IN(Z, ring_carrier(f)) && !(X == ring_0(f)) && Z == ring_0(f)) && montgomery_xz(f, SOME(((x : A), (y : A))), (X, Z)) == (IN(X, ring_carrier(f)) && IN(Z, ring_carrier(f)) && !(Z == ring_0(f)) && ring_div(f, X, Z) == x)")))
}

///|
/// MONTGOMERY_XZ_IN_CARRIER
fn step_2() -> Unit raise {
  let t1 = @simp.simp_tac(@list.List([@ind_types.thm("FORALL_OPTION_THM"), @pair.thm("FORALL_PAIR_THM"), thm_store.get("montgomery_xz")]))
  thm_store.set("MONTGOMERY_XZ_IN_CARRIER", @tactics.prove(@term_syntax.parse_term("∀ P : Option[(_, _)], ∀ X : _, ∀ Z : _, montgomery_xz((f : Ring[_]), P, (X, Z)) → IN(X, ring_carrier(f)) && IN(Z, ring_carrier(f))"), t1))
}

///|
/// montgomery_xzdouble
fn step_3() -> Unit raise {
  thm_store.set("montgomery_xzdouble", @define.define_(@term_syntax.parse_term("(montgomery_xzdouble : ((Ring[A], A, A), (A, A)) -> (A, A))(((f : Ring[A]), (a : A), (b : A)), ((X : A), (Z : A))) == (ring_pow(f, ring_sub(f, ring_pow(f, X, 2), ring_pow(f, Z, 2)), 2), ring_mul(f, ring_mul(f, ring_of_num(f, 4), ring_mul(f, X, Z)), ring_add(f, ring_pow(f, X, 2), ring_add(f, ring_mul(f, a, ring_mul(f, X, Z)), ring_pow(f, Z, 2)))))")))
}

///|
/// montgomery_xzdiffadd
fn step_4() -> Unit raise {
  thm_store.set("montgomery_xzdiffadd", @define.define_(@term_syntax.parse_term("(montgomery_xzdiffadd : ((Ring[A], A, A), (A, A), (A, A), (A, A)) -> (A, A))(((f : Ring[A]), (a : A), (b : A)), ((X : A), (Z : A)), ((Xm : A), (Zm : A)), ((Xn : A), (Zn : A))) == (ring_mul(f, ring_mul(f, ring_of_num(f, 4), Z), ring_pow(f, ring_sub(f, ring_mul(f, Xm, Xn), ring_mul(f, Zm, Zn)), 2)), ring_mul(f, ring_mul(f, ring_of_num(f, 4), X), ring_pow(f, ring_sub(f, ring_mul(f, Xm, Zn), ring_mul(f, Xn, Zm)), 2)))")))
}

///|
/// MONTGOMERY_XZDOUBLE
fn step_5() -> Unit raise {
  let t9 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t8 = @tactics.repeat_tac(@tactics.strip_tac)
  let t7 = @simp.rewrite_tac(@list.List([@pair.thm("LET_DEF"), @pair.thm("LET_END_DEF"), thm_store.get("montgomery_xz")]))
  let t6 = @tactics.try_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([]))))
  let t5 = @simp.rewrite_tac(@list.List([@class.thm("COND_SWAP")]))
  let t4 = @tactics.repeat_tac(@tactics.strip_tac)
  let t3 = @simp.rewrite_tac(@list.List([@montgomery.thm("montgomery_curve"), @montgomery.thm("montgomery_add"), thm_store.get("montgomery_xz"), @equal.gsym(@class.thm("DE_MORGAN_THM")), thm_store.get("montgomery_xzdouble"), @montgomery.thm("montgomery_nonsingular")]))
  let t2 = @simp.rewrite_tac(@list.List([@ind_types.thm("FORALL_OPTION_THM"), @pair.thm("FORALL_PAIR_THM")]))
  let t10 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@misc.thm("FIELD_CHAR_NOT2")])), t2), t3), t4), t5), t6), t7), t8), t9), @ringtheory.field_tac), @misc.not_ring_char_divides_tac)
  thm_store.set("MONTGOMERY_XZDOUBLE", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : Option[(A, A)], ∀ q : (A, A), field(f) && !(ring_char(f) == 2) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && montgomery_nonsingular((f, a, b)) && montgomery_curve((f, a, b), p) && montgomery_xz(f, p, q) → montgomery_xz(f, montgomery_add((f, a, b), p, p), montgomery_xzdouble((f, a, b), q))"), t10))
}

///|
/// MONTGOMERY_XZDIFFADD
fn step_6() -> Unit raise {
  let t27 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t26 = @tactics.repeat_tac(@tactics.strip_tac)
  let t25 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([@ind_types.thm("option_DISTINCT"), @ind_types.thm("option_INJ"), @pair.thm("PAIR_EQ"), @montgomery.thm("montgomery_add"), @pair.thm("LET_DEF"), @pair.thm("LET_END_DEF"), thm_store.get("montgomery_xz")]))))
  let t24 = @simp.rewrite_tac(@list.List([@class.thm("COND_SWAP"), @ind_types.thm("option_DISTINCT"), @ind_types.thm("option_INJ"), @pair.thm("PAIR_EQ")]))
  let t23 = @tactics.repeat_tac(@tactics.orelse_tac(@tactics.gen_tac, @tactics.conj_tac))
  let t22 = @simp.rewrite_tac(@list.List([@montgomery.thm("montgomery_curve"), @montgomery.thm("montgomery_add"), thm_store.get("montgomery_xz"), @montgomery.thm("montgomery_neg"), @pair.thm("LET_DEF"), @pair.thm("LET_END_DEF"), thm_store.get("montgomery_xzdiffadd"), @montgomery.thm("montgomery_nonsingular")]))
  let t21 = @simp.rewrite_tac(@list.List([@ind_types.thm("FORALL_OPTION_THM"), @pair.thm("FORALL_PAIR_THM")]))
  let t15 = @tactics.pop_assum(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    @tactics.all_tac
  })
  let t13 = @simp.asm_rewrite_tac(@list.List([]))
  let t12 = @class.asm_cases_tac(@term_syntax.parse_term("(p : Option[(A, A)]) == montgomery_add(((f : Ring[A]), (a : A), (b : A)), (pm : Option[(A, A)]), montgomery_neg((f, a, b), (pn : Option[(A, A)])))"))
  let t11 = @tactics.repeat_tac(@tactics.gen_tac)
  let t28 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@misc.thm("FIELD_CHAR_NOT23")])), t11), t12), t13), t15), fn(x20 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x16 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let (_, w) = x16
      @tactics.map_every(fn(x18 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let t = x18
        @tactics.spec_tac(t, t)
      }, @kernel.frees(w))
    })(x20)(x20)
  }), t21), t22), t23), t24), t25), t26), t27), @ringtheory.field_tac), @misc.not_ring_char_divides_tac)
  thm_store.set("MONTGOMERY_XZDIFFADD", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : Option[(A, A)], ∀ q : (A, A), ∀ pm : Option[(A, A)], ∀ qm : (A, A), ∀ pn : Option[(A, A)], ∀ qn : (A, A), field(f) && !(ring_char(f) == 2) && !(ring_char(f) == 3) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && montgomery_nonsingular((f, a, b)) && montgomery_curve((f, a, b), p) && montgomery_curve((f, a, b), pm) && montgomery_curve((f, a, b), pn) && montgomery_xz(f, p, q) && montgomery_xz(f, pm, qm) && montgomery_xz(f, pn, qn) && !(FST(q) == ring_0(f)) && !(SND(q) == ring_0(f)) && montgomery_add((f, a, b), pm, montgomery_neg((f, a, b), pn)) == p → montgomery_xz(f, montgomery_add((f, a, b), pm, pn), montgomery_xzdiffadd((f, a, b), q, qm, qn))"), t28))
}

///|
/// MONTGOMERY_XZDOUBLE_GROUP
fn step_7() -> Unit raise {
  let t43 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t42 = @simp.asm_simp_tac(@list.List([@montgomery.thm("MONTGOMERY_GROUP")]))
  let t39 = @drule.match_mp(@grouptheory.thm("GROUP_POW"))
  let t36 = @term_syntax.parse_term("(n : Num)")
  let t41 = @tactics.first_assum(fn(x40 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x38 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x33 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s34 = @tactics.mp_tac(x33)
        fn(x35 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s34(x35)
        }
      })(((x37 : @kernel.Thm) => @bool.spec(t36, x37))(x38))
    })(t39(x40))
  })
  let t32 = @simp.asm_rewrite_tac(@list.List([]))
  let t31 = @tactics.match_mp_tac(thm_store.get("MONTGOMERY_XZDOUBLE"))
  let t30 = @simp.asm_simp_tac(@list.List([@montgomery.thm("MONTGOMERY_GROUP")]))
  let t29 = @simp.asm_simp_tac(@list.List([@arith.thm("MULT_2"), @grouptheory.thm("GROUP_POW_ADD")]))
  let t44 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t29), t30), t31), t32), t41), t42), t43)
  thm_store.set("MONTGOMERY_XZDOUBLE_GROUP", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : Option[(A, A)], ∀ n : Num, ∀ q : (A, A), field(f) && !(ring_char(f) == 2) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && montgomery_nonsingular((f, a, b)) && IN(p, group_carrier(montgomery_group((f, a, b)))) && montgomery_xz(f, group_pow(montgomery_group((f, a, b)), p, n), q) → montgomery_xz(f, group_pow(montgomery_group((f, a, b)), p, 2 * n), montgomery_xzdouble((f, a, b), q))"), t44))
}

///|
/// MONTGOMERY_XZDIFFADD_GROUP
fn step_8() -> Unit raise {
  let t71 = @simp.asm_simp_tac(@list.List([@grouptheory.thm("GROUP_POW")]))
  let t70 = @tactics.match_mp_tac(@grouptheory.group_rule(@term_syntax.parse_term("group_mul((G : Group[_]), group_mul(G, (x : _), (y : _)), group_inv(G, y)) == x")))
  let t69 = @simp.asm_simp_tac(@list.List([@grouptheory.thm("GROUP_POW"), @grouptheory.thm("GROUP_POW_ADD"), @grouptheory.thm("GROUP_POW_1")]))
  let t68 = @simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(n : Num) + 1 == 1 + n"))]))
  let t67 = @simp.once_rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("group_carrier((G : Group[_]), (x : _)) == IN(x, group_carrier(G))"))]))
  let t66 = @tactics.disch_then(fn(x64 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x64
    @simp.rewrite_tac(@list.List([@equal.gsym(th)]))
  })
  let t63 = @simp.asm_rewrite_tac(@list.List([]))
  let t60 = @term_syntax.parse_term("(b : A)")
  let t61 = @term_syntax.parse_term("(a : A)")
  let t62 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(f : Ring[A])"), t61, t60]), @montgomery.thm("MONTGOMERY_GROUP")))
  let t59 = @simp.asm_rewrite_tac(@list.List([@arith.thm("ADD1")]))
  let t58 = @tactics.exists_tac(@term_syntax.parse_term("(p : Option[(A, A)])"))
  let t57 = @tactics.match_mp_tac(thm_store.get("MONTGOMERY_XZDIFFADD"))
  let t56 = @tactics.disch_then(fn(x55 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x54 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x51 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s52 = @tactics.subst1_tac(x51)
        fn(x53 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s52(x53)
        }
      })(@lib.last(x54))
    })(@bool.conjuncts_rule(x55))
  })
  let t50 = @simp.asm_rewrite_tac(@list.List([]))
  let t47 = @term_syntax.parse_term("(b : A)")
  let t48 = @term_syntax.parse_term("(a : A)")
  let t49 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(f : Ring[A])"), t48, t47]), @montgomery.thm("MONTGOMERY_GROUP")))
  let t46 = @simp.asm_simp_tac(@list.List([@grouptheory.thm("GROUP_POW_ADD")]))
  let t45 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("2 * (n : Num) + 1 == SUC(n) + n"))]))
  let t72 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t45), t46), t49), t50), t56), t57), t58), t59), t62), t63), t66), t67), t68), t69), t70), t71)
  thm_store.set("MONTGOMERY_XZDIFFADD_GROUP", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : Option[(A, A)], ∀ n : Num, ∀ q : (A, A), ∀ qm : (A, A), ∀ qn : (A, A), field(f) && !(ring_char(f) == 2) && !(ring_char(f) == 3) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && montgomery_nonsingular((f, a, b)) && !(FST(q) == ring_0(f)) && !(SND(q) == ring_0(f)) && IN(p, group_carrier(montgomery_group((f, a, b)))) && montgomery_xz(f, p, q) && montgomery_xz(f, group_pow(montgomery_group((f, a, b)), p, n + 1), qm) && montgomery_xz(f, group_pow(montgomery_group((f, a, b)), p, n), qn) → montgomery_xz(f, group_pow(montgomery_group((f, a, b)), p, 2 * n + 1), montgomery_xzdiffadd((f, a, b), q, qm, qn))"), t72))
}

///|
/// montgomery_xmap
fn step_9() -> Unit raise {
  thm_store.set("montgomery_xmap", @define.define_(@term_syntax.parse_term("(montgomery_xmap : (Ring[A], Option[(A, A)]) -> A)((f : Ring[A]), NONE) == ring_0(f) && montgomery_xmap(f, SOME(((x : A), (y : A)))) == x")))
}

///|
/// MONTGOMERY_XZ_XMAP
fn step_10() -> Unit raise {
  let t75 = @meson.meson_tac(@list.List([]))
  let t74 = @simp.simp_tac(@list.List([@ringtheory.thm("ring_div"), @ringtheory.thm("RING_INV_1"), @ringtheory.thm("RING_MUL_RID")]))
  let t73 = @simp.simp_tac(@list.List([thm_store.get("montgomery_xz"), thm_store.get("montgomery_xmap"), @ringtheory.thm("FIELD_NONTRIVIAL"), @ringtheory.thm("RING_1")]))
  let t76 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@ind_types.thm("FORALL_OPTION_THM"), @pair.thm("FORALL_PAIR_THM")])), t73), t74), t75)
  thm_store.set("MONTGOMERY_XZ_XMAP", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ P : Option[(A, A)], ∀ X : A, field(f) && IN(X, ring_carrier(f)) && !(X == ring_0(f)) → montgomery_xz(f, P, (X, ring_1(f))) == (montgomery_xmap(f, P) == X)"), t76))
}

///|
/// MONTGOMERY_XMAP_EQ_0
fn step_11() -> Unit raise {
  let t111 = @tactics.first_x_assum(fn(x110 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      @tactics.all_tac
    })(((x109 : @kernel.Thm) => @lib.check(fn(x108 : @kernel.Thm) -> Bool {
      (fn(x106 : @kernel.Term) -> Bool {
        @basics.is_neg(x106)
      })((fn(x107 : @kernel.Thm) -> @kernel.Term {
        @kernel.concl(x107)
      })(x108))
    }, x109))(x110))
  })
  let t104 = @simp.asm_rewrite_tac(@list.List([]))
  let t101 = @simp.gen_rewrite_rule(fn(x100 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x100
  }, @list.List([@montgomery.thm("montgomery_nonsingular")]))
  let t103 = @tactics.first_x_assum(fn(x102 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x99 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x96 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s97 = @tactics.mp_tac(x96)
        fn(x98 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s97(x98)
        }
      })(@bool.conjunct1(x99))
    })(t101(x102))
  })
  let t95 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(fn(x89 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s90 = @tactics.assume_tac(x89)
    fn(x91 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s90(x91)
    }
  }, fn(x92 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s93 = @tactics.mp_tac(x92)
    fn(x94 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s93(x94)
    }
  })))
  let t88 = @simp.rewrite_tac(@list.List([@montgomery.thm("montgomery_curve")]))
  let t87 = @simp.asm_rewrite_tac(@list.List([]))
  let t86 = @class.asm_cases_tac(@term_syntax.parse_term("(x : A) == ring_0((f : Ring[A]))"))
  let t85 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t84 = @tactics.replicate_tac(5, @tactics.disch_tac)
  let t79 = @term_syntax.parse_term("(y : A)")
  let t80 = @term_syntax.parse_term("(x : A)")
  let t81 = @term_syntax.parse_term("(b : A)")
  let t82 = @term_syntax.parse_term("(a : A)")
  let t83 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(f : Ring[A])"), t82, t81, t80, t79]))
  let t78 = @simp.simp_tac(@list.List([@theorems.thm("IMP_CONJ"), @montgomery.thm("MONTGOMERY_GROUP")]))
  let t77 = @simp.rewrite_tac(@list.List([@ind_types.thm("option_DISTINCT"), @ind_types.thm("option_INJ"), @pair.thm("PAIR_EQ")]))
  let t112 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@ind_types.thm("FORALL_OPTION_THM"), @pair.thm("FORALL_PAIR_THM"), thm_store.get("montgomery_xmap")])), t77), t78), t83), t84), t85), t86), t87), t88), t95), t103), t104), t111), @ringtheory.field_tac)
  thm_store.set("MONTGOMERY_XMAP_EQ_0", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ P : Option[(A, A)], field(f) && !(ring_char(f) == 2) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && montgomery_nonsingular((f, a, b)) && IN(P, group_carrier(montgomery_group((f, a, b)))) → (montgomery_xmap(f, P) == ring_0(f)) == (P == NONE || P == SOME((ring_0(f), ring_0(f))))"), t112))
}

///|
/// MONTGOMERY_XMAP_EQ_0_POW
fn step_12() -> Unit raise {
  let t142 = @simp.asm_simp_tac(@list.List([@montgomery.thm("MONTGOMERY_GROUP")]))
  let t134 = @drule.part_match(fn(x133 : @kernel.Term) -> @kernel.Term raise {
    (fn(x132 : @kernel.Term) -> @kernel.Term raise {
      @kernel.rator(@kernel.rator(x132))
    })(@equal.lhand(x133))
  }, @grouptheory.thm("GROUP_POW_ID"))
  let t128 = @list.List([@tactics.disj1_tac, @meson.meson_tac(@list.List([]))])
  let t127 = @simp.asm_simp_tac(@list.List([@montgomery.thm("GROUP_POW_MONTGOMERY_TORSION")]))
  let t126 = @tactics.repeat_tac(@tactics.strip_tac)
  let t125 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    @tactics.all_tac
  })
  let t123 = @simp.asm_simp_tac(@list.List([@grouptheory.thm("GROUP_POW")]))
  let t120 = @term_syntax.parse_term("(b : A)")
  let t121 = @term_syntax.parse_term("(a : A)")
  let t122 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : Ring[A])"), t121, t120]), thm_store.get("MONTGOMERY_XMAP_EQ_0")))
  let t119 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(fn(x113 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s114 = @tactics.assume_tac(x113)
    fn(x115 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s114(x115)
    }
  }, fn(x116 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s117 = @tactics.mp_tac(x116)
    fn(x118 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s117(x118)
    }
  })))
  let t143 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t119), t122), t123), t125), t126), t127), t128), fn(x141 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x140 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x138 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x137 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x136 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
            (fn(x135 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
              (fn(x129 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
                let s130 = @tactics.mp_tac(x129)
                fn(x131 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
                  s130(x131)
                }
              })(t134(x135))
            })(@kernel.rator(x136))
          })(@kernel.rator(x137))
        })(@equal.lhand(x138))
      })((fn(x139 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x139.1
      })(x140))
    })(x141)(x141)
  }), t142)
  thm_store.set("MONTGOMERY_XMAP_EQ_0_POW", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ P : Option[(A, A)], ∀ n : Num, field(f) && !(ring_char(f) == 2) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && montgomery_nonsingular((f, a, b)) && IN(P, group_carrier(montgomery_group((f, a, b)))) && montgomery_xmap(f, P) == ring_0(f) → montgomery_xmap(f, group_pow(montgomery_group((f, a, b)), P, n)) == ring_0(f)"), t143))
}

///|
/// MONTGOMERY_ADD_YRECOVERY
fn step_13() -> Unit raise {
  let t154 = @tactics.replicate_tac(2, @tactics.first_x_assum(fn(x153 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x150 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s151 = @tactics.subst1_tac(x150)
      fn(x152 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s151(x152)
      }
    })(@equal.sym(x153))
  }))
  let t149 = @tactics.repeat_tac(@tactics.strip_tac)
  let t148 = @simp.rewrite_tac(@list.List([@ind_types.thm("option_INJ"), @pair.thm("PAIR_EQ")]))
  let t147 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([@ind_types.thm("option_DISTINCT")]))))
  let t146 = @simp.rewrite_tac(@list.List([@montgomery.thm("montgomery_curve"), @montgomery.thm("montgomery_add"), @pair.thm("LET_DEF"), @pair.thm("LET_END_DEF")]))
  let t145 = @tactics.repeat_tac(@tactics.gen_tac)
  let t144 = @simp.rewrite_tac(@list.List([@montgomery.thm("montgomery_nonsingular")]))
  let t155 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@misc.thm("FIELD_CHAR_NOT2")])), t144), t145), t146), t147), t148), t149), t154), @ringtheory.field_tac), @misc.not_ring_char_divides_tac)
  thm_store.set("MONTGOMERY_ADD_YRECOVERY", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ x : A, ∀ y : A, ∀ x1 : A, ∀ y1 : A, ∀ x2 : A, ∀ y2 : A, field(f) && !(ring_char(f) == 2) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && !(b == ring_0(f)) && montgomery_curve((f, a, b), SOME((x, y))) && !(y == ring_0(f)) && montgomery_curve((f, a, b), SOME((x1, y1))) && montgomery_add((f, a, b), SOME((x, y)), SOME((x1, y1))) == SOME((x2, y2)) → y1 == ring_div(f, ring_sub(f, ring_sub(f, ring_mul(f, ring_add(f, ring_mul(f, x1, x), ring_1(f)), ring_add(f, x1, ring_add(f, x, ring_mul(f, ring_of_num(f, 2), a)))), ring_mul(f, ring_of_num(f, 2), a)), ring_mul(f, ring_pow(f, ring_sub(f, x1, x), 2), x2)), ring_mul(f, ring_of_num(f, 2), ring_mul(f, b, y)))"), t155))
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
}

// Translated from upstream EC/exprojective.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("EC/exprojective")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// exprojective
fn step_1() -> Unit raise {
  thm_store.set("exprojective", @define.define_(@term_syntax.parse_term("(exprojective : (Ring[A], (A, A), (A, A, A, A)) -> Bool)((f : Ring[A]), ((x : A), (y : A)), ((X : A), (Y : A), (Z : A), (W : A))) == (IN(x, ring_carrier(f)) && IN(y, ring_carrier(f)) && IN(X, ring_carrier(f)) && IN(Y, ring_carrier(f)) && IN(W, ring_carrier(f)) && IN(Z, ring_carrier(f)) && !(Z == ring_0(f)) && ring_div(f, X, Z) == x && ring_div(f, Y, Z) == y && ring_div(f, W, Z) == ring_mul(f, x, y))")))
}

///|
/// EXPROJECTIVE_ALT
fn step_2() -> Unit raise {
  let t2 = @simp.asm_rewrite_tac(@list.List([]))
  let t1 = @simp.rewrite_tac(@list.List([thm_store.get("exprojective")]))
  let t3 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1), @tactics.eq_tac), @tactics.strip_tac), t2), @ringtheory.field_tac)
  thm_store.set("EXPROJECTIVE_ALT", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ x : A, ∀ y : A, ∀ X : A, ∀ Y : A, ∀ Z : A, ∀ W : A, field(f) → exprojective(f, (x, y), (X, Y, Z, W)) == (IN(x, ring_carrier(f)) && IN(y, ring_carrier(f)) && IN(X, ring_carrier(f)) && IN(Y, ring_carrier(f)) && IN(W, ring_carrier(f)) && IN(Z, ring_carrier(f)) && !(Z == ring_0(f)) && ring_mul(f, x, Z) == X && ring_mul(f, y, Z) == Y && ring_mul(f, W, Z) == ring_mul(f, X, Y))"), t3))
}

///|
/// projective
fn step_3() -> Unit raise {
  thm_store.set("projective", @define.define_(@term_syntax.parse_term("(projective : (Ring[A], (A, A), (A, A, A)) -> Bool)((f : Ring[A]), ((x : A), (y : A)), ((X : A), (Y : A), (Z : A))) == (IN(x, ring_carrier(f)) && IN(y, ring_carrier(f)) && IN(X, ring_carrier(f)) && IN(Y, ring_carrier(f)) && IN(Z, ring_carrier(f)) && !(Z == ring_0(f)) && ring_div(f, X, Z) == x && ring_div(f, Y, Z) == y)")))
}

///|
/// PROJECTIVE_ALT
fn step_4() -> Unit raise {
  let t5 = @simp.asm_rewrite_tac(@list.List([]))
  let t4 = @simp.rewrite_tac(@list.List([thm_store.get("projective")]))
  let t6 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4), @tactics.eq_tac), @tactics.strip_tac), t5), @ringtheory.field_tac)
  thm_store.set("PROJECTIVE_ALT", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ x : A, ∀ y : A, ∀ X : A, ∀ Y : A, ∀ Z : A, field(f) → projective(f, (x, y), (X, Y, Z)) == (IN(x, ring_carrier(f)) && IN(y, ring_carrier(f)) && IN(X, ring_carrier(f)) && IN(Y, ring_carrier(f)) && IN(Z, ring_carrier(f)) && !(Z == ring_0(f)) && ring_mul(f, x, Z) == X && ring_mul(f, y, Z) == Y)"), t6))
}

///|
/// PROJECTIVE_EXPROJECTIVE
fn step_5() -> Unit raise {
  let t10 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t9 = @tactics.repeat_tac(@tactics.strip_tac)
  let t8 = @simp.asm_rewrite_tac(@list.List([]))
  let t7 = @simp.simp_tac(@list.List([thm_store.get("projective"), thm_store.get("exprojective")]))
  let t11 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t7), @tactics.eq_tac), @tactics.strip_tac), t8), t9), t10), @ringtheory.field_tac)
  thm_store.set("PROJECTIVE_EXPROJECTIVE", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ x : A, ∀ y : A, ∀ X : A, ∀ Y : A, ∀ Z : A, field(f) → projective(f, (x, y), (X, Y, Z)) == exprojective(f, (x, y), (X, Y, Z, ring_div(f, ring_mul(f, X, Y), Z)))"), t11))
}

///|
/// EXPROJECTIVE_PROJECTIVE
fn step_6() -> Unit raise {
  let t15 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t14 = @tactics.repeat_tac(@tactics.strip_tac)
  let t13 = @simp.asm_rewrite_tac(@list.List([]))
  let t12 = @simp.simp_tac(@list.List([thm_store.get("projective"), thm_store.get("exprojective")]))
  let t16 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t12), @tactics.eq_tac), @tactics.strip_tac), t13), t14), t15), @ringtheory.field_tac)
  thm_store.set("EXPROJECTIVE_PROJECTIVE", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ x : A, ∀ y : A, ∀ X : A, ∀ Y : A, ∀ Z : A, ∀ W : A, field(f) → exprojective(f, (x, y), (X, Y, Z, W)) == (projective(f, (x, y), (X, Y, Z)) && ring_div(f, ring_mul(f, X, Y), Z) == W)"), t16))
}

///|
/// EXPROJECTIVE_PROJECTIVE_ALT
fn step_7() -> Unit raise {
  let t20 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t19 = @tactics.repeat_tac(@tactics.strip_tac)
  let t18 = @simp.asm_rewrite_tac(@list.List([]))
  let t17 = @simp.simp_tac(@list.List([thm_store.get("projective"), thm_store.get("exprojective")]))
  let t21 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t17), @tactics.eq_tac), @tactics.strip_tac), t18), t19), t20), @ringtheory.field_tac)
  thm_store.set("EXPROJECTIVE_PROJECTIVE_ALT", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ x : A, ∀ y : A, ∀ X : A, ∀ Y : A, ∀ Z : A, ∀ W : A, field(f) → exprojective(f, (x, y), (X, Y, Z, W)) == (projective(f, (x, y), (X, Y, Z)) && IN(W, ring_carrier(f)) && ring_mul(f, X, Y) == ring_mul(f, W, Z))"), t21))
}

///|
/// edwards_excurve
fn step_8() -> Unit raise {
  thm_store.set("edwards_excurve", @define.define_(@term_syntax.parse_term("(edwards_excurve : ((Ring[_], _, _), (_, _, _, _)) -> Bool)(((f : Ring[_]), (a : _), (d : _)), ((X : _), (Y : _), (Z : _), (W : _))) == (IN(X, ring_carrier(f)) && IN(Y, ring_carrier(f)) && IN(Z, ring_carrier(f)) && IN(W, ring_carrier(f)) && !(Z == ring_0(f)) && ring_add(f, ring_mul(f, a, ring_pow(f, X, 2)), ring_pow(f, Y, 2)) == ring_add(f, ring_pow(f, Z, 2), ring_mul(f, d, ring_pow(f, W, 2))))")))
}

///|
/// EDWARDS_EXCURVE
fn step_9() -> Unit raise {
  let t23 = @simp.asm_rewrite_tac(@list.List([]))
  let t22 = @tactics.repeat_tac(@tactics.strip_tac)
  let t24 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@pair.thm("FORALL_PAIR_THM"), thm_store.get("exprojective"), @edwards.thm("edwards_curve"), thm_store.get("edwards_excurve")])), t22), t23), @ringtheory.field_tac)
  thm_store.set("EDWARDS_EXCURVE", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ d : A, ∀ p : (A, A), ∀ Q : (A, A, A, A), field(f) && IN(a, ring_carrier(f)) && IN(d, ring_carrier(f)) && exprojective(f, p, Q) → edwards_curve((f, a, d), p) == edwards_excurve((f, a, d), Q)"), t24))
}

///|
/// edwards_pcurve
fn step_10() -> Unit raise {
  thm_store.set("edwards_pcurve", @define.define_(@term_syntax.parse_term("(edwards_pcurve : ((Ring[_], _, _), (_, _, _)) -> Bool)(((f : Ring[_]), (a : _), (d : _)), ((X : _), (Y : _), (Z : _))) == (IN(X, ring_carrier(f)) && IN(Y, ring_carrier(f)) && IN(Z, ring_carrier(f)) && !(Z == ring_0(f)) && ring_mul(f, ring_pow(f, Z, 2), ring_add(f, ring_mul(f, a, ring_pow(f, X, 2)), ring_pow(f, Y, 2))) == ring_add(f, ring_pow(f, Z, 4), ring_mul(f, d, ring_mul(f, ring_pow(f, X, 2), ring_pow(f, Y, 2)))))")))
}

///|
/// EDWARDS_PCURVE
fn step_11() -> Unit raise {
  let t26 = @simp.asm_rewrite_tac(@list.List([]))
  let t25 = @tactics.repeat_tac(@tactics.strip_tac)
  let t27 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@pair.thm("FORALL_PAIR_THM"), thm_store.get("projective"), @edwards.thm("edwards_curve"), thm_store.get("edwards_pcurve")])), t25), t26), @ringtheory.field_tac)
  thm_store.set("EDWARDS_PCURVE", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ d : A, ∀ p : (A, A), ∀ Q : (A, A, A), field(f) && IN(a, ring_carrier(f)) && IN(d, ring_carrier(f)) && projective(f, p, Q) → edwards_curve((f, a, d), p) == edwards_pcurve((f, a, d), Q)"), t27))
}

///|
/// edwards_exprojadd
fn step_12() -> Unit raise {
  thm_store.set("edwards_exprojadd", @define.define_(@term_syntax.parse_term("(edwards_exprojadd : ((Ring[A], A, A), (A, A, A, A), (A, A, A, A)) -> (A, A, A, A))(((f : Ring[A]), (a : A), (d : A)), ((X1 : A), (Y1 : A), (Z1 : A), (T1 : A)), ((X2 : A), (Y2 : A), (Z2 : A), (T2 : A))) == (ring_mul(f, ring_add(f, ring_mul(f, X1, Y2), ring_mul(f, Y1, X2)), ring_sub(f, ring_mul(f, Z1, Z2), ring_mul(f, d, ring_mul(f, T1, T2)))), ring_mul(f, ring_sub(f, ring_mul(f, Y1, Y2), ring_mul(f, a, ring_mul(f, X1, X2))), ring_add(f, ring_mul(f, Z1, Z2), ring_mul(f, d, ring_mul(f, T1, T2)))), ring_mul(f, ring_sub(f, ring_mul(f, Z1, Z2), ring_mul(f, d, ring_mul(f, T1, T2))), ring_add(f, ring_mul(f, Z1, Z2), ring_mul(f, d, ring_mul(f, T1, T2)))), ring_mul(f, ring_sub(f, ring_mul(f, Y1, Y2), ring_mul(f, a, ring_mul(f, X1, X2))), ring_add(f, ring_mul(f, X1, Y2), ring_mul(f, Y1, X2))))")))
}

///|
/// EDWARDS_EXPROJADD
fn step_13() -> Unit raise {
  let t54 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x53 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x47 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x44 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s45 = @tactics.subst_all_tac(x44)
        fn(x46 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s45(x46)
        }
      })(@equal.sym(x47))
    })(((x52 : @kernel.Thm) => @lib.check(fn(x51 : @kernel.Thm) -> Bool raise {
      (fn(x49 : @kernel.Term) -> Bool raise {
        (fn(x48 : @kernel.Term) -> Bool {
          @kernel.is_var(x48)
        })(@kernel.rand(x49))
      })((fn(x50 : @kernel.Thm) -> @kernel.Term {
        @kernel.concl(x50)
      })(x51))
    }, x52))(x53))
  }))
  let t42 = @tactics.repeat_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@ringtheory.ring_carrier_tac, @tactics.all_tac])))
  let t41 = @simp.asm_rewrite_tac(@list.List([@edwards.thm("edwards_curve")]))
  let t34 = @term_syntax.parse_term("(y2 : A)")
  let t35 = @term_syntax.parse_term("(x2 : A)")
  let t36 = @term_syntax.parse_term("(y1 : A)")
  let t37 = @term_syntax.parse_term("(x1 : A)")
  let t38 = @term_syntax.parse_term("(d : A)")
  let t39 = @term_syntax.parse_term("(a : A)")
  let t40 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : Ring[A])"), t39, t38, t37, t36, t35, t34]), @edwards.thm("EDWARDS_NONSINGULAR_DENOMINATORS")))
  let t33 = @simp.rewrite_tac(@list.List([thm_store.get("exprojective"), @edwards.thm("edwards_curve")]))
  let t32 = @tactics.pop_assum(fn(x29 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s30 = @tactics.mp_tac(x29)
    fn(x31 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s30(x31)
    }
  })
  let t28 = @simp.asm_simp_tac(@list.List([thm_store.get("EXPROJECTIVE_ALT"), @edwards.thm("edwards_add"), thm_store.get("edwards_exprojadd")]))
  let t56 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t28), t32), t33), @tactics.strip_tac), t40), t41), @tactics.strip_tac), t42), fn(x43 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    @ringtheory.ring_pull_div_tac(x43.0, x43.1)
  }), t54), fn(x55 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    @ringtheory.ring_pull_div_tac(x55.0, x55.1)
  }), @ringtheory.field_tac)
  thm_store.set("EDWARDS_EXPROJADD", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ d : A, ∀ x1 : A, ∀ y1 : A, ∀ X1 : A, ∀ Y1 : A, ∀ Z1 : A, ∀ T1 : A, ∀ x2 : A, ∀ y2 : A, ∀ X2 : A, ∀ Y2 : A, ∀ Z2 : A, ∀ T2 : A, field(f) && IN(a, ring_carrier(f)) && IN(d, ring_carrier(f)) && edwards_nonsingular((f, a, d)) && edwards_curve((f, a, d), (x1, y1)) && edwards_curve((f, a, d), (x2, y2)) && exprojective(f, (x1, y1), (X1, Y1, Z1, T1)) && exprojective(f, (x2, y2), (X2, Y2, Z2, T2)) → exprojective(f, edwards_add((f, a, d), (x1, y1), (x2, y2)), edwards_exprojadd((f, a, d), (X1, Y1, Z1, T1), (X2, Y2, Z2, T2)))"), t56))
}

///|
/// edwards_exprojadd4
fn step_14() -> Unit raise {
  thm_store.set("edwards_exprojadd4", @define.define_(@term_syntax.parse_term("(edwards_exprojadd4 : ((Ring[A], A, A), (A, A, A, A), (A, A, A, A)) -> (A, A, A, A))(((f : Ring[A]), (a : A), (d : A)), ((X1 : A), (Y1 : A), (Z1 : A), (T1 : A)), ((X2 : A), (Y2 : A), (Z2 : A), (T2 : A))) == LET(fn { (X3, Y3, Z3, T3) => LET_END((ring_mul(f, ring_of_num(f, 4), X3), ring_mul(f, ring_of_num(f, 4), Y3), ring_mul(f, ring_of_num(f, 4), Z3), ring_mul(f, ring_of_num(f, 4), T3))) }, edwards_exprojadd((f, a, d), (X1, Y1, Z1, T1), (X2, Y2, Z2, T2)))")))
}

///|
/// EDWARDS_EXPROJADD4
fn step_15() -> Unit raise {
  let t84 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x83 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x77 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x74 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s75 = @tactics.subst_all_tac(x74)
        fn(x76 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s75(x76)
        }
      })(@equal.sym(x77))
    })(((x82 : @kernel.Thm) => @lib.check(fn(x81 : @kernel.Thm) -> Bool raise {
      (fn(x79 : @kernel.Term) -> Bool raise {
        (fn(x78 : @kernel.Term) -> Bool {
          @kernel.is_var(x78)
        })(@kernel.rand(x79))
      })((fn(x80 : @kernel.Thm) -> @kernel.Term {
        @kernel.concl(x80)
      })(x81))
    }, x82))(x83))
  }))
  let t72 = @tactics.repeat_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@ringtheory.ring_carrier_tac, @tactics.all_tac])))
  let t71 = @simp.asm_rewrite_tac(@list.List([@edwards.thm("edwards_curve")]))
  let t64 = @term_syntax.parse_term("(y2 : A)")
  let t65 = @term_syntax.parse_term("(x2 : A)")
  let t66 = @term_syntax.parse_term("(y1 : A)")
  let t67 = @term_syntax.parse_term("(x1 : A)")
  let t68 = @term_syntax.parse_term("(d : A)")
  let t69 = @term_syntax.parse_term("(a : A)")
  let t70 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : Ring[A])"), t69, t68, t67, t66, t65, t64]), @edwards.thm("EDWARDS_NONSINGULAR_DENOMINATORS")))
  let t63 = @simp.rewrite_tac(@list.List([thm_store.get("exprojective"), @edwards.thm("edwards_curve")]))
  let t62 = @tactics.pop_assum(fn(x59 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s60 = @tactics.mp_tac(x59)
    fn(x61 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s60(x61)
    }
  })
  let t58 = @simp.asm_simp_tac(@list.List([thm_store.get("EXPROJECTIVE_ALT"), @edwards.thm("edwards_add"), thm_store.get("edwards_exprojadd4"), thm_store.get("edwards_exprojadd"), @pair.thm("LET_DEF"), @pair.thm("LET_END_DEF")]))
  let t57 = @simp.rewrite_tac(@list.List([@misc.thm("FIELD_CHAR_NOT2")]))
  let t86 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t57), @tactics.disch_tac), t58), t62), t63), @tactics.strip_tac), t70), t71), @tactics.strip_tac), t72), fn(x73 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    @ringtheory.ring_pull_div_tac(x73.0, x73.1)
  }), t84), fn(x85 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    @ringtheory.ring_pull_div_tac(x85.0, x85.1)
  }), @ringtheory.field_tac), @misc.not_ring_char_divides_tac)
  thm_store.set("EDWARDS_EXPROJADD4", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ d : A, ∀ x1 : A, ∀ y1 : A, ∀ X1 : A, ∀ Y1 : A, ∀ Z1 : A, ∀ T1 : A, ∀ x2 : A, ∀ y2 : A, ∀ X2 : A, ∀ Y2 : A, ∀ Z2 : A, ∀ T2 : A, field(f) && !(ring_char(f) == 2) && IN(a, ring_carrier(f)) && IN(d, ring_carrier(f)) && edwards_nonsingular((f, a, d)) && edwards_curve((f, a, d), (x1, y1)) && edwards_curve((f, a, d), (x2, y2)) && exprojective(f, (x1, y1), (X1, Y1, Z1, T1)) && exprojective(f, (x2, y2), (X2, Y2, Z2, T2)) → exprojective(f, edwards_add((f, a, d), (x1, y1), (x2, y2)), edwards_exprojadd4((f, a, d), (X1, Y1, Z1, T1), (X2, Y2, Z2, T2)))"), t86))
}

///|
/// edwards_exprojaddn
fn step_16() -> Unit raise {
  thm_store.set("edwards_exprojaddn", @define.define_(@term_syntax.parse_term("(edwards_exprojaddn : ((Ring[A], A, A), (A, A, A, A), (A, A, A, A)) -> (A, A, A, A))(((f : Ring[A]), (a : A), (d : A)), ((X1 : A), (Y1 : A), (Z1 : A), (T1 : A)), ((X2 : A), (Y2 : A), (Z2 : A), (T2 : A))) == LET(fn { (X3, Y3, Z3, T3) => LET_END((ring_neg(f, X3), ring_neg(f, Y3), ring_neg(f, Z3), ring_neg(f, T3))) }, edwards_exprojadd((f, a, d), (X1, Y1, Z1, T1), (X2, Y2, Z2, T2)))")))
}

///|
/// EDWARDS_EXPROJADDN
fn step_17() -> Unit raise {
  let t113 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x112 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x106 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x103 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s104 = @tactics.subst_all_tac(x103)
        fn(x105 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s104(x105)
        }
      })(@equal.sym(x106))
    })(((x111 : @kernel.Thm) => @lib.check(fn(x110 : @kernel.Thm) -> Bool raise {
      (fn(x108 : @kernel.Term) -> Bool raise {
        (fn(x107 : @kernel.Term) -> Bool {
          @kernel.is_var(x107)
        })(@kernel.rand(x108))
      })((fn(x109 : @kernel.Thm) -> @kernel.Term {
        @kernel.concl(x109)
      })(x110))
    }, x111))(x112))
  }))
  let t101 = @tactics.repeat_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@ringtheory.ring_carrier_tac, @tactics.all_tac])))
  let t100 = @simp.asm_rewrite_tac(@list.List([@edwards.thm("edwards_curve")]))
  let t93 = @term_syntax.parse_term("(y2 : A)")
  let t94 = @term_syntax.parse_term("(x2 : A)")
  let t95 = @term_syntax.parse_term("(y1 : A)")
  let t96 = @term_syntax.parse_term("(x1 : A)")
  let t97 = @term_syntax.parse_term("(d : A)")
  let t98 = @term_syntax.parse_term("(a : A)")
  let t99 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : Ring[A])"), t98, t97, t96, t95, t94, t93]), @edwards.thm("EDWARDS_NONSINGULAR_DENOMINATORS")))
  let t92 = @simp.rewrite_tac(@list.List([thm_store.get("exprojective"), @edwards.thm("edwards_curve")]))
  let t91 = @tactics.pop_assum(fn(x88 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s89 = @tactics.mp_tac(x88)
    fn(x90 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s89(x90)
    }
  })
  let t87 = @simp.asm_simp_tac(@list.List([thm_store.get("EXPROJECTIVE_ALT"), @edwards.thm("edwards_add"), thm_store.get("edwards_exprojaddn"), thm_store.get("edwards_exprojadd"), @pair.thm("LET_DEF"), @pair.thm("LET_END_DEF")]))
  let t115 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t87), t91), t92), @tactics.strip_tac), t99), t100), @tactics.strip_tac), t101), fn(x102 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    @ringtheory.ring_pull_div_tac(x102.0, x102.1)
  }), t113), fn(x114 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    @ringtheory.ring_pull_div_tac(x114.0, x114.1)
  }), @ringtheory.field_tac), @misc.not_ring_char_divides_tac)
  thm_store.set("EDWARDS_EXPROJADDN", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ d : A, ∀ x1 : A, ∀ y1 : A, ∀ X1 : A, ∀ Y1 : A, ∀ Z1 : A, ∀ T1 : A, ∀ x2 : A, ∀ y2 : A, ∀ X2 : A, ∀ Y2 : A, ∀ Z2 : A, ∀ T2 : A, field(f) && IN(a, ring_carrier(f)) && IN(d, ring_carrier(f)) && edwards_nonsingular((f, a, d)) && edwards_curve((f, a, d), (x1, y1)) && edwards_curve((f, a, d), (x2, y2)) && exprojective(f, (x1, y1), (X1, Y1, Z1, T1)) && exprojective(f, (x2, y2), (X2, Y2, Z2, T2)) → exprojective(f, edwards_add((f, a, d), (x1, y1), (x2, y2)), edwards_exprojaddn((f, a, d), (X1, Y1, Z1, T1), (X2, Y2, Z2, T2)))"), t115))
}

///|
/// edwards_prexprojdouble
fn step_18() -> Unit raise {
  thm_store.set("edwards_prexprojdouble", @define.define_(@term_syntax.parse_term("(edwards_prexprojdouble : ((Ring[A], A, A), (A, A, A)) -> (A, A, A, A))(((f : Ring[A]), (a : A), (d : A)), ((X1 : A), (Y1 : A), (Z1 : A))) == (ring_mul(f, ring_of_num(f, 2), ring_mul(f, X1, ring_mul(f, Y1, ring_sub(f, ring_sub(f, ring_mul(f, ring_of_num(f, 2), ring_pow(f, Z1, 2)), ring_pow(f, Y1, 2)), ring_mul(f, a, ring_pow(f, X1, 2)))))), ring_mul(f, ring_add(f, ring_pow(f, Y1, 2), ring_mul(f, a, ring_pow(f, X1, 2))), ring_sub(f, ring_pow(f, Y1, 2), ring_mul(f, a, ring_pow(f, X1, 2)))), ring_mul(f, ring_add(f, ring_pow(f, Y1, 2), ring_mul(f, a, ring_pow(f, X1, 2))), ring_sub(f, ring_sub(f, ring_mul(f, ring_of_num(f, 2), ring_pow(f, Z1, 2)), ring_pow(f, Y1, 2)), ring_mul(f, a, ring_pow(f, X1, 2)))), ring_mul(f, ring_of_num(f, 2), ring_mul(f, X1, ring_mul(f, Y1, ring_sub(f, ring_pow(f, Y1, 2), ring_mul(f, a, ring_pow(f, X1, 2)))))))")))
}

///|
/// EDWARDS_PREXPROJDOUBLE_EXPROJADD
fn step_19() -> Unit raise {
  let t116 = @tactics.repeat_tac(@tactics.strip_tac)
  let t117 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@pair.thm("FORALL_PAIR_THM"), thm_store.get("exprojective"), @pair.thm("LET_DEF"), @pair.thm("LET_END_DEF"), thm_store.get("edwards_excurve"), thm_store.get("edwards_exprojadd"), thm_store.get("edwards_prexprojdouble"), @pair.thm("PAIR_EQ")])), t116), @ringtheory.field_tac)
  thm_store.set("EDWARDS_PREXPROJDOUBLE_EXPROJADD", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[_], ∀ a : _, ∀ d : _, ∀ X1 : _, ∀ Y1 : _, ∀ Z1 : _, ∀ T1 : _, field(f) && IN(a, ring_carrier(f)) && IN(d, ring_carrier(f)) && edwards_excurve((f, a, d), (X1, Y1, Z1, T1)) → edwards_prexprojdouble((f, a, d), (X1, Y1, Z1)) == edwards_exprojadd((f, a, d), (X1, Y1, Z1, T1), (X1, Y1, Z1, T1))"), t117))
}

///|
/// EDWARDS_PREXPROJDOUBLE
fn step_20() -> Unit raise {
  let t139 = @simp.asm_simp_tac(@list.List([thm_store.get("EDWARDS_EXPROJADD")]))
  let t134 = @term_syntax.parse_term("((X1 : A), (Y1 : A), (Z1 : A), (T1 : A))")
  let t135 = @term_syntax.parse_term("((x1 : A), (y1 : A))")
  let t136 = @term_syntax.parse_term("(d : A)")
  let t137 = @term_syntax.parse_term("(a : A)")
  let t138 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : Ring[A])"), t137, t136, t135, t134]), thm_store.get("EDWARDS_EXCURVE")))
  let t127 = @term_syntax.parse_term("(T1 : A)")
  let t128 = @term_syntax.parse_term("(Z1 : A)")
  let t129 = @term_syntax.parse_term("(Y1 : A)")
  let t130 = @term_syntax.parse_term("(X1 : A)")
  let t131 = @term_syntax.parse_term("(d : A)")
  let t132 = @term_syntax.parse_term("(a : A)")
  let t133 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : Ring[A])"), t132, t131, t130, t129, t128, t127]), thm_store.get("EDWARDS_PREXPROJDOUBLE_EXPROJADD")))
  let t126 = @simp.abbrev_tac(@term_syntax.parse_term("(T1 : A) == ring_div((f : Ring[A]), ring_mul(f, (X1 : A), (Y1 : A)), (Z1 : A))"))
  let t125 = @simp.asm_simp_tac(@list.List([thm_store.get("PROJECTIVE_EXPROJECTIVE")]))
  let t124 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(fn(x118 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s119 = @tactics.assume_tac(x118)
    fn(x120 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s119(x120)
    }
  }, fn(x121 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s122 = @tactics.mp_tac(x121)
    fn(x123 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s122(x123)
    }
  })))
  let t140 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t124), t125), t126), t133), t138), t139)
  thm_store.set("EDWARDS_PREXPROJDOUBLE", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ d : A, ∀ x1 : A, ∀ y1 : A, ∀ X1 : A, ∀ Y1 : A, ∀ Z1 : A, field(f) && IN(a, ring_carrier(f)) && IN(d, ring_carrier(f)) && edwards_nonsingular((f, a, d)) && edwards_curve((f, a, d), (x1, y1)) && projective(f, (x1, y1), (X1, Y1, Z1)) → exprojective(f, edwards_add((f, a, d), (x1, y1), (x1, y1)), edwards_prexprojdouble((f, a, d), (X1, Y1, Z1)))"), t140))
}

///|
/// edwards_exprojdouble
fn step_21() -> Unit raise {
  thm_store.set("edwards_exprojdouble", @define.define_(@term_syntax.parse_term("(edwards_exprojdouble : ((Ring[A], A, A), (A, A, A, A)) -> (A, A, A, A))(((f : Ring[A]), (a : A), (d : A)), ((X1 : A), (Y1 : A), (Z1 : A), (T1 : A))) == edwards_prexprojdouble((f, a, d), (X1, Y1, Z1))")))
}

///|
/// EDWARDS_EXPROJDOUBLE_EXPROJADD
fn step_22() -> Unit raise {
  let t141 = @tactics.repeat_tac(@tactics.strip_tac)
  let t142 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@pair.thm("FORALL_PAIR_THM"), thm_store.get("exprojective"), @pair.thm("LET_DEF"), @pair.thm("LET_END_DEF"), thm_store.get("edwards_excurve"), thm_store.get("edwards_exprojadd"), thm_store.get("edwards_exprojdouble"), thm_store.get("edwards_prexprojdouble"), @pair.thm("PAIR_EQ")])), t141), @ringtheory.field_tac)
  thm_store.set("EDWARDS_EXPROJDOUBLE_EXPROJADD", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[_], ∀ a : _, ∀ d : _, ∀ X1 : _, ∀ Y1 : _, ∀ Z1 : _, ∀ T1 : _, field(f) && IN(a, ring_carrier(f)) && IN(d, ring_carrier(f)) && edwards_excurve((f, a, d), (X1, Y1, Z1, T1)) → edwards_exprojdouble((f, a, d), (X1, Y1, Z1, T1)) == edwards_exprojadd((f, a, d), (X1, Y1, Z1, T1), (X1, Y1, Z1, T1))"), t142))
}

///|
/// EDWARDS_EXPROJDOUBLE
fn step_23() -> Unit raise {
  let t143 = @simp.simp_tac(@list.List([@theorems.thm("IMP_CONJ"), thm_store.get("EXPROJECTIVE_PROJECTIVE"), thm_store.get("edwards_exprojdouble"), thm_store.get("EDWARDS_PREXPROJDOUBLE")]))
  thm_store.set("EDWARDS_EXPROJDOUBLE", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ d : A, ∀ x1 : A, ∀ y1 : A, ∀ X1 : A, ∀ Y1 : A, ∀ Z1 : A, ∀ T1 : A, field(f) && IN(a, ring_carrier(f)) && IN(d, ring_carrier(f)) && edwards_nonsingular((f, a, d)) && edwards_curve((f, a, d), (x1, y1)) && exprojective(f, (x1, y1), (X1, Y1, Z1, T1)) → exprojective(f, edwards_add((f, a, d), (x1, y1), (x1, y1)), edwards_exprojdouble((f, a, d), (X1, Y1, Z1, T1)))"), t143))
}

///|
/// edwards_projdouble
fn step_24() -> Unit raise {
  thm_store.set("edwards_projdouble", @define.define_(@term_syntax.parse_term("(edwards_projdouble : ((Ring[A], A, A), (A, A, A)) -> (A, A, A))(((f : Ring[A]), (a : A), (d : A)), ((X1 : A), (Y1 : A), (Z1 : A))) == LET(GABS((f : ((A, A, A, A)) -> (A, A, A)) => ∀ X2 : A, ∀ Y2 : A, ∀ Z2 : A, ∀ T2 : A, GEQ(f((X2, Y2, Z2, T2)), LET_END((X2, Y2, Z2)))), edwards_prexprojdouble((f, a, d), (X1, Y1, Z1)))")))
}

///|
/// EDWARDS_PROJDOUBLE
fn step_25() -> Unit raise {
  let t151 = @simp.asm_simp_tac(@list.List([thm_store.get("EXPROJECTIVE_PROJECTIVE"), @edwards.thm("edwards_add")]))
  let t150 = @simp.rewrite_tac(@list.List([thm_store.get("edwards_projdouble"), thm_store.get("edwards_prexprojdouble"), @pair.thm("LET_DEF"), @pair.thm("LET_END_DEF")]))
  let t147 = @drule.match_mp(thm_store.get("EDWARDS_PREXPROJDOUBLE"))
  let t149 = @tactics.first_assum(fn(x148 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x144 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s145 = @tactics.mp_tac(x144)
      fn(x146 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s145(x146)
      }
    })(t147(x148))
  })
  let t152 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t149), t150), t151)
  thm_store.set("EDWARDS_PROJDOUBLE", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ d : A, ∀ x1 : A, ∀ y1 : A, ∀ X1 : A, ∀ Y1 : A, ∀ Z1 : A, field(f) && IN(a, ring_carrier(f)) && IN(d, ring_carrier(f)) && edwards_nonsingular((f, a, d)) && edwards_curve((f, a, d), (x1, y1)) && projective(f, (x1, y1), (X1, Y1, Z1)) → projective(f, edwards_add((f, a, d), (x1, y1), (x1, y1)), edwards_projdouble((f, a, d), (X1, Y1, Z1)))"), t152))
}

///|
/// edwards_prexprojdoublen
fn step_26() -> Unit raise {
  thm_store.set("edwards_prexprojdoublen", @define.define_(@term_syntax.parse_term("(edwards_prexprojdoublen : ((Ring[A], A, A), (A, A, A)) -> (A, A, A, A))(((f : Ring[A]), (a : A), (d : A)), ((X1 : A), (Y1 : A), (Z1 : A))) == LET(fn { (X3, Y3, Z3, T3) => LET_END((ring_neg(f, X3), ring_neg(f, Y3), ring_neg(f, Z3), ring_neg(f, T3))) }, edwards_prexprojdouble((f, a, d), (X1, Y1, Z1)))")))
}

///|
/// EDWARDS_PREXPROJDOUBLEN_EXPROJADDN
fn step_27() -> Unit raise {
  let t153 = @simp.asm_simp_tac(@list.List([@equal.gsym(thm_store.get("EDWARDS_PREXPROJDOUBLE_EXPROJADD"))]))
  let t154 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("edwards_prexprojdoublen"), thm_store.get("edwards_exprojaddn")])), t153)
  thm_store.set("EDWARDS_PREXPROJDOUBLEN_EXPROJADDN", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[_], ∀ a : _, ∀ d : _, ∀ X1 : _, ∀ Y1 : _, ∀ Z1 : _, ∀ T1 : _, field(f) && IN(a, ring_carrier(f)) && IN(d, ring_carrier(f)) && edwards_excurve((f, a, d), (X1, Y1, Z1, T1)) → edwards_prexprojdoublen((f, a, d), (X1, Y1, Z1)) == edwards_exprojaddn((f, a, d), (X1, Y1, Z1, T1), (X1, Y1, Z1, T1))"), t154))
}

///|
/// EDWARDS_PREXPROJDOUBLEN
fn step_28() -> Unit raise {
  let t176 = @simp.asm_simp_tac(@list.List([thm_store.get("EDWARDS_EXPROJADDN")]))
  let t171 = @term_syntax.parse_term("((X1 : A), (Y1 : A), (Z1 : A), (T1 : A))")
  let t172 = @term_syntax.parse_term("((x1 : A), (y1 : A))")
  let t173 = @term_syntax.parse_term("(d : A)")
  let t174 = @term_syntax.parse_term("(a : A)")
  let t175 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : Ring[A])"), t174, t173, t172, t171]), thm_store.get("EDWARDS_EXCURVE")))
  let t164 = @term_syntax.parse_term("(T1 : A)")
  let t165 = @term_syntax.parse_term("(Z1 : A)")
  let t166 = @term_syntax.parse_term("(Y1 : A)")
  let t167 = @term_syntax.parse_term("(X1 : A)")
  let t168 = @term_syntax.parse_term("(d : A)")
  let t169 = @term_syntax.parse_term("(a : A)")
  let t170 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : Ring[A])"), t169, t168, t167, t166, t165, t164]), thm_store.get("EDWARDS_PREXPROJDOUBLEN_EXPROJADDN")))
  let t163 = @simp.abbrev_tac(@term_syntax.parse_term("(T1 : A) == ring_div((f : Ring[A]), ring_mul(f, (X1 : A), (Y1 : A)), (Z1 : A))"))
  let t162 = @simp.asm_simp_tac(@list.List([thm_store.get("PROJECTIVE_EXPROJECTIVE")]))
  let t161 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(fn(x155 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s156 = @tactics.assume_tac(x155)
    fn(x157 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s156(x157)
    }
  }, fn(x158 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s159 = @tactics.mp_tac(x158)
    fn(x160 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s159(x160)
    }
  })))
  let t177 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t161), t162), t163), t170), t175), t176)
  thm_store.set("EDWARDS_PREXPROJDOUBLEN", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ d : A, ∀ x1 : A, ∀ y1 : A, ∀ X1 : A, ∀ Y1 : A, ∀ Z1 : A, field(f) && IN(a, ring_carrier(f)) && IN(d, ring_carrier(f)) && edwards_nonsingular((f, a, d)) && edwards_curve((f, a, d), (x1, y1)) && projective(f, (x1, y1), (X1, Y1, Z1)) → exprojective(f, edwards_add((f, a, d), (x1, y1), (x1, y1)), edwards_prexprojdoublen((f, a, d), (X1, Y1, Z1)))"), t177))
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
}

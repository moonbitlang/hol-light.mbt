// Translated from upstream EC/exprojective.ml; edit this file directly.

///|
/// exprojective
fn step_1() -> Unit raise {
  exprojective_c.set(@define.define_(@term_syntax.parse_term("(exprojective : (Ring[A], (A, A), (A, A, A, A)) -> Bool)((f : Ring[A]), ((x : A), (y : A)), ((X : A), (Y : A), (Z : A), (W : A))) == (IN(x, ring_carrier(f)) && IN(y, ring_carrier(f)) && IN(X, ring_carrier(f)) && IN(Y, ring_carrier(f)) && IN(W, ring_carrier(f)) && IN(Z, ring_carrier(f)) && !(Z == ring_0(f)) && ring_div(f, X, Z) == x && ring_div(f, Y, Z) == y && ring_div(f, W, Z) == ring_mul(f, x, y))")))
}

///|
let exprojective_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("exprojective")

///|
/// `exprojective`
pub fn exprojective() -> @kernel.Thm {
  exprojective_c.get()
}

///|
/// EXPROJECTIVE_ALT
fn step_2() -> Unit raise {
  let t2 = @simp.asm_rewrite_tac(@list.List([]))
  let t1 = @simp.rewrite_tac(@list.List([exprojective()]))
  let t3 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1), @tactics.eq_tac), @tactics.strip_tac), t2), @ringtheory.field_tac)
  exprojective_alt_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ x : A, ∀ y : A, ∀ X : A, ∀ Y : A, ∀ Z : A, ∀ W : A, field(f) → exprojective(f, (x, y), (X, Y, Z, W)) == (IN(x, ring_carrier(f)) && IN(y, ring_carrier(f)) && IN(X, ring_carrier(f)) && IN(Y, ring_carrier(f)) && IN(W, ring_carrier(f)) && IN(Z, ring_carrier(f)) && !(Z == ring_0(f)) && ring_mul(f, x, Z) == X && ring_mul(f, y, Z) == Y && ring_mul(f, W, Z) == ring_mul(f, X, Y))"), t3))
}

///|
let exprojective_alt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EXPROJECTIVE_ALT")

///|
/// `EXPROJECTIVE_ALT`
pub fn exprojective_alt() -> @kernel.Thm {
  exprojective_alt_c.get()
}

///|
/// projective
fn step_3() -> Unit raise {
  projective_c.set(@define.define_(@term_syntax.parse_term("(projective : (Ring[A], (A, A), (A, A, A)) -> Bool)((f : Ring[A]), ((x : A), (y : A)), ((X : A), (Y : A), (Z : A))) == (IN(x, ring_carrier(f)) && IN(y, ring_carrier(f)) && IN(X, ring_carrier(f)) && IN(Y, ring_carrier(f)) && IN(Z, ring_carrier(f)) && !(Z == ring_0(f)) && ring_div(f, X, Z) == x && ring_div(f, Y, Z) == y)")))
}

///|
let projective_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("projective")

///|
/// `projective`
pub fn projective() -> @kernel.Thm {
  projective_c.get()
}

///|
/// PROJECTIVE_ALT
fn step_4() -> Unit raise {
  let t5 = @simp.asm_rewrite_tac(@list.List([]))
  let t4 = @simp.rewrite_tac(@list.List([projective()]))
  let t6 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4), @tactics.eq_tac), @tactics.strip_tac), t5), @ringtheory.field_tac)
  projective_alt_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ x : A, ∀ y : A, ∀ X : A, ∀ Y : A, ∀ Z : A, field(f) → projective(f, (x, y), (X, Y, Z)) == (IN(x, ring_carrier(f)) && IN(y, ring_carrier(f)) && IN(X, ring_carrier(f)) && IN(Y, ring_carrier(f)) && IN(Z, ring_carrier(f)) && !(Z == ring_0(f)) && ring_mul(f, x, Z) == X && ring_mul(f, y, Z) == Y)"), t6))
}

///|
let projective_alt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROJECTIVE_ALT")

///|
/// `PROJECTIVE_ALT`
pub fn projective_alt() -> @kernel.Thm {
  projective_alt_c.get()
}

///|
/// PROJECTIVE_EXPROJECTIVE
fn step_5() -> Unit raise {
  let t10 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t9 = @tactics.repeat_tac(@tactics.strip_tac)
  let t8 = @simp.asm_rewrite_tac(@list.List([]))
  let t7 = @simp.simp_tac(@list.List([projective(), exprojective()]))
  let t11 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t7), @tactics.eq_tac), @tactics.strip_tac), t8), t9), t10), @ringtheory.field_tac)
  projective_exprojective_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ x : A, ∀ y : A, ∀ X : A, ∀ Y : A, ∀ Z : A, field(f) → projective(f, (x, y), (X, Y, Z)) == exprojective(f, (x, y), (X, Y, Z, ring_div(f, ring_mul(f, X, Y), Z)))"), t11))
}

///|
let projective_exprojective_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROJECTIVE_EXPROJECTIVE")

///|
/// `PROJECTIVE_EXPROJECTIVE`
pub fn projective_exprojective() -> @kernel.Thm {
  projective_exprojective_c.get()
}

///|
/// EXPROJECTIVE_PROJECTIVE
fn step_6() -> Unit raise {
  let t15 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t14 = @tactics.repeat_tac(@tactics.strip_tac)
  let t13 = @simp.asm_rewrite_tac(@list.List([]))
  let t12 = @simp.simp_tac(@list.List([projective(), exprojective()]))
  let t16 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t12), @tactics.eq_tac), @tactics.strip_tac), t13), t14), t15), @ringtheory.field_tac)
  exprojective_projective_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ x : A, ∀ y : A, ∀ X : A, ∀ Y : A, ∀ Z : A, ∀ W : A, field(f) → exprojective(f, (x, y), (X, Y, Z, W)) == (projective(f, (x, y), (X, Y, Z)) && ring_div(f, ring_mul(f, X, Y), Z) == W)"), t16))
}

///|
let exprojective_projective_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EXPROJECTIVE_PROJECTIVE")

///|
/// `EXPROJECTIVE_PROJECTIVE`
pub fn exprojective_projective() -> @kernel.Thm {
  exprojective_projective_c.get()
}

///|
/// EXPROJECTIVE_PROJECTIVE_ALT
fn step_7() -> Unit raise {
  let t20 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t19 = @tactics.repeat_tac(@tactics.strip_tac)
  let t18 = @simp.asm_rewrite_tac(@list.List([]))
  let t17 = @simp.simp_tac(@list.List([projective(), exprojective()]))
  let t21 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t17), @tactics.eq_tac), @tactics.strip_tac), t18), t19), t20), @ringtheory.field_tac)
  exprojective_projective_alt_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ x : A, ∀ y : A, ∀ X : A, ∀ Y : A, ∀ Z : A, ∀ W : A, field(f) → exprojective(f, (x, y), (X, Y, Z, W)) == (projective(f, (x, y), (X, Y, Z)) && IN(W, ring_carrier(f)) && ring_mul(f, X, Y) == ring_mul(f, W, Z))"), t21))
}

///|
let exprojective_projective_alt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EXPROJECTIVE_PROJECTIVE_ALT")

///|
/// `EXPROJECTIVE_PROJECTIVE_ALT`
pub fn exprojective_projective_alt() -> @kernel.Thm {
  exprojective_projective_alt_c.get()
}

///|
/// edwards_excurve
fn step_8() -> Unit raise {
  edwards_excurve_c.set(@define.define_(@term_syntax.parse_term("(edwards_excurve : ((Ring[_], _, _), (_, _, _, _)) -> Bool)(((f : Ring[_]), (a : _), (d : _)), ((X : _), (Y : _), (Z : _), (W : _))) == (IN(X, ring_carrier(f)) && IN(Y, ring_carrier(f)) && IN(Z, ring_carrier(f)) && IN(W, ring_carrier(f)) && !(Z == ring_0(f)) && ring_add(f, ring_mul(f, a, ring_pow(f, X, 2)), ring_pow(f, Y, 2)) == ring_add(f, ring_pow(f, Z, 2), ring_mul(f, d, ring_pow(f, W, 2))))")))
}

///|
let edwards_excurve_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("edwards_excurve")

///|
/// `edwards_excurve`
pub fn edwards_excurve() -> @kernel.Thm {
  edwards_excurve_c.get()
}

///|
/// EDWARDS_EXCURVE
fn step_9() -> Unit raise {
  let t23 = @simp.asm_rewrite_tac(@list.List([]))
  let t22 = @tactics.repeat_tac(@tactics.strip_tac)
  let t24 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@pair.forall_pair_thm(), exprojective(), @edwards.edwards_curve(), edwards_excurve()])), t22), t23), @ringtheory.field_tac)
  edwards_excurve_v1_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ d : A, ∀ p : (A, A), ∀ Q : (A, A, A, A), field(f) && IN(a, ring_carrier(f)) && IN(d, ring_carrier(f)) && exprojective(f, p, Q) → edwards_curve((f, a, d), p) == edwards_excurve((f, a, d), Q)"), t24))
}

///|
let edwards_excurve_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EDWARDS_EXCURVE")

///|
/// `EDWARDS_EXCURVE`
pub fn edwards_excurve_v1() -> @kernel.Thm {
  edwards_excurve_v1_c.get()
}

///|
/// edwards_pcurve
fn step_10() -> Unit raise {
  edwards_pcurve_c.set(@define.define_(@term_syntax.parse_term("(edwards_pcurve : ((Ring[_], _, _), (_, _, _)) -> Bool)(((f : Ring[_]), (a : _), (d : _)), ((X : _), (Y : _), (Z : _))) == (IN(X, ring_carrier(f)) && IN(Y, ring_carrier(f)) && IN(Z, ring_carrier(f)) && !(Z == ring_0(f)) && ring_mul(f, ring_pow(f, Z, 2), ring_add(f, ring_mul(f, a, ring_pow(f, X, 2)), ring_pow(f, Y, 2))) == ring_add(f, ring_pow(f, Z, 4), ring_mul(f, d, ring_mul(f, ring_pow(f, X, 2), ring_pow(f, Y, 2)))))")))
}

///|
let edwards_pcurve_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("edwards_pcurve")

///|
/// `edwards_pcurve`
pub fn edwards_pcurve() -> @kernel.Thm {
  edwards_pcurve_c.get()
}

///|
/// EDWARDS_PCURVE
fn step_11() -> Unit raise {
  let t26 = @simp.asm_rewrite_tac(@list.List([]))
  let t25 = @tactics.repeat_tac(@tactics.strip_tac)
  let t27 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@pair.forall_pair_thm(), projective(), @edwards.edwards_curve(), edwards_pcurve()])), t25), t26), @ringtheory.field_tac)
  edwards_pcurve_v1_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ d : A, ∀ p : (A, A), ∀ Q : (A, A, A), field(f) && IN(a, ring_carrier(f)) && IN(d, ring_carrier(f)) && projective(f, p, Q) → edwards_curve((f, a, d), p) == edwards_pcurve((f, a, d), Q)"), t27))
}

///|
let edwards_pcurve_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EDWARDS_PCURVE")

///|
/// `EDWARDS_PCURVE`
pub fn edwards_pcurve_v1() -> @kernel.Thm {
  edwards_pcurve_v1_c.get()
}

///|
/// edwards_exprojadd
fn step_12() -> Unit raise {
  edwards_exprojadd_c.set(@define.define_(@term_syntax.parse_term("(edwards_exprojadd : ((Ring[A], A, A), (A, A, A, A), (A, A, A, A)) -> (A, A, A, A))(((f : Ring[A]), (a : A), (d : A)), ((X1 : A), (Y1 : A), (Z1 : A), (T1 : A)), ((X2 : A), (Y2 : A), (Z2 : A), (T2 : A))) == (ring_mul(f, ring_add(f, ring_mul(f, X1, Y2), ring_mul(f, Y1, X2)), ring_sub(f, ring_mul(f, Z1, Z2), ring_mul(f, d, ring_mul(f, T1, T2)))), ring_mul(f, ring_sub(f, ring_mul(f, Y1, Y2), ring_mul(f, a, ring_mul(f, X1, X2))), ring_add(f, ring_mul(f, Z1, Z2), ring_mul(f, d, ring_mul(f, T1, T2)))), ring_mul(f, ring_sub(f, ring_mul(f, Z1, Z2), ring_mul(f, d, ring_mul(f, T1, T2))), ring_add(f, ring_mul(f, Z1, Z2), ring_mul(f, d, ring_mul(f, T1, T2)))), ring_mul(f, ring_sub(f, ring_mul(f, Y1, Y2), ring_mul(f, a, ring_mul(f, X1, X2))), ring_add(f, ring_mul(f, X1, Y2), ring_mul(f, Y1, X2))))")))
}

///|
let edwards_exprojadd_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("edwards_exprojadd")

///|
/// `edwards_exprojadd`
pub fn edwards_exprojadd() -> @kernel.Thm {
  edwards_exprojadd_c.get()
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
  let t41 = @simp.asm_rewrite_tac(@list.List([@edwards.edwards_curve()]))
  let t34 = @term_syntax.parse_term("(y2 : A)")
  let t35 = @term_syntax.parse_term("(x2 : A)")
  let t36 = @term_syntax.parse_term("(y1 : A)")
  let t37 = @term_syntax.parse_term("(x1 : A)")
  let t38 = @term_syntax.parse_term("(d : A)")
  let t39 = @term_syntax.parse_term("(a : A)")
  let t40 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : Ring[A])"), t39, t38, t37, t36, t35, t34]), @edwards.edwards_nonsingular_denominators()))
  let t33 = @simp.rewrite_tac(@list.List([exprojective(), @edwards.edwards_curve()]))
  let t32 = @tactics.pop_assum(fn(x29 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s30 = @tactics.mp_tac(x29)
    fn(x31 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s30(x31)
    }
  })
  let t28 = @simp.asm_simp_tac(@list.List([exprojective_alt(), @edwards.edwards_add(), edwards_exprojadd()]))
  let t56 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t28), t32), t33), @tactics.strip_tac), t40), t41), @tactics.strip_tac), t42), fn(x43 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    @ringtheory.ring_pull_div_tac(x43.0, x43.1)
  }), t54), fn(x55 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    @ringtheory.ring_pull_div_tac(x55.0, x55.1)
  }), @ringtheory.field_tac)
  edwards_exprojadd_v1_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ d : A, ∀ x1 : A, ∀ y1 : A, ∀ X1 : A, ∀ Y1 : A, ∀ Z1 : A, ∀ T1 : A, ∀ x2 : A, ∀ y2 : A, ∀ X2 : A, ∀ Y2 : A, ∀ Z2 : A, ∀ T2 : A, field(f) && IN(a, ring_carrier(f)) && IN(d, ring_carrier(f)) && edwards_nonsingular((f, a, d)) && edwards_curve((f, a, d), (x1, y1)) && edwards_curve((f, a, d), (x2, y2)) && exprojective(f, (x1, y1), (X1, Y1, Z1, T1)) && exprojective(f, (x2, y2), (X2, Y2, Z2, T2)) → exprojective(f, edwards_add((f, a, d), (x1, y1), (x2, y2)), edwards_exprojadd((f, a, d), (X1, Y1, Z1, T1), (X2, Y2, Z2, T2)))"), t56))
}

///|
let edwards_exprojadd_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EDWARDS_EXPROJADD")

///|
/// `EDWARDS_EXPROJADD`
pub fn edwards_exprojadd_v1() -> @kernel.Thm {
  edwards_exprojadd_v1_c.get()
}

///|
/// edwards_exprojadd4
fn step_14() -> Unit raise {
  edwards_exprojadd4_c.set(@define.define_(@term_syntax.parse_term("(edwards_exprojadd4 : ((Ring[A], A, A), (A, A, A, A), (A, A, A, A)) -> (A, A, A, A))(((f : Ring[A]), (a : A), (d : A)), ((X1 : A), (Y1 : A), (Z1 : A), (T1 : A)), ((X2 : A), (Y2 : A), (Z2 : A), (T2 : A))) == LET(fn { (X3, Y3, Z3, T3) => LET_END((ring_mul(f, ring_of_num(f, 4), X3), ring_mul(f, ring_of_num(f, 4), Y3), ring_mul(f, ring_of_num(f, 4), Z3), ring_mul(f, ring_of_num(f, 4), T3))) }, edwards_exprojadd((f, a, d), (X1, Y1, Z1, T1), (X2, Y2, Z2, T2)))")))
}

///|
let edwards_exprojadd4_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("edwards_exprojadd4")

///|
/// `edwards_exprojadd4`
pub fn edwards_exprojadd4() -> @kernel.Thm {
  edwards_exprojadd4_c.get()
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
  let t71 = @simp.asm_rewrite_tac(@list.List([@edwards.edwards_curve()]))
  let t64 = @term_syntax.parse_term("(y2 : A)")
  let t65 = @term_syntax.parse_term("(x2 : A)")
  let t66 = @term_syntax.parse_term("(y1 : A)")
  let t67 = @term_syntax.parse_term("(x1 : A)")
  let t68 = @term_syntax.parse_term("(d : A)")
  let t69 = @term_syntax.parse_term("(a : A)")
  let t70 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : Ring[A])"), t69, t68, t67, t66, t65, t64]), @edwards.edwards_nonsingular_denominators()))
  let t63 = @simp.rewrite_tac(@list.List([exprojective(), @edwards.edwards_curve()]))
  let t62 = @tactics.pop_assum(fn(x59 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s60 = @tactics.mp_tac(x59)
    fn(x61 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s60(x61)
    }
  })
  let t58 = @simp.asm_simp_tac(@list.List([exprojective_alt(), @edwards.edwards_add(), edwards_exprojadd4(), edwards_exprojadd(), @pair.let_def(), @pair.let_end_def()]))
  let t57 = @simp.rewrite_tac(@list.List([@misc.field_char_not2()]))
  let t86 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t57), @tactics.disch_tac), t58), t62), t63), @tactics.strip_tac), t70), t71), @tactics.strip_tac), t72), fn(x73 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    @ringtheory.ring_pull_div_tac(x73.0, x73.1)
  }), t84), fn(x85 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    @ringtheory.ring_pull_div_tac(x85.0, x85.1)
  }), @ringtheory.field_tac), @misc.not_ring_char_divides_tac)
  edwards_exprojadd4_v1_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ d : A, ∀ x1 : A, ∀ y1 : A, ∀ X1 : A, ∀ Y1 : A, ∀ Z1 : A, ∀ T1 : A, ∀ x2 : A, ∀ y2 : A, ∀ X2 : A, ∀ Y2 : A, ∀ Z2 : A, ∀ T2 : A, field(f) && !(ring_char(f) == 2) && IN(a, ring_carrier(f)) && IN(d, ring_carrier(f)) && edwards_nonsingular((f, a, d)) && edwards_curve((f, a, d), (x1, y1)) && edwards_curve((f, a, d), (x2, y2)) && exprojective(f, (x1, y1), (X1, Y1, Z1, T1)) && exprojective(f, (x2, y2), (X2, Y2, Z2, T2)) → exprojective(f, edwards_add((f, a, d), (x1, y1), (x2, y2)), edwards_exprojadd4((f, a, d), (X1, Y1, Z1, T1), (X2, Y2, Z2, T2)))"), t86))
}

///|
let edwards_exprojadd4_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EDWARDS_EXPROJADD4")

///|
/// `EDWARDS_EXPROJADD4`
pub fn edwards_exprojadd4_v1() -> @kernel.Thm {
  edwards_exprojadd4_v1_c.get()
}

///|
/// edwards_exprojaddn
fn step_16() -> Unit raise {
  edwards_exprojaddn_c.set(@define.define_(@term_syntax.parse_term("(edwards_exprojaddn : ((Ring[A], A, A), (A, A, A, A), (A, A, A, A)) -> (A, A, A, A))(((f : Ring[A]), (a : A), (d : A)), ((X1 : A), (Y1 : A), (Z1 : A), (T1 : A)), ((X2 : A), (Y2 : A), (Z2 : A), (T2 : A))) == LET(fn { (X3, Y3, Z3, T3) => LET_END((ring_neg(f, X3), ring_neg(f, Y3), ring_neg(f, Z3), ring_neg(f, T3))) }, edwards_exprojadd((f, a, d), (X1, Y1, Z1, T1), (X2, Y2, Z2, T2)))")))
}

///|
let edwards_exprojaddn_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("edwards_exprojaddn")

///|
/// `edwards_exprojaddn`
pub fn edwards_exprojaddn() -> @kernel.Thm {
  edwards_exprojaddn_c.get()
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
  let t100 = @simp.asm_rewrite_tac(@list.List([@edwards.edwards_curve()]))
  let t93 = @term_syntax.parse_term("(y2 : A)")
  let t94 = @term_syntax.parse_term("(x2 : A)")
  let t95 = @term_syntax.parse_term("(y1 : A)")
  let t96 = @term_syntax.parse_term("(x1 : A)")
  let t97 = @term_syntax.parse_term("(d : A)")
  let t98 = @term_syntax.parse_term("(a : A)")
  let t99 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : Ring[A])"), t98, t97, t96, t95, t94, t93]), @edwards.edwards_nonsingular_denominators()))
  let t92 = @simp.rewrite_tac(@list.List([exprojective(), @edwards.edwards_curve()]))
  let t91 = @tactics.pop_assum(fn(x88 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s89 = @tactics.mp_tac(x88)
    fn(x90 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s89(x90)
    }
  })
  let t87 = @simp.asm_simp_tac(@list.List([exprojective_alt(), @edwards.edwards_add(), edwards_exprojaddn(), edwards_exprojadd(), @pair.let_def(), @pair.let_end_def()]))
  let t115 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t87), t91), t92), @tactics.strip_tac), t99), t100), @tactics.strip_tac), t101), fn(x102 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    @ringtheory.ring_pull_div_tac(x102.0, x102.1)
  }), t113), fn(x114 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    @ringtheory.ring_pull_div_tac(x114.0, x114.1)
  }), @ringtheory.field_tac), @misc.not_ring_char_divides_tac)
  edwards_exprojaddn_v1_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ d : A, ∀ x1 : A, ∀ y1 : A, ∀ X1 : A, ∀ Y1 : A, ∀ Z1 : A, ∀ T1 : A, ∀ x2 : A, ∀ y2 : A, ∀ X2 : A, ∀ Y2 : A, ∀ Z2 : A, ∀ T2 : A, field(f) && IN(a, ring_carrier(f)) && IN(d, ring_carrier(f)) && edwards_nonsingular((f, a, d)) && edwards_curve((f, a, d), (x1, y1)) && edwards_curve((f, a, d), (x2, y2)) && exprojective(f, (x1, y1), (X1, Y1, Z1, T1)) && exprojective(f, (x2, y2), (X2, Y2, Z2, T2)) → exprojective(f, edwards_add((f, a, d), (x1, y1), (x2, y2)), edwards_exprojaddn((f, a, d), (X1, Y1, Z1, T1), (X2, Y2, Z2, T2)))"), t115))
}

///|
let edwards_exprojaddn_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EDWARDS_EXPROJADDN")

///|
/// `EDWARDS_EXPROJADDN`
pub fn edwards_exprojaddn_v1() -> @kernel.Thm {
  edwards_exprojaddn_v1_c.get()
}

///|
/// edwards_prexprojdouble
fn step_18() -> Unit raise {
  edwards_prexprojdouble_c.set(@define.define_(@term_syntax.parse_term("(edwards_prexprojdouble : ((Ring[A], A, A), (A, A, A)) -> (A, A, A, A))(((f : Ring[A]), (a : A), (d : A)), ((X1 : A), (Y1 : A), (Z1 : A))) == (ring_mul(f, ring_of_num(f, 2), ring_mul(f, X1, ring_mul(f, Y1, ring_sub(f, ring_sub(f, ring_mul(f, ring_of_num(f, 2), ring_pow(f, Z1, 2)), ring_pow(f, Y1, 2)), ring_mul(f, a, ring_pow(f, X1, 2)))))), ring_mul(f, ring_add(f, ring_pow(f, Y1, 2), ring_mul(f, a, ring_pow(f, X1, 2))), ring_sub(f, ring_pow(f, Y1, 2), ring_mul(f, a, ring_pow(f, X1, 2)))), ring_mul(f, ring_add(f, ring_pow(f, Y1, 2), ring_mul(f, a, ring_pow(f, X1, 2))), ring_sub(f, ring_sub(f, ring_mul(f, ring_of_num(f, 2), ring_pow(f, Z1, 2)), ring_pow(f, Y1, 2)), ring_mul(f, a, ring_pow(f, X1, 2)))), ring_mul(f, ring_of_num(f, 2), ring_mul(f, X1, ring_mul(f, Y1, ring_sub(f, ring_pow(f, Y1, 2), ring_mul(f, a, ring_pow(f, X1, 2)))))))")))
}

///|
let edwards_prexprojdouble_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("edwards_prexprojdouble")

///|
/// `edwards_prexprojdouble`
pub fn edwards_prexprojdouble() -> @kernel.Thm {
  edwards_prexprojdouble_c.get()
}

///|
/// EDWARDS_PREXPROJDOUBLE_EXPROJADD
fn step_19() -> Unit raise {
  let t116 = @tactics.repeat_tac(@tactics.strip_tac)
  let t117 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@pair.forall_pair_thm(), exprojective(), @pair.let_def(), @pair.let_end_def(), edwards_excurve(), edwards_exprojadd(), edwards_prexprojdouble(), @pair.pair_eq()])), t116), @ringtheory.field_tac)
  edwards_prexprojdouble_exprojadd_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[_], ∀ a : _, ∀ d : _, ∀ X1 : _, ∀ Y1 : _, ∀ Z1 : _, ∀ T1 : _, field(f) && IN(a, ring_carrier(f)) && IN(d, ring_carrier(f)) && edwards_excurve((f, a, d), (X1, Y1, Z1, T1)) → edwards_prexprojdouble((f, a, d), (X1, Y1, Z1)) == edwards_exprojadd((f, a, d), (X1, Y1, Z1, T1), (X1, Y1, Z1, T1))"), t117))
}

///|
let edwards_prexprojdouble_exprojadd_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EDWARDS_PREXPROJDOUBLE_EXPROJADD")

///|
/// `EDWARDS_PREXPROJDOUBLE_EXPROJADD`
pub fn edwards_prexprojdouble_exprojadd() -> @kernel.Thm {
  edwards_prexprojdouble_exprojadd_c.get()
}

///|
/// EDWARDS_PREXPROJDOUBLE
fn step_20() -> Unit raise {
  let t139 = @simp.asm_simp_tac(@list.List([edwards_exprojadd_v1()]))
  let t134 = @term_syntax.parse_term("((X1 : A), (Y1 : A), (Z1 : A), (T1 : A))")
  let t135 = @term_syntax.parse_term("((x1 : A), (y1 : A))")
  let t136 = @term_syntax.parse_term("(d : A)")
  let t137 = @term_syntax.parse_term("(a : A)")
  let t138 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : Ring[A])"), t137, t136, t135, t134]), edwards_excurve_v1()))
  let t127 = @term_syntax.parse_term("(T1 : A)")
  let t128 = @term_syntax.parse_term("(Z1 : A)")
  let t129 = @term_syntax.parse_term("(Y1 : A)")
  let t130 = @term_syntax.parse_term("(X1 : A)")
  let t131 = @term_syntax.parse_term("(d : A)")
  let t132 = @term_syntax.parse_term("(a : A)")
  let t133 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : Ring[A])"), t132, t131, t130, t129, t128, t127]), edwards_prexprojdouble_exprojadd()))
  let t126 = @simp.abbrev_tac(@term_syntax.parse_term("(T1 : A) == ring_div((f : Ring[A]), ring_mul(f, (X1 : A), (Y1 : A)), (Z1 : A))"))
  let t125 = @simp.asm_simp_tac(@list.List([projective_exprojective()]))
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
  edwards_prexprojdouble_v1_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ d : A, ∀ x1 : A, ∀ y1 : A, ∀ X1 : A, ∀ Y1 : A, ∀ Z1 : A, field(f) && IN(a, ring_carrier(f)) && IN(d, ring_carrier(f)) && edwards_nonsingular((f, a, d)) && edwards_curve((f, a, d), (x1, y1)) && projective(f, (x1, y1), (X1, Y1, Z1)) → exprojective(f, edwards_add((f, a, d), (x1, y1), (x1, y1)), edwards_prexprojdouble((f, a, d), (X1, Y1, Z1)))"), t140))
}

///|
let edwards_prexprojdouble_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EDWARDS_PREXPROJDOUBLE")

///|
/// `EDWARDS_PREXPROJDOUBLE`
pub fn edwards_prexprojdouble_v1() -> @kernel.Thm {
  edwards_prexprojdouble_v1_c.get()
}

///|
/// edwards_exprojdouble
fn step_21() -> Unit raise {
  edwards_exprojdouble_c.set(@define.define_(@term_syntax.parse_term("(edwards_exprojdouble : ((Ring[A], A, A), (A, A, A, A)) -> (A, A, A, A))(((f : Ring[A]), (a : A), (d : A)), ((X1 : A), (Y1 : A), (Z1 : A), (T1 : A))) == edwards_prexprojdouble((f, a, d), (X1, Y1, Z1))")))
}

///|
let edwards_exprojdouble_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("edwards_exprojdouble")

///|
/// `edwards_exprojdouble`
pub fn edwards_exprojdouble() -> @kernel.Thm {
  edwards_exprojdouble_c.get()
}

///|
/// EDWARDS_EXPROJDOUBLE_EXPROJADD
fn step_22() -> Unit raise {
  let t141 = @tactics.repeat_tac(@tactics.strip_tac)
  let t142 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@pair.forall_pair_thm(), exprojective(), @pair.let_def(), @pair.let_end_def(), edwards_excurve(), edwards_exprojadd(), edwards_exprojdouble(), edwards_prexprojdouble(), @pair.pair_eq()])), t141), @ringtheory.field_tac)
  edwards_exprojdouble_exprojadd_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[_], ∀ a : _, ∀ d : _, ∀ X1 : _, ∀ Y1 : _, ∀ Z1 : _, ∀ T1 : _, field(f) && IN(a, ring_carrier(f)) && IN(d, ring_carrier(f)) && edwards_excurve((f, a, d), (X1, Y1, Z1, T1)) → edwards_exprojdouble((f, a, d), (X1, Y1, Z1, T1)) == edwards_exprojadd((f, a, d), (X1, Y1, Z1, T1), (X1, Y1, Z1, T1))"), t142))
}

///|
let edwards_exprojdouble_exprojadd_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EDWARDS_EXPROJDOUBLE_EXPROJADD")

///|
/// `EDWARDS_EXPROJDOUBLE_EXPROJADD`
pub fn edwards_exprojdouble_exprojadd() -> @kernel.Thm {
  edwards_exprojdouble_exprojadd_c.get()
}

///|
/// EDWARDS_EXPROJDOUBLE
fn step_23() -> Unit raise {
  let t143 = @simp.simp_tac(@list.List([@theorems.imp_conj(), exprojective_projective(), edwards_exprojdouble(), edwards_prexprojdouble_v1()]))
  edwards_exprojdouble_v1_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ d : A, ∀ x1 : A, ∀ y1 : A, ∀ X1 : A, ∀ Y1 : A, ∀ Z1 : A, ∀ T1 : A, field(f) && IN(a, ring_carrier(f)) && IN(d, ring_carrier(f)) && edwards_nonsingular((f, a, d)) && edwards_curve((f, a, d), (x1, y1)) && exprojective(f, (x1, y1), (X1, Y1, Z1, T1)) → exprojective(f, edwards_add((f, a, d), (x1, y1), (x1, y1)), edwards_exprojdouble((f, a, d), (X1, Y1, Z1, T1)))"), t143))
}

///|
let edwards_exprojdouble_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EDWARDS_EXPROJDOUBLE")

///|
/// `EDWARDS_EXPROJDOUBLE`
pub fn edwards_exprojdouble_v1() -> @kernel.Thm {
  edwards_exprojdouble_v1_c.get()
}

///|
/// edwards_projdouble
fn step_24() -> Unit raise {
  edwards_projdouble_c.set(@define.define_(@term_syntax.parse_term("(edwards_projdouble : ((Ring[A], A, A), (A, A, A)) -> (A, A, A))(((f : Ring[A]), (a : A), (d : A)), ((X1 : A), (Y1 : A), (Z1 : A))) == LET(GABS((f : ((A, A, A, A)) -> (A, A, A)) => ∀ X2 : A, ∀ Y2 : A, ∀ Z2 : A, ∀ T2 : A, GEQ(f((X2, Y2, Z2, T2)), LET_END((X2, Y2, Z2)))), edwards_prexprojdouble((f, a, d), (X1, Y1, Z1)))")))
}

///|
let edwards_projdouble_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("edwards_projdouble")

///|
/// `edwards_projdouble`
pub fn edwards_projdouble() -> @kernel.Thm {
  edwards_projdouble_c.get()
}

///|
/// EDWARDS_PROJDOUBLE
fn step_25() -> Unit raise {
  let t151 = @simp.asm_simp_tac(@list.List([exprojective_projective(), @edwards.edwards_add()]))
  let t150 = @simp.rewrite_tac(@list.List([edwards_projdouble(), edwards_prexprojdouble(), @pair.let_def(), @pair.let_end_def()]))
  let t147 = @drule.match_mp(edwards_prexprojdouble_v1())
  let t149 = @tactics.first_assum(fn(x148 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x144 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s145 = @tactics.mp_tac(x144)
      fn(x146 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s145(x146)
      }
    })(t147(x148))
  })
  let t152 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t149), t150), t151)
  edwards_projdouble_v1_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ d : A, ∀ x1 : A, ∀ y1 : A, ∀ X1 : A, ∀ Y1 : A, ∀ Z1 : A, field(f) && IN(a, ring_carrier(f)) && IN(d, ring_carrier(f)) && edwards_nonsingular((f, a, d)) && edwards_curve((f, a, d), (x1, y1)) && projective(f, (x1, y1), (X1, Y1, Z1)) → projective(f, edwards_add((f, a, d), (x1, y1), (x1, y1)), edwards_projdouble((f, a, d), (X1, Y1, Z1)))"), t152))
}

///|
let edwards_projdouble_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EDWARDS_PROJDOUBLE")

///|
/// `EDWARDS_PROJDOUBLE`
pub fn edwards_projdouble_v1() -> @kernel.Thm {
  edwards_projdouble_v1_c.get()
}

///|
/// edwards_prexprojdoublen
fn step_26() -> Unit raise {
  edwards_prexprojdoublen_c.set(@define.define_(@term_syntax.parse_term("(edwards_prexprojdoublen : ((Ring[A], A, A), (A, A, A)) -> (A, A, A, A))(((f : Ring[A]), (a : A), (d : A)), ((X1 : A), (Y1 : A), (Z1 : A))) == LET(fn { (X3, Y3, Z3, T3) => LET_END((ring_neg(f, X3), ring_neg(f, Y3), ring_neg(f, Z3), ring_neg(f, T3))) }, edwards_prexprojdouble((f, a, d), (X1, Y1, Z1)))")))
}

///|
let edwards_prexprojdoublen_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("edwards_prexprojdoublen")

///|
/// `edwards_prexprojdoublen`
pub fn edwards_prexprojdoublen() -> @kernel.Thm {
  edwards_prexprojdoublen_c.get()
}

///|
/// EDWARDS_PREXPROJDOUBLEN_EXPROJADDN
fn step_27() -> Unit raise {
  let t153 = @simp.asm_simp_tac(@list.List([@equal.gsym(edwards_prexprojdouble_exprojadd())]))
  let t154 = @tactics.then_tac(@simp.rewrite_tac(@list.List([edwards_prexprojdoublen(), edwards_exprojaddn()])), t153)
  edwards_prexprojdoublen_exprojaddn_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[_], ∀ a : _, ∀ d : _, ∀ X1 : _, ∀ Y1 : _, ∀ Z1 : _, ∀ T1 : _, field(f) && IN(a, ring_carrier(f)) && IN(d, ring_carrier(f)) && edwards_excurve((f, a, d), (X1, Y1, Z1, T1)) → edwards_prexprojdoublen((f, a, d), (X1, Y1, Z1)) == edwards_exprojaddn((f, a, d), (X1, Y1, Z1, T1), (X1, Y1, Z1, T1))"), t154))
}

///|
let edwards_prexprojdoublen_exprojaddn_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EDWARDS_PREXPROJDOUBLEN_EXPROJADDN")

///|
/// `EDWARDS_PREXPROJDOUBLEN_EXPROJADDN`
pub fn edwards_prexprojdoublen_exprojaddn() -> @kernel.Thm {
  edwards_prexprojdoublen_exprojaddn_c.get()
}

///|
/// EDWARDS_PREXPROJDOUBLEN
fn step_28() -> Unit raise {
  let t176 = @simp.asm_simp_tac(@list.List([edwards_exprojaddn_v1()]))
  let t171 = @term_syntax.parse_term("((X1 : A), (Y1 : A), (Z1 : A), (T1 : A))")
  let t172 = @term_syntax.parse_term("((x1 : A), (y1 : A))")
  let t173 = @term_syntax.parse_term("(d : A)")
  let t174 = @term_syntax.parse_term("(a : A)")
  let t175 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : Ring[A])"), t174, t173, t172, t171]), edwards_excurve_v1()))
  let t164 = @term_syntax.parse_term("(T1 : A)")
  let t165 = @term_syntax.parse_term("(Z1 : A)")
  let t166 = @term_syntax.parse_term("(Y1 : A)")
  let t167 = @term_syntax.parse_term("(X1 : A)")
  let t168 = @term_syntax.parse_term("(d : A)")
  let t169 = @term_syntax.parse_term("(a : A)")
  let t170 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : Ring[A])"), t169, t168, t167, t166, t165, t164]), edwards_prexprojdoublen_exprojaddn()))
  let t163 = @simp.abbrev_tac(@term_syntax.parse_term("(T1 : A) == ring_div((f : Ring[A]), ring_mul(f, (X1 : A), (Y1 : A)), (Z1 : A))"))
  let t162 = @simp.asm_simp_tac(@list.List([projective_exprojective()]))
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
  edwards_prexprojdoublen_v1_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ d : A, ∀ x1 : A, ∀ y1 : A, ∀ X1 : A, ∀ Y1 : A, ∀ Z1 : A, field(f) && IN(a, ring_carrier(f)) && IN(d, ring_carrier(f)) && edwards_nonsingular((f, a, d)) && edwards_curve((f, a, d), (x1, y1)) && projective(f, (x1, y1), (X1, Y1, Z1)) → exprojective(f, edwards_add((f, a, d), (x1, y1), (x1, y1)), edwards_prexprojdoublen((f, a, d), (X1, Y1, Z1)))"), t177))
}

///|
let edwards_prexprojdoublen_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EDWARDS_PREXPROJDOUBLEN")

///|
/// `EDWARDS_PREXPROJDOUBLEN`
pub fn edwards_prexprojdoublen_v1() -> @kernel.Thm {
  edwards_prexprojdoublen_v1_c.get()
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

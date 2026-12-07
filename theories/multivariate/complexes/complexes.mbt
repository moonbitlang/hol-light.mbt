// Translated from upstream Multivariate/complexes.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Multivariate/complexes")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// Multivariate/complexes.ml:10
fn step_1() -> Unit raise {
  @preterm.new_type_abbrev("complex", @term_syntax.parse_type("Cart[Real, 2]"))
}

///|
/// `prioritize_complex`
pub fn prioritize_complex(x1 : Unit) -> Unit raise {
  let _ = x1
  @preterm.overload_interface("--", @term_syntax.parse_term("(op_minus_minus : (Cart[Real, 2]) -> Cart[Real, 2])"))
  @preterm.overload_interface("+", @term_syntax.parse_term("(op_plus : (Cart[Real, 2], Cart[Real, 2]) -> Cart[Real, 2])"))
  @preterm.overload_interface("-", @term_syntax.parse_term("(op_minus : (Cart[Real, 2], Cart[Real, 2]) -> Cart[Real, 2])"))
  @preterm.overload_interface("*", @term_syntax.parse_term("(complex_mul : (Cart[Real, 2], Cart[Real, 2]) -> Cart[Real, 2])"))
  @preterm.overload_interface("/", @term_syntax.parse_term("(complex_div : (Cart[Real, 2], Cart[Real, 2]) -> Cart[Real, 2])"))
  @preterm.overload_interface("pow", @term_syntax.parse_term("(complex_pow : (Cart[Real, 2], Num) -> Cart[Real, 2])"))
  @preterm.overload_interface("inv", @term_syntax.parse_term("(complex_inv : (Cart[Real, 2]) -> Cart[Real, 2])"))
}

///|
/// Multivariate/complexes.ml:21
fn step_2() -> Unit raise {
  prioritize_complex(())
}

///|
/// RE_DEF
fn step_3() -> Unit raise {
  thm_store.set("RE_DEF", @pair.new_definition(@term_syntax.parse_term("(Re : (Cart[Real, 2]) -> Real)((z : Cart[Real, 2])) == op_dollar(z, 1)")))
}

///|
/// IM_DEF
fn step_4() -> Unit raise {
  thm_store.set("IM_DEF", @pair.new_definition(@term_syntax.parse_term("(Im : (Cart[Real, 2]) -> Real)((z : Cart[Real, 2])) == op_dollar(z, 2)")))
}

///|
/// complex
fn step_5() -> Unit raise {
  thm_store.set("complex", @pair.new_definition(@term_syntax.parse_term("(complex : ((Real, Real)) -> Cart[Real, 2])(((x : Real), (y : Real))) == vector([x, y])")))
}

///|
/// CX_DEF
fn step_6() -> Unit raise {
  thm_store.set("CX_DEF", @pair.new_definition(@term_syntax.parse_term("(Cx : (Real) -> Cart[Real, 2])((a : Real)) == complex((a, real_of_num(0)))")))
}

///|
/// ii
fn step_7() -> Unit raise {
  thm_store.set("ii", @pair.new_definition(@term_syntax.parse_term("(ii : Cart[Real, 2]) == complex((real_of_num(0), real_of_num(1)))")))
}

///|
/// complex_mul
fn step_8() -> Unit raise {
  thm_store.set("complex_mul", @pair.new_definition(@term_syntax.parse_term("(complex_mul : (Cart[Real, 2], Cart[Real, 2]) -> Cart[Real, 2])((w : Cart[Real, 2]), (z : Cart[Real, 2])) == complex((Re(w) * Re(z) - Im(w) * Im(z), Re(w) * Im(z) + Im(w) * Re(z)))")))
}

///|
/// complex_inv
fn step_9() -> Unit raise {
  thm_store.set("complex_inv", @pair.new_definition(@term_syntax.parse_term("(complex_inv : (Cart[Real, 2]) -> Cart[Real, 2])((z : Cart[Real, 2])) == complex((Re(z) / (pow(Re(z), 2) + pow(Im(z), 2)), -Im(z) / (pow(Re(z), 2) + pow(Im(z), 2))))")))
}

///|
/// complex_div
fn step_10() -> Unit raise {
  thm_store.set("complex_div", @pair.new_definition(@term_syntax.parse_term("(complex_div : (Cart[Real, 2], Cart[Real, 2]) -> Cart[Real, 2])((w : Cart[Real, 2]), (z : Cart[Real, 2])) == complex_mul(w, complex_inv(z))")))
}

///|
/// complex_pow
fn step_11() -> Unit raise {
  thm_store.set("complex_pow", @define.define_(@term_syntax.parse_term("(complex_pow : (Cart[Real, 2], Num) -> Cart[Real, 2])((x : Cart[Real, 2]), 0) == Cx(real_of_num(1)) && (∀ n : Num, complex_pow(x, SUC(n)) == complex_mul(x, complex_pow(x, n)))")))
}

///|
/// RE
fn step_12() -> Unit raise {
  let t2 = @simp.rewrite_tac(@list.List([thm_store.get("RE_DEF"), thm_store.get("complex"), @vectors.thm("VECTOR_2")]))
  thm_store.set("RE", @tactics.prove(@term_syntax.parse_term("Re(complex(((x : Real), (y : Real)))) == x"), t2))
}

///|
/// IM
fn step_13() -> Unit raise {
  let t3 = @simp.rewrite_tac(@list.List([thm_store.get("IM_DEF"), thm_store.get("complex"), @vectors.thm("VECTOR_2")]))
  thm_store.set("IM", @tactics.prove(@term_syntax.parse_term("Im(complex(((x : Real), (y : Real)))) == y"), t3))
}

///|
/// COMPLEX_EQ
fn step_14() -> Unit raise {
  let t4 = @simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @vectors.thm("FORALL_2"), @cart.thm("DIMINDEX_2"), thm_store.get("RE_DEF"), thm_store.get("IM_DEF")]))
  thm_store.set("COMPLEX_EQ", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], (w == z) == (Re(w) == Re(z) && Im(w) == Im(z))"), t4))
}

///|
/// COMPLEX
fn step_15() -> Unit raise {
  let t5 = @simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_EQ"), thm_store.get("RE"), thm_store.get("IM")]))
  thm_store.set("COMPLEX", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], complex((Re(z), Im(z))) == z"), t5))
}

///|
/// COMPLEX_EQ_0
fn step_16() -> Unit raise {
  let t14 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POW_2"), @realarith.thm("REAL_LE_SQUARE"), @realarith.thm("REAL_ENTIRE")]))
  let t11 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, x + y == real_of_num(0) → real_of_num(0) <= x && real_of_num(0) <= y → x == real_of_num(0) && y == real_of_num(0)")))
  let t13 = @tactics.disch_then(fn(x12 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x8 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s9 = @tactics.mp_tac(x8)
      fn(x10 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s9(x10)
      }
    })(t11(x12))
  })
  let t7 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t6 = @simp.simp_tac(@list.List([]))
  let t15 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_EQ"), thm_store.get("CX_DEF"), thm_store.get("RE"), thm_store.get("IM")])), @tactics.eq_tac), t6), t7), t13), t14)
  thm_store.set("COMPLEX_EQ_0", @tactics.prove(@term_syntax.parse_term("((z : Cart[Real, 2]) == Cx(real_of_num(0))) == (pow(Re(z), 2) + pow(Im(z), 2) == real_of_num(0))"), t15))
}

///|
/// FORALL_COMPLEX
fn step_17() -> Unit raise {
  let t16 = @meson.meson_tac(@list.List([thm_store.get("COMPLEX")]))
  thm_store.set("FORALL_COMPLEX", @tactics.prove(@term_syntax.parse_term("(∀ z : Cart[Real, 2], (P : (Cart[Real, 2]) -> Bool)(z)) == (∀ x : Real, ∀ y : Real, P(complex((x, y))))"), t16))
}

///|
/// EXISTS_COMPLEX
fn step_18() -> Unit raise {
  let t17 = @meson.meson_tac(@list.List([thm_store.get("COMPLEX")]))
  thm_store.set("EXISTS_COMPLEX", @tactics.prove(@term_syntax.parse_term("(∃ z : Cart[Real, 2], (P : (Cart[Real, 2]) -> Bool)(z)) == (∃ x : Real, ∃ y : Real, P(complex((x, y))))"), t17))
}

///|
/// complex_neg
fn step_19() -> Unit raise {
  let t19 = @simp.simp_tac(@list.List([@vectors.thm("VECTOR_NEG_COMPONENT"), @cart.thm("DIMINDEX_2"), @calc_num.thm("ARITH")]))
  let t18 = @simp.rewrite_tac(@list.List([thm_store.get("RE_DEF"), thm_store.get("IM_DEF")]))
  let t20 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_EQ"), thm_store.get("RE"), thm_store.get("IM")])), t18), t19)
  thm_store.set("complex_neg", @tactics.prove(@term_syntax.parse_term("-(z : Cart[Real, 2]) == complex((-Re(z), -Im(z)))"), t20))
}

///|
/// complex_add
fn step_20() -> Unit raise {
  let t22 = @simp.simp_tac(@list.List([@vectors.thm("VECTOR_ADD_COMPONENT"), @cart.thm("DIMINDEX_2"), @calc_num.thm("ARITH")]))
  let t21 = @simp.rewrite_tac(@list.List([thm_store.get("RE_DEF"), thm_store.get("IM_DEF")]))
  let t23 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_EQ"), thm_store.get("RE"), thm_store.get("IM")])), t21), t22)
  thm_store.set("complex_add", @tactics.prove(@term_syntax.parse_term("(w : Cart[Real, 2]) + (z : Cart[Real, 2]) == complex((Re(w) + Re(z), Im(w) + Im(z)))"), t23))
}

///|
/// complex_sub
fn step_21() -> Unit raise {
  thm_store.set("complex_sub", @vectors.vector_arith(@term_syntax.parse_term("(w : Cart[Real, 2]) - (z : Cart[Real, 2]) == w + -z")))
}

///|
/// complex_norm
fn step_22() -> Unit raise {
  let t24 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.thm("vector_norm"), @vectors.thm("dot"), thm_store.get("RE_DEF"), thm_store.get("IM_DEF"), @vectors.thm("SUM_2"), @cart.thm("DIMINDEX_2")])), @tactics.ap_term_tac), @calc_rat.real_arith_tac)
  thm_store.set("complex_norm", @tactics.prove(@term_syntax.parse_term("norm((z : Cart[Real, 2])) == sqrt(pow(Re(z), 2) + pow(Im(z), 2))"), t24))
}

///|
/// COMPLEX_SQNORM
fn step_23() -> Unit raise {
  let t25 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.thm("NORM_POW_2"), @vectors.thm("dot"), thm_store.get("RE_DEF"), thm_store.get("IM_DEF"), @vectors.thm("SUM_2"), @cart.thm("DIMINDEX_2")])), @calc_rat.real_arith_tac)
  thm_store.set("COMPLEX_SQNORM", @tactics.prove(@term_syntax.parse_term("pow(norm((z : Cart[Real, 2])), 2) == pow(Re(z), 2) + pow(Im(z), 2)"), t25))
}

///|
/// SIMPLE_COMPLEX_ARITH_TAC
fn step_24() -> Unit raise {
  let t26 = @tactics.conv_tac(@calc_rat.real_field)
  simple_complex_arith_tac_c.set(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_EQ"), thm_store.get("RE"), thm_store.get("IM"), thm_store.get("CX_DEF"), thm_store.get("complex_add"), thm_store.get("complex_neg"), thm_store.get("complex_sub"), thm_store.get("complex_mul"), thm_store.get("complex_inv"), thm_store.get("complex_div")])), t26))
}

///|
let simple_complex_arith_tac_c : @lib.Cell[@tactics.Tactic] = @lib.Cell::new("SIMPLE_COMPLEX_ARITH_TAC")

///|
/// `SIMPLE_COMPLEX_ARITH_TAC`
pub fn simple_complex_arith_tac(x : @tactics.Goal) -> @tactics.Goalstate raise {
  (simple_complex_arith_tac_c.get())(x)
}

///|
/// `SIMPLE_COMPLEX_ARITH`
pub fn simple_complex_arith(x27 : @kernel.Term) -> @kernel.Thm raise {
  let tm = x27
  @tactics.prove(tm, simple_complex_arith_tac)
}

///|
/// COMPLEX_ADD_SYM
fn step_25() -> Unit raise {
  thm_store.set("COMPLEX_ADD_SYM", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], x + y == y + x"), simple_complex_arith_tac))
}

///|
/// COMPLEX_ADD_ASSOC
fn step_26() -> Unit raise {
  thm_store.set("COMPLEX_ADD_ASSOC", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], ∀ z : Cart[Real, 2], x + (y + z) == x + y + z"), simple_complex_arith_tac))
}

///|
/// COMPLEX_ADD_LID
fn step_27() -> Unit raise {
  thm_store.set("COMPLEX_ADD_LID", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], Cx(real_of_num(0)) + x == x"), simple_complex_arith_tac))
}

///|
/// COMPLEX_ADD_LINV
fn step_28() -> Unit raise {
  thm_store.set("COMPLEX_ADD_LINV", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], -x + x == Cx(real_of_num(0))"), simple_complex_arith_tac))
}

///|
/// COMPLEX_MUL_SYM
fn step_29() -> Unit raise {
  thm_store.set("COMPLEX_MUL_SYM", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], complex_mul(x, y) == complex_mul(y, x)"), simple_complex_arith_tac))
}

///|
/// COMPLEX_MUL_ASSOC
fn step_30() -> Unit raise {
  thm_store.set("COMPLEX_MUL_ASSOC", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], ∀ z : Cart[Real, 2], complex_mul(x, complex_mul(y, z)) == complex_mul(complex_mul(x, y), z)"), simple_complex_arith_tac))
}

///|
/// COMPLEX_MUL_LID
fn step_31() -> Unit raise {
  thm_store.set("COMPLEX_MUL_LID", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], complex_mul(Cx(real_of_num(1)), x) == x"), simple_complex_arith_tac))
}

///|
/// COMPLEX_ADD_LDISTRIB
fn step_32() -> Unit raise {
  thm_store.set("COMPLEX_ADD_LDISTRIB", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], ∀ z : Cart[Real, 2], complex_mul(x, y + z) == complex_mul(x, y) + complex_mul(x, z)"), simple_complex_arith_tac))
}

///|
/// COMPLEX_ADD_AC
fn step_33() -> Unit raise {
  thm_store.set("COMPLEX_ADD_AC", @tactics.prove(@term_syntax.parse_term("(m : Cart[Real, 2]) + (n : Cart[Real, 2]) == n + m && m + n + (p : Cart[Real, 2]) == m + (n + p) && m + (n + p) == n + (m + p)"), simple_complex_arith_tac))
}

///|
/// COMPLEX_MUL_AC
fn step_34() -> Unit raise {
  thm_store.set("COMPLEX_MUL_AC", @tactics.prove(@term_syntax.parse_term("complex_mul((m : Cart[Real, 2]), (n : Cart[Real, 2])) == complex_mul(n, m) && complex_mul(complex_mul(m, n), (p : Cart[Real, 2])) == complex_mul(m, complex_mul(n, p)) && complex_mul(m, complex_mul(n, p)) == complex_mul(n, complex_mul(m, p))"), simple_complex_arith_tac))
}

///|
/// COMPLEX_ADD_RID
fn step_35() -> Unit raise {
  thm_store.set("COMPLEX_ADD_RID", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], x + Cx(real_of_num(0)) == x"), simple_complex_arith_tac))
}

///|
/// COMPLEX_MUL_RID
fn step_36() -> Unit raise {
  thm_store.set("COMPLEX_MUL_RID", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], complex_mul(x, Cx(real_of_num(1))) == x"), simple_complex_arith_tac))
}

///|
/// COMPLEX_ADD_RINV
fn step_37() -> Unit raise {
  thm_store.set("COMPLEX_ADD_RINV", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], x + -x == Cx(real_of_num(0))"), simple_complex_arith_tac))
}

///|
/// COMPLEX_ADD_RDISTRIB
fn step_38() -> Unit raise {
  thm_store.set("COMPLEX_ADD_RDISTRIB", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], ∀ z : Cart[Real, 2], complex_mul(x + y, z) == complex_mul(x, z) + complex_mul(y, z)"), simple_complex_arith_tac))
}

///|
/// COMPLEX_EQ_ADD_LCANCEL
fn step_39() -> Unit raise {
  thm_store.set("COMPLEX_EQ_ADD_LCANCEL", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], ∀ z : Cart[Real, 2], (x + y == x + z) == (y == z)"), simple_complex_arith_tac))
}

///|
/// COMPLEX_EQ_ADD_RCANCEL
fn step_40() -> Unit raise {
  thm_store.set("COMPLEX_EQ_ADD_RCANCEL", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], ∀ z : Cart[Real, 2], (x + z == y + z) == (x == y)"), simple_complex_arith_tac))
}

///|
/// COMPLEX_MUL_RZERO
fn step_41() -> Unit raise {
  thm_store.set("COMPLEX_MUL_RZERO", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], complex_mul(x, Cx(real_of_num(0))) == Cx(real_of_num(0))"), simple_complex_arith_tac))
}

///|
/// COMPLEX_MUL_LZERO
fn step_42() -> Unit raise {
  thm_store.set("COMPLEX_MUL_LZERO", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], complex_mul(Cx(real_of_num(0)), x) == Cx(real_of_num(0))"), simple_complex_arith_tac))
}

///|
/// COMPLEX_NEG_NEG
fn step_43() -> Unit raise {
  thm_store.set("COMPLEX_NEG_NEG", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], --x == x"), simple_complex_arith_tac))
}

///|
/// COMPLEX_MUL_RNEG
fn step_44() -> Unit raise {
  thm_store.set("COMPLEX_MUL_RNEG", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], complex_mul(x, -y) == -complex_mul(x, y)"), simple_complex_arith_tac))
}

///|
/// COMPLEX_MUL_LNEG
fn step_45() -> Unit raise {
  thm_store.set("COMPLEX_MUL_LNEG", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], complex_mul(-x, y) == -complex_mul(x, y)"), simple_complex_arith_tac))
}

///|
/// COMPLEX_NEG_ADD
fn step_46() -> Unit raise {
  thm_store.set("COMPLEX_NEG_ADD", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], -(x + y) == -x + -y"), simple_complex_arith_tac))
}

///|
/// COMPLEX_NEG_0
fn step_47() -> Unit raise {
  thm_store.set("COMPLEX_NEG_0", @tactics.prove(@term_syntax.parse_term("-Cx(real_of_num(0)) == Cx(real_of_num(0))"), simple_complex_arith_tac))
}

///|
/// COMPLEX_EQ_ADD_LCANCEL_0
fn step_48() -> Unit raise {
  thm_store.set("COMPLEX_EQ_ADD_LCANCEL_0", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], (x + y == x) == (y == Cx(real_of_num(0)))"), simple_complex_arith_tac))
}

///|
/// COMPLEX_EQ_ADD_RCANCEL_0
fn step_49() -> Unit raise {
  thm_store.set("COMPLEX_EQ_ADD_RCANCEL_0", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], (x + y == y) == (x == Cx(real_of_num(0)))"), simple_complex_arith_tac))
}

///|
/// COMPLEX_LNEG_UNIQ
fn step_50() -> Unit raise {
  thm_store.set("COMPLEX_LNEG_UNIQ", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], (x + y == Cx(real_of_num(0))) == (x == -y)"), simple_complex_arith_tac))
}

///|
/// COMPLEX_RNEG_UNIQ
fn step_51() -> Unit raise {
  thm_store.set("COMPLEX_RNEG_UNIQ", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], (x + y == Cx(real_of_num(0))) == (y == -x)"), simple_complex_arith_tac))
}

///|
/// COMPLEX_NEG_LMUL
fn step_52() -> Unit raise {
  thm_store.set("COMPLEX_NEG_LMUL", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], -complex_mul(x, y) == complex_mul(-x, y)"), simple_complex_arith_tac))
}

///|
/// COMPLEX_NEG_RMUL
fn step_53() -> Unit raise {
  thm_store.set("COMPLEX_NEG_RMUL", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], -complex_mul(x, y) == complex_mul(x, -y)"), simple_complex_arith_tac))
}

///|
/// COMPLEX_NEG_MUL2
fn step_54() -> Unit raise {
  thm_store.set("COMPLEX_NEG_MUL2", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], complex_mul(-x, -y) == complex_mul(x, y)"), simple_complex_arith_tac))
}

///|
/// COMPLEX_SUB_ADD
fn step_55() -> Unit raise {
  thm_store.set("COMPLEX_SUB_ADD", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], x - y + y == x"), simple_complex_arith_tac))
}

///|
/// COMPLEX_SUB_ADD2
fn step_56() -> Unit raise {
  thm_store.set("COMPLEX_SUB_ADD2", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], y + (x - y) == x"), simple_complex_arith_tac))
}

///|
/// COMPLEX_SUB_REFL
fn step_57() -> Unit raise {
  thm_store.set("COMPLEX_SUB_REFL", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], x - x == Cx(real_of_num(0))"), simple_complex_arith_tac))
}

///|
/// COMPLEX_SUB_0
fn step_58() -> Unit raise {
  thm_store.set("COMPLEX_SUB_0", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], (x - y == Cx(real_of_num(0))) == (x == y)"), simple_complex_arith_tac))
}

///|
/// COMPLEX_NEG_EQ_0
fn step_59() -> Unit raise {
  thm_store.set("COMPLEX_NEG_EQ_0", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], (-x == Cx(real_of_num(0))) == (x == Cx(real_of_num(0)))"), simple_complex_arith_tac))
}

///|
/// COMPLEX_NEG_SUB
fn step_60() -> Unit raise {
  thm_store.set("COMPLEX_NEG_SUB", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], -(x - y) == y - x"), simple_complex_arith_tac))
}

///|
/// COMPLEX_ADD_SUB
fn step_61() -> Unit raise {
  thm_store.set("COMPLEX_ADD_SUB", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], x + y - x == y"), simple_complex_arith_tac))
}

///|
/// COMPLEX_NEG_EQ
fn step_62() -> Unit raise {
  thm_store.set("COMPLEX_NEG_EQ", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], (-x == y) == (x == -y)"), simple_complex_arith_tac))
}

///|
/// COMPLEX_NEG_MINUS1
fn step_63() -> Unit raise {
  thm_store.set("COMPLEX_NEG_MINUS1", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], -x == complex_mul(-Cx(real_of_num(1)), x)"), simple_complex_arith_tac))
}

///|
/// COMPLEX_SUB_SUB
fn step_64() -> Unit raise {
  thm_store.set("COMPLEX_SUB_SUB", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], x - y - x == -y"), simple_complex_arith_tac))
}

///|
/// COMPLEX_ADD2_SUB2
fn step_65() -> Unit raise {
  thm_store.set("COMPLEX_ADD2_SUB2", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, 2], ∀ b : Cart[Real, 2], ∀ c : Cart[Real, 2], ∀ d : Cart[Real, 2], a + b - (c + d) == a - c + (b - d)"), simple_complex_arith_tac))
}

///|
/// COMPLEX_SUB_LZERO
fn step_66() -> Unit raise {
  thm_store.set("COMPLEX_SUB_LZERO", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], Cx(real_of_num(0)) - x == -x"), simple_complex_arith_tac))
}

///|
/// COMPLEX_SUB_RZERO
fn step_67() -> Unit raise {
  thm_store.set("COMPLEX_SUB_RZERO", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], x - Cx(real_of_num(0)) == x"), simple_complex_arith_tac))
}

///|
/// COMPLEX_SUB_LNEG
fn step_68() -> Unit raise {
  thm_store.set("COMPLEX_SUB_LNEG", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], -x - y == -(x + y)"), simple_complex_arith_tac))
}

///|
/// COMPLEX_SUB_RNEG
fn step_69() -> Unit raise {
  thm_store.set("COMPLEX_SUB_RNEG", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], x - -y == x + y"), simple_complex_arith_tac))
}

///|
/// COMPLEX_SUB_NEG2
fn step_70() -> Unit raise {
  thm_store.set("COMPLEX_SUB_NEG2", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], -x - -y == y - x"), simple_complex_arith_tac))
}

///|
/// COMPLEX_SUB_TRIANGLE
fn step_71() -> Unit raise {
  thm_store.set("COMPLEX_SUB_TRIANGLE", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, 2], ∀ b : Cart[Real, 2], ∀ c : Cart[Real, 2], a - b + (b - c) == a - c"), simple_complex_arith_tac))
}

///|
/// COMPLEX_EQ_SUB_LADD
fn step_72() -> Unit raise {
  thm_store.set("COMPLEX_EQ_SUB_LADD", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], ∀ z : Cart[Real, 2], (x == y - z) == (x + z == y)"), simple_complex_arith_tac))
}

///|
/// COMPLEX_EQ_SUB_RADD
fn step_73() -> Unit raise {
  thm_store.set("COMPLEX_EQ_SUB_RADD", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], ∀ z : Cart[Real, 2], (x - y == z) == (x == z + y)"), simple_complex_arith_tac))
}

///|
/// COMPLEX_SUB_SUB2
fn step_74() -> Unit raise {
  thm_store.set("COMPLEX_SUB_SUB2", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], x - (x - y) == y"), simple_complex_arith_tac))
}

///|
/// COMPLEX_ADD_SUB2
fn step_75() -> Unit raise {
  thm_store.set("COMPLEX_ADD_SUB2", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], x - (x + y) == -y"), simple_complex_arith_tac))
}

///|
/// COMPLEX_DIFFSQ
fn step_76() -> Unit raise {
  thm_store.set("COMPLEX_DIFFSQ", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], complex_mul(x + y, x - y) == complex_mul(x, x) - complex_mul(y, y)"), simple_complex_arith_tac))
}

///|
/// COMPLEX_EQ_NEG2
fn step_77() -> Unit raise {
  thm_store.set("COMPLEX_EQ_NEG2", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], (-x == -y) == (x == y)"), simple_complex_arith_tac))
}

///|
/// COMPLEX_SUB_LDISTRIB
fn step_78() -> Unit raise {
  thm_store.set("COMPLEX_SUB_LDISTRIB", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], ∀ z : Cart[Real, 2], complex_mul(x, y - z) == complex_mul(x, y) - complex_mul(x, z)"), simple_complex_arith_tac))
}

///|
/// COMPLEX_SUB_RDISTRIB
fn step_79() -> Unit raise {
  thm_store.set("COMPLEX_SUB_RDISTRIB", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], ∀ z : Cart[Real, 2], complex_mul(x - y, z) == complex_mul(x, z) - complex_mul(y, z)"), simple_complex_arith_tac))
}

///|
/// COMPLEX_MUL_2
fn step_80() -> Unit raise {
  thm_store.set("COMPLEX_MUL_2", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], complex_mul(Cx(real_of_num(2)), x) == x + x"), simple_complex_arith_tac))
}

///|
/// II_NZ
fn step_81() -> Unit raise {
  let t28 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("ii")])), simple_complex_arith_tac)
  thm_store.set("II_NZ", @tactics.prove(@term_syntax.parse_term("!(ii == Cx(real_of_num(0)))"), t28))
}

///|
/// COMPLEX_MUL_LINV
fn step_82() -> Unit raise {
  let t29 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_EQ_0")])), simple_complex_arith_tac)
  thm_store.set("COMPLEX_MUL_LINV", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], !(z == Cx(real_of_num(0))) → complex_mul(complex_inv(z), z) == Cx(real_of_num(1))"), t29))
}

///|
/// COMPLEX_ENTIRE
fn step_83() -> Unit raise {
  let t30 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_EQ_0")])), simple_complex_arith_tac)
  thm_store.set("COMPLEX_ENTIRE", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], (complex_mul(x, y) == Cx(real_of_num(0))) == (x == Cx(real_of_num(0)) || y == Cx(real_of_num(0)))"), t30))
}

///|
/// COMPLEX_MUL_RINV
fn step_84() -> Unit raise {
  let t31 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_EQ_0")])), simple_complex_arith_tac)
  thm_store.set("COMPLEX_MUL_RINV", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], !(z == Cx(real_of_num(0))) → complex_mul(z, complex_inv(z)) == Cx(real_of_num(1))"), t31))
}

///|
/// COMPLEX_DIV_REFL
fn step_85() -> Unit raise {
  let t32 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_EQ_0")])), simple_complex_arith_tac)
  thm_store.set("COMPLEX_DIV_REFL", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], !(x == Cx(real_of_num(0))) → complex_div(x, x) == Cx(real_of_num(1))"), t32))
}

///|
/// COMPLEX_VEC_0
fn step_86() -> Unit raise {
  let t33 = @simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @vectors.thm("VEC_COMPONENT"), thm_store.get("CX_DEF"), thm_store.get("complex"), @cart.thm("DIMINDEX_2"), @vectors.thm("FORALL_2"), @vectors.thm("VECTOR_2")]))
  thm_store.set("COMPLEX_VEC_0", @tactics.prove(@term_syntax.parse_term("vec(0) == Cx(real_of_num(0))"), t33))
}

///|
/// COMPLEX_CMUL
fn step_87() -> Unit raise {
  let t34 = @tactics.then_tac(@simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @vectors.thm("VECTOR_MUL_COMPONENT"), thm_store.get("CX_DEF"), thm_store.get("complex"), thm_store.get("complex_mul"), @cart.thm("DIMINDEX_2"), @vectors.thm("FORALL_2"), thm_store.get("IM_DEF"), thm_store.get("RE_DEF"), @vectors.thm("VECTOR_2")])), @calc_rat.real_arith_tac)
  thm_store.set("COMPLEX_CMUL", @tactics.prove(@term_syntax.parse_term("∀ c : Real, ∀ x : Cart[Real, 2], op_pct(c, x) == complex_mul(Cx(c), x)"), t34))
}

///|
/// COMPLEX_POW_ADD
fn step_88() -> Unit raise {
  let t35 = @simp.asm_rewrite_tac(@list.List([@arith.thm("ADD_CLAUSES"), thm_store.get("complex_pow"), thm_store.get("COMPLEX_MUL_LID"), thm_store.get("COMPLEX_MUL_ASSOC")]))
  let t36 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @nums.induct_tac), t35)
  thm_store.set("COMPLEX_POW_ADD", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ m : Num, ∀ n : Num, complex_pow(x, m + n) == complex_mul(complex_pow(x, m), complex_pow(x, n))"), t36))
}

///|
/// COMPLEX_POW_POW
fn step_89() -> Unit raise {
  let t37 = @simp.asm_rewrite_tac(@list.List([thm_store.get("complex_pow"), @arith.thm("MULT_CLAUSES"), thm_store.get("COMPLEX_POW_ADD")]))
  let t38 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), @nums.induct_tac), t37)
  thm_store.set("COMPLEX_POW_POW", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ m : Num, ∀ n : Num, complex_pow(complex_pow(x, m), n) == complex_pow(x, m * n)"), t38))
}

///|
/// COMPLEX_POW_1
fn step_90() -> Unit raise {
  let t39 = @simp.rewrite_tac(@list.List([thm_store.get("complex_pow"), thm_store.get("COMPLEX_MUL_RID")]))
  let t40 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_num.num_conv(@term_syntax.parse_term("1"))])), t39)
  thm_store.set("COMPLEX_POW_1", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], complex_pow(x, 1) == x"), t40))
}

///|
/// COMPLEX_POW_2
fn step_91() -> Unit raise {
  let t41 = @simp.rewrite_tac(@list.List([thm_store.get("complex_pow"), thm_store.get("COMPLEX_POW_1")]))
  let t42 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_num.num_conv(@term_syntax.parse_term("2"))])), t41)
  thm_store.set("COMPLEX_POW_2", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], complex_pow(x, 2) == complex_mul(x, x)"), t42))
}

///|
/// COMPLEX_POW_NEG
fn step_92() -> Unit raise {
  let t45 = @simp.asm_rewrite_tac(@list.List([thm_store.get("COMPLEX_MUL_RNEG"), thm_store.get("COMPLEX_MUL_LNEG"), thm_store.get("COMPLEX_NEG_NEG")]))
  let t44 = @class.asm_cases_tac(@term_syntax.parse_term("EVEN((n : Num))"))
  let t43 = @simp.asm_rewrite_tac(@list.List([thm_store.get("complex_pow"), @arith.thm("EVEN")]))
  let t46 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @nums.induct_tac), t43), t44), t45)
  thm_store.set("COMPLEX_POW_NEG", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ n : Num, complex_pow(-x, n) == (if EVEN(n) { complex_pow(x, n) } else { -complex_pow(x, n) })"), t46))
}

///|
/// COMPLEX_POW_ONE
fn step_93() -> Unit raise {
  let t47 = @tactics.then_tac(@nums.induct_tac, @simp.asm_rewrite_tac(@list.List([thm_store.get("complex_pow"), thm_store.get("COMPLEX_MUL_LID")])))
  thm_store.set("COMPLEX_POW_ONE", @tactics.prove(@term_syntax.parse_term("∀ n : Num, complex_pow(Cx(real_of_num(1)), n) == Cx(real_of_num(1))"), t47))
}

///|
/// COMPLEX_POW_MUL
fn step_94() -> Unit raise {
  let t48 = @simp.asm_rewrite_tac(@list.List([thm_store.get("complex_pow"), thm_store.get("COMPLEX_MUL_LID"), thm_store.get("COMPLEX_MUL_AC")]))
  let t49 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), @nums.induct_tac), t48)
  thm_store.set("COMPLEX_POW_MUL", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], ∀ n : Num, complex_pow(complex_mul(x, y), n) == complex_mul(complex_pow(x, n), complex_pow(y, n))"), t49))
}

///|
/// COMPLEX_POW_II_2
fn step_95() -> Unit raise {
  let t50 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t51 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("ii"), thm_store.get("COMPLEX_POW_2"), thm_store.get("complex_mul"), thm_store.get("CX_DEF"), thm_store.get("RE"), thm_store.get("IM"), thm_store.get("complex_neg")])), t50)
  thm_store.set("COMPLEX_POW_II_2", @tactics.prove(@term_syntax.parse_term("complex_pow(ii, 2) == -Cx(real_of_num(1))"), t51))
}

///|
/// COMPLEX_POW_EQ_0
fn step_96() -> Unit raise {
  let t53 = @list.List([simple_complex_arith_tac, @tactics.conv_tac(@class.taut)])
  let t52 = @simp.asm_rewrite_tac(@list.List([@nums.thm("NOT_SUC"), thm_store.get("complex_pow"), thm_store.get("COMPLEX_ENTIRE")]))
  let t54 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @nums.induct_tac), t52), t53)
  thm_store.set("COMPLEX_POW_EQ_0", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ n : Num, (complex_pow(x, n) == Cx(real_of_num(0))) == (x == Cx(real_of_num(0)) && !(n == 0))"), t54))
}

///|
/// COMPLEX_POW_ZERO
fn step_97() -> Unit raise {
  let t55 = @tactics.then_tac(@nums.induct_tac, @simp.rewrite_tac(@list.List([thm_store.get("complex_pow"), thm_store.get("COMPLEX_MUL_LZERO"), @nums.thm("NOT_SUC")])))
  thm_store.set("COMPLEX_POW_ZERO", @tactics.prove(@term_syntax.parse_term("∀ n : Num, complex_pow(Cx(real_of_num(0)), n) == (if n == 0 { Cx(real_of_num(1)) } else { Cx(real_of_num(0)) })"), t55))
}

///|
/// CX_INJ
fn step_98() -> Unit raise {
  let t56 = @simp.rewrite_tac(@list.List([thm_store.get("CX_DEF"), thm_store.get("COMPLEX_EQ"), thm_store.get("RE"), thm_store.get("IM")]))
  thm_store.set("CX_INJ", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, (Cx(x) == Cx(y)) == (x == y)"), t56))
}

///|
/// CX_NEG
fn step_99() -> Unit raise {
  let t57 = @simp.rewrite_tac(@list.List([thm_store.get("CX_DEF"), thm_store.get("complex_neg"), thm_store.get("RE"), thm_store.get("IM"), @calc_int.thm("REAL_NEG_0")]))
  thm_store.set("CX_NEG", @tactics.prove(@term_syntax.parse_term("∀ x : Real, Cx(-x) == -Cx(x)"), t57))
}

///|
/// CX_ADD
fn step_100() -> Unit raise {
  let t58 = @simp.rewrite_tac(@list.List([thm_store.get("CX_DEF"), thm_store.get("complex_add"), thm_store.get("RE"), thm_store.get("IM"), @realax.thm("REAL_ADD_LID")]))
  thm_store.set("CX_ADD", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, Cx(x + y) == Cx(x) + Cx(y)"), t58))
}

///|
/// CX_SUB
fn step_101() -> Unit raise {
  let t59 = @simp.rewrite_tac(@list.List([thm_store.get("complex_sub"), @realax.thm("real_sub"), thm_store.get("CX_ADD"), thm_store.get("CX_NEG")]))
  thm_store.set("CX_SUB", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, Cx(x - y) == Cx(x) - Cx(y)"), t59))
}

///|
/// CX_INV
fn step_102() -> Unit raise {
  let t67 = @tactics.conv_tac(@calc_rat.real_field)
  let t66 = @tactics.pop_assum(fn(x63 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s64 = @tactics.mp_tac(x63)
    fn(x65 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s64(x65)
    }
  })
  let t62 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t61 = @simp.asm_rewrite_tac(@list.List([]))
  let t60 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Real) == real_of_num(0)"))
  let t68 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("CX_DEF"), thm_store.get("complex_inv"), thm_store.get("RE"), thm_store.get("IM"), thm_store.get("COMPLEX_EQ")]))), t60), t61), t62), t66), t67)
  thm_store.set("CX_INV", @tactics.prove(@term_syntax.parse_term("∀ x : Real, Cx(inv(x)) == complex_inv(Cx(x))"), t68))
}

///|
/// CX_MUL
fn step_103() -> Unit raise {
  let t69 = @simp.rewrite_tac(@list.List([@real.thm("REAL_SUB_RZERO"), @calc_int.thm("REAL_ADD_RID")]))
  let t70 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("CX_DEF"), thm_store.get("complex_mul"), thm_store.get("RE"), thm_store.get("IM"), @calc_int.thm("REAL_MUL_LZERO"), @calc_int.thm("REAL_MUL_RZERO")])), t69)
  thm_store.set("CX_MUL", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, Cx(x * y) == complex_mul(Cx(x), Cx(y))"), t70))
}

///|
/// CX_POW
fn step_104() -> Unit raise {
  let t71 = @simp.asm_rewrite_tac(@list.List([thm_store.get("complex_pow"), @realax.thm("real_pow"), thm_store.get("CX_MUL")]))
  let t72 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @nums.induct_tac), t71)
  thm_store.set("CX_POW", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ n : Num, Cx(pow(x, n)) == complex_pow(Cx(x), n)"), t72))
}

///|
/// CX_DIV
fn step_105() -> Unit raise {
  let t73 = @simp.rewrite_tac(@list.List([thm_store.get("complex_div"), @realax.thm("real_div"), thm_store.get("CX_MUL"), thm_store.get("CX_INV")]))
  thm_store.set("CX_DIV", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, Cx(x / y) == complex_div(Cx(x), Cx(y))"), t73))
}

///|
/// CX_ABS
fn step_106() -> Unit raise {
  let t75 = @simp.rewrite_tac(@list.List([@equal.gsym(@realarith.thm("REAL_POW_2")), @real.thm("POW_2_SQRT_ABS")]))
  let t74 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POW_2"), @calc_int.thm("REAL_MUL_LZERO"), @calc_int.thm("REAL_ADD_RID")]))
  let t76 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("CX_DEF"), thm_store.get("complex_norm"), thm_store.get("COMPLEX_EQ"), thm_store.get("RE"), thm_store.get("IM")])), t74), t75)
  thm_store.set("CX_ABS", @tactics.prove(@term_syntax.parse_term("∀ x : Real, Cx(abs(x)) == Cx(norm(Cx(x)))"), t76))
}

///|
/// COMPLEX_NORM_CX
fn step_107() -> Unit raise {
  let t77 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("CX_INJ")), thm_store.get("CX_ABS")]))
  thm_store.set("COMPLEX_NORM_CX", @tactics.prove(@term_syntax.parse_term("∀ x : Real, norm(Cx(x)) == abs(x)"), t77))
}

///|
/// DIST_CX
fn step_108() -> Unit raise {
  let t78 = @simp.rewrite_tac(@list.List([@vectors.thm("dist"), @equal.gsym(thm_store.get("CX_SUB")), thm_store.get("COMPLEX_NORM_CX")]))
  thm_store.set("DIST_CX", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, distance((Cx(x), Cx(y))) == abs(x - y)"), t78))
}

///|
/// RE_CX
fn step_109() -> Unit raise {
  let t79 = @simp.rewrite_tac(@list.List([thm_store.get("RE"), thm_store.get("CX_DEF")]))
  thm_store.set("RE_CX", @tactics.prove(@term_syntax.parse_term("∀ x : Real, Re(Cx(x)) == x"), t79))
}

///|
/// RE_NEG
fn step_110() -> Unit raise {
  let t80 = @simp.rewrite_tac(@list.List([thm_store.get("complex_neg"), thm_store.get("RE")]))
  thm_store.set("RE_NEG", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], Re(-x) == -Re(x)"), t80))
}

///|
/// RE_ADD
fn step_111() -> Unit raise {
  let t81 = @simp.rewrite_tac(@list.List([thm_store.get("complex_add"), thm_store.get("RE")]))
  thm_store.set("RE_ADD", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], Re(x + y) == Re(x) + Re(y)"), t81))
}

///|
/// RE_SUB
fn step_112() -> Unit raise {
  let t82 = @simp.rewrite_tac(@list.List([thm_store.get("complex_sub"), @realax.thm("real_sub"), thm_store.get("RE_ADD"), thm_store.get("RE_NEG")]))
  thm_store.set("RE_SUB", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], Re(x - y) == Re(x) - Re(y)"), t82))
}

///|
/// IM_CX
fn step_113() -> Unit raise {
  let t83 = @simp.rewrite_tac(@list.List([thm_store.get("IM"), thm_store.get("CX_DEF")]))
  thm_store.set("IM_CX", @tactics.prove(@term_syntax.parse_term("∀ x : Real, Im(Cx(x)) == real_of_num(0)"), t83))
}

///|
/// IM_NEG
fn step_114() -> Unit raise {
  let t84 = @simp.rewrite_tac(@list.List([thm_store.get("complex_neg"), thm_store.get("IM")]))
  thm_store.set("IM_NEG", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], Im(-x) == -Im(x)"), t84))
}

///|
/// IM_ADD
fn step_115() -> Unit raise {
  let t85 = @simp.rewrite_tac(@list.List([thm_store.get("complex_add"), thm_store.get("IM")]))
  thm_store.set("IM_ADD", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], Im(x + y) == Im(x) + Im(y)"), t85))
}

///|
/// IM_SUB
fn step_116() -> Unit raise {
  let t86 = @simp.rewrite_tac(@list.List([thm_store.get("complex_sub"), @realax.thm("real_sub"), thm_store.get("IM_ADD"), thm_store.get("IM_NEG")]))
  thm_store.set("IM_SUB", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], Im(x - y) == Im(x) - Im(y)"), t86))
}

///|
/// COMPLEX_EXPAND
fn step_117() -> Unit raise {
  let t87 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("ii")])), simple_complex_arith_tac)
  thm_store.set("COMPLEX_EXPAND", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], z == Cx(Re(z)) + complex_mul(ii, Cx(Im(z)))"), t87))
}

///|
/// COMPLEX_TRAD
fn step_118() -> Unit raise {
  let t88 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("ii")])), simple_complex_arith_tac)
  thm_store.set("COMPLEX_TRAD", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, complex((x, y)) == Cx(x) + complex_mul(ii, Cx(y))"), t88))
}

///|
/// RE_II
fn step_119() -> Unit raise {
  let t89 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("ii")])), simple_complex_arith_tac)
  thm_store.set("RE_II", @tactics.prove(@term_syntax.parse_term("Re(ii) == real_of_num(0)"), t89))
}

///|
/// IM_II
fn step_120() -> Unit raise {
  let t90 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("ii")])), simple_complex_arith_tac)
  thm_store.set("IM_II", @tactics.prove(@term_syntax.parse_term("Im(ii) == real_of_num(1)"), t90))
}

///|
/// RE_MUL_II
fn step_121() -> Unit raise {
  let t91 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("ii")])), simple_complex_arith_tac)
  thm_store.set("RE_MUL_II", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], Re(complex_mul(z, ii)) == -Im(z) && Re(complex_mul(ii, z)) == -Im(z)"), t91))
}

///|
/// IM_MUL_II
fn step_122() -> Unit raise {
  let t92 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("ii")])), simple_complex_arith_tac)
  thm_store.set("IM_MUL_II", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], Im(complex_mul(z, ii)) == Re(z) && Im(complex_mul(ii, z)) == Re(z)"), t92))
}

///|
/// COMPLEX_NORM_II
fn step_123() -> Unit raise {
  let t94 = @simp.rewrite_tac(@list.List([@real.thm("SQRT_1")]))
  let t93 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t95 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("complex_norm"), thm_store.get("RE_II"), thm_store.get("IM_II")])), t93), t94)
  thm_store.set("COMPLEX_NORM_II", @tactics.prove(@term_syntax.parse_term("norm(ii) == real_of_num(1)"), t95))
}

///|
/// RE_CMUL
fn step_124() -> Unit raise {
  let t96 = @simp.simp_tac(@list.List([thm_store.get("RE_DEF"), @vectors.thm("VECTOR_MUL_COMPONENT"), @cart.thm("DIMINDEX_2"), @calc_num.thm("ARITH")]))
  thm_store.set("RE_CMUL", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ z : Cart[Real, 2], Re(op_pct(a, z)) == a * Re(z)"), t96))
}

///|
/// IM_CMUL
fn step_125() -> Unit raise {
  let t97 = @simp.simp_tac(@list.List([thm_store.get("IM_DEF"), @vectors.thm("VECTOR_MUL_COMPONENT"), @cart.thm("DIMINDEX_2"), @calc_num.thm("ARITH")]))
  thm_store.set("IM_CMUL", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ z : Cart[Real, 2], Im(op_pct(a, z)) == a * Im(z)"), t97))
}

///|
/// RE_MUL_CX
fn step_126() -> Unit raise {
  thm_store.set("RE_MUL_CX", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ z : Cart[Real, 2], Re(complex_mul(Cx(x), z)) == x * Re(z) && Re(complex_mul(z, Cx(x))) == Re(z) * x"), simple_complex_arith_tac))
}

///|
/// IM_MUL_CX
fn step_127() -> Unit raise {
  thm_store.set("IM_MUL_CX", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ z : Cart[Real, 2], Im(complex_mul(Cx(x), z)) == x * Im(z) && Im(complex_mul(z, Cx(x))) == Im(z) * x"), simple_complex_arith_tac))
}

///|
/// RE_DIV_CX
fn step_128() -> Unit raise {
  let t98 = @simp.rewrite_tac(@list.List([thm_store.get("complex_div"), @realax.thm("real_div"), @equal.gsym(thm_store.get("CX_INV")), thm_store.get("RE_MUL_CX")]))
  thm_store.set("RE_DIV_CX", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], ∀ x : Real, Re(complex_div(z, Cx(x))) == Re(z) / x"), t98))
}

///|
/// IM_DIV_CX
fn step_129() -> Unit raise {
  let t99 = @simp.rewrite_tac(@list.List([thm_store.get("complex_div"), @realax.thm("real_div"), @equal.gsym(thm_store.get("CX_INV")), thm_store.get("IM_MUL_CX")]))
  thm_store.set("IM_DIV_CX", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], ∀ x : Real, Im(complex_div(z, Cx(x))) == Im(z) / x"), t99))
}

///|
/// is_complex_const
fn step_130() -> Unit raise {
  let cx_tm = @term_syntax.parse_term("Cx")
  is_complex_const_c.set(fn(x100 : @kernel.Term) -> Bool raise {
    let tm = x100
    if @kernel.is_comb(tm) {
      let (l, r) = @kernel.dest_comb(tm)
      ((l == cx_tm) && @calc_int.is_ratconst(r))
    } else {
      false
    }
  })
}

///|
let is_complex_const_c : @lib.Cell[(@kernel.Term) -> Bool raise] = @lib.Cell::new("is_complex_const")

///|
/// `is_complex_const`
pub fn is_complex_const(x : @kernel.Term) -> Bool raise {
  (is_complex_const_c.get())(x)
}

///|
/// dest_complex_const
fn step_131() -> Unit raise {
  let cx_tm = @term_syntax.parse_term("Cx")
  dest_complex_const_c.set(fn(x101 : @kernel.Term) -> @num.Num raise {
    let tm = x101
    let (l, r) = @kernel.dest_comb(tm)
    if (l == cx_tm) {
      @calc_int.rat_of_term(r)
    } else {
      raise Failure("dest_complex_const")
    }
  })
}

///|
let dest_complex_const_c : @lib.Cell[(@kernel.Term) -> @num.Num raise] = @lib.Cell::new("dest_complex_const")

///|
/// `dest_complex_const`
pub fn dest_complex_const(x : @kernel.Term) -> @num.Num raise {
  (dest_complex_const_c.get())(x)
}

///|
/// mk_complex_const
fn step_132() -> Unit raise {
  let cx_tm = @term_syntax.parse_term("Cx")
  mk_complex_const_c.set(fn(x102 : @num.Num) -> @kernel.Term raise {
    let r = x102
    @kernel.mk_comb(cx_tm, @calc_int.term_of_rat(r))
  })
}

///|
let mk_complex_const_c : @lib.Cell[(@num.Num) -> @kernel.Term raise] = @lib.Cell::new("mk_complex_const")

///|
/// `mk_complex_const`
pub fn mk_complex_const(x : @num.Num) -> @kernel.Term raise {
  (mk_complex_const_c.get())(x)
}

///|
/// COMPLEX_RAT_EQ_CONV
fn step_133() -> Unit raise {
  complex_rat_eq_conv_c.set(@equal.thenc(@simp.gen_rewrite_conv(fn(x103 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x103
  }, @list.List([thm_store.get("CX_INJ")])), @calc_rat.real_rat_eq_conv))
}

///|
let complex_rat_eq_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new("COMPLEX_RAT_EQ_CONV")

///|
/// `COMPLEX_RAT_EQ_CONV`
pub fn complex_rat_eq_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (complex_rat_eq_conv_c.get())(x)
}

///|
/// COMPLEX_RAT_MUL_CONV
fn step_134() -> Unit raise {
  let t105 = @equal.rand_conv(@calc_rat.real_rat_mul_conv)
  complex_rat_mul_conv_c.set(@equal.thenc(@simp.gen_rewrite_conv(fn(x104 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x104
  }, @list.List([@equal.gsym(thm_store.get("CX_MUL"))])), t105))
}

///|
let complex_rat_mul_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new("COMPLEX_RAT_MUL_CONV")

///|
/// `COMPLEX_RAT_MUL_CONV`
pub fn complex_rat_mul_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (complex_rat_mul_conv_c.get())(x)
}

///|
/// COMPLEX_RAT_ADD_CONV
fn step_135() -> Unit raise {
  let t107 = @equal.rand_conv(@calc_rat.real_rat_add_conv)
  complex_rat_add_conv_c.set(@equal.thenc(@simp.gen_rewrite_conv(fn(x106 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x106
  }, @list.List([@equal.gsym(thm_store.get("CX_ADD"))])), t107))
}

///|
let complex_rat_add_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new("COMPLEX_RAT_ADD_CONV")

///|
/// `COMPLEX_RAT_ADD_CONV`
pub fn complex_rat_add_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (complex_rat_add_conv_c.get())(x)
}

///|
/// COMPLEX_RAT_POW_CONV
fn step_136() -> Unit raise {
  let x_tm = @term_syntax.parse_term("(x : Real)")
  let n_tm = @term_syntax.parse_term("(n : Num)")
  let pth = @equal.sym(@bool.specl(@list.List([x_tm, n_tm]), thm_store.get("CX_POW")))
  complex_rat_pow_conv_c.set(fn(x108 : @kernel.Term) -> @kernel.Thm raise {
    let tm = x108
    let (lop, r) = @kernel.dest_comb(tm)
    let (_, bod) = @kernel.dest_comb(lop)
    let th1 = @kernel.inst_rule(@list.List([(@kernel.rand(bod), x_tm), (r, n_tm)]), pth)
    let (tm1, tm2) = @kernel.dest_comb(@kernel.concl(th1))
    if (@kernel.rand(tm1) != tm) {
      raise Failure("COMPLEX_RAT_POW_CONV")
    } else {
      let (tm3, tm4) = @kernel.dest_comb(tm2)
      @kernel.trans(th1, @equal.ap_term(tm3, @calc_rat.real_rat_reduce_conv(tm4)))
    }
  })
}

///|
let complex_rat_pow_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("COMPLEX_RAT_POW_CONV")

///|
/// `COMPLEX_RAT_POW_CONV`
pub fn complex_rat_pow_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (complex_rat_pow_conv_c.get())(x)
}

///|
/// COMPLEX_POLY_CLAUSES
fn step_137() -> Unit raise {
  let t109 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("complex_pow")])), simple_complex_arith_tac)
  thm_store.set("COMPLEX_POLY_CLAUSES", @tactics.prove(@term_syntax.parse_term("(∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], ∀ z : Cart[Real, 2], x + (y + z) == x + y + z) && (∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], x + y == y + x) && (∀ x : Cart[Real, 2], Cx(real_of_num(0)) + x == x) && (∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], ∀ z : Cart[Real, 2], complex_mul(x, complex_mul(y, z)) == complex_mul(complex_mul(x, y), z)) && (∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], complex_mul(x, y) == complex_mul(y, x)) && (∀ x : Cart[Real, 2], complex_mul(Cx(real_of_num(1)), x) == x) && (∀ x : Cart[Real, 2], complex_mul(Cx(real_of_num(0)), x) == Cx(real_of_num(0))) && (∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], ∀ z : Cart[Real, 2], complex_mul(x, y + z) == complex_mul(x, y) + complex_mul(x, z)) && (∀ x : Cart[Real, 2], complex_pow(x, 0) == Cx(real_of_num(1))) && (∀ x : Cart[Real, 2], ∀ n : Num, complex_pow(x, SUC(n)) == complex_mul(x, complex_pow(x, n)))"), t109))
}

///|
/// COMPLEX_POLY_NEG_CLAUSES
fn step_138() -> Unit raise {
  thm_store.set("COMPLEX_POLY_NEG_CLAUSES", @tactics.prove(@term_syntax.parse_term("(∀ x : Cart[Real, 2], -x == complex_mul(Cx(-real_of_num(1)), x)) && (∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], x - y == x + complex_mul(Cx(-real_of_num(1)), y))"), simple_complex_arith_tac))
}

///|
let complex_poly_neg_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("COMPLEX_POLY_NEG_CONV")

///|
/// `COMPLEX_POLY_NEG_CONV`
pub fn complex_poly_neg_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (complex_poly_neg_conv_c.get())(x)
}

///|
let complex_poly_add_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("COMPLEX_POLY_ADD_CONV")

///|
/// `COMPLEX_POLY_ADD_CONV`
pub fn complex_poly_add_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (complex_poly_add_conv_c.get())(x)
}

///|
let complex_poly_sub_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("COMPLEX_POLY_SUB_CONV")

///|
/// `COMPLEX_POLY_SUB_CONV`
pub fn complex_poly_sub_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (complex_poly_sub_conv_c.get())(x)
}

///|
let complex_poly_mul_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("COMPLEX_POLY_MUL_CONV")

///|
/// `COMPLEX_POLY_MUL_CONV`
pub fn complex_poly_mul_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (complex_poly_mul_conv_c.get())(x)
}

///|
let complex_poly_pow_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("COMPLEX_POLY_POW_CONV")

///|
/// `COMPLEX_POLY_POW_CONV`
pub fn complex_poly_pow_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (complex_poly_pow_conv_c.get())(x)
}

///|
let complex_poly_conv_v1_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("COMPLEX_POLY_CONV")

///|
/// `COMPLEX_POLY_CONV`
pub fn complex_poly_conv_v1(x : @kernel.Term) -> @kernel.Thm raise {
  (complex_poly_conv_v1_c.get())(x)
}

///|
/// COMPLEX_POLY_NEG_CONV, COMPLEX_POLY_ADD_CONV, COMPLEX_POLY_SUB_CONV, COMPLEX_POLY_MUL_CONV, COMPLEX_POLY_POW_CONV, COMPLEX_POLY_CONV
fn step_139() -> Unit raise {
  let (complex_poly_neg_conv, complex_poly_add_conv, complex_poly_sub_conv, complex_poly_mul_conv, complex_poly_pow_conv, complex_poly_conv) = @normalizer.semiring_normalizers_conv(thm_store.get("COMPLEX_POLY_CLAUSES"))(thm_store.get("COMPLEX_POLY_NEG_CLAUSES"))((is_complex_const, complex_rat_add_conv, complex_rat_mul_conv, complex_rat_pow_conv))(fn(x110 : @kernel.Term) -> ((@kernel.Term) -> Bool raise) {
    fn(x111 : @kernel.Term) -> Bool {
      (Compare::compare(x110, x111) < 0)
    }
  })
  complex_poly_neg_conv_c.set(complex_poly_neg_conv)
  complex_poly_add_conv_c.set(complex_poly_add_conv)
  complex_poly_sub_conv_c.set(complex_poly_sub_conv)
  complex_poly_mul_conv_c.set(complex_poly_mul_conv)
  complex_poly_pow_conv_c.set(complex_poly_pow_conv)
  complex_poly_conv_v1_c.set(complex_poly_conv)
}

///|
/// COMPLEX_RAT_INV_CONV
fn step_140() -> Unit raise {
  let t112 = @equal.rand_conv(@calc_rat.real_rat_inv_conv)
  complex_rat_inv_conv_c.set(@equal.thenc(@simp.rewr_conv(@equal.gsym(thm_store.get("CX_INV"))), t112))
}

///|
let complex_rat_inv_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new("COMPLEX_RAT_INV_CONV")

///|
/// `COMPLEX_RAT_INV_CONV`
pub fn complex_rat_inv_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (complex_rat_inv_conv_c.get())(x)
}

///|
/// COMPLEX_POLY_CONV
fn step_141() -> Unit raise {
  let neg_tm = @term_syntax.parse_term("(op_minus_minus : (Cart[Real, 2]) -> Cart[Real, 2])")
  let inv_tm = @term_syntax.parse_term("complex_inv")
  let add_tm = @term_syntax.parse_term("(op_plus : (Cart[Real, 2], Cart[Real, 2]) -> Cart[Real, 2])")
  let sub_tm = @term_syntax.parse_term("(op_minus : (Cart[Real, 2], Cart[Real, 2]) -> Cart[Real, 2])")
  let mul_tm = @term_syntax.parse_term("complex_mul")
  let div_tm = @term_syntax.parse_term("complex_div")
  let pow_tm = @term_syntax.parse_term("complex_pow")
  let div_conv : (@kernel.Term) -> @kernel.Thm raise = @simp.rewr_conv(thm_store.get("complex_div"))
  fn complex_poly_conv_1(x113 : @kernel.Term) -> @kernel.Thm raise {
    let tm = x113
    if (!@kernel.is_comb(tm) || @calc_int.is_ratconst(tm)) {
      @kernel.refl(tm)
    } else {
      let (lop, r) = @kernel.dest_comb(tm)
      if (lop == neg_tm) {
        let th1 = @equal.ap_term(lop, complex_poly_conv_1(r))
        @kernel.trans(th1, complex_poly_neg_conv(@kernel.rand(@kernel.concl(th1))))
      } else {
        if (lop == inv_tm) {
          let th1_1 = @equal.ap_term(lop, complex_poly_conv_1(r))
          let t114 = @kernel.rand(@kernel.concl(th1_1))
          @kernel.trans(th1_1, @equal.try_conv(complex_rat_inv_conv)(t114))
        } else {
          if !@kernel.is_comb(lop) {
            @kernel.refl(tm)
          } else {
            let (op, l) = @kernel.dest_comb(lop)
            if (op == pow_tm) {
              let th1_2 = @equal.ap_thm(@equal.ap_term(op, complex_poly_conv_1(l)), r)
              let t115 = @kernel.rand(@kernel.concl(th1_2))
              @kernel.trans(th1_2, @equal.try_conv(complex_poly_pow_conv)(t115))
            } else {
              if ((op == add_tm) || ((op == mul_tm) || (op == sub_tm))) {
                let t116 = complex_poly_conv_1(r)
                let th1_3 = @kernel.mk_comb_rule(@equal.ap_term(op, complex_poly_conv_1(l)), t116)
                let fn_ : (@kernel.Term) -> @kernel.Thm raise = if (op == add_tm) {
                  complex_poly_add_conv
                } else {
                  if (op == mul_tm) {
                    complex_poly_mul_conv
                  } else {
                    complex_poly_sub_conv
                  }
                }
                @kernel.trans(th1_3, fn_(@kernel.rand(@kernel.concl(th1_3))))
              } else {
                if (op == div_tm) {
                  let th1_4 = div_conv(tm)
                  @kernel.trans(th1_4, complex_poly_conv_1(@kernel.rand(@kernel.concl(th1_4))))
                } else {
                  @kernel.refl(tm)
                }
              }
            }
          }
        }
      }
    }
  }
  complex_poly_conv_c.set(complex_poly_conv_1)
}

///|
let complex_poly_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("COMPLEX_POLY_CONV")

///|
/// `COMPLEX_POLY_CONV`
pub fn complex_poly_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (complex_poly_conv_c.get())(x)
}

///|
let complex_ring_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("COMPLEX_RING")

///|
/// `COMPLEX_RING`
pub fn complex_ring(x : @kernel.Term) -> @kernel.Thm raise {
  (complex_ring_c.get())(x)
}

///|
let complex_ideal_cofactors_c : @lib.Cell[(@list.List[@kernel.Term]) -> ((@kernel.Term) -> @list.List[@kernel.Term] raise) raise] = @lib.Cell::new("complex_ideal_cofactors")

///|
/// `complex_ideal_cofactors`
pub fn complex_ideal_cofactors(x : @list.List[@kernel.Term]) -> ((@kernel.Term) -> @list.List[@kernel.Term] raise) raise {
  (complex_ideal_cofactors_c.get())(x)
}

///|
/// COMPLEX_RING, complex_ideal_cofactors
fn step_142() -> Unit raise {
  let t117 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_ENTIRE"), simple_complex_arith(@term_syntax.parse_term("(complex_mul((w : Cart[Real, 2]), (y : Cart[Real, 2])) + complex_mul((x : Cart[Real, 2]), (z : Cart[Real, 2])) == complex_mul(w, z) + complex_mul(x, y)) == (complex_mul(w - x, y - z) == Cx(real_of_num(0)))"))])), simple_complex_arith_tac)
  let complex_integral = @tactics.prove(@term_syntax.parse_term("(∀ x : Cart[Real, 2], complex_mul(Cx(real_of_num(0)), x) == Cx(real_of_num(0))) && (∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], ∀ z : Cart[Real, 2], (x + y == x + z) == (y == z)) && (∀ w : Cart[Real, 2], ∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], ∀ z : Cart[Real, 2], (complex_mul(w, y) + complex_mul(x, z) == complex_mul(w, z) + complex_mul(x, y)) == (w == x || y == z))"), t117)
  let t126 = @meson.meson_tac(@list.List([thm_store.get("COMPLEX_MUL_RINV"), thm_store.get("COMPLEX_MUL_LZERO"), simple_complex_arith(@term_syntax.parse_term("!(Cx(real_of_num(1)) == Cx(real_of_num(0)))"))]))
  let t125 = @simp.gen_rewrite_tac(fn(x124 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x118 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s119 = @equal.land_conv(x118)
      fn(x120 : @kernel.Term) -> @kernel.Thm raise {
        s119(x120)
      }
    })((fn(x121 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s122 = @equal.rand_conv(x121)
      fn(x123 : @kernel.Term) -> @kernel.Thm raise {
        s122(x123)
      }
    })(x124))
  }, @list.List([@equal.gsym(thm_store.get("COMPLEX_SUB_0"))]))
  let t127 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t125), t126)
  let complex_rabinowitsch = @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], !(x == y) == (∃ z : Cart[Real, 2], complex_mul(x - y, z) == Cx(real_of_num(1)))"), t127)
  let t128 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("ii"), thm_store.get("CX_DEF"), thm_store.get("complex_mul"), thm_store.get("complex_add"), thm_store.get("RE"), thm_store.get("IM")])), @tactics.ap_term_tac), @tactics.binop_tac), @calc_rat.real_arith_tac)
  let complex_iiii = @tactics.prove(@term_syntax.parse_term("complex_mul(ii, ii) + Cx(real_of_num(1)) == Cx(real_of_num(0))"), t128)
  let t129 = @term_syntax.parse_term("complex_pow")
  let t130 = @term_syntax.parse_term("complex_div")
  let t131 = @term_syntax.parse_term("complex_mul")
  let t132 = @term_syntax.parse_term("complex_inv")
  let t133 = @term_syntax.parse_term("(op_minus : (Cart[Real, 2], Cart[Real, 2]) -> Cart[Real, 2])")
  let t134 = @term_syntax.parse_term("(op_plus : (Cart[Real, 2], Cart[Real, 2]) -> Cart[Real, 2])")
  let (ring, ideal) = @grobner.ring_and_ideal_conv((dest_complex_const, mk_complex_const, complex_rat_eq_conv, @term_syntax.parse_term("(op_minus_minus : (Cart[Real, 2]) -> Cart[Real, 2])"), t134, t133, t132, t131, t130, t129, complex_integral, complex_rabinowitsch, complex_poly_conv))
  let ii_tm = @term_syntax.parse_term("ii")
  let iiii_tm = @kernel.concl(complex_iiii)
  let (complex_ring, complex_ideal_cofactors) = (fn(x135 : @kernel.Term) -> @kernel.Thm raise {
    let tm = x135
    if @basics.free_in(ii_tm, tm) {
      @bool.mp(ring(@bool.mk_imp(iiii_tm, tm)), complex_iiii)
    } else {
      ring(tm)
    }
  }, ideal)
  complex_ring_c.set(complex_ring)
  complex_ideal_cofactors_c.set(complex_ideal_cofactors)
}

///|
/// COMPLEX_INV_0
fn step_143() -> Unit raise {
  thm_store.set("COMPLEX_INV_0", @tactics.prove(@term_syntax.parse_term("complex_inv(Cx(real_of_num(0))) == Cx(real_of_num(0))"), simple_complex_arith_tac))
}

///|
/// COMPLEX_INV_1
fn step_144() -> Unit raise {
  thm_store.set("COMPLEX_INV_1", @tactics.prove(@term_syntax.parse_term("complex_inv(Cx(real_of_num(1))) == Cx(real_of_num(1))"), simple_complex_arith_tac))
}

///|
/// COMPLEX_INV_MUL
fn step_145() -> Unit raise {
  let t145 = @tactics.conv_tac(@calc_rat.real_field)
  let t144 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_SOS_EQ_0"))]))
  let t143 = @simp.rewrite_tac(@list.List([thm_store.get("complex_mul"), thm_store.get("complex_inv"), thm_store.get("RE"), thm_store.get("IM"), thm_store.get("COMPLEX_EQ"), thm_store.get("CX_DEF")]))
  let t142 = @tactics.repeat_tac(@tactics.pop_assum(fn(x139 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s140 = @tactics.mp_tac(x139)
    fn(x141 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s140(x141)
    }
  }))
  let t138 = @simp.asm_rewrite_tac(@list.List([thm_store.get("COMPLEX_INV_0"), thm_store.get("COMPLEX_MUL_LZERO"), thm_store.get("COMPLEX_MUL_RZERO")]))
  let t136 = @term_syntax.parse_term("(z : Cart[Real, 2]) == Cx(real_of_num(0))")
  let t137 = @tactics.map_every(@class.asm_cases_tac, @list.List([@term_syntax.parse_term("(w : Cart[Real, 2]) == Cx(real_of_num(0))"), t136]))
  let t146 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t137), t138), t142), t143), t144), t145)
  thm_store.set("COMPLEX_INV_MUL", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], complex_inv(complex_mul(w, z)) == complex_mul(complex_inv(w), complex_inv(z))"), t146))
}

///|
/// COMPLEX_POW_INV
fn step_146() -> Unit raise {
  let t147 = @simp.asm_rewrite_tac(@list.List([thm_store.get("complex_pow"), thm_store.get("COMPLEX_INV_1"), thm_store.get("COMPLEX_INV_MUL")]))
  let t148 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @nums.induct_tac), t147)
  thm_store.set("COMPLEX_POW_INV", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ n : Num, complex_pow(complex_inv(x), n) == complex_inv(complex_pow(x, n))"), t148))
}

///|
/// COMPLEX_INV_INV
fn step_147() -> Unit raise {
  let t158 = @tactics.conv_tac(complex_ring)
  let t156 = @term_syntax.parse_term("complex_inv((x : Cart[Real, 2]))")
  let t157 = @tactics.map_every(fn(x154 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let t = x154
    @tactics.mp_tac(@bool.spec(t, thm_store.get("COMPLEX_MUL_RINV")))
  }, @list.List([@term_syntax.parse_term("(x : Cart[Real, 2])"), t156]))
  let t153 = @tactics.pop_assum(fn(x150 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s151 = @tactics.mp_tac(x150)
    fn(x152 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s151(x152)
    }
  })
  let t149 = @simp.asm_rewrite_tac(@list.List([thm_store.get("COMPLEX_INV_0")]))
  let t159 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @class.asm_cases_tac(@term_syntax.parse_term("(x : Cart[Real, 2]) == Cx(real_of_num(0))"))), t149), t153), t157), t158)
  thm_store.set("COMPLEX_INV_INV", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], complex_inv(complex_inv(x)) == x"), t159))
}

///|
/// COMPLEX_INV_DIV
fn step_148() -> Unit raise {
  let t160 = @simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_MUL_AC")]))
  let t161 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("complex_div"), thm_store.get("COMPLEX_INV_MUL"), thm_store.get("COMPLEX_INV_INV")])), t160)
  thm_store.set("COMPLEX_INV_DIV", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], complex_inv(complex_div(w, z)) == complex_div(z, w)"), t161))
}

///|
/// COMPLEX_EQ_INV2
fn step_149() -> Unit raise {
  let t162 = @meson.meson_tac(@list.List([thm_store.get("COMPLEX_INV_INV")]))
  thm_store.set("COMPLEX_EQ_INV2", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], (complex_inv(w) == complex_inv(z)) == (w == z)"), t162))
}

///|
/// SGN_RE_COMPLEX_INV
fn step_150() -> Unit raise {
  let t169 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_POW_LT"), @vectors.thm("NORM_POS_LT"), thm_store.get("COMPLEX_VEC_0")]))
  let t168 = @simp.rewrite_tac(@list.List([@real.thm("REAL_SGN_EQ"), @realax.thm("real_gt"), @equal.gsym(thm_store.get("COMPLEX_SQNORM"))]))
  let t167 = @tactics.subgoal_then(@term_syntax.parse_term("real_sgn(pow(Re((z : Cart[Real, 2])), 2) + pow(Im(z), 2)) == real_of_num(1)"), fn(x165 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x165
    @simp.rewrite_tac(@list.List([@real.thm("REAL_DIV_1"), th]))
  })
  let t164 = @simp.rewrite_tac(@list.List([thm_store.get("RE"), thm_store.get("complex_inv"), @real.thm("REAL_SGN_DIV")]))
  let t163 = @simp.asm_rewrite_tac(@list.List([thm_store.get("COMPLEX_INV_0")]))
  let t170 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @class.asm_cases_tac(@term_syntax.parse_term("(z : Cart[Real, 2]) == Cx(real_of_num(0))"))), t163), t164), t167), t168), t169)
  thm_store.set("SGN_RE_COMPLEX_INV", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], real_sgn(Re(complex_inv(z))) == real_sgn(Re(z))"), t170))
}

///|
/// RE_COMPLEX_INV_GT_0
fn step_151() -> Unit raise {
  let t171 = @equal.gsym(@real.thm("REAL_SGN_EQ"))
  let t172 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("real_gt")), t171, thm_store.get("SGN_RE_COMPLEX_INV")]))
  thm_store.set("RE_COMPLEX_INV_GT_0", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], (real_of_num(0) < Re(complex_inv(z))) == (real_of_num(0) < Re(z))"), t172))
}

///|
/// RE_COMPLEX_INV_GE_0
fn step_152() -> Unit raise {
  let t173 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_SGN_EQ")), thm_store.get("SGN_RE_COMPLEX_INV")]))
  let t174 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@realarith.thm("REAL_NOT_LT"))])), t173)
  thm_store.set("RE_COMPLEX_INV_GE_0", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], (real_of_num(0) <= Re(complex_inv(z))) == (real_of_num(0) <= Re(z))"), t174))
}

///|
/// COMPLEX_EQ_MUL_LCANCEL
fn step_153() -> Unit raise {
  let t175 = @tactics.conv_tac(complex_ring)
  thm_store.set("COMPLEX_EQ_MUL_LCANCEL", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], ∀ z : Cart[Real, 2], (complex_mul(x, y) == complex_mul(x, z)) == (x == Cx(real_of_num(0)) || y == z)"), t175))
}

///|
/// COMPLEX_EQ_MUL_RCANCEL
fn step_154() -> Unit raise {
  let t176 = @tactics.conv_tac(complex_ring)
  thm_store.set("COMPLEX_EQ_MUL_RCANCEL", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], ∀ z : Cart[Real, 2], (complex_mul(x, z) == complex_mul(y, z)) == (x == y || z == Cx(real_of_num(0)))"), t176))
}

///|
/// COMPLEX_FIELD
fn step_155() -> Unit raise {
  let t186 = @simp.rewr_conv(@equal.gsym(thm_store.get("COMPLEX_POW_INV")))
  let norm_net = @lib.itlist(fn(x181 : @kernel.Thm, x182 : @nets.Net[@simp.GconvOf[(@kernel.Term) -> @kernel.Thm raise]]) -> @nets.Net[@simp.GconvOf[(@kernel.Term) -> @kernel.Thm raise]] raise {
    (fn(x179 : @kernel.Thm) -> ((@nets.Net[@simp.GconvOf[(@kernel.Term) -> @kernel.Thm raise]]) -> @nets.Net[@simp.GconvOf[(@kernel.Term) -> @kernel.Thm raise]] raise) {
      fn(x180 : @nets.Net[@simp.GconvOf[(@kernel.Term) -> @kernel.Thm raise]]) -> @nets.Net[@simp.GconvOf[(@kernel.Term) -> @kernel.Thm raise]] raise {
        ((x177 : @kernel.Thm, x178 : @nets.Net[@simp.GconvOf[(@kernel.Term) -> @kernel.Thm raise]]) => @simp.net_of_thm(false, x177, x178))(x179, x180)
      }
    })(@bool.spec_all(x181))(x182)
  }, @list.List([@theorems.thm("FORALL_SIMP"), @theorems.thm("EXISTS_SIMP"), thm_store.get("complex_div"), thm_store.get("COMPLEX_INV_INV"), thm_store.get("COMPLEX_INV_MUL"), thm_store.get("COMPLEX_POW_ADD")]), @simp.net_of_conv(@term_syntax.parse_term("complex_inv(complex_pow((x : Cart[Real, 2]), (n : Num)))"), fn(x187 : @kernel.Term) -> @kernel.Thm raise {
    t186(((x185 : @kernel.Term) => @lib.check(fn(x184 : @kernel.Term) -> Bool raise {
      (fn(x183 : @kernel.Term) -> Bool raise {
        @nums.is_numeral(@kernel.rand(x183))
      })(@kernel.rand(x184))
    }, x185))(x187))
  }, @nets.empty_net()))
  let t195 = @simp.gen_rewrite_conv(fn(x192 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s193 = @equal.try_conv(x192)
    fn(x194 : @kernel.Term) -> @kernel.Thm raise {
      s193(x194)
    }
  }, @list.List([@class.taut(@term_syntax.parse_term("(true → (p : Bool)) == p"))]))
  let t191 = @equal.top_depth_conv(@equal.thenc(@simp.rewr_conv(thm_store.get("CX_INJ")), @calc_rat.real_rat_eq_conv))
  let easy_nz_conv : (@kernel.Term) -> @kernel.Thm raise = @equal.thenc(@equal.land_conv(@equal.thenc(@simp.gen_rewrite_conv(fn(x188 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s189 = @equal.try_conv(x188)
    fn(x190 : @kernel.Term) -> @kernel.Thm raise {
      s189(x190)
    }
  }, @list.List([@meson.meson(@list.List([thm_store.get("COMPLEX_POW_EQ_0"), @realax.thm("REAL_OF_NUM_EQ"), thm_store.get("CX_INJ")]), @term_syntax.parse_term("!(complex_pow((x : Cart[Real, 2]), (n : Num)) == Cx(real_of_num(0))) == (!(x == Cx(real_of_num(0))) || Cx(real_of_num(n)) == Cx(real_of_num(0)) || !(complex_pow(x, n) == Cx(real_of_num(0))))"))])), t191)), t195)
  let t197 = @equal.depth_binop_conv(@term_syntax.parse_term("op_slash_bslash"), @canon.conds_celim_conv)
  let t196 = @equal.top_depth_conv(@simp.rewrites_conv(norm_net))
  let prenex_conv : (@kernel.Term) -> @kernel.Thm raise = @equal.thenc(@equal.thenc(@equal.thenc(@equal.thenc(@equal.thenc(@equal.top_depth_conv(@equal.beta_conv), @calc_num.num_reduce_conv), t196), @canon.nnfc_conv), t197), @canon.prenex_conv)
  let setup_conv : (@kernel.Term) -> @kernel.Thm raise = @equal.thenc(@equal.thenc(@canon.nnf_conv, @canon.weak_cnf_conv), @canon.conj_canon_conv)
  let inv_tm = @term_syntax.parse_term("complex_inv")
  let t198 = @term_syntax.parse_term("complex_div")
  let is_div : (@kernel.Term) -> Bool raise = fn(x200 : @kernel.Term) -> Bool {
    ((x199 : @kernel.Term) => @basics.is_binop(t198, x199))(x200)
  }
  let is_inv : (@kernel.Term) -> Bool raise = fn(x201 : @kernel.Term) -> Bool raise {
    let tm = x201
    ((is_div(tm) || (@kernel.is_comb(tm) && (@kernel.rator(tm) == inv_tm))) && !@calc_int.is_ratconst(@kernel.rand(tm)))
  }
  let basic_complex_field : (@kernel.Term) -> @kernel.Thm raise = fn(x202 : @kernel.Term) -> @kernel.Thm raise {
    let tm_1 = x202
    let is_freeinv : (@kernel.Term) -> Bool raise = fn(x203 : @kernel.Term) -> Bool raise {
      let t = x203
      (is_inv(t) && @basics.free_in(t, tm_1))
    }
    let itms = @lib.setify(@lib.map(@kernel.rand, @basics.find_terms(is_freeinv, tm_1)))
    let hyps = @lib.map(fn(x204 : @kernel.Term) -> @kernel.Thm raise {
      let t_1 = x204
      @equal.conv_rule(easy_nz_conv, @bool.spec(t_1, thm_store.get("COMPLEX_MUL_RINV")))
    }, itms)
    let tm_p = @lib.itlist(fn(x205 : @kernel.Thm, x206 : @kernel.Term) -> @kernel.Term raise {
      let th = x205
      let t_2 = x206
      @bool.mk_imp(@kernel.concl(th), t_2)
    }, hyps, tm_1)
    let th1 = setup_conv(tm_p)
    let cjs = @basics.conjuncts(@kernel.rand(@kernel.concl(th1)))
    let ths = @lib.map(complex_ring, cjs)
    let t207 = @lib.end_itlist(@bool.conj, ths)
    let th2 = @kernel.eq_mp(@equal.sym(th1), t207)
    @lib.rev_itlist(fn(x210 : @kernel.Thm, x211 : @kernel.Thm) -> @kernel.Thm raise {
      (fn(x208 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) {
        fn(x209 : @kernel.Thm) -> @kernel.Thm raise {
          @bool.mp(x208, x209)
        }
      })(x211)(x210)
    }, hyps, th2)
  }
  complex_field_c.set(fn(x212 : @kernel.Term) -> @kernel.Thm raise {
    let tm_2 = x212
    let th0 = prenex_conv(tm_2)
    let tm0 = @kernel.rand(@kernel.concl(th0))
    let (avs, bod) = @basics.strip_forall(tm0)
    let th1_1 = setup_conv(bod)
    let ths_1 = @lib.map(basic_complex_field, @basics.conjuncts(@kernel.rand(@kernel.concl(th1_1))))
    let t213 = @lib.end_itlist(@bool.conj, ths_1)
    let t214 = @bool.genl(avs, @kernel.eq_mp(@equal.sym(th1_1), t213))
    @kernel.eq_mp(@equal.sym(th0), t214)
  })
}

///|
let complex_field_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("COMPLEX_FIELD")

///|
/// `COMPLEX_FIELD`
pub fn complex_field(x : @kernel.Term) -> @kernel.Thm raise {
  (complex_field_c.get())(x)
}

///|
/// COMPLEX_DIV_1
fn step_156() -> Unit raise {
  let t215 = @tactics.conv_tac(complex_field)
  thm_store.set("COMPLEX_DIV_1", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], complex_div(z, Cx(real_of_num(1))) == z"), t215))
}

///|
/// COMPLEX_DIV_LMUL
fn step_157() -> Unit raise {
  let t216 = @tactics.conv_tac(complex_field)
  thm_store.set("COMPLEX_DIV_LMUL", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], !(y == Cx(real_of_num(0))) → complex_mul(y, complex_div(x, y)) == x"), t216))
}

///|
/// COMPLEX_DIV_RMUL
fn step_158() -> Unit raise {
  let t217 = @tactics.conv_tac(complex_field)
  thm_store.set("COMPLEX_DIV_RMUL", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], !(y == Cx(real_of_num(0))) → complex_mul(complex_div(x, y), y) == x"), t217))
}

///|
/// COMPLEX_INV_II
fn step_159() -> Unit raise {
  let t218 = @tactics.conv_tac(complex_field)
  thm_store.set("COMPLEX_INV_II", @tactics.prove(@term_syntax.parse_term("complex_inv(ii) == -ii"), t218))
}

///|
/// COMPLEX_INV_EQ_0
fn step_160() -> Unit raise {
  let t224 = @tactics.conv_tac(complex_field)
  let t223 = @tactics.pop_assum(fn(x220 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s221 = @tactics.mp_tac(x220)
    fn(x222 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s221(x222)
    }
  })
  let t219 = @simp.asm_rewrite_tac(@list.List([thm_store.get("COMPLEX_INV_0")]))
  let t225 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @class.asm_cases_tac(@term_syntax.parse_term("(x : Cart[Real, 2]) == Cx(real_of_num(0))"))), t219), t223), t224)
  thm_store.set("COMPLEX_INV_EQ_0", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], (complex_inv(x) == Cx(real_of_num(0))) == (x == Cx(real_of_num(0)))"), t225))
}

///|
/// COMPLEX_INV_NEG
fn step_161() -> Unit raise {
  let t231 = @tactics.conv_tac(complex_field)
  let t230 = @tactics.pop_assum(fn(x227 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s228 = @tactics.mp_tac(x227)
    fn(x229 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s228(x229)
    }
  })
  let t226 = @simp.asm_rewrite_tac(@list.List([thm_store.get("COMPLEX_INV_0"), thm_store.get("COMPLEX_NEG_0")]))
  let t232 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @class.asm_cases_tac(@term_syntax.parse_term("(x : Cart[Real, 2]) == Cx(real_of_num(0))"))), t226), t230), t231)
  thm_store.set("COMPLEX_INV_NEG", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], complex_inv(-x) == -complex_inv(x)"), t232))
}

///|
/// COMPLEX_NEG_INV
fn step_162() -> Unit raise {
  let t233 = @simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_INV_NEG")]))
  thm_store.set("COMPLEX_NEG_INV", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], -complex_inv(x) == complex_inv(-x)"), t233))
}

///|
/// COMPLEX_INV_EQ_1
fn step_163() -> Unit raise {
  let t239 = @tactics.conv_tac(complex_field)
  let t238 = @tactics.pop_assum(fn(x235 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s236 = @tactics.mp_tac(x235)
    fn(x237 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s236(x237)
    }
  })
  let t234 = @simp.asm_rewrite_tac(@list.List([thm_store.get("COMPLEX_INV_0")]))
  let t240 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @class.asm_cases_tac(@term_syntax.parse_term("(x : Cart[Real, 2]) == Cx(real_of_num(0))"))), t234), t238), t239)
  thm_store.set("COMPLEX_INV_EQ_1", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], (complex_inv(x) == Cx(real_of_num(1))) == (x == Cx(real_of_num(1)))"), t240))
}

///|
/// COMPLEX_DIV_EQ_0
fn step_164() -> Unit raise {
  let t241 = @simp.rewrite_tac(@list.List([thm_store.get("complex_div"), thm_store.get("COMPLEX_INV_EQ_0"), thm_store.get("COMPLEX_ENTIRE")]))
  thm_store.set("COMPLEX_DIV_EQ_0", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], (complex_div(w, z) == Cx(real_of_num(0))) == (w == Cx(real_of_num(0)) || z == Cx(real_of_num(0)))"), t241))
}

///|
/// COMPLEX_POW_DIV
fn step_165() -> Unit raise {
  let t242 = @simp.rewrite_tac(@list.List([thm_store.get("complex_div"), thm_store.get("COMPLEX_POW_MUL"), thm_store.get("COMPLEX_POW_INV")]))
  thm_store.set("COMPLEX_POW_DIV", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], ∀ n : Num, complex_pow(complex_div(x, y), n) == complex_div(complex_pow(x, n), complex_pow(y, n))"), t242))
}

///|
/// COMPLEX_DIV_POW
fn step_166() -> Unit raise {
  let t250 = @simp.asm_simp_tac(@list.List([thm_store.get("COMPLEX_DIV_RMUL")]))
  let t248 = @term_syntax.parse_term("!(complex_pow((x : Cart[Real, 2]), (k : Num)) == Cx(real_of_num(0)))")
  let t247 = @kernel.assume_rule(@term_syntax.parse_term("!((x : Cart[Real, 2]) == Cx(real_of_num(0)))"))
  let t249 = @tactics.mp_tac(@meson.meson(@list.List([thm_store.get("COMPLEX_POW_EQ_0"), @kernel.assume_rule(@term_syntax.parse_term("!((k : Num) == 0)")), t247]), t248))
  let t246 = @simp.asm_simp_tac(@list.List([@equal.gsym(thm_store.get("COMPLEX_POW_ADD")), @arith.thm("SUB_ADD")]))
  let t245 = @tactics.subgoal_then(@term_syntax.parse_term("complex_mul(complex_pow((x : Cart[Real, 2]), (n : Num) - (k : Num)), complex_pow(x, k)) == complex_mul(complex_div(complex_pow(x, n), complex_pow(x, k)), complex_pow(x, k))"), fn(x243 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x243
    @meson.asm_meson_tac(@list.List([th, thm_store.get("COMPLEX_POW_EQ_0"), thm_store.get("COMPLEX_EQ_MUL_RCANCEL")]))
  })
  let t251 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t245), t246), t249), t250)
  thm_store.set("COMPLEX_DIV_POW", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ n : Num, ∀ k : Num, !(x == Cx(real_of_num(0))) && k <= n && !(k == 0) → complex_pow(x, n - k) == complex_div(complex_pow(x, n), complex_pow(x, k))"), t251))
}

///|
/// COMPLEX_DIV_POW2
fn step_167() -> Unit raise {
  let t254 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("COMPLEX_POW_ADD"))]))
  let t253 = @simp.asm_simp_tac(@list.List([thm_store.get("COMPLEX_POW_EQ_0"), complex_field(@term_syntax.parse_term("!((b : Cart[Real, 2]) == Cx(real_of_num(0))) → (complex_div((a : Cart[Real, 2]), b) == (c : Cart[Real, 2])) == (complex_mul(b, c) == a)"))]))
  let t252 = @simp.asm_simp_tac(@list.List([thm_store.get("COMPLEX_POW_EQ_0"), complex_field(@term_syntax.parse_term("!((b : Cart[Real, 2]) == Cx(real_of_num(0))) && !((c : Cart[Real, 2]) == Cx(real_of_num(0))) → (complex_div((a : Cart[Real, 2]), b) == complex_inv(c)) == (complex_mul(a, c) == b)"))]))
  let t255 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), @class.cond_cases_tac), t252), t253), t254), @tactics.ap_term_tac), @int.asm_arith_tac)
  thm_store.set("COMPLEX_DIV_POW2", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], ∀ m : Num, ∀ n : Num, !(z == Cx(real_of_num(0))) → complex_div(complex_pow(z, m), complex_pow(z, n)) == (if n <= m { complex_pow(z, m - n) } else { complex_inv(complex_pow(z, n - m)) })"), t255))
}

///|
/// COMPLEX_NORM_ZERO
fn step_168() -> Unit raise {
  let t256 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_EQ_0"), thm_store.get("COMPLEX_VEC_0")]))
  thm_store.set("COMPLEX_NORM_ZERO", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], (norm(z) == real_of_num(0)) == (z == Cx(real_of_num(0)))"), t256))
}

///|
/// COMPLEX_NORM_NUM
fn step_169() -> Unit raise {
  let t257 = @simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_NORM_CX"), @calc_int.thm("REAL_ABS_NUM")]))
  thm_store.set("COMPLEX_NORM_NUM", @tactics.prove(@term_syntax.parse_term("∀ n : Num, norm(Cx(real_of_num(n))) == real_of_num(n)"), t257))
}

///|
/// COMPLEX_NORM_0
fn step_170() -> Unit raise {
  let t258 = @meson.meson_tac(@list.List([thm_store.get("COMPLEX_NORM_ZERO")]))
  thm_store.set("COMPLEX_NORM_0", @tactics.prove(@term_syntax.parse_term("norm(Cx(real_of_num(0))) == real_of_num(0)"), t258))
}

///|
/// COMPLEX_NORM_NZ
fn step_171() -> Unit raise {
  let t259 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_POS_LT"), thm_store.get("COMPLEX_VEC_0")]))
  thm_store.set("COMPLEX_NORM_NZ", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], (real_of_num(0) < norm(z)) == !(z == Cx(real_of_num(0)))"), t259))
}

///|
/// COMPLEX_NORM_MUL
fn step_172() -> Unit raise {
  let t261 = @simp.simp_tac(@list.List([@equal.gsym(@real.thm("SQRT_MUL")), @realarith.thm("REAL_POW_2"), @realarith.thm("REAL_LE_ADD"), @realarith.thm("REAL_LE_SQUARE")]))
  let t260 = @simp.rewrite_tac(@list.List([thm_store.get("complex_norm"), thm_store.get("complex_mul"), thm_store.get("RE"), thm_store.get("IM")]))
  let t262 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t260), t261), @tactics.ap_term_tac), @calc_rat.real_arith_tac)
  thm_store.set("COMPLEX_NORM_MUL", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], norm(complex_mul(w, z)) == norm(w) * norm(z)"), t262))
}

///|
/// COMPLEX_NORM_POW
fn step_173() -> Unit raise {
  let t263 = @simp.asm_rewrite_tac(@list.List([thm_store.get("complex_pow"), @realax.thm("real_pow"), thm_store.get("COMPLEX_NORM_NUM"), thm_store.get("COMPLEX_NORM_MUL")]))
  let t264 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @nums.induct_tac), t263)
  thm_store.set("COMPLEX_NORM_POW", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], ∀ n : Num, norm(complex_pow(z, n)) == pow(norm(z), n)"), t264))
}

///|
/// COMPLEX_NORM_INV
fn step_174() -> Unit raise {
  let t274 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_MUL_RINV"), @realax.thm("REAL_MUL_LID"), @real.thm("SQRT_1")]))
  let t272 = @term_syntax.parse_term("(a : Real) * (a * ((b : Real) * b)) == a * b * (a * b)")
  let t273 = @simp.once_rewrite_tac(@list.List([@theorems.ac(@real.thm("REAL_MUL_AC"))(t272)]))
  let t271 = @simp.simp_tac(@list.List([@equal.gsym(@real.thm("SQRT_MUL")), @realax.thm("REAL_LE_MUL"), @real.thm("REAL_LE_INV_EQ"), @realarith.thm("REAL_LE_ADD"), @realarith.thm("REAL_LE_SQUARE")]))
  let t270 = @tactics.match_mp_tac(@real.thm("REAL_MUL_RINV_UNIQ"))
  let t269 = @tactics.conv_tac(@equal.sym_conv)
  let t268 = @list.List([@simp.asm_rewrite_tac(@list.List([@realax.thm("REAL_INV_0"), @real.thm("SQRT_0"), @calc_int.thm("REAL_MUL_LZERO")])), @tactics.all_tac])
  let t267 = @class.asm_cases_tac(@term_syntax.parse_term("Re((z : Cart[Real, 2])) * Re(z) + Im(z) * Im(z) == real_of_num(0)"))
  let t266 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(r : Real) * (d : Real) * (r * d) + -(i : Real) * d * (-i * d) == (r * r + i * i) * (d * d)"))]))
  let t265 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POW_2"), @realax.thm("real_div")]))
  let t275 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("complex_norm"), thm_store.get("complex_inv"), thm_store.get("RE"), thm_store.get("IM")]))), t265), t266), t267), t268), t269), t270), t271), t273), t274)
  thm_store.set("COMPLEX_NORM_INV", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], norm(complex_inv(z)) == inv(norm(z))"), t275))
}

///|
/// COMPLEX_NORM_DIV
fn step_175() -> Unit raise {
  let t276 = @simp.rewrite_tac(@list.List([thm_store.get("complex_div"), @realax.thm("real_div"), thm_store.get("COMPLEX_NORM_INV"), thm_store.get("COMPLEX_NORM_MUL")]))
  thm_store.set("COMPLEX_NORM_DIV", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], norm(complex_div(w, z)) == norm(w) / norm(z)"), t276))
}

///|
/// COMPLEX_NORM_TRIANGLE_SUB
fn step_176() -> Unit raise {
  let t277 = @meson.meson_tac(@list.List([@vectors.thm("NORM_TRIANGLE"), @vectors.thm("NORM_NEG"), thm_store.get("COMPLEX_ADD_ASSOC"), thm_store.get("COMPLEX_ADD_RINV"), thm_store.get("COMPLEX_ADD_RID")]))
  thm_store.set("COMPLEX_NORM_TRIANGLE_SUB", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], norm(w) <= norm(w + z) + norm(z)"), t277))
}

///|
/// COMPLEX_NORM_ABS_NORM
fn step_177() -> Unit raise {
  let t279 = @meson.meson_tac(@list.List([thm_store.get("COMPLEX_NEG_SUB"), @vectors.thm("NORM_NEG"), @real.thm("REAL_LE_SUB_RADD"), thm_store.get("complex_sub"), thm_store.get("COMPLEX_NORM_TRIANGLE_SUB")]))
  let t278 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) - (b : Real) <= (x : Real) && b - a <= x → abs(a - b) <= x")))
  let t280 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t278), t279)
  thm_store.set("COMPLEX_NORM_ABS_NORM", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], abs(norm(w) - norm(z)) <= norm(w - z)"), t280))
}

///|
/// COMPLEX_POW_EQ_1
fn step_178() -> Unit raise {
  let t290 = @tactics.conv_tac(@class.taut)
  let t289 = @simp.simp_tac(@list.List([@vectors.thm("REAL_ABS_NORM")]))
  let t288 = @simp.simp_tac(@list.List([thm_store.get("COMPLEX_NORM_POW"), thm_store.get("COMPLEX_NORM_CX"), @real.thm("REAL_POW_EQ_1"), @calc_int.thm("REAL_ABS_NUM")]))
  let t284 = @term_syntax.parse_term("(norm : (Cart[Real, 2]) -> Real)")
  let t287 = @tactics.disch_then(fn(x286 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x281 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s282 = @tactics.mp_tac(x281)
      fn(x283 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s282(x283)
      }
    })(((x285 : @kernel.Thm) => @equal.ap_term(t284, x285))(x286))
  })
  let t291 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t287), t288), t289), t290)
  thm_store.set("COMPLEX_POW_EQ_1", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], ∀ n : Num, complex_pow(z, n) == Cx(real_of_num(1)) → norm(z) == real_of_num(1) || n == 0"), t291))
}

///|
/// cnj
fn step_179() -> Unit raise {
  thm_store.set("cnj", @pair.new_definition(@term_syntax.parse_term("(cnj : (Cart[Real, 2]) -> Cart[Real, 2])((z : Cart[Real, 2])) == complex((Re(z), -Im(z)))")))
}

///|
/// CNJ_INJ
fn step_180() -> Unit raise {
  let t292 = @simp.rewrite_tac(@list.List([thm_store.get("cnj"), thm_store.get("COMPLEX_EQ"), thm_store.get("RE"), thm_store.get("IM"), @real.thm("REAL_EQ_NEG2")]))
  thm_store.set("CNJ_INJ", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], (cnj(w) == cnj(z)) == (w == z)"), t292))
}

///|
/// CNJ_CNJ
fn step_181() -> Unit raise {
  let t293 = @simp.rewrite_tac(@list.List([thm_store.get("cnj"), thm_store.get("COMPLEX_EQ"), thm_store.get("RE"), thm_store.get("IM"), @calc_int.thm("REAL_NEG_NEG")]))
  thm_store.set("CNJ_CNJ", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], cnj(cnj(z)) == z"), t293))
}

///|
/// CNJ_CX
fn step_182() -> Unit raise {
  let t294 = @simp.rewrite_tac(@list.List([thm_store.get("cnj"), thm_store.get("COMPLEX_EQ"), thm_store.get("CX_DEF"), @calc_int.thm("REAL_NEG_0"), thm_store.get("RE"), thm_store.get("IM")]))
  thm_store.set("CNJ_CX", @tactics.prove(@term_syntax.parse_term("∀ x : Real, cnj(Cx(x)) == Cx(x)"), t294))
}

///|
/// COMPLEX_NORM_CNJ
fn step_183() -> Unit raise {
  let t295 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_LNEG"), @calc_int.thm("REAL_MUL_RNEG"), thm_store.get("RE"), thm_store.get("IM"), @calc_int.thm("REAL_NEG_NEG")]))
  let t296 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("complex_norm"), thm_store.get("cnj"), @realarith.thm("REAL_POW_2")])), t295)
  thm_store.set("COMPLEX_NORM_CNJ", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], norm(cnj(z)) == norm(z)"), t296))
}

///|
/// CNJ_NEG
fn step_184() -> Unit raise {
  let t297 = @simp.rewrite_tac(@list.List([thm_store.get("cnj"), thm_store.get("complex_neg"), thm_store.get("COMPLEX_EQ"), thm_store.get("RE"), thm_store.get("IM")]))
  thm_store.set("CNJ_NEG", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], cnj(-z) == -cnj(z)"), t297))
}

///|
/// CNJ_INV
fn step_185() -> Unit raise {
  let t298 = @simp.rewrite_tac(@list.List([@realax.thm("real_div"), @calc_int.thm("REAL_NEG_NEG"), @realarith.thm("REAL_POW_2"), @calc_int.thm("REAL_MUL_LNEG"), @calc_int.thm("REAL_MUL_RNEG")]))
  let t299 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("cnj"), thm_store.get("complex_inv"), thm_store.get("COMPLEX_EQ"), thm_store.get("RE"), thm_store.get("IM")])), t298)
  thm_store.set("CNJ_INV", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], cnj(complex_inv(z)) == complex_inv(cnj(z))"), t299))
}

///|
/// CNJ_ADD
fn step_186() -> Unit raise {
  let t300 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_NEG_ADD"), @calc_int.thm("REAL_MUL_LNEG"), @calc_int.thm("REAL_MUL_RNEG"), @calc_int.thm("REAL_NEG_NEG")]))
  let t301 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("cnj"), thm_store.get("complex_add"), thm_store.get("COMPLEX_EQ"), thm_store.get("RE"), thm_store.get("IM")])), t300)
  thm_store.set("CNJ_ADD", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], cnj(w + z) == cnj(w) + cnj(z)"), t301))
}

///|
/// CNJ_SUB
fn step_187() -> Unit raise {
  let t302 = @simp.rewrite_tac(@list.List([thm_store.get("complex_sub"), thm_store.get("CNJ_ADD"), thm_store.get("CNJ_NEG")]))
  thm_store.set("CNJ_SUB", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], cnj(w - z) == cnj(w) - cnj(z)"), t302))
}

///|
/// CNJ_MUL
fn step_188() -> Unit raise {
  let t303 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_NEG_ADD"), @calc_int.thm("REAL_MUL_LNEG"), @calc_int.thm("REAL_MUL_RNEG"), @calc_int.thm("REAL_NEG_NEG")]))
  let t304 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("cnj"), thm_store.get("complex_mul"), thm_store.get("COMPLEX_EQ"), thm_store.get("RE"), thm_store.get("IM")])), t303)
  thm_store.set("CNJ_MUL", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], cnj(complex_mul(w, z)) == complex_mul(cnj(w), cnj(z))"), t304))
}

///|
/// CNJ_DIV
fn step_189() -> Unit raise {
  let t305 = @simp.rewrite_tac(@list.List([thm_store.get("complex_div"), thm_store.get("CNJ_MUL"), thm_store.get("CNJ_INV")]))
  thm_store.set("CNJ_DIV", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], cnj(complex_div(w, z)) == complex_div(cnj(w), cnj(z))"), t305))
}

///|
/// CNJ_POW
fn step_190() -> Unit raise {
  let t306 = @simp.asm_rewrite_tac(@list.List([thm_store.get("complex_pow"), thm_store.get("CNJ_MUL"), thm_store.get("CNJ_CX")]))
  let t307 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @nums.induct_tac), t306)
  thm_store.set("CNJ_POW", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], ∀ n : Num, cnj(complex_pow(z, n)) == complex_pow(cnj(z), n)"), t307))
}

///|
/// RE_CNJ
fn step_191() -> Unit raise {
  let t308 = @simp.rewrite_tac(@list.List([thm_store.get("cnj"), thm_store.get("RE")]))
  thm_store.set("RE_CNJ", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], Re(cnj(z)) == Re(z)"), t308))
}

///|
/// IM_CNJ
fn step_192() -> Unit raise {
  let t309 = @simp.rewrite_tac(@list.List([thm_store.get("cnj"), thm_store.get("IM")]))
  thm_store.set("IM_CNJ", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], Im(cnj(z)) == -Im(z)"), t309))
}

///|
/// CNJ_EQ_CX
fn step_193() -> Unit raise {
  let t310 = @tactics.conv_tac(@calc_rat.real_ring)
  let t311 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_EQ"), thm_store.get("RE_CNJ"), thm_store.get("IM_CNJ"), thm_store.get("RE_CX"), thm_store.get("IM_CX")])), t310)
  thm_store.set("CNJ_EQ_CX", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ z : Cart[Real, 2], (cnj(z) == Cx(x)) == (z == Cx(x))"), t311))
}

///|
/// CNJ_EQ_0
fn step_194() -> Unit raise {
  let t312 = @simp.rewrite_tac(@list.List([thm_store.get("CNJ_EQ_CX")]))
  thm_store.set("CNJ_EQ_0", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], (cnj(z) == Cx(real_of_num(0))) == (z == Cx(real_of_num(0)))"), t312))
}

///|
/// COMPLEX_ADD_CNJ
fn step_195() -> Unit raise {
  let t313 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_EQ"), thm_store.get("RE_CX"), thm_store.get("IM_CX"), thm_store.get("RE_ADD"), thm_store.get("IM_ADD"), thm_store.get("RE_CNJ"), thm_store.get("IM_CNJ")])), @calc_rat.real_arith_tac)
  thm_store.set("COMPLEX_ADD_CNJ", @tactics.prove(@term_syntax.parse_term("(∀ z : Cart[Real, 2], z + cnj(z) == Cx(real_of_num(2) * Re(z))) && (∀ z : Cart[Real, 2], cnj(z) + z == Cx(real_of_num(2) * Re(z)))"), t313))
}

///|
/// CNJ_II
fn step_196() -> Unit raise {
  let t314 = @simp.rewrite_tac(@list.List([thm_store.get("cnj"), thm_store.get("ii"), thm_store.get("RE"), thm_store.get("IM"), thm_store.get("complex_neg"), @calc_int.thm("REAL_NEG_0")]))
  thm_store.set("CNJ_II", @tactics.prove(@term_syntax.parse_term("cnj(ii) == -ii"), t314))
}

///|
/// CX_RE_CNJ
fn step_197() -> Unit raise {
  let t315 = @simp.rewrite_tac(@list.List([thm_store.get("RE_ADD"), thm_store.get("IM_ADD"), thm_store.get("RE_CNJ"), thm_store.get("IM_CNJ")]))
  let t316 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_EQ"), thm_store.get("RE_DIV_CX"), thm_store.get("IM_DIV_CX"), thm_store.get("RE_CX"), thm_store.get("IM_CX")])), t315), @calc_rat.real_arith_tac)
  thm_store.set("CX_RE_CNJ", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], Cx(Re(z)) == complex_div(z + cnj(z), Cx(real_of_num(2)))"), t316))
}

///|
/// CX_IM_CNJ
fn step_198() -> Unit raise {
  let t317 = @simp.rewrite_tac(@list.List([thm_store.get("RE_SUB"), thm_store.get("IM_SUB"), thm_store.get("RE_CNJ"), thm_store.get("IM_CNJ")]))
  let t318 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_EQ"), thm_store.get("RE_DIV_CX"), thm_store.get("IM_DIV_CX"), thm_store.get("RE_CX"), thm_store.get("IM_CX"), thm_store.get("COMPLEX_MUL_LNEG"), thm_store.get("RE_NEG"), thm_store.get("IM_NEG"), thm_store.get("RE_MUL_II"), thm_store.get("IM_MUL_II")])), t317), @calc_rat.real_arith_tac)
  thm_store.set("CX_IM_CNJ", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], Cx(Im(z)) == complex_mul(-ii, complex_div(z - cnj(z), Cx(real_of_num(2))))"), t318))
}

///|
/// FORALL_CNJ
fn step_199() -> Unit raise {
  let t319 = @meson.meson_tac(@list.List([thm_store.get("CNJ_CNJ")]))
  thm_store.set("FORALL_CNJ", @tactics.prove(@term_syntax.parse_term("(∀ z : Cart[Real, 2], (P : (Cart[Real, 2]) -> Bool)(cnj(z))) == (∀ z : Cart[Real, 2], P(z))"), t319))
}

///|
/// EXISTS_CNJ
fn step_200() -> Unit raise {
  let t320 = @meson.meson_tac(@list.List([thm_store.get("CNJ_CNJ")]))
  thm_store.set("EXISTS_CNJ", @tactics.prove(@term_syntax.parse_term("(∃ z : Cart[Real, 2], (P : (Cart[Real, 2]) -> Bool)(cnj(z))) == (∃ z : Cart[Real, 2], P(z))"), t320))
}

///|
/// COMPLEX_NORM_POW_2
fn step_201() -> Unit raise {
  let t322 = @tactics.conv_tac(@calc_rat.real_ring)
  let t321 = @simp.rewrite_tac(@list.List([thm_store.get("cnj"), thm_store.get("complex_mul"), thm_store.get("CX_DEF"), thm_store.get("RE"), thm_store.get("IM"), thm_store.get("COMPLEX_EQ")]))
  let t323 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("CX_POW")), thm_store.get("COMPLEX_SQNORM")]))), t321), t322)
  thm_store.set("COMPLEX_NORM_POW_2", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], complex_pow(Cx(norm(z)), 2) == complex_mul(z, cnj(z))"), t323))
}

///|
/// COMPLEX_MUL_CNJ
fn step_202() -> Unit raise {
  let t326 = @tactics.conv_tac(@calc_rat.real_ring)
  let t325 = @simp.rewrite_tac(@list.List([thm_store.get("CX_DEF")]))
  let t324 = @simp.rewrite_tac(@list.List([thm_store.get("cnj"), thm_store.get("complex_mul"), thm_store.get("RE"), thm_store.get("IM"), @equal.gsym(thm_store.get("CX_POW")), thm_store.get("COMPLEX_SQNORM")]))
  let t327 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_MUL_SYM")]))), t324), t325), @tactics.ap_term_tac), @tactics.binop_tac), t326)
  thm_store.set("COMPLEX_MUL_CNJ", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], complex_mul(cnj(z), z) == complex_pow(Cx(norm(z)), 2) && complex_mul(z, cnj(z)) == complex_pow(Cx(norm(z)), 2)"), t327))
}

///|
/// COMPLEX_INV_CNJ
fn step_203() -> Unit raise {
  let t329 = @simp.asm_rewrite_tac(@list.List([thm_store.get("COMPLEX_NORM_ZERO"), @calc_num.thm("ARITH")]))
  let t328 = @simp.asm_rewrite_tac(@list.List([thm_store.get("COMPLEX_MUL_CNJ"), @equal.gsym(thm_store.get("CX_POW")), thm_store.get("CX_INJ"), @real.thm("REAL_POW_EQ_0")]))
  let t330 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(complex_field(@term_syntax.parse_term("complex_mul((x : Cart[Real, 2]), (y : Cart[Real, 2])) == (z : Cart[Real, 2]) && !(x == Cx(real_of_num(0))) && !(z == Cx(real_of_num(0))) → complex_inv(x) == complex_div(y, z)"))), t328), t329)
  let t331 = @list.List([@simp.asm_rewrite_tac(@list.List([thm_store.get("CNJ_CX"), thm_store.get("complex_div"), thm_store.get("COMPLEX_INV_0"), thm_store.get("COMPLEX_MUL_LZERO")])), t330])
  let t332 = @tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @class.asm_cases_tac(@term_syntax.parse_term("(z : Cart[Real, 2]) == Cx(real_of_num(0))"))), t331)
  thm_store.set("COMPLEX_INV_CNJ", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], complex_inv(z) == complex_div(cnj(z), complex_pow(Cx(norm(z)), 2))"), t332))
}

///|
/// COMPLEX_DIV_CNJ
fn step_204() -> Unit raise {
  let t338 = @simp.rewrite_tac(@list.List([thm_store.get("complex_div")]))
  let t337 = @simp.gen_rewrite_tac(fn(x334 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s335 = @equal.land_conv(x334)
    fn(x336 : @kernel.Term) -> @kernel.Thm raise {
      s335(x336)
    }
  }, @list.List([thm_store.get("COMPLEX_INV_CNJ")]))
  let t333 = @simp.rewrite_tac(@list.List([thm_store.get("complex_div"), @equal.gsym(thm_store.get("COMPLEX_MUL_ASSOC"))]))
  let t339 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t333), @tactics.ap_term_tac), t337), t338)
  thm_store.set("COMPLEX_DIV_CNJ", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, 2], ∀ b : Cart[Real, 2], complex_div(a, b) == complex_div(complex_mul(a, cnj(b)), complex_pow(Cx(norm(b)), 2))"), t339))
}

///|
/// RE_COMPLEX_DIV_EQ_0
fn step_205() -> Unit raise {
  let t346 = @simp.rewrite_tac(@list.List([thm_store.get("CNJ_CX"), thm_store.get("COMPLEX_MUL_RZERO"), thm_store.get("RE_CX")]))
  let t345 = @simp.asm_rewrite_tac(@list.List([]))
  let t344 = @class.asm_cases_tac(@term_syntax.parse_term("(b : Cart[Real, 2]) == Cx(real_of_num(0))"))
  let t343 = @simp.rewrite_tac(@list.List([thm_store.get("RE_MUL_CX"), @real.thm("REAL_INV_EQ_0"), @real.thm("REAL_POW_EQ_0"), @calc_num.thm("ARITH"), @realarith.thm("REAL_ENTIRE"), thm_store.get("COMPLEX_NORM_ZERO")]))
  let t341 = @equal.gsym(thm_store.get("CX_INV"))
  let t342 = @simp.rewrite_tac(@list.List([thm_store.get("complex_div"), @equal.gsym(thm_store.get("CX_POW")), t341]))
  let t340 = @simp.once_rewrite_tac(@list.List([thm_store.get("COMPLEX_DIV_CNJ")]))
  let t347 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t340), t342), t343), t344), t345), t346)
  thm_store.set("RE_COMPLEX_DIV_EQ_0", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, 2], ∀ b : Cart[Real, 2], (Re(complex_div(a, b)) == real_of_num(0)) == (Re(complex_mul(a, cnj(b))) == real_of_num(0))"), t347))
}

///|
/// IM_COMPLEX_DIV_EQ_0
fn step_206() -> Unit raise {
  let t354 = @simp.rewrite_tac(@list.List([thm_store.get("CNJ_CX"), thm_store.get("COMPLEX_MUL_RZERO"), thm_store.get("IM_CX")]))
  let t353 = @simp.asm_rewrite_tac(@list.List([]))
  let t352 = @class.asm_cases_tac(@term_syntax.parse_term("(b : Cart[Real, 2]) == Cx(real_of_num(0))"))
  let t351 = @simp.rewrite_tac(@list.List([thm_store.get("IM_MUL_CX"), @real.thm("REAL_INV_EQ_0"), @real.thm("REAL_POW_EQ_0"), @calc_num.thm("ARITH"), @realarith.thm("REAL_ENTIRE"), thm_store.get("COMPLEX_NORM_ZERO")]))
  let t349 = @equal.gsym(thm_store.get("CX_INV"))
  let t350 = @simp.rewrite_tac(@list.List([thm_store.get("complex_div"), @equal.gsym(thm_store.get("CX_POW")), t349]))
  let t348 = @simp.once_rewrite_tac(@list.List([thm_store.get("COMPLEX_DIV_CNJ")]))
  let t355 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t348), t350), t351), t352), t353), t354)
  thm_store.set("IM_COMPLEX_DIV_EQ_0", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, 2], ∀ b : Cart[Real, 2], (Im(complex_div(a, b)) == real_of_num(0)) == (Im(complex_mul(a, cnj(b))) == real_of_num(0))"), t355))
}

///|
/// RE_COMPLEX_DIV_GT_0
fn step_207() -> Unit raise {
  let t363 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_RMUL_EQ"), @real.thm("REAL_LT_INV_EQ"), @real.thm("REAL_POW_LT"), @calc_num.thm("ARITH"), thm_store.get("COMPLEX_NORM_NZ")]))
  let t362 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) < (a : Real) * (x : Real)) == (real_of_num(0) * x < a * x)"))]))
  let t361 = @simp.asm_rewrite_tac(@list.List([thm_store.get("CNJ_CX"), thm_store.get("COMPLEX_MUL_RZERO"), thm_store.get("RE_CX"), @calc_int.thm("REAL_MUL_LZERO")]))
  let t360 = @class.asm_cases_tac(@term_syntax.parse_term("(b : Cart[Real, 2]) == Cx(real_of_num(0))"))
  let t359 = @simp.rewrite_tac(@list.List([thm_store.get("RE_MUL_CX"), @real.thm("REAL_INV_EQ_0"), @real.thm("REAL_POW_EQ_0"), @calc_num.thm("ARITH"), @realarith.thm("REAL_ENTIRE"), thm_store.get("COMPLEX_NORM_ZERO")]))
  let t357 = @equal.gsym(thm_store.get("CX_INV"))
  let t358 = @simp.rewrite_tac(@list.List([thm_store.get("complex_div"), @equal.gsym(thm_store.get("CX_POW")), t357]))
  let t356 = @simp.once_rewrite_tac(@list.List([thm_store.get("COMPLEX_DIV_CNJ")]))
  let t364 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t356), t358), t359), t360), t361), t362), t363)
  thm_store.set("RE_COMPLEX_DIV_GT_0", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, 2], ∀ b : Cart[Real, 2], (real_of_num(0) < Re(complex_div(a, b))) == (real_of_num(0) < Re(complex_mul(a, cnj(b))))"), t364))
}

///|
/// IM_COMPLEX_DIV_GT_0
fn step_208() -> Unit raise {
  let t372 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_RMUL_EQ"), @real.thm("REAL_LT_INV_EQ"), @real.thm("REAL_POW_LT"), @calc_num.thm("ARITH"), thm_store.get("COMPLEX_NORM_NZ")]))
  let t371 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) < (a : Real) * (x : Real)) == (real_of_num(0) * x < a * x)"))]))
  let t370 = @simp.asm_rewrite_tac(@list.List([thm_store.get("CNJ_CX"), thm_store.get("COMPLEX_MUL_RZERO"), thm_store.get("IM_CX"), @calc_int.thm("REAL_MUL_LZERO")]))
  let t369 = @class.asm_cases_tac(@term_syntax.parse_term("(b : Cart[Real, 2]) == Cx(real_of_num(0))"))
  let t368 = @simp.rewrite_tac(@list.List([thm_store.get("IM_MUL_CX"), @real.thm("REAL_INV_EQ_0"), @real.thm("REAL_POW_EQ_0"), @calc_num.thm("ARITH"), @realarith.thm("REAL_ENTIRE"), thm_store.get("COMPLEX_NORM_ZERO")]))
  let t366 = @equal.gsym(thm_store.get("CX_INV"))
  let t367 = @simp.rewrite_tac(@list.List([thm_store.get("complex_div"), @equal.gsym(thm_store.get("CX_POW")), t366]))
  let t365 = @simp.once_rewrite_tac(@list.List([thm_store.get("COMPLEX_DIV_CNJ")]))
  let t373 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t365), t367), t368), t369), t370), t371), t372)
  thm_store.set("IM_COMPLEX_DIV_GT_0", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, 2], ∀ b : Cart[Real, 2], (real_of_num(0) < Im(complex_div(a, b))) == (real_of_num(0) < Im(complex_mul(a, cnj(b))))"), t373))
}

///|
/// RE_COMPLEX_DIV_GE_0
fn step_209() -> Unit raise {
  let t374 = @simp.rewrite_tac(@list.List([thm_store.get("RE_COMPLEX_DIV_GT_0"), thm_store.get("RE_COMPLEX_DIV_EQ_0")]))
  let t375 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) <= (x : Real)) == (real_of_num(0) < x || x == real_of_num(0))"))])), t374)
  thm_store.set("RE_COMPLEX_DIV_GE_0", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, 2], ∀ b : Cart[Real, 2], (real_of_num(0) <= Re(complex_div(a, b))) == (real_of_num(0) <= Re(complex_mul(a, cnj(b))))"), t375))
}

///|
/// IM_COMPLEX_DIV_GE_0
fn step_210() -> Unit raise {
  let t376 = @simp.rewrite_tac(@list.List([thm_store.get("IM_COMPLEX_DIV_GT_0"), thm_store.get("IM_COMPLEX_DIV_EQ_0")]))
  let t377 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) <= (x : Real)) == (real_of_num(0) < x || x == real_of_num(0))"))])), t376)
  thm_store.set("IM_COMPLEX_DIV_GE_0", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, 2], ∀ b : Cart[Real, 2], (real_of_num(0) <= Im(complex_div(a, b))) == (real_of_num(0) <= Im(complex_mul(a, cnj(b))))"), t377))
}

///|
/// RE_COMPLEX_DIV_LE_0
fn step_211() -> Unit raise {
  let t378 = @simp.rewrite_tac(@list.List([@equal.gsym(@realarith.thm("REAL_NOT_LT")), thm_store.get("RE_COMPLEX_DIV_GT_0")]))
  thm_store.set("RE_COMPLEX_DIV_LE_0", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, 2], ∀ b : Cart[Real, 2], (Re(complex_div(a, b)) <= real_of_num(0)) == (Re(complex_mul(a, cnj(b))) <= real_of_num(0))"), t378))
}

///|
/// IM_COMPLEX_DIV_LE_0
fn step_212() -> Unit raise {
  let t379 = @simp.rewrite_tac(@list.List([@equal.gsym(@realarith.thm("REAL_NOT_LT")), thm_store.get("IM_COMPLEX_DIV_GT_0")]))
  thm_store.set("IM_COMPLEX_DIV_LE_0", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, 2], ∀ b : Cart[Real, 2], (Im(complex_div(a, b)) <= real_of_num(0)) == (Im(complex_mul(a, cnj(b))) <= real_of_num(0))"), t379))
}

///|
/// RE_COMPLEX_DIV_LT_0
fn step_213() -> Unit raise {
  let t380 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_NOT_LE")), thm_store.get("RE_COMPLEX_DIV_GE_0")]))
  thm_store.set("RE_COMPLEX_DIV_LT_0", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, 2], ∀ b : Cart[Real, 2], (Re(complex_div(a, b)) < real_of_num(0)) == (Re(complex_mul(a, cnj(b))) < real_of_num(0))"), t380))
}

///|
/// IM_COMPLEX_DIV_LT_0
fn step_214() -> Unit raise {
  let t381 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_NOT_LE")), thm_store.get("IM_COMPLEX_DIV_GE_0")]))
  thm_store.set("IM_COMPLEX_DIV_LT_0", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, 2], ∀ b : Cart[Real, 2], (Im(complex_div(a, b)) < real_of_num(0)) == (Im(complex_mul(a, cnj(b))) < real_of_num(0))"), t381))
}

///|
/// IM_COMPLEX_INV_GE_0
fn step_215() -> Unit raise {
  let t383 = @simp.rewrite_tac(@list.List([thm_store.get("complex_div"), thm_store.get("COMPLEX_MUL_LID"), thm_store.get("IM_CNJ")]))
  let t382 = @term_syntax.parse_term("(z : Cart[Real, 2])")
  let t384 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("Cx(real_of_num(1))"), t382]), thm_store.get("IM_COMPLEX_DIV_GE_0")))), t383), @calc_rat.real_arith_tac)
  thm_store.set("IM_COMPLEX_INV_GE_0", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], (real_of_num(0) <= Im(complex_inv(z))) == (Im(z) <= real_of_num(0))"), t384))
}

///|
/// IM_COMPLEX_INV_LE_0
fn step_216() -> Unit raise {
  let t385 = @meson.meson_tac(@list.List([thm_store.get("IM_COMPLEX_INV_GE_0"), thm_store.get("COMPLEX_INV_INV")]))
  thm_store.set("IM_COMPLEX_INV_LE_0", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], (Im(complex_inv(z)) <= real_of_num(0)) == (real_of_num(0) <= Im(z))"), t385))
}

///|
/// IM_COMPLEX_INV_GT_0
fn step_217() -> Unit raise {
  let t386 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) < (a : Real)) == !(a <= real_of_num(0))")), thm_store.get("IM_COMPLEX_INV_LE_0")])), @calc_rat.real_arith_tac)
  thm_store.set("IM_COMPLEX_INV_GT_0", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], (real_of_num(0) < Im(complex_inv(z))) == (Im(z) < real_of_num(0))"), t386))
}

///|
/// IM_COMPLEX_INV_LT_0
fn step_218() -> Unit raise {
  let t387 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) < real_of_num(0)) == !(real_of_num(0) <= a)")), thm_store.get("IM_COMPLEX_INV_GE_0")])), @calc_rat.real_arith_tac)
  thm_store.set("IM_COMPLEX_INV_LT_0", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], (Im(complex_inv(z)) < real_of_num(0)) == (real_of_num(0) < Im(z))"), t387))
}

///|
/// IM_COMPLEX_INV_EQ_0
fn step_219() -> Unit raise {
  let t388 = @tactics.then_tac(@simp.simp_tac(@list.List([@equal.gsym(@realax.thm("REAL_LE_ANTISYM")), thm_store.get("IM_COMPLEX_INV_LE_0"), thm_store.get("IM_COMPLEX_INV_GE_0")])), @calc_rat.real_arith_tac)
  thm_store.set("IM_COMPLEX_INV_EQ_0", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], (Im(complex_inv(z)) == real_of_num(0)) == (Im(z) == real_of_num(0))"), t388))
}

///|
/// REAL_SGN_RE_COMPLEX_DIV
fn step_220() -> Unit raise {
  let t389 = @simp.rewrite_tac(@list.List([@real.thm("real_sgn"), thm_store.get("RE_COMPLEX_DIV_GT_0"), thm_store.get("RE_COMPLEX_DIV_GE_0"), @calc_rat.real_arith(@term_syntax.parse_term("((x : Real) < real_of_num(0)) == !(real_of_num(0) <= x)"))]))
  thm_store.set("REAL_SGN_RE_COMPLEX_DIV", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], real_sgn(Re(complex_div(w, z))) == real_sgn(Re(complex_mul(w, cnj(z))))"), t389))
}

///|
/// REAL_SGN_IM_COMPLEX_DIV
fn step_221() -> Unit raise {
  let t390 = @simp.rewrite_tac(@list.List([@real.thm("real_sgn"), thm_store.get("IM_COMPLEX_DIV_GT_0"), thm_store.get("IM_COMPLEX_DIV_GE_0"), @calc_rat.real_arith(@term_syntax.parse_term("((x : Real) < real_of_num(0)) == !(real_of_num(0) <= x)"))]))
  thm_store.set("REAL_SGN_IM_COMPLEX_DIV", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], real_sgn(Im(complex_div(w, z))) == real_sgn(Im(complex_mul(w, cnj(z))))"), t390))
}

///|
/// COMPLEX_NORM_GE_RE_IM
fn step_222() -> Unit raise {
  let t393 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_ADDR"), @real.thm("REAL_LE_ADDL"), @realarith.thm("REAL_POW_2"), @realarith.thm("REAL_LE_SQUARE")]))
  let t392 = @tactics.match_mp_tac(@real.thm("SQRT_MONO_LE"))
  let t391 = @simp.rewrite_tac(@list.List([thm_store.get("complex_norm")]))
  let t394 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.once_rewrite_tac(@list.List([@equal.gsym(@real.thm("POW_2_SQRT_ABS"))]))), t391), @tactics.conj_tac), t392), t393)
  thm_store.set("COMPLEX_NORM_GE_RE_IM", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], abs(Re(z)) <= norm(z) && abs(Im(z)) <= norm(z)"), t394))
}

///|
/// COMPLEX_NORM_LE_RE_IM
fn step_223() -> Unit raise {
  let t395 = @simp.rewrite_tac(@list.List([@cart.thm("DIMINDEX_2"), @vectors.thm("SUM_2"), thm_store.get("RE_DEF"), thm_store.get("IM_DEF")]))
  let t396 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(z : Cart[Real, 2])"), @vectors.thm("NORM_LE_L1")))), t395)
  thm_store.set("COMPLEX_NORM_LE_RE_IM", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], norm(z) <= abs(Re(z)) + abs(Im(z))"), t396))
}

///|
/// COMPLEX_L1_LE_NORM
fn step_224() -> Unit raise {
  let t400 = @simp.rewrite_tac(@list.List([@cart.thm("DIMINDEX_2"), @vectors.thm("SUM_2"), thm_store.get("RE_DEF"), thm_store.get("IM_DEF")]))
  let t399 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(z : Cart[Real, 2])"), @vectors.thm("L1_LE_NORM")))
  let t398 = @simp.simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) * (x / real_of_num(2) * (y : Real)) == pow(x, 2) / real_of_num(2) * y")), @real.thm("SQRT_POW_2"), @realarith.thm("REAL_POS"), @real.thm("SQRT_POS_LT"), @real.thm("REAL_OF_NUM_LT"), @calc_num.thm("ARITH")]))
  let t397 = @tactics.exists_tac(@term_syntax.parse_term("sqrt(real_of_num(2))"))
  let t401 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@real.thm("REAL_LE_LCANCEL_IMP"))), t397), t398), t399), t400), @calc_rat.real_arith_tac)
  thm_store.set("COMPLEX_L1_LE_NORM", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], sqrt(real_of_num(2)) / real_of_num(2) * (abs(Re(z)) + abs(Im(z))) <= norm(z)"), t401))
}

///|
/// csqrt
fn step_225() -> Unit raise {
  thm_store.set("csqrt", @pair.new_definition(@term_syntax.parse_term("(csqrt : (Cart[Real, 2]) -> Cart[Real, 2])((z : Cart[Real, 2])) == (if Im(z) == real_of_num(0) { if real_of_num(0) <= Re(z) { complex((sqrt(Re(z)), real_of_num(0))) } else { complex((real_of_num(0), sqrt(-Re(z)))) } } else { complex((sqrt((norm(z) + Re(z)) / real_of_num(2)), Im(z) / abs(Im(z)) * sqrt((norm(z) - Re(z)) / real_of_num(2)))) })")))
}

///|
/// CSQRT
fn step_226() -> Unit raise {
  let t431 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_DIV_REFL"), @real.thm("REAL_ABS_ZERO"), @realarith.thm("REAL_MUL_RID")]))
  let t430 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_MUL_LID"), @equal.gsym(@realax.thm("real_div"))]))
  let t429 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t427 = @term_syntax.parse_term("real_of_num(2) * ((i : Real) * (a' : Real) * ((a : Real) * (h : Real))) == i * (real_of_num(2) * h * (a * a'))")
  let t428 = @simp.once_rewrite_tac(@list.List([@theorems.ac(@real.thm("REAL_MUL_AC"))(t427)]))
  let t426 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_MUL"), @real.thm("REAL_ABS_INV"), @calc_int.thm("REAL_ABS_NUM")]))
  let t425 = @simp.rewrite_tac(@list.List([@real.thm("POW_2_SQRT_ABS")]))
  let t424 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ADD_SUB"), @equal.gsym(@real.thm("REAL_POW_MUL"))]))
  let t423 = @simp.simp_tac(@list.List([@real.thm("SQRT_POW_2"), @realarith.thm("REAL_LE_ADD"), @simp.rewrite_rule(@list.List([@equal.gsym(@realarith.thm("REAL_POW_2"))]))(@realarith.thm("REAL_LE_SQUARE"))]))
  let t422 = @simp.rewrite_tac(@list.List([thm_store.get("complex_norm"), @equal.gsym(@realarith.thm("REAL_POW_2"))]))
  let t421 = @simp.rewrite_tac(@list.List([@real.thm("REAL_DIFFSQ")]))
  let t419 = @term_syntax.parse_term("(a : Real) * (b : Real) * ((a' : Real) * b) == a * a' * (b * b)")
  let t420 = @simp.once_rewrite_tac(@list.List([@theorems.ac(@real.thm("REAL_MUL_AC"))(t419)]))
  let t418 = @simp.rewrite_tac(@list.List([@realax.thm("real_div")]))
  let t416 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_MUL_RID")]))
  let t415 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t414 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_MUL_ASSOC"))]))
  let t413 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(m : Real) + (r : Real) - (m - r) == r * real_of_num(2)"))]))
  let t412 = @simp.rewrite_tac(@list.List([@realax.thm("real_div"), @realax.thm("REAL_MUL_LID"), @equal.gsym(@real.thm("REAL_SUB_RDISTRIB"))]))
  let t417 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@real.thm("REAL_POW_DIV"), @real.thm("REAL_POW2_ABS"), @real.thm("REAL_POW_EQ_0"), @real.thm("REAL_DIV_REFL")])), t412), t413), t414), t415), t416), @tactics.all_tac])
  let t411 = @simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_EQ"), thm_store.get("RE"), thm_store.get("IM")]))
  let t410 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_DIV"), @realarith.thm("REAL_POS"), @equal.gsym(@real.thm("SQRT_MUL")), @real.thm("SQRT_POW_2")]))
  let t409 = @list.List([@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(z : Cart[Real, 2])"), thm_store.get("COMPLEX_NORM_GE_RE_IM"))), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t408 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= norm((z : Cart[Real, 2])) + Re(z) && real_of_num(0) <= norm(z) - Re(z)"), @tactics.strip_assume_tac)
  let t407 = @simp.rewrite_tac(@list.List([@equal.gsym(@realarith.thm("REAL_POW_2"))]))
  let t406 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(s : Real) * s - (i : Real) * (s' : Real) * (i * s') == s * s - i * i * (s' * s') && s * (i * s') + i * s' * s == real_of_num(2) * (i * (s * s'))"))]))
  let t405 = @simp.rewrite_tac(@list.List([thm_store.get("complex_mul"), thm_store.get("RE"), thm_store.get("IM")]))
  let t403 = @simp.asm_simp_tac(@list.List([@real.thm("SQRT_POW_2"), @calc_rat.real_arith(@term_syntax.parse_term("!(real_of_num(0) <= (x : Real)) → real_of_num(0) <= -x"))]))
  let t402 = @simp.rewrite_tac(@list.List([@real.thm("REAL_NEG_EQ"), @equal.gsym(@realarith.thm("REAL_POW_2"))]))
  let t404 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([thm_store.get("CX_DEF"), thm_store.get("complex_mul"), thm_store.get("RE"), thm_store.get("IM"), @calc_int.thm("REAL_MUL_RZERO"), @calc_int.thm("REAL_MUL_LZERO"), @real.thm("REAL_SUB_LZERO"), @real.thm("REAL_SUB_RZERO"), @realax.thm("REAL_ADD_LID"), thm_store.get("COMPLEX_EQ")]))), t402), t403), @tactics.all_tac])
  let t432 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_POW_2"), thm_store.get("csqrt")]))), @class.cond_cases_tac), t404), t405), t406), t407), t408), t409), t410), t411), @tactics.conj_tac), t417), t418), t420), t421), t422), t423), t424), t425), t426), t428), t429), t430), t431)
  thm_store.set("CSQRT", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], complex_pow(csqrt(z), 2) == z"), t432))
}

///|
/// CX_SQRT
fn step_227() -> Unit raise {
  let t433 = @simp.simp_tac(@list.List([thm_store.get("csqrt"), thm_store.get("IM_CX"), thm_store.get("RE_CX"), thm_store.get("COMPLEX_EQ"), thm_store.get("RE"), thm_store.get("IM")]))
  thm_store.set("CX_SQRT", @tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(0) <= x → Cx(sqrt(x)) == csqrt(Cx(x))"), t433))
}

///|
/// CSQRT_CX
fn step_228() -> Unit raise {
  let t434 = @simp.simp_tac(@list.List([thm_store.get("CX_SQRT")]))
  thm_store.set("CSQRT_CX", @tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(0) <= x → csqrt(Cx(x)) == Cx(sqrt(x))"), t434))
}

///|
/// CSQRT_0
fn step_229() -> Unit raise {
  let t435 = @simp.simp_tac(@list.List([thm_store.get("CSQRT_CX"), @realarith.thm("REAL_POS"), @real.thm("SQRT_0")]))
  thm_store.set("CSQRT_0", @tactics.prove(@term_syntax.parse_term("csqrt(Cx(real_of_num(0))) == Cx(real_of_num(0))"), t435))
}

///|
/// CSQRT_1
fn step_230() -> Unit raise {
  let t436 = @simp.simp_tac(@list.List([thm_store.get("CSQRT_CX"), @realarith.thm("REAL_POS"), @real.thm("SQRT_1")]))
  thm_store.set("CSQRT_1", @tactics.prove(@term_syntax.parse_term("csqrt(Cx(real_of_num(1))) == Cx(real_of_num(1))"), t436))
}

///|
/// CSQRT_PRINCIPAL
fn step_231() -> Unit raise {
  let t450 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_LE_SQUARE"), @realarith.thm("REAL_ENTIRE")]))
  let t449 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) < (x : Real)) == (real_of_num(0) <= x && !(x == real_of_num(0)))"))]))
  let t448 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POW_2"), @realarith.thm("REAL_LE_SQUARE"), @real.thm("REAL_LT_ADDR")]))
  let t447 = @tactics.match_mp_tac(@real.thm("SQRT_MONO_LT"))
  let t446 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("POW_2_SQRT_ABS"))]))
  let t445 = @simp.rewrite_tac(@list.List([thm_store.get("complex_norm")]))
  let t444 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("abs((y : Real)) < (x : Real) → real_of_num(0) < (x + y) / real_of_num(2)")))
  let t451 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disj1_tac, @tactics.match_mp_tac(@real.thm("SQRT_POS_LT"))), t444), t445), t446), t447), t448), t449), t450)
  let t443 = @tactics.match_mp_tac(@real.thm("SQRT_POS_LE"))
  let t452 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disj2_tac, @simp.rewrite_tac(@list.List([@realax.thm("real_ge")]))), t443), @calc_rat.asm_real_arith_tac)
  let t441 = @drule.match_mp(@real.thm("SQRT_POS_LE"))
  let t453 = @list.List([@tactics.then_tac(@tactics.first_assum(fn(x442 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x438 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s439 = @tactics.mp_tac(x438)
      fn(x440 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s439(x440)
      }
    })(t441(x442))
  }), @calc_rat.real_arith_tac), t452, t451])
  let t437 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([thm_store.get("RE"), thm_store.get("IM")]))))
  let t454 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("csqrt")]))), t437), t453)
  thm_store.set("CSQRT_PRINCIPAL", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], real_of_num(0) < Re(csqrt(z)) || Re(csqrt(z)) == real_of_num(0) && real_of_num(0) <= Im(csqrt(z))"), t454))
}

///|
/// RE_CSQRT
fn step_232() -> Unit raise {
  let t455 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t456 = @tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(thm_store.get("CSQRT_PRINCIPAL")), t455), @calc_rat.real_arith_tac)
  thm_store.set("RE_CSQRT", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], real_of_num(0) <= Re(csqrt(z))"), t456))
}

///|
/// CSQRT_UNIQUE
fn step_233() -> Unit raise {
  let t488 = @tactics.pop_assum(fn(x485 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s486 = @tactics.mp_tac(x485)
    fn(x487 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s486(x487)
    }
  })
  let t484 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("complex_pow((s : Cart[Real, 2]), 2)"), thm_store.get("CSQRT_PRINCIPAL")))
  let t483 = @simp.rewrite_tac(@list.List([thm_store.get("RE_NEG"), thm_store.get("IM_NEG"), thm_store.get("COMPLEX_EQ"), thm_store.get("RE_CX"), thm_store.get("IM_CX")]))
  let t479 = @term_syntax.parse_term("Im")
  let t482 = @tactics.first_x_assum(fn(x481 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x476 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s477 = @tactics.mp_tac(x476)
      fn(x478 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s477(x478)
      }
    })(((x480 : @kernel.Thm) => @equal.ap_term(t479, x480))(x481))
  })
  let t472 = @term_syntax.parse_term("Re")
  let t475 = @tactics.first_assum(fn(x474 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x469 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s470 = @tactics.mp_tac(x469)
      fn(x471 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s470(x471)
      }
    })(((x473 : @kernel.Thm) => @equal.ap_term(t472, x473))(x474))
  })
  let t468 = @simp.asm_rewrite_tac(@list.List([complex_ring(@term_syntax.parse_term("(-(z : Cart[Real, 2]) == z) == (z == Cx(real_of_num(0)))"))]))
  let t467 = @simp.simp_tac(@list.List([complex_ring(@term_syntax.parse_term("(complex_pow((a : Cart[Real, 2]), 2) == complex_pow((b : Cart[Real, 2]), 2)) == (a == b || a == -b)"))]))
  let t466 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("complex_pow((s : Cart[Real, 2]), 2)"), thm_store.get("CSQRT")))
  let t465 = @tactics.first_x_assum(fn(x464 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x461 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s462 = @tactics.subst_all_tac(x461)
      fn(x463 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s462(x463)
      }
    })(@equal.sym(x464))
  })
  let t460 = @tactics.disch_then(@tactics.conjuncts_then(fn(x457 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s458 = @tactics.assume_tac(x457)
    fn(x459 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s458(x459)
    }
  }))
  let t489 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t460), t465), t466), t467), @tactics.strip_tac), t468), t475), t482), t483), t484), t488), @calc_rat.real_arith_tac)
  thm_store.set("CSQRT_UNIQUE", @tactics.prove(@term_syntax.parse_term("∀ s : Cart[Real, 2], ∀ z : Cart[Real, 2], complex_pow(s, 2) == z && (real_of_num(0) < Re(s) || Re(s) == real_of_num(0) && real_of_num(0) <= Im(s)) → csqrt(z) == s"), t489))
}

///|
/// POW_2_CSQRT
fn step_234() -> Unit raise {
  let t490 = @meson.meson_tac(@list.List([thm_store.get("CSQRT_UNIQUE")]))
  thm_store.set("POW_2_CSQRT", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], real_of_num(0) < Re(z) || Re(z) == real_of_num(0) && real_of_num(0) <= Im(z) → csqrt(complex_pow(z, 2)) == z"), t490))
}

///|
/// CSQRT_EQ_0
fn step_235() -> Unit raise {
  let t491 = @tactics.conv_tac(complex_ring)
  let t492 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(z : Cart[Real, 2])"), thm_store.get("CSQRT")))), t491)
  thm_store.set("CSQRT_EQ_0", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], (csqrt(z) == Cx(real_of_num(0))) == (z == Cx(real_of_num(0)))"), t492))
}

///|
/// DOT_COMPLEX_MUL_CNJ
fn step_236() -> Unit raise {
  let t493 = @simp.rewrite_tac(@list.List([@vectors.thm("DOT_2"), thm_store.get("RE_DEF"), thm_store.get("IM_DEF")]))
  let t494 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("cnj"), thm_store.get("complex_mul"), thm_store.get("RE"), thm_store.get("IM")])), t493), @calc_rat.real_arith_tac)
  thm_store.set("DOT_COMPLEX_MUL_CNJ", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], dot(w, z) == Re(complex_mul(w, cnj(z)))"), t494))
}

///|
/// DOT_CNJ
fn step_237() -> Unit raise {
  let t496 = @simp.rewrite_tac(@list.List([thm_store.get("cnj"), thm_store.get("RE"), thm_store.get("IM")]))
  let t495 = @equal.gsym(thm_store.get("IM_DEF"))
  let t497 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.thm("DOT_2"), @equal.gsym(thm_store.get("RE_DEF")), t495])), t496), @calc_rat.real_arith_tac)
  thm_store.set("DOT_CNJ", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], dot(cnj(w), cnj(z)) == dot(w, z)"), t497))
}

///|
/// LINEAR_COMPLEX_MUL
fn step_238() -> Unit raise {
  let t498 = @tactics.conv_tac(complex_ring)
  let t499 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.thm("linear"), thm_store.get("COMPLEX_CMUL")])), t498)
  thm_store.set("LINEAR_COMPLEX_MUL", @tactics.prove(@term_syntax.parse_term("∀ c : Cart[Real, 2], linear((x : Cart[Real, 2]) => complex_mul(c, x))"), t499))
}

///|
/// BILINEAR_COMPLEX_MUL
fn step_239() -> Unit raise {
  let t500 = @tactics.conv_tac(complex_ring)
  let t501 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.thm("bilinear"), @vectors.thm("linear"), thm_store.get("COMPLEX_CMUL")])), t500)
  thm_store.set("BILINEAR_COMPLEX_MUL", @tactics.prove(@term_syntax.parse_term("bilinear(complex_mul)"), t501))
}

///|
/// LINEAR_CNJ
fn step_240() -> Unit raise {
  let t502 = @simp.rewrite_tac(@list.List([@vectors.thm("linear"), thm_store.get("COMPLEX_CMUL"), thm_store.get("CNJ_ADD"), thm_store.get("CNJ_MUL"), thm_store.get("CNJ_CX")]))
  thm_store.set("LINEAR_CNJ", @tactics.prove(@term_syntax.parse_term("linear(cnj)"), t502))
}

///|
/// ORTHOGONAL_TRANSFORMATION_CNJ
fn step_241() -> Unit raise {
  let t503 = @simp.rewrite_tac(@list.List([@determinants.thm("orthogonal_transformation"), thm_store.get("LINEAR_CNJ"), thm_store.get("DOT_CNJ")]))
  thm_store.set("ORTHOGONAL_TRANSFORMATION_CNJ", @tactics.prove(@term_syntax.parse_term("orthogonal_transformation(cnj)"), t503))
}

///|
/// LINEAR_COMPLEX_LMUL
fn step_242() -> Unit raise {
  let t505 = @tactics.conv_tac(complex_ring)
  let t504 = @tactics.repeat_tac(@tactics.strip_tac)
  let t506 = @tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@vectors.thm("linear"), thm_store.get("COMPLEX_CMUL")])), t504), t505)
  thm_store.set("LINEAR_COMPLEX_LMUL", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, 2], ∀ c : Cart[Real, 2], linear(f) → linear((x : Cart[Real, N]) => complex_mul(c, f(x)))"), t506))
}

///|
/// LINEAR_COMPLEX_RMUL
fn step_243() -> Unit raise {
  let t507 = @simp.rewrite_tac(@list.List([thm_store.get("LINEAR_COMPLEX_LMUL")]))
  let t508 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([thm_store.get("COMPLEX_MUL_SYM")])), t507)
  thm_store.set("LINEAR_COMPLEX_RMUL", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, 2], ∀ c : Cart[Real, 2], linear(f) → linear((x : Cart[Real, N]) => complex_mul(f(x), c))"), t508))
}

///|
/// COMPLEX_CAUCHY_SCHWARZ_EQ
fn step_244() -> Unit raise {
  let t510 = @simp.rewrite_tac(@list.List([thm_store.get("ii"), thm_store.get("complex_mul"), thm_store.get("RE"), thm_store.get("IM")]))
  let t509 = @equal.gsym(thm_store.get("IM_DEF"))
  let t511 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.thm("NORM_POW_2"), @vectors.thm("DOT_2"), @equal.gsym(thm_store.get("RE_DEF")), t509])), t510), @calc_rat.real_arith_tac)
  thm_store.set("COMPLEX_CAUCHY_SCHWARZ_EQ", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], pow(dot(w, z), 2) + pow(dot(complex_mul(ii, w), z), 2) == pow(norm(w), 2) * pow(norm(z), 2)"), t511))
}

///|
/// COMPLEX_BASIS
fn step_245() -> Unit raise {
  let t514 = @simp.rewrite_tac(@list.List([thm_store.get("ii")]))
  let t512 = @equal.gsym(thm_store.get("IM_DEF"))
  let t513 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("RE_DEF")), t512, thm_store.get("RE_CX"), thm_store.get("IM_CX")]))
  let t515 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @vectors.thm("FORALL_2"), @vectors.thm("BASIS_COMPONENT"), @cart.thm("DIMINDEX_2"), @calc_num.thm("ARITH")])), t513), t514), simple_complex_arith_tac)
  thm_store.set("COMPLEX_BASIS", @tactics.prove(@term_syntax.parse_term("basis(1) == Cx(real_of_num(1)) && basis(2) == ii"), t515))
}

///|
/// COMPLEX_LINEAR
fn step_246() -> Unit raise {
  let t526 = @equal.gsym(thm_store.get("IM_DEF"))
  let t527 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("RE_DEF")), t526, thm_store.get("IM"), thm_store.get("RE"), thm_store.get("complex_mul")]))
  let t525 = @simp.asm_simp_tac(@list.List([@cart.thm("CART_EQ"), @vectors.thm("matrix_vector_mul"), @cart.thm("DIMINDEX_2"), @vectors.thm("SUM_2"), @calc_num.thm("ARITH"), @vectors.thm("FORALL_2"), @class.thm("FUN_EQ_THM"), @cart.thm("LAMBDA_BETA")]))
  let t524 = @tactics.first_assum(fn(x519 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x519
    @simp.gen_rewrite_tac(fn(x521 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s522 = @equal.land_conv(x521)
      fn(x523 : @kernel.Term) -> @kernel.Thm raise {
        s522(x523)
      }
    }, @list.List([@drule.match_mp(@vectors.thm("MATRIX_VECTOR_MUL"))(th)]))
  })
  let t528 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @tactics.exists_tac(@term_syntax.parse_term("complex((op_dollar(op_dollar(matrix((f : (Cart[Real, 2]) -> Cart[Real, 2])), 1), 1), op_dollar(op_dollar(matrix(f), 2), 1)))"))), t524), t525), t527), @calc_rat.real_arith_tac)
  let t517 = @equal.gsym(thm_store.get("IM_DEF"))
  let t518 = @simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_BASIS"), @equal.gsym(thm_store.get("RE_DEF")), t517, thm_store.get("ii")]))
  let t516 = @simp.simp_tac(@list.List([@vectors.thm("matrix"), @cart.thm("LAMBDA_BETA"), @cart.thm("DIMINDEX_2"), @calc_num.thm("ARITH")]))
  let t529 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @simp.asm_rewrite_tac(@list.List([thm_store.get("LINEAR_COMPLEX_MUL")]))), t516), t518), simple_complex_arith_tac), t528])
  let t530 = @tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @tactics.eq_tac), t529)
  thm_store.set("COMPLEX_LINEAR", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, 2]) -> Cart[Real, 2], (∃ c : Cart[Real, 2], f == ((z : Cart[Real, 2]) => complex_mul(c, z))) == (linear(f) && op_dollar(op_dollar(matrix(f), 1), 1) == op_dollar(op_dollar(matrix(f), 2), 2) && op_dollar(op_dollar(matrix(f), 1), 2) == -op_dollar(op_dollar(matrix(f), 2), 1))"), t530))
}

///|
/// COMPLEX_LINEAR_ALT
fn step_247() -> Unit raise {
  let t553 = @equal.gsym(thm_store.get("IM_DEF"))
  let t554 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("RE_DEF")), t553, thm_store.get("CX_DEF"), thm_store.get("RE"), thm_store.get("IM"), thm_store.get("RE_II"), thm_store.get("IM_II")]))
  let t552 = @simp.simp_tac(@list.List([@vectors.thm("MATRIX_VECTOR_MUL_COMPONENT"), @cart.thm("DIMINDEX_2"), @calc_num.thm("ARITH"), @vectors.thm("DOT_2")]))
  let t551 = @simp.rewrite_tac(@list.List([@vectors.thm("MATRIX_VECTOR_MUL_COMPONENT"), thm_store.get("IM_DEF"), thm_store.get("RE_DEF")]))
  let t549 = @equal.gsym(thm_store.get("IM_DEF"))
  let t550 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("RE_DEF")), t549, thm_store.get("RE_MUL_II"), thm_store.get("IM_MUL_II")]))
  let t548 = @simp.rewrite_tac(@list.List([@cart.thm("CART_EQ"), @vectors.thm("FORALL_2"), @cart.thm("DIMINDEX_2")]))
  let t547 = @tactics.first_assum(fn(x538 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x538
    @simp.gen_rewrite_tac(fn(x546 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x540 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s541 = @equal.land_conv(x540)
        fn(x542 : @kernel.Term) -> @kernel.Thm raise {
          s541(x542)
        }
      })((fn(x543 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s544 = @equal.once_depth_conv(x543)
        fn(x545 : @kernel.Term) -> @kernel.Thm raise {
          s544(x545)
        }
      })(x546))
    }, @list.List([@drule.match_mp(@vectors.thm("MATRIX_VECTOR_MUL"))(th)]))
  })
  let t537 = @tactics.first_assum(fn(x536 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x533 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s534 = @tactics.mp_tac(x533)
      fn(x535 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s534(x535)
      }
    })(@equal.sym(x536))
  })
  let t532 = @list.List([simple_complex_arith_tac, @simp.asm_rewrite_tac(@list.List([thm_store.get("COMPLEX_LINEAR")]))])
  let t531 = @simp.asm_rewrite_tac(@list.List([thm_store.get("LINEAR_COMPLEX_MUL")]))
  let t555 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.eq_tac), @tactics.strip_tac), t531), t532), t537), t547), t548), t550), t551), t552), t554), @calc_rat.real_arith_tac)
  thm_store.set("COMPLEX_LINEAR_ALT", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, 2]) -> Cart[Real, 2], (∃ c : Cart[Real, 2], f == ((z : Cart[Real, 2]) => complex_mul(c, z))) == (linear(f) && f(ii) == complex_mul(ii, f(Cx(real_of_num(1)))))"), t555))
}

///|
/// ORTHOGONAL_TRANSFORMATION_COMPLEX_MUL
fn step_248() -> Unit raise {
  let t567 = @simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_NORM_CX")]))
  let t563 = @term_syntax.parse_term("Cx(real_of_num(1))")
  let t566 = @tactics.disch_then(fn(x565 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x560 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s561 = @tactics.mp_tac(x560)
      fn(x562 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s561(x562)
      }
    })(((x564 : @kernel.Thm) => @bool.spec(t563, x564))(x565))
  })
  let t559 = @simp.asm_rewrite_tac(@list.List([]))
  let t558 = @class.asm_cases_tac(@term_syntax.parse_term("norm((c : Cart[Real, 2])) == real_of_num(1)"))
  let t557 = @simp.rewrite_tac(@list.List([@calc_rat.real_ring(@term_syntax.parse_term("((c : Real) * (v : Real) == v) == (c == real_of_num(1) || v == real_of_num(0))"))]))
  let t556 = @simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_NORM_MUL")]))
  let t568 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@determinants.thm("ORTHOGONAL_TRANSFORMATION"), thm_store.get("LINEAR_COMPLEX_MUL")])), @tactics.gen_tac), t556), t557), t558), t559), t566), t567), @calc_rat.real_arith_tac)
  thm_store.set("ORTHOGONAL_TRANSFORMATION_COMPLEX_MUL", @tactics.prove(@term_syntax.parse_term("∀ c : Cart[Real, 2], orthogonal_transformation((z : Cart[Real, 2]) => complex_mul(c, z)) == (norm(c) == real_of_num(1))"), t568))
}

///|
/// COMPLEX_ORTHOGONAL_ROTATION
fn step_249() -> Unit raise {
  let t592 = @simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_NORM_CX")]))
  let t588 = @term_syntax.parse_term("Cx(real_of_num(1))")
  let t591 = @tactics.disch_then(fn(x590 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x585 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s586 = @tactics.mp_tac(x585)
      fn(x587 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s586(x587)
      }
    })(((x589 : @kernel.Thm) => @bool.spec(t588, x589))(x590))
  })
  let t584 = @simp.asm_rewrite_tac(@list.List([]))
  let t583 = @class.asm_cases_tac(@term_syntax.parse_term("norm((c : Cart[Real, 2])) == real_of_num(1)"))
  let t582 = @simp.rewrite_tac(@list.List([@calc_rat.real_ring(@term_syntax.parse_term("((c : Real) * (v : Real) == v) == (c == real_of_num(1) || v == real_of_num(0))"))]))
  let t581 = @simp.asm_rewrite_tac(@list.List([thm_store.get("COMPLEX_NORM_MUL")]))
  let t580 = @class.asm_cases_tac(@term_syntax.parse_term("(f : (Cart[Real, 2]) -> Cart[Real, 2]) == ((z : Cart[Real, 2]) => complex_mul((c : Cart[Real, 2]), z))"))
  let t579 = @simp.rewrite_tac(@list.List([]))
  let t578 = @tactics.x_gen_tac(@term_syntax.parse_term("(c : Cart[Real, 2])"))
  let t577 = @simp.gen_rewrite_tac(fn(x576 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x576
  }, @list.List([@class.thm("FUN_EQ_THM")]))
  let t593 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_AND_EXISTS_THM")])), @tactics.ap_term_tac), t577), t578), t579), t580), t581), t582), t583), t584), t591), t592), @calc_rat.real_arith_tac)
  let t575 = @tactics.conv_tac(@calc_rat.real_ring)
  let t574 = @simp.rewrite_tac(@list.List([@determinants.thm("ORTHOGONAL_MATRIX_2"), @determinants.thm("DET_2")]))
  let t573 = @simp.rewrite_tac(@list.List([@equal.gsym(@theorems.thm("CONJ_ASSOC"))]))
  let t572 = @simp.rewrite_tac(@list.List([@determinants.thm("ORTHOGONAL_TRANSFORMATION_MATRIX")]))
  let t571 = @simp.rewrite_tac(@list.List([@equal.gsym(@determinants.thm("ORTHOGONAL_TRANSFORMATION"))]))
  let t570 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((p : Bool) && (q : Bool) && (r : Bool)) == ((q && p) && r)"))]))
  let t594 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_LINEAR")])), t570), t571), t572), t573), @tactics.ap_term_tac), t574), t575), t593])
  let t569 = @term_syntax.parse_term("(∀ z : Cart[Real, 2], norm((f : (Cart[Real, 2]) -> Cart[Real, 2])(z)) == norm(z)) && (∃ c : Cart[Real, 2], f == ((z : Cart[Real, 2]) => complex_mul(c, z)))")
  let t595 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.trans_tac(@theorems.thm("EQ_TRANS"))(t569)), @tactics.conj_tac), t594)
  thm_store.set("COMPLEX_ORTHOGONAL_ROTATION", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, 2]) -> Cart[Real, 2], (orthogonal_transformation(f) && det(matrix(f)) == real_of_num(1)) == (∃ c : Cart[Real, 2], norm(c) == real_of_num(1) && f == ((z : Cart[Real, 2]) => complex_mul(c, z)))"), t595))
}

///|
/// COMPLEX_ORTHOGONAL_ROTOINVERSION
fn step_250() -> Unit raise {
  let t618 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t616 = @equal.gsym(thm_store.get("RE_DEF"))
  let t617 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("IM_DEF")), t616, thm_store.get("IM"), thm_store.get("RE"), thm_store.get("CX_DEF"), thm_store.get("ii"), thm_store.get("complex_neg")]))
  let t615 = @simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_BASIS"), thm_store.get("CNJ_II"), thm_store.get("CNJ_CX")]))
  let t614 = @simp.simp_tac(@list.List([@determinants.thm("DET_2"), @vectors.thm("MATRIX_COMPONENT"), @cart.thm("DIMINDEX_2"), @calc_num.thm("ARITH")]))
  let t613 = @simp.asm_simp_tac(@list.List([@determinants.thm("ORTHOGONAL_TRANSFORMATION_COMPOSE"), @vectors.thm("MATRIX_COMPOSE"), @determinants.thm("DET_MUL"), thm_store.get("ORTHOGONAL_TRANSFORMATION_CNJ"), @determinants.thm("ORTHOGONAL_TRANSFORMATION_LINEAR")]))
  let t609 = @tactics.repeat_tac(@tactics.strip_tac)
  let t607 = @term_syntax.parse_term("(f : (Cart[Real, 2]) -> Cart[Real, 2])")
  let t608 = @tactics.spec_tac(@term_syntax.parse_term("o((f : (Cart[Real, 2]) -> Cart[Real, 2]), cnj)"), t607)
  let t610 = @tactics.then_tac(@tactics.then_tac(@tactics.pop_assum(fn(x604 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s605 = @tactics.mp_tac(x604)
    fn(x606 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s605(x606)
    }
  }), t608), t609)
  let t611 = @list.List([@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @trivia.thm("o_THM"), thm_store.get("CNJ_CNJ")])), t610])
  let t612 = @list.List([@tactics.all_tac, @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(f : (Cart[Real, 2]) -> Cart[Real, 2]) == o(o(f, cnj), cnj)"), fn(x601 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s602 = @tactics.subst1_tac(x601)
    fn(x603 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s602(x603)
    }
  }), t611)])
  let t599 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("COMPLEX_ORTHOGONAL_ROTATION"))]))
  let t598 = @meson.meson_tac(@list.List([thm_store.get("CNJ_CNJ"), thm_store.get("CNJ_MUL")]))
  let t600 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @trivia.thm("o_THM")])), t598), t599])
  let t619 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @tactics.subgoal_then(@term_syntax.parse_term("∀ c : Cart[Real, 2], ((f : (Cart[Real, 2]) -> Cart[Real, 2]) == ((z : Cart[Real, 2]) => complex_mul(c, cnj(z)))) == (o(f, cnj) == ((z : Cart[Real, 2]) => complex_mul(c, z)))"), fn(x596 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x596
    @simp.rewrite_tac(@list.List([th]))
  })), t600), @tactics.eq_tac), @tactics.disch_tac), t612), t613), t614), t615), t617), t618)
  thm_store.set("COMPLEX_ORTHOGONAL_ROTOINVERSION", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, 2]) -> Cart[Real, 2], (orthogonal_transformation(f) && det(matrix(f)) == -real_of_num(1)) == (∃ c : Cart[Real, 2], norm(c) == real_of_num(1) && f == ((z : Cart[Real, 2]) => complex_mul(c, cnj(z))))"), t619))
}

///|
/// COMPLEX_ORTHOGONAL_TRANSFORMATION
fn step_251() -> Unit raise {
  let t622 = @meson.meson_tac(@list.List([@determinants.thm("DET_ORTHOGONAL_MATRIX"), @determinants.thm("ORTHOGONAL_TRANSFORMATION_MATRIX")]))
  let t620 = @equal.gsym(thm_store.get("COMPLEX_ORTHOGONAL_ROTOINVERSION"))
  let t621 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("COMPLEX_ORTHOGONAL_ROTATION")), t620]))
  let t623 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_OR_DISTRIB"), @theorems.thm("EXISTS_OR_THM")]))), t621), t622)
  thm_store.set("COMPLEX_ORTHOGONAL_TRANSFORMATION", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, 2]) -> Cart[Real, 2], orthogonal_transformation(f) == (∃ c : Cart[Real, 2], norm(c) == real_of_num(1) && (f == ((z : Cart[Real, 2]) => complex_mul(c, z)) || f == ((z : Cart[Real, 2]) => complex_mul(c, cnj(z)))))"), t623))
}

///|
/// RE_VSUM
fn step_252() -> Unit raise {
  let t624 = @simp.simp_tac(@list.List([thm_store.get("RE_DEF"), @vectors.thm("VSUM_COMPONENT"), @cart.thm("DIMINDEX_2"), @calc_num.thm("ARITH")]))
  thm_store.set("RE_VSUM", @tactics.prove(@term_syntax.parse_term("∀ f : (_) -> Cart[Real, 2], ∀ s : (_) -> Bool, FINITE(s) → Re(vsum(s, f)) == sum(s, (x : _) => Re(f(x)))"), t624))
}

///|
/// IM_VSUM
fn step_253() -> Unit raise {
  let t625 = @simp.simp_tac(@list.List([thm_store.get("IM_DEF"), @vectors.thm("VSUM_COMPONENT"), @cart.thm("DIMINDEX_2"), @calc_num.thm("ARITH")]))
  thm_store.set("IM_VSUM", @tactics.prove(@term_syntax.parse_term("∀ f : (_) -> Cart[Real, 2], ∀ s : (_) -> Bool, FINITE(s) → Im(vsum(s, f)) == sum(s, (x : _) => Im(f(x)))"), t625))
}

///|
/// VSUM_COMPLEX_LMUL
fn step_254() -> Unit raise {
  let t627 = @simp.simp_tac(@list.List([@vectors.thm("VSUM_CLAUSES"), thm_store.get("COMPLEX_VEC_0"), thm_store.get("COMPLEX_MUL_RZERO")]))
  let t626 = @tactics.match_mp_tac(@sets.thm("FINITE_INDUCT_STRONG"))
  let t628 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), t626), t627), simple_complex_arith_tac)
  thm_store.set("VSUM_COMPLEX_LMUL", @tactics.prove(@term_syntax.parse_term("∀ c : Cart[Real, 2], ∀ f : (_) -> Cart[Real, 2], ∀ s : (_) -> Bool, FINITE(s) → vsum(s, (x : _) => complex_mul(c, f(x))) == complex_mul(c, vsum(s, f))"), t628))
}

///|
/// VSUM_COMPLEX_RMUL
fn step_255() -> Unit raise {
  let t629 = @simp.rewrite_tac(@list.List([thm_store.get("VSUM_COMPLEX_LMUL")]))
  let t630 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([thm_store.get("COMPLEX_MUL_SYM")])), t629)
  thm_store.set("VSUM_COMPLEX_RMUL", @tactics.prove(@term_syntax.parse_term("∀ c : Cart[Real, 2], ∀ f : (_) -> Cart[Real, 2], ∀ s : (_) -> Bool, FINITE(s) → vsum(s, (x : _) => complex_mul(f(x), c)) == complex_mul(vsum(s, f), c)"), t630))
}

///|
/// VSUM_CX
fn step_256() -> Unit raise {
  let t633 = @simp.rewrite_tac(@list.List([thm_store.get("IM_CX"), @iterate.thm("SUM_0"), thm_store.get("RE_CX"), @class.thm("ETA_AX")]))
  let t631 = @equal.gsym(thm_store.get("IM_DEF"))
  let t632 = @simp.rewrite_tac(@list.List([@cart.thm("DIMINDEX_2"), @vectors.thm("FORALL_2"), @equal.gsym(thm_store.get("RE_DEF")), t631]))
  let t634 = @tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @vectors.thm("VSUM_COMPONENT")])), t632), t633)
  thm_store.set("VSUM_CX", @tactics.prove(@term_syntax.parse_term("∀ f : (A) -> Real, ∀ s : (A) -> Bool, vsum(s, (a : A) => Cx(f(a))) == Cx(sum(s, f))"), t634))
}

///|
/// CNJ_VSUM
fn step_257() -> Unit raise {
  let t635 = @simp.simp_tac(@list.List([@vectors.thm("VSUM_CLAUSES"), thm_store.get("CNJ_ADD"), thm_store.get("CNJ_CX"), thm_store.get("COMPLEX_VEC_0")]))
  let t636 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@sets.thm("FINITE_INDUCT_STRONG"))), t635)
  thm_store.set("CNJ_VSUM", @tactics.prove(@term_syntax.parse_term("∀ f : (_) -> Cart[Real, 2], ∀ s : (_) -> Bool, FINITE(s) → cnj(vsum(s, f)) == vsum(s, (x : _) => cnj(f(x)))"), t636))
}

///|
/// VSUM_CX_NUMSEG
fn step_258() -> Unit raise {
  let t637 = @simp.simp_tac(@list.List([thm_store.get("VSUM_CX"), @iterate.thm("FINITE_NUMSEG")]))
  thm_store.set("VSUM_CX_NUMSEG", @tactics.prove(@term_syntax.parse_term("∀ f : (Num) -> Real, ∀ m : Num, ∀ n : Num, vsum(op_dot_dot(m, n), (a : Num) => Cx(f(a))) == Cx(sum(op_dot_dot(m, n), f))"), t637))
}

///|
/// COMPLEX_SUB_POW
fn step_259() -> Unit raise {
  let t642 = @simp.simp_tac(@list.List([@arith.thm("SUB_0"), @arith.thm("SUB_ADD"), @arith.thm("SUB_REFL"), thm_store.get("complex_pow"), thm_store.get("COMPLEX_MUL_LID"), thm_store.get("COMPLEX_MUL_RID")]))
  let t641 = @simp.rewrite_tac(@list.List([@vectors.thm("VSUM_DIFFS_ALT"), @arith.thm("LE_0")]))
  let t639 = @int.arith_rule(@term_syntax.parse_term("1 <= (n : Num) && (x : Num) <= n - 1 → n - 1 - x == n - (x + 1) && SUC(n - 1 - x) == n - x"))
  let t640 = @simp.simp_tac(@list.List([@equal.gsym(thm_store.get("complex_pow")), @arith.thm("ADD1"), t639]))
  let t638 = @simp.rewrite_tac(@list.List([complex_ring(@term_syntax.parse_term("complex_mul((x : Cart[Real, 2]) - (y : Cart[Real, 2]), complex_mul((a : Cart[Real, 2]), (b : Cart[Real, 2]))) == complex_mul(complex_mul(x, a), b) - complex_mul(a, complex_mul(y, b))"))]))
  let t643 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@equal.gsym(thm_store.get("VSUM_COMPLEX_LMUL")), @iterate.thm("FINITE_NUMSEG")])), t638), t640), t641), t642)
  thm_store.set("COMPLEX_SUB_POW", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], ∀ n : Num, 1 <= n → complex_pow(x, n) - complex_pow(y, n) == complex_mul(x - y, vsum(op_dot_dot(0, n - 1), (i : Num) => complex_mul(complex_pow(x, i), complex_pow(y, n - 1 - i))))"), t643))
}

///|
/// COMPLEX_SUB_POW_R1
fn step_260() -> Unit raise {
  let t654 = @simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_POW_ONE"), thm_store.get("COMPLEX_MUL_RID")]))
  let t651 = @drule.match_mp(thm_store.get("COMPLEX_SUB_POW"))
  let t647 = @term_syntax.parse_term("Cx(real_of_num(1))")
  let t648 = @list.List([@term_syntax.parse_term("(x : Cart[Real, 2])"), t647])
  let t653 = @tactics.disch_then(fn(x652 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x650 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x644 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s645 = @tactics.mp_tac(x644)
        fn(x646 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s645(x646)
        }
      })(((x649 : @kernel.Thm) => @bool.specl(t648, x649))(x650))
    })(t651(x652))
  })
  let t655 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t653), t654)
  thm_store.set("COMPLEX_SUB_POW_R1", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ n : Num, 1 <= n → complex_pow(x, n) - Cx(real_of_num(1)) == complex_mul(x - Cx(real_of_num(1)), vsum(op_dot_dot(0, n - 1), (i : Num) => complex_pow(x, i)))"), t655))
}

///|
/// COMPLEX_SUB_POW_L1
fn step_261() -> Unit raise {
  let t657 = @simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_MUL_LNEG")]))
  let t656 = @simp.simp_tac(@list.List([thm_store.get("COMPLEX_SUB_POW_R1")]))
  let t658 = @tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(thm_store.get("COMPLEX_NEG_SUB"))])), t656), t657)
  thm_store.set("COMPLEX_SUB_POW_L1", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ n : Num, 1 <= n → Cx(real_of_num(1)) - complex_pow(x, n) == complex_mul(Cx(real_of_num(1)) - x, vsum(op_dot_dot(0, n - 1), (i : Num) => complex_pow(x, i)))"), t658))
}

///|
/// real
fn step_262() -> Unit raise {
  thm_store.set("real", @pair.new_definition(@term_syntax.parse_term("(real : (Cart[Real, 2]) -> Bool)((z : Cart[Real, 2])) == (Im(z) == real_of_num(0))")))
}

///|
/// REAL
fn step_263() -> Unit raise {
  let t659 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_EQ"), thm_store.get("real"), thm_store.get("CX_DEF"), thm_store.get("RE"), thm_store.get("IM")])), @calc_rat.real_arith_tac)
  thm_store.set("REAL", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], real(z) == (Cx(Re(z)) == z)"), t659))
}

///|
/// REAL_CNJ
fn step_264() -> Unit raise {
  let t660 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("real"), thm_store.get("cnj"), thm_store.get("COMPLEX_EQ"), thm_store.get("RE"), thm_store.get("IM")])), @calc_rat.real_arith_tac)
  thm_store.set("REAL_CNJ", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], real(z) == (cnj(z) == z)"), t660))
}

///|
/// REAL_IMP_CNJ
fn step_265() -> Unit raise {
  let t661 = @simp.rewrite_tac(@list.List([thm_store.get("REAL_CNJ")]))
  thm_store.set("REAL_IMP_CNJ", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], real(z) → cnj(z) == z"), t661))
}

///|
/// REAL_EXISTS
fn step_266() -> Unit raise {
  let t662 = @meson.meson_tac(@list.List([thm_store.get("REAL"), thm_store.get("real"), thm_store.get("IM_CX")]))
  thm_store.set("REAL_EXISTS", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], real(z) == (∃ x : Real, z == Cx(x))"), t662))
}

///|
/// FORALL_REAL
fn step_267() -> Unit raise {
  let t663 = @meson.meson_tac(@list.List([thm_store.get("REAL_EXISTS")]))
  thm_store.set("FORALL_REAL", @tactics.prove(@term_syntax.parse_term("(∀ z : Cart[Real, 2], real(z) → (P : (Cart[Real, 2]) -> Bool)(z)) == (∀ x : Real, P(Cx(x)))"), t663))
}

///|
/// EXISTS_REAL
fn step_268() -> Unit raise {
  let t664 = @meson.meson_tac(@list.List([thm_store.get("REAL_EXISTS")]))
  thm_store.set("EXISTS_REAL", @tactics.prove(@term_syntax.parse_term("(∃ z : Cart[Real, 2], real(z) && (P : (Cart[Real, 2]) -> Bool)(z)) == (∃ x : Real, P(Cx(x)))"), t664))
}

///|
/// REAL_CX
fn step_269() -> Unit raise {
  let t665 = @simp.rewrite_tac(@list.List([thm_store.get("REAL_CNJ"), thm_store.get("CNJ_CX")]))
  thm_store.set("REAL_CX", @tactics.prove(@term_syntax.parse_term("∀ x : Real, real(Cx(x))"), t665))
}

///|
/// REAL_MUL_CX
fn step_270() -> Unit raise {
  let t666 = @simp.rewrite_tac(@list.List([thm_store.get("real"), thm_store.get("IM_MUL_CX"), @realarith.thm("REAL_ENTIRE")]))
  thm_store.set("REAL_MUL_CX", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ z : Cart[Real, 2], real(complex_mul(Cx(x), z)) == (x == real_of_num(0) || real(z))"), t666))
}

///|
/// REAL_ADD
fn step_271() -> Unit raise {
  let t667 = @simp.simp_tac(@list.List([thm_store.get("REAL_CNJ"), thm_store.get("CNJ_ADD")]))
  thm_store.set("REAL_ADD", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], real(w) && real(z) → real(w + z)"), t667))
}

///|
/// REAL_NEG
fn step_272() -> Unit raise {
  let t668 = @simp.simp_tac(@list.List([thm_store.get("REAL_CNJ"), thm_store.get("CNJ_NEG")]))
  thm_store.set("REAL_NEG", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], real(z) → real(-z)"), t668))
}

///|
/// REAL_SUB
fn step_273() -> Unit raise {
  let t669 = @simp.simp_tac(@list.List([thm_store.get("REAL_CNJ"), thm_store.get("CNJ_SUB")]))
  thm_store.set("REAL_SUB", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], real(w) && real(z) → real(w - z)"), t669))
}

///|
/// REAL_MUL
fn step_274() -> Unit raise {
  let t670 = @simp.simp_tac(@list.List([thm_store.get("REAL_CNJ"), thm_store.get("CNJ_MUL")]))
  thm_store.set("REAL_MUL", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], real(w) && real(z) → real(complex_mul(w, z))"), t670))
}

///|
/// REAL_POW
fn step_275() -> Unit raise {
  let t671 = @simp.simp_tac(@list.List([thm_store.get("REAL_CNJ"), thm_store.get("CNJ_POW")]))
  thm_store.set("REAL_POW", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], ∀ n : Num, real(z) → real(complex_pow(z, n))"), t671))
}

///|
/// REAL_INV
fn step_276() -> Unit raise {
  let t672 = @simp.simp_tac(@list.List([thm_store.get("REAL_CNJ"), thm_store.get("CNJ_INV")]))
  thm_store.set("REAL_INV", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], real(z) → real(complex_inv(z))"), t672))
}

///|
/// REAL_INV_EQ
fn step_277() -> Unit raise {
  let t673 = @meson.meson_tac(@list.List([thm_store.get("REAL_INV"), thm_store.get("COMPLEX_INV_INV")]))
  thm_store.set("REAL_INV_EQ", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], real(complex_inv(z)) == real(z)"), t673))
}

///|
/// REAL_DIV
fn step_278() -> Unit raise {
  let t674 = @simp.simp_tac(@list.List([thm_store.get("REAL_CNJ"), thm_store.get("CNJ_DIV")]))
  thm_store.set("REAL_DIV", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], real(w) && real(z) → real(complex_div(w, z))"), t674))
}

///|
/// REAL_VSUM
fn step_279() -> Unit raise {
  let t675 = @simp.simp_tac(@list.List([thm_store.get("CNJ_VSUM"), thm_store.get("REAL_CNJ")]))
  thm_store.set("REAL_VSUM", @tactics.prove(@term_syntax.parse_term("∀ f : (_) -> Cart[Real, 2], ∀ s : (_) -> Bool, FINITE(s) && (∀ a : _, IN(a, s) → real(f(a))) → real(vsum(s, f))"), t675))
}

///|
/// REAL_MUL_CNJ
fn step_280() -> Unit raise {
  let t676 = @simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_MUL_CNJ"), @equal.gsym(thm_store.get("CX_POW")), thm_store.get("REAL_CX")]))
  thm_store.set("REAL_MUL_CNJ", @tactics.prove(@term_syntax.parse_term("(∀ z : Cart[Real, 2], real(complex_mul(z, cnj(z)))) && (∀ z : Cart[Real, 2], real(complex_mul(cnj(z), z)))"), t676))
}

///|
/// REAL_SEGMENT
fn step_281() -> Unit raise {
  let t677 = @tactics.then_tac(@simp.simp_tac(@list.List([@topology.thm("segment"), @sets.thm("IN_ELIM_THM"), thm_store.get("real"), thm_store.get("COMPLEX_EQ"), @theorems.thm("LEFT_AND_EXISTS_THM"), @theorems.thm("LEFT_IMP_EXISTS_THM"), thm_store.get("IM_ADD"), thm_store.get("IM_CMUL")])), @calc_rat.real_arith_tac)
  thm_store.set("REAL_SEGMENT", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, 2], ∀ b : Cart[Real, 2], ∀ x : Cart[Real, 2], IN(x, segment([(a, b)])) && real(a) && real(b) → real(x)"), t677))
}

///|
/// IN_SEGMENT_CX
fn step_282() -> Unit raise {
  let t710 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_LDIV_EQ"), @real.thm("REAL_LE_RDIV_EQ")]))
  let t708 = @tactics.conv_tac(@calc_rat.real_field)
  let t709 = @tactics.thenl(@tactics.conj_tac, @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("!((a : Real) == (b : Real))")), t708)]))
  let t705 = @list.List([@calc_rat.asm_real_arith_tac, @tactics.exists_tac(@term_syntax.parse_term("((a : Real) - (x : Real)) / (a - (b : Real))"))])
  let t706 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (a : Real) - (b : Real)"), fn(x702 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s703 = @tactics.assume_tac(x702)
    fn(x704 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s703(x704)
    }
  }), t705)
  let t701 = @list.List([@calc_rat.asm_real_arith_tac, @tactics.exists_tac(@term_syntax.parse_term("((x : Real) - (a : Real)) / ((b : Real) - a)"))])
  let t707 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (b : Real) - (a : Real)"), fn(x698 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s699 = @tactics.assume_tac(x698)
    fn(x700 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s699(x700)
    }
  }), t701), t706])
  let t696 = @tactics.match_mp_tac(@realax.thm("REAL_LE_MUL"))
  let t695 = @tactics.disj_cases_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) <= (b : Real) || b <= a")))
  let t691 = @calc_rat.real_arith(@term_syntax.parse_term("((real_of_num(1) - (u : Real)) * (a : Real) + u * (b : Real) <= b) == (real_of_num(0) <= (real_of_num(1) - u) * (b - a))"))
  let t692 = @calc_rat.real_arith(@term_syntax.parse_term("((real_of_num(1) - (u : Real)) * (a : Real) + u * (b : Real) <= a) == (real_of_num(0) <= u * (a - b))"))
  let t693 = @calc_rat.real_arith(@term_syntax.parse_term("((b : Real) <= (real_of_num(1) - (u : Real)) * (a : Real) + u * b) == (real_of_num(0) <= (real_of_num(1) - u) * (a - b))"))
  let t694 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) <= (real_of_num(1) - (u : Real)) * a + u * (b : Real)) == (real_of_num(0) <= u * (b - a))")), t693, t692, t691]))
  let t690 = @tactics.conjuncts_then2(@tactics.strip_assume_tac, fn(x687 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s688 = @tactics.subst1_tac(x687)
    fn(x689 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s688(x689)
    }
  })
  let t697 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(u : Real)"))(t690)), t694), t695), @list.List([@tactics.disj1_tac, @tactics.disj2_tac])), @tactics.conj_tac), t696), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t685 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POS")]))
  let t684 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(0)"))
  let t683 = @simp.asm_rewrite_tac(@list.List([@realax.thm("REAL_LE_ANTISYM")]))
  let t682 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Real) == (b : Real)"))
  let t686 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(1) - (u : Real)) * (b : Real) + u * b == b"))])), t682), t683), t684), t685), @tactics.all_tac])
  let t681 = @class.asm_cases_tac(@term_syntax.parse_term("(a : Real) == (b : Real)"))
  let t679 = @equal.gsym(thm_store.get("CX_MUL"))
  let t680 = @simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_CMUL"), @equal.gsym(thm_store.get("CX_ADD")), thm_store.get("CX_INJ"), t679]))
  let t678 = @simp.rewrite_tac(@list.List([@topology.thm("segment"), @sets.thm("IN_ELIM_THM")]))
  let t711 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t678), t680), t681), t686), @tactics.eq_tac), t697), @tactics.strip_tac), t707), t709), t710), @calc_rat.asm_real_arith_tac)
  thm_store.set("IN_SEGMENT_CX", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, ∀ x : Real, IN(Cx(x), segment([(Cx(a), Cx(b))])) == (a <= x && x <= b || b <= x && x <= a)"), t711))
}

///|
/// IN_SEGMENT_CX_GEN
fn step_283() -> Unit raise {
  let t721 = @meson.asm_meson_tac(@list.List([thm_store.get("REAL_SEGMENT"), thm_store.get("REAL_CX")]))
  let t720 = @simp.rewrite_tac(@list.List([thm_store.get("IN_SEGMENT_CX"), thm_store.get("REAL_CX"), thm_store.get("RE_CX")]))
  let t718 = @simp.rewrite_rule(@list.List([thm_store.get("REAL")]))
  let t722 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x719 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x717 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x714 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s715 = @tactics.subst1_tac(x714)
        fn(x716 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s715(x716)
        }
      })(@equal.sym(x717))
    })(t718(x719))
  }), t720), @calc_rat.real_arith_tac), t721])
  let t713 = @class.asm_cases_tac(@term_syntax.parse_term("real((x : Cart[Real, 2]))"))
  let t712 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("real"))]))
  let t723 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t712), t713), t722)
  thm_store.set("IN_SEGMENT_CX_GEN", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, ∀ x : Cart[Real, 2], IN(x, segment([(Cx(a), Cx(b))])) == (Im(x) == real_of_num(0) && (a <= Re(x) && Re(x) <= b || b <= Re(x) && Re(x) <= a))"), t723))
}

///|
/// RE_POS_SEGMENT
fn step_284() -> Unit raise {
  let t726 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_LE_MUL"), @realarith.thm("REAL_SUB_LE"), @realarith.thm("REAL_LT_IMP_LE"), @realarith.thm("REAL_ENTIRE")]))
  let t725 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) && real_of_num(0) <= (y : Real) && !(x == real_of_num(0) && y == real_of_num(0)) → real_of_num(0) < x + y")))
  let t724 = @tactics.repeat_tac(@tactics.strip_tac)
  let t727 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@topology.thm("segment"), @sets.thm("IN_ELIM_THM"), thm_store.get("real"), thm_store.get("COMPLEX_EQ"), @theorems.thm("LEFT_AND_EXISTS_THM"), @theorems.thm("LEFT_IMP_EXISTS_THM"), thm_store.get("RE_ADD"), thm_store.get("RE_CMUL")])), t724), t725), t726), @calc_rat.asm_real_arith_tac)
  thm_store.set("RE_POS_SEGMENT", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, 2], ∀ b : Cart[Real, 2], ∀ x : Cart[Real, 2], IN(x, segment([(a, b)])) && real_of_num(0) < Re(a) && real_of_num(0) < Re(b) → real_of_num(0) < Re(x)"), t727))
}

///|
/// CONVEX_REAL
fn step_285() -> Unit raise {
  let t728 = @simp.simp_tac(@list.List([thm_store.get("REAL_ADD"), thm_store.get("REAL_MUL"), thm_store.get("REAL_CX")]))
  let t729 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@convex.thm("convex"), @sets.thm("IN"), thm_store.get("COMPLEX_CMUL")])), t728)
  thm_store.set("CONVEX_REAL", @tactics.prove(@term_syntax.parse_term("convex(real)"), t729))
}

///|
/// IMAGE_CX
fn step_286() -> Unit raise {
  let t730 = @meson.meson_tac(@list.List([thm_store.get("RE_CX"), thm_store.get("REAL")]))
  let t731 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM"), @sets.thm("IN_IMAGE")])), t730)
  thm_store.set("IMAGE_CX", @tactics.prove(@term_syntax.parse_term("∀ s : (Real) -> Bool, IMAGE(Cx, s) == {(z : Cart[Real, 2]) | real(z) && IN(Re(z), s)}"), t731))
}

///|
/// SUBSPACE_REAL
fn step_287() -> Unit raise {
  let t732 = @simp.simp_tac(@list.List([thm_store.get("COMPLEX_CMUL"), thm_store.get("COMPLEX_VEC_0"), @sets.thm("IN"), thm_store.get("REAL_CX"), thm_store.get("REAL_ADD"), thm_store.get("REAL_MUL")]))
  let t733 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.thm("subspace")])), t732)
  thm_store.set("SUBSPACE_REAL", @tactics.prove(@term_syntax.parse_term("subspace(real)"), t733))
}

///|
/// DIM_REAL
fn step_288() -> Unit raise {
  let t734 = @simp.simp_tac(@list.List([thm_store.get("real"), thm_store.get("IM_DEF"), @vectors.thm("DIM_SPECIAL_HYPERPLANE"), @cart.thm("DIMINDEX_2"), @calc_num.thm("ARITH")]))
  let t735 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("real == {(x : Cart[Real, 2]) | real(x)}"))])), t734)
  thm_store.set("DIM_REAL", @tactics.prove(@term_syntax.parse_term("dim(real) == 1"), t735))
}

///|
/// INTERIOR_REAL
fn step_289() -> Unit raise {
  let t736 = @simp.rewrite_tac(@list.List([thm_store.get("DIM_REAL"), @cart.thm("DIMINDEX_2"), @calc_num.thm("ARITH")]))
  let t737 = @tactics.then_tac(@tactics.match_mp_tac(@topology.thm("EMPTY_INTERIOR_LOWDIM")), t736)
  thm_store.set("INTERIOR_REAL", @tactics.prove(@term_syntax.parse_term("interior(real) == {}"), t737))
}

///|
/// REAL_NORM
fn step_290() -> Unit raise {
  let t739 = @simp.rewrite_tac(@list.List([@real.thm("POW_2_SQRT_ABS"), @calc_int.thm("REAL_ADD_RID")]))
  let t738 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t740 = @tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("real"), thm_store.get("complex_norm")])), t738), t739)
  thm_store.set("REAL_NORM", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], real(z) → norm(z) == abs(Re(z))"), t740))
}

///|
/// REAL_NORM_POS
fn step_291() -> Unit raise {
  let t741 = @tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("REAL_NORM")])), @calc_rat.real_arith_tac)
  thm_store.set("REAL_NORM_POS", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], real(z) && real_of_num(0) <= Re(z) → norm(z) == Re(z)"), t741))
}

///|
/// COMPLEX_NORM_VSUM_SUM_RE
fn step_292() -> Unit raise {
  let t744 = @simp.asm_simp_tac(@list.List([thm_store.get("REAL_VSUM"), thm_store.get("RE_VSUM"), @iterate.thm("SUM_POS_LE")]))
  let t743 = @tactics.match_mp_tac(thm_store.get("REAL_NORM_POS"))
  let t742 = @tactics.repeat_tac(@tactics.strip_tac)
  let t745 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@equal.gsym(thm_store.get("RE_VSUM"))])), t742), t743), t744)
  thm_store.set("COMPLEX_NORM_VSUM_SUM_RE", @tactics.prove(@term_syntax.parse_term("∀ f : (_) -> Cart[Real, 2], ∀ s : (_) -> Bool, FINITE(s) && (∀ x : _, IN(x, s) → real(f(x)) && real_of_num(0) <= Re(f(x))) → norm(vsum(s, f)) == sum(s, (x : _) => Re(f(x)))"), t745))
}

///|
/// COMPLEX_NORM_VSUM_BOUND
fn step_293() -> Unit raise {
  let t754 = @meson.asm_meson_tac(@list.List([@realax.thm("REAL_LE_TRANS"), @vectors.thm("NORM_POS_LE")]))
  let t753 = @tactics.match_mp_tac(thm_store.get("COMPLEX_NORM_VSUM_SUM_RE"))
  let t752 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) == (y : Real) → y <= x")))
  let t751 = @simp.asm_simp_tac(@list.List([@iterate.thm("SUM_LE")]))
  let t750 = @tactics.exists_tac(@term_syntax.parse_term("sum((s : (A) -> Bool), (x : A) => Re((g : (A) -> Cart[Real, 2])(x)))"))
  let t749 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t748 = @simp.asm_simp_tac(@list.List([@vectors.thm("VSUM_NORM")]))
  let t747 = @tactics.exists_tac(@term_syntax.parse_term("sum((s : (A) -> Bool), (x : A) => norm((f : (A) -> Cart[Real, 2])(x)))"))
  let t746 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t755 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t746), t747), t748), t749), t750), t751), t752), t753), t754)
  thm_store.set("COMPLEX_NORM_VSUM_BOUND", @tactics.prove(@term_syntax.parse_term("∀ s : (A) -> Bool, ∀ f : (A) -> Cart[Real, 2], ∀ g : (A) -> Cart[Real, 2], FINITE(s) && (∀ x : A, IN(x, s) → real(g(x)) && norm(f(x)) <= Re(g(x))) → norm(vsum(s, f)) <= norm(vsum(s, g))"), t755))
}

///|
/// COMPLEX_NORM_VSUM_BOUND_SUBSET
fn step_294() -> Unit raise {
  let t767 = @meson.asm_meson_tac(@list.List([@realax.thm("REAL_LE_TRANS"), @vectors.thm("NORM_POS_LE"), @sets.thm("FINITE_SUBSET"), @sets.thm("SUBSET")]))
  let t764 = @simp.rewrite_tac(@list.List([@sets.thm("IN_DIFF")]))
  let t765 = @tactics.then_tac(@tactics.match_mp_tac(@iterate.thm("SUM_SUBSET")), t764)
  let t766 = @list.List([@tactics.then_tac(@tactics.conj_tac, @tactics.match_mp_tac(thm_store.get("COMPLEX_NORM_VSUM_SUM_RE"))), t765])
  let t762 = @tactics.conjuncts_then(fn(x759 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s760 = @tactics.subst1_tac(x759)
    fn(x761 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s760(x761)
    }
  })
  let t763 = @tactics.subgoal_then(@term_syntax.parse_term("norm(vsum((t : (A) -> Bool), (g : (A) -> Cart[Real, 2]))) == sum(t, (x : A) => Re(g(x))) && norm(vsum((s : (A) -> Bool), g)) == sum(s, (x : A) => Re(g(x)))"), t762)
  let t758 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("COMPLEX_NORM_VSUM_BOUND"), @sets.thm("SUBSET"), @sets.thm("FINITE_SUBSET")])), @tactics.all_tac])
  let t757 = @tactics.exists_tac(@term_syntax.parse_term("norm(vsum((t : (A) -> Bool), (g : (A) -> Cart[Real, 2])))"))
  let t756 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t768 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t756), t757), @tactics.conj_tac), t758), t763), t766), t767)
  thm_store.set("COMPLEX_NORM_VSUM_BOUND_SUBSET", @tactics.prove(@term_syntax.parse_term("∀ f : (A) -> Cart[Real, 2], ∀ g : (A) -> Cart[Real, 2], ∀ s : (A) -> Bool, ∀ t : (A) -> Bool, FINITE(s) && SUBSET(t, s) && (∀ x : A, IN(x, s) → real(g(x)) && norm(f(x)) <= Re(g(x))) → norm(vsum(t, f)) <= norm(vsum(s, g))"), t768))
}

///|
/// VSUM_GP_BASIC
fn step_295() -> Unit raise {
  let t771 = @simp.asm_rewrite_tac(@list.List([thm_store.get("COMPLEX_ADD_LDISTRIB"), thm_store.get("complex_pow")]))
  let t770 = @simp.rewrite_tac(@list.List([thm_store.get("complex_pow"), thm_store.get("COMPLEX_MUL_RID"), @arith.thm("LE_0")]))
  let t769 = @simp.rewrite_tac(@list.List([@vectors.thm("VSUM_CLAUSES_NUMSEG")]))
  let t772 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @nums.induct_tac), t769), t770), t771), simple_complex_arith_tac)
  thm_store.set("VSUM_GP_BASIC", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ n : Num, complex_mul(Cx(real_of_num(1)) - x, vsum(op_dot_dot(0, n), (i : Num) => complex_pow(x, i))) == Cx(real_of_num(1)) - complex_pow(x, SUC(n))"), t772))
}

///|
/// VSUM_GP_MULTIPLIED
fn step_296() -> Unit raise {
  let t775 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(m : Num) <= (n : Num) → SUC(n - m) + m == SUC(n)"))]))
  let t774 = @simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_SUB_RDISTRIB"), @equal.gsym(thm_store.get("COMPLEX_POW_ADD")), thm_store.get("COMPLEX_MUL_LID")]))
  let t773 = @simp.asm_simp_tac(@list.List([@vectors.thm("VSUM_OFFSET_0"), thm_store.get("COMPLEX_POW_ADD"), @iterate.thm("FINITE_NUMSEG"), thm_store.get("COMPLEX_MUL_ASSOC"), thm_store.get("VSUM_GP_BASIC"), thm_store.get("VSUM_COMPLEX_RMUL")]))
  let t776 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t773), t774), t775)
  thm_store.set("VSUM_GP_MULTIPLIED", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ m : Num, ∀ n : Num, m <= n → complex_mul(Cx(real_of_num(1)) - x, vsum(op_dot_dot(m, n), (i : Num) => complex_pow(x, i))) == complex_pow(x, m) - complex_pow(x, SUC(n))"), t776))
}

///|
/// VSUM_GP
fn step_297() -> Unit raise {
  let t782 = @simp.asm_simp_tac(@list.List([thm_store.get("COMPLEX_DIV_LMUL"), thm_store.get("COMPLEX_SUB_0"), thm_store.get("VSUM_GP_MULTIPLIED")]))
  let t781 = @tactics.match_mp_tac(complex_field(@term_syntax.parse_term("!((z : Cart[Real, 2]) == Cx(real_of_num(1))) && complex_mul(Cx(real_of_num(1)) - z, (x : Cart[Real, 2])) == (y : Cart[Real, 2]) → x == complex_div(y, Cx(real_of_num(1)) - z)")))
  let t780 = @simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_CMUL"), thm_store.get("COMPLEX_MUL_RID")]))
  let t779 = @list.List([@simp.asm_rewrite_tac(@list.List([thm_store.get("COMPLEX_POW_ONE"), @vectors.thm("VSUM_CONST_NUMSEG"), thm_store.get("COMPLEX_MUL_RID")])), @tactics.all_tac])
  let t778 = @simp.asm_simp_tac(@list.List([@vectors.thm("VSUM_TRIV_NUMSEG"), thm_store.get("COMPLEX_VEC_0")]))
  let t777 = @tactics.disj_cases_tac(@int.arith_rule(@term_syntax.parse_term("(n : Num) < (m : Num) || !(n < m) && m <= n")))
  let t783 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t777), t778), @class.cond_cases_tac), t779), t780), t781), t782)
  thm_store.set("VSUM_GP", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ m : Num, ∀ n : Num, vsum(op_dot_dot(m, n), (i : Num) => complex_pow(x, i)) == (if n < m { Cx(real_of_num(0)) } else { if x == Cx(real_of_num(1)) { Cx(real_of_num(n + 1 - m)) } else { complex_div(complex_pow(x, m) - complex_pow(x, SUC(n)), Cx(real_of_num(1)) - x) } })"), t783))
}

///|
/// VSUM_GP_OFFSET
fn step_298() -> Unit raise {
  let t786 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("complex_div"), thm_store.get("complex_pow"), thm_store.get("COMPLEX_POW_ADD")])), simple_complex_arith_tac)
  let t787 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_ADD"), @equal.gsym(thm_store.get("CX_ADD"))])), @tactics.ap_term_tac), @tactics.ap_term_tac), @int.arith_tac), t786])
  let t785 = @simp.asm_rewrite_tac(@list.List([]))
  let t784 = @simp.rewrite_tac(@list.List([thm_store.get("VSUM_GP"), @int.arith_rule(@term_syntax.parse_term("!((m : Num) + (n : Num) < m)"))]))
  let t788 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t784), @class.cond_cases_tac), t785), t787)
  thm_store.set("VSUM_GP_OFFSET", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ m : Num, ∀ n : Num, vsum(op_dot_dot(m, m + n), (i : Num) => complex_pow(x, i)) == (if x == Cx(real_of_num(1)) { Cx(real_of_num(n)) + Cx(real_of_num(1)) } else { complex_mul(complex_pow(x, m), complex_div(Cx(real_of_num(1)) - complex_pow(x, SUC(n)), Cx(real_of_num(1)) - x)) })"), t788))
}

///|
/// COMPLEX_SUB_POLYFUN
fn step_299() -> Unit raise {
  let t806 = @simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_MUL_AC")]))
  let t805 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Num) - (b : Num) - (c : Num) == a - (b + c)")), @arith.thm("ADD_SYM")]))
  let t804 = @simp.rewrite_tac(@list.List([@sets.thm("FORALL_IN_GSPEC"), @sets.thm("IN_ELIM_PAIR_THM"), @iterate.thm("IN_NUMSEG")]))
  let t803 = @tactics.repeat_tac(@tactics.exists_tac(@term_syntax.parse_term("GABS((f : ((Num, Num)) -> (Num, Num)) => ∀ x : Num, ∀ y : Num, GEQ(f((x, y)), (y, x)))")))
  let t802 = @tactics.match_mp_tac(@vectors.thm("VSUM_EQ_GENERAL_INVERSES"))
  let t800 = @equal.gsym(thm_store.get("VSUM_COMPLEX_RMUL"))
  let t801 = @simp.simp_tac(@list.List([@equal.gsym(thm_store.get("VSUM_COMPLEX_LMUL")), t800, @iterate.thm("FINITE_NUMSEG"), @vectors.thm("VSUM_VSUM_PRODUCT"), @iterate.thm("FINITE_NUMSEG")]))
  let t799 = @simp.simp_tac(@list.List([thm_store.get("VSUM_COMPLEX_LMUL"), @iterate.thm("FINITE_NUMSEG")]))
  let t798 = @simp.once_rewrite_tac(@list.List([complex_ring(@term_syntax.parse_term("complex_mul((a : Cart[Real, 2]), complex_mul((x : Cart[Real, 2]), (s : Cart[Real, 2]))) == complex_mul(x, complex_mul(a, s))"))]))
  let t797 = @simp.simp_tac(@list.List([thm_store.get("COMPLEX_SUB_POW"), @arith.thm("ADD_CLAUSES")]))
  let t796 = @simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_SUB_REFL"), thm_store.get("complex_pow"), thm_store.get("COMPLEX_MUL_RZERO"), thm_store.get("COMPLEX_ADD_LID")]))
  let t794 = @bool.spec_all(@arith.thm("LE_0"))
  let t795 = @simp.gen_rewrite_tac(fn(x791 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s792 = @equal.land_conv(x791)
    fn(x793 : @kernel.Term) -> @kernel.Thm raise {
      s792(x793)
    }
  }, @list.List([@drule.match_mp(@vectors.thm("VSUM_CLAUSES_LEFT"))(t794)]))
  let t789 = @equal.gsym(thm_store.get("COMPLEX_SUB_LDISTRIB"))
  let t790 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("VSUM_SUB_NUMSEG")), t789]))
  let t807 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t790), t795), t796), t797), t798), t799), @tactics.ap_term_tac), t801), t802), t803), t804), t805), t806), @int.arith_tac)
  thm_store.set("COMPLEX_SUB_POLYFUN", @tactics.prove(@term_syntax.parse_term("∀ a : (Num) -> Cart[Real, 2], ∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], ∀ n : Num, 1 <= n → vsum(op_dot_dot(0, n), (i : Num) => complex_mul(a(i), complex_pow(x, i))) - vsum(op_dot_dot(0, n), (i : Num) => complex_mul(a(i), complex_pow(y, i))) == complex_mul(x - y, vsum(op_dot_dot(0, n - 1), (j : Num) => complex_mul(vsum(op_dot_dot(j + 1, n), (i : Num) => complex_mul(a(i), complex_pow(y, i - j - 1))), complex_pow(x, j))))"), t807))
}

///|
/// COMPLEX_SUB_POLYFUN_ALT
fn step_300() -> Unit raise {
  let t821 = @tactics.try_tac(@tactics.then_tac(@tactics.binop_tac, @tactics.ap_term_tac))
  let t820 = @tactics.repeat_tac(@tactics.strip_tac)
  let t819 = @simp.rewrite_tac(@list.List([@iterate.thm("IN_NUMSEG")]))
  let t817 = @term_syntax.parse_term("(k : Num) => (j : Num) + (k + 1)")
  let t818 = @tactics.map_every(fn(x814 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s815 = @tactics.exists_tac(x814)
    fn(x816 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s815(x816)
    }
  }, @list.List([@term_syntax.parse_term("(i : Num) => i - ((j : Num) + 1)"), t817]))
  let t813 = @tactics.match_mp_tac(@vectors.thm("VSUM_EQ_GENERAL_INVERSES"))
  let t812 = @simp.rewrite_tac(@list.List([]))
  let t811 = @tactics.repeat_tac(@tactics.strip_tac)
  let t810 = @tactics.x_gen_tac(@term_syntax.parse_term("(j : Num)"))
  let t809 = @tactics.match_mp_tac(@vectors.thm("VSUM_EQ_NUMSEG"))
  let t808 = @simp.asm_simp_tac(@list.List([thm_store.get("COMPLEX_SUB_POLYFUN")]))
  let t822 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t808), @tactics.ap_term_tac), t809), t810), t811), t812), @tactics.ap_thm_tac), @tactics.ap_term_tac), t813), t818), t819), t820), t821), @int.asm_arith_tac)
  thm_store.set("COMPLEX_SUB_POLYFUN_ALT", @tactics.prove(@term_syntax.parse_term("∀ a : (Num) -> Cart[Real, 2], ∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], ∀ n : Num, 1 <= n → vsum(op_dot_dot(0, n), (i : Num) => complex_mul(a(i), complex_pow(x, i))) - vsum(op_dot_dot(0, n), (i : Num) => complex_mul(a(i), complex_pow(y, i))) == complex_mul(x - y, vsum(op_dot_dot(0, n - 1), (j : Num) => complex_mul(vsum(op_dot_dot(0, n - j - 1), (k : Num) => complex_mul(a(j + (k + 1)), complex_pow(y, k))), complex_pow(x, j))))"), t822))
}

///|
/// COMPLEX_POLYFUN_LINEAR_FACTOR
fn step_301() -> Unit raise {
  let t829 = @simp.rewrite_tac(@list.List([]))
  let t828 = @tactics.exists_tac(@term_syntax.parse_term("(j : Num) => vsum(op_dot_dot(j + 1, (n : Num)), (i : Num) => complex_mul((c : (Num) -> Cart[Real, 2])(i), complex_pow((a : Cart[Real, 2]), i - j - 1)))"))
  let t830 = @tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([thm_store.get("COMPLEX_SUB_POLYFUN"), @arith.thm("LE_1")])), t828), t829)
  let t827 = @simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_VEC_0"), thm_store.get("COMPLEX_MUL_RZERO")]))
  let t826 = @simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_SUB_REFL"), @equal.gsym(thm_store.get("COMPLEX_VEC_0")), @vectors.thm("VSUM_0")]))
  let t825 = @simp.asm_simp_tac(@list.List([@vectors.thm("VSUM_SING"), @iterate.thm("NUMSEG_SING"), thm_store.get("complex_pow"), thm_store.get("COMPLEX_MUL_LZERO")]))
  let t831 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(i : Num) => Cx(real_of_num(0))")), t825), t826), t827), t830])
  let t824 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t823 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("COMPLEX_EQ_SUB_RADD"))]))
  let t832 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t823), t824), t831)
  thm_store.set("COMPLEX_POLYFUN_LINEAR_FACTOR", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, 2], ∀ c : (Num) -> Cart[Real, 2], ∀ n : Num, ∃ b : (Num) -> Cart[Real, 2], ∀ z : Cart[Real, 2], vsum(op_dot_dot(0, n), (i : Num) => complex_mul(c(i), complex_pow(z, i))) == complex_mul(z - a, vsum(op_dot_dot(0, n - 1), (i : Num) => complex_mul(b(i), complex_pow(z, i)))) + vsum(op_dot_dot(0, n), (i : Num) => complex_mul(c(i), complex_pow(a, i)))"), t832))
}

///|
/// COMPLEX_POLYFUN_LINEAR_FACTOR_ROOT
fn step_302() -> Unit raise {
  let t833 = @meson.meson_tac(@list.List([thm_store.get("COMPLEX_POLYFUN_LINEAR_FACTOR"), thm_store.get("COMPLEX_ADD_RID")]))
  thm_store.set("COMPLEX_POLYFUN_LINEAR_FACTOR_ROOT", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, 2], ∀ c : (Num) -> Cart[Real, 2], ∀ n : Num, vsum(op_dot_dot(0, n), (i : Num) => complex_mul(c(i), complex_pow(a, i))) == Cx(real_of_num(0)) → (∃ b : (Num) -> Cart[Real, 2], ∀ z : Cart[Real, 2], vsum(op_dot_dot(0, n), (i : Num) => complex_mul(c(i), complex_pow(z, i))) == complex_mul(z - a, vsum(op_dot_dot(0, n - 1), (i : Num) => complex_mul(b(i), complex_pow(z, i)))))"), t833))
}

///|
/// COMPLEX_POLYFUN_EXTREMAL_LEMMA
fn step_303() -> Unit raise {
  let t875 = @simp.asm_simp_tac(@list.List([@equal.gsym(@real.thm("REAL_LE_LDIV_EQ")), @real.thm("REAL_POW_LE"), @vectors.thm("NORM_POS_LE"), @real.thm("REAL_POW_1")]))
  let t874 = @simp.once_rewrite_tac(@list.List([@realax.thm("REAL_MUL_SYM")]))
  let t873 = @tactics.match_mp_tac(@real.thm("REAL_LE_RMUL"))
  let t872 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_MUL_ASSOC")]))
  let t871 = @simp.gen_rewrite_tac(fn(x870 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x864 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s865 = @equal.rand_conv(x864)
      fn(x866 : @kernel.Term) -> @kernel.Thm raise {
        s865(x866)
      }
    })((fn(x867 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s868 = @equal.rand_conv(x867)
      fn(x869 : @kernel.Term) -> @kernel.Thm raise {
        s868(x869)
      }
    })(x870))
  }, @list.List([@real.thm("REAL_POW_ADD")]))
  let t862 = @int.arith_rule(@term_syntax.parse_term("(n : Num) + 1 + 1 == 1 + (n + 1)"))
  let t863 = @simp.simp_tac(@list.List([@arith.thm("ADD1"), thm_store.get("COMPLEX_NORM_MUL"), thm_store.get("COMPLEX_NORM_POW"), @equal.gsym(@real.thm("REAL_ADD_RDISTRIB")), t862]))
  let t861 = @tactics.match_mp_tac(@vectors.norm_arith(@term_syntax.parse_term("(a : Real) + norm((y : Cart[Real, 2])) <= (b : Real) → norm((x : Cart[Real, 2])) <= a → norm(x + y) <= b")))
  let t860 = @simp.asm_rewrite_tac(@list.List([]))
  let t856 = @term_syntax.parse_term("(z : Cart[Real, 2])")
  let t859 = @tactics.first_x_assum(fn(x858 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x853 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s854 = @tactics.mp_tac(x853)
      fn(x855 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s854(x855)
      }
    })(((x857 : @kernel.Thm) => @bool.spec(t856, x857))(x858))
  })
  let t852 = @simp.rewrite_tac(@list.List([@real.thm("REAL_MAX_LE")]))
  let t851 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, 2])"))
  let t850 = @tactics.exists_tac(@term_syntax.parse_term("max((M : Real), (real_of_num(1) / real_of_num(2) + norm((c : (Num) -> Cart[Real, 2])((n : Num) + 1))) / (e : Real))"))
  let t847 = @term_syntax.parse_term("(M : Real)")
  let t849 = @tactics.disch_then((x848 : @kernel.Thm) => @tactics.x_choose_tac(t847, x848))
  let t843 = @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < real_of_num(1) / real_of_num(2)"))
  let t846 = @tactics.first_x_assum(fn(x845 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x840 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s841 = @tactics.mp_tac(x840)
      fn(x842 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s841(x842)
      }
    })((fn(x844 : @kernel.Thm) -> @kernel.Thm raise {
      @drule.match_mp(x844)(t843)
    })(x845))
  })
  let t838 = @simp.rewrite_tac(@list.List([@real.thm("REAL_MUL_AC")]))
  let t837 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_LDIV_EQ")]))
  let t836 = @tactics.exists_tac(@term_syntax.parse_term("norm((c : (Num) -> Cart[Real, 2])(0)) / (e : Real)"))
  let t839 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("ADD_CLAUSES"), thm_store.get("complex_pow"), @real.thm("REAL_POW_1"), thm_store.get("COMPLEX_MUL_RID")])), t836), t837), t838), @tactics.all_tac])
  let t835 = @tactics.repeat_tac(@tactics.strip_tac)
  let t834 = @simp.simp_tac(@list.List([@vectors.thm("VSUM_CLAUSES_NUMSEG"), @arith.thm("LE_0")]))
  let t876 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @nums.induct_tac), t834), t835), t839), t846), t849), t850), t851), t852), @tactics.strip_tac), t859), t860), t861), t863), t871), t872), t873), t874), t875)
  thm_store.set("COMPLEX_POLYFUN_EXTREMAL_LEMMA", @tactics.prove(@term_syntax.parse_term("∀ c : (Num) -> Cart[Real, 2], ∀ n : Num, ∀ e : Real, real_of_num(0) < e → (∃ M : Real, ∀ z : Cart[Real, 2], M <= norm(z) → norm(vsum(op_dot_dot(0, n), (i : Num) => complex_mul(c(i), complex_pow(z, i)))) <= e * pow(norm(z), n + 1))"), t876))
}

///|
/// COMPLEX_POLYFUN_EXTREMAL
fn step_304() -> Unit raise {
  let t925 = @simp.asm_simp_tac(@list.List([@arith.thm("LE_1")]))
  let t924 = @tactics.match_mp_tac(@real.thm("REAL_POW_MONO"))
  let t923 = @list.List([@simp.asm_rewrite_tac(@list.List([@real.thm("REAL_POW_1")])), @tactics.all_tac])
  let t922 = @tactics.exists_tac(@term_syntax.parse_term("pow(norm((z : Cart[Real, 2])), 1)"))
  let t921 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t920 = @simp.asm_simp_tac(@list.List([@equal.gsym(@real.thm("REAL_LE_LDIV_EQ")), thm_store.get("COMPLEX_NORM_NZ"), @real.thm("REAL_LT_DIV"), @real.thm("REAL_OF_NUM_LT"), @calc_num.thm("ARITH")]))
  let t919 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(c : Real) * (x : Real) - c / real_of_num(2) * x == x * (c / real_of_num(2))"))]))
  let t918 = @simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_NORM_MUL"), thm_store.get("COMPLEX_NORM_POW")]))
  let t917 = @tactics.match_mp_tac(@vectors.norm_arith(@term_syntax.parse_term("abs((b : Real)) + real_of_num(1) <= norm((y : Cart[Real, 2])) - (a : Real) → norm((x : Cart[Real, 2])) <= a → b <= norm(y + x)")))
  let t916 = @simp.asm_rewrite_tac(@list.List([]))
  let t912 = @term_syntax.parse_term("(z : Cart[Real, 2])")
  let t915 = @tactics.first_x_assum(fn(x914 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x909 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s910 = @tactics.mp_tac(x909)
      fn(x911 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s910(x911)
      }
    })(((x913 : @kernel.Thm) => @bool.spec(t912, x913))(x914))
  })
  let t908 = @simp.rewrite_tac(@list.List([@realax.thm("real_ge"), @real.thm("REAL_MAX_LE")]))
  let t907 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, 2])"))
  let t906 = @tactics.exists_tac(@term_syntax.parse_term("max((M : Real), max(real_of_num(1), (abs((B : Real)) + real_of_num(1)) / (norm((c : (Num) -> Cart[Real, 2])((n : Num))) / real_of_num(2))))"))
  let t905 = @simp.rewrite_tac(@list.List([@topology.thm("EVENTUALLY_AT_INFINITY")]))
  let t904 = @tactics.x_gen_tac(@term_syntax.parse_term("(B : Real)"))
  let t901 = @term_syntax.parse_term("(M : Real)")
  let t903 = @tactics.disch_then((x902 : @kernel.Thm) => @tactics.x_choose_tac(t901, x902))
  let t900 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((n : Num) == 0) → !(n <= n - 1)"))]))
  let t899 = @simp.simp_tac(@list.List([@sets.thm("IN_INSERT"), @vectors.thm("VSUM_CLAUSES"), @iterate.thm("FINITE_NUMSEG"), @iterate.thm("IN_NUMSEG")]))
  let t898 = @simp.asm_simp_tac(@list.List([thm_store.get("COMPLEX_NORM_NZ"), @real.thm("REAL_LT_DIV"), @real.thm("REAL_OF_NUM_LT"), @calc_num.thm("ARITH")]))
  let t897 = @simp.asm_simp_tac(@list.List([@arith.thm("SUB_ADD"), @arith.thm("LE_1")]))
  let t895 = @term_syntax.parse_term("norm((c : (Num) -> Cart[Real, 2])((n : Num))) / real_of_num(2)")
  let t896 = @term_syntax.parse_term("(n : Num) - 1")
  let t926 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disj2_tac, @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(c : (Num) -> Cart[Real, 2])"), t896, t895]), thm_store.get("COMPLEX_POLYFUN_EXTREMAL_LEMMA")))), t897), t898), t899), t900), t903), t904), t905), t906), t907), t908), @tactics.strip_tac), t915), t916), t917), t918), t919), t920), t921), t922), @tactics.conj_tac), t923), t924), t925)
  let t894 = @meson.asm_meson_tac(@list.List([]))
  let t893 = @simp.asm_rewrite_tac(@list.List([thm_store.get("COMPLEX_MUL_LZERO"), thm_store.get("COMPLEX_ADD_LID"), @class.thm("COND_ID")]))
  let t892 = @simp.simp_tac(@list.List([@sets.thm("IN_INSERT"), @vectors.thm("VSUM_CLAUSES"), @iterate.thm("FINITE_NUMSEG"), @iterate.thm("IN_NUMSEG")]))
  let t891 = @simp.asm_simp_tac(@list.List([@equal.gsym(@iterate.thm("NUMSEG_RREC")), @arith.thm("LE_1")]))
  let t888 = @term_syntax.parse_term("(n : Num) - 1")
  let t927 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.first_x_assum(fn(x890 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x885 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s886 = @tactics.mp_tac(x885)
      fn(x887 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s886(x887)
      }
    })(((x889 : @kernel.Thm) => @bool.spec(t888, x889))(x890))
  }), @tactics.ants_tac), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t891), t892), t893), t894), t926])
  let t884 = @class.asm_cases_tac(@term_syntax.parse_term("(c : (Num) -> Cart[Real, 2])((n : Num)) == Cx(real_of_num(0))"))
  let t883 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    @tactics.all_tac
  })
  let t881 = @simp.simp_tac(@list.List([@equal.gsym(@iterate.thm("NUMSEG_RREC"))]))
  let t880 = @tactics.mp_tac(@int.arith_rule(@term_syntax.parse_term("0 <= (n : Num)")))
  let t879 = @simp.asm_rewrite_tac(@list.List([@iterate.thm("NUMSEG_CLAUSES"), @calc_num.thm("ARITH"), @sets.thm("NOT_IN_EMPTY")]))
  let t878 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t877 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t928 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@arith.thm("num_WF"))), t877), @tactics.disch_tac), t878), t879), t880), t881), t883), t884), t927)
  thm_store.set("COMPLEX_POLYFUN_EXTREMAL", @tactics.prove(@term_syntax.parse_term("∀ c : (Num) -> Cart[Real, 2], ∀ n : Num, (∀ k : Num, IN(k, op_dot_dot(1, n)) → c(k) == Cx(real_of_num(0))) || (∀ B : Real, eventually((z : Cart[Real, 2]) => norm(vsum(op_dot_dot(0, n), (i : Num) => complex_mul(c(i), complex_pow(z, i)))) >= B, at_infinity))"), t928))
}

///|
/// COMPLEX_POLYFUN_ROOTBOUND
fn step_305() -> Unit raise {
  let t993 = @meson.asm_meson_tac(@list.List([@vectors.thm("NORM_POS_LE"), @realax.thm("REAL_LE_TOTAL"), @realax.thm("REAL_LE_TRANS")]))
  let t990 = @term_syntax.parse_type("N")
  let t991 = @kernel.inst_type(@list.List([(@term_syntax.parse_type("2"), t990)]), @vectors.thm("VECTOR_CHOOSE_SIZE"))
  let t992 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(b : Real)"), t991))
  let t989 = @tactics.x_gen_tac(@term_syntax.parse_term("(b : Real)"))
  let t988 = @simp.rewrite_tac(@list.List([@class.thm("NOT_EXISTS_THM"), @class.thm("NOT_FORALL_THM")]))
  let t987 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("!(a : Bool) → a → (b : Bool)")))
  let t986 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t982 = @term_syntax.parse_term("real_of_num(1)")
  let t985 = @tactics.first_x_assum(fn(x984 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x979 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s980 = @tactics.mp_tac(x979)
      fn(x981 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s980(x981)
      }
    })(((x983 : @kernel.Thm) => @bool.spec(t982, x983))(x984))
  })
  let t978 = @list.List([@meson.asm_meson_tac(@list.List([@arith.thm("LE_1")])), @tactics.all_tac])
  let t977 = @tactics.repeat_tac(@tactics.strip_tac)
  let t976 = @simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_MUL_RID"), @realax.thm("real_ge"), @topology.thm("EVENTUALLY_AT_INFINITY")]))
  let t975 = @simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_VEC_0"), thm_store.get("COMPLEX_MUL_RZERO"), thm_store.get("COMPLEX_NORM_NUM")]))
  let t974 = @simp.asm_simp_tac(@list.List([@vectors.thm("VSUM_0"), @equal.gsym(thm_store.get("COMPLEX_VEC_0")), @vectors.thm("VSUM_DELTA"), @iterate.thm("IN_NUMSEG"), @arith.thm("LE_0")]))
  let t973 = @simp.simp_tac(@list.List([thm_store.get("COMPLEX_POW_ZERO"), @class.thm("COND_RAND"), thm_store.get("COMPLEX_MUL_RZERO")]))
  let t972 = @simp.asm_simp_tac(@list.List([@arith.thm("SUC_SUB1"), thm_store.get("COMPLEX_MUL_LZERO")]))
  let t968 = @term_syntax.parse_term("Cx(real_of_num(0))")
  let t971 = @tactics.first_x_assum(fn(x970 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x965 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s966 = @tactics.mp_tac(x965)
      fn(x967 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s966(x967)
      }
    })(((x969 : @kernel.Thm) => @bool.spec(t968, x969))(x970))
  })
  let t964 = @simp.asm_rewrite_tac(@list.List([]))
  let t962 = @term_syntax.parse_term("SUC((n : Num))")
  let t963 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(c : (Num) -> Cart[Real, 2])"), t962]), thm_store.get("COMPLEX_POLYFUN_EXTREMAL")))
  let t961 = @simp.asm_simp_tac(@list.List([@sets.thm("CARD_CLAUSES"), @sets.thm("FINITE_RULES")]))
  let t957 = @term_syntax.parse_term("(b : (Num) -> Cart[Real, 2])")
  let t960 = @tactics.first_x_assum(fn(x959 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x954 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s955 = @tactics.mp_tac(x954)
      fn(x956 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s955(x956)
      }
    })(((x958 : @kernel.Thm) => @bool.spec(t957, x958))(x959))
  })
  let t953 = @simp.asm_rewrite_tac(@list.List([thm_store.get("COMPLEX_ENTIRE"), thm_store.get("COMPLEX_SUB_0"), @arith.thm("SUC_SUB1"), @sets.set_rule(@term_syntax.parse_term("{(z : _) | z == (a : _) || (P : (_) -> Bool)(z)} == INSERT(a, {(z : _) | P(z)})"))]))
  let t950 = @term_syntax.parse_term("(b : (Num) -> Cart[Real, 2])")
  let t952 = @tactics.disch_then((x951 : @kernel.Thm) => @tactics.x_choose_tac(t950, x951))
  let t947 = @drule.match_mp(thm_store.get("COMPLEX_POLYFUN_LINEAR_FACTOR_ROOT"))
  let t949 = @tactics.first_assum(fn(x948 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x944 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s945 = @tactics.mp_tac(x944)
      fn(x946 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s945(x946)
      }
    })(t947(x948))
  })
  let t943 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t939 = @simp.gen_rewrite_rule(fn(x938 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x938
  }, @list.List([@equal.gsym(@sets.thm("MEMBER_NOT_EMPTY"))]))
  let t940 = @tactics.x_choose_then(@term_syntax.parse_term("(a : Cart[Real, 2])"))(fn(x935 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s936 = @tactics.mp_tac(x935)
    fn(x937 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s936(x937)
    }
  })
  let t942 = @tactics.first_x_assum(fn(x941 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    t940(t939(x941))
  })
  let t934 = @simp.asm_rewrite_tac(@list.List([@sets.thm("FINITE_RULES"), @sets.thm("CARD_CLAUSES"), @arith.thm("LE_0")]))
  let t933 = @class.asm_cases_tac(@term_syntax.parse_term("{(z : Cart[Real, 2]) | vsum(op_dot_dot(0, SUC((n : Num))), (i : Num) => complex_mul((c : (Num) -> Cart[Real, 2])(i), complex_pow(z, i))) == Cx(real_of_num(0))} == {}"))
  let t931 = @simp.rewrite_tac(@list.List([@sets.thm("EMPTY_GSPEC"), @sets.thm("FINITE_RULES"), @sets.thm("CARD_CLAUSES"), @arith.thm("LE_REFL")]))
  let t930 = @simp.asm_rewrite_tac(@list.List([thm_store.get("COMPLEX_MUL_RID")]))
  let t929 = @class.asm_cases_tac(@term_syntax.parse_term("(c : (Num) -> Cart[Real, 2])(0) == Cx(real_of_num(0))"))
  let t932 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@iterate.thm("NUMSEG_SING"), @vectors.thm("VSUM_SING"), @sets.thm("IN_SING"), thm_store.get("complex_pow")])), t929), t930), t931), @tactics.all_tac])
  let t994 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(!(a : Bool) → (b : Bool)) == (a || b)"))])), @nums.induct_tac), @tactics.gen_tac), t932), t933), t934), t942), t943), @tactics.disch_tac), t949), t952), t953), t960), @tactics.strip_tac), t961), @list.List([@tactics.disj1_tac, @int.asm_arith_tac])), t963), t964), t971), t972), t973), t974), t975), t976), t977), t978), t985), t986), t987), t988), t989), t992), t993)
  thm_store.set("COMPLEX_POLYFUN_ROOTBOUND", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ c : (Num) -> Cart[Real, 2], !(∀ i : Num, IN(i, op_dot_dot(0, n)) → c(i) == Cx(real_of_num(0))) → FINITE({(z : Cart[Real, 2]) | vsum(op_dot_dot(0, n), (i : Num) => complex_mul(c(i), complex_pow(z, i))) == Cx(real_of_num(0))}) && CARD({(z : Cart[Real, 2]) | vsum(op_dot_dot(0, n), (i : Num) => complex_mul(c(i), complex_pow(z, i))) == Cx(real_of_num(0))}) <= n"), t994))
}

///|
/// COMPLEX_POLYFUN_FINITE_ROOTS
fn step_306() -> Unit raise {
  let t1001 = @equal.gsym(@sets.thm("INFINITE"))
  let t1002 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(x : Cart[Real, 2]) | true} == UNIV")), t1001, @vectors.thm("EUCLIDEAN_SPACE_INFINITE")]))
  let t1000 = @simp.simp_tac(@list.List([@equal.gsym(thm_store.get("COMPLEX_VEC_0")), @vectors.thm("VSUM_0")]))
  let t999 = @simp.simp_tac(@list.List([thm_store.get("COMPLEX_MUL_LZERO")]))
  let t998 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@class.thm("CONTRAPOS_THM"))]))
  let t997 = @simp.simp_tac(@list.List([thm_store.get("COMPLEX_POLYFUN_ROOTBOUND")]))
  let t996 = @simp.rewrite_tac(@list.List([@equal.gsym(@class.thm("NOT_FORALL_THM"))]))
  let t995 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && !(b : Bool)) == !(a → b)"))]))
  let t1003 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t995), t996), @tactics.eq_tac), t997), t998), t999), t1000), t1002)
  thm_store.set("COMPLEX_POLYFUN_FINITE_ROOTS", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ c : (Num) -> Cart[Real, 2], FINITE({(x : Cart[Real, 2]) | vsum(op_dot_dot(0, n), (i : Num) => complex_mul(c(i), complex_pow(x, i))) == Cx(real_of_num(0))}) == (∃ i : Num, IN(i, op_dot_dot(0, n)) && !(c(i) == Cx(real_of_num(0))))"), t1003))
}

///|
/// COMPLEX_POLYFUN_EQ_0
fn step_307() -> Unit raise {
  let t1013 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("COMPLEX_VEC_0")), @vectors.thm("VSUM_0")]))
  let t1014 = @tactics.then_tac(@simp.asm_simp_tac(@list.List([@iterate.thm("IN_NUMSEG"), @arith.thm("LE_0"), thm_store.get("COMPLEX_MUL_LZERO")])), t1013)
  let t1011 = @sets.set_rule(@term_syntax.parse_term("{(x : Cart[Real, 2]) | true} == UNIV"))
  let t1012 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("EUCLIDEAN_SPACE_INFINITE"), @equal.gsym(@sets.thm("INFINITE")), @class.thm("DE_MORGAN_THM"), t1011]))
  let t1008 = @drule.match_mp(thm_store.get("COMPLEX_POLYFUN_ROOTBOUND"))
  let t1010 = @tactics.disch_then(fn(x1009 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1005 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1006 = @tactics.mp_tac(x1005)
      fn(x1007 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1006(x1007)
      }
    })(t1008(x1009))
  })
  let t1015 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x1004 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1004
  }, @list.List([@class.taut(@term_syntax.parse_term("(p : Bool) == !!p"))])), t1010), t1012), t1014])
  let t1016 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.eq_tac), @tactics.disch_tac), t1015)
  thm_store.set("COMPLEX_POLYFUN_EQ_0", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ c : (Num) -> Cart[Real, 2], (∀ z : Cart[Real, 2], vsum(op_dot_dot(0, n), (i : Num) => complex_mul(c(i), complex_pow(z, i))) == Cx(real_of_num(0))) == (∀ i : Num, IN(i, op_dot_dot(0, n)) → c(i) == Cx(real_of_num(0)))"), t1016))
}

///|
/// COMPLEX_POLYFUN_EQ_CONST
fn step_308() -> Unit raise {
  let t1028 = @meson.meson_tac(@list.List([@arith.thm("LE_1")]))
  let t1027 = @simp.simp_tac(@list.List([@arith.thm("LE_0"), thm_store.get("COMPLEX_SUB_0")]))
  let t1026 = @simp.gen_rewrite_tac(fn(x1023 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s1024 = @equal.land_conv(x1023)
    fn(x1025 : @kernel.Term) -> @kernel.Thm raise {
      s1024(x1025)
    }
  }, @list.List([@meson.meson(@list.List([]), @term_syntax.parse_term("(∀ n : Num, (P : (Num) -> Bool)(n)) == (P(0) && (∀ n : Num, !(n == 0) → P(n)))"))]))
  let t1029 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_POLYFUN_EQ_0"), @iterate.thm("IN_NUMSEG"), @arith.thm("LE_0")])), t1026), t1027), t1028)
  let t1022 = @simp.asm_rewrite_tac(@list.List([@calc_num.thm("ARITH")]))
  let t1021 = @simp.rewrite_tac(@list.List([@iterate.thm("IN_NUMSEG")]))
  let t1020 = @tactics.match_mp_tac(@vectors.thm("VSUM_EQ"))
  let t1019 = @simp.rewrite_tac(@list.List([complex_ring(@term_syntax.parse_term("((c : Cart[Real, 2]) - (k : Cart[Real, 2]) + (s : Cart[Real, 2]) == Cx(real_of_num(0))) == (c + s == k)"))]))
  let t1030 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@vectors.thm("VSUM_CLAUSES_LEFT"), @arith.thm("LE_0"), thm_store.get("complex_pow"), thm_store.get("COMPLEX_MUL_RID")])), t1019), @tactics.ap_term_tac), @tactics.abs_tac), @tactics.ap_thm_tac), @tactics.ap_term_tac), @tactics.ap_term_tac), t1020), @tactics.gen_tac), t1021), @class.cond_cases_tac), t1022), t1029])
  let t1018 = @tactics.exists_tac(@term_syntax.parse_term("∀ x : Cart[Real, 2], vsum(op_dot_dot(0, (n : Num)), (i : Num) => complex_mul(if i == 0 { (c : (Num) -> Cart[Real, 2])(0) - (k : Cart[Real, 2]) } else { c(i) }, complex_pow(x, i))) == Cx(real_of_num(0))"))
  let t1017 = @tactics.match_mp_tac(@theorems.thm("EQ_TRANS"))
  let t1031 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1017), t1018), @tactics.conj_tac), t1030)
  thm_store.set("COMPLEX_POLYFUN_EQ_CONST", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ c : (Num) -> Cart[Real, 2], ∀ k : Cart[Real, 2], (∀ z : Cart[Real, 2], vsum(op_dot_dot(0, n), (i : Num) => complex_mul(c(i), complex_pow(z, i))) == k) == (c(0) == k && (∀ i : Num, IN(i, op_dot_dot(1, n)) → c(i) == Cx(real_of_num(0))))"), t1031))
}

///|
/// cproduct
fn step_309() -> Unit raise {
  thm_store.set("cproduct", @pair.new_definition(@term_syntax.parse_term("(cproduct : ((_) -> Bool, (_) -> Cart[Real, 2]) -> Cart[Real, 2]) == iterate(complex_mul)")))
}

///|
/// NEUTRAL_COMPLEX_MUL
fn step_310() -> Unit raise {
  let t1033 = @meson.meson_tac(@list.List([thm_store.get("COMPLEX_MUL_LID"), thm_store.get("COMPLEX_MUL_RID")]))
  let t1032 = @tactics.match_mp_tac(@class.thm("SELECT_UNIQUE"))
  let t1034 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@iterate.thm("neutral")])), t1032), t1033)
  thm_store.set("NEUTRAL_COMPLEX_MUL", @tactics.prove(@term_syntax.parse_term("neutral(complex_mul) == Cx(real_of_num(1))"), t1034))
}

///|
/// MONOIDAL_COMPLEX_MUL
fn step_311() -> Unit raise {
  let t1035 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@iterate.thm("monoidal"), thm_store.get("NEUTRAL_COMPLEX_MUL")])), simple_complex_arith_tac)
  thm_store.set("MONOIDAL_COMPLEX_MUL", @tactics.prove(@term_syntax.parse_term("monoidal(complex_mul)"), t1035))
}

///|
/// CPRODUCT_CLAUSES
fn step_312() -> Unit raise {
  let t1038 = @simp.rewrite_tac(@list.List([thm_store.get("MONOIDAL_COMPLEX_MUL")]))
  let t1037 = @tactics.match_mp_tac(@iterate.thm("ITERATE_CLAUSES"))
  let t1036 = @simp.once_rewrite_tac(@list.List([@theorems.thm("SWAP_FORALL_THM")]))
  let t1039 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("cproduct"), @equal.gsym(thm_store.get("NEUTRAL_COMPLEX_MUL"))])), t1036), t1037), t1038)
  thm_store.set("CPRODUCT_CLAUSES", @tactics.prove(@term_syntax.parse_term("(∀ f : (_) -> Cart[Real, 2], cproduct({}, f) == Cx(real_of_num(1))) && (∀ x : _, ∀ f : (_) -> Cart[Real, 2], ∀ s : (_) -> Bool, FINITE(s) → cproduct(INSERT(x, s), f) == (if IN(x, s) { cproduct(s, f) } else { complex_mul(f(x), cproduct(s, f)) }))"), t1039))
}

///|
/// CPRODUCT_EQ_0
fn step_313() -> Unit raise {
  let t1041 = @meson.meson_tac(@list.List([]))
  let t1040 = @simp.simp_tac(@list.List([thm_store.get("CPRODUCT_CLAUSES"), thm_store.get("COMPLEX_ENTIRE"), @sets.thm("IN_INSERT"), thm_store.get("CX_INJ"), @realax.thm("REAL_OF_NUM_EQ"), @calc_num.thm("ARITH"), @sets.thm("NOT_IN_EMPTY")]))
  let t1042 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@sets.thm("FINITE_INDUCT_STRONG"))), t1040), t1041)
  thm_store.set("CPRODUCT_EQ_0", @tactics.prove(@term_syntax.parse_term("∀ f : (_) -> Cart[Real, 2], ∀ s : (_) -> Bool, FINITE(s) → (cproduct(s, f) == Cx(real_of_num(0))) == (∃ x : _, IN(x, s) && f(x) == Cx(real_of_num(0)))"), t1042))
}

///|
/// CPRODUCT_INV
fn step_314() -> Unit raise {
  let t1043 = @simp.simp_tac(@list.List([thm_store.get("CPRODUCT_CLAUSES"), thm_store.get("COMPLEX_INV_1"), thm_store.get("COMPLEX_INV_MUL")]))
  let t1044 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@sets.thm("FINITE_INDUCT_STRONG"))), t1043)
  thm_store.set("CPRODUCT_INV", @tactics.prove(@term_syntax.parse_term("∀ f : (_) -> Cart[Real, 2], ∀ s : (_) -> Bool, FINITE(s) → cproduct(s, (x : _) => complex_inv(f(x))) == complex_inv(cproduct(s, f))"), t1044))
}

///|
/// CPRODUCT_MUL
fn step_315() -> Unit raise {
  let t1046 = @simp.simp_tac(@list.List([thm_store.get("CPRODUCT_CLAUSES"), thm_store.get("COMPLEX_MUL_AC"), thm_store.get("COMPLEX_MUL_LID")]))
  let t1045 = @tactics.match_mp_tac(@sets.thm("FINITE_INDUCT_STRONG"))
  let t1047 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), t1045), t1046)
  thm_store.set("CPRODUCT_MUL", @tactics.prove(@term_syntax.parse_term("∀ f : (_) -> Cart[Real, 2], ∀ g : (_) -> Cart[Real, 2], ∀ s : (_) -> Bool, FINITE(s) → cproduct(s, (x : _) => complex_mul(f(x), g(x))) == complex_mul(cproduct(s, f), cproduct(s, g))"), t1047))
}

///|
/// CPRODUCT_EQ_1
fn step_316() -> Unit raise {
  let t1048 = @simp.simp_tac(@list.List([@iterate.thm("ITERATE_EQ_NEUTRAL"), thm_store.get("MONOIDAL_COMPLEX_MUL")]))
  let t1049 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("cproduct"), @equal.gsym(thm_store.get("NEUTRAL_COMPLEX_MUL"))])), t1048)
  thm_store.set("CPRODUCT_EQ_1", @tactics.prove(@term_syntax.parse_term("∀ f : (A) -> Cart[Real, 2], ∀ s : (A) -> Bool, (∀ x : A, IN(x, s) → f(x) == Cx(real_of_num(1))) → cproduct(s, f) == Cx(real_of_num(1))"), t1049))
}

///|
/// CPRODUCT_1
fn step_317() -> Unit raise {
  let t1050 = @simp.simp_tac(@list.List([thm_store.get("CPRODUCT_EQ_1")]))
  thm_store.set("CPRODUCT_1", @tactics.prove(@term_syntax.parse_term("∀ s : (_) -> Bool, cproduct(s, (n : _) => Cx(real_of_num(1))) == Cx(real_of_num(1))"), t1050))
}

///|
/// CPRODUCT_POW
fn step_318() -> Unit raise {
  let t1052 = @simp.asm_simp_tac(@list.List([thm_store.get("complex_pow"), thm_store.get("CPRODUCT_MUL"), thm_store.get("CPRODUCT_1")]))
  let t1051 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_FORALL_IMP_THM")]))
  let t1053 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), t1051), @tactics.disch_tac), @nums.induct_tac), t1052)
  thm_store.set("CPRODUCT_POW", @tactics.prove(@term_syntax.parse_term("∀ f : (_) -> Cart[Real, 2], ∀ s : (_) -> Bool, ∀ n : Num, FINITE(s) → cproduct(s, (x : _) => complex_pow(f(x), n)) == complex_pow(cproduct(s, f), n)"), t1053))
}

///|
/// NORM_CPRODUCT
fn step_319() -> Unit raise {
  let t1054 = @simp.simp_tac(@list.List([thm_store.get("CPRODUCT_CLAUSES"), thm_store.get("COMPLEX_NORM_CX"), @calc_int.thm("REAL_ABS_NUM"), thm_store.get("CPRODUCT_MUL"), @iterate.thm("PRODUCT_CLAUSES"), thm_store.get("COMPLEX_NORM_MUL")]))
  let t1055 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@sets.thm("FINITE_INDUCT_STRONG"))), t1054)
  thm_store.set("NORM_CPRODUCT", @tactics.prove(@term_syntax.parse_term("∀ f : (_) -> Cart[Real, 2], ∀ s : (_) -> Bool, FINITE(s) → norm(cproduct(s, f)) == product(s, (x : _) => norm(f(x)))"), t1055))
}

///|
/// CPRODUCT_EQ
fn step_320() -> Unit raise {
  let t1057 = @simp.rewrite_tac(@list.List([thm_store.get("MONOIDAL_COMPLEX_MUL")]))
  let t1056 = @tactics.match_mp_tac(@iterate.thm("ITERATE_EQ"))
  let t1058 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("cproduct")])), t1056), t1057)
  thm_store.set("CPRODUCT_EQ", @tactics.prove(@term_syntax.parse_term("∀ f : (_) -> Cart[Real, 2], ∀ g : (_) -> Cart[Real, 2], ∀ s : (_) -> Bool, (∀ x : _, IN(x, s) → f(x) == g(x)) → cproduct(s, f) == cproduct(s, g)"), t1058))
}

///|
/// CPRODUCT_SING
fn step_321() -> Unit raise {
  let t1059 = @simp.simp_tac(@list.List([thm_store.get("CPRODUCT_CLAUSES"), @sets.thm("FINITE_RULES"), @sets.thm("NOT_IN_EMPTY"), thm_store.get("COMPLEX_MUL_RID")]))
  thm_store.set("CPRODUCT_SING", @tactics.prove(@term_syntax.parse_term("∀ f : (_) -> Cart[Real, 2], ∀ x : _, cproduct({x}, f) == f(x)"), t1059))
}

///|
/// CPRODUCT_CLAUSES_NUMSEG
fn step_322() -> Unit raise {
  let t1062 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!(SUC((n : Num)) <= n)")), thm_store.get("COMPLEX_MUL_AC")]))
  let t1061 = @simp.asm_simp_tac(@list.List([thm_store.get("CPRODUCT_SING"), thm_store.get("CPRODUCT_CLAUSES"), @iterate.thm("FINITE_NUMSEG"), @iterate.thm("IN_NUMSEG")]))
  let t1060 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1063 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@iterate.thm("NUMSEG_CLAUSES")])), t1060), @class.cond_cases_tac), t1061), t1062)
  thm_store.set("CPRODUCT_CLAUSES_NUMSEG", @tactics.prove(@term_syntax.parse_term("(∀ m : Num, cproduct(op_dot_dot(m, 0), (f : (Num) -> Cart[Real, 2])) == (if m == 0 { f(0) } else { Cx(real_of_num(1)) })) && (∀ m : Num, ∀ n : Num, cproduct(op_dot_dot(m, SUC(n)), f) == (if m <= SUC(n) { complex_mul(cproduct(op_dot_dot(m, n), f), f(SUC(n))) } else { cproduct(op_dot_dot(m, n), f) }))"), t1063))
}

///|
/// CPRODUCT_CLAUSES_RIGHT
fn step_323() -> Unit raise {
  let t1064 = @simp.simp_tac(@list.List([@arith.thm("LT_REFL"), thm_store.get("CPRODUCT_CLAUSES_NUMSEG"), @arith.thm("SUC_SUB1")]))
  let t1065 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), @nums.induct_tac), t1064)
  thm_store.set("CPRODUCT_CLAUSES_RIGHT", @tactics.prove(@term_syntax.parse_term("∀ f : (Num) -> Cart[Real, 2], ∀ m : Num, ∀ n : Num, 0 < n && m <= n → cproduct(op_dot_dot(m, n), f) == complex_mul(cproduct(op_dot_dot(m, n - 1), f), f(n))"), t1065))
}

///|
/// CPRODUCT_CLAUSES_LEFT
fn step_324() -> Unit raise {
  let t1066 = @tactics.then_tac(@simp.simp_tac(@list.List([@equal.gsym(@iterate.thm("NUMSEG_LREC")), thm_store.get("CPRODUCT_CLAUSES"), @iterate.thm("FINITE_NUMSEG"), @iterate.thm("IN_NUMSEG")])), @int.arith_tac)
  thm_store.set("CPRODUCT_CLAUSES_LEFT", @tactics.prove(@term_syntax.parse_term("∀ f : (Num) -> Cart[Real, 2], ∀ m : Num, ∀ n : Num, m <= n → cproduct(op_dot_dot(m, n), f) == complex_mul(f(m), cproduct(op_dot_dot(m + 1, n), f))"), t1066))
}

///|
/// CPRODUCT_IMAGE
fn step_325() -> Unit raise {
  let t1068 = @simp.rewrite_tac(@list.List([thm_store.get("MONOIDAL_COMPLEX_MUL")]))
  let t1067 = @tactics.match_mp_tac(@iterate.thm("ITERATE_IMAGE"))
  let t1069 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("cproduct"), @equal.gsym(thm_store.get("NEUTRAL_COMPLEX_MUL"))])), t1067), t1068)
  thm_store.set("CPRODUCT_IMAGE", @tactics.prove(@term_syntax.parse_term("∀ f : (_) -> _, ∀ g : (_) -> Cart[Real, 2], ∀ s : (_) -> Bool, (∀ x : _, ∀ y : _, IN(x, s) && IN(y, s) && f(x) == f(y) → x == y) → cproduct(IMAGE(f, s), g) == cproduct(s, o(g, f))"), t1069))
}

///|
/// CPRODUCT_OFFSET
fn step_326() -> Unit raise {
  let t1070 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF")]))
  let t1071 = @tactics.then_tac(@simp.simp_tac(@list.List([@iterate.thm("NUMSEG_OFFSET_IMAGE"), thm_store.get("CPRODUCT_IMAGE"), @arith.thm("EQ_ADD_RCANCEL"), @iterate.thm("FINITE_NUMSEG")])), t1070)
  thm_store.set("CPRODUCT_OFFSET", @tactics.prove(@term_syntax.parse_term("∀ f : (Num) -> Cart[Real, 2], ∀ m : Num, ∀ p : Num, cproduct(op_dot_dot(m + p, (n : Num) + p), f) == cproduct(op_dot_dot(m, n), (i : Num) => f(i + p))"), t1071))
}

///|
/// CPRODUCT_CONST
fn step_327() -> Unit raise {
  let t1072 = @simp.simp_tac(@list.List([thm_store.get("CPRODUCT_CLAUSES"), @sets.thm("CARD_CLAUSES"), thm_store.get("complex_pow")]))
  let t1073 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@sets.thm("FINITE_INDUCT_STRONG"))), t1072)
  thm_store.set("CPRODUCT_CONST", @tactics.prove(@term_syntax.parse_term("∀ c : Cart[Real, 2], ∀ s : (_) -> Bool, FINITE(s) → cproduct(s, (x : _) => c) == complex_pow(c, CARD(s))"), t1073))
}

///|
/// CPRODUCT_CONST_NUMSEG
fn step_328() -> Unit raise {
  let t1074 = @simp.simp_tac(@list.List([thm_store.get("CPRODUCT_CONST"), @iterate.thm("CARD_NUMSEG"), @iterate.thm("FINITE_NUMSEG")]))
  thm_store.set("CPRODUCT_CONST_NUMSEG", @tactics.prove(@term_syntax.parse_term("∀ c : Cart[Real, 2], ∀ m : Num, ∀ n : Num, cproduct(op_dot_dot(m, n), (x : Num) => c) == complex_pow(c, n + 1 - m)"), t1074))
}

///|
/// CPRODUCT_PAIR
fn step_329() -> Unit raise {
  let t1075 = @simp.rewrite_tac(@list.List([thm_store.get("cproduct"), thm_store.get("NEUTRAL_COMPLEX_MUL")]))
  let t1076 = @tactics.then_tac(@tactics.mp_tac(@drule.match_mp(@iterate.thm("ITERATE_PAIR"))(thm_store.get("MONOIDAL_COMPLEX_MUL"))), t1075)
  thm_store.set("CPRODUCT_PAIR", @tactics.prove(@term_syntax.parse_term("∀ f : (Num) -> Cart[Real, 2], ∀ m : Num, ∀ n : Num, cproduct(op_dot_dot(2 * m, 2 * n + 1), f) == cproduct(op_dot_dot(m, n), (i : Num) => complex_mul(f(2 * i), f(2 * i + 1)))"), t1076))
}

///|
/// CPRODUCT_REFLECT
fn step_330() -> Unit raise {
  let t1082 = @simp.rewrite_tac(@list.List([thm_store.get("NEUTRAL_COMPLEX_MUL")]))
  let t1081 = @simp.gen_rewrite_tac(fn(x1078 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s1079 = @equal.land_conv(x1078)
    fn(x1080 : @kernel.Term) -> @kernel.Thm raise {
      s1079(x1080)
    }
  }, @list.List([@drule.match_mp(@iterate.thm("ITERATE_REFLECT"))(thm_store.get("MONOIDAL_COMPLEX_MUL"))]))
  let t1077 = @simp.rewrite_tac(@list.List([thm_store.get("cproduct")]))
  let t1083 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1077), t1081), t1082)
  thm_store.set("CPRODUCT_REFLECT", @tactics.prove(@term_syntax.parse_term("∀ x : (Num) -> Cart[Real, 2], ∀ m : Num, ∀ n : Num, cproduct(op_dot_dot(m, n), x) == (if n < m { Cx(real_of_num(1)) } else { cproduct(op_dot_dot(0, n - m), (i : Num) => x(n - i)) })"), t1083))
}

///|
/// CNJ_CPRODUCT
fn step_331() -> Unit raise {
  let t1084 = @simp.simp_tac(@list.List([thm_store.get("CPRODUCT_CLAUSES"), thm_store.get("CNJ_MUL"), thm_store.get("CNJ_CX")]))
  let t1085 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@sets.thm("FINITE_INDUCT_STRONG"))), t1084)
  thm_store.set("CNJ_CPRODUCT", @tactics.prove(@term_syntax.parse_term("∀ f : (_) -> Cart[Real, 2], ∀ s : (_) -> Bool, FINITE(s) → cnj(cproduct(s, f)) == cproduct(s, (i : _) => cnj(f(i)))"), t1085))
}

///|
/// CX_PRODUCT
fn step_332() -> Unit raise {
  let t1087 = @simp.simp_tac(@list.List([thm_store.get("CPRODUCT_CLAUSES"), @iterate.thm("PRODUCT_CLAUSES"), @equal.gsym(thm_store.get("CX_MUL"))]))
  let t1086 = @tactics.match_mp_tac(@sets.thm("FINITE_INDUCT_STRONG"))
  let t1088 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.conv_tac(@equal.once_depth_conv(@equal.sym_conv))), t1086), t1087)
  thm_store.set("CX_PRODUCT", @tactics.prove(@term_syntax.parse_term("∀ f : (_) -> Real, ∀ s : (_) -> Bool, FINITE(s) → Cx(product(s, f)) == cproduct(s, (i : _) => Cx(f(i)))"), t1088))
}

///|
/// CPRODUCT_SUPERSET
fn step_333() -> Unit raise {
  let t1089 = @simp.rewrite_tac(@list.List([@drule.match_mp(@iterate.thm("ITERATE_SUPERSET"))(thm_store.get("MONOIDAL_COMPLEX_MUL"))]))
  let t1090 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("cproduct"), @equal.gsym(thm_store.get("NEUTRAL_COMPLEX_MUL"))])), t1089)
  thm_store.set("CPRODUCT_SUPERSET", @tactics.prove(@term_syntax.parse_term("∀ f : (A) -> Cart[Real, 2], ∀ u : (A) -> Bool, ∀ v : (A) -> Bool, SUBSET(u, v) && (∀ x : A, IN(x, v) && !IN(x, u) → f(x) == Cx(real_of_num(1))) → cproduct(v, f) == cproduct(u, f)"), t1090))
}

///|
/// CPRODUCT_UNION
fn step_334() -> Unit raise {
  let t1091 = @simp.simp_tac(@list.List([thm_store.get("cproduct"), @iterate.thm("ITERATE_UNION"), thm_store.get("MONOIDAL_COMPLEX_MUL")]))
  thm_store.set("CPRODUCT_UNION", @tactics.prove(@term_syntax.parse_term("∀ f : (_) -> Cart[Real, 2], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, FINITE(s) && FINITE(t) && DISJOINT(s, t) → cproduct(UNION(s, t), f) == complex_mul(cproduct(s, f), cproduct(t, f))"), t1091))
}

///|
/// Multivariate/complexes.ml:2240
fn step_335() -> Unit raise {
  let t1093 = @simp.asm_simp_tac(@list.List([@sets.thm("IN_ELIM_THM"), @iterate.thm("IN_NUMSEG")]))
  let t1092 = @tactics.match_mp_tac(thm_store.get("CPRODUCT_EQ"))
  let t1094 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1092), t1093)
  let th = @tactics.prove(@term_syntax.parse_term("(∀ f : (_) -> Cart[Real, 2], ∀ g : (_) -> Cart[Real, 2], ∀ s : (_) -> Bool, (∀ x : _, IN(x, s) → f(x) == g(x)) → cproduct(s, (i : _) => f(i)) == cproduct(s, g)) && (∀ f : (Num) -> Cart[Real, 2], ∀ g : (Num) -> Cart[Real, 2], ∀ a : Num, ∀ b : Num, (∀ i : Num, a <= i && i <= b → f(i) == g(i)) → cproduct(op_dot_dot(a, b), (i : Num) => f(i)) == cproduct(op_dot_dot(a, b), g)) && (∀ f : (_) -> Cart[Real, 2], ∀ g : (_) -> Cart[Real, 2], ∀ p : (_) -> Bool, (∀ x : _, p(x) → f(x) == g(x)) → cproduct({(y : _) | p(y)}, (i : _) => f(i)) == cproduct({(y : _) | p(y)}, g))"), t1094)
  @simp.extend_basic_congs(@lib.map(@bool.spec_all, @bool.conjuncts_rule(th)))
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
  step_36()
  step_37()
  step_38()
  step_39()
  step_40()
  step_41()
  step_42()
  step_43()
  step_44()
  step_45()
  step_46()
  step_47()
  step_48()
  step_49()
  step_50()
  step_51()
  step_52()
  step_53()
  step_54()
  step_55()
  step_56()
  step_57()
  step_58()
  step_59()
  step_60()
  step_61()
  step_62()
  step_63()
  step_64()
  step_65()
  step_66()
  step_67()
  step_68()
  step_69()
  step_70()
  step_71()
  step_72()
  step_73()
  step_74()
  step_75()
  step_76()
  step_77()
  step_78()
  step_79()
  step_80()
  step_81()
  step_82()
  step_83()
  step_84()
  step_85()
  step_86()
  step_87()
  step_88()
  step_89()
  step_90()
  step_91()
  step_92()
  step_93()
  step_94()
  step_95()
  step_96()
  step_97()
  step_98()
  step_99()
  step_100()
  step_101()
  step_102()
  step_103()
  step_104()
  step_105()
  step_106()
  step_107()
  step_108()
  step_109()
  step_110()
  step_111()
  step_112()
  step_113()
  step_114()
  step_115()
  step_116()
  step_117()
  step_118()
  step_119()
  step_120()
  step_121()
  step_122()
  step_123()
  step_124()
  step_125()
  step_126()
  step_127()
  step_128()
  step_129()
  step_130()
  step_131()
  step_132()
  step_133()
  step_134()
  step_135()
  step_136()
  step_137()
  step_138()
  step_139()
  step_140()
  step_141()
  step_142()
  step_143()
  step_144()
  step_145()
  step_146()
  step_147()
  step_148()
  step_149()
  step_150()
  step_151()
  step_152()
  step_153()
  step_154()
  step_155()
  step_156()
  step_157()
  step_158()
  step_159()
  step_160()
  step_161()
  step_162()
  step_163()
  step_164()
  step_165()
  step_166()
  step_167()
  step_168()
  step_169()
  step_170()
  step_171()
  step_172()
  step_173()
  step_174()
  step_175()
  step_176()
  step_177()
  step_178()
  step_179()
  step_180()
  step_181()
  step_182()
  step_183()
  step_184()
  step_185()
  step_186()
  step_187()
  step_188()
  step_189()
  step_190()
  step_191()
  step_192()
  step_193()
  step_194()
  step_195()
  step_196()
  step_197()
  step_198()
  step_199()
  step_200()
  step_201()
  step_202()
  step_203()
  step_204()
  step_205()
  step_206()
  step_207()
  step_208()
  step_209()
  step_210()
  step_211()
  step_212()
  step_213()
  step_214()
  step_215()
  step_216()
  step_217()
  step_218()
  step_219()
  step_220()
  step_221()
  step_222()
  step_223()
  step_224()
  step_225()
  step_226()
  step_227()
  step_228()
  step_229()
  step_230()
  step_231()
  step_232()
  step_233()
  step_234()
  step_235()
  step_236()
  step_237()
  step_238()
  step_239()
  step_240()
  step_241()
  step_242()
  step_243()
  step_244()
  step_245()
  step_246()
  step_247()
  step_248()
  step_249()
  step_250()
  step_251()
  step_252()
  step_253()
  step_254()
  step_255()
  step_256()
  step_257()
  step_258()
  step_259()
  step_260()
  step_261()
  step_262()
  step_263()
  step_264()
  step_265()
  step_266()
  step_267()
  step_268()
  step_269()
  step_270()
  step_271()
  step_272()
  step_273()
  step_274()
  step_275()
  step_276()
  step_277()
  step_278()
  step_279()
  step_280()
  step_281()
  step_282()
  step_283()
  step_284()
  step_285()
  step_286()
  step_287()
  step_288()
  step_289()
  step_290()
  step_291()
  step_292()
  step_293()
  step_294()
  step_295()
  step_296()
  step_297()
  step_298()
  step_299()
  step_300()
  step_301()
  step_302()
  step_303()
  step_304()
  step_305()
  step_306()
  step_307()
  step_308()
  step_309()
  step_310()
  step_311()
  step_312()
  step_313()
  step_314()
  step_315()
  step_316()
  step_317()
  step_318()
  step_319()
  step_320()
  step_321()
  step_322()
  step_323()
  step_324()
  step_325()
  step_326()
  step_327()
  step_328()
  step_329()
  step_330()
  step_331()
  step_332()
  step_333()
  step_334()
  step_335()
}

// Translated from upstream Quaternions/misc.hl; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Quaternions/misc")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// INDUCT_TAC
fn step_1() -> Unit raise {
  let ind_tac : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise = @tactics.then_tac(@tactics.match_mp_tac(@nums.thm("num_INDUCTION")), @tactics.conj_tac)
  induct_tac_c.set(fn(x1 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    let (_, w) as gl = x1
    let s = @kernel.dest_var(@basics.dest_forall(w).0).0
    let t2 = ("ind_" + s)
    @tactics.thenl(ind_tac, @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.gen_tac, @tactics.disch_then(fn(x4 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s5 = ((x3 : @kernel.Thm) => @tactics.label_tac(t2, x3))(x4)
      fn(x6 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s5(x6)
      }
    }))]))(gl)
  })
}

///|
let induct_tac_c : @lib.Cell[((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @tactics.Goalstate raise] = @lib.Cell::new("INDUCT_TAC")

///|
/// `INDUCT_TAC`
pub fn induct_tac(x : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @tactics.Goalstate raise {
  (induct_tac_c.get())(x)
}

///|
/// `CASES_TAC`
pub fn cases_tac(x7 : String, x8 : @kernel.Term) -> @tactics.Tactic raise {
  let s = x7
  let tm = x8
  let th = @bool.spec(tm, @class.thm("EXCLUDED_MIDDLE"))
  let t14 = ("not_" + s)
  @tactics.disj_cases_then2(fn(x11 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s12 = ((x10 : @kernel.Thm) => @tactics.label_tac(s, x10))(x11)
    fn(x13 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s12(x13)
    }
  }, fn(x16 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s17 = ((x15 : @kernel.Thm) => @tactics.label_tac(t14, x15))(x16)
    fn(x18 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s17(x18)
    }
  })(th)
}

///|
/// MP_LIST_TAC
fn step_2() -> Unit {
  mp_list_tac_c.set(fn(x23 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x19 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s20 = @tactics.mp_tac(x19)
      fn(x21 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s20(x21)
      }
    })(((x22 : @list.List[@kernel.Thm]) => @lib.end_itlist(@bool.conj, x22))(x23))
  })
}

///|
let mp_list_tac_c : @lib.Cell[(@list.List[@kernel.Thm]) -> @tactics.Tactic raise] = @lib.Cell::new("MP_LIST_TAC")

///|
/// `MP_LIST_TAC`
pub fn mp_list_tac(x : @list.List[@kernel.Thm]) -> @tactics.Tactic raise {
  (mp_list_tac_c.get())(x)
}

///|
/// VECTOR_EQ_1
fn step_3() -> Unit raise {
  let t24 = @simp.rewrite_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("DIMINDEX_1"), @vectors.thm("FORALL_1")]))
  thm_store.set("VECTOR_EQ_1", @tactics.prove(@term_syntax.parse_term("∀ u : Cart[Real, Unit], ∀ v : Cart[Real, Unit], (u == v) == (op_dollar(u, 1) == op_dollar(v, 1))"), t24))
}

///|
/// VECTOR_EQ_2
fn step_4() -> Unit raise {
  let t25 = @simp.rewrite_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("DIMINDEX_2"), @vectors.thm("FORALL_2")]))
  thm_store.set("VECTOR_EQ_2", @tactics.prove(@term_syntax.parse_term("∀ u : Cart[Real, 2], ∀ v : Cart[Real, 2], (u == v) == (op_dollar(u, 1) == op_dollar(v, 1) && op_dollar(u, 2) == op_dollar(v, 2))"), t25))
}

///|
/// VECTOR_EQ_3
fn step_5() -> Unit raise {
  let t26 = @simp.rewrite_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("DIMINDEX_3"), @vectors.thm("FORALL_3")]))
  thm_store.set("VECTOR_EQ_3", @tactics.prove(@term_syntax.parse_term("∀ u : Cart[Real, 3], ∀ v : Cart[Real, 3], (u == v) == (op_dollar(u, 1) == op_dollar(v, 1) && op_dollar(u, 2) == op_dollar(v, 2) && op_dollar(u, 3) == op_dollar(v, 3))"), t26))
}

///|
/// VECTOR_EQ_4
fn step_6() -> Unit raise {
  let t27 = @simp.rewrite_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("DIMINDEX_4"), @vectors.thm("FORALL_4")]))
  thm_store.set("VECTOR_EQ_4", @tactics.prove(@term_syntax.parse_term("∀ u : Cart[Real, 4], ∀ v : Cart[Real, 4], (u == v) == (op_dollar(u, 1) == op_dollar(v, 1) && op_dollar(u, 2) == op_dollar(v, 2) && op_dollar(u, 3) == op_dollar(v, 3) && op_dollar(u, 4) == op_dollar(v, 4))"), t27))
}

///|
/// DOT_LBASIS
fn step_7() -> Unit raise {
  let t37 = @simp.asm_simp_tac(@list.List([@vectors.thm("BASIS_COMPONENT"), @calc_int.thm("REAL_MUL_LZERO")]))
  let t36 = @theorems.intro_tac("jhp neq")
  let t35 = @simp.rewrite_tac(@list.List([@sets.thm("IN_SING")]))
  let t34 = @tactics.x_gen_tac(@term_syntax.parse_term("(j : Num)"))
  let t33 = @simp.asm_rewrite_tac(@list.List([@sets.thm("SING_SUBSET"), @iterate.thm("IN_NUMSEG")]))
  let t32 = @tactics.match_mp_tac(@iterate.thm("SUM_SUPERSET"))
  let t31 = @list.List([@tactics.all_tac, @simp.asm_simp_tac(@list.List([@iterate.thm("SUM_SING"), @vectors.thm("BASIS_COMPONENT"), @realax.thm("REAL_MUL_LID")]))])
  let t29 = @term_syntax.parse_term("(sum : ((Num) -> Bool, (Num) -> Real) -> Real)({(i : Num)}, (j : Num) => (op_dollar : (Cart[Real, N], Num) -> Real)((basis : (Num) -> Cart[Real, N])(i), j) * (op_dollar : (Cart[Real, N], Num) -> Real)((x : Cart[Real, N]), j))")
  let t30 = @tactics.trans_tac(@theorems.thm("EQ_TRANS"))(t29)
  let t28 = @simp.rewrite_tac(@list.List([@vectors.thm("dot")]))
  let t38 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@theorems.intro_tac("forall i x; ihp"), t28), t30), @tactics.conj_tac), t31), t32), t33), t34), t35), t36), t37)
  thm_store.set("DOT_LBASIS", @tactics.prove(@term_syntax.parse_term("∀ i : Num, ∀ x : Cart[Real, N], 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (dot : (Cart[Real, N], Cart[Real, N]) -> Real)((basis : (Num) -> Cart[Real, N])(i), x) == (op_dollar : (Cart[Real, N], Num) -> Real)(x, i)"), t38))
}

///|
/// DOT_RBASIS
fn step_8() -> Unit raise {
  let t39 = @meson.meson_tac(@list.List([@vectors.thm("DOT_SYM"), thm_store.get("DOT_LBASIS")]))
  thm_store.set("DOT_RBASIS", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, N], ∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (dot : (Cart[Real, N], Cart[Real, N]) -> Real)(x, (basis : (Num) -> Cart[Real, N])(i)) == (op_dollar : (Cart[Real, N], Num) -> Real)(x, i)"), t39))
}

///|
/// VECTOR_NORM_SQNORM_UNIT
fn step_9() -> Unit raise {
  let t42 = @tactics.conv_tac(@vectors.norm_arith)
  let t41 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(pow((a : Real), 2) == real_of_num(1)) == ((a - real_of_num(1)) * (a + real_of_num(1)) == real_of_num(0))")), @realarith.thm("REAL_ENTIRE")]))
  let t40 = @simp.simp_tac(@list.List([@real.thm("REAL_POW_ONE")]))
  let t43 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.eq_tac), t40), t41), t42)
  thm_store.set("VECTOR_NORM_SQNORM_UNIT", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, N], (pow(norm(x), 2) == real_of_num(1)) == (norm(x) == real_of_num(1))"), t43))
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
}

// Translated from upstream Complex/cpoly.ml; edit this file directly.

///|
/// Complex/cpoly.ml:7
fn step_1() -> Unit raise {
  @complexnumbers.prioritize_complex(())
}

///|
/// Complex/cpoly.ml:9
fn step_2() -> Unit raise {
  @printer.parse_as_infix("++", (16L, "right"))
}

///|
/// Complex/cpoly.ml:10
fn step_3() -> Unit raise {
  @printer.parse_as_infix("**", (20L, "right"))
}

///|
/// Complex/cpoly.ml:11
fn step_4() -> Unit raise {
  @printer.parse_as_infix("##", (20L, "right"))
}

///|
/// Complex/cpoly.ml:12
fn step_5() -> Unit raise {
  @printer.parse_as_infix("divides", (14L, "right"))
}

///|
/// Complex/cpoly.ml:13
fn step_6() -> Unit raise {
  @printer.parse_as_infix("exp", (22L, "right"))
}

///|
/// Complex/cpoly.ml:15
fn step_7() -> Unit raise {
  let t2 = ("diff", @term_syntax.parse_term("(poly_diff : (List[Complex]) -> List[Complex])"))
  let t3 = ("exp", @term_syntax.parse_term("(poly_exp : (List[Complex], Num) -> List[Complex])"))
  let t4 = ("divides", @term_syntax.parse_term("(poly_divides : (List[Complex], List[Complex]) -> Bool)"))
  let t5 = ("neg", @term_syntax.parse_term("(poly_neg : (List[Complex]) -> List[Complex])"))
  let t6 = ("##", @term_syntax.parse_term("(poly_cmul : (Complex, List[Complex]) -> List[Complex])"))
  let t7 = ("**", @term_syntax.parse_term("(poly_mul : (List[Complex], List[Complex]) -> List[Complex])"))
  @lib.do_list(fn(x1 : (String, @kernel.Term)) -> Unit raise {
    @preterm.override_interface(x1.0, x1.1)
  }, @list.List([("++", @term_syntax.parse_term("(poly_add : (List[Complex], List[Complex]) -> List[Complex])")), t7, t6, t5, t4, t3, t2]))
}

///|
/// `SIMPLE_COMPLEX_ARITH`
pub fn simple_complex_arith(x8 : @kernel.Term) -> @kernel.Thm raise {
  let tm = x8
  @tactics.prove(tm, @complexnumbers.simple_complex_arith_tac)
}

///|
/// poly
fn step_8() -> Unit raise {
  let t9 = @term_syntax.parse_term("(poly : (List[Complex], Complex) -> Complex)(NIL, (x : Complex)) == Cx(real_of_num(0)) && poly(CONS((h : Complex), (t : List[Complex])), x) == h + x * poly(t, x)")
  poly_c.set(@recursion.new_recursive_definition(@ind_types.list_recursion())(t9))
}

///|
let poly_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("poly")

///|
/// `poly`
pub fn poly() -> @kernel.Thm {
  poly_c.get()
}

///|
/// poly_add
fn step_9() -> Unit raise {
  let t10 = @term_syntax.parse_term("(poly_add : (List[Complex], List[Complex]) -> List[Complex])(NIL, (l2 : List[Complex])) == l2 && poly_add(CONS((h : Complex), (t : List[Complex])), l2) == (if l2 == NIL { CONS(h, t) } else { CONS(h + HD(l2), poly_add(t, TL(l2))) })")
  poly_add_c.set(@recursion.new_recursive_definition(@ind_types.list_recursion())(t10))
}

///|
let poly_add_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("poly_add")

///|
/// `poly_add`
pub fn poly_add() -> @kernel.Thm {
  poly_add_c.get()
}

///|
/// poly_cmul
fn step_10() -> Unit raise {
  let t11 = @term_syntax.parse_term("(poly_cmul : (Complex, List[Complex]) -> List[Complex])((c : Complex), NIL) == NIL && poly_cmul(c, CONS((h : Complex), (t : List[Complex]))) == CONS(c * h, poly_cmul(c, t))")
  poly_cmul_c.set(@recursion.new_recursive_definition(@ind_types.list_recursion())(t11))
}

///|
let poly_cmul_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("poly_cmul")

///|
/// `poly_cmul`
pub fn poly_cmul() -> @kernel.Thm {
  poly_cmul_c.get()
}

///|
/// poly_neg
fn step_11() -> Unit raise {
  poly_neg_c.set(@pair.new_definition(@term_syntax.parse_term("(poly_neg : (List[Complex]) -> List[Complex]) == poly_cmul(-Cx(real_of_num(1)))")))
}

///|
let poly_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("poly_neg")

///|
/// `poly_neg`
pub fn poly_neg() -> @kernel.Thm {
  poly_neg_c.get()
}

///|
/// poly_mul
fn step_12() -> Unit raise {
  let t12 = @term_syntax.parse_term("(poly_mul : (List[Complex], List[Complex]) -> List[Complex])(NIL, (l2 : List[Complex])) == NIL && poly_mul(CONS((h : Complex), (t : List[Complex])), l2) == (if t == NIL { poly_cmul(h, l2) } else { poly_add(poly_cmul(h, l2), CONS(Cx(real_of_num(0)), poly_mul(t, l2))) })")
  poly_mul_c.set(@recursion.new_recursive_definition(@ind_types.list_recursion())(t12))
}

///|
let poly_mul_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("poly_mul")

///|
/// `poly_mul`
pub fn poly_mul() -> @kernel.Thm {
  poly_mul_c.get()
}

///|
/// poly_exp
fn step_13() -> Unit raise {
  let t13 = @term_syntax.parse_term("(poly_exp : (List[Complex], Num) -> List[Complex])((p : List[Complex]), 0) == [Cx(real_of_num(1))] && poly_exp(p, SUC((n : Num))) == poly_mul(p, poly_exp(p, n))")
  poly_exp_c.set(@recursion.new_recursive_definition(@nums.num_recursion())(t13))
}

///|
let poly_exp_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("poly_exp")

///|
/// `poly_exp`
pub fn poly_exp() -> @kernel.Thm {
  poly_exp_c.get()
}

///|
/// POLY_ADD_CLAUSES
fn step_14() -> Unit raise {
  let t16 = @simp.asm_rewrite_tac(@list.List([poly_add()]))
  let t14 = @term_syntax.parse_term("(p1 : List[Complex])")
  let t15 = @tactics.spec_tac(@term_syntax.parse_term("(p1 : List[Complex])"), t14)
  let t17 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([poly_add(), @lists.not_cons_nil(), @lists.hd(), @lists.tl()])), t15), @lists.list_induct_tac), t16)
  poly_add_clauses_c.set(@tactics.prove(@term_syntax.parse_term("poly_add(NIL, (p2 : List[Complex])) == p2 && poly_add((p1 : List[Complex]), NIL) == p1 && poly_add(CONS((h1 : Complex), (t1 : List[Complex])), CONS((h2 : Complex), (t2 : List[Complex]))) == CONS(h1 + h2, poly_add(t1, t2))"), t17))
}

///|
let poly_add_clauses_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_ADD_CLAUSES")

///|
/// `POLY_ADD_CLAUSES`
pub fn poly_add_clauses() -> @kernel.Thm {
  poly_add_clauses_c.get()
}

///|
/// POLY_CMUL_CLAUSES
fn step_15() -> Unit raise {
  let t18 = @simp.rewrite_tac(@list.List([poly_cmul()]))
  poly_cmul_clauses_c.set(@tactics.prove(@term_syntax.parse_term("poly_cmul((c : Complex), NIL) == NIL && poly_cmul(c, CONS((h : Complex), (t : List[Complex]))) == CONS(c * h, poly_cmul(c, t))"), t18))
}

///|
let poly_cmul_clauses_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_CMUL_CLAUSES")

///|
/// `POLY_CMUL_CLAUSES`
pub fn poly_cmul_clauses() -> @kernel.Thm {
  poly_cmul_clauses_c.get()
}

///|
/// POLY_NEG_CLAUSES
fn step_16() -> Unit raise {
  let t19 = @simp.rewrite_tac(@list.List([poly_neg(), poly_cmul_clauses(), @complexnumbers.complex_mul_lneg(), @complexnumbers.complex_mul_lid()]))
  poly_neg_clauses_c.set(@tactics.prove(@term_syntax.parse_term("poly_neg(NIL) == NIL && poly_neg(CONS((h : Complex), (t : List[Complex]))) == CONS(-h, poly_neg(t))"), t19))
}

///|
let poly_neg_clauses_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_NEG_CLAUSES")

///|
/// `POLY_NEG_CLAUSES`
pub fn poly_neg_clauses() -> @kernel.Thm {
  poly_neg_clauses_c.get()
}

///|
/// POLY_MUL_CLAUSES
fn step_17() -> Unit raise {
  let t20 = @simp.rewrite_tac(@list.List([poly_mul(), @lists.not_cons_nil()]))
  poly_mul_clauses_c.set(@tactics.prove(@term_syntax.parse_term("poly_mul(NIL, (p2 : List[Complex])) == NIL && poly_mul([(h1 : Complex)], p2) == poly_cmul(h1, p2) && poly_mul(CONS(h1, CONS((k1 : Complex), (t1 : List[Complex]))), p2) == poly_add(poly_cmul(h1, p2), CONS(Cx(real_of_num(0)), poly_mul(CONS(k1, t1), p2)))"), t20))
}

///|
let poly_mul_clauses_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_MUL_CLAUSES")

///|
/// `POLY_MUL_CLAUSES`
pub fn poly_mul_clauses() -> @kernel.Thm {
  poly_mul_clauses_c.get()
}

///|
/// POLY_ADD
fn step_18() -> Unit raise {
  let t21 = @simp.asm_rewrite_tac(@list.List([@lists.not_cons_nil(), @lists.hd(), @lists.tl(), poly(), @complexnumbers.complex_add_rid()]))
  let t22 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@lists.list_induct_tac, @simp.rewrite_tac(@list.List([poly_add(), poly(), @complexnumbers.complex_add_lid()]))), @lists.list_induct_tac), t21), @complexnumbers.simple_complex_arith_tac)
  poly_add_v1_c.set(@tactics.prove(@term_syntax.parse_term("∀ p1 : List[Complex], ∀ p2 : List[Complex], ∀ x : Complex, poly(poly_add(p1, p2), x) == poly(p1, x) + poly(p2, x)"), t22))
}

///|
let poly_add_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_ADD")

///|
/// `POLY_ADD`
pub fn poly_add_v1() -> @kernel.Thm {
  poly_add_v1_c.get()
}

///|
/// POLY_CMUL
fn step_19() -> Unit raise {
  let t23 = @tactics.then_tac(@tactics.then_tac(@lists.list_induct_tac, @simp.asm_rewrite_tac(@list.List([poly(), poly_cmul()]))), @complexnumbers.simple_complex_arith_tac)
  poly_cmul_v1_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : List[Complex], ∀ c : Complex, ∀ x : Complex, poly(poly_cmul(c, p), x) == c * poly(p, x)"), t23))
}

///|
let poly_cmul_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_CMUL")

///|
/// `POLY_CMUL`
pub fn poly_cmul_v1() -> @kernel.Thm {
  poly_cmul_v1_c.get()
}

///|
/// POLY_NEG
fn step_20() -> Unit raise {
  let t24 = @tactics.then_tac(@simp.rewrite_tac(@list.List([poly_neg(), poly_cmul_v1()])), @complexnumbers.simple_complex_arith_tac)
  poly_neg_v1_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : List[Complex], ∀ x : Complex, poly(poly_neg(p), x) == -poly(p, x)"), t24))
}

///|
let poly_neg_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_NEG")

///|
/// `POLY_NEG`
pub fn poly_neg_v1() -> @kernel.Thm {
  poly_neg_v1_c.get()
}

///|
/// POLY_MUL
fn step_21() -> Unit raise {
  let t31 = @simp.asm_rewrite_tac(@list.List([poly_add_v1(), poly_cmul_v1(), poly()]))
  let t30 = @simp.rewrite_tac(@list.List([poly_mul(), poly_cmul_v1(), poly_add_v1(), poly(), poly_cmul_v1(), @complexnumbers.complex_mul_rzero(), @complexnumbers.complex_add_rid(), @lists.not_cons_nil()]))
  let t28 = @term_syntax.parse_term("(t : List[Complex])")
  let t29 = @tactics.spec_tac(@term_syntax.parse_term("(t : List[Complex])"), t28)
  let t26 = @term_syntax.parse_term("(h : Complex)")
  let t27 = @tactics.spec_tac(@term_syntax.parse_term("(h : Complex)"), t26)
  let t25 = @simp.rewrite_tac(@list.List([poly_mul(), poly(), @complexnumbers.complex_mul_lzero(), poly_cmul_v1(), poly_add_v1()]))
  let t32 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @lists.list_induct_tac), t25), t27), t29), @lists.list_induct_tac), t30), t31), @complexnumbers.simple_complex_arith_tac)
  poly_mul_v1_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Complex, ∀ p1 : List[Complex], ∀ p2 : List[Complex], poly(poly_mul(p1, p2), x) == poly(p1, x) * poly(p2, x)"), t32))
}

///|
let poly_mul_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_MUL")

///|
/// `POLY_MUL`
pub fn poly_mul_v1() -> @kernel.Thm {
  poly_mul_v1_c.get()
}

///|
/// POLY_EXP
fn step_22() -> Unit raise {
  let t34 = @simp.rewrite_tac(@list.List([poly()]))
  let t33 = @simp.asm_rewrite_tac(@list.List([poly_exp(), @complexnumbers.complex_pow(), poly_mul_v1()]))
  let t35 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @nums.induct_tac), t33), t34), @complexnumbers.simple_complex_arith_tac)
  poly_exp_v1_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : List[Complex], ∀ n : Num, ∀ x : Complex, poly(poly_exp(p, n), x) == pow(poly(p, x), n)"), t35))
}

///|
let poly_exp_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_EXP")

///|
/// `POLY_EXP`
pub fn poly_exp_v1() -> @kernel.Thm {
  poly_exp_v1_c.get()
}

///|
/// POLY_ADD_RZERO
fn step_23() -> Unit raise {
  let t36 = @simp.rewrite_tac(@list.List([@class.fun_eq_thm(), poly_add_v1(), poly(), @complexnumbers.complex_add_rid()]))
  poly_add_rzero_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : List[Complex], poly(poly_add(p, NIL)) == poly(p)"), t36))
}

///|
let poly_add_rzero_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_ADD_RZERO")

///|
/// `POLY_ADD_RZERO`
pub fn poly_add_rzero() -> @kernel.Thm {
  poly_add_rzero_c.get()
}

///|
/// POLY_MUL_ASSOC
fn step_24() -> Unit raise {
  let t37 = @simp.rewrite_tac(@list.List([@class.fun_eq_thm(), poly_mul_v1(), @complexnumbers.complex_mul_assoc()]))
  poly_mul_assoc_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : List[Complex], ∀ q : List[Complex], ∀ r : List[Complex], poly(poly_mul(p, poly_mul(q, r))) == poly(poly_mul(poly_mul(p, q), r))"), t37))
}

///|
let poly_mul_assoc_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_MUL_ASSOC")

///|
/// `POLY_MUL_ASSOC`
pub fn poly_mul_assoc() -> @kernel.Thm {
  poly_mul_assoc_c.get()
}

///|
/// POLY_EXP_ADD
fn step_25() -> Unit raise {
  let t38 = @simp.asm_rewrite_tac(@list.List([poly_mul_v1(), @arith.add_clauses(), poly_exp(), poly()]))
  let t39 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.fun_eq_thm(), poly_mul_v1()])), @nums.induct_tac), t38), @complexnumbers.simple_complex_arith_tac)
  poly_exp_add_c.set(@tactics.prove(@term_syntax.parse_term("∀ d : Num, ∀ n : Num, ∀ p : List[Complex], poly(poly_exp(p, n + d)) == poly(poly_mul(poly_exp(p, n), poly_exp(p, d)))"), t39))
}

///|
let poly_exp_add_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_EXP_ADD")

///|
/// `POLY_EXP_ADD`
pub fn poly_exp_add() -> @kernel.Thm {
  poly_exp_add_c.get()
}

///|
/// POLY_LINEAR_REM
fn step_26() -> Unit raise {
  let t55 = @simp.rewrite_tac(@list.List([@complexnumbers.complex_add_ac()]))
  let t54 = @simp.rewrite_tac(@list.List([@complexnumbers.complex_add_rid(), @complexnumbers.complex_mul_lid()]))
  let t53 = @simp.rewrite_tac(@list.List([poly_add_clauses(), poly_mul_clauses(), poly_cmul()]))
  let t51 = @term_syntax.parse_term("(q : List[Complex])")
  let t52 = @tactics.spec_tac(@term_syntax.parse_term("(q : List[Complex])"), t51)
  let t50 = @simp.rewrite_tac(@list.List([@lists.cons_11()]))
  let t49 = @simp.asm_rewrite_tac(@list.List([poly_add_clauses(), poly_mul_clauses(), poly_cmul()]))
  let t48 = @tactics.exists_tac(@term_syntax.parse_term("(r : Complex) * (a : Complex) + (k : Complex)"))
  let t47 = @tactics.exists_tac(@term_syntax.parse_term("CONS((r : Complex), (q : List[Complex]))"))
  let t43 = @term_syntax.parse_term("(h : Complex)")
  let t46 = @tactics.pop_assum(fn(x45 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.strip_assume_tac(((x44 : @kernel.Thm) => @bool.spec(t43, x44))(x45))
  })
  let t56 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(k : Complex)")), t46), t47), t48), t49), t50), @tactics.conj_tac), @list.List([@complexnumbers.simple_complex_arith_tac, @tactics.all_tac])), t52), @lists.list_induct_tac), t53), t54), t55)
  let t42 = @simp.rewrite_tac(@list.List([@lists.hd(), @lists.tl(), @complexnumbers.complex_add_rid()]))
  let t41 = @simp.rewrite_tac(@list.List([poly_add(), poly_mul(), poly_cmul(), @lists.not_cons_nil()]))
  let t40 = @tactics.exists_tac(@term_syntax.parse_term("(h : Complex)"))
  let t57 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.exists_tac(@term_syntax.parse_term("(NIL : List[Complex])"))), t40), t41), t42), t56])
  let t58 = @tactics.thenl(@tactics.then_tac(@lists.list_induct_tac, @simp.rewrite_tac(@list.List([]))), t57)
  poly_linear_rem_c.set(@tactics.prove(@term_syntax.parse_term("∀ t : List[Complex], ∀ h : Complex, ∃ q : List[Complex], ∃ r : Complex, CONS(h, t) == poly_add([r], poly_mul([-(a : Complex), Cx(real_of_num(1))], q))"), t58))
}

///|
let poly_linear_rem_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_LINEAR_REM")

///|
/// `POLY_LINEAR_REM`
pub fn poly_linear_rem() -> @kernel.Thm {
  poly_linear_rem_c.get()
}

///|
/// POLY_LINEAR_DIVIDES
fn step_27() -> Unit raise {
  let t82 = @simp.rewrite_tac(@list.List([@complexnumbers.complex_add_linv()]))
  let t81 = @simp.rewrite_tac(@list.List([poly(), @complexnumbers.complex_mul_rzero(), @complexnumbers.complex_add_rid(), @complexnumbers.complex_mul_rid()]))
  let t80 = @simp.rewrite_tac(@list.List([poly()]))
  let t79 = @simp.rewrite_tac(@list.List([poly_mul_v1()]))
  let t78 = @simp.rewrite_tac(@list.List([poly()]))
  let t83 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t78), t79), t80), t81), t82), @complexnumbers.simple_complex_arith_tac)
  let t77 = @simp.rewrite_tac(@list.List([poly()]))
  let t84 = @tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t77)
  let t73 = @simp.rewrite_tac(@list.List([poly_cmul(), poly_add(), @lists.not_cons_nil(), @lists.hd(), @lists.tl(), @complexnumbers.complex_add_lid()]))
  let t74 = @list.List([@simp.rewrite_tac(@list.List([poly_cmul(), poly_add(), @lists.not_cons_nil(), @lists.hd(), @lists.tl(), @complexnumbers.complex_add_lid()])), t73])
  let t71 = @term_syntax.parse_term("(q : List[Complex])")
  let t72 = @tactics.spec_tac(@term_syntax.parse_term("(q : List[Complex])"), t71)
  let t70 = @simp.rewrite_tac(@list.List([@lists.not_cons_nil()]))
  let t75 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([poly_mul()])), t70), t72), @lists.list_induct_tac), t74)
  let t69 = @simp.rewrite_tac(@list.List([@complexnumbers.complex_add_linv()]))
  let t68 = @simp.rewrite_tac(@list.List([poly(), @complexnumbers.complex_mul_rzero(), @complexnumbers.complex_add_rid(), @complexnumbers.complex_mul_rid()]))
  let t67 = @simp.rewrite_tac(@list.List([poly_add_v1(), poly_mul_v1()]))
  let t66 = @simp.asm_rewrite_tac(@list.List([]))
  let t76 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("poly(CONS((h : Complex), (t : List[Complex])), (a : Complex)) == Cx(real_of_num(0))")), t66), t67), t68), t69), @complexnumbers.simple_complex_arith_tac), t75])
  let t65 = @tactics.subgoal_then(@term_syntax.parse_term("(r : Complex) == Cx(real_of_num(0))"), fn(x62 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s63 = @tactics.subst_all_tac(x62)
    fn(x64 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s63(x64)
    }
  })
  let t61 = @simp.asm_rewrite_tac(@list.List([]))
  let t60 = @tactics.exists_tac(@term_syntax.parse_term("(q : List[Complex])"))
  let t85 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disj2_tac, @tactics.strip_assume_tac(@bool.spec_all(poly_linear_rem()))), t60), t61), t65), t76), t84, t83])
  let t59 = @list.List([@simp.rewrite_tac(@list.List([poly()])), @tactics.all_tac])
  let t86 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @lists.list_induct_tac), t59), @tactics.eq_tac), @tactics.strip_tac), t85)
  poly_linear_divides_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Complex, ∀ p : List[Complex], (poly(p, a) == Cx(real_of_num(0))) == (p == NIL || (∃ q : List[Complex], p == poly_mul([-a, Cx(real_of_num(1))], q)))"), t86))
}

///|
let poly_linear_divides_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_LINEAR_DIVIDES")

///|
/// `POLY_LINEAR_DIVIDES`
pub fn poly_linear_divides() -> @kernel.Thm {
  poly_linear_divides_c.get()
}

///|
/// POLY_LENGTH_MUL
fn step_28() -> Unit raise {
  let t87 = @tactics.then_tac(@lists.list_induct_tac, @simp.asm_rewrite_tac(@list.List([poly_cmul(), poly_add_clauses(), @lists.length()])))
  let lemma = @tactics.prove(@term_syntax.parse_term("∀ p : List[Complex], ∀ h : Complex, ∀ k : Complex, ∀ a : Complex, LENGTH(poly_add(poly_cmul(k, p), CONS(h, poly_cmul(a, p)))) == SUC(LENGTH(p))"), t87)
  let t88 = @simp.rewrite_tac(@list.List([poly_mul(), @lists.not_cons_nil(), lemma]))
  poly_length_mul_c.set(@tactics.prove(@term_syntax.parse_term("∀ q : List[Complex], LENGTH(poly_mul([-(a : Complex), Cx(real_of_num(1))], q)) == SUC(LENGTH(q))"), t88))
}

///|
let poly_length_mul_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_LENGTH_MUL")

///|
/// `POLY_LENGTH_MUL`
pub fn poly_length_mul() -> @kernel.Thm {
  poly_length_mul_c.get()
}

///|
/// POLY_ROOTS_INDEX_LEMMA
fn step_29() -> Unit raise {
  let t161 = @simp.asm_rewrite_tac(@list.List([]))
  let t160 = @simp.rewrite_tac(@list.List([@class.not_exists_thm()]))
  let t162 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("!(∃ a : Complex, poly((p : List[Complex]), a) == Cx(real_of_num(0)))")), t160), @tactics.disch_tac), t161)
  let t157 = @simp.asm_rewrite_tac(@list.List([]))
  let t156 = @tactics.undisch_tac(@term_syntax.parse_term("(m : Num) <= (n : Num)"))
  let t155 = @simp.asm_rewrite_tac(@list.List([]))
  let t154 = @simp.asm_rewrite_tac(@list.List([]))
  let t153 = @tactics.exists_tac(@term_syntax.parse_term("(m : Num)"))
  let t152 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(m : Num)"))(@tactics.strip_assume_tac))
  let t158 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(@tactics.ante_res_then(fn(x149 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s150 = @tactics.mp_tac(x149)
    fn(x151 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s150(x151)
    }
  })), t152), t153), t154), @class.cond_cases_tac), t155), t156), t157), @int.arith_tac)
  let t148 = @simp.rewrite_tac(@list.List([poly()]))
  let t159 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x145 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x145
    let t147 = @tactics.mp_tac(th)
    @tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("SUC((n : Num))")), t147)
  }), t148), @complexnumbers.simple_complex_arith_tac), t158])
  let t144 = @tactics.disch_then(@tactics.disj_cases_then(fn(x141 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s142 = @tactics.mp_tac(x141)
    fn(x143 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s142(x143)
    }
  }))
  let t140 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Complex)"))
  let t139 = @simp.rewrite_tac(@list.List([poly_mul_v1(), @arith.le(), @complexnumbers.complex_entire()]))
  let t138 = @tactics.exists_tac(@term_syntax.parse_term("(m : Num) => if m == SUC((n : Num)) { (a : Complex) } else { (i : (Num) -> Complex)(m) }"))
  let t135 = @term_syntax.parse_term("(i : (Num) -> Complex)")
  let t137 = @tactics.disch_then((x136 : @kernel.Thm) => @tactics.x_choose_tac(t135, x136))
  let t134 = @simp.asm_rewrite_tac(@list.List([]))
  let t130 = @term_syntax.parse_term("(q : List[Complex])")
  let t133 = @tactics.disch_then(fn(x132 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x127 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s128 = @tactics.mp_tac(x127)
      fn(x129 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s128(x129)
      }
    })(((x131 : @kernel.Thm) => @bool.spec(t130, x131))(x132))
  })
  let t125 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t126 = @list.List([@simp.asm_rewrite_tac(@list.List([poly_mul_v1(), poly(), @complexnumbers.complex_mul_rzero(), @class.fun_eq_thm()])), t125])
  let t123 = @class.asm_cases_tac(@term_syntax.parse_term("poly((q : List[Complex])) == poly(NIL)"))
  let t122 = @simp.rewrite_tac(@list.List([poly_length_mul(), @nums.suc_inj()]))
  let t121 = @tactics.pop_assum(fn(x118 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s119 = @tactics.mp_tac(x118)
    fn(x120 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s119(x120)
    }
  })
  let t117 = @tactics.undisch_tac(@term_syntax.parse_term("!(poly(poly_mul([-(a : Complex), Cx(real_of_num(1))], (q : List[Complex]))) == poly(NIL))"))
  let t116 = @tactics.first_assum(fn(x115 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x113 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x108 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s109 = @tactics.undisch_tac(x108)
        fn(x110 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s109(x110)
        }
      })(((x112 : @kernel.Term) => @lib.check(fn(x111 : @kernel.Term) -> Bool raise {
        @basics.is_forall(x111)
      }, x112))(x113))
    })((fn(x114 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x114)
    })(x115))
  })
  let t107 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(q : List[Complex])"))(fn(x104 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s105 = @tactics.subst_all_tac(x104)
    fn(x106 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s105(x106)
    }
  }))
  let t103 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t102 = @tactics.disch_then(@tactics.disj_cases_then(fn(x99 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s100 = @tactics.mp_tac(x99)
    fn(x101 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s100(x101)
    }
  }))
  let t98 = @simp.gen_rewrite_tac(fn(x95 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s96 = @equal.land_conv(x95)
    fn(x97 : @kernel.Term) -> @kernel.Thm raise {
      s96(x97)
    }
  }, @list.List([poly_linear_divides()]))
  let t94 = @tactics.disch_then(@tactics.choose_then(fn(x91 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s92 = @tactics.mp_tac(x91)
    fn(x93 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s92(x93)
    }
  }))
  let t163 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("∃ a : Complex, poly((p : List[Complex]), a) == Cx(real_of_num(0))")), t94), t98), t102), t103), t107), t116), t117), t121), t122), @tactics.disch_tac), t123), t126), t133), t134), t137), t138), t139), t140), t144), t159), t162])
  let t90 = @class.asm_cases_tac(@term_syntax.parse_term("∃ a : Complex, poly((p : List[Complex]), a) == Cx(real_of_num(0))"))
  let t164 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t90), t163)
  let t89 = @meson.meson_tac(@list.List([]))
  let t165 = @tactics.thenl(@nums.induct_tac, @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@lists.length_eq_nil()])), t89), t164]))
  poly_roots_index_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ p : List[Complex], !(poly(p) == poly(NIL)) && LENGTH(p) == n → (∃ i : (Num) -> Complex, ∀ x : Complex, poly(p, x) == Cx(real_of_num(0)) → (∃ m : Num, m <= n && x == i(m)))"), t165))
}

///|
let poly_roots_index_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_ROOTS_INDEX_LEMMA")

///|
/// `POLY_ROOTS_INDEX_LEMMA`
pub fn poly_roots_index_lemma() -> @kernel.Thm {
  poly_roots_index_lemma_c.get()
}

///|
/// POLY_ROOTS_INDEX_LENGTH
fn step_30() -> Unit raise {
  let t166 = @meson.meson_tac(@list.List([poly_roots_index_lemma()]))
  poly_roots_index_length_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : List[Complex], !(poly(p) == poly(NIL)) → (∃ i : (Num) -> Complex, ∀ x : Complex, poly(p, x) == Cx(real_of_num(0)) → (∃ n : Num, n <= LENGTH(p) && x == i(n)))"), t166))
}

///|
let poly_roots_index_length_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_ROOTS_INDEX_LENGTH")

///|
/// `POLY_ROOTS_INDEX_LENGTH`
pub fn poly_roots_index_length() -> @kernel.Thm {
  poly_roots_index_length_c.get()
}

///|
/// POLY_ROOTS_FINITE_LEMMA
fn step_31() -> Unit raise {
  let t167 = @meson.meson_tac(@list.List([poly_roots_index_length(), @arith.lt_suc_le()]))
  poly_roots_finite_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : List[Complex], !(poly(p) == poly(NIL)) → (∃ N : Num, ∃ i : (Num) -> Complex, ∀ x : Complex, poly(p, x) == Cx(real_of_num(0)) → (∃ n : Num, n < N && x == i(n)))"), t167))
}

///|
let poly_roots_finite_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_ROOTS_FINITE_LEMMA")

///|
/// `POLY_ROOTS_FINITE_LEMMA`
pub fn poly_roots_finite_lemma() -> @kernel.Thm {
  poly_roots_finite_lemma_c.get()
}

///|
/// FINITE_LEMMA
fn step_32() -> Unit raise {
  let t192 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(y : Complex)"), @complexnumbers.complex_norm_pos()))
  let t191 = @tactics.repeat_tac(@tactics.gen_tac)
  let t190 = @tactics.subgoal_then(@term_syntax.parse_term("(∀ x : Complex, norm(x) < abs((a : Real)) + (norm(x) + real_of_num(1))) && (∀ x : Complex, ∀ y : Complex, norm(x) < a → norm(x) < abs(a) + (norm(y) + real_of_num(1)))"), fn(x187 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x187
    let t189 = @meson.meson_tac(@list.List([]))
    @tactics.then_tac(@tactics.mp_tac(th), t189)
  })
  let t186 = @simp.rewrite_tac(@list.List([@arith.lt()]))
  let t185 = @tactics.pop_assum(fn(x182 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s183 = @tactics.mp_tac(x182)
    fn(x184 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s183(x184)
    }
  })
  let t181 = @tactics.exists_tac(@term_syntax.parse_term("abs((a : Real)) + (norm((i : (Num) -> Complex)((N : Num))) + real_of_num(1))"))
  let t178 = @term_syntax.parse_term("(a : Real)")
  let t180 = @tactics.disch_then((x179 : @kernel.Thm) => @tactics.x_choose_tac(t178, x179))
  let t174 = @term_syntax.parse_term("(z : Complex) => (P : (Complex) -> Bool)(z) && !(z == (i : (Num) -> Complex)((N : Num)))")
  let t177 = @tactics.pop_assum(fn(x176 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x171 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s172 = @tactics.mp_tac(x171)
      fn(x173 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s172(x173)
      }
    })(((x175 : @kernel.Thm) => @bool.spec(t174, x175))(x176))
  })
  let t170 = @tactics.x_gen_tac(@term_syntax.parse_term("(P : (Complex) -> Bool)"))
  let t168 = @meson.meson_tac(@list.List([]))
  let t169 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.lt()])), t168), @tactics.all_tac])
  let t193 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.once_rewrite_tac(@list.List([@class.right_imp_exists_thm()]))), @nums.induct_tac), t169), t170), t177), t180), t181), t185), t186), t190), @tactics.conj_tac), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), t191), t192), @calc_rat.real_arith_tac)
  finite_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ i : (Num) -> Complex, ∀ N : Num, ∀ P : (Complex) -> Bool, (∀ x : Complex, P(x) → (∃ n : Num, n < N && x == i(n))) → (∃ a : Real, ∀ x : Complex, P(x) → norm(x) < a)"), t193))
}

///|
let finite_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FINITE_LEMMA")

///|
/// `FINITE_LEMMA`
pub fn finite_lemma() -> @kernel.Thm {
  finite_lemma_c.get()
}

///|
/// POLY_ROOTS_FINITE
fn step_33() -> Unit raise {
  let t202 = @meson.meson_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("!(abs((x : Real)) < x)")), @complexnumbers.complex_norm_cx()]))
  let t201 = @simp.rewrite_tac(@list.List([]))
  let t197 = @term_syntax.parse_term("(x : Complex) => poly((p : List[Complex]), x) == Cx(real_of_num(0))")
  let t198 = @term_syntax.parse_term("(N : Num)")
  let t199 = @bool.specl(@list.List([@term_syntax.parse_term("(i : (Num) -> Complex)"), t198, t197]), finite_lemma())
  let t196 = @term_syntax.parse_term("(N : Num)")
  let t200 = @tactics.mp_tac(@bool.genl(@list.List([@term_syntax.parse_term("(i : (Num) -> Complex)"), t196]), t199))
  let t195 = @simp.rewrite_tac(@list.List([@class.fun_eq_thm(), @theorems.left_imp_exists_thm(), @class.not_forall_thm(), poly()]))
  let t194 = @simp.rewrite_tac(@list.List([poly_roots_finite_lemma()]))
  let t203 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.eq_tac), t194), t195), t200), t201), t202)
  poly_roots_finite_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : List[Complex], !(poly(p) == poly(NIL)) == (∃ N : Num, ∃ i : (Num) -> Complex, ∀ x : Complex, poly(p, x) == Cx(real_of_num(0)) → (∃ n : Num, n < N && x == i(n)))"), t203))
}

///|
let poly_roots_finite_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_ROOTS_FINITE")

///|
/// `POLY_ROOTS_FINITE`
pub fn poly_roots_finite() -> @kernel.Thm {
  poly_roots_finite_c.get()
}

///|
/// POLY_ENTIRE_LEMMA
fn step_34() -> Unit raise {
  let t229 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((m : Num) + (n : Num) < m)"))]))
  let t228 = @simp.asm_rewrite_tac(@list.List([@arith.lt_add_lcancel()]))
  let t230 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(N1 : Num) + (n : Num)")), t228), t229), @tactics.ap_term_tac), @int.arith_tac)
  let t227 = @tactics.first_assum(fn(x226 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x223 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s224 = @tactics.mp_tac(x223)
      fn(x225 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s224(x225)
      }
    })(@bool.conjunct1(x226))
  })
  let t222 = @simp.asm_rewrite_tac(@list.List([]))
  let t231 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(n : Num)")), t222), t227), @int.arith_tac), t230])
  let t219 = @term_syntax.parse_term("(n : Num)")
  let t221 = @tactics.disch_then(@tactics.disj_cases_then(@tactics.ante_res_then((x220 : @kernel.Thm) => @tactics.x_choose_tac(t219, x220))))
  let t218 = @simp.rewrite_tac(@list.List([@complexnumbers.complex_entire(), poly_mul_v1()]))
  let t217 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Complex)"))
  let t216 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => if n < (N1 : Num) { (i1 : (Num) -> Complex)(n) } else { (i2 : (Num) -> Complex)(n - N1) }"))
  let t215 = @tactics.exists_tac(@term_syntax.parse_term("(N1 : Num) + (N2 : Num)"))
  let t212 = @term_syntax.parse_term("(i1 : (Num) -> Complex)")
  let t214 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(N1 : Num)"))((x213 : @kernel.Thm) => @tactics.x_choose_tac(t212, x213)))
  let t209 = @term_syntax.parse_term("(i2 : (Num) -> Complex)")
  let t211 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(N2 : Num)"))((x210 : @kernel.Thm) => @tactics.x_choose_tac(t209, x210)))
  let t208 = @tactics.disch_then(@tactics.conjuncts_then(fn(x205 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s206 = @tactics.mp_tac(x205)
    fn(x207 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s206(x207)
    }
  }))
  let t204 = @simp.rewrite_tac(@list.List([poly_roots_finite()]))
  let t232 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t204), t208), t211), t214), t215), t216), t217), t218), t221), t231)
  poly_entire_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : List[Complex], ∀ q : List[Complex], !(poly(p) == poly(NIL)) && !(poly(q) == poly(NIL)) → !(poly(poly_mul(p, q)) == poly(NIL))"), t232))
}

///|
let poly_entire_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_ENTIRE_LEMMA")

///|
/// `POLY_ENTIRE_LEMMA`
pub fn poly_entire_lemma() -> @kernel.Thm {
  poly_entire_lemma_c.get()
}

///|
/// POLY_ENTIRE
fn step_35() -> Unit raise {
  let t233 = @simp.asm_rewrite_tac(@list.List([@complexnumbers.complex_mul_rzero(), @complexnumbers.complex_mul_lzero(), poly()]))
  let t234 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.fun_eq_thm(), poly_mul_v1()])), @tactics.strip_tac), t233)
  let t235 = @list.List([@meson.meson_tac(@list.List([poly_entire_lemma()])), t234])
  let t236 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.eq_tac), t235)
  poly_entire_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : List[Complex], ∀ q : List[Complex], (poly(poly_mul(p, q)) == poly(NIL)) == (poly(p) == poly(NIL) || poly(q) == poly(NIL))"), t236))
}

///|
let poly_entire_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_ENTIRE")

///|
/// `POLY_ENTIRE`
pub fn poly_entire() -> @kernel.Thm {
  poly_entire_c.get()
}

///|
/// POLY_MUL_LCANCEL
fn step_36() -> Unit raise {
  let t237 = @simp.rewrite_tac(@list.List([simple_complex_arith(@term_syntax.parse_term("((p : Complex) + -(q : Complex) == Cx(real_of_num(0))) == (p == q)"))]))
  let t238 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@class.fun_eq_thm(), poly_add_v1(), poly_neg_v1(), poly()])), t237)
  let lemma1 = @tactics.prove(@term_syntax.parse_term("∀ p : List[Complex], ∀ q : List[Complex], (poly(poly_add(p, poly_neg(q))) == poly(NIL)) == (poly(p) == poly(q))"), t238)
  let t239 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@class.fun_eq_thm(), poly_add_v1(), poly_neg_v1(), poly_mul_v1()])), @complexnumbers.simple_complex_arith_tac)
  let lemma2 = @tactics.prove(@term_syntax.parse_term("∀ p : List[Complex], ∀ q : List[Complex], ∀ r : List[Complex], poly(poly_add(poly_mul(p, q), poly_neg(poly_mul(p, r)))) == poly(poly_mul(p, poly_add(q, poly_neg(r))))"), t239)
  let t241 = @simp.rewrite_tac(@list.List([lemma1]))
  let t240 = @simp.rewrite_tac(@list.List([lemma2, poly_entire()]))
  let t242 = @tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(lemma1)])), t240), t241)
  poly_mul_lcancel_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : List[Complex], ∀ q : List[Complex], ∀ r : List[Complex], (poly(poly_mul(p, q)) == poly(poly_mul(p, r))) == (poly(p) == poly(NIL) || poly(q) == poly(r))"), t242))
}

///|
let poly_mul_lcancel_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_MUL_LCANCEL")

///|
/// `POLY_MUL_LCANCEL`
pub fn poly_mul_lcancel() -> @kernel.Thm {
  poly_mul_lcancel_c.get()
}

///|
/// POLY_EXP_EQ_0
fn step_37() -> Unit raise {
  let t249 = @tactics.conv_tac(@class.taut)
  let t248 = @simp.asm_rewrite_tac(@list.List([poly_mul_v1(), poly(), @complexnumbers.complex_entire()]))
  let t247 = @simp.rewrite_tac(@list.List([poly_exp(), poly(), @complexnumbers.complex_mul_rzero(), @complexnumbers.complex_add_rid(), @complexnumbers.cx_inj(), @realax.real_of_num_eq(), @calc_num.arith(), @nums.not_suc()]))
  let t245 = @term_syntax.parse_term("(n : Num)")
  let t246 = @tactics.spec_tac(@term_syntax.parse_term("(n : Num)"), t245)
  let t244 = @simp.rewrite_tac(@list.List([@theorems.left_and_forall_thm()]))
  let t243 = @simp.rewrite_tac(@list.List([@class.fun_eq_thm(), poly()]))
  let t250 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t243), t244), @tactics.ap_term_tac), @tactics.abs_tac), t246), @nums.induct_tac), t247), t248), t249)
  poly_exp_eq_0_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : List[Complex], ∀ n : Num, (poly(poly_exp(p, n)) == poly(NIL)) == (poly(p) == poly(NIL) && !(n == 0))"), t250))
}

///|
let poly_exp_eq_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_EXP_EQ_0")

///|
/// `POLY_EXP_EQ_0`
pub fn poly_exp_eq_0() -> @kernel.Thm {
  poly_exp_eq_0_c.get()
}

///|
/// POLY_PRIME_EQ_0
fn step_38() -> Unit raise {
  let t254 = @term_syntax.parse_term("Cx(real_of_num(1)) - (a : Complex)")
  let t257 = @tactics.disch_then(fn(x256 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x251 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s252 = @tactics.mp_tac(x251)
      fn(x253 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s252(x253)
      }
    })(((x255 : @kernel.Thm) => @bool.spec(t254, x255))(x256))
  })
  let t258 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@class.fun_eq_thm(), poly()]))), t257), @complexnumbers.simple_complex_arith_tac)
  poly_prime_eq_0_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Complex, !(poly([a, Cx(real_of_num(1))]) == poly(NIL))"), t258))
}

///|
let poly_prime_eq_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_PRIME_EQ_0")

///|
/// `POLY_PRIME_EQ_0`
pub fn poly_prime_eq_0() -> @kernel.Thm {
  poly_prime_eq_0_c.get()
}

///|
/// POLY_EXP_PRIME_EQ_0
fn step_39() -> Unit raise {
  let t259 = @meson.meson_tac(@list.List([poly_exp_eq_0(), poly_prime_eq_0()]))
  poly_exp_prime_eq_0_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Complex, ∀ n : Num, !(poly(poly_exp([a, Cx(real_of_num(1))], n)) == poly(NIL))"), t259))
}

///|
let poly_exp_prime_eq_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_EXP_PRIME_EQ_0")

///|
/// `POLY_EXP_PRIME_EQ_0`
pub fn poly_exp_prime_eq_0() -> @kernel.Thm {
  poly_exp_prime_eq_0_c.get()
}

///|
/// POLY_ZERO_LEMMA
fn step_40() -> Unit raise {
  let lemma = @simp.rewrite_rule(@list.List([@class.fun_eq_thm(), poly()]))(poly_roots_finite())
  let t305 = @simp.rewrite_tac(@list.List([@complexnumbers.complex_norm_cx()]))
  let t303 = @drule.match_mp(@kernel.assume_rule(@term_syntax.parse_term("∀ x : Complex, poly((t : List[Complex]), x) == Cx(real_of_num(0)) → norm(x) < (a : Real)")))
  let t306 = @tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x304 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x300 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s301 = @tactics.mp_tac(x300)
      fn(x302 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s301(x302)
      }
    })(t303(x304))
  }), t305), @calc_rat.real_arith_tac)
  let t307 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@complexnumbers.cx_inj()])), @calc_rat.real_arith_tac), t306])
  let t299 = @simp.rewrite_tac(@list.List([@complexnumbers.complex_entire(), @class.de_morgan_thm()]))
  let t295 = @term_syntax.parse_term("Cx(abs((a : Real)) + real_of_num(1))")
  let t298 = @tactics.disch_then(fn(x297 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x292 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s293 = @tactics.mp_tac(x292)
      fn(x294 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s293(x294)
      }
    })(((x296 : @kernel.Thm) => @bool.spec(t295, x296))(x297))
  })
  let t289 = @term_syntax.parse_term("(a : Real)")
  let t291 = @tactics.disch_then((x290 : @kernel.Thm) => @tactics.x_choose_tac(t289, x290))
  let t288 = @simp.asm_rewrite_tac(@list.List([]))
  let t285 = @term_syntax.parse_term("(x : Complex) => poly((t : List[Complex]), x) == Cx(real_of_num(0))")
  let t286 = @term_syntax.parse_term("(N : Num)")
  let t287 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(i : (Num) -> Complex)"), t286, t285]), finite_lemma()))
  let t282 = @term_syntax.parse_term("(i : (Num) -> Complex)")
  let t284 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(N : Num)"))((x283 : @kernel.Thm) => @tactics.x_choose_tac(t282, x283)))
  let t279 = @simp.rewrite_rule(@list.List([lemma]))
  let t281 = @tactics.disch_then(fn(x280 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x276 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s277 = @tactics.mp_tac(x276)
      fn(x278 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s277(x278)
      }
    })(t279(x280))
  })
  let t275 = @tactics.conv_tac(@class.contrapos_conv)
  let t272 = @tactics.pop_assum(fn(x269 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s270 = @tactics.mp_tac(x269)
    fn(x271 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s270(x271)
    }
  })
  let t266 = @term_syntax.parse_term("Cx(real_of_num(0))")
  let t273 = @tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x268 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x263 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s264 = @tactics.mp_tac(x263)
      fn(x265 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s264(x265)
      }
    })(((x267 : @kernel.Thm) => @bool.spec(t266, x267))(x268))
  }), t272), @complexnumbers.simple_complex_arith_tac)
  let t274 = @list.List([@simp.rewrite_tac(@list.List([@complexnumbers.complex_add_lid()])), t273])
  let t262 = @simp.asm_rewrite_tac(@list.List([]))
  let t261 = @class.asm_cases_tac(@term_syntax.parse_term("(h : Complex) == Cx(real_of_num(0))"))
  let t260 = @simp.rewrite_tac(@list.List([@class.fun_eq_thm(), poly()]))
  let t308 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t260), t261), t262), t274), t275), t281), t284), t287), t288), t291), t298), t299), @tactics.conj_tac), t307)
  poly_zero_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ h : Complex, ∀ t : List[Complex], poly(CONS(h, t)) == poly(NIL) → h == Cx(real_of_num(0)) && poly(t) == poly(NIL)"), t308))
}

///|
let poly_zero_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_ZERO_LEMMA")

///|
/// `POLY_ZERO_LEMMA`
pub fn poly_zero_lemma() -> @kernel.Thm {
  poly_zero_lemma_c.get()
}

///|
/// POLY_ZERO
fn step_41() -> Unit raise {
  let t319 = @simp.asm_rewrite_tac(@list.List([@class.fun_eq_thm(), poly()]))
  let t320 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.pop_assum(fn(x318 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x315 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s316 = @tactics.subst1_tac(x315)
      fn(x317 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s316(x317)
      }
    })(@equal.sym(x318))
  }), @tactics.strip_tac), t319), @complexnumbers.simple_complex_arith_tac)
  let t314 = @simp.asm_rewrite_tac(@list.List([]))
  let t312 = @drule.match_mp(poly_zero_lemma())
  let t321 = @list.List([@tactics.then_tac(@tactics.disch_then(fn(x313 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x309 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s310 = @tactics.mp_tac(x309)
      fn(x311 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s310(x311)
      }
    })(t312(x313))
  }), t314), t320])
  let t322 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@lists.list_induct_tac, @simp.asm_rewrite_tac(@list.List([@lists.all()]))), @tactics.eq_tac), t321)
  poly_zero_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : List[Complex], (poly(p) == poly(NIL)) == ALL((c : Complex) => c == Cx(real_of_num(0)), p)"), t322))
}

///|
let poly_zero_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_ZERO")

///|
/// `POLY_ZERO`
pub fn poly_zero() -> @kernel.Thm {
  poly_zero_c.get()
}

///|
/// divides
fn step_42() -> Unit raise {
  divides_c.set(@pair.new_definition(@term_syntax.parse_term("(poly_divides : (List[Complex], List[Complex]) -> Bool)((p1 : List[Complex]), (p2 : List[Complex])) == (∃ q : List[Complex], poly(p2) == poly(poly_mul(p1, q)))")))
}

///|
let divides_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("divides")

///|
/// `divides`
pub fn divides() -> @kernel.Thm {
  divides_c.get()
}

///|
/// POLY_PRIMES
fn step_43() -> Unit raise {
  let t356 = @simp.rewrite_tac(@list.List([poly_mul_v1()]))
  let t354 = @tactics.exists_tac(@term_syntax.parse_term("poly_mul((p : List[Complex]), (s : List[Complex]))"))
  let t355 = @list.List([@tactics.exists_tac(@term_syntax.parse_term("poly_mul((s : List[Complex]), (q : List[Complex]))")), t354])
  let t353 = @simp.asm_rewrite_tac(@list.List([]))
  let t351 = @term_syntax.parse_term("(s : List[Complex])")
  let t357 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.disch_then(@tactics.disj_cases_then((x352 : @kernel.Thm) => @tactics.x_choose_tac(t351, x352))), t353), t355), @tactics.gen_tac), t356), @complexnumbers.simple_complex_arith_tac)
  let t347 = @simp.rewrite_tac(@list.List([poly_mul_v1(), poly()]))
  let t348 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(s : List[Complex])")), @tactics.gen_tac), t347), @complexnumbers.simple_complex_arith_tac)
  let t346 = @simp.rewrite_tac(@list.List([poly(), @complexnumbers.complex_mul_rzero()]))
  let t349 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(NIL : List[Complex])")), t346), t348])
  let t345 = @tactics.disch_then(@tactics.disj_cases_then2(fn(x339 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s340 = @tactics.subst_all_tac(x339)
    fn(x341 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s340(x341)
    }
  }, @tactics.x_choose_then(@term_syntax.parse_term("(s : List[Complex])"))(fn(x342 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s343 = @tactics.subst_all_tac(x342)
    fn(x344 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s343(x344)
    }
  })))
  let t338 = @simp.rewrite_tac(@list.List([@complexnumbers.complex_neg_neg()]))
  let t336 = @simp.rewrite_rule(@list.List([poly_linear_divides()]))
  let t350 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.pop_assum(fn(x337 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x333 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s334 = @tactics.mp_tac(x333)
      fn(x335 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s334(x335)
      }
    })(t336(x337))
  }), t338), t345), t349)
  let t332 = @tactics.disch_then(@tactics.disj_cases_tac)
  let t331 = @simp.rewrite_tac(@list.List([@complexnumbers.complex_entire(), @equal.gsym(@complexnumbers.complex_sub()), @complexnumbers.complex_sub_refl(), @complexnumbers.complex_mul_lzero()]))
  let t328 = @term_syntax.parse_term("-(a : Complex)")
  let t358 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(r : List[Complex])"))(fn(x330 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x325 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s326 = @tactics.mp_tac(x325)
      fn(x327 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s326(x327)
      }
    })(((x329 : @kernel.Thm) => @bool.spec(t328, x329))(x330))
  })), t331), t332), @list.List([@tactics.disj1_tac, @tactics.disj2_tac])), t350), t357])
  let t324 = @simp.rewrite_tac(@list.List([@complexnumbers.complex_mul_rzero(), @complexnumbers.complex_add_rid(), @complexnumbers.complex_mul_rid()]))
  let t323 = @simp.rewrite_tac(@list.List([divides(), poly_mul_v1(), @class.fun_eq_thm(), poly()]))
  let t359 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t323), t324), @tactics.eq_tac), t358)
  poly_primes_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Complex, ∀ p : List[Complex], ∀ q : List[Complex], poly_divides([a, Cx(real_of_num(1))], poly_mul(p, q)) == (poly_divides([a, Cx(real_of_num(1))], p) || poly_divides([a, Cx(real_of_num(1))], q))"), t359))
}

///|
let poly_primes_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_PRIMES")

///|
/// `POLY_PRIMES`
pub fn poly_primes() -> @kernel.Thm {
  poly_primes_c.get()
}

///|
/// POLY_DIVIDES_REFL
fn step_44() -> Unit raise {
  let t361 = @simp.rewrite_tac(@list.List([@class.fun_eq_thm(), poly_mul_v1(), poly()]))
  let t360 = @tactics.exists_tac(@term_syntax.parse_term("[Cx(real_of_num(1))]"))
  let t362 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([divides()]))), t360), t361), @complexnumbers.simple_complex_arith_tac)
  poly_divides_refl_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : List[Complex], poly_divides(p, p)"), t362))
}

///|
let poly_divides_refl_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_DIVIDES_REFL")

///|
/// `POLY_DIVIDES_REFL`
pub fn poly_divides_refl() -> @kernel.Thm {
  poly_divides_refl_c.get()
}

///|
/// POLY_DIVIDES_TRANS
fn step_45() -> Unit raise {
  let t377 = @simp.asm_rewrite_tac(@list.List([@class.fun_eq_thm(), poly_mul_v1(), @complexnumbers.complex_mul_assoc()]))
  let t376 = @tactics.exists_tac(@term_syntax.parse_term("poly_mul((t : List[Complex]), (s : List[Complex]))"))
  let t375 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(t : List[Complex])"))(fn(x372 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s373 = @tactics.assume_tac(x372)
    fn(x374 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s373(x374)
    }
  }))
  let t371 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(s : List[Complex])"))(fn(x368 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s369 = @tactics.assume_tac(x368)
    fn(x370 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s369(x370)
    }
  }))
  let t367 = @tactics.disch_then(@tactics.conjuncts_then(fn(x364 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s365 = @tactics.mp_tac(x364)
    fn(x366 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s365(x366)
    }
  }))
  let t363 = @simp.rewrite_tac(@list.List([divides()]))
  let t378 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t363), t367), t371), t375), t376), t377)
  poly_divides_trans_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : List[Complex], ∀ q : List[Complex], ∀ r : List[Complex], poly_divides(p, q) && poly_divides(q, r) → poly_divides(p, r)"), t378))
}

///|
let poly_divides_trans_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_DIVIDES_TRANS")

///|
/// `POLY_DIVIDES_TRANS`
pub fn poly_divides_trans() -> @kernel.Thm {
  poly_divides_trans_c.get()
}

///|
/// POLY_DIVIDES_EXP
fn step_46() -> Unit raise {
  let t392 = @simp.rewrite_tac(@list.List([poly_exp(), @class.fun_eq_thm(), poly_mul_v1()]))
  let t391 = @tactics.exists_tac(@term_syntax.parse_term("(p : List[Complex])"))
  let t390 = @simp.rewrite_tac(@list.List([divides()]))
  let t389 = @simp.asm_rewrite_tac(@list.List([]))
  let t388 = @tactics.exists_tac(@term_syntax.parse_term("poly_exp((p : List[Complex]), (m : Num) + (d : Num))"))
  let t387 = @tactics.match_mp_tac(poly_divides_trans())
  let t386 = @simp.rewrite_tac(@list.List([@arith.add_clauses(), poly_divides_refl()]))
  let t384 = @term_syntax.parse_term("(d : Num)")
  let t385 = @tactics.spec_tac(@term_syntax.parse_term("(d : Num)"), t384)
  let t383 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(d : Num)"))(fn(x380 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s381 = @tactics.subst1_tac(x380)
    fn(x382 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s381(x382)
    }
  }))
  let t379 = @simp.rewrite_tac(@list.List([@arith.le_exists()]))
  let t393 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t379), t383), t385), @nums.induct_tac), t386), t387), t388), t389), t390), t391), t392), @complexnumbers.simple_complex_arith_tac)
  poly_divides_exp_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : List[Complex], ∀ m : Num, ∀ n : Num, m <= n → poly_divides(poly_exp(p, m), poly_exp(p, n))"), t393))
}

///|
let poly_divides_exp_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_DIVIDES_EXP")

///|
/// `POLY_DIVIDES_EXP`
pub fn poly_divides_exp() -> @kernel.Thm {
  poly_divides_exp_c.get()
}

///|
/// POLY_EXP_DIVIDES
fn step_47() -> Unit raise {
  let t394 = @meson.meson_tac(@list.List([poly_divides_trans(), poly_divides_exp()]))
  poly_exp_divides_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : List[Complex], ∀ q : List[Complex], ∀ m : Num, ∀ n : Num, poly_divides(poly_exp(p, n), q) && m <= n → poly_divides(poly_exp(p, m), q)"), t394))
}

///|
let poly_exp_divides_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_EXP_DIVIDES")

///|
/// `POLY_EXP_DIVIDES`
pub fn poly_exp_divides() -> @kernel.Thm {
  poly_exp_divides_c.get()
}

///|
/// POLY_DIVIDES_ADD
fn step_48() -> Unit raise {
  let t409 = @simp.asm_rewrite_tac(@list.List([@class.fun_eq_thm(), poly_add_v1(), poly_mul_v1()]))
  let t408 = @tactics.exists_tac(@term_syntax.parse_term("poly_add((t : List[Complex]), (s : List[Complex]))"))
  let t407 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(t : List[Complex])"))(fn(x404 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s405 = @tactics.assume_tac(x404)
    fn(x406 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s405(x406)
    }
  }))
  let t403 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(s : List[Complex])"))(fn(x400 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s401 = @tactics.assume_tac(x400)
    fn(x402 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s401(x402)
    }
  }))
  let t399 = @tactics.disch_then(@tactics.conjuncts_then(fn(x396 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s397 = @tactics.mp_tac(x396)
    fn(x398 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s397(x398)
    }
  }))
  let t395 = @simp.rewrite_tac(@list.List([divides()]))
  let t410 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t395), t399), t403), t407), t408), t409), @complexnumbers.simple_complex_arith_tac)
  poly_divides_add_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : List[Complex], ∀ q : List[Complex], ∀ r : List[Complex], poly_divides(p, q) && poly_divides(p, r) → poly_divides(p, poly_add(q, r))"), t410))
}

///|
let poly_divides_add_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_DIVIDES_ADD")

///|
/// `POLY_DIVIDES_ADD`
pub fn poly_divides_add() -> @kernel.Thm {
  poly_divides_add_c.get()
}

///|
/// POLY_DIVIDES_SUB
fn step_49() -> Unit raise {
  let t435 = @simp.asm_rewrite_tac(@list.List([]))
  let t434 = @simp.rewrite_tac(@list.List([@complexnumbers.complex_add_ldistrib(), @complexnumbers.complex_mul_rneg()]))
  let t433 = @tactics.disch_then(fn(x432 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.strip_assume_tac(@equal.gsym(x432))
  })
  let t431 = @simp.rewrite_tac(@list.List([@class.fun_eq_thm(), poly_add_v1(), poly_mul_v1(), poly_neg_v1()]))
  let t430 = @tactics.pop_assum_list(fn(x429 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x425 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s426 = @tactics.mp_tac(x425)
      fn(x427 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s426(x427)
      }
    })(((x428 : @list.List[@kernel.Thm]) => @lib.end_itlist(@bool.conj, x428))(x429))
  })
  let t424 = @tactics.exists_tac(@term_syntax.parse_term("poly_add((s : List[Complex]), poly_neg((t : List[Complex])))"))
  let t423 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(t : List[Complex])"))(fn(x420 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s421 = @tactics.assume_tac(x420)
    fn(x422 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s421(x422)
    }
  }))
  let t419 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(s : List[Complex])"))(fn(x416 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s417 = @tactics.assume_tac(x416)
    fn(x418 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s417(x418)
    }
  }))
  let t415 = @tactics.disch_then(@tactics.conjuncts_then(fn(x412 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s413 = @tactics.mp_tac(x412)
    fn(x414 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s413(x414)
    }
  }))
  let t411 = @simp.rewrite_tac(@list.List([divides()]))
  let t436 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t411), t415), t419), t423), t424), t430), t431), t433), t434), t435), @complexnumbers.simple_complex_arith_tac)
  poly_divides_sub_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : List[Complex], ∀ q : List[Complex], ∀ r : List[Complex], poly_divides(p, q) && poly_divides(p, poly_add(q, r)) → poly_divides(p, r)"), t436))
}

///|
let poly_divides_sub_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_DIVIDES_SUB")

///|
/// `POLY_DIVIDES_SUB`
pub fn poly_divides_sub() -> @kernel.Thm {
  poly_divides_sub_c.get()
}

///|
/// POLY_DIVIDES_SUB2
fn step_50() -> Unit raise {
  let t450 = @term_syntax.parse_term("(x : Complex)")
  let t453 = @tactics.pop_assum(fn(x452 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x447 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s448 = @tactics.mp_tac(x447)
      fn(x449 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s448(x449)
      }
    })(((x451 : @kernel.Thm) => @bool.spec(t450, x451))(x452))
  })
  let t446 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Complex)"))
  let t445 = @tactics.exists_tac(@term_syntax.parse_term("(s : List[Complex])"))
  let t442 = @term_syntax.parse_term("(s : List[Complex])")
  let t444 = @tactics.disch_then((x443 : @kernel.Thm) => @tactics.x_choose_tac(t442, x443))
  let t441 = @simp.rewrite_tac(@list.List([divides(), poly_add_v1(), @class.fun_eq_thm(), poly_mul_v1()]))
  let t440 = @tactics.undisch_tac(@term_syntax.parse_term("poly_divides((p : List[Complex]), poly_add((q : List[Complex]), (r : List[Complex])))"))
  let t439 = @simp.asm_rewrite_tac(@list.List([]))
  let t438 = @tactics.exists_tac(@term_syntax.parse_term("(r : List[Complex])"))
  let t437 = @tactics.match_mp_tac(poly_divides_sub())
  let t454 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t437), t438), t439), t440), t441), t444), t445), t446), t453), @complexnumbers.simple_complex_arith_tac)
  poly_divides_sub2_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : List[Complex], ∀ q : List[Complex], ∀ r : List[Complex], poly_divides(p, r) && poly_divides(p, poly_add(q, r)) → poly_divides(p, q)"), t454))
}

///|
let poly_divides_sub2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_DIVIDES_SUB2")

///|
/// `POLY_DIVIDES_SUB2`
pub fn poly_divides_sub2() -> @kernel.Thm {
  poly_divides_sub2_c.get()
}

///|
/// POLY_DIVIDES_ZERO
fn step_51() -> Unit raise {
  let t457 = @simp.asm_rewrite_tac(@list.List([@class.fun_eq_thm(), poly_mul_v1(), poly(), @complexnumbers.complex_mul_rzero()]))
  let t456 = @tactics.exists_tac(@term_syntax.parse_term("(NIL : List[Complex])"))
  let t455 = @simp.rewrite_tac(@list.List([divides()]))
  let t458 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t455), t456), t457)
  poly_divides_zero_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : List[Complex], ∀ q : List[Complex], poly(p) == poly(NIL) → poly_divides(q, p)"), t458))
}

///|
let poly_divides_zero_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_DIVIDES_ZERO")

///|
/// `POLY_DIVIDES_ZERO`
pub fn poly_divides_zero() -> @kernel.Thm {
  poly_divides_zero_c.get()
}

///|
/// POLY_ORDER_EXISTS
fn step_52() -> Unit raise {
  let t542 = @simp.rewrite_tac(@list.List([]))
  let t543 = @tactics.then_tac(@tactics.disch_then(@tactics.ante_res_then(fn(x539 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s540 = @tactics.mp_tac(x539)
    fn(x541 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s540(x541)
    }
  })), t542)
  let t538 = @simp.rewrite_tac(@list.List([poly()]))
  let t534 = @term_syntax.parse_term("(a : Complex) + Cx(real_of_num(1))")
  let t537 = @tactics.disch_then(fn(x536 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x531 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s532 = @tactics.mp_tac(x531)
      fn(x533 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s532(x533)
      }
    })(((x535 : @kernel.Thm) => @bool.spec(t534, x535))(x536))
  })
  let t544 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.fun_eq_thm()])), t537), t538), @complexnumbers.simple_complex_arith_tac), t543])
  let t530 = @simp.rewrite_tac(@list.List([@class.de_morgan_thm()]))
  let t529 = @simp.rewrite_tac(@list.List([@equal.gsym(poly_mul_assoc()), poly_mul_lcancel()]))
  let t528 = @simp.once_rewrite_tac(@list.List([poly_exp()]))
  let t527 = @simp.once_asm_rewrite_tac(@list.List([]))
  let t545 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([])), t527), t528), t529), t530), @tactics.conj_tac), t544)
  let t526 = @simp.rewrite_tac(@list.List([poly(), poly_exp(), poly_mul_v1()]))
  let t525 = @tactics.disch_then(fn(x522 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s523 = @tactics.subst1_tac(x522)
    fn(x524 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s523(x524)
    }
  })
  let t521 = @simp.rewrite_tac(@list.List([]))
  let t520 = @tactics.conv_tac(@class.contrapos_conv)
  let t546 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("!(poly((s : List[Complex]), (a : Complex)) == Cx(real_of_num(0)))")), t520), t521), t525), t526), @complexnumbers.simple_complex_arith_tac), t545])
  let t519 = @simp.asm_rewrite_tac(@list.List([]))
  let t517 = @term_syntax.parse_term("(n : Num)")
  let t518 = @tactics.spec_tac(@term_syntax.parse_term("(n : Num)"), t517)
  let t547 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(r : List[Complex])"))(fn(x514 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s515 = @tactics.mp_tac(x514)
    fn(x516 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s515(x516)
    }
  })), t518), @nums.induct_tac), t519), t546)
  let t513 = @simp.asm_rewrite_tac(@list.List([poly_exp(), @class.fun_eq_thm(), poly_mul_v1(), poly()]))
  let t511 = @term_syntax.parse_term("(n : Num)")
  let t512 = @tactics.spec_tac(@term_syntax.parse_term("(n : Num)"), t511)
  let t548 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(s : List[Complex])")), t512), @nums.induct_tac), t513), @complexnumbers.simple_complex_arith_tac), t547])
  let t510 = @simp.rewrite_tac(@list.List([divides()]))
  let t509 = @simp.asm_rewrite_tac(@list.List([]))
  let t508 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num)"))
  let t506 = @tactics.x_choose_then(@term_syntax.parse_term("(s : List[Complex])"))(@tactics.strip_assume_tac)
  let t507 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(n : Num)"))(t506))
  let t505 = @tactics.disch_then(@tactics.ante_res_then(fn(x502 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s503 = @tactics.mp_tac(x502)
    fn(x504 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s503(x504)
    }
  }))
  let t549 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.repeat_tac(@tactics.gen_tac)), t505), t507), t508), t509), t510), @tactics.conj_tac), t548)
  let t499 = @simp.asm_rewrite_tac(@list.List([]))
  let t498 = @tactics.exists_tac(@term_syntax.parse_term("(p : List[Complex])"))
  let t500 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @tactics.exists_tac(@term_syntax.parse_term("0"))), t498), t499)
  let t497 = @simp.asm_rewrite_tac(@list.List([]))
  let t496 = @tactics.exists_tac(@term_syntax.parse_term("(s : List[Complex])"))
  let t495 = @tactics.exists_tac(@term_syntax.parse_term("SUC((n : Num))"))
  let t493 = @tactics.x_choose_then(@term_syntax.parse_term("(s : List[Complex])"))(@tactics.strip_assume_tac)
  let t494 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(n : Num)"))(t493))
  let t492 = @simp.asm_rewrite_tac(@list.List([]))
  let t491 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([poly_length_mul(), poly_entire(), @class.de_morgan_thm(), @nums.suc_inj()])))
  let t487 = @term_syntax.parse_term("(q : List[Complex])")
  let t490 = @tactics.disch_then(fn(x489 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x484 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s485 = @tactics.mp_tac(x484)
      fn(x486 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s485(x486)
      }
    })(((x488 : @kernel.Thm) => @bool.spec(t487, x488))(x489))
  })
  let t483 = @tactics.undisch_tac(@term_syntax.parse_term("∀ p : List[Complex], LENGTH(p) == (d : Num) && !(poly(p) == poly(NIL)) → (∃ n : Num, ∃ q : List[Complex], p == (mulexp : (Num, List[Complex], List[Complex]) -> List[Complex])(n, [-(a : Complex), Cx(real_of_num(1))], q) && !(poly(q, a) == Cx(real_of_num(0))))"))
  let t482 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(q : List[Complex])"))(fn(x479 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s480 = @tactics.subst_all_tac(x479)
    fn(x481 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s480(x481)
    }
  }))
  let t478 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t477 = @tactics.disch_then(@tactics.disj_cases_then(fn(x474 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s475 = @tactics.mp_tac(x474)
    fn(x476 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s475(x476)
    }
  }))
  let t471 = @simp.rewrite_rule(@list.List([poly_linear_divides()]))
  let t473 = @tactics.disch_then(fn(x472 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x468 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s469 = @tactics.mp_tac(x468)
      fn(x470 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s469(x470)
      }
    })(t471(x472))
  })
  let t501 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @tactics.undisch_tac(@term_syntax.parse_term("poly((p : List[Complex]), (a : Complex)) == Cx(real_of_num(0))"))), t473), t477), t478), t482), t483), t490), t491), t492), t494), t495), t496), t497), t500])
  let t467 = @class.asm_cases_tac(@term_syntax.parse_term("poly((p : List[Complex]), (a : Complex)) == Cx(real_of_num(0))"))
  let t466 = @tactics.x_gen_tac(@term_syntax.parse_term("(p : List[Complex])"))
  let t465 = @meson.meson_tac(@list.List([]))
  let t550 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@nums.induct_tac, @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@lists.length_eq_nil()])), t465), @tactics.all_tac])), t466), t467), t501), t549])
  let t464 = @tactics.subgoal_then(@term_syntax.parse_term("∀ d : Num, ∀ p : List[Complex], LENGTH(p) == d && !(poly(p) == poly(NIL)) → (∃ n : Num, ∃ q : List[Complex], p == (mulexp : (Num, List[Complex], List[Complex]) -> List[Complex])(n, [-(a : Complex), Cx(real_of_num(1))], q) && !(poly(q, a) == Cx(real_of_num(0))))"), fn(x461 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s462 = @tactics.mp_tac(x461)
    fn(x463 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s462(x463)
    }
  })
  let t459 = @term_syntax.parse_term("(∀ p : List[Complex], ∀ q : List[Complex], (mulexp : (Num, List[Complex], List[Complex]) -> List[Complex])(0, p, q) == q) && (∀ p : List[Complex], ∀ q : List[Complex], ∀ n : Num, mulexp(SUC(n), p, q) == poly_mul(p, mulexp(n, p, q)))")
  let t460 = @recursion.prove_recursive_functions_exist(@nums.num_recursion())
  let t551 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.strip_assume_tac(t460(t459))), t464), t550)
  poly_order_exists_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Complex, ∀ d : Num, ∀ p : List[Complex], LENGTH(p) == d && !(poly(p) == poly(NIL)) → (∃ n : Num, poly_divides(poly_exp([-a, Cx(real_of_num(1))], n), p) && !poly_divides(poly_exp([-a, Cx(real_of_num(1))], SUC(n)), p))"), t551))
}

///|
let poly_order_exists_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_ORDER_EXISTS")

///|
/// `POLY_ORDER_EXISTS`
pub fn poly_order_exists() -> @kernel.Thm {
  poly_order_exists_c.get()
}

///|
/// POLY_ORDER
fn step_53() -> Unit raise {
  let t552 = @meson.meson_tac(@list.List([poly_order_exists(), poly_exp_divides(), @arith.le_suc_lt(), @arith.lt_cases()]))
  poly_order_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : List[Complex], ∀ a : Complex, !(poly(p) == poly(NIL)) → existsunique((n : Num) => poly_divides(poly_exp([-a, Cx(real_of_num(1))], n), p) && !poly_divides(poly_exp([-a, Cx(real_of_num(1))], SUC(n)), p))"), t552))
}

///|
let poly_order_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_ORDER")

///|
/// `POLY_ORDER`
pub fn poly_order() -> @kernel.Thm {
  poly_order_c.get()
}

///|
/// order
fn step_54() -> Unit raise {
  order_c.set(@pair.new_definition(@term_syntax.parse_term("(order : (Complex, List[Complex]) -> Num)((a : Complex), (p : List[Complex])) == select((n : Num) => poly_divides(poly_exp([-a, Cx(real_of_num(1))], n), p) && !poly_divides(poly_exp([-a, Cx(real_of_num(1))], SUC(n)), p))")))
}

///|
let order_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("order")

///|
/// `order`
pub fn order() -> @kernel.Thm {
  order_c.get()
}

///|
/// ORDER
fn step_55() -> Unit raise {
  let t581 = @meson.asm_meson_tac(@list.List([poly_order()]))
  let t578 = @tactics.conv_tac(@class.select_conv)
  let t579 = @tactics.then_tac(@simp.once_asm_rewrite_tac(@list.List([])), t578)
  let t575 = @simp.rewrite_tac(@list.List([]))
  let t574 = @tactics.match_mp_tac(@class.select_unique())
  let t573 = @tactics.conv_tac(@equal.sym_conv)
  let t576 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t573), t574), t575)
  let t572 = @simp.rewrite_tac(@list.List([@class.fun_eq_thm(), poly_mul_v1(), poly(), @complexnumbers.complex_mul_rzero()]))
  let t571 = @tactics.exists_tac(@term_syntax.parse_term("(NIL : List[Complex])"))
  let t570 = @tactics.disch_then(fn(x567 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s568 = @tactics.subst1_tac(x567)
    fn(x569 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s568(x569)
    }
  })
  let t566 = @simp.rewrite_tac(@list.List([divides()]))
  let t565 = @tactics.conv_tac(@class.contrapos_conv)
  let t577 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_assum(fn(x564 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x562 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x557 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s558 = @tactics.undisch_tac(x557)
        fn(x559 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s558(x559)
        }
      })(((x561 : @kernel.Term) => @lib.check(fn(x560 : @kernel.Term) -> Bool raise {
        @basics.is_neg(x560)
      }, x561))(x562))
    })((fn(x563 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x563)
    })(x564))
  }), t565), t566), t570), t571), t572), t576])
  let t580 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("!(poly((p : List[Complex])) == poly(NIL))"), fn(x554 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s555 = @tactics.assume_tac(x554)
    fn(x556 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s555(x556)
    }
  }), t577), t579])
  let t553 = @simp.rewrite_tac(@list.List([order()]))
  let t582 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t553), @tactics.eq_tac), @tactics.strip_tac), t580), t581)
  order_v1_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : List[Complex], ∀ a : Complex, ∀ n : Num, (poly_divides(poly_exp([-a, Cx(real_of_num(1))], n), p) && !poly_divides(poly_exp([-a, Cx(real_of_num(1))], SUC(n)), p)) == (n == order(a, p) && !(poly(p) == poly(NIL)))"), t582))
}

///|
let order_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ORDER")

///|
/// `ORDER`
pub fn order_v1() -> @kernel.Thm {
  order_v1_c.get()
}

///|
/// ORDER_THM
fn step_56() -> Unit raise {
  let t583 = @meson.meson_tac(@list.List([order_v1()]))
  order_thm_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : List[Complex], ∀ a : Complex, !(poly(p) == poly(NIL)) → poly_divides(poly_exp([-a, Cx(real_of_num(1))], order(a, p)), p) && !poly_divides(poly_exp([-a, Cx(real_of_num(1))], SUC(order(a, p))), p)"), t583))
}

///|
let order_thm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ORDER_THM")

///|
/// `ORDER_THM`
pub fn order_thm() -> @kernel.Thm {
  order_thm_c.get()
}

///|
/// ORDER_UNIQUE
fn step_57() -> Unit raise {
  let t584 = @meson.meson_tac(@list.List([order_v1()]))
  order_unique_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : List[Complex], ∀ a : Complex, ∀ n : Num, !(poly(p) == poly(NIL)) && poly_divides(poly_exp([-a, Cx(real_of_num(1))], n), p) && !poly_divides(poly_exp([-a, Cx(real_of_num(1))], SUC(n)), p) → n == order(a, p)"), t584))
}

///|
let order_unique_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ORDER_UNIQUE")

///|
/// `ORDER_UNIQUE`
pub fn order_unique() -> @kernel.Thm {
  order_unique_c.get()
}

///|
/// ORDER_POLY
fn step_58() -> Unit raise {
  let t585 = @simp.asm_rewrite_tac(@list.List([order(), divides(), @class.fun_eq_thm(), poly_mul_v1()]))
  let t586 = @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t585)
  order_poly_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : List[Complex], ∀ q : List[Complex], ∀ a : Complex, poly(p) == poly(q) → order(a, p) == order(a, q)"), t586))
}

///|
let order_poly_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ORDER_POLY")

///|
/// `ORDER_POLY`
pub fn order_poly() -> @kernel.Thm {
  order_poly_c.get()
}

///|
/// ORDER_ROOT
fn step_59() -> Unit raise {
  let t636 = @simp.rewrite_tac(@list.List([poly_mul_v1(), poly()]))
  let t635 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(s : List[Complex])"))(fn(x632 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s633 = @tactics.subst1_tac(x632)
    fn(x634 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s633(x634)
    }
  }))
  let t631 = @simp.rewrite_tac(@list.List([divides()]))
  let t630 = @tactics.disch_then(fn(x629 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x626 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s627 = @tactics.mp_tac(x626)
      fn(x628 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s627(x628)
      }
    })(@bool.conjunct1(x629))
  })
  let t625 = @simp.asm_rewrite_tac(@list.List([poly_exp(), @nums.not_suc()]))
  let t623 = @term_syntax.parse_term("(n : Num)")
  let t624 = @tactics.spec_tac(@term_syntax.parse_term("order((a : Complex), (p : List[Complex]))"), t623)
  let t622 = @tactics.undisch_tac(@term_syntax.parse_term("!(order((a : Complex), (p : List[Complex])) == 0)"))
  let t620 = @drule.match_mp(order_thm())
  let t617 = @term_syntax.parse_term("(a : Complex)")
  let t637 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.first_assum(fn(x621 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x619 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x614 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s615 = @tactics.mp_tac(x614)
        fn(x616 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s615(x616)
        }
      })(((x618 : @kernel.Thm) => @bool.spec(t617, x618))(x619))
    })(t620(x621))
  })), t622), t624), @nums.induct_tac), t625), t630), t631), t635), t636), @complexnumbers.simple_complex_arith_tac)
  let t613 = @simp.rewrite_tac(@list.List([@class.fun_eq_thm(), poly_mul_v1(), poly()]))
  let t612 = @tactics.exists_tac(@term_syntax.parse_term("(q : List[Complex])"))
  let t611 = @simp.rewrite_tac(@list.List([divides()]))
  let t610 = @simp.asm_rewrite_tac(@list.List([poly_exp(), @class.de_morgan_thm()]))
  let t607 = @drule.match_mp(order_thm())
  let t604 = @term_syntax.parse_term("(a : Complex)")
  let t609 = @tactics.first_assum(fn(x608 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x606 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x601 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s602 = @tactics.mp_tac(x601)
        fn(x603 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s602(x603)
        }
      })(((x605 : @kernel.Thm) => @bool.spec(t604, x605))(x606))
    })(t607(x608))
  })
  let t600 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(q : List[Complex])"))(fn(x597 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s598 = @tactics.subst_all_tac(x597)
    fn(x599 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s598(x599)
    }
  }))
  let t596 = @simp.asm_rewrite_tac(@list.List([]))
  let t595 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t594 = @class.asm_cases_tac(@term_syntax.parse_term("(p : List[Complex]) == NIL"))
  let t592 = @simp.rewrite_rule(@list.List([poly_linear_divides()]))
  let t638 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.disch_then(fn(x593 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x589 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s590 = @tactics.mp_tac(x589)
      fn(x591 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s590(x591)
      }
    })(t592(x593))
  }), t594), t595), t596), t600), @tactics.disch_tac), t609), t610), @tactics.disj2_tac), t611), t612), t613), @complexnumbers.simple_complex_arith_tac), t637])
  let t588 = @simp.asm_rewrite_tac(@list.List([poly()]))
  let t587 = @class.asm_cases_tac(@term_syntax.parse_term("poly((p : List[Complex])) == poly(NIL)"))
  let t639 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t587), t588), @tactics.eq_tac), t638)
  order_root_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : List[Complex], ∀ a : Complex, (poly(p, a) == Cx(real_of_num(0))) == (poly(p) == poly(NIL) || !(order(a, p) == 0))"), t639))
}

///|
let order_root_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ORDER_ROOT")

///|
/// `ORDER_ROOT`
pub fn order_root() -> @kernel.Thm {
  order_root_c.get()
}

///|
/// ORDER_DIVIDES
fn step_60() -> Unit raise {
  let t644 = @meson.asm_meson_tac(@list.List([order_thm(), poly_exp_divides(), @arith.not_le(), @arith.le_suc_lt()]))
  let t643 = @simp.rewrite_tac(@list.List([@class.fun_eq_thm(), poly_mul_v1(), poly(), @complexnumbers.complex_mul_rzero()]))
  let t642 = @tactics.exists_tac(@term_syntax.parse_term("(NIL : List[Complex])"))
  let t645 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([divides()])), t642), t643), t644])
  let t641 = @simp.asm_rewrite_tac(@list.List([]))
  let t640 = @class.asm_cases_tac(@term_syntax.parse_term("poly((p : List[Complex])) == poly(NIL)"))
  let t646 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t640), t641), t645)
  order_divides_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : List[Complex], ∀ a : Complex, ∀ n : Num, poly_divides(poly_exp([-a, Cx(real_of_num(1))], n), p) == (poly(p) == poly(NIL) || n <= order(a, p))"), t646))
}

///|
let order_divides_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ORDER_DIVIDES")

///|
/// `ORDER_DIVIDES`
pub fn order_divides() -> @kernel.Thm {
  order_divides_c.get()
}

///|
/// ORDER_DECOMP
fn step_61() -> Unit raise {
  let t680 = @simp.asm_rewrite_tac(@list.List([poly_mul_v1(), @class.fun_eq_thm(), poly_exp()]))
  let t679 = @tactics.exists_tac(@term_syntax.parse_term("(r : List[Complex])"))
  let t678 = @simp.rewrite_tac(@list.List([divides()]))
  let t677 = @simp.asm_rewrite_tac(@list.List([]))
  let t676 = @tactics.undisch_tac(@term_syntax.parse_term("!poly_divides(poly_exp([-(a : Complex), Cx(real_of_num(1))], SUC(order(a, (p : List[Complex])))), p)"))
  let t673 = @simp.rewrite_rule(@list.List([divides()]))
  let t671 = @term_syntax.parse_term("(r : List[Complex])")
  let t675 = @tactics.disch_then(fn(x674 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    ((x672 : @kernel.Thm) => @tactics.x_choose_tac(t671, x672))(t673(x674))
  })
  let t670 = @simp.asm_rewrite_tac(@list.List([]))
  let t669 = @tactics.exists_tac(@term_syntax.parse_term("(q : List[Complex])"))
  let t666 = @simp.rewrite_rule(@list.List([divides()]))
  let t664 = @term_syntax.parse_term("(q : List[Complex])")
  let t668 = @tactics.disch_then(fn(x667 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    ((x665 : @kernel.Thm) => @tactics.x_choose_tac(t664, x665))(t666(x667))
  })
  let t659 = @term_syntax.parse_term("(a : Complex)")
  let t661 = @tactics.conjuncts_then2(fn(x653 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s654 = @tactics.mp_tac(x653)
    fn(x655 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s654(x655)
    }
  }, fn(x656 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s657 = @tactics.assume_tac(x656)
    fn(x658 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s657(x658)
    }
  })
  let t663 = @tactics.disch_then(fn(x662 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    t661(((x660 : @kernel.Thm) => @bool.spec(t659, x660))(x662))
  })
  let t650 = @drule.match_mp(order_thm())
  let t652 = @tactics.first_assum(fn(x651 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x647 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s648 = @tactics.mp_tac(x647)
      fn(x649 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s648(x649)
      }
    })(t650(x651))
  })
  let t681 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t652), t663), t668), t669), t670), t675), t676), t677), t678), t679), t680), @complexnumbers.simple_complex_arith_tac)
  order_decomp_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : List[Complex], ∀ a : Complex, !(poly(p) == poly(NIL)) → (∃ q : List[Complex], poly(p) == poly(poly_mul(poly_exp([-a, Cx(real_of_num(1))], order(a, p)), q)) && !poly_divides([-a, Cx(real_of_num(1))], q))"), t681))
}

///|
let order_decomp_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ORDER_DECOMP")

///|
/// `ORDER_DECOMP`
pub fn order_decomp() -> @kernel.Thm {
  order_decomp_c.get()
}

///|
/// ORDER_MUL
fn step_62() -> Unit raise {
  let t747 = @simp.rewrite_tac(@list.List([@complexnumbers.complex_mul_ac()]))
  let t746 = @tactics.first_assum(fn(x745 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x743 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x738 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s739 = @tactics.undisch_tac(x738)
        fn(x740 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s739(x740)
        }
      })(((x742 : @kernel.Term) => @lib.check(fn(x741 : @kernel.Term) -> Bool raise {
        @basics.is_forall(x741)
      }, x742))(x743))
    })((fn(x744 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x744)
    })(x745))
  })
  let t737 = @simp.rewrite_tac(@list.List([@class.fun_eq_thm(), poly_mul_v1(), poly_add_v1()]))
  let t736 = @list.List([@tactics.all_tac, @meson.meson_tac(@list.List([poly_mul_lcancel(), poly_exp_prime_eq_0()]))])
  let t735 = @tactics.subgoal_then(@term_syntax.parse_term("poly(poly_mul(poly_exp([-(a : Complex), Cx(real_of_num(1))], order(a, (q : List[Complex]))), poly_mul(poly_exp([-a, Cx(real_of_num(1))], order(a, (p : List[Complex]))), poly_mul((r : List[Complex]), (s : List[Complex]))))) == poly(poly_mul(poly_exp([-a, Cx(real_of_num(1))], order(a, q)), poly_mul(poly_exp([-a, Cx(real_of_num(1))], order(a, p)), poly_mul([-a, Cx(real_of_num(1))], (t : List[Complex])))))"), fn(x732 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s733 = @tactics.mp_tac(x732)
    fn(x734 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s733(x734)
    }
  })
  let t731 = @list.List([@tactics.all_tac, @meson.meson_tac(@list.List([poly_mul_lcancel(), poly_exp_prime_eq_0()]))])
  let t730 = @tactics.subgoal_then(@term_syntax.parse_term("poly(poly_mul(poly_exp([-(a : Complex), Cx(real_of_num(1))], order(a, (p : List[Complex]))), poly_mul((r : List[Complex]), (s : List[Complex])))) == poly(poly_mul(poly_exp([-a, Cx(real_of_num(1))], order(a, p)), poly_mul([-a, Cx(real_of_num(1))], (t : List[Complex]))))"), fn(x727 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s728 = @tactics.mp_tac(x727)
    fn(x729 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s728(x729)
    }
  })
  let t726 = @tactics.exists_tac(@term_syntax.parse_term("(t : List[Complex])"))
  let t725 = @simp.rewrite_tac(@list.List([divides()]))
  let t724 = @list.List([@tactics.all_tac, @simp.asm_rewrite_tac(@list.List([poly_primes()]))])
  let t723 = @tactics.subgoal_then(@term_syntax.parse_term("poly_divides([-(a : Complex), Cx(real_of_num(1))], poly_mul((r : List[Complex]), (s : List[Complex])))"), fn(x720 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s721 = @tactics.mp_tac(x720)
    fn(x722 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s721(x722)
    }
  })
  let t719 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(t : List[Complex])"))(@tactics.strip_assume_tac))
  let t718 = @simp.asm_rewrite_tac(@list.List([divides(), @class.fun_eq_thm(), poly_exp_add(), poly_mul_v1(), poly_exp()]))
  let t714 = @kernel.assume_rule(@term_syntax.parse_term("!(poly((q : List[Complex])) == poly(NIL))"))
  let t715 = @drule.match_mp(order_decomp())(t714)
  let t716 = @bool.spec(@term_syntax.parse_term("(a : Complex)"), t715)
  let t717 = @tactics.x_choose_then(@term_syntax.parse_term("(s : List[Complex])"))(@tactics.strip_assume_tac)(t716)
  let t711 = @kernel.assume_rule(@term_syntax.parse_term("!(poly((p : List[Complex])) == poly(NIL))"))
  let t712 = @drule.match_mp(order_decomp())(t711)
  let t713 = @bool.spec(@term_syntax.parse_term("(a : Complex)"), t712)
  let t748 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_choose_then(@term_syntax.parse_term("(r : List[Complex])"))(@tactics.strip_assume_tac)(t713), t717), t718), t719), t723), t724), t725), t726), t730), t731), t735), t736), t737), t746), t747)
  let t710 = @simp.asm_rewrite_tac(@list.List([poly_mul_v1(), poly_exp_add()]))
  let t709 = @tactics.exists_tac(@term_syntax.parse_term("poly_mul((s : List[Complex]), (r : List[Complex]))"))
  let t708 = @simp.rewrite_tac(@list.List([divides(), @class.fun_eq_thm()]))
  let t705 = @simp.rewrite_rule(@list.List([divides()]))
  let t703 = @term_syntax.parse_term("(s : List[Complex])")
  let t707 = @tactics.disch_then(fn(x706 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    ((x704 : @kernel.Thm) => @tactics.x_choose_tac(t703, x704))(t705(x706))
  })
  let t700 = @kernel.assume_rule(@term_syntax.parse_term("!(poly((q : List[Complex])) == poly(NIL))"))
  let t701 = @drule.match_mp(order_thm())(t700)
  let t702 = @tactics.mp_tac(@bool.conjunct1(@bool.spec(@term_syntax.parse_term("(a : Complex)"), t701)))
  let t697 = @simp.rewrite_rule(@list.List([divides()]))
  let t695 = @term_syntax.parse_term("(r : List[Complex])")
  let t699 = @tactics.disch_then(fn(x698 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    ((x696 : @kernel.Thm) => @tactics.x_choose_tac(t695, x696))(t697(x698))
  })
  let t693 = @kernel.assume_rule(@term_syntax.parse_term("!(poly((p : List[Complex])) == poly(NIL))"))
  let t694 = @drule.match_mp(order_thm())(t693)
  let t749 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.conjunct1(@bool.spec(@term_syntax.parse_term("(a : Complex)"), t694))), t699), t702), t707), t708), t709), t710), @complexnumbers.simple_complex_arith_tac), t748])
  let t692 = @simp.rewrite_tac(@list.List([@equal.gsym(order_v1())]))
  let t691 = @list.List([@tactics.all_tac, @meson.meson_tac(@list.List([]))])
  let t690 = @tactics.subgoal_then(@term_syntax.parse_term("order((a : Complex), (p : List[Complex])) + order(a, (q : List[Complex])) == order(a, poly_mul(p, q)) && !(poly(poly_mul(p, q)) == poly(NIL))"), fn(x687 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s688 = @tactics.mp_tac(x687)
    fn(x689 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s688(x689)
    }
  })
  let t686 = @simp.rewrite_tac(@list.List([poly_entire(), @class.de_morgan_thm()]))
  let t685 = @tactics.disch_then(fn(x682 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x682
    let t684 = @tactics.mp_tac(th)
    @tactics.then_tac(@tactics.assume_tac(th), t684)
  })
  let t750 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t685), t686), @tactics.strip_tac), t690), t691), t692), @tactics.conj_tac), t749)
  order_mul_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Complex, ∀ p : List[Complex], ∀ q : List[Complex], !(poly(poly_mul(p, q)) == poly(NIL)) → order(a, poly_mul(p, q)) == order(a, p) + order(a, q)"), t750))
}

///|
let order_mul_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ORDER_MUL")

///|
/// `ORDER_MUL`
pub fn order_mul() -> @kernel.Thm {
  order_mul_c.get()
}

///|
/// normalize
fn step_63() -> Unit raise {
  let t751 = @term_syntax.parse_term("(normalize : (List[Complex]) -> List[Complex])(NIL) == NIL && normalize(CONS((h : Complex), (t : List[Complex]))) == (if normalize(t) == NIL { if h == Cx(real_of_num(0)) { NIL } else { [h] } } else { CONS(h, normalize(t)) })")
  normalize_c.set(@recursion.new_recursive_definition(@ind_types.list_recursion())(t751))
}

///|
let normalize_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("normalize")

///|
/// `normalize`
pub fn normalize() -> @kernel.Thm {
  normalize_c.get()
}

///|
/// POLY_NORMALIZE
fn step_64() -> Unit raise {
  let t762 = @simp.rewrite_tac(@list.List([@complexnumbers.complex_mul_rzero(), @complexnumbers.complex_add_lid()]))
  let t761 = @simp.asm_rewrite_tac(@list.List([poly()]))
  let t760 = @tactics.disch_then(fn(x759 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x756 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s757 = @tactics.subst1_tac(x756)
      fn(x758 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s757(x758)
      }
    })(@equal.sym(x759))
  })
  let t755 = @tactics.undisch_tac(@term_syntax.parse_term("poly(normalize((t : List[Complex]))) == poly(t)"))
  let t754 = @simp.asm_rewrite_tac(@list.List([poly(), @class.fun_eq_thm()]))
  let t753 = @simp.asm_rewrite_tac(@list.List([]))
  let t752 = @class.asm_cases_tac(@term_syntax.parse_term("(h : Complex) == Cx(real_of_num(0))"))
  let t763 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@lists.list_induct_tac, @simp.rewrite_tac(@list.List([normalize(), poly()]))), t752), t753), @class.cond_cases_tac), t754), t755), t760), t761), t762)
  poly_normalize_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : List[Complex], poly(normalize(p)) == poly(p)"), t763))
}

///|
let poly_normalize_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_NORMALIZE")

///|
/// `POLY_NORMALIZE`
pub fn poly_normalize() -> @kernel.Thm {
  poly_normalize_c.get()
}

///|
/// LENGTH_NORMALIZE_LE
fn step_65() -> Unit raise {
  let t765 = @simp.rewrite_tac(@list.List([@lists.length()]))
  let t764 = @simp.asm_rewrite_tac(@list.List([@lists.length(), @arith.le_suc()]))
  let t766 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@lists.list_induct_tac, @simp.rewrite_tac(@list.List([@lists.length(), normalize(), @arith.le_refl()]))), @class.cond_cases_tac), t764), @class.cond_cases_tac), t765), @int.arith_tac)
  length_normalize_le_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : List[Complex], LENGTH(normalize(p)) <= LENGTH(p)"), t766))
}

///|
let length_normalize_le_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LENGTH_NORMALIZE_LE")

///|
/// `LENGTH_NORMALIZE_LE`
pub fn length_normalize_le() -> @kernel.Thm {
  length_normalize_le_c.get()
}

///|
/// degree
fn step_66() -> Unit raise {
  degree_c.set(@pair.new_definition(@term_syntax.parse_term("(degree : (List[Complex]) -> Num)((p : List[Complex])) == PRE(LENGTH(normalize(p)))")))
}

///|
let degree_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("degree")

///|
/// `degree`
pub fn degree() -> @kernel.Thm {
  degree_c.get()
}

///|
/// DEGREE_ZERO
fn step_67() -> Unit raise {
  let t785 = @simp.rewrite_tac(@list.List([@lists.length(), @arith.pre()]))
  let t784 = @simp.asm_rewrite_tac(@list.List([]))
  let t783 = @tactics.first_assum(@tactics.match_mp_tac)
  let t782 = @tactics.subgoal_then(@term_syntax.parse_term("normalize((t : List[Complex])) == NIL"), fn(x780 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x780
    @simp.rewrite_tac(@list.List([th]))
  })
  let t779 = @simp.asm_rewrite_tac(@list.List([]))
  let t778 = @simp.rewrite_tac(@list.List([normalize(), @lists.all()]))
  let t777 = @simp.rewrite_tac(@list.List([poly_zero()]))
  let t775 = @term_syntax.parse_term("(p : List[Complex])")
  let t776 = @tactics.spec_tac(@term_syntax.parse_term("(p : List[Complex])"), t775)
  let t786 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.pop_assum(fn(x772 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s773 = @tactics.mp_tac(x772)
    fn(x774 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s773(x774)
    }
  }), t776), t777), @lists.list_induct_tac), t778), @tactics.strip_tac), t779), t782), t783), t784), t785])
  let t771 = @tactics.subgoal_then(@term_syntax.parse_term("normalize((p : List[Complex])) == NIL"), fn(x768 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s769 = @tactics.subst1_tac(x768)
    fn(x770 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s769(x770)
    }
  })
  let t767 = @simp.rewrite_tac(@list.List([degree()]))
  let t787 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t767), t771), t786)
  degree_zero_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : List[Complex], poly(p) == poly(NIL) → degree(p) == 0"), t787))
}

///|
let degree_zero_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DEGREE_ZERO")

///|
/// `DEGREE_ZERO`
pub fn degree_zero() -> @kernel.Thm {
  degree_zero_c.get()
}

///|
/// POLY_CONS_EQ
fn step_68() -> Unit raise {
  let t804 = @simp.simp_tac(@list.List([poly(), @complexnumbers.complex_mul_lneg(), @complexnumbers.complex_mul_lid()]))
  let t801 = @drule.match_mp(poly_zero_lemma())
  let t803 = @tactics.disch_then(fn(x802 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x798 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s799 = @tactics.mp_tac(x798)
      fn(x800 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s799(x800)
      }
    })(t801(x802))
  })
  let t797 = @simp.rewrite_tac(@list.List([poly_neg(), poly_cmul(), poly_add(), @lists.not_cons_nil(), @lists.hd(), @lists.tl()]))
  let t796 = @list.List([@simp.asm_rewrite_tac(@list.List([poly(), @class.fun_eq_thm()])), @tactics.all_tac])
  let t795 = @tactics.subgoal_then(@term_syntax.parse_term("poly(poly_add(CONS((h1 : Complex), (t1 : List[Complex])), poly_neg(CONS((h2 : Complex), (t2 : List[Complex]))))) == poly(NIL)"), fn(x792 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s793 = @tactics.mp_tac(x792)
    fn(x794 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s793(x794)
    }
  })
  let t790 = @equal.gsym(poly_add_v1())
  let t791 = @simp.rewrite_tac(@list.List([@equal.gsym(poly_neg_v1()), t790]))
  let t789 = @simp.once_rewrite_tac(@list.List([simple_complex_arith(@term_syntax.parse_term("((a : Complex) == (b : Complex)) == (a + -b == Cx(real_of_num(0)))"))]))
  let t788 = @list.List([@tactics.all_tac, @simp.simp_tac(@list.List([poly()]))])
  let t805 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.fun_eq_thm()])), @tactics.eq_tac), t788), t789), t791), @tactics.disch_tac), t795), t796), t797), t803), t804)
  poly_cons_eq_c.set(@tactics.prove(@term_syntax.parse_term("(poly(CONS((h1 : Complex), (t1 : List[Complex]))) == poly(CONS((h2 : Complex), (t2 : List[Complex])))) == (h1 == h2 && poly(t1) == poly(t2))"), t805))
}

///|
let poly_cons_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_CONS_EQ")

///|
/// `POLY_CONS_EQ`
pub fn poly_cons_eq() -> @kernel.Thm {
  poly_cons_eq_c.get()
}

///|
/// POLY_NORMALIZE_ZERO
fn step_69() -> Unit raise {
  let t810 = @simp.asm_rewrite_tac(@list.List([@lists.not_cons_nil()]))
  let t809 = @simp.rewrite_tac(@list.List([@lists.not_cons_nil()]))
  let t808 = @simp.asm_rewrite_tac(@list.List([]))
  let t807 = @class.asm_cases_tac(@term_syntax.parse_term("normalize((t : List[Complex])) == NIL"))
  let t806 = @simp.rewrite_tac(@list.List([@lists.all(), normalize()]))
  let t811 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([poly_zero()])), @lists.list_induct_tac), t806), t807), t808), t809), @class.cond_cases_tac), t810)
  poly_normalize_zero_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : List[Complex], (poly(p) == poly(NIL)) == (normalize(p) == NIL)"), t811))
}

///|
let poly_normalize_zero_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_NORMALIZE_ZERO")

///|
/// `POLY_NORMALIZE_ZERO`
pub fn poly_normalize_zero() -> @kernel.Thm {
  poly_normalize_zero_c.get()
}

///|
/// POLY_NORMALIZE_EQ_LEMMA
fn step_70() -> Unit raise {
  let t826 = @tactics.disch_then(fn(x823 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s824 = @tactics.subst1_tac(x823)
    fn(x825 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s824(x825)
    }
  })
  let t822 = @simp.asm_rewrite_tac(@list.List([]))
  let t818 = @term_syntax.parse_term("(t' : List[Complex])")
  let t821 = @tactics.first_x_assum(fn(x820 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x815 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s816 = @tactics.mp_tac(x815)
      fn(x817 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s816(x817)
      }
    })(((x819 : @kernel.Thm) => @bool.spec(t818, x819))(x820))
  })
  let t814 = @simp.asm_rewrite_tac(@list.List([normalize()]))
  let t813 = @simp.rewrite_tac(@list.List([poly_cons_eq()]))
  let t812 = @list.List([@meson.meson_tac(@list.List([poly_normalize_zero()])), @tactics.all_tac])
  let t827 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@lists.list_induct_tac, @list.List([@meson.meson_tac(@list.List([poly_normalize_zero()])), @tactics.all_tac])), @lists.list_induct_tac), t812), t813), @tactics.strip_tac), t814), t821), t822), t826), @tactics.refl_tac)
  poly_normalize_eq_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : List[Complex], ∀ q : List[Complex], poly(p) == poly(q) → normalize(p) == normalize(q)"), t827))
}

///|
let poly_normalize_eq_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_NORMALIZE_EQ_LEMMA")

///|
/// `POLY_NORMALIZE_EQ_LEMMA`
pub fn poly_normalize_eq_lemma() -> @kernel.Thm {
  poly_normalize_eq_lemma_c.get()
}

///|
/// POLY_NORMALIZE_EQ
fn step_71() -> Unit raise {
  let t828 = @meson.meson_tac(@list.List([poly_normalize_eq_lemma(), poly_normalize()]))
  poly_normalize_eq_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : List[Complex], ∀ q : List[Complex], (poly(p) == poly(q)) == (normalize(p) == normalize(q))"), t828))
}

///|
let poly_normalize_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_NORMALIZE_EQ")

///|
/// `POLY_NORMALIZE_EQ`
pub fn poly_normalize_eq() -> @kernel.Thm {
  poly_normalize_eq_c.get()
}

///|
/// DEGREE_WELLDEF
fn step_72() -> Unit raise {
  let t829 = @simp.simp_tac(@list.List([degree(), poly_normalize_eq()]))
  degree_welldef_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : List[Complex], ∀ q : List[Complex], poly(p) == poly(q) → degree(p) == degree(q)"), t829))
}

///|
let degree_welldef_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DEGREE_WELLDEF")

///|
/// `DEGREE_WELLDEF`
pub fn degree_welldef() -> @kernel.Thm {
  degree_welldef_c.get()
}

///|
/// NORMALIZE_EQ
fn step_73() -> Unit raise {
  let t833 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_simp_tac(@list.List([normalize()]))))
  let t832 = @tactics.repeat_tac(@tactics.gen_tac)
  let t831 = @simp.rewrite_tac(@list.List([normalize(), @lists.last()]))
  let t830 = @simp.rewrite_tac(@list.List([@lists.not_cons_nil()]))
  let t834 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@ind_types.list_induct()), t830), t831), t832), t833)
  normalize_eq_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : List[Complex], !(LAST(p) == Cx(real_of_num(0))) → normalize(p) == p"), t834))
}

///|
let normalize_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NORMALIZE_EQ")

///|
/// `NORMALIZE_EQ`
pub fn normalize_eq() -> @kernel.Thm {
  normalize_eq_c.get()
}

///|
/// NORMAL_DEGREE
fn step_74() -> Unit raise {
  let t835 = @tactics.repeat_tac(@tactics.strip_tac)
  let t836 = @tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([degree(), normalize_eq()])), t835), @int.arith_tac)
  normal_degree_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : List[Complex], !(LAST(p) == Cx(real_of_num(0))) → degree(p) == LENGTH(p) - 1"), t836))
}

///|
let normal_degree_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NORMAL_DEGREE")

///|
/// `NORMAL_DEGREE`
pub fn normal_degree() -> @kernel.Thm {
  normal_degree_c.get()
}

///|
/// LAST_LINEAR_MUL_LEMMA
fn step_75() -> Unit raise {
  let t846 = @simp.asm_rewrite_tac(@list.List([]))
  let t845 = @simp.asm_rewrite_tac(@list.List([]))
  let t843 = @simp.rewrite_tac(@list.List([poly_cmul(), poly_add(), @lists.not_cons_nil()]))
  let t842 = @term_syntax.parse_term("(t : List[Complex])")
  let t844 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.spec_tac(@term_syntax.parse_term("(t : List[Complex])"), t842), @lists.list_induct_tac), t843), @tactics.all_tac])
  let t841 = @tactics.subgoal_then(@term_syntax.parse_term("!(poly_add(poly_cmul((a : Complex), (t : List[Complex])), CONS((b : Complex) * (h : Complex), poly_cmul(b, t))) == NIL)"), fn(x838 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s839 = @tactics.assume_tac(x838)
    fn(x840 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s839(x840)
    }
  })
  let t837 = @tactics.repeat_tac(@tactics.gen_tac)
  let t847 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@lists.list_induct_tac, @simp.rewrite_tac(@list.List([poly_cmul(), poly_add(), @lists.last(), @lists.hd(), @lists.tl(), @lists.not_cons_nil()]))), t837), t841), t844), t845), @class.cond_cases_tac), t846)
  last_linear_mul_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : List[Complex], ∀ a : Complex, ∀ b : Complex, ∀ x : Complex, LAST(poly_add(poly_cmul(a, p), CONS(x, poly_cmul(b, p)))) == (if p == NIL { x } else { b * LAST(p) })"), t847))
}

///|
let last_linear_mul_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LAST_LINEAR_MUL_LEMMA")

///|
/// `LAST_LINEAR_MUL_LEMMA`
pub fn last_linear_mul_lemma() -> @kernel.Thm {
  last_linear_mul_lemma_c.get()
}

///|
/// LAST_LINEAR_MUL
fn step_76() -> Unit raise {
  let t848 = @simp.simp_tac(@list.List([poly_mul(), @lists.not_cons_nil(), last_linear_mul_lemma(), @complexnumbers.complex_mul_lid()]))
  last_linear_mul_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : List[Complex], !(p == NIL) → LAST(poly_mul([(a : Complex), Cx(real_of_num(1))], p)) == LAST(p)"), t848))
}

///|
let last_linear_mul_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LAST_LINEAR_MUL")

///|
/// `LAST_LINEAR_MUL`
pub fn last_linear_mul() -> @kernel.Thm {
  last_linear_mul_c.get()
}

///|
/// NORMAL_NORMALIZE
fn step_77() -> Unit raise {
  let t855 = @simp.asm_rewrite_tac(@list.List([@lists.last()]))
  let t854 = @simp.asm_rewrite_tac(@list.List([@lists.last(), @lists.not_cons_nil()]))
  let t853 = @class.asm_cases_tac(@term_syntax.parse_term("normalize((t : List[Complex])) == NIL"))
  let t852 = @tactics.pop_assum(fn(x849 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s850 = @tactics.mp_tac(x849)
    fn(x851 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s850(x851)
    }
  })
  let t856 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@lists.list_induct_tac, @simp.rewrite_tac(@list.List([normalize()]))), t852), t853), t854), @class.cond_cases_tac), t855)
  normal_normalize_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : List[Complex], !(normalize(p) == NIL) → !(LAST(normalize(p)) == Cx(real_of_num(0)))"), t856))
}

///|
let normal_normalize_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NORMAL_NORMALIZE")

///|
/// `NORMAL_NORMALIZE`
pub fn normal_normalize() -> @kernel.Thm {
  normal_normalize_c.get()
}

///|
/// LINEAR_MUL_DEGREE
fn step_78() -> Unit raise {
  let t891 = @simp.rewrite_tac(@list.List([@class.fun_eq_thm(), poly_mul_v1(), poly_normalize()]))
  let t890 = @tactics.match_mp_tac(degree_welldef())
  let t889 = @tactics.try_tac(@tactics.then_tac(@tactics.ap_thm_tac, @tactics.ap_term_tac))
  let t892 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.eq_imp()), @tactics.binop_tac), t889), t890), t891)
  let t888 = @simp.rewrite_tac(@list.List([@lists.not_cons_nil(), @lists.length()]))
  let t886 = @term_syntax.parse_term("(p : List[Complex])")
  let t887 = @tactics.spec_tac(@term_syntax.parse_term("normalize((p : List[Complex]))"), t886)
  let t885 = @tactics.undisch_tac(@term_syntax.parse_term("!(normalize((p : List[Complex])) == NIL)"))
  let t884 = @simp.rewrite_tac(@list.List([poly_length_mul()]))
  let t883 = @tactics.subst1_tac(@equal.sym(@bool.spec(@term_syntax.parse_term("(a : Complex)"), @complexnumbers.complex_neg_neg())))
  let t882 = @tactics.repeat_tac(@tactics.strip_tac)
  let t881 = @simp.simp_tac(@list.List([normal_degree()]))
  let t878 = @drule.match_mp(last_linear_mul())
  let t880 = @tactics.first_assum(fn(x879 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x875 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s876 = @tactics.mp_tac(x875)
      fn(x877 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s876(x877)
      }
    })(t878(x879))
  })
  let t872 = @drule.match_mp(normal_normalize())
  let t874 = @tactics.first_assum(fn(x873 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x869 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s870 = @tactics.mp_tac(x869)
      fn(x871 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s870(x871)
      }
    })(t872(x873))
  })
  let t867 = @simp.gen_rewrite_rule(fn(x864 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s865 = @equal.rand_conv(x864)
    fn(x866 : @kernel.Term) -> @kernel.Thm raise {
      s865(x866)
    }
  }, @list.List([poly_normalize_zero()]))
  let t893 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_assum(fn(x868 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x861 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s862 = @tactics.assume_tac(x861)
      fn(x863 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s862(x863)
      }
    })(t867(x868))
  }), t874), t880), t881), t882), t883), t884), t885), t887), @lists.list_induct_tac), t888), @int.arith_tac), t892])
  let t860 = @tactics.subgoal_then(@term_syntax.parse_term("degree(poly_mul([(a : Complex), Cx(real_of_num(1))], normalize((p : List[Complex])))) == degree(normalize(p)) + 1"), fn(x857 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s858 = @tactics.mp_tac(x857)
    fn(x859 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s858(x859)
    }
  })
  let t894 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t860), t893)
  linear_mul_degree_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : List[Complex], ∀ a : Complex, !(poly(p) == poly(NIL)) → degree(poly_mul([a, Cx(real_of_num(1))], p)) == degree(p) + 1"), t894))
}

///|
let linear_mul_degree_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LINEAR_MUL_DEGREE")

///|
/// `LINEAR_MUL_DEGREE`
pub fn linear_mul_degree() -> @kernel.Thm {
  linear_mul_degree_c.get()
}

///|
/// LINEAR_POW_MUL_DEGREE
fn step_79() -> Unit raise {
  let t922 = @simp.rewrite_tac(@list.List([normalize(), @complexnumbers.cx_inj(), @realax.real_of_num_eq(), @calc_num.arith(), @lists.not_cons_nil()]))
  let t921 = @simp.rewrite_tac(@list.List([poly_normalize_eq()]))
  let t920 = @tactics.subgoal_then(@term_syntax.parse_term("!(poly([(a : Complex), Cx(real_of_num(1))]) == poly(NIL))"), fn(x918 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x918
    @tactics.then_tac(@simp.rewrite_tac(@list.List([th])), @int.arith_tac)
  })
  let t917 = @simp.asm_simp_tac(@list.List([linear_mul_degree()]))
  let t916 = @simp.asm_rewrite_tac(@list.List([]))
  let t915 = @class.asm_cases_tac(@term_syntax.parse_term("poly((p : List[Complex])) == poly(NIL)"))
  let t914 = @simp.asm_rewrite_tac(@list.List([poly_entire()]))
  let t912 = @simp.rewrite_tac(@list.List([@class.fun_eq_thm(), poly_mul_v1(), @complexnumbers.complex_mul_ac()]))
  let t913 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(degree_welldef()), t912), @tactics.all_tac])
  let t911 = @tactics.exists_tac(@term_syntax.parse_term("degree(poly_mul(poly_exp([(a : Complex), Cx(real_of_num(1))], (n : Num)), poly_mul([a, Cx(real_of_num(1))], (p : List[Complex]))))"))
  let t910 = @tactics.match_mp_tac(@theorems.eq_trans())
  let t909 = @tactics.repeat_tac(@tactics.gen_tac)
  let t905 = @simp.rewrite_tac(@list.List([@class.fun_eq_thm(), poly_mul_v1(), poly(), @complexnumbers.complex_mul_rzero(), @complexnumbers.complex_add_rid(), @complexnumbers.complex_mul_lid()]))
  let t904 = @tactics.match_mp_tac(degree_welldef())
  let t906 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.add_clauses()])), t904), t905)
  let t900 = @simp.rewrite_tac(@list.List([degree(), @lists.length(), normalize(), @calc_num.arith()]))
  let t899 = @simp.asm_rewrite_tac(@list.List([]))
  let t901 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(degree_welldef()), t899), t900])
  let t898 = @tactics.exists_tac(@term_syntax.parse_term("degree(NIL)"))
  let t902 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.eq_trans()), t898), @tactics.conj_tac), t901)
  let t897 = @simp.rewrite_tac(@list.List([@class.fun_eq_thm(), poly_mul_v1(), poly(), @complexnumbers.complex_mul_rzero(), @complexnumbers.complex_add_rid(), @complexnumbers.complex_mul_lid()]))
  let t903 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(degree_welldef()), t897), t902])
  let t896 = @tactics.exists_tac(@term_syntax.parse_term("degree((p : List[Complex]))"))
  let t907 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.eq_trans()), t896), @tactics.conj_tac), t903), t906])
  let t895 = @simp.asm_rewrite_tac(@list.List([]))
  let t908 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @class.cond_cases_tac), t895), t907), @tactics.all_tac])
  let t923 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@nums.induct_tac, @simp.rewrite_tac(@list.List([poly_exp()]))), t908), t909), t910), t911), @tactics.conj_tac), t913), t914), t915), t916), t917), t920), t921), t922)
  linear_pow_mul_degree_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ a : Complex, ∀ p : List[Complex], degree(poly_mul(poly_exp([a, Cx(real_of_num(1))], n), p)) == (if poly(p) == poly(NIL) { 0 } else { degree(p) + n })"), t923))
}

///|
let linear_pow_mul_degree_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LINEAR_POW_MUL_DEGREE")

///|
/// `LINEAR_POW_MUL_DEGREE`
pub fn linear_pow_mul_degree() -> @kernel.Thm {
  linear_pow_mul_degree_c.get()
}

///|
/// ORDER_DEGREE
fn step_80() -> Unit raise {
  let t960 = @tactics.then_tac(@tactics.disch_tac, @int.arith_tac)
  let t959 = @simp.simp_tac(@list.List([@class.fun_eq_thm(), poly_mul_v1(), poly(), @complexnumbers.complex_mul_rzero()]))
  let t961 = @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("!(poly((p : List[Complex])) == poly(NIL))")), t959), t960])
  let t958 = @simp.asm_rewrite_tac(@list.List([poly_mul_v1()]))
  let t955 = @simp.gen_rewrite_rule(fn(x954 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x954
  }, @list.List([@class.fun_eq_thm()]))
  let t957 = @tactics.first_x_assum(fn(x956 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x951 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s952 = @tactics.mp_tac(x951)
      fn(x953 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s952(x953)
      }
    })(t955(x956))
  })
  let t950 = @simp.asm_rewrite_tac(@list.List([linear_pow_mul_degree()]))
  let t947 = @drule.match_mp(degree_welldef())
  let t949 = @tactics.first_assum(fn(x948 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x944 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s945 = @tactics.subst1_tac(x944)
      fn(x946 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s945(x946)
      }
    })(t947(x948))
  })
  let t943 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(q : List[Complex])"))(fn(x940 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s941 = @tactics.assume_tac(x940)
    fn(x942 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s941(x942)
    }
  }))
  let t936 = @simp.rewrite_rule(@list.List([divides()]))
  let t939 = @tactics.disch_then(fn(x938 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x937 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x933 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s934 = @tactics.mp_tac(x933)
        fn(x935 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s934(x935)
        }
      })(t936(x937))
    })(@bool.conjunct1(x938))
  })
  let t930 = @drule.match_mp(order_thm())
  let t927 = @term_syntax.parse_term("(a : Complex)")
  let t932 = @tactics.first_assum(fn(x931 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x929 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x924 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s925 = @tactics.mp_tac(x924)
        fn(x926 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s925(x926)
        }
      })(((x928 : @kernel.Thm) => @bool.spec(t927, x928))(x929))
    })(t930(x931))
  })
  let t962 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t932), t939), t943), t949), t950), t957), @class.cond_cases_tac), t958), t961)
  order_degree_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Complex, ∀ p : List[Complex], !(poly(p) == poly(NIL)) → order(a, p) <= degree(p)"), t962))
}

///|
let order_degree_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ORDER_DEGREE")

///|
/// `ORDER_DEGREE`
pub fn order_degree() -> @kernel.Thm {
  order_degree_c.get()
}

///|
/// POLY_ROOTS_FINITE_SET
fn step_81() -> Unit raise {
  let t988 = @simp.asm_rewrite_tac(@list.List([@sets.subset(), @sets.in_elim_thm()]))
  let t983 = @simp.asm_rewrite_tac(@list.List([]))
  let t984 = @tactics.then_tac(@tactics.match_mp_tac(@bool.conjunct2(@sets.finite_rules())), t983)
  let t982 = @meson.meson_tac(@list.List([]))
  let t985 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_elim_thm(), @sets.in_insert(), @arith.lt()])), t982), t984])
  let t986 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("{(x : Complex) | ∃ n : Num, n < SUC((N : Num)) && x == (i : (Num) -> Complex)(n)} == INSERT(i(N), {(x : Complex) | ∃ n : Num, n < N && x == i(n)})"), fn(x979 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s980 = @tactics.subst1_tac(x979)
    fn(x981 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s980(x981)
    }
  }), t985)
  let t978 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_elim_thm(), @sets.not_in_empty(), @arith.lt()]))
  let t987 = @list.List([@tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("{(x : Complex) | ∃ n : Num, n < 0 && x == (i : (Num) -> Complex)(n)} == {}"), fn(x976 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x976
    @simp.rewrite_tac(@list.List([th, @sets.finite_rules()]))
  }), t978), t986])
  let t975 = @tactics.pop_assum_list(fn(_ : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t973 = @term_syntax.parse_term("(N : Num)")
  let t989 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.spec_tac(@term_syntax.parse_term("(N : Num)"), t973), t975), @nums.induct_tac), t987), t988])
  let t972 = @tactics.exists_tac(@term_syntax.parse_term("{(x : Complex) | ∃ n : Num, n < (N : Num) && x == (i : (Num) -> Complex)(n)}"))
  let t971 = @tactics.match_mp_tac(@sets.finite_subset())
  let t970 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(i : (Num) -> Complex)"))(fn(x967 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s968 = @tactics.assume_tac(x967)
    fn(x969 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s968(x969)
    }
  }))
  let t966 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(N : Num)"))(fn(x963 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s964 = @tactics.mp_tac(x963)
    fn(x965 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s964(x965)
    }
  }))
  let t990 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([poly_roots_finite()]))), t966), t970), t971), t972), @tactics.conj_tac), t989)
  poly_roots_finite_set_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : List[Complex], !(poly(p) == poly(NIL)) → FINITE({(x : Complex) | poly(p, x) == Cx(real_of_num(0))})"), t990))
}

///|
let poly_roots_finite_set_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_ROOTS_FINITE_SET")

///|
/// `POLY_ROOTS_FINITE_SET`
pub fn poly_roots_finite_set() -> @kernel.Thm {
  poly_roots_finite_set_c.get()
}

///|
/// COMPLEX_RAT_MUL_CONV
fn step_82() -> Unit raise {
  let t992 = @equal.rand_conv(@calc_rat.real_rat_mul_conv)
  complex_rat_mul_conv_c.set(@equal.thenc(@simp.gen_rewrite_conv(fn(x991 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x991
  }, @list.List([@equal.gsym(@complexnumbers.cx_mul())])), t992))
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
fn step_83() -> Unit raise {
  let t994 = @equal.rand_conv(@calc_rat.real_rat_add_conv)
  complex_rat_add_conv_c.set(@equal.thenc(@simp.gen_rewrite_conv(fn(x993 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x993
  }, @list.List([@equal.gsym(@complexnumbers.cx_add())])), t994))
}

///|
let complex_rat_add_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new("COMPLEX_RAT_ADD_CONV")

///|
/// `COMPLEX_RAT_ADD_CONV`
pub fn complex_rat_add_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (complex_rat_add_conv_c.get())(x)
}

///|
/// COMPLEX_RAT_EQ_CONV
fn step_84() -> Unit raise {
  complex_rat_eq_conv_c.set(@equal.thenc(@simp.gen_rewrite_conv(fn(x995 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x995
  }, @list.List([@complexnumbers.cx_inj()])), @calc_rat.real_rat_eq_conv))
}

///|
let complex_rat_eq_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new("COMPLEX_RAT_EQ_CONV")

///|
/// `COMPLEX_RAT_EQ_CONV`
pub fn complex_rat_eq_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (complex_rat_eq_conv_c.get())(x)
}

///|
/// POLY_CMUL_CONV
fn step_85() -> Unit raise {
  let cmul_conv0 : (@kernel.Term) -> @kernel.Thm raise = @simp.gen_rewrite_conv(fn(x996 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x996
  }, @list.List([@bool.conjunct1(poly_cmul())]))
  let cmul_conv1 : (@kernel.Term) -> @kernel.Thm raise = @simp.gen_rewrite_conv(fn(x997 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x997
  }, @list.List([@bool.conjunct2(poly_cmul())]))
  fn poly_cmul_conv_1(x998 : @kernel.Term) -> @kernel.Thm raise {
    let tm = x998
    let t999 = @equal.rand_conv(poly_cmul_conv_1)
    @equal.orelsec(cmul_conv0, @equal.thenc(@equal.thenc(cmul_conv1, @equal.land_conv(complex_rat_mul_conv)), t999))(tm)
  }
  poly_cmul_conv_c.set(poly_cmul_conv_1)
}

///|
let poly_cmul_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new("POLY_CMUL_CONV")

///|
/// `POLY_CMUL_CONV`
pub fn poly_cmul_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (poly_cmul_conv_c.get())(x)
}

///|
/// POLY_ADD_CONV
fn step_86() -> Unit raise {
  let add_conv0 : (@kernel.Term) -> @kernel.Thm raise = @simp.gen_rewrite_conv(fn(x1000 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x1000
  }, @lib.butlast(@bool.conjuncts_rule(poly_add_clauses())))
  let add_conv1 : (@kernel.Term) -> @kernel.Thm raise = @simp.gen_rewrite_conv(fn(x1001 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x1001
  }, @list.List([@lib.last(@bool.conjuncts_rule(poly_add_clauses()))]))
  fn poly_add_conv_1(x1002 : @kernel.Term) -> @kernel.Thm raise {
    let tm = x1002
    let t1003 = @equal.rand_conv(poly_add_conv_1)
    @equal.orelsec(add_conv0, @equal.thenc(@equal.thenc(add_conv1, @equal.land_conv(complex_rat_add_conv)), t1003))(tm)
  }
  poly_add_conv_c.set(poly_add_conv_1)
}

///|
let poly_add_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new("POLY_ADD_CONV")

///|
/// `POLY_ADD_CONV`
pub fn poly_add_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (poly_add_conv_c.get())(x)
}

///|
/// POLY_MUL_CONV
fn step_87() -> Unit raise {
  let mul_conv0 : (@kernel.Term) -> @kernel.Thm raise = @simp.gen_rewrite_conv(fn(x1004 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x1004
  }, @list.List([@bool.conjunct1(poly_mul_clauses())]))
  let mul_conv1 : (@kernel.Term) -> @kernel.Thm raise = @simp.gen_rewrite_conv(fn(x1005 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x1005
  }, @list.List([@bool.conjunct1(@bool.conjunct2(poly_mul_clauses()))]))
  let mul_conv2 : (@kernel.Term) -> @kernel.Thm raise = @simp.gen_rewrite_conv(fn(x1006 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x1006
  }, @list.List([@bool.conjunct2(@bool.conjunct2(poly_mul_clauses()))]))
  fn poly_mul_conv_1(x1007 : @kernel.Term) -> @kernel.Thm raise {
    let tm = x1007
    let t1008 = @equal.rand_conv(@equal.rand_conv(poly_mul_conv_1))
    let t1009 = @equal.thenc(@equal.thenc(@equal.thenc(mul_conv2, @equal.land_conv(poly_cmul_conv)), t1008), poly_add_conv)
    @equal.orelsec(@equal.orelsec(mul_conv0, @equal.thenc(mul_conv1, poly_cmul_conv)), t1009)(tm)
  }
  poly_mul_conv_c.set(poly_mul_conv_1)
}

///|
let poly_mul_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new("POLY_MUL_CONV")

///|
/// `POLY_MUL_CONV`
pub fn poly_mul_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (poly_mul_conv_c.get())(x)
}

///|
/// POLY_NORMALIZE_CONV
fn step_88() -> Unit raise {
  let t1010 = @simp.rewrite_tac(@list.List([normalize()]))
  let pth = @tactics.prove(@term_syntax.parse_term("normalize(CONS((h : Complex), (t : List[Complex]))) == ((n : List[Complex]) => if n == NIL { if h == Cx(real_of_num(0)) { NIL } else { [h] } } else { CONS(h, n) })(normalize(t))"), t1010)
  let norm_conv0 : (@kernel.Term) -> @kernel.Thm raise = @simp.gen_rewrite_conv(fn(x1011 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x1011
  }, @list.List([@bool.conjunct1(normalize())]))
  let norm_conv1 : (@kernel.Term) -> @kernel.Thm raise = @simp.gen_rewrite_conv(fn(x1012 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x1012
  }, @list.List([pth]))
  let norm_conv2 : (@kernel.Term) -> @kernel.Thm raise = @simp.gen_rewrite_conv(fn(x1013 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s1014 = @equal.depth_conv(x1013)
    fn(x1015 : @kernel.Term) -> @kernel.Thm raise {
      s1014(x1015)
    }
  }, @list.List([@class.cond_clauses(), @lists.not_cons_nil(), @bool.eqt_intro(@bool.spec_all(@theorems.eq_refl()))]))
  fn poly_normalize_conv_1(x1016 : @kernel.Term) -> @kernel.Thm raise {
    let tm = x1016
    let t1017 = @equal.rator_conv(@equal.rand_conv(@equal.rator_conv(@equal.land_conv(complex_rat_eq_conv))))
    @equal.orelsec(norm_conv0, @equal.thenc(@equal.thenc(@equal.thenc(@equal.thenc(norm_conv1, @equal.rand_conv(poly_normalize_conv_1)), @equal.beta_conv), t1017), norm_conv2))(tm)
  }
  poly_normalize_conv_c.set(poly_normalize_conv_1)
}

///|
let poly_normalize_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new("POLY_NORMALIZE_CONV")

///|
/// `POLY_NORMALIZE_CONV`
pub fn poly_normalize_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (poly_normalize_conv_c.get())(x)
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
}

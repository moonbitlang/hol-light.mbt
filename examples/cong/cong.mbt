// Translated from upstream Examples/cong.ml; edit this file directly.

///|
/// Examples/cong.ml:5
fn step_1() -> Unit raise {
  @int.prioritize_int(())
}

///|
/// CONG
fn step_2() -> Unit raise {
  let t1 = @meson.meson_tac(@list.List([@int.int_mul_sym()]))
  let t2 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@int.int_congruent(), @int.int_divides()])), t1)
  cong_c.set(@tactics.prove(@term_syntax.parse_term("op_eq_eq((x : Int), (y : Int), mod((n : Int))) == (∃ q : Int, x - y == q * n)"), t2))
}

///|
let cong_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CONG")

///|
/// `CONG`
pub fn cong() -> @kernel.Thm {
  cong_c.get()
}

///|
/// CONG_MOD_0
fn step_3() -> Unit raise {
  cong_mod_0_c.set(@tactics.prove(@term_syntax.parse_term("op_eq_eq((x : Int), (y : Int), mod(int_of_num(0))) == (x == y)"), @int.integer_tac))
}

///|
let cong_mod_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CONG_MOD_0")

///|
/// `CONG_MOD_0`
pub fn cong_mod_0() -> @kernel.Thm {
  cong_mod_0_c.get()
}

///|
/// CONG_MOD_1
fn step_4() -> Unit raise {
  cong_mod_1_v1_c.set(@tactics.prove(@term_syntax.parse_term("op_eq_eq((x : Int), (y : Int), mod(int_of_num(1)))"), @int.integer_tac))
}

///|
let cong_mod_1_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CONG_MOD_1")

///|
/// `CONG_MOD_1`
pub fn cong_mod_1_v1() -> @kernel.Thm {
  cong_mod_1_v1_c.get()
}

///|
/// CONG_REFL
fn step_5() -> Unit raise {
  cong_refl_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Int, ∀ x : Int, op_eq_eq(x, x, mod(n))"), @int.integer_tac))
}

///|
let cong_refl_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CONG_REFL")

///|
/// `CONG_REFL`
pub fn cong_refl() -> @kernel.Thm {
  cong_refl_c.get()
}

///|
/// CONG_SYM
fn step_6() -> Unit raise {
  cong_sym_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Int, ∀ x : Int, ∀ y : Int, op_eq_eq(x, y, mod(n)) → op_eq_eq(y, x, mod(n))"), @int.integer_tac))
}

///|
let cong_sym_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CONG_SYM")

///|
/// `CONG_SYM`
pub fn cong_sym() -> @kernel.Thm {
  cong_sym_c.get()
}

///|
/// CONG_TRANS
fn step_7() -> Unit raise {
  cong_trans_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Int, ∀ x : Int, ∀ y : Int, ∀ z : Int, op_eq_eq(x, y, mod(n)) && op_eq_eq(y, z, mod(n)) → op_eq_eq(x, z, mod(n))"), @int.integer_tac))
}

///|
let cong_trans_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CONG_TRANS")

///|
/// `CONG_TRANS`
pub fn cong_trans() -> @kernel.Thm {
  cong_trans_c.get()
}

///|
/// CONG_ADD
fn step_8() -> Unit raise {
  cong_add_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Int, ∀ x1 : Int, ∀ x2 : Int, ∀ y1 : Int, ∀ y2 : Int, op_eq_eq(x1, x2, mod(n)) && op_eq_eq(y1, y2, mod(n)) → op_eq_eq(x1 + y1, x2 + y2, mod(n))"), @int.integer_tac))
}

///|
let cong_add_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CONG_ADD")

///|
/// `CONG_ADD`
pub fn cong_add() -> @kernel.Thm {
  cong_add_c.get()
}

///|
/// CONG_NEG
fn step_9() -> Unit raise {
  cong_neg_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Int, ∀ x1 : Int, ∀ x2 : Int, op_eq_eq(x1, x2, mod(n)) → op_eq_eq(-x1, -x2, mod(n))"), @int.integer_tac))
}

///|
let cong_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CONG_NEG")

///|
/// `CONG_NEG`
pub fn cong_neg() -> @kernel.Thm {
  cong_neg_c.get()
}

///|
/// CONG_SUB
fn step_10() -> Unit raise {
  cong_sub_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Int, ∀ x1 : Int, ∀ x2 : Int, ∀ y1 : Int, ∀ y2 : Int, op_eq_eq(x1, x2, mod(n)) && op_eq_eq(y1, y2, mod(n)) → op_eq_eq(x1 - y1, x2 - y2, mod(n))"), @int.integer_tac))
}

///|
let cong_sub_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CONG_SUB")

///|
/// `CONG_SUB`
pub fn cong_sub() -> @kernel.Thm {
  cong_sub_c.get()
}

///|
/// CONG_MUL
fn step_11() -> Unit raise {
  cong_mul_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Int, ∀ x1 : Int, ∀ x2 : Int, ∀ y1 : Int, ∀ y2 : Int, op_eq_eq(x1, x2, mod(n)) && op_eq_eq(y1, y2, mod(n)) → op_eq_eq(x1 * y1, x2 * y2, mod(n))"), @int.integer_tac))
}

///|
let cong_mul_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CONG_MUL")

///|
/// `CONG_MUL`
pub fn cong_mul() -> @kernel.Thm {
  cong_mul_c.get()
}

///|
/// CONG_MOD_NEG
fn step_12() -> Unit raise {
  cong_mod_neg_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Int, ∀ y : Int, ∀ n : Int, op_eq_eq(x, y, mod(-n)) == op_eq_eq(x, y, mod(n))"), @int.integer_tac))
}

///|
let cong_mod_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CONG_MOD_NEG")

///|
/// `CONG_MOD_NEG`
pub fn cong_mod_neg() -> @kernel.Thm {
  cong_mod_neg_c.get()
}

///|
/// CONG_MOD_ABS
fn step_13() -> Unit raise {
  let t4 = @simp.asm_rewrite_tac(@list.List([cong_mod_neg()]))
  let t3 = @simp.rewrite_tac(@list.List([@int.int_abs_v1()]))
  let t5 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t3), @class.cond_cases_tac), t4)
  cong_mod_abs_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Int, ∀ y : Int, ∀ n : Int, op_eq_eq(x, y, mod(abs(n))) == op_eq_eq(x, y, mod(n))"), t5))
}

///|
let cong_mod_abs_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CONG_MOD_ABS")

///|
/// `CONG_MOD_ABS`
pub fn cong_mod_abs() -> @kernel.Thm {
  cong_mod_abs_c.get()
}

///|
/// CONG_MULTIPLE
fn step_14() -> Unit raise {
  cong_multiple_c.set(@tactics.prove(@term_syntax.parse_term("∀ m : Int, ∀ n : Int, op_eq_eq(m * n, int_of_num(0), mod(n))"), @int.integer_tac))
}

///|
let cong_multiple_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CONG_MULTIPLE")

///|
/// `CONG_MULTIPLE`
pub fn cong_multiple() -> @kernel.Thm {
  cong_multiple_c.get()
}

///|
/// CONG_SELF
fn step_15() -> Unit raise {
  cong_self_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Int, op_eq_eq(n, int_of_num(0), mod(n))"), @int.integer_tac))
}

///|
let cong_self_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CONG_SELF")

///|
/// `CONG_SELF`
pub fn cong_self() -> @kernel.Thm {
  cong_self_c.get()
}

///|
/// CONG_SELF_ABS
fn step_16() -> Unit raise {
  let t6 = @simp.rewrite_tac(@list.List([cong_self()]))
  let t7 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(cong_mod_abs())])), t6)
  cong_self_abs_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Int, op_eq_eq(abs(n), int_of_num(0), mod(n))"), t7))
}

///|
let cong_self_abs_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CONG_SELF_ABS")

///|
/// `CONG_SELF_ABS`
pub fn cong_self_abs() -> @kernel.Thm {
  cong_self_abs_c.get()
}

///|
/// CONG_MOD_1
fn step_17() -> Unit raise {
  cong_mod_1_c.set(@tactics.prove(@term_syntax.parse_term("op_eq_eq((x : Int), (y : Int), mod(int_of_num(1)))"), @int.integer_tac))
}

///|
let cong_mod_1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CONG_MOD_1")

///|
/// `CONG_MOD_1`
pub fn cong_mod_1() -> @kernel.Thm {
  cong_mod_1_c.get()
}

///|
/// CONG_REP_POS_POS
fn step_18() -> Unit raise {
  let t25 = @simp.asm_simp_tac(@list.List([@arith.division()]))
  let t24 = @simp.rewrite_tac(@list.List([@int.int_of_num_mul(), @int.int_of_num_add(), @int.int_of_num_eq()]))
  let t23 = @simp.rewrite_tac(@list.List([@int.int_arith(@term_syntax.parse_term("((x : Int) - (y : Int) == (z : Int)) == (x == z + y)"))]))
  let t22 = @tactics.exists_tac(@term_syntax.parse_term("int_of_num(DIV((k : Num), (n : Num)))"))
  let t21 = @simp.asm_simp_tac(@list.List([@arith.division(), @arith.le_0()]))
  let t20 = @simp.rewrite_tac(@list.List([cong(), @int.int_of_num_le(), @int.int_of_num_lt()]))
  let t19 = @tactics.exists_tac(@term_syntax.parse_term("int_of_num(MOD((k : Num), (n : Num)))"))
  let t18 = @simp.rewrite_tac(@list.List([@int.int_of_num_eq()]))
  let t17 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t16 = @simp.rewrite_tac(@list.List([@equal.gsym(@int.int_forall_pos())]))
  let t14 = @term_syntax.parse_term("(n : Int)")
  let t15 = @tactics.spec_tac(@term_syntax.parse_term("abs((n : Int))"), t14)
  let t13 = @simp.once_rewrite_tac(@list.List([@int.int_arith(@term_syntax.parse_term("((n : Int) == int_of_num(0)) == (abs(n) == int_of_num(0))"))]))
  let t12 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(n : Int)"), @int.int_abs_pos()))
  let t11 = @simp.once_rewrite_tac(@list.List([@equal.gsym(cong_mod_abs())]))
  let t9 = @term_syntax.parse_term("(k : Num)")
  let t10 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(n : Int)"), t9]))
  let t8 = @simp.rewrite_tac(@list.List([@equal.gsym(@int.int_forall_pos())]))
  let t26 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.imp_conj()])), t8), t10), t11), t12), t13), t15), t16), t17), t18), @tactics.disch_tac), t19), t20), t21), t22), t23), t24), t25)
  cong_rep_pos_pos_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Int, ∀ x : Int, int_of_num(0) <= x && !(n == int_of_num(0)) → (∃ y : Int, int_of_num(0) <= y && y < abs(n) && op_eq_eq(x, y, mod(n)))"), t26))
}

///|
let cong_rep_pos_pos_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CONG_REP_POS_POS")

///|
/// `CONG_REP_POS_POS`
pub fn cong_rep_pos_pos() -> @kernel.Thm {
  cong_rep_pos_pos_c.get()
}

///|
/// CONG_REP_POS
fn step_19() -> Unit raise {
  let t72 = @meson.meson_tac(@list.List([@int.int_arith(@term_syntax.parse_term("(x : Int) + -(y : Int) == x - y")), cong_sym()]))
  let t71 = @simp.rewrite_tac(@list.List([@int.int_neg_neg(), @int.int_add_lid()]))
  let t68 = @drule.match_mp(cong_add())
  let t70 = @tactics.disch_then(fn(x69 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x65 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s66 = @tactics.mp_tac(x65)
      fn(x67 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s66(x67)
      }
    })(t68(x69))
  })
  let t64 = @simp.rewrite_tac(@list.List([cong_mod_abs()]))
  let t60 = @bool.spec(@term_syntax.parse_term("abs((n : Int))"), cong_self())
  let t63 = @tactics.disch_then(fn(x62 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x57 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s58 = @tactics.mp_tac(x57)
      fn(x59 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s58(x59)
      }
    })(((x61 : @kernel.Thm) => @bool.conj(t60, x61))(x62))
  })
  let t54 = @drule.match_mp(cong_sym())
  let t56 = @tactics.disch_then(fn(x55 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x51 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s52 = @tactics.mp_tac(x51)
      fn(x53 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s52(x53)
      }
    })(t54(x55))
  })
  let t48 = @drule.match_mp(cong_neg())
  let t50 = @tactics.first_assum(fn(x49 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x45 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s46 = @tactics.mp_tac(x45)
      fn(x47 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s46(x47)
      }
    })(t48(x49))
  })
  let t43 = @int.int_arith(@term_syntax.parse_term("int_of_num(0) <= (y : Int) && !(y == int_of_num(0)) → abs((n : Int)) - y < abs(n)"))
  let t44 = @simp.asm_simp_tac(@list.List([@int.int_arith(@term_syntax.parse_term("(y : Int) < abs((n : Int)) → int_of_num(0) <= abs(n) - y")), t43]))
  let t42 = @tactics.exists_tac(@term_syntax.parse_term("abs((n : Int)) - (y : Int)"))
  let t40 = @simp.asm_rewrite_tac(@list.List([@int.int_neg_0(), @int.int_neg_neg()]))
  let t37 = @drule.match_mp(cong_neg())
  let t39 = @tactics.first_assum(fn(x38 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x34 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s35 = @tactics.mp_tac(x34)
      fn(x36 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s35(x36)
      }
    })(t37(x38))
  })
  let t41 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(y : Int)")), t39), t40), @tactics.all_tac])
  let t33 = @class.asm_cases_tac(@term_syntax.parse_term("(y : Int) == int_of_num(0)"))
  let t32 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(y : Int)"))(@tactics.strip_assume_tac))
  let t31 = @simp.asm_rewrite_tac(@list.List([]))
  let t29 = @term_syntax.parse_term("-(x : Int)")
  let t30 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n : Int)"), t29]), cong_rep_pos_pos()))
  let t28 = @simp.asm_simp_tac(@list.List([cong_rep_pos_pos()]))
  let t27 = @tactics.disj_cases_tac(@int.int_arith(@term_syntax.parse_term("int_of_num(0) <= (x : Int) || int_of_num(0) <= -x")))
  let t73 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t27), t28), t30), t31), t32), t33), t41), t42), t44), t50), t56), t63), t64), t70), t71), t72)
  cong_rep_pos_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Int, ∀ x : Int, !(n == int_of_num(0)) → (∃ y : Int, int_of_num(0) <= y && y < abs(n) && op_eq_eq(x, y, mod(n)))"), t73))
}

///|
let cong_rep_pos_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CONG_REP_POS")

///|
/// `CONG_REP_POS`
pub fn cong_rep_pos() -> @kernel.Thm {
  cong_rep_pos_c.get()
}

///|
/// CONG_REP_MIN
fn step_20() -> Unit raise {
  let t105 = @simp.rewrite_tac(@list.List([@int.int_arith(@term_syntax.parse_term("(x : Int) - int_of_num(0) == x"))]))
  let t102 = @drule.match_mp(cong_sub())
  let t104 = @tactics.disch_then(fn(x103 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x99 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s100 = @tactics.mp_tac(x99)
      fn(x101 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s100(x101)
      }
    })(t102(x103))
  })
  let t98 = @simp.rewrite_tac(@list.List([@theorems.imp_imp()]))
  let t97 = @tactics.undisch_tac(@term_syntax.parse_term("op_eq_eq((x : Int), (y : Int), mod((n : Int)))"))
  let t94 = @drule.match_mp(cong_sym())
  let t96 = @tactics.disch_then(fn(x95 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x91 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s92 = @tactics.mp_tac(x91)
      fn(x93 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s92(x93)
      }
    })(t94(x95))
  })
  let t90 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(n : Int)"), cong_self_abs()))
  let t89 = @simp.asm_rewrite_tac(@list.List([]))
  let t88 = @tactics.exists_tac(@term_syntax.parse_term("(y : Int) - abs((n : Int))"))
  let t87 = @list.List([@meson.asm_meson_tac(@list.List([cong_rep_pos(), @int.int_lt_imp_le()])), @tactics.all_tac])
  let t86 = @simp.asm_rewrite_tac(@list.List([]))
  let t85 = @tactics.mp_tac(@int.int_arith(@term_syntax.parse_term("int_of_num(0) <= (y : Int) && y < abs((n : Int)) → -abs(n) <= int_of_num(2) * y && int_of_num(2) * y < abs(n) || -abs(n) <= int_of_num(2) * (y - abs(n)) && int_of_num(2) * (y - abs(n)) < abs(n)")))
  let t80 = @term_syntax.parse_term("(x : Int)")
  let t82 = @tactics.x_choose_then(@term_syntax.parse_term("(y : Int)"))(@tactics.strip_assume_tac)
  let t84 = @tactics.disch_then(fn(x83 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    t82(((x81 : @kernel.Thm) => @bool.spec(t80, x81))(x83))
  })
  let t77 = @drule.match_mp(cong_rep_pos())
  let t79 = @tactics.first_assum(fn(x78 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x74 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s75 = @tactics.mp_tac(x74)
      fn(x76 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s75(x76)
      }
    })(t77(x78))
  })
  let t106 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t79), t84), t85), t86), @tactics.strip_tac), t87), t88), t89), t90), t96), t97), t98), t104), t105)
  cong_rep_min_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Int, ∀ x : Int, !(n == int_of_num(0)) → (∃ y : Int, -abs(n) <= int_of_num(2) * y && int_of_num(2) * y < abs(n) && op_eq_eq(x, y, mod(n)))"), t106))
}

///|
let cong_rep_min_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CONG_REP_MIN")

///|
/// `CONG_REP_MIN`
pub fn cong_rep_min() -> @kernel.Thm {
  cong_rep_min_c.get()
}

///|
/// CONG_REP_MIN_ABS
fn step_21() -> Unit raise {
  let t121 = @simp.simp_tac(@list.List([]))
  let t120 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t116 = @term_syntax.parse_term("(x : Int)")
  let t119 = @tactics.disch_then(fn(x118 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x113 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s114 = @tactics.mp_tac(x113)
      fn(x115 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s114(x115)
      }
    })(((x117 : @kernel.Thm) => @bool.spec(t116, x117))(x118))
  })
  let t110 = @drule.match_mp(cong_rep_min())
  let t112 = @tactics.disch_then(fn(x111 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x107 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s108 = @tactics.mp_tac(x107)
      fn(x109 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s108(x109)
      }
    })(t110(x111))
  })
  let t122 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t112), t119), t120), t121), @int.int_arith_tac)
  cong_rep_min_abs_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Int, ∀ x : Int, !(n == int_of_num(0)) → (∃ y : Int, int_of_num(2) * abs(y) <= abs(n) && op_eq_eq(x, y, mod(n)))"), t122))
}

///|
let cong_rep_min_abs_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CONG_REP_MIN_ABS")

///|
/// `CONG_REP_MIN_ABS`
pub fn cong_rep_min_abs() -> @kernel.Thm {
  cong_rep_min_abs_c.get()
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
}

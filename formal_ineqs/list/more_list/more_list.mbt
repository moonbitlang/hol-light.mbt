// Translated from upstream Formal_ineqs/list/more_list.hl; edit this file directly.

///|
/// REVERSE_TABLE
fn step_1() -> Unit raise {
  reverse_table_c.set(@define.define_(@term_syntax.parse_term("(REVERSE_TABLE : ((Num) -> A, Num) -> List[A])((f : (Num) -> A), 0) == NIL && REVERSE_TABLE(f, SUC((i : Num))) == CONS(f(i), REVERSE_TABLE(f, i))")))
}

///|
let reverse_table_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REVERSE_TABLE")

///|
/// `More_list.REVERSE_TABLE`
pub fn reverse_table() -> @kernel.Thm {
  reverse_table_c.get()
}

///|
/// TABLE
fn step_2() -> Unit raise {
  table_c.set(@pair.new_definition(@term_syntax.parse_term("∀ f : (Num) -> A, ∀ k : Num, (TABLE : ((Num) -> A, Num) -> List[A])(f, k) == REVERSE(REVERSE_TABLE(f, k))")))
}

///|
let table_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("TABLE")

///|
/// `More_list.TABLE`
pub fn table() -> @kernel.Thm {
  table_c.get()
}

///|
/// l_seq
fn step_3() -> Unit raise {
  l_seq_c.set(@pair.new_definition(@term_syntax.parse_term("(l_seq : (Num, Num) -> List[Num])((n : Num), (m : Num)) == TABLE((i : Num) => n + i, m + 1 - n)")))
}

///|
let l_seq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("l_seq")

///|
/// `More_list.l_seq`
pub fn l_seq() -> @kernel.Thm {
  l_seq_c.get()
}

///|
/// LENGTH_REVERSE_TABLE
fn step_4() -> Unit raise {
  let t1 = @simp.asm_rewrite_tac(@list.List([reverse_table(), @lists.length()]))
  let t2 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @nums.induct_tac), t1)
  length_reverse_table_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : (Num) -> A, ∀ n : Num, LENGTH(REVERSE_TABLE(f, n)) == n"), t2))
}

///|
let length_reverse_table_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LENGTH_REVERSE_TABLE")

///|
/// `More_list.LENGTH_REVERSE_TABLE`
pub fn length_reverse_table() -> @kernel.Thm {
  length_reverse_table_c.get()
}

///|
/// LENGTH_REVERSE
fn step_5() -> Unit raise {
  let t5 = @simp.asm_rewrite_tac(@list.List([@lists.length_append(), @lists.length()]))
  let t4 = @tactics.repeat_tac(@tactics.strip_tac)
  let t3 = @simp.rewrite_tac(@list.List([@lists.reverse()]))
  let t6 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@ind_types.list_induct()), t3), t4), t5), @int.arith_tac)
  length_reverse_c.set(@tactics.prove(@term_syntax.parse_term("∀ l : List[A], LENGTH(REVERSE(l)) == LENGTH(l)"), t6))
}

///|
let length_reverse_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LENGTH_REVERSE")

///|
/// `More_list.LENGTH_REVERSE`
pub fn length_reverse() -> @kernel.Thm {
  length_reverse_c.get()
}

///|
/// LENGTH_TABLE
fn step_6() -> Unit raise {
  let t7 = @simp.rewrite_tac(@list.List([table(), length_reverse(), length_reverse_table()]))
  length_table_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : (Num) -> A, ∀ n : Num, LENGTH(TABLE(f, n)) == n"), t7))
}

///|
let length_table_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LENGTH_TABLE")

///|
/// `More_list.LENGTH_TABLE`
pub fn length_table() -> @kernel.Thm {
  length_table_c.get()
}

///|
/// EL_TABLE
fn step_7() -> Unit raise {
  let t25 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(n : Num) - n == 0")), @lists.el(), @lists.hd()]))
  let t23 = @tactics.pop_assum(fn(x20 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s21 = @tactics.mp_tac(x20)
    fn(x22 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s21(x22)
    }
  })
  let t24 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.pop_assum(fn(x17 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s18 = @tactics.mp_tac(x17)
    fn(x19 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s18(x19)
    }
  }), t23), @int.arith_tac), @tactics.all_tac])
  let t16 = @tactics.subgoal_then(@term_syntax.parse_term("(i : Num) == (n : Num)"), fn(x14 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x14
    @simp.rewrite_tac(@list.List([th]))
  })
  let t12 = @simp.asm_rewrite_tac(@list.List([]))
  let t13 = @list.List([@tactics.then_tac(@tactics.first_x_assum(@tactics.match_mp_tac), t12), @tactics.all_tac])
  let t11 = @simp.rewrite_tac(@list.List([@equal.gsym(table()), length_table()]))
  let t10 = @simp.rewrite_tac(@list.List([table(), reverse_table(), @lists.reverse(), @lists.el_append()]))
  let t8 = @term_syntax.parse_term("(n : Num)")
  let t9 = @tactics.spec_tac(@term_syntax.parse_term("(n : Num)"), t8)
  let t26 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t9), @nums.induct_tac), @list.List([@int.arith_tac, @tactics.all_tac])), t10), t11), @tactics.disch_tac), @class.cond_cases_tac), t13), t16), t24), t25)
  el_table_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : (Num) -> A, ∀ n : Num, ∀ i : Num, i < n → EL(i, TABLE(f, n)) == f(i)"), t26))
}

///|
let el_table_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EL_TABLE")

///|
/// `More_list.EL_TABLE`
pub fn el_table() -> @kernel.Thm {
  el_table_c.get()
}

///|
/// TABLE_0
fn step_8() -> Unit raise {
  let t27 = @simp.rewrite_tac(@list.List([table(), reverse_table(), @lists.reverse()]))
  table_0_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : (Num) -> A, TABLE(f, 0) == NIL"), t27))
}

///|
let table_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("TABLE_0")

///|
/// `More_list.TABLE_0`
pub fn table_0() -> @kernel.Thm {
  table_0_c.get()
}

///|
/// TABLE_SUC
fn step_9() -> Unit raise {
  let t28 = @simp.rewrite_tac(@list.List([table(), reverse_table(), @lists.reverse()]))
  let t29 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @nums.induct_tac), t28)
  table_suc_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : (Num) -> A, ∀ n : Num, TABLE(f, SUC(n)) == APPEND(TABLE(f, n), [f(n)])"), t29))
}

///|
let table_suc_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("TABLE_SUC")

///|
/// `More_list.TABLE_SUC`
pub fn table_suc() -> @kernel.Thm {
  table_suc_c.get()
}

///|
/// LIST_EL_EQ
fn step_10() -> Unit raise {
  let t73 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("0 < SUC((a : Num))")), @lists.el(), @lists.hd()]))
  let t69 = @term_syntax.parse_term("0")
  let t72 = @tactics.first_x_assum(fn(x71 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x66 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s67 = @tactics.mp_tac(x66)
      fn(x68 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s67(x68)
      }
    })(((x70 : @kernel.Thm) => @bool.spec(t69, x70))(x71))
  })
  let t64 = @simp.asm_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(SUC((a : Num)) < SUC((b : Num))) == (a < b)")), @lists.el(), @lists.tl()]))
  let t60 = @term_syntax.parse_term("SUC((j : Num))")
  let t63 = @tactics.first_x_assum(fn(x62 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x57 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s58 = @tactics.mp_tac(x57)
      fn(x59 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s58(x59)
      }
    })(((x61 : @kernel.Thm) => @bool.spec(t60, x61))(x62))
  })
  let t65 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t63), t64), @tactics.all_tac])
  let t56 = @simp.asm_rewrite_tac(@list.List([]))
  let t52 = @term_syntax.parse_term("(t' : List[A])")
  let t55 = @tactics.first_x_assum(fn(x54 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x49 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s50 = @tactics.mp_tac(x49)
      fn(x51 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s50(x51)
      }
    })(((x53 : @kernel.Thm) => @bool.spec(t52, x53))(x54))
  })
  let t48 = @tactics.repeat_tac(@tactics.strip_tac)
  let t47 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(SUC((a : Num)) == SUC((b : Num))) == (a == b)"))]))
  let t46 = @tactics.pop_assum(fn(x44 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let _ = x44
    @tactics.all_tac
  })
  let t43 = @simp.simp_tac(@list.List([@lists.length_eq_nil(), @theorems.eq_sym_eq(), @lists.length(), @int.arith_rule(@term_syntax.parse_term("!(0 == SUC((a : Num)))"))]))
  let t41 = @term_syntax.parse_term("(ul : List[A])")
  let t42 = @tactics.spec_tac(@term_syntax.parse_term("(ul : List[A])"), t41)
  let t39 = @term_syntax.parse_term("(vl : List[A])")
  let t40 = @tactics.spec_tac(@term_syntax.parse_term("(vl : List[A])"), t39)
  let t38 = @tactics.pop_assum(fn(x35 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s36 = @tactics.mp_tac(x35)
    fn(x37 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s36(x37)
    }
  })
  let t34 = @tactics.pop_assum(fn(x31 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s32 = @tactics.mp_tac(x31)
    fn(x33 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s32(x33)
    }
  })
  let t30 = @simp.asm_rewrite_tac(@list.List([]))
  let t74 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), @tactics.eq_tac), @tactics.strip_tac), t30), t34), t38), t40), t42), @lists.list_induct_tac), @lists.list_induct_tac), t43), t46), t47), t48), t55), t56), @tactics.ants_tac), t65), @tactics.disch_tac), t72), t73)
  list_el_eq_c.set(@tactics.prove(@term_syntax.parse_term("∀ ul : List[A], ∀ vl : List[A], (ul == vl) == (LENGTH(ul) == LENGTH(vl) && (∀ j : Num, j < LENGTH(ul) → EL(j, ul) == EL(j, vl)))"), t74))
}

///|
let list_el_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LIST_EL_EQ")

///|
/// `More_list.LIST_EL_EQ`
pub fn list_el_eq() -> @kernel.Thm {
  list_el_eq_c.get()
}

///|
/// LENGTH_L_SEQ
fn step_11() -> Unit raise {
  let t75 = @simp.rewrite_tac(@list.List([l_seq(), length_table()]))
  length_l_seq_c.set(@tactics.prove(@term_syntax.parse_term("LENGTH(l_seq((n : Num), (m : Num))) == m + 1 - n"), t75))
}

///|
let length_l_seq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LENGTH_L_SEQ")

///|
/// `More_list.LENGTH_L_SEQ`
pub fn length_l_seq() -> @kernel.Thm {
  length_l_seq_c.get()
}

///|
/// EL_L_SEQ
fn step_12() -> Unit raise {
  let t78 = @simp.asm_rewrite_tac(@list.List([]))
  let t77 = @tactics.match_mp_tac(el_table())
  let t76 = @tactics.repeat_tac(@tactics.strip_tac)
  let t79 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([l_seq()])), t76), t77), t78)
  el_l_seq_c.set(@tactics.prove(@term_syntax.parse_term("∀ i : Num, ∀ m : Num, ∀ n : Num, i < m + 1 - n → EL(i, l_seq(n, m)) == n + i"), t79))
}

///|
let el_l_seq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EL_L_SEQ")

///|
/// `More_list.EL_L_SEQ`
pub fn el_l_seq() -> @kernel.Thm {
  el_l_seq_c.get()
}

///|
/// L_SEQ_NIL
fn step_13() -> Unit raise {
  let t80 = @simp.rewrite_tac(@list.List([@equal.gsym(@lists.length_eq_nil()), length_l_seq()]))
  let t81 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), t80), @int.arith_tac)
  l_seq_nil_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ m : Num, (l_seq(n, m) == NIL) == (m < n)"), t81))
}

///|
let l_seq_nil_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("L_SEQ_NIL")

///|
/// `More_list.L_SEQ_NIL`
pub fn l_seq_nil() -> @kernel.Thm {
  l_seq_nil_c.get()
}

///|
/// L_SEQ_NN
fn step_14() -> Unit raise {
  let t82 = @simp.rewrite_tac(@list.List([@lists.append(), @arith.add_0()]))
  let t83 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([l_seq(), @int.arith_rule(@term_syntax.parse_term("(n : Num) + 1 - n == 1")), @arith.one(), table(), reverse_table(), @lists.reverse()]))), t82)
  l_seq_nn_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, l_seq(n, n) == [n]"), t83))
}

///|
let l_seq_nn_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("L_SEQ_NN")

///|
/// `More_list.L_SEQ_NN`
pub fn l_seq_nn() -> @kernel.Thm {
  l_seq_nn_c.get()
}

///|
/// L_SEQ_CONS
fn step_15() -> Unit raise {
  let t92 = @tactics.disch_then(fn(x90 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x90
    @simp.rewrite_tac(@list.List([th]))
  })
  let t87 = @term_syntax.parse_term("(n : Num) + 1")
  let t88 = @term_syntax.parse_term("(m : Num)")
  let t89 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(j : Num)"), t88, t87]), el_l_seq()))
  let t86 = @simp.asm_rewrite_tac(@list.List([@lists.el(), @lists.tl()]))
  let t93 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @simp.asm_simp_tac(@list.List([el_l_seq()]))), t86), t89), @tactics.ants_tac), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t92), @int.arith_tac)
  let t85 = @simp.asm_rewrite_tac(@list.List([@lists.el(), @lists.hd()]))
  let t94 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([el_l_seq()])), t85), @int.arith_tac), t93])
  let t84 = @simp.rewrite_tac(@list.List([list_el_eq(), length_l_seq(), @lists.length()]))
  let t95 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t84), @tactics.conj_tac), @list.List([@int.asm_arith_tac, @tactics.all_tac])), @nums.induct_tac), t94)
  l_seq_cons_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ m : Num, n <= m → l_seq(n, m) == CONS(n, l_seq(n + 1, m))"), t95))
}

///|
let l_seq_cons_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("L_SEQ_CONS")

///|
/// `More_list.L_SEQ_CONS`
pub fn l_seq_cons() -> @kernel.Thm {
  l_seq_cons_c.get()
}

///|
/// LENGTH_BUTLAST
fn step_16() -> Unit raise {
  let t103 = @simp.rewrite_tac(@list.List([@equal.gsym(@lists.length_eq_nil())]))
  let t102 = @tactics.pop_assum(fn(x99 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s100 = @tactics.mp_tac(x99)
    fn(x101 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s100(x101)
    }
  })
  let t98 = @simp.asm_rewrite_tac(@list.List([@lists.length(), @calc_num.arith()]))
  let t97 = @tactics.repeat_tac(@tactics.strip_tac)
  let t96 = @simp.rewrite_tac(@list.List([@lists.butlast(), @lists.length(), @calc_num.arith()]))
  let t104 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@ind_types.list_induct()), t96), t97), @class.cond_cases_tac), t98), t102), t103), @int.arith_tac)
  length_butlast_c.set(@tactics.prove(@term_syntax.parse_term("∀ l : List[_], LENGTH(BUTLAST(l)) == LENGTH(l) - 1"), t104))
}

///|
let length_butlast_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LENGTH_BUTLAST")

///|
/// `More_list.LENGTH_BUTLAST`
pub fn length_butlast() -> @kernel.Thm {
  length_butlast_c.get()
}

///|
/// EL_BUTLAST
fn step_17() -> Unit raise {
  let t118 = @simp.rewrite_tac(@list.List([]))
  let t114 = @term_syntax.parse_term("(i : Num) - 1")
  let t117 = @tactics.first_x_assum(fn(x116 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x111 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s112 = @tactics.mp_tac(x111)
      fn(x113 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s112(x113)
      }
    })(((x115 : @kernel.Thm) => @bool.spec(t114, x115))(x116))
  })
  let t110 = @simp.asm_rewrite_tac(@list.List([]))
  let t109 = @simp.rewrite_tac(@list.List([@lists.el_cons()]))
  let t107 = @simp.asm_rewrite_tac(@list.List([@lists.length()]))
  let t108 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("(i : Num) < SUC(LENGTH((a1 : List[A]))) - 1")), t107), @int.arith_tac), @tactics.all_tac])
  let t106 = @tactics.repeat_tac(@tactics.strip_tac)
  let t105 = @simp.rewrite_tac(@list.List([@lists.butlast(), @lists.length()]))
  let t119 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@ind_types.list_induct()), t105), t106), @class.cond_cases_tac), t108), t109), @class.cond_cases_tac), t110), t117), @tactics.ants_tac), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t118)
  el_butlast_c.set(@tactics.prove(@term_syntax.parse_term("∀ l : List[A], ∀ i : Num, i < LENGTH(l) - 1 → EL(i, BUTLAST(l)) == EL(i, l)"), t119))
}

///|
let el_butlast_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EL_BUTLAST")

///|
/// `More_list.EL_BUTLAST`
pub fn el_butlast() -> @kernel.Thm {
  el_butlast_c.get()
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
}

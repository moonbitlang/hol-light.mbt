// Translated from upstream 100/wilson.ml; edit this file directly.

///|
/// 100/wilson.ml:8
fn step_1() -> Unit raise {
  @realax.prioritize_num(())
}

///|
/// FACT_NPRODUCT
fn step_2() -> Unit raise {
  let t2 = @simp.rewrite_tac(@list.List([@iterate.in_numseg()]))
  let t1 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("1 <= SUC((n : Num))")), @iterate.nproduct_clauses(), @iterate.finite_numseg()]))
  let t3 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @simp.rewrite_tac(@list.List([@arith.fact(), @iterate.numseg_clauses(), @calc_num.arith(), @iterate.nproduct_clauses()]))), t1), t2), @int.arith_tac)
  fact_nproduct_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, FACT(n) == nproduct(op_dot_dot(1, n), (i : Num) => i)"), t3))
}

///|
let fact_nproduct_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FACT_NPRODUCT")

///|
/// `FACT_NPRODUCT`
pub fn fact_nproduct() -> @kernel.Thm {
  fact_nproduct_c.get()
}

///|
/// FACT_NPRODUCT_ALT
fn step_3() -> Unit raise {
  let t8 = @simp.simp_tac(@list.List([@iterate.nproduct_clauses(), @iterate.finite_numseg(), @iterate.in_numseg(), @arith.mult_clauses()]))
  let t7 = @simp.asm_simp_tac(@list.List([@equal.gsym(@iterate.numseg_lrec())]))
  let t6 = @simp.rewrite_tac(@list.List([@calc_num.arith(), @iterate.nproduct_clauses(), @arith.fact()]))
  let t5 = @simp.asm_rewrite_tac(@list.List([@calc_num.num_conv(@term_syntax.parse_term("1")), @iterate.numseg_clauses()]))
  let t4 = @tactics.disj_cases_tac(@int.arith_rule(@term_syntax.parse_term("(n : Num) == 0 || 1 <= n")))
  let t9 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([fact_nproduct()]))), t4), t5), t6), t7), t8), @int.arith_tac)
  fact_nproduct_alt_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, FACT(n) == nproduct(op_dot_dot(2, n), (i : Num) => i)"), t9))
}

///|
let fact_nproduct_alt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FACT_NPRODUCT_ALT")

///|
/// `FACT_NPRODUCT_ALT`
pub fn fact_nproduct_alt() -> @kernel.Thm {
  fact_nproduct_alt_c.get()
}

///|
/// NPRODUCT_PAIRUP_INDUCT
fn step_4() -> Unit raise {
  let t97 = @simp.asm_rewrite_tac(@list.List([]))
  let t96 = @tactics.match_mp_tac(@pocklington.cong_mult())
  let t95 = @simp.once_rewrite_tac(@list.List([@equal.sym(@calc_num.num_reduce_conv(@term_syntax.parse_term("1 * 1")))]))
  let t94 = @simp.rewrite_tac(@list.List([@arith.mult_assoc()]))
  let t93 = @simp.asm_rewrite_tac(@list.List([@sets.in_insert(), @sets.in_delete(), @arith.mult_clauses()]))
  let t92 = @simp.simp_tac(@list.List([@iterate.nproduct_clauses(), @sets.finite_insert(), @sets.finite_delete(), @kernel.assume_rule(@term_syntax.parse_term("FINITE((s : (A) -> Bool))"))]))
  let t91 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), @tactics.all_tac])
  let t90 = @tactics.subgoal_then(@term_syntax.parse_term("(s : (A) -> Bool) == INSERT((a : A), INSERT((b : A), DELETE(DELETE(s, a), b)))"), fn(x87 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s88 = @tactics.subst1_tac(x87)
    fn(x89 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s88(x89)
    }
  })
  let t85 = @meson.asm_meson_tac(@list.List([@arith.mult_sym()]))
  let t79 = @term_syntax.parse_term("(x : A)")
  let t80 = @list.List([@term_syntax.parse_term("(a : A)"), t79])
  let t84 = @tactics.disch_then(fn(x83 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x82 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x76 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s77 = @tactics.mp_tac(x76)
        fn(x78 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s77(x78)
        }
      })(((x81 : @kernel.Thm) => @bool.specl(t80, x81))(x82))
    })(@bool.conjunct2(x83))
  })
  let t75 = @simp.rewrite_tac(@list.List([@theorems.exists_unique_thm()]))
  let t71 = @kernel.assume_rule(@term_syntax.parse_term("IN((b : A), (s : (A) -> Bool))"))
  let t74 = @tactics.first_x_assum(fn(x73 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x68 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s69 = @tactics.mp_tac(x68)
      fn(x70 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s69(x70)
      }
    })((fn(x72 : @kernel.Thm) -> @kernel.Thm raise {
      @drule.match_mp(x72)(t71)
    })(x73))
  })
  let t67 = @list.List([@meson.asm_meson_tac(@list.List([@arith.mult_sym()])), @tactics.all_tac])
  let t66 = @tactics.disch_then(fn(x63 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s64 = @tactics.subst_all_tac(x63)
    fn(x65 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s64(x65)
    }
  })
  let t62 = @simp.asm_rewrite_tac(@list.List([]))
  let t61 = @list.List([@tactics.all_tac, @meson.asm_meson_tac(@list.List([]))])
  let t60 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : A)"))
  let t59 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t58 = @simp.rewrite_tac(@list.List([@theorems.exists_unique()]))
  let t54 = @kernel.assume_rule(@term_syntax.parse_term("IN((x : A), (s : (A) -> Bool))"))
  let t57 = @tactics.first_assum(fn(x56 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x51 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s52 = @tactics.mp_tac(x51)
      fn(x53 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s52(x53)
      }
    })((fn(x55 : @kernel.Thm) -> @kernel.Thm raise {
      @drule.match_mp(x55)(t54)
    })(x56))
  })
  let t50 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : A)"))
  let t49 = @simp.asm_rewrite_tac(@list.List([@sets.in_delete()]))
  let t48 = @simp.simp_tac(@list.List([@sets.finite_delete(), @kernel.assume_rule(@term_syntax.parse_term("FINITE((s : (A) -> Bool))")), @sets.card_delete()]))
  let t86 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@sets.finite_delete()])), t48), t49), @tactics.conj_tac), @list.List([@int.arith_tac, @tactics.all_tac])), t50), @tactics.strip_tac), t57), t58), t59), t60), @tactics.strip_tac), @tactics.conj_tac), t61), t62), @tactics.conj_tac), t66), t67), t74), t75), t84), t85), @tactics.all_tac])
  let t44 = @term_syntax.parse_term("DELETE(DELETE((s : (A) -> Bool), (a : A)), (b : A))")
  let t47 = @tactics.disch_then(fn(x46 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x41 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s42 = @tactics.mp_tac(x41)
      fn(x43 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s42(x43)
      }
    })(((x45 : @kernel.Thm) => @bool.spec(t44, x45))(x46))
  })
  let t40 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(b : A)"))(@tactics.strip_assume_tac))
  let t39 = @simp.rewrite_tac(@list.List([@theorems.exists_unique()]))
  let t38 = @simp.rewrite_tac(@list.List([@kernel.assume_rule(@term_syntax.parse_term("IN((a : A), (s : (A) -> Bool))"))]))
  let t34 = @term_syntax.parse_term("(a : A)")
  let t37 = @tactics.first_assum(fn(x36 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x31 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s32 = @tactics.mp_tac(x31)
      fn(x33 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s32(x33)
      }
    })(((x35 : @kernel.Thm) => @bool.spec(t34, x35))(x36))
  })
  let t30 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((n : Num) == 0) → n - 2 < n"))]))
  let t26 = @term_syntax.parse_term("(n : Num) - 2")
  let t29 = @tactics.first_assum(fn(x28 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x23 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s24 = @tactics.mp_tac(x23)
      fn(x25 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s24(x25)
      }
    })(((x27 : @kernel.Thm) => @bool.spec(t26, x27))(x28))
  })
  let t20 = @simp.gen_rewrite_rule(fn(x19 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x19
  }, @list.List([@equal.gsym(@sets.member_not_empty())]))
  let t17 = @term_syntax.parse_term("(a : A)")
  let t22 = @tactics.first_x_assum(fn(x21 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    ((x18 : @kernel.Thm) => @tactics.x_choose_tac(t17, x18))(t20(x21))
  })
  let t16 = @list.List([@meson.asm_meson_tac(@list.List([@sets.card_eq_0()])), @tactics.all_tac])
  let t15 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t14 = @simp.asm_rewrite_tac(@list.List([@iterate.nproduct_clauses(), @pocklington.cong_refl()]))
  let t13 = @class.asm_cases_tac(@term_syntax.parse_term("(s : (A) -> Bool) == EMPTY"))
  let t12 = @tactics.x_gen_tac(@term_syntax.parse_term("(s : (A) -> Bool)"))
  let t11 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t10 = @tactics.match_mp_tac(@arith.num_wf())
  let t98 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), t10), t11), @tactics.disch_tac), t12), t13), t14), @tactics.strip_tac), t15), t16), t22), t29), t30), t37), t38), t39), t40), t47), @tactics.ants_tac), t86), @tactics.disch_tac), t90), t91), t92), t93), t94), t95), t96), t97)
  nproduct_pairup_induct_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : (A) -> Num, ∀ r : Num, ∀ n : Num, ∀ s : (A) -> Bool, FINITE(s) && CARD(s) == n && (∀ x : A, IN(x, s) → existsunique((y : A) => IN(y, s) && !(y == x) && op_eq_eq(f(x) * f(y), 1, mod(r)))) → op_eq_eq(nproduct(s, f), 1, mod(r))"), t98))
}

///|
let nproduct_pairup_induct_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NPRODUCT_PAIRUP_INDUCT")

///|
/// `NPRODUCT_PAIRUP_INDUCT`
pub fn nproduct_pairup_induct() -> @kernel.Thm {
  nproduct_pairup_induct_c.get()
}

///|
/// NPRODUCT_PAIRUP
fn step_5() -> Unit raise {
  let t101 = @simp.asm_rewrite_tac(@list.List([]))
  let t100 = @tactics.exists_tac(@term_syntax.parse_term("CARD((s : (A) -> Bool))"))
  let t99 = @tactics.match_mp_tac(nproduct_pairup_induct())
  let t102 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t99), t100), t101)
  nproduct_pairup_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : (A) -> Num, ∀ r : Num, ∀ s : (A) -> Bool, FINITE(s) && (∀ x : A, IN(x, s) → existsunique((y : A) => IN(y, s) && !(y == x) && op_eq_eq(f(x) * f(y), 1, mod(r)))) → op_eq_eq(nproduct(s, f), 1, mod(r))"), t102))
}

///|
let nproduct_pairup_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NPRODUCT_PAIRUP")

///|
/// `NPRODUCT_PAIRUP`
pub fn nproduct_pairup() -> @kernel.Thm {
  nproduct_pairup_c.get()
}

///|
/// WILSON
fn step_6() -> Unit raise {
  let t226 = @tactics.undisch_tac(@term_syntax.parse_term("2 <= (x : Num)"))
  let t225 = @simp.rewrite_tac(@list.List([@arith.le_mult_lcancel()]))
  let t224 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("((x : Num) + 1) * 1 <= (x + 1) * x → 1 + ((x + 1) * x - (x + 1) * 1) == x * x")))
  let t223 = @simp.rewrite_tac(@list.List([@arith.left_sub_distrib()]))
  let t222 = @tactics.subgoal_then(@term_syntax.parse_term("1 + ((x : Num) + 1) * (x - 1) == x * x"), fn(x220 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x220
    @simp.asm_rewrite_tac(@list.List([th_1, @calc_num.arith()]))
  })
  let t219 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@bool.spec(@term_syntax.parse_term("1"), @pocklington.cong_add_lcancel_eq()))]))
  let t214 = @term_syntax.parse_term("!((p : Num) == 0)")
  let t215 = @term_syntax.parse_term("!((p : Num) == 1)")
  let t216 = @term_syntax.parse_term("(x : Num) <= (p : Num) - 2")
  let t217 = @tactics.map_every(fn(x211 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s212 = @tactics.undisch_tac(x211)
    fn(x213 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s212(x213)
    }
  }, @list.List([@term_syntax.parse_term("2 <= (x : Num)"), t216, t215, t214]))
  let t208 = @drule.match_mp(@int.divides_le())
  let t210 = @tactics.disch_then(@tactics.disj_cases_then(fn(x209 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x205 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s206 = @tactics.mp_tac(x205)
      fn(x207 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s206(x207)
      }
    })(t208(x209))
  }))
  let t202 = @drule.match_mp(@prime.prime_divprod())
  let t204 = @tactics.disch_then(fn(x203 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x199 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s200 = @tactics.mp_tac(x199)
      fn(x201 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s200(x201)
      }
    })(t202(x203))
  })
  let t195 = @kernel.assume_rule(@term_syntax.parse_term("prime((p : Num))"))
  let t198 = @tactics.disch_then(fn(x197 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x192 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s193 = @tactics.mp_tac(x192)
      fn(x194 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s193(x194)
      }
    })(((x196 : @kernel.Thm) => @bool.conj(t195, x196))(x197))
  })
  let t218 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@pocklington.cong_0()])), t198), t204), t210), t217), @int.arith_tac)])
  let t191 = @tactics.subgoal_then(@term_syntax.parse_term("op_eq_eq(((x : Num) + 1) * (x - 1), 0, mod((p : Num)))"), fn(x188 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s189 = @tactics.mp_tac(x188)
    fn(x190 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s189(x190)
    }
  })
  let t227 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.first_x_assum(fn(x185 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s186 = @tactics.subst_all_tac(x185)
    fn(x187 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s186(x187)
    }
  }), t191), t218), t219), t222), t223), t224), t225), t226), @int.arith_tac)
  let t184 = @simp.asm_rewrite_tac(@list.List([@pocklington.cong_refl()]))
  let t183 = @tactics.match_mp_tac(@pocklington.cong_add())
  let t182 = @simp.once_rewrite_tac(@list.List([@pocklington.cong_sym()]))
  let t180 = @tactics.undisch_tac(@term_syntax.parse_term("!((p : Num) == 0)"))
  let t179 = @simp.asm_rewrite_tac(@list.List([@arith.le_mult_lcancel()]))
  let t178 = @simp.gen_rewrite_tac(fn(x175 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s176 = @equal.land_conv(x175)
    fn(x177 : @kernel.Term) -> @kernel.Thm raise {
      s176(x177)
    }
  }, @list.List([@int.arith_rule(@term_syntax.parse_term("(x : Num) == x * 1"))]))
  let t174 = @tactics.match_mp_tac(@equal.gsym(@arith.sub_add()))
  let t173 = @simp.once_rewrite_tac(@list.List([@arith.add_sym()]))
  let t181 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.left_sub_distrib(), @arith.mult_clauses()])), t173), t174), t178), t179), t180), @int.arith_tac), @tactics.all_tac])
  let t172 = @tactics.subgoal_then(@term_syntax.parse_term("(x : Num) * (p : Num) == x + x * (p - 1)"), fn(x169 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s170 = @tactics.subst1_tac(x169)
    fn(x171 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s170(x171)
    }
  })
  let t167 = @meson.meson_tac(@list.List([@int.divides(), @arith.mult_sym()]))
  let t168 = @list.List([@tactics.all_tac, @tactics.then_tac(@simp.rewrite_tac(@list.List([@pocklington.cong_0()])), t167)])
  let t166 = @tactics.exists_tac(@term_syntax.parse_term("(x : Num) * (p : Num)"))
  let t165 = @tactics.match_mp_tac(@pocklington.cong_trans())
  let t162 = @term_syntax.parse_term("(x : Num) <= (p : Num) - 2")
  let t163 = @tactics.map_every(fn(x159 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s160 = @tactics.undisch_tac(x159)
    fn(x161 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s160(x161)
    }
  }, @list.List([@term_syntax.parse_term("2 <= (x : Num)"), t162]))
  let t156 = @drule.match_mp(@int.divides_le())
  let t158 = @tactics.disch_then(fn(x157 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x153 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s154 = @tactics.mp_tac(x153)
      fn(x155 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s154(x155)
      }
    })(t156(x157))
  })
  let t164 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@pocklington.cong_0()])), t158), t163), @int.arith_tac)])
  let t152 = @tactics.subgoal_then(@term_syntax.parse_term("op_eq_eq((x : Num) + 1, 0, mod((p : Num)))"), fn(x149 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s150 = @tactics.mp_tac(x149)
    fn(x151 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s150(x151)
    }
  })
  let t148 = @simp.asm_rewrite_tac(@list.List([]))
  let t147 = @tactics.undisch_tac(@term_syntax.parse_term("op_eq_eq((x : Num) * (y : Num), 1, mod((p : Num)))"))
  let t146 = @simp.asm_rewrite_tac(@list.List([]))
  let t228 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(y : Num) < (p : Num) && !(y == p - 1) → y <= p - 2"))), t146), @tactics.disch_tac), t147), t148), @tactics.disch_tac), t152), t164), t165), t166), @tactics.conj_tac), t168), t172), t181), t182), t183), t184)
  let t145 = @tactics.undisch_tac(@term_syntax.parse_term("2 <= (x : Num)"))
  let t143 = @int.arith_rule(@term_syntax.parse_term("!((p : Num) == 0) && !(p == 1) → 1 < p"))
  let t144 = @simp.asm_simp_tac(@list.List([@int.cong_v1(), @arith.mod_lt(), @int.arith_rule(@term_syntax.parse_term("(x : Num) <= (p : Num) - 2 && !(p == 0) → x < p")), t143]))
  let t142 = @simp.asm_rewrite_tac(@list.List([@arith.mult_clauses()]))
  let t141 = @tactics.undisch_tac(@term_syntax.parse_term("op_eq_eq((x : Num) * (y : Num), 1, mod((p : Num)))"))
  let t140 = @simp.asm_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(2 <= (y : Num)) == (0 < y && !(y == 1))"))]))
  let t229 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@class.asm_cases_tac(@term_syntax.parse_term("(y : Num) == 1")), t140), t141), t142), t144), t145), @int.arith_tac), t228, t227])
  let t139 = @simp.asm_rewrite_tac(@list.List([]))
  let t138 = @tactics.repeat_tac(@tactics.strip_tac)
  let t137 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Num)"))
  let t134 = @simp.asm_rewrite_tac(@list.List([]))
  let t133 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t135 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.mono_forall()), @tactics.gen_tac)), @tactics.disch_tac), @tactics.strip_tac), t133), t134), @int.asm_arith_tac)
  let t136 = @list.List([@tactics.match_mp_tac(@theorems.mono_exists()), t135])
  let t132 = @tactics.match_mp_tac(@theorems.mono_and())
  let t131 = @simp.rewrite_tac(@list.List([@theorems.exists_unique_thm()]))
  let t130 = @simp.asm_rewrite_tac(@list.List([]))
  let t128 = @term_syntax.parse_term("(x : Num)")
  let t129 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(p : Num)"), t128]), @pocklington.cong_unique_inverse_prime()))
  let t127 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Num)"))
  let t126 = @simp.rewrite_tac(@list.List([@iterate.finite_numseg(), @iterate.in_numseg()]))
  let t125 = @tactics.match_mp_tac(nproduct_pairup())
  let t124 = @simp.rewrite_tac(@list.List([fact_nproduct_alt()]))
  let t123 = @simp.rewrite_tac(@list.List([@pocklington.cong_refl()]))
  let t122 = @tactics.match_mp_tac(@pocklington.cong_mult())
  let t121 = @simp.gen_rewrite_tac(fn(x118 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s119 = @equal.land_conv(x118)
    fn(x120 : @kernel.Term) -> @kernel.Thm raise {
      s119(x120)
    }
  }, @list.List([@int.arith_rule(@term_syntax.parse_term("(x : Num) == 1 * x"))]))
  let t117 = @list.List([@tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("(p : Num) - 1 == SUC(p - 2)"), fn(x115 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x115
    @simp.rewrite_tac(@list.List([th, @arith.fact(), @arith.mult_ac()]))
  }), @int.asm_arith_tac), @tactics.all_tac])
  let t114 = @tactics.subgoal_then(@term_syntax.parse_term("FACT((p : Num) - 1) == FACT(p - 2) * (p - 1)"), fn(x111 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s112 = @tactics.subst1_tac(x111)
    fn(x113 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s112(x113)
    }
  })
  let t109 = @simp.rewrite_tac(@list.List([@pocklington.cong_refl()]))
  let t108 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t110 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t108), t109), @tactics.all_tac])
  let t107 = @class.asm_cases_tac(@term_syntax.parse_term("(p : Num) == 2"))
  let t106 = @list.List([@meson.asm_meson_tac(@list.List([@prime.prime_1()])), @tactics.all_tac])
  let t105 = @class.asm_cases_tac(@term_syntax.parse_term("(p : Num) == 1"))
  let t104 = @list.List([@meson.asm_meson_tac(@list.List([@prime.prime_0()])), @tactics.all_tac])
  let t103 = @class.asm_cases_tac(@term_syntax.parse_term("(p : Num) == 0"))
  let t230 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t103), t104), t105), t106), t107), t110), t114), t117), t121), t122), t123), t124), t125), t126), t127), @tactics.strip_tac), t129), t130), @tactics.ants_tac), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t131), t132), @tactics.conj_tac), t136), t137), t138), t139), t229)
  wilson_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, prime(p) → op_eq_eq(FACT(p - 1), p - 1, mod(p))"), t230))
}

///|
let wilson_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WILSON")

///|
/// `WILSON`
pub fn wilson() -> @kernel.Thm {
  wilson_c.get()
}

///|
/// WILSON_EQ
fn step_7() -> Unit raise {
  let t276 = @meson.asm_meson_tac(@list.List([@prime.prime_1()]))
  let t277 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@int.divides_one()])), t276)
  let t275 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((n : Num) == 0) → n - 1 + 1 == n"))]))
  let t274 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) - 1"))
  let t278 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@prime.divides_add_revr()), t274), t275), t277])
  let t273 = @tactics.subgoal_then(@term_syntax.parse_term("divides((p : Num), 1)"), fn(x270 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s271 = @tactics.mp_tac(x270)
    fn(x272 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s271(x272)
    }
  })
  let t268 = @simp.asm_rewrite_tac(@list.List([]))
  let t267 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num)"))
  let t266 = @tactics.match_mp_tac(@pocklington.cong_divides_modulus())
  let t269 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@pocklington.cong_divides()), t266), t267), t268), @tactics.all_tac])
  let t265 = @tactics.subgoal_then(@term_syntax.parse_term("divides((p : Num), FACT((n : Num) - 1)) == divides(p, n - 1)"), fn(x262 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s263 = @tactics.subst1_tac(x262)
    fn(x264 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s263(x264)
    }
  })
  let t261 = @tactics.disch_then(fn(x259 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let th = x259
    @tactics.then_tac(@tactics.disch_tac, @tactics.mp_tac(th))
  })
  let t258 = @simp.asm_simp_tac(@list.List([@equal.gsym(@prime.divides_fact_prime())]))
  let t255 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("(x : Num) < (y : Num) → x <= y - 1")))
  let t257 = @tactics.disch_then(fn(x256 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x252 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s253 = @tactics.mp_tac(x252)
      fn(x254 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s253(x254)
      }
    })(t255(x256))
  })
  let t251 = @simp.asm_rewrite_tac(@list.List([]))
  let t250 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == (p : Num)"))
  let t249 = @simp.rewrite_tac(@list.List([@arith.le_lt()]))
  let t247 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t248 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@pocklington.cong_mod_0()])), t247), @tactics.all_tac])
  let t246 = @simp.asm_rewrite_tac(@list.List([]))
  let t245 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t242 = @drule.match_mp(@int.divides_le())
  let t244 = @tactics.first_assum(fn(x243 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x239 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s240 = @tactics.mp_tac(x239)
      fn(x241 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s240(x241)
      }
    })(t242(x243))
  })
  let t238 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(p : Num)"))(@tactics.strip_assume_tac))
  let t235 = @drule.match_mp(@prime.prime_factor())
  let t237 = @tactics.first_x_assum(fn(x236 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x232 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s233 = @tactics.mp_tac(x232)
      fn(x234 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s233(x234)
      }
    })(t235(x236))
  })
  let t231 = @simp.simp_tac(@list.List([wilson()]))
  let t279 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)")), @tactics.disch_tac), @tactics.eq_tac), t231), t237), t238), t244), t245), t246), t248), t249), t250), t251), t257), t258), t261), t265), t269), @tactics.disch_tac), t273), t278)
  wilson_eq_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, !(p == 1) → prime(p) == op_eq_eq(FACT(p - 1), p - 1, mod(p))"), t279))
}

///|
let wilson_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WILSON_EQ")

///|
/// `WILSON_EQ`
pub fn wilson_eq() -> @kernel.Thm {
  wilson_eq_c.get()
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
}

// Translated from upstream Examples/dickson.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Examples/dickson")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// DICKSON
fn step_1() -> Unit raise {
  let t85 = @meson.asm_meson_tac(@list.List([@arith.thm("LT_TRANS"), @int.arith_rule(@term_syntax.parse_term("((a : Num) < (i : Num) && !((b : Num) < i) && i < (j : Num) → a < j + (b - i)) && (!(a < i) && a < b && i < j → j + (a - i) < j + (b - i))"))]))
  let t84 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([]))))
  let t83 = @tactics.repeat_tac(@tactics.gen_tac)
  let t82 = @simp.rewrite_tac(@list.List([@class.thm("NOT_FORALL_THM"), @class.thm("NOT_IMP"), @theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t81 = @simp.expand_tac("bad")
  let t80 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@class.thm("CONTRAPOS_THM"))]))
  let t79 = @tactics.undisch_tac(@term_syntax.parse_term("(bad : (Num, (Num, Num) -> Num) -> Bool)(SUC((n : Num)), (x : (Num, Num) -> Num))"))
  let t78 = @simp.simp_tac(@list.List([]))
  let t77 = @simp.asm_rewrite_tac(@list.List([@arith.thm("LT_REFL"), @arith.thm("SUB_REFL"), @arith.thm("ADD_CLAUSES"), @class.thm("NOT_IMP"), @arith.thm("NOT_LE")]))
  let t73 = @term_syntax.parse_term("(i : Num)")
  let t76 = @tactics.disch_then(fn(x75 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x70 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s71 = @tactics.mp_tac(x70)
      fn(x72 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s71(x72)
      }
    })(((x74 : @kernel.Thm) => @bool.spec(t73, x74))(x75))
  })
  let t66 = @term_syntax.parse_term("(k : Num) => if k < (i : Num) { (x : (Num, Num) -> Num)(k) } else { x((j : Num) + (k - i)) }")
  let t69 = @tactics.first_x_assum(fn(x68 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x63 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s64 = @tactics.mp_tac(x63)
      fn(x65 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s64(x65)
      }
    })(((x67 : @kernel.Thm) => @bool.spec(t66, x67))(x68))
  })
  let t62 = @tactics.first_x_assum(fn(x59 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s60 = @tactics.subst_all_tac(x59)
    fn(x61 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s60(x61)
    }
  })
  let t58 = @simp.asm_rewrite_tac(@list.List([@arith.thm("LT_REFL")]))
  let t57 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t56 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t55 = @simp.asm_rewrite_tac(@list.List([@arith.thm("LT")]))
  let t50 = @term_syntax.parse_term("(j : Num)")
  let t51 = @list.List([@term_syntax.parse_term("(i : Num)"), t50])
  let t54 = @tactics.disch_then(fn(x53 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x47 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s48 = @tactics.mp_tac(x47)
      fn(x49 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s48(x49)
      }
    })(((x52 : @kernel.Thm) => @bool.specl(t51, x52))(x53))
  })
  let t46 = @simp.rewrite_tac(@list.List([]))
  let t45 = @simp.expand_tac("bad")
  let t44 = @tactics.mp_tac(@kernel.assume_rule(@term_syntax.parse_term("(bad : (Num, (Num, Num) -> Num) -> Bool)(SUC((n : Num)), (x : (Num, Num) -> Num))")))
  let t42 = @term_syntax.parse_term("(j : Num)")
  let t43 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(i : Num)"), t42]))
  let t39 = @simp.rewrite_tac(@list.List([]))
  let t40 = @tactics.then_tac(@simp.expand_tac("bad"), t39)
  let t41 = @list.List([@meson.asm_meson_tac(@list.List([])), t40])
  let t86 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("!(bad : (Num, (Num, Num) -> Num) -> Bool)((n : Num), (x : (Num, Num) -> Num))"), fn(x36 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s37 = @tactics.mp_tac(x36)
    fn(x38 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s37(x38)
    }
  }), t41), t43), @tactics.disch_tac), t44), t45), t46), t54), t55), t56), t57), @tactics.strip_tac), t58), t62), t69), t76), t77), t78), t79), t80), t81), t82), t83), t84), t85)
  let t35 = @meson.asm_meson_tac(@list.List([]))
  let t33 = @term_syntax.parse_term("(j : Num)")
  let t34 = @tactics.map_every(fn(x30 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s31 = @tactics.exists_tac(x30)
    fn(x32 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s31(x32)
    }
  }, @list.List([@term_syntax.parse_term("(i : Num)"), t33]))
  let t29 = @simp.rewrite_tac(@list.List([@arith.thm("LE_LT")]))
  let t28 = @simp.gen_rewrite_tac(fn(x27 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x21 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s22 = @equal.land_conv(x21)
      fn(x23 : @kernel.Term) -> @kernel.Thm raise {
        s22(x23)
      }
    })((fn(x24 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s25 = @equal.once_depth_conv(x24)
      fn(x26 : @kernel.Term) -> @kernel.Thm raise {
        s25(x26)
      }
    })(x27))
  }, @list.List([@arith.thm("LT_SUC_LE")]))
  let t20 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : (Num, Num) -> Num)"))
  let t19 = @tactics.exists_tac(@term_syntax.parse_term("SUC((j : Num))"))
  let t17 = @term_syntax.parse_term("(j : Num)")
  let t18 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(i : Num)"), t17]))
  let t16 = @simp.rewrite_tac(@list.List([@class.thm("NOT_FORALL_THM"), @class.thm("NOT_IMP"), @theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t15 = @simp.expand_tac("bad")
  let t14 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : (Num, Num) -> Num)"))
  let t13 = @list.List([@tactics.match_accept_tac(@drule.match_mp(@wf.thm("WF_MEASURE_GEN"))(@wf.thm("WF_num"))), @tactics.all_tac])
  let t12 = @simp.asm_rewrite_tac(@list.List([]))
  let t11 = @tactics.match_mp_tac(@wf.thm("MINIMAL_BAD_SEQUENCE"))
  let t87 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@arith.thm("NOT_LT"))])), t11), t12), @tactics.conj_tac), t13), t14), t15), t16), t18), @tactics.strip_tac), t19), t20), t28), t29), @tactics.strip_tac), t34), t35), t86])
  let t10 = @tactics.subgoal_then(@term_syntax.parse_term("∃ x : (Num, Num) -> Num, (bad : (Num, (Num, Num) -> Num) -> Bool)(SUC((n : Num)), x) && (∀ y : (Num, Num) -> Num, ∀ j : Num, bad(SUC(n), y) && (∀ i : Num, i < j → y(i) == x(i)) → x(j, n) <= y(j, n))"), @tactics.strip_assume_tac)
  let t9 = @simp.rewrite_tac(@list.List([@equal.gsym(@class.thm("NOT_EXISTS_THM"))]))
  let t7 = @meson.meson_tac(@list.List([@arith.thm("LT")]))
  let t8 = @list.List([@tactics.then_tac(@simp.expand_tac("bad"), t7), @tactics.all_tac])
  let t5 = @meson.meson_tac(@list.List([@arith.thm("NOT_LT")]))
  let t6 = @list.List([@tactics.all_tac, @tactics.then_tac(@simp.expand_tac("bad"), t5)])
  let t4 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, ∀ x : (Num, Num) -> Num, !(bad : (Num, (Num, Num) -> Num) -> Bool)(n, x)"), fn(x1 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2 = @tactics.mp_tac(x1)
    fn(x3 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2(x3)
    }
  })
  let t88 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.abbrev_tac(@term_syntax.parse_term("(bad : (Num, (Num, Num) -> Num) -> Bool) == ((n : Num) => (x : (Num, Num) -> Num) => ∀ i : Num, ∀ j : Num, i < j → (∃ k : Num, k < n && x(j, k) < x(i, k)))")), t4), t6), @nums.induct_tac), t8), t9), @tactics.disch_tac), t10), t87)
  thm_store.set("DICKSON", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ x : (Num, Num) -> Num, ∃ i : Num, ∃ j : Num, i < j && (∀ k : Num, k < n → x(i, k) <= x(j, k))"), t88))
}

///|
fn load_steps() -> Unit raise {
  step_1()
}

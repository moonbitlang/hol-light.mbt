// Translated from upstream IEEE/common.hl; edit this file directly.

///|
/// `LABEL_CONJUNCTS_TAC`
pub fn label_conjuncts_tac(x1 : @list.List[String], x2 : @kernel.Thm) -> @tactics.Tactic raise {
  let labels = x1
  let thm = x2
  if @basics.is_conj(@kernel.concl(thm)) {
    @tactics.conjuncts_then2(fn(x4 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let c1 = x4
      @tactics.label_tac(@lib.hd(labels), c1)
    }, fn(x6 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let c2 = x6
      label_conjuncts_tac(@lib.tl(labels), c2)
    })(thm)
  } else {
    @tactics.label_tac(@lib.hd(labels), thm)
  }
}

///|
/// IEEE/common.hl:23
fn step_1() -> Unit {
  @printer.unparse_as_infix("ipow")
}

///|
/// ipow
fn step_2() -> Unit raise {
  ipow_c.set(@define.define_(@term_syntax.parse_term("(ipow : (Real, Int) -> Real)((x : Real), (e : Int)) == (if int_of_num(0) <= e { pow(x, num_of_int(e)) } else { inv(pow(x, num_of_int(-e))) })")))
}

///|
let ipow_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ipow")

///|
/// `ipow`
pub fn ipow() -> @kernel.Thm {
  ipow_c.get()
}

///|
/// IEEE/common.hl:29
fn step_3() -> Unit {
  @printer.parse_as_infix("ipow", (24L, "left"))
}

///|
/// IPOW_LT_0
fn step_4() -> Unit raise {
  let t24 = @simp.asm_rewrite_tac(@list.List([]))
  let t23 = @tactics.match_mp_tac(@real.real_pow_lt())
  let t22 = @simp.rewrite_tac(@list.List([@real.real_lt_inv_eq()]))
  let t21 = @simp.rewrite_tac(@list.List([@int.num_of_int_of_num()]))
  let t25 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("int_of_num(0) <= -(i : Int)"), fn(x16 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let thm_1 = x16
    let t20 = @simp.rewrite_rule(@list.List([@equal.gsym(@int.int_of_num_exists())]))(thm_1)
    @tactics.choose_then(fn(x18 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let thm2 = x18
      @simp.rewrite_tac(@list.List([thm2]))
    })(t20)
  }), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t21), t22), t23), t24)
  let t15 = @simp.asm_rewrite_tac(@list.List([]))
  let t14 = @tactics.match_mp_tac(@real.real_pow_lt())
  let t13 = @simp.rewrite_tac(@list.List([@int.num_of_int_of_num()]))
  let t11 = @kernel.assume_rule(@term_syntax.parse_term("int_of_num(0) <= (i : Int)"))
  let t12 = @simp.rewrite_rule(@list.List([@equal.gsym(@int.int_of_num_exists())]))(t11)
  let t26 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.choose_then(fn(x9 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let thm = x9
    @simp.rewrite_tac(@list.List([thm]))
  })(t12), t13), t14), t15), t25])
  let t8 = @simp.rewrite_tac(@list.List([ipow()]))
  let t27 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t8), @class.cond_cases_tac), t26)
  ipow_lt_0_c.set(@tactics.prove(@term_syntax.parse_term("∀ r : Real, ∀ i : Int, real_of_num(0) < r → real_of_num(0) < ipow(r, i)"), t27))
}

///|
let ipow_lt_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IPOW_LT_0")

///|
/// `IPOW_LT_0`
pub fn ipow_lt_0() -> @kernel.Thm {
  ipow_lt_0_c.get()
}

///|
/// IPOW_INV_NEG
fn step_5() -> Unit raise {
  let t48 = @kernel.assume_rule(@term_syntax.parse_term("!(int_of_num(0) <= (i : Int))"))
  let t49 = @simp.asm_rewrite_tac(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("!(int_of_num(0) <= (i : Int)) → (int_of_num(0) <= -i) == true")))(t48)]))
  let t45 = @simp.rewrite_tac(@list.List([@real.real_inv_inv()]))
  let t44 = @simp.rewrite_tac(@list.List([@int.num_of_int_of_num()]))
  let t41 = @kernel.assume_rule(@term_syntax.parse_term("int_of_num(0) <= (i : Int)"))
  let t42 = @simp.rewrite_rule(@list.List([@equal.gsym(@int.int_of_num_exists())]))(t41)
  let t43 = @tactics.choose_then(fn(x39 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let thm_1 = x39
    @simp.rewrite_tac(@list.List([thm_1]))
  })(t42)
  let t38 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("--(x : Int) == x"))]))
  let t46 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t38), t43), t44), t45)
  let t37 = @simp.rewrite_tac(@list.List([@int.num_of_int_of_num()]))
  let t36 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("-int_of_num(0) == int_of_num(0)"))]))
  let t33 = @kernel.assume_rule(@term_syntax.parse_term("int_of_num(0) <= -(i : Int)"))
  let t34 = @bool.conj(@kernel.assume_rule(@term_syntax.parse_term("int_of_num(0) <= (i : Int)")), t33)
  let t35 = @simp.rewrite_tac(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("int_of_num(0) <= (i : Int) && int_of_num(0) <= -i → i == int_of_num(0)")))(t34)]))
  let t47 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t35), t36), t37), @int.arith_tac), t46])
  let t50 = @list.List([@tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("int_of_num(0) <= -(i : Int)")), t47), t49])
  let t32 = @class.asm_cases_tac(@term_syntax.parse_term("int_of_num(0) <= (i : Int)"))
  let t31 = @simp.rewrite_tac(@list.List([ipow()]))
  let t30 = @tactics.disch_then(fn(x28 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let thm = x28
    @tactics.label_tac("xn0", thm)
  })
  let t51 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t30), t31), t32), t50)
  ipow_inv_neg_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ i : Int, !(x == real_of_num(0)) → ipow(x, i) == inv(ipow(x, -i))"), t51))
}

///|
let ipow_inv_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IPOW_INV_NEG")

///|
/// `IPOW_INV_NEG`
pub fn ipow_inv_neg() -> @kernel.Thm {
  ipow_inv_neg_c.get()
}

///|
/// IPOW_ADD_EXP
fn step_6() -> Unit raise {
  let t202 = @tactics.use_then("lem1", fn(x200 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let lem1_1 = x200
    @tactics.match_mp_tac(lem1_1)
  })
  let t199 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("-((u : Int) + (v : Int)) == -u + -v"))]))
  let t198 = @simp.rewrite_tac(@list.List([@real.real_eq_inv2()]))
  let t197 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_inv_mul())]))
  let t203 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("xn0", fn(x195 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let xn0_4 = x195
    @simp.once_rewrite_tac(@list.List([@drule.match_mp(ipow_inv_neg())(xn0_4)]))
  }), t197), t198), t199), t202), @int.asm_arith_tac)
  let t204 = @list.List([@tactics.then_tac(@tactics.use_then("lem2", fn(x193 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let lem2_1 = x193
    @tactics.match_mp_tac(lem2_1)
  }), @int.asm_arith_tac), t203])
  let t205 = @tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("int_of_num(0) <= (v : Int)")), t204)
  let t190 = @tactics.use_then("lem2", fn(x188 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let lem2 = x188
    @tactics.then_tac(@tactics.match_mp_tac(lem2), @int.asm_arith_tac)
  })
  let t187 = @simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Int) + (b : Int) == b + a"))]))
  let t191 = @tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Real) * (b : Real) == b * a"))])), t187), t190)
  let t192 = @list.List([@tactics.use_then("lem1", fn(x184 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let lem1 = x184
    let t186 = @simp.asm_rewrite_tac(@list.List([]))
    @tactics.then_tac(@tactics.match_mp_tac(lem1), t186)
  }), t191])
  let t206 = @list.List([@tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("int_of_num(0) <= (v : Int)")), t192), t205])
  let t183 = @class.asm_cases_tac(@term_syntax.parse_term("int_of_num(0) <= (u : Int)"))
  let t182 = @tactics.disch_then(fn(x179 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s180 = ((x178 : @kernel.Thm) => @tactics.label_tac("xn0", x178))(x179)
    fn(x181 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s180(x181)
    }
  })
  let t177 = @tactics.repeat_tac(@tactics.gen_tac)
  let t173 = @tactics.use_then("xn0", fn(x171 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let xn0_3 = x171
    @simp.rewrite_tac(@list.List([@drule.match_mp(@real.real_div_pow2())(xn0_3)]))
  })
  let t170 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div())]))
  let t169 = @simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Real) * (b : Real) == b * a"))]))
  let t168 = @simp.rewrite_tac(@list.List([@int.num_of_int_of_num()]))
  let t167 = @tactics.use_then("mln", fn(x164 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let mln = x164
    let t166 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("(m : Num) < (n : Num) → m <= n")))(mln)
    @simp.rewrite_tac(@list.List([@drule.match_mp(@int.int_of_num_sub())(t166)]))
  })
  let t163 = @tactics.use_then("ueqn", fn(x155 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let ueqn_1 = x155
    @tactics.use_then("veqm", fn(x157 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let veqm_1 = x157
      @tactics.use_then("upvnge0", fn(x159 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let upvnge0 = x159
        let t161 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("!(int_of_num(0) <= (u : Int) + (v : Int)) → v < -u")))(upvnge0)
        let t162 = @simp.rewrite_rule(@list.List([ueqn_1, veqm_1]))(t161)
        @tactics.label_tac("mln", @simp.rewrite_rule(@list.List([@int.int_of_num_lt()]))(t162))
      })
    })
  })
  let t154 = @simp.asm_rewrite_tac(@list.List([]))
  let t153 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("-((u : Int) + int_of_num((m : Num))) == -u - int_of_num(m)"))]))
  let t152 = @simp.asm_rewrite_tac(@list.List([]))
  let t174 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.label_tac("upvnge0", @kernel.assume_rule(@term_syntax.parse_term("!(int_of_num(0) <= (u : Int) + (v : Int))"))), t152), t153), t154), t163), t167), t168), t169), t170), t173), @int.asm_arith_tac)
  let t151 = @simp.asm_rewrite_tac(@list.List([]))
  let t150 = @tactics.use_then("xn0", fn(x148 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let xn0_2 = x148
    @simp.rewrite_tac(@list.List([@drule.match_mp(@real.real_div_pow2())(xn0_2)]))
  })
  let t147 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div())]))
  let t146 = @simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Real) * (b : Real) == b * a"))]))
  let t145 = @simp.rewrite_tac(@list.List([@int.num_of_int_of_num()]))
  let t144 = @tactics.use_then("nlem", fn(x142 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let nlem = x142
    @simp.rewrite_tac(@list.List([@drule.match_mp(@int.int_of_num_sub())(nlem)]))
  })
  let t141 = @tactics.use_then("ueqn", fn(x133 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let ueqn = x133
    @tactics.use_then("veqm", fn(x135 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let veqm = x135
      @tactics.use_then("upvge0", fn(x137 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let upvge0 = x137
        let t139 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("int_of_num(0) <= (u : Int) + (v : Int) → -u <= v")))(upvge0)
        let t140 = @simp.rewrite_rule(@list.List([ueqn, veqm]))(t139)
        @tactics.label_tac("nlem", @simp.rewrite_rule(@list.List([@int.int_of_num_le()]))(t140))
      })
    })
  })
  let t132 = @simp.asm_rewrite_tac(@list.List([]))
  let t131 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(u : Int) + int_of_num((m : Num)) == int_of_num(m) - -u"))]))
  let t130 = @simp.asm_rewrite_tac(@list.List([]))
  let t175 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.label_tac("upvge0", @kernel.assume_rule(@term_syntax.parse_term("int_of_num(0) <= (u : Int) + (v : Int)"))), t130), t131), t132), t141), t144), t145), t146), t147), t150), t151), t174])
  let t129 = @class.asm_cases_tac(@term_syntax.parse_term("int_of_num(0) <= (u : Int) + (v : Int)"))
  let t128 = @tactics.use_then("vge0", fn(x121 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let vge0_4 = x121
    let t127 = @simp.rewrite_rule(@list.List([@equal.gsym(@int.int_of_num_exists())]))(vge0_4)
    @tactics.x_choose_then(@term_syntax.parse_term("(m : Num)"))(fn(x124 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s125 = ((x123 : @kernel.Thm) => @tactics.label_tac("veqm", x123))(x124)
      fn(x126 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s125(x126)
      }
    })(t127)
  })
  let t120 = @tactics.use_then("ul0", fn(x112 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let ul0_2 = x112
    let t118 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("(x : Int) < int_of_num(0) → int_of_num(0) <= -x")))(ul0_2)
    let t119 = @simp.rewrite_rule(@list.List([@equal.gsym(@int.int_of_num_exists())]))(t118)
    @tactics.x_choose_then(@term_syntax.parse_term("(n : Num)"))(fn(x115 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s116 = ((x114 : @kernel.Thm) => @tactics.label_tac("ueqn", x114))(x115)
      fn(x117 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s116(x117)
      }
    })(t119)
  })
  let t111 = @tactics.use_then("ul0", fn(x109 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let ul0_1 = x109
    @simp.rewrite_tac(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("(u : Int) < int_of_num(0) → !(int_of_num(0) <= u)")))(ul0_1)]))
  })
  let t108 = @simp.asm_rewrite_tac(@list.List([]))
  let t107 = @simp.rewrite_tac(@list.List([ipow()]))
  let t106 = @tactics.disch_then(fn(x96 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let thm_3 = x96
    @tactics.conjuncts_then2(fn(x98 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let xn0_1 = x98
      @tactics.label_tac("xn0", xn0_1)
    }, fn(x100 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let uv = x100
      @tactics.conjuncts_then2(fn(x102 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let ul0 = x102
        @tactics.label_tac("ul0", ul0)
      }, fn(x104 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let vge0_3 = x104
        @tactics.label_tac("vge0", vge0_3)
      })(uv)
    })(thm_3)
  })
  let t176 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t106), t107), t108), t111), t120), t128), t129), t175), @tactics.all_tac])
  let t95 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Real, ∀ u : Int, ∀ v : Int, !(x == real_of_num(0)) && u < int_of_num(0) && int_of_num(0) <= v → ipow(x, u) * ipow(x, v) == ipow(x, u + v)"), fn(x92 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s93 = ((x91 : @kernel.Thm) => @tactics.label_tac("lem2", x91))(x92)
    fn(x94 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s93(x94)
    }
  })
  let t89 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_pow_add())]))
  let t88 = @simp.rewrite_tac(@list.List([@int.num_of_int_of_num()]))
  let t87 = @simp.rewrite_tac(@list.List([@int.int_of_num_add()]))
  let t86 = @tactics.use_then("vge0", fn(x81 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let vge0_2 = x81
    let t85 = @simp.rewrite_rule(@list.List([@equal.gsym(@int.int_of_num_exists())]))(vge0_2)
    @tactics.x_choose_then(@term_syntax.parse_term("(m : Num)"))(fn(x83 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let thm_2 = x83
      @simp.rewrite_tac(@list.List([thm_2]))
    })(t85)
  })
  let t80 = @tactics.use_then("uge0", fn(x75 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let uge0_2 = x75
    let t79 = @simp.rewrite_rule(@list.List([@equal.gsym(@int.int_of_num_exists())]))(uge0_2)
    @tactics.x_choose_then(@term_syntax.parse_term("(n : Num)"))(fn(x77 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let thm_1 = x77
      @simp.rewrite_tac(@list.List([thm_1]))
    })(t79)
  })
  let t74 = @tactics.use_then("uge0", fn(x69 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let uge0_1 = x69
    @tactics.use_then("vge0", fn(x71 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let vge0_1 = x71
      let t73 = @bool.conj(uge0_1, vge0_1)
      @simp.rewrite_tac(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("int_of_num(0) <= (u : Int) && int_of_num(0) <= (v : Int) → int_of_num(0) <= u + v")))(t73)]))
    })
  })
  let t68 = @simp.asm_rewrite_tac(@list.List([]))
  let t67 = @simp.rewrite_tac(@list.List([ipow()]))
  let t66 = @tactics.disch_then(fn(x56 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let thm = x56
    @tactics.conjuncts_then2(fn(x58 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let xn0 = x58
      @tactics.label_tac("xn0", xn0)
    }, fn(x60 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let uvge0 = x60
      @tactics.conjuncts_then2(fn(x62 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let uge0 = x62
        @tactics.label_tac("uge0", uge0)
      }, fn(x64 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let vge0 = x64
        @tactics.label_tac("vge0", vge0)
      })(uvge0)
    })(thm)
  })
  let t90 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t66), t67), t68), t74), t80), t86), t87), t88), t89), @tactics.all_tac])
  let t207 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("∀ x : Real, ∀ u : Int, ∀ v : Int, !(x == real_of_num(0)) && int_of_num(0) <= u && int_of_num(0) <= v → ipow(x, u) * ipow(x, v) == ipow(x, u + v)"), fn(x53 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s54 = ((x52 : @kernel.Thm) => @tactics.label_tac("lem1", x52))(x53)
    fn(x55 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s54(x55)
    }
  }), t90), t95), t176), t177), t182), t183), t206)
  ipow_add_exp_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ u : Int, ∀ v : Int, !(x == real_of_num(0)) → ipow(x, u) * ipow(x, v) == ipow(x, u + v)"), t207))
}

///|
let ipow_add_exp_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IPOW_ADD_EXP")

///|
/// `IPOW_ADD_EXP`
pub fn ipow_add_exp() -> @kernel.Thm {
  ipow_add_exp_c.get()
}

///|
/// IPOW_EQ_EXP
fn step_7() -> Unit raise {
  let t221 = @simp.rewrite_tac(@list.List([@calc_int.real_of_num_pow()]))
  let t220 = @simp.rewrite_tac(@list.List([@int.num_of_int_of_num()]))
  let t219 = @tactics.use_then("ige0", fn(x214 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let ige0 = x214
    let t218 = @simp.rewrite_rule(@list.List([@equal.gsym(@int.int_of_num_exists())]))(ige0)
    @tactics.choose_then(fn(x216 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let thm_1 = x216
      @simp.rewrite_tac(@list.List([thm_1]))
    })(t218)
  })
  let t213 = @simp.asm_rewrite_tac(@list.List([]))
  let t212 = @tactics.exists_tac(@term_syntax.parse_term("num_of_int((i : Int))"))
  let t211 = @tactics.disch_then(fn(x209 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let thm = x209
    @tactics.label_tac("ige0", thm)
  })
  let t208 = @simp.rewrite_tac(@list.List([ipow()]))
  let t222 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t208), t211), t212), t213), t219), t220), t221)
  ipow_eq_exp_c.set(@tactics.prove(@term_syntax.parse_term("∀ r : Num, ∀ i : Int, int_of_num(0) <= i → (∃ m : Num, m == num_of_int(i) && ipow(real_of_num(r), i) == real_of_num(EXP(r, m)))"), t222))
}

///|
let ipow_eq_exp_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IPOW_EQ_EXP")

///|
/// `IPOW_EQ_EXP`
pub fn ipow_eq_exp() -> @kernel.Thm {
  ipow_eq_exp_c.get()
}

///|
/// IPOW_EQ_EXP_P
fn step_8() -> Unit raise {
  let t261 = @simp.asm_rewrite_tac(@list.List([]))
  let t260 = @tactics.use_then("m1", fn(x247 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let m1 = x247
    @simp.gen_rewrite_tac(fn(x259 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x255 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        (fn(x249 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s250 = @equal.rand_conv(x249)
          fn(x251 : @kernel.Term) -> @kernel.Thm raise {
            s250(x251)
          }
        })((fn(x252 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s253 = @equal.rand_conv(x252)
          fn(x254 : @kernel.Term) -> @kernel.Thm raise {
            s253(x254)
          }
        })(x255))
      })((fn(x256 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s257 = @equal.once_depth_conv(x256)
        fn(x258 : @kernel.Term) -> @kernel.Thm raise {
          s257(x258)
        }
      })(x259))
    }, @list.List([@equal.gsym(@simp.rewrite_rule(@list.List([@int.num_of_int_of_num()]))(m1))]))
  })
  let t246 = @tactics.use_then("pg0", fn(x243 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let pg0_1 = x243
    let t245 = @simp.rewrite_rule(@list.List([@int.arith_rule(@term_syntax.parse_term("(0 < (x : Num)) == (1 <= x)"))]))(pg0_1)
    @simp.rewrite_tac(@list.List([@drule.match_mp(@int.int_of_num_sub())(t245)]))
  })
  let t242 = @tactics.use_then("m", fn(x238 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let m = x238
    @tactics.map_every(fn(x240 : (String, @kernel.Thm)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let pair = x240
      @tactics.label_tac(pair.0, pair.1)
    }, @lib.zip(@list.List(["m1", "m2"]), @bool.conjuncts_rule(m)))
  })
  let t237 = @tactics.use_then("intge0", fn(x232 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let intge0 = x232
    let t236 = @drule.match_mp(@bool.spec(@term_syntax.parse_term("(r : Num)"), ipow_eq_exp()))(intge0)
    @tactics.choose_then(fn(x234 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let thm_1 = x234
      @tactics.label_tac("m", thm_1)
    })(t236)
  })
  let t231 = @tactics.use_then("pm1ge0", fn(x229 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let pm1ge0 = x229
    @tactics.label_tac("intge0", @simp.rewrite_rule(@list.List([@equal.gsym(@int.int_of_num_le())]))(pm1ge0))
  })
  let t228 = @tactics.use_then("pg0", fn(x226 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let pg0 = x226
    @tactics.label_tac("pm1ge0", @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("0 < (p : Num) → 0 <= p - 1")))(pg0))
  })
  let t225 = @tactics.disch_then(fn(x223 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let thm = x223
    @tactics.label_tac("pg0", thm)
  })
  let t262 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t225), t228), t231), t237), t242), t246), t260), t261)
  ipow_eq_exp_p_c.set(@tactics.prove(@term_syntax.parse_term("∀ r : Num, ∀ p : Num, 0 < p → ipow(real_of_num(r), int_of_num(p) - int_of_num(1)) == real_of_num(EXP(r, p - 1))"), t262))
}

///|
let ipow_eq_exp_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IPOW_EQ_EXP_P")

///|
/// `IPOW_EQ_EXP_P`
pub fn ipow_eq_exp_p() -> @kernel.Thm {
  ipow_eq_exp_p_c.get()
}

///|
/// IPOW_BETWEEN
fn step_9() -> Unit raise {
  let t288 = @simp.asm_rewrite_tac(@list.List([]))
  let t287 = @tactics.match_mp_tac(ipow_lt_0())
  let t286 = @simp.asm_rewrite_tac(@list.List([]))
  let t285 = @simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Real) * (b : Real) == b * a"))]))
  let t284 = @tactics.exists_tac(@term_syntax.parse_term("ipow((x : Real), (e : Int))"))
  let t283 = @tactics.match_mp_tac(@real.real_le_lcancel_imp())
  let t282 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_add())]))
  let t289 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_le())])), t282), t283), t284), t285), t286), t287), t288), @tactics.all_tac])
  let t281 = @tactics.subgoal_then(@term_syntax.parse_term("(z : Num) <= (y : Num) + 1"), fn(x278 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s279 = ((x277 : @kernel.Thm) => @tactics.label_tac("zleyp1", x277))(x278)
    fn(x280 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s279(x280)
    }
  })
  let t275 = @simp.asm_rewrite_tac(@list.List([]))
  let t274 = @tactics.match_mp_tac(ipow_lt_0())
  let t273 = @simp.asm_rewrite_tac(@list.List([]))
  let t272 = @simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Real) * (b : Real) == b * a"))]))
  let t271 = @tactics.exists_tac(@term_syntax.parse_term("ipow((x : Real), (e : Int))"))
  let t270 = @tactics.match_mp_tac(@real.real_le_lcancel_imp())
  let t276 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_le())])), t270), t271), t272), t273), t274), t275), @tactics.all_tac])
  let t269 = @tactics.subgoal_then(@term_syntax.parse_term("(y : Num) <= (z : Num)"), fn(x266 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s267 = ((x265 : @kernel.Thm) => @tactics.label_tac("ylez", x265))(x266)
    fn(x268 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s267(x268)
    }
  })
  let t264 = @tactics.disch_then((x263 : @kernel.Thm) => label_conjuncts_tac(@list.List(["xgt0", "ineq1", "ineq2"]), x263))
  let t290 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t264), t269), t276), t281), t289), @int.asm_arith_tac)
  ipow_between_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Num, ∀ z : Num, ∀ e : Int, real_of_num(0) < x && real_of_num(y) * ipow(x, e) <= real_of_num(z) * ipow(x, e) && real_of_num(z) * ipow(x, e) <= (real_of_num(y) + real_of_num(1)) * ipow(x, e) → z == y || z == y + 1"), t290))
}

///|
let ipow_between_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IPOW_BETWEEN")

///|
/// `IPOW_BETWEEN`
pub fn ipow_between() -> @kernel.Thm {
  ipow_between_c.get()
}

///|
/// IPOW_TO_1
fn step_10() -> Unit raise {
  let t292 = @simp.rewrite_tac(@list.List([@int.num_of_int_of_num()]))
  let t291 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(int_of_num(0) <= int_of_num(1)) == true"))]))
  let t293 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([ipow()]))), t291), t292), @int.arith_tac)
  ipow_to_1_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ipow(x, int_of_num(1)) == x"), t293))
}

///|
let ipow_to_1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IPOW_TO_1")

///|
/// `IPOW_TO_1`
pub fn ipow_to_1() -> @kernel.Thm {
  ipow_to_1_c.get()
}

///|
/// IPOW_TO_0
fn step_11() -> Unit raise {
  let t295 = @simp.rewrite_tac(@list.List([@int.num_of_int_of_num()]))
  let t294 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(int_of_num(0) <= int_of_num(0)) == true"))]))
  let t296 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([ipow()]))), t294), t295), @int.arith_tac)
  ipow_to_0_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ipow(x, int_of_num(0)) == real_of_num(1)"), t296))
}

///|
let ipow_to_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IPOW_TO_0")

///|
/// `IPOW_TO_0`
pub fn ipow_to_0() -> @kernel.Thm {
  ipow_to_0_c.get()
}

///|
/// IPOW_LE_1
fn step_12() -> Unit raise {
  let t309 = @simp.asm_rewrite_tac(@list.List([]))
  let t308 = @tactics.match_mp_tac(@real.real_pow_le_1())
  let t307 = @simp.rewrite_tac(@list.List([@int.num_of_int_of_num()]))
  let t306 = @tactics.use_then("egeq0", fn(x301 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let egeq0 = x301
    let t305 = @simp.rewrite_rule(@list.List([@equal.gsym(@int.int_of_num_exists())]))(egeq0)
    @tactics.choose_then(fn(x303 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let thm = x303
      @simp.rewrite_tac(@list.List([thm]))
    })(t305)
  })
  let t300 = @simp.asm_rewrite_tac(@list.List([]))
  let t299 = @tactics.disch_then((x298 : @kernel.Thm) => label_conjuncts_tac(@list.List(["xgeq1", "egeq0"]), x298))
  let t297 = @simp.rewrite_tac(@list.List([ipow()]))
  let t310 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t297), t299), t300), t306), t307), t308), t309)
  ipow_le_1_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ e : Int, real_of_num(1) <= x && int_of_num(0) <= e → real_of_num(1) <= ipow(x, e)"), t310))
}

///|
let ipow_le_1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IPOW_LE_1")

///|
/// `IPOW_LE_1`
pub fn ipow_le_1() -> @kernel.Thm {
  ipow_le_1_c.get()
}

///|
/// IPOW_LT_1
fn step_13() -> Unit raise {
  let t330 = @tactics.use_then("eeqn", fn(x328 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let eeqn = x328
    @simp.rewrite_tac(@list.List([@equal.gsym(eeqn)]))
  })
  let t331 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@int.int_of_num_eq())])), t330), @int.asm_arith_tac), @int.asm_arith_tac])
  let t327 = @tactics.match_mp_tac(@bool.spec(@term_syntax.parse_term("(n : Num)"), @real.real_pow_lt_1()))
  let t326 = @simp.rewrite_tac(@list.List([@int.num_of_int_of_num()]))
  let t325 = @simp.asm_rewrite_tac(@list.List([]))
  let t324 = @tactics.use_then("egt0", fn(x316 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let egt0 = x316
    let t322 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("int_of_num(0) < (e : Int) → int_of_num(0) <= e")))(egt0)
    let t323 = @simp.rewrite_rule(@list.List([@equal.gsym(@int.int_of_num_exists())]))(t322)
    @tactics.choose_then(fn(x319 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s320 = ((x318 : @kernel.Thm) => @tactics.label_tac("eeqn", x318))(x319)
      fn(x321 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s320(x321)
      }
    })(t323)
  })
  let t314 = @kernel.assume_rule(@term_syntax.parse_term("int_of_num(0) < (e : Int)"))
  let t315 = @simp.rewrite_tac(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("int_of_num(0) < (e : Int) → (int_of_num(0) <= e) == true")))(t314)]))
  let t313 = @tactics.disch_then((x312 : @kernel.Thm) => label_conjuncts_tac(@list.List(["xgt1", "egt0"]), x312))
  let t311 = @simp.rewrite_tac(@list.List([ipow()]))
  let t332 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t311), t313), t315), t324), t325), t326), t327), @tactics.conj_tac), t331)
  ipow_lt_1_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ e : Int, real_of_num(1) < x && int_of_num(0) < e → real_of_num(1) < ipow(x, e)"), t332))
}

///|
let ipow_lt_1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IPOW_LT_1")

///|
/// `IPOW_LT_1`
pub fn ipow_lt_1() -> @kernel.Thm {
  ipow_lt_1_c.get()
}

///|
/// IPOW_LE_NUM
fn step_14() -> Unit raise {
  let t381 = @simp.rewrite_tac(@list.List([@real.real_of_num_lt()]))
  let t380 = @tactics.match_mp_tac(ipow_lt_0())
  let t379 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) < (x : Real) → real_of_num(0) <= x")))
  let t378 = @simp.asm_rewrite_tac(@list.List([]))
  let t377 = @simp.rewrite_tac(@list.List([@realax.real_of_num_le()]))
  let t376 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t382 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x375 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x371 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x365 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s366 = @equal.rator_conv(x365)
        fn(x367 : @kernel.Term) -> @kernel.Thm raise {
          s366(x367)
        }
      })((fn(x368 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s369 = @equal.rand_conv(x368)
        fn(x370 : @kernel.Term) -> @kernel.Thm raise {
          s369(x370)
        }
      })(x371))
    })((fn(x372 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s373 = @equal.once_depth_conv(x372)
      fn(x374 : @kernel.Term) -> @kernel.Thm raise {
        s373(x374)
      }
    })(x375))
  }, @list.List([@int.arith_rule(@term_syntax.parse_term("(a : Real) * (b : Real) == b * a"))])), t376), t377), t378), t379), t380), t381), @int.asm_arith_tac)
  let t364 = @simp.rewrite_tac(@list.List([@realax.real_of_num_le()]))
  let t363 = @tactics.match_mp_tac(ipow_le_1())
  let t362 = @simp.asm_rewrite_tac(@list.List([]))
  let t361 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(x : Real) <= (y : Real) && (z : Real) <= (w : Real) → x + z <= y + w")))
  let t360 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_add())]))
  let t383 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("real_of_num(2) * (x : Real) == x + x"))])), t360), t361), t362), t363), t364), @int.asm_arith_tac), t382])
  let t359 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(2) * ipow(real_of_num((r : Num)), (e : Int))"))
  let t358 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t357 = @simp.rewrite_tac(@list.List([ipow_to_1()]))
  let t355 = @simp.rewrite_tac(@list.List([@realax.real_of_num_eq()]))
  let t354 = @tactics.match_mp_tac(ipow_add_exp())
  let t356 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@theorems.eq_sym_eq()])), t354), t355), @int.asm_arith_tac), @tactics.all_tac])
  let t353 = @tactics.subgoal_then(@term_syntax.parse_term("ipow(real_of_num((r : Num)), (e : Int) + int_of_num(1)) == ipow(real_of_num(r), e) * ipow(real_of_num(r), int_of_num(1))"), fn(x351 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let thm = x351
    @simp.rewrite_tac(@list.List([thm]))
  })
  let t350 = @simp.rewrite_tac(@list.List([@arith.add1()]))
  let t349 = @tactics.exists_tac(@term_syntax.parse_term("(e : Int) + int_of_num(1)"))
  let t348 = @tactics.use_then("rgeq2", fn(x341 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let rgeq2 = x341
    let t347 = @drule.match_mp(@kernel.assume_rule(@term_syntax.parse_term("2 <= (r : Num) → (∃ e : Int, int_of_num(0) <= e && real_of_num((n : Num)) <= ipow(real_of_num(r), e))")))(rgeq2)
    @tactics.choose_then(fn(x344 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s345 = ((x343 : @kernel.Thm) => @tactics.label_tac("nleqpow", x343))(x344)
      fn(x346 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s345(x346)
      }
    })(t347)
  })
  let t384 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x338 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s339 = ((x337 : @kernel.Thm) => @tactics.label_tac("rgeq2", x337))(x338)
    fn(x340 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s339(x340)
    }
  }), t348), t349), t350), @tactics.conj_tac), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t353), t356), t357), t358), t359), @tactics.conj_tac), t383)
  let t336 = @simp.rewrite_tac(@list.List([@real.real_of_num_lt()]))
  let t335 = @tactics.match_mp_tac(ipow_lt_0())
  let t334 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) < (x : Real) → real_of_num(0) <= x")))
  let t333 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(int_of_num(0) <= int_of_num(0)) == true"))]))
  let t385 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.exists_tac(@term_syntax.parse_term("int_of_num(0)"))), t333), t334), t335), t336), @int.asm_arith_tac), t384])
  let t386 = @tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @nums.induct_tac), t385)
  let lem1 = @tactics.prove(@term_syntax.parse_term("∀ r : Num, ∀ n : Num, 2 <= r → (∃ e : Int, int_of_num(0) <= e && real_of_num(n) <= ipow(real_of_num(r), e))"), t386)
  let t392 = @simp.asm_rewrite_tac(@list.List([]))
  let t391 = @tactics.exists_tac(@term_syntax.parse_term("(e : Int)"))
  let t390 = @tactics.disch_then(fn(x387 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let thm_1 = x387
    let t389 = @drule.match_mp(lem1)(thm_1)
    @tactics.choose_tac(@bool.spec(@term_syntax.parse_term("(n : Num)"), t389))
  })
  let t393 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t390), t391), t392)
  ipow_le_num_c.set(@tactics.prove(@term_syntax.parse_term("∀ r : Num, ∀ n : Num, 2 <= r → (∃ e : Int, real_of_num(n) <= ipow(real_of_num(r), e))"), t393))
}

///|
let ipow_le_num_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IPOW_LE_NUM")

///|
/// `IPOW_LE_NUM`
pub fn ipow_le_num() -> @kernel.Thm {
  ipow_le_num_c.get()
}

///|
/// IPOW_LE_REAL
fn step_15() -> Unit raise {
  let t409 = @tactics.exists_tac(@term_syntax.parse_term("(e : Int)"))
  let t408 = @tactics.use_then("rgeq2", fn(x405 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let rgeq2 = x405
    let t407 = @drule.match_mp(ipow_le_num())(rgeq2)
    @tactics.choose_tac(@bool.spec(@term_syntax.parse_term("(n : Num)"), t407))
  })
  let t403 = @bool.spec(@term_syntax.parse_term("(z : Real)"), @real.real_arch_simple())
  let t404 = @tactics.choose_then(fn(x400 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s401 = ((x399 : @kernel.Thm) => @tactics.label_tac("nbound", x399))(x400)
    fn(x402 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s401(x402)
    }
  })(t403)
  let t398 = @tactics.disch_then(fn(x395 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s396 = ((x394 : @kernel.Thm) => @tactics.label_tac("rgeq2", x394))(x395)
    fn(x397 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s396(x397)
    }
  })
  let t410 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t398), t404), t408), t409), @int.asm_arith_tac)
  ipow_le_real_c.set(@tactics.prove(@term_syntax.parse_term("∀ r : Num, ∀ z : Real, 2 <= r → (∃ e : Int, z <= ipow(real_of_num(r), e))"), t410))
}

///|
let ipow_le_real_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IPOW_LE_REAL")

///|
/// `IPOW_LE_REAL`
pub fn ipow_le_real() -> @kernel.Thm {
  ipow_le_real_c.get()
}

///|
/// IPOW_LE_REAL_2
fn step_16() -> Unit raise {
  let t451 = @simp.asm_rewrite_tac(@list.List([]))
  let t450 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div())]))
  let t452 = @tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x449 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x445 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x439 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s440 = @equal.rator_conv(x439)
        fn(x441 : @kernel.Term) -> @kernel.Thm raise {
          s440(x441)
        }
      })((fn(x442 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s443 = @equal.rand_conv(x442)
        fn(x444 : @kernel.Term) -> @kernel.Thm raise {
          s443(x444)
        }
      })(x445))
    })((fn(x446 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s447 = @equal.once_depth_conv(x446)
      fn(x448 : @kernel.Term) -> @kernel.Thm raise {
        s447(x448)
      }
    })(x449))
  }, @list.List([@int.arith_rule(@term_syntax.parse_term("(x : Real) == real_of_num(1) * x"))])), t450), t451)
  let t438 = @simp.asm_rewrite_tac(@list.List([]))
  let t453 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@real.real_lt_inv()), t438), t452])
  let t437 = @tactics.match_mp_tac(@real.real_le_inv2())
  let t436 = @simp.gen_rewrite_tac(fn(x435 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x429 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s430 = @equal.rand_conv(x429)
      fn(x431 : @kernel.Term) -> @kernel.Thm raise {
        s430(x431)
      }
    })((fn(x432 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s433 = @equal.once_depth_conv(x432)
      fn(x434 : @kernel.Term) -> @kernel.Thm raise {
        s433(x434)
      }
    })(x435))
  }, @list.List([@equal.gsym(@real.real_inv_inv())]))
  let t428 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("--(e : Int) == e"))]))
  let t427 = @tactics.use_then("rgeq2", fn(x423 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let rgeq2_1 = x423
    let t425 = @simp.rewrite_rule(@list.List([@equal.gsym(@realax.real_of_num_le())]))(rgeq2_1)
    let t426 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("real_of_num(2) <= real_of_num((r : Num)) → !(real_of_num(r) == real_of_num(0))")))(t425)
    @simp.once_rewrite_tac(@list.List([@drule.match_mp(ipow_inv_neg())(t426)]))
  })
  let t422 = @tactics.exists_tac(@term_syntax.parse_term("-(e : Int)"))
  let t421 = @tactics.use_then("rgeq2", fn(x413 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let rgeq2 = x413
    let t419 = @drule.match_mp(ipow_le_real())(rgeq2)
    let t420 = @bool.spec(@term_syntax.parse_term("real_of_num(1) / (z : Real)"), t419)
    @tactics.choose_then(fn(x416 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s417 = ((x415 : @kernel.Thm) => @tactics.label_tac("recip", x415))(x416)
      fn(x418 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s417(x418)
      }
    })(t420)
  })
  let t412 = @tactics.disch_then((x411 : @kernel.Thm) => label_conjuncts_tac(@list.List(["zgt0", "rgeq2"]), x411))
  let t454 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t412), t421), t422), t427), t428), t436), t437), @tactics.conj_tac), t453)
  ipow_le_real_2_c.set(@tactics.prove(@term_syntax.parse_term("∀ r : Num, ∀ z : Real, real_of_num(0) < z && 2 <= r → (∃ e : Int, ipow(real_of_num(r), e) <= z)"), t454))
}

///|
let ipow_le_real_2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IPOW_LE_REAL_2")

///|
/// `IPOW_LE_REAL_2`
pub fn ipow_le_real_2() -> @kernel.Thm {
  ipow_le_real_2_c.get()
}

///|
/// IPOW_MONOTONE
fn step_17() -> Unit raise {
  let t584 = @list.List([@int.asm_arith_tac, @simp.asm_rewrite_tac(@list.List([]))])
  let t583 = @tactics.disch_then(@tactics.disj_cases_tac)
  let t582 = @tactics.use_then("xgeq2", fn(x580 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let xgeq2_1 = x580
    @simp.rewrite_tac(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("2 <= (x : Num) → (x == 0) == false")))(xgeq2_1)]))
  })
  let t579 = @simp.rewrite_tac(@list.List([@equal.gsym(@theorems.imp_imp())]))
  let t578 = @simp.rewrite_tac(@list.List([@arith.le_exp()]))
  let t577 = @simp.rewrite_tac(@list.List([@int.int_of_num_le()]))
  let t576 = @simp.rewrite_tac(@list.List([@realax.real_of_num_le()]))
  let t575 = @simp.rewrite_tac(@list.List([@calc_int.real_of_num_pow()]))
  let t574 = @simp.rewrite_tac(@list.List([@int.num_of_int_of_num()]))
  let t573 = @tactics.use_then("e2pgeq0", fn(x568 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let e2pgeq0 = x568
    let t572 = @simp.rewrite_rule(@list.List([@equal.gsym(@int.int_of_num_exists())]))(e2pgeq0)
    @tactics.choose_then(fn(x570 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let thm_5 = x570
      @simp.rewrite_tac(@list.List([thm_5]))
    })(t572)
  })
  let t567 = @tactics.use_then("e1pgeq0", fn(x562 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let e1pgeq0 = x562
    let t566 = @simp.rewrite_rule(@list.List([@equal.gsym(@int.int_of_num_exists())]))(e1pgeq0)
    @tactics.choose_then(fn(x564 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let thm_4 = x564
      @simp.rewrite_tac(@list.List([thm_4]))
    })(t566)
  })
  let t561 = @simp.asm_rewrite_tac(@list.List([]))
  let t560 = @simp.rewrite_tac(@list.List([ipow()]))
  let t559 = @simp.asm_rewrite_tac(@list.List([]))
  let t558 = @tactics.subgoal_then(@term_syntax.parse_term("((e1 : Int) <= (e2 : Int)) == ((e2' : Int) <= (e1' : Int))"), fn(x556 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let thm_3 = x556
    @simp.rewrite_tac(@list.List([thm_3]))
  })
  let t555 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("-(e2 : Int)")), @int.asm_arith_tac), @tactics.all_tac])
  let t553 = @tactics.choose_then((x552 : @kernel.Thm) => label_conjuncts_tac(@list.List(["e2pgeq0", "e2eq"]), x552))
  let t554 = @tactics.subgoal_then(@term_syntax.parse_term("∃ e2' : Int, int_of_num(0) <= e2' && -(e2 : Int) == e2'"), t553)
  let t551 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("-(e1 : Int)")), @int.asm_arith_tac), @tactics.all_tac])
  let t549 = @tactics.choose_then((x548 : @kernel.Thm) => label_conjuncts_tac(@list.List(["e1pgeq0", "e1eq"]), x548))
  let t550 = @tactics.subgoal_then(@term_syntax.parse_term("∃ e1' : Int, int_of_num(0) <= e1' && -(e1 : Int) == e1'"), t549)
  let t546 = @simp.rewrite_tac(@list.List([@real.real_of_num_lt()]))
  let t545 = @tactics.match_mp_tac(ipow_lt_0())
  let t544 = @tactics.use_then("e1eqinv", fn(x542 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let e1eqinv = x542
    @simp.rewrite_tac(@list.List([@equal.gsym(e1eqinv)]))
  })
  let t541 = @simp.asm_rewrite_tac(@list.List([]))
  let t540 = @tactics.match_mp_tac(@real.real_le_inv2())
  let t547 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@real.real_inv_inv())])), t540), t541), t544), t545), t546), @int.asm_arith_tac), @tactics.all_tac])
  let t539 = @tactics.subgoal_then(@term_syntax.parse_term("ipow(real_of_num((x : Num)), -(e2 : Int)) <= ipow(real_of_num(x), -(e1 : Int))"), fn(x536 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s537 = @tactics.mp_tac(x536)
    fn(x538 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s537(x538)
    }
  })
  let t535 = @simp.asm_rewrite_tac(@list.List([]))
  let t533 = @simp.rewrite_tac(@list.List([@realax.real_of_num_eq()]))
  let t534 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(ipow_inv_neg()), t533), @int.asm_arith_tac), @tactics.all_tac])
  let t532 = @tactics.subgoal_then(@term_syntax.parse_term("ipow(real_of_num((x : Num)), (e2 : Int)) == inv(ipow(real_of_num(x), -e2))"), fn(x529 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s530 = ((x528 : @kernel.Thm) => @tactics.label_tac("e2eqinv", x528))(x529)
    fn(x531 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s530(x531)
    }
  })
  let t526 = @simp.rewrite_tac(@list.List([@realax.real_of_num_eq()]))
  let t527 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(ipow_inv_neg()), t526), @int.asm_arith_tac), @tactics.all_tac])
  let t525 = @tactics.subgoal_then(@term_syntax.parse_term("ipow(real_of_num((x : Num)), (e1 : Int)) == inv(ipow(real_of_num(x), -e1))"), fn(x522 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s523 = ((x521 : @kernel.Thm) => @tactics.label_tac("e1eqinv", x521))(x522)
    fn(x524 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s523(x524)
    }
  })
  let t520 = @tactics.disch_then(fn(x517 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s518 = ((x516 : @kernel.Thm) => @tactics.label_tac("xgeq2", x516))(x517)
    fn(x519 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s518(x519)
    }
  })
  let t515 = @simp.rewrite_tac(@list.List([@equal.gsym(@theorems.imp_imp())]))
  let t585 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(ipow())])), t515), t520), t525), t527), t532), t534), t535), @tactics.disch_tac), t539), t547), t550), t551), t554), t555), t558), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t559), t560), t561), t567), t573), t574), t575), t576), t577), t578), t579), t582), t583), t584)
  let t514 = @tactics.exists_tac(@term_syntax.parse_term("int_of_num(0)"))
  let t586 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.match_mp_tac(@int.int_le_trans())), t514), @int.asm_arith_tac), t585])
  let t587 = @tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("int_of_num(0) <= (e2 : Int)")), t586)
  let t508 = @simp.rewrite_tac(@list.List([@realax.real_of_num_le()]))
  let t509 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(ipow_le_1()), t508), @int.asm_arith_tac)
  let t506 = @simp.rewrite_tac(@list.List([@real.real_of_num_lt()]))
  let t507 = @list.List([@int.arith_tac, @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(ipow_lt_1()), t506), @int.asm_arith_tac)])
  let t505 = @tactics.match_mp_tac(@real.real_lt_inv2())
  let t510 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("real_of_num(1) == inv(real_of_num(1))"))])), t505), @tactics.conj_tac), t507), t509])
  let t504 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1)"))
  let t511 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("∀ y : Real, (x : Real) < y && y <= (z : Real) → x < z"))), t504), @tactics.conj_tac), t510), @tactics.all_tac])
  let t503 = @tactics.subgoal_then(@term_syntax.parse_term("inv(ipow(real_of_num((x : Num)), (e2' : Int))) < ipow(real_of_num(x), (e1 : Int))"), fn(x500 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s501 = ((x499 : @kernel.Thm) => @tactics.label_tac("e2plte1", x499))(x500)
    fn(x502 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s501(x502)
    }
  })
  let t498 = @simp.asm_rewrite_tac(@list.List([]))
  let t497 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("-(e2 : Int)")), @int.asm_arith_tac), @tactics.all_tac])
  let t495 = @tactics.choose_then((x494 : @kernel.Thm) => label_conjuncts_tac(@list.List(["e2pgeq0", "e2eq"]), x494))
  let t496 = @tactics.subgoal_then(@term_syntax.parse_term("∃ e2' : Int, int_of_num(0) < e2' && -(e2 : Int) == e2'"), t495)
  let t492 = @simp.rewrite_tac(@list.List([@realax.real_of_num_eq()]))
  let t493 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(ipow_inv_neg()), t492), @int.asm_arith_tac), @tactics.all_tac])
  let t491 = @tactics.subgoal_then(@term_syntax.parse_term("ipow(real_of_num((x : Num)), (e2 : Int)) == inv(ipow(real_of_num(x), -e2))"), fn(x489 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let thm_2 = x489
    @simp.rewrite_tac(@list.List([thm_2]))
  })
  let t488 = @tactics.disch_then(fn(x485 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s486 = ((x484 : @kernel.Thm) => @tactics.label_tac("xgeq2", x484))(x485)
    fn(x487 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s486(x487)
    }
  })
  let t483 = @simp.rewrite_tac(@list.List([@equal.gsym(@theorems.imp_imp())]))
  let t512 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(ipow())])), t483), t488), t491), t493), t496), t497), t498), t503), t511), @tactics.disch_tac), @int.asm_arith_tac)
  let t482 = @list.List([@int.asm_arith_tac, @simp.asm_rewrite_tac(@list.List([]))])
  let t481 = @tactics.disch_then(@tactics.disj_cases_tac)
  let t480 = @tactics.use_then("xgeq2", fn(x478 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let xgeq2 = x478
    @simp.rewrite_tac(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("2 <= (x : Num) → (x == 0) == false")))(xgeq2)]))
  })
  let t477 = @tactics.disch_then(fn(x474 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s475 = ((x473 : @kernel.Thm) => @tactics.label_tac("xgeq2", x473))(x474)
    fn(x476 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s475(x476)
    }
  })
  let t472 = @simp.rewrite_tac(@list.List([@equal.gsym(@theorems.imp_imp())]))
  let t471 = @simp.rewrite_tac(@list.List([@arith.le_exp()]))
  let t470 = @simp.rewrite_tac(@list.List([@int.int_of_num_le()]))
  let t469 = @simp.rewrite_tac(@list.List([@realax.real_of_num_le()]))
  let t468 = @simp.rewrite_tac(@list.List([@calc_int.real_of_num_pow()]))
  let t467 = @simp.rewrite_tac(@list.List([@int.num_of_int_of_num()]))
  let t464 = @kernel.assume_rule(@term_syntax.parse_term("int_of_num(0) <= (e2 : Int)"))
  let t465 = @simp.rewrite_rule(@list.List([@equal.gsym(@int.int_of_num_exists())]))(t464)
  let t466 = @tactics.choose_then(fn(x462 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let thm_1 = x462
    @simp.rewrite_tac(@list.List([thm_1]))
  })(t465)
  let t459 = @kernel.assume_rule(@term_syntax.parse_term("int_of_num(0) <= (e1 : Int)"))
  let t460 = @simp.rewrite_rule(@list.List([@equal.gsym(@int.int_of_num_exists())]))(t459)
  let t461 = @tactics.choose_then(fn(x457 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let thm = x457
    @simp.rewrite_tac(@list.List([thm]))
  })(t460)
  let t513 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t461), t466), t467), t468), t469), t470), t471), t472), t477), t480), t481), t482), t512])
  let t588 = @list.List([@tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("int_of_num(0) <= (e2 : Int)")), t513), t587])
  let t456 = @class.asm_cases_tac(@term_syntax.parse_term("int_of_num(0) <= (e1 : Int)"))
  let t455 = @simp.rewrite_tac(@list.List([ipow()]))
  let t589 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t455), t456), t588)
  ipow_monotone_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Num, ∀ e1 : Int, ∀ e2 : Int, 2 <= x && ipow(real_of_num(x), e1) <= ipow(real_of_num(x), e2) → e1 <= e2"), t589))
}

///|
let ipow_monotone_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IPOW_MONOTONE")

///|
/// `IPOW_MONOTONE`
pub fn ipow_monotone() -> @kernel.Thm {
  ipow_monotone_c.get()
}

///|
/// IPOW_MONOTONE_2
fn step_18() -> Unit raise {
  let t662 = @tactics.match_mp_tac(@real.real_pow_mono())
  let t661 = @simp.rewrite_tac(@list.List([@int.num_of_int_of_num()]))
  let t660 = @simp.asm_rewrite_tac(@list.List([]))
  let t659 = @tactics.use_then("e2geq0", fn(x653 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let e2geq0 = x653
    let t658 = @simp.rewrite_rule(@list.List([@equal.gsym(@int.int_of_num_exists())]))(e2geq0)
    @tactics.choose_then(fn(x655 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s656 = @tactics.assume_tac(x655)
      fn(x657 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s656(x657)
      }
    })(t658)
  })
  let t652 = @tactics.use_then("e1geq0", fn(x646 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let e1geq0 = x646
    let t651 = @simp.rewrite_rule(@list.List([@equal.gsym(@int.int_of_num_exists())]))(e1geq0)
    @tactics.choose_then(fn(x648 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s649 = @tactics.assume_tac(x648)
      fn(x650 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s649(x650)
      }
    })(t651)
  })
  let t645 = @simp.rewrite_tac(@list.List([ipow()]))
  let t644 = @simp.asm_rewrite_tac(@list.List([]))
  let t643 = @tactics.use_then("xgeq1", fn(x640 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let xgeq1 = x640
    let t642 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("real_of_num(1) <= (x : Real) → real_of_num(0) < x")))(xgeq1)
    @simp.rewrite_tac(@list.List([@drule.match_mp(@bool.spec(@term_syntax.parse_term("(x : Real)"), ipow_lt_0()))(t642)]))
  })
  let t639 = @tactics.match_mp_tac(@real.real_le_inv2())
  let t638 = @simp.asm_rewrite_tac(@list.List([]))
  let t637 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("-(e2 : Int)")), @int.asm_arith_tac), @tactics.all_tac])
  let t635 = @tactics.choose_then((x634 : @kernel.Thm) => label_conjuncts_tac(@list.List(["e2geq0", "e2eq"]), x634))
  let t636 = @tactics.subgoal_then(@term_syntax.parse_term("∃ e2' : Int, int_of_num(0) <= e2' && -(e2 : Int) == e2'"), t635)
  let t633 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("-(e1 : Int)")), @int.asm_arith_tac), @tactics.all_tac])
  let t631 = @tactics.choose_then((x630 : @kernel.Thm) => label_conjuncts_tac(@list.List(["e1geq0", "e1eq"]), x630))
  let t632 = @tactics.subgoal_then(@term_syntax.parse_term("∃ e1' : Int, int_of_num(0) <= e1' && -(e1 : Int) == e1'"), t631)
  let t628 = @kernel.assume_rule(@term_syntax.parse_term("real_of_num(1) <= (x : Real)"))
  let t629 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("real_of_num(1) <= (x : Real) → !(x == real_of_num(0))")))(t628)
  let t663 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@drule.match_mp(ipow_inv_neg())(t629)])), t632), t633), t636), t637), t638), t639), t643), t644), t645), t652), t659), t660), t661), t662), @int.asm_arith_tac)
  let t625 = @simp.asm_rewrite_tac(@list.List([]))
  let t626 = @tactics.then_tac(@tactics.match_mp_tac(ipow_le_1()), t625)
  let t624 = @simp.asm_rewrite_tac(@list.List([]))
  let t623 = @tactics.match_mp_tac(ipow_le_1())
  let t622 = @tactics.match_mp_tac(@real.real_inv_le_1())
  let t621 = @simp.asm_rewrite_tac(@list.List([]))
  let t620 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("-(e1 : Int)")), @int.asm_arith_tac), @tactics.all_tac])
  let t618 = @tactics.choose_then((x617 : @kernel.Thm) => label_conjuncts_tac(@list.List(["e1geq0", "e1eq"]), x617))
  let t619 = @tactics.subgoal_then(@term_syntax.parse_term("∃ e1' : Int, int_of_num(0) <= e1' && -(e1 : Int) == e1'"), t618)
  let t615 = @kernel.assume_rule(@term_syntax.parse_term("real_of_num(1) <= (x : Real)"))
  let t616 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("real_of_num(1) <= (x : Real) → !(x == real_of_num(0))")))(t615)
  let t627 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@drule.match_mp(ipow_inv_neg())(t616)])), t619), t620), t621), t622), t623), t624), t626])
  let t614 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1)"))
  let t664 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t614), @tactics.conj_tac), t627), t663])
  let t613 = @class.asm_cases_tac(@term_syntax.parse_term("int_of_num(0) <= (e2 : Int)"))
  let t665 = @tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(ipow())])), t613), t664)
  let t612 = @tactics.match_mp_tac(@real.real_pow_mono())
  let t611 = @simp.rewrite_tac(@list.List([@int.num_of_int_of_num()]))
  let t610 = @simp.asm_rewrite_tac(@list.List([]))
  let t607 = @kernel.assume_rule(@term_syntax.parse_term("int_of_num(0) <= (e2 : Int)"))
  let t608 = @simp.rewrite_rule(@list.List([@equal.gsym(@int.int_of_num_exists())]))(t607)
  let t609 = @tactics.choose_then(fn(x604 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s605 = @tactics.assume_tac(x604)
    fn(x606 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s605(x606)
    }
  })(t608)
  let t601 = @kernel.assume_rule(@term_syntax.parse_term("int_of_num(0) <= (e1 : Int)"))
  let t602 = @simp.rewrite_rule(@list.List([@equal.gsym(@int.int_of_num_exists())]))(t601)
  let t603 = @tactics.choose_then(fn(x598 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s599 = @tactics.assume_tac(x598)
    fn(x600 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s599(x600)
    }
  })(t602)
  let t597 = @simp.asm_rewrite_tac(@list.List([]))
  let t666 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("int_of_num(0) <= (e2 : Int)"), fn(x594 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s595 = @tactics.assume_tac(x594)
    fn(x596 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s595(x596)
    }
  }), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t597), t603), t609), t610), t611), t612), @int.asm_arith_tac), t665])
  let t593 = @class.asm_cases_tac(@term_syntax.parse_term("int_of_num(0) <= (e1 : Int)"))
  let t592 = @simp.rewrite_tac(@list.List([ipow()]))
  let t591 = @tactics.disch_then((x590 : @kernel.Thm) => label_conjuncts_tac(@list.List(["xgeq1", "e1leqe2"]), x590))
  let t667 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t591), t592), t593), t666)
  ipow_monotone_2_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ e1 : Int, ∀ e2 : Int, real_of_num(1) <= x && e1 <= e2 → ipow(x, e1) <= ipow(x, e2)"), t667))
}

///|
let ipow_monotone_2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IPOW_MONOTONE_2")

///|
/// `IPOW_MONOTONE_2`
pub fn ipow_monotone_2() -> @kernel.Thm {
  ipow_monotone_2_c.get()
}

///|
/// IPOW_MUL_INV_EQ_1
fn step_19() -> Unit raise {
  let t700 = @simp.asm_rewrite_tac(@list.List([]))
  let t699 = @tactics.match_mp_tac(ipow_lt_0())
  let t698 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) < (z : Real) → !(z == real_of_num(0))")))
  let t697 = @tactics.match_mp_tac(@real.real_mul_rinv())
  let t696 = @simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Real) * (y : Real) == y * x"))]))
  let t695 = @tactics.use_then("xneq0", fn(x678 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let xneq0 = x678
    @simp.gen_rewrite_tac(fn(x694 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x690 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        (fn(x686 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          (fn(x680 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
            let s681 = @equal.rator_conv(x680)
            fn(x682 : @kernel.Term) -> @kernel.Thm raise {
              s681(x682)
            }
          })((fn(x683 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
            let s684 = @equal.rand_conv(x683)
            fn(x685 : @kernel.Term) -> @kernel.Thm raise {
              s684(x685)
            }
          })(x686))
        })((fn(x687 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s688 = @equal.rator_conv(x687)
          fn(x689 : @kernel.Term) -> @kernel.Thm raise {
            s688(x689)
          }
        })(x690))
      })((fn(x691 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s692 = @equal.once_depth_conv(x691)
        fn(x693 : @kernel.Term) -> @kernel.Thm raise {
          s692(x693)
        }
      })(x694))
    }, @list.List([@drule.match_mp(ipow_inv_neg())(xneq0)]))
  })
  let t677 = @tactics.subgoal_then(@term_syntax.parse_term("!((x : Real) == real_of_num(0))"), fn(x674 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s675 = ((x673 : @kernel.Thm) => @tactics.label_tac("xneq0", x673))(x674)
    fn(x676 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s675(x676)
    }
  })
  let t672 = @tactics.disch_then(fn(x669 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s670 = ((x668 : @kernel.Thm) => @tactics.label_tac("xgt0", x668))(x669)
    fn(x671 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s670(x671)
    }
  })
  let t701 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t672), t677), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t695), t696), t697), t698), t699), t700)
  ipow_mul_inv_eq_1_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ i : Int, real_of_num(0) < x → ipow(x, i) * ipow(x, -i) == real_of_num(1)"), t701))
}

///|
let ipow_mul_inv_eq_1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IPOW_MUL_INV_EQ_1")

///|
/// `IPOW_MUL_INV_EQ_1`
pub fn ipow_mul_inv_eq_1() -> @kernel.Thm {
  ipow_mul_inv_eq_1_c.get()
}

///|
/// rerror
fn step_20() -> Unit raise {
  rerror_c.set(@define.define_(@term_syntax.parse_term("(rerror : (Real, Real) -> Real)((a : Real), (b : Real)) == abs((b - a) / a)")))
}

///|
let rerror_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("rerror")

///|
/// `rerror`
pub fn rerror() -> @kernel.Thm {
  rerror_c.get()
}

///|
/// closer
fn step_21() -> Unit raise {
  closer_c.set(@define.define_(@term_syntax.parse_term("(closer : (Real, Real, Real) -> Bool)((x : Real), (y : Real), (z : Real)) == (abs(x - z) < abs(y - z))")))
}

///|
let closer_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("closer")

///|
/// `closer`
pub fn closer() -> @kernel.Thm {
  closer_c.get()
}

///|
/// DOUBLE_NOT_ODD
fn step_22() -> Unit raise {
  let t702 = @simp.rewrite_tac(@list.List([@arith.even_double()]))
  let t703 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@arith.not_even())])), t702)
  double_not_odd_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ODD(2 * n) == false"), t703))
}

///|
let double_not_odd_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DOUBLE_NOT_ODD")

///|
/// `DOUBLE_NOT_ODD`
pub fn double_not_odd() -> @kernel.Thm {
  double_not_odd_c.get()
}

///|
/// DOUBLE_NEG_1_ODD
fn step_23() -> Unit raise {
  let t709 = @simp.rewrite_tac(@list.List([@arith.odd_double()]))
  let t708 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("2 * SUC((d : Num)) - 1 == SUC(2 * d)"))]))
  let t707 = @simp.asm_rewrite_tac(@list.List([]))
  let t710 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_then(fn(x704 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let thm = x704
    let t706 = @simp.rewrite_rule(@list.List([@arith.lt_exists()]))(thm)
    @tactics.choose_tac(@simp.rewrite_rule(@list.List([@arith.add()]))(t706))
  })), t707), t708), t709)
  double_neg_1_odd_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Num, 0 < f → ODD(2 * f - 1)"), t710))
}

///|
let double_neg_1_odd_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DOUBLE_NEG_1_ODD")

///|
/// `DOUBLE_NEG_1_ODD`
pub fn double_neg_1_odd() -> @kernel.Thm {
  double_neg_1_odd_c.get()
}

///|
/// REAL_MULT_NOT_0
fn step_24() -> Unit raise {
  real_mult_not_0_c.set(@calc_rat.real_ring(@term_syntax.parse_term("(z : Real) == (x : Real) * (y : Real) && !(z == real_of_num(0)) → !(x == real_of_num(0)) && !(y == real_of_num(0))")))
}

///|
let real_mult_not_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_MULT_NOT_0")

///|
/// `REAL_MULT_NOT_0`
pub fn real_mult_not_0() -> @kernel.Thm {
  real_mult_not_0_c.get()
}

///|
/// EXP_LE_1
fn step_25() -> Unit raise {
  let t719 = @simp.rewrite_tac(@list.List([@arith.le_exp()]))
  let t718 = @simp.gen_rewrite_tac(fn(x717 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x711 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s712 = @equal.rator_conv(x711)
      fn(x713 : @kernel.Term) -> @kernel.Thm raise {
        s712(x713)
      }
    })((fn(x714 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s715 = @equal.rand_conv(x714)
      fn(x716 : @kernel.Term) -> @kernel.Thm raise {
        s715(x716)
      }
    })(x717))
  }, @list.List([@int.arith_rule(@term_syntax.parse_term("1 == EXP((x : Num), 0)"))]))
  let t720 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t718), t719), @class.cond_cases_tac), @list.List([@int.asm_arith_tac, @int.arith_tac]))
  exp_le_1_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Num, ∀ n : Num, !(x == 0) → 1 <= EXP(x, n)"), t720))
}

///|
let exp_le_1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EXP_LE_1")

///|
/// `EXP_LE_1`
pub fn exp_le_1() -> @kernel.Thm {
  exp_le_1_c.get()
}

///|
/// NUM_LE_MUL_1
fn step_26() -> Unit raise {
  let t724 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @int.arith_tac), @int.asm_arith_tac])
  let t725 = @tactics.thenl(@tactics.disj_cases_tac(@int.arith_rule(@term_syntax.parse_term("(b : Num) == 0 || 1 <= b"))), t724)
  let t722 = @tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @int.arith_tac)
  let t723 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @int.arith_tac), t722])
  let t726 = @list.List([@tactics.thenl(@tactics.disj_cases_tac(@int.arith_rule(@term_syntax.parse_term("(b : Num) == 0 || 1 <= b"))), t723), t725])
  let t721 = @tactics.disj_cases_tac(@int.arith_rule(@term_syntax.parse_term("(a : Num) == 0 || 1 <= a")))
  let t727 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t721), t726)
  num_le_mul_1_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ b : Num, 1 <= a * b → 1 <= a"), t727))
}

///|
let num_le_mul_1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NUM_LE_MUL_1")

///|
/// `NUM_LE_MUL_1`
pub fn num_le_mul_1() -> @kernel.Thm {
  num_le_mul_1_c.get()
}

///|
/// is_sup_num
fn step_27() -> Unit raise {
  is_sup_num_c.set(@define.define_(@term_syntax.parse_term("(is_sup_num : ((Num) -> Bool, Num) -> Bool)((s : (Num) -> Bool), (n : Num)) == (IN(n, s) && (∀ n' : Num, IN(n', s) → n' <= n))")))
}

///|
let is_sup_num_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("is_sup_num")

///|
/// `is_sup_num`
pub fn is_sup_num() -> @kernel.Thm {
  is_sup_num_c.get()
}

///|
/// is_sup_int
fn step_28() -> Unit raise {
  is_sup_int_c.set(@define.define_(@term_syntax.parse_term("(is_sup_int : ((Int) -> Bool, Int) -> Bool)((s : (Int) -> Bool), (e : Int)) == (IN(e, s) && (∀ e' : Int, IN(e', s) → e' <= e))")))
}

///|
let is_sup_int_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("is_sup_int")

///|
/// `is_sup_int`
pub fn is_sup_int() -> @kernel.Thm {
  is_sup_int_c.get()
}

///|
/// sup_num
fn step_29() -> Unit raise {
  sup_num_c.set(@define.define_(@term_syntax.parse_term("(sup_num : ((Num) -> Bool) -> Num)((s : (Num) -> Bool)) == select((n : Num) => is_sup_num(s, n))")))
}

///|
let sup_num_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("sup_num")

///|
/// `sup_num`
pub fn sup_num() -> @kernel.Thm {
  sup_num_c.get()
}

///|
/// sup_int
fn step_30() -> Unit raise {
  sup_int_c.set(@define.define_(@term_syntax.parse_term("(sup_int : ((Int) -> Bool) -> Int)((s : (Int) -> Bool)) == select((e : Int) => is_sup_int(s, e))")))
}

///|
let sup_int_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("sup_int")

///|
/// `sup_int`
pub fn sup_int() -> @kernel.Thm {
  sup_int_c.get()
}

///|
/// SUP_NUM_BOUNDED
fn step_31() -> Unit raise {
  let t843 = @tactics.use_then("snote", fn(x838 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let snote_1 = x838
    @tactics.use_then("bound2", fn(x840 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let bound2 = x840
      let t842 = @bool.conj(snote_1, bound2)
      @simp.rewrite_tac(@list.List([@drule.match_mp(@kernel.assume_rule(@term_syntax.parse_term("!((s : (Num) -> Bool) == {}) && (∀ n : Num, IN(n, s) → n <= (b : Num)) → (∃ n' : Num, sup_num(s) == n' && is_sup_num(s, n'))")))(t842)]))
    })
  })
  let t836 = @simp.asm_rewrite_tac(@list.List([]))
  let t834 = @simp.asm_rewrite_tac(@list.List([]))
  let t835 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t834), @tactics.all_tac])
  let t833 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Num, x == SUC((b : Num)) → !IN(x, (s : (Num) -> Bool))"), fn(x831 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let thm_2 = x831
    @tactics.match_mp_tac(@simp.once_rewrite_rule(@list.List([@equal.gsym(@class.contrapos_thm())]))(thm_2))
  })
  let t830 = @tactics.use_then("bound", fn(x827 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let bound_4 = x827
    let t829 = @kernel.assume_rule(@term_syntax.parse_term("IN((n : Num), (s : (Num) -> Bool))"))
    @simp.rewrite_tac(@list.List([@drule.match_mp(bound_4)(t829)]))
  })
  let t826 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("!((n : Num) == SUC((b : Num))) && n <= SUC(b) → n <= b")))
  let t837 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t826), t830), t833), t835), t836), @tactics.all_tac])
  let t844 = @tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, IN(n, (s : (Num) -> Bool)) → n <= (b : Num)"), fn(x823 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s824 = ((x822 : @kernel.Thm) => @tactics.label_tac("bound2", x822))(x823)
    fn(x825 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s824(x825)
    }
  }), t837), t843)
  let t821 = @tactics.use_then("supeq", fn(x814 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let supeq = x814
    @tactics.use_then("alleq", fn(x816 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let alleq = x816
      @tactics.disch_then(fn(x818 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let thm_1 = x818
        let t820 = @drule.match_mp(thm_1)(supeq)
        @simp.rewrite_tac(@list.List([@drule.match_mp(alleq)(t820)]))
      })
    })
  })
  let t813 = @simp.rewrite_tac(@list.List([sup_num()]))
  let t812 = @simp.asm_rewrite_tac(@list.List([]))
  let t810 = @list.List([@tactics.use_then("bound2", fn(x807 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let bound_3 = x807
    let t809 = @kernel.assume_rule(@term_syntax.parse_term("IN(SUC((b : Num)), (s : (Num) -> Bool))"))
    @simp.rewrite_tac(@list.List([@drule.match_mp(bound_3)(t809)]))
  }), @tactics.all_tac])
  let t806 = @tactics.subgoal_then(@term_syntax.parse_term("SUC((b : Num)) <= (x : Num)"), fn(x803 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s804 = @tactics.assume_tac(x803)
    fn(x805 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s804(x805)
    }
  })
  let t802 = @list.List([@tactics.use_then("xins", fn(x798 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let xins = x798
    @tactics.use_then("bound", fn(x800 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let bound_2 = x800
      @simp.rewrite_tac(@list.List([@drule.match_mp(bound_2)(xins)]))
    })
  }), @tactics.all_tac])
  let t797 = @tactics.subgoal_then(@term_syntax.parse_term("(x : Num) <= SUC((b : Num))"), fn(x794 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s795 = @tactics.assume_tac(x794)
    fn(x796 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s795(x796)
    }
  })
  let t793 = @tactics.disch_then((x792 : @kernel.Thm) => label_conjuncts_tac(@list.List(["xins", "bound2"]), x792))
  let t811 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([is_sup_num()]))), t793), t797), t802), t806), t810), @int.asm_arith_tac), @tactics.all_tac])
  let t791 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Num, is_sup_num((s : (Num) -> Bool), x) → x == SUC((b : Num))"), fn(x788 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s789 = ((x787 : @kernel.Thm) => @tactics.label_tac("alleq", x787))(x788)
    fn(x790 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s789(x790)
    }
  })
  let t785 = @simp.asm_rewrite_tac(@list.List([]))
  let t786 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([is_sup_num()])), t785), @tactics.all_tac])
  let t784 = @tactics.subgoal_then(@term_syntax.parse_term("is_sup_num((s : (Num) -> Bool), SUC((b : Num)))"), fn(x781 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s782 = ((x780 : @kernel.Thm) => @tactics.label_tac("supeq", x780))(x781)
    fn(x783 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s782(x783)
    }
  })
  let t845 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("SUC((b : Num))")), t784), t786), t791), t811), t812), t813), @canon.select_elim_tac), @tactics.gen_tac), t821), t844])
  let t779 = @class.asm_cases_tac(@term_syntax.parse_term("IN(SUC((b : Num)), (s : (Num) -> Bool))"))
  let t846 = @tactics.thenl(@tactics.then_tac(@tactics.disch_then((x778 : @kernel.Thm) => label_conjuncts_tac(@list.List(["snote", "bound"]), x778)), t779), t845)
  let t777 = @tactics.use_then("supeq0", fn(x770 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let supeq0 = x770
    @tactics.use_then("all0", fn(x772 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let all0 = x772
      @tactics.disch_then(fn(x774 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let thm = x774
        let t776 = @drule.match_mp(thm)(supeq0)
        @simp.rewrite_tac(@list.List([@drule.match_mp(all0)(t776)]))
      })
    })
  })
  let t769 = @simp.rewrite_tac(@list.List([sup_num()]))
  let t768 = @simp.asm_rewrite_tac(@list.List([]))
  let t766 = @tactics.use_then("bound", fn(x763 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let bound_1 = x763
    let t765 = @kernel.assume_rule(@term_syntax.parse_term("IN((x : Num), (s : (Num) -> Bool))"))
    @simp.rewrite_tac(@list.List([@drule.match_mp(bound_1)(t765)]))
  })
  let t762 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(x : Num) <= 0 → x == 0")))
  let t761 = @tactics.disch_then((x760 : @kernel.Thm) => label_conjuncts_tac(@list.List(["xins", "bound2"]), x760))
  let t767 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([is_sup_num()]))), t761), t762), t766), @tactics.all_tac])
  let t759 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Num, is_sup_num((s : (Num) -> Bool), x) → x == 0"), fn(x756 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s757 = ((x755 : @kernel.Thm) => @tactics.label_tac("all0", x755))(x756)
    fn(x758 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s757(x758)
    }
  })
  let t753 = @simp.asm_rewrite_tac(@list.List([]))
  let t752 = @simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("(x : Num) == 0")))]))
  let t750 = @tactics.use_then("smallestins", fn(x746 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let smallestins = x746
    @tactics.use_then("bound", fn(x748 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let bound = x748
      @simp.rewrite_tac(@list.List([@drule.match_mp(bound)(smallestins)]))
    })
  })
  let t751 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(x : Num) <= 0 → x == 0"))), t750), @tactics.all_tac])
  let t745 = @tactics.subgoal_then(@term_syntax.parse_term("(x : Num) == 0"), fn(x742 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s743 = @tactics.assume_tac(x742)
    fn(x744 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s743(x744)
    }
  })
  let t741 = @tactics.use_then("snote", fn(x736 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let snote = x736
    let t739 = @simp.rewrite_rule(@list.List([@equal.gsym(@sets.member_not_empty())]))(snote)
    let t740 = @drule.match_mp(@simp.rewrite_rule(@list.List([@wf.wf()]))(@wf.wf_num()))(t739)
    @tactics.choose_then((x738 : @kernel.Thm) => label_conjuncts_tac(@list.List(["smallestins", "notins"]), x738))(t740)
  })
  let t735 = @simp.asm_rewrite_tac(@list.List([]))
  let t754 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([is_sup_num()])), t735), t741), t745), t751), t752), t753), @tactics.all_tac])
  let t734 = @tactics.subgoal_then(@term_syntax.parse_term("is_sup_num((s : (Num) -> Bool), 0)"), fn(x731 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s732 = ((x730 : @kernel.Thm) => @tactics.label_tac("supeq0", x730))(x731)
    fn(x733 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s732(x733)
    }
  })
  let t729 = @tactics.exists_tac(@term_syntax.parse_term("0"))
  let t847 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then((x728 : @kernel.Thm) => label_conjuncts_tac(@list.List(["snote", "bound"]), x728)), t729), t734), t754), t759), t767), t768), t769), @canon.select_elim_tac), @tactics.gen_tac), t777), t846])
  let t848 = @tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @nums.induct_tac), t847)
  sup_num_bounded_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : (Num) -> Bool, ∀ b : Num, !(s == {}) && (∀ n : Num, IN(n, s) → n <= b) → (∃ n' : Num, sup_num(s) == n' && is_sup_num(s, n'))"), t848))
}

///|
let sup_num_bounded_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SUP_NUM_BOUNDED")

///|
/// `SUP_NUM_BOUNDED`
pub fn sup_num_bounded() -> @kernel.Thm {
  sup_num_bounded_c.get()
}

///|
/// SUP_INT_BOUNDED
fn step_32() -> Unit raise {
  let t962 = @simp.rewrite_tac(@list.List([@int.num_of_int_of_num()]))
  let t961 = @simp.asm_rewrite_tac(@list.List([]))
  let t960 = @tactics.exists_tac(@term_syntax.parse_term("(e' : Int)"))
  let t959 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t958 = @tactics.use_then("nbounds", fn(x956 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let nbounds = x956
    @tactics.match_mp_tac(nbounds)
  })
  let t955 = @simp.rewrite_tac(@list.List([@int.int_of_num_le()]))
  let t954 = @tactics.use_then("eqepmine", fn(x952 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let eqepmine = x952
    @simp.rewrite_tac(@list.List([eqepmine]))
  })
  let t951 = @tactics.subgoal_then(@term_syntax.parse_term("int_of_num(0) <= (e' : Int) - (e : Int)"), fn(x944 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let thm_4 = x944
    let t950 = @simp.rewrite_rule(@list.List([@equal.gsym(@int.int_of_num_exists())]))(thm_4)
    @tactics.choose_then(fn(x947 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s948 = ((x946 : @kernel.Thm) => @tactics.label_tac("eqepmine", x946))(x947)
      fn(x949 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s948(x949)
      }
    })(t950)
  })
  let t943 = @tactics.use_then("emine", fn(x941 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let emine = x941
    @simp.rewrite_tac(@list.List([@equal.gsym(emine)]))
  })
  let t963 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((z : Int) <= (y : Int)) == (z - (e : Int) <= y - e)"))])), t943), t951), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t954), t955), t958), t959), t960), t961), t962), @int.asm_arith_tac)])
  let t940 = @class.asm_cases_tac(@term_syntax.parse_term("(e' : Int) < (e : Int)"))
  let t939 = @tactics.disch_then(fn(x936 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s937 = ((x935 : @kernel.Thm) => @tactics.label_tac("epins", x935))(x936)
    fn(x938 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s937(x938)
    }
  })
  let t934 = @simp.asm_rewrite_tac(@list.List([]))
  let t933 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(e : Int) - (e' : Int) + e' == e"))]))
  let t932 = @simp.asm_rewrite_tac(@list.List([]))
  let t930 = @tactics.subgoal_then(@term_syntax.parse_term("int_of_num(0) <= (e'' : Int) - (e : Int)"), fn(x928 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let thm_3 = x928
    @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@int.num_of_int_v1()]))(thm_3)]))
  })
  let t927 = @simp.asm_rewrite_tac(@list.List([]))
  let t926 = @tactics.exists_tac(@term_syntax.parse_term("(e'' : Int)"))
  let t931 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("nins", fn(x922 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let nins = x922
    let t925 = @simp.rewrite_rule(@list.List([@sets.in_elim_thm()]))(nins)
    @tactics.choose_then((x924 : @kernel.Thm) => label_conjuncts_tac(@list.List(["eins2", "emine", "eleq"]), x924))(t925)
  }), t926), t927), t930), @list.List([@int.asm_arith_tac])), @tactics.all_tac])
  let t920 = @tactics.choose_then((x919 : @kernel.Thm) => label_conjuncts_tac(@list.List(["eins2", "eleq", "emine"]), x919))
  let t921 = @tactics.subgoal_then(@term_syntax.parse_term("∃ e'' : Int, IN(e'', (s : (Int) -> Bool)) && (e : Int) <= e'' && int_of_num((n' : Num)) == e'' - e"), t920)
  let t918 = @tactics.use_then("issupnum", fn(x916 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let issupnum = x916
    label_conjuncts_tac(@list.List(["nins", "nbounds"]), @simp.rewrite_rule(@list.List([is_sup_num()]))(issupnum))
  })
  let t915 = @simp.rewrite_tac(@list.List([is_sup_int()]))
  let t914 = @simp.asm_rewrite_tac(@list.List([]))
  let t913 = @tactics.use_then("nnote", fn(x906 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let nnote = x906
    @tactics.use_then("bound2", fn(x908 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let bound2 = x908
      let t911 = @bool.conj(nnote, bound2)
      let t912 = @drule.match_mp(sup_num_bounded())(t911)
      @tactics.choose_then((x910 : @kernel.Thm) => label_conjuncts_tac(@list.List(["supnumeq", "issupnum"]), x910))(t912)
    })
  })
  let t905 = @tactics.exists_tac(@term_syntax.parse_term("int_of_num(sup_num({(n : Num) | ∃ e'' : Int, n == num_of_int(e'' - (e : Int)) && IN(e'', (s : (Int) -> Bool)) && e <= e''})) + e"))
  let t903 = @tactics.use_then("bound", fn(x899 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let bound_1 = x899
    @tactics.use_then("eins2", fn(x901 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let eins2 = x901
      @tactics.assume_tac(@drule.match_mp(bound_1)(eins2))
    })
  })
  let t898 = @list.List([@tactics.then_tac(@tactics.use_then("bound", fn(x894 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let bound = x894
    @tactics.use_then("eins", fn(x896 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let eins = x896
      @tactics.assume_tac(@drule.match_mp(bound)(eins))
    })
  }), @int.asm_arith_tac), @tactics.all_tac])
  let t893 = @tactics.subgoal_then(@term_syntax.parse_term("int_of_num(0) <= (b : Int) - (e : Int)"), fn(x891 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let thm_2 = x891
    @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@int.num_of_int_v1()]))(thm_2)]))
  })
  let t890 = @tactics.subgoal_then(@term_syntax.parse_term("int_of_num(0) <= (e'' : Int) - (e : Int)"), fn(x888 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let thm_1 = x888
    @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@int.num_of_int_v1()]))(thm_1)]))
  })
  let t887 = @simp.rewrite_tac(@list.List([@equal.gsym(@int.int_of_num_le())]))
  let t886 = @simp.asm_rewrite_tac(@list.List([]))
  let t885 = @tactics.disch_then(fn(x882 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let thm = x882
    @tactics.choose_then((x884 : @kernel.Thm) => label_conjuncts_tac(@list.List(["eqn", "eins2", "eleq"]), x884))(thm)
  })
  let t881 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t904 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("num_of_int((b : Int) - (e : Int))")), @tactics.gen_tac), t881), t885), t886), t887), t890), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t893), t898), t903), @int.asm_arith_tac), @tactics.all_tac])
  let t879 = @tactics.choose_then(fn(x876 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s877 = ((x875 : @kernel.Thm) => @tactics.label_tac("bound2", x875))(x876)
    fn(x878 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s877(x878)
    }
  })
  let t880 = @tactics.subgoal_then(@term_syntax.parse_term("∃ bn : Num, ∀ n : Num, IN(n, {(n : Num) | ∃ e'' : Int, n == num_of_int(e'' - (e : Int)) && IN(e'', (s : (Int) -> Bool)) && e <= e''}) → n <= bn"), t879)
  let t873 = @simp.rewrite_tac(@list.List([@int.num_of_int_of_num()]))
  let t872 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(e : Int) - e == int_of_num(0)"))]))
  let t871 = @simp.rewrite_tac(@list.List([@int.int_le_refl()]))
  let t870 = @simp.asm_rewrite_tac(@list.List([]))
  let t869 = @tactics.exists_tac(@term_syntax.parse_term("(e : Int)"))
  let t868 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t867 = @tactics.exists_tac(@term_syntax.parse_term("0"))
  let t874 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@sets.member_not_empty())])), t867), t868), t869), t870), t871), t872), t873), @tactics.all_tac])
  let t866 = @tactics.subgoal_then(@term_syntax.parse_term("!({(n : Num) | ∃ e'' : Int, n == num_of_int(e'' - (e : Int)) && IN(e'', (s : (Int) -> Bool)) && e <= e''} == {})"), fn(x863 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s864 = ((x862 : @kernel.Thm) => @tactics.label_tac("nnote", x862))(x863)
    fn(x865 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s864(x865)
    }
  })
  let t860 = @simp.asm_rewrite_tac(@list.List([]))
  let t859 = @tactics.exists_tac(@term_syntax.parse_term("CHOICE((s : (Int) -> Bool))"))
  let t861 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.use_then("snote", fn(x857 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let snote = x857
    @tactics.assume_tac(@drule.match_mp(@sets.choice_def())(snote))
  }), t859), t860), @tactics.all_tac])
  let t855 = @tactics.choose_then(fn(x852 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s853 = ((x851 : @kernel.Thm) => @tactics.label_tac("eins", x851))(x852)
    fn(x854 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s853(x854)
    }
  })
  let t856 = @tactics.subgoal_then(@term_syntax.parse_term("∃ e : Int, IN(e, (s : (Int) -> Bool))"), t855)
  let t850 = @tactics.disch_then((x849 : @kernel.Thm) => label_conjuncts_tac(@list.List(["snote", "bound"]), x849))
  let t964 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t850), t856), t861), t866), t874), t880), t904), t905), t913), t914), t915), t918), t921), t931), t932), t933), t934), @tactics.gen_tac), t939), t940), t963)
  let lem1 = @tactics.prove(@term_syntax.parse_term("∀ s : (Int) -> Bool, ∀ b : Int, !(s == {}) && (∀ e : Int, IN(e, s) → e <= b) → (∃ e' : Int, is_sup_int(s, e'))"), t964)
  let t970 = @simp.asm_rewrite_tac(@list.List([]))
  let t969 = @tactics.exists_tac(@term_syntax.parse_term("(b : Int)"))
  let t968 = @tactics.match_mp_tac(lem1)
  let t967 = @simp.rewrite_tac(@list.List([sup_int()]))
  let t966 = @simp.rewrite_tac(@list.List([]))
  let t965 = @tactics.exists_tac(@term_syntax.parse_term("sup_int((s : (Int) -> Bool))"))
  let t971 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t965), t966), t967), @canon.select_elim_tac), t968), t969), t970)
  sup_int_bounded_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : (Int) -> Bool, ∀ b : Int, !(s == {}) && (∀ e : Int, IN(e, s) → e <= b) → (∃ e' : Int, sup_int(s) == e' && is_sup_int(s, e'))"), t971))
}

///|
let sup_int_bounded_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SUP_INT_BOUNDED")

///|
/// `SUP_INT_BOUNDED`
pub fn sup_int_bounded() -> @kernel.Thm {
  sup_int_bounded_c.get()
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
}

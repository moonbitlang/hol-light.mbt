// Translated from upstream Formal_ineqs/lib/ssrbool.hl; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Formal_ineqs/lib/ssrbool")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// Formal_ineqs/lib/ssrbool.hl:9
fn step_1() -> Unit raise {
  @sections.begin_section("ApplyIff")
}

///|
/// Formal_ineqs/lib/ssrbool.hl:10
fn step_2() -> Unit raise {
  @sections.add_section_var(@kernel.mk_var("P", @term_syntax.parse_type("Bool")))
  @sections.add_section_var(@kernel.mk_var("Q", @term_syntax.parse_type("Bool")))
}

///|
/// Formal_ineqs/lib/ssrbool.hl:11
fn step_3() -> Unit raise {
  @sections.add_section_hyp("eqPQ", @term_syntax.parse_term("(P : Bool) == (Q : Bool)"))
}

///|
/// iffLR
fn step_4() -> Unit raise {
  thm_store.set("iffLR", @sections.section_proof(@list.List([]), @term_syntax.parse_term("(P : Bool) → (Q : Bool)"), @list.List([@ssreflect.done_tac])))
}

///|
/// iffRL
fn step_5() -> Unit raise {
  thm_store.set("iffRL", @sections.section_proof(@list.List([]), @term_syntax.parse_term("(Q : Bool) → (P : Bool)"), @list.List([@ssreflect.done_tac])))
}

///|
/// iffLRn
fn step_6() -> Unit raise {
  thm_store.set("iffLRn", @sections.section_proof(@list.List([]), @term_syntax.parse_term("!(P : Bool) → !(Q : Bool)"), @list.List([@ssreflect.done_tac])))
}

///|
/// iffRLn
fn step_7() -> Unit raise {
  thm_store.set("iffRLn", @sections.section_proof(@list.List([]), @term_syntax.parse_term("!(Q : Bool) → !(P : Bool)"), @list.List([@ssreflect.done_tac])))
}

///|
/// iffLR
fn step_8() -> Unit raise {
  thm_store.set("iffLR#v1", @sections.finalize_theorem(thm_store.get("iffLR")))
}

///|
/// iffRL
fn step_9() -> Unit raise {
  thm_store.set("iffRL#v1", @sections.finalize_theorem(thm_store.get("iffRL")))
}

///|
/// iffLRn
fn step_10() -> Unit raise {
  thm_store.set("iffLRn#v1", @sections.finalize_theorem(thm_store.get("iffLRn")))
}

///|
/// iffRLn
fn step_11() -> Unit raise {
  thm_store.set("iffRLn#v1", @sections.finalize_theorem(thm_store.get("iffRLn")))
}

///|
/// Formal_ineqs/lib/ssrbool.hl:46
fn step_12() -> Unit raise {
  @sections.end_section("ApplyIff")
}

///|
/// is_true_true
fn step_13() -> Unit raise {
  thm_store.set("is_true_true", @sections.section_proof(@list.List([]), @term_syntax.parse_term("true"), @list.List([@ssreflect.done_tac])))
}

///|
/// not_false_is_true
fn step_14() -> Unit raise {
  thm_store.set("not_false_is_true", @sections.section_proof(@list.List([]), @term_syntax.parse_term("!false"), @list.List([@ssreflect.done_tac])))
}

///|
/// isT
fn step_15() -> Unit {
  thm_store.set("isT", thm_store.get("is_true_true"))
}

///|
/// notF
fn step_16() -> Unit {
  thm_store.set("notF", thm_store.get("not_false_is_true"))
}

///|
/// negbT
fn step_17() -> Unit raise {
  thm_store.set("negbT", @sections.section_proof(@list.List(["b"]), @term_syntax.parse_term("(b : Bool) == false → !b"), @list.List([@ssreflect.done_tac])))
}

///|
/// negbTE
fn step_18() -> Unit raise {
  thm_store.set("negbTE", @sections.section_proof(@list.List(["b"]), @term_syntax.parse_term("!(b : Bool) → b == false"), @list.List([@ssreflect.done_tac])))
}

///|
/// negbF
fn step_19() -> Unit raise {
  thm_store.set("negbF", @sections.section_proof(@list.List(["b"]), @term_syntax.parse_term("(b : Bool) → !b == false"), @list.List([@ssreflect.done_tac])))
}

///|
/// negbFE
fn step_20() -> Unit raise {
  thm_store.set("negbFE", @sections.section_proof(@list.List(["b"]), @term_syntax.parse_term("!(b : Bool) == false → b"), @list.List([@ssreflect.done_tac])))
}

///|
/// negbK
fn step_21() -> Unit raise {
  thm_store.set("negbK", @sections.section_proof(@list.List(["b"]), @term_syntax.parse_term("!!(b : Bool) == b"), @list.List([@ssreflect.done_tac])))
}

///|
/// negbNE
fn step_22() -> Unit raise {
  thm_store.set("negbNE", @sections.section_proof(@list.List(["b"]), @term_syntax.parse_term("!!(b : Bool) → b"), @list.List([@ssreflect.done_tac])))
}

///|
/// negb_inj
fn step_23() -> Unit raise {
  let t5 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x4 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("b2", @list.List([])), (x3 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x3), x4), @ssreflect.clear_assumption("b2")), @ssreflect.case), @ssreflect.simp_tac)
  let t6 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x2 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("b1", @list.List([])), (x1 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x1), x2), @ssreflect.clear_assumption("b1")), @ssreflect.case), t5), @ssreflect.done_tac)])
  thm_store.set("negb_inj", @sections.section_proof(@list.List(["b1", "b2"]), @term_syntax.parse_term("!(b1 : Bool) == !(b2 : Bool) → b1 == b2"), t6))
}

///|
/// negbLR
fn step_24() -> Unit raise {
  let t18 = @ssreflect.thm_tac(fn(x16 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    fn(x17 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      ((x14 : @kernel.Thm, x15 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x14, x15))(x16, x17)
    }
  })
  let t20 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.conv_thm_tac(fn(x7 : (@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s8 = @tactics.disch_then(x7)
    fn(x9 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s8(x9)
    }
  }, @ssreflect.thm_tac(fn(x12 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    fn(x13 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      ((x10 : @kernel.Thm, x11 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x10, x11))(x12, x13)
    }
  }))), (x19 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("negbK", @list.List([thm_store.get("negbK")])), t18, x19)), @ssreflect.done_tac)])
  thm_store.set("negbLR", @sections.section_proof(@list.List(["b", "c"]), @term_syntax.parse_term("(b : Bool) == !(c : Bool) → !b == c"), t20))
}

///|
/// negbRL
fn step_25() -> Unit raise {
  let t34 = @ssreflect.thm_tac(fn(x32 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    fn(x33 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      ((x30 : @kernel.Thm, x31 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x30, x31))(x32, x33)
    }
  })
  let t28 = @ssreflect.thm_tac(fn(x26 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    fn(x27 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      ((x24 : @kernel.Thm, x25 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x24, x25))(x26, x27)
    }
  })
  let t36 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.conv_thm_tac(fn(x21 : (@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s22 = @tactics.disch_then(x21)
    fn(x23 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s22(x23)
    }
  }, (x29 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t28, x29))), (x35 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("negbK", @list.List([thm_store.get("negbK")])), t34, x35)), @ssreflect.done_tac)])
  thm_store.set("negbRL", @sections.section_proof(@list.List(["b", "c"]), @term_syntax.parse_term("!(b : Bool) == (c : Bool) → b == !c"), t36))
}

///|
/// contra
fn step_26() -> Unit raise {
  let t41 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x40 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("c", @list.List([])), (x39 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x39), x40), @ssreflect.clear_assumption("c")), @ssreflect.case), @ssreflect.simp_tac)
  let t42 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x38 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("b", @list.List([])), (x37 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x37), x38), @ssreflect.clear_assumption("b")), @ssreflect.case), t41)])
  thm_store.set("contra", @sections.section_proof(@list.List(["c", "b"]), @term_syntax.parse_term("((c : Bool) → (b : Bool)) → !b → !c"), t42))
}

///|
/// contraNN
fn step_27() -> Unit {
  thm_store.set("contraNN", thm_store.get("contra"))
}

///|
/// contraL
fn step_28() -> Unit raise {
  let t57 = @ssreflect.thm_tac(fn(x55 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    fn(x56 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      ((x53 : @kernel.Thm, x54 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x53, x54))(x55, x56)
    }
  })
  let t59 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((fn(x43 : (@ssreflect.ArgType) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let arg_tac = x43
    (x51 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("contra", @list.List([thm_store.get("contra")])), fn(x45 : @ssreflect.ArgType) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let fst_arg = x45
      (x50 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("h", @list.List([])), fn(x47 : @ssreflect.ArgType) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let snd_arg = x47
        (x49 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.combine_args_then(arg_tac, fst_arg, snd_arg, x49)
      }, x50)
    }, x51)
  })((x52 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x52)), @tactics.beta_tac), (x58 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("negbK", @list.List([thm_store.get("negbK")])), t57, x58)), @ssreflect.done_tac)
  let t60 = @list.List([@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["h"]))), t59])
  thm_store.set("contraL", @sections.section_proof(@list.List(["c", "b"]), @term_syntax.parse_term("((c : Bool) → !(b : Bool)) → b → !c"), t60))
}

///|
/// contraR
fn step_29() -> Unit raise {
  let t75 = @ssreflect.thm_tac(fn(x73 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    fn(x74 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      ((x71 : @kernel.Thm, x72 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x71, x72))(x73, x74)
    }
  })
  let t77 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((fn(x61 : (@ssreflect.ArgType) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let arg_tac = x61
    (x69 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("contra", @list.List([thm_store.get("contra")])), fn(x63 : @ssreflect.ArgType) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let fst_arg = x63
      (x68 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("h", @list.List([])), fn(x65 : @ssreflect.ArgType) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let snd_arg = x65
        (x67 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.combine_args_then(arg_tac, fst_arg, snd_arg, x67)
      }, x68)
    }, x69)
  })((x70 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x70)), @tactics.beta_tac), (x76 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("negbK", @list.List([thm_store.get("negbK")])), t75, x76)), @ssreflect.done_tac)
  let t78 = @list.List([@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["h"]))), t77])
  thm_store.set("contraR", @sections.section_proof(@list.List(["c", "b"]), @term_syntax.parse_term("(!(c : Bool) → (b : Bool)) → !b → c"), t78))
}

///|
/// contraLR
fn step_30() -> Unit raise {
  let t93 = @ssreflect.thm_tac(fn(x91 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    fn(x92 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      ((x89 : @kernel.Thm, x90 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x89, x90))(x91, x92)
    }
  })
  let t95 = @ssreflect.repeat_tactic(1L, 9L, (x94 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("negbK", @list.List([thm_store.get("negbK")])), t93, x94))
  let t96 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((fn(x79 : (@ssreflect.ArgType) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let arg_tac = x79
    (x87 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("contra", @list.List([thm_store.get("contra")])), fn(x81 : @ssreflect.ArgType) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let fst_arg = x81
      (x86 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("h", @list.List([])), fn(x83 : @ssreflect.ArgType) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let snd_arg = x83
        (x85 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.combine_args_then(arg_tac, fst_arg, snd_arg, x85)
      }, x86)
    }, x87)
  })((x88 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x88)), @tactics.beta_tac), t95), @ssreflect.done_tac)
  let t97 = @list.List([@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["h"]))), t96])
  thm_store.set("contraLR", @sections.section_proof(@list.List(["c", "b"]), @term_syntax.parse_term("(!(c : Bool) → !(b : Bool)) → b → c"), t97))
}

///|
/// contraT
fn step_31() -> Unit raise {
  thm_store.set("contraT", @sections.section_proof(@list.List(["b"]), @term_syntax.parse_term("(!(b : Bool) → false) → b"), @list.List([@ssreflect.done_tac])))
}

///|
/// wlog_neg
fn step_32() -> Unit raise {
  let t100 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x99 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("b", @list.List([])), (x98 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x98), x99), @ssreflect.clear_assumption("b")), @ssreflect.case), @ssreflect.simp_tac)])
  thm_store.set("wlog_neg", @sections.section_proof(@list.List(["b"]), @term_syntax.parse_term("(!(b : Bool) → b) → b"), t100))
}

///|
/// contraFT
fn step_33() -> Unit raise {
  let t105 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x104 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("c", @list.List([])), (x103 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x103), x104), @ssreflect.clear_assumption("c")), @ssreflect.case), @ssreflect.simp_tac)
  let t106 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x102 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("b", @list.List([])), (x101 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x101), x102), @ssreflect.clear_assumption("b")), @ssreflect.case), t105)])
  thm_store.set("contraFT", @sections.section_proof(@list.List(["c", "b"]), @term_syntax.parse_term("(!(c : Bool) → (b : Bool)) → b == false → c"), t106))
}

///|
/// contraFN
fn step_34() -> Unit raise {
  let t111 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x110 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("c", @list.List([])), (x109 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x109), x110), @ssreflect.clear_assumption("c")), @ssreflect.case), @ssreflect.simp_tac)
  let t112 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x108 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("b", @list.List([])), (x107 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x107), x108), @ssreflect.clear_assumption("b")), @ssreflect.case), t111)])
  thm_store.set("contraFN", @sections.section_proof(@list.List(["c", "b"]), @term_syntax.parse_term("((c : Bool) → (b : Bool)) → b == false → !c"), t112))
}

///|
/// contraTF
fn step_35() -> Unit raise {
  let t117 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x116 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("c", @list.List([])), (x115 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x115), x116), @ssreflect.clear_assumption("c")), @ssreflect.case), @ssreflect.simp_tac)
  let t118 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x114 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("b", @list.List([])), (x113 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x113), x114), @ssreflect.clear_assumption("b")), @ssreflect.case), t117)])
  thm_store.set("contraTF", @sections.section_proof(@list.List(["c", "b"]), @term_syntax.parse_term("((c : Bool) → !(b : Bool)) → b → c == false"), t118))
}

///|
/// contraNF
fn step_36() -> Unit raise {
  let t123 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x122 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("c", @list.List([])), (x121 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x121), x122), @ssreflect.clear_assumption("c")), @ssreflect.case), @ssreflect.simp_tac)
  let t124 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x120 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("b", @list.List([])), (x119 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x119), x120), @ssreflect.clear_assumption("b")), @ssreflect.case), t123)])
  thm_store.set("contraNF", @sections.section_proof(@list.List(["c", "b"]), @term_syntax.parse_term("((c : Bool) → (b : Bool)) → !b → c == false"), t124))
}

///|
/// contraFF
fn step_37() -> Unit raise {
  let t129 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x128 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("c", @list.List([])), (x127 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x127), x128), @ssreflect.clear_assumption("c")), @ssreflect.case), @ssreflect.simp_tac)
  let t130 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x126 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("b", @list.List([])), (x125 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x125), x126), @ssreflect.clear_assumption("b")), @ssreflect.case), t129)])
  thm_store.set("contraFF", @sections.section_proof(@list.List(["c", "b"]), @term_syntax.parse_term("((c : Bool) → (b : Bool)) → b == false → c == false"), t130))
}

///|
/// isSome
fn step_38() -> Unit raise {
  thm_store.set("isSome", @define.define_(@term_syntax.parse_term("(isSome : (Option[_]) -> Bool)(NONE) == false && (∀ x : _, isSome(SOME(x)) == true)")))
}

///|
/// Formal_ineqs/lib/ssrbool.hl:210
fn step_39() -> Unit raise {
  @sections.begin_section("BoolIf")
}

///|
/// Formal_ineqs/lib/ssrbool.hl:211
fn step_40() -> Unit raise {
  @sections.add_section_var(@kernel.mk_var("vT", @term_syntax.parse_type("A")))
  @sections.add_section_var(@kernel.mk_var("vF", @term_syntax.parse_type("A")))
}

///|
/// Formal_ineqs/lib/ssrbool.hl:212
fn step_41() -> Unit raise {
  @sections.add_section_var(@kernel.mk_var("f", @term_syntax.parse_type("(A) -> B")))
}

///|
/// Formal_ineqs/lib/ssrbool.hl:213
fn step_42() -> Unit raise {
  @sections.add_section_var(@kernel.mk_var("b", @term_syntax.parse_type("Bool")))
}

///|
/// if_same
fn step_43() -> Unit raise {
  let t133 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x132 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("b", @list.List([])), (x131 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x131), x132), @ssreflect.clear_assumption("b")), @ssreflect.case), @ssreflect.simp_tac), @ssreflect.done_tac)])
  thm_store.set("if_same", @sections.section_proof(@list.List([]), @term_syntax.parse_term("(if (b : Bool) { (vT : _) } else { vT }) == vT"), t133))
}

///|
/// if_neg
fn step_44() -> Unit raise {
  let t136 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x135 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("b", @list.List([])), (x134 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x134), x135), @ssreflect.clear_assumption("b")), @ssreflect.case), @ssreflect.simp_tac), @ssreflect.done_tac)])
  thm_store.set("if_neg", @sections.section_proof(@list.List([]), @term_syntax.parse_term("(if !(b : Bool) { (vT : _) } else { (vF : _) }) == (if b { vF } else { vT })"), t136))
}

///|
/// fun_if
fn step_45() -> Unit raise {
  let t139 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x138 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("b", @list.List([])), (x137 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x137), x138), @ssreflect.clear_assumption("b")), @ssreflect.case), @ssreflect.simp_tac), @ssreflect.done_tac)])
  thm_store.set("fun_if", @sections.section_proof(@list.List([]), @term_syntax.parse_term("(f : (_) -> _)(if (b : Bool) { (vT : _) } else { (vF : _) }) == (if b { f(vT) } else { f(vF) })"), t139))
}

///|
/// if_arg
fn step_46() -> Unit raise {
  let t142 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x141 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("b", @list.List([])), (x140 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x140), x141), @ssreflect.clear_assumption("b")), @ssreflect.case), @ssreflect.simp_tac), @ssreflect.done_tac)])
  thm_store.set("if_arg", @sections.section_proof(@list.List(["fT", "fF", "x"]), @term_syntax.parse_term("COND((b : Bool), (fT : (A) -> B), (fF : (A) -> B), (x : A)) == (if b { fT(x) } else { fF(x) })"), t142))
}

///|
/// if_same
fn step_47() -> Unit raise {
  thm_store.set("if_same#v1", @sections.finalize_theorem(thm_store.get("if_same")))
}

///|
/// if_neg
fn step_48() -> Unit raise {
  thm_store.set("if_neg#v1", @sections.finalize_theorem(thm_store.get("if_neg")))
}

///|
/// fun_if
fn step_49() -> Unit raise {
  thm_store.set("fun_if#v1", @sections.finalize_theorem(thm_store.get("fun_if")))
}

///|
/// if_arg
fn step_50() -> Unit raise {
  thm_store.set("if_arg#v1", @sections.finalize_theorem(thm_store.get("if_arg")))
}

///|
/// Formal_ineqs/lib/ssrbool.hl:248
fn step_51() -> Unit raise {
  @sections.end_section("BoolIf")
}

///|
/// andTb
fn step_52() -> Unit raise {
  thm_store.set("andTb", @sections.section_proof(@list.List(["b"]), @term_syntax.parse_term("(true && (b : Bool)) == b"), @list.List([@ssreflect.done_tac])))
}

///|
/// andFb
fn step_53() -> Unit raise {
  thm_store.set("andFb", @sections.section_proof(@list.List(["b"]), @term_syntax.parse_term("(false && (b : Bool)) == false"), @list.List([@ssreflect.done_tac])))
}

///|
/// andbT
fn step_54() -> Unit raise {
  thm_store.set("andbT", @sections.section_proof(@list.List(["b"]), @term_syntax.parse_term("((b : Bool) && true) == b"), @list.List([@ssreflect.done_tac])))
}

///|
/// andbF
fn step_55() -> Unit raise {
  thm_store.set("andbF", @sections.section_proof(@list.List(["b"]), @term_syntax.parse_term("((b : Bool) && false) == false"), @list.List([@ssreflect.done_tac])))
}

///|
/// andbb
fn step_56() -> Unit raise {
  thm_store.set("andbb", @sections.section_proof(@list.List(["b"]), @term_syntax.parse_term("((b : Bool) && b) == b"), @list.List([@ssreflect.done_tac])))
}

///|
/// andbC
fn step_57() -> Unit raise {
  let t147 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x146 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("c", @list.List([])), (x145 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x145), x146), @ssreflect.clear_assumption("c")), @ssreflect.case), @ssreflect.simp_tac)
  let t148 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x144 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("b", @list.List([])), (x143 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x143), x144), @ssreflect.clear_assumption("b")), @ssreflect.case), t147), @ssreflect.done_tac)])
  thm_store.set("andbC", @sections.section_proof(@list.List(["b", "c"]), @term_syntax.parse_term("((b : Bool) && (c : Bool)) == (c && b)"), t148))
}

///|
/// andbA
fn step_58() -> Unit raise {
  let t153 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x152 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("c", @list.List([])), (x151 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x151), x152), @ssreflect.clear_assumption("c")), @ssreflect.case), @ssreflect.simp_tac)
  let t154 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x150 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("b", @list.List([])), (x149 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x149), x150), @ssreflect.clear_assumption("b")), @ssreflect.case), t153), @ssreflect.done_tac)])
  thm_store.set("andbA", @sections.section_proof(@list.List(["b", "c", "p"]), @term_syntax.parse_term("((b : Bool) && (c : Bool) && (p : Bool)) == ((b && c) && p)"), t154))
}

///|
/// andbCA
fn step_59() -> Unit raise {
  let t159 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x158 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("c", @list.List([])), (x157 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x157), x158), @ssreflect.clear_assumption("c")), @ssreflect.case), @ssreflect.simp_tac)
  let t160 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x156 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("b", @list.List([])), (x155 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x155), x156), @ssreflect.clear_assumption("b")), @ssreflect.case), t159), @ssreflect.done_tac)])
  thm_store.set("andbCA", @sections.section_proof(@list.List(["b", "c", "p"]), @term_syntax.parse_term("((b : Bool) && (c : Bool) && (p : Bool)) == (c && b && p)"), t160))
}

///|
/// andbAC
fn step_60() -> Unit raise {
  let t165 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x164 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("c", @list.List([])), (x163 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x163), x164), @ssreflect.clear_assumption("c")), @ssreflect.case), @ssreflect.simp_tac)
  let t166 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x162 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("b", @list.List([])), (x161 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x161), x162), @ssreflect.clear_assumption("b")), @ssreflect.case), t165), @ssreflect.done_tac)])
  thm_store.set("andbAC", @sections.section_proof(@list.List(["b", "c", "p"]), @term_syntax.parse_term("(((b : Bool) && (c : Bool)) && (p : Bool)) == ((b && p) && c)"), t166))
}

///|
/// orTb
fn step_61() -> Unit raise {
  thm_store.set("orTb", @sections.section_proof(@list.List(["b"]), @term_syntax.parse_term("(true || (b : Bool)) == true"), @list.List([@ssreflect.done_tac])))
}

///|
/// orFb
fn step_62() -> Unit raise {
  thm_store.set("orFb", @sections.section_proof(@list.List(["b"]), @term_syntax.parse_term("(false || (b : Bool)) == b"), @list.List([@ssreflect.done_tac])))
}

///|
/// orbT
fn step_63() -> Unit raise {
  thm_store.set("orbT", @sections.section_proof(@list.List(["b"]), @term_syntax.parse_term("((b : Bool) || true) == true"), @list.List([@ssreflect.done_tac])))
}

///|
/// orbF
fn step_64() -> Unit raise {
  thm_store.set("orbF", @sections.section_proof(@list.List(["b"]), @term_syntax.parse_term("((b : Bool) || false) == b"), @list.List([@ssreflect.done_tac])))
}

///|
/// orbb
fn step_65() -> Unit raise {
  thm_store.set("orbb", @sections.section_proof(@list.List(["b"]), @term_syntax.parse_term("((b : Bool) || b) == b"), @list.List([@ssreflect.done_tac])))
}

///|
/// orbC
fn step_66() -> Unit raise {
  let t171 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x170 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("c", @list.List([])), (x169 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x169), x170), @ssreflect.clear_assumption("c")), @ssreflect.case), @ssreflect.simp_tac)
  let t172 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x168 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("b", @list.List([])), (x167 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x167), x168), @ssreflect.clear_assumption("b")), @ssreflect.case), t171), @ssreflect.done_tac)])
  thm_store.set("orbC", @sections.section_proof(@list.List(["b", "c"]), @term_syntax.parse_term("((b : Bool) || (c : Bool)) == (c || b)"), t172))
}

///|
/// orbA
fn step_67() -> Unit raise {
  let t177 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x176 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("c", @list.List([])), (x175 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x175), x176), @ssreflect.clear_assumption("c")), @ssreflect.case), @ssreflect.simp_tac)
  let t178 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x174 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("b", @list.List([])), (x173 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x173), x174), @ssreflect.clear_assumption("b")), @ssreflect.case), t177), @ssreflect.done_tac)])
  thm_store.set("orbA", @sections.section_proof(@list.List(["b", "c", "p"]), @term_syntax.parse_term("((b : Bool) || (c : Bool) || (p : Bool)) == ((b || c) || p)"), t178))
}

///|
/// orbCA
fn step_68() -> Unit raise {
  let t183 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x182 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("c", @list.List([])), (x181 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x181), x182), @ssreflect.clear_assumption("c")), @ssreflect.case), @ssreflect.simp_tac)
  let t184 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x180 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("b", @list.List([])), (x179 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x179), x180), @ssreflect.clear_assumption("b")), @ssreflect.case), t183), @ssreflect.done_tac)])
  thm_store.set("orbCA", @sections.section_proof(@list.List(["b", "c", "p"]), @term_syntax.parse_term("((b : Bool) || (c : Bool) || (p : Bool)) == (c || b || p)"), t184))
}

///|
/// orbAC
fn step_69() -> Unit raise {
  let t189 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x188 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("c", @list.List([])), (x187 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x187), x188), @ssreflect.clear_assumption("c")), @ssreflect.case), @ssreflect.simp_tac)
  let t190 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x186 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("b", @list.List([])), (x185 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x185), x186), @ssreflect.clear_assumption("b")), @ssreflect.case), t189), @ssreflect.done_tac)])
  thm_store.set("orbAC", @sections.section_proof(@list.List(["b", "c", "p"]), @term_syntax.parse_term("(((b : Bool) || (c : Bool)) || (p : Bool)) == ((b || p) || c)"), t190))
}

///|
/// andbN
fn step_70() -> Unit raise {
  let t193 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x192 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("b", @list.List([])), (x191 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x191), x192), @ssreflect.clear_assumption("b")), @ssreflect.case), @ssreflect.simp_tac), @ssreflect.done_tac)])
  thm_store.set("andbN", @sections.section_proof(@list.List(["b"]), @term_syntax.parse_term("((b : Bool) && !b) == false"), t193))
}

///|
/// andNb
fn step_71() -> Unit raise {
  let t196 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x195 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("b", @list.List([])), (x194 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x194), x195), @ssreflect.clear_assumption("b")), @ssreflect.case), @ssreflect.simp_tac), @ssreflect.done_tac)])
  thm_store.set("andNb", @sections.section_proof(@list.List(["b"]), @term_syntax.parse_term("(!(b : Bool) && b) == false"), t196))
}

///|
/// orbN
fn step_72() -> Unit raise {
  let t199 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x198 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("b", @list.List([])), (x197 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x197), x198), @ssreflect.clear_assumption("b")), @ssreflect.case), @ssreflect.simp_tac), @ssreflect.done_tac)])
  thm_store.set("orbN", @sections.section_proof(@list.List(["b"]), @term_syntax.parse_term("(b : Bool) || !b"), t199))
}

///|
/// orNb
fn step_73() -> Unit raise {
  let t202 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x201 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("b", @list.List([])), (x200 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x200), x201), @ssreflect.clear_assumption("b")), @ssreflect.case), @ssreflect.simp_tac), @ssreflect.done_tac)])
  thm_store.set("orNb", @sections.section_proof(@list.List(["b"]), @term_syntax.parse_term("!(b : Bool) || b"), t202))
}

///|
/// andb_orl
fn step_74() -> Unit raise {
  let t207 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x206 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("c", @list.List([])), (x205 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x205), x206), @ssreflect.clear_assumption("c")), @ssreflect.case), @ssreflect.simp_tac)
  let t208 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x204 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("b", @list.List([])), (x203 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x203), x204), @ssreflect.clear_assumption("b")), @ssreflect.case), t207), @ssreflect.done_tac)])
  thm_store.set("andb_orl", @sections.section_proof(@list.List(["b", "c", "p"]), @term_syntax.parse_term("(((b : Bool) || (c : Bool)) && (p : Bool)) == (b && p || c && p)"), t208))
}

///|
/// andb_orr
fn step_75() -> Unit raise {
  let t213 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x212 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("c", @list.List([])), (x211 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x211), x212), @ssreflect.clear_assumption("c")), @ssreflect.case), @ssreflect.simp_tac)
  let t214 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x210 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("b", @list.List([])), (x209 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x209), x210), @ssreflect.clear_assumption("b")), @ssreflect.case), t213), @ssreflect.done_tac)])
  thm_store.set("andb_orr", @sections.section_proof(@list.List(["b", "c", "p"]), @term_syntax.parse_term("((b : Bool) && ((c : Bool) || (p : Bool))) == (b && c || b && p)"), t214))
}

///|
/// orb_andl
fn step_76() -> Unit raise {
  let t219 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x218 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("c", @list.List([])), (x217 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x217), x218), @ssreflect.clear_assumption("c")), @ssreflect.case), @ssreflect.simp_tac)
  let t220 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x216 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("b", @list.List([])), (x215 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x215), x216), @ssreflect.clear_assumption("b")), @ssreflect.case), t219), @ssreflect.done_tac)])
  thm_store.set("orb_andl", @sections.section_proof(@list.List(["b", "c", "p"]), @term_syntax.parse_term("((b : Bool) && (c : Bool) || (p : Bool)) == ((b || p) && (c || p))"), t220))
}

///|
/// orb_andr
fn step_77() -> Unit raise {
  let t225 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x224 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("c", @list.List([])), (x223 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x223), x224), @ssreflect.clear_assumption("c")), @ssreflect.case), @ssreflect.simp_tac)
  let t226 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x222 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("b", @list.List([])), (x221 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x221), x222), @ssreflect.clear_assumption("b")), @ssreflect.case), t225), @ssreflect.done_tac)])
  thm_store.set("orb_andr", @sections.section_proof(@list.List(["b", "c", "p"]), @term_syntax.parse_term("((b : Bool) || (c : Bool) && (p : Bool)) == ((b || c) && (b || p))"), t226))
}

///|
/// andb_idl
fn step_78() -> Unit raise {
  let t231 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x230 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("b", @list.List([])), (x229 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x229), x230), @ssreflect.clear_assumption("b")), @ssreflect.case), @ssreflect.simp_tac)
  let t232 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x228 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("a", @list.List([])), (x227 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x227), x228), @ssreflect.clear_assumption("a")), @ssreflect.case), t231), @ssreflect.done_tac)])
  thm_store.set("andb_idl", @sections.section_proof(@list.List(["a", "b"]), @term_syntax.parse_term("((b : Bool) → (a : Bool)) → (a && b) == b"), t232))
}

///|
/// andb_idr
fn step_79() -> Unit raise {
  let t237 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x236 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("b", @list.List([])), (x235 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x235), x236), @ssreflect.clear_assumption("b")), @ssreflect.case), @ssreflect.simp_tac)
  let t238 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x234 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("a", @list.List([])), (x233 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x233), x234), @ssreflect.clear_assumption("a")), @ssreflect.case), t237), @ssreflect.done_tac)])
  thm_store.set("andb_idr", @sections.section_proof(@list.List(["a", "b"]), @term_syntax.parse_term("((a : Bool) → (b : Bool)) → (a && b) == a"), t238))
}

///|
/// andb_id2l
fn step_80() -> Unit raise {
  let t241 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x240 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("a", @list.List([])), (x239 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x239), x240), @ssreflect.clear_assumption("a")), @ssreflect.case), @ssreflect.simp_tac), @ssreflect.done_tac)])
  thm_store.set("andb_id2l", @sections.section_proof(@list.List(["a", "b", "c"]), @term_syntax.parse_term("((a : Bool) → (b : Bool) == (c : Bool)) → (a && b) == (a && c)"), t241))
}

///|
/// andb_id2r
fn step_81() -> Unit raise {
  let t246 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x245 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("b", @list.List([])), (x244 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x244), x245), @ssreflect.clear_assumption("b")), @ssreflect.case), @ssreflect.simp_tac)
  let t247 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x243 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("a", @list.List([])), (x242 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x242), x243), @ssreflect.clear_assumption("a")), @ssreflect.case), t246), @ssreflect.done_tac)])
  thm_store.set("andb_id2r", @sections.section_proof(@list.List(["a", "b", "c"]), @term_syntax.parse_term("((b : Bool) → (a : Bool) == (c : Bool)) → (a && b) == (c && b)"), t247))
}

///|
/// orb_idl
fn step_82() -> Unit raise {
  let t250 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x249 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("a", @list.List([])), (x248 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x248), x249), @ssreflect.clear_assumption("a")), @ssreflect.case), @ssreflect.simp_tac), @ssreflect.done_tac)])
  thm_store.set("orb_idl", @sections.section_proof(@list.List(["a", "b"]), @term_syntax.parse_term("((a : Bool) → (b : Bool)) → (a || b) == b"), t250))
}

///|
/// orbb_idr
fn step_83() -> Unit raise {
  let t253 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x252 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("a", @list.List([])), (x251 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x251), x252), @ssreflect.clear_assumption("a")), @ssreflect.case), @ssreflect.simp_tac), @ssreflect.done_tac)])
  thm_store.set("orbb_idr", @sections.section_proof(@list.List(["a", "b"]), @term_syntax.parse_term("((b : Bool) → (a : Bool)) → (a || b) == a"), t253))
}

///|
/// orb_id2l
fn step_84() -> Unit raise {
  let t256 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x255 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("a", @list.List([])), (x254 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x254), x255), @ssreflect.clear_assumption("a")), @ssreflect.case), @ssreflect.simp_tac), @ssreflect.done_tac)])
  thm_store.set("orb_id2l", @sections.section_proof(@list.List(["a", "b", "c"]), @term_syntax.parse_term("(!(a : Bool) → (b : Bool) == (c : Bool)) → (a || b) == (a || c)"), t256))
}

///|
/// orb_id2r
fn step_85() -> Unit raise {
  let t261 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x260 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("b", @list.List([])), (x259 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x259), x260), @ssreflect.clear_assumption("b")), @ssreflect.case), @ssreflect.simp_tac)
  let t262 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x258 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("a", @list.List([])), (x257 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x257), x258), @ssreflect.clear_assumption("a")), @ssreflect.case), t261), @ssreflect.done_tac)])
  thm_store.set("orb_id2r", @sections.section_proof(@list.List(["a", "b", "c"]), @term_syntax.parse_term("(!(b : Bool) → (a : Bool) == (c : Bool)) → (a || b) == (c || b)"), t262))
}

///|
/// negb_and
fn step_86() -> Unit raise {
  let t265 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x264 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("a", @list.List([])), (x263 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x263), x264), @ssreflect.clear_assumption("a")), @ssreflect.case), @ssreflect.simp_tac), @ssreflect.done_tac)])
  thm_store.set("negb_and", @sections.section_proof(@list.List(["a", "b"]), @term_syntax.parse_term("!((a : Bool) && (b : Bool)) == (!a || !b)"), t265))
}

///|
/// negb_or
fn step_87() -> Unit raise {
  let t268 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x267 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("a", @list.List([])), (x266 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x266), x267), @ssreflect.clear_assumption("a")), @ssreflect.case), @ssreflect.simp_tac), @ssreflect.done_tac)])
  thm_store.set("negb_or", @sections.section_proof(@list.List(["a", "b"]), @term_syntax.parse_term("!((a : Bool) || (b : Bool)) == (!a && !b)"), t268))
}

///|
/// andbK
fn step_88() -> Unit raise {
  let t271 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x270 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("a", @list.List([])), (x269 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x269), x270), @ssreflect.clear_assumption("a")), @ssreflect.case), @ssreflect.simp_tac), @ssreflect.done_tac)])
  thm_store.set("andbK", @sections.section_proof(@list.List(["a", "b"]), @term_syntax.parse_term("((a : Bool) && (b : Bool) || a) == a"), t271))
}

///|
/// andKb
fn step_89() -> Unit raise {
  let t274 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x273 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("a", @list.List([])), (x272 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x272), x273), @ssreflect.clear_assumption("a")), @ssreflect.case), @ssreflect.simp_tac), @ssreflect.done_tac)])
  thm_store.set("andKb", @sections.section_proof(@list.List(["a", "b"]), @term_syntax.parse_term("((a : Bool) || (b : Bool) && a) == a"), t274))
}

///|
/// orbK
fn step_90() -> Unit raise {
  let t277 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x276 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("a", @list.List([])), (x275 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x275), x276), @ssreflect.clear_assumption("a")), @ssreflect.case), @ssreflect.simp_tac), @ssreflect.done_tac)])
  thm_store.set("orbK", @sections.section_proof(@list.List(["a", "b"]), @term_syntax.parse_term("(((a : Bool) || (b : Bool)) && a) == a"), t277))
}

///|
/// orKb
fn step_91() -> Unit raise {
  let t280 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x279 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("a", @list.List([])), (x278 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x278), x279), @ssreflect.clear_assumption("a")), @ssreflect.case), @ssreflect.simp_tac), @ssreflect.done_tac)])
  thm_store.set("orKb", @sections.section_proof(@list.List(["a", "b"]), @term_syntax.parse_term("((a : Bool) && ((b : Bool) || a)) == a"), t280))
}

///|
/// implybT
fn step_92() -> Unit raise {
  thm_store.set("implybT", @sections.section_proof(@list.List(["b"]), @term_syntax.parse_term("(b : Bool) → true"), @list.List([@ssreflect.done_tac])))
}

///|
/// implybF
fn step_93() -> Unit raise {
  thm_store.set("implybF", @sections.section_proof(@list.List(["b"]), @term_syntax.parse_term("((b : Bool) → false) == !b"), @list.List([@ssreflect.done_tac])))
}

///|
/// implyFb
fn step_94() -> Unit raise {
  thm_store.set("implyFb", @sections.section_proof(@list.List(["b"]), @term_syntax.parse_term("false → (b : Bool)"), @list.List([@ssreflect.done_tac])))
}

///|
/// implyTb
fn step_95() -> Unit raise {
  thm_store.set("implyTb", @sections.section_proof(@list.List(["b"]), @term_syntax.parse_term("(true → (b : Bool)) == b"), @list.List([@ssreflect.done_tac])))
}

///|
/// implybb
fn step_96() -> Unit raise {
  thm_store.set("implybb", @sections.section_proof(@list.List(["b"]), @term_syntax.parse_term("(b : Bool) → b"), @list.List([@ssreflect.done_tac])))
}

///|
/// negb_imply
fn step_97() -> Unit raise {
  let t283 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x282 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("a", @list.List([])), (x281 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x281), x282), @ssreflect.clear_assumption("a")), @ssreflect.case), @ssreflect.simp_tac), @ssreflect.done_tac)])
  thm_store.set("negb_imply", @sections.section_proof(@list.List(["a", "b"]), @term_syntax.parse_term("!((a : Bool) → (b : Bool)) == (a && !b)"), t283))
}

///|
/// implybE
fn step_98() -> Unit raise {
  let t286 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x285 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("a", @list.List([])), (x284 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x284), x285), @ssreflect.clear_assumption("a")), @ssreflect.case), @ssreflect.simp_tac), @ssreflect.done_tac)])
  thm_store.set("implybE", @sections.section_proof(@list.List(["a", "b"]), @term_syntax.parse_term("((a : Bool) → (b : Bool)) == (!a || b)"), t286))
}

///|
/// implyNb
fn step_99() -> Unit raise {
  let t289 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x288 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("a", @list.List([])), (x287 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x287), x288), @ssreflect.clear_assumption("a")), @ssreflect.case), @ssreflect.simp_tac), @ssreflect.done_tac)])
  thm_store.set("implyNb", @sections.section_proof(@list.List(["a", "b"]), @term_syntax.parse_term("(!(a : Bool) → (b : Bool)) == (a || b)"), t289))
}

///|
/// implybN
fn step_100() -> Unit raise {
  let t292 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x291 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("a", @list.List([])), (x290 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x290), x291), @ssreflect.clear_assumption("a")), @ssreflect.case), @ssreflect.simp_tac), @ssreflect.done_tac)])
  thm_store.set("implybN", @sections.section_proof(@list.List(["a", "b"]), @term_syntax.parse_term("((a : Bool) → !(b : Bool)) == (b → !a)"), t292))
}

///|
/// implybNN
fn step_101() -> Unit raise {
  let t295 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x294 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("a", @list.List([])), (x293 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x293), x294), @ssreflect.clear_assumption("a")), @ssreflect.case), @ssreflect.simp_tac), @ssreflect.done_tac)])
  thm_store.set("implybNN", @sections.section_proof(@list.List(["a", "b"]), @term_syntax.parse_term("(!(a : Bool) → !(b : Bool)) == (b → a)"), t295))
}

///|
/// implyb_idl
fn step_102() -> Unit raise {
  let t298 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x297 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("a", @list.List([])), (x296 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x296), x297), @ssreflect.clear_assumption("a")), @ssreflect.case), @ssreflect.simp_tac), @ssreflect.done_tac)])
  thm_store.set("implyb_idl", @sections.section_proof(@list.List(["a", "b"]), @term_syntax.parse_term("(!(a : Bool) → (b : Bool)) → (a → b) == b"), t298))
}

///|
/// implyb_idr
fn step_103() -> Unit raise {
  let t301 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x300 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("a", @list.List([])), (x299 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x299), x300), @ssreflect.clear_assumption("a")), @ssreflect.case), @ssreflect.simp_tac), @ssreflect.done_tac)])
  thm_store.set("implyb_idr", @sections.section_proof(@list.List(["a", "b"]), @term_syntax.parse_term("((b : Bool) → !(a : Bool)) → (a → b) == !a"), t301))
}

///|
/// implyb_id2l
fn step_104() -> Unit raise {
  let t304 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x303 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("a", @list.List([])), (x302 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x302), x303), @ssreflect.clear_assumption("a")), @ssreflect.case), @ssreflect.simp_tac), @ssreflect.done_tac)])
  thm_store.set("implyb_id2l", @sections.section_proof(@list.List(["a", "b", "c"]), @term_syntax.parse_term("((a : Bool) → (b : Bool) == (c : Bool)) → (a → b) == (a → c)"), t304))
}

///|
/// XOR_DEF
fn step_105() -> Unit raise {
  thm_store.set("XOR_DEF", @pair.new_definition(@term_syntax.parse_term("(XOR : (Bool, Bool) -> Bool)((p : Bool), (q : Bool)) == (if p { !q } else { q })")))
}

///|
/// Formal_ineqs/lib/ssrbool.hl:621
fn step_106() -> Unit raise {
  @preterm.overload_interface("+", @term_syntax.parse_term("XOR"))
}

///|
/// addFb
fn step_107() -> Unit raise {
  let t309 = @ssreflect.thm_tac(fn(x307 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    fn(x308 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      ((x305 : @kernel.Thm, x306 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x305, x306))(x307, x308)
    }
  })
  let t311 = @list.List([@tactics.then_tac((x310 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("XOR_DEF", @list.List([thm_store.get("XOR_DEF")])), t309, x310), @ssreflect.done_tac)])
  thm_store.set("addFb", @sections.section_proof(@list.List(["b"]), @term_syntax.parse_term("false + (b : Bool) == b"), t311))
}

///|
/// addbF
fn step_108() -> Unit raise {
  let t320 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x319 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("b", @list.List([])), (x318 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x318), x319), @ssreflect.clear_assumption("b")), @ssreflect.case), @ssreflect.simp_tac)
  let t316 = @ssreflect.thm_tac(fn(x314 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    fn(x315 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      ((x312 : @kernel.Thm, x313 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x312, x313))(x314, x315)
    }
  })
  let t321 = @list.List([@tactics.then_tac(@tactics.then_tac((x317 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("XOR_DEF", @list.List([thm_store.get("XOR_DEF")])), t316, x317), t320), @ssreflect.done_tac)])
  thm_store.set("addbF", @sections.section_proof(@list.List(["b"]), @term_syntax.parse_term("(b : Bool) + false == b"), t321))
}

///|
/// addbb
fn step_109() -> Unit raise {
  let t330 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x329 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("b", @list.List([])), (x328 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x328), x329), @ssreflect.clear_assumption("b")), @ssreflect.case), @ssreflect.simp_tac)
  let t326 = @ssreflect.thm_tac(fn(x324 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    fn(x325 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      ((x322 : @kernel.Thm, x323 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x322, x323))(x324, x325)
    }
  })
  let t331 = @list.List([@tactics.then_tac(@tactics.then_tac((x327 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("XOR_DEF", @list.List([thm_store.get("XOR_DEF")])), t326, x327), t330), @ssreflect.done_tac)])
  thm_store.set("addbb", @sections.section_proof(@list.List(["b"]), @term_syntax.parse_term("(b : Bool) + b == false"), t331))
}

///|
/// addbC
fn step_110() -> Unit raise {
  let t343 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x342 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("c", @list.List([])), (x341 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x341), x342), @ssreflect.clear_assumption("c")), @ssreflect.case), @ssreflect.simp_tac)
  let t340 = @tactics.then_tac(@tactics.then_tac((x339 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("b", @list.List([])), (x338 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x338), x339), @ssreflect.clear_assumption("b")), @ssreflect.case)
  let t336 = @ssreflect.thm_tac(fn(x334 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    fn(x335 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      ((x332 : @kernel.Thm, x333 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x332, x333))(x334, x335)
    }
  })
  let t344 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x337 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("XOR_DEF", @list.List([thm_store.get("XOR_DEF")])), t336, x337)), t340), t343), @ssreflect.done_tac)])
  thm_store.set("addbC", @sections.section_proof(@list.List(["b", "c"]), @term_syntax.parse_term("(b : Bool) + (c : Bool) == c + b"), t344))
}

///|
/// addbA
fn step_111() -> Unit raise {
  let t359 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x358 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("a", @list.List([])), (x357 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x357), x358), @ssreflect.clear_assumption("a")), @ssreflect.case), @ssreflect.simp_tac)
  let t356 = @tactics.then_tac(@tactics.then_tac((x355 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("c", @list.List([])), (x354 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x354), x355), @ssreflect.clear_assumption("c")), @ssreflect.case)
  let t353 = @tactics.then_tac(@tactics.then_tac((x352 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("b", @list.List([])), (x351 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x351), x352), @ssreflect.clear_assumption("b")), @ssreflect.case)
  let t349 = @ssreflect.thm_tac(fn(x347 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    fn(x348 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      ((x345 : @kernel.Thm, x346 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x345, x346))(x347, x348)
    }
  })
  let t360 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x350 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("XOR_DEF", @list.List([thm_store.get("XOR_DEF")])), t349, x350)), t353), t356), t359)])
  thm_store.set("addbA", @sections.section_proof(@list.List(["a", "b", "c"]), @term_syntax.parse_term("(a : Bool) + ((b : Bool) + (c : Bool)) == a + b + c"), t360))
}

///|
/// addbCA
fn step_112() -> Unit raise {
  let t375 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x374 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("a", @list.List([])), (x373 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x373), x374), @ssreflect.clear_assumption("a")), @ssreflect.case), @ssreflect.simp_tac)
  let t372 = @tactics.then_tac(@tactics.then_tac((x371 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("c", @list.List([])), (x370 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x370), x371), @ssreflect.clear_assumption("c")), @ssreflect.case)
  let t369 = @tactics.then_tac(@tactics.then_tac((x368 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("b", @list.List([])), (x367 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x367), x368), @ssreflect.clear_assumption("b")), @ssreflect.case)
  let t365 = @ssreflect.thm_tac(fn(x363 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    fn(x364 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      ((x361 : @kernel.Thm, x362 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x361, x362))(x363, x364)
    }
  })
  let t376 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x366 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("XOR_DEF", @list.List([thm_store.get("XOR_DEF")])), t365, x366)), t369), t372), t375)])
  thm_store.set("addbCA", @sections.section_proof(@list.List(["a", "b", "c"]), @term_syntax.parse_term("(a : Bool) + (b : Bool) + (c : Bool) == a + c + b"), t376))
}

///|
/// addbAC
fn step_113() -> Unit raise {
  let t391 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x390 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("a", @list.List([])), (x389 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x389), x390), @ssreflect.clear_assumption("a")), @ssreflect.case), @ssreflect.simp_tac)
  let t388 = @tactics.then_tac(@tactics.then_tac((x387 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("c", @list.List([])), (x386 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x386), x387), @ssreflect.clear_assumption("c")), @ssreflect.case)
  let t385 = @tactics.then_tac(@tactics.then_tac((x384 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("b", @list.List([])), (x383 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x383), x384), @ssreflect.clear_assumption("b")), @ssreflect.case)
  let t381 = @ssreflect.thm_tac(fn(x379 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    fn(x380 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      ((x377 : @kernel.Thm, x378 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x377, x378))(x379, x380)
    }
  })
  let t392 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x382 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("XOR_DEF", @list.List([thm_store.get("XOR_DEF")])), t381, x382)), t385), t388), t391)])
  thm_store.set("addbAC", @sections.section_proof(@list.List(["a", "b", "c"]), @term_syntax.parse_term("(a : Bool) + ((b : Bool) + (c : Bool)) == b + (a + c)"), t392))
}

///|
/// andb_addl
fn step_114() -> Unit raise {
  let t407 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x406 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("a", @list.List([])), (x405 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x405), x406), @ssreflect.clear_assumption("a")), @ssreflect.case), @ssreflect.simp_tac)
  let t404 = @tactics.then_tac(@tactics.then_tac((x403 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("c", @list.List([])), (x402 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x402), x403), @ssreflect.clear_assumption("c")), @ssreflect.case)
  let t401 = @tactics.then_tac(@tactics.then_tac((x400 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("b", @list.List([])), (x399 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x399), x400), @ssreflect.clear_assumption("b")), @ssreflect.case)
  let t397 = @ssreflect.thm_tac(fn(x395 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    fn(x396 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      ((x393 : @kernel.Thm, x394 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x393, x394))(x395, x396)
    }
  })
  let t408 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x398 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("XOR_DEF", @list.List([thm_store.get("XOR_DEF")])), t397, x398)), t401), t404), t407)])
  thm_store.set("andb_addl", @sections.section_proof(@list.List(["a", "b", "c"]), @term_syntax.parse_term("((a : Bool) + (b : Bool) && (c : Bool)) == (a && c) + (b && c)"), t408))
}

///|
/// andb_addr
fn step_115() -> Unit raise {
  let t423 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x422 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("a", @list.List([])), (x421 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x421), x422), @ssreflect.clear_assumption("a")), @ssreflect.case), @ssreflect.simp_tac)
  let t420 = @tactics.then_tac(@tactics.then_tac((x419 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("c", @list.List([])), (x418 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x418), x419), @ssreflect.clear_assumption("c")), @ssreflect.case)
  let t417 = @tactics.then_tac(@tactics.then_tac((x416 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("b", @list.List([])), (x415 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x415), x416), @ssreflect.clear_assumption("b")), @ssreflect.case)
  let t413 = @ssreflect.thm_tac(fn(x411 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    fn(x412 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      ((x409 : @kernel.Thm, x410 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x409, x410))(x411, x412)
    }
  })
  let t424 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x414 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("XOR_DEF", @list.List([thm_store.get("XOR_DEF")])), t413, x414)), t417), t420), t423)])
  thm_store.set("andb_addr", @sections.section_proof(@list.List(["a", "b", "c"]), @term_syntax.parse_term("((a : Bool) && (b : Bool) + (c : Bool)) == (a && b) + (a && c)"), t424))
}

///|
/// addKb
fn step_116() -> Unit raise {
  let t436 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x435 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("y", @list.List([])), (x434 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x434), x435), @ssreflect.clear_assumption("y")), @ssreflect.case), @ssreflect.simp_tac)
  let t433 = @tactics.then_tac(@tactics.then_tac((x432 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("x", @list.List([])), (x431 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x431), x432), @ssreflect.clear_assumption("x")), @ssreflect.case)
  let t429 = @ssreflect.thm_tac(fn(x427 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    fn(x428 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      ((x425 : @kernel.Thm, x426 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x425, x426))(x427, x428)
    }
  })
  let t437 = @list.List([@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x430 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("XOR_DEF", @list.List([thm_store.get("XOR_DEF")])), t429, x430)), t433), t436)])
  thm_store.set("addKb", @sections.section_proof(@list.List(["x", "y"]), @term_syntax.parse_term("(x : Bool) + (x + (y : Bool)) == y"), t437))
}

///|
/// addbK
fn step_117() -> Unit raise {
  let t449 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x448 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("y", @list.List([])), (x447 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x447), x448), @ssreflect.clear_assumption("y")), @ssreflect.case), @ssreflect.simp_tac)
  let t446 = @tactics.then_tac(@tactics.then_tac((x445 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("x", @list.List([])), (x444 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x444), x445), @ssreflect.clear_assumption("x")), @ssreflect.case)
  let t442 = @ssreflect.thm_tac(fn(x440 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    fn(x441 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      ((x438 : @kernel.Thm, x439 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x438, x439))(x440, x441)
    }
  })
  let t450 = @list.List([@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x443 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("XOR_DEF", @list.List([thm_store.get("XOR_DEF")])), t442, x443)), t446), t449)])
  thm_store.set("addbK", @sections.section_proof(@list.List(["x", "y"]), @term_syntax.parse_term("(y : Bool) + (x : Bool) + x == y"), t450))
}

///|
/// addIb
fn step_118() -> Unit raise {
  let t465 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x464 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("x", @list.List([])), (x463 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x463), x464), @ssreflect.clear_assumption("x")), @ssreflect.case), @ssreflect.simp_tac)
  let t462 = @tactics.then_tac(@tactics.then_tac((x461 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("y2", @list.List([])), (x460 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x460), x461), @ssreflect.clear_assumption("y2")), @ssreflect.case)
  let t459 = @tactics.then_tac(@tactics.then_tac((x458 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("y1", @list.List([])), (x457 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x457), x458), @ssreflect.clear_assumption("y1")), @ssreflect.case)
  let t455 = @ssreflect.thm_tac(fn(x453 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    fn(x454 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      ((x451 : @kernel.Thm, x452 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x451, x452))(x453, x454)
    }
  })
  let t466 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x456 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("XOR_DEF", @list.List([thm_store.get("XOR_DEF")])), t455, x456)), t459), t462), t465)])
  thm_store.set("addIb", @sections.section_proof(@list.List(["x", "y1", "y2"]), @term_syntax.parse_term("(y1 : Bool) + (x : Bool) == (y2 : Bool) + x → y1 == y2"), t466))
}

///|
/// addbI
fn step_119() -> Unit raise {
  let t481 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x480 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("y2", @list.List([])), (x479 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x479), x480), @ssreflect.clear_assumption("y2")), @ssreflect.case), @ssreflect.simp_tac)
  let t478 = @tactics.then_tac(@tactics.then_tac((x477 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("y1", @list.List([])), (x476 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x476), x477), @ssreflect.clear_assumption("y1")), @ssreflect.case)
  let t475 = @tactics.then_tac(@tactics.then_tac((x474 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("x", @list.List([])), (x473 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x473), x474), @ssreflect.clear_assumption("x")), @ssreflect.case)
  let t471 = @ssreflect.thm_tac(fn(x469 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    fn(x470 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      ((x467 : @kernel.Thm, x468 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x467, x468))(x469, x470)
    }
  })
  let t482 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x472 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("XOR_DEF", @list.List([thm_store.get("XOR_DEF")])), t471, x472)), t475), t478), t481)])
  thm_store.set("addbI", @sections.section_proof(@list.List(["x", "y1", "y2"]), @term_syntax.parse_term("(x : Bool) + (y1 : Bool) == x + (y2 : Bool) → y1 == y2"), t482))
}

///|
/// addTb
fn step_120() -> Unit raise {
  let t489 = @tactics.try_tac(@ssreflect.done_tac)
  let t487 = @ssreflect.thm_tac(fn(x485 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    fn(x486 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      ((x483 : @kernel.Thm, x484 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x483, x484))(x485, x486)
    }
  })
  let t490 = @list.List([@tactics.then_tac(@tactics.then_tac((x488 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("XOR_DEF", @list.List([thm_store.get("XOR_DEF")])), t487, x488), t489), @ssreflect.done_tac)])
  thm_store.set("addTb", @sections.section_proof(@list.List(["b"]), @term_syntax.parse_term("true + (b : Bool) == !b"), t490))
}

///|
/// addbT
fn step_121() -> Unit raise {
  let t499 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x498 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("b", @list.List([])), (x497 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x497), x498), @ssreflect.clear_assumption("b")), @ssreflect.case), @ssreflect.simp_tac)
  let t495 = @ssreflect.thm_tac(fn(x493 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    fn(x494 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      ((x491 : @kernel.Thm, x492 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x491, x492))(x493, x494)
    }
  })
  let t500 = @list.List([@tactics.then_tac(@tactics.then_tac((x496 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("XOR_DEF", @list.List([thm_store.get("XOR_DEF")])), t495, x496), t499), @ssreflect.done_tac)])
  thm_store.set("addbT", @sections.section_proof(@list.List(["b"]), @term_syntax.parse_term("(b : Bool) + true == !b"), t500))
}

///|
/// addbN
fn step_122() -> Unit raise {
  let t512 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x511 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("b", @list.List([])), (x510 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x510), x511), @ssreflect.clear_assumption("b")), @ssreflect.case), @ssreflect.simp_tac)
  let t509 = @tactics.then_tac(@tactics.then_tac((x508 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("a", @list.List([])), (x507 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x507), x508), @ssreflect.clear_assumption("a")), @ssreflect.case)
  let t505 = @ssreflect.thm_tac(fn(x503 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    fn(x504 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      ((x501 : @kernel.Thm, x502 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x501, x502))(x503, x504)
    }
  })
  let t513 = @list.List([@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x506 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("XOR_DEF", @list.List([thm_store.get("XOR_DEF")])), t505, x506)), t509), t512)])
  thm_store.set("addbN", @sections.section_proof(@list.List(["a", "b"]), @term_syntax.parse_term("(a : Bool) + !(b : Bool) == !(a + b)"), t513))
}

///|
/// addNb
fn step_123() -> Unit raise {
  let t525 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x524 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("b", @list.List([])), (x523 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x523), x524), @ssreflect.clear_assumption("b")), @ssreflect.case), @ssreflect.simp_tac)
  let t522 = @tactics.then_tac(@tactics.then_tac((x521 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("a", @list.List([])), (x520 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x520), x521), @ssreflect.clear_assumption("a")), @ssreflect.case)
  let t518 = @ssreflect.thm_tac(fn(x516 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    fn(x517 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      ((x514 : @kernel.Thm, x515 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x514, x515))(x516, x517)
    }
  })
  let t526 = @list.List([@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x519 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("XOR_DEF", @list.List([thm_store.get("XOR_DEF")])), t518, x519)), t522), t525)])
  thm_store.set("addNb", @sections.section_proof(@list.List(["a", "b"]), @term_syntax.parse_term("!(a : Bool) + (b : Bool) == !(a + b)"), t526))
}

///|
/// subpred
fn step_124() -> Unit raise {
  thm_store.set("subpred", @pair.new_definition(@term_syntax.parse_term("(subpred : ((_) -> Bool, (_) -> Bool) -> Bool)((p1 : (_) -> Bool), (p2 : (_) -> Bool)) == (∀ x : _, p1(x) → p2(x))")))
}

///|
/// subrel
fn step_125() -> Unit raise {
  thm_store.set("subrel", @pair.new_definition(@term_syntax.parse_term("(subrel : ((_, _) -> Bool, (_, _) -> Bool) -> Bool)((r1 : (_, _) -> Bool), (r2 : (_, _) -> Bool)) == (∀ x : _, ∀ y : _, r1(x, y) → r2(x, y))")))
}

///|
/// pred0
fn step_126() -> Unit raise {
  thm_store.set("pred0", @pair.new_definition(@term_syntax.parse_term("(pred0 : (_) -> Bool) == ((x : _) => false)")))
}

///|
/// predT
fn step_127() -> Unit raise {
  thm_store.set("predT", @pair.new_definition(@term_syntax.parse_term("(predT : (_) -> Bool) == ((x : _) => true)")))
}

///|
/// predI
fn step_128() -> Unit raise {
  thm_store.set("predI", @pair.new_definition(@term_syntax.parse_term("(predI : ((_) -> Bool, (_) -> Bool, _) -> Bool)((p1 : (_) -> Bool), (p2 : (_) -> Bool)) == ((x : _) => p1(x) && p2(x))")))
}

///|
/// predU
fn step_129() -> Unit raise {
  thm_store.set("predU", @pair.new_definition(@term_syntax.parse_term("(predU : ((_) -> Bool, (_) -> Bool, _) -> Bool)((p1 : (_) -> Bool), (p2 : (_) -> Bool)) == ((x : _) => p1(x) || p2(x))")))
}

///|
/// predC
fn step_130() -> Unit raise {
  thm_store.set("predC", @pair.new_definition(@term_syntax.parse_term("(predC : ((_) -> Bool, _) -> Bool)((p : (_) -> Bool)) == ((x : _) => !p(x))")))
}

///|
/// predD
fn step_131() -> Unit raise {
  thm_store.set("predD", @pair.new_definition(@term_syntax.parse_term("(predD : ((_) -> Bool, (_) -> Bool, _) -> Bool)((p1 : (_) -> Bool), (p2 : (_) -> Bool)) == ((x : _) => !p2(x) && p1(x))")))
}

///|
/// preim
fn step_132() -> Unit raise {
  thm_store.set("preim", @pair.new_definition(@term_syntax.parse_term("(preim : ((_) -> A, (A) -> Bool, _) -> Bool)((f : (_) -> A), (d : (A) -> Bool)) == ((x : _) => d(f(x)))")))
}

///|
/// relU
fn step_133() -> Unit raise {
  thm_store.set("relU", @pair.new_definition(@term_syntax.parse_term("(relU : ((_, _) -> Bool, (_, _) -> Bool, _, _) -> Bool)((r1 : (_, _) -> Bool), (r2 : (_, _) -> Bool)) == ((x : _) => (y : _) => r1(x, y) || r2(x, y))")))
}

///|
/// subrelUl
fn step_134() -> Unit raise {
  let t537 = @ssreflect.thm_tac(fn(x535 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    fn(x536 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      ((x533 : @kernel.Thm, x534 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x533, x534))(x535, x536)
    }
  })
  let t531 = @ssreflect.thm_tac(fn(x529 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    fn(x530 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      ((x527 : @kernel.Thm, x528 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x527, x528))(x529, x530)
    }
  })
  let t539 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x532 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("relU", @list.List([thm_store.get("relU")])), t531, x532), (x538 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("subrel", @list.List([thm_store.get("subrel")])), t537, x538)), @ssreflect.simp_tac), @ssreflect.done_tac)])
  thm_store.set("subrelUl", @sections.section_proof(@list.List(["r1", "r2"]), @term_syntax.parse_term("subrel((r1 : (_, _) -> Bool), relU(r1, (r2 : (_, _) -> Bool)))"), t539))
}

///|
/// subrelUr
fn step_135() -> Unit raise {
  let t550 = @ssreflect.thm_tac(fn(x548 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    fn(x549 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      ((x546 : @kernel.Thm, x547 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x546, x547))(x548, x549)
    }
  })
  let t544 = @ssreflect.thm_tac(fn(x542 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    fn(x543 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      ((x540 : @kernel.Thm, x541 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x540, x541))(x542, x543)
    }
  })
  let t552 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x545 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("relU", @list.List([thm_store.get("relU")])), t544, x545), (x551 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @ssreflect.use_arg_then2(("subrel", @list.List([thm_store.get("subrel")])), t550, x551)), @ssreflect.simp_tac), @ssreflect.done_tac)])
  thm_store.set("subrelUr", @sections.section_proof(@list.List(["r1", "r2"]), @term_syntax.parse_term("subrel((r2 : (_, _) -> Bool), relU((r1 : (_, _) -> Bool), r2))"), t552))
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
}
